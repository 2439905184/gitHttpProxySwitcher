@echo off
setlocal enabledelayedexpansion

:: ========== 请在此处修改你的常用代理 ==========
set PROXY1=http://127.0.0.1:7890
set PROXY2=http://127.0.0.1:443
set PROXY3=http://127.0.0.1:1080
:: ============================================

if "%1"=="" goto usage

if "%1"=="1" (
    call :set_proxy %PROXY1%
    goto :eof
)
if "%1"=="2" (
    call :set_proxy %PROXY2%
    goto :eof
)
if "%1"=="3" (
    call :set_proxy %PROXY3%
    goto :eof
)
if "%1"=="off" (
    call :unset_proxy
    goto :eof
)
if "%1"=="status" (
    call :show_status
    goto :eof
)
if "%1"=="set" (
    if "%2"=="" (
        echo 用法: %0 set http://代理地址:端口
        goto :eof
    )
    call :set_proxy %2
    goto :eof
)
goto usage

:set_proxy
set newproxy=%1
echo 设置 GitHub 代理为: %newproxy%
git config --global http.https://github.com.proxy %newproxy%
git config --global https.https://github.com.proxy %newproxy%
echo 完成.
goto :eof

:unset_proxy
echo 移除 GitHub 代理设置...
git config --global --unset http.https://github.com.proxy 2>nul
git config --global --unset https.https://github.com.proxy 2>nul
echo 完成.
goto :eof

:show_status
echo 当前 GitHub 代理配置:
set /p "http_val=" < nul
for /f "delims=" %%i in ('git config --global --get http.https://github.com.proxy 2^>nul') do set http_val=%%i
if defined http_val (echo   http.https://github.com.proxy : !http_val!) else echo   http.https://github.com.proxy : [未设置]

set /p "https_val=" < nul
for /f "delims=" %%i in ('git config --global --get https.https://github.com.proxy 2^>nul') do set https_val=%%i
if defined https_val (echo   https.https://github.com.proxy : !https_val!) else echo   https.https://github.com.proxy : [未设置]
goto :eof

:usage
echo.
echo 用法: %0 {1^|2^|3^|off^|status^|set PROXY_URL}
echo   1        - 使用预设代理1 (%PROXY1%)
echo   2        - 使用预设代理2 (%PROXY2%)
echo   3        - 使用预设代理3 (%PROXY3%)
echo   off      - 清除 GitHub 代理（直连）
echo   status   - 查看当前 GitHub 代理设置
echo   set      - 自定义代理，如: %0 set http://127.0.0.1:8080
echo.
goto :eof