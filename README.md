# Zaphyre SDDM

A modern and clean SDDM login theme written with QML **(Qt6)**.

![SDDM screenshot preview](screenshots/preview.png)

## 1. Prerequisites
- SDDM and Qt6
- qml6-module-qtquick
- qml6-module-qtquick-controls
- qml6-module-qtquick-layouts
- qml6-module-qt5compat-graphicaleffects
- qt6-declarative-dev-tools

## 2. Installation

### Option A. Run Script
```bash
git clone https://github.com/JacobEscoto/zaphyre-sddm.git zaphyre-sddm
cd zaphyre-sddm
sudo ./install.sh     # This script automatically install missing dependencies.
```

### Option B. Manual installation

>[!WARNING]
> Ensure you have [essential dependencies](#1-prerequisites) installed.

```bash
git clone https://github.com/JacobEscoto/zaphyre-sddm.git zaphyre-sddm
cd zaphyre-sddm
sudo mkdir -p /usr/share/sddm/themes/zaphyre/
sudo cp -r . /usr/share/sddm/themes/zaphyre/
```

Then activate the theme by creating `/etc/sddm.conf.d/theme.conf`:

```ini
[Theme]
Current=zaphyre
```

## 3. Customization

This theme is highly customizable, from the background image to the color palette
