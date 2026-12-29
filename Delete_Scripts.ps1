$folder = "F:\Download"
$files = Get-ChildItem -Path $folder | Where-Object {$_.Extension -in ".exe", ".msi", ".torrent"}


Write-Output $files 
#$answer = Read-Host "Y To Confirm , N To Cancel:"

while ($answer -notin @('Y','y','N','n')){
    $answer = Read-Host "
    Select (Y/N) Y To Confirm , N To Cancel "
    if($answer -in 'y','Y'){
        #Remove-Item -LiteralPath $file.FullName 
        Write-Host '
        Seccessfuly !' -ForegroundColor green
    }
    elseif($answer -in 'N','n'){
        #Remove-Item -LiteralPath $file.FullName 
        Write-Host "
        Canceled" -ForegroundColor red  
    }

  
}

# do {
#     $answer = Read-Host "Delete these files? (Y/N)"

#     if ($answer -in 'Y','y') {
#         foreach ($file in $files) {
#             Remove-Item -LiteralPath $file.FullName
#         }
#         Write-Host "delete done !" -ForegroundColor Green
#     }
#     elseif ($answer -in 'N','n') {
#         Write-Host "Cancel" -ForegroundColor Red
#     }
# } while ($answer -notin 'Y','y','N','n')