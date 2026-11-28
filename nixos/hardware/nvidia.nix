{...}: {
  config = {
    environment.sessionVariables = {
      WLR_NO_HARDWARE_CURSORS = "1";
    };

    services.xserver.videoDrivers = ["nvidia"];
    hardware = {
      graphics.enable = true;
      nvidia = {
        modesetting.enable = true;
        # Open kernel modules (Turing or newer) are required for kernelSuspendNotifier, which nixpkgs
        # enables by default on driver >= 595: VRAM is restored inside the kernel's resume path
        # instead of by nvidia-resume.service, which runs after user space has already thawed and
        # left Hyprland/hyprlock/kitty rendering from unrestored VRAM (garbled textures and colors).
        open = true;

        # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
        # Enable this if you have graphical corruption issues or application crashes after waking
        # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead
        # of just the bare essentials.
        powerManagement.enable = true;

        # Fine-grained power management. Turns off GPU when not in use.
        # Experimental and only works on modern Nvidia GPUs (Turing or newer).
        powerManagement.finegrained = false;
        nvidiaSettings = true;
      };
    };
  };
}
