@echo off
title  Windows 11 一键恢复截图工具

Rd "%WinDir%\system32\test_permissions" >NUL 2>NUL
Md "%WinDir%\System32\test_permissions" 2>NUL||(Echo 请使用右键管理员身份运行！&&PAUSE >NUL&&EXIT)
Rd "%WinDir%\System32\test_permissions" 2>NUL

:menu
cls
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo 欢迎使用落尘之木脚本
echo.
echo 请选择项目: 
echo.&echo 【1】恢复截图工具
echo.&echo 请输入数字1回车确认
echo.

set /p user_input=请输入数字:
if %user_input% equ 1 goto install
echo 输入错误, 请重新输入数字.
pause
goto menu

:install
cd /d "%~dp0"
xcopy /s/i/y System32\SnippingTool.exe "%WinDir%\system32"
xcopy /s/i/y System32\zh-CN\SnippingTool.exe.mui "%WinDir%\system32\zh-CN"

::创建开始菜单
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%HOMEDRIVE%\ProgramData\Microsoft\Windows\Start Menu\Programs\截图工具.lnk""):b.TargetPath=""%WinDir%\System32\SnippingTool.exe"":b.WorkingDirectory=""%WinDir%\System32"":b.Save:close")

ECHO.&ECHO.恢复完成，任意键直接退出！ &&PAUSE >NUL && CLS && EXIT

