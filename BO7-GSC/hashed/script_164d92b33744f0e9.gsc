/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_164d92b33744f0e9.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_fb780be77644e7c4;

function private autoexec init() {
  character = % "character_saw_enemy_guild_bot_bongo";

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
  self.animsettings = "saw_guild_bot_bongo";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"guild";
  self.bhasthighholster = 0;
  self.animtree = "generic_human";
  self setModel("c_saw_ava_opforce_robot_guild_body_1_bongo");
  self attach("c_sat_ava_opforce_robot_guild_head_1", "", 1);
  self.headmodel = "c_sat_ava_opforce_robot_guild_head_1";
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