# PowerShell script to get a detailed list of processes and save to a file with a random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = $randomName + ".txt"

# Get the detailed list of processes and save to the file
Get-Process | Select-Object Name, Id, CPU, WorkingSet, StartTime | Format-Table -AutoSize | Out-File -FilePath $fileName

Write-Host "Detailed process list saved to $fileName"