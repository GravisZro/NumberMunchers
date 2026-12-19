cmake_minimum_required(VERSION 3.10)
if(POLICY CMP0091)
  cmake_policy(SET CMP0091 NEW)
  # Build a standalone Windows executable with the static MSVC runtime.
  set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
endif()
project(number_munchers C CXX)

if(MSVC)
  add_definitions(-D_CRT_SECURE_NO_WARNINGS)
endif()

if(NOT MSVC)
  set(NM_MATH_LIB m)
endif()

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

option(NM_STATIC_LINUX "Statically link SDL2 and the C/C++ runtime on Linux" OFF)
option(NM_STATIC_LINUX_FULL "Also pass -static for a fully static Linux executable (requires static system libraries)" OFF)

find_package(SDL2 QUIET)
if(SDL2_FOUND)
  add_executable(nmunchers src/main.c src/gfx.c src/data.c src/ui.c src/game.c src/mathfuncs.c src/troggle.c src/prng.c src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c src/assets.c src/scene.c src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
  if((MINGW OR MSVC) AND TARGET SDL2::SDL2-static)
    if(TARGET SDL2::SDL2main)
      target_link_libraries(nmunchers PRIVATE SDL2::SDL2main)
    endif()
    target_link_libraries(nmunchers PRIVATE SDL2::SDL2-static)
    if(MINGW)
      target_link_options(nmunchers PRIVATE -static -static-libgcc -static-libstdc++ -s)
    endif()
  elseif(NM_STATIC_LINUX)
    if(NOT TARGET SDL2::SDL2-static)
      message(FATAL_ERROR "NM_STATIC_LINUX requires the SDL2::SDL2-static CMake target (install static SDL2, e.g. libsdl2-dev)")
    endif()
    target_link_libraries(nmunchers PRIVATE SDL2::SDL2-static ${NM_MATH_LIB})
    target_link_options(nmunchers PRIVATE -static-libgcc -static-libstdc++)
    if(NM_STATIC_LINUX_FULL)
      target_link_options(nmunchers PRIVATE -static)
    endif()
  elseif(TARGET SDL2::SDL2)
    if(MSVC AND TARGET SDL2::SDL2main)
      target_link_libraries(nmunchers PRIVATE SDL2::SDL2main)
    endif()
    target_link_libraries(nmunchers PRIVATE SDL2::SDL2 ${NM_MATH_LIB})
  else()
    target_include_directories(nmunchers PRIVATE ${SDL2_INCLUDE_DIRS})
    target_link_libraries(nmunchers PRIVATE ${SDL2_LIBRARIES} ${NM_MATH_LIB})
  endif()
else()
  if(NM_STATIC_LINUX)
    message(FATAL_ERROR "NM_STATIC_LINUX requires CMake's SDL2 package configuration with SDL2::SDL2-static")
  endif()
  find_package(PkgConfig REQUIRED)
  pkg_check_modules(SDL2 REQUIRED sdl2)
  add_executable(nmunchers src/main.c src/gfx.c src/data.c src/ui.c src/game.c src/mathfuncs.c src/troggle.c src/prng.c src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c src/assets.c src/scene.c src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
  target_include_directories(nmunchers PRIVATE ${SDL2_INCLUDE_DIRS})
  target_link_libraries(nmunchers PRIVATE ${SDL2_LIBRARIES} ${NM_MATH_LIB})
endif()

include(CTest)
option(NM_BUILD_TESTS "Build Unicorn-based gameplay comparison tests" ON)
if(NM_BUILD_TESTS AND NOT WIN32)
  find_path(UNICORN_INCLUDE_DIR NAMES unicorn/unicorn.h)
  find_library(UNICORN_LIBRARY NAMES unicorn)
  if(UNICORN_INCLUDE_DIR AND UNICORN_LIBRARY)
    add_executable(nm_gameplay_tests
      tests/test_gameplay.c tests/orig_vm.c tests/test_stubs.c
      src/gfx.c src/data.c src/ui.c src/mathfuncs.c src/troggle.c src/prng.c src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c
      src/assets.c
      src/scene.c
      src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_gameplay_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_gameplay_tests PRIVATE
        SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_gameplay_tests PRIVATE
        ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_gameplay_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_gameplay_tests COMMAND nm_gameplay_tests)
    add_executable(nm_cutscene_tests
      tests/test_cutscene.c tests/orig_vm.c tests/test_stubs.c
      src/gfx.c src/data.c src/ui.c src/mathfuncs.c src/troggle.c src/prng.c src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c
      src/assets.c
      src/scene.c
      src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_cutscene_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_cutscene_tests PRIVATE
        SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_cutscene_tests PRIVATE
        ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_cutscene_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_cutscene_tests COMMAND nm_cutscene_tests)
    add_executable(nm_playthrough_tests
      tests/test_playthrough.c tests/orig_vm.c tests/test_stubs.c
      src/gfx.c src/data.c src/ui.c src/mathfuncs.c src/troggle.c src/prng.c src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c
      src/assets.c
      src/scene.c
      src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_playthrough_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_playthrough_tests PRIVATE
        SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_playthrough_tests PRIVATE
        ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_playthrough_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_playthrough_tests COMMAND nm_playthrough_tests)
    add_executable(nm_effects_tests
      tests/test_effects.c tests/orig_vm.c
      src/assets.c)
    target_include_directories(nm_effects_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_effects_tests PRIVATE
        SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_effects_tests PRIVATE
        ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_effects_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_effects_tests COMMAND nm_effects_tests)
    add_executable(nm_sound_tests
      tests/test_sound.c tests/orig_vm.c
      src/sound.c src/assets.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_sound_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_sound_tests PRIVATE
        SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_sound_tests PRIVATE
        ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_sound_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_sound_tests COMMAND nm_sound_tests)
    add_executable(nm_ui_tests
      tests/test_ui.c tests/orig_vm.c
      src/gfx.c src/data.c src/game.c src/mathfuncs.c src/troggle.c src/prng.c
      src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c
      src/assets.c src/scene.c src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_ui_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_ui_tests PRIVATE SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_ui_tests PRIVATE ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_ui_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_ui_tests COMMAND nm_ui_tests)
    add_executable(nm_ui_render_tests
      tests/test_ui_render.c tests/orig_vm.c
      src/gfx.c src/data.c src/game.c src/mathfuncs.c src/troggle.c src/prng.c
      src/event.c src/scheduler.c src/job.c src/draw.c src/attract.c
      src/assets.c src/scene.c src/sound.c src/opl_emu.cpp src/nuked/opl3.c)
    target_include_directories(nm_ui_render_tests PRIVATE
      ${CMAKE_CURRENT_SOURCE_DIR}/src
      ${CMAKE_CURRENT_SOURCE_DIR}/tests
      ${UNICORN_INCLUDE_DIR}
      ${SDL2_INCLUDE_DIRS})
    if(TARGET SDL2::SDL2)
      target_link_libraries(nm_ui_render_tests PRIVATE SDL2::SDL2 ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    else()
      target_link_libraries(nm_ui_render_tests PRIVATE ${SDL2_LIBRARIES} ${NM_MATH_LIB} ${UNICORN_LIBRARY})
    endif()
    target_compile_definitions(nm_ui_render_tests PRIVATE
      NM_ORIGINAL_EXE="${CMAKE_CURRENT_SOURCE_DIR}/re/work/NM_UNP.EXE")
    add_test(NAME nm_ui_render_tests COMMAND nm_ui_render_tests)
    add_test(NAME nm_selftest COMMAND nmunchers --selftest)
  else()
    message(STATUS "Unicorn not found; gameplay comparison tests disabled")
  endif()
endif()
