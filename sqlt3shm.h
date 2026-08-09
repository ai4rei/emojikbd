/**
    @brief  Shim to allow sqlite3 to build on MSVC 6.
*/
#include <math.h>

#ifndef INFINITY
#define INFINITY HUGE_VAL
#endif  /* INFINITY */
#ifndef _WIN64
#define GetNativeSystemInfo GetSystemInfo
#endif  /* _WIN64 */
#define HAVE_INTTYPES_H  /* msinttypes */
#define INSERTED_SYSTEM_HEADERS
