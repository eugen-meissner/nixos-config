rec {
  # Green-dark theme. Single source of truth for all UI.
  # Matches waybar's original scheme: black bg, green accent.
  bg = "#000000"; # deepest background
  bgAlt = "#090E09"; # raised surface (waybar bg_1)
  bgElev = "#111811"; # elevated / hover
  bgElevRgb = "17, 24, 17";
  border = "#243C24"; # subtle green border
  borderSoft = "#1A2B1A"; # even softer border
  borderActiveDim = "#486E4E"; # secondary gradient border
  fg = "#9CEEA8"; # primary green (waybar text/border)
  fgRgb = "156, 238, 168"; # fg as comma-separated rgb, for rgba() strings
  fgDim = "#73AF7B"; # muted green (waybar secondary)
  fgBright = "#BDFFC9"; # highlight green
  textPrimary = "#C8E8C8"; # primary readable light text
  textPrimaryRgb = "200, 232, 200";
  textDisabled = "#5C665C";
  red = "#E06C75";
  orange = "#D7A878";
  yellow = "#D7C878";
  yellowRgb = "215, 200, 120";
  cyan = "#79DAC8";
  blue = "#7FA8D0";
  magenta = "#C792EA";
  warning = "#E8C75A";
  critical = "#F0716B";
  criticalRgb = "240, 113, 107";
  success = "#9CEEA8";

  # Formatting helpers shared across UI modules
  stripHash = c: builtins.substring 1 6 c;
  rgba = rgb: alpha: "rgba(${rgb}, ${alpha})";

  # ANSI terminal palette (foot, ghostty, cava, etc.)
  ansi = [
    "#101410" #  0 black
    red #  1 red
    fgDim #  2 green
    yellow #  3 yellow
    blue #  4 blue
    magenta #  5 magenta
    cyan #  6 cyan
    textPrimary #  7 white
    textDisabled #  8 bright black
    "#FF7B8A" #  9 bright red
    fg # 10 bright green
    "#E8E0A0" # 11 bright yellow
    "#9FC8E8" # 12 bright blue
    "#D8B0F0" # 13 bright magenta
    "#A0E8D8" # 14 bright cyan
    "#FFFFFF" # 15 bright white
  ];

  # cava gradient (dim -> bright green, subtle hint of cyan)
  cava = [
    border
    "#3E6A3E"
    "#559155"
    fgDim
    "#8CCF94"
    fg
    "#AEF8B8"
    fgBright
  ];
}
