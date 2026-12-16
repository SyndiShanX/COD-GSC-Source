/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65033489bf03e7eb.gsc
**********************************************/

#using scripts\common\utility;

#namespace c_saw_zmb_zombie_armored_light_bongo;

function private autoexec init() {
  character = % "c_saw_zmb_zombie_armored_light_bongo";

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
  self.animsettings = "zombie_base_bongo";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 0;
  self.animtree = "zombie_base";
  self setModel("c_saw_zmb_zombie_armored_light_bongo");
  self attach("c_saw_zmb_zombie_armored_light_head_bongo", "", 1);
  self.headmodel = "c_saw_zmb_zombie_armored_light_head_bongo";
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