@echo

# Scripts to Set Up Password Policies and Lockout Policies

title Setting Up Password Policies

net accounts /MINPWLEN:1
net accounts /MAXPWAGE:60
net accounts /MINPWLEN:10
net accounts /UNIQUEPW:24

echo REMEMBER TO ENABLE COMPLEXTIY REQUIREMENTS AND REVERSE ENCRYPTION USING MMC	

title Account Lockout Policy

net accounts /lockoutthreshold:10
net accounts /lockoutduration:30
net accounts /lockoutwindow:30

title Enable Firewall And Setting Up Rules

netsh advfirewall set allprofiles state on
netsh advfirewall firewall set rule name="Remote Assistance (DCOM-In)" new enable=no 
netsh advfirewall firewall set rule name="Remote Assistance (PNRP-In)" new enable=no 
netsh advfirewall firewall set rule name="Remote Assistance (RA Server TCP-In)" new enable=no 
netsh advfirewall firewall set rule name="Remote Assistance (SSDP TCP-In)" new enable=no 
netsh advfirewall firewall set rule name="Remote Assistance (SSDP UDP-In)" new enable=no 
netsh advfirewall firewall set rule name="Remote Assistance (TCP-In)" new enable=no 
netsh advfirewall firewall set rule name="Telnet Server" new enable=no 
netsh advfirewall firewall set rule name="netcat" new enable=no

echo REMEMBER TO ENABLE ALL WINDOWS DEFENDER SETTINGS

pause