## Prerequisites

- Python 3.10+
- Elite Dangerous Market Connector installed
- On Windows, Powershell 3 or greater is required for the installation (both exe or ps1 installations)

## Installation
Grab the latest OS-specific release asset from [GitHub Releases](https://github.com/SweetJonnySauce/EDMC-ModernOverlay/releases/latest):

### Windows (standalone EXE)
`EDMCModernOverlay-windows-<version>.exe` 

Download the EXE and run it. You will need to accept the "Microsoft Defender SmartScreen prevented an unrecognized app from starting." warning when installing by clicking on "More info...". This will take you to the next prompt where you choose "Run Anyway".

<img width="525" height="488" alt="image" src="https://github.com/user-attachments/assets/65c2d350-0a0e-43e7-adc7-7d0ee54f0dca" />


### Windows (Powershell script)
`EDMCModernOverlay-windows_powershell-<version>.zip`

Includes `EDMCModernOverlay/`, `install_windows.ps1` so you can inspect and run the script directly, and `checksums.txt` which is used to ensure file integrity of the downloaded zip file. Extract the files and run `install_windows.ps1` in PowerShell. 

Run from a powershell prompt as `.\install_windows.ps1 -?` for more options.

### Linux (distro aware)
`EDMCModernOverlay-linux-<version>.tar.gz`

Includes `EDMCModernOverlay/`, `install_linux.sh`, the distro manifest `install_matrix.json`, and `checksums.txt` which is used to ensure file integrity of the downloaded archive file. Extract the archive and run `install_linux.sh` from the terminal. 

Run `./install_linus.sh -h` from the command line for more options. 