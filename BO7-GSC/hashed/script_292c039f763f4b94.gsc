/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_292c039f763f4b94.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using script_a8268e56860874f;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\common\powerups\full_power;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;

#namespace teddtasks;

function private autoexec __init__system__() {
  system::register(#"teddtasks", undefined, &function_34efc70e54ae3c4c, undefined);
}

function function_34efc70e54ae3c4c() {
  if(getdvarint(@ "hash_ead72691a7d4475", 0)) {
    return;
  }

  if(!level.gametypebundle.var_72ac15a3b4f37f80) {
    var_62638af37653ded7 = utility::getStructArray("teddtask", "script_noteworthy");

    foreach(destination in var_62638af37653ded7) {
      function_f1825091ce1dfa02(destination);
    }

    var_62638af37653ded7 = utility::getStructArray("teddtask_killzone", "script_noteworthy");

    foreach(destination in var_62638af37653ded7) {
      function_f1825091ce1dfa02(destination);
    }

    var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone", "script_noteworthy");

    foreach(destination in var_62638af37653ded7) {
      function_f1825091ce1dfa02(destination);
    }

    var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone_and_killzone", "script_noteworthy");

    foreach(destination in var_62638af37653ded7) {
      function_f1825091ce1dfa02(destination);
    }

    return;
  }

  var_6fc961f720aab3b2 = getactivemapinfobundle();

  if(!var_6fc961f720aab3b2.var_5051a1153bf7de9f) {
    return;
  }

  level.var_37426877e454a9c8 = [];
  level.var_f30ca8dcd3d76b94 = [];
  level.var_3ee17ac0fad9fb3e = [];
  level.var_aa683977d9d7ac47 = [];
  level.var_25a70c08764c4ac6 = [];
  level.var_cb48db2973f5da0 = undefined;
  level.var_4584d2a490bee346 = 0;
  level.var_b21212eb5055e9a5 = 0;
  level.var_69fd32cd84096bd4 = 0;
  level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
  level._effect["tessie_gate"] = loadfxasset("vfx_t10_gameplay_zm_boat_gate_blue");
  level._effect["tessie_next_gate"] = loadfxasset("vfx_t10_gameplay_zm_boat_gate_orange");
  level._effect["tessie_final_gate"] = loadfxasset("vfx_t10_gameplay_zm_boat_gate_green");
  level._effect["tessie_passing_gate"] = loadfxasset("vfx_t10_gameplay_zm_boat_cross_gate");
  level._effect["tessie_arrow"] = loadfxasset("vfx_t10_levels_zm_quartz_directional_arrow_orange");
  level._effect["tessie_arrow_final"] = loadfxasset("vfx_t10_levels_zm_quartz_directional_arrow_green");
  level._effect["tessie_arrow_clear"] = loadfxasset("vfx_t10_levels_zm_quartz_directional_arrow_white_fade");
  level.var_6cd59946b7475e48 = undefined;
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_259c9a5684f445b5", &function_b6bbb9467dc688bc);

  if(isDefined(var_6fc961f720aab3b2.var_6ce5662bb95e4da0)) {
    function_338d60aa9c62bd0(var_6fc961f720aab3b2.var_6ce5662bb95e4da0);
  } else {
    s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

    if(isDefined(s_bundle) && isarray(s_bundle.var_5affbc209c3d4203)) {
      function_338d60aa9c62bd0(s_bundle.var_19dd92d61272c9c2);
    }
  }

  content_manager::function_3209da123476142f("teddtasks", &function_f1825091ce1dfa02);

  if(!level.gamemodebundle.var_c214fc63695cd685) {
    level thread function_f8de431251c46c4a();
  } else {
    callback::add("ob_content_process_create_script", &function_f8de431251c46c4a);
  }

  level thread function_38cc78a151dcfbfe();
  level callback::add(#"player_connect", &function_ea7e65df624ea3d5);
  scene::function_85b13b837056bc8b(&function_df1d0aafdcb2dfbf);
  scene::function_53de0775d8452750(&function_8be3679f517ca7cc);
}

function function_38cc78a151dcfbfe() {
  while(true) {
    waitframe();

    if(!function_599ed71d54c4c3f8()) {
      if(isDefined(level.var_a3eb428773fa9129) && !isDefined(level.var_fd94a3cfab1edb0)) {
        level.var_8cff5e93e7f5e8 = undefined;
        level.var_a3eb428773fa9129 function_3d9183b4c60042fd(1);
        level.var_a3eb428773fa9129 = undefined;
        level notify(#"hash_e0b0be0bf1b76bf4");
      }
    }
  }
}

function function_599ed71d54c4c3f8() {
  if(level val::get("task_logic_activate") || level.var_e8e66dbdca492906) {
    return true;
  }

  return false;
}

function function_bc01a392b11e1af6() {
  var_f43eb6e734c44585 = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(player.var_896ba90a1f08dc45) {
      continue;
    }

    var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
  }

  return var_f43eb6e734c44585;
}

function function_f8de431251c46c4a(params) {
  level endon(#"game_ended");
  waittillframeend();
  var_62638af37653ded7 = utility::getStructArray("teddtask", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f1825091ce1dfa02(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_killzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f1825091ce1dfa02(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f1825091ce1dfa02(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone_and_killzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f1825091ce1dfa02(destination);
  }

  if(isDefined(level.var_31998b7ccf36d152)) {
    if(utility::issharedfuncdefined(#"hash_c322c0fabceb2f63", #"hash_8b339850716b466f")) {
      level utility::callsharedfunc(#"hash_c322c0fabceb2f63", #"hash_8b339850716b466f");
    }

    level callback::add("on_round_start", &on_round_start);

    foreach(var_c146fa0920318887 in level.var_31998b7ccf36d152) {
      var_c146fa0920318887.var_93e4a0a8514ca47e = var_c146fa0920318887.targetname;
    }

    function_b6290cf8847b5d4a();

    function_6c077c4c286cf429();
  }
}

function function_338d60aa9c62bd0(var_20ad3abac88fb9a8) {
  if(isarray(var_20ad3abac88fb9a8)) {
    foreach(typeindex, tasklist in var_20ad3abac88fb9a8) {
      var_57d03aad2fc86314 = getscriptbundle(tasklist.samtrialslist);

      if(isDefined(var_57d03aad2fc86314)) {
        foreach(taskindex, task in var_57d03aad2fc86314.trialstruct) {
          var_1f5a7d5d44fa5b86 = undefined;
          end_func = undefined;
          var_4b982a86540b7193 = undefined;
          var_8689066c8599afe6 = 0;
          var_47ecdfefe42d85a5 = 0;
          var_733c3a80dec065c3 = undefined;
          var_141fa4ee9eaf198b = undefined;

          switch (task.trialname) {
            case #"killfest_task":
              var_1f5a7d5d44fa5b86 = &function_8a708daa6ff124dd;
              end_func = &function_cd47d47d696193f5;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"killzone_task":
              var_1f5a7d5d44fa5b86 = &function_6aae02a40e2e3c02;
              end_func = &function_5ac3d0ff7a600cd6;
              var_141fa4ee9eaf198b = #"hash_8cab7394cebc0db1";
              var_47ecdfefe42d85a5 = 1;
              break;
            case #"holding_task":
              var_1f5a7d5d44fa5b86 = &function_89a4b9f9bc4fd568;
              end_func = &function_35bb83a0bd23481c;
              var_141fa4ee9eaf198b = #"hash_9d1a39df01856b94";
              var_8689066c8599afe6 = 1;
              break;
            case #"deadeye_task":
              var_1f5a7d5d44fa5b86 = &function_684e1dca7da979c9;
              end_func = &function_eea5bf547c21e761;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"crouch_task":
              var_1f5a7d5d44fa5b86 = &function_66140ef554c6df7c;
              end_func = &function_e2568511c79bcc10;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hipfire_task":
              var_1f5a7d5d44fa5b86 = &function_6b6abc5a5beb79df;
              end_func = &function_5354f5b8f8f00e7f;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_6f285bafad03005c":
              var_1f5a7d5d44fa5b86 = &function_3b5902c939afd55f;
              end_func = &function_4d9eb9121831fdff;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_e5258b343e2c20b8":
              var_1f5a7d5d44fa5b86 = &function_ded6319d67ebcb03;
              end_func = &function_3a52f6f62c763983;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_ba2317c9aed69030":
              var_1f5a7d5d44fa5b86 = &function_8ce0bffd8e864da7;
              end_func = &function_9434cfe0cdf72097;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_73a0cda637a9fddb":
              var_1f5a7d5d44fa5b86 = &function_f68bfccf4cada9b2;
              end_func = &function_1ff7c578c7f8f086;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"equipment_kill_task":
              var_1f5a7d5d44fa5b86 = &function_da4b7f15133fb5da;
              end_func = &function_ad3a23d225ef295e;
              var_141fa4ee9eaf198b = #"hash_6dcfc60a47b1635";
              break;
            case #"hash_b5cc287ee78dd3b1":
              var_1f5a7d5d44fa5b86 = &function_e6e754f384217673;
              end_func = &function_403064dcbc4b84f3;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_646767c5c00709ea":
              var_1f5a7d5d44fa5b86 = &function_40ef98b743cf494e;
              end_func = &function_fcbd7ba16c26f3a2;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_ae8f9e6180549b26":
              var_1f5a7d5d44fa5b86 = &function_1347bd4edb73540b;
              end_func = &function_11f70bbfdb99ff5b;
              var_141fa4ee9eaf198b = #"hash_d6eb02bd68f0601";
              break;
            case #"rcxd_kills":
              var_1f5a7d5d44fa5b86 = &function_a7f6679048d6b8d5;
              end_func = &function_674f8be6e1ea355d;
              var_141fa4ee9eaf198b = #"hash_d6eb02bd68f0601";
              break;
            case #"mangler_cannon_kills":
              var_1f5a7d5d44fa5b86 = &function_2eb5b7b40f13174e;
              end_func = &function_5cb20d8c7c5a11a2;
              var_141fa4ee9eaf198b = #"hash_d6eb02bd68f0601";
              break;
            case #"phd_flopper_kills":
              var_1f5a7d5d44fa5b86 = &function_fb620fbe86cd8684;
              end_func = &function_3727ddd7fbe5ff88;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_3e335e2caf78fc74":
              var_1f5a7d5d44fa5b86 = &function_5737a44a24c52e31;
              end_func = &function_5559d346454317f9;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_a35ae731c6d919b2":
              var_1f5a7d5d44fa5b86 = &function_a6626864de6bb896;
              end_func = &function_d5e8aa6cff06ef9a;
              var_141fa4ee9eaf198b = #"hash_d6eb02bd68f0601";
              break;
            case #"hash_ea48a75c45ceb167":
              var_1f5a7d5d44fa5b86 = &function_5a59a62a35a4398c;
              end_func = &function_d447d7fa331b13a0;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_91dc61486b639fdf":
              var_1f5a7d5d44fa5b86 = &function_3a778efff187fedc;
              end_func = &function_5537a9e3692f0170;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_292de6481f568fc8":
              var_1f5a7d5d44fa5b86 = &function_dca39aacef6b3ecf;
              end_func = &function_416b68942789962f;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_118650abf6b05f4f":
              var_1f5a7d5d44fa5b86 = &function_b1f3f6ce9327e3cc;
              end_func = &function_2531f42cdab1d3e0;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_16c07e6eeb30117d":
              var_1f5a7d5d44fa5b86 = &function_8a44875c338da4a6;
              end_func = &function_b00b07c8a20c18aa;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_ce9fdbcda61d6a64":
              var_1f5a7d5d44fa5b86 = &function_7e1fc4da6da325e3;
              end_func = &function_4bf0cd04dc694763;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_d05df353e9a4f244":
              var_1f5a7d5d44fa5b86 = &function_46d8f4de173b9410;
              end_func = &function_f843b745f166a674;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_ee4baa4bd2e99fbc":
              var_1f5a7d5d44fa5b86 = &function_472508eb0f5ad52b;
              end_func = &function_73408bb7c2b6de7b;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_4cc795708fa32722":
              var_1f5a7d5d44fa5b86 = &function_3cd260ab16dac6a9;
              end_func = &function_786d435822a6f641;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_b889bb5a45343ffb":
              var_1f5a7d5d44fa5b86 = &function_c33dc2b33469e642;
              end_func = &function_f04348c68a436616;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_c8ea9a99174bd498":
              var_1f5a7d5d44fa5b86 = &function_5e88e04229a7e69e;
              end_func = &function_5a80b7d23793abf2;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_25c962afdfe978cd":
              var_1f5a7d5d44fa5b86 = &function_438872664ac2f0f1;
              end_func = &function_2445697244cc29b9;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_6b9680cd639231d9":
              var_1f5a7d5d44fa5b86 = &function_d8a37ed333152fb2;
              end_func = &function_7247a837e3f90686;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_5c31db188171f96":
              var_1f5a7d5d44fa5b86 = &function_f05779fd93f90a8d;
              end_func = &function_fb5dd3c1a2cea025;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_a48ad861d242497c":
              var_1f5a7d5d44fa5b86 = &function_40f4ec7bd8eaddb8;
              end_func = &function_f0df1fe25a780fec;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_68cd1a3a6fa95380":
              var_1f5a7d5d44fa5b86 = &function_e7f9b51efcae602d;
              end_func = &function_432050a0daee2745;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_a3cadba4140aefef":
              var_1f5a7d5d44fa5b86 = &function_f05779fd93f90a8d;
              end_func = &function_fb5dd3c1a2cea025;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_ac981582680bb04f":
              var_1f5a7d5d44fa5b86 = &function_ba0219c238241fa2;
              end_func = &function_8f2d298d69fa67f6;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_16ebae0f38e004ac":
              var_1f5a7d5d44fa5b86 = &function_14917ec5c1e0a5d8;
              end_func = &function_23419b6ecb0be50c;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
            case #"hash_1b9662b3e5586c37":
              var_1f5a7d5d44fa5b86 = &function_ccab5ffc99ff2b8c;
              end_func = &function_c5bf042a19e8b5a0;
              var_141fa4ee9eaf198b = #"hash_193b515058eb9850";
              break;
          }

          function_d8e253939842fa25(task.trialname, task.var_40e8271091a7ffcd, typeindex, taskindex, task.level1time, task.level2time, task.level3time, task.var_47c9e80732806591, task.var_81aa943b3c6085, task.var_3cd507e9a4d604bf, task.var_3cb215e9a4afdbd1, task.var_caf31413692b1ff8, task.trialweight, task.level1mastery, task.level2mastery, task.level3mastery, task.var_b5f00f4c6da195d5, task.var_ebfe6af0ee41141d, var_8689066c8599afe6, var_47ecdfefe42d85a5, task.triallocation, task.var_15bcb9af47b058b8, var_1f5a7d5d44fa5b86, end_func, task.var_7b000dbed04b4b2d, task.var_48513829d1f2cb20, task.waypointstate, var_4b982a86540b7193, var_141fa4ee9eaf198b, task.relicRefs);
        }
      }
    }
  }
}

function function_8c7dd04aa844bd67() {
  var_9ba85fd533164c33 = [];
  var_996b23f3178096ec = undefined;
  [var_1069f7456930c46b, var_499f1feeb9d67e34, var_c37ce4e300923f51] = level function_8d3fdf6f4d0a2eef();

  if(isDefined(level.var_d1b86166c79a010b) && var_1069f7456930c46b.size > 1) {
    var_996b23f3178096ec = level.var_d1b86166c79a010b;
    var_c37ce4e300923f51 = arrayremove(var_c37ce4e300923f51, level.var_d1b86166c79a010b);
    var_499f1feeb9d67e34 = arrayremove(var_499f1feeb9d67e34, level.var_d1b86166c79a010b);
    var_1069f7456930c46b = arrayremove(var_1069f7456930c46b, level.var_d1b86166c79a010b);
  }

  var_b21e306cc44872ec = function_f2b70b9ae4163ff8();

  if(var_b21e306cc44872ec) {
    level.var_fec0dbcf6bc0c4be = [];
  } else {
    var_9ba85fd533164c33 = level.var_fec0dbcf6bc0c4be;
  }

  foreach(challenge in level.var_37426877e454a9c8) {
    if(challenge === level.var_b570c2056b285e27) {
      var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
    } else if(isDefined(challenge.var_3b277b9cda8ea4ad) && challenge.var_3b277b9cda8ea4ad != "") {
      if(challenge.var_3b277b9cda8ea4ad === var_996b23f3178096ec.targetname) {
        var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
      } else if(challenge.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || challenge.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
        if(level utility::flag("pause_tessie_task_wvq_1") || level utility::flag("pause_tessie_task_wvq_2") || level utility::flag("pause_tessie_task_wwq") || level utility::flag("pause_tessie_task_mq") || !level utility::flag("garage_opened")) {
          var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
        }
      } else if(challenge.var_c2afe1a671205584 == #"hash_4cc795708fa32722") {
        if(!utility::flag("ruby_wwq_complete")) {
          var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
        }
      } else if(isDefined(challenge.var_3b277b9cda8ea4ad) && challenge.var_3b277b9cda8ea4ad != "") {
        if(challenge.var_3b277b9cda8ea4ad === var_996b23f3178096ec.targetname) {
          var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
        } else {
          var_cdecdce0a06d8f6f = undefined;

          foreach(var_541f6c88c13dc5b9 in var_1069f7456930c46b) {
            if(var_541f6c88c13dc5b9.targetname == challenge.var_3b277b9cda8ea4ad) {
              var_cdecdce0a06d8f6f = 1;
              break;
            }
          }

          if(!isDefined(var_cdecdce0a06d8f6f)) {
            var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
          }
        }
      }
    }

    if(challenge.var_c2afe1a671205584 == #"mangler_cannon_kills" || challenge.var_c2afe1a671205584 == #"rcxd_kills") {
      foreach(player in level.players) {
        var_6fb860f7c9723d4e = player bgb::is_active("support_group");

        if(var_6fb860f7c9723d4e == 1) {
          var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
          break;
        }
      }
    }

    if(challenge.var_1bbfedd55ef1a7ae && var_c37ce4e300923f51.size == 0 || challenge.var_5286a216ce441593 && var_499f1feeb9d67e34.size == 0) {
      var_9ba85fd533164c33 = arraycombineunique(var_9ba85fd533164c33, [challenge]);
    }
  }

  level.var_37426877e454a9c8 = arrayremove(level.var_37426877e454a9c8, var_9ba85fd533164c33);

  if(level.var_37426877e454a9c8.size <= 0) {
    level.var_37426877e454a9c8 = level.var_f30ca8dcd3d76b94;
  }

  var_dc854a2000e6ed50 = [];

  foreach(challenge in level.var_37426877e454a9c8) {
    var_dc854a2000e6ed50[var_dc854a2000e6ed50.size] = challenge.var_a58b9f66285b1c55;
  }

  level.var_8cff5e93e7f5e8 = utility::random_weighted(level.var_37426877e454a9c8, var_dc854a2000e6ed50);

  if(level.var_8cff5e93e7f5e8.var_1bbfedd55ef1a7ae) {
    level.var_a3eb428773fa9129 = utility::array_random(var_c37ce4e300923f51);
  } else if(level.var_8cff5e93e7f5e8.var_5286a216ce441593) {
    level.var_a3eb428773fa9129 = utility::array_random(var_499f1feeb9d67e34);
  } else if(level.var_8cff5e93e7f5e8.var_3b277b9cda8ea4ad != "") {
    foreach(location in var_1069f7456930c46b) {
      if(location.targetname == level.var_8cff5e93e7f5e8.var_3b277b9cda8ea4ad) {
        level.var_a3eb428773fa9129 = location;
        break;
      }
    }
  } else {
    level.var_a3eb428773fa9129 = utility::array_random(var_1069f7456930c46b);
  }

  if(isDefined(level.var_4833eef421ac6267)) {
    level.var_a3eb428773fa9129 = level.var_4833eef421ac6267;
  }

  if(var_9ba85fd533164c33.size > 0) {
    level.var_37426877e454a9c8 = arraycombine(level.var_37426877e454a9c8, var_9ba85fd533164c33);
  }

  if(isDefined(level.var_a3eb428773fa9129)) {
    level.var_a3eb428773fa9129 function_883cf911add94266(0);
  }
}

function function_f2b70b9ae4163ff8() {
  var_19090c6d5ceab754 = level.var_37426877e454a9c8;

  if(!isDefined(level.var_fec0dbcf6bc0c4be)) {
    level.var_fec0dbcf6bc0c4be = [];
  }

  var_19090c6d5ceab754 = arrayremove(var_19090c6d5ceab754, level.var_fec0dbcf6bc0c4be);
  return var_19090c6d5ceab754.size == 0;
}

function function_8d3fdf6f4d0a2eef() {
  var_499f1feeb9d67e34 = [];
  var_c37ce4e300923f51 = [];
  var_1069f7456930c46b = [];

  foreach(var_541f6c88c13dc5b9 in level.var_3ee17ac0fad9fb3e) {
    var_f574de4c5a0aa702 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(var_541f6c88c13dc5b9.origin));
    var_a216e8aa5c6a0670 = 1;

    if(isDefined(var_f574de4c5a0aa702) && utility::issharedfuncdefined(#"hash_be7eb02741915d95", #"hash_be7eb02741915d95")) {
      profilestart();
      var_a216e8aa5c6a0670 = self[[utility::getsharedfunc(#"hash_be7eb02741915d95", #"hash_be7eb02741915d95")]](var_f574de4c5a0aa702);
      profilestop();
    }

    if(isDefined(var_f574de4c5a0aa702) && var_a216e8aa5c6a0670) {
      var_c96b1c3cfbbd6aac = var_f574de4c5a0aa702 zone_manager::function_9be530aafa9bf229(1, 1);

      if(var_c96b1c3cfbbd6aac.size > 0) {
        if(isDefined(var_541f6c88c13dc5b9)) {
          if(var_541f6c88c13dc5b9.script_label == "must_unlock" && !var_f574de4c5a0aa702.is_enabled) {
            continue;
          }

          var_1069f7456930c46b = arraycombineunique(var_1069f7456930c46b, [var_541f6c88c13dc5b9]);

          switch (var_541f6c88c13dc5b9.script_noteworthy) {
            case #"hash_445b5dfa2a170606":
              var_499f1feeb9d67e34 = arraycombineunique(var_499f1feeb9d67e34, [var_541f6c88c13dc5b9]);
              break;
            case #"hash_822bc1d083b5aa9f":
              var_c37ce4e300923f51 = arraycombineunique(var_c37ce4e300923f51, [var_541f6c88c13dc5b9]);
              break;
            case #"hash_927c40326f210c88":
              var_499f1feeb9d67e34 = arraycombineunique(var_499f1feeb9d67e34, [var_541f6c88c13dc5b9]);
              var_c37ce4e300923f51 = arraycombineunique(var_c37ce4e300923f51, [var_541f6c88c13dc5b9]);
              break;
          }
        }
      }
    }
  }

  if(utility::issharedfuncdefined(#"hash_f2451a0850e06732", #"hash_f2451a0850e06732")) {
    profilestart();
    [var_1069f7456930c46b, var_499f1feeb9d67e34, var_c37ce4e300923f51] = self[[utility::getsharedfunc(#"hash_f2451a0850e06732", #"hash_f2451a0850e06732")]](var_1069f7456930c46b, var_499f1feeb9d67e34, var_c37ce4e300923f51);
    profilestop();
  }

  return [var_1069f7456930c46b, var_499f1feeb9d67e34, var_c37ce4e300923f51];
}

function function_11956b77accdefca() {
  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

  if(getDvar(@ "hash_d1f265cf095ba53", "") != "") {
    self.var_84a62ee7b6bedad = getDvar(@ "hash_d1f265cf095ba53");
  }

  if(!isDefined(self.var_8fe329a6d815cd29)) {
    if(isDefined(level.gametypebundle.var_491e3a85ef39e784)) {
      self.var_8fe329a6d815cd29 = content_manager::spawn_script_model(self, level.gametypebundle.var_491e3a85ef39e784, 1, 1);
    } else if(isDefined(s_bundle.model) && !isDefined(self.var_84a62ee7b6bedad)) {
      self.var_8fe329a6d815cd29 = content_manager::spawn_script_model(self, s_bundle.model, 1, 1);
    } else {
      self.var_8fe329a6d815cd29 = spawnscriptable(self.var_84a62ee7b6bedad, self.origin, self.angles);
    }
  }

  self.var_8fe329a6d815cd29.unresolved_collision_func = &function_423a93c38bc97db8;
  self.var_8fe329a6d815cd29.override_unresolved_collision = &function_8f51f22548e97a75;

  if(!isDefined(self.script_currency)) {
    self.script_currency = level.var_13507d8e1dd3ee3d;
  }

  if(!isDefined(self.radius)) {
    self.radius = 96;
  }

  if(!isDefined(self.script_cost)) {
    self.script_cost = 500;
  }

  if(!isDefined(self.var_8fe329a6d815cd29.interact)) {
    fwd = anglesToForward(self.var_8fe329a6d815cd29.angles);
    var_6c22bc8fd556d095 = self.var_8fe329a6d815cd29.origin + fwd * 20;
    self.var_8fe329a6d815cd29.interact = interaction::register_interact(var_6c22bc8fd556d095 + (0, 0, 55), 60, &function_90142a4044a57c1e, undefined, undefined, undefined, undefined, "HINT_BUTTON");
    self.var_8fe329a6d815cd29.interact setusefov(80);
    self.var_8fe329a6d815cd29.interact sethintonobstruction("hide");
    self.var_8fe329a6d815cd29.interact interaction::function_316e9b54139e4683(&function_5ed3d43991500ce);
    self.var_8fe329a6d815cd29.interact interaction::function_3d5329c553924b3();
  }

  if(self.var_8fe329a6d815cd29.interact tagexists("tag_hint")) {
    self.var_8fe329a6d815cd29.interact sethinttag("tag_hint");
  }

  self.var_8fe329a6d815cd29.interact.var_14dfd44b525c3fb3 = self;
}

function function_883cf911add94266(b_immediate) {
  level notify(#"hash_b6ffe4383f8ea75e");
  function_3d9183b4c60042fd(1);

  if(self.var_77dc9d6c136a06a6 == 1) {
    level waittill(#"hash_b6ffe4383f8ea75e");
  }

  function_11956b77accdefca();

  if(utility::issharedfuncdefined(#"hash_1d7f6cc83b109f24", #"hash_1d7f6cc83b109f24")) {
    level[[utility::getsharedfunc(#"hash_1d7f6cc83b109f24", #"hash_1d7f6cc83b109f24")]]();
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  self.var_86cc9ebeeb479011 = 1;
  self.var_8fe329a6d815cd29.var_2f3e90aef9e60bdd = 1;

  if(isDefined(self.var_8fe329a6d815cd29)) {
    self.var_5bdc536811288de0 = 1;
    self.var_4a5149b7324cc691 = 1;

    if(b_immediate) {
      self.var_8fe329a6d815cd29.unresolved_collision_func = &function_423a93c38bc97db8;
      self.var_8fe329a6d815cd29.override_unresolved_collision = &function_8f51f22548e97a75;
      self.var_8fe329a6d815cd29 show();
      self.var_8fe329a6d815cd29.interact function_de48127d5b3b7e8c();
      self.var_5bdc536811288de0 = undefined;
    } else {
      self.var_8fe329a6d815cd29 show();
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("on", "static");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "spawn_in");

      if(self.script_parameters == "0") {
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate");
        wait 1;
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate");
      } else if(self.script_parameters == "1") {
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate_half");
        wait 1;
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_half");
      } else {
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate_minimal");
        wait 1;
        self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_minimal");
      }

      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("spawn", "show");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "show");
      wait 1.5;
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "idle");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("model_and_collision", "show");
      function_5c255c52a547a609();
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient", "show");
      self.var_8fe329a6d815cd29.interact function_de48127d5b3b7e8c();
      self.var_5bdc536811288de0 = undefined;
    }

    self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "idle");
    var_90db3ca596abe899 = function_3627db2cb6b33dfe(self.script_location);

    foreach(col in var_90db3ca596abe899) {
      col.unresolved_collision_func = &function_423a93c38bc97db8;
      col.override_unresolved_collision = &function_8f51f22548e97a75;
      col solid();
      col disconnectPaths();
    }

    self.var_8fe329a6d815cd29 solid();
    self.var_8fe329a6d815cd29 disconnectPaths();
    s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

    if(isDefined(self.var_8fe329a6d815cd29.interact) && isDefined(s_bundle)) {
      function_c404e4ff729071ca();

      switch (level.var_cb48db2973f5da0) {
        case 1:
          self.script_cost = s_bundle.level1cost;
          break;
        case 2:
          self.script_cost = s_bundle.level2cost;
          break;
        case 3:
          self.script_cost = s_bundle.level3cost;
          break;
        case 4:
          self.script_cost = s_bundle.var_b2efa8663d73ce5d;
          break;
      }

      self.var_8fe329a6d815cd29.interact interaction::function_316e9b54139e4683(&function_5ed3d43991500ce);

      if(isDefined(level.gametypebundle.var_491e3a85ef39e784)) {
        function_c337088ceb0b5c57(self.var_8fe329a6d815cd29);
      }
    }

    self.var_8fe329a6d815cd29.var_2f3e90aef9e60bdd = undefined;
    level notify(#"task_spawned");
    zone_index = -1;
    var_8189bbcf9d173f01 = getclosestpointonnavmesh(self.var_8fe329a6d815cd29.origin);

    if(!isDefined(var_8189bbcf9d173f01)) {
      var_8189bbcf9d173f01 = self.var_8fe329a6d815cd29.origin;
    }

    zone = zone_manager::function_90e5c3e2272b0130(var_8189bbcf9d173f01);

    if(isDefined(zone)) {
      zone_index = level.calloutglobals.areaidmap[zone.display_name];
    }

    if(!isDefined(zone_index)) {
      zone_index = -1;
    }

    setomnvar("ui_zm_current_trial_zone_index", zone_index);
    waitframe();
    thread function_8aa00e759afe9612();

    if(level.gametypebundle.var_1f997f75ab03363a) {
      level.var_e729eef302779890 = randomintrange(2, 5);
    } else {
      level.var_e729eef302779890 = randomintrange(2, 5);
    }

    hud_util::showsplashtoall("sat_zm_tedd_tasks_spawned");
    var_7a56e95c47567b86 = utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "tedd");
    self.var_7a56e95c47567b86 = var_7a56e95c47567b86;
  }
}

function function_8aa00e759afe9612() {
  level endon(#"game_ended");
  level endon(#"hash_b6ffe4383f8ea75e");
  maxdistance = 490000;
  heightstep = 200;
  level.var_dbeefd390ddc15be = 1;

  while(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
    maxheight = 1000;
    currentheight = 0;
    level.var_dbeefd390ddc15be = 1;

    while(currentheight <= maxheight) {
      upvector = anglestoup(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.angles) * currentheight;

      foreach(player in level.players) {
        dist = distance2dsquared(player.origin, level.var_a3eb428773fa9129.var_8fe329a6d815cd29.origin + upvector);

        if(dist <= maxdistance || level.var_fe14ab33acc04da3) {
          self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "off");
          level.var_dbeefd390ddc15be = undefined;
        }
      }

      if(level.var_dbeefd390ddc15be && !level.var_fe14ab33acc04da3) {
        if(level.var_a3eb428773fa9129.script_parameters == "0") {
          level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate");
        } else if(level.var_a3eb428773fa9129.script_parameters == "1") {
          level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_half");
        } else {
          level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_minimal");
        }
      }

      currentheight += heightstep;
      waitframe();
    }

    wait 0.1;
  }
}

function function_de48127d5b3b7e8c() {
  self setusableenabled(1);
}

function function_3d9183b4c60042fd(b_immediate) {
  level endon(#"hash_b6ffe4383f8ea75e");

  if(isDefined(self.var_7a56e95c47567b86)) {
    self.var_7a56e95c47567b86 delete();
  }

  if(isDefined(self.var_8fe329a6d815cd29)) {
    if(self.var_8fe329a6d815cd29.var_2f3e90aef9e60bdd) {
      return;
    }

    self.var_86cc9ebeeb479011 = 0;
    self.var_77dc9d6c136a06a6 = 1;
    level.var_4584d2a490bee346 = 0;
    level.var_b21212eb5055e9a5 = 0;
    level.var_69fd32cd84096bd4 = 0;
    self.var_8fe329a6d815cd29.interact setusableenabled(0);
    self.var_4a5149b7324cc691 = undefined;

    if(b_immediate) {
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("spawn", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("model_and_collision", "hide");
      function_259156271c99e60a();
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "spawn_out");

      if(isDefined(self.var_8fe329a6d815cd29.objid)) {
        if(self.var_8fe329a6d815cd29.objid != -1 && !objidpoolmanager::function_fb05d646a96ed99e(self.var_8fe329a6d815cd29.objid)) {
          objidpoolmanager::update_objective_state(self.var_8fe329a6d815cd29.objid, "done");
          objidpoolmanager::returnobjectiveid(self.var_8fe329a6d815cd29.objid);
        }
      }

      if(!isDefined(self.var_93fd029a7f29bcbe)) {
        var_90db3ca596abe899 = function_3627db2cb6b33dfe(self.script_location);

        foreach(col in var_90db3ca596abe899) {
          col notsolid();
          col connectpaths();
        }
      }

      self.var_8fe329a6d815cd29 notsolid();
      self.var_8fe329a6d815cd29 connectpaths();
      self.var_8fe329a6d815cd29 hide();
      self.var_8fe329a6d815cd29 delete();
    } else {
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("spawn", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "off");
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "spawn_out");
      wait 2;
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("model_and_collision", "hide");
      function_259156271c99e60a();
      self.var_8fe329a6d815cd29 notsolid();
      self.var_8fe329a6d815cd29 connectpaths();

      if(!isDefined(self.var_93fd029a7f29bcbe)) {
        var_90db3ca596abe899 = function_3627db2cb6b33dfe(self.script_location);

        foreach(col in var_90db3ca596abe899) {
          col notsolid();
          col connectpaths();
        }
      }

      if(isDefined(self.var_93fd029a7f29bcbe)) {
        var_66ce5928d969281a = self.var_93fd029a7f29bcbe.chest;
        var_66ce5928d969281a thread namespace_e9b9b9f95177a5c7::function_9275e2f3d8ac4142(self.var_93fd029a7f29bcbe.var_31787519cbb35a4f, self.var_93fd029a7f29bcbe.hint_data, self.var_93fd029a7f29bcbe.var_e8aa2a0ad735c1c1, self.var_93fd029a7f29bcbe.var_fb60a0abebdb7013);
        self.var_93fd029a7f29bcbe = undefined;
      }

      if(isDefined(self.var_8fe329a6d815cd29.objid)) {
        if(self.var_8fe329a6d815cd29.objid != -1 && !objidpoolmanager::function_fb05d646a96ed99e(self.var_8fe329a6d815cd29.objid)) {
          objidpoolmanager::update_objective_state(self.var_8fe329a6d815cd29.objid, "done");
          objidpoolmanager::returnobjectiveid(self.var_8fe329a6d815cd29.objid);
        }
      }

      wait 2;
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "off");
      wait 2;
      self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "off");
      wait 0.1;
      self.var_8fe329a6d815cd29 notsolid();
      self.var_8fe329a6d815cd29 connectpaths();
      self.var_8fe329a6d815cd29 hide();
      self.var_8fe329a6d815cd29 delete();
    }

    self.var_f4a2b9e156cf4739 = undefined;
    self.var_77dc9d6c136a06a6 = undefined;
    level notify(#"hash_b6ffe4383f8ea75e");
  }
}

function function_ea7e65df624ea3d5(sparams) {
  self endon(#"disconnect");

  if(isDefined(level.var_a3eb428773fa9129)) {
    if(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.var_2f3e90aef9e60bdd) {
      return;
    }

    level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact setusableenabled(0);
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 delete();
    level.var_a3eb428773fa9129 function_11956b77accdefca();
    s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

    if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29.unresolved_collision_func = &function_423a93c38bc97db8;
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29.override_unresolved_collision = &function_8f51f22548e97a75;
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 show();

      if(level.var_a3eb428773fa9129.script_parameters == "0") {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate_simple");
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate");
      } else if(level.var_a3eb428773fa9129.script_parameters == "1") {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate_half_simple");
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_half");
      } else {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate_minimal_simple");
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate_minimal");
      }

      if(level.var_fd94a3cfab1edb0) {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact setusableenabled(0);
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("active", "activate");
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "active_simple");
      } else {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "idle");
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact function_de48127d5b3b7e8c();
      }

      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "show");
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("model_and_collision", "show");
      level.var_a3eb428773fa9129 function_5c255c52a547a609();
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient", "show_simple");
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "idle");
      var_90db3ca596abe899 = function_3627db2cb6b33dfe(level.var_a3eb428773fa9129.script_location);

      foreach(col in var_90db3ca596abe899) {
        col.unresolved_collision_func = &function_423a93c38bc97db8;
        col.override_unresolved_collision = &function_8f51f22548e97a75;
        col solid();
        col disconnectPaths();
      }

      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 solid();
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 disconnectPaths();
      s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

      if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact) && isDefined(s_bundle)) {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact interaction::function_316e9b54139e4683(&function_5ed3d43991500ce);
      }

      zone_index = -1;
      var_8189bbcf9d173f01 = getclosestpointonnavmesh(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.origin);

      if(!isDefined(var_8189bbcf9d173f01)) {
        var_8189bbcf9d173f01 = level.var_a3eb428773fa9129.var_8fe329a6d815cd29.origin;
      }

      zone = level.var_a3eb428773fa9129 zone_manager::function_90e5c3e2272b0130(var_8189bbcf9d173f01);

      if(isDefined(zone)) {
        zone_index = level.calloutglobals.areaidmap[zone.display_name];
      }

      if(!isDefined(zone_index)) {
        zone_index = -1;
      }

      setomnvar("ui_zm_current_trial_zone_index", zone_index);

      if(level.var_38e41e5bcaec2a1d) {
        level.var_a3eb428773fa9129 waittill(#"hash_c9f662e8d01eeb9b");
        setomnvar("ui_zm_current_trial_id", level.var_8cff5e93e7f5e8.var_7c00f823b7c297d4 + 1);
        setomnvar("ui_zm_current_trial_type", level.var_8cff5e93e7f5e8.var_19cd9b8d08f8a7c9 + 1);

        foreach(player in level.players) {
          if(player getclientomnvar("ui_zm_current_trial_status") != 1) {
            player setclientomnvar("ui_zm_current_trial_status", 1);
            player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
          }
        }

        setomnvar("ui_zm_current_trial_time", 0);
        setomnvar("ui_zm_current_trial_time_notify", gettime());
        setomnvar("ui_zm_current_trial_time_frozen", 0);
        setomnvar("ui_zm_current_trial_mastery_progress", level.var_cde3c65b9c3b5dfb);
        setomnvar("ui_zm_current_trial_mastery_progress_max", int(level.var_9db69a5996e3cc92));
        level function_e9e1e5f03716ae0f();
      } else if(level.var_fd94a3cfab1edb0) {
        if(isDefined(level.var_8cff5e93e7f5e8)) {
          setomnvar("ui_zm_current_trial_id", level.var_8cff5e93e7f5e8.var_7c00f823b7c297d4 + 1);
          setomnvar("ui_zm_current_trial_type", level.var_8cff5e93e7f5e8.var_19cd9b8d08f8a7c9 + 1);

          foreach(player in level.players) {
            if(player getclientomnvar("ui_zm_current_trial_status") != 1) {
              player setclientomnvar("ui_zm_current_trial_status", 1);
              player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
            }
          }

          setomnvar("ui_zm_current_trial_time", level.var_77be3669189a4fe3);
          setomnvar("ui_zm_current_trial_time_notify", gettime());
          setomnvar("ui_zm_current_trial_time_frozen", 0);
          setomnvar("ui_zm_current_trial_mastery_progress", level.var_cde3c65b9c3b5dfb);
          setomnvar("ui_zm_current_trial_mastery_progress_max", int(level.var_9db69a5996e3cc92));
          level function_e9e1e5f03716ae0f();
        }
      }

      waitframe();
    }
  }
}

function private function_f1825091ce1dfa02(instance) {
  var_60be27428dad0213 = instance;
  var_93e4a0a8514ca47e = instance.targetname;

  if(!isDefined(level.var_c146fa0920318887)) {
    level.var_c146fa0920318887 = [];
  }

  level.var_c146fa0920318887 = arraycombineunique(level.var_c146fa0920318887, [var_60be27428dad0213]);
  level.var_31998b7ccf36d152[var_93e4a0a8514ca47e] = var_60be27428dad0213;
  var_90db3ca596abe899 = function_3627db2cb6b33dfe(instance.script_location);

  foreach(col in var_90db3ca596abe899) {
    col notsolid();
    col connectpaths();
  }
}

function function_3627db2cb6b33dfe(var_be0b569819ed320) {
  var_90db3ca596abe899 = [];
  var_5d90897eaecbeed3 = getEntArray("task_col", #targetname);

  if(isDefined(var_5d90897eaecbeed3)) {
    foreach(task_col in var_5d90897eaecbeed3) {
      if(task_col.script_location == var_be0b569819ed320) {
        var_90db3ca596abe899[var_90db3ca596abe899.size] = task_col;
      }
    }
  }

  return var_90db3ca596abe899;
}

function function_423a93c38bc97db8(hitent, penetration) {
  hitent endon(#"death_or_disconnect");

  if(isPlayer(hitent) && isalive(hitent)) {
    if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.angles)) {
      forwardangle = anglesToForward(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.angles);

      if(isDefined(forwardangle)) {
        forwardvec = vectorNormalize(forwardangle);

        if(isDefined(forwardvec)) {
          hitent setOrigin(hitent.origin + forwardvec * 64, 0);
        }
      }
    }
  }
}

function function_8f51f22548e97a75(player, var_cd23ffceb48dc4b) {
  function_423a93c38bc97db8(player, undefined);
}

function function_90142a4044a57c1e(player) {
  if(player.interactions_disabled) {
    return;
  }

  if(player.var_2314a9263fbe04b9) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(level.var_a3eb428773fa9129)) {
    return;
  }

  if(isDefined(level.var_a3eb428773fa9129.var_5bdc536811288de0)) {
    return;
  }

  if(isDefined(player) && isDefined(self.var_14dfd44b525c3fb3.script_currency) && isDefined(self.var_14dfd44b525c3fb3.script_cost)) {
    if(!player currency::attempt_purchase(self.var_14dfd44b525c3fb3.script_currency, self.var_14dfd44b525c3fb3.script_cost, undefined, undefined, #"magicbox")) {
      return;
    }
  }

  if(isDefined(level.var_a3eb428773fa9129) && isDefined(player)) {
    level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0 = player;
  }

  if(isDefined(self.var_14dfd44b525c3fb3.var_8fe329a6d815cd29)) {
    self.var_14dfd44b525c3fb3.var_8fe329a6d815cd29 thread function_f1f31c26130bea5b();
  }
}

function private function_5ed3d43991500ce(usable, player) {
  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

  if(isDefined(player) && isDefined(usable)) {
    if(player.interactions_disabled || player.var_2314a9263fbe04b9) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }

    if(isDefined(usable.var_14dfd44b525c3fb3)) {
      teddtask = usable.var_14dfd44b525c3fb3;
      hintstring_obj = {
        #var_d3e5c3e8160e26e1: teddtask.script_cost, #var_776a268784e089af: s_bundle.var_896c522ebda5d26b, #icon: s_bundle.var_e3bf65edeca285e, #description: s_bundle.var_9b8424046d25022c, #buttoncallout: s_bundle.var_e4e8a2d45e333293, #title: s_bundle.var_e6f7d2cea8dd392d, #params: [teddtask.script_cost], #type: "HINT_BUTTON"};

      if(player currency::function_a1686337d9f29f1f(teddtask.script_currency, teddtask.script_cost)) {
        hintstring_obj.string = &"trials/trial_activate_generic";
        return hintstring_obj;
      } else {
        hintstring_obj.aux_text = s_bundle.var_f0c4b156ae620bcc;
        hintstring_obj.var_776a268784e089af = s_bundle.var_a9325a4692c22dca;
        hintstring_obj.interactable = 0;
        hintstring_obj.string = &"trials/trial_not_enough_essence_generic";
        return hintstring_obj;
      }
    }
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_d8e253939842fa25(var_4f948c12899894f, var_1eb656d799bbcf67, var_88f56b6daf11accd, var_35d49881a8ec01ba, var_eae75eeed3b54a3d, var_eae75beed3b543a4, var_eae75ceed3b545d7, var_eae759eed3b53f3e, var_d250a8a38be13e37, var_94ef8310ba429cba, var_95126d10ba68b410, var_b20b97cf2f99e58e, var_550074b1274cf10f, var_a42c54f869445e0c, var_a42c57f8694464a5, var_a42c56f869446272, var_a42c51f869445773, var_3f77d5fa92c1edbb, var_7a8f8c60006edb29, var_f258025b0635658, var_874c2879dc7ec22b, var_5766690c6e23b0c5, var_710a0110f17b43ea, var_1ac8ec3543ec9fa6, var_d0e631fd03498040, var_48513829d1f2cb20, var_83417edbb9168097, var_4b982a86540b7193, var_141fa4ee9eaf198b, var_777eba4f39e3c87d) {
  if(!(isDefined(var_710a0110f17b43ea) && isDefined(var_1ac8ec3543ec9fa6))) {
    return;
  }

  var_5dc3a271f3cb3d31 = {
    #var_141fa4ee9eaf198b: var_141fa4ee9eaf198b, #var_777eba4f39e3c87d: var_777eba4f39e3c87d, #var_b49e438b01021ce8: var_4b982a86540b7193, #var_e9d09ea2658f5eb7: var_83417edbb9168097, #var_d19cfc327f3899a1: var_48513829d1f2cb20, #var_49db79060a915125: var_d0e631fd03498040, #var_ddde6d4cc052ebe8: var_1ac8ec3543ec9fa6, #var_37fdbef52cfb542c: var_710a0110f17b43ea, #var_b0d851194bdb1a0f: var_5766690c6e23b0c5, #var_3b277b9cda8ea4ad: var_874c2879dc7ec22b, #var_5286a216ce441593: var_f258025b0635658, #var_1bbfedd55ef1a7ae: var_7a8f8c60006edb29, #var_d4b4bbc33aaa2ac8: var_b20b97cf2f99e58e, #var_3f77d5fa92c1edbb: var_3f77d5fa92c1edbb, #var_ea032a4b836e0865: var_a42c51f869445773, #var_ea03234b836df900: var_a42c56f869446272, #var_ea03244b836dfb33: var_a42c57f8694464a5, #var_ea03254b836dfd66: var_a42c54f869445e0c, #var_a58b9f66285b1c55: var_550074b1274cf10f, #var_2e99a503f8dbc90a: var_95126d10ba68b410, #var_2ebc8f03f901e060: var_94ef8310ba429cba, #var_2df14274fabaa1fd: var_d250a8a38be13e37, #var_51379032d0af2dfc: var_eae759eed3b53f3e, #var_51378f32d0af2bc9: var_eae75ceed3b545d7, #var_51378e32d0af2996: var_eae75beed3b543a4, #var_51378d32d0af2763: var_eae75eeed3b54a3d, #var_7c00f823b7c297d4: var_35d49881a8ec01ba, #var_19cd9b8d08f8a7c9: var_88f56b6daf11accd, #str_name: var_1eb656d799bbcf67, #var_c2afe1a671205584: var_4f948c12899894f
  };
  level.var_f30ca8dcd3d76b94 = arraycombineunique(level.var_f30ca8dcd3d76b94, [var_5dc3a271f3cb3d31]);
}

function function_f1f31c26130bea5b() {
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  objicon = "ui_icon_zm_tasks_icon_backer_blue_with_TEDD_task_machine";

  if(isDefined(s_bundle.objectiveicon)) {
    objicon = s_bundle.objectiveicon;
  }

  if(level.var_8cff5e93e7f5e8.var_e9d09ea2658f5eb7 != "invalid") {
    self.objid = objidpoolmanager::requestobjectiveid();

    if(isDefined(self.objid)) {
      if(self.objid != -1) {
        objidpoolmanager::objective_set_play_intro(self.objid, 1);
        objidpoolmanager::objective_set_play_outro(self.objid, 1);
        objective_setbackground(self.objid, 1);

        if(level.var_8cff5e93e7f5e8.var_e9d09ea2658f5eb7 == "zone") {
          var_de92d0855b0b9242 = undefined;
          var_282aa741bc6ff67d = utility::getStructArray("task_waypoint", "script_noteworthy");

          foreach(waypoint in var_282aa741bc6ff67d) {
            if(waypoint.targetname == level.var_a3eb428773fa9129.targetname) {
              var_de92d0855b0b9242 = waypoint;
            }
          }

          if(isDefined(var_de92d0855b0b9242)) {
            objective_setbackground(self.objid, 1);
            objidpoolmanager::function_586b631e7bbb592a(self.objid, 0);
          }
        } else if(level.var_8cff5e93e7f5e8.var_e9d09ea2658f5eb7 == "local") {
          objidpoolmanager::objective_add_objective(self.objid, "current", self.origin + (0, 0, 120), objicon, "icon_small");
          objidpoolmanager::function_de3fb937d4f45f38(self.objid, 350, 170);
          objective_setbackground(self.objid, 1);
        }
      }
    }
  }

  utility::function_7c10ea82c1e305b8("flipbook", "active");
  thread function_c3208bba04f8b545(level.var_8cff5e93e7f5e8);
}

function function_c3208bba04f8b545(var_5dc3a271f3cb3d31) {
  if(!(isDefined(level.var_a3eb428773fa9129) && isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29))) {
    return;
  }

  level utility::flag_clear("rbz_allow_exfil");
  level.var_fd94a3cfab1edb0 = 1;
  level.var_38e41e5bcaec2a1d = 1;

  if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact)) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29.interact setusableenabled(0);
  }

  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("active", "activate");
  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "active");

  if(!isDefined(var_5dc3a271f3cb3d31)) {
    zone = level.var_a3eb428773fa9129 zone_manager::function_90e5c3e2272b0130(level.var_a3eb428773fa9129.origin);
    assert(isDefined(var_5dc3a271f3cb3d31), "<dev string:x24>" + level.var_6781718da4f78d1c.roundnumber + "<dev string:x69>" + zone.display_name);
    var_5dc3a271f3cb3d31 = level.var_37426877e454a9c8[0];
  }

  level.var_885dd881b6fcc525 = [];
  function_57c54c0a6db240f7();

  if(isDefined(level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0)) {
    foreach(player in level.players) {
      player thread hud_message::showsplash("sat_zm_tedd_tasks_initiated", 0, level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0);
    }

    if(isDefined(var_5dc3a271f3cb3d31) && isDefined(level.var_a3eb428773fa9129)) {
      level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0 callback::callback("teddtask_used", {
        #round_scaler: level.var_cb48db2973f5da0, #cost: level.var_a3eb428773fa9129.script_cost, #currency: level.var_a3eb428773fa9129.script_currency, #var_7c00f823b7c297d4: var_5dc3a271f3cb3d31.var_7c00f823b7c297d4, #var_19cd9b8d08f8a7c9: var_5dc3a271f3cb3d31.var_19cd9b8d08f8a7c9, #var_c2afe1a671205584: var_5dc3a271f3cb3d31.var_c2afe1a671205584, #player: level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0
      });
    }
  }

  function_e50c56e1bd4fa538(var_5dc3a271f3cb3d31);
  waitframe();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"tasks");
  level thread overlord::playevent(level.var_8cff5e93e7f5e8.var_141fa4ee9eaf198b, function_bc01a392b11e1af6(), 1);
  level.var_a3eb428773fa9129.var_41c88f190b4433e = 1;
  zone_index = -1;
  zone = level.var_a3eb428773fa9129 zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.var_a3eb428773fa9129.origin));

  if(isDefined(zone)) {
    zone_index = level.calloutglobals.areaidmap[zone.display_name];
  }

  if(!isDefined(zone_index)) {
    zone_index = -1;
  }

  setomnvar("ui_zm_current_trial_zone_index", zone_index);

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_current_trial_status", 1);
    player setclientomnvar("ui_zm_current_trial_status_notify", gettime());

    if(!player callback::exists(#"player_death", &function_1096404509b6527b)) {
      player callback::add(#"player_death", &function_1096404509b6527b);
    }
  }

  ui::lui_registercallback("trials_ui_tracker_showing", &function_947f2b5cff5cbd7c);
  level.var_a3eb428773fa9129 waittill(#"hash_fe551c249c55c786");
  level.var_38e41e5bcaec2a1d = undefined;

  if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
    function_5baaaa47135fa58e();
  }

  if(isDefined(level.var_8cff5e93e7f5e8.var_37fdbef52cfb542c)) {
    level thread[[level.var_8cff5e93e7f5e8.var_37fdbef52cfb542c]]();
  }

  if(!(isDefined(level.var_a3eb428773fa9129) && isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29))) {
    function_e6faa5d7cff4d9b5();
    return;
  }

  setomnvar("ui_zm_current_trial_time", level.var_68b73c1f26c12d81);
  setomnvar("ui_zm_current_trial_time_notify", gettime());
  setomnvar("ui_zm_current_trial_time_frozen", 0);
  var_f9073b9a68fe2fe = level.var_68b73c1f26c12d81 + 1;
  level.var_77be3669189a4fe3 = var_f9073b9a68fe2fe;
  thread function_5fff597ce88f56e7();
  level callback::callback("teddtask_begin", {
    #var_8ffe4f7f50130b8e: level.var_a3eb428773fa9129
  });

  while(level.var_77be3669189a4fe3 > 0) {
    if(isDefined(level.mastery_achieved) && level.mastery_achieved) {
      break;
    }

    if(!level.var_a3eb428773fa9129.var_d9d7f9ce3106b5a5) {
      level.var_77be3669189a4fe3 -= 1;
    }

    wait 1;
  }

  params = spawnStruct();
  params.var_c2afe1a671205584 = var_5dc3a271f3cb3d31.var_c2afe1a671205584;
  params.var_19cd9b8d08f8a7c9 = var_5dc3a271f3cb3d31.var_19cd9b8d08f8a7c9;
  params.var_7c00f823b7c297d4 = var_5dc3a271f3cb3d31.var_7c00f823b7c297d4;
  params.mastery_achieved = istrue(level.mastery_achieved);
  params.round_scaler = level.var_cb48db2973f5da0;
  level callback::callback("tedd_task_end", params);
  function_e6faa5d7cff4d9b5();
}

function function_1096404509b6527b(params) {
  self setclientomnvar("ui_zm_current_trial_status", 0);
  self setclientomnvar("ui_zm_current_trial_status_notify", gettime());
}

function function_947f2b5cff5cbd7c(index) {
  if(isDefined(level.var_a3eb428773fa9129)) {
    level.var_a3eb428773fa9129 notify(#"hash_fe551c249c55c786");
  }
}

function function_5fff597ce88f56e7() {
  level endon(#"game_ended");
  level endon(#"task_ended");

  while(function_599ed71d54c4c3f8()) {
    waitframe();
  }

  thread function_295e271509e713db();
}

function function_295e271509e713db() {
  if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.objid)) {
    if(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.objid != -1 && !objidpoolmanager::function_fb05d646a96ed99e(self.var_8fe329a6d815cd29.objid)) {
      objidpoolmanager::update_objective_state(level.var_a3eb428773fa9129.var_8fe329a6d815cd29.objid, "done");
      objidpoolmanager::returnobjectiveid(self.var_8fe329a6d815cd29.objid);
    }
  }

  foreach(player in level.players) {
    if(level.var_a3eb428773fa9129.var_37f3a4cd8252c9f0 == player && isalive(player)) {
      var_d0f404e9d508eca2 = player currency::get_currency_amount(level.var_a3eb428773fa9129.script_currency);

      if(isDefined(var_d0f404e9d508eca2)) {
        player currency::set_currency_amount(level.var_a3eb428773fa9129.script_currency, var_d0f404e9d508eca2 + level.var_a3eb428773fa9129.script_cost);
      }
    }

    player setclientomnvar("ui_zm_current_trial_status", 0);
    player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
  }

  hud_util::showsplashtoall("sat_zm_tedd_tasks_interrupted");
  level thread overlord::playevent(#"hash_d5cc35c5c9000d4d", function_bc01a392b11e1af6(), 1.5);
  thread function_e6faa5d7cff4d9b5(1);
}

function function_df1d0aafdcb2dfbf() {
  level val::set("task_default_igc", "task_logic_activate", 0);
}

function function_8be3679f517ca7cc() {
  level val::reset("task_default_igc", "task_logic_activate");
}

function function_e6faa5d7cff4d9b5(var_2274cdf01688dac3) {
  level endon(#"game_ended");
  level notify(#"task_ended");

  if(!isDefined(level.var_a3eb428773fa9129)) {
    return;
  }

  level.var_a3eb428773fa9129.var_41c88f190b4433e = undefined;
  level.var_a3eb428773fa9129.var_93fd029a7f29bcbe = undefined;

  if(level.mastery_achieved) {
    wait 2;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);

  if(!(isDefined(level.var_fd94a3cfab1edb0) && isDefined(level.var_a3eb428773fa9129))) {
    return;
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"tasks");

  if(isDefined(level.var_8cff5e93e7f5e8.var_ddde6d4cc052ebe8)) {
    result = level[[level.var_8cff5e93e7f5e8.var_ddde6d4cc052ebe8]]();
  } else {
    result = 0;
  }

  var_fecc241138e16319 = result / level.var_9db69a5996e3cc92 * 100;
  var_41a3e1ffba3bfb89 = 0;
  var_2fcb72615cb514bd = 0;

  if(!isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
    return;
  }

  if(var_fecc241138e16319 < s_bundle.var_f3fea6b3e058e8c0) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "fail");
    var_41a3e1ffba3bfb89 = 2;
    level.var_a3eb428773fa9129.var_f4a2b9e156cf4739 = 1;

    if(!var_2274cdf01688dac3) {
      level thread overlord::playevent(#"hash_44db123ad714392", function_bc01a392b11e1af6());
    }
  } else {
    var_31787519cbb35a4f = s_bundle.var_c7002265bee68505;

    if(var_fecc241138e16319 < s_bundle.intermediatepercentage) {
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "rare");
      var_2fcb72615cb514bd = 1;
      var_31787519cbb35a4f = s_bundle.var_c7002265bee68505;

      if(!var_2274cdf01688dac3) {
        level thread overlord::playevent(#"hash_6c7d5f7edbe82d7c", function_bc01a392b11e1af6());
      }
    } else if(var_fecc241138e16319 < s_bundle.masterypercentage) {
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "epic");
      var_2fcb72615cb514bd = 2;
      var_31787519cbb35a4f = s_bundle.var_8ffbdb5b82e4551a;

      if(!var_2274cdf01688dac3) {
        level thread overlord::playevent(#"hash_ef362852d34468a0", function_bc01a392b11e1af6());
      }
    } else {
      level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "legendary");
      var_2fcb72615cb514bd = 3;
      var_31787519cbb35a4f = s_bundle.var_6fdc3121083383a2;

      if(!var_2274cdf01688dac3) {
        level thread overlord::playevent(#"hash_1f7faa9e7ae50bae", function_bc01a392b11e1af6());
      }

      foreach(player in level.players) {
        player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_taskforce");
      }
    }

    level notify(#"hash_84b651e3865fd37a", var_2fcb72615cb514bd);
    level notify(#"trial_result", var_2fcb72615cb514bd);
    var_e8aa2a0ad735c1c1 = function_32b62cccbe496c72(var_2fcb72615cb514bd, level.var_cb48db2973f5da0);
    chest = function_c5298f8ce7c4a4cb(level.var_a3eb428773fa9129.targetname);
    params = spawnStruct();
    params.var_2fcb72615cb514bd = var_2fcb72615cb514bd;
    params.chest = chest;
    params.struct = level.var_a3eb428773fa9129.targetname;
    level callback::callback("teddtask_complete", params);

    if(isDefined(chest) && function_599ed71d54c4c3f8()) {
      var_93fd029a7f29bcbe = spawnStruct();
      var_93fd029a7f29bcbe.chest = chest;
      var_93fd029a7f29bcbe.var_31787519cbb35a4f = var_31787519cbb35a4f;
      var_93fd029a7f29bcbe.hint_data = {
        #type: "HINT_BUTTON", #string: &"trials/chest_reward", #buttoncallout: s_bundle.var_bb6cdbc49010a5e1, #description: s_bundle.var_eafd4bd4d8beed23, #title: s_bundle.var_29309653d0deb647, #icon: s_bundle.var_1a7018c4af0fb1fe
      };
      var_93fd029a7f29bcbe.var_e8aa2a0ad735c1c1 = var_e8aa2a0ad735c1c1;
      var_93fd029a7f29bcbe.var_fb60a0abebdb7013 = "task_spawned";
      level.var_a3eb428773fa9129.var_93fd029a7f29bcbe = var_93fd029a7f29bcbe;
    }

    var_41a3e1ffba3bfb89 = 3;
  }

  if(function_599ed71d54c4c3f8()) {
    foreach(player in level.players) {
      player setclientomnvar("ui_zm_current_trial_status", var_41a3e1ffba3bfb89);
      player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
    }
  }

  thread function_dc2cb340d25c6c28(15);

  foreach(player in level.players) {
    if(player callback::exists(#"player_death", &function_1096404509b6527b)) {
      player callback::remove(#"player_death", &function_1096404509b6527b);
    }
  }

  if(isDefined(level.var_885dd881b6fcc525) && level.var_885dd881b6fcc525.size > 0) {
    foreach(item in level.var_885dd881b6fcc525) {
      if(isDefined(item)) {
        common_item::function_869d7676e359a627(item);
      }
    }
  }

  level.var_885dd881b6fcc525 = [];
  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("active", "off");
  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("ambient_audio", "active_complete");
  level.var_d1b86166c79a010b = level.var_a3eb428773fa9129;

  if(isDefined(level.var_8cff5e93e7f5e8)) {
    level.var_b570c2056b285e27 = level.var_8cff5e93e7f5e8;

    if(!isDefined(level.var_fec0dbcf6bc0c4be)) {
      level.var_fec0dbcf6bc0c4be = [];
    }

    level.var_fec0dbcf6bc0c4be[level.var_fec0dbcf6bc0c4be.size] = level.var_8cff5e93e7f5e8;
  }

  level notify(#"task_ended");
  level.var_8cff5e93e7f5e8 = undefined;
  level.var_a3eb428773fa9129 function_3d9183b4c60042fd(0);
  level utility::flag_set("rbz_allow_exfil");
  self.var_f4a2b9e156cf4739 = undefined;
  level.var_a3eb428773fa9129 = undefined;
  level.var_fd94a3cfab1edb0 = undefined;
  level.var_55239d3fb3c08d7a = 0;
}

function function_c5298f8ce7c4a4cb(name) {
  var_1fffbca07ddaae4e = utility::getStructArray(name, "targetname");

  foreach(location in var_1fffbca07ddaae4e) {
    if(location.script_noteworthy == "task_chest") {
      return location;
    }
  }
}

function function_9d8e3e5e89ce6388(chest) {
  level utility::waittill_any("task_spawned", chest.name);

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_current_trial_status", 0);
    player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
  }
}

function function_ae29ba110945d89d() {
  thread function_dc2cb340d25c6c28(10);
}

function function_f4a2b9e156cf4739() {
  thread function_dc2cb340d25c6c28(10);
}

function function_dc2cb340d25c6c28(var_fc8737c768b62605 = undefined) {
  if(isDefined(var_fc8737c768b62605)) {
    wait var_fc8737c768b62605;
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_current_trial_status", 0);
    player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
  }
}

function function_b6290cf8847b5d4a() {
  foreach(var_c146fa0920318887 in level.var_31998b7ccf36d152) {
    var_93e4a0a8514ca47e = var_c146fa0920318887.targetname;

    if(isDefined(var_93e4a0a8514ca47e) && var_93e4a0a8514ca47e == "teddtask_nyxara_noas") {
      continue;
    }

    level.var_3ee17ac0fad9fb3e = arraycombineunique(level.var_3ee17ac0fad9fb3e, [var_c146fa0920318887]);

    switch (var_c146fa0920318887.script_noteworthy) {
      case #"hash_445b5dfa2a170606":
        level.var_aa683977d9d7ac47 = arraycombineunique(level.var_aa683977d9d7ac47, [var_c146fa0920318887]);
        break;
      case #"hash_822bc1d083b5aa9f":
        level.var_25a70c08764c4ac6 = arraycombineunique(level.var_25a70c08764c4ac6, [var_c146fa0920318887]);
        break;
      case #"hash_927c40326f210c88":
        level.var_aa683977d9d7ac47 = arraycombineunique(level.var_aa683977d9d7ac47, [var_c146fa0920318887]);
        level.var_25a70c08764c4ac6 = arraycombineunique(level.var_25a70c08764c4ac6, [var_c146fa0920318887]);
        break;
    }
  }
}

function function_6390d0ab6c539317(challenge) {
  foreach(var_b4972287fb8f7b83 in challenge.var_777eba4f39e3c87d) {
    foreach(var_5da41f753c50cd3d in level.var_ce5e5942087ede11) {
      if(level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d]) {
        Relic = level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d];

        if(var_b4972287fb8f7b83.ref == Relic.ref) {
          return true;
        }
      }
    }
  }

  return false;
}

function on_round_start(var_8582cc5f29b6732c) {
  if(utility::issharedfuncdefined(#"hash_d042b9b95fefa1e", #"hash_d042b9b95fefa1e")) {
    level[[utility::getsharedfunc(#"hash_d042b9b95fefa1e", #"hash_d042b9b95fefa1e")]]();
  }

  if(!function_599ed71d54c4c3f8()) {
    return;
  }

  if(level.var_dc81f03d76612023) {
    return;
  }

  if(!isDefined(level.var_e729eef302779890)) {
    if(level.gametypebundle.var_1f997f75ab03363a) {
      level.var_e729eef302779890 = randomintrange(2, 5);
    } else {
      level.var_e729eef302779890 = randomintrange(2, 5);
    }
  }

  if(isDefined(level.var_6cd59946b7475e48)) {
    var_75035f2548f2dd38 = 2;
  } else {
    var_75035f2548f2dd38 = 4;
  }

  if(isDefined(level.var_a72bccdabdf9d8)) {
    var_75035f2548f2dd38 = level.var_a72bccdabdf9d8;
  }

  if(level.var_6781718da4f78d1c.roundnumber < var_75035f2548f2dd38) {
    return;
  }

  if(!isDefined(level.var_f30ca8dcd3d76b94) || level.var_f30ca8dcd3d76b94.size <= 0) {
    return;
  }

  foreach(var_71e3a46af0b727fa in level.var_f30ca8dcd3d76b94) {
    if(var_71e3a46af0b727fa.var_2ebc8f03f901e060 <= level.var_6781718da4f78d1c.roundnumber && var_71e3a46af0b727fa.var_2e99a503f8dbc90a >= level.var_6781718da4f78d1c.roundnumber && !arraycontains(level.var_37426877e454a9c8, var_71e3a46af0b727fa)) {
      if(isDefined(var_71e3a46af0b727fa.var_b49e438b01021ce8)) {
        if([[var_71e3a46af0b727fa.var_b49e438b01021ce8]]() == 1) {
          level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
        }

        continue;
      }

      level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
    }
  }

  foreach(challenge in level.var_37426877e454a9c8) {
    if(!(challenge.var_2e99a503f8dbc90a >= 30) && challenge.var_2e99a503f8dbc90a < level.var_6781718da4f78d1c.roundnumber) {
      level.var_37426877e454a9c8 = arrayremove(level.var_37426877e454a9c8, challenge);
      continue;
    }

    if(function_6390d0ab6c539317(challenge)) {
      level.var_37426877e454a9c8 = arrayremove(level.var_37426877e454a9c8, challenge);
    }
  }

  if(!isDefined(level.var_a3eb428773fa9129) && level.var_6781718da4f78d1c.roundnumber == var_75035f2548f2dd38) {
    var_5fc14fa6494d9886 = [];
    var_a17936ae71c8e34a = [];
    var_5dc962ec09351611 = [];

    foreach(var_c146fa0920318887 in level.var_31998b7ccf36d152) {
      var_f574de4c5a0aa702 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(var_c146fa0920318887.origin));
      var_a216e8aa5c6a0670 = 1;

      if(isDefined(var_f574de4c5a0aa702) && utility::issharedfuncdefined(#"hash_be7eb02741915d95", #"hash_be7eb02741915d95")) {
        profilestart();
        var_a216e8aa5c6a0670 = self[[utility::getsharedfunc(#"hash_be7eb02741915d95", #"hash_be7eb02741915d95")]](var_f574de4c5a0aa702);
        profilestop();
      }

      if(!var_a216e8aa5c6a0670) {
        continue;
      }

      if(var_c146fa0920318887.script_start == 1) {
        var_5fc14fa6494d9886 = arraycombineunique(var_5fc14fa6494d9886, [var_c146fa0920318887]);
      }

      switch (var_c146fa0920318887.script_noteworthy) {
        case #"hash_445b5dfa2a170606":
          if(var_c146fa0920318887.script_start == 1) {
            var_5dc962ec09351611 = arraycombineunique(var_5dc962ec09351611, [var_c146fa0920318887]);
          }

          break;
        case #"hash_822bc1d083b5aa9f":
          if(var_c146fa0920318887.script_start == 1) {
            var_a17936ae71c8e34a = arraycombineunique(var_a17936ae71c8e34a, [var_c146fa0920318887]);
          }

          break;
        case #"hash_927c40326f210c88":
          if(var_c146fa0920318887.script_start == 1) {
            var_a17936ae71c8e34a = arraycombineunique(var_a17936ae71c8e34a, [var_c146fa0920318887]);
            var_5dc962ec09351611 = arraycombineunique(var_5dc962ec09351611, [var_c146fa0920318887]);
          }

          break;
      }
    }

    if(var_5fc14fa6494d9886.size > 0) {
      var_dc854a2000e6ed50 = [];
      var_4938d49bd59fdeb3 = [];

      foreach(challenge in level.var_37426877e454a9c8) {
        if(challenge.var_b0d851194bdb1a0f == 1) {
          if(challenge.var_1bbfedd55ef1a7ae == 1) {
            if(var_a17936ae71c8e34a.size > 0) {
              var_dc854a2000e6ed50[var_dc854a2000e6ed50.size] = challenge.var_a58b9f66285b1c55;
              var_4938d49bd59fdeb3[var_4938d49bd59fdeb3.size] = challenge;
            }

            continue;
          }

          if(challenge.var_5286a216ce441593 == 1) {
            if(var_5dc962ec09351611.size > 0) {
              var_dc854a2000e6ed50[var_dc854a2000e6ed50.size] = challenge.var_a58b9f66285b1c55;
              var_4938d49bd59fdeb3[var_4938d49bd59fdeb3.size] = challenge;
            }

            continue;
          }

          var_dc854a2000e6ed50[var_dc854a2000e6ed50.size] = challenge.var_a58b9f66285b1c55;
          var_4938d49bd59fdeb3[var_4938d49bd59fdeb3.size] = challenge;
        }
      }

      level.var_8cff5e93e7f5e8 = utility::random_weighted(var_4938d49bd59fdeb3, var_dc854a2000e6ed50);

      if(level.var_8cff5e93e7f5e8.var_1bbfedd55ef1a7ae == 1) {
        level.var_a3eb428773fa9129 = utility::array_random(var_a17936ae71c8e34a);
      } else if(level.var_8cff5e93e7f5e8.var_5286a216ce441593 == 1) {
        level.var_a3eb428773fa9129 = utility::array_random(var_5dc962ec09351611);
      } else if(level.var_8cff5e93e7f5e8.var_3b277b9cda8ea4ad != "") {
        foreach(location in var_5fc14fa6494d9886) {
          if(location.targetname == level.var_8cff5e93e7f5e8.var_3b277b9cda8ea4ad) {
            level.var_a3eb428773fa9129 = location;
            break;
          }
        }
      } else {
        level.var_a3eb428773fa9129 = utility::array_random(var_5fc14fa6494d9886);
      }

      if(isDefined(level.var_a3eb428773fa9129)) {
        level.var_a3eb428773fa9129 function_883cf911add94266(0);
      }

      return;
    }

    function_8c7dd04aa844bd67();
    return;
  }

  if(!isDefined(level.var_55239d3fb3c08d7a) || isDefined(level.var_fd94a3cfab1edb0)) {
    level.var_55239d3fb3c08d7a = 0;
  }

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    level.var_55239d3fb3c08d7a += 1;

    if(isDefined(level.var_a3eb428773fa9129)) {
      if(level.var_55239d3fb3c08d7a >= 3) {
        level.var_d1b86166c79a010b = level.var_a3eb428773fa9129;
        level.var_8cff5e93e7f5e8 = undefined;
        level.var_a3eb428773fa9129 function_3d9183b4c60042fd(0);
        level.var_a3eb428773fa9129 = undefined;
        level.var_55239d3fb3c08d7a = 0;
        return;
      }
    } else if(isDefined(level.var_6cd59946b7475e48)) {
      if(level.var_55239d3fb3c08d7a >= 1) {
        function_8c7dd04aa844bd67();
        level.var_55239d3fb3c08d7a = 0;
        return;
      }
    } else if(level.var_55239d3fb3c08d7a >= level.var_e729eef302779890) {
      function_8c7dd04aa844bd67();
      level.var_55239d3fb3c08d7a = 0;
      return;
    }
  }

  if(isDefined(level.var_fd94a3cfab1edb0)) {
    level.var_55239d3fb3c08d7a = 0;
  }
}

function function_32b62cccbe496c72(mastery, currentround) {
  var_6fc961f720aab3b2 = getactivemapinfobundle();

  if(!isDefined(var_6fc961f720aab3b2)) {
    return "zm_t10_items_lv1_resources";
  }

  switch (currentround) {
    case 1:
      if(mastery == 1) {
        return var_6fc961f720aab3b2.var_b107f2c36ccb6854;
      } else if(mastery == 2) {
        return var_6fc961f720aab3b2.var_1c598ac15f407ed1;
      } else if(mastery == 3) {
        return var_6fc961f720aab3b2.var_35ac14f5598de5f1;
      }

      break;
    case 2:
      if(mastery == 1) {
        return var_6fc961f720aab3b2.var_40f9a96793bffc3d;
      } else if(mastery == 2) {
        return var_6fc961f720aab3b2.var_a79cc04e45505d68;
      } else if(mastery == 3) {
        return var_6fc961f720aab3b2.var_5c9188184fa3e88a;
      }

      break;
    case 3:
      if(mastery == 1) {
        return var_6fc961f720aab3b2.var_9bee7589669e2661;
      } else if(mastery == 2) {
        return var_6fc961f720aab3b2.var_5fe3f52b3948192c;
      } else if(mastery == 3) {
        return var_6fc961f720aab3b2.var_38c8f91cc6d2630e;
      }

      break;
    case 4:
      if(mastery == 1) {
        return var_6fc961f720aab3b2.var_90efd28510e019ba;
      } else if(mastery == 2) {
        return var_6fc961f720aab3b2.var_f2bccaf2c6d5c1b;
      } else if(mastery == 3) {
        return var_6fc961f720aab3b2.var_686a792bb5c37a4f;
      }

      break;
  }

  assert(currentround <= 4 && currentround > 0, "<dev string:x74>");
  return "zm_t10_items_lv1_resources";
}

function function_f9276ae9d8fb81a3(rate, var_cdd3e11b3b676471, itemname, count, origin) {
  level endon(#"game_ended");
  level endon(#"task_ended");

  while(true) {
    if(!isDefined(level.var_885dd881b6fcc525)) {
      level.var_885dd881b6fcc525 = [];
    }

    level.var_885dd881b6fcc525 = function_5713d46873b29625(level.var_885dd881b6fcc525);

    foreach(player in level.players) {
      if(level.var_885dd881b6fcc525.size < count) {
        level[[var_cdd3e11b3b676471]](itemname, count - level.var_885dd881b6fcc525.size, origin);
      }
    }

    wait rate;
  }
}

function function_f84a2dcb5ad013db(listbundlename, count, origin) {
  if(isDefined(listbundlename)) {
    var_8b5270de14dff72e = common_item::function_e36125b8d87d8baf(listbundlename, count);
  }

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!isDefined(var_c46478ea26ca5613)) {
      continue;
    }

    itembundle = getscriptbundle(var_c46478ea26ca5613);
    assert(isDefined(itembundle), "<dev string:xae>" + getxhashsourcename(var_c46478ea26ca5613));

    if(!isDefined(itembundle)) {
      continue;
    }

    if(common_item::function_16e8c106491eeaca(itembundle) == "weapon") {
      spawnoptions = common_item::function_65c7b093a7001815(getclosestpointonnavmesh(origin + (randomfloatrange(-20, 20), randomfloatrange(-20, 20), -25)), (0, randomfloatrange(0, 360), 0));
      item = item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);
    } else {
      spawnoptions = common_item::function_65c7b093a7001815(getclosestpointonnavmesh(origin + (randomfloatrange(-20, 20), randomfloatrange(-20, 20), -25)), (0, randomfloatrange(0, 360), 0));
      spawnoptions.dropindex = i;
      item = common_item::items_spawnitemfromscriptable(itembundle.scriptable, undefined, spawnoptions);
    }

    if(!isDefined(level.var_885dd881b6fcc525)) {
      level.var_885dd881b6fcc525 = [];
    }

    level.var_885dd881b6fcc525[level.var_885dd881b6fcc525.size] = item;
  }
}

function function_cb857dcf07f529d5(items, count, origin) {
  itembundle = getscriptbundle(items);

  if(isDefined(itembundle)) {
    if(!isDefined(level.var_885dd881b6fcc525)) {
      level.var_885dd881b6fcc525 = [];
    }

    for(i = 0; i < count; i++) {
      if(common_item::function_16e8c106491eeaca(itembundle) == "weapon") {
        spawnoptions = common_item::function_65c7b093a7001815(getclosestpointonnavmesh(origin + (randomfloatrange(-20, 20), randomfloatrange(-20, 20), -25)), (0, randomfloatrange(0, 360), 0));
        item = item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);
      } else {
        spawnoptions = common_item::function_65c7b093a7001815(getclosestpointonnavmesh(origin + (randomfloatrange(-20, 20), randomfloatrange(-20, 20), -25)), (0, randomfloatrange(0, 360), 0));
        item = common_item::items_spawnitemfromscriptable(itembundle.scriptable, undefined, spawnoptions);
      }

      level.var_885dd881b6fcc525[level.var_885dd881b6fcc525.size] = item;
    }
  }
}

function function_6c675068cc710601(listbundlename, var_e6e771ce10f5a6e1, origin, var_9bdcee861eda9e70, var_130be8c9b875e9ce, var_85ad9e3a489d80cf) {
  level endon(#"task_ended");

  while(true) {
    wait var_85ad9e3a489d80cf;

    if(isDefined(listbundlename)) {
      function_f84a2dcb5ad013db(listbundlename, var_e6e771ce10f5a6e1, origin);
    }

    if(isDefined(var_9bdcee861eda9e70)) {
      function_cb857dcf07f529d5(var_9bdcee861eda9e70, var_130be8c9b875e9ce, origin);
    }
  }
}

function function_2944592f987dc720(activate) {
  if(activate) {
    level val::reset("task_default_activation", "task_logic_activate");
    return;
  }

  level val::set("task_default_activation", "task_logic_activate", 0);
  function_e6faa5d7cff4d9b5();
}

function function_e9e1e5f03716ae0f() {
  if(!isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29) || level.var_a3eb428773fa9129.var_d9d7f9ce3106b5a5) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  level.var_cde3c65b9c3b5dfb = int(clamp(level.var_cde3c65b9c3b5dfb, 0, level.var_9db69a5996e3cc92));
  setomnvar("ui_zm_current_trial_mastery_progress", level.var_cde3c65b9c3b5dfb);
  var_fecc241138e16319 = level.var_cde3c65b9c3b5dfb / level.var_9db69a5996e3cc92 * 100;

  if(var_fecc241138e16319 < s_bundle.var_f3fea6b3e058e8c0) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "active");
    return;
  }

  if(var_fecc241138e16319 < s_bundle.intermediatepercentage) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "rare");

    if(level.var_4584d2a490bee346 == 0) {
      level thread overlord::playevent(#"hash_7afcb4b3b6608d07", function_bc01a392b11e1af6());

      foreach(player in level.players) {
        player playlocalsound("uin_cer_zm_tasks_loot_upgrade_2");
      }

      level.var_4584d2a490bee346 = 1;
    }

    return;
  }

  if(var_fecc241138e16319 < s_bundle.masterypercentage) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "epic");

    if(level.var_b21212eb5055e9a5 == 0) {
      level thread overlord::playevent(#"hash_e7380002e0419e9a", function_bc01a392b11e1af6());

      foreach(player in level.players) {
        player playlocalsound("uin_cer_zm_tasks_loot_upgrade_3");
      }

      level.var_b21212eb5055e9a5 = 1;
    }

    return;
  }

  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("flipbook", "legendary");

  if(level.var_69fd32cd84096bd4 == 0) {
    level thread overlord::playevent(#"hash_503c36160cc931bd", function_bc01a392b11e1af6());

    foreach(player in level.players) {
      player playlocalsound("uin_cer_zm_tasks_loot_upgrade_4");
    }

    level.var_69fd32cd84096bd4 = 1;
  }
}

function function_e50c56e1bd4fa538(var_5dc3a271f3cb3d31) {
  if(!isDefined(var_5dc3a271f3cb3d31)) {
    return;
  }

  level.var_96db6f3ebb5f208a = undefined;

  switch (var_5dc3a271f3cb3d31.var_c2afe1a671205584) {
    case #"hash_b413b47d4dbb74a":
      level.var_96db6f3ebb5f208a = "zm_minj";
      break;
    case #"hash_ae8f9e6180549b26":
      level.var_96db6f3ebb5f208a = "toma_strike";
      break;
    case #"rcxd_kills":
      level.var_96db6f3ebb5f208a = "rcxd";
      break;
    case #"mangler_cannon_kills":
      level.var_96db6f3ebb5f208a = "mangler_cannon";
      var_87533acdd3a97df6 = 3;
      break;
    case #"hash_a35ae731c6d919b2":
      level.var_96db6f3ebb5f208a = "hand_cannon";
      var_87533acdd3a97df6 = 10;
      break;
  }

  if(isDefined(level.var_96db6f3ebb5f208a)) {
    foreach(player in level.players) {
      if(player callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
        player callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
      }

      player.var_54e4128b0929fa09 = player function_75bff6e84c662d68();

      if(isDefined(player) && !player.var_e39ecdb6e8092826) {
        if(!isDefined(var_87533acdd3a97df6)) {
          player namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc(level.var_96db6f3ebb5f208a, "other", undefined, undefined, undefined, 1);
        } else {
          item_bundle_name = common_item_database::function_a4f0a21951180013(level.var_96db6f3ebb5f208a);

          if(isDefined(item_bundle_name)) {
            scriptable_name = getscriptbundlefieldvalue(item_bundle_name, #"scriptable");
            var_706753ca54ba727b = {
              #count: var_87533acdd3a97df6, #type: scriptable_name
            };
            success = player common_item::function_2b5e2ff57d5f392(var_706753ca54ba727b, 0, 1);
          }
        }
      }

      player callback::add("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }
  }
}

function function_8a708daa6ff124dd() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_ca82f16b01d5c09e)) {
    level callback::add(#"on_ai_killed", &function_ca82f16b01d5c09e);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_cd47d47d696193f5() {
  if(level callback::exists(#"on_ai_killed", &function_ca82f16b01d5c09e)) {
    level callback::remove(#"on_ai_killed", &function_ca82f16b01d5c09e);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_ca82f16b01d5c09e(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_7aec9808165fa725) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    utility::ent_flag_clear("dark_aether_field_trap_kill");
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_684e1dca7da979c9() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_3015609e6a140d52)) {
    level callback::add(#"on_ai_killed", &function_3015609e6a140d52);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_eea5bf547c21e761() {
  if(level callback::exists(#"on_ai_killed", &function_3015609e6a140d52)) {
    level callback::remove(#"on_ai_killed", &function_3015609e6a140d52);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_3015609e6a140d52(params) {
  if(isDefined(self.last_dmg_struct)) {
    if(self.last_dmg_struct.biscritical) {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_6b6abc5a5beb79df() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_928fa655dc408c2c)) {
    level callback::add(#"on_ai_killed", &function_928fa655dc408c2c);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_5354f5b8f8f00e7f() {
  if(level callback::exists(#"on_ai_killed", &function_928fa655dc408c2c)) {
    level callback::remove(#"on_ai_killed", &function_928fa655dc408c2c);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_928fa655dc408c2c(params) {
  if(isPlayer(params.eattacker) && function_1aa18656f47cace3(params.eattacker.currentweapon, params)) {
    if(params.sweapon.basename != "sat_mini_sentry_turret" && params.eattacker.currentweapon.basename != "sat_ww_locust_zm") {
      if(params.smeansofdeath != "MOD_MELEE" && !params.eattacker player::isplayerads() && (params.sweapon.inventorytype == "primary" || params.sweapon.inventorytype == "secondary" || params.sweapon.inventorytype == "altmode" || params.sweapon.basename == "sat_ks_handcannon") && isDefined(params.sweapon) && (params.sweapon.type == "projectile" || params.sweapon.type == "bullet") || params.eattacker.primaryweapons[0].var_1616e6fbba9a722d == % "t10_lm_p19_jetgun" || params.eattacker.primaryweapons[1].var_1616e6fbba9a722d == % "t10_lm_p19_jetgun") {
        level.var_cde3c65b9c3b5dfb++;
        function_e9e1e5f03716ae0f();

        if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
          level.mastery_achieved = 1;
          level notify(#"task_ended");
        }
      }
    }
  }
}

function function_1aa18656f47cace3(weapon, params) {
  if(weapon.classname != "rocketlauncher") {
    return 1;
  }

  if(issubstr(weapon.basename, "sat_sl_crossbow_mp") || issubstr(weapon.basename, "sat_sl_sargas_mp") || issubstr(weapon.basename, "sat_ww_firefly") && params.smeansofdeath == "MOD_IMPACT" || issubstr(weapon.basename, "sat_pi_alcor_mp")) {
    return 1;
  }
}

function function_66140ef554c6df7c() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_90f053fe9a129b3f)) {
    level callback::add(#"on_ai_killed", &function_90f053fe9a129b3f);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_e2568511c79bcc10() {
  if(level callback::exists(#"on_ai_killed", &function_90f053fe9a129b3f)) {
    level callback::remove(#"on_ai_killed", &function_90f053fe9a129b3f);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_90f053fe9a129b3f(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(isPlayer(params.eattacker) && params.eattacker getstance() == "crouch" || isPlayer(params.eattacker.var_bd22ba6c600a23a3) && params.eattacker.var_bd22ba6c600a23a3 getstance() == "crouch") {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_d577a3d8c0f7d058() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_18e10dd3b23fe803)) {
    level callback::add(#"on_ai_killed", &function_18e10dd3b23fe803);
  }

  level.var_4326b3e09af8481e = 1;
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_d369a9bb111e0b8c() {
  if(level callback::exists(#"on_ai_killed", &function_18e10dd3b23fe803)) {
    level callback::remove(#"on_ai_killed", &function_18e10dd3b23fe803);
  }

  level.var_4326b3e09af8481e = undefined;
  return level.var_cde3c65b9c3b5dfb;
}

function function_18e10dd3b23fe803(params) {
  if(isPlayer(params.eattacker)) {
    if(isDefined(params.eattacker.vehicle) && params.eattacker.vehicle.targetname == "veh_cer_tactical_raft" || isDefined(params.eattacker.var_bd22ba6c600a23a3) && params.eattacker.vehicle.targetname == "veh_cer_tactical_raft") {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_3b5902c939afd55f() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_d2ca128af33033ac)) {
    level callback::add(#"on_ai_killed", &function_d2ca128af33033ac);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_4d9eb9121831fdff() {
  if(level callback::exists(#"on_ai_killed", &function_d2ca128af33033ac)) {
    level callback::remove(#"on_ai_killed", &function_d2ca128af33033ac);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_d2ca128af33033ac(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(!params.eattacker vehicle::is_in_vehicle()) {
      if(vectorNormalize(params.eattacker getentityvelocity()) == (0, 0, 0)) {
        level.var_cde3c65b9c3b5dfb++;
        function_e9e1e5f03716ae0f();

        if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
          level.mastery_achieved = 1;
          level notify(#"task_ended");
        }
      }
    }
  }
}

function function_6aae02a40e2e3c02() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_72f339375a9b139)) {
    level callback::add(#"on_ai_killed", &function_72f339375a9b139);
  }

  level thread function_1d105e8b51d70eff("zombie_base");

  if(isDefined(level.var_a3eb428773fa9129.script_location)) {
    function_a42f78ed66c3237a(level.var_a3eb428773fa9129.script_location, level.var_a3eb428773fa9129.script_location);
  }
}

function function_5ac3d0ff7a600cd6() {
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_fab2d9ee9393e74f = getentitylessscriptablearray(level.var_a3eb428773fa9129.script_location, #targetname);

  foreach(Border in var_fab2d9ee9393e74f) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  if(level callback::exists(#"on_ai_killed", &function_72f339375a9b139)) {
    level callback::remove(#"on_ai_killed", &function_72f339375a9b139);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_72f339375a9b139(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3) || isDefined(params.eattacker.var_7aec9808165fa725) || utility::ent_flag("saw_blade_trap_kill") || utility::ent_flag("flame_trap_kill")) {
    var_5470915b91e211c8 = params.eattacker zone_manager::get_current_zone();
    var_2d388c591643add7 = zone_manager::function_90e5c3e2272b0130(level.var_a3eb428773fa9129.origin);

    if(function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, params.eattacker) && function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, self) || function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, params.eattacker) && function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, self) && params.einflictor.streakinfo.streakname == "chopper_gunner" || function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, params.einflictor.var_9fdd2673a48332d0) && utility::ent_flag("saw_blade_trap_kill") || utility::ent_flag("flame_trap_kill") && function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, params.einflictor.activator)) {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }

    utility::ent_flag_clear("saw_blade_trap_kill");
  }
}

function function_89a4b9f9bc4fd568() {
  level endon(#"game_ended");

  if(isDefined(level.var_a3eb428773fa9129.script_location)) {
    function_a42f78ed66c3237a(level.var_a3eb428773fa9129.script_location, level.var_a3eb428773fa9129.script_location);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  level thread function_dc023478555a849();
}

function function_35bb83a0bd23481c() {
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_fab2d9ee9393e74f = getentitylessscriptablearray(level.var_a3eb428773fa9129.script_location, #targetname);

  foreach(Border in var_fab2d9ee9393e74f) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  level.var_450746b7a9b7b7c4 = undefined;
  return level.var_cde3c65b9c3b5dfb;
}

function function_dc023478555a849() {
  level endon(#"task_ended");

  while(level.var_cde3c65b9c3b5dfb <= level.var_9db69a5996e3cc92) {
    foreach(player in level.players) {
      if(function_618b63a16e7e0c81(level.var_a3eb428773fa9129.script_location, player)) {
        level.var_cde3c65b9c3b5dfb++;
        function_e9e1e5f03716ae0f();

        if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
          wait 2;
          level.mastery_achieved = 1;
          level notify(#"task_ended");
        }
      }
    }

    wait 1;
    continue;
  }
}

function function_fb620fbe86cd8684() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_a75864dee731b8f7)) {
    level callback::add(#"on_ai_killed", &function_a75864dee731b8f7);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_3727ddd7fbe5ff88() {
  function_1dab26efe8511860("specialty_phd_flopper");

  if(level callback::exists(#"on_ai_killed", &function_a75864dee731b8f7)) {
    level callback::remove(#"on_ai_killed", &function_a75864dee731b8f7);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_a75864dee731b8f7(params) {
  if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
      return;
    }

    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_ded6319d67ebcb03() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_bb1d4fdeda416998)) {
    level callback::add(#"on_ai_killed", &function_bb1d4fdeda416998);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_3a52f6f62c763983() {
  if(level callback::exists(#"on_ai_killed", &function_bb1d4fdeda416998)) {
    level callback::remove(#"on_ai_killed", &function_bb1d4fdeda416998);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_bb1d4fdeda416998(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(params.eattacker.origin[2] > self.origin[2] + 30 || params.einflictor.streakinfo.streakname == "chopper_gunner") {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_8ce0bffd8e864da7() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_1fb3df18bebc4964)) {
    level callback::add(#"on_ai_killed", &function_1fb3df18bebc4964);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_9434cfe0cdf72097() {
  if(level callback::exists(#"on_ai_killed", &function_1fb3df18bebc4964)) {
    level callback::remove(#"on_ai_killed", &function_1fb3df18bebc4964);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_1fb3df18bebc4964(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(params.eattacker.origin[2] < self.origin[2] - 15) {
      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_e6e754f384217673() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player powerups::powerup_activate("full_armor");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  thread function_14935a551f83dd5a();
}

function function_403064dcbc4b84f3() {
  return level.var_cde3c65b9c3b5dfb;
}

function function_14935a551f83dd5a() {
  level endon(#"game_ended");
  level endon(#"task_ended");

  while(true) {
    wait 1;

    foreach(player in level.players) {
      if(!isDefined(player.lastdamagedtime) || gettime() - player.lastdamagedtime > 2000) {
        level.var_cde3c65b9c3b5dfb++;
      }
    }

    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      wait 2;
      level.mastery_achieved = 1;
      level notify(#"task_ended");
      break;
    }
  }
}

function function_f68bfccf4cada9b2() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_m_mod");

  if(!level callback::exists(#"on_ai_killed", &function_91803eede1d0a89)) {
    level callback::add(#"on_ai_killed", &function_91803eede1d0a89);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_m_mod")) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_m_mod");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_1ff7c578c7f8f086() {
  function_1dab26efe8511860("specialty_m_mod");

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_m_mod")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_m_mod");
  }

  if(level callback::exists(#"on_ai_killed", &function_91803eede1d0a89)) {
    level callback::remove(#"on_ai_killed", &function_91803eede1d0a89);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_91803eede1d0a89(params) {
  if(params.smeansofdeath == "MOD_MELEE" && isPlayer(params.eattacker)) {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_da4b7f15133fb5da() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_37515cc6eae04a21)) {
    level callback::add(#"on_ai_killed", &function_37515cc6eae04a21);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  var_cff06ae231824dcb = 50 * anglesToForward(level.var_a3eb428773fa9129.angles);
  var_cff06ae231824dcb = var_cff06ae231824dcb + level.var_a3eb428773fa9129.origin + (0, 0, 30);
  level thread function_f9276ae9d8fb81a3(15, &function_f84a2dcb5ad013db, "zm_sat_items_equipment_lethal", level.players.size + 2, var_cff06ae231824dcb);
}

function function_ad3a23d225ef295e() {
  if(level callback::exists(#"on_ai_killed", &function_37515cc6eae04a21)) {
    level callback::remove(#"on_ai_killed", &function_37515cc6eae04a21);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_37515cc6eae04a21(params) {
  equipmentref = equipment_mp::function_fdc4a655fbde0dec(params.sweapon.basename);

  if(equipment_mp::isequipmentlethal(equipmentref) || params.sweapon.basename == "sat_monkey_bomb_zm" || params.sweapon.basename == "sat_blackhole_bomb_zm" || params.sweapon.basename == "sat_cluster_grenade_zm" || params.sweapon.basename == "sat_cluster_grenade_submunition" || params.sweapon.basename == "t10_c4_mp" || params.sweapon.basename == "sat_mini_sentry_turret" || params.sweapon.basename == "cer_monkey_bomb_zm" || params.sweapon.basename == "cer_blackhole_bomb_zm") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_70b5b2091ce8501f() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_7829ed74f704cc6c)) {
    level callback::add(#"on_ai_killed", &function_7829ed74f704cc6c);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_6c764d5043e3bdbf() {
  foreach(player in level.players) {
    killstreakstruct = player killstreaks::getkillstreakinslot(1);

    if(isDefined(killstreakstruct) && killstreakstruct.streakname == "zm_minj" && !level.var_c794ead7f61b085f) {
      player killstreaks::removekillstreak(1);
      player killstreaks::clearkillstreaks();
    }

    function_dfd7caa60e9b188d(player);

    if(player callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
      player callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }

    level.var_c794ead7f61b085f = 0;
  }

  if(level callback::exists(#"on_ai_killed", &function_7829ed74f704cc6c)) {
    level callback::remove(#"on_ai_killed", &function_7829ed74f704cc6c);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_7829ed74f704cc6c(params) {
  if(isDefined(params.einflictor.var_e39ecdb6e8092826)) {
    level.var_cde3c65b9c3b5dfb++;
  }

  if(isstring(params.einflictor.weapon)) {
    if(issubstr(params.einflictor.weapon, "la_mutant_injection_cannon_mp")) {
      level.var_cde3c65b9c3b5dfb++;
    }
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_75bff6e84c662d68() {
  var_261d5c07fcbeedd7 = killstreaks::getkillstreakinslot(1);

  if(isDefined(var_261d5c07fcbeedd7)) {
    streakname = var_261d5c07fcbeedd7.streakname;

    if(isDefined(streakname)) {
      item_bundle_name = common_item_database::function_a4f0a21951180013(streakname);

      if(isDefined(item_bundle_name) && getscriptbundlefieldvalue(item_bundle_name, #"useCountAsKillstreakAmmo")) {
        weaponname = var_261d5c07fcbeedd7.streaksetupinfo.weaponname;

        if(isDefined(weaponname)) {
          if(isDefined(self.pers["held_killstreak_init_count"])) {
            var_261d5c07fcbeedd7.var_68eb80d903ad8cac = self.pers["held_killstreak_init_count"];
          } else if(isDefined(self.pers["held_killstreak_clip_count"][weaponname]) && isDefined(self.pers["held_killstreak_ammo_count"][weaponname])) {
            var_261d5c07fcbeedd7.var_68eb80d903ad8cac = self.pers["held_killstreak_clip_count"][weaponname] + (self.pers["held_killstreak_clip_count_left"][weaponname] ?? 0) + (function_fbb6adbc1a89658a(weaponname) ? 0 : self.pers["held_killstreak_ammo_count"][weaponname]);
          }
        }
      }
    }
  }

  killstreaks::removekillstreak(1);
  killstreaks::clearkillstreaks();
  return var_261d5c07fcbeedd7;
}

function function_dfd7caa60e9b188d(player) {
  if(!isDefined(player.var_54e4128b0929fa09.streakname)) {
    return;
  }

  player namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc(player.var_54e4128b0929fa09.streakname, "other", undefined, undefined, undefined, 1);

  if(isDefined(player.var_54e4128b0929fa09.var_68eb80d903ad8cac)) {
    player.pers["held_killstreak_init_count"] = player.var_54e4128b0929fa09.var_68eb80d903ad8cac;
  }
}

function function_1347bd4edb73540b() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_b37cd69c447b38f0)) {
    level callback::add(#"on_ai_killed", &function_b37cd69c447b38f0);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_11f70bbfdb99ff5b() {
  foreach(player in level.players) {
    killstreakstruct = player killstreaks::getkillstreakinslot(1);

    if(isDefined(killstreakstruct) && killstreakstruct.streakname == "toma_strike" && !level.var_c794ead7f61b085f) {
      player killstreaks::removekillstreak(1);
      player killstreaks::clearkillstreaks();
    }

    function_dfd7caa60e9b188d(player);
    level.var_c794ead7f61b085f = 0;

    if(level callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
      player callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }
  }

  if(level callback::exists(#"on_ai_killed", &function_b37cd69c447b38f0)) {
    level callback::remove(#"on_ai_killed", &function_b37cd69c447b38f0);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_b37cd69c447b38f0(params) {
  if(params.einflictor.streakinfo.streakname == "toma_strike") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_a7f6679048d6b8d5() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_cd78d60c6a7148a6)) {
    level callback::add(#"on_ai_killed", &function_cd78d60c6a7148a6);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_674f8be6e1ea355d() {
  foreach(player in level.players) {
    killstreakstruct = player killstreaks::getkillstreakinslot(1);

    if(isDefined(killstreakstruct) && killstreakstruct.streakname == "rcxd" && !level.var_c794ead7f61b085f) {
      player killstreaks::removekillstreak(1);
      player killstreaks::clearkillstreaks();
    }

    function_dfd7caa60e9b188d(player);
    level.var_c794ead7f61b085f = 0;

    if(player callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
      player callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }
  }

  if(level callback::exists(#"on_ai_killed", &function_cd78d60c6a7148a6)) {
    level callback::remove(#"on_ai_killed", &function_cd78d60c6a7148a6);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_cd78d60c6a7148a6(params) {
  if(params.sweapon.basename == "rcxd") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_2eb5b7b40f13174e() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_448f1083b565278d)) {
    level callback::add(#"on_ai_killed", &function_448f1083b565278d);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_5cb20d8c7c5a11a2() {
  foreach(player in level.players) {
    killstreakstruct = player killstreaks::getkillstreakinslot(1);

    if(isDefined(killstreakstruct) && killstreakstruct.streakname == "mangler_cannon" && !level.var_c794ead7f61b085f) {
      player killstreaks::removekillstreak(1);
      player killstreaks::clearkillstreaks();
    }

    function_dfd7caa60e9b188d(player);
    level.var_c794ead7f61b085f = 0;

    if(player callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
      player callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }
  }

  if(level callback::exists(#"on_ai_killed", &function_448f1083b565278d)) {
    level callback::remove(#"on_ai_killed", &function_448f1083b565278d);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_448f1083b565278d(params) {
  if(params.sweapon.basename == "t10_la_mangler_cannon_mp") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_40ef98b743cf494e() {
  level endon(#"game_ended");
  level callback::add("on_rapid_kill_counted", &function_66e4331d67455370);
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_fcbd7ba16c26f3a2() {
  if(level callback::exists("on_rapid_kill_counted", &function_66e4331d67455370)) {
    level callback::remove("on_rapid_kill_counted", &function_66e4331d67455370);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_66e4331d67455370(params) {
  if(params.rapidkill_count > 1) {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_b86f99e49921675b() {
  level endon(#"game_ended");

  if(!level callback::exists("on_field_upgrade_kill_track", &function_61722792ce0fff73)) {
    level callback::add("on_field_upgrade_kill_track", &function_61722792ce0fff73);
  }

  foreach(player in level.players) {
    player callback::add("field_upgrade_edit_notify", &function_2856e938bbe436);
    player.var_975c27dd607974a2 = 0;
    player.var_11a6fc56d6979943 = "string";
  }

  function_2856e938bbe436();
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_417d0409eb80d62b() {
  if(level callback::exists("on_field_upgrade_kill_track", &function_61722792ce0fff73)) {
    level callback::remove("on_field_upgrade_kill_track", &function_61722792ce0fff73);
  }

  foreach(player in level.players) {
    if(player callback::exists("field_upgrade_edit_notify", &function_2856e938bbe436)) {
      player callback::remove("field_upgrade_edit_notify", &function_2856e938bbe436);
    }

    level.var_750a1cea39c9abc8 = undefined;
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_61722792ce0fff73(params) {
  if(isPlayer(params.player)) {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_2856e938bbe436(params) {
  foreach(player in level.players) {
    level.var_750a1cea39c9abc8 = undefined;
    superinfo = player.super;

    if(player.var_11a6fc56d6979943 == superinfo.staticdata.ref) {
      break;
    }

    if(player.var_975c27dd607974a2 < 2) {
      superinfo = player.super;
      player.var_e38641864ab13131 = 0;
      player.var_438ba36868c10421 = 0;
      player.var_11a6fc56d6979943 = superinfo.staticdata.ref;

      if(isDefined(superinfo) && superinfo.staticdata.ref != "super_healing_aura") {
        player thread full_power::function_21f8005dcd5af7f9();
      }

      if(isDefined(superinfo) && superinfo.staticdata.ref != "super_healing_aura") {
        if(superinfo.staticdata.ref == "super_mary_paris") {
          level.var_750a1cea39c9abc8 = 20;
        } else {
          level.var_750a1cea39c9abc8 = 4;
        }
      }

      player.var_975c27dd607974a2++;
    }
  }
}

function function_404e8c030bc0402c() {
  level endon(#"game_ended");
  level callback::add("on_field_upgrade_kill_track", &function_4030bb2a9b96c616);

  foreach(player in level.players) {
    player callback::add("field_upgrade_edit_notify", &function_d96e52986d0d4ceb);
    player.var_975c27dd607974a2 = 0;
    player.var_11a6fc56d6979943 = "string";
  }

  function_d96e52986d0d4ceb();
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_b1b1dd4001dc2b40() {
  if(level callback::exists("on_field_upgrade_kill_track", &function_4030bb2a9b96c616)) {
    level callback::remove("on_field_upgrade_kill_track", &function_4030bb2a9b96c616);
  }

  foreach(player in level.players) {
    if(player callback::exists("field_upgrade_edit_notify", &function_d96e52986d0d4ceb)) {
      player callback::remove("field_upgrade_edit_notify", &function_d96e52986d0d4ceb);
    }

    level.var_750a1cea39c9abc8 = undefined;
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_4030bb2a9b96c616(params) {
  if(isPlayer(params.player) && params.field_upgrade == "energy_mine") {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_d96e52986d0d4ceb(params) {
  foreach(player in level.players) {
    level.var_750a1cea39c9abc8 = undefined;
    superinfo = player.super;

    if(player.var_11a6fc56d6979943 == superinfo.staticdata.ref) {
      break;
    }

    if(player.var_975c27dd607974a2 < 2) {
      player.var_e38641864ab13131 = 0;
      player.var_438ba36868c10421 = 0;
      player.var_11a6fc56d6979943 = superinfo.staticdata.ref;

      if(isDefined(superinfo) && superinfo.staticdata.ref == "super_energy_mine") {
        player thread full_power::function_21f8005dcd5af7f9();
      }

      if(isDefined(superinfo) && superinfo.staticdata.ref == "super_energy_mine") {
        level.var_750a1cea39c9abc8 = 4;
      }

      if(isDefined(player.perkpackagedata.overridepointsneeded) && superinfo.staticdata.ref == "super_energy_mine") {
        level.var_750a1cea39c9abc8 = 4;
      }

      player.var_975c27dd607974a2++;
    }
  }
}

function function_5737a44a24c52e31() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_1feff924f60ec2ca)) {
    level callback::add(#"on_ai_killed", &function_1feff924f60ec2ca);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  var_cff06ae231824dcb = 50 * anglesToForward(level.var_a3eb428773fa9129.angles);
  var_cff06ae231824dcb = var_cff06ae231824dcb + level.var_a3eb428773fa9129.origin + (0, 0, 30);
  level thread function_f9276ae9d8fb81a3(15, &function_cb857dcf07f529d5, "itemspawnentry:zm_sat_item_combataxe", level.players.size + 2, var_cff06ae231824dcb);
}

function function_5559d346454317f9() {
  if(level callback::exists(#"on_ai_killed", &function_1feff924f60ec2ca)) {
    level callback::remove(#"on_ai_killed", &function_1feff924f60ec2ca);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_1feff924f60ec2ca(params) {
  equipmentref = equipment_mp::function_fdc4a655fbde0dec(params.sweapon.basename);

  if(equipment_mp::isequipmentlethal(equipmentref) && equipmentref == "equip_combataxe") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_a6626864de6bb896() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_dadd639495831ac5)) {
    level callback::add(#"on_ai_killed", &function_dadd639495831ac5);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_d5e8aa6cff06ef9a() {
  foreach(player in level.players) {
    killstreakstruct = player killstreaks::getkillstreakinslot(1);

    if(isDefined(killstreakstruct) && killstreakstruct.streakname == "hand_cannon" && !level.var_c794ead7f61b085f) {
      player killstreaks::removekillstreak(1);
      player killstreaks::clearkillstreaks();
    }

    function_dfd7caa60e9b188d(player);
    level.var_c794ead7f61b085f = 0;

    if(level callback::exists("on_crafting_item_success", &function_36854a4b5e3fc5b1)) {
      level callback::remove("on_crafting_item_success", &function_36854a4b5e3fc5b1);
    }
  }

  if(level callback::exists(#"on_ai_killed", &function_dadd639495831ac5)) {
    level callback::remove(#"on_ai_killed", &function_dadd639495831ac5);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_dadd639495831ac5(params) {
  if(params.sweapon.basename == "sat_ks_handcannon") {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_5a59a62a35a4398c() {
  level endon(#"game_ended");
  level.var_f5150377c9cfdfd4 = 1;

  if(!level callback::exists(#"on_ai_killed", &function_22d3eee6800396b)) {
    level callback::add(#"on_ai_killed", &function_22d3eee6800396b);
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_d447d7fa331b13a0() {
  level.var_f5150377c9cfdfd4 = undefined;

  if(level callback::exists(#"on_ai_killed", &function_22d3eee6800396b)) {
    level callback::remove(#"on_ai_killed", &function_22d3eee6800396b);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_22d3eee6800396b(params) {
  if(level utility::flag("l_g_active") && isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    var_caf249d2988be89f = params.eattacker getlocalgravity();
    var_e94c3e4e81e6518d = params.eattacker isonground();

    if(var_caf249d2988be89f < 800 && level utility::flag("l_g_active") && var_e94c3e4e81e6518d == 0) {
      level.var_cde3c65b9c3b5dfb++;
    }

    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_3a778efff187fedc() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_e5df1d5879ccec5f)) {
    level callback::add(#"on_ai_killed", &function_e5df1d5879ccec5f);
  }

  level thread function_1d105e8b51d70eff("zombie_shade", 1);
}

function function_5537a9e3692f0170() {
  if(level callback::exists(#"on_ai_killed", &function_e5df1d5879ccec5f)) {
    level callback::remove(#"on_ai_killed", &function_e5df1d5879ccec5f);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_e5df1d5879ccec5f(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(self.subclass == "zombie_shade") {
      level.var_cde3c65b9c3b5dfb++;
    }

    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_dca39aacef6b3ecf() {
  level endon(#"game_ended");
  level.var_eea66b98d5965287 = [];
  level.var_ff160ed52904625e = [];

  for(i = 1; i < 20; i++) {
    var_ebf272cbfcfe4b98 = utility::getStruct("fx_tessie_race_" + i, "targetname");
    var_bdf1135bcd96585d = utility::spawn_model("tag_origin", var_ebf272cbfcfe4b98.origin, var_ebf272cbfcfe4b98.angles);
    var_bdf1135bcd96585d.var_56df707ea602211d = utility::spawn_model("tag_origin", var_ebf272cbfcfe4b98.origin, var_ebf272cbfcfe4b98.angles);
    level.var_ff160ed52904625e[level.var_ff160ed52904625e.size] = var_bdf1135bcd96585d;
  }

  for(i = 1; i < 20; i++) {
    var_bb62354c4027f1d8 = getEnt("tessie_race_" + i, "targetname");
    level.var_eea66b98d5965287[level.var_eea66b98d5965287.size] = var_bb62354c4027f1d8;
  }

  if(isDefined(level.wonder_veh)) {
    car = level.wonder_veh;
  }

  level thread function_63f6c878e6757c5f(car);
}

function function_416b68942789962f() {
  foreach(fx in level.var_ff160ed52904625e) {
    killfxontag(utility::getfx("tessie_gate"), fx, "tag_origin");
    killfxontag(utility::getfx("tessie_next_gate"), fx, "tag_origin");
    killfxontag(utility::getfx("tessie_final_gate"), fx, "tag_origin");
    killfxontag(utility::getfx("tessie_arrow"), fx.var_56df707ea602211d, "tag_origin");
    killfxontag(utility::getfx("tessie_arrow_final"), fx.var_56df707ea602211d, "tag_origin");

    if(isDefined(level.var_d5d7db9bb2b3a218)) {
      objidpoolmanager::returnobjectiveid(level.var_d5d7db9bb2b3a218.objidnum);
      level.var_d5d7db9bb2b3a218 = undefined;
    }
  }

  foreach(player in level.players) {
    if(isDefined(player.var_ddafffdc9c17da50)) {
      player.var_ddafffdc9c17da50 = undefined;
    }
  }

  level.var_eea66b98d5965287 = undefined;
  level.var_ff160ed52904625e = undefined;
  return level.var_cde3c65b9c3b5dfb;
}

function function_63f6c878e6757c5f(car) {
  level endon(#"task_ended");
  var_65eeb93860f86ae4 = 0;
  level function_2af3048138bae90f(var_65eeb93860f86ae4);

  while(var_65eeb93860f86ae4 < level.var_eea66b98d5965287.size) {
    level.var_eea66b98d5965287[var_65eeb93860f86ae4] waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle()) {
      level.var_cde3c65b9c3b5dfb++;

      if(var_65eeb93860f86ae4 <= 4) {
        level.var_77be3669189a4fe3 += 5;
      } else {
        level.var_77be3669189a4fe3 += 4;
      }

      setomnvar("ui_zm_current_trial_time", level.var_77be3669189a4fe3);
      setomnvar("ui_zm_current_trial_time_notify", gettime());
      setomnvar("ui_zm_current_trial_time_frozen", 0);
      playFXOnTag(utility::getfx("tessie_passing_gate"), level.var_ff160ed52904625e[var_65eeb93860f86ae4], "tag_origin");
      playFXOnTag(utility::getfx("tessie_arrow_clear"), level.var_ff160ed52904625e[var_65eeb93860f86ae4].var_56df707ea602211d, "tag_origin");
      function_1472c2c83018d7f5();
      level function_f927ed401f7ab247(var_65eeb93860f86ae4);
      function_e9e1e5f03716ae0f();
      var_65eeb93860f86ae4++;

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }

      if(var_65eeb93860f86ae4 < level.var_eea66b98d5965287.size) {
        level function_2af3048138bae90f(var_65eeb93860f86ae4);
      }
    } else {
      continue;
    }

    waitframe();
  }
}

function function_2af3048138bae90f(var_59388bc9279a059) {
  var_b02be2b747b68c31 = level.var_ff160ed52904625e.size - 1;

  if(var_59388bc9279a059 == var_b02be2b747b68c31) {
    playFXOnTag(utility::getfx("tessie_final_gate"), level.var_ff160ed52904625e[var_59388bc9279a059], "tag_origin");
    playFXOnTag(utility::getfx("tessie_arrow_final"), level.var_ff160ed52904625e[var_59388bc9279a059].var_56df707ea602211d, "tag_origin");
    level.var_d5d7db9bb2b3a218 = gameobjects::createobjidobject(level.var_ff160ed52904625e[var_59388bc9279a059].origin, "any", undefined, undefined, "any", 1, undefined);
    objidpoolmanager::function_c34959a44b376957(level.var_d5d7db9bb2b3a218.objidnum, function_2c53177dca959c16());
    objidpoolmanager::update_objective_state(level.var_d5d7db9bb2b3a218.objidnum, "active");
    objidpoolmanager::update_objective_icon(level.var_d5d7db9bb2b3a218.objidnum, "ui_hud_compass_boat_race_gate");
    objidpoolmanager::function_373aaf492aabde6f(level.var_d5d7db9bb2b3a218.objidnum, 4, 225, 255, 1);
    objidpoolmanager::function_9d4895ed38151e46(level.var_d5d7db9bb2b3a218.objidnum, 1);
    return;
  }

  waitframe();
  playFXOnTag(utility::getfx("tessie_gate"), level.var_ff160ed52904625e[var_59388bc9279a059], "tag_origin");
  playFXOnTag(utility::getfx("tessie_arrow"), level.var_ff160ed52904625e[var_59388bc9279a059].var_56df707ea602211d, "tag_origin");
  level.var_d5d7db9bb2b3a218 = gameobjects::createobjidobject(level.var_ff160ed52904625e[var_59388bc9279a059].origin, "any", undefined, undefined, "any", 1, undefined);
  objidpoolmanager::function_c34959a44b376957(level.var_d5d7db9bb2b3a218.objidnum, function_2c53177dca959c16());
  objidpoolmanager::update_objective_state(level.var_d5d7db9bb2b3a218.objidnum, "active");
  objidpoolmanager::update_objective_icon(level.var_d5d7db9bb2b3a218.objidnum, "ui_hud_compass_boat_race_gate");
  objidpoolmanager::function_373aaf492aabde6f(level.var_d5d7db9bb2b3a218.objidnum, 4, 225, 255, 1);
  objidpoolmanager::function_9d4895ed38151e46(level.var_d5d7db9bb2b3a218.objidnum, 1);
  var_74dd65f1b0f1dac3 = var_59388bc9279a059 + 1;
  waitframe();
  playFXOnTag(utility::getfx("tessie_next_gate"), level.var_ff160ed52904625e[var_74dd65f1b0f1dac3], "tag_origin");
}

function function_f927ed401f7ab247(var_59388bc9279a059) {
  var_b02be2b747b68c31 = level.var_ff160ed52904625e.size - 1;

  if(var_59388bc9279a059 == var_b02be2b747b68c31) {
    killfxontag(utility::getfx("tessie_final_gate"), level.var_ff160ed52904625e[var_59388bc9279a059], "tag_origin");
    killfxontag(utility::getfx("tessie_arrow_final"), level.var_ff160ed52904625e[var_59388bc9279a059].var_56df707ea602211d, "tag_origin");
    objidpoolmanager::returnobjectiveid(level.var_d5d7db9bb2b3a218.objidnum);
    level.var_d5d7db9bb2b3a218 = undefined;
    return;
  }

  killfxontag(utility::getfx("tessie_gate"), level.var_ff160ed52904625e[var_59388bc9279a059], "tag_origin");
  killfxontag(utility::getfx("tessie_arrow"), level.var_ff160ed52904625e[var_59388bc9279a059].var_56df707ea602211d, "tag_origin");
  objidpoolmanager::returnobjectiveid(level.var_d5d7db9bb2b3a218.objidnum);
  level.var_d5d7db9bb2b3a218 = undefined;
  var_74dd65f1b0f1dac3 = var_59388bc9279a059 + 1;
  killfxontag(utility::getfx("tessie_next_gate"), level.var_ff160ed52904625e[var_74dd65f1b0f1dac3], "tag_origin");
}

function function_1472c2c83018d7f5() {
  if(isDefined(level.wonder_veh) && isDefined(level.wonder_veh.occupants)) {
    foreach(occupant in level.wonder_veh.occupants) {
      if(isPlayer(occupant)) {
        occupant playsoundtoplayer(#"evt_boat_race_checkpoint", occupant);
      }
    }
  }
}

function function_5baaaa47135fa58e() {
  if(isDefined(level.wonder_veh)) {
    var_f41eb0da675a2c92 = zone_manager::function_90e5c3e2272b0130(level.wonder_veh.origin);

    if(var_f41eb0da675a2c92.zone_name == "zone_sunken_garage" || var_f41eb0da675a2c92.zone_name == "zone_sunken" || var_f41eb0da675a2c92.zone_name == "zone_sunken_north" || var_f41eb0da675a2c92.zone_name == "zone_sunken_south") {
      return;
    }
  }

  var_a1a2ee087783daba = [];

  foreach(player in level.players) {
    if(isDefined(level.wonder_veh) && isDefined(level.wonder_veh.occupants)) {
      foreach(occupant in level.wonder_veh.occupants) {
        if(player == occupant && isPlayer(occupant)) {
          player.var_ddafffdc9c17da50 = 1;
          var_a1a2ee087783daba[var_a1a2ee087783daba.size] = player;
        }
      }
    }
  }

  var_db0f914564d0001e = getplayersinradius(level.wonder_veh.origin, 400);

  if(isDefined(var_db0f914564d0001e) && var_db0f914564d0001e.size > 0) {
    foreach(player in var_db0f914564d0001e) {
      if(!isDefined(player.var_ddafffdc9c17da50)) {
        var_a1a2ee087783daba[var_a1a2ee087783daba.size] = player;
      }
    }
  }

  if(isDefined(var_a1a2ee087783daba)) {
    foreach(player in var_a1a2ee087783daba) {
      if(isalive(player) && isDefined(player.var_ddafffdc9c17da50)) {
        data = {
          #exittype: "INVOLUNTARY", #allowairexit: 1
        };
        seatid = vehicle_occupancy::function_338f50d73ebf6fe4(level.wonder_veh, player);
        level thread vehicle_occupancy::exit(level.wonder_veh, seatid, player, data, 1);
      }
    }
  }

  level callback::callback("tessie_task_initiated");
  var_2b43aa5f72b09914 = utility::getStructArray("garage_task_player_teleport", "targetname");

  for(i = 0; i < var_a1a2ee087783daba.size; i++) {
    var_2b43aa5f72b09914[i].target = "garage_task_player_teleport";
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_2b43aa5f72b09914[i], var_a1a2ee087783daba[i]);
  }

  wait 6;
}

function function_b1f3f6ce9327e3cc() {
  level endon(#"game_ended");
  level callback::add(#"on_ai_killed", &function_6dd66fb13818574f);
  level.var_8672fa96c3fb69e0 = 1;
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_2531f42cdab1d3e0() {
  level.var_8672fa96c3fb69e0 = undefined;

  if(level callback::exists(#"on_ai_killed", &function_6dd66fb13818574f)) {
    level callback::remove(#"on_ai_killed", &function_6dd66fb13818574f);
  }

  foreach(player in level.players) {
    if(isDefined(player.var_ddafffdc9c17da50)) {
      player.var_ddafffdc9c17da50 = undefined;
    }
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_6dd66fb13818574f(params) {
  if(params.eattacker.vehicle.vehiclename == "veh_sat_firefly_pluto" && params.smeansofdeath == "MOD_CRUSH") {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_8a44875c338da4a6() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_13e55ee8fe38d73d)) {
    level callback::add(#"on_ai_killed", &function_13e55ee8fe38d73d);
  }

  level thread function_1d105e8b51d70eff("zombie_base");

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    level.var_d4c49766c6f14a4f = var_47aa52fbfb03fb03.script_cost;
    var_47aa52fbfb03fb03.script_cost = 0;
  }

  level.var_a8bd4fde132565a1 = 2;
  var_cff06ae231824dcb = 50 * anglesToForward(level.var_a3eb428773fa9129.angles);
  var_cff06ae231824dcb = var_cff06ae231824dcb + level.var_a3eb428773fa9129.origin + (0, 0, 30);
  level thread function_f9276ae9d8fb81a3(15, &function_cb857dcf07f529d5, "itemspawnentry:zm_sat_item_c4", level.players.size + 2, var_cff06ae231824dcb);
}

function function_b00b07c8a20c18aa() {
  if(level callback::exists(#"on_ai_killed", &function_13e55ee8fe38d73d)) {
    level callback::remove(#"on_ai_killed", &function_13e55ee8fe38d73d);
  }

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    var_47aa52fbfb03fb03.script_cost = level.var_d4c49766c6f14a4f;
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_13e55ee8fe38d73d(params) {
  equipmentref = equipment_mp::function_fdc4a655fbde0dec(params.sweapon.basename);

  if(isDefined(params.eattacker) && params.eattacker utility::ent_flag("player_ft_jp_jumping") && equipment_mp::isequipmentlethal(equipmentref) && (equipmentref == "equip_c4" || params.sweapon.basename == "sat_monkey_bomb_zm" || params.sweapon.basename == "sat_cluster_grenade_zm" || params.sweapon.basename == "sat_cluster_grenade_submunition" || params.sweapon.basename == "cer_monkey_bomb_zm" || params.sweapon.basename == "t10_c4_mp")) {
    level.var_cde3c65b9c3b5dfb++;
  }

  function_e9e1e5f03716ae0f();

  if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
    level.mastery_achieved = 1;
    level notify(#"task_ended");
  }
}

function function_7e1fc4da6da325e3() {
  level endon(#"game_ended");

  if(!level callback::exists("fog_zombie_killed_by_player", &function_bdea43f0e4a316bd)) {
    level callback::add("fog_zombie_killed_by_player", &function_bdea43f0e4a316bd);
  }
}

function function_4bf0cd04dc694763() {
  if(level callback::exists("fog_zombie_killed_by_player", &function_bdea43f0e4a316bd)) {
    level callback::remove("fog_zombie_killed_by_player", &function_bdea43f0e4a316bd);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_bdea43f0e4a316bd(params) {
  waitframe();

  if(!self.var_3cfbfdb751c0ffae) {
    self.var_3cfbfdb751c0ffae = 1;
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_46d8f4de173b9410() {
  level endon(#"game_ended");
  level thread function_5564f270f81076c2();
}

function function_f843b745f166a674() {
  return level.var_cde3c65b9c3b5dfb;
}

function function_5564f270f81076c2() {
  level endon(#"task_ended");

  while(level.var_cde3c65b9c3b5dfb <= level.var_9db69a5996e3cc92) {
    foreach(player in level.players) {
      if(player.var_cc1677771f64fd22 && isalive(player)) {
        var_c5885de780aa9569 = function_8ddf5c0c2e34bfb8(player);

        if(var_c5885de780aa9569 == 1) {
          level.var_cde3c65b9c3b5dfb++;
          function_e9e1e5f03716ae0f();
        }

        if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
          wait 2;
          level.mastery_achieved = 1;
          level notify(#"task_ended");
        }
      }
    }

    wait 1;
    continue;
  }
}

function function_8ddf5c0c2e34bfb8(player) {
  if(isDefined(level.wonder_veh)) {
    vehicle = level.wonder_veh;

    foreach(occupant in vehicle.occupants) {
      if(player == occupant && isPlayer(occupant)) {
        return 0;
      }
    }

    return 1;
  }
}

function function_3cd260ab16dac6a9() {
  level endon(#"game_ended");
  level callback::add(#"on_ai_killed", &function_5f944a1192efc272);

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "laser_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.interact.var_19fc1095bc89c329 notify(#"hash_5b067175f91d8374");
        level.var_d4c49766c6f14a4f = var_2b90838a040513bb.var_32f1e7774266024b.script_cost;
        level.var_e8de7cb2797a5e62 = var_2b90838a040513bb.var_32f1e7774266024b.script_timeout;
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = 0;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = 2;
        level.var_1bc31921d079dc44["laser_trap_switch"].trapcost = 0;
      }
    }
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_786d435822a6f641() {
  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "laser_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = level.var_d4c49766c6f14a4f;
        level.var_1bc31921d079dc44["laser_trap_switch"].trapcost = level.var_d4c49766c6f14a4f;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = level.var_e8de7cb2797a5e62;
      }
    }
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level callback::exists(#"on_ai_killed", &function_5f944a1192efc272)) {
    level callback::remove(#"on_ai_killed", &function_5f944a1192efc272);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_5f944a1192efc272(params) {
  if(params.eattacker.var_fcda7168a743663a == "laser_trap_switch") {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }

    utility::ent_flag_clear("laser_trap_kill");
  }
}

function function_c33dc2b33469e642() {
  level endon(#"game_ended");
  level callback::add(#"on_ai_killed", &function_8299552442385e79);

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "rocket_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.interact.var_19fc1095bc89c329 notify(#"hash_5b067175f91d8374");
        level.var_d4c49766c6f14a4f = var_2b90838a040513bb.var_32f1e7774266024b.script_cost;
        level.var_e8de7cb2797a5e62 = var_2b90838a040513bb.var_32f1e7774266024b.script_timeout;
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = 0;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = 2;
        level.var_1bc31921d079dc44["rocket_trap_switch"].trapcost = 0;
      }
    }
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_f04348c68a436616() {
  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "rocket_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = level.var_d4c49766c6f14a4f;
        level.var_1bc31921d079dc44["rocket_trap_switch"].trapcost = level.var_d4c49766c6f14a4f;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = level.var_e8de7cb2797a5e62;
      }
    }
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level callback::exists(#"on_ai_killed", &function_8299552442385e79)) {
    level callback::remove(#"on_ai_killed", &function_8299552442385e79);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_8299552442385e79(params) {
  if(utility::ent_flag("rocket_trap_kill") && params.einflictor.var_fcda7168a743663a == "rocket_trap_switch") {
    utility::ent_flag_clear("rocket_trap_kill");
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_472508eb0f5ad52b() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_33f78087bb64ca50)) {
    level callback::add(#"on_ai_killed", &function_33f78087bb64ca50);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_73408bb7c2b6de7b() {
  function_1dab26efe8511860("specialty_phd_flopper");

  if(level callback::exists(#"on_ai_killed", &function_33f78087bb64ca50)) {
    level callback::remove(#"on_ai_killed", &function_33f78087bb64ca50);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_33f78087bb64ca50(params) {
  if(function_6f6349c66c16ba80(params.eattacker)) {
    if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
      if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
        return;
      }

      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_6f6349c66c16ba80(eattacker) {
  var_844bca1d00cc4a25 = ["zone_temple_left", "zone_temple_right", "zone_temple_center", "zone_temple_tech", "zone_temple_displays", "zone_temple", "zone_temple_displays"];
  var_29f0cc912da0717f = undefined;
  var_d9aa74e0e66aa3a9 = undefined;

  foreach(zone in var_844bca1d00cc4a25) {
    if(zone_manager::function_9058d1a09243c6d1(zone, eattacker)) {
      var_29f0cc912da0717f = 1;
    }
  }

  foreach(zone in var_844bca1d00cc4a25) {
    if(zone_manager::function_9058d1a09243c6d1(zone, self)) {
      var_d9aa74e0e66aa3a9 = 1;
    }
  }

  if(var_d9aa74e0e66aa3a9 && var_29f0cc912da0717f) {
    return true;
  }

  return false;
}

function function_5e88e04229a7e69e() {
  level endon(#"game_ended");
  level callback::add(#"on_ai_killed", &function_a411d6fa3eea55fd);

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "electro_shock_trap_switch" || trap.targetname == "electro_shock_trap_garage_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.interact.var_19fc1095bc89c329 notify(#"hash_5b067175f91d8374");
        level.var_d4c49766c6f14a4f = var_2b90838a040513bb.var_32f1e7774266024b.script_cost;
        level.var_e8de7cb2797a5e62 = var_2b90838a040513bb.var_32f1e7774266024b.script_timeout;
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = 0;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = 2;

        if(isDefined(level.var_1bc31921d079dc44["electro_shock_trap_switch"])) {
          level.var_1bc31921d079dc44["electro_shock_trap_switch"].trapcost = 0;
          level.var_1bc31921d079dc44["electro_shock_trap_switch"].var_204569adc9c61cb9 = 2;
        }

        if(isDefined(level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"])) {
          level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"].trapcost = 0;
          level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"].var_204569adc9c61cb9 = 2;
        }
      }
    }
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_5a80b7d23793abf2() {
  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "electro_shock_trap_switch" || trap.targetname == "electro_shock_trap_garage_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = level.var_d4c49766c6f14a4f;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = level.var_e8de7cb2797a5e62;

        if(isDefined(level.var_1bc31921d079dc44["electro_shock_trap_switch"])) {
          level.var_1bc31921d079dc44["electro_shock_trap_switch"].trapcost = level.var_d4c49766c6f14a4f;
          level.var_1bc31921d079dc44["electro_shock_trap_switch"].var_204569adc9c61cb9 = level.var_e8de7cb2797a5e62;
        }

        if(isDefined(level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"])) {
          level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"].trapcost = level.var_d4c49766c6f14a4f;
          level.var_1bc31921d079dc44["electro_shock_trap_garage_switch"].var_204569adc9c61cb9 = level.var_e8de7cb2797a5e62;
        }
      }
    }
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level callback::exists(#"on_ai_killed", &function_a411d6fa3eea55fd)) {
    level callback::remove(#"on_ai_killed", &function_a411d6fa3eea55fd);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_a411d6fa3eea55fd(params) {
  if(utility::ent_flag("electro_shock_trap_kill")) {
    utility::ent_flag_clear("electro_shock_trap_kill");
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_438872664ac2f0f1() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_3202c933ef3ff18a)) {
    level callback::add(#"on_ai_killed", &function_3202c933ef3ff18a);
  }

  level.var_4d9092a6949e967 = 1;

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "fire_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.interact.var_19fc1095bc89c329 notify(#"hash_5b067175f91d8374");
        level.var_d4c49766c6f14a4f = var_2b90838a040513bb.var_32f1e7774266024b.script_cost;
        level.var_e8de7cb2797a5e62 = var_2b90838a040513bb.var_32f1e7774266024b.script_timeout;
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = 0;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = 2;

        if(isDefined(level.var_1bc31921d079dc44["fire_trap_switch"])) {
          level.var_1bc31921d079dc44["fire_trap_switch"].trapcost = 0;
          level.var_1bc31921d079dc44["fire_trap_switch"].var_204569adc9c61cb9 = 2;
        }
      }
    }
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_2445697244cc29b9() {
  level.var_4d9092a6949e967 = undefined;

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "fire_trap_switch") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = level.var_d4c49766c6f14a4f;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = level.var_e8de7cb2797a5e62;

        if(isDefined(level.var_1bc31921d079dc44["fire_trap_switch"])) {
          level.var_1bc31921d079dc44["fire_trap_switch"].trapcost = level.var_d4c49766c6f14a4f;
          level.var_1bc31921d079dc44["fire_trap_switch"].var_204569adc9c61cb9 = level.var_e8de7cb2797a5e62;
        }
      }
    }
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level callback::exists(#"on_ai_killed", &function_3202c933ef3ff18a)) {
    level callback::remove(#"on_ai_killed", &function_3202c933ef3ff18a);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_3202c933ef3ff18a(params) {
  if(utility::ent_flag("flame_trap_kill")) {
    utility::ent_flag_clear("flame_trap_kill");
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_d8a37ed333152fb2() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_c378cf6c75c9b4c9)) {
    level callback::add(#"on_ai_killed", &function_c378cf6c75c9b4c9);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584)) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  function_a42f78ed66c3237a("zone_fishery_phd", "zone_fishery_phd");
}

function function_7247a837e3f90686() {
  function_1dab26efe8511860("specialty_phd_flopper");
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_a965cfed27d75b2 = getentitylessscriptablearray("zone_fishery_phd", #targetname);

  foreach(Border in var_a965cfed27d75b2) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  if(level callback::exists(#"on_ai_killed", &function_c378cf6c75c9b4c9)) {
    level callback::remove(#"on_ai_killed", &function_c378cf6c75c9b4c9);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_c378cf6c75c9b4c9(params) {
  if(function_618b63a16e7e0c81("zone_fishery_phd", params.eattacker) && function_618b63a16e7e0c81("zone_fishery_phd", self)) {
    if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
      if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
        return;
      }

      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_f05779fd93f90a8d() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_bcba659018a88d2e)) {
    level callback::add(#"on_ai_killed", &function_bcba659018a88d2e);
  }

  level.var_228d4dde2f35bfcb = 1;

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "murder_holes_trap") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.interact.var_19fc1095bc89c329 notify(#"hash_5b067175f91d8374");
        level.var_d4c49766c6f14a4f = var_2b90838a040513bb.var_32f1e7774266024b.script_cost;
        level.var_e8de7cb2797a5e62 = var_2b90838a040513bb.var_32f1e7774266024b.script_timeout;
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = 0;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = 2;

        if(isDefined(level.var_1bc31921d079dc44["murder_holes_trap"])) {
          level.var_1bc31921d079dc44["murder_holes_trap"].trapcost = 0;
          level.var_1bc31921d079dc44["murder_holes_trap"].var_204569adc9c61cb9 = 2;
        }
      }
    }
  }

  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_fb5dd3c1a2cea025() {
  level.var_228d4dde2f35bfcb = undefined;

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.targetname == "murder_holes_trap") {
      foreach(var_2b90838a040513bb in trap.var_8cb293bbcf96b67) {
        var_2b90838a040513bb.var_32f1e7774266024b.script_cost = level.var_d4c49766c6f14a4f;
        var_2b90838a040513bb.var_32f1e7774266024b.script_timeout = level.var_e8de7cb2797a5e62;

        if(isDefined(level.var_1bc31921d079dc44["murder_holes_trap"])) {
          level.var_1bc31921d079dc44["murder_holes_trap"].trapcost = level.var_d4c49766c6f14a4f;
          level.var_1bc31921d079dc44["murder_holes_trap"].var_204569adc9c61cb9 = level.var_e8de7cb2797a5e62;
        }
      }
    }
  }

  if(isDefined(level.var_d4c49766c6f14a4f) && isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_d4c49766c6f14a4f = undefined;
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level callback::exists(#"on_ai_killed", &function_bcba659018a88d2e)) {
    level callback::remove(#"on_ai_killed", &function_bcba659018a88d2e);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_bcba659018a88d2e(params) {
  if(utility::ent_flag("murder_trap_kill")) {
    utility::ent_flag_clear("murder_trap_kill");
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_40f4ec7bd8eaddb8() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_6e4482a3910ad34)) {
    level callback::add(#"on_ai_killed", &function_6e4482a3910ad34);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584)) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  function_a42f78ed66c3237a("zone_keep_phd", "zone_keep_phd");
}

function function_f0df1fe25a780fec() {
  function_1dab26efe8511860("specialty_phd_flopper");
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_a965cfed27d75b2 = getentitylessscriptablearray("zone_keep_phd", #targetname);

  foreach(Border in var_a965cfed27d75b2) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  if(level callback::exists(#"on_ai_killed", &function_6e4482a3910ad34)) {
    level callback::remove(#"on_ai_killed", &function_6e4482a3910ad34);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_6e4482a3910ad34(params) {
  if(function_618b63a16e7e0c81("zone_keep_phd", params.eattacker) && function_618b63a16e7e0c81("zone_keep_phd", self)) {
    if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
      if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
        return;
      }

      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_e7f9b51efcae602d() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_19a323c18d7093a4)) {
    level callback::add(#"on_ai_killed", &function_19a323c18d7093a4);
  }

  level callback::callback("teddtask_hornet_lava_kill");
  level thread function_1d105e8b51d70eff("zombie_base");
}

function function_432050a0daee2745() {
  level.var_f5150377c9cfdfd4 = undefined;

  if(level callback::exists(#"on_ai_killed", &function_19a323c18d7093a4)) {
    level callback::remove(#"on_ai_killed", &function_19a323c18d7093a4);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_19a323c18d7093a4(params) {
  if(self.var_d682d30b84057103 == 1) {
    level.var_cde3c65b9c3b5dfb++;
    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_ba0219c238241fa2() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_7c397cce74de8e2e)) {
    level callback::add(#"on_ai_killed", &function_7c397cce74de8e2e);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584)) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  function_a42f78ed66c3237a("zone_aranea_insula_phd", "zone_aranea_insula_phd");
}

function function_8f2d298d69fa67f6() {
  function_1dab26efe8511860("specialty_phd_flopper");
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_a965cfed27d75b2 = getentitylessscriptablearray("zone_aranea_insula_phd", #targetname);

  foreach(Border in var_a965cfed27d75b2) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  if(level callback::exists(#"on_ai_killed", &function_7c397cce74de8e2e)) {
    level callback::remove(#"on_ai_killed", &function_7c397cce74de8e2e);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_7c397cce74de8e2e(params) {
  if(function_618b63a16e7e0c81("zone_aranea_insula_phd", params.eattacker) && function_618b63a16e7e0c81("zone_aranea_insula_phd", self)) {
    if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
      if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
        return;
      }

      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_14917ec5c1e0a5d8() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_57cc402ed0031983)) {
    level callback::add(#"on_ai_killed", &function_57cc402ed0031983);
  }

  level thread function_1d105e8b51d70eff("zombie_loom_minion");
}

function function_23419b6ecb0be50c() {
  if(level callback::exists(#"on_ai_killed", &function_57cc402ed0031983)) {
    level callback::remove(#"on_ai_killed", &function_57cc402ed0031983);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_57cc402ed0031983(params) {
  if(isPlayer(params.eattacker) || isDefined(params.eattacker.var_7aec9808165fa725) || isDefined(params.eattacker.var_bd22ba6c600a23a3)) {
    if(self.subclass == "zombie_loom_minion") {
      level.var_cde3c65b9c3b5dfb++;
    }

    function_e9e1e5f03716ae0f();

    if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
      level.mastery_achieved = 1;
      level notify(#"task_ended");
    }
  }
}

function function_ccab5ffc99ff2b8c() {
  level endon(#"game_ended");
  function_14803fc9f713dd42("specialty_phd_flopper");

  if(!level callback::exists(#"on_ai_killed", &function_cc81d76aaaf474d0)) {
    level callback::add(#"on_ai_killed", &function_cc81d76aaaf474d0);
  }

  if(!level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584)) {
    level callback::add(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper");
  }

  level thread function_1d105e8b51d70eff("zombie_base");
  function_a42f78ed66c3237a("zone_nyxara_transitus_phd", "zone_nyxara_transitus_phd");
}

function function_c5bf042a19e8b5a0() {
  function_1dab26efe8511860("specialty_phd_flopper");
  var_7da154a39a3c9f51 = getEntArray(level.var_a3eb428773fa9129.script_location, #targetname);
  function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);
  var_a965cfed27d75b2 = getentitylessscriptablearray("zone_nyxara_transitus_phd", #targetname);

  foreach(Border in var_a965cfed27d75b2) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "off");
  }

  if(level callback::exists(#"on_ai_killed", &function_cc81d76aaaf474d0)) {
    level callback::remove(#"on_ai_killed", &function_cc81d76aaaf474d0);
  }

  if(level callback::exists(#"hash_8a9074faaf7b732f", &function_7373871cf1997584, "specialty_phd_flopper")) {
    level callback::remove(#"hash_8a9074faaf7b732f", &function_7373871cf1997584);
  }

  return level.var_cde3c65b9c3b5dfb;
}

function function_cc81d76aaaf474d0(params) {
  if(function_618b63a16e7e0c81("zone_nyxara_transitus_phd", params.eattacker) && function_618b63a16e7e0c81("zone_nyxara_transitus_phd", self)) {
    if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("is_phd_flopping")) {
      if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider") && params.eattacker issprintsliding()) {
        return;
      }

      level.var_cde3c65b9c3b5dfb++;
      function_e9e1e5f03716ae0f();

      if(level.var_cde3c65b9c3b5dfb >= level.var_9db69a5996e3cc92) {
        level.mastery_achieved = 1;
        level notify(#"task_ended");
      }
    }
  }
}

function function_36854a4b5e3fc5b1(params) {
  if(isDefined(params.item.itemref) && params.item.category == "support") {
    if(params.item.itemref != "equip_self_revive" && params.item.itemref != (level.armorref ?? "equip_armorplate")) {
      self.var_54e4128b0929fa09 = undefined;
    }

    if(level.var_96db6f3ebb5f208a == params.item.itemref) {
      level.var_c794ead7f61b085f = 1;
    }
  }
}

function function_14803fc9f713dd42(perk_name) {
  foreach(player in level.players) {
    if(isDefined(player.var_601e02a7a3cf108f.var_d2526179d91798d6)) {
      if(!arraycontains(player.var_601e02a7a3cf108f.var_d2526179d91798d6, perk_name)) {
        player.var_601e02a7a3cf108f.var_d2526179d91798d6[player.var_601e02a7a3cf108f.var_d2526179d91798d6.size] = perk_name;
        player.var_8eaa5a1f702291ca = 1;
      } else {
        player.var_8eaa5a1f702291ca = undefined;
      }
    } else if(!player zombie_perks::has_perk(perk_name)) {
      player zombie_perks::grab_and_use_perk(perk_name);
      player.var_8eaa5a1f702291ca = 1;
    } else {
      player.var_8eaa5a1f702291ca = undefined;
    }

    player.var_dfa4fa883ff5e93f = 1;
  }
}

function function_1dab26efe8511860(perk_name) {
  foreach(player in level.players) {
    if(isDefined(player.var_8eaa5a1f702291ca)) {
      if(player zombie_perks::has_perk(perk_name)) {
        player zombie_perks::take_perk(perk_name);
      }

      if(isDefined(player.var_601e02a7a3cf108f.var_d2526179d91798d6)) {
        if(arraycontains(player.var_601e02a7a3cf108f.var_d2526179d91798d6, perk_name)) {
          player.var_601e02a7a3cf108f.var_d2526179d91798d6 = arrayremove(player.var_601e02a7a3cf108f.var_d2526179d91798d6, perk_name);
        }
      }
    }

    player.var_dfa4fa883ff5e93f = undefined;
    player.var_8eaa5a1f702291ca = undefined;
  }
}

function function_7373871cf1997584(params, var_e892a69ba675af62) {
  if(!zombie_perks::has_perk(var_e892a69ba675af62) && isDefined(self.var_dfa4fa883ff5e93f)) {
    zombie_perks::give_perk(var_e892a69ba675af62);
  }
}

function function_1d105e8b51d70eff(var_800bb2e8d2ae301c, var_7d3fd4280bf351ea) {
  level endon(#"game_ended");
  zm_round_spawning::function_b1aacaee86092345(1, "task began");
  var_213f7a641da91283 = level.var_8cff5e93e7f5e8.var_d4b4bbc33aaa2ac8;
  alive_players = utility::get_alive_players();
  var_55b4820aa585b4f0 = level.var_9db69a5996e3cc92;

  if(var_213f7a641da91283) {
    var_cf16460c5f637668 = 1 / (alive_players.size + level.var_cb48db2973f5da0);
  } else {
    var_cf16460c5f637668 = 1.5 / (alive_players.size + level.var_cb48db2973f5da0);
  }

  if(level.var_8cff5e93e7f5e8.var_d19cfc327f3899a1 > 0) {
    var_cf16460c5f637668 = level.var_8cff5e93e7f5e8.var_d19cfc327f3899a1;
  }

  round_number = zm_round_logic::function_c00961f92fc28240();
  var_f574de4c5a0aa702 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.var_a3eb428773fa9129.origin));

  if(!isDefined(var_f574de4c5a0aa702) && isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
    var_f574de4c5a0aa702 = level.var_a3eb428773fa9129.var_8fe329a6d815cd29 zone_manager::get_current_zone();
  }

  var_17701b6cda5a0d3a = undefined;
  level.var_cbdb009fd53f720f = [];
  level.var_10a03caf00256b1d = [];

  if(!callback::exists(#"on_ai_killed", &function_a8219108040d8468)) {
    callback::add(#"on_ai_killed", &function_a8219108040d8468);
  }

  while(level.var_a3eb428773fa9129.var_41c88f190b4433e) {
    zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());
    var_f0246bce5bdea692 = zm_round_spawning::function_45bd2c072cb4631a();
    var_d8299d5cad3ccb76 = level.var_9db69a5996e3cc92 > var_f0246bce5bdea692.size && var_f0246bce5bdea692.size < level.var_a009ab14ee0d3223.var_63a0ca44b877a390;

    if(level.var_8cff5e93e7f5e8.var_49db79060a915125) {
      var_d8299d5cad3ccb76 = var_f0246bce5bdea692.size < level.var_a009ab14ee0d3223.var_63a0ca44b877a390;
    }

    if(var_d8299d5cad3ccb76) {
      if(isDefined(var_800bb2e8d2ae301c)) {
        var_17701b6cda5a0d3a = function_b3988325430ce242(var_800bb2e8d2ae301c);
      } else {
        var_17701b6cda5a0d3a = utility::percent_chance(80) ? function_b3988325430ce242("zombie_base") : function_b3988325430ce242("zombie_vermin");
      }

      if(!isDefined(var_17701b6cda5a0d3a)) {
        iprintlnbold("<dev string:xe1>");

        waitframe();
        continue;
      }

      if(!var_213f7a641da91283) {
        var_5b9a86092022ff31 = var_f574de4c5a0aa702 zone_manager::function_9be530aafa9bf229(1, 1);
        var_5b9a86092022ff31[var_5b9a86092022ff31.size] = var_f574de4c5a0aa702;
        var_9516872a92fce93a = [];

        if(isDefined(var_5b9a86092022ff31)) {
          foreach(zone in var_5b9a86092022ff31) {
            var_5a8a10ea963112d0 = zone_spawner::function_20c574a6ba7cc5c6(zone.script_zone_name, var_17701b6cda5a0d3a);
            var_9516872a92fce93a = arraycombine(var_9516872a92fce93a, var_5a8a10ea963112d0);
          }
        }

        spawners = var_9516872a92fce93a;

        if(!isDefined(var_9516872a92fce93a) || var_9516872a92fce93a.size <= 0) {
          waitframe();
          continue;
        }

        var_de48a45b1c40e0e4 = utility::array_random(spawners);
        waitframe();
        level thread function_bd8375e0cb9a9437(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, round_number);
      } else {
        waitframe();
        level thread function_bd8375e0cb9a9437(var_17701b6cda5a0d3a, undefined, round_number, 1);
      }
    }

    if(!level.var_a3eb428773fa9129.var_41c88f190b4433e) {
      break;
    }

    utility::waittill_notify_or_timeout("task_ended", var_cf16460c5f637668);
  }

  zm_round_spawning::function_b1aacaee86092345(0, "task began");
  taskTickThrottle = throttle::throttle_initialize("taskTickThrottle", 1, level.framedurationseconds);

  if(level.var_41e82ca9c2b4c55a) {
    return;
  }

  var_2737b1885a452000 = 650;

  if(isDefined(level.var_a3eb428773fa9129)) {
    nearby_ai = getaiarrayinradius(level.var_a3eb428773fa9129.origin, var_2737b1885a452000, zm_utility::function_bd2c15d9f0354e97());

    foreach(var_a8ed9dcd9413dc0a in nearby_ai) {
      if(!var_a8ed9dcd9413dc0a val::get("allow_secondary_attack_damage") || var_a8ed9dcd9413dc0a val::get("ignoreme") || var_a8ed9dcd9413dc0a.aicategory == "special" || var_a8ed9dcd9413dc0a.aicategory == "elite" || var_a8ed9dcd9413dc0a.aicategory == "hvt" || var_a8ed9dcd9413dc0a.type != "zombie") {
        nearby_ai = arrayremove(nearby_ai, var_a8ed9dcd9413dc0a);
        continue;
      }

      if(!arraycontains(level.var_cbdb009fd53f720f, var_a8ed9dcd9413dc0a)) {
        var_a8ed9dcd9413dc0a zm_cleanup_manager::function_dd62e2042418b7e5();
      }
    }

    ais = arraycombineunique(nearby_ai, level.var_cbdb009fd53f720f);

    foreach(ai in ais) {
      if(isalive(ai)) {
        ai thread function_5bbd540197e3fd();
      }
    }
  }

  if(callback::exists(#"on_ai_killed", &function_a8219108040d8468)) {
    callback::remove(#"on_ai_killed", &function_a8219108040d8468);
  }
}

function function_bd8375e0cb9a9437(zombie_type, spawner, round_number, var_765cdec4d0da45b4) {
  level endon(#"task_ended");

  if(!isDefined(level.var_a3eb428773fa9129.var_41c88f190b4433e)) {
    return;
  }

  if(!isDefined(var_765cdec4d0da45b4)) {
    zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, (0, 0, 0), "team_two_hundred");
  } else {
    zombie = agent_spawner::spawn_agent(zombie_type);
  }

  if(isDefined(zombie)) {
    zombie.var_76a3d9c353b6fc50 = zombie.kiastring;

    if(zombie.aicategory == "normal") {
      zombie.kiastring = #"hash_2a7922a73e6eb69";
      var_9114c4a15113cdf2 = ai::function_29ab862ec4f51541(zombie_type);

      if(var_9114c4a15113cdf2 == "zombie_base" || var_9114c4a15113cdf2 == "zombie_vermin") {
        if(!zombie callback::exists(#"on_ai_killed", &function_cf6b7c5ba1f55a43)) {
          zombie callback::add(#"on_ai_killed", &function_cf6b7c5ba1f55a43);
        }
      }

      if(zombie.subclass == "zombie_base") {
        zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
      }

      if(zombie.subclass == "zombie_vermin") {
        zombie utility::function_7c10ea82c1e305b8("eyes", "purple_eyes");
      }
    } else if(zombie.aicategory == "special") {
      zombie.kiastring = #"hash_2a7922a73e6eb69";
    } else {
      zombie.kiastring = #"hash_2a7922a73e6eb69";
    }

    zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
    function_56a5d231844a7cd2(zombie, 1);
    level.var_cbdb009fd53f720f = arraycombineunique(level.var_cbdb009fd53f720f, [zombie]);

    if(!isDefined(var_765cdec4d0da45b4)) {
      zombie zone_spawner::function_ce10e453e7f7bb8e(spawner);
    }
  }
}

function function_cf6b7c5ba1f55a43(params) {
  if(self.subclass == "zombie_base") {
    utility::function_7c10ea82c1e305b8("base", "base_on");
  }

  if(self.subclass == "zombie_vermin") {
    utility::function_7c10ea82c1e305b8("eyes", "off");
  }
}

function function_56a5d231844a7cd2(ent, var_b84028f2a0141008) {
  ent.var_772c1d46c61305f8 = var_b84028f2a0141008;
  ent.var_a13bed1ac47e1b2c = var_b84028f2a0141008;
  ent.no_powerups = var_b84028f2a0141008;
  ent.var_15598d8e493afe88 = var_b84028f2a0141008;
}

function function_a8219108040d8468(sparams) {
  level.var_cbdb009fd53f720f = function_46f9072493651dc9(level.var_cbdb009fd53f720f);
}

function function_5bbd540197e3fd() {
  self endon(#"death");
  wait randomfloatrange(1, 1.25);
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);
  var_d8c7a0fac844e6b = utility::getfx("zombie_impact");
  var_b0a812f37b404b6e = utility::getfx("zombie_impact_blood");

  if(self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = playFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
  }

  wait randomfloatrange(0.5, 1);

  if(isalive(self) && self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = stopFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
    self.var_8b88f4ee09048bdd = playFXOnTag(var_b0a812f37b404b6e, self, "j_spine4");
  }

  wait 0.25;

  if(val::get("damageshield") && val::get("damageshield_allow_delete")) {
    if(utility::issharedfuncdefined(#"ai", #"hash_c649178f35fe47cf")) {
      utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }
  }

  if(isalive(self) && !self.magic_bullet_shield && !self.damageshield) {
    self kill();
  }
}

function function_c404e4ff729071ca() {
  level.var_cb48db2973f5da0 = 1;

  if(level.var_6781718da4f78d1c.roundnumber <= 10) {
    level.var_cb48db2973f5da0 = 1;
    return;
  }

  if(level.var_6781718da4f78d1c.roundnumber <= 20) {
    level.var_cb48db2973f5da0 = 2;
    return;
  }

  if(level.var_6781718da4f78d1c.roundnumber <= 30) {
    level.var_cb48db2973f5da0 = 3;
    return;
  }

  level.var_cb48db2973f5da0 = 4;
}

function function_618b63a16e7e0c81(var_d5e505e9e95f2d3b, target) {
  if(!isDefined(var_d5e505e9e95f2d3b)) {
    return;
  }

  if(!isDefined(target)) {
    return;
  }

  var_7da154a39a3c9f51 = getEntArray(var_d5e505e9e95f2d3b, #targetname);

  foreach(trigger in var_7da154a39a3c9f51) {
    if(isDefined(trigger) && target istouching(trigger)) {
      return 1;
    }
  }

  return 0;
}

function function_57c54c0a6db240f7() {
  level endon(#"hash_e0b0be0bf1b76bf4");

  if(!isDefined(level.var_8cff5e93e7f5e8)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  var_93ccf17fad9b2b9b = 1;
  var_733fb10386214fcb = 1;
  level.var_cb48db2973f5da0 = 1;

  if(isDefined(s_bundle) && isDefined(level.var_8cff5e93e7f5e8.var_2df14274fabaa1fd) && level.players.size > 1) {
    if(!isDefined(s_bundle.var_93ccf17fad9b2b9b)) {
      s_bundle.var_93ccf17fad9b2b9b = 0.5;
    }

    var_93ccf17fad9b2b9b += (level.players.size - 1) * s_bundle.var_93ccf17fad9b2b9b;
    var_733fb10386214fcb += (level.players.size - 1) * level.var_8cff5e93e7f5e8.var_2df14274fabaa1fd;
  }

  function_c404e4ff729071ca();
  level.var_cde3c65b9c3b5dfb = 0;
  level.mastery_achieved = undefined;

  switch (level.var_cb48db2973f5da0) {
    case 1:
      if(!isDefined(level.var_8cff5e93e7f5e8.var_51378d32d0af2763)) {
        level.var_8cff5e93e7f5e8.var_51378d32d0af2763 = 120;
      }

      level.var_68b73c1f26c12d81 = int(level.var_8cff5e93e7f5e8.var_51378d32d0af2763 * var_733fb10386214fcb);
      var_b6c24f94393aa90f = int(level.var_8cff5e93e7f5e8.var_ea03254b836dfd66 * var_93ccf17fad9b2b9b);
      level.var_9db69a5996e3cc92 = function_262856d657349664(var_b6c24f94393aa90f);

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8") {
        level.var_9db69a5996e3cc92 = 19;
        level.var_68b73c1f26c12d81 = 16;
      }

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
        level.var_9db69a5996e3cc92 = 35;
      }

      break;
    case 2:
      if(!isDefined(level.var_8cff5e93e7f5e8.var_51378e32d0af2996)) {
        level.var_8cff5e93e7f5e8.var_51378e32d0af2996 = 120;
      }

      level.var_68b73c1f26c12d81 = int(level.var_8cff5e93e7f5e8.var_51378e32d0af2996 * var_733fb10386214fcb);
      var_b6c24f94393aa90f = int(level.var_8cff5e93e7f5e8.var_ea03244b836dfb33 * var_93ccf17fad9b2b9b);
      level.var_9db69a5996e3cc92 = function_262856d657349664(var_b6c24f94393aa90f);

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8") {
        level.var_9db69a5996e3cc92 = 19;
        level.var_68b73c1f26c12d81 = 16;
      }

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
        level.var_9db69a5996e3cc92 = 45;
      }

      break;
    case 3:
      if(!isDefined(level.var_8cff5e93e7f5e8.var_51378f32d0af2bc9)) {
        level.var_8cff5e93e7f5e8.var_51378f32d0af2bc9 = 120;
      }

      level.var_68b73c1f26c12d81 = int(level.var_8cff5e93e7f5e8.var_51378f32d0af2bc9 * var_733fb10386214fcb);
      var_b6c24f94393aa90f = int(level.var_8cff5e93e7f5e8.var_ea03234b836df900 * var_93ccf17fad9b2b9b);
      level.var_9db69a5996e3cc92 = function_262856d657349664(var_b6c24f94393aa90f);

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8") {
        level.var_9db69a5996e3cc92 = 19;
        level.var_68b73c1f26c12d81 = 16;
      }

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
        level.var_9db69a5996e3cc92 = 55;
      }

      break;
    case 4:
      if(!isDefined(level.var_8cff5e93e7f5e8.var_51379032d0af2dfc)) {
        level.var_8cff5e93e7f5e8.var_51379032d0af2dfc = 120;
      }

      level.var_68b73c1f26c12d81 = int(level.var_8cff5e93e7f5e8.var_51379032d0af2dfc * var_733fb10386214fcb);
      var_b6c24f94393aa90f = int(level.var_8cff5e93e7f5e8.var_ea032a4b836e0865 * var_93ccf17fad9b2b9b);
      level.var_9db69a5996e3cc92 = function_262856d657349664(var_b6c24f94393aa90f);

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8") {
        level.var_9db69a5996e3cc92 = 19;
        level.var_68b73c1f26c12d81 = 16;
      }

      if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f") {
        level.var_9db69a5996e3cc92 = 55;
      }

      break;
  }

  setomnvar("ui_zm_current_trial_id", level.var_8cff5e93e7f5e8.var_7c00f823b7c297d4 + 1);
  setomnvar("ui_zm_current_trial_type", level.var_8cff5e93e7f5e8.var_19cd9b8d08f8a7c9 + 1);

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_current_trial_status", 0);
    player setclientomnvar("ui_zm_current_trial_status_notify", gettime());
  }

  setomnvar("ui_zm_current_trial_time", 0);
  setomnvar("ui_zm_current_trial_time_notify", gettime());
  setomnvar("ui_zm_current_trial_time_frozen", 1);
  setomnvar("ui_zm_current_trial_mastery_progress", 0);
  setomnvar("ui_zm_current_trial_mastery_progress_max", int(level.var_9db69a5996e3cc92));
}

function function_d7f41834c8b941a4() {
  var_f8d8bf35fbad454a = zm_quest::get_quest(#"hash_9a34355b2b08934d");

  if(var_f8d8bf35fbad454a.var_97b3b52d6f4dff2f > 3) {
    return true;
  }

  return false;
}

function function_262856d657349664(var_d9afe0626dee0855) {
  if(isDefined(var_d9afe0626dee0855)) {
    remainder = var_d9afe0626dee0855 % 5;
    var_78e9367432feb51f = var_d9afe0626dee0855 - remainder;
    var_bc021ff84c85d81a = var_78e9367432feb51f + 5;

    if(var_d9afe0626dee0855 - var_78e9367432feb51f < var_bc021ff84c85d81a - var_d9afe0626dee0855) {
      return var_78e9367432feb51f;
    }

    return var_bc021ff84c85d81a;
  }
}

function function_a42f78ed66c3237a(var_a04c02399fd92dea, var_f80a3be079763e) {
  var_7da154a39a3c9f51 = getEntArray(var_a04c02399fd92dea, #targetname);
  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  objicon = "transparent_invisible";

  if(isDefined(s_bundle.objectiveicon)) {
    objicon = s_bundle.objectiveicon;
  }

  var_de92d0855b0b9242 = level.var_a3eb428773fa9129.var_8fe329a6d815cd29.origin;

  if(level.var_8cff5e93e7f5e8.var_e9d09ea2658f5eb7 == "zone") {
    var_de92d0855b0b9242 = undefined;
    var_282aa741bc6ff67d = utility::getStructArray("task_waypoint", "script_noteworthy");

    foreach(waypoint in var_282aa741bc6ff67d) {
      if(waypoint.targetname == level.var_a3eb428773fa9129.targetname) {
        var_de92d0855b0b9242 = waypoint.origin;
      }
    }
  }

  if(!isDefined(var_de92d0855b0b9242)) {
    return;
  }

  level.var_9195e4ef4a3e3935 = utility::spawn_model("tag_origin", var_de92d0855b0b9242, (0, 0, 0));
  level.var_9195e4ef4a3e3935.objid = objidpoolmanager::requestobjectiveid();

  if(isDefined(level.var_9195e4ef4a3e3935.objid)) {
    if(level.var_9195e4ef4a3e3935.objid != -1) {
      objidpoolmanager::objective_add_objective(level.var_9195e4ef4a3e3935.objid, "current", level.var_9195e4ef4a3e3935.origin, objicon, "icon_small");
      objidpoolmanager::function_de3fb937d4f45f38(level.var_9195e4ef4a3e3935.objid, 350, 170);
      objective_setbackground(level.var_9195e4ef4a3e3935.objid, 1);
      objidpoolmanager::objective_showdistance(level.var_9195e4ef4a3e3935.objid, 0);
    }
  }

  foreach(trigger in var_7da154a39a3c9f51) {
    objective_setownerteam(level.var_9195e4ef4a3e3935.objid, level.players[0].team);
    objective_setprogressteam(level.var_9195e4ef4a3e3935.objid, level.players[0].team);
    function_ca1cc2938b2b4271(level.var_9195e4ef4a3e3935.objid, var_7da154a39a3c9f51[0]);
  }

  var_fab2d9ee9393e74f = getentitylessscriptablearray(var_f80a3be079763e, #targetname);

  foreach(Border in var_fab2d9ee9393e74f) {
    Border utility::function_7c10ea82c1e305b8("chevron_0", "axis");
  }
}

function function_4a4ba4bbd58135e9(var_7da154a39a3c9f51) {
  if(isDefined(level.var_9195e4ef4a3e3935)) {
    if(isDefined(level.var_9195e4ef4a3e3935.objid)) {
      function_ca30be9f04600a82(level.var_9195e4ef4a3e3935.objid);

      if(level.var_9195e4ef4a3e3935.objid != -1 && !objidpoolmanager::function_fb05d646a96ed99e(level.var_9195e4ef4a3e3935.objid)) {
        objidpoolmanager::update_objective_state(level.var_9195e4ef4a3e3935.objid, "done");
        objidpoolmanager::returnobjectiveid(level.var_9195e4ef4a3e3935.objid);
      }
    }

    level.var_9195e4ef4a3e3935 delete();
  }
}

function function_c337088ceb0b5c57(machine) {
  level endon(#"game_ended");
  var_60a92ae220d6abfa = [];
  var_1c7635048b227493 = machine.origin + rotatevector((60, 30, 0), machine.angles);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = var_1c7635048b227493;
  var_9835ce042993b29d = machine.origin + rotatevector((60, -30, 0), machine.angles);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = var_9835ce042993b29d;

  for(i = 0; i < var_60a92ae220d6abfa.size; i++) {
    wait 0.1;
    spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_60a92ae220d6abfa[i], machine.origin);
    spawnoptions.var_44d5025c8cfbd48e = 3;
    spawnoptions.var_2321e933cbdf46d8 = 30;
    spawnoptions.var_12d76a8b35ac875d = 3;
    spawnoptions.var_aec43e9d95b191f9 = 1;
    spawnoptions.var_9161cf0784b6951d = 0;
    spawnoptions.var_18608bd8660b3a19 = 8;
    var_91400afe25685ef2 = utility::array_random(level.var_8d50fe65da45ad00);
    item = common_item::function_61c2c0251e742ffd(var_91400afe25685ef2, undefined, spawnoptions);
  }

  var_60a92ae220d6abfa = undefined;
}

function function_5c255c52a547a609() {
  switch (self.targetname) {
    case #"hash_a13dcc7545006505":
      activateworldevent("we_sat_teddtask_ashwood_square");
      break;
    case #"hash_2a64cb23733b5c97":
      activateworldevent("we_sat_teddtask_diner_roof");
      break;
    case #"hash_fd0b07d9410a7ee7":
      activateworldevent("we_sat_teddtask_farm_house");
      break;
    case #"hash_62f3ccf495ca4f3b":
      activateworldevent("we_sat_teddtask_lakecabin_house");
      break;
    case #"hash_1f05574be080585d":
      activateworldevent("we_sat_teddtask_tessie_race");
      break;
    case #"hash_ad48ece1be8233a2":
      activateworldevent("we_lgt_zm_TEDD_stables");
      break;
    case #"hash_b929f73afbf89ba":
      activateworldevent("we_lgt_zm_TEDD_courtyard");
      break;
    case #"hash_44d5f2d138ab1514":
      activateworldevent("we_lgt_zm_TEDD_gatehouse");
      break;
    default:
      break;
  }
}

function function_259156271c99e60a() {
  switch (self.targetname) {
    case #"hash_a13dcc7545006505":
      deactivateworldevent("we_sat_teddtask_ashwood_square");
      break;
    case #"hash_2a64cb23733b5c97":
      deactivateworldevent("we_sat_teddtask_diner_roof");
      break;
    case #"hash_fd0b07d9410a7ee7":
      deactivateworldevent("we_sat_teddtask_farm_house");
      break;
    case #"hash_62f3ccf495ca4f3b":
      deactivateworldevent("we_sat_teddtask_lakecabin_house");
      break;
    case #"hash_1f05574be080585d":
      deactivateworldevent("we_sat_teddtask_tessie_race");
      break;
    case #"hash_ad48ece1be8233a2":
      deactivateworldevent("we_lgt_zm_TEDD_stables");
      break;
    case #"hash_b929f73afbf89ba":
      deactivateworldevent("we_lgt_zm_TEDD_courtyard");
      break;
    case #"hash_44d5f2d138ab1514":
      deactivateworldevent("we_lgt_zm_TEDD_gatehouse");
      break;
    default:
      break;
  }
}

function function_c687838183131248() {
  level.var_fe14ab33acc04da3 = undefined;
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "activate");
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "activate");
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "show");
}

function function_ec8395db14b3e26f() {
  level.var_fe14ab33acc04da3 = 1;
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("objective", "off");
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("beam", "off");
  self.var_8fe329a6d815cd29 utility::function_7c10ea82c1e305b8("cloud", "off");
}

function function_2ce4ffef065d207c() {
  if(!(isDefined(level.var_a3eb428773fa9129) && isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29))) {
    return;
  }

  level.var_a3eb428773fa9129.var_d9d7f9ce3106b5a5 = 1;
  setomnvar("ui_zm_current_trial_time_frozen", 1);
}

function function_bde0510f1903ec83() {
  if(!(isDefined(level.var_a3eb428773fa9129) && isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29))) {
    return;
  }

  level.var_a3eb428773fa9129.var_d9d7f9ce3106b5a5 = 0;
  setomnvar("ui_zm_current_trial_time_frozen", 0);
}

function function_6c077c4c286cf429() {
  devgui::function_9082edeb5db93280("<dev string:x101>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10b>", "<dev string:x11d>", &function_b9bb1c745c45e024);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12f>", "<dev string:x144>", &function_c1b247239056f4c1);

  foreach(challenge in level.var_f30ca8dcd3d76b94) {
    if(isDefined(challenge.var_c2afe1a671205584)) {
      devgui::function_cd4e263c1f3018ae("<dev string:x159>" + getxhashsourcename(challenge.var_c2afe1a671205584), "<dev string:x165>" + getxhashsourcename(challenge.var_c2afe1a671205584) + "<dev string:x177>", &function_9cda0687f73eaa06);
    }
  }

  if(isDefined(level.var_3ee17ac0fad9fb3e)) {
    foreach(location in level.var_3ee17ac0fad9fb3e) {
      if(isDefined(location)) {
        if(isDefined(location.targetname)) {
          devgui::function_cd4e263c1f3018ae("<dev string:x179>" + location.targetname, "<dev string:x188>" + location.targetname + "<dev string:x177>", &function_4cab8cfb76b74685);
        }
      }
    }
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a2>", "<dev string:x1ab>", &function_dc5d14cb1cb20155);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b4>", "<dev string:x1c2>", &function_7894e70c01bad1be);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d0>", "<dev string:x1de>", &function_4653b6f0a11ec536);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ec>", "<dev string:x1fa>", &function_53803b5023bb6ec7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x208>", "<dev string:x218>", &function_7e0a6d001846e214);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x228>", "<dev string:x236>", &function_d93ded9d7272f83f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x244>", "<dev string:x252>", &function_68e21db6281edddb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x260>", "<dev string:x26e>", &function_cf4089b98b8de89a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x27c>", "<dev string:x28c>", &function_419867a668c40d61);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29c>", "<dev string:x2bf>", &function_c4f9bbd2052d6376);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d7>", "<dev string:x2fa>", &function_a0442e941059db85);
  devgui::function_77df7fe7dd273e10();
}

function function_b9bb1c745c45e024() {
  level.var_e8e66dbdca492906 = 1;

  if(isDefined(level.var_fd94a3cfab1edb0)) {
    function_e6faa5d7cff4d9b5();
  }

  if(isDefined(level.var_a3eb428773fa9129)) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 thread function_f1f31c26130bea5b();
    return;
  }

  foreach(var_71e3a46af0b727fa in level.var_f30ca8dcd3d76b94) {
    if(var_71e3a46af0b727fa.var_2ebc8f03f901e060 <= level.var_6781718da4f78d1c.roundnumber && var_71e3a46af0b727fa.var_2e99a503f8dbc90a >= level.var_6781718da4f78d1c.roundnumber && !arraycontains(level.var_37426877e454a9c8, var_71e3a46af0b727fa)) {
      if(isDefined(var_71e3a46af0b727fa.var_b49e438b01021ce8)) {
        if([[var_71e3a46af0b727fa.var_b49e438b01021ce8]]() == 1) {
          level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
        }

        continue;
      }

      level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
    }
  }

  function_8c7dd04aa844bd67();

  if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
    level.var_a3eb428773fa9129.var_8fe329a6d815cd29 thread function_f1f31c26130bea5b();
  }
}

function function_9cda0687f73eaa06(params) {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_a3eb428773fa9129)) {
    function_8c7dd04aa844bd67();
  }

  foreach(challenge in level.var_f30ca8dcd3d76b94) {
    if(challenge.var_c2afe1a671205584 == params[0]) {
      level.var_8cff5e93e7f5e8 = challenge;

      if(isDefined(level.var_a3eb428773fa9129.var_8fe329a6d815cd29)) {
        level.var_a3eb428773fa9129.var_8fe329a6d815cd29 thread function_f1f31c26130bea5b();
      }

      break;
    }
  }
}

function function_c1b247239056f4c1() {
  level.var_e8e66dbdca492906 = 1;
  level.var_8cff5e93e7f5e8 = undefined;

  if(isDefined(level.var_a3eb428773fa9129)) {
    level.var_a3eb428773fa9129 function_3d9183b4c60042fd(0);
  }

  level.var_a3eb428773fa9129 = undefined;

  foreach(var_71e3a46af0b727fa in level.var_f30ca8dcd3d76b94) {
    if(var_71e3a46af0b727fa.var_2ebc8f03f901e060 <= level.var_6781718da4f78d1c.roundnumber && var_71e3a46af0b727fa.var_2e99a503f8dbc90a >= level.var_6781718da4f78d1c.roundnumber && !arraycontains(level.var_37426877e454a9c8, var_71e3a46af0b727fa)) {
      if(isDefined(var_71e3a46af0b727fa.var_b49e438b01021ce8)) {
        if([[var_71e3a46af0b727fa.var_b49e438b01021ce8]]() == 1) {
          level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
        }

        continue;
      }

      level.var_37426877e454a9c8 = arraycombineunique(level.var_37426877e454a9c8, [var_71e3a46af0b727fa]);
    }
  }

  function_8c7dd04aa844bd67();
}

function function_4cab8cfb76b74685(params) {
  level.var_e8e66dbdca492906 = 1;
  level.var_8cff5e93e7f5e8 = undefined;

  if(isDefined(level.var_a3eb428773fa9129)) {
    level.var_a3eb428773fa9129 function_3d9183b4c60042fd(0);
  }

  level.var_a3eb428773fa9129 = undefined;

  foreach(location in level.var_3ee17ac0fad9fb3e) {
    if(location.targetname == params[0]) {
      level.var_a3eb428773fa9129 = location;
      level.var_a3eb428773fa9129.var_fc33c079280ed93a = 1;
      break;
    }
  }

  foreach(challenge in level.var_f30ca8dcd3d76b94) {
    if((challenge.var_3b277b9cda8ea4ad == "<dev string:x312>" || level.var_a3eb428773fa9129.targetname === challenge.var_3b277b9cda8ea4ad) && !challenge.var_5286a216ce441593 && !challenge.var_1bbfedd55ef1a7ae) {
      level.var_8cff5e93e7f5e8 = challenge;
    }
  }

  level.var_a3eb428773fa9129 function_883cf911add94266(0);
}

function function_dc5d14cb1cb20155() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  function_e6faa5d7cff4d9b5();
}

function function_7894e70c01bad1be() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  level.var_cde3c65b9c3b5dfb = 0;
  function_e9e1e5f03716ae0f();
  function_e6faa5d7cff4d9b5();
}

function function_4653b6f0a11ec536() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  var_43b1fd4a404ad785 = s_bundle.var_f3fea6b3e058e8c0;
  var_9865f74b78af90d3 = s_bundle.intermediatepercentage;
  level.var_cde3c65b9c3b5dfb = int((var_43b1fd4a404ad785 + var_9865f74b78af90d3) / 2 * level.var_9db69a5996e3cc92 / 100);
  function_e9e1e5f03716ae0f();
  function_e6faa5d7cff4d9b5();
}

function function_53803b5023bb6ec7() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  var_43b1fd4a404ad785 = s_bundle.intermediatepercentage;
  var_9865f74b78af90d3 = s_bundle.masterypercentage;
  level.var_cde3c65b9c3b5dfb = int((var_43b1fd4a404ad785 + var_9865f74b78af90d3) / 2 * level.var_9db69a5996e3cc92 / 100);
  function_e9e1e5f03716ae0f();
  function_e6faa5d7cff4d9b5();
}

function function_7e0a6d001846e214() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  level.var_cde3c65b9c3b5dfb = level.var_9db69a5996e3cc92;
  function_e9e1e5f03716ae0f();
  function_e6faa5d7cff4d9b5();
}

function function_d93ded9d7272f83f() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  level.var_cde3c65b9c3b5dfb = 0;
  function_e9e1e5f03716ae0f();
}

function function_68e21db6281edddb() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  var_43b1fd4a404ad785 = s_bundle.var_f3fea6b3e058e8c0;
  var_9865f74b78af90d3 = s_bundle.intermediatepercentage;
  level.var_cde3c65b9c3b5dfb = int((var_43b1fd4a404ad785 + var_9865f74b78af90d3) / 2 * level.var_9db69a5996e3cc92 / 100);
  function_e9e1e5f03716ae0f();
}

function function_cf4089b98b8de89a() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  var_43b1fd4a404ad785 = s_bundle.intermediatepercentage;
  var_9865f74b78af90d3 = s_bundle.masterypercentage;
  level.var_cde3c65b9c3b5dfb = int((var_43b1fd4a404ad785 + var_9865f74b78af90d3) / 2 * level.var_9db69a5996e3cc92 / 100);
  function_e9e1e5f03716ae0f();
}

function function_419867a668c40d61() {
  level.var_e8e66dbdca492906 = 1;

  if(!isDefined(level.var_fd94a3cfab1edb0)) {
    return;
  }

  level.var_cde3c65b9c3b5dfb = level.var_9db69a5996e3cc92;
  function_e9e1e5f03716ae0f();
}

function function_c4f9bbd2052d6376() {
  level endon(#"game_ended");
  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  level.var_2c54a007c62cf905 = [];
  level.var_aacc1b1f10d158ea = [];

  foreach(s_location in level.var_3ee17ac0fad9fb3e) {
    model = undefined;

    if(isDefined(level.gametypebundle.var_491e3a85ef39e784)) {
      model = content_manager::spawn_script_model(s_location, level.gametypebundle.var_491e3a85ef39e784, 1, 1);
    } else if(isDefined(s_bundle.model)) {
      model = content_manager::spawn_script_model(s_location, s_bundle.model, 1, 1);
    }

    model show();
    model utility::function_7c10ea82c1e305b8("<dev string:x313>", "<dev string:x316>");
    model utility::function_7c10ea82c1e305b8("<dev string:x31d>", "<dev string:x32b>");
    model utility::function_7c10ea82c1e305b8("<dev string:x334>", "<dev string:x33a>");
    model utility::function_7c10ea82c1e305b8("<dev string:x343>", "<dev string:x33a>");
    model utility::function_7c10ea82c1e305b8("<dev string:x348>", "<dev string:x34e>");
    model utility::function_7c10ea82c1e305b8("<dev string:x353>", "<dev string:x34e>");
    model utility::function_7c10ea82c1e305b8("<dev string:x31d>", "<dev string:x35d>");
    model utility::function_7c10ea82c1e305b8("<dev string:x362>", "<dev string:x34e>");
    model utility::function_7c10ea82c1e305b8("<dev string:x376>", "<dev string:x34e>");
    model utility::function_7c10ea82c1e305b8("<dev string:x37e>", "<dev string:x35d>");
    model function_5c255c52a547a609();
    level.var_2c54a007c62cf905[level.var_2c54a007c62cf905.size] = model;
    var_fab2d9ee9393e74f = getentitylessscriptablearray(s_location.script_location, #targetname);

    if(var_fab2d9ee9393e74f.size > 0) {
      if(isDefined(s_location.script_location)) {
        var_a04c02399fd92dea = s_location.script_location;
        var_f80a3be079763e = s_location.script_location;
        var_7da154a39a3c9f51 = getEntArray(var_a04c02399fd92dea, #targetname);
        s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
        objicon = "<dev string:x387>";

        if(isDefined(s_bundle.objectiveicon)) {
          objicon = s_bundle.invisicon;
        }

        var_de92d0855b0b9242 = undefined;
        var_282aa741bc6ff67d = utility::getStructArray("<dev string:x39d>", "<dev string:x3ab>");

        foreach(waypoint in var_282aa741bc6ff67d) {
          if(waypoint.targetname == s_location.targetname) {
            var_de92d0855b0b9242 = waypoint;
          }
        }

        if(!isDefined(var_de92d0855b0b9242)) {
          return;
        }

        s_location.icon = utility::spawn_model("<dev string:x3bd>", var_de92d0855b0b9242.origin, (0, 0, 0));
        s_location.icon.objid = objidpoolmanager::requestobjectiveid();

        if(isDefined(s_location.icon.objid)) {
          if(s_location.icon.objid != -1) {
            objidpoolmanager::objective_add_objective(s_location.icon.objid, "<dev string:x3c8>", s_location.icon.origin, objicon, "<dev string:x3d0>");
            objidpoolmanager::function_de3fb937d4f45f38(s_location.icon.objid, 350, 170);
            objective_setbackground(s_location.icon.objid, 1);
            objidpoolmanager::objective_showdistance(s_location.icon.objid, 0);
          }
        }

        foreach(trigger in var_7da154a39a3c9f51) {
          objective_setownerteam(s_location.icon.objid, level.players[0].team);
          objective_setprogressteam(s_location.icon.objid, level.players[0].team);
          function_ca1cc2938b2b4271(s_location.icon.objid, var_7da154a39a3c9f51[0]);
        }

        var_fab2d9ee9393e74f = getentitylessscriptablearray(var_f80a3be079763e, #targetname);

        foreach(Border in var_fab2d9ee9393e74f) {
          Border utility::function_7c10ea82c1e305b8("<dev string:x3db>", "<dev string:x3e5>");
        }
      }
    }
  }
}

function function_a0442e941059db85() {
  level endon(#"game_ended");

  if(isDefined(level.var_2c54a007c62cf905)) {
    foreach(var_2ffcc6d8a3e3ea91 in level.var_2c54a007c62cf905) {
      var_2ffcc6d8a3e3ea91 delete();
    }
  }

  foreach(s_location in level.var_3ee17ac0fad9fb3e) {
    var_fab2d9ee9393e74f = getentitylessscriptablearray(s_location.script_location, #targetname);

    if(var_fab2d9ee9393e74f.size > 0) {
      var_7da154a39a3c9f51 = getEntArray(s_location.script_location, #targetname);
      function_4a4ba4bbd58135e9(var_7da154a39a3c9f51);

      if(isDefined(s_location.icon)) {
        if(isDefined(s_location.icon.objid)) {
          function_ca30be9f04600a82(s_location.icon.objid);
          objidpoolmanager::update_objective_state(s_location.icon.objid, "<dev string:x3ea>");
          objidpoolmanager::returnobjectiveid(s_location.icon.objid);
        }

        s_location.icon delete();
      }

      foreach(Border in var_fab2d9ee9393e74f) {
        Border utility::function_7c10ea82c1e305b8("<dev string:x3db>", "<dev string:x3ef>");
      }
    }
  }
}

function function_b6bbb9467dc688bc(params) {
  level.var_6cd59946b7475e48 = 1;
}