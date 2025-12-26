$env:PATH = "C:\msys64\mingw64\bin;C:\msys64\usr\bin;$env:PATH"
mingw32-make WIN32=1 IPEUI=WIN32 IPEDEPS=C:/msys64/mingw64 "LUA_CFLAGS=-IC:/msys64/mingw64/include" "LUA_LIBS=C:/msys64/mingw64/bin/lua54.dll"
