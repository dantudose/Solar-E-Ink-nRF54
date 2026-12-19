cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(solar_eink_clock)

# Build time (UTC): the RTC is set to it when it has lost power, and a new build forces one full refresh.
string(TIMESTAMP BUILD_UNIX_TIME "%s" UTC)

target_sources(app PRIVATE
  src/main.c src/board.c src/epd.c src/gfx.c src/ui.c src/timeutil.c src/rtc.c src/sht41.c src/state.c
  src/phone.c src/qrcodegen.c src/ble.c src/bthome.c src/history.c src/history_demo.c src/archive.c)
target_include_directories(app PRIVATE src src/assets)
set_source_files_properties(src/main.c PROPERTIES COMPILE_DEFINITIONS "BUILD_UNIX_TIME=${BUILD_UNIX_TIME}UL")
