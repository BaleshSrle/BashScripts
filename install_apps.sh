#!/bin/bash

draw_line() {
    local cols
    cols=$(tput cols 2>/dev/null || echo 90)
    printf '%*s\n' "$cols" '' | tr ' ' '='
}
ARCH=("$(dpkg --print-architecture)" "$(uname -s)" "$(uname -m)")
EXT=("deb" "sh" "tar.gz")

cd /tmp || exit


# shellcheck disable=SC1091

if [ -f /etc/os-release ]; then
	. /etc/os-release
fi

draw_line
echo -e "		Application Installer for $PRETTY_NAME $DESKTOP_SESSION		"
draw_line
echo "Select applications that you want to download and install:"
options=(
    "1. Bitwarden Desktop App"
    "2. Discord"
    "3. Signal"
    "4. Slack"
    "5. Telegram Desktop"
    "6. Viber for Desktop"
    "7. Webex"
    "8. Zoom Workplace"
    "9. Google Chrome"
    "10. Microsoft Edge"
    "11. Opera"
    "12. Vivaldi"
    "13. Visual Studio Code"
    "14. HeidiSQL"
    "15. SoapUI"
    "16. Katalon Studio"
    "17. Postman"
    "18. OBS Studio"
    "19. Git"
    "20. GitKraken Desktop"
    "21. AnyDesk"
    "22. TeamViewer"
    "23. MEGA Desktop App"
    "24. MEGA File Manager integration"
    "25. Rclone"
    "26. ghostwriter"
    "27. Simplenote"
    "28. WordPress Desktop App"
    "29. LibreOffice"
    "30. ONLYOFFICE"
    "31. WPS Office"
    "32. LocalSend"
    "33. ChatGPT Desktop App"
    "34. Codex CLI"
    "35. Claude Desktop"
    "36. Claude CLI"
    "37. GitHub Copilot App"
    "38. GitHub Copilot CLI"
    "39. Google Antigravity App"
    "40. Google Antigravity CLI"
    "41. OpenCode Desktop App"
    "42. OpenCode CLI"
    "43. Perplexity CLI"
    "44. draw.io Desktop App"
    "45. FileZilla"
    "46. KDE Connect"
    "47. OpenJDK 17 JRE"
    "48. Python3 Selenium"
    "49. Microsoft TrueType Font install"
    "50. Whois"
    "51. Enable NumLock"
    "52. Netload plugin for Xfce4"
    "53. WaveLAN plugin for Xfce4"
    "54. Wireshark"
    "55. OpenSC"
    "56. Node.js"
    "57. Node.js util module"
    "58. Emote"
    "59. Spotify"
    "60. Balena Etcher"
    "61. Ventoy"
    "62. Steam"
    "63. Check and update APT and Flatpak"
    "64. Cleanup"
    "65. Reboot"
    "66. EXIT"
)

col_width=28

total=${#options[@]}
rows=$(( (total + 2) / 3 ))

for ((i=0; i<rows; i++)); do
    item1="${options[i]:-}"
    item2="${options[i + rows]:-}"
    item3="${options[i + rows * 2]:-}"

    mapfile -t lines1 < <(echo "$item1" | fold -s -w "$col_width")
    mapfile -t lines2 < <(echo "$item2" | fold -s -w "$col_width")
    mapfile -t lines3 < <(echo "$item3" | fold -s -w "$col_width")

    max_lines=${#lines1[@]}
    (( ${#lines2[@]} > max_lines )) && max_lines=${#lines2[@]}
    (( ${#lines3[@]} > max_lines )) && max_lines=${#lines3[@]}

    for ((l=0; l<max_lines; l++)); do
        l1="${lines1[l]:-}"
        l2="${lines2[l]:-}"
        l3="${lines3[l]:-}"

        printf "%-*s  %-*s  %-s\n" "$col_width" "$l1" "$col_width" "$l2" "$l3"
    done
done
draw_line
read -rp "Enter your choice [1-65]: " choice
case "$choice" in
    1)
        # URL="https://github.com/bitwarden/clients/releases/download/desktop-v2026.10.4/Bitwarden-2026.11.0-${ARCH[0]}.deb"
        # FILENAME="Bitwarden-*-${ARCH[0]}.deb"
        URL="https://github.com/bitwarden/clients/releases/download/desktop-v2026.11.0/oss-Bitwarden-2026.11.0-${ARCH[0]}.deb"
        FILENAME="oss-Bitwarden-*-${ARCH[0]}.deb"
        ;;

    2)
        URL="https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/Discord.deb"
        FILENAME="Discord.deb"
        ;;

    3)
        curl https://updates.signal.org/desktop/apt/keys.asc | gpg --dearmor > signal-desktop-keyring.gpg
        cat signal-desktop-keyring.gpg | sudo tee /usr/share/keyrings/signal-desktop-keyring.gpg > /dev/null
        curl -o signal-desktop.sources https://updates.signal.org/static/desktop/apt/signal-desktop.sources
        cat signal-desktop.sources | sudo tee /etc/apt/sources.list.d/signal-desktop.sources > /dev/null
        sudo apt update && sudo apt install signal-desktop
        ;;

    4)
        URL="https://downloads.slack-edge.com/desktop-releases/linux/x64/4.53.292/slack-desktop-4.53.292-${ARCH[0]}.deb"
        FILENAME="slack-desktop-*-${ARCH[0]}.deb"
        ;;

    5)
        FLATPAK_APP="org.telegram.desktop"
        ;;

    6)
        URL="https://download.cdn.viber.com/cdn/desktop/${ARCH[0]}/viber.deb"
        FILENAME="viber.deb"
        ;;

    7)
        URL="https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb"
        FILENAME="Webex.deb"
        ;;

    8)
        URL="https://cdn.zoom.us/prod/7.2.5.6661/zoom_${ARCH[0]}.deb"
        FILENAME="zoom_${ARCH[0]}.deb"
        ;;

    9)
        URL="https://dl.google.com/linux/direct/google-chrome-stable_current_${ARCH[0]}.deb"
        FILENAME="google-chrome-stable_current_${ARCH[0]}.deb"
        ;;

    10)
        URL="https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_158.0.4370.45-1_${ARCH[0]}.deb"
        FILENAME="microsoft-edge-stable_*-1_${ARCH[0]}.deb"
        ;;

    11)
        URL="https://get.opera.com/ftp/pub/opera/desktop/141.0.6089.55/linux/opera-stable_141.0.6089.55_${ARCH[0]}.deb"
        FILENAME="opera-stable_*_${ARCH[0]}.deb"
        ;;

    12)
        URL="https://downloads.vivaldi.com/stable/vivaldi-stable_8.3.4191.52-1_${ARCH[0]}.deb"
        FILENAME="vivaldi-stable_*-1_${ARCH[0]}.deb"
        ;;

    13)
        URL="https://vscode.download.prss.microsoft.com/dbazure/download/stable/fd90a6deb021003d28f232fd2199a70348aa3d28/code_1.149.0-1796167719_${ARCH[0]}.deb"
        FILENAME="code_*-*_${ARCH[0]}.deb"
        ;;

    14)
        URL="https://github.com/HeidiSQL/HeidiSQL/releases/latest/download/heidisql_12.22_${ARCH[0]}.deb"
        FILENAME="heidisql_*_${ARCH[0]}.deb"
        ;;

    15)
        wget -P ./ --https-only -4 --no-cache --no-cookies "https://dl.eviware.com/soapuios/5.10.1/SoapUI-x64-5.10.1.sh" ; chmod +x ./SoapUI-x64-*.sh ; sh ./SoapUI-x64-*.sh 
        ;;

    16)
        katalon_archive="Katalon_Studio_Free_${ARCH[1]}_64-9.7.6.tar.gz"
        katalon_dir="Katalon_Studio_Free_${ARCH[1]}_64-9.7.6"
        wget -P ./ --https-only -4 --no-cache --no-cookies "https://github.com/katalon-studio/katalon-studio/releases/download/free-v9.7.6/$katalon_archive" ; tar -xzf "$katalon_archive" -C "$HOME" ; mv "$HOME/$katalon_dir" "$HOME/KatalonStudio" ; rm -v -- "$katalon_archive"
        ;;

    17)
        postman_archive="postman.tar.gz"
        
        wget -P ./ --https-only -4 --no-cache --no-cookies "https://dl.pstmn.io/download/latest/linux_64" -O "$postman_archive" ; tar zxf "$postman_archive" -C "$HOME" ; rm -v -- "$postman_archive"
        ;;

    18)
        PPA="obsproject/obs-studio"
        PPA_PACKAGE="obs-studio"
        ;;

    19)
        PPA="git-core/ppa"
        PPA_PACKAGE="git"
        ;;

    20)
        URL="https://api.gitkraken.dev/releases/production/linux/x64/active/gitkraken-${ARCH[0]}.deb"
        FILENAME="gitkraken-${ARCH[0]}.deb"
        ;;

    21)
        sudo apt update ; sudo apt install ca-certificates curl apt-transport-https ; sudo install -m 0755 -d /etc/apt/keyrings ; sudo curl -fsSL https://keys.anydesk.com/repos/DEB-GPG-KEY -o /etc/apt/keyrings/keys.anydesk.com.asc ; sudo chmod a+r /etc/apt/keyrings/keys.anydesk.com.asc ; echo "deb [signed-by=/etc/apt/keyrings/keys.anydesk.com.asc] https://deb.anydesk.com all main" | sudo tee /etc/apt/sources.list.d/anydesk-stable.list > /dev/null ; sudo apt update ; sudo apt install anydesk
        ;;

    22)
        URL="https://download.teamviewer.com/download/linux/teamviewer_${ARCH[0]}.deb"
        FILENAME="teamviewer_${ARCH[0]}.deb"
        ;;

    23)
        URL="https://mega.nz/linux/repo/xUbuntu_24.04/${ARCH[0]}/megasync-xUbuntu_24.04_${ARCH[0]}.deb"
        FILENAME="megasync-xUbuntu_*_${ARCH[0]}.deb"
        ;;

    24)
        URL="https://mega.nz/linux/repo/xUbuntu_24.04/${ARCH[0]}/thunar-megasync-xUbuntu_24.04_${ARCH[0]}.deb"
        FILENAME="thunar-megasync-xUbuntu_*_${ARCH[0]}.deb"
        ;;

    25)
        sudo -v ; curl https://rclone.org/install.sh | sudo bash
        ;;

    26)
        PACKAGE="ghostwriter"
        ;;

    27)
        URL="https://github.com/Automattic/simplenote-electron/releases/latest/download/Simplenote-linux-2.27.2-${ARCH[0]}.deb"
        FILENAME="Simplenote-linux-*-${ARCH[0]}.deb"
        ;;

    28)
        URL="https://github.com/Automattic/wp-desktop/releases/latest/download/wordpress.com-linux-deb-8.2.6.deb"
        FILENAME="wordpress.com-linux-deb-*.deb"
        ;;

    29)
        lo_url="https://download.documentfoundation.org/libreoffice/stable/26.8.3/deb/${ARCH[2]}"       
        lo_main_archive="LibreOffice_26.8.3_${ARCH[1]}_x86-64_deb.tar.gz"       
        lo_main_dir="LibreOffice_26.8.3.1_${ARCH[1]}_x86-64_deb"       
        lo_lang_archive="LibreOffice_26.8.3_${ARCH[1]}_x86-64_deb_langpack_sr.tar.gz"
        lo_lang_dir="${lo_main_dir}_langpack_sr"
        wget -P ./ --https-only -4 --no-cache --no-cookies "$lo_url/$lo_main_archive" ; wget -P ./ --https-only -4 --no-cache --no-cookies "$lo_url/$lo_lang_archive" ; tar zxvf "$lo_main_archive" ; tar zxvf "$lo_lang_archive"

        shopt -s nullglob
        lang_debs=( "$lo_lang_dir"/DEBS/* )
        all_debs=( "$lo_main_dir"/DEBS/*.deb )
        shopt -u nullglob

        if (( ${#lang_debs[@]} == 0 )); then
            echo "No LibreOffice language-pack files found." >&2
            exit 1
        fi

        if (( ${#all_debs[@]} == 0 )); then
            echo "No LibreOffice Debian packages found." >&2
            exit 1
        fi
        
        mv -- "${lang_debs[@]}" "$lo_main_dir/DEBS"
        
        sudo dpkg -i "${all_debs[@]}"
        
        rm -rf -- "$lo_lang_dir" "$lo_main_dir" "$lo_main_archive" "$lo_lang_archive"
        ;;

    30)
        URL="https://github.com/ONLYOFFICE/DesktopEditors/releases/latest/download/onlyoffice-desktopeditors_${ARCH[0]}.deb"
        FILENAME="onlyoffice-desktopeditors_${ARCH[0]}.deb"
        ;;

    31)
        URL="https://wdl1.pcfg.cache.wpscdn.com/wpsdl/wpsoffice/download/linux/wps-office.deb"
        FILENAME="wps-office.deb"
        ;;

    32)
        URL="https://github.com/localsend/localsend/releases/latest/download/LocalSend-1.19.0-linux-x86-64.deb"
        FILENAME="LocalSend-*-linux-x86-64.deb"
        ;;

    33)
        URL="https://persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_${ARCH[0]}.deb"
        FILENAME="chatgpt_${ARCH[0]}.deb" ;;

    34)
        curl -fsSL https://chatgpt.com/codex/install.sh | sh
        ;;

    35) 
        curl -fLO "https://downloads.claude.ai/claude-desktop/apt/stable/$(curl -s "https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-${ARCH[0]}/Packages" | grep '^Filename: pool/main/c/claude-desktop/claude-desktop_' | sort -V | tail -n 1 | cut -d' ' -f2)" ; sudo apt install ./claude-desktop_*.deb
        ;;

    36)
        curl -fsSL https://claude.ai/install.sh | bash
        ;;

    37)
        URL="https://github.com/github/app/releases/latest/download/GitHub-Copilot-linux-x64.deb"
        FILENAME="GitHub-Copilot-linux-x64.deb"
        ;;

    38)
        curl -fsSL https://gh.io/copilot-install | bash
        ;;

    39)
        antigravity_archive="Antigravity.tar.gz"
        antigravity_dir="Antigravity-x64"

        wget -P ./ --https-only -4 --no-cache --no-cookies "https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-67129852683878400/linux-x64/$antigravity_archive" ; tar -xzf "$antigravity_archive" -C "$HOME" ; sudo mv "$HOME/$antigravity_dir" "$HOME/Antigravity" ; rm -v -- "$antigravity_archive"
        ;;

    40)
        curl -fsSL https://antigravity.google/cli/install.sh | bash
        ;;

    41)
        URL="https://opencode.ai/update/api/latest/desktop/opencode/opencode-desktop-linux-${ARCH[0]}.deb"
        FILENAME="opencode-desktop-linux-${ARCH[0]}.deb"
        ;;

    42)
        curl -fsSL https://opencode.ai/v2/install | bash
        ;;

    43)
        curl -fsSL https://github.com/perplexityai/perplexity-cli/releases/latest/download/install.sh | sh
        ;;

    44)
        URL="https://github.com/jgraph/drawio-desktop/releases/latest/download/drawio-${ARCH[0]}-32.7.4.deb"
        FILENAME="drawio-${ARCH[0]}-*.deb"
        ;;

	45)
        PACKAGE="filezilla"
        ;;

    46)
        PACKAGE="kdeconnect"
        ;;

    47)
        PACKAGE="openjdk-17-jre"
        ;;

    48)
        PACKAGE="python3-selenium"
        ;;

    49)
        PACKAGE="ttf-mscorefonts-installer"
        ;;

    50)
        PACKAGE="whois"
        ;;

    51)
        PACKAGE="numlockx"
        ;;

    52)
        PACKAGE="xfce4-netload-plugin"
        ;;

    53)
        PACKAGE="xfce4-wavelan-plugin"
        ;;

    54)
        PPA="wireshark-dev/stable"
        PPA_PACKAGE="wireshark"
        ;;

    55)
        PACKAGE="opensc"
        ;;

    56)
        PACKAGE="nodejs"
        ;;

    57)
        PACKAGE="node-util"
        ;;

    58)
        FLATPAK_APP="com.tomjwatson.Emote"
        ;;

    59)
        curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg ; echo "deb https://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list ; sudo apt update && sudo apt install spotify-client
        ;;

    61)
        ventoy_archive="ventoy-1.1.18-linux.tar.gz"
        ventoy_dir="ventoy-1.1.18"

        wget -P ./ --https-only -4 --no-cache --no-cookies "https://github.com/ventoy/Ventoy/releases/latest/download/$ventoy_archive" ; tar -xzf "$ventoy_archive" -C "$HOME" ; mv "$HOME/$ventoy_dir" "$HOME/Ventoy" ; rm -v -- "$ventoy_archive"
        ;;

    62)
        URL="https://cdn.fastly.steamstatic.com/client/installer/steam.deb"
        FILENAME="steam.deb"
        ;;

    63)
        sudo apt update ; sudo apt upgrade ; flatpak update
        ;;

    64)
		sudo apt autoclean ; sudo apt autopurge ; sudo apt autoremove
		for ext in "${EXT[@]}"; do
			rm -v "./"*."$ext" 2>/dev/null
		done
		;;

    65)
        sudo systemctl reboot
        ;;

    66)
        exit 0
        ;;

    *) 
        echo "Error: Invalid choice or not a direct download item."
        exit 1 

esac

if [ -n "$URL" ]; then
    if ! wget -P ./ --https-only -4 --no-cache --no-cookies "$URL"; then
        echo "Download Failed: $URL" >&2
        exit 1
    fi

    shopt -s nullglob
    mapfile -t files < <(compgen -G "./$FILENAME" || :)
    # files=( ./$FILENAME )
    shopt -u nullglob

    if (( ${#files[@]} == 0 )); then
        echo "Error: no downloaded file matches: $FILENAME" >&2
        exit 1
    elif (( ${#files[@]} > 1 )); then
        echo "Error: multiple files matches: $FILENAME" >&2
        printf '  %s\n' "${files[@]}" >&2
        exit 1
    fi

    if sudo apt install "${files[0]}"; then
        rm -v -- "${files[0]}"
    else
        echo "Instalation failed, keeping ${files[0]}" >&2
        exit 1
    fi

    # wget -P ./ --https-only -4 --no-cache --no-cookies "$URL" ; sudo apt install ./$FILENAME
elif [ -n "$PACKAGE" ]; then
	sudo apt install "$PACKAGE"
elif [ -n "$FLATPAK_APP" ]; then
	flatpak install flathub "$FLATPAK_APP"
elif [ -n "$PPA" ]; then
	sudo add-apt-repository "ppa:$PPA" ; sudo apt update ; sudo apt install "$PPA_PACKAGE"
fi 