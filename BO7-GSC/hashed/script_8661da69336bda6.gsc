/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_8661da69336bda6.gsc
*********************************************/

#using scripts\common\utility;

#namespace namespace_328d1ef6b31eaa73;

function private autoexec init() {
  character = % "character_sat_enemy_pmc_2";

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
  self.voice = #"shadowcompany";
  self.bhasthighholster = 1;
  self.animtree = "generic_human";
  self setModel("body_ctsfo_2");
  self attach("head_sc_m_green", "", 1);
  self.headmodel = "head_sc_m_green";
  self.hatmodel = "hat_sc_m_green_police_cap";
  self attach(self.hatmodel);
  self setclothtype(#"vestlight");
  self setgeartype(#"millghtgr");
  self setbagtype(#"none");

  if(issentient(self)) {
    self sethitlocdamagetable(%"hash_635afa6edffbf00b");
  }
}

function precache() {}

function precache_sp() {
  precache();
}

function precache_cpmp() {
  precache();
}