@echo

title Stopping Bad Services

sc stop tlntsvr
sc config tlntsvr start= disabled
sc stop snmptrap
sc config snmptrap start= disabled
sc stop ssdpsrv
sc config ssdpsrv start= disabled
sc stop termservice
sc config termservice start= disabled
sc stop sessionenv
sc config sessionenv start= disabled
sc stop remoteregistry
sc config remoteregistry start= disabled
sc stop msftpsvc
sc config msftpsvc start= disabled
sc stop Messenger
sc config Messenger start= disabled
sc stop upnphos
sc config upnphos start= disabled
sc stop WAS
sc config WAS start= disabled
sc stop mnmsrvc
sc config mnmsrvc start= disabled
sc stop NetTcpPortSharing
sc config NetTcpPortSharing start= disabled
sc stop RasMan
sc config RasMan start= disabled
sc stop TabletInputService
sc config TabletInputService start= disabled
sc stop RpcSs
sc config RpcSs start= disabled
sc stop SENS
sc config SENS start= disabled
sc stop EventSystem
sc config EventSystem start= disabled
sc stop XblAuthManager
sc config XblAuthManager start= disabled
sc stop RemoteAccess
sc config RemoteAccess start= disabled
sc stop XblGameSave
sc config XblGameSave start= disabled
sc stop XboxGipSvc
sc config XboxGipSvc start= disabled
sc stop xboxgip
sc config xboxgip start= disabled
sc stop xbgm
sc config xbgm start= disabled
sc stop SysMain
sc config SysMain start= disabled
sc stop seclogon
sc config seclogon start= disabled
sc stop TapiSrv
sc config TapiSrv start= disabled
sc stop p2pimsvc
sc config p2pimsvc start= disabled
sc stop simptcp
sc config simptcp start= disabled
sc stop fax
sc config fax start= disabled
sc stop Msftpsvc
sc config Msftpsvc start= disabled
sc stop iprip
sc config iprip start= disabled
sc stop ftpsvc
sc config ftpsvc start= disabled
sc stop RasAuto
sc config RasAuto start= disabled
sc stop W3svc
sc config W3svc start= disabled
sc stop Smtpsvc
sc config Smtpsvc start= disabled
sc stop Dfs
sc config Dfs start= disabled
sc stop TrkWks
sc config TrkWks start= disabled
sc stop MSDTC
sc config MSDTC start= disabled
sc stop ERSvc
sc config ERSvc start= disabled
sc stop NtFrs
sc config NtFrs start= disabled
sc stop Iisadmin
sc config Iisadmin start= disabled
sc stop IsmServ
sc config IsmServ start= disabled
sc stop WmdmPmSN
sc config WmdmPmSN start= disabled
sc stop helpsvc
sc config helpsvc start= disabled
sc stop Spooler
sc config Spooler start= disabled
sc stop RDSessMgr
sc config RDSessMgr start= disabled
sc stop RSoPProv
sc config RSoPProv start= disabled
sc stop SCardSvr
sc config SCardSvr start= disabled
sc stop lanmanserver
sc config lanmanserver start= disabled
sc stop Sacsvr
sc config Sacsvr start= disabled
sc stop TermService
sc config TermService start= disabled
sc stop uploadmgr
sc config uploadmgr start= disabled
sc stop VDS
sc config VDS start= disabled
sc stop VSS
sc config VSS start= disabled
sc stop WINS
sc config WINS start= disabled
sc stop CscService
sc config CscService start= disabled
sc stop hidserv
sc config hidserv start= disabled
sc stop IPBusEnum
sc config IPBusEnum start= disabled
sc stop PolicyAgent
sc config PolicyAgent start= disabled
sc stop SharedAccess
sc config SharedAccess start= disabled
sc stop SSDPSRV
sc config SSDPSRV start= disabled
sc stop Themes
sc config Themes start= disabled
sc stop upnphost
sc config upnphost start= disabled
sc stop nfssvc
sc config nfssvc start= disabled
sc stop nfsclnt
sc config nfsclnt start= disabled
sc stop MSSQLServerADHelper
sc config MSSQLServerADHelper start= disabled
sc stop SharedAccess
sc config SharedAccess start= disabled
sc stop UmRdpService
sc config UmRdpService start= disabled
sc stop SessionEnv
sc config SessionEnv start= disabled
sc stop Server
sc config Server start= disabled
sc stop TeamViewer
sc config TeamViewer start= disabled
sc stop TeamViewer7
sc config start= disabled
sc stop HomeGroupListener
sc config HomeGroupListener start= disabled
sc stop HomeGroupProvider
sc config HomeGroupProvider start= disabled
sc stop AxInstSV
sc config AXInstSV start= disabled
sc stop Netlogon
sc config Netlogon start= disabled
sc stop lltdsvc
sc config lltdsvc start= disabled
sc stop iphlpsvc
sc config iphlpsvc start= disabled
sc stop AdobeARMservice
sc config AdobeARMservice start= disabled

title Making Sure the Wrong Services arent disabled. These services are fine.

sc start wuauserv
sc config wuauserv start= auto
sc start EventLog
sc config EventLog start= auto
sc start MpsSvc
sc config MpsSvc start= auto
sc start WinDefend
sc config WinDefend start= auto
sc start WdNisSvc
sc config WdNisSvc start= auto
sc start Sense
sc config Sense start= auto
sc start Schedule
sc config Schedule start= auto
sc start SCardSvr
sc config SCardSvr start= auto
sc start ScDeviceEnum
sc config ScDeviceEnum start= auto
sc start SCPolicySvc
sc config SCPolicySvc start= auto
sc start wscsvc
sc config wscsvc start= auto

pause