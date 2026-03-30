# Microsoft Developer Studio Project File - Name="dat2" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103

CFG=dat2 - Win32 Release
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "dat2.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "dat2.mak" CFG="dat2 - Win32 Release"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "dat2 - Win32 Release" (based on "Win32 (x86) Console Application")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe
# PROP BASE Use_MFC 5
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "."
# PROP BASE Intermediate_Dir "."
# PROP BASE Target_Dir ""
# PROP Use_MFC 5
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "."
# PROP Intermediate_Dir "."
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
MTL=midl.exe
# ADD BASE MTL /nologo /win32
# ADD MTL /nologo /win32
# ADD BASE CPP /nologo /Gz /MD /W3 /Gy /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /D "ZLIB_WINAPI" /D "ASMV" /D "ZLIB_DLL" /Oxs /GF /c
# ADD CPP /nologo /Gz /MD /W3 /Gy /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /D "ZLIB_WINAPI" /D "ASMV" /D "ZLIB_DLL" /Oxs /GF /c
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 nafxcw.lib atls.lib kernel32.lib user32.lib gdi32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib comctl32.lib comdlg32.lib shlwapi.lib oleacc.lib winspool.lib uuid.lib ..\zlib\zlib.lib msvcrt.lib /nologo /base:"0x78400000" /version:5.2 /debug /machine:IX86 /subsystem:console,4.0 /osversion:5.2 /opt:ref,icf,nowin98 /release
# ADD LINK32 nafxcw.lib atls.lib kernel32.lib user32.lib gdi32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib comctl32.lib comdlg32.lib shlwapi.lib oleacc.lib winspool.lib uuid.lib ..\zlib\zlib.lib msvcrt.lib /nologo /base:"0x78400000" /version:5.2 /debug /machine:IX86 /subsystem:console,4.0 /osversion:5.2 /opt:ref,icf,nowin98 /release
# Begin Target

# Name "dat2 - Win32 Release"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;def;odl;idl;hpj;bat;asm;asmx"
# Begin Source File

SOURCE=.\dat2.cpp
# End Source File
# Begin Source File

SOURCE=.\datfile1.cpp
# End Source File
# Begin Source File

SOURCE=.\datfile2.cpp
# End Source File
# Begin Source File

SOURCE=.\datfilebase.cpp
# End Source File
# Begin Source File

SOURCE=.\getopt.c
# End Source File
# Begin Source File

SOURCE=.\lz77c.cpp
# End Source File
# Begin Source File

SOURCE=.\onadd.cpp
# End Source File
# Begin Source File

SOURCE=.\ondelete.cpp
# End Source File
# Begin Source File

SOURCE=.\onextract.cpp
# End Source File
# Begin Source File

SOURCE=.\onlist.cpp
# End Source File
# Begin Source File

SOURCE=.\onshrink.cpp
# End Source File
# Begin Source File

SOURCE=.\stdafx.cpp
# End Source File
# Begin Source File

SOURCE=.\util.cpp
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl;inc;xsd"
# Begin Source File

SOURCE=.\dat2.h
# End Source File
# Begin Source File

SOURCE=.\datfile1.h
# End Source File
# Begin Source File

SOURCE=.\datfile2.h
# End Source File
# Begin Source File

SOURCE=.\datfilebase.h
# End Source File
# Begin Source File

SOURCE=.\getopt.h
# End Source File
# Begin Source File

SOURCE=.\lz77c.h
# End Source File
# Begin Source File

SOURCE=.\stdafx.h
# End Source File
# Begin Source File

SOURCE=.\util.h
# End Source File
# End Group
# Begin Group "Resource Files"

# PROP Default_Filter "rc;ico;cur;bmp;dlg;rc2;rct;bin;rgs;gif;jpg;jpeg;jpe;resx"
# Begin Source File

SOURCE=.\dat2.rc
# End Source File
# End Group
# End Target
# End Project
