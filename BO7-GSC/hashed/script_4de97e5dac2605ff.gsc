/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4de97e5dac2605ff.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_b9948e42dcaa70a2;

function private autoexec init() {
  character = % "character_sat_zombie_base_luna";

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
  self setModel("c_sat_zmb_zombie_frost");
  self attach("c_sat_zmb_zombie_frost_head", "", 1);
  self.headmodel = "c_sat_zmb_zombie_frost_head";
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