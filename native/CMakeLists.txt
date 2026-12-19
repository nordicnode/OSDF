cmake_minimum_required(VERSION 3.17)
project(osdf_native CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()
# godot-cpp is not vendored in the public repo; clone it first
# (see native/README.md). GODOTCPP_DIR can point at an existing checkout.
if(NOT DEFINED GODOTCPP_DIR)
  set(GODOTCPP_DIR "${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp")
endif()
add_subdirectory("${GODOTCPP_DIR}" godot-cpp-build)
add_library(osdf_native SHARED src/osdf_native_astar.cpp src/register_types.cpp)
target_link_libraries(osdf_native PRIVATE godot-cpp)
set_target_properties(osdf_native PROPERTIES
  PREFIX "lib"
  OUTPUT_NAME "osdf_native"
  LIBRARY_OUTPUT_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../addons/osdf_native/bin")
