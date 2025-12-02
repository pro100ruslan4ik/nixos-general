{ config, pkgs, ... }:

let 
  myAwesomeConfig = pkgs.writeText "rc.lua" ''
    ${builtins.readFile ./awesome/rc.lua}
  '';
in
{
    services.xserver.windowManager.awesome = {
      enable = true;
      luaModules = with pkgs.luaPackages; [
        vicious
      ];
    };

    environment.etc."xdg/awesome/rc.lua".source = myAwesomeConfig;
}
      	
