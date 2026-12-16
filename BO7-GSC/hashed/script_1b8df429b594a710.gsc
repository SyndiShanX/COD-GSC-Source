/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b8df429b594a710.gsc
**********************************************/

#using script_3662eb98d1e4e8da;
#using scripts\common\utility;

#namespace namespace_971bcadf58c2f8ad;

function private autoexec init() {
  character = % "c_sat_zmb_zombie_charred_shorts";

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
  self setModel("c_sat_zmb_zombie_charred_shorts_body");
  self.headmodel = self function_16044f0fda07afb0("alias_sat_zmb_charred_heads", namespace_ccda7aa32c205f53::main());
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
    case #"hash_e7d8c298f4afd30e":
      return namespace_ccda7aa32c205f53::main();
  }

  assert(0, "<dev string:x24>");
}