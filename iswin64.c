/**
    @brief  Makefile helper to determine Windows platform bitness.
*/

#include <windows.h>

int IS_WIN64[_WIN64 ? 1 : -1];
