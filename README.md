# Antigravity IDE Installer & Updater

Automated installer and updater script for Antigravity IDE on Linux systems.

Since Google does not offer a streamlined auto-update process or official package repository for Linux, updating Antigravity IDE manually can be tedious. This script simplifies both initial setup and ongoing updates: it automatically retrieves the latest release, installs or upgrades the application files in `/opt/antigravity-ide`, configures system permissions, and maintains binary symlinks and desktop launcher shortcuts.

## Prerequisites

* Linux x86_64
* curl
* tar
* Root or sudo access

## Installation & Updating

To **install** Antigravity IDE or **update** an existing installation to the latest version:

1. Set executable permissions on the script:

```bash
chmod +x install_antigravity-ide.sh
```

2. Run the script:

```bash
sudo ./install_antigravity-ide.sh
```

The script automatically fetches the latest build from the official download page, updates the files in `/opt/antigravity-ide`, configures `chrome-sandbox` permissions, creates a system binary symlink at `/usr/local/bin/antigravity-ide`, and adds a desktop entry at `/usr/share/applications/antigravity-ide.desktop`.

> **Note:** To update Antigravity IDE whenever a new version is released, simply run `sudo ./install_antigravity-ide.sh` again.

## Running the Application

You can launch Antigravity IDE from your desktop application launcher or run the system command in your terminal:

```bash
antigravity-ide
```

Alternatively, launch the application directly from `/opt/antigravity-ide`:

```bash
/opt/antigravity-ide/antigravity-ide
```

## Uninstallation

To remove the application and associated files:

1. Delete the installation directory:

```bash
sudo rm -rf /opt/antigravity-ide
```

2. Remove the system binary symlink:

```bash
sudo rm -f /usr/local/bin/antigravity-ide
```

3. Remove the desktop entry:

```bash
sudo rm -f /usr/share/applications/antigravity-ide.desktop
```

4. Remove user application data and configuration files:

```bash
rm -rf ~/.config/Antigravity-ide
rm -rf ~/.local/share/antigravity-ide
rm -rf ~/.gemini/antigravity-ide
```
