#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="shrikefi-quadcopter"
mkdir -p "$PROJECT_DIR" && cd "$PROJECT_DIR"

# 1. Create complete folder hierarchy
mkdir -p .github/workflows \
         firmware/data firmware/main/core firmware/main/drivers \
         fpga/rtl fpga/constraints fpga/sim \
         hil_runner \
         tests_unit/mocks \
         tests_hil/configs tests_hil/hal tests_hil/drivers tests_hil/services tests_hil/tests

# 2. Create source & test placeholder files
touch README.md \
      firmware/sdkconfig.defaults firmware/partitions.csv \
      firmware/main/app_main.cpp \
      firmware/main/core/{hal_interfaces.hpp,flight_types.hpp,attitude_ekf.hpp,attitude_ekf.cpp,pid.hpp,pid.cpp,mixer.hpp,mixer.cpp,failsafe.hpp,failsafe.cpp} \
      firmware/main/drivers/{esp_imu_spi.hpp,esp_imu_spi.cpp,fpga_bridge.hpp,fpga_bridge.cpp,mavlink_uart.hpp,mavlink_uart.cpp} \
      fpga/rtl/{top_quad_io.v,spi_cmd_decoder.v,dshot_pwm_gen.v,safety_kill_mux.v} \
      fpga/constraints/shrikefi_pins.pcf fpga/sim/tb_dshot_kill.v \
      hil_runner/{requirements.txt,quad_model.py,sensor_emulator.py,hil_bridge.py} \
      tests_unit/mocks/mock_hal.hpp \
      tests_unit/{test_pid.cpp,test_mixer.cpp,test_failsafe.cpp} \
      tests_hil/{pytest.ini,conftest.py} \
      tests_hil/configs/rack_shrikefi.yaml \
      tests_hil/hal/interfaces.py \
      tests_hil/drivers/{hil_udp_driver.py,fiu_relay_driver.py,shrikefi_telemetry.py} \
      tests_hil/services/flight_scenarios.py \
      tests_hil/tests/{test_boot_and_fpga.py,test_hover_stability.py,test_fiu_failsafe.py}

# 3. Populate .gitignore
cat << 'EOF' > .gitignore
build/
.pytest_cache/
__pycache__/
*.py[cod]
*.elf
*.bin
*.map
*.vvp
*.vcd
logs/
.vscode/
EOF

# 4. Populate Root Makefile
cat << 'EOF' > Makefile
.PHONY: test-unit sim-fpga build-fw flash-fw test-hil clean

test-unit:
	cmake -S tests_unit -B build/unit
	cmake --build build/unit -j$$(nproc)
	ctest --test-dir build/unit --output-on-failure

sim-fpga:
	mkdir -p build
	iverilog -o build/tb_dshot.vvp fpga/rtl/*.v fpga/sim/tb_dshot_kill.v
	vvp build/tb_dshot.vvp

build-fw:
	idf.py -C firmware -B build/fw set-target esp32s3
	idf.py -C firmware -B build/fw build

flash-fw:
	idf.py -C firmware -B build/fw flash monitor

test-hil:
	pytest tests_hil/tests -v

clean:
	rm -rf build/ .pytest_cache/
EOF

# 5. Populate ESP-IDF CMakeLists.txt files
cat << 'EOF' > firmware/CMakeLists.txt
cmake_minimum_required(VERSION 3.16)
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(shrikefi_quadcopter)
EOF

cat << 'EOF' > firmware/main/CMakeLists.txt
idf_component_register(
    SRCS
        "app_main.cpp"
        "core/attitude_ekf.cpp"
        "core/pid.cpp"
        "core/mixer.cpp"
        "core/failsafe.cpp"
        "drivers/esp_imu_spi.cpp"
        "drivers/fpga_bridge.cpp"
        "drivers/mavlink_uart.cpp"
    INCLUDE_DIRS
        "."
        "core"
        "drivers"
)
EOF

# 6. Populate Host GTest CMakeLists.txt
cat << 'EOF' > tests_unit/CMakeLists.txt
cmake_minimum_required(VERSION 3.16)
project(quad_unit_tests CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include(FetchContent)
FetchContent_Declare(
  googletest
  URL https://github.com
)
FetchContent_MakeAvailable(googletest)

enable_testing()

set(CORE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../firmware/main/core")

add_executable(run_unit_tests
    test_pid.cpp
    test_mixer.cpp
    test_failsafe.cpp
    ${CORE_DIR}/pid.cpp
    ${CORE_DIR}/mixer.cpp
    ${CORE_DIR}/failsafe.cpp
)

target_include_directories(run_unit_tests PRIVATE
    ${CORE_DIR}
    ${CMAKE_CURRENT_SOURCE_DIR}/mocks
)

target_link_libraries(run_unit_tests PRIVATE GTest::gtest_main GTest::gmock)

include(GoogleTest)
gtest_discover_tests(run_unit_tests)
EOF

# 7. Populate GitHub Actions CI/CD Workflow
cat << 'EOF' > .github/workflows/ci_hil_pipeline.yml
name: Shrike-Fi Quadcopter CI & HIL

on: [push, pull_request]

jobs:
  tier1_unit_and_rtl:
    name: Tier 1 - Host GTest & FPGA Sim
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run C++ GTest Suite
        run: |
          cmake -S tests_unit -B build/unit
          cmake --build build/unit -j$(nproc)
          ctest --test-dir build/unit --output-on-failure
      - name: Run Verilog RTL Testbench
        run: |
          sudo apt-get update && sudo apt-get install -y iverilog
          iverilog -o build/tb_dshot.vvp fpga/rtl/*.v fpga/sim/tb_dshot_kill.v
          vvp build/tb_dshot.vvp

  tier2_hil_hardware:
    name: Tier 2 - Shrike-Fi HIL & Fault Injection
    needs: tier1_unit_and_rtl
    runs-on: [self-hosted, shrikefi-hil-rack]
    steps:
      - uses: actions/checkout@v4
      - name: Build & Flash ESP32-S3 Firmware
        run: |
          . $IDF_PATH/export.sh
          idf.py -C firmware -B build/fw set-target esp32s3
          idf.py -C firmware -B build/fw build flash
      - name: Execute PyTest HIL & FIU Suite
        run: pytest tests_hil/tests -v --junitxml=build/hil-report.xml
EOF

# 8. Initialize Git repo on 'main' branch
git init -b main >/dev/null 2>&1 || true

echo "✅ Project '$PROJECT_DIR' created and wired successfully!"
ls -la
