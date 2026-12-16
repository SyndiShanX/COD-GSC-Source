/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30efcda84d7539b7.gsc
**********************************************/

#using script_380ce71bf263d28b;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_a72677415970cf4f;

function private autoexec __init__system__() {
  system::register(#"hash_7cdb34badf920de", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  level.ztron.var_ef14d0f5480327cd = 0;
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"hazard_fungus", #"create", &function_ce6b6102e947cbf2);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"hazard_fungus", #"hash_8cebbcca8d2f6a77", &function_2383c964b69c00f5);
  utility::add_fx("ztron_spores_fx", "vfx_sat_zm_parasite_hive_exp_ztron");
}

function function_2383c964b69c00f5() {
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("hazard_fungus");

  if(traps.size > 0) {
    var_91d1499c80900333 = arrayrandomize(traps);

    foreach(trap in var_91d1499c80900333) {
      trap.var_8cc654f15655d383 = &function_fa792c6dbdaddb48;
      trap thread function_66472d9b7700af51();
      trap thread function_d4accf0be2f7a5e();
    }
  }
}

function function_ce6b6102e947cbf2(trap, page) {
  trap.var_8cc654f15655d383 = &function_dec103e75f19b97c;
  trap thread function_ec67c688a1061cc8();
  trap thread function_d4accf0be2f7a5e();
}

function function_fa792c6dbdaddb48() {
  return level.ztron.var_ef14d0f5480327cd < (level.ztron.var_9b6f9b0f3846ad94.var_50cd3f3dd72a4817 ?? 3) && !self.activated;
}

function function_dec103e75f19b97c() {
  return gettime() >= self.var_2d8041df79adb2db && !self.activated;
}

function function_ec67c688a1061cc8() {
  self notify(#"hash_bcd2e9302e8b7872");
  self endon(#"hash_bcd2e9302e8b7872");
  level endon(#"game_reset");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  self.var_2d8041df79adb2db = gettime();

  while(true) {
    thread function_66472d9b7700af51();
    wait 1;
  }
}

function function_e4213d20013a2c58(delay) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  wait delay;
  thread function_66472d9b7700af51();
}

function function_66472d9b7700af51() {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  if(!isDefined(self.var_d418834a70b4138c)) {
    self.var_d418834a70b4138c = utility::spawn_model("ztron_hazard_fungus_fxanim_sm", self.origin, self.angles);
  }

  if(isDefined(self.var_8cc654f15655d383) && self[[self.var_8cc654f15655d383]]()) {
    function_ad9901df5119f7b();
    thread function_bce3ed23709b957a();
  }
}

function function_6227e98dcb12364c(var_361389f219e98111) {
  self.var_d418834a70b4138c enableaimassist();
  self.var_d418834a70b4138c.var_361389f219e98111 = var_361389f219e98111;
  self.var_d418834a70b4138c setCanDamage(1);
  thread function_6729ef659ab956e7(self.var_d418834a70b4138c);
}

function function_bce3ed23709b957a() {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  self endon(#"explode");
  self.var_d418834a70b4138c setscriptablepartstate("fungus_base", "grow");
  function_6227e98dcb12364c(0);
  wait 0.25;
  self.var_d418834a70b4138c delete();
  self.var_d418834a70b4138c = utility::spawn_model("ztron_hazard_fungus_fxanim_med", self.origin, self.angles);
  function_6227e98dcb12364c(0);
  wait 2;
  self.var_d418834a70b4138c setscriptablepartstate("fungus_base", "grow");
  wait 0.25;
  self.var_d418834a70b4138c delete();
  self.var_d418834a70b4138c = utility::spawn_model("ztron_hazard_fungus_fxanim_lg", self.origin, self.angles);
  function_6227e98dcb12364c(1);

  if(!isDefined(self.trigger)) {
    self.trigger = spawn("trigger_rotatable_radius", self.var_d418834a70b4138c.origin, 0, 80, 30);
    self.trigger.owner = self;
    self.trigger.angles = self.angles;
  }

  childthread function_2ff4e20b5c5cc3bc(self.trigger);

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    childthread drawtrigger(self.trigger);
  }
}

function function_6729ef659ab956e7(var_d418834a70b4138c) {
  self notify(#"hash_9839c3e4d2cec59e");
  self endon(#"hash_9839c3e4d2cec59e");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  var_d418834a70b4138c.health = 200;

  while(isDefined(var_d418834a70b4138c) && var_d418834a70b4138c.health > 0) {
    var_d418834a70b4138c waittill(#"damage", amount, attacker);
    var_d418834a70b4138c.health -= amount;
  }

  childthread function_dc45ab769d3de0a1();
}

function function_dc45ab769d3de0a1() {
  self notify(#"hash_dd5614923ba6e6e8");
  self endon(#"hash_dd5614923ba6e6e8");
  var_abda563a96628c94 = self.origin + (0, 0, 50);
  playersinradius = getplayersinradius(var_abda563a96628c94, 80);

  foreach(player in playersinradius) {
    if(!isalive(player) || player.var_3729e99427f12e73 || player vehicle::is_vehicle()) {
      continue;
    }

    player dodamage(50, var_abda563a96628c94, undefined, undefined, "MOD_EXPLOSIVE");
  }

  namespace_52aba2f352ef9408::function_7e8b8153f3f2566(var_abda563a96628c94, 80, 50, undefined, "MOD_EXPLOSIVE");
  var_9b1a0a9509819080 = self.var_d418834a70b4138c.var_361389f219e98111;

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.var_d418834a70b4138c)) {
    self.var_d418834a70b4138c delete();
  }

  self.var_d418834a70b4138c = utility::spawn_model("ztron_hazard_fungus_fxanim_sm", self.origin, self.angles);
  self.var_d418834a70b4138c setscriptablepartstate("alive_or_death", "death");
  function_35dc4173d19d64b2();
  function_e7ab712c045bf13d();

  if(var_9b1a0a9509819080) {
    thread function_3ecaddb03d9aa8bc();
  }

  self notify(#"explode");
}

function private function_e7ab712c045bf13d() {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("hazard_fungus");
    var_91d1499c80900333 = arrayrandomize(traps);

    foreach(trap in var_91d1499c80900333) {
      if(!trap.activated && !trap.var_dcaced9d152d059c) {
        trap.var_dcaced9d152d059c = 1;
        trap thread function_e4213d20013a2c58(10);
        break;
      }
    }
  }
}

function function_1c578e9f72d1bd35() {
  self notify(#"hash_2ab85996f1737c33");
  self endon(#"hash_2ab85996f1737c33");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  self endon(#"explode");
  self.var_d418834a70b4138c setscriptablepartstate("fungus_base", "shaking");
  wait 1.5;
  thread function_dc45ab769d3de0a1();
}

function function_2ff4e20b5c5cc3bc(trigger) {
  self notify(#"hash_50dea4efbddfb8a2");
  self endon(#"hash_50dea4efbddfb8a2");
  trigger endon(#"death");
  self endon(#"destroy_hazard");
  self endon(#"explode");

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73) {
      continue;
    }

    if(isPlayer(ent) || ent vehicle::is_vehicle()) {
      thread function_1c578e9f72d1bd35();
      return;
    }
  }
}

function function_d4accf0be2f7a5e() {
  self notify(#"hash_a4320b85b9ceea95");
  self endon(#"hash_a4320b85b9ceea95");
  level endon(#"ztron_game_is_over");
  childthread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.var_d418834a70b4138c)) {
    self.var_d418834a70b4138c delete();
    self.var_d418834a70b4138c = undefined;
  }

  if(isDefined(self.fxorg)) {
    stopFXOnTag(utility::getfx("ztron_spores_fx"), self.fxorg, "tag_origin");
    self.fxorg.trigger delete();
    self.fxorg delete();
    self.fxorg = undefined;
  }

  if(self.activated) {
    function_35dc4173d19d64b2();
  }
}

function function_ad9901df5119f7b() {
  level.ztron.var_ef14d0f5480327cd++;
  self.activated = 1;
  self.var_dcaced9d152d059c = 0;
  self.var_2d8041df79adb2db = undefined;
}

function function_35dc4173d19d64b2() {
  level.ztron.var_ef14d0f5480327cd--;
  self.activated = 0;
  self.var_2d8041df79adb2db = gettime() + 10000;
}

function function_3ecaddb03d9aa8bc(position) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  if(!isDefined(self.fxorg)) {
    self.fxorg = utility::spawn_model("tag_origin", self.origin, self.angles);
    self.fxorg.trigger = spawn("trigger_rotatable_radius", self.origin, 0, 70, 30);
    self.fxorg.trigger.angles = self.angles;

    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      childthread drawtrigger(self.fxorg.trigger, (0, 0, 1));
    }
  }

  playFXOnTag(utility::getfx("ztron_spores_fx"), self.fxorg, "tag_origin");
  thread function_581a90f62af4c8d8(self.fxorg.trigger);
  wait 8;

  if(isDefined(self.fxorg)) {
    stopFXOnTag(utility::getfx("ztron_spores_fx"), self.fxorg, "tag_origin");
    self.fxorg.trigger delete();
    self.fxorg delete();
    self.fxorg = undefined;
  }
}

function function_581a90f62af4c8d8(trigger) {
  self notify(#"hash_bc2a5d0d0f4ac4ca");
  self endon(#"hash_bc2a5d0d0f4ac4ca");
  trigger endon(#"death");

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73 || ent.ztron.boss) {
      continue;
    }

    if(isagent(ent) || isPlayer(ent)) {
      ent thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(3);
    }
  }
}

function drawtrigger(trigger, color) {
  self notify(#"hash_25c8e9b90bf29f72");
  self endon(#"hash_25c8e9b90bf29f72");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    drawtrigger(trigger, color ?? (0, 1, 0), 0, 0, 0, color ?? (0, 1, 0));
    waitframe();
  }
}

# /