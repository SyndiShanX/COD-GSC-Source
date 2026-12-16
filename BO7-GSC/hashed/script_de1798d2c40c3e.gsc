/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_de1798d2c40c3e.gsc
********************************************/

#using scripts\common\utility;

#namespace namespace_12b55034a07e4b5b;

function private autoexec init() {
  character = % "character_sat_enemy_guild_falkner";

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
  self.animsettings = "sat_elite";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"guild";
  self.bhasthighholster = 0;
  self.animtree = "generic_human";
  self setModel("body_c_sat_ind_pl_azure_proto_prop");
  self attach("head_c_sat_ind_pl_azure_proto_sp", "", 1);
  self.headmodel = "head_c_sat_ind_pl_azure_proto_sp";
  self setclothtype(#"vestheavy");
  self setgeartype(#"milmedgr");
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