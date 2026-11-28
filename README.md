# Configuration

## Plymouth boot splash on CachyOS with Limine

### Load the graphics driver early

If the splash animation stutters when the graphics driver takes over the display, try loading that driver from the initramfs. Identify the kernel module for the GPU driving the display. Common examples include `i915` or `xe` for Intel and `amdgpu` for AMD.

1. On a CachyOS installation that uses `mkinitcpio`, add your graphics module to the `MODULES` array in `/etc/mkinitcpio.conf`. For example, if the display uses `i915` and the array is empty, set `MODULES=(i915)`. Keep any modules already in the array.
2. Run `sudo limine-update` to rebuild the initramfs and update the Limine boot entries.

Reboot and check whether the splash animation runs smoothly.

### Delay the end of the splash

On systems that use `plymouth-quit.service`, you can delay Plymouth's exit by one second. Run `sudo systemctl edit plymouth-quit.service` and add the following.

```ini
[Service]
ExecStartPre=/usr/bin/sleep 1
```

The delay takes effect on the next boot. If the login prompt waits for Plymouth to exit, it will also appear one second later.
