/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71b8a4f964b74fb1.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_24ba960a4426e0bc;

function private autoexec init() {
  character = % "character_t10_zombie_mimic_ob_elite";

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
  self.animsettings = "zombie_mimic";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 0;
  self.animtree = "zombie_mimic";
  self setModel("c_t10_zmb_mimic_body_ob_elite");
  self attach("c_t10_zmb_mimic_head_ob_elite", "", 1);
  self.headmodel = "c_t10_zmb_mimic_head_ob_elite";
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