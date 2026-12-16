/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65d7b512bb61fdab.gsc
**********************************************/

#using scripts\common\utility;
#using xmodelalias\c_t10_gbl_opforce_pantheon_heads;

#namespace namespace_7f6919295659246e;

function private autoexec init() {
  character = % "character_sat_enemy_pantheon_black_noloadout_2_cradle_entity";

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
  self.animsettings = "zombie_cradle_entity";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 1;
  self.animtree = "zombie_base";
  self setModel("c_t10_gbl_opforce_pantheon_body_2");
  self.headmodel = self function_16044f0fda07afb0("c_t10_gbl_opforce_pantheon_heads", namespace_89261e1cb11a8e36::main());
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
    case #"hash_ed85e67753cb776d":
      return namespace_89261e1cb11a8e36::main();
  }

  assert(0, "<dev string:x24>");
}