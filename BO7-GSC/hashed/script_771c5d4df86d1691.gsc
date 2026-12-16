/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_771c5d4df86d1691.gsc
**********************************************/

#using script_376250e1f264002e;
#using scripts\common\utility;

#namespace namespace_9f25bc851a9b7b0c;

function private autoexec init() {
  character = % "c_t10_zmb_zombie_puke_ob";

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
  self.animsettings = "zombie_base_ob";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitednations";
  self.bhasthighholster = 0;
  self.animtree = "zombie_base";
  self setModel("c_t10_zmb_zombie_puke");
  self.headmodel = self function_16044f0fda07afb0("c_t10_zmb_zombie_puke_head", namespace_ac31101d91710b7b::main());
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
    case #"hash_7c4c05ef0c55a6cc":
      return namespace_ac31101d91710b7b::main();
  }

  assert(0, "<dev string:x24>");
}