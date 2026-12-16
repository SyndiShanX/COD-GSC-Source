/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29b552047e3d5b02.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_c47fb245da066db7;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"aim_faster", &init);
}

function private init() {
  utility::registersharedfunc(#"aim_faster", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"aim_faster", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_639ed4b838038c2e) {
  perk::giveperk("specialty_skill_aim_faster");
  self setclientomnvar("skill_aim_faster_perk_tier", var_639ed4b838038c2e);
  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.perks["specialty_skill_aim_faster"])) {
    perk::removeperk("specialty_skill_aim_faster");
  }

  self setclientomnvar("skill_aim_faster_perk_tier", 0);
}