@echo

title Script to Setup User Rights Assignments

echo REMEMBER TO ADD THE NTRIGHTS FILE BEFORE RUNNING THIS SCRIPT (ON THE USB ON THE NTRIGHTS FOLDER)


echo Access this computer from the network

ntrights +r SeNetworkLogonRight -u "Administrators"

ntrights -r SeNetworkLogonRight -u "Everyone"
ntrights -r SeNetworkLogonRight -u "Users"
ntrights -r SeNetworkLogonRight -u "Backup Operators"

echo Adjust memory quotas for a process

ntrights +r SeIncreaseQuotaPrivilege -u "Administrators"
ntrights +r SeIncreaseQuotaPrivilege -u "LOCAL SERVICE"
ntrights +r SeIncreaseQuotaPrivilege -u "NETWORK SERVICE"

echo Allow log on locally

ntrights +r SeInteractiveLogonRight -u "Administrators"
ntrights +r SeInteractiveLogonRight -u "Users"

ntrights -r SeInteractiveLogonRight -u "Guest"
ntrights -r SeInteractiveLogonRight -u "Backup Operators"

echo Allow log on through Remote Desktop Services

ntrights +r SeRemoteInteractiveLogonRight -u "Administrators"
ntrights +r SeRemoteInteractiveLogonRight -u "Remote Desktop Users"

echo Back up files and directories

ntrights +r SeBackupPrivilege -u "Administrators"

ntrights -r SeBackupPrivilege -u "Backup Operators"

echo Change system time

ntrights +r SeSystemtimePrivilege -u "Administrators"
ntrights +r SeSystemtimePrivilege -u "LOCAL SERVICE"

echo Change the time zone

ntrights +r SeTimeZonePrivilege -u "Administrators"
ntrights +r SeTimeZonePrivilege -u "LOCAL SERVICE"
ntrights +r SeTimeZonePrivilege -u "Users"

echo Create a page file

ntrights +r SeCreatePagefilePrivilege -u "Administrators"

echo Create global objects

ntrights +r SeCreateGlobalPrivilege -u "Administrators"
ntrights +r SeCreateGlobalPrivilege -u "LOCAL SERVICE"
ntrights +r SeCreateGlobalPrivilege -u "NETWORK SERVICE"
ntrights +r SeCreateGlobalPrivilege -u "SERVICE"

echo Create symbolic links

ntrights +r SeCreateSymbolicLinkPrivilege -u "Administrators"

echo Debug Programs  

ntrights +r SeDebugPrivilege -u "Administrators"

echo Deny access to this computer from the network  

ntrights +r SeDenyNetworkLogonRight -u "Guest"
ntrights +r SeDenyNetworkLogonRight -u "Local account"

echo Deny log on as a batch job 

ntrights +r SeDenyBatchLogonRight -u "Guest"

echo Deny log on as a service 

ntrights +r SeDenyServiceLogonRight -u "Guest"

echo Deny log on locally    

ntrights +r SeDenyInteractiveLogonRight -u "Guest"

echo Deny log on through Remote Desktop Services

ntrights +r SeDenyRemoteInteractiveLogonRight -u "Guest"
ntrights +r SeDenyRemoteInteractiveLogonRight -u "Local account"

echo Force shutdown from a remote system

ntrights +r SeRemoteShutdownPrivilege -u "Administrators"

echo Generate security audits

ntrights +r SeAuditPrivilege -u "LOCAL SERVICE"
ntrights +r SeAuditPrivilege -u "NETWORK SERVICE"

echo Impersonate a client after authentication 

ntrights +r SeImpersonatePrivilege -u "Administrators"
ntrights +r SeImpersonatePrivilege -u "LOCAL SERVICE"
ntrights +r SeImpersonatePrivilege -u "NETWORK SERVICE"
ntrights +r SeImpersonatePrivilege -u "SERVICE"

echo Increase scheduling priority

ntrights +r SeIncreaseBasePriorityPrivilege -u "Administrators"

ntrights -r SeIncreaseBasePriorityPrivilege -u "Window Manager\Window Manager Group"

echo Load and unload device drivers  

ntrights +r SeLoadDriverPrivilege -u "Administrators"

echo Log on as a batch job

ntrights +r SeBatchLogonRight -u "Administrators"

ntrights -r SeBatchLogonRight -u "Backup Operators"
ntrights -r SeBatchLogonRight -u "Performance Log Users"

echo Log on as a service

ntrights -r SeServiceLogonRight -u "NT SERVICE\ALL SERVICES"

echo Manage auditing and security log

ntrights +r SeSecurityPrivilege -u "Administrators"

echo Modify firmware environment values

ntrights +r SeSystemEnvironmentPrivilege -u "Administrators"

echo Perform volume maintenence tasks

ntrights +r SeManageVolumePrivilege -u "Administrators"

echo Profile single process

ntrights +r SeProfileSingleProcessPrivilege -u "Administrators"

echo Perform system performance  

ntrights +r SeSystemProfilePrivilege -u "Administrators"
ntrights +r SeSystemProfilePrivilege -u "NT SERVICE\WdiServiceHost"

echo Replicate a process level token     

ntrights +r SeAssignPrimaryTokenPrivilege -u "LOCAL SERVICE"
ntrights +r SeAssignPrimaryTokenPrivilege -u "NETWORK SERVICE"

echo Restore files and directories

ntrights +r SeRestorePrivilege -u "Administrators"

ntrights -r SeRestorePrivilege -u "Backup Operators"

echo Shutdown the system

ntrights +r SeShutdownPrivilege -u "Administrators"
ntrights +r SeShutdownPrivilege -u "Users"

ntrights -r SeShutdownPrivilege -u "Backup Operators"


echo Take ownership of file or other objects

ntrights +r SeTakeOwnershipPrivilege -u "Administrators"

echo REMEMBER TO CHECK FOR SUSPICIOUS PERMISSIONS AFTER THIS SCRIPT HAS FINISHED, THIS IS ONLY FOR BASIC DEFAULT HARDENING

pause