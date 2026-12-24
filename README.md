# Ventrite Cursors

A small, sharp, pure black cursor set made for dark themes. For Windows and Linux.

![All Ventrite cursors on dark, colored and white backgrounds](images/preview.png)

## Download

On the GitHub page, choose **Code > Download ZIP**, then extract the whole zip.

## Windows

**Install:** open `files for Windows` and double-click `Install.cmd`.

**Uninstall:** double-click `Uninstall.cmd` in the same folder. Your previous cursors come back.

No admin rights are needed. Windows may warn you because the file was downloaded from the internet. If it does, choose **More info > Run anyway**. The installer is plain text, so you can open `Install.cmd` and `setup.ps1` in Notepad first to see what they do.

The cursors are copied to `%LOCALAPPDATA%\Ventrite Cursors`, so you can delete the download after installing. Keep it, or download it again, if you want to uninstall.

## Linux

Open a terminal in `files for Linux`.

Install or update:

```sh
bash install.sh
```

Uninstall, and bring your previous cursors back:

```sh
bash uninstall.sh
```

Run these as your normal user, without `sudo`.

| Desktop | What happens |
| --- | --- |
| GNOME, KDE Plasma, Cinnamon, MATE, Xfce, Budgie, Unity | The cursors are turned on for you |
| LXQt and others | The files are installed, then you choose **Ventrite** in your cursor settings |

Apps that are already open may need a restart.

## License

[MIT](LICENSE)
