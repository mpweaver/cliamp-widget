# CLIamp widget for Omarchy

An Omarchy Quickshell bar widget for controlling [CLIamp](https://github.com/bjarneo/cliamp). It provides previous, play/pause, and next buttons and shows the current track and artist in tooltips.

If CLIamp is not running, clicking a control opens `~/Music` in CLIamp through Ghostty. Once CLIamp exposes its MPRIS player, the widget targets that player specifically instead of controlling another media application.

## Requirements

- Omarchy with the current plugin-capable shell
- CLIamp
- Ghostty
- A Nerd Font (included with Omarchy)

## Install

```bash
omarchy plugin add https://github.com/mpweaver/cliamp-widget --enable --yes
omarchy bar move user.media-controls --section right
```

Or use the included installer:

```bash
git clone https://github.com/mpweaver/cliamp-widget
cd cliamp-widget
bash install.sh
```

## Update

```bash
omarchy plugin update user.media-controls
```

## Remove

```bash
omarchy plugin remove user.media-controls --yes
```

## License

MIT
