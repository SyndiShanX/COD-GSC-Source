/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73b67578fcfde3b0.gsc
**********************************************/

#using script_7c635888a02e5eb6;
#using scripts\common\utility;

#namespace namespace_ca553e3d303495bd;

function private autoexec init() {
  character = % "c_sat_zmb_cosmo_zombie_technician_vest_bongo";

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
    level.fncharacterxmodelalias[character] = &function_c854a49a42c27502;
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
  self setModel("c_saw_zmb_zombie_male_technician_vest_bongo");
  self.headmodel = self function_16044f0fda07afb0("alias_saw_zmb_male_technician_heads_bongo", namespace_6850d53cc77616f::main());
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

function function_c854a49a42c27502(var_81d66c5d10f49489) {
  switch (var_81d66c5d10f49489) {
    case #"hash_6032d8671e9a7ae6":
      return namespace_6850d53cc77616f::main();
  }

  assert(0, "<dev string:x24>");
}