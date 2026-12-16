/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2061d85cdc833253.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_5d32c1b3753b93d6;

function private autoexec init() {
  character = % "character_sat_ob_healthbar";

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
  self.animsettings = "capture_bot";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitednations";
  self.bhasthighholster = 0;
  self.animtree = "capture_bot";
  self setModel("tag_origin");
  self setclothtype(#"vestlight");
  self setgeartype(#"none");
  self setbagtype(#"none");

  if(issentient(self)) {
    self sethitlocdamagetable(%"hash_635afa6edffbf00b");
  }
}

function precache() {}

function precache_sp() {
  precache();
}

function precache_cpmp() {
  precache();
}