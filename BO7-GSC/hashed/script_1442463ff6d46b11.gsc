/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1442463ff6d46b11.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\metabone;

#namespace namespace_6c38140be570bdf6;

function function_792feea379016c8e() {
  self.var_782eaac04c44f6d2 = 0;
  self.var_e9d61b2bbbf7228d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enrageduration;
}

function karkinos_enrage(duration, disable_ranged_attack, end_notify) {
  self notify(#"hash_4687f0e8865eae8b");
  self endon(#"hash_4687f0e8865eae8b");
  self endon(#"death");
  waitframe();

  if(!isalive(self)) {
    return;
  }

  self function_786bb6aa1b76c7ee("enter_enraged", 1);
  self.var_782eaac04c44f6d2 = 1;

  if(disable_ranged_attack) {
    self function_786bb6aa1b76c7ee("disable_ranged_attack", 1);
  }

  self notify(#"hash_8e4b4173c774386b");

  if(self.var_230f67028bfbd124 || self.shield_health > 0 && metabone::function_81906360882441d4("claw_shield_weakpoint") != "broken") {
    zombie_utils::function_a8ce00e0448cb6f0("run", "karkinos_enrage", 32);
  } else {
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "karkinos_enrage", 32);
  }

  callback::callback(#"hash_b05c7cceb18ef6b1", {});

  if(duration > 0) {
    wait duration;
  } else {
    self waittill(end_notify);
  }

  thread function_5e7ee030c52d6023();
  callback::callback(#"hash_881f39883cfcd050", {});
}

function function_5e7ee030c52d6023() {
  self endon(#"death");
  self.var_782eaac04c44f6d2 = 0;
  self notify(#"hash_c3c08eddff3061d0");
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "karkinos_enrage", 32);
  self function_786bb6aa1b76c7ee("disable_ranged_attack", 0);
  self notify(#"vox_calmdown");
}