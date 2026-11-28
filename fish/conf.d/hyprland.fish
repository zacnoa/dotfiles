if status is-login; and status is-interactive
    if test (tty)=/dev/tty1; and not set -q WAYLAND_DISPLAY; and not set -q DISPLAY
        start-hyprland
    end
end
