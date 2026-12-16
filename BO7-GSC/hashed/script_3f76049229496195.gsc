/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f76049229496195.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_dbcd179a053bf4c0;

function private autoexec init() {
  character = % "c_sat_ava_opforce_juggernaut_guild_hvt";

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
  self.animsettings = "sat_juggernaut";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"guild";
  self.bhasthighholster = 0;
  self.animtree = "generic_human";
  self setModel("c_sat_ava_opforce_juggernaut_guild_body_1_hvt");
  self attach("c_sat_ava_opforce_juggernaut_guild_head_1_hvt", "", 1);
  self.headmodel = "c_sat_ava_opforce_juggernaut_guild_head_1_hvt";
  self setclothtype(#"vestheavy");
  self setgeartype(#"milhvygr");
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