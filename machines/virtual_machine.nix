{ config, pkgs, lib, ... }:

let
  vmHyprConfig = pkgs.writeText "hyprland-vm.conf" ''
    # Load existing personal config untouched
    source = ~/.config/hypr/hyprland.conf

    # Lock lower resolution & 60Hz refresh rate with integer scaling for crisp, fast rendering
    monitor = , 1280x720@60, auto, 1

    # Software cursor (prevents invisible or flickering cursor across all hypervisors)
    cursor {
        no_hardware_cursors = true
    }

    # Prevent 16-bit float framebuffer corruption on virtual GPUs
    render {
        use_fp16 = false
    }

    # Disable animations, blur, and shadows so llvmpipe renders crisp frames with zero SPICE/VNC blur
    animations {
        enabled = false
    }

    decoration {
        blur {
            enabled = false
        }
        shadow {
            enabled = false
        }
    }

    misc {
        disable_hyprland_logo = true
    }
  '';
in
{
  # 1. Guest daemons for all major hypervisors
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;
  virtualisation.virtualbox.guest.enable = true;
  virtualisation.vmware.guest.enable = true;
  virtualisation.hypervGuest.enable = true;

  # Prevent 90s boot hang waiting for /dev/vboxguest on non-VirtualBox VMs
  systemd.services.virtualbox = {
    unitConfig.ConditionVirtualization = "oracle";
  };
  systemd.settings.Manager = {
    DefaultDeviceTimeoutSec = "5s";
  };

  # 2. Full Mesa stack (handles virgl, vmwgfx, and auto-scaled multi-threaded llvmpipe)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Load modern + legacy virtual display kernel modules early
  boot.initrd.kernelModules = [
    "virtio_gpu"
    "virtio_pci"
    "qxl"
    "bochs"
    "vmwgfx"
    "vboxvideo"
  ];

  # 3. Universal Wayland / Aquamarine environment variables
  environment.sessionVariables = {
    HYPRLAND_CONFIG = "${vmHyprConfig}";
    WLR_NO_HARDWARE_CURSORS = "1";
    WLR_RENDERER_ALLOW_SOFTWARE = "1";
    AQ_NO_MODIFIERS = "1";
    NIXOS_OZONE_WL = "1";
  };

  # 4. Diagnostic utilities
  environment.systemPackages = with pkgs; [
    mesa-demos
  ];
}
