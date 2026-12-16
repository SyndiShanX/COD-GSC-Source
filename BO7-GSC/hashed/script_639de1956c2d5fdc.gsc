/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_639de1956c2d5fdc.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_6eac6e5e546689;

function private autoexec init() {
  character = % "character_sat_enemy_guild_bot_adv";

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
  self setModel("c_sat_ava_opforce_robot_guild_adv_body_2");
  self attach("c_sat_ava_opforce_robot_guild_adv_head_2", "", 1);
  self.headmodel = "c_sat_ava_opforce_robot_guild_adv_head_2";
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