/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ebfc93b7d2cc7dd.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_6e3e3daeb4d75838;

function private autoexec init() {
  character = % "character_sat_juggerbot_ob";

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
  self.animsettings = "juggerbot";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"c12";
  self.bhasthighholster = 0;
  self.animtree = "juggerbot";
  self setModel("body_sat_juggerbot_ai_guild");
  self attach("head_c_sat_scorestreak_pl_juggerbot_base", "", 1);
  self.headmodel = "head_c_sat_scorestreak_pl_juggerbot_base";
  self setclothtype(#"gear");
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