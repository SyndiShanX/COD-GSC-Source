/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79da766a30a32627.gsc
**********************************************/

#using scripts\common\utility;

#namespace c_sat_zmb_diner_zombie_patron_flannel_green;

function private autoexec init() {
  character = % "c_sat_zmb_diner_zombie_patron_flannel_green";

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
  self setModel("c_sat_zmb_diner_zombie_patron_flannel_green");
  self attach("c_sat_zmb_farm_zombie_male_heavy_head_brown_beanie", "", 1);
  self.headmodel = "c_sat_zmb_farm_zombie_male_heavy_head_brown_beanie";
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