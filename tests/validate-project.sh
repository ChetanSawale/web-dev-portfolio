
#!/bin/bash

echo "Starting portfolio validation..."

# Check required files
files=(
    "index.html"
    "css/style.css"
    "js/main.js"
)$ProgressPreference = "SilentlyContinue"
$TerraformVersion = "1.14.3"
$ZipPath = Join-Path $env:TEMP "terraform.zip"
$ExtractPath = Join-Path $env:TEMP "terraform"

Invoke-WebRequest `
  -Uri "https://releases.hashicorp.com/terraform/$TerraformVersion/terraform_${TerraformVersion}_windows_amd64.zip" `
  -OutFile $ZipPath

Expand-Archive -Path $ZipPath -DestinationPath $ExtractPath -Force
New-Item -ItemType Directory -Path "C:\Terraform" -Force | Out-Null
Copy-Item (Join-Path $ExtractPath "terraform.exe") "C:\Terraform\terraform.exe" -Force

$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if (($CurrentPath -split ";") -notcontains "C:\Terraform") {
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$($CurrentPath.TrimEnd(';'));C:\Terraform",
        "Machine"
    )
}

& "C:\Terraform\terraform.exe" version

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "PASS: $file exists"
    else
        echo "FAIL: $file is missing"
        exit 1
    fi
done

echo "All project checks passed!"
