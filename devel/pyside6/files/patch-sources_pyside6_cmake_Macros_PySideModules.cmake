--- sources/pyside6/cmake/Macros/PySideModules.cmake.orig
+++ sources/pyside6/cmake/Macros/PySideModules.cmake
@@ -242,6 +242,7 @@
         ${PYSIDE_PACKAGE_SOURCE_DIR}
         ${qt_platform_includes}
         ${qt_core_includes}
+        ${CMAKE_INSTALL_PREFIX}/include
         ${qt_module_includes}
     )
     # FreeBSD's compiler doesn't search /usr/local/include, where packages such as GL/gl.h live.
