# Windows Download Bloat Cleaner

A small PowerShell script that cleans leftover `.exe`, `.msi` and `.torrent` files from your Downloads folder.

## Features
- Detects your Downloads folder automatically
- Searches subfolders too
- Lists the files and asks for confirmation before deleting

## Usage
```powershell
.\Win_Download_Bloat_Cleaner.ps1
```

To scan a different folder:
```powershell
.\Win_Download_Bloat_Cleaner.ps1 -folder "D:\MyFolder"
```
### Warning
Files are **permanently deleted** (not moved to the Recycle Bin), including matching files in subfolders, such as portable apps and games. Review the list before pressing `Y`.


<img width="926" height="502" alt="Screenshot 2026-12-30 081028" src="https://github.com/user-attachments/assets/6771601f-4ac3-41a4-93ac-ba005fb960b0" />
