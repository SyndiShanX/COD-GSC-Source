/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_95e657fa7643746.gsc
*********************************************/

#using script_4b71081f83706f54;
#using scripts\common\utility;

#namespace namespace_96c8d1a69ef61483;

function private autoexec init() {
  character = % "c_sat_zmb_farm_zombie_shirtless_male_2_bongo";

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
  self setModel("c_saw_zmb_farm_zombie_shirtless_male_jeans_bongo");
  self.headmodel = self function_16044f0fda07afb0("alias_saw_zmb_male_farm_heads_bongo", namespace_fabff6ba43a01739::main());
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
    case #"hash_3ab42fae9d36d9e4":
      return namespace_fabff6ba43a01739::main();
  }

  assert(0, "<dev string:x24>");
}