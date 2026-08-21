{ config, lib, pkgs, ... }:

{

  services.adguardhome = {
    enable = true;
    host = "127.0.0.1";
    port = 3003;
    settings = {
      dns = {
        upstream_dns = [
          "https://dns.google/dns-query"
        ];
      };
      filtering = {
        protection_enabled = true;
        filtering_enabled = true;
        parental_enabled = false;
        safe_search = {
          enabled = false;
        };
      };

      filters = map(url: { enabled = true; url = url; }) [
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_9.txt"  # The Big List of Hacked Malware Web Sites
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_11.txt"  # malicious url blocklist
      ];
    };
  };

}
