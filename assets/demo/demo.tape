# V2raySetup demo, recorded with VHS (https://github.com/charmbracelet/vhs).
#
# This records the real interface in --dry-run mode and answers "No" at the
# review step, so nothing is installed. Run it from the repository root in a
# container without network access:
#
#   docker run --rm --network none -v "$PWD:/vhs" ghcr.io/charmbracelet/vhs assets/demo/demo.tape
#
# 203.0.113.10 and vpn.example.com are reserved for documentation.

Output assets/demo/v2raysetup-demo.gif

Require bash

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 18
Set Width 1200
Set Height 750
Set Padding 24
Set WindowBar Colorful
Set Framerate 20
Set TypingSpeed 60ms
Set CursorBlink false
Set Theme { "name": "V2raySetup", "background": "#0D1117", "foreground": "#F0F6FC", "cursor": "#3FB950", "selection": "#264F78", "black": "#484F58", "red": "#FF7B72", "green": "#3FB950", "yellow": "#D29922", "blue": "#58A6FF", "magenta": "#BC8CFF", "cyan": "#39C5CF", "white": "#B1BAC4", "brightBlack": "#6E7681", "brightRed": "#FFA198", "brightGreen": "#56D364", "brightYellow": "#E3B341", "brightBlue": "#79C0FF", "brightMagenta": "#D2A8FF", "brightCyan": "#56D4DD", "brightWhite": "#FFFFFF" }

# Hidden setup: use this checkout as the v2raysetup command.
Hide
Type "export PUBLIC_IP=203.0.113.10 V2S_OFFLINE=1 V2S_LOG=/tmp/v2raysetup.log PS1='$ '" Enter
Type "v2raysetup() { bash /vhs/v2raysetup.sh $@; }; clear" Enter
Sleep 500ms
Show

# Welcome screen and main menu
Sleep 400ms
Type "v2raysetup --dry-run"
Sleep 300ms
Enter
Wait+Screen /8\. Exit/
Sleep 1500ms
Down@250ms 3
Sleep 300ms
Up@200ms 3
Sleep 300ms
Enter

# Browse the panels, then jump back to the first one
Wait+Screen /13\. x-ui/
Sleep 1200ms
Down@350ms 6
Sleep 900ms
Type "1"
Sleep 500ms
Screenshot assets/demo/preview.png
Sleep 400ms
Enter

# Panel version, domain and SSL method
Wait+Screen /Version to install/
Sleep 500ms
Enter
Wait+Screen /Domain for the panel/
Sleep 300ms
Type "vpn.example.com"
Sleep 200ms
Enter
Wait+Screen /How should we get/
Sleep 700ms
Down@300ms 1
Up@300ms 1
Enter
Wait+Screen /E-mail for/
Sleep 300ms
Enter

# Iran filtering options
Wait+Screen /Iran IP bypass/
Sleep 700ms
Down@250ms 2
Space
Sleep 500ms
Enter
Wait+Screen /must still reach/
Sleep 300ms
Enter

# Firewall and tuning
Wait+Screen /Server preparation/
Sleep 1200ms
Enter
Wait+Screen /Extra inbound ports/
Sleep 300ms
Type "8443"
Sleep 200ms
Enter

# Review the plan and decline it
Wait+Screen /Start the installation/
Sleep 2500ms
Type "n"
Sleep 2500ms
