@echo off

:menu
cls
echo ZEUS Windows Script (IF YOU ARE NOT ZEUS, DO NOT USE THIS SCRIPT. YOU WILL BE REPORTED)
echo Authored By: Megh Mistry, 2024
echo ---------------------------------------------------------------------------------------------------
echo Instructions before using the script:
echo 1. Make sure you are running this script in administrator mode...
echo 2. Make sure the secconfig.cfg file is in the C: directory. 
echo 3. Add a authorized_users.txt file in the C: directory, containing the names of the authorized users on the system
echo You are good to go now!
echo ---------------------------------------------------------------------------------------------------
echo Options:
echo 1. Set All Security Policies (Not Including User Rights Assignment)
echo 2. Complete Windows Updates
echo 3. Removing good ol' insecure stuff
echo 4. Find Sus Files
echo 5. Exit

set /p choice=Enter your choice:

if %choice%==1 goto local_security_policies
if %choice%==2 goto windows_updates
if %choice%==3 goto insecure_stuff
if %choice%==4 goto sus_files
if %choice%==5 goto exit


:local_security_policies
cls
echo Setting local security policies (Audit and Dcom Settings still need to be edited)...
secedit.exe /configure /db %windir%\securitynew.sdb /cfg C:\secconfig.cfg /areas SECURITYPOLICY
auditpol /set /category:"Account Logon" /success:enable
auditpol /set /category:"Account Logon" /failure:enable
auditpol /set /category:"Account Management" /success:enable
auditpol /set /category:"Account Management" /failure:enable
auditpol /set /category:"DS Access" /success:enable
auditpol /set /category:"DS Access" /failure:enable
auditpol /set /category:"Logon/Logoff" /success:enable
auditpol /set /category:"Logon/Logoff" /failure:enable
auditpol /set /category:"Object Access" /success:enable
auditpol /set /category:"Object Access" /failure:enable
auditpol /set /category:"Policy Change" /success:enable
auditpol /set /category:"Policy Change" /failure:enable
auditpol /set /category:"Privilege Use" /success:enable
auditpol /set /category:"Privilege Use" /failure:enable
auditpol /set /category:"Detailed Tracking" /success:enable
auditpol /set /category:"Detailed Tracking" /failure:enable
auditpol /set /category:"System" /success:enable 
auditpol /set /category:"System" /failure:enable
gpupdate /force
pause
goto menu

:windows_updates
cls
echo Updating Windows...
powershell [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
powershell [Net.ServicePointManager]::SecurityProtocol
powershell Set-ExecutionPolicy Unrestricted -Force
powershell Install-Module PSWindowsUpdate -Force -Confirm:$False
powershell Install-WindowsUpdate -MicrosoftUpdate -AcceptAll -AutoReboot
powershell Set-ExecutionPolicy Restricted -Force

pause
goto menu

:insecure_stuff
cls
echo Getting insecure stuff out of the way...
dism /online /disable-feature /featurename:IIS-WebServerRole
dism /online /disable-feature /featurename:IIS-WebServer
dism /online /disable-feature /featurename:IIS-CommonHttpFeatures
dism /online /disable-feature /featurename:IIS-HttpErrors
dism /online /disable-feature /featurename:IIS-HttpRedirect
dism /online /disable-feature /featurename:IIS-ApplicationDevelopment
dism /online /disable-feature /featurename:IIS-NetFxExtensibility
dism /online /disable-feature /featurename:IIS-NetFxExtensibility45
dism /online /disable-feature /featurename:IIS-HealthAndDiagnostics
dism /online /disable-feature /featurename:IIS-HttpLogging
dism /online /disable-feature /featurename:IIS-LoggingLibraries
dism /online /disable-feature /featurename:IIS-RequestMonitor
dism /online /disable-feature /featurename:IIS-HttpTracing
dism /online /disable-feature /featurename:IIS-Security
dism /online /disable-feature /featurename:IIS-URLAuthorization
dism /online /disable-feature /featurename:IIS-RequestFiltering
dism /online /disable-feature /featurename:IIS-IPSecurity
dism /online /disable-feature /featurename:IIS-Performance
dism /online /disable-feature /featurename:IIS-HttpCompressionDynamic
dism /online /disable-feature /featurename:IIS-WebServerManagementTools
dism /online /disable-feature /featurename:IIS-ManagementScriptingTools
dism /online /disable-feature /featurename:IIS-IIS6ManagementCompatibility
dism /online /disable-feature /featurename:IIS-Metabase
dism /online /disable-feature /featurename:IIS-HostableWebCore
dism /online /disable-feature /featurename:IIS-StaticContent
dism /online /disable-feature /featurename:IIS-DefaultDocument
dism /online /disable-feature /featurename:IIS-DirectoryBrowsing
dism /online /disable-feature /featurename:IIS-WebDAV
dism /online /disable-feature /featurename:IIS-WebSockets
dism /online /disable-feature /featurename:IIS-ApplicationInit
dism /online /disable-feature /featurename:IIS-ASPNET
dism /online /disable-feature /featurename:IIS-ASPNET45
dism /online /disable-feature /featurename:IIS-ASP
dism /online /disable-feature /featurename:IIS-CGI
dism /online /disable-feature /featurename:IIS-ISAPIExtensions
dism /online /disable-feature /featurename:IIS-ISAPIFilter
dism /online /disable-feature /featurename:IIS-ServerSideIncludes
dism /online /disable-feature /featurename:IIS-CustomLogging
dism /online /disable-feature /featurename:IIS-BasicAuthentication
dism /online /disable-feature /featurename:IIS-HttpCompressionStatic
dism /online /disable-feature /featurename:IIS-ManagementConsole
dism /online /disable-feature /featurename:IIS-ManagementService
dism /online /disable-feature /featurename:IIS-WMICompatibility
dism /online /disable-feature /featurename:IIS-LegacyScripts
dism /online /disable-feature /featurename:IIS-LegacySnapIn
dism /online /disable-feature /featurename:IIS-FTPServer
dism /online /disable-feature /featurename:IIS-FTPSvc
dism /online /disable-feature /featurename:IIS-FTPExtensibility
dism /online /disable-feature /featurename:TFTP
dism /online /disable-feature /featurename:TelnetClient
dism /online /disable-feature /featurename:TelnetServer

echo Insecure stuff is out of the way...

sfc.exe /scannow
echo System integrity check completed...

pause
goto menu

:sus_files
cls 
echo Looking for sus files. The code will return a text file named sus_files.txt containing a lot of stuff, but only some files inside sus_files.txt will actually be sus.
icacls "C:\Users" /grant Everyone:F
cmd /c "dir /a /s /b C:\Users\*.txt C:\Users\*.jpg C:\Users\*.png C:\Users\*.gif C:\Users\*.mp3 C:\Users\*.mpa C:\Users\*.7z C:\Users\*.zip C:\Users\*.deb C:\Users\*.pkg C:\Users\*.tar.gz C:\Users\*.bat C:\Users\*.msi C:\Users\*.exe C:\Users\*.ai C:\Users\*.bmp C:\Users\*.jpeg C:\Users\*.ps C:\Users\*.psd C:\Users\*.3g2 C:\Users\*.3gp C:\Users\*.avi C:\Users\*.flv C:\Users\*.h264 C:\Users\*.m4v C:\Users\*.mp4 C:\Users\*.mkv C:\Users\*.mov C:\Users\*.mpg C:\Users\*.mpeg C:\Users\*.pdf C:\Users\*.doc C:\Users\*.docx>C:\sus_files.txt"
pause
goto menu

:exit
cls
echo Exiting...
exit
