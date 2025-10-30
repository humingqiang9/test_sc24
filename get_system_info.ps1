function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        TotalPhysicalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance Win32_Processor).Name -join ", "
        TotalVisibleMemorySize = (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-CimInstance Win32_OperatingSystem).LocalDateTime
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_$(Get-Random).txt"
    
    # Converte as informações para string e salva no arquivo
    $output = ""
    foreach ($key in $systemInfo.Keys) {
        $output += "$key`: $($systemInfo[$key])`n"
    }
    
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    
    # Retorna o caminho do arquivo criado
    return $randomFileName
}

# Chama a função
Get-SystemInfo