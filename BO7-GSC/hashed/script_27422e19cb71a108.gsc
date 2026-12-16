/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27422e19cb71a108.gsc
**********************************************/

#using script_e76379af4475dea;
#using scripts\common\utility;

#namespace namespace_d00dfe234f6f8aa5;

function private autoexec init() {
  character = % "c_sat_zmb_cosmo_zombie_female_labcoat";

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
  self setModel("c_sat_zmb_zombie_female_labcoat_body");
  self.headmodel = self function_16044f0fda07afb0("alias_sat_zmb_fem_labcoat_heads", namespace_69129267de03aacb::main());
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
    case #"hash_eed444718f21619a":
      return namespace_69129267de03aacb::main();
  }

  assert(0, "<dev string:x24>");
}