<div align="center">

<p><img src="images/banner.svg" width="100%" alt="Ventrite. Bored of the same old cursor? Small. Sharp. Pure black."></p>

<h3>You look at it all day, every day. It should look good.</h3>

A free cursor set for Windows and Linux, made for dark themes.

<a href="#windows"><img src="images/button-windows.svg" height="56" alt="Get it for Windows"></a>
&nbsp;
<a href="#linux"><img src="images/button-linux.svg" height="56" alt="Get it for Linux"></a>

</div>

## See it move

<p><img src="images/demo.svg" width="100%" alt="The Ventrite cursors in use: normal, link, busy, text, resize and unavailable"></p>

**Your wallpaper is perfect. Your theme is perfect. Then there's that arrow.**

Same one everyone has. Ventrite replaces it, and every other cursor with it:

- **Balanced.** A symmetrical arrow with soft corners. Once you notice, you can't go back.
- **Never lost.** Pure black with a crisp white outline, so it shows up on any background.
- **Handy.** A proper hand, with four fingers and a thumb. It points at links, and on Linux it opens to grab and closes to drag.
- **Smooth.** Loading rings that actually look good while you wait.
- **Risk-free.** Don't like it? Uninstall, and your old cursors come back.

## Meet the whole family

<p><img src="images/preview.png" width="100%" alt="All 17 Ventrite cursors, shown on dark, colored and white backgrounds"></p>

<p><img src="images/divider.svg" width="100%" alt=""></p>

## Get it

**First:** click the green **Code** button at the top of this page, choose **Download ZIP**, and extract the whole zip.

### Windows

1. Open the `files for Windows` folder.
2. Double-click `Install.cmd`.
3. Move your mouse. Enjoy.

<details>
<summary>Windows shows a warning?</summary>
<br>

That can happen with files downloaded from the internet. Choose **More info > Run anyway**.

Want to check first? Good habit. The installer is plain text, so you can open `Install.cmd` and `setup.ps1` in Notepad and see exactly what they do.

</details>

### Linux

1. Open a terminal in the `files for Linux` folder.
2. Run this, without `sudo`:

```sh
bash install.sh
```

3. Move your mouse. Enjoy.

<details>
<summary>The cursor didn't change?</summary>
<br>

- **GNOME, KDE Plasma, Cinnamon, MATE, Xfce, Budgie, Unity:** it turns on by itself. Restart apps that were already open.
- **LXQt and others:** open your cursor settings and choose **Ventrite**. On LXQt, sign out and back in afterwards.

</details>

### Changed your mind?

<details>
<summary>How to uninstall</summary>
<br>

**Windows:** double-click `Uninstall.cmd` in the `files for Windows` folder.

**Linux:** run `bash uninstall.sh` in the `files for Linux` folder.

Deleted the download? Just download it again.

</details>

<p><img src="images/divider.svg" width="100%" alt=""></p>

## For the nerds

```text
@@                       you@desktop
@@@@@                    -----------
@::::@@                  Cursor     Ventrite
@::::::@@                Color      #000000, obviously
@::::::::@@@             Outline    crisp white
@:::::::::::@@           Accent     cyan
@:::::::::::::@@@        Windows    17 cursors
@::::::::::::::::@@      Linux      27 + 139 aliases
@::::::::::::::::::@@    Spinner    48 frames, 30 fps
@::::::::::::::::::::@@  Symmetry   99.8%
@:::::::::::::::::::@@@  Admin      not needed
@:::::::::::::@@@@@@     Background nothing
@@:::::@@@@::::@@        License    MIT
@@@@@@@   @@::::@
           @@@@@@
```

Yes, that arrow is made from the real cursor file. Want more? Open these up.

<details>
<summary>Sizes and formats</summary>
<br>

| | Windows | Linux |
| --- | --- | --- |
| Format | `.cur` and `.ani` | Xcursor |
| Still cursors | 32, 48, 64, 96, 128, 256 px | 24, 32, 48, 64, 96, 128 px |
| Animated cursors | 32, 48, 64, 96, 128 px | 24, 32, 48, 64, 96, 128 px |
| Animation | 48 frames, 1.6 second loop | 48 frames, 1.6 second loop |

All of them use 32-bit color with smooth, transparent edges.

The 99.8% symmetry figure is the overlap between the 256 px arrow and its own mirror image.

</details>

<details>
<summary>What the Windows installer does</summary>
<br>

1. Saves your current cursor settings to `previous-cursors.json`.
2. Copies the cursors to `%LOCALAPPDATA%\Ventrite Cursors`.
3. Adds a **Ventrite** scheme under `HKEY_CURRENT_USER\Control Panel\Cursors` and turns it on.
4. Tells Windows to reload the cursors, so you don't need to restart.

It only changes settings for your own user account, and it doesn't download anything.

Uninstalling checks each cursor separately. If you swapped one for something else, yours stays and the rest go back to what you had. If the saved settings are missing or damaged, you get the standard Windows cursors.

</details>

<details>
<summary>What the Linux installer does</summary>
<br>

1. Unpacks to a temporary folder first, so a damaged download can't break the cursors you're using.
2. Installs the theme to `~/.local/share/icons/Ventrite`, or to `$XDG_DATA_HOME/icons` if you set it.
3. Links it from `~/.icons`, because some apps only look there. An older copy of Ventrite in that folder is replaced.
4. Remembers your current theme, then switches using your desktop's own tool: `gsettings`, `xfconf-query` or `plasma-apply-cursortheme`.

The 139 aliases cover the older names that X11, GTK and Qt apps ask for, so you don't get a random old cursor in the middle of things.

</details>

<details>
<summary>How the animations on this page work</summary>
<br>

They're plain SVG files with CSS animation, stored in [`images`](images). No scripts and no outside services.

The cursors in them are traced from the real cursor files, including all 48 spinner frames in the demo. If your system asks for reduced motion, they stay still.

</details>

<p><img src="images/finale.svg" width="100%" alt="You move it all day. Make it look good. Get Ventrite."></p>

<div align="center">

**Like it?** Give it a star, then show a friend who's still using the default arrow.

[Report a problem](https://github.com/INTE5HAR/Ventrite-cursor/issues) &nbsp;•&nbsp; [MIT License](LICENSE)

</div>
