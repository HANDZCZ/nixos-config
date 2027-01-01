{ ... }:

{
  imports = [
    ../keymaps
  ];

  time.timeZone = "Europe/Prague";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      #LC_ALL         = "en_US.UTF-8";
      LC_ADDRESS     = "cs_CZ.UTF-8";
      LC_COLLATE     = "cs_CZ.UTF-8";
      LC_CTYPE       = "cs_CZ.UTF-8";
      LC_MONETARY    = "cs_CZ.UTF-8";
      LC_MESSAGES    = "en_US.UTF-8";
      LC_MEASUREMENT = "cs_CZ.UTF-8";
      LC_NAME        = "cs_CZ.UTF-8";
      LC_NUMERIC     = "cs_CZ.UTF-8";
      LC_PAPER       = "cs_CZ.UTF-8";
      LC_TELEPHONE   = "cs_CZ.UTF-8";
      # NOTE: closes to cs_CZ with english names
      # TODO: maybe create custom cz locale with english names
      LC_TIME        = "en_DK.UTF-8";
    };
  };

  services.xserver = {
    xkb = {
      layout = "cz-winlike";
      options = "terminate:ctrl_alt_bksp,caps:escape";
    };
  };
}

