
OBJ = obj
OBJ_EXT = .obj
NEWAPIS = ../newapis
SNIPPETS = ../snippets

AR = lib
LD = link

!IF [$(CC) -nologo -Zs iswin64.c > NUL]==0
WIN64 = 1
!ENDIF

DEFINES = \
	-D_CRT_SECURE_NO_WARNINGS \
	-D_UNICODE \
	-D_WIN32_WINDOWS=0x0410 \
	-DSQLITE_CUSTOM_INCLUDE=../../sqlt3shm.h \
	-DSQLITE_WIN32_NO_OVERLAPPED \
	-DUNICODE
CFLAGS = -nologo @$(SNIPPETS)/build-release-default.build -MT -I$(NEWAPIS) -I$(SNIPPETS) -Fo$(OBJ)/ $(DEFINES) $(CFLAGS)
CPPFLAGS = $(CFLAGS) -EHsc $(CPPFLAGS)
RCFLAGS = -I$(SNIPPETS) $(RCFLAGS)
!IF [$(RC) -nologo -? > NUL]==0
RCFLAGS = -nologo $(RCFLAGS)
!ENDIF
!IFDEF WIN64
LDFLAGS = -subsystem:windows,5.2 $(LDFLAGS)
!ELSE
LDFLAGS = -subsystem:windows,4.10 $(LDFLAGS)
!ENDIF
LDFLAGS = -nologo -opt:ref $(LDFLAGS)
!IFNDEF WIN64
LIBS = -nod:kernel32.lib -nod:user32.lib -nod:gdi32.lib 3rd/unicows/unicows.lib$(LIBS)
!ENDIF
LIBS = $(LIBS) usp10.lib ole32.lib comctl32.lib kernel32.lib user32.lib gdi32.lib

all : $(OBJ) emojikbd.exe

clean :
	del $(OBJ)\*.obj
	del $(OBJ)\*.lib
	del $(OBJ)\*.res
	del emojikbd.exe

$(OBJ) :
	if not exist $(OBJ)\NUL mkdir $(OBJ)

emojikbd.exe : \
	$(OBJ)/emojikbd.obj \
	$(OBJ)/emojidat.obj \
	$(OBJ)/emojikbd.res \
	$(OBJ)/snippets.lib \
	$(OBJ)/sqlite3.obj
	$(LD) $(LDFLAGS) -out:$@ $** $(LIBS)

$(OBJ)/snippets.lib : \
!IFNDEF WIN64
	$(OBJ)/_scookie.obj \
!ENDIF
	$(OBJ)/bvcstr.obj \
	$(OBJ)/bvfont.obj \
	$(OBJ)/bvwide.obj \
	$(OBJ)/mem.obj \
	$(OBJ)/mem.win32.heap.obj \
	$(OBJ)/memdbg.win32.msgbox.obj \
	$(OBJ)/w32ex.obj \
	$(OBJ)/w32gdi.obj \
	$(OBJ)/w32ui.obj
	$(AR) $(AFLAGS) -out:$@ $**

*.c : Makefile

*.cpp : Makefile

{}.c{$(OBJ)}$(OBJ_EXT)::
	$(CC) $(CFLAGS) -c $<

{}.cpp{$(OBJ)}$(OBJ_EXT)::
	$(CPP) $(CPPFLAGS) -c $<

{3rd/sqlite3}.c{$(OBJ)}$(OBJ_EXT)::
	$(CC) $(CFLAGS) -c $<

{$(SNIPPETS)}.c{$(OBJ)}$(OBJ_EXT)::
	$(CC) $(CFLAGS) -c $<

{$(SNIPPETS)/_mem}.c{$(OBJ)}$(OBJ_EXT)::
	$(CC) $(CFLAGS) -c $<

{$(SNIPPETS)}.cpp{$(OBJ)}$(OBJ_EXT)::
	$(CPP) $(CPPFLAGS) -c $<

{$(SNIPPETS)/_bvio}.cpp{$(OBJ)}$(OBJ_EXT)::
	$(CPP) $(CPPFLAGS) -c $<

{}.rc{$(OBJ)}.res:
	$(RC) $(RCFLAGS) -r -fo$@ $<
