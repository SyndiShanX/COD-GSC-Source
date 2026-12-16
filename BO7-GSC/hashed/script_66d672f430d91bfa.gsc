/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66d672f430d91bfa.gsc
**********************************************/

#using script_5a0e15e9ea689311;
#using scripts\common\utility;

#namespace namespace_98d526ae924d39b7;

function private autoexec init() {
  character = % "c_sat_zmb_cosmo_zombie_technician_vest";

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
  self.animsettings = "zombie_base";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 0;
  self.animtree = "zombie_base";
  self setModel("c_sat_zmb_zombie_male_technician_vest");
  self.headmodel = self function_16044f0fda07afb0("alias_sat_zmb_male_technician_heads", namespace_7a44a195de14fbc0::main());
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
    case #"hash_8b282dae3b5c8039":
      return namespace_7a44a195de14fbc0::main();
  }

  assert(0, "<dev string:x24>");
}