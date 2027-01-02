# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.overlays = [
      (final: previous: {
        ffmpeg-full = previous.ffmpeg-full.override {
          # withMfx = (config.customOptions.hardwareSpecificConfiguration.generationOfIntelCpu <= 10); # BUG: Marked as Insecure
          buildAvcodec = true;
          buildAvdevice = true;
          buildAvfilter = true;
          buildAvformat = true;
          buildAvresample = true;
          buildAvutil = true;
          buildFfmpeg = true;
          buildFfplay = true;
          buildFfprobe = true;
          buildPostproc = true;
          buildQtFaststart = true;
          buildSwresample = true;
          buildSwscale = true;
          withAlsa = config.services.pipewire.alsa.enable;
          withAmf = false;
          withAom = true;
          withAribb24 = true;
          withAribcaption = true;
          withAss = true;
          withAvisynth = true;
          withBin = true;
          withBluray = true;
          withBs2b = true;
          withBzlib = true;
          withCaca = true;
          withCairo = true;
          withCdio = true;
          withCelt = true;
          withChromaprint = true;
          withCodec2 = true;
          withCuda = false;
          withCudaLLVM = false;
          withCudaNVCC = false;
          withCurl = true;
          withCuvid = false;
          withDav1d = true;
          withDavs2 = true;
          withDc1394 = true;
          withDebug = config.environment.enableDebugInfo;
          withDoc = config.documentation.doc.enable;
          withDocumentation = config.documentation.enable;
          withDrm = true;
          withDvdnav = true;
          withDvdread = true;
          withExtraWarnings = true;
          withFdkAac = true;
          withFdkXheAac = true;
          withFlite = true;
          withFontconfig = config.fonts.fontconfig.enable;
          withFreetype = true;
          withFrei0r = true;
          withFribidi = true;
          withGme = true;
          withGrayscale = true;
          withGsm = true;
          withHarfbuzz = true;
          withHtmlDoc =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".manual.html.enable;
          withIconv = true;
          withIlbc = true;
          withJack = true;
          withJxl = true;
          withKvazaar = true;
          withLadspa = true;
          withLc3 = true;
          withLcevcdec = true;
          withLcms2 = true;
          withLib = true;
          withLzma = true;
          withManPages =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".manual.manpages.enable;
          withMetal = false;
          withModplug = true;
          withMp3lame = true;
          withMpeghdec = true;
          withMultithread = true;
          withMysofa = true;
          withNetwork = true;
          withNpp = false;
          withNvcodec = false;
          withNvdec = false;
          withNvenc = false;
          withOpenal = true;
          withOpenapv = true;
          withOpencl = true;
          withOpenColorIO = true;
          withOpencoreAmrnb = true;
          withOpencoreAmrwb = true;
          withOpengl = true;
          withOpenh264 = true;
          withOpenjpeg = true;
          withOpenmpt = true;
          withOpenssl = true;
          withOptimisations = true;
          withOpus = true;
          withPixelutils = true;
          withPlacebo = true;
          withPodDoc = false;
          withPulse = config.services.pipewire.pulse.enable;
          withQrencode = true;
          withQuirc = true;
          withRav1e = true;
          withRist = true;
          withRtmp = true;
          withRubberband = true;
          withRuntimeCPUDetection = true;
          withSafeBitstreamReader = true;
          withSamba = true;
          withSdl2 = true;
          withShaderc = true;
          withShine = true;
          withSnappy = true;
          withSoxr = true;
          withSpeex = true;
          withSrt = true;
          withSsh =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.ssh.enable;
          withStripping = true;
          withSvg = true;
          withSvtav1 = true;
          withSwscaleAlpha = true;
          withTheora = true;
          withTwolame = true;
          withTxtDoc = true;
          withUavs3d = true;
          withUnfree = config.nixpkgs.config.allowUnfree;
          withV4l2 = true;
          withV4l2M2m = true;
          withVaapi = true;
          withVdpau = true;
          withVidStab = true;
          withVmaf = true;
          withVoAmrwbenc = true;
          withVorbis = true;
          withVpl = (config.customOptions.hardwareSpecificConfiguration.generationOfIntelCpu >= 11);
          withVpx = true;
          withVulkan = true;
          withVvenc = true;
          withWebp = true;
          withWhisper = true;
          withX264 = true;
          withX265 = true;
          withXavs = true;
          withXavs2 = true;
          withXcb = config.programs.hyprland.xwayland.enable;
          withXcbShape = config.programs.hyprland.xwayland.enable;
          withXcbShm = config.programs.hyprland.xwayland.enable;
          withXcbxfixes = config.programs.hyprland.xwayland.enable;
          withXevd = true;
          withXeve = true;
          withXlib = config.programs.hyprland.xwayland.enable;
          withXml2 = true;
          withXvid = true;
          withZimg = true;
          withZlib = true;
          withZmq = true;
          withZvbi = true;
        };
      })
    ];

    environment.systemPackages = with pkgs; [
      ffmpeg-full
      ffpb
    ];
  };
}
