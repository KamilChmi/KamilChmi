cmake_minimum_required(VERSION 3.20)
project(WizzardLuaToolchain LANGUAGES C)
if(NOT DEFINED LUA_SOURCE_DIR OR LUA_SOURCE_DIR STREQUAL "")
  message(FATAL_ERROR "Pass -DLUA_SOURCE_DIR=<verified Lua 5.4.9>/src")
endif()
file(TO_CMAKE_PATH "${LUA_SOURCE_DIR}" LUA_SOURCE_DIR)
if(NOT EXISTS "${LUA_SOURCE_DIR}/lua.h" OR NOT EXISTS "${LUA_SOURCE_DIR}/lua.c")
  message(FATAL_ERROR "Pass -DLUA_SOURCE_DIR=<verified Lua 5.4.9>/src")
endif()
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
foreach(cfg DEBUG RELEASE RELWITHDEBINFO MINSIZEREL)
  set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${cfg} "${CMAKE_BINARY_DIR}/bin")
endforeach()
# Pin the sources of the verified upstream release. Avoid a generated
# VerifyGlobs script that could reinterpret Windows backslashes as escapes.
set(sources
  lapi.c lauxlib.c lbaselib.c lcode.c lcorolib.c lctype.c ldblib.c ldebug.c
  ldo.c ldump.c lfunc.c lgc.c linit.c liolib.c llex.c lmathlib.c lmem.c
  loadlib.c lobject.c lopcodes.c loslib.c lparser.c lstate.c lstring.c
  lstrlib.c ltable.c ltablib.c ltm.c lundump.c lutf8lib.c lvm.c lzio.c
)
list(TRANSFORM sources PREPEND "${LUA_SOURCE_DIR}/")
add_library(lua54 STATIC ${sources})
target_include_directories(lua54 PUBLIC "${LUA_SOURCE_DIR}")
if(MSVC)
  target_compile_definitions(lua54 PUBLIC _CRT_SECURE_NO_WARNINGS)
elseif(UNIX)
  target_compile_definitions(lua54 PUBLIC LUA_USE_POSIX)
  target_link_libraries(lua54 PUBLIC m)
endif()
add_executable(lua "${LUA_SOURCE_DIR}/lua.c")
add_executable(luac "${LUA_SOURCE_DIR}/luac.c")
target_link_libraries(lua PRIVATE lua54)
target_link_libraries(luac PRIVATE lua54)
