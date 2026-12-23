{ ... }:

{
  users.users."pham" = {
    isNormalUser = true;
    description = "Pham";
    extraGroups = [ "networkmanager" "wheel" ];
  };
}
