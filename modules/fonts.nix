{ pkgs, ... }:
{
  fonts = {
    packages = with pkgs; [
      dejavu_fonts
      fira-code
      fira-code-symbols
      font-awesome
      hackgen-nf-font
      ibm-plex
      inter
      jetbrains-mono
      material-icons
      maple-mono.NF
      minecraftia
      nerd-fonts.im-writing
      nerd-fonts.blex-mono
      noto-fonts
      noto-fonts-emoji
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-monochrome-emoji
      powerline-fonts
      roboto
      roboto-mono
      symbola
      terminus_font
      victor-mono
      carlito
      ipafont
      kochi-substitute
      source-code-pro
      ttf_bitstream_vera
    ];
  };

   fontconfig = {
     ultimate.enable = true;
   };

   i18.inputMethod = {
     enabled = "fcitx5";
    fcitx5.addons = with pkgs.fcitx-engines; [
      mozc
    ];
  };
     
}
