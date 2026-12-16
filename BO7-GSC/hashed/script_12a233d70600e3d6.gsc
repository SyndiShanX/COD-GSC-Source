/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12a233d70600e3d6.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_12154c25a0962bfb;

function private autoexec __init__system__() {
  system::register(#"hash_3bb235b5c67f59e8", undefined, undefined, &init);
}

function init() {
  if(level.disable_firefly_plant_ee) {
    return;
  }

  level utility::flag_wait("begin_round_logic");
  level callback::add("on_round_start", &on_round_start);
  function_12350199590af516();
  function_edb2e94d1cd9617b();
  level callback::add("on_round_end", &function_7d80dc464f0838f4);

  init_debug();
}

function on_player_connect(params) {
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"hash_c5d3a55e28300150", 1, undefined, self);
}

function function_12350199590af516() {
  if(game_utility::getgametype() == "zm_rb_battle") {
    var_685bb3e83805ab57 = utility::getStructArray("ee_plant_fc_loc", "script_noteworthy");

    foreach(loc in var_685bb3e83805ab57) {
      if(loc.script_label == "disable_in_battlemode") {
        continue;
      }

      var_68d6d8e155921539 = spawnscriptable("sat_firefly_plant_ee_fc", loc.origin, (0, 0, 0));
      var_68d6d8e155921539.interact = interaction::register_interact(var_68d6d8e155921539.origin + (0, 0, 25), 60, &function_450a569b22fcce21, &function_33b5dafcb0954237);
      var_68d6d8e155921539.interact.var_9fdd2673a48332d0 = var_68d6d8e155921539;

      if(getdvarint(@ "hash_988647b889dc2421", 0)) {
        loc thread drawsphere();
      }
    }

    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    var_685bb3e83805ab57 = utility::getStructArray("ee_plant_fc_loc", "script_noteworthy");

    foreach(loc in var_685bb3e83805ab57) {
      if(loc.script_label == "disable_in_sm") {
        continue;
      }

      var_68d6d8e155921539 = spawnscriptable("sat_firefly_plant_ee_fc", loc.origin, (0, 0, 0));
      var_68d6d8e155921539.interact = interaction::register_interact(var_68d6d8e155921539.origin + (0, 0, 25), 60, &function_450a569b22fcce21, &function_33b5dafcb0954237);
      var_68d6d8e155921539.interact.var_9fdd2673a48332d0 = var_68d6d8e155921539;

      if(getdvarint(@ "hash_988647b889dc2421", 0)) {
        loc thread drawsphere();
      }
    }

    var_bc4d506b89f0db74 = utility::getStructArray("ee_plant_fc_loc_sm", "script_noteworthy");

    foreach(loc in var_bc4d506b89f0db74) {
      var_68d6d8e155921539 = spawnscriptable("sat_firefly_plant_ee_fc", loc.origin, (0, 0, 0));
      var_68d6d8e155921539.interact = interaction::register_interact(var_68d6d8e155921539.origin + (0, 0, 25), 60, &function_450a569b22fcce21, &function_33b5dafcb0954237);
      var_68d6d8e155921539.interact.var_9fdd2673a48332d0 = var_68d6d8e155921539;

      if(getdvarint(@ "hash_988647b889dc2421", 0)) {
        loc thread drawsphere();
      }
    }

    return;
  }

  var_685bb3e83805ab57 = utility::getStructArray("ee_plant_fc_loc", "script_noteworthy");

  foreach(loc in var_685bb3e83805ab57) {
    var_68d6d8e155921539 = spawnscriptable("sat_firefly_plant_ee_fc", loc.origin, (0, 0, 0));
    var_68d6d8e155921539.interact = interaction::register_interact(var_68d6d8e155921539.origin + (0, 0, 25), 60, &function_450a569b22fcce21, &function_33b5dafcb0954237);
    var_68d6d8e155921539.interact.var_9fdd2673a48332d0 = var_68d6d8e155921539;

    if(getdvarint(@ "hash_988647b889dc2421", 0)) {
      loc thread drawsphere();
    }
  }
}

function function_450a569b22fcce21(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(player.var_1659ff9776cdbe24) {
    return;
  }

  player.var_1659ff9776cdbe24 = 1;
  playsoundatpos(self.var_9fdd2673a48332d0.origin, #"hash_ecbce2f9ae48a84e");
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"hash_c5d3a55e28300150", 2, undefined, player);
  self.var_9fdd2673a48332d0 freescriptable();
  self delete();
}

function function_33b5dafcb0954237(interact, player) {
  if(player.var_1659ff9776cdbe24) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_firefly/plant_ee_fc_take", #type: "HINT_BUTTON"};
}

function function_edb2e94d1cd9617b() {
  if(!isDefined(level.var_af87e86f84169561)) {
    level.var_af87e86f84169561 = [];
  }

  if(game_utility::getgametype() == "zm_rb_battle") {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    var_84b5be348c8166f = utility::getStructArray("ee_plant_loc_survival", "script_noteworthy");

    foreach(loc in var_84b5be348c8166f) {
      if(!isDefined(level.var_af87e86f84169561)) {
        level.var_af87e86f84169561 = [];
      }

      level.var_af87e86f84169561[level.var_af87e86f84169561.size] = loc;
      loc function_41d50b8c76cc943();
      loc.var_3dd8fc4fba7a6341 = interaction::register_interact(loc.origin + (0, 0, 25), 60, &function_427836330a43c415, &function_8b920a3103cf3dbb);
      loc.var_3dd8fc4fba7a6341.var_9fdd2673a48332d0 = loc;
      loc.var_12495ee1553a1bcc = 1;

      if(getdvarint(@ "hash_988647b889dc2421", 0)) {
        loc thread drawsphere();
      }
    }
  } else {
    var_4fa3b7a4eaf4b426 = utility::getStructArray("ee_plant_loc", "script_noteworthy");
    var_4fa3b7a4eaf4b426 = arrayrandomize(var_4fa3b7a4eaf4b426);

    foreach(loc in var_4fa3b7a4eaf4b426) {
      if(!isDefined(level.var_af87e86f84169561)) {
        level.var_af87e86f84169561 = [];
      }

      level.var_af87e86f84169561[level.var_af87e86f84169561.size] = loc;
    }

    for(i = 0; i < 8; i++) {
      var_4fa3b7a4eaf4b426[i] function_41d50b8c76cc943();
      var_4fa3b7a4eaf4b426[i].var_3dd8fc4fba7a6341 = interaction::register_interact(var_4fa3b7a4eaf4b426[i].origin + (0, 0, 25), 60, &function_427836330a43c415, &function_8b920a3103cf3dbb);
      var_4fa3b7a4eaf4b426[i].var_3dd8fc4fba7a6341.var_9fdd2673a48332d0 = var_4fa3b7a4eaf4b426[i];
      var_4fa3b7a4eaf4b426[i].var_12495ee1553a1bcc = 1;

      if(getdvarint(@ "hash_988647b889dc2421", 0)) {
        var_4fa3b7a4eaf4b426[i] thread drawsphere();
      }
    }
  }

  for(i = 0; i < level.var_af87e86f84169561.size; i++) {
    level.var_af87e86f84169561[i].id = i;
  }
}

function function_7d80dc464f0838f4(params) {
  if(isDefined(level.var_af87e86f84169561)) {
    var_3f2c30c23ea70012 = 0;
    var_9dc34429628ba2e1 = [];

    foreach(plant in level.var_af87e86f84169561) {
      if(isDefined(plant) && plant.var_12495ee1553a1bcc) {
        var_3f2c30c23ea70012++;
        continue;
      }

      var_9dc34429628ba2e1[var_9dc34429628ba2e1.size] = plant.id;
    }

    var_a19f732a3c498f57 = min(10, level.var_af87e86f84169561.size);
    var_43210e1e14803a21 = min(var_a19f732a3c498f57 - var_3f2c30c23ea70012, 2);

    if(var_43210e1e14803a21 > 0) {
      if(var_43210e1e14803a21 > var_9dc34429628ba2e1.size) {
        foreach(var_1940ea92bc1670c9 in var_9dc34429628ba2e1) {
          if(isDefined(var_1940ea92bc1670c9)) {
            level.var_af87e86f84169561[var_1940ea92bc1670c9] function_41d50b8c76cc943();
            level.var_af87e86f84169561[var_1940ea92bc1670c9].var_3dd8fc4fba7a6341 = interaction::register_interact(plant.origin + (0, 0, 25), 60, &function_427836330a43c415, &function_8b920a3103cf3dbb);
            level.var_af87e86f84169561[var_1940ea92bc1670c9].var_3dd8fc4fba7a6341.var_9fdd2673a48332d0 = plant;
            level.var_af87e86f84169561[var_1940ea92bc1670c9].var_12495ee1553a1bcc = 1;
          }
        }

        return;
      }

      var_9dc34429628ba2e1 = arrayrandomize(var_9dc34429628ba2e1);

      for(i = 0; i < var_43210e1e14803a21; i++) {
        var_1940ea92bc1670c9 = var_9dc34429628ba2e1[i];
        level.var_af87e86f84169561[var_1940ea92bc1670c9] function_41d50b8c76cc943();
        level.var_af87e86f84169561[var_1940ea92bc1670c9].var_3dd8fc4fba7a6341 = interaction::register_interact(level.var_af87e86f84169561[var_1940ea92bc1670c9].origin + (0, 0, 25), 60, &function_427836330a43c415, &function_8b920a3103cf3dbb);
        level.var_af87e86f84169561[var_1940ea92bc1670c9].var_3dd8fc4fba7a6341.var_9fdd2673a48332d0 = level.var_af87e86f84169561[var_1940ea92bc1670c9];
        level.var_af87e86f84169561[var_1940ea92bc1670c9].var_12495ee1553a1bcc = 1;
      }
    }
  }
}

function function_427836330a43c415(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(!player.var_1659ff9776cdbe24) {
    return;
  }

  if(self.var_9fdd2673a48332d0.var_3f2f90c281fdc6ef) {
    return;
  }

  if(!isDefined(self.var_9fdd2673a48332d0.var_9d1800039a667c76)) {
    return;
  }

  self.var_9fdd2673a48332d0 function_f4a060834caa6dcf();
  self.var_9fdd2673a48332d0 thread function_bee030d25766b041();
}

function function_8b920a3103cf3dbb(interact, player) {
  if(!player.var_1659ff9776cdbe24) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.var_9fdd2673a48332d0.var_3f2f90c281fdc6ef) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!isDefined(interact.var_9fdd2673a48332d0.var_9d1800039a667c76)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_firefly/plant_ee_spary", #type: "HINT_BUTTON"};
}

function function_41d50b8c76cc943() {
  self.var_9d1800039a667c76 = spawnscriptable("sat_firefly_plant_ee", self.origin, self.angles);
  self.var_9d1800039a667c76.var_9fdd2673a48332d0 = self;
  self.var_725afa5fbef29930 = [];
  thread function_acd3d9ac36659d8c();
}

function function_f4a060834caa6dcf() {
  if(!isDefined(self.attractor)) {
    self.attractor = utility::spawn_model("sat_zm_firefly_ee_plant_growth_plant_stage_01", self.origin, self.angles);
    self.attractor setCanDamage(1);
    self.attractor disconnectPaths();
    self.attractor.var_9fdd2673a48332d0 = self;
    self.attractor.health = 999999;
    self.attractor.var_68b1c98b5cae37c8 = 6;
  }
}

function function_bee030d25766b041() {
  level endon(#"game_ended");
  self endon(#"hash_f83ac2efa1e76e3c");
  self.var_3f2f90c281fdc6ef = 1;
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("spray effect", "on");
  wait 1;
  thread function_bc6f18d0eb17632c();
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("growing effect", "sml");
  self.attractor add_attractor();
  self.attractor thread function_79b601800a4d43b2();
  thread function_47f79f9b0ede0a6f();
  utility::waittill_any("ee_plant_grow_hit_duration", "ee_toxic_growth_boost");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("base", "s2");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("growing effect", "med");
  thread function_47f79f9b0ede0a6f();
  utility::waittill_any("ee_plant_grow_hit_duration", "ee_toxic_growth_boost");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("base", "s3");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("growing effect", "med");
  thread function_47f79f9b0ede0a6f();
  utility::waittill_any("ee_plant_grow_hit_duration", "ee_toxic_growth_boost");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("base", "s4");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("growing effect", "lrg");
  self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("growing effect", "off");
  self.var_3f2f90c281fdc6ef = 0;
  self notify(#"hash_da2bf37bae0dc608");
  wait 2;
  thread function_3237256cd7b767c6();
}

function function_47f79f9b0ede0a6f() {
  level endon(#"game_ended");
  self endon(#"ee_toxic_growth_boost");

  if(self.var_8389dd7674f36a3) {
    wait 5;
  } else {
    wait 10;
  }

  self notify(#"ee_plant_grow_hit_duration");
}

function on_round_start(params) {
  foreach(root in level.var_af87e86f84169561) {
    root notify(#"hash_12dfe73f0d6dbfdb");
  }
}

function function_eb7ee44cc16f20f3() {
  if(!self.var_9d1800039a667c76) {
    return;
  }

  var_d84843677033ae3a = "";
  var_8d885b4aed0bef01 = zm_round_logic::function_c00961f92fc28240();
  curstate = self.var_9d1800039a667c76 getscriptablepartstate("base", 1);

  if(!curstate) {
    return;
  }

  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_zm_plant_ee_rewards", curstate);

  if(self.var_8389dd7674f36a3) {
    var_ced0ff9a7ff49099 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_zm_plant_ee_rewards", "bonus");
    var_8b5270de14dff72e = arraycombineunique(var_8b5270de14dff72e, var_ced0ff9a7ff49099);
  }

  var_ab093498d28f3140 = trace::create_contents(0, 1, 1, 0, 1);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!isDefined(var_c46478ea26ca5613)) {
      continue;
    }

    var_dcb854065ffb333f = utility::randomvectorrangeflat(40, 60);
    var_21c3b67f1a74cd8e = self.var_9d1800039a667c76.origin + var_dcb854065ffb333f;
    var_21c3b67f1a74cd8e = utility::drop_to_ground(getclosestpointonnavmesh(var_21c3b67f1a74cd8e) ?? var_21c3b67f1a74cd8e, 32, -32, undefined, var_ab093498d28f3140) + (0, 0, 4);
    level common_item::function_47324f290423b2d1(getscriptbundle(var_c46478ea26ca5613), self.var_9d1800039a667c76.origin + (0, 0, 60), var_21c3b67f1a74cd8e);
  }
}

function function_75b69924c1079edf() {
  level endon(#"game_ended");
  self waittill(#"hash_12dfe73f0d6dbfdb");
  self waittill(#"hash_12dfe73f0d6dbfdb");
  function_41d50b8c76cc943();
}

function function_3237256cd7b767c6() {
  level endon(#"game_ended");
  self notify(#"hash_f83ac2efa1e76e3c");
  self.var_3f2f90c281fdc6ef = 0;
  self.var_3dd8fc4fba7a6341 delete();
  thread function_eb7ee44cc16f20f3();

  if(self.var_9d1800039a667c76 utility::function_9f2c41c1dcc8c94("base", "s1")) {
    self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("death effect", "sml");
  } else if(self.var_9d1800039a667c76 utility::function_9f2c41c1dcc8c94("base", "s2")) {
    self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("death effect", "med");
  } else if(self.var_9d1800039a667c76 utility::function_9f2c41c1dcc8c94("base", "s3")) {
    self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("death effect", "med");
  } else if(self.var_9d1800039a667c76 utility::function_9f2c41c1dcc8c94("base", "s4")) {
    self.var_9d1800039a667c76 utility::function_7c10ea82c1e305b8("death effect", "lrg");
  }

  self.attractor remove_attractor();
  self.var_8389dd7674f36a3 = 0;
  self.var_12495ee1553a1bcc = 0;

  if(isDefined(self.attractor)) {
    self.attractor connectpaths();
    self.attractor delete();
  }

  wait 0.1;

  if(isDefined(self.var_9d1800039a667c76)) {
    self.var_9d1800039a667c76 freescriptable();
  }

  thread function_61143576621ec643();
}

function add_attractor() {
  attractor = zombie_attractor_manager::add_attractor(self, 2, 500, 1, undefined, &function_cc6605aa869c9c71);
  zombie_attractor_manager::function_1497469a46932be2(attractor, self.origin, self.angles, 30, 5);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(attractor, self.origin + (0, 0, 15), (15, 15, 15), self.angles);
}

function remove_attractor() {
  zombie_attractor_manager::remove_attractor(self);
}

function function_cc6605aa869c9c71(attractor, zombie) {
  if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
    return false;
  }

  if(!zombie.var_44be5f78aaf9a15) {
    return false;
  }

  foreach(player in level.players) {
    if(distance(player.origin, zombie.origin) < 50) {
      return false;
    }
  }

  return true;
}

function function_79b601800a4d43b2() {
  level endon(#"game_ended");
  self.var_9fdd2673a48332d0 endon(#"hash_f83ac2efa1e76e3c");
  self.var_9fdd2673a48332d0 endon(#"hash_da2bf37bae0dc608");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);

    if(!isPlayer(eattacker) && isDefined(self)) {
      self.var_68b1c98b5cae37c8--;

      if(self.var_68b1c98b5cae37c8 == 0) {
        self.var_9fdd2673a48332d0 thread function_3237256cd7b767c6();
      }
    }
  }
}

function function_bc6f18d0eb17632c() {
  level endon(#"game_ended");
  self endon(#"hash_da2bf37bae0dc608");
  self endon(#"hash_f83ac2efa1e76e3c");
  var_703b33e652831823 = utility::getStructArray(self.target, "targetname");

  while(true) {
    spawner = utility::array_random(var_703b33e652831823);
    zombie = agent_manager::spawn_agent("zombie_base", spawner.origin, spawner.angles);

    if(!isDefined(zombie)) {
      waitframe();
      continue;
    }

    self.var_725afa5fbef29930[self.var_725afa5fbef29930.size] = zombie;
    zombie.no_powerups = 1;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie zombie_utils::function_a8ce00e0448cb6f0("run", "zm_quest", 6);
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawner);
    zombie.var_44be5f78aaf9a15 = 1;
    wait 5;
  }
}

function function_acd3d9ac36659d8c() {
  level endon(#"game_ended");
  self endon(#"hash_f83ac2efa1e76e3c");

  while(true) {
    foreach(toxic_growth in level.var_80ec21e17cb08bce) {
      n_distance = distance(toxic_growth.origin, self.origin);

      if(n_distance < 120 && isDefined(self.var_9d1800039a667c76) && !self.var_9d1800039a667c76 utility::function_9f2c41c1dcc8c94("growing effect", "off") && !self.var_8389dd7674f36a3) {
        self notify(#"ee_toxic_growth_boost");
        self.var_8389dd7674f36a3 = 1;
      }
    }

    waitframe();
  }
}

function function_61143576621ec643() {
  foreach(zom in self.var_725afa5fbef29930) {
    if(!isDefined(zom)) {
      continue;
    }

    zom thread function_af2be6d1d08a19c7();
    wait 0.2;
  }
}

function private function_af2be6d1d08a19c7() {
  level endon(#"game_ended");

  if(!zm_utility::function_b93288512cab9b8c(self)) {
    return;
  }

  self endon(#"death");
  wait randomfloatrange(1, 1.25);
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);

  if(!isDefined(level._effect["zombie_impact"])) {
    level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  }

  if(!isDefined(level._effect["zombie_impact_blood"])) {
    level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
  }

  var_d8c7a0fac844e6b = utility::getfx("zombie_impact");
  var_b0a812f37b404b6e = utility::getfx("zombie_impact_blood");

  if(isalive(self) && self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = playFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
  }

  wait randomfloatrange(0.5, 1);

  if(isalive(self) && self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = stopFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
    self.var_8b88f4ee09048bdd = playFXOnTag(var_b0a812f37b404b6e, self, "j_spine4");
  }

  wait 0.25;

  if(val::get("damageshield_allow_delete")) {
    utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
  }

  if(isalive(self) && !self.magic_bullet_shield && !val::get("damageshield")) {
    self kill();
  }
}

function init_debug() {
  level.var_f5034eb09b895ca0 = 0;
  level.var_2fac0da144cc977b = 0;
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x47>", "<dev string:x5a>", &function_4d6e96182db7cd13);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x85>", &function_4d3ab832feb77b8c);
  devgui::function_77df7fe7dd273e10();
}

function private function_4d6e96182db7cd13() {
  level endon(#"game_ended");
  level.var_f5034eb09b895ca0 = !level.var_f5034eb09b895ca0;

  if(level.var_af87e86f84169561) {
    foreach(loc in level.var_af87e86f84169561) {
      if(!level.var_f5034eb09b895ca0) {
        loc notify(#"hash_c71cda35fbb1a41e");
        continue;
      }

      loc thread drawsphere();
    }
  }
}

function private function_4d3ab832feb77b8c() {
  level endon(#"game_ended");
  level.var_2fac0da144cc977b = !level.var_2fac0da144cc977b;
  var_685bb3e83805ab57 = utility::getStructArray("<dev string:x9d>", "<dev string:xad>");

  if(var_685bb3e83805ab57) {
    foreach(loc in var_685bb3e83805ab57) {
      if(!level.var_2fac0da144cc977b) {
        loc notify(#"hash_6f9a1617bc016272");
        continue;
      }

      loc thread drawsphere((0, 1, 1));
    }
  }
}

function drawsphere(color) {
  self notify(#"hash_80638891a949b155");
  self endon(#"hash_80638891a949b155");
  level endon(#"game_ended");
  self endon(#"hash_c71cda35fbb1a41e");
  self endon(#"hash_6f9a1617bc016272");
  var_8ffb5fae1c3df313 = color ?? (0, 1, 0);

  while(true) {
    sphere(self.origin, 5, var_8ffb5fae1c3df313, 0);
    waitframe();
  }
}

# /