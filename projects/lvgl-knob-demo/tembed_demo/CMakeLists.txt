if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    find_package(Git REQUIRED)

    FetchContent_Declare(tembed_upstream
        URL https://codeload.github.com/Xinyuan-LilyGO/T-Embed/tar.gz/17867865b2d157a3a40ebe88e6ad3f0ba113aafd
        URL_HASH SHA256=1a7a17f37cd691f9233eaaf33001726f3c2e63588ab2f130f50c13f6e1a45220
        PATCH_COMMAND "${GIT_EXECUTABLE}" apply --no-index --whitespace=nowarn
            "${CMAKE_CURRENT_LIST_DIR}/../esphub.patch")
    FetchContent_GetProperties(tembed_upstream)
    if(NOT tembed_upstream_POPULATED)
        FetchContent_Populate(tembed_upstream)
    endif()

    set(example "${tembed_upstream_SOURCE_DIR}/examples/esp-idf-v5.0")
    set(board "${example}/components/tembed")
    set(leds "${example}/components/apa102")
    set(sources "${example}/main/tembed_main.c" "${example}/main/tembed_lvgl.c"
        "${board}/src/tembed.c" "${board}/src/lcd_st7789.c" "${leds}/src/apa102.c")
    set(includes "${board}/include" "${leds}/include")
endif()

idf_component_register(SRCS ${sources}
    PRIV_INCLUDE_DIRS ${includes}
    REQUIRED_IDF_TARGETS esp32s3
    PRIV_REQUIRES eh_agent esp_driver_gpio esp_driver_spi esp_lcd esp_timer
        spi_flash esp_hw_support esp_system heap
        espressif__button espressif__knob lvgl__lvgl)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    # Preserve the original T-Embed board configuration from upstream sdkconfig.
    target_compile_definitions(${COMPONENT_LIB} PRIVATE
        CONFIG_APA102_DATA_PIN=42 CONFIG_APA102_CLOCK_PIN=45 CONFIG_APA102_LED_COUNT=7
        CONFIG_TEMBED_POWER_PIN=46 CONFIG_TEMBED_INIT_LCD=1 CONFIG_TEMBED_INIT_LEDS=1
        CONFIG_TEMBED_INIT_DIAL=1 CONFIG_TEMBED_DIAL_BUTTON_IO_NUM=0
        CONFIG_TEMBED_DIAL_BUTTON_ACTIVE_LEVEL=0
        CONFIG_TEMBED_DIAL_KNOB_A=2 CONFIG_TEMBED_DIAL_KNOB_B=1)
    target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-format)
endif()
