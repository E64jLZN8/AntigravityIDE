# Antigravity IDE Installer

Automated installer script for Antigravity IDE on Linux systems.

## Prerequisites

* Linux x86_64
* curl
* tar
* Root or sudo access

## Installation

1. Set executable permissions on the script:

```bash
chmod +x install_antigravity-ide.sh
```

2. Run the installer:

```bash
sudo ./install_antigravity-ide.sh
```

The installer downloads the archive from the source repository, places the application files in `/opt/antigravity-ide`, configures `chrome-sandbox` permissions, creates a system binary symlink at `/usr/local/bin/antigravity-ide`, and adds a desktop entry at `/usr/share/applications/antigravity-ide.desktop`.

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
