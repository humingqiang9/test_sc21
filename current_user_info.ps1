# PowerShell脚本：获取当前用户信息

# 获取当前用户信息
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, WindowsInstallationType
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

# 显示用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUserPrincipal.Identity.AuthenticationType)"
Write-Host "是否为管理员: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# 更多用户详细信息
$userDetails = @{
    Name = $currentUser.Name
    AuthenticationType = $currentUserPrincipal.Identity.AuthenticationType
    IsAdministrator = $currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
    UserPrincipalName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    HomeDirectory = $env:USERPROFILE
    LocalTimestamp = Get-Date
}

# 输出用户详细信息
$userDetails | Format-List

# 保存信息到文件
$outputPath = "CurrentUserDetails_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$userDetails | Out-File -FilePath $outputPath
Write-Host "用户信息已保存到: $outputPath"