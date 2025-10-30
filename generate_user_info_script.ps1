# PowerShell脚本：生成一个随机命名的PowerShell脚本，用于获取当前用户信息

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 定义获取用户信息的脚本内容
$userInfoScriptContent = @'
# 获取当前用户信息的PowerShell脚本

# 获取当前Windows用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

# 创建用户信息哈希表
$userDetails = @{
    Name = $currentUser.Name
    AuthenticationType = $currentUserPrincipal.Identity.AuthenticationType
    IsAdministrator = $currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
    UserPrincipalName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    HomeDirectory = $env:USERPROFILE
    ComputerName = $env:COMPUTERNAME
    LocalTimestamp = Get-Date
}

# 输出用户详细信息
Write-Host "当前用户信息：" -ForegroundColor Green
$userDetails | Format-List

# 将用户信息保存到文件
$outputPath = "CurrentUserDetails_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$userDetails | Out-File -FilePath $outputPath -Encoding UTF8
Write-Host "用户信息已保存到: $outputPath" -ForegroundColor Yellow
'@

# 将脚本内容写入随机命名的.ps1文件
$userInfoScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "已创建随机命名的PowerShell脚本: $randomFileName" -ForegroundColor Green
Write-Host "该脚本包含获取当前用户信息的功能" -ForegroundColor Yellow