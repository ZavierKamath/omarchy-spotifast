# Spotifast for Omarchy

Click the waveform icon to see the current song, artist and cover art. The popup has previous, play/pause and next buttons, plus a volume slider. It controls Spotifast only, even when a browser or another music player is playing audio.

The icon uses the Omarchy bar's foreground color and icon size. Changing themes updates the icon automatically.

## Install

You'll need Omarchy with shell plugin support and Spotifast for Linux. To launch Spotifast from the widget, you'll also need `gtk-launch` and a `spotifast.desktop` entry.

```sh
omarchy plugin add https://github.com/ZavierKamath/omarchy-spotifast.git --enable
```

Choose the right section when prompted. To place it immediately before the speaker icon:

```sh
omarchy bar move zav.spotifast --before omarchy.audio
```

## Controls

- **Click** to toggle the player. If Spotifast isn't running, click to launch it.
- **Middle-click** to play or pause without opening the popup.
- **Scroll** over the icon to change Spotifast's volume in 5% steps. System volume stays unchanged.

The widget talks to `org.mpris.MediaPlayer2.spotifast` over the session bus. It loads cover art from `i.scdn.co` while the popup is visible. It doesn't need Spotify credentials or `playerctl`.

## Remove

```sh
omarchy plugin remove zav.spotifast
```
