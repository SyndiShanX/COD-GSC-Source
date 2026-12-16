/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_263cc296ef4f0b6d.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_5a24c5fcb6071df8;

function private autoexec init() {
  character = % "character_sat_enemy_guild_grunt";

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
  self.animsettings = "sat_soldier";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"guild";
  self.bhasthighholster = 0;
  self.animtree = "generic_human";
  self setModel("c_sat_ava_opforce_grunt_guild_body_1");
  self attach("c_sat_ava_opforce_grunt_guild_head_1", "", 1);
  self.headmodel = "c_sat_ava_opforce_grunt_guild_head_1";
  self setclothtype(#"vestheavy");
  self setgeartype(#"milmedgr");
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