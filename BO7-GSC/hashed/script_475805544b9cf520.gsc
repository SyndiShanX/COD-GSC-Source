/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_475805544b9cf520.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_cad9e007338c787d;

function private autoexec init() {
  character = % "character_t10_zombie_mimic_ob_hvt";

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
  self setModel("c_t10_zmb_mimic_body_ob_hvt");
  self attach("c_t10_zmb_mimic_head_ob_hvt", "", 1);
  self.headmodel = "c_t10_zmb_mimic_head_ob_hvt";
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