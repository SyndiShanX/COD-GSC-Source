/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_claw_attack.gsc
***************************************************************************/

#using script_7edf952f8921aa6b;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_5cf49b8f3a452c1f;

function function_24effdc384d55c98() {
  function_41ff53a3db11e857();
}

function function_3cd74bdaae85e38e() {
  var_20c7ccd6a76b2f81 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(isDefined(var_20c7ccd6a76b2f81));
  self.claw_attack_cooldown = int(utility::function_4b74c15943231980(var_20c7ccd6a76b2f81.var_4c00f5b79a73340));
  self.var_914beca7a88407ae = var_20c7ccd6a76b2f81.var_819c78838284d278 * (self.var_fe048a2106d8ef00[#"claw_attack"] ?? 1);
  self.var_27562d7381131f3a = var_20c7ccd6a76b2f81.var_8bcac136170ef14d;
  self.var_72438d00bd2b6b24 = var_20c7ccd6a76b2f81.var_661dd9199c920a1d;
  self function_786bb6aa1b76c7ee("claw_attack_cooldown", self.claw_attack_cooldown);
  thread function_ee752a677e65b712();
}

function private function_ee752a677e65b712() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_c141923e1c5e09eb");
    asm::function_7256f5ba459c840b("claw_attack_in");
  }
}

function function_41ff53a3db11e857() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x50>", &function_579d05c896d653fe);
  devgui::function_77df7fe7dd273e10();
}

function private function_579d05c896d653fe() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x6b>");

  if(isDefined(var_708b855859e4538b)) {
    var_708b855859e4538b function_786bb6aa1b76c7ee("<dev string:x7b>", 0);
  }
}

# /