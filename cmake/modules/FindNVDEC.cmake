#.rst:
# FindNVDEC
# ---------
# Finds the ffnvcodec headers used to load CUDA/NVDEC from the NVIDIA driver at
# runtime (no CUDA toolkit or link-time dependency).
#
# This will define the following target:
#
#   ${APP_NAME_LC}::NVDEC - interface target with HAVE_NVDEC

if(NOT TARGET ${APP_NAME_LC}::${CMAKE_FIND_PACKAGE_NAME})

  include(cmake/scripts/common/ModuleHelpers.cmake)

  SETUP_FIND_SPECS()

  find_package(PkgConfig QUIET)
  if(PKG_CONFIG_FOUND)
    pkg_check_modules(PC_FFNVCODEC ffnvcodec${PC_${CMAKE_FIND_PACKAGE_NAME}_FIND_SPEC} QUIET)
  endif()

  find_path(FFNVCODEC_INCLUDE_DIR NAMES ffnvcodec/dynlink_loader.h
                                  HINTS ${PC_FFNVCODEC_INCLUDEDIR})

  include(FindPackageHandleStandardArgs)
  find_package_handle_standard_args(NVDEC REQUIRED_VARS FFNVCODEC_INCLUDE_DIR PC_FFNVCODEC_VERSION
                                          VERSION_VAR PC_FFNVCODEC_VERSION)

  if(NVDEC_FOUND)
    add_library(${APP_NAME_LC}::${CMAKE_FIND_PACKAGE_NAME} INTERFACE IMPORTED GLOBAL)
    set_target_properties(${APP_NAME_LC}::${CMAKE_FIND_PACKAGE_NAME} PROPERTIES
                          INTERFACE_INCLUDE_DIRECTORIES "${FFNVCODEC_INCLUDE_DIR}")

    set(${${CMAKE_FIND_PACKAGE_NAME}_MODULE}_COMPILE_DEFINITIONS HAVE_NVDEC)

    if(ENABLE_NVDEC_X11)
      list(APPEND ${${CMAKE_FIND_PACKAGE_NAME}_MODULE}_COMPILE_DEFINITIONS HAVE_NVDEC_X11)
    endif()

    ADD_TARGET_COMPILE_DEFINITION()

  endif()

  mark_as_advanced(FFNVCODEC_INCLUDE_DIR)
endif()
