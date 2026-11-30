include(FetchContent)
FetchContent_Populate(tembed_upstream
    URL https://codeload.github.com/Xinyuan-LilyGO/T-Embed/tar.gz/17867865b2d157a3a40ebe88e6ad3f0ba113aafd
    URL_HASH SHA256=1a7a17f37cd691f9233eaaf33001726f3c2e63588ab2f130f50c13f6e1a45220
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
set(tembed_example "${tembed_upstream_SOURCE_DIR}/examples/esp-idf-v5.0")
list(APPEND EXTRA_COMPONENT_DIRS "${tembed_example}/components")
