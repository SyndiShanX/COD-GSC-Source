/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e9686e5822a59d0.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\weapon;

#namespace specialty_extraammo;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_extraammo", &setextraammo, &unsetextraammo, []);
  }
}

function setextraammo() {
  self endon(#"death_or_disconnect");
  self endon(#"unset_extraammo");
  level endon(#"game_ended");

  if(self.gettingloadout) {
    self waittill(#"giveloadout");
  } else if(getdvarint(@ "hash_1b094f58542d35ac", isbrgamemode())) {
    return;
  }

  var_c45e22da95328d92 = utility::callsharedfunc(#"game", #"iscommonitemenabled");
  playerprimaries = weapon::getvalidextraammoweapons();

  if(var_c45e22da95328d92) {
    utility::callsharedfunc(#"ammo", #"hash_f3333d9b5f4eebfb", playerprimaries, 0, 0, 1);
    return;
  }

  foreach(primary in playerprimaries) {
    if(isDefined(primary) && !isnullweapon(primary)) {
      self givemaxammo(primary);
    }
  }
}

function unsetextraammo() {
  self notify(#"unset_extraammo");
}