/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4708e9fa04f2c426.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_boss_fight.gsc;
#using script_2d59c90cd0791757;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_glocke_drop.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_wunderbarrage.gsc;
#using script_4714f11e284c32a4;
#using script_53600bb9c82cbdf2;
#using script_53651341190c5aab;
#using script_7c5632db7555b4f5;
#using script_7f22b5c78b8ccf70;
#using scripts\common\callbacks;
#using scripts\common\logging\playtest_logger;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_5ef144c60f910deb;

function function_461e3466de15c0a4(var_a4ebd3bad0ceb3bc, var_e919bed0c1d0ed1b) {
  function_5a3e088b45815c87(var_a4ebd3bad0ceb3bc);
  function_64be20f0a83b69f0(var_e919bed0c1d0ed1b);

  if(!isDefined(level.var_a0cc52751f52c09)) {
    level.var_a0cc52751f52c09 = {
      #var_f63db919eb5b3d5f: getdvarfloat(@ "hash_6e23ec3dd94d8689", 0.035), #var_27e56042b97e2045: getdvarfloat(@ "hash_67e42d9ef7b0ce6f", 1), #var_17f68dedd5f6849: getdvarfloat(@ "hash_aa1a6de0bcb73733", 8), #var_686c660ab19d3cfc: getdvarfloat(@ "hash_89ca81c73e212cb2", 2), #var_4980c76ede752579: getdvarfloat(@ "hash_d27411a920da493", 24), #var_35f54bd7442b479a: getdvarfloat(@ "hash_2eee1691204142d8", 18), #var_ec59d14a39abdc30: ["taunt_bttl_01", "taunt_bttl_02", "taunt_bttl_05"], #var_8927b1d75d12a1e5: undefined, #var_a4ebd3bad0ceb3bc: var_a4ebd3bad0ceb3bc, #var_e919bed0c1d0ed1b: var_e919bed0c1d0ed1b, #var_93ef15bc50a0d1f7: -1, #var_c0fd8fb2667da7e6: [], #var_590451d6962b9efa: [], #var_93f1a41633f6bf5f: utility::getStruct("bossSceneScriptStructIdleVirgil", "targetname"), #var_8cb04e1b207cb0fc: utility::getStruct("bossSceneScriptStructIdlePops", "targetname"), #var_c67f4938ea8ca13d: utility::getStruct("bossSceneScriptStruct04", "targetname"), #var_c67f4238ea8c91d8: utility::getStruct("bossSceneScriptStruct03", "targetname"), #var_c67f4338ea8c940b: utility::getStruct("bossSceneScriptStruct02", "targetname"), #var_c67f4438ea8c963e: utility::getStruct("bossSceneScriptStruct01", "targetname"), #var_d36311e820ed0fab: gettime() * 0.001, #var_81ab5339f02114b6: 0, #var_8bf8803d4849493: 1
    };
  }

  function_25a3444b3ef0c28b(level.var_a0cc52751f52c09.var_c67f4338ea8c940b, 0, "perf_bttl_01_pops_victor", "pops", 0);
  function_25a3444b3ef0c28b(level.var_a0cc52751f52c09.var_c67f4338ea8c940b, 0, "perf_bttl_03_pops_victor", "pops", 0);
  function_25a3444b3ef0c28b(level.var_a0cc52751f52c09.var_c67f4338ea8c940b, 0, "perf_bttl_02_virgil_victor", "virgil", 0);
  function_25a3444b3ef0c28b(level.var_a0cc52751f52c09.var_c67f4338ea8c940b, 0, "perf_bttl_04_virgil_victor", "virgil", 0);
  var_d34feedd850e9b1c = function_5e6a29f099ed9b26(level.var_a0cc52751f52c09.var_c67f4438ea8c963e, "interact_01", 1, "interact_01_loop", "interact_01_pops_victor", "interact_01_virgil_victor", ["arm_right"]);
  var_d34ff0dd850e9f82 = function_5e6a29f099ed9b26(level.var_a0cc52751f52c09.var_c67f4438ea8c963e, "interact_03", 1, "interact_03_loop", "interact_03_pops_victor", "interact_03_virgil_victor", ["torso_upper", "torso_lower"]);
  var_d34ff1dd850ea1b5 = function_5e6a29f099ed9b26(level.var_a0cc52751f52c09.var_c67f4438ea8c963e, "interact_02", 1, "interact_02_loop", "interact_02_pops_victor", "interact_02_virgil_victor", ["arm_left"]);
  level.var_a0cc52751f52c09.var_375968804213c58f = [2: {
    #var_9d3c75f640e110e9: 0, #var_7128ae227a060b68: &function_78f494e5b9c67fef, #var_8935f2b256457f19: "torso_lower", #var_d40cea438046a358: ["weakspot_forearm_left"], #difficulty: level.locust_boss.var_7d32689281abf25b[2], #var_8bacb66df72c2f6d: var_d34ff1dd850ea1b5
  }, {
    #var_9d3c75f640e110e9: 0, #var_7128ae227a060b68: &function_7376c1066bcf6f70, #var_8935f2b256457f19: "arm_left", #var_d40cea438046a358: ["weakspot_chest_right"], #difficulty: level.locust_boss.var_7d32689281abf25b[1], #var_8bacb66df72c2f6d: var_d34ff0dd850e9f82
  }, 0: {
    #var_9d3c75f640e110e9: 0, #var_7128ae227a060b68: &function_78f494e5b9c67fef, #var_8935f2b256457f19: "torso_upper", #var_d40cea438046a358: ["weakspot_forearm_right"], #difficulty: level.locust_boss.var_7d32689281abf25b[0], #var_8bacb66df72c2f6d: var_d34feedd850e9b1c
  }];
  level.var_a0cc52751f52c09.var_1513e3784889b874 = 0;
  level.var_a0cc52751f52c09.var_96fe9d5b0c01dbf9 = [{
    #var_6559194b462cd918: 1, #difficulty: 2, #winner: "battle_winner_undecided"}];
  level callback::add(#"hash_70700a7ae0ffa528", &function_b2ea7e1d5a0ca3dd);
  level.var_a0cc52751f52c09.var_8927b1d75d12a1e5 = playtest_logger::function_81cc4ca859a01d68(@ "hash_722cbf5baac39d73", @ "hash_287c84da4025f127", @ "hash_f78c7cbe92653dd2", @ "hash_d5c1185258c76b78", @ "hash_c2ced4678d5f8c2", @ "hash_1452bef182bc7986", @ "hash_6b103db9aed6450c", "LOCUST BOSS ");
  level thread function_554bce7aed4fd856();
}

function private function_5a3e088b45815c87(var_a4ebd3bad0ceb3bc) {
  var_a4ebd3bad0ceb3bc.var_fe98e9c78a510185 = [];
  var_a4ebd3bad0ceb3bc.var_a82ddf40b72f9a8 = 0;
  var_a4ebd3bad0ceb3bc.var_935b9b4eeda6cb2f = 1;
  var_a4ebd3bad0ceb3bc.var_3a1f1b9e777fd3c7 = 1;
}

function private function_64be20f0a83b69f0(var_e919bed0c1d0ed1b) {
  var_e919bed0c1d0ed1b.var_fe98e9c78a510185 = [];
  var_e919bed0c1d0ed1b.var_a82ddf40b72f9a8 = 0;
}

function function_a724066d97716575() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  self endon(#"death");
  level.var_a0cc52751f52c09.var_81ab5339f02114b6 = 1;
  level waittill(#"hash_4174149dd0216da");
}

function function_554bce7aed4fd856() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: INTRO");

  if(!getdvarint(@ "hash_268e00e0a415c089", 0)) {
    level.var_a0cc52751f52c09.var_c67f4438ea8c963e scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], "pops_intro");
  }

  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b utility::ent_flag_set("flag_virgil_intro_complete");
  level thread function_fcb8f4cd3f474f8f();
}

function function_fcb8f4cd3f474f8f() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: PREPARE");

  if(level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
    level thread function_c024ca0089a53297();
    return;
  }

  level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7++;
  level thread function_dc059eb90a433f4e();
}

function function_dc059eb90a433f4e() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: IDLE");
  var_216f2ac83149f032 = function_b78c5ff0d54e41a5(level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7);

  if(!var_216f2ac83149f032.var_6559194b462cd918) {
    level thread namespace_20a35fb89d031e70::function_b9f98165d48b9a1a();
    level thread namespace_20a35fb89d031e70::function_42ff753e6d5bc179();
  }

  if(var_216f2ac83149f032.winner == "battle_winner_undecided") {
    level thread function_b18732fdcebb8870();
    return;
  }

  level thread function_8c4b39190bd14eae();
}

function function_b18732fdcebb8870() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: SCRIPTED BATTLE");
  level namespace_589ae4efe3ba85ad::function_950d4585ce2b2a46();
  var_216f2ac83149f032 = function_b78c5ff0d54e41a5(level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7);
  var_392506c7e7c9de99 = function_d7a8b518a92e6441();
  var_7ddaace0862cb868 = var_392506c7e7c9de99.var_8bacb66df72c2f6d;
  level thread function_2c348c87bd161d79("Undecided Battle Scene Selected: " + var_7ddaace0862cb868.name);
  var_966e8ba852fa24f3 = function_f5bdb00e35d67dc5(var_392506c7e7c9de99.difficulty);
  var_966e8ba852fa24f3.var_93874a4bdaff8e91 thread namespace_20a35fb89d031e70::function_313accf65ecc31c1();

  if(!level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
    level thread namespace_dba99780c141b678::function_20489ced0b98219b();

    foreach(var_1ec2f33d88b5ac82 in var_966e8ba852fa24f3.var_c05f9ba3874cf792) {
      namespace_1fa982e622ce60e2::function_9c386609d0280bef(#"hash_d86403afb0b514e5");
      level thread namespace_dba99780c141b678::function_efe887b9ff2ba515(var_1ec2f33d88b5ac82, level.locust_boss.var_65d716cde74ff23f);
    }

    level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b namespace_1fa982e622ce60e2::function_3d52547cf27e2d36(var_966e8ba852fa24f3.var_d0e40a9ffd3f59c1);
  }

  var_7ddaace0862cb868.bundle scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], var_7ddaace0862cb868.shot);

  if(!level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
    foreach(var_f211aa29a6951dcd in level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b.var_887c7621f818de31) {
      level thread function_2c348c87bd161d79("Starting Weak Point Health: " + var_f211aa29a6951dcd.health - var_f211aa29a6951dcd.damage_taken);
    }

    level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b namespace_1fa982e622ce60e2::function_7b87ea5cec2388a6();
    var_7ddaace0862cb868.bundle thread scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], var_7ddaace0862cb868.loop);
    player_count = level.players.size;
    var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
    var_463628b811c48998 = int(math::lerp(level.var_a0cc52751f52c09.var_35f54bd7442b479a, level.var_a0cc52751f52c09.var_4980c76ede752579, var_578c44e2bcc038d5));
    end_time_ms = gettime() + var_463628b811c48998 * 1000;
    var_82b0abf1a76d08a7 = gettime() + 3000;

    while(gettime() < end_time_ms && level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b.var_887c7621f818de31.size > 0) {
      if(gettime() > var_82b0abf1a76d08a7 && level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
        break;
      }

      waitframe();
    }
  }

  var_392506c7e7c9de99.var_9d3c75f640e110e9 = 1;
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b notify(#"hash_b19d60fc3e27f8f0");

  foreach(var_1ec2f33d88b5ac82 in var_966e8ba852fa24f3.var_c05f9ba3874cf792) {
    foreach(var_9ccd0caf40573546 in var_1ec2f33d88b5ac82.var_2e281a6a7fca038f) {
      level thread namespace_dba99780c141b678::function_8042935f90748c9f(var_9ccd0caf40573546, level.locust_boss.var_65d716cde74ff23f);
    }
  }

  foreach(var_f211aa29a6951dcd in namespace_1fa982e622ce60e2::function_86ea0d4221766f6()) {
    level thread function_2c348c87bd161d79("Remaining Weak Point Health: " + var_f211aa29a6951dcd.health - var_f211aa29a6951dcd.damage_taken);

    if(level.locust_boss.var_1a3c5082b1353761) {
      var_31ea95b903e7b82b = 0.775;
      var_8c32951d92121853 = var_31ea95b903e7b82b * var_f211aa29a6951dcd.health;
      var_f211aa29a6951dcd.damage_taken = min(var_f211aa29a6951dcd.damage_taken, var_8c32951d92121853);
      level thread function_2c348c87bd161d79("Remaining Weak Point NEW Health: " + var_f211aa29a6951dcd.health - var_f211aa29a6951dcd.damage_taken);
    }
  }

  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b namespace_1fa982e622ce60e2::function_64ecba8d40b7f9d7();

  if(namespace_20a35fb89d031e70::function_17846b5d2c783c6f()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_94ba71f192fd682e = level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b.var_887c7621f818de31.size == 0 || level.var_a0cc52751f52c09.var_81ab5339f02114b6;
  var_216f2ac83149f032.var_f1c751bf280d9265 = 1;

  if(!var_94ba71f192fd682e) {
    level thread function_2c348c87bd161d79("Num of Players: " + level.players.size + " failed undecided battle #" + level.var_a0cc52751f52c09.var_1513e3784889b874);
    var_216f2ac83149f032.winner = "virgil";
    var_216f2ac83149f032.var_78cb367d1f75f7db = 1;
    var_216f2ac83149f032.action_func = var_216f2ac83149f032.var_1769cde31379877b ?? &function_a1748ac6631d8e47;
    var_216f2ac83149f032.var_cc3c848b2b39048d = function_2985fe09d8f2f262(var_7ddaace0862cb868.bundle, 3, var_7ddaace0862cb868.virgil, "virgil", 1);
  } else {
    if(level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b.var_887c7621f818de31.size == 0) {
      var_b850f85f0b0902df = "0";

      if(end_time_ms > gettime()) {
        var_b850f85f0b0902df = string((end_time_ms - gettime()) * 0.001);
      }

      level thread function_2c348c87bd161d79("Num of Players: " + level.players.size + " won undecided battle #" + level.var_a0cc52751f52c09.var_1513e3784889b874 + " with " + var_b850f85f0b0902df + " seconds to spare.");
      var_216f2ac83149f032.armor_break = 1;
      level.var_a0cc52751f52c09.var_1513e3784889b874++;
    }

    var_216f2ac83149f032.winner = "pops";
    var_216f2ac83149f032.var_78cb367d1f75f7db = 1;
    var_216f2ac83149f032.action_func = var_392506c7e7c9de99.var_7128ae227a060b68 ?? &function_78f494e5b9c67fef;
    var_216f2ac83149f032.var_cc3c848b2b39048d = function_2985fe09d8f2f262(var_7ddaace0862cb868.bundle, 3, var_7ddaace0862cb868.pops, "pops", 1);
  }

  level thread function_8c4b39190bd14eae();
}

function function_8c4b39190bd14eae() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: SCRIPTED BATTLE");
  var_216f2ac83149f032 = function_b78c5ff0d54e41a5(level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7);
  var_7ddaace0862cb868 = var_216f2ac83149f032.var_cc3c848b2b39048d;

  if(!var_7ddaace0862cb868) {
    var_7ddaace0862cb868 = function_dd0e21ca5a8fbc6(undefined, var_216f2ac83149f032.winner, var_216f2ac83149f032.var_78cb367d1f75f7db);
  }

  level thread function_2c348c87bd161d79("Battle Scene Selected: " + var_7ddaace0862cb868.name);
  var_7ddaace0862cb868.bundle scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], var_7ddaace0862cb868.shot);
  function_5451c4ca365615cc(var_7ddaace0862cb868.shot);

  if(var_216f2ac83149f032.var_78cb367d1f75f7db) {
    if(var_216f2ac83149f032.winner == "virgil") {
      level thread function_73ad1e5b6c85ed22();
    } else {
      level thread function_c8c8ffdf55c0d935();
    }

    return;
  }

  level thread function_fcb8f4cd3f474f8f();
}

function function_73ad1e5b6c85ed22() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: VIRGIL ATTACK PLAYERS");
  level.var_a0cc52751f52c09.var_c67f4938ea8ca13d thread scene::play([level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], ["pops_defeat_idle"]);
  var_216f2ac83149f032 = function_b78c5ff0d54e41a5(level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7);
  level thread namespace_20a35fb89d031e70::function_b9f98165d48b9a1a();
  level thread namespace_20a35fb89d031e70::function_42ff753e6d5bc179();
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b[[var_216f2ac83149f032.action_func]]();
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b utility::ent_flag_wait("flag_virgil_is_ready");
  level.var_a0cc52751f52c09.var_c67f4438ea8c963e scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], ["transition 01"]);
  level thread function_fcb8f4cd3f474f8f();
}

function function_c8c8ffdf55c0d935() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: POPS ASSIST PLAYERS");
  level.var_a0cc52751f52c09.var_c67f4938ea8ca13d thread scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b], ["virgil_defeat_idle"]);
  level thread namespace_20a35fb89d031e70::function_b9f98165d48b9a1a();
  level thread namespace_20a35fb89d031e70::function_42ff753e6d5bc179();
  level.locust_boss.var_f787818c2f0cc112 thread namespace_20a35fb89d031e70::function_313accf65ecc31c1();

  if(level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
    level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc function_78f494e5b9c67fef();
  } else {
    var_216f2ac83149f032 = function_b78c5ff0d54e41a5(level.var_a0cc52751f52c09.var_93ef15bc50a0d1f7);
    level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc[[var_216f2ac83149f032.action_func]]();
  }

  level.var_a0cc52751f52c09.var_c67f4438ea8c963e scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], ["transition 02"]);
  level thread function_fcb8f4cd3f474f8f();
}

function function_c024ca0089a53297() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("STATE ENTER: PHASE 2 TRANSITION");
  level thread namespace_20a35fb89d031e70::function_b9f98165d48b9a1a();
  level thread namespace_20a35fb89d031e70::function_42ff753e6d5bc179();
  level.locust_boss.var_f787818c2f0cc112 thread namespace_20a35fb89d031e70::function_313accf65ecc31c1();
  level thread namespace_589ae4efe3ba85ad::function_950d4585ce2b2a46();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_fb7ee0281852a3e6");
  level.var_a0cc52751f52c09.var_c67f4338ea8c940b scene::play([level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc], ["phase1_transition"]);
  level callback::remove(#"hash_70700a7ae0ffa528", &function_b2ea7e1d5a0ca3dd);
  level notify(#"hash_4174149dd0216da");
}

function function_7376c1066bcf6f70() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("Action - Glocke Drop");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc thread function_9c540426c3b897b9();
  level.var_a0cc52751f52c09.var_c67f4338ea8c940b scene::play(level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc, "barrage_atk_pops_plyr_facing");
  level.var_a0cc52751f52c09.var_c67f4938ea8ca13d thread scene::play(level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc, "pops_plyr_facing_idle");
  wait level.var_a0cc52751f52c09.var_17f68dedd5f6849;
}

function function_78f494e5b9c67fef() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  level thread function_2c348c87bd161d79("Action - Arena Barrage");
  level.var_a0cc52751f52c09.var_c67f4338ea8c940b thread scene::play(level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc, "barrage_atk_pops_plyr_facing");
  level.var_a0cc52751f52c09.var_c67f4338ea8c940b scene::function_b339b51ecae661fc(level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc, "scene_done");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc thread function_22f27c8f9d02beb6();
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc waittill(#"scene_done");
}

function function_a1748ac6631d8e47() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b endon(#"death");
  level thread namespace_20a35fb89d031e70::function_b9f98165d48b9a1a();
  level thread namespace_20a35fb89d031e70::function_42ff753e6d5bc179();
  var_89f0d9134d705559 = namespace_589ae4efe3ba85ad::function_76ecceee1d5e4314();
  var_89f0d9134d705559 = var_89f0d9134d705559 ?? namespace_589ae4efe3ba85ad::function_ff6f5eec67006c66();

  if(isDefined(var_89f0d9134d705559)) {
    level.var_a0cc52751f52c09.var_e919bed0c1d0ed1b namespace_589ae4efe3ba85ad::function_caa813b1b18fec04(var_89f0d9134d705559);
  }
}

function private function_9c540426c3b897b9() {
  level endon(#"game_ended", #"hash_c7944c25ad06f095", #"hash_c7944b25ad06eee2");
  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc endon(#"death");
  var_bce3a8976bb64cb1 = utility::getStruct("boss_arena_center_loc", "targetname");
  wait level.var_a0cc52751f52c09.var_686c660ab19d3cfc;
  var_1bd890367e80209c = namespace_72d4bf1d7875c3a8::function_5841cefc95b45c06();
  var_9be0de459d0c30bd = utility::getStructArray("phase_1_glocke_drop_loc", "targetname");
  var_9cb4fb14658c212a = var_9be0de459d0c30bd[0].origin;

  if(!var_9cb4fb14658c212a) {
    var_9cb4fb14658c212a = getrandomnavpoint(var_bce3a8976bb64cb1.origin, 7500, undefined, 1);
  }

  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc namespace_1496f0baddd45fb7::function_986dcb146487204b(var_9cb4fb14658c212a, var_1bd890367e80209c, "delivery_loot_no_minigame");
  namespace_1fa982e622ce60e2::function_9c386609d0280bef(#"hash_f97707d9b2c60f0");
}

function private function_22f27c8f9d02beb6() {
  wait level.var_a0cc52751f52c09.var_27e56042b97e2045;
  zombies = namespace_20a35fb89d031e70::function_4266e2c0c79cdd07();
  var_46f0c43efc430960 = undefined;

  if(zombies.size > 0) {
    var_46f0c43efc430960 = utility::function_54fdde0a73217354(zombies, 0, 1);
  }

  if(!var_46f0c43efc430960) {
    var_46f0c43efc430960 = level.locust_boss.var_86ebb89dc94521dd.origin;
  }

  level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc thread namespace_fd6e7881c1ce461f::function_eeab64c5ad43e1ed(level.locust_boss.var_ff0560ae1fe34ada, level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc, undefined, var_46f0c43efc430960, undefined);
  level utility::delaythread(6.5, &function_3bd617b4936e008d, var_46f0c43efc430960, 850);
  namespace_1fa982e622ce60e2::function_9c386609d0280bef(#"hash_6cb37c3368099316");
}

function private function_3bd617b4936e008d(position, radius) {
  var_9c39bfc2688c4ae5 = getaiarrayinradius(position, radius, "team_two_hundred");

  foreach(zombie in var_9c39bfc2688c4ae5) {
    if(isalive(zombie) && !namespace_20a35fb89d031e70::function_75c9d9e2b2d92794(zombie)) {
      if(zombie val::get("damageshield_allow_quest_kill")) {
        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie kill();
    }
  }
}

function function_1255a83f7bf87761(var_91b1a61dfb132c72) {
  if(var_91b1a61dfb132c72 == "zm_bernard_primary" || var_91b1a61dfb132c72 == "zm_bernard_secondary") {
    return false;
  }

  return true;
}

function private function_b2ea7e1d5a0ca3dd(params) {
  var_56a8503b48b5bd67 = level.locust_boss.var_5ed02bdc19feccb7.var_d3f5f0cc01094984;
  var_5b5277ce3ae707ba = namespace_20a35fb89d031e70::function_3e87b4905eee6015(params.position, params.radius, var_56a8503b48b5bd67);
  level.locust_boss.var_5ed02bdc19feccb7.var_783c4a7b18561ebe = var_5b5277ce3ae707ba;
  level.locust_boss.var_5ed02bdc19feccb7 thread namespace_20a35fb89d031e70::function_34a8c89ccb015bd7();
}

function function_d7a8b518a92e6441() {
  var_e4d1fcbcaa870863 = minint(level.var_a0cc52751f52c09.var_1513e3784889b874, level.var_a0cc52751f52c09.var_375968804213c58f.size);
  return level.var_a0cc52751f52c09.var_375968804213c58f[var_e4d1fcbcaa870863];
}

function private function_5451c4ca365615cc(var_2da8ed086e0df0d7) {
  if(isarray(var_2da8ed086e0df0d7) && var_2da8ed086e0df0d7.size == 2) {
    var_2da8ed086e0df0d7 = var_2da8ed086e0df0d7[1];
  }

  switch (var_2da8ed086e0df0d7) {
    case #"hash_a0e1754099afa39":
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"head", #"damaged");
      break;
    case #"hash_7c319367369954dc":
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"hash_1f103bb2b8170224", #"damaged");
      break;
    case #"hash_a8b533cf90dd0fda":
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"hips", #"damaged");
      break;
    case #"hash_28c8c457ea47febf":
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"right arm", #"damaged");
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"left arm", #"damaged");
      break;
    case #"hash_7a6772704ebe1d11":
      level.var_a0cc52751f52c09.var_a4ebd3bad0ceb3bc setscriptablepartstate(#"hash_47126042cfda6fbd", #"damaged");
      break;
  }
}

function function_f5bdb00e35d67dc5(var_f91a6c20816cf6c8 = 1) {
  if(var_f91a6c20816cf6c8 == 2) {
    return {
      #var_c05f9ba3874cf792: level.locust_boss.var_e84aa86341a44c43, #var_93874a4bdaff8e91: level.locust_boss.var_2587cda957b2249a, #var_d0e40a9ffd3f59c1: level.locust_boss.var_798c76b6802b4b16
    };
  }

  if(var_f91a6c20816cf6c8 == 1) {
    return {
      #var_c05f9ba3874cf792: level.locust_boss.var_bb8c9f56882bf5cc, #var_93874a4bdaff8e91: level.locust_boss.var_d8e6192766a7f281, #var_d0e40a9ffd3f59c1: level.locust_boss.var_413400bce8a8580d
    };
  }

  if(var_f91a6c20816cf6c8 == 0) {
    return {
      #var_c05f9ba3874cf792: level.locust_boss.var_679f35ffd4968766, #var_93874a4bdaff8e91: level.locust_boss.var_e0a617f2185b96cf, #var_d0e40a9ffd3f59c1: level.locust_boss.var_b255a818a9203db3
    };
  }

  if(var_f91a6c20816cf6c8 == 3) {
    return {
      #var_c05f9ba3874cf792: level.locust_boss.var_679f35ffd4968766, #var_93874a4bdaff8e91: level.locust_boss.var_e0a617f2185b96cf, #var_d0e40a9ffd3f59c1: level.locust_boss.var_7856f3fdd6d929cc
    };
  }
}

function private function_2c348c87bd161d79(msg) {
  var_485197559e458c74 = gettime() * 0.001 - level.var_a0cc52751f52c09.var_d36311e820ed0fab;
  msg = "(" + gettime() * 0.001 + ")" + " ELAPSED TIME (" + var_485197559e458c74 + ") " + msg;
  playtest_logger::loginfo(msg, level.var_a0cc52751f52c09.var_8927b1d75d12a1e5);
}

function private function_dd0e21ca5a8fbc6(type, victor, action) {
  var_d831012108d80bb9 = 9223372036854775807;
  var_aa6b27ae5bc2543d = [];

  foreach(var_8bacb66df72c2f6d in level.var_a0cc52751f52c09.var_590451d6962b9efa) {
    if(isDefined(type)) {
      if(type != var_8bacb66df72c2f6d.type) {
        continue;
      }
    }

    if(isDefined(victor)) {
      if(victor != var_8bacb66df72c2f6d.victor) {
        continue;
      }
    }

    if(isDefined(action)) {
      if(action != var_8bacb66df72c2f6d.action) {
        continue;
      }
    }

    var_aa6b27ae5bc2543d[var_aa6b27ae5bc2543d.size] = var_8bacb66df72c2f6d;
    var_b4fb0e40e7b87c11 = level.var_a0cc52751f52c09.var_c0fd8fb2667da7e6[var_8bacb66df72c2f6d.name];

    if(var_b4fb0e40e7b87c11 < var_d831012108d80bb9) {
      var_d831012108d80bb9 = var_b4fb0e40e7b87c11;
    }
  }

  var_f895635cca4881b1 = [];

  foreach(var_e3de1dbdec57a0dc in var_aa6b27ae5bc2543d) {
    var_b4fb0e40e7b87c11 = level.var_a0cc52751f52c09.var_c0fd8fb2667da7e6[var_e3de1dbdec57a0dc.name];

    if(var_b4fb0e40e7b87c11 == var_d831012108d80bb9) {
      var_f895635cca4881b1[var_f895635cca4881b1.size] = var_e3de1dbdec57a0dc;
    }
  }

  if(var_f895635cca4881b1.size > 0) {
    var_963dc702fe185155 = utility::array_random(var_f895635cca4881b1);
  } else if(var_aa6b27ae5bc2543d.size > 0) {
    var_963dc702fe185155 = utility::array_random(var_aa6b27ae5bc2543d);
  } else {
    assertmsg("<dev string:x24>");
    var_963dc702fe185155 = utility::array_random(level.var_a0cc52751f52c09.var_590451d6962b9efa);
  }

  level.var_a0cc52751f52c09.var_c0fd8fb2667da7e6[var_963dc702fe185155.name]++;
  return var_963dc702fe185155;
}

function private function_2985fe09d8f2f262(bundle, type, shot, victor, action) {
  var_8bacb66df72c2f6d = {
    #action: action, #victor: victor, #shot: shot, #type: type, #bundle: bundle, #name: isarray(shot) ? shot[0] : shot
  };
  return var_8bacb66df72c2f6d;
}

function private function_25a3444b3ef0c28b(bundle, type, shot, victor, action, var_9d7be03640e0c7fa = 0) {
  var_8bacb66df72c2f6d = function_2985fe09d8f2f262(bundle, type, shot, victor, action);
  level.var_a0cc52751f52c09.var_590451d6962b9efa[level.var_a0cc52751f52c09.var_590451d6962b9efa.size] = var_8bacb66df72c2f6d;
  level.var_a0cc52751f52c09.var_c0fd8fb2667da7e6[var_8bacb66df72c2f6d.name] = var_9d7be03640e0c7fa;
}

function private function_5e6a29f099ed9b26(bundle, shot, action, loop, var_f0b04cc5d03db284, var_ea3ece4b01272fcf, var_6385e747e771bcd7, var_9d7be03640e0c7fa = 0) {
  var_8bacb66df72c2f6d = function_2985fe09d8f2f262(bundle, 3, shot, "battle_winner_undecided", action);
  var_8bacb66df72c2f6d.loop = loop;
  var_8bacb66df72c2f6d.pops = var_f0b04cc5d03db284;
  var_8bacb66df72c2f6d.virgil = var_ea3ece4b01272fcf;
  var_8bacb66df72c2f6d.var_6385e747e771bcd7 = var_6385e747e771bcd7;
  level.var_a0cc52751f52c09.var_590451d6962b9efa[level.var_a0cc52751f52c09.var_590451d6962b9efa.size] = var_8bacb66df72c2f6d;
  level.var_a0cc52751f52c09.var_c0fd8fb2667da7e6[var_8bacb66df72c2f6d.name] = var_9d7be03640e0c7fa;
  return var_8bacb66df72c2f6d;
}

function private function_b78c5ff0d54e41a5(cycle) {
  var_216f2ac83149f032 = level.var_a0cc52751f52c09.var_96fe9d5b0c01dbf9[cycle];

  if(cycle > 0) {
    var_81e22405dd712b6d = level.var_a0cc52751f52c09.var_96fe9d5b0c01dbf9[cycle - 1];
  } else if(cycle < 0) {
    return;
  }

  if(isDefined(var_216f2ac83149f032)) {
    return var_216f2ac83149f032;
  }

  var_5c0df6de32dc5351 = {};

  if(var_81e22405dd712b6d.var_78cb367d1f75f7db && var_81e22405dd712b6d.winner == "virgil") {
    var_5c0df6de32dc5351.winner = utility::array_random(["virgil", "pops"]);
    var_5c0df6de32dc5351.var_78cb367d1f75f7db = 0;
    var_5c0df6de32dc5351.var_6559194b462cd918 = 1;
    level thread function_2c348c87bd161d79("Battle Script Cycle: " + cycle + ". Had a previous Victory Action. Selecting Performative Option.");
  } else {
    var_5c0df6de32dc5351.winner = "battle_winner_undecided";
    var_5c0df6de32dc5351.var_1769cde31379877b = &function_a1748ac6631d8e47;
    var_5c0df6de32dc5351.var_7128ae227a060b68 = &function_78f494e5b9c67fef;
    var_5c0df6de32dc5351.var_6559194b462cd918 = 1;
  }

  level thread function_2c348c87bd161d79("Battle Script Cycle: " + cycle + ". Winner: " + var_5c0df6de32dc5351.winner + ". Victory Action: " + string(var_5c0df6de32dc5351.var_78cb367d1f75f7db) + ". Skip Idle: " + string(var_5c0df6de32dc5351.var_6559194b462cd918));
  level.var_a0cc52751f52c09.var_96fe9d5b0c01dbf9[cycle] = var_5c0df6de32dc5351;
  return var_5c0df6de32dc5351;
}

function getfunction(funcid) {
  return interaction_common::function_d4be89b1cf3d4993(funcid);
}

function private function_1f6295189fa7a95a(statename) {
  for(var_e0c33fb2265a6d59 = getDvar(@ "hash_abbb98610b936ca2", "<dev string:xa3>"); getdvarint(@ "hash_9d05f1c76164c161", 0) || var_e0c33fb2265a6d59 != "<dev string:xa3>" && issubstr(tolower(statename), tolower(var_e0c33fb2265a6d59)); var_e0c33fb2265a6d59 = getDvar(@ "hash_abbb98610b936ca2", "<dev string:xa3>")) {
    waitframe();
  }
}

# /