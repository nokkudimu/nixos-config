{ inputs, pkgs, config, ... }:

{
  programs.firefox = {
    enable = true;
    policies = {
      ExtensionSettings = {
        # Optional: block everything except what you explicitly list
        # "*".installation_mode = "blocked";

        "browsec@browsec.com" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/file/5463629/browsec-4.3.0.xpi";
          installation_mode = "force_installed"; # or "normal_installed" so users can toggle/remove
        };
      };
    };
  };
}