/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c90dbe30f39bfa6.gsc
*********************************************/

#using scripts\common\utility;

#namespace namespace_ddd5ca9a1d6fdc23;

function private autoexec init() {
  character = % "character_sat_ally_guild_bot";

  if(!isDefined(level.fncharacter)) {
    level.fncharacter = [];
  }

  if(!isDefined(level.fncharacterprecache)) {
    level.fncharacterprecache = [];
  }

  if(!isDefined(level.fncharacterxmodelalias)) {
    level.fncharacterxmodelalias = [];
  }

  level.fncharacter[character] = &main;

  if(utility::issp()) {
    level.fncharacterprecache[character] = &precache_sp;
    return;
  }

  level.fncharacterprecache[character] = &precache_cpmp;
}

function main() {
  level.fncharacterprecache = undefined;
  self.animsettings = "sat_guild_bot";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"guild";
  self.bhasthighholster = 0;
  self.animtree = "generic_human";
  self setModel("c_sat_gbl_ability_robot_jsoc_body_1");
  self attach("c_sat_gbl_ability_robot_jsoc_head_1", "", 1);
  self.headmodel = "c_sat_gbl_ability_robot_jsoc_head_1";
  self setclothtype(#"gear");
  self setgeartype(#"milhvygr");
  self setbagtype(#"none");

  if(issentient(self)) {
    self sethitlocdamagetable(%"hash_16c36cf98afe63cd");
  }
}

function precache() {}

function precache_sp() {
  precache();
}

function precache_cpmp() {
  precache();
}