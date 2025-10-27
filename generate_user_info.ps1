# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = if (Get-Command "whoami" -ErrorAction SilentlyContinue) { &whoami /upn 2>$null }
    SID = (New-Object System.Security.Principal.NTAccount($env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
}

# Convert to PowerShell object
$userInfoObject = New-Object PSObject -Property $currentUserInfo

# Generate random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save user information to the randomly named file
$userInfoContent = @"
# Generated User Information
`$userInfo = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    UserPrincipalName = "$($currentUserInfo.UserPrincipalName)"
    SID = "$($currentUserInfo.SID)"
    FullName = "$($currentUserInfo.FullName)"
}
"@

# Write the content to the random-named file
$userInfoContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information:"
Write-Host "Username: $($currentUserInfo.UserName)"
Write-Host "User Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer Name: $($currentUserInfo.ComputerName)"
Write-Host "Full Name: $($currentUserInfo.FullName)"
Write-Host "SID: $($currentUserInfo.SID)"
Write-Host "User Principal Name: $($currentUserInfo.UserPrincipalName)"

Write-Host "`nUser information saved to: $randomFileName"