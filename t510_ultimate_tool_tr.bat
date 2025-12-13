@echo off
chcp 65001 >nul
title Samsung Galaxy Tab A T510 - Ultimate Tool

:MENU
cls
echo ==============================================
echo   Samsung Galaxy Tab A T510 - Ultimate Tool
echo ==============================================
echo.
echo [1] Debloat (Guvenli)
echo [2] Knox Kaldir (Secure Folder dahil)
echo [3] Pil Optimizasyonu
echo [4] Wi-Fi Optimizasyonu
echo [5] RAM / Performans Optimizasyonu
echo [6] HEPSINI UYGULA (Onerilen)
echo.
echo [7] GERI AL (Restore)
echo.
echo [0] CIKIS
echo.
set /p secim=Seciminiz:

if "%secim%"=="1" goto DEBLOAT
if "%secim%"=="2" goto KNOX
if "%secim%"=="3" goto BATTERY
if "%secim%"=="4" goto WIFI
if "%secim%"=="5" goto RAM
if "%secim%"=="6" goto ALL
if "%secim%"=="7" goto RESTORE
if "%secim%"=="0" exit
goto MENU

:DEBLOAT
cls
echo === GUVENLI DEBLOAT ===
adb shell pm uninstall -k --user 0 com.sec.android.widgetapp.samsungapps
adb shell pm uninstall -k --user 0 com.sec.android.app.samsungapps
adb shell pm uninstall -k --user 0 com.samsung.android.smartswitchassistant
adb shell pm uninstall -k --user 0 com.samsung.android.kidsinstaller
adb shell pm uninstall -k --user 0 com.samsung.android.easysetup
adb shell pm uninstall -k --user 0 com.samsung.android.rubin.app
adb shell pm uninstall -k --user 0 com.samsung.android.email.provider
adb shell pm uninstall -k --user 0 com.samsung.android.mapsagent
adb shell pm uninstall -k --user 0 com.samsung.android.dynamiclock
adb shell pm uninstall -k --user 0 com.samsung.android.themecenter
adb shell pm uninstall -k --user 0 com.samsung.android.storyservice
adb shell pm uninstall -k --user 0 com.samsung.android.stickercenter
adb shell pm uninstall -k --user 0 com.samsung.android.livestickers
adb shell pm uninstall -k --user 0 com.samsung.android.app.watchmanagerstub
adb shell pm uninstall -k --user 0 com.samsung.android.game.gos
adb shell pm uninstall -k --user 0 com.samsung.android.video
adb shell pm uninstall -k --user 0 com.samsung.android.lool
adb shell pm uninstall -k --user 0 com.samsung.android.voc
adb shell pm uninstall -k --user 0 com.samsung.android.bbc.bbcagent
adb shell pm uninstall -k --user 0 com.samsung.android.dqagent
echo Debloat tamamlandi.
pause
goto MENU

:KNOX
cls
echo === KNOX KALDIRILIYOR ===
adb shell pm uninstall -k --user 0 com.samsung.android.knox.containercore
adb shell pm uninstall -k --user 0 com.samsung.android.knox.containeragent
adb shell pm uninstall -k --user 0 com.samsung.android.knox.pushmanager
adb shell pm uninstall -k --user 0 com.samsung.android.knox.attestation
adb shell pm uninstall -k --user 0 com.samsung.android.knox.analytics.uploader
adb shell pm uninstall -k --user 0 com.samsung.knox.securefolder
adb shell pm uninstall -k --user 0 com.samsung.knox.keychain
adb shell pm disable-user --user 0 com.samsung.android.kgclient
adb shell pm disable-user --user 0 com.samsung.android.securitylogagent
adb shell pm disable-user --user 0 com.samsung.klmsagent
adb shell pm disable-user --user 0 com.samsung.android.mdm
echo Knox islemleri tamamlandi.
pause
goto MENU

:BATTERY
cls
echo === PIL OPTIMIZASYONU ===
adb shell settings put global background_check_enabled 1
adb shell settings put global app_standby_enabled 1
adb shell settings put global adaptive_battery_management_enabled 1
adb shell settings put global device_idle_constants "light_after_inactive_to=300000,light_idle_to=600000,inactive_to=900000,idle_after_inactive_to=1200000"
echo Pil optimizasyonu tamamlandi.
pause
goto MENU

:WIFI
cls
echo === WIFI OPTIMIZASYONU ===
adb shell settings put global wifi_scan_always_enabled 0
adb shell settings put global ble_scan_always_enabled 0
adb shell settings put global wifi_power_save 0
adb shell settings put global wifi_suspend_optimizations_enabled 0
echo Wi-Fi optimizasyonu tamamlandi.
pause
goto MENU

:RAM
cls
echo === RAM / PERFORMANS ===
adb shell settings put global activity_manager_constants "max_cached_processes=8,background_settle_time=60000"
adb shell pm trim-caches 999G
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0
adb shell pm disable-user --user 0 com.samsung.android.mcfserver
adb shell pm disable-user --user 0 com.samsung.android.mcfds
adb shell pm disable-user --user 0 com.samsung.android.beaconmanager
adb shell pm disable-user --user 0 com.samsung.android.aware.service
echo RAM optimizasyonu tamamlandi.
pause
goto MENU

:ALL
call :DEBLOAT
call :KNOX
call :BATTERY
call :WIFI
call :RAM
goto MENU

:RESTORE
cls
echo === GERI AL (RESTORE) ===
adb shell settings delete global background_check_enabled
adb shell settings delete global app_standby_enabled
adb shell settings delete global adaptive_battery_management_enabled
adb shell settings delete global device_idle_constants
adb shell settings delete global wifi_scan_always_enabled
adb shell settings delete global ble_scan_always_enabled
adb shell settings delete global wifi_power_save
adb shell settings delete global wifi_suspend_optimizations_enabled
adb shell settings delete global activity_manager_constants
adb shell settings put global window_animation_scale 1
adb shell settings put global transition_animation_scale 1
adb shell settings put global animator_duration_scale 1
adb shell pm enable com.samsung.android.mcfserver
adb shell pm enable com.samsung.android.mcfds
adb shell pm enable com.samsung.android.beaconmanager
adb shell pm enable com.samsung.android.aware.service
echo Geri alma tamamlandi.
pause
goto MENU