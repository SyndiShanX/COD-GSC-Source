/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6266cb8a946e9608.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f029a4bca692bfe6;

function private autoexec __init__system__() {
  system::register(#"hash_e23b80dee05e03dd", undefined, &function_774d617cb72b519d, undefined);
}

function function_774d617cb72b519d() {
  level._effect["shatterblast_explosion_effect_100"] = loadfxasset("vfx_t10_gameplay_zm_weapons_perk_shatterblast_lvl0_explo_100_units");
  level thread function_c7e0d8d98dd4a562();
}

function function_c7e0d8d98dd4a562() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_67758aea8bbb45fb", &function_d8e7e3271bcc6fb0, &function_be3c804543f31e87);
}

function function_d8e7e3271bcc6fb0() {
  foreach(player in level.players) {
    player thread function_a0a17a199fe5ff48();
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_be3c804543f31e87() {
  level notify(#"hash_3387be3e21045a31");
  wait 1;

  iprintlnbold("<dev string:x53>");
}

function function_a0a17a199fe5ff48() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level endon(#"hash_3387be3e21045a31");

  while(true) {
    self waittill(#"reload_start");
    a_zombies = getaiarrayinradius(self.origin, 75);
    players = getplayersinradius(self.origin, 75);
    playFX(utility::getfx("shatterblast_explosion_effect_100"), self.origin);

    foreach(zombie in a_zombies) {
      if(!zombie.magic_bullet_shield && !zombie.damageshield) {
        zombie dodamage(zombie.maxhealth * 0.3, zombie.origin, self, self, "MOD_EXPLOSIVE", undefined, "none", undefined, 1073807360);
      }
    }

    foreach(player in players) {
      player dodamage(player.maxhealth * 0.85, player.origin, self, self, "MOD_EXPLOSIVE", undefined, "none", undefined, 1073807360);
    }

    waitframe();
  }
}