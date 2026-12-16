/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d5e97d8cdd999fd.gsc
**********************************************/

#using scripts\common\utility;

#namespace c_sat_zmb_karkinos_hvt;

function private autoexec init() {
  character = % "c_sat_zmb_karkinos_hvt";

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
  self.animsettings = "zombie_karkinos";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 0;
  self.animtree = "zombie_karkinos";
  self setModel("c_sat_zmb_karkinos_hvt");
  self attach("c_sat_zmb_karkinos_head_hvt", "", 1);
  self.headmodel = "c_sat_zmb_karkinos_head_hvt";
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