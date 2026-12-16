/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ccfe4ed602d1552.gsc
**********************************************/

#using scripts\common\utility;

#namespace c_sat_zmb_diner_zombie_patron_flannel_blue;

function private autoexec init() {
  character = % "c_sat_zmb_diner_zombie_patron_flannel_blue";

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
  self.voice = #"unitedstates";
  self.bhasthighholster = 0;
  self.animtree = "zombie_base";
  self setModel("c_sat_zmb_diner_zombie_patron_flannel_blue");
  self attach("c_sat_zmb_zombie_male_mechanic_heavy_head", "", 1);
  self.headmodel = "c_sat_zmb_zombie_male_mechanic_heavy_head";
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