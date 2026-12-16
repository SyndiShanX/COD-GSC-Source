/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom_minion\zombie_loom_minion.gsc
*******************************************************************************/

#using script_10b2574ee87e16b0;
#using script_12cac594068d4e8d;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2dfa5ec484fda770;
#using scripts\common\ai\aitypes\zombie_loom_minion\zombie_loom_minion_web.gsc;
#using script_62e7adba38537fff;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_loom_minion;

function precache(classname, aitypescriptbundle) {
  namespace_72eb1633df16ba18::function_ad0f6ba5cb0ba286(aitypescriptbundle);
}

function private function_f8cdf8e79ef07eb1(params) {
  namespace_bc29fb4728462a02::function_21b025ba754e4741();
  zombie_melee::function_7919d25c0559f49a();
  namespace_f8bc17e1ba411e57::function_1f3fb977dca576aa();
  namespace_72eb1633df16ba18::function_881c914a4f3b43ab();
  namespace_44afd8038744623::function_4c300e7d7d59919e();
  namespace_be61b1d1bea6369e::function_e5c4221a1bd3de40();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_893bd0412b7bf147);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
}

function function_8c30141cd5f1d75(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_f8cdf8e79ef07eb1);
  self.allowpain = 0;
  self.noragdoll = 1;
  self.var_878a729dd9083870 = "bite_attack_in";
  zombie_melee::function_2cc3729a3cdeadbf("walk", 100);
  zombie_melee::function_2cc3729a3cdeadbf("run", 120);
  self setsafemodel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.arachnophobiaxmodel);
  namespace_bc29fb4728462a02::function_2eb86be20af1eb7d();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_f8bc17e1ba411e57::function_9af3c36e27d05704();
  namespace_72eb1633df16ba18::function_54d7c8a5221fbb73();
  thread initscriptable();
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
}

function private function_7967b606bd03ebf0(params) {
  var_a2b1d278df5bc0c5 = self getaiblackboarddynamic("death_disc_thrown");
  body = zombie_utils::function_4e99fb1239980783(params);
  utility::function_32b24db3127bff40("base", "base_off");

  if(isDefined(body)) {
    body endon(#"hash_11f59b57b3cf7b4f");

    if(var_a2b1d278df5bc0c5) {
      body waittill(#"corpse_thrown_explode");
    }

    body callback::callback("on_annihilated");
    body utility::function_32b24db3127bff40("death", "death_annihilate");
    wait 0.08;
    body delete();
    return;
  }
}

function private function_893bd0412b7bf147(attacker) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}