/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6520873b9fde0fde.gsc
**********************************************/

#using scripts\common\utility;

#namespace custom_behavior_framework;

function private autoexec init() {
  character = % "custom_behavior_framework";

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
  self.animsettings = "custom_behavior_framework";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"sas";
  self.bhasthighholster = 1;
  self.animtree = "generic_human";
  self setModel("body_ctsfo_1");
  self attach("head_sc_m_montano", "", 1);
  self.headmodel = "head_sc_m_montano";
  self.hatmodel = "hat_sc_m_montano_police_cap";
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