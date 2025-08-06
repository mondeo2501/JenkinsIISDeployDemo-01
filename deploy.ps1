param (
    [string]$sourcePath = "published",
    [string]$iisPath = "C:\inetpub\wwwroot\JenkinsDemoApp"
)

if (!(Test-Path -Path $iisPath)) {
    New-Item -ItemType Directory -Force -Path $iisPath
}

Copy-Item -Path "$sourcePath\*" -Destination $iisPath -Recurse -Force

Write-Host "Deployment completed to IIS folder: $iisPath"