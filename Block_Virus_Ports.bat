@echo off
title 局域网病毒高危端口封堵脚本
echo 正在配置高级防火墙规则，切断病毒横向传播途径...

:: 开启系统防火墙
netsh advfirewall set allprofiles state on

:: 封堵135, 137, 138, 139, 445端口，阻断局域网内的异常广播和恶意感染
netsh advfirewall firewall add rule name="Block_TCP_135" protocol=TCP dir=in localport=135 action=block
netsh advfirewall firewall add rule name="Block_UDP_137" protocol=UDP dir=in localport=137 action=block
netsh advfirewall firewall add rule name="Block_UDP_138" protocol=UDP dir=in localport=138 action=block
netsh advfirewall firewall add rule name="Block_TCP_139" protocol=TCP dir=in localport=139 action=block
netsh advfirewall firewall add rule name="Block_TCP_445" protocol=TCP dir=in localport=445 action=block

echo 端口封堵完成！可开始部署防毒客户端进行全盘查杀。
pause
