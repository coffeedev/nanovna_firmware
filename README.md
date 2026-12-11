# NanoVNA Firmware – Required Software

## PREPARATION

1. Put the NanoVNA-H4 into DFU mode.
2. Connect it to the Windows PC by USB.
3. Open Command Prompt or PowerShell in the folder containing dfu-util.exe and NanoVNA-H4_DT-1.0X.bin.
4. Download the dfu-util tool
5. Check Dfu Device: dfu-util -l
6. Expected device ID: 0483:df11 (**Will change for NanoVNA-H or other version, please verify**)
7. Back Up The Existing 256 KB FLASH
	- dfu-util -d 0483:df11 -a 0 -s 0x08000000:262144 -U h4-backup.bin
	- This saves the existing flash contents to h4-backup.bin. Keep this backup somewhere safe.
8. Keep h4-backup.bin in case you need to restore the previous firmware.
9. The backup command reads the full 256 KB flash; keep the resulting file safe.

## 1. GitHub Repository for Batch Files

- **Repository:** [nanovna_firmware](https://github.com/coffeedev/nanovna_firmware)
- Download the required batch files.
- **Note:** You might need to edit the batch files if the firmware version number has changed.

## 2. DFU-UTIL

- **Official Downloads:** https://dfu-util.sourceforge.net/releases/
- **Download:** [dfu-util-0.9-win64.zip](https://dfu-util.sourceforge.net/releases/dfu-util-0.9-win64.zip)

## 3. NanoVNA Original Firmware

- **GitHub Releases:** [NanoVNA-D Releases](https://github.com/DiSlord/NanoVNA-D/releases)

Download the appropriate firmware for your NanoVNA model:

| Model | Display Size | Firmware Download |
|---|---|---|
| NanoVNA-H | 2.8" | [NanoVNA.H.v1.2.46.bin](https://github.com/DiSlord/NanoVNA-D/releases/download/v1.2.46/NanoVNA.H.v1.2.46.bin) |
| NanoVNA-H4 | 4.0" | [NanoVNA.H4.v1.2.46.bin](https://github.com/DiSlord/NanoVNA-D/releases/download/v1.2.46/NanoVNA.H4.v1.2.46.bin) |

## 4. DudeTested DipStick Firmware for NanoVNA-H4 - Various Versions

- **Releases:** [Releases](https://github.com/HamRadioDude/NanoVNA-DipStick/releases)
- **Firmware:** [DudeTested DipStick DT-1.09](https://github.com/HamRadioDude/NanoVNA-DipStick/releases/tag/DT-1.09)
- **Download:** [NanoVNA-H4_DT-1.09.bin](https://github.com/HamRadioDude/NanoVNA-DipStick/releases/download/DT-1.09/NanoVNA-H4_DT-1.09.bin)

## 5. DudeTested DipStick Lite Firmware for NanoVNA-H - Various Versions

⚠️ **Warning:** This firmware is experimental. Use it at your own risk.

- **Releases:** [Releases](https://github.com/HamRadioDude/NanoVNA-DipStick/releases)
- **Firmware:** [DudeTested DipStick Lite 0.11](https://github.com/HamRadioDude/NanoVNA-DipStick/releases/tag/lite-0.11)
- **Download:** [NanoVNA-H_DipStick-Lite-0.11.bin](https://github.com/HamRadioDude/NanoVNA-DipStick/releases/download/lite-0.11/NanoVNA-H_DipStick-Lite-0.11.bin)

---



**Note:** Always ensure that you download the firmware corresponding to your exact NanoVNA hardware model.