



# Getting the Downloads path by sending request to shell to find it then save it on $folder
param(
    [string]$folder = (New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path
)


# Filter all files and select installers and torrents files 
$files = Get-ChildItem -Path $folder -Recurse -File  | Where-Object {$_.Extension -in ".exe", ".msi", ".torrent"} 

# Display these files to check them before confirming deletion
Write-Output $files 
# Clear any old $answer so the script asks again
$answer = $null


if (-not $files){
    Write-Host "All files Claen" -ForegroundColor cyan 
    # It shows the Downloads folder is clean of installers and torrents 
}
else {
    # in case they exist  
    while ($answer -notin @('Y','y','N','n')){
        #Loop to check answer (input) and make sure it with correct command
        $answer = Read-Host "
        Select (Y/N) Y To Confirm , N To Cancel "
        
        # in case you confirm, delete them and report the result with a colored message 
        if($answer -in 'y','Y'){
            $files | Remove-Item 
            Write-Host '
            Seccessfuly !' -ForegroundColor green
        }
        # in case you don't, do the opposite 
        elseif($answer -in 'N','n'){
            Write-Host "
            Canceled" -ForegroundColor red  
        } 
    }
}










