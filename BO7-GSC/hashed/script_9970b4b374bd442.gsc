/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9970b4b374bd442.gsc
*********************************************/

#using scripts\common\utility;

#namespace namespace_cdbadbd595b36eef;

function private autoexec init() {
  character = % "character_sat_zombie_base_luna_2";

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
  self.animsettings = "zombie_base";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitednations";
  self.bhasthighholster = 0;
  self.animtree = "zombie_base";
  self setModel("c_sat_zmb_zombie_frost_2");
  self attach("c_sat_zmb_zombie_frost_head_2", "", 1);
  self.headmodel = "c_sat_zmb_zombie_frost_head_2";
  self setclothtype(#"zombie");
  self setgeartype(#"none");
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