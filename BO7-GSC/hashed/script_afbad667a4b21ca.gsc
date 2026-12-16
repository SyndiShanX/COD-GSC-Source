/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_afbad667a4b21ca.gsc
*********************************************/

#using script_12c13822ade2c7b7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using script_359c9cda9983c8fc;
#using script_3a014b542599e1e;
#using script_3d224bcd5ba96094;
#using script_69e82e1f2f6d8101;
#using script_afb92aa9b64cf81;
#using scripts\common\ai;
#using scripts\common\utility;

#namespace namespace_df39084d948b438d;

function function_6ab0bfb658f11bd8() {
  function_119c0a8fb9952b8a();
}

function private function_119c0a8fb9952b8a() {
  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_444bbbbc32190b7e", 0)) {
    thread function_41ad39daec244731();
    return;
  }

  if(!isDefined(self.var_d3d0aa57a18342ad)) {
    self.var_d3d0aa57a18342ad = "easy";
  }

  if(self.var_d3d0aa57a18342ad != "intermediate" && level.var_6781718da4f78d1c.roundnumber >= 50 && level.var_6781718da4f78d1c.roundnumber <= 99) {
    self.var_d3d0aa57a18342ad = "intermediate";
    thread function_3060d04da65ad343();
    return;
  }

  if(self.var_d3d0aa57a18342ad != "hard" && level.var_6781718da4f78d1c.roundnumber >= 100) {
    self.var_d3d0aa57a18342ad = "hard";
    thread function_740cd2d27ed5027();
  }
}

function private function_41ad39daec244731() {
  self endon(#"death");
  ai::function_38dbe69f03da5207(int(self.maxhealth * 0.3));
  self.health = self.maxhealth;
  wait 1;

  if(isDefined(self.var_77998900691948fb) && isDefined(self.var_43bac716d39a83e0) && isDefined(self.var_47f35434b8887c71)) {
    namespace_d0ea77c6c67ca69e::function_35ee7cd38d98296d(self.var_77998900691948fb - 10, self.var_43bac716d39a83e0 - 10);
    namespace_f246282c83115dcf::function_b07a430d3df9df65(self.var_47f35434b8887c71 * 1.1);
  }

  if(isDefined(self.var_778af70bfd34a9a3) && isDefined(self.var_b6ac6a074fa88774) && isDefined(self.var_cfa45f94ebd0dffb) && isDefined(self.var_c244b0bc3f1e4031) && isDefined(self.var_5dd07c23088a0210) && isDefined(self.var_add92a8db3fd2295)) {
    namespace_ec9a845670ed56e9::function_d8805e4a685f3f76(self.var_778af70bfd34a9a3 - 10);
    namespace_ec9a845670ed56e9::function_16635b363d8969f2(self.var_b6ac6a074fa88774 - 10, self.var_cfa45f94ebd0dffb - 10);
    namespace_ec9a845670ed56e9::function_f32215463f2d8320(self.var_c244b0bc3f1e4031 * 1.1);
    namespace_ec9a845670ed56e9::function_cc1ec29ceaa56b0a(self.var_5dd07c23088a0210 * 1.1);
    namespace_ec9a845670ed56e9::function_7d2f4a95c32d09ce(self.var_add92a8db3fd2295 * 1.1);
  }

  if(isDefined(self.var_d6fff8ffca6f2d9c) && isDefined(self.var_ff7608ac9cb1e797) && isDefined(self._blackboard.var_61e56d196f8dacad) && isDefined(self._blackboard.var_2ffd783f1bf107ff) && isDefined(self._blackboard.var_f1f95501251c9a40) && isDefined(self.var_59fbdc5e5b6ae34d)) {
    namespace_3f0963034c4f6bb2::function_70de57f35247ce32(self.var_d6fff8ffca6f2d9c - 10);
    namespace_3f0963034c4f6bb2::function_f369021c13ba1f5(self.var_ff7608ac9cb1e797 - 10);
    namespace_f0563419ebc8af00::function_ce26f025818b5726(self._blackboard.var_61e56d196f8dacad * 1.1);
    namespace_f0563419ebc8af00::function_7f43d0ce9021739c(0.9);
    namespace_f0563419ebc8af00::function_13586f09be6e9c76(clamp(self._blackboard.var_f1f95501251c9a40 - 0.1, 0, 1));
    namespace_f246282c83115dcf::function_6891912552daaaef(self.var_59fbdc5e5b6ae34d * 1.1);
  }

  if(isDefined(self.var_4f2a7d74389f9eec) && isDefined(self.var_7660525b821efd53)) {
    namespace_e6756f0c82737c63::function_a680f6c9f2a4f64c(self.var_4f2a7d74389f9eec * 0.8);
    namespace_542b7811a2d11014::function_723c852530f4779b(self.var_7660525b821efd53 * 1.1);
  }
}

function private function_3060d04da65ad343() {
  self endon(#"death");
  wait 1;

  if(isDefined(self.var_77998900691948fb) && isDefined(self.var_43bac716d39a83e0) && isDefined(self.var_47f35434b8887c71)) {
    namespace_d0ea77c6c67ca69e::function_35ee7cd38d98296d(self.var_77998900691948fb + 15, self.var_43bac716d39a83e0 + 15);
    namespace_f246282c83115dcf::function_b07a430d3df9df65(self.var_47f35434b8887c71 * 0.85);
  }

  if(isDefined(self.var_778af70bfd34a9a3) && isDefined(self.var_b6ac6a074fa88774) && isDefined(self.var_cfa45f94ebd0dffb) && isDefined(self.var_c244b0bc3f1e4031) && isDefined(self.var_5dd07c23088a0210) && isDefined(self.var_add92a8db3fd2295)) {
    namespace_ec9a845670ed56e9::function_d8805e4a685f3f76(self.var_778af70bfd34a9a3 + 15);
    namespace_ec9a845670ed56e9::function_16635b363d8969f2(self.var_b6ac6a074fa88774 + 15, self.var_cfa45f94ebd0dffb + 15);
    namespace_ec9a845670ed56e9::function_f32215463f2d8320(self.var_c244b0bc3f1e4031 * 0.85);
    namespace_ec9a845670ed56e9::function_cc1ec29ceaa56b0a(self.var_5dd07c23088a0210 * 0.85);
    namespace_ec9a845670ed56e9::function_7d2f4a95c32d09ce(self.var_add92a8db3fd2295 * 0.85);
  }

  if(isDefined(self.var_d6fff8ffca6f2d9c) && isDefined(self.var_ff7608ac9cb1e797) && isDefined(self._blackboard.var_61e56d196f8dacad) && isDefined(self._blackboard.var_2ffd783f1bf107ff) && isDefined(self._blackboard.var_f1f95501251c9a40) && isDefined(self.var_59fbdc5e5b6ae34d)) {
    namespace_3f0963034c4f6bb2::function_70de57f35247ce32(self.var_d6fff8ffca6f2d9c + 15);
    namespace_3f0963034c4f6bb2::function_f369021c13ba1f5(self.var_ff7608ac9cb1e797 + 15);
    namespace_f0563419ebc8af00::function_ce26f025818b5726(self._blackboard.var_61e56d196f8dacad * 0.85);
    namespace_f0563419ebc8af00::function_7f43d0ce9021739c(1.1);
    namespace_f0563419ebc8af00::function_13586f09be6e9c76(clamp(self._blackboard.var_f1f95501251c9a40 + 0.1, 0, 1));
    namespace_f246282c83115dcf::function_6891912552daaaef(self.var_59fbdc5e5b6ae34d * 0.85);
  }

  if(isDefined(self.var_4f2a7d74389f9eec) && isDefined(self.var_7660525b821efd53)) {
    namespace_e6756f0c82737c63::function_a680f6c9f2a4f64c(self.var_4f2a7d74389f9eec * 1.2);
    namespace_542b7811a2d11014::function_723c852530f4779b(self.var_7660525b821efd53 * 0.85);
  }
}

function private function_740cd2d27ed5027() {
  self endon(#"death");
  utility::ent_flag_wait("zombie_asm_init_finished");
  wait 1;

  if(isDefined(self.var_77998900691948fb) && isDefined(self.var_43bac716d39a83e0) && isDefined(self.var_47f35434b8887c71)) {
    namespace_d0ea77c6c67ca69e::function_35ee7cd38d98296d(self.var_77998900691948fb + 25, self.var_43bac716d39a83e0 + 25);
    namespace_f246282c83115dcf::function_b07a430d3df9df65(self.var_47f35434b8887c71 * 0.75);
  }

  if(isDefined(self.var_778af70bfd34a9a3) && isDefined(self.var_b6ac6a074fa88774) && isDefined(self.var_cfa45f94ebd0dffb) && isDefined(self.var_c244b0bc3f1e4031) && isDefined(self.var_5dd07c23088a0210) && isDefined(self.var_add92a8db3fd2295)) {
    namespace_ec9a845670ed56e9::function_d8805e4a685f3f76(self.var_778af70bfd34a9a3 + 25);
    namespace_ec9a845670ed56e9::function_16635b363d8969f2(self.var_b6ac6a074fa88774 + 25, self.var_cfa45f94ebd0dffb + 25);
    namespace_ec9a845670ed56e9::function_f32215463f2d8320(self.var_c244b0bc3f1e4031 * 0.75);
    namespace_ec9a845670ed56e9::function_cc1ec29ceaa56b0a(self.var_5dd07c23088a0210 * 0.75);
    namespace_ec9a845670ed56e9::function_7d2f4a95c32d09ce(self.var_add92a8db3fd2295 * 0.75);
  }

  if(isDefined(self.var_d6fff8ffca6f2d9c) && isDefined(self.var_ff7608ac9cb1e797) && isDefined(self._blackboard.var_61e56d196f8dacad) && isDefined(self._blackboard.var_2ffd783f1bf107ff) && isDefined(self._blackboard.var_f1f95501251c9a40) && isDefined(self.var_59fbdc5e5b6ae34d)) {
    namespace_3f0963034c4f6bb2::function_70de57f35247ce32(self.var_d6fff8ffca6f2d9c + 25);
    namespace_3f0963034c4f6bb2::function_f369021c13ba1f5(self.var_ff7608ac9cb1e797 + 25);
    namespace_f0563419ebc8af00::function_ce26f025818b5726(self._blackboard.var_61e56d196f8dacad * 0.75);
    namespace_f0563419ebc8af00::function_7f43d0ce9021739c(1.25);
    namespace_f0563419ebc8af00::function_13586f09be6e9c76(clamp(self._blackboard.var_f1f95501251c9a40 + 0.2, 0, 1));
    namespace_f246282c83115dcf::function_6891912552daaaef(self.var_59fbdc5e5b6ae34d * 0.75);
  }

  if(isDefined(self.var_4f2a7d74389f9eec) && isDefined(self.var_7660525b821efd53)) {
    namespace_e6756f0c82737c63::function_a680f6c9f2a4f64c(self.var_4f2a7d74389f9eec * 1.4);
    namespace_542b7811a2d11014::function_723c852530f4779b(self.var_7660525b821efd53 * 0.75);
  }
}