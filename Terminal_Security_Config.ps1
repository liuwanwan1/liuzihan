<# 
.SYNOPSIS
生产基地终端规范化与安全加固脚本
#>

# 1. 统一计算机命名 (解决问题1：建议采用“部门-员工拼音”格式)
$NewComputerName = "Workshop-ZhangSan" 
Rename-Computer -NewName $NewComputerName -Force

# 2. 用户权限降级 (解决问题4：防止滥用管理员权限带来安全隐患)
$TargetUser = "Employee" # 此处替换为实际员工账号名
# 将用户从管理员组移除
Remove-LocalGroupMember -Group "Administrators" -Member $TargetUser -ErrorAction SilentlyContinue
# 确保用户在普通Users组中
Add-LocalGroupMember -Group "Users" -Member $TargetUser -ErrorAction SilentlyContinue

# 3. 自动加入企业域环境 (解决问题4：以便后续通过域控推送杀毒软件、打补丁和下发安全策略)
$DomainName = "xudong.local"
$DomainCredential = Get-Credential
Add-Computer -DomainName $DomainName -Credential $DomainCredential -Restart -Force
