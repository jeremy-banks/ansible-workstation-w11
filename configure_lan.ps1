Set-NetConnectionProfile -NetworkCategory Private

Enable-PSRemoting -Force

Set-Item WSMan:\localhost\Service\Auth\Basic $true
Set-Item WSMan:\localhost\Service\AllowUnencrypted $true
