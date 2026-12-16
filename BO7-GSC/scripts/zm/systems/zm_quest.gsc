/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\zm_quest.gsc
*******************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\vote_system_shared.gsc;
#using script_16ea1b94f0f381b3;
#using script_2693dc72a65ba196;
#using scripts\mp\interaction.gsc;
#using script_2ed4478111b4ea41;
#using script_3845c36a88cfa78b;
#using script_41192eca2fff2db6;
#using script_5042b079d760caf3;
#using script_596296b8381b144c;
#using script_6f9701cc1b74444b;
#using script_735da1d84fa56eae;
#using script_7edf952f8921aa6b;
#using script_9880b9dc28bc25e;
#using script_a12e958c96b6c57;
#using script_ee205068c2d1e4d;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\powerups;
#using scripts\common\scriptable_group;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon;
#using scripts\zm\systems\agent_manager;
#using scripts\zm\systems\zm_cleanup_mgr;
#using scripts\zm\systems\zm_exfil;
#using scripts\zm\systems\zm_fasttravel;
#using scripts\zm\systems\zm_interaction;
#using scripts\zm\systems\zm_round_logic;
#using scripts\zm\systems\zm_round_spawning;
#using scripts\zm\systems\zm_save;
#using scripts\zm\systems\zone_manager;
#using scripts\zm\zm_utility;

#namespace zm_quest;

function private autoexec __init__system__() {
  system::register(#"zm_quest", undefined, &init, undefined);
}

function init() {
  if(utility::flag("zm_quest_initialized")) {
    return;
  }

  level.var_d5276f667352396b = [];
  level.var_34ac8db8c426f042 = [];
  level.var_7cdd031e33789da7 = [];
  level.var_fc0bd7abe0e47b86 = [];
  level.var_fa5888e13888b19e = namespace_e12fcbb77696544e::function_d0b5beb373cec66();
  level.var_bf3c2011b07eba63 = spawnStruct();
  level.var_bf3c2011b07eba63.players = [];
  level.var_bf3c2011b07eba63.global = spawnStruct();
  level.var_bf3c2011b07eba63.global.list = [];
  level.var_bf3c2011b07eba63.global.root = undefined;
  level.var_7dc4bd9a391322b0 = [];
  level.var_7dc4bd9a391322b0[#"mainquest"] = 1;
  level.var_7dc4bd9a391322b0[#"sidequest"] = 2;
  level.var_7dc4bd9a391322b0[#"endgameevent"] = 3;
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c6e643be7fa46df1", &function_11b75e2232ce3d4);
  level.var_34ac8db8c426f042[#"none"] = [];
  level.var_34ac8db8c426f042[#"mainquest"] = [];
  level.var_34ac8db8c426f042[#"papquest"] = [];
  level.var_34ac8db8c426f042[#"wwquest"] = [];
  level.var_34ac8db8c426f042[#"sidequest"] = [];
  level.var_34ac8db8c426f042[#"hash_fa567a4dacab055c"] = [];
  var_3690576efac2997c = [];
  var_f7a05bce6abda33e = level.gametypebundle.var_b09c117eeaa192d4;

  if(var_f7a05bce6abda33e && var_f7a05bce6abda33e != % "") {
    var_b0faeb99b625bb62 = getscriptbundle(var_f7a05bce6abda33e);

    if(var_b0faeb99b625bb62.questitems) {
      var_3690576efac2997c = function_38769acd9eaa5d37(var_3690576efac2997c, var_b0faeb99b625bb62.questitems);
    }
  }

  var_cd16a2e74383ea61 = getactivemapinfobundle();
  var_3bce12372a2ec65e = var_cd16a2e74383ea61.var_b09c117eeaa192d4;

  if(isDefined(var_3bce12372a2ec65e) && var_3bce12372a2ec65e != % "") {
    var_b819821dcc9ee902 = getscriptbundle(var_3bce12372a2ec65e);

    if(isDefined(var_b819821dcc9ee902.questitems)) {
      var_3690576efac2997c = function_38769acd9eaa5d37(var_3690576efac2997c, var_b819821dcc9ee902.questitems);
    }
  }

  function_509752a4eed3d65b();

  foreach(var_a9ab97f21c8b6fd4 in var_3690576efac2997c) {
    if(!isDefined(var_a9ab97f21c8b6fd4.questitem)) {
      continue;
    }

    var_81a88c868799b089 = getscriptbundle(var_a9ab97f21c8b6fd4.questitem);

    if(!(isDefined(var_81a88c868799b089.ref) && isDefined(var_81a88c868799b089.steps)) || isDefined(level.var_d5276f667352396b[var_81a88c868799b089.ref])) {
      continue;
    }

    quest = {};
    quest.bundle = var_a9ab97f21c8b6fd4.questitem;
    quest.ref = var_81a88c868799b089.ref;
    quest.type = var_81a88c868799b089.type;
    quest.global_index = level.var_d5276f667352396b.size;
    quest.var_b778eacd31f02ff = istrue(var_81a88c868799b089.dontsave);
    quest.started = 0;
    quest.completed = 0;
    quest utility::ent_flag_clear("zm_quest_completed");
    quest.QUIT = 0;
    quest.var_7be076c9078045aa = -1;
    quest.steps = [];
    quest.save_kvps = [];
    quest.var_3340892d836ba5a2 = istrue(var_81a88c868799b089.var_3e6b81b66c484d67);
    quest.var_b41d9fcf8a505145 = 1;

    if(isDefined(var_81a88c868799b089.uipriority)) {
      quest.var_b41d9fcf8a505145 = level.var_7dc4bd9a391322b0[var_81a88c868799b089.uipriority];
    }

    quest.var_94c5b7d04e0c2501 = istrue(var_81a88c868799b089.hideui);
    quest.var_f932d7ebb6cec30e = 0;

    if(var_81a88c868799b089.var_3d24445f6d644a43 && isDefined(level.var_1e1564f4cf6aa674)) {
      quest.var_94c5b7d04e0c2501 = !quest.var_94c5b7d04e0c2501;
    }

    quest.var_6f7921a1289e081d = istrue(var_81a88c868799b089.var_f4ec16d7f40a032d);

    if(var_81a88c868799b089.var_f932d7ebb6cec30e && game_utility::function_d68874417f3eea5c()) {
      quest.var_f932d7ebb6cec30e = 1;
      level.var_a74764204d9643c = 1;
      quest.var_6f7921a1289e081d = 1;
    }

    level.var_d5276f667352396b[var_81a88c868799b089.ref] = quest;
    level.var_7cdd031e33789da7[var_81a88c868799b089.ref] = [];
    level.var_34ac8db8c426f042[quest.type][level.var_34ac8db8c426f042[quest.type].size] = quest;
    step_index = 0;
    i = 0;

    while(i < var_81a88c868799b089.steps.size) {
      var_f79c3bcaa117c3aa = var_81a88c868799b089.steps[i];

      if(isDefined(var_f79c3bcaa117c3aa)) {
        function_7083071d62d4bcc(var_f79c3bcaa117c3aa, quest, step_index, undefined);
        step_index += 1;
      }

      i += 1;
    }

    function_6b4dc9f1f5413551(quest);
  }

  function_3c363613c60958f5("zm_vote_active");
  function_c96bc1e38a98d40b();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add("on_round_end", &on_round_end);
  level callback::add(#"zm_mq_quest_complete", &function_77f2932995dea67);

  if(!getdvarint(@ "hash_ccef2121830537e5", 0)) {
    level callback::add("zm_exfil_started", &function_bec4471aa87cccfa);
  }

  ui::lui_registercallback("quest_ui_splash_ready", &function_697c7591d2f4da93);
  ui::lui_registercallback("quest_ui_tracker_showing", &function_29eaf2494ccb0cb6);
  setdvarifuninitialized(@ "hash_ec5ffe1a34b9c8a3", 1);
  setdvarifuninitialized(@ "hash_fb36c54defe6a3e0", 0);
  setdvarifuninitialized(@ "hash_24ce4359896128f", 1);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_99f702f8a47fa187", &function_c3c490f409120802);
  utility::registersharedfunc(#"zombie", #"hash_7a41dc50abbdc8bf", &function_eb3a5a6c3f4f3ba6);
  utility::registersharedfunc(#"zombie", #"hash_b02bf237a5e905cd", &function_b94186b3fb991490);
  utility::registersharedfunc(#"zombie", #"hash_cddf053c89de9cd1", &function_e4eb2d1c1bd8fc4e);
  level.var_ac69b2dd43dca6f8 = ZMQuestContinuePlayingScreen::register();

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x33>", "<dev string:x65>", &function_e5cb97271688832a);
  devgui::function_cd4e263c1f3018ae("<dev string:x7f>", "<dev string:xaa>", &function_e5cb97271688832a);
  devgui::function_cd4e263c1f3018ae("<dev string:xc4>", "<dev string:xe6>", &function_857c8ef819af350f);
  devgui::function_cd4e263c1f3018ae("<dev string:xff>", "<dev string:x121>", &function_857c8ef819af350f);
  devgui::function_77df7fe7dd273e10();

  utility::flag_set("zm_quest_initialized");
}

function function_38769acd9eaa5d37(...) {
  array = [];

  foreach(temparray in vararg) {
    foreach(item in temparray) {
      array[array.size] = item;
    }
  }

  return array;
}

function private function_857c8ef819af350f(params) {
  self notify("4f8d42f57c5ad1c2");
  self endon("4f8d42f57c5ad1c2");
  utility::flag_wait("<dev string:x13a>");
  teleport_pos = function_9fb47da273dae94a();
  setDvar(@ "hash_24ce4359896128f", int(params[0]));
  iprintlnbold("<dev string:x14c>" + params[0]);
  wait 3;
  var_f8e901bebcdb4c05 = function_3477750f338de598(teleport_pos, &"zm_t10_quartz/mission_complete_exfil", undefined, 0);
}

function private function_9fb47da273dae94a() {
  teleport_pos = utility::getStruct("<dev string:x193>", "<dev string:x1a6>");

  if(!isDefined(teleport_pos)) {
    teleport_pos = utility::getStruct("<dev string:x1b1>", "<dev string:x1a6>");
  }

  if(!isDefined(teleport_pos)) {
    s_destination = utility::getStruct("<dev string:x1cf>", "<dev string:x1e8>");
  }

  if(!isDefined(teleport_pos)) {
    teleport_pos = {
      #angles: level.players[0].angles, #origin: level.players[0].origin
    };
  }

  return teleport_pos;
}

function private function_e5cb97271688832a(params) {
  self notify("272bd6ec31a03893");
  self endon("272bd6ec31a03893");
  utility::flag_wait("<dev string:x13a>");
  teleport_pos = utility::getStruct("<dev string:x193>", "<dev string:x1a6>");

  if(!isDefined(teleport_pos)) {
    teleport_pos = {
      #angles: level.players[0].angles, #origin: level.players[0].origin
    };
  }

  var_f8e901bebcdb4c05 = function_5df636f8e334ab81(teleport_pos, int(params[0]));
}

function on_round_end(params) {
  level notify(#"on_round_end");

  if(!isDefined(level.var_e7a6c6acb4a24e2c)) {
    level.var_e7a6c6acb4a24e2c = 1;
  }

  level.var_e7a6c6acb4a24e2c++;
}

function private function_77f2932995dea67(params) {
  var_564cfef7db6777e7 = level.var_34ac8db8c426f042[#"mainquest"];

  foreach(quest in var_564cfef7db6777e7) {
    quest.var_66751ff7ae3ea95f = 1;
  }

  if(zm_save::function_7f95062d1bfe23b5()) {
    zm_save::function_e6b32a2e8af96e38(0);

    if(zm_save::function_18a588678157c46b()) {
      zm_save::function_93735ceb4a181e08(1);
    }
  }
}

function function_bec4471aa87cccfa(params) {
  function_e66ab24194b8627e(1);
}

function function_7f2616a7e45d747d() {
  if(!isDefined(level.var_e7a6c6acb4a24e2c)) {
    level.var_e7a6c6acb4a24e2c = 1;
  }

  return level.var_e7a6c6acb4a24e2c;
}

function private on_player_connect(params) {
  function_8fa317fbecf5f68d();
  function_abfda2143c855ed2();
  function_657a68e28c29794e();
}

function private on_player_disconnect(params) {
  function_98a53764946505c7();
}

function private function_7083071d62d4bcc(var_f79c3bcaa117c3aa, quest, step_index, var_d502348c16c8d691) {
  if(!isDefined(var_f79c3bcaa117c3aa.ref) || isDefined(level.var_7cdd031e33789da7[quest.ref][var_f79c3bcaa117c3aa.ref])) {
    return;
  }

  var_f1fda4194b5323db = {};
  var_f1fda4194b5323db.ref = var_f79c3bcaa117c3aa.ref;
  var_f1fda4194b5323db.quest = quest;
  var_f1fda4194b5323db.index = step_index;
  var_f1fda4194b5323db.var_d502348c16c8d691 = var_d502348c16c8d691;
  var_f1fda4194b5323db.global_index = level.var_fc0bd7abe0e47b86.size;
  var_f1fda4194b5323db.steps = [];
  var_f1fda4194b5323db.var_54132625f1a1346f = [];
  var_f1fda4194b5323db.started = 0;
  var_f1fda4194b5323db.completed = 0;
  var_f1fda4194b5323db.b_skipped = 0;
  var_f1fda4194b5323db.var_97787b06ac7d7c0f = 0;
  var_f1fda4194b5323db.var_340e733ebf2ff06d = 0;
  var_f1fda4194b5323db.current_progress = 0;
  var_f1fda4194b5323db.var_cf684f09b6c37c3a = var_f79c3bcaa117c3aa.var_be6e69352563f113;
  var_f1fda4194b5323db.var_b6d1b3258acf8fda = var_f79c3bcaa117c3aa.var_c3f8bf26aa5d3b72;
  var_f1fda4194b5323db.var_e2b145e9336b99d1 = !var_f79c3bcaa117c3aa.var_945d99e85bd0021;
  var_f1fda4194b5323db.var_94c5b7d04e0c2501 = var_f79c3bcaa117c3aa.noui;
  var_f1fda4194b5323db.var_9f1a5c448531eb7a = var_f79c3bcaa117c3aa.var_f1015dd5c62ab822;
  var_f1fda4194b5323db.var_6f7921a1289e081d = var_f79c3bcaa117c3aa.var_f4ec16d7f40a032d;
  var_f1fda4194b5323db.var_c51acbb2ef22425b = istrue(var_f79c3bcaa117c3aa.var_f89c3b3743d9e1d7);
  var_f1fda4194b5323db.var_b41d9fcf8a505145 = quest.var_b41d9fcf8a505145;

  if(var_f79c3bcaa117c3aa.var_194b092f5ea914ae) {
    i = 0;

    while(i < var_f79c3bcaa117c3aa.var_194b092f5ea914ae.size) {
      data = var_f79c3bcaa117c3aa.var_194b092f5ea914ae[i];

      if(data) {
        if(data.starttimelimit) {
          var_f1fda4194b5323db.var_b6d1b3258acf8fda = data.starttimelimit;
        }

        if(data.maxprogress) {
          var_f1fda4194b5323db.var_cf684f09b6c37c3a = data.maxprogress;
        }
      }

      i += 1;
    }
  }

  if(isDefined(var_d502348c16c8d691)) {
    var_d502348c16c8d691.steps[var_d502348c16c8d691.steps.size] = var_f1fda4194b5323db;
  } else {
    quest.steps[quest.steps.size] = var_f1fda4194b5323db;
  }

  level.var_7cdd031e33789da7[quest.ref][var_f79c3bcaa117c3aa.ref] = var_f1fda4194b5323db;
  level.var_fc0bd7abe0e47b86[level.var_fc0bd7abe0e47b86.size] = {
    #var_fe0e62bba060478e: var_f79c3bcaa117c3aa.ref, #quest_ref: quest.ref
  };

  if(isDefined(var_f79c3bcaa117c3aa.steps)) {
    var_fa6e31113aeb370 = 0;
    i = 0;

    while(i < var_f79c3bcaa117c3aa.steps.size) {
      var_12702fab4a8f126d = var_f79c3bcaa117c3aa.steps[i];

      if(isDefined(var_12702fab4a8f126d)) {
        function_7083071d62d4bcc(var_12702fab4a8f126d, quest, var_fa6e31113aeb370, var_f1fda4194b5323db);
        var_fa6e31113aeb370 += 1;
      }

      i += 1;
    }
  }

  if(!var_f1fda4194b5323db.var_e2b145e9336b99d1 && isDefined(var_f79c3bcaa117c3aa.var_a933ad0b636e6afc)) {
    var_f1fda4194b5323db.var_f6aae42e1435f461 = var_f79c3bcaa117c3aa.var_a933ad0b636e6afc;
    return;
  }

  var_f1fda4194b5323db.var_f6aae42e1435f461 = var_f1fda4194b5323db.steps.size;
}

function get_quest(quest_ref) {
  assert(isxhash(quest_ref));
  assert(utility::flag("<dev string:x1fa>"), "<dev string:x20f>");
  quest = level.var_d5276f667352396b[quest_ref];

  if(!isDefined(quest)) {
    assertmsg("<dev string:x23b>" + getxhashsourcename(quest_ref) + "<dev string:x256>");
    return;
  }

  return quest;
}

function function_4616ff5bc47ea2f7(quest_ref) {
  assert(isxhash(quest_ref));
  assert(utility::flag("<dev string:x1fa>"), "<dev string:x20f>");
  return level.var_d5276f667352396b[quest_ref];
}

function function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e) {
  assert(isxhash(quest_ref) && isxhash(var_fe0e62bba060478e));
  assert(utility::flag("<dev string:x1fa>"), "<dev string:x20f>");
  var_83f38ba0a7d76a78 = level.var_7cdd031e33789da7[quest_ref];

  if(!isDefined(var_83f38ba0a7d76a78)) {
    assertmsg("<dev string:x23b>" + getxhashsourcename(quest_ref) + "<dev string:x256>");
    return;
  }

  var_f1fda4194b5323db = var_83f38ba0a7d76a78[var_fe0e62bba060478e];

  if(!isDefined(var_f1fda4194b5323db)) {
    assertmsg("<dev string:x259>" + getxhashsourcename(var_fe0e62bba060478e) + "<dev string:x273>" + getxhashsourcename(quest_ref) + "<dev string:x256>");
    return;
  }

  return var_f1fda4194b5323db;
}

function function_3e44f14f3d7f446(quest_ref, var_fe0e62bba060478e) {
  assert(isxhash(quest_ref) && isxhash(var_fe0e62bba060478e));
  assert(utility::flag("<dev string:x1fa>"), "<dev string:x20f>");
  var_83f38ba0a7d76a78 = level.var_7cdd031e33789da7[quest_ref];

  if(isDefined(var_83f38ba0a7d76a78)) {
    return var_83f38ba0a7d76a78[var_fe0e62bba060478e];
  }
}

function register_quest_step(quest_ref, var_fe0e62bba060478e, setup_func, cleanup_func) {
  assert(!isDefined(setup_func) || isfunction(setup_func));
  assert(!isDefined(cleanup_func) || isfunction(cleanup_func));
  var_f1fda4194b5323db = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_f1fda4194b5323db)) {
    var_f1fda4194b5323db.setup_func = setup_func;
    var_f1fda4194b5323db.cleanup_func = cleanup_func;
  }
}

function function_3c363613c60958f5(flag) {
  if(!isDefined(level.var_dada1106e11830fd)) {
    level.var_dada1106e11830fd = [];
  }

  if(isDefined(flag) && !arraycontains(level.var_dada1106e11830fd, flag)) {
    level.var_dada1106e11830fd[level.var_dada1106e11830fd.size] = flag;
  }
}

function function_7fb356c0028d0a64(flag) {
  if(!isDefined(level.var_dada1106e11830fd)) {
    level.var_dada1106e11830fd = [];
  }

  if(isDefined(flag) && arraycontains(level.var_dada1106e11830fd, flag)) {
    level.var_dada1106e11830fd = arrayremove(level.var_dada1106e11830fd, flag);
  }
}

function function_f98968f17772726c(var_5465e4887fca9c32, var_8d948fdf6e1f5b10) {
  if(!isDefined(level.var_dada1106e11830fd)) {
    level.var_dada1106e11830fd = [];
  }

  foreach(flag in level.var_dada1106e11830fd) {
    if(var_5465e4887fca9c32 && flag == "special_round_is_ongoing") {
      continue;
    }

    if(isDefined(var_8d948fdf6e1f5b10) && arraycontains(var_8d948fdf6e1f5b10, flag)) {
      continue;
    }

    if(utility::flag(flag)) {
      return false;
    }
  }

  return true;
}

function start_quest(quest_ref) {
  level endon(#"game_ended");
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  if(quest.started || quest.completed) {
    return;
  }

  quest endon(#"hash_c6f4512e4361dc58");

  var_8abd4b17a47441a9 = getDvar(@ "hash_b4691729c7a7a35b", "<dev string:x285>");

  if(var_8abd4b17a47441a9 != "<dev string:x285>") {
    thread zm_utility::open_sesame();
    function_9c25cc085d998528(quest_ref, getxhash(var_8abd4b17a47441a9));
    return;
  }

  quest.started = 1;
  quest.var_7be076c9078045aa = 0;

  while(quest.var_7be076c9078045aa < quest.steps.size) {
    function_50af5653142f727e(quest, quest.steps[quest.var_7be076c9078045aa]);
    quest.var_7be076c9078045aa += 1;
  }

  quest.completed = 1;
  quest notify(#"zm_quest_completed");
  quest utility::ent_flag_set("zm_quest_completed");
  var_8ca90518109bc9aa = quest.steps[quest.steps.size - 1];

  if(!function_69122a4776ff975e(quest.ref, var_8ca90518109bc9aa.ref)) {
    function_fba942a1cfd85f5d(1, 1, quest.ref, var_8ca90518109bc9aa.ref);
    function_fb3af5600f6a9441(4, 1, quest.ref, var_8ca90518109bc9aa.ref);
    waitframe();
    function_fba942a1cfd85f5d(0, 1, quest.ref, var_8ca90518109bc9aa.ref);
  }
}

function function_9c25cc085d998528(quest_ref, var_fe0e62bba060478e, var_6f9c34da1d5fd835 = [], var_e4988207ae5366a6 = 0, var_3d3007c934f2a34) {
  var_2b724bddd84e15f5 = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

  if(!isDefined(var_2b724bddd84e15f5)) {
    return;
  }

  if(isDefined(var_2b724bddd84e15f5.var_d502348c16c8d691) && !var_2b724bddd84e15f5.var_d502348c16c8d691.var_e2b145e9336b99d1) {
    assertmsg("<dev string:x286>" + getxhashsourcename(quest_ref) + "<dev string:x2b1>" + getxhashsourcename(var_fe0e62bba060478e) + "<dev string:x2c1>" + getxhashsourcename(var_2b724bddd84e15f5.var_d502348c16c8d691.ref) + "<dev string:x2ee>");
    return;
  }

  quest = var_2b724bddd84e15f5.quest;

  if(quest.started) {
    assertmsg("<dev string:x373>" + getxhashsourcename(quest_ref) + "<dev string:x256>");
    return;
  }

  for(var_56596c3b6373faad = var_2b724bddd84e15f5; isDefined(var_56596c3b6373faad.var_d502348c16c8d691); var_56596c3b6373faad = var_56596c3b6373faad.var_d502348c16c8d691) {
    i = 0;

    while(i < var_56596c3b6373faad.index) {
      function_e65609834444650c(var_56596c3b6373faad.var_d502348c16c8d691.steps[i], var_e4988207ae5366a6);
      i += 1;
    }
  }

  i = 0;

  while(i < var_56596c3b6373faad.index) {
    function_e65609834444650c(quest.steps[i], var_e4988207ae5366a6);
    i += 1;
  }

  if(var_6f9c34da1d5fd835.size > 0 && !var_2b724bddd84e15f5.var_e2b145e9336b99d1 && var_2b724bddd84e15f5.steps.size > 0) {
    foreach(var_aa179ca9572e8a43 in var_2b724bddd84e15f5.steps) {
      if(arraycontains(var_6f9c34da1d5fd835, var_aa179ca9572e8a43.ref)) {
        function_e65609834444650c(var_aa179ca9572e8a43, var_e4988207ae5366a6);
      }
    }
  }

  start_quest(quest_ref);
}

function quit_quest(quest_ref) {
  quest = get_quest(quest_ref);

  if(!isDefined(quest) || !quest.started || quest.completed || quest.QUIT) {
    return;
  }

  quest notify(#"hash_7466bf971b3e8c15");
  var_7be076c9078045aa = quest.steps[quest.var_7be076c9078045aa];

  if(!function_69122a4776ff975e(quest_ref, var_7be076c9078045aa.ref)) {
    function_fba942a1cfd85f5d(1, 1, quest_ref, var_7be076c9078045aa.ref);
    function_fb3af5600f6a9441(3, 1, quest_ref, var_7be076c9078045aa.ref);
    waitframe();
    function_fba942a1cfd85f5d(0, 1, quest.ref, var_7be076c9078045aa.ref);
  }
}

function restart_quest(quest_ref, var_4f47e65cca7b41b5) {
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  if(quest.started) {
    quest notify(#"hash_c6f4512e4361dc58");
    waitframe();
    function_1c72ee348d774910(quest, var_4f47e65cca7b41b5);
  }

  thread start_quest(quest_ref);
}

function function_80abdea0cd4c89a7(quest_ref, var_fe0e62bba060478e, var_6f9c34da1d5fd835) {
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  if(quest.started) {
    quest notify(#"hash_c6f4512e4361dc58");
    waitframe();
    function_1c72ee348d774910(quest);
  }

  thread function_9c25cc085d998528(quest_ref, var_fe0e62bba060478e, var_6f9c34da1d5fd835, undefined, 1);
}

function function_4eefe6de31f5ddab(quest_ref, key, value) {
  assert(isxhash(key) && isint(value));
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  if(!isDefined(quest.save_kvps[key]) && quest.save_kvps.size == 16) {
    assertmsg("<dev string:x3ae>" + quest_ref);
    return;
  }

  quest.save_kvps[key] = value;
}

function function_73720cdf21c3cfd7(quest_ref, key) {
  assert(isxhash(key));
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  if(!isDefined(quest.save_kvps[key])) {
    return;
  }

  return quest.save_kvps[key];
}

function function_e6efb222fcbc8b5c(quest_ref, key, increment = 1) {
  assert(isxhash(key));
  assert(isint(increment));
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  quest.save_kvps[key] = (quest.save_kvps[key] ?? 0) + increment;
}

function function_6265be8d0549e1b1(quest_ref, var_22aefd4c9147674) {
  assert(isxhash(var_22aefd4c9147674));
  quest = get_quest(quest_ref);

  if(!isDefined(quest)) {
    return;
  }

  newarray = [];

  foreach(key, integer in quest.save_kvps) {
    if(var_22aefd4c9147674 == key) {
      continue;
    }

    newarray[key] = integer;
  }

  quest.save_kvps = newarray;
}

function function_99235977fdf12feb(quest_ref) {
  quest = get_quest(quest_ref);
  return quest.completed;
}

function function_81d3aa805b848ed8(quest_ref, var_fe0e62bba060478e) {
  var_f1fda4194b5323db = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);
  return var_f1fda4194b5323db.completed;
}

function function_6c9f82781275fd8a(var_8007a05df27917b9) {
  if(!utility::flag("zm_quest_initialized")) {
    return 0;
  }

  assert(isDefined(level.var_34ac8db8c426f042[var_8007a05df27917b9]), "<dev string:x3ef>");
  completed = 1;

  foreach(quest in level.var_34ac8db8c426f042[var_8007a05df27917b9]) {
    if(!quest.var_b778eacd31f02ff) {
      completed &= quest.completed;
    }
  }

  return completed;
}

function function_d3e416cf1ef9e891(var_8007a05df27917b9) {
  if(!utility::flag("zm_quest_initialized")) {
    return 0;
  }

  assert(isDefined(level.var_34ac8db8c426f042[var_8007a05df27917b9]), "<dev string:x3ef>");
  completed = 0;

  foreach(quest in level.var_34ac8db8c426f042[var_8007a05df27917b9]) {
    completed |= quest.completed;
  }

  return completed;
}

function function_c52ca8306fbde85f() {
  return function_6c9f82781275fd8a(#"mainquest");
}

function function_374f7d357f13d4ed() {
  return function_6c9f82781275fd8a(#"papquest");
}

function function_bb129b51b3f383ae() {
  return function_6c9f82781275fd8a(#"wwquest");
}

function function_65aed91d2528a76e() {
  return level.var_34ac8db8c426f042[#"sidequest"];
}

function function_e65609834444650c(step, var_e4988207ae5366a6, skipped = 1) {
  if(step.completed) {
    return;
  }

  step.b_skipped = istrue(skipped);
  step.var_97787b06ac7d7c0f = istrue(var_e4988207ae5366a6);
  step.completed = 1;
  step notify(#"hash_2c4eefaf7e2b24b6");

  for(i = 0; i < step.steps.size; i++) {
    function_e65609834444650c(step.steps[i], var_e4988207ae5366a6);
  }
}

function function_fce1c478766746db() {
  if(!utility::flag("zm_quest_initialized")) {
    return "";
  }

  foreach(quest in level.var_34ac8db8c426f042[#"hash_fa567a4dacab055c"]) {
    if(quest.completed) {
      return quest.ref;
    }
  }

  return "";
}

function private function_50af5653142f727e(quest, var_7be076c9078045aa) {
  level endon(#"game_ended");
  quest endon(#"hash_c6f4512e4361dc58");
  quest endon(#"hash_7466bf971b3e8c15");
  var_d502348c16c8d691 = var_7be076c9078045aa.var_d502348c16c8d691;

  if(var_d502348c16c8d691.var_e2b145e9336b99d1 && var_7be076c9078045aa.index > 0) {
    var_9b69f851734acea6 = var_d502348c16c8d691.steps[var_7be076c9078045aa.index - 1];

    if(!var_9b69f851734acea6.completed) {
      function_8f14128dc4232902(quest, var_9b69f851734acea6);
    }

    if(quest.completed || quest.QUIT) {
      return;
    }
  }

  var_7be076c9078045aa.started = 1;

  if(quest.type == #"mainquest") {
    level callback::callback(#"hash_5d197f6c9b862419", {
      #step_name: var_7be076c9078045aa.ref, #quest_name: quest.ref
    });
  }

  if(!var_7be076c9078045aa.b_skipped && !function_69122a4776ff975e(quest.ref, var_7be076c9078045aa.ref)) {
    foreach(player in level.players) {
      var_cefc1535758a24b0 = player function_6029a1fbca9c133d();

      if(var_cefc1535758a24b0) {
        var_a961ce164c7f7080 = var_cefc1535758a24b0.quest_ref == quest.ref && var_cefc1535758a24b0.var_fe0e62bba060478e == var_7be076c9078045aa.ref;

        if(!var_a961ce164c7f7080) {
          continue;
        }
      }

      player function_e66ab24194b8627e();
    }

    waitframe();
    function_fba942a1cfd85f5d(1, 1, quest.ref, var_7be076c9078045aa.ref);

    if(isDefined(var_d502348c16c8d691)) {
      function_fb3af5600f6a9441(1, 1, quest.ref, var_7be076c9078045aa.ref);
    } else {
      function_fb3af5600f6a9441(2, 1, quest.ref, var_7be076c9078045aa.ref);
    }

    if(!function_8e570ed3ac04e96(quest.ref, var_7be076c9078045aa.ref)) {
      function_2d6f8f354bd50452(quest, var_7be076c9078045aa);
    }
  }

  childthread function_a2d695360c41f5f7(quest, var_7be076c9078045aa);

  if(!quest.QUIT && !var_7be076c9078045aa.completed && !var_7be076c9078045aa.var_e314f32f9ed4335) {
    function_def6f08b07a6e264(quest, var_7be076c9078045aa);
  }

  if(var_7be076c9078045aa.steps.size > 0) {
    i = 0;

    while(i < var_7be076c9078045aa.steps.size) {
      thread function_50af5653142f727e(quest, var_7be076c9078045aa.steps[i]);
      i += 1;
    }
  } else {
    if(!function_69122a4776ff975e(quest.ref, var_7be076c9078045aa.ref)) {
      function_fba942a1cfd85f5d(0, 1, quest.ref, var_7be076c9078045aa.ref);
    }

    var_7be076c9078045aa.completed = 1;
    var_7be076c9078045aa notify(#"hash_2c4eefaf7e2b24b6");
  }

  if(!quest.QUIT && !var_7be076c9078045aa.completed) {
    function_8f14128dc4232902(quest, var_7be076c9078045aa);
  }

  iprintlnbold("<dev string:x402>" + getxhashsourcename(var_7be076c9078045aa.ref) + "<dev string:x413>" + getxhashsourcename(quest.ref) + "<dev string:x256>");

  if(quest.type == #"mainquest" && !quest.QUIT) {
    level callback::callback(#"hash_653c8d8c75c5f228", {
      #step_name: var_7be076c9078045aa.ref, #quest_name: quest.ref
    });
  }

  if(isDefined(var_7be076c9078045aa.cleanup_func)) {
    if(getcodegate(#"hash_f52e203680b6b6db") && var_7be076c9078045aa.var_97787b06ac7d7c0f) {
      profilestart();
      var_7be076c9078045aa[[var_7be076c9078045aa.cleanup_func]](var_7be076c9078045aa.b_skipped, var_7be076c9078045aa.var_97787b06ac7d7c0f);
      profilestop();
    } else {
      var_7be076c9078045aa[[var_7be076c9078045aa.cleanup_func]](var_7be076c9078045aa.b_skipped, var_7be076c9078045aa.var_97787b06ac7d7c0f);
    }
  }

  if(quest.QUIT) {
    iprintlnbold("<dev string:x424>" + getxhashsourcename(quest.ref) + "<dev string:x256>");

    return;
  }

  if(isDefined(var_d502348c16c8d691)) {
    var_d502348c16c8d691.var_54132625f1a1346f[var_d502348c16c8d691.var_54132625f1a1346f.size] = var_7be076c9078045aa.ref;

    if(var_d502348c16c8d691.var_54132625f1a1346f.size >= var_d502348c16c8d691.var_f6aae42e1435f461) {
      if(!function_69122a4776ff975e(quest.ref, var_7be076c9078045aa.ref)) {
        function_fba942a1cfd85f5d(0, 1, quest.ref, var_d502348c16c8d691.ref);
      }

      var_d502348c16c8d691.completed = 1;
      var_d502348c16c8d691 notify(#"hash_2c4eefaf7e2b24b6");
    }
  }
}

function private function_8f14128dc4232902(quest, var_f1fda4194b5323db) {
  level endon(#"game_ended");
  quest endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  var_f1fda4194b5323db waittill(#"hash_2c4eefaf7e2b24b6");
}

function private function_2d6f8f354bd50452(quest, var_f1fda4194b5323db) {
  level endon(#"game_ended");
  quest endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  var_f1fda4194b5323db endon(#"hash_2c4eefaf7e2b24b6", #"hash_a625cbef8957f1b6");
  wait 20;
}

function private function_975c4749f485038f() {
  var_2f97ca9512591822 = 0;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player issplitscreenplayer()) {
      var_2f97ca9512591822 = 1;
      break;
    }
  }

  return var_2f97ca9512591822;
}

function private function_a2d695360c41f5f7(quest, var_f1fda4194b5323db) {
  level endon(#"game_ended");
  quest endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  var_f1fda4194b5323db endon(#"hash_2c4eefaf7e2b24b6");

  if(isDefined(var_f1fda4194b5323db.setup_func)) {
    if(getcodegate(#"hash_f52e203680b6b6db") && var_f1fda4194b5323db.var_97787b06ac7d7c0f) {
      profilestart();
      var_f1fda4194b5323db[[var_f1fda4194b5323db.setup_func]](var_f1fda4194b5323db.b_skipped, var_f1fda4194b5323db.var_97787b06ac7d7c0f);
      profilestop();
    } else {
      var_f1fda4194b5323db[[var_f1fda4194b5323db.setup_func]](var_f1fda4194b5323db.b_skipped, var_f1fda4194b5323db.var_97787b06ac7d7c0f);
    }
  }

  var_f1fda4194b5323db.var_e314f32f9ed4335 = 1;
  var_f1fda4194b5323db notify(#"hash_fc2e57a20fed0508");
}

function private function_def6f08b07a6e264(quest, var_f1fda4194b5323db) {
  level endon(#"game_ended");
  quest endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  var_f1fda4194b5323db endon(#"hash_2c4eefaf7e2b24b6");
  var_f1fda4194b5323db waittill(#"hash_fc2e57a20fed0508");
}

function private function_1c72ee348d774910(quest, var_4f47e65cca7b41b5) {
  quest.started = 0;
  quest.completed = 0;
  quest utility::ent_flag_clear("zm_quest_completed");
  quest.var_3d3007c934f2a34 = 1;
  quest.QUIT = 0;
  quest.var_7be076c9078045aa = -1;

  foreach(step in quest.steps) {
    function_5e3164d5ee82a1d4(step, var_4f47e65cca7b41b5);
  }
}

function private function_5e3164d5ee82a1d4(step, var_4f47e65cca7b41b5) {
  if(!step.started && !var_4f47e65cca7b41b5) {
    return;
  }

  step.var_54132625f1a1346f = [];
  step.started = 0;
  step.completed = 0;
  step.b_skipped = 0;
  step.var_97787b06ac7d7c0f = 0;
  step.var_340e733ebf2ff06d = 1;
  step.current_progress = 0;
  step.var_e314f32f9ed4335 = undefined;

  foreach(step in step.steps) {
    function_5e3164d5ee82a1d4(step, var_4f47e65cca7b41b5);
  }
}

function function_b98d4144845ffc13(objective_name, priority, icon, iconsize, state, v_position, offset, str_label, var_3f77d5fa92c1edbb, var_580f8891b7f1d3f3, var_8f93fe2f61b27c56 = 0, var_895bdd0db4c4515 = []) {
  if(isDefined(level.var_a74764204d9643c)) {
    return;
  }

  if(!isarray(level.var_1c3df44430e8c1ed)) {
    level.var_1c3df44430e8c1ed = [];
  }

  objectiveindex = objidpoolmanager::requestobjectiveid(priority);
  level.var_1c3df44430e8c1ed[objective_name] = objectiveindex;
  objidpoolmanager::update_objective_icon(objectiveindex, icon);
  objidpoolmanager::function_a9c7f671147b1e21(objectiveindex, iconsize);
  objidpoolmanager::update_objective_state(objectiveindex, state);
  objidpoolmanager::update_objective_position(objectiveindex, v_position);
  objidpoolmanager::update_objective_setbackground(objectiveindex, 1);

  if(isDefined(offset)) {
    objidpoolmanager::update_objective_setzoffset(objectiveindex, offset);
  }

  if(isistring(str_label)) {
    objective_setlabel(objectiveindex, str_label);
  }

  if(isistring(var_3f77d5fa92c1edbb)) {
    objective_setdescription(objectiveindex, var_3f77d5fa92c1edbb);
  }

  if(var_580f8891b7f1d3f3) {
    objective_setshowoncompass(objectiveindex, var_580f8891b7f1d3f3);
  }

  objidpoolmanager::objective_set_play_intro(objectiveindex, var_8f93fe2f61b27c56);
  utility::callsharedfunc(#"objective", #"hash_10d5e3bb8a551724", objectiveindex, v_position);
  var_895bdd0db4c4515 = !isarray(var_895bdd0db4c4515) ? [var_895bdd0db4c4515] : var_895bdd0db4c4515;

  foreach(target in var_895bdd0db4c4515) {
    if(isDefined(objectiveindex)) {
      calloutmarkerping::function_9bd4bf4f8fe74b16(target, objectiveindex, 6);
    }
  }

  level.var_a988cad983cc2980[objectiveindex] = var_895bdd0db4c4515;
  return objectiveindex;
}

function function_dc297429579c6e7f(objective_name, priority, icon, iconsize, state, entity, offset, str_label, var_3f77d5fa92c1edbb, var_580f8891b7f1d3f3, var_8f93fe2f61b27c56 = 0, var_554e96ca40dac471 = 1, var_895bdd0db4c4515 = []) {
  if(isDefined(level.var_a74764204d9643c)) {
    return;
  }

  if(!isarray(level.var_1c3df44430e8c1ed)) {
    level.var_1c3df44430e8c1ed = [];
  }

  objectiveindex = objidpoolmanager::requestobjectiveid(priority);
  level.var_1c3df44430e8c1ed[objective_name] = objectiveindex;
  objidpoolmanager::update_objective_icon(objectiveindex, icon);
  objidpoolmanager::function_a9c7f671147b1e21(objectiveindex, iconsize);
  objidpoolmanager::update_objective_state(objectiveindex, state);
  objidpoolmanager::update_objective_onentity(objectiveindex, entity);
  objidpoolmanager::update_objective_setbackground(objectiveindex, 1);

  if(isDefined(offset)) {
    objidpoolmanager::update_objective_setzoffset(objectiveindex, offset);
  }

  if(isistring(str_label)) {
    objective_setlabel(objectiveindex, str_label);
  }

  if(isistring(var_3f77d5fa92c1edbb)) {
    objective_setdescription(objectiveindex, var_3f77d5fa92c1edbb);
  }

  if(var_580f8891b7f1d3f3) {
    objective_setshowoncompass(objectiveindex, var_580f8891b7f1d3f3);
  }

  objidpoolmanager::objective_set_play_intro(objectiveindex, var_8f93fe2f61b27c56);

  if(var_554e96ca40dac471) {
    utility::callsharedfunc(#"objective", #"hash_10d5e3bb8a551724", objectiveindex, entity);
  }

  var_895bdd0db4c4515 = !isarray(var_895bdd0db4c4515) ? [var_895bdd0db4c4515] : var_895bdd0db4c4515;

  foreach(target in var_895bdd0db4c4515) {
    if(isDefined(objectiveindex)) {
      calloutmarkerping::function_9bd4bf4f8fe74b16(target, objectiveindex, 6);
    }
  }

  level.var_a988cad983cc2980[objectiveindex] = var_895bdd0db4c4515;
  return objectiveindex;
}

function function_c9361bc5efa2b5c6(var_3f77d5fa92c1edbb) {
  text = newhudelem();
  text.alignx = "left";
  text.aligny = "middle";
  text.horzalign = "left";
  text.vertalign = "top";
  text.x = 15;
  text.y = 140;
  text.sort = 5;
  text.fontscale = 1;
  text.alpha = 1;
  text settext(var_3f77d5fa92c1edbb);
  return text;
}

function function_935902a323ff8f4a(var_a5324728d52dddf1) {
  if(!isDefined(level.var_1c3df44430e8c1ed)) {
    level.var_1c3df44430e8c1ed = [];
  }

  if(isstring(var_a5324728d52dddf1) || isxhash(var_a5324728d52dddf1)) {
    if(isDefined(level.var_1c3df44430e8c1ed[var_a5324728d52dddf1])) {
      function_cecd616ee8fe31c0(level.var_1c3df44430e8c1ed[var_a5324728d52dddf1]);

      if(objidpoolmanager::function_fb05d646a96ed99e(level.var_1c3df44430e8c1ed[var_a5324728d52dddf1])) {
        return;
      }

      objidpoolmanager::returnobjectiveid(level.var_1c3df44430e8c1ed[var_a5324728d52dddf1]);
      level.var_1c3df44430e8c1ed[var_a5324728d52dddf1] = undefined;
    }
  } else {
    function_cecd616ee8fe31c0(var_a5324728d52dddf1);

    if(objidpoolmanager::function_fb05d646a96ed99e(var_a5324728d52dddf1)) {
      return;
    }

    objidpoolmanager::returnobjectiveid(var_a5324728d52dddf1);
    level.var_1c3df44430e8c1ed = function_b20fb12633342399(level.var_1c3df44430e8c1ed, var_a5324728d52dddf1);
  }

  if(level.var_1c3df44430e8c1ed.size == 0) {
    level.var_1c3df44430e8c1ed = undefined;
  }
}

function private function_cecd616ee8fe31c0(objective_id) {
  var_895bdd0db4c4515 = level.var_a988cad983cc2980[objective_id];

  if(!var_895bdd0db4c4515) {
    return;
  }

  foreach(target in var_895bdd0db4c4515) {
    calloutmarkerping::function_ab4e5514677fba94(target);
  }
}

function function_61f7df5fddf96cd1() {
  if(!isDefined(level.var_1c3df44430e8c1ed) || level.var_1c3df44430e8c1ed.size == 0) {
    return;
  }

  foreach(obj_id in level.var_1c3df44430e8c1ed) {
    if(objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
      continue;
    }

    objidpoolmanager::function_47538e88c008b84b(obj_id);
  }
}

function function_a62dc5b7c911530() {
  if(!isDefined(level.var_1c3df44430e8c1ed) || level.var_1c3df44430e8c1ed.size == 0) {
    return;
  }

  foreach(obj_id in level.var_1c3df44430e8c1ed) {
    if(objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
      continue;
    }

    objidpoolmanager::function_261f4cc9892df3d3(obj_id);
  }
}

function function_b20fb12633342399(ents, remover) {
  newents = [];

  if(!isDefined(ents)) {
    return;
  }

  foreach(key, item in ents) {
    if(item == remover) {
      continue;
    }

    newents[key] = item;
  }

  return newents;
}

function function_56cf15df978764ec(var_33b7e71de40a14ae, var_49e2378364e13ca9) {
  level endon(#"open_sesame");
  var_f1fda4194b5323db = self;
  var_f1fda4194b5323db endon(#"hash_2c4eefaf7e2b24b6");

  if(!isarray(var_33b7e71de40a14ae.var_5b1cb42a0051569c) || var_33b7e71de40a14ae.var_5b1cb42a0051569c.size < 1) {
    return;
  }

  if(var_f1fda4194b5323db utility::ent_flag("waypoint_guide_complete")) {
    return;
  }

  var_f1fda4194b5323db utility::ent_flag_clear("waypoint_guide_complete");

  foreach(var_d6f5cce1807367d0 in var_33b7e71de40a14ae.var_5b1cb42a0051569c) {
    var_f1fda4194b5323db thread function_c8b19e66e9855c1a(var_d6f5cce1807367d0, var_33b7e71de40a14ae, var_49e2378364e13ca9);
  }

  var_f1fda4194b5323db utility::ent_flag_wait("waypoint_guide_complete");
}

function private function_c8b19e66e9855c1a(var_d6f5cce1807367d0, var_33b7e71de40a14ae, var_49e2378364e13ca9) {
  level endon(#"open_sesame");
  var_f1fda4194b5323db = self;
  var_f1fda4194b5323db endon(#"hash_2c4eefaf7e2b24b6");
  var_ad32f98d116d9c81 = undefined;
  var_767b3ade9de6ee7c = undefined;
  var_8ed070f91485969f = undefined;

  foreach(var_a877b10fe52041ce, var_68dc621cbbd82a8d in var_d6f5cce1807367d0) {
    if(var_f1fda4194b5323db utility::ent_flag("waypoint_guide_complete") || var_f1fda4194b5323db.completed) {
      if(isDefined(var_ad32f98d116d9c81) && !objidpoolmanager::function_fb05d646a96ed99e(var_ad32f98d116d9c81)) {
        function_935902a323ff8f4a(var_ad32f98d116d9c81);
      }

      break;
    }

    a_doors = utility::getent_or_struct_array(var_68dc621cbbd82a8d, "targetname");

    if(isDefined(var_33b7e71de40a14ae.var_4ca493ecb729ed30)) {
      var_4ca493ecb729ed30 = var_33b7e71de40a14ae.var_4ca493ecb729ed30;
    } else {
      var_4ca493ecb729ed30 = utility::get_closest_player();
    }

    var_5d76c667192314e5 = utility::get_array_of_closest(var_4ca493ecb729ed30.origin, a_doors);
    var_f92bae5409ef22ea = var_5d76c667192314e5[0];
    door_trigger = var_f92bae5409ef22ea.s_doorbuy ?? var_f92bae5409ef22ea.var_fc824b622a52db8d[0].s_doorbuy;

    if(!isDefined(door_trigger) && isDefined(var_f92bae5409ef22ea.door.s_doorbuy)) {
      door_trigger = var_f92bae5409ef22ea.door.s_doorbuy;
    }

    if(!isDefined(door_trigger) && isDefined(var_f92bae5409ef22ea.var_1d6cddfc47031bff["doorbuy_trigger"])) {
      if(var_f92bae5409ef22ea.var_1d6cddfc47031bff["doorbuy_trigger"].size > 1) {
        [door_trigger] = utility::get_array_of_closest(var_4ca493ecb729ed30.origin, var_f92bae5409ef22ea.var_1d6cddfc47031bff["doorbuy_trigger"]);
      } else {
        door_trigger = var_f92bae5409ef22ea.var_1d6cddfc47031bff["doorbuy_trigger"][0];
      }
    }

    var_bd49d9ad52faf61 = "waypoint_" + var_a877b10fe52041ce + "_complete";

    if(isDefined(door_trigger.script_flag_set)) {
      if(isDefined(var_8ed070f91485969f.script_flag_set)) {
        level utility::flag_wait(var_8ed070f91485969f.script_flag_set);
      }

      if(isDefined(door_trigger.script_flag_set)) {
        a_doors = door_trigger.doors ?? door_trigger.interact.doors;

        if(!isDefined(a_doors)) {
          a_doors = var_5d76c667192314e5;
        }

        v_pos = undefined;

        if(isDefined(var_33b7e71de40a14ae.var_6cb8e5150331fe50) && var_33b7e71de40a14ae.var_6cb8e5150331fe50.size > 0 && a_doors.size > 0) {
          if(arraycompare(var_33b7e71de40a14ae.var_6cb8e5150331fe50, a_doors)) {
            var_c7b1240ff7845ab5 = [];

            foreach(door in a_doors) {
              v_pos = door.var_954ab25ca7274839.origin;

              if(isDefined(v_pos)) {
                if(isDefined(var_33b7e71de40a14ae.var_416673cd171ba786)) {
                  zoffset = var_33b7e71de40a14ae.var_416673cd171ba786;
                } else {
                  zoffset = (0, 0, 60);
                }
              } else {
                zoffset = (0, 0, 0);
              }

              if(!isDefined(v_pos)) {
                v_pos = var_f92bae5409ef22ea.origin;
              }

              v_pos += zoffset;
              var_c7b1240ff7845ab5[var_c7b1240ff7845ab5.size] = v_pos;
            }
          }
        } else if(isDefined(var_f92bae5409ef22ea.var_954ab25ca7274839)) {
          v_pos = var_f92bae5409ef22ea.var_954ab25ca7274839.origin;
        } else {
          foreach(door in a_doors) {
            if(isDefined(door.var_954ab25ca7274839)) {
              if(!isDefined(v_pos)) {
                v_pos = door.var_954ab25ca7274839.origin;
                continue;
              }

              var_85e46a13e3693fd7 = distancesquared(var_4ca493ecb729ed30.origin, v_pos);
              var_c856d5c08bdbe95a = distancesquared(var_4ca493ecb729ed30.origin, door.var_954ab25ca7274839.origin);

              if(var_c856d5c08bdbe95a < var_85e46a13e3693fd7) {
                v_pos = door.var_954ab25ca7274839.origin;
              }
            }
          }
        }

        if(isDefined(v_pos)) {
          if(isDefined(var_33b7e71de40a14ae.var_416673cd171ba786)) {
            zoffset = var_33b7e71de40a14ae.var_416673cd171ba786;
          } else {
            zoffset = (0, 0, 60);
          }
        } else {
          zoffset = (0, 0, 0);
        }

        if(!isDefined(v_pos)) {
          v_pos = var_f92bae5409ef22ea.origin;
        }

        v_pos += zoffset;
        objective_name = "doorbuy_wait_" + door_trigger.script_flag_set;

        if(isDefined(var_c7b1240ff7845ab5)) {
          var_69c6dc3ea041103d = [];

          foreach(pos in var_c7b1240ff7845ab5) {
            var_ad32f98d116d9c81 = function_b98d4144845ffc13(objective_name, var_49e2378364e13ca9.priority, var_49e2378364e13ca9.icon, var_49e2378364e13ca9.var_1c669d7332ae2d99, var_49e2378364e13ca9.state, pos, var_49e2378364e13ca9.offset, var_49e2378364e13ca9.str_label, var_49e2378364e13ca9.var_3f77d5fa92c1edbb, var_49e2378364e13ca9.var_580f8891b7f1d3f3, var_49e2378364e13ca9.var_8f93fe2f61b27c56);
            var_69c6dc3ea041103d[var_69c6dc3ea041103d.size] = var_ad32f98d116d9c81;
          }
        } else {
          var_ad32f98d116d9c81 = function_b98d4144845ffc13(objective_name, var_49e2378364e13ca9.priority, var_49e2378364e13ca9.icon, var_49e2378364e13ca9.var_1c669d7332ae2d99, var_49e2378364e13ca9.state, v_pos, var_49e2378364e13ca9.offset, var_49e2378364e13ca9.str_label, var_49e2378364e13ca9.var_3f77d5fa92c1edbb, var_49e2378364e13ca9.var_580f8891b7f1d3f3, var_49e2378364e13ca9.var_8f93fe2f61b27c56);
        }

        var_94f8c1d1d1291cd0 = strtok(door_trigger.script_flag_set, " ");
        var_b3eb00bce5e6b29d = strtok(door_trigger.script_flag_set, ",");
        var_1007b5ff447ee53e = [var_94f8c1d1d1291cd0[0], var_b3eb00bce5e6b29d[0]];
        var_f1fda4194b5323db thread function_e27fceed76fccda4(var_1007b5ff447ee53e, var_bd49d9ad52faf61);
        var_108b8a4ceaf331df = ["waypoint_guide_complete"];

        if(var_33b7e71de40a14ae.var_e0edaabf62a145d9) {
          var_108b8a4ceaf331df[var_108b8a4ceaf331df.size] = var_bd49d9ad52faf61;
        } else {
          var_f1fda4194b5323db utility::ent_flag_clear(var_bd49d9ad52faf61);
        }

        foreach(door in a_doors) {
          if(!isDefined(door.var_954ab25ca7274839) && !door utility::function_de1f80d93273abf5()) {
            continue;
          }

          target = door.var_954ab25ca7274839 ?? door;

          if(isDefined(var_ad32f98d116d9c81)) {
            calloutmarkerping::function_9bd4bf4f8fe74b16(target, var_ad32f98d116d9c81, 6);
          }
        }

        var_108b8a4ceaf331df[var_108b8a4ceaf331df.size] = "door_bought";
        var_d8e4f3e26b1ea4e5 = var_f1fda4194b5323db utility::function_e2baa5896d5756cc(var_108b8a4ceaf331df);
        var_f1fda4194b5323db notify(var_bd49d9ad52faf61);
        params = spawnStruct();
        params.door_index = var_a877b10fe52041ce;
        params.var_68dc621cbbd82a8d = var_68dc621cbbd82a8d;
        params.var_33b7e71de40a14ae = var_33b7e71de40a14ae;
        var_f1fda4194b5323db callback::callback("on_waypoint_door_bought", params);

        foreach(door in a_doors) {
          if(!isDefined(door.var_954ab25ca7274839) && !door utility::function_de1f80d93273abf5()) {
            continue;
          }

          target = door.var_954ab25ca7274839 ?? door;

          if(isDefined(target)) {
            calloutmarkerping::function_ab4e5514677fba94(target);
          }
        }

        if(isDefined(var_69c6dc3ea041103d)) {
          foreach(var_ad32f98d116d9c81 in var_69c6dc3ea041103d) {
            function_935902a323ff8f4a(var_ad32f98d116d9c81);
          }

          var_c7b1240ff7845ab5 = undefined;
          var_69c6dc3ea041103d = undefined;
          var_33b7e71de40a14ae.var_6cb8e5150331fe50 = undefined;
        } else {
          function_935902a323ff8f4a(var_ad32f98d116d9c81);
        }
      }
    }

    if(var_33b7e71de40a14ae.var_e0edaabf62a145d9) {
      var_f1fda4194b5323db utility::ent_flag_set(var_bd49d9ad52faf61);
    }

    var_767b3ade9de6ee7c = var_f92bae5409ef22ea;
    var_8ed070f91485969f = door_trigger;
  }

  var_f1fda4194b5323db utility::ent_flag_set("waypoint_guide_complete");
}

function private function_293e54cdeb99a9b2() {}

function private function_e27fceed76fccda4(var_841ec227b76013d3, str_endon) {
  self endon(str_endon);
  utility::ent_flag_clear("door_bought");
  level utility::flag_wait_any_array(var_841ec227b76013d3);
  utility::ent_flag_set("door_bought");
}

function fake_physicslaunch(target_pos, power) {
  start_pos = self.origin;
  gravity = getdvarfloat(@ "bg_gravity", 0) * -1;
  dist = distance(start_pos, target_pos);
  time = dist / power;
  delta = target_pos - start_pos;
  drop = 0.5 * gravity * time * time;
  velocity = (delta[0] / time, delta[1] / time, (delta[2] - drop) / time);
  self movegravity(velocity, time);
  return time;
}

function force_zombie_goal(var_c6969b9fb8f1cf23, var_c409a7f752d8e6fb, priority = 3) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_52d43d32739fc81a");

  if(!isDefined(var_c409a7f752d8e6fb)) {
    var_c409a7f752d8e6fb = 25;
  }

  zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_c6969b9fb8f1cf23, priority);

  while(true) {
    dis = distancesquared(self.var_5e0be30a5816a64d, var_c6969b9fb8f1cf23.origin);

    sphere(var_c6969b9fb8f1cf23.origin, 15, (1, 0, 0), 0, 50);

    if(dis < squared(var_c409a7f752d8e6fb)) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_c6969b9fb8f1cf23);
      break;
    }

    wait 0.1;
  }
}

function function_835556fe63cd2edd(original_pos, n_radius, var_6f475b14d1efae74 = 0, var_110cc40fad107c09 = 1, var_8473f30fa3f8a348 = 0, var_79aebce64a2c1ae4 = 1, var_8c9e277ebb899529 = 0, var_44d820283d9ecf85 = 1) {
  zombies = getaiarrayinradius(original_pos, n_radius, "team_two_hundred");

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.b_ignore_cleanup || zombie.var_772c1d46c61305f8 || zombie.var_5af16b1ec63debaa && !var_6f475b14d1efae74) {
      continue;
    }

    if(zombie utility::ent_flag("scene_active")) {
      continue;
    }

    if(!var_6f475b14d1efae74 && (zombie.aicategory == "elite" || zombie.aicategory == "hvt")) {
      continue;
    }

    if(var_110cc40fad107c09) {
      zombie.var_e8f8a2469663d564 = 1;
      zombie zm_cleanup_manager::function_dd62e2042418b7e5();
    }

    if(var_44d820283d9ecf85) {
      waittime = 0.5 * distance(original_pos, zombie.origin) / 2000;
    }

    level thread impact_zombie(original_pos, zombie, waittime, var_8473f30fa3f8a348, var_79aebce64a2c1ae4, var_8c9e277ebb899529);
  }
}

function private impact_zombie(original_pos, zombie, waittime, var_8473f30fa3f8a348, var_79aebce64a2c1ae4, var_8c9e277ebb899529) {
  level endon(#"game_ended");
  zombie endon(#"death");

  if(waittime >= level.framedurationseconds) {
    wait waittime;
  }

  if(var_79aebce64a2c1ae4) {
    impact_vector = vectorNormalize(zombie.origin + (0, 0, 50) - original_pos) * 6000;
    zombie.ragdollimpactvector = impact_vector;
    zombie.ragdollhitloc = "torso_lower";

    if(issubstr(zombie.subclass, "zombie_base")) {
      zombie.do_immediate_ragdoll = 1;
    }
  } else {
    zombie.noragdoll = 1;
  }

  zombie.var_a13bed1ac47e1b2c = 1;
  zombie.no_powerups = 1;

  if(!var_8473f30fa3f8a348) {
    zombie.nocorpse = 1;
  }

  if(var_8c9e277ebb899529) {
    zombie.forceannihilate = 1;
  }

  if(zombie.magic_bullet_shield) {
    zombie ai::stop_magic_bullet_shield();
  }

  zombie kill();
}

function function_c96bc1e38a98d40b() {
  if(!isDefined(level.var_22e4c1cc787645ac)) {
    level.var_22e4c1cc787645ac = spawnStruct();
  }

  if(!isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794)) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794 = spawnStruct();
  }

  if(!isDefined(level.var_22e4c1cc787645ac.var_e0770897ab25c140)) {
    level.var_22e4c1cc787645ac.var_e0770897ab25c140 = spawnStruct();
  }

  mapinfo = getactivemapinfobundle();
  var_89bbabeea696160 = undefined;

  if(isDefined(mapinfo.var_ca80f058eecbf8f0) && mapinfo.var_ca80f058eecbf8f0 != % "") {
    var_89bbabeea696160 = getscriptbundle(mapinfo.var_ca80f058eecbf8f0);
  }

  if(isDefined(var_89bbabeea696160.questitems)) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests = [];
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.var_9844f814b11f5527 = [];
    level.var_22e4c1cc787645ac.var_e0770897ab25c140.quests = [];
    level.var_22e4c1cc787645ac.var_e0770897ab25c140.var_9844f814b11f5527 = [];

    foreach(questindex, questitem in var_89bbabeea696160.questitems) {
      if(!isDefined(questitem.questitem)) {
        continue;
      }

      quest = getscriptbundle(questitem.questitem);

      if(quest.var_d4d52716e61444af) {
        var_10e4668438d4d7af = level.var_22e4c1cc787645ac.var_e0770897ab25c140;
      } else {
        var_10e4668438d4d7af = level.var_22e4c1cc787645ac.var_778ed9fad43aa794;
      }

      var_10e4668438d4d7af.quests[quest.ref] = spawnStruct();
      var_10e4668438d4d7af.quests[quest.ref].var_d4d52716e61444af = quest.var_d4d52716e61444af;
      var_10e4668438d4d7af.quests[quest.ref].var_c6da261b8770c9df = quest.var_c6da261b8770c9df;
      var_10e4668438d4d7af.quests[quest.ref].index = questindex;
      var_10e4668438d4d7af.quests[quest.ref].ref = quest.ref;
      var_10e4668438d4d7af.quests[quest.ref].visible = quest.var_93d7c08934e6fe53;
      var_10e4668438d4d7af.quests[quest.ref].var_abbebdb114e4f57f = 0;
      var_10e4668438d4d7af.quests[quest.ref].phases = [];
      var_10e4668438d4d7af.var_9844f814b11f5527[questindex] = quest.ref;

      function_b94da42e778631ae(quest.ref);

      if(isDefined(quest.phases)) {
        phaseindex = 0;

        foreach(var_478f6aec28bee176 in quest.phases) {
          phase = getscriptbundle(var_478f6aec28bee176.phase);
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex] = spawnStruct();
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].index = phaseindex;
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].ref = phase.ref;
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items = [];

          function_efe1c13dd1edb00e(quest.ref, phaseindex);

          if(isDefined(phase.items)) {
            itemindex = 0;

            foreach(var_b3062827c2eddcbd in phase.items) {
              item = getscriptbundle(var_b3062827c2eddcbd.item);
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref] = spawnStruct();
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].index = itemindex;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].ref = item.ref;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].visible = item.var_93d7c08934e6fe53;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].var_2a61bf1bab364376 = 0;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages = [];

              if(isDefined(item.stages)) {
                var_565464acd8627e74 = 0;

                foreach(var_c2e71910a31e4207 in item.stages) {
                  var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages[var_565464acd8627e74] = spawnStruct();
                  var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages[var_565464acd8627e74].amountneeded = var_c2e71910a31e4207.amountneeded;
                  var_565464acd8627e74++;
                }

                function_eea02feb5226b324(quest.ref, phaseindex, item.ref, var_565464acd8627e74);

              }

              itemindex++;
            }
          }

          phaseindex++;
        }
      }
    }
  }
}

function function_40bcf84e95b7b798(var_d4571264204419f1) {
  var_10e4668438d4d7af = var_d4571264204419f1;
  mapinfo = getactivemapinfobundle();
  var_89bbabeea696160 = undefined;

  if(isDefined(mapinfo.var_ca80f058eecbf8f0) && mapinfo.var_ca80f058eecbf8f0 != % "") {
    var_89bbabeea696160 = getscriptbundle(mapinfo.var_ca80f058eecbf8f0);
  }

  if(isDefined(var_89bbabeea696160.questitems)) {
    foreach(questindex, questitem in var_89bbabeea696160.questitems) {
      if(!isDefined(questitem.questitem)) {
        continue;
      }

      quest = getscriptbundle(questitem.questitem);

      if(!quest.var_d4d52716e61444af) {
        continue;
      }

      var_10e4668438d4d7af.quests[quest.ref] = spawnStruct();
      var_10e4668438d4d7af.quests[quest.ref].var_d4d52716e61444af = quest.var_d4d52716e61444af;
      var_10e4668438d4d7af.quests[quest.ref].var_c6da261b8770c9df = quest.var_c6da261b8770c9df;
      var_10e4668438d4d7af.quests[quest.ref].index = questindex;
      var_10e4668438d4d7af.quests[quest.ref].ref = quest.ref;
      var_10e4668438d4d7af.quests[quest.ref].visible = quest.var_93d7c08934e6fe53;
      var_10e4668438d4d7af.quests[quest.ref].var_abbebdb114e4f57f = 0;
      var_10e4668438d4d7af.quests[quest.ref].phases = [];
      var_10e4668438d4d7af.var_9844f814b11f5527[questindex] = quest.ref;

      if(isDefined(quest.phases)) {
        phaseindex = 0;

        foreach(var_478f6aec28bee176 in quest.phases) {
          phase = getscriptbundle(var_478f6aec28bee176.phase);
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex] = spawnStruct();
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].index = phaseindex;
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].ref = phase.ref;
          var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items = [];

          if(isDefined(phase.items)) {
            itemindex = 0;

            foreach(var_b3062827c2eddcbd in phase.items) {
              item = getscriptbundle(var_b3062827c2eddcbd.item);
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref] = spawnStruct();
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].index = itemindex;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].ref = item.ref;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].visible = item.var_93d7c08934e6fe53;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].var_2a61bf1bab364376 = 0;
              var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages = [];

              if(isDefined(item.stages)) {
                var_565464acd8627e74 = 0;

                foreach(var_c2e71910a31e4207 in item.stages) {
                  var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages[var_565464acd8627e74] = spawnStruct();
                  var_10e4668438d4d7af.quests[quest.ref].phases[phaseindex].items[item.ref].stages[var_565464acd8627e74].amountneeded = var_c2e71910a31e4207.amountneeded;
                  var_565464acd8627e74++;
                }
              }

              itemindex++;
            }
          }

          phaseindex++;
        }
      }
    }
  }
}

function function_657a68e28c29794e() {
  if(!isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a)) {
    level.var_22e4c1cc787645ac.var_aa0587a7855b967a = [];
  }

  player_id = self getentitynumber();
  level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id] = spawnStruct();
  function_40bcf84e95b7b798(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id]);
  function_46fae903d910097c();
  utility::ent_flag_set("finish_init_client_inventory_data");
}

function function_46fae903d910097c() {
  player_id = self getentitynumber();

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests)) {
    foreach(quest in level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests) {
      function_a57d1f0655542b50(quest.ref, quest.var_abbebdb114e4f57f);
    }

    if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.var_9844f814b11f5527)) {
      function_44fe3dcaa8005357();
    }
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests)) {
    foreach(quest in level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests) {
      function_a57d1f0655542b50(quest.ref, quest.var_abbebdb114e4f57f, self);
    }

    if(isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].var_9844f814b11f5527)) {
      function_44fe3dcaa8005357();
    }
  }
}

function function_a57d1f0655542b50(quest_ref, var_1e562e6847201882, player) {
  assert(isxhash(quest_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  } else {
    player_id = undefined;
  }

  var_9c3b47fc1d714f47 = function_adfca4f77ce9eb77(quest_ref, player_id);

  if(!(isDefined(quest_ref) && isDefined(var_9c3b47fc1d714f47) && isDefined(var_1e562e6847201882) && isDefined(level.var_22e4c1cc787645ac))) {
    return;
  }

  var_fad7feee4d4df255 = [];

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    foreach(item in level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items) {
      var_fad7feee4d4df255[item.index] = spawnStruct();
      var_fad7feee4d4df255[item.index].visibility = item.visible;
      var_fad7feee4d4df255[item.index].var_2a61bf1bab364376 = item.var_2a61bf1bab364376;
    }
  } else {
    foreach(item in level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items) {
      var_fad7feee4d4df255[item.index] = spawnStruct();
      var_fad7feee4d4df255[item.index].visibility = item.visible;
      var_fad7feee4d4df255[item.index].var_2a61bf1bab364376 = item.var_2a61bf1bab364376;
    }
  }

  var_694e54ebab4bd53 = 7;
  var_15c1a0e9138bc70d = 7;
  var_165123587fca6c9d = 1;
  packedval = int(var_1e562e6847201882) &var_694e54ebab4bd53;
  var_ee18ef677c2bc908 = 3;

  for(i = 0; i < 6; i++) {
    if(!isDefined(var_fad7feee4d4df255[i])) {
      var_fad7feee4d4df255[i] = spawnStruct();
    }

    var_fad7feee4d4df255[i].visibility = var_fad7feee4d4df255[i].visibility ?? 0;
    var_fad7feee4d4df255[i].var_2a61bf1bab364376 = var_fad7feee4d4df255[i].var_2a61bf1bab364376 ?? 0;
    packedval += (int(var_fad7feee4d4df255[i].visibility) &var_165123587fca6c9d) << var_ee18ef677c2bc908;
    var_ee18ef677c2bc908 += 1;
    packedval += (int(var_fad7feee4d4df255[i].var_2a61bf1bab364376) &var_15c1a0e9138bc70d) << var_ee18ef677c2bc908;
    var_ee18ef677c2bc908 += 3;
  }

  omnvarname = "ui_zm_inventory_quest_" + var_9c3b47fc1d714f47 + 1;

  if(isDefined(player_id)) {
    player setclientomnvar(omnvarname, packedval);
    return;
  }

  foreach(player in level.players) {
    player setclientomnvar(omnvarname, packedval);
  }
}

function function_fbaa101a54a3ce89(quest_ref, var_1e562e6847201882, item_ref, var_41f8529e24f6fb4b, amount, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));

  if(!(isDefined(quest_ref) && isDefined(var_1e562e6847201882) && isDefined(item_ref) && isDefined(var_41f8529e24f6fb4b))) {
    return false;
  }

  amountneeded = undefined;

  if(isDefined(player)) {
    amountneeded = level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player getentitynumber()].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].stages[var_41f8529e24f6fb4b].amountneeded;
  } else {
    amountneeded = level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].stages[var_41f8529e24f6fb4b].amountneeded;
  }

  return !isDefined(amountneeded) || amount >= amountneeded;
}

function function_adfca4f77ce9eb77(quest_ref, player_id) {
  assert(isxhash(quest_ref));

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].index;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].index;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_4fb414c4dfe38da5(quest_ref, var_1e562e6847201882, item_ref, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].index;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].index;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_dc4d707e25ce44d6(quest_ref, var_1e562e6847201882) {
  assert(isxhash(quest_ref));
  var_1088e35aa116a6af = undefined;

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    var_1088e35aa116a6af = level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].ref;
  } else if(isDefined(level.var_22e4c1cc787645ac.var_e0770897ab25c140.quests[quest_ref])) {
    var_1088e35aa116a6af = level.var_22e4c1cc787645ac.var_e0770897ab25c140.quests[quest_ref].phases[var_1e562e6847201882].ref;
  } else {
    assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
  }

  return var_1088e35aa116a6af;
}

function function_414f5738fd71d248(quest_ref, var_1e562e6847201882, player) {
  assert(isxhash(quest_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].var_abbebdb114e4f57f = var_1e562e6847201882;
    return;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].var_abbebdb114e4f57f = var_1e562e6847201882;
    return;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_23669314446ef229(quest_ref, player) {
  assert(isxhash(quest_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].var_abbebdb114e4f57f;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    return level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].var_abbebdb114e4f57f;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
  return;
}

function function_b5d10e9625f13230(quest_ref, var_1e562e6847201882, item_ref, var_41f8529e24f6fb4b, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].var_2a61bf1bab364376 = var_41f8529e24f6fb4b;
    return;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].var_2a61bf1bab364376 = var_41f8529e24f6fb4b;
    return;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_db2af38a83f7fdc6(quest_ref, var_1e562e6847201882, item_ref, var_a2507cfe675b67db, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(!isDefined(var_a2507cfe675b67db)) {
    var_a2507cfe675b67db = 1;
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].visible = var_a2507cfe675b67db;
    return;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].visible = var_a2507cfe675b67db;
    return;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_a2de3395f4d17e42(quest_ref, var_1e562e6847201882, item_ref, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  isvisible = 0;

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    isvisible = level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].visible;
  } else if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    isvisible = level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].visible;
  } else {
    assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
  }

  return isvisible;
}

function function_86adcc348d04ff29(quest_ref, player) {
  assert(isxhash(quest_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  isvisible = 0;

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    isvisible = level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].visible;
  } else if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    isvisible = level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].visible;
  } else {
    assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
  }

  return isvisible;
}

function function_98432f89334662d5(quest_ref, var_47c22502e79a5a56, player) {
  assert(isxhash(quest_ref));

  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  if(!isDefined(var_47c22502e79a5a56)) {
    var_47c22502e79a5a56 = 1;
  }

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].visible = var_47c22502e79a5a56;
    return;
  }

  if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].visible = var_47c22502e79a5a56;
    return;
  }

  assertmsg("<dev string:x435>" + getxhashsourcename(quest_ref) + "<dev string:x446>");
}

function function_b57dfe9625966b0b(quest_ref, var_1e562e6847201882, item_ref, var_41f8529e24f6fb4b, var_a2507cfe675b67db, player) {
  assert(isxhash(quest_ref) && isxhash(item_ref));
  function_414f5738fd71d248(quest_ref, var_1e562e6847201882, player);
  function_b5d10e9625f13230(quest_ref, var_1e562e6847201882, item_ref, var_41f8529e24f6fb4b, player);
  function_db2af38a83f7fdc6(quest_ref, var_1e562e6847201882, item_ref, var_a2507cfe675b67db, player);
  function_a57d1f0655542b50(quest_ref, var_1e562e6847201882, player);
}

function function_6b5f09e88a4edfce(quest_ref, var_1e562e6847201882, item_ref, player) {
  if(isDefined(player)) {
    player_id = player getentitynumber();
  }

  var_7089410b4e99793d = 0;

  if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
    var_7089410b4e99793d = level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].var_2a61bf1bab364376 > 0;
  } else if(isDefined(player_id) && isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
    var_7089410b4e99793d = level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].phases[var_1e562e6847201882].items[item_ref].var_2a61bf1bab364376 > 0;
  }

  return var_7089410b4e99793d;
}

function function_44fe3dcaa8005357() {
  foreach(player in level.players) {
    var_d91180c60887f4ba = 0;
    var_ee18ef677c2bc908 = 0;
    player_id = player getentitynumber();
    var_2c09b492319b9e9 = [];
    var_2c09b492319b9e9 = function_38769acd9eaa5d37(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.var_9844f814b11f5527, level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].var_9844f814b11f5527);

    for(i = 0; i < 6; i++) {
      quest_ref = var_2c09b492319b9e9[i];

      if(isDefined(quest_ref)) {
        if(isDefined(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref])) {
          var_d91180c60887f4ba += (int(level.var_22e4c1cc787645ac.var_aa0587a7855b967a[player_id].quests[quest_ref].visible) & 1) << var_ee18ef677c2bc908;
        } else if(isDefined(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref])) {
          var_d91180c60887f4ba += (int(level.var_22e4c1cc787645ac.var_778ed9fad43aa794.quests[quest_ref].visible) & 1) << var_ee18ef677c2bc908;
        }

        var_ee18ef677c2bc908 += 1;
      }
    }

    player setclientomnvar("ui_zm_inventory_quests_vis", var_d91180c60887f4ba);
  }
}

function function_e637e99dca570fa5(var_977e65af2578210a) {
  if(isDefined(level.var_668cf83021861bb3)) {
    iprintln("<dev string:x45f>");

    return;
  }

  level.var_668cf83021861bb3 = var_977e65af2578210a;
}

function function_bf2af92f784b18b6() {
  if(isDefined(level.var_668cf83021861bb3)) {
    level.var_668cf83021861bb3 = arrayremove(level.var_668cf83021861bb3, level.var_668cf83021861bb3);
    level.var_668cf83021861bb3 = undefined;
  }
}

function function_ff8fe8f57b9ddf3e() {
  if(isDefined(level.var_668cf83021861bb3) && level.var_668cf83021861bb3.size > 0) {
    foreach(elem in level.var_668cf83021861bb3) {
      elem hud_util::hideelem();
    }
  }
}

function function_9a9ecb816092f35() {
  if(isDefined(level.var_668cf83021861bb3) && level.var_668cf83021861bb3.size > 0) {
    foreach(elem in level.var_668cf83021861bb3) {
      elem hud_util::showelem();
    }
  }
}

function function_d80df37d3fe931dc() {
  switch (self.operatorcustomization.operatorref) {
    case % "t10_rus_pl_weaver":
      return "weaver";
    case % "t10_gbr_pl_grey":
      return "grey";
    case % "t10_usa_pl_carver":
      return "carver";
    case % "t10_phl_pl_maya":
      return "maya";
    case % "sat_usa_pl_amber":
      return "dempsey";
    case % "sat_jpn_pl_scarlet":
      return "takeo";
    default:
      return;
  }
}

function function_6b720aa50aaaedd3() {
  var_f8eab29f28e73ef1 = [];

  foreach(player in level.players) {
    operatorref = player function_d80df37d3fe931dc();
    var_f8eab29f28e73ef1[var_f8eab29f28e73ef1.size] = operatorref;
  }

  return var_f8eab29f28e73ef1;
}

function function_9394bf2845454024(event, var_1fb24399f08e86f9 = 2) {
  if(!level.overlord.events) {
    return;
  }

  var_1a80ce4ffd9d426d = [];

  for(i = 0; i < var_1fb24399f08e86f9; i++) {
    var_99957b91adadef09 = hashcat(event, string(i));
    var_a87bcffe07d85e7e = level.overlord.events[var_99957b91adadef09];

    if(var_a87bcffe07d85e7e) {
      var_1a80ce4ffd9d426d[var_1a80ce4ffd9d426d.size] = var_99957b91adadef09;
    }
  }

  if(!var_1a80ce4ffd9d426d.size) {
    iprintlnbold("<dev string:x4c6>" + getxhashsourcename(event));
  }

  return var_1a80ce4ffd9d426d;
}

function function_841ccde84941aafa(events, players, n_delay_before) {
  level endon(#"game_ended");

  if(!isDefined(players)) {
    players = level.players;
  }

  assert(isarray(events), "<dev string:x507>");
  function_bb9f147d5cc43c19(players);
  utility::flag_waitopen("player_banter_playing");
  level.var_445da93d1acc5bca = 1;
  event = utility::array_random(events);
  overlord::playevent(event, players, n_delay_before, 1, 1);
  waittillframeend();
  level.var_445da93d1acc5bca = 0;
}

function function_d5ef98341fd6a057(conversations, players, n_delay_before, var_3226ffc41619dbe2) {
  level endon(#"game_ended");
  assert(isarray(conversations), "<dev string:x523>");

  if(!isDefined(var_3226ffc41619dbe2)) {
    var_3226ffc41619dbe2 = 0;
  }

  if(!isDefined(players)) {
    players = level.players;
  }

  function_bb9f147d5cc43c19(players);
  utility::flag_waitopen("player_banter_playing");
  level.var_445da93d1acc5bca = 1;
  conversation = utility::array_random(conversations);
  overlord::playconversation(conversation, players, n_delay_before, var_3226ffc41619dbe2);
  level.var_445da93d1acc5bca = 0;
}

function private function_bb9f147d5cc43c19(players) {
  level endon(#"game_ended");

  while(true) {
    var_d592a89fb3c95647 = 1;

    foreach(player in players) {
      if(player overlord::function_2a4336a2a72f769c() && gettime() < player.var_5d3b2a20a597a075.endtime || player overlord::function_5b9a94f0c7f2bb5b() && gettime() < player.var_54025b165a4e02d8.endtime) {
        var_d592a89fb3c95647 = 0;
        break;
      }
    }

    if(var_d592a89fb3c95647) {
      return;
    }

    waitframe();
  }
}

function function_8934bb2a9028bdc5() {
  level endon(#"game_ended");

  while(true) {
    if(function_94cf3a4f8da2b1b7()) {
      wait 1;
      continue;
    }

    return;
  }
}

function function_94cf3a4f8da2b1b7() {
  if(utility::flag("player_banter_playing")) {
    return true;
  }

  foreach(player in level.players) {
    if(player overlord::function_5b9a94f0c7f2bb5b() || player overlord::function_2a4336a2a72f769c()) {
      return true;
    }
  }

  return false;
}

function function_943d56a5fe5194de(var_fdd603bac8adef14, ais = getaiarray("team_two_hundred")) {
  foreach(ai in ais) {
    if(!ai.var_15598d8e493afe88) {
      ai zm_cleanup_manager::function_dd62e2042418b7e5();
    }
  }

  if(!isDefined(level.players[0])) {
    return;
  }

  if(var_fdd603bac8adef14) {
    level.players[0] thread nuke::function_abd449c71a89e094("nuke", level.players[0], 1, 1, 1);
    return;
  }

  level.players[0] thread nuke::function_6c5906115e825d8f(level.players[0].origin, ais, "nuke", 1);
}

function function_af20f0024f68affb(var_fdd603bac8adef14, ais = getaiarray("team_two_hundred")) {
  if(!isDefined(level.players[0])) {
    return;
  }

  if(var_fdd603bac8adef14) {
    level.players[0] thread nuke::function_abd449c71a89e094("nuke", level.players[0], 1, 1, 1);
    return;
  }

  level.players[0] thread nuke::function_6c5906115e825d8f(level.players[0].origin, ais, "nuke", 1);
}

function function_37acbb1a4a80d259(var_80443cd4f512c477, var_d8e646f5fdfb1e70, var_8bdbf470bbd736c4 = 2000, var_b418cb52dbca2613 = 100, var_43cf17167466e1dc = 0, var_aaab9ed74aa76dc2, var_8d449b07071097c0, var_ae78eaeea8430741, var_6312bbd31744f16d, var_22f864c06ba32b89) {
  if(issubstr(self.subclass, "vermin") || issubstr(self.subclass, "zombie_base")) {
    if(var_80443cd4f512c477) {
      namespace_659599414270bd0a::function_748dd662235c0bf();
    }

    if(!isDefined(var_d8e646f5fdfb1e70)) {
      var_d8e646f5fdfb1e70 = 0;
    }

    namespace_659599414270bd0a::function_341313cbbc642e59(1);
    namespace_659599414270bd0a::function_efc0cf237cec322b(var_8bdbf470bbd736c4);
    namespace_659599414270bd0a::function_cc83d10b65f73ee(var_d8e646f5fdfb1e70);
    namespace_659599414270bd0a::function_a746a1dd617df204(var_b418cb52dbca2613);

    if(isDefined(var_43cf17167466e1dc)) {
      namespace_659599414270bd0a::function_be219a31cf6b00e1(var_43cf17167466e1dc);
    }

    return;
  }

  if(utility::issharedfuncdefined(self.subclass, #"hash_ac1e78b85ea96df4")) {
    if(var_80443cd4f512c477) {
      val::reset("round_spawn", "dont_evolve");
    }

    thread utility::callsharedfunc(self.subclass, #"hash_ac1e78b85ea96df4", {
      #var_43cf17167466e1dc: var_43cf17167466e1dc, #var_22f864c06ba32b89: var_22f864c06ba32b89, #var_6312bbd31744f16d: var_6312bbd31744f16d, #var_ae78eaeea8430741: var_ae78eaeea8430741, #var_d8e646f5fdfb1e70: var_d8e646f5fdfb1e70, #var_8d449b07071097c0: var_8d449b07071097c0, #var_aaab9ed74aa76dc2: var_aaab9ed74aa76dc2, #var_b418cb52dbca2613: var_b418cb52dbca2613
    });
  }
}

function private function_da345476f7b8f714() {
  namespace_e12fcbb77696544e::function_64400cb8ec45efe6();
}

function vote_think(var_a72d58395c8ee299, var_3faf858e79cd17bb, var_601a9be5417aec8c, var_6ed4c2d63a2ca333) {
  if(namespace_e12fcbb77696544e::function_932a27e677b1ce60(var_601a9be5417aec8c)) {
    return 0;
  }

  var_96264aea74e8fffa = namespace_e12fcbb77696544e::function_5b06e345046c1f58();
  var_4757d34809a7954c = namespace_e12fcbb77696544e::vote_think(var_a72d58395c8ee299, var_3faf858e79cd17bb, var_96264aea74e8fffa, level.var_fa5888e13888b19e, var_601a9be5417aec8c, var_6ed4c2d63a2ca333);
  return var_4757d34809a7954c ? var_4757d34809a7954c.b_passed : 0;
}

function function_5c5949cc5ae229a6(var_a72d58395c8ee299, var_3faf858e79cd17bb, var_979b8aae079e1413) {
  var_2ca1f5b2b79323fb = {
    #var_166907ebb0de0d4f: 0, #var_87e37f4965e851d0: &function_da345476f7b8f714, #var_6ed4c2d63a2ca333: undefined, #var_b72894a2aece4207: undefined, #var_6913e5bff1187f19: undefined, #var_979b8aae079e1413: var_979b8aae079e1413, #var_2ea773ffd7415068: 1, #var_ded4cfd9d642d093: 0, #var_bab8b3e8dd88b840: 0, #var_3c59fbf521628e8d: 0, #var_5b2ea08e3eb36908: 0, #var_eb81a73511f3a2d1: 0, #var_601a9be5417aec8c: undefined
  };
  var_4757d34809a7954c = namespace_e12fcbb77696544e::function_5877646ce75d19f5(var_a72d58395c8ee299, var_3faf858e79cd17bb, level.var_fa5888e13888b19e, var_2ca1f5b2b79323fb);
  return var_4757d34809a7954c;
}

function function_afd0b3ef3d310363(var_a72d58395c8ee299, var_3faf858e79cd17bb) {
  var_2ca1f5b2b79323fb = {
    #var_166907ebb0de0d4f: 0, #var_87e37f4965e851d0: &function_da345476f7b8f714, #var_6ed4c2d63a2ca333: undefined, #var_b72894a2aece4207: undefined, #var_6913e5bff1187f19: undefined, #var_979b8aae079e1413: 0, #var_2ea773ffd7415068: 0, #var_ded4cfd9d642d093: 0, #var_bab8b3e8dd88b840: 1, #var_3c59fbf521628e8d: 0, #var_5b2ea08e3eb36908: 0, #var_eb81a73511f3a2d1: 1, #var_601a9be5417aec8c: undefined
  };
  var_4757d34809a7954c = namespace_e12fcbb77696544e::function_5877646ce75d19f5(var_a72d58395c8ee299, var_3faf858e79cd17bb, level.var_fa5888e13888b19e, var_2ca1f5b2b79323fb);
  return var_4757d34809a7954c;
}

function function_c18b4d9b23790934(var_a72d58395c8ee299, var_3faf858e79cd17bb, var_601a9be5417aec8c, var_6ed4c2d63a2ca333, var_b72894a2aece4207, var_da6afd4eed7b415b, var_bf284adce0359502) {
  var_2ca1f5b2b79323fb = {
    #var_166907ebb0de0d4f: 0, #var_87e37f4965e851d0: &function_da345476f7b8f714, #var_6ed4c2d63a2ca333: var_6ed4c2d63a2ca333, #var_b72894a2aece4207: var_b72894a2aece4207, #var_6913e5bff1187f19: var_bf284adce0359502, #var_979b8aae079e1413: 0, #var_2ea773ffd7415068: 0, #var_ded4cfd9d642d093: 1, #var_bab8b3e8dd88b840: 0, #var_3c59fbf521628e8d: 1, #var_5b2ea08e3eb36908: var_da6afd4eed7b415b, #var_eb81a73511f3a2d1: 0, #var_601a9be5417aec8c: var_601a9be5417aec8c
  };
  var_4757d34809a7954c = namespace_e12fcbb77696544e::function_5877646ce75d19f5(var_a72d58395c8ee299, var_3faf858e79cd17bb, level.var_fa5888e13888b19e, var_2ca1f5b2b79323fb);
  return var_4757d34809a7954c;
}

function function_4cee1b2cda04b53c() {
  namespace_e12fcbb77696544e::function_8d3121fa204f0320(level.var_fa5888e13888b19e);
}

function function_7a70a4e0e16c14eb(var_4757d34809a7954c) {
  namespace_e12fcbb77696544e::function_5f3e7ae15b92c1a6(var_4757d34809a7954c, undefined, 0, 0);
}

function function_7f3e7223420b1ab4(var_4757d34809a7954c, var_ab5184cfea519870, var_bf284adce0359502) {
  namespace_e12fcbb77696544e::function_5f3e7ae15b92c1a6(var_4757d34809a7954c, undefined, var_ab5184cfea519870, var_bf284adce0359502);
}

function function_6f2fa8c4032fed5c(var_4757d34809a7954c) {
  namespace_e12fcbb77696544e::function_752a0cdea978e60e(var_4757d34809a7954c);
}

function function_18b8b1284f9cc97(var_4757d34809a7954c) {
  namespace_e12fcbb77696544e::function_ef294a79ae99e889(var_4757d34809a7954c);
}

function function_d35d5b5cb059d60(var_4757d34809a7954c, var_dc638735cb3aa17f) {
  namespace_e12fcbb77696544e::function_559077787377cc42(var_4757d34809a7954c, var_dc638735cb3aa17f);
}

function function_47a12c351658a3fc(var_4757d34809a7954c) {
  foreach(player in level.players) {
    if(namespace_e12fcbb77696544e::function_48e94cd3f360f966(var_4757d34809a7954c.var_c5d6516d6e3e76f0, player)) {
      var_dc638735cb3aa17f = arraycontains(var_4757d34809a7954c.var_926b5e4bfc8821e8, player);
      var_47f423505424e8d2 = var_dc638735cb3aa17f ? 1 : -1;
      var_fdb81b6fd15d75ce = var_dc638735cb3aa17f ? #"uin_cer_zm_squadvote_success" : #"uin_cer_zm_squadvote_fail";
      var_4757d34809a7954c.var_c5d6516d6e3e76f0 ZMSquadVote::function_f5b1a62012b1ebf7(player, var_47f423505424e8d2);
      var_4757d34809a7954c.var_c5d6516d6e3e76f0 ZMSquadVote::function_6a5a2737882a399d(player, var_47f423505424e8d2);
      player playlocalsound(var_fdb81b6fd15d75ce);
    }
  }
}

function function_eaa6dd445369ce09(var_4757d34809a7954c, n_delay) {
  namespace_e12fcbb77696544e::function_fd6d54427847bcfd(var_4757d34809a7954c, n_delay);
}

function createclientfontstring(text, font, fontscale) {
  fontelem = newclienthudelem(self);
  fontelem.elemtype = "font";
  fontelem.font = font;
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.color = (1, 1, 1);
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem hud_util::setparent(level.uiparent);
  fontelem.hidden = 0;
  fontelem.archived = 0;
  fontelem settext(text);
  return fontelem;
}

function createclientbar(color, width, height) {
  barelem = newclienthudelem(self);
  barelem.x = 0;
  barelem.y = 0;
  barelem.frac = 0;
  barelem.color = color;
  barelem.sort = -2;
  barelem.shader = "progress_bar_fill";
  barelem setshader("progress_bar_fill", width, height);
  barelem.hidden = 0;
  barelem.archived = 0;
  barelembg = newclienthudelem(self);
  barelembg.elemtype = "bar";
  barelembg.width = width;
  barelembg.height = height;
  barelembg.xoffset = 0;
  barelembg.yoffset = 0;
  barelembg.bar = barelem;
  barelembg.children = [];
  barelembg.sort = -3;
  barelembg.color = (0, 0, 0);
  barelembg.alpha = 0.5;
  barelembg hud_util::setparent(level.uiparent);
  barelembg setshader("progress_bar_bg", width + 4, height + 4);
  barelembg.hidden = 0;
  barelembg.archived = 0;
  return barelembg;
}

function function_aec7268a2a496d29() {
  level endon(#"game_ended");
  self endon(#"death");
  start_time = gettime();

  while(true) {
    var_4a804f3c73fbfeea = utility::function_6f5d2e1f1ff70482(gettime() - start_time) / 30;
    var_4a804f3c73fbfeea = clamp(var_4a804f3c73fbfeea, 0, 1);
    hud_util::updatebar(1 - var_4a804f3c73fbfeea);
    waitframe();
  }
}

function function_b8743f5a9219cf9b(original_pos, targetpos, var_521d025b303e59da, var_fcd1c04fd78692bc, var_45b9225d3dbef0f2, var_99dfa1bd6d86270a, var_bb08488146c540f, var_abb9bf56d9a02e67, var_c813105f9c7e6ffc, var_f071a0344c75277a) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"delete");
  self.angles = vectortoangles((0, 0, 1));
  waitframe();

  if(isDefined(var_521d025b303e59da) && level._effect[var_521d025b303e59da] != 0) {
    playFXOnTag(level._effect[var_521d025b303e59da], self, "tag_origin");
  }

  if(isDefined(var_abb9bf56d9a02e67) && var_abb9bf56d9a02e67.size >= 2) {
    self playSound(var_abb9bf56d9a02e67[0]);
    waitframe();
    self playLoopSound(var_abb9bf56d9a02e67[1]);
  }

  var_64344c2915be3ecc = var_99dfa1bd6d86270a ?? 1;
  wait var_64344c2915be3ecc;

  if(!isDefined(var_fcd1c04fd78692bc)) {
    var_fcd1c04fd78692bc = 100;
  }

  if(var_fcd1c04fd78692bc > 0) {
    self movez(var_fcd1c04fd78692bc, 1);
    self waittill(#"movedone");
  }

  if(!isDefined(var_45b9225d3dbef0f2)) {
    var_45b9225d3dbef0f2 = 0.02;
  }

  fly_speed = var_bb08488146c540f ?? 10;
  angles_blend = 0;

  while(isDefined(targetpos)) {
    if(isent(targetpos)) {
      v_destination = targetpos.origin;
    } else {
      v_destination = targetpos;
    }

    face_angles = vectortoangles(v_destination - self.origin);
    new_angles = anglelerpquatfrac(self.angles, face_angles, angles_blend);
    self.angles = new_angles;
    self.origin = anglesToForward(self.angles) * fly_speed + self.origin;

    if(angles_blend <= 1) {
      angles_blend += var_45b9225d3dbef0f2;
      angles_blend = clamp(angles_blend, 0, 1);
    }

    if(!isDefined(var_521d025b303e59da)) {
      sphere(self.origin, 10, (1, 1, 0), 0, 500);
    }

    dis = distancesquared(v_destination, self.origin);

    if(isDefined(var_c813105f9c7e6ffc)) {
      if(dis <= var_c813105f9c7e6ffc) {
        break;
      }
    } else if(dis <= 100) {
      break;
    }

    waitframe();
  }

  sphere(self.origin, 15, (1, 0, 0), 0, 500);

  self notify(#"curve_done");
  level utility::flag_set("curve_done");

  if(isDefined(var_abb9bf56d9a02e67) && var_abb9bf56d9a02e67.size >= 3) {
    self playSound(var_abb9bf56d9a02e67[2]);
    waitframe();
    self stoploopsound();
  }

  waitframe();

  if(!isDefined(var_f071a0344c75277a)) {
    var_f071a0344c75277a = 1;
  }

  if(isDefined(self) && var_f071a0344c75277a) {
    self delete();
  }
}

function free_zombies(number) {
  ais = getaiarray("team_two_hundred");

  if(ais.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390 - number - 2) {
    i = 0;

    foreach(ai in ais) {
      ai.var_a13bed1ac47e1b2c = 1;
      ai.no_powerups = 1;
      ai.nocorpse = 1;
      ai.no_powerups = 1;
      ai val::set("zm_quest", "ignore_cleanup", 1);
      ai.var_772c1d46c61305f8 = 1;
      ai.var_a13bed1ac47e1b2c = 1;
      ai kill();
      i++;

      if(i >= number) {
        break;
      }
    }
  }
}

function function_765655c7699f9fb7() {
  level.var_654073823a58b613 = undefined;
  level.var_876df33c4d1c4f08 = undefined;
}

function function_fe2a9a31ab8fbcab(var_9e41dd30435985b7) {
  level.var_654073823a58b613 = &function_b75cbf51b5e2bbb0;
  level.var_876df33c4d1c4f08 = var_9e41dd30435985b7;
}

function function_b75cbf51b5e2bbb0() {
  var_28dfa6f197d4d46a = zone_manager::function_90e5c3e2272b0130(self.origin + (0, 0, 32));

  if(isDefined(var_28dfa6f197d4d46a)) {
    var_54e21d144b3cd4d3 = var_28dfa6f197d4d46a.zone_name;
  }

  var_d741aeceea421b0e = utility::getStructArray("player_respawn_point", "targetname");
  var_7d2a636b261c6545 = [];

  foreach(var_1e4139ca72a33905 in var_d741aeceea421b0e) {
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_1e4139ca72a33905.origin);

    if(isDefined(var_8c4fe62d01999d1e) && isDefined(var_54e21d144b3cd4d3) && !arraycontains(level.var_876df33c4d1c4f08, var_8c4fe62d01999d1e.zone_name)) {
      continue;
    }

    if(zone_manager::function_65305a611c6226d9(var_1e4139ca72a33905.origin)) {
      var_7d2a636b261c6545[var_7d2a636b261c6545.size] = var_1e4139ca72a33905;
    }
  }

  var_a87104a582b02a9e = undefined;

  if(var_7d2a636b261c6545.size > 0) {
    var_ba4504ab9b6e7a9a = utility::array_random(var_7d2a636b261c6545);
    var_aa9244ac3dd1149 = utility::getStructArray(var_ba4504ab9b6e7a9a.target, "targetname");
    var_c4dbda4969a702ac = self getentitynumber();
    var_a87104a582b02a9e = var_aa9244ac3dd1149[var_c4dbda4969a702ac];
  }

  return var_a87104a582b02a9e;
}

function disable_specific_player_bgb(var_94d1ab5da995e573) {
  if(var_94d1ab5da995e573) {
    val::set("disable_specific_player_bgb", "allow_scripted_bgb_use", 0);
    return;
  }

  val::reset_all("disable_specific_player_bgb");
}

function function_d7216beb89a22329() {
  level.var_eeb6ebe322e71cd1 = 1;
}

function function_d04a18ed4295a8cd() {
  level.var_eeb6ebe322e71cd1 = undefined;
}

function function_7d75aa8ca4d23fd() {
  level.var_2fb58637e118b8bd = &function_257b383ff3e70ec6;
}

function function_257b383ff3e70ec6(params) {
  return false;
}

function function_d51b7a8bcd03969a() {
  level.var_2fb58637e118b8bd = undefined;
}

function function_da39c1540a4b44fe(aitype) {
  n_count = 0;
  zombies = getaiarray("team_two_hundred");

  foreach(zombie in zombies) {
    if(zombie.subclass == aitype) {
      n_count++;
    }
  }

  return n_count;
}

function function_3477750f338de598(s_destination, var_c54821a59d3114eb, var_aea95e51f67d6dc1 = 1, var_2618c0603ec357a0 = 0.25) {
  if(getdvarint(@ "hash_24ce4359896128f", 0)) {
    var_6f6ef2f852a7b756 = function_5df636f8e334ab81(s_destination);
    return var_6f6ef2f852a7b756;
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_adc80aa6cf639396();

      if(var_aea95e51f67d6dc1) {
        level thread game_utility::fadetoblackforplayerkeepui(player, 1, var_2618c0603ec357a0);
      }
    }
  }

  wait 0.25;

  if(isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_41e82ca9c2b4c55a = 1;
    level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
    return 1;
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = var_c54821a59d3114eb;
  var_4757d34809a7954c = function_5c5949cc5ae229a6(undefined, var_3faf858e79cd17bb, 1);

  if(var_4757d34809a7954c.var_926b5e4bfc8821e8.size == level.players.size) {
    level callback::callback("zm_exfil_success");
    level.var_41e82ca9c2b4c55a = 1;
    zm_exfil::function_8f261015e4f861ae(1);

    if(var_aea95e51f67d6dc1) {
      foreach(player in level.players) {
        level utility::delaythreadendon(0.25, "disconnect", &game_utility::fadetoblackforplayerkeepui, player, 0, 0.25);
      }

      wait 0.5;
    }

    level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
    return 1;
  }

  if(var_4757d34809a7954c.var_4b22ddfba3fd431f.size > 0) {
    foreach(player in level.players) {
      if(player.var_ed9be6e0aa7daf4d) {
        var_4757d34809a7954c.var_926b5e4bfc8821e8 = arrayremove(var_4757d34809a7954c.var_926b5e4bfc8821e8, player);
        var_4757d34809a7954c.var_4b22ddfba3fd431f = arraycombineunique(var_4757d34809a7954c.var_4b22ddfba3fd431f, [player]);
        player.var_ed9be6e0aa7daf4d = undefined;
      }
    }
  }

  foreach(player in level.players) {
    if(isDefined(player) && arraycontains(var_4757d34809a7954c.var_926b5e4bfc8821e8, player) && !player ishost()) {
      player thread function_23e1a6e7fe7093f5();
      continue;
    }

    player thread function_e14af363c6e9d5b7(s_destination, var_aea95e51f67d6dc1, var_2618c0603ec357a0);
  }

  return 0;
}

function private function_adc80aa6cf639396() {
  val::set("quest_final_exfil", "allow_movement", 0);
  val::set("quest_final_exfil", "killstreaks", 0);
  val::set("quest_final_exfil", "freezecontrols_allowlook", 1);
  val::set("quest_final_exfil", "ignoreme", 1);
  val::set("quest_final_exfil", "fire", 0);
  val::set("quest_final_exfil", "show_hud", 0);
  val::set("quest_final_exfil", "allow_jump", 0);
  val::set("quest_final_exfil", "allow_battlechatter_vo", 0);
}

function function_5df636f8e334ab81(s_destination, var_ee932a8fa83775e0 = 0) {
  if(utility::flag("zm_vote_active") || utility::flag("exfil_active")) {
    return false;
  }

  utility::flag_set("zm_vote_active");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_adc80aa6cf639396();
      level thread game_utility::fadetoblackforplayerkeepui(player, 1, 0.25);
    }
  }

  wait 0.25;
  var_a68d8c6d03bd08a4 = 1;

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    var_4757d34809a7954c = function_21310dadbeead810();
    var_a68d8c6d03bd08a4 = var_4757d34809a7954c.var_4b22ddfba3fd431f.size == level.players.size;
  }

  if(var_a68d8c6d03bd08a4 && !var_ee932a8fa83775e0) {
    level.var_41e82ca9c2b4c55a = 1;

    foreach(player in level.players) {
      player setclientomnvar("ui_zm_mq_complete", 1);
    }

    zm_exfil::function_8f261015e4f861ae(1);

    foreach(player in level.players) {
      level utility::delaythreadendon(0.25, "disconnect", &game_utility::fadetoblackforplayerkeepui, player, 0, 0.25);
    }

    wait 0.5;
    level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
    utility::flag_clear("zm_vote_active");
    level callback::callback("zm_exfil_success");
    return true;
  }

  if(var_4757d34809a7954c.var_926b5e4bfc8821e8.size > 0) {
    foreach(player in level.players) {
      if(player.var_ed9be6e0aa7daf4d) {
        var_4757d34809a7954c.var_4b22ddfba3fd431f = arrayremove(var_4757d34809a7954c.var_4b22ddfba3fd431f, player);
        var_4757d34809a7954c.var_926b5e4bfc8821e8 = arraycombineunique(var_4757d34809a7954c.var_926b5e4bfc8821e8, [player]);
        player.var_ed9be6e0aa7daf4d = undefined;
      }
    }
  }

  foreach(player in level.players) {
    if(level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::is_open(player)) {
      level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::close(player);
    }
  }

  foreach(player in var_4757d34809a7954c.var_926b5e4bfc8821e8) {
    player thread function_e14af363c6e9d5b7(s_destination, 1, 0);
  }

  foreach(player in var_4757d34809a7954c.var_4b22ddfba3fd431f) {
    player thread function_23e1a6e7fe7093f5(var_ee932a8fa83775e0);
  }

  utility::flag_clear("zm_vote_active");
  return false;
}

function private function_21310dadbeead810(var_aea95e51f67d6dc1, var_2618c0603ec357a0) {
  var_4757d34809a7954c = {
    #var_4b22ddfba3fd431f: [], #var_926b5e4bfc8821e8: []
  };

  foreach(player in level.players) {
    player thread function_5b241be79c9b7056(var_4757d34809a7954c);
  }

  n_timeout = 30;

  while(n_timeout > 0) {
    var_4757d34809a7954c.var_926b5e4bfc8821e8 = function_5713d46873b29625(var_4757d34809a7954c.var_926b5e4bfc8821e8);
    var_4757d34809a7954c.var_4b22ddfba3fd431f = function_5713d46873b29625(var_4757d34809a7954c.var_4b22ddfba3fd431f);
    var_b5516552410101c9 = var_4757d34809a7954c.var_926b5e4bfc8821e8.size + var_4757d34809a7954c.var_4b22ddfba3fd431f.size;

    if(var_b5516552410101c9 >= level.players.size) {
      break;
    }

    wait 0.5;
    n_timeout -= 0.5;
  }

  if(n_timeout <= 0) {
    level notify(#"hash_c1d3db4322e3170d");
  }

  foreach(player in level.players) {
    if(!arraycontains(var_4757d34809a7954c.var_926b5e4bfc8821e8, player) && !arraycontains(var_4757d34809a7954c.var_4b22ddfba3fd431f, player)) {
      var_4757d34809a7954c.var_4b22ddfba3fd431f[var_4757d34809a7954c.var_4b22ddfba3fd431f.size] = player;
    }
  }

  return var_4757d34809a7954c;
}

function private function_5b241be79c9b7056(var_4757d34809a7954c) {
  level endon(#"hash_c1d3db4322e3170d");
  self endon(#"disconnect");

  if(!level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::is_open(self)) {
    level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::open(self);
  }

  if(isbot(self) && isalive(self) && self.sessionstate == "playing") {
    wait getdvarint(@ "hash_b4e387faf907c31f", 4);

    if(getdvarint(@ "hash_6e8b31590c83b6", 0)) {
      msg = "ui_zm_quest_continue_playing";
    } else {
      msg = "ui_zm_quest_finish_playing";
    }
  } else if(!isbot(self) && isalive(self) && self.sessionstate == "playing") {
    while(true) {
      self waittill(#"luinotifyserver", result, value);

      if(value == self getentitynumber()) {
        if(result == "ui_zm_quest_continue_playing") {
          msg = "ui_zm_quest_continue_playing";
          break;
        }

        if(result == "ui_zm_quest_finish_playing") {
          msg = "ui_zm_quest_finish_playing";
          break;
        }
      }
    }
  } else {
    msg = "ui_zm_quest_finish_playing";
    self.var_ed9be6e0aa7daf4d = 1;
  }

  if(level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::is_open(self)) {
    level.var_ac69b2dd43dca6f8 ZMQuestContinuePlayingScreen::close(self);
  }

  if(!isDefined(msg)) {
    return false;
  }

  if(msg == "ui_zm_quest_continue_playing") {
    self playlocalsound("uin_cer_zm_squadvote_accept");
    var_4757d34809a7954c.var_926b5e4bfc8821e8[var_4757d34809a7954c.var_926b5e4bfc8821e8.size] = self;
    return true;
  } else if(msg == "ui_zm_quest_finish_playing") {
    self playlocalsound("uin_cer_zm_squadvote_decline");
    var_4757d34809a7954c.var_4b22ddfba3fd431f[var_4757d34809a7954c.var_4b22ddfba3fd431f.size] = self;
    return false;
  }

  return false;
}

function private function_23e1a6e7fe7093f5(var_ee932a8fa83775e0 = 0) {
  self endon(#"disconnect");
  level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.25);
  val::reset_all("quest_final_exfil");

  if(var_ee932a8fa83775e0 || self ishost()) {
    return;
  }

  spawnpoint = spawnStruct();
  spawnpoint.origin = self.exfilpos;
  spawnpoint.angles = self.angles;
  playerlogic::removefromalivecount(1);
  teams::validatealivecount("extract", self.team, self);
  thread playerlogic::spawnspectator(spawnpoint.origin, spawnpoint.angles, 1);
  self freezecontrols(1);
  self playerhide();
  self setclientdvar(@ "ui_opensummary", 1);
  namespace_2c0a06b7d96890b6::function_f8889f49a761d327(self);
  namespace_2c0a06b7d96890b6::function_aef8211f6eecb301(self);
  self setclientomnvar("ui_zm_mq_complete", 1);
  self setclientomnvar("post_game_state", 5);
  thread hud_message::teamoutcomenotify(self.team, 0, game["end_reason"]["objective_completed"]);
  wait 5;
  kick(self getentitynumber(), &"exe/playerkicked_extracted");
}

function private function_e14af363c6e9d5b7(s_destination, var_aea95e51f67d6dc1, var_2618c0603ec357a0) {
  self endon(#"disconnect");
  val::reset_all("quest_final_exfil");

  if(!isalive(self) || self.sessionstate == "spectator") {
    self.var_14955bc056bab547 = 1;
    thread playerlogic::spawnclient();
  } else if(self.inlaststand) {
    thread laststand::exit("last_stand_self_revive");
  }

  if(var_aea95e51f67d6dc1) {
    level utility::delaythread(0.5, &game_utility::fadetoblackforplayerkeepui, self, 0, 0.25);
  }

  while(!isalive(self) || self.sessionstate == "spectator") {
    waitframe();
  }

  if(isDefined(s_destination)) {
    level thread zm_fasttravel::function_cbb08198e7c84adf(s_destination, self, undefined, undefined, var_2618c0603ec357a0);
  }

  self setclientdvar(@ "ui_opensummary", 1);
}

function function_8a9e1480fc21c85b(var_4757d34809a7954c) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 = createclientfontstring("<dev string:x285>", "<dev string:x543>", 1);
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 hud_util::setpoint("<dev string:x54b>", "<dev string:x54b>", 20, 75);
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 endon(#"death");

  while(true) {
    if(isDefined(var_4757d34809a7954c.var_70ccda55220ce097)) {
      self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 setdevtext("<dev string:x550>" + var_4757d34809a7954c.var_70ccda55220ce097 + "<dev string:x556>");
    }

    wait 0.1;
  }
}

function function_97dffdc4f7e787fe(var_77585a99f124122f, var_13dd6ed97b00e2af, original_position, radius, var_d69b33c803d79f0a, var_5db89d8aea223286, var_6f475b14d1efae74, var_4f8258f941f93bfd, var_a5152c5330adb9e3, var_9a82727d3eb14e2e, var_1ef9bf2210b88ae0) {
  level endon(#"game_ended");

  if(!isDefined(var_9a82727d3eb14e2e)) {
    var_9a82727d3eb14e2e = 1;
  }

  if(isDefined(var_13dd6ed97b00e2af)) {
    var_598ad2fd717179ca = [];

    foreach(player in level.players) {
      zone = player zone_manager::get_current_zone();
      var_51a1bd2599589421 = isDefined(zone) && (isarray(var_13dd6ed97b00e2af) && arraycontains(var_13dd6ed97b00e2af, zone.zone_name) || !isarray(var_13dd6ed97b00e2af) && zone.zone_name == var_13dd6ed97b00e2af);

      if(var_51a1bd2599589421) {
        var_598ad2fd717179ca[var_598ad2fd717179ca.size] = player;

        if(!var_5db89d8aea223286) {
          if(!var_a5152c5330adb9e3) {
            player playsoundevent(%"sndevent_powerup_nuke");
          }

          player thread function_9983e3b5a8247550(0.3, 1);
        }
      }
    }

    if(!var_5db89d8aea223286) {
      wait var_9a82727d3eb14e2e;
    }
  } else if(!var_5db89d8aea223286) {
    foreach(player in level.players) {
      if(!var_a5152c5330adb9e3) {
        player playsoundevent(%"sndevent_powerup_nuke");
      }
    }

    function_dde171cfa89fecfa(0.3, 1);
  }

  foreach(player in level.players) {
    player val::set("cleanup_player_protection", "damage", 0);
  }

  wait 0.5;
  var_3b8ce4aed8a00de7 = [];
  zombies = [];
  var_50fe4df5540f411a = zm_utility::function_90d4623569c6a861();

  if(var_4f8258f941f93bfd && isDefined(var_13dd6ed97b00e2af)) {
    foreach(zombie in var_50fe4df5540f411a) {
      var_fcfdf618eb360431 = zombie zone_manager::get_current_zone();

      if(isDefined(var_fcfdf618eb360431) && (isarray(var_13dd6ed97b00e2af) && arraycontains(var_13dd6ed97b00e2af, var_fcfdf618eb360431.zone_name) || !isarray(var_13dd6ed97b00e2af) && var_13dd6ed97b00e2af == var_fcfdf618eb360431.zone_name)) {
        zombies[zombies.size] = zombie;
      }
    }
  } else if(isDefined(original_position) && isDefined(radius)) {
    var_7cc7e11b20d44d7c = getaiarrayinradius(original_position, radius, "team_two_hundred");

    foreach(var_915257d4b1251540 in var_7cc7e11b20d44d7c) {
      if(arraycontains(var_50fe4df5540f411a, var_915257d4b1251540)) {
        zombies[zombies.size] = var_915257d4b1251540;
      }
    }
  } else {
    zombies = zm_utility::function_90d4623569c6a861();
  }

  zombies = utility::array_removedead_or_dying(zombies);

  foreach(zombie in zombies) {
    if(isDefined(var_13dd6ed97b00e2af) && !zombie.b_ignore_cleanup) {
      zone_name = zone_manager::function_ac62281be3d43322(zombie.origin);

      if(zone_name) {
        var_9180f9c7d87e2236 = isarray(var_13dd6ed97b00e2af) && arraycontains(var_13dd6ed97b00e2af, zone_name) || !isarray(var_13dd6ed97b00e2af) && zone_name == var_13dd6ed97b00e2af;

        if(var_9180f9c7d87e2236) {
          var_3b8ce4aed8a00de7[var_3b8ce4aed8a00de7.size] = zombie;
          zombie.var_a13bed1ac47e1b2c = 1;
        }
      }

      continue;
    }

    if(var_6f475b14d1efae74) {
      var_3b8ce4aed8a00de7[var_3b8ce4aed8a00de7.size] = zombie;
      zombie.var_a13bed1ac47e1b2c = 1;
      continue;
    }

    if(!zombie.b_ignore_cleanup) {
      var_3b8ce4aed8a00de7[var_3b8ce4aed8a00de7.size] = zombie;
      zombie.var_a13bed1ac47e1b2c = 1;
    }
  }

  if(var_d69b33c803d79f0a) {
    cleanup_func = var_77585a99f124122f ? undefined : &function_f98c783a2e11dde3;

    foreach(player in level.players) {
      if(isalive(player)) {
        player thread nuke::function_6c5906115e825d8f(player.origin, var_3b8ce4aed8a00de7, "nuke", 1, cleanup_func);
        break;
      }
    }
  } else {
    foreach(zombie in var_3b8ce4aed8a00de7) {
      if(var_1ef9bf2210b88ae0) {
        zombie.full_gib = 1;
        zombie.forceannihilate = 1;
      }

      if((zombie.aicategory == "elite" || zombie.aicategory == "hvt") && !var_77585a99f124122f && !var_6f475b14d1efae74) {
        if(!zombie zm_cleanup_manager::function_e7f55a272f7de788()) {
          if(!zombie.ignore_enemy_count) {
            zombie zm_cleanup_manager::function_dd62e2042418b7e5();
          }

          zombie kill();
        }

        continue;
      }

      if(!var_77585a99f124122f && !zombie.ignore_enemy_count) {
        zombie zm_cleanup_manager::function_dd62e2042418b7e5();
      }

      zombie kill();
    }

    removeallcorpses();
  }

  wait var_9a82727d3eb14e2e;

  if(isDefined(var_13dd6ed97b00e2af) && isDefined(var_598ad2fd717179ca)) {
    if(!var_5db89d8aea223286) {
      foreach(player in var_598ad2fd717179ca) {
        player thread function_edeaa43aa04b462b(0.5);
      }
    }
  } else if(!var_5db89d8aea223286) {
    function_6d1da30199c231db(0.5);
  }

  foreach(player in level.players) {
    player val::reset_all("cleanup_player_protection");
  }
}

function private function_f98c783a2e11dde3(zombie) {
  if(!zombie.ignore_enemy_count) {
    zombie zm_cleanup_manager::function_dd62e2042418b7e5();
  }
}

function function_dde171cfa89fecfa(var_24c3037417857a23, n_target_alpha) {
  if(isDefined(level.var_893a22cc81088643)) {
    return;
  }

  level.var_893a22cc81088643 = newhudelem(self);
  level.var_893a22cc81088643.x = 0;
  level.var_893a22cc81088643.y = 0;
  level.var_893a22cc81088643 setshader("white", 640, 480);
  level.var_893a22cc81088643.alignx = "left";
  level.var_893a22cc81088643.aligny = "top";
  level.var_893a22cc81088643.sort = 1;
  level.var_893a22cc81088643.horzalign = "fullscreen";
  level.var_893a22cc81088643.vertalign = "fullscreen";
  level.var_893a22cc81088643.alpha = 0;
  level.var_893a22cc81088643.foreground = 1;
  level.var_893a22cc81088643.archived = 0;
  screen_alpha = 0;
  rate = float(n_target_alpha) / float(var_24c3037417857a23 * 100);

  while(true) {
    screen_alpha += rate;
    function_3a3937eca3559f35(screen_alpha);

    if(screen_alpha >= n_target_alpha) {
      break;
    }

    wait 0.01;
  }
}

function function_9983e3b5a8247550(var_24c3037417857a23, n_target_alpha) {
  self endon(#"disconnect");

  if(isDefined(self.var_893a22cc81088643)) {
    while(isDefined(self.var_893a22cc81088643)) {
      wait 0.5;
    }

    level utility::flag_set("player_" + self getentitynumber() + "_screen_flashed");
    return;
  }

  self.var_893a22cc81088643 = newclienthudelem(self);
  self.var_893a22cc81088643.x = 0;
  self.var_893a22cc81088643.y = 0;
  self.var_893a22cc81088643 setshader("white", 640, 480);
  self.var_893a22cc81088643.alignx = "left";
  self.var_893a22cc81088643.aligny = "top";
  self.var_893a22cc81088643.sort = 1;
  self.var_893a22cc81088643.horzalign = "fullscreen";
  self.var_893a22cc81088643.vertalign = "fullscreen";
  self.var_893a22cc81088643.alpha = 0;
  self.var_893a22cc81088643.foreground = 1;
  self.var_893a22cc81088643.archived = 0;
  screen_alpha = 0;
  rate = float(n_target_alpha) / float(var_24c3037417857a23 * 100);

  while(true) {
    screen_alpha += rate;
    function_743203d27737e1bd(screen_alpha);

    if(screen_alpha >= n_target_alpha) {
      break;
    }

    wait 0.01;
  }

  level utility::flag_set("player_" + self getentitynumber() + "_screen_flashed");
}

function function_6d1da30199c231db(var_24c3037417857a23) {
  if(!isDefined(self.var_893a22cc81088643)) {
    return;
  }

  screen_alpha = self.var_893a22cc81088643.alpha;
  rate = float(screen_alpha) / float(var_24c3037417857a23 * 100);

  while(true) {
    screen_alpha -= rate;
    function_3a3937eca3559f35(screen_alpha);
    wait 0.01;

    if(screen_alpha <= 0) {
      break;
    }
  }

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function function_edeaa43aa04b462b(var_24c3037417857a23) {
  if(!isDefined(self.var_893a22cc81088643)) {
    return;
  }

  screen_alpha = self.var_893a22cc81088643.alpha;
  rate = float(screen_alpha) / float(var_24c3037417857a23 * 100);

  while(true) {
    screen_alpha -= rate;
    function_743203d27737e1bd(screen_alpha);
    wait 0.01;

    if(screen_alpha <= 0) {
      break;
    }
  }

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function function_3a3937eca3559f35(screen_alpha) {
  if(isDefined(level.var_893a22cc81088643)) {
    level.var_893a22cc81088643.alpha = clamp(screen_alpha, 0, 1);
  }
}

function private function_743203d27737e1bd(screen_alpha) {
  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643.alpha = clamp(screen_alpha, 0, 1);
  }
}

function function_80483728d5b044a2(time, var_1488d5b0b0d8e0ea, var_729454fe9e5036be, var_42f4561b3067cd42) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(var_1488d5b0b0d8e0ea)) {
    var_1488d5b0b0d8e0ea = 0.3;
  }

  if(!isDefined(var_729454fe9e5036be)) {
    var_729454fe9e5036be = 1000;
  }

  if(!isDefined(var_42f4561b3067cd42)) {
    var_42f4561b3067cd42 = "damage_light";
  }

  start_time = gettime();

  while(true) {
    lasttime = utility::function_6f5d2e1f1ff70482(gettime() - start_time);
    self earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, self.origin, var_729454fe9e5036be);
    self playRumbleOnEntity(var_42f4561b3067cd42);

    if(lasttime > time) {
      break;
    }

    wait 0.1;
  }
}

function function_7a193b5cd4ce0202(var_1488d5b0b0d8e0ea, var_729454fe9e5036be, var_42f4561b3067cd42) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_61c7ae053b86357c");

  if(!isDefined(var_1488d5b0b0d8e0ea)) {
    var_1488d5b0b0d8e0ea = 0.3;
  }

  if(!isDefined(var_729454fe9e5036be)) {
    var_729454fe9e5036be = 1000;
  }

  if(!isDefined(var_42f4561b3067cd42)) {
    var_42f4561b3067cd42 = "damage_light";
  }

  while(true) {
    self earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, self.origin, var_729454fe9e5036be);
    self playRumbleOnEntity(var_42f4561b3067cd42);
    wait 0.1;
  }
}

function function_6c4de661b29fc88c(var_1488d5b0b0d8e0ea, var_729454fe9e5036be, var_42f4561b3067cd42) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_61c7ae053b86357c");

  if(!isDefined(var_1488d5b0b0d8e0ea)) {
    var_1488d5b0b0d8e0ea = 0.3;
  }

  if(!isDefined(var_729454fe9e5036be)) {
    var_729454fe9e5036be = 1000;
  }

  if(!isDefined(var_42f4561b3067cd42)) {
    var_42f4561b3067cd42 = "damage_light";
  }

  while(true) {
    earthquake(var_1488d5b0b0d8e0ea, 0.1, self.origin, var_729454fe9e5036be);
    self playRumbleOnEntity(var_42f4561b3067cd42);
    wait 0.1;
  }
}

function function_8ae84a0e3ff864b0() {
  self notify(#"hash_61c7ae053b86357c");
}

function function_c83051c4765753ac(var_5426e2431ef7390) {
  zombie_utils::function_b9f07a39b299f9d6(var_5426e2431ef7390);

  if(self.subclass == "zombie_base" || self.subclass == "zombie_base_armored_heavy" || self.subclass == "zombie_parasite" || self.subclass == "zombie_vermin") {
    self.kiastring = #"zombie_kia_mission_kill";
  } else if(self.subclass == "zombie_mangler" || self.subclass == "zombie_mimic") {
    self.kiastring = #"zombie_kia_mission_kill_special";
  } else if(self.subclass == "zombie_amalgam_nathan") {
    self.kiastring = #"hash_d2704e3006365d6";
  } else {
    self.kiastring = #"zombie_kia_mission_kill_elite";
  }

  self.no_powerups = 1;
  self.var_7ee152b43c7188e1 = 1;
}

function function_d1ab96f924ba75f4(dis_check, var_c6317c958fe750a3 = 0) {
  level endon(#"game_ended");
  var_4dcff7b91f7ed893 = 0;

  while(true) {
    foreach(player in level.players) {
      dis = distancesquared(player.origin, self.origin);

      if(dis < squared(dis_check) && abs(player.origin[2] - self.origin[2]) < 20) {
        if(var_c6317c958fe750a3) {
          view_pos = player getEye();
          view_forward = anglesToForward(player getplayerangles());
          normal = vectorNormalize(self.origin - view_pos);
          dot = vectordot(view_forward, normal);

          if(dot > 0.7) {
            var_4dcff7b91f7ed893 = 1;
            break;
          }
        } else {
          var_4dcff7b91f7ed893 = 1;
        }

        break;
      }
    }

    if(var_4dcff7b91f7ed893) {
      break;
    }

    quest_throttle_wait();
  }
}

function function_86087eb932daecb9(dis_check) {
  level endon(#"game_ended");
  var_4dcff7b91f7ed893 = 0;

  while(true) {
    foreach(player in level.players) {
      dis = distancesquared((player.origin[0], player.origin[1], 0), (self.origin[0], self.origin[1], 0));

      if(dis < squared(dis_check)) {
        var_4dcff7b91f7ed893 = 1;
        break;
      }
    }

    if(var_4dcff7b91f7ed893) {
      break;
    }

    quest_throttle_wait();
  }
}

function function_55725a808ca55e5a(dis_check, var_4c4cef69bd88cd0d, var_31688a0f3073df86) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_23483437d9201194");
  var_5dfe03e530764070 = gettime();

  if(!isDefined(var_31688a0f3073df86)) {
    var_31688a0f3073df86 = 0;
  }

  while(true) {
    var_842919df9303931f = function_c003bcea47ed77fe(dis_check, var_4c4cef69bd88cd0d);

    if(!var_842919df9303931f) {
      var_5dfe03e530764070 = gettime();
    } else if(gettime() - var_5dfe03e530764070 > utility::function_4b74c15943231980(var_31688a0f3073df86)) {
      break;
    }

    wait 0.1;
  }
}

function function_124b24d6d500ae55(dis_check, var_4c4cef69bd88cd0d) {
  level endon(#"game_ended");
  self endon(#"hash_c77e7f75ec06d7bb");
  var_842919df9303931f = 0;

  while(true) {
    var_842919df9303931f = function_c003bcea47ed77fe(dis_check, var_4c4cef69bd88cd0d);

    if(var_842919df9303931f) {
      break;
    }

    wait 0.1;
  }
}

function function_c003bcea47ed77fe(dis_check, var_4c4cef69bd88cd0d) {
  foreach(player in level.players) {
    view_pos = player getEye();
    view_forward = anglesToForward(player getplayerangles());
    normal = vectorNormalize(self.origin - view_pos);
    dot = vectordot(view_forward, normal);
    dis = distancesquared(self.origin, player.origin);

    if(dis < squared(dis_check)) {
      if(!var_4c4cef69bd88cd0d) {
        if(dot > 0.7) {
          return true;
        }

        continue;
      }

      return true;
    }
  }

  return false;
}

function function_75b5ce2a6ca0c943(ai_type, a_spawn_pos, var_9457e9e31482056a, var_d1b27b9c8339e71e, dis, b_ignore_cleanup, var_6c4d9c2b169872fe, var_4f2c524e01fc8c35 = 0) {
  level endon(#"game_ended");

  if(!isDefined(b_ignore_cleanup)) {
    b_ignore_cleanup = 1;
  }

  var_11b929f53440cb1 = var_6c4d9c2b169872fe ?? zm_round_logic::function_c00961f92fc28240();

  if(!isarray(a_spawn_pos)) {
    a_spawn_pos = [a_spawn_pos];
  }

  zombies = [];
  i = 0;

  while(i < var_9457e9e31482056a) {
    spawn_pos = utility::array_random(a_spawn_pos);

    if(isvector(spawn_pos)) {
      zombie = agent_manager::spawn_agent(ai_type, spawn_pos, (0, 0, 0), "team_two_hundred");
    } else {
      zombie = agent_manager::spawn_agent(ai_type, spawn_pos.origin, (0, 0, 0), "team_two_hundred");
    }

    if(isDefined(zombie)) {
      zombie.no_powerups = 1;
      zombie val::set("zm_quest_spawn", "ignore_cleanup", b_ignore_cleanup);
      zombie.ignore_enemy_count = 1;
      zombie.var_772c1d46c61305f8 = 1;
      zombie.var_825b17c932865df = 1;
      zombie.b_ignore_cleanup = 1;
      zombie.var_a13bed1ac47e1b2c = 1;

      if(zombie.aicategory == "normal") {
        zombie.kiastring = #"zombie_kia_mission_kill";
      } else if(zombie.aicategory == "special") {
        zombie.kiastring = #"zombie_kia_mission_kill_special";
      } else {
        zombie.kiastring = #"zombie_kia_mission_kill_elite";
      }

      zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "zm_quest", 6);
      zombie zombie_utils::function_b9f07a39b299f9d6(var_11b929f53440cb1);

      if(isstruct(spawn_pos) && isDefined(spawn_pos.script_animation)) {
        zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawn_pos);
      }

      i++;

      if(var_d1b27b9c8339e71e) {
        if(!isDefined(self.var_89948a2f26214de8)) {
          self.var_89948a2f26214de8 = [];
        }

        self.var_89948a2f26214de8[self.var_89948a2f26214de8.size] = zombie;
        zombie.ignoreall = 1;
      }

      zombies[zombies.size] = zombie;
    }

    if(!var_4f2c524e01fc8c35) {
      wait randomfloatrange(0.5, 2);
      continue;
    }

    waitframe();
  }

  if(var_d1b27b9c8339e71e) {
    thread function_f9b05facec4e4603(dis);
  }

  return zombies;
}

function function_f9b05facec4e4603(dis) {
  level endon(#"game_ended");
  function_124b24d6d500ae55(1500, 1);

  foreach(zombie in self.var_89948a2f26214de8) {
    if(isalive(zombie)) {
      zombie.ignoreall = 0;
    }
  }
}

function function_91f9590e98d57ff6(org_or_ent, use_callback, var_b2107da793be51f7, var_dd642e56f6f6882d) {
  var_45b620bc30783968 = undefined;

  if(isvector(org_or_ent)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent);
  } else if(isvector(org_or_ent.origin)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent.origin);
  }

  if(!isDefined(var_45b620bc30783968)) {
    print("<dev string:x56b>");
    return;
  }

  if(!isDefined(var_dd642e56f6f6882d)) {
    var_dd642e56f6f6882d = "small";
  }

  var_45b620bc30783968 utility::function_7c10ea82c1e305b8("base", var_dd642e56f6f6882d);

  if(isfunction(var_b2107da793be51f7)) {
    var_45b620bc30783968 interaction::function_316e9b54139e4683(var_b2107da793be51f7);
  }

  if(isfunction(use_callback)) {
    var_45b620bc30783968 = interaction::function_2558ae94964fd952(var_45b620bc30783968, use_callback);
  }

  return var_45b620bc30783968;
}

function function_9170db4686f796e2() {
  if(!isDefined(self)) {
    return;
  }

  self freescriptable();
}

function function_33e20bfbb976c774(var_87886397e909c08b) {
  level endon(#"game_ended");

  if(isDefined(var_87886397e909c08b) && !isarray(var_87886397e909c08b)) {
    var_87886397e909c08b = [var_87886397e909c08b];
  }

  foreach(player in level.players) {
    var_4da5727bb43d2c48 = player zone_manager::get_current_zone();

    if(isDefined(var_4da5727bb43d2c48)) {
      zone_name = zone_manager::function_2bcd755aabfd3cad(var_4da5727bb43d2c48);

      if(arraycontains(var_87886397e909c08b, zone_name)) {
        return true;
      }
    }
  }

  return false;
}

function function_823ee6000b6e1947(var_8d885b4aed0bef01) {
  level endon(#"game_ended");

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_8d885b4aed0bef01 + 1])) {
    var_a46f56b01cf3788d = level.var_a009ab14ee0d3223.specialroundspawns[var_8d885b4aed0bef01 + 1];
    level.var_a009ab14ee0d3223.specialroundspawns[var_8d885b4aed0bef01 + 1] = undefined;
    zm_round_spawning::function_9ed45d9ed2f7c248(var_8d885b4aed0bef01 + 2, var_a46f56b01cf3788d);
  }
}

function function_ae46cbf17977a609(var_ed466fad37317edc, var_217013215a686073) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(!isDefined(self.Objectivecompletehud)) {
      self.Objectivecompletehud = Objectivecompletehud::register();
    }

    if(!self.Objectivecompletehud Objectivecompletehud::is_open(player) && isalive(player)) {
      self.Objectivecompletehud Objectivecompletehud::open(player);
    }

    self.Objectivecompletehud Objectivecompletehud::function_1faee175fc3e0f1e(player, var_ed466fad37317edc);
  }

  if(!isDefined(var_217013215a686073)) {
    var_217013215a686073 = 3;
  }

  wait var_217013215a686073;

  foreach(player in level.players) {
    if(self.Objectivecompletehud Objectivecompletehud::is_open(player)) {
      self.Objectivecompletehud Objectivecompletehud::close(player);
    }
  }
}

function private function_2a9497a1fef050c9(quest_ref, var_fe0e62bba060478e) {
  var_f1fda4194b5323db = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_f1fda4194b5323db)) {
    var_8792afc8d70eab76 = spawnStruct();
    var_8792afc8d70eab76.id = getxhash(string(var_f1fda4194b5323db.global_index));
    var_8792afc8d70eab76.quest_ref = quest_ref;
    var_8792afc8d70eab76.var_fe0e62bba060478e = var_fe0e62bba060478e;
    var_8792afc8d70eab76.var_b41d9fcf8a505145 = var_f1fda4194b5323db.var_b41d9fcf8a505145;
    var_8792afc8d70eab76.var_5efd1d8b987c3763 = 0;
    var_8792afc8d70eab76.var_ec8dee02665b8f6c = 0;
    var_8792afc8d70eab76.var_314d56282a534ba7 = var_f1fda4194b5323db.var_cf684f09b6c37c3a ?? 1;
    var_8792afc8d70eab76.var_f8c1ed2ac25c4f2a = (var_f1fda4194b5323db.var_b6d1b3258acf8fda ?? 0) * 1000;
    var_8792afc8d70eab76.var_1413e3c592a7c183 = 1;
    var_8792afc8d70eab76.var_b9fb7efe7963267a = 1;
    var_8792afc8d70eab76.var_598b5faa7acff56b = 1;
    var_8792afc8d70eab76.prev_node = undefined;
    var_8792afc8d70eab76.next_node = undefined;
    return var_8792afc8d70eab76;
  }
}

function private function_9e9560e12d39bdb(quest_ref, var_fe0e62bba060478e) {
  var_f1fda4194b5323db = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_f1fda4194b5323db)) {
    return getxhash(string(var_f1fda4194b5323db.global_index));
  }
}

function private function_8fa317fbecf5f68d() {
  var_ba8a04d252980dce = self getentitynumber();
  level.var_bf3c2011b07eba63.players[var_ba8a04d252980dce] = spawnStruct();
  level.var_bf3c2011b07eba63.players[var_ba8a04d252980dce].list = [];
  level.var_bf3c2011b07eba63.players[var_ba8a04d252980dce].root = undefined;
}

function private function_98a53764946505c7() {
  var_ba8a04d252980dce = self getentitynumber();
  var_ed21dc748c067c31 = level.var_bf3c2011b07eba63.players[var_ba8a04d252980dce];
  var_315f3e3e43a0f73c = var_ed21dc748c067c31.root;

  while(isDefined(var_315f3e3e43a0f73c)) {
    lastnode = var_315f3e3e43a0f73c;
    var_315f3e3e43a0f73c = var_315f3e3e43a0f73c.next_node;
    lastnode.next_node = undefined;
    lastnode.prev_node = undefined;
    var_ed21dc748c067c31.list[lastnode.id] = undefined;
  }

  if(isDefined(var_ed21dc748c067c31)) {
    var_ed21dc748c067c31.root = undefined;
    var_ed21dc748c067c31.list = undefined;
  }

  level.var_bf3c2011b07eba63.players[var_ba8a04d252980dce] = undefined;
}

function private function_d085c2e911088eb6(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  var_d7c4ad9ae113abbc = function_2a9497a1fef050c9(quest_ref, var_fe0e62bba060478e);

  if(!isDefined(var_d7c4ad9ae113abbc)) {
    return;
  }

  var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.global;

  if(!var_5ac1f726a1e2d08) {
    var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.players[self getentitynumber()];
  }

  if(!isDefined(var_42a73e69d1a996ea)) {
    return;
  }

  var_42a73e69d1a996ea.list[var_d7c4ad9ae113abbc.id] = var_d7c4ad9ae113abbc;

  if(isDefined(var_42a73e69d1a996ea.root)) {
    for(var_315f3e3e43a0f73c = var_42a73e69d1a996ea.root; isDefined(var_315f3e3e43a0f73c); var_315f3e3e43a0f73c = var_315f3e3e43a0f73c.next_node) {
      struct = var_42a73e69d1a996ea.list[var_315f3e3e43a0f73c.id];

      if(var_d7c4ad9ae113abbc.var_b41d9fcf8a505145 >= var_315f3e3e43a0f73c.var_b41d9fcf8a505145) {
        if(isDefined(struct.prev_node)) {
          struct.prev_node.next_node = var_d7c4ad9ae113abbc;
        }

        var_d7c4ad9ae113abbc.prev_node = struct.prev_node;
        var_d7c4ad9ae113abbc.next_node = struct;
        struct.prev_node = var_d7c4ad9ae113abbc;

        if(!isDefined(var_d7c4ad9ae113abbc.prev_node)) {
          var_42a73e69d1a996ea.root = var_d7c4ad9ae113abbc;
        }

        break;
      }

      if(!isDefined(struct.next_node)) {
        struct.next_node = var_d7c4ad9ae113abbc;
        var_d7c4ad9ae113abbc.prev_node = struct;
        break;
      }
    }
  } else {
    var_42a73e69d1a996ea.root = var_d7c4ad9ae113abbc;
  }

  return var_d7c4ad9ae113abbc;
}

function private function_45c2c5b0c12434f3(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc) {
  if(!isDefined(var_d7c4ad9ae113abbc)) {
    return;
  }

  var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.global;

  if(!var_5ac1f726a1e2d08) {
    var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.players[self getentitynumber()];
  }

  if(!isDefined(var_42a73e69d1a996ea)) {
    return;
  }

  if(isDefined(var_42a73e69d1a996ea.root)) {
    for(var_315f3e3e43a0f73c = var_42a73e69d1a996ea.root; isDefined(var_315f3e3e43a0f73c); var_315f3e3e43a0f73c = var_315f3e3e43a0f73c.next_node) {
      struct = var_42a73e69d1a996ea.list[var_315f3e3e43a0f73c.id];

      if(var_d7c4ad9ae113abbc.var_b41d9fcf8a505145 >= var_315f3e3e43a0f73c.var_b41d9fcf8a505145) {
        if(var_315f3e3e43a0f73c.quest_ref == var_d7c4ad9ae113abbc.quest_ref && var_315f3e3e43a0f73c.var_fe0e62bba060478e == var_d7c4ad9ae113abbc.var_fe0e62bba060478e) {
          break;
        }

        if(isDefined(var_d7c4ad9ae113abbc.prev_node)) {
          var_d7c4ad9ae113abbc.prev_node.next_node = var_d7c4ad9ae113abbc.next_node;
        }

        if(isDefined(var_d7c4ad9ae113abbc.next_node)) {
          var_d7c4ad9ae113abbc.next_node.prev_node = var_d7c4ad9ae113abbc.prev_node;
        }

        if(isDefined(struct.prev_node)) {
          struct.prev_node.next_node = var_d7c4ad9ae113abbc;
        }

        var_d7c4ad9ae113abbc.prev_node = struct.prev_node;
        var_d7c4ad9ae113abbc.next_node = struct;
        struct.prev_node = var_d7c4ad9ae113abbc;

        if(!isDefined(var_d7c4ad9ae113abbc.prev_node)) {
          var_42a73e69d1a996ea.root = var_d7c4ad9ae113abbc;
        }

        break;
      }

      if(!isDefined(struct.next_node)) {
        struct.next_node = var_d7c4ad9ae113abbc;
        var_d7c4ad9ae113abbc.prev_node = struct;
        break;
      }
    }
  }
}

function private function_aaea541a715b8d13(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc) {
  if(isDefined(var_d7c4ad9ae113abbc)) {
    if(isDefined(var_d7c4ad9ae113abbc.prev_node)) {
      var_d7c4ad9ae113abbc.prev_node.next_node = var_d7c4ad9ae113abbc.next_node;
    } else if(!var_5ac1f726a1e2d08) {
      level.var_bf3c2011b07eba63.players[self getentitynumber()].root = var_d7c4ad9ae113abbc.next_node;
    } else {
      level.var_bf3c2011b07eba63.global.root = var_d7c4ad9ae113abbc.next_node;
    }

    if(isDefined(var_d7c4ad9ae113abbc.next_node)) {
      var_d7c4ad9ae113abbc.next_node.prev_node = var_d7c4ad9ae113abbc.prev_node;
    }

    var_d7c4ad9ae113abbc.prev_node = undefined;
    var_d7c4ad9ae113abbc.next_node = undefined;
    return true;
  }

  return false;
}

function private function_85a9a5fa1c313296(var_5ac1f726a1e2d08, quest_ref) {
  var_f08031c74e36025a = 0;

  if(!isDefined(quest_ref)) {
    return 0;
  }

  var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.global;

  if(!var_5ac1f726a1e2d08) {
    var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.players[self getentitynumber()];
  }

  if(!isDefined(var_42a73e69d1a996ea)) {
    return 0;
  }

  if(isDefined(var_42a73e69d1a996ea.root)) {
    for(var_315f3e3e43a0f73c = var_42a73e69d1a996ea.root; isDefined(var_315f3e3e43a0f73c); var_315f3e3e43a0f73c = var_315f3e3e43a0f73c.next_node) {
      struct = var_42a73e69d1a996ea.list[var_315f3e3e43a0f73c.id];

      if(quest_ref == var_315f3e3e43a0f73c.quest_ref) {
        var_183c96dd52ff3ba3 = var_315f3e3e43a0f73c.next_node;
        removed = function_aaea541a715b8d13(var_5ac1f726a1e2d08, var_315f3e3e43a0f73c);

        if(removed) {
          var_f08031c74e36025a = 1;
        }

        var_315f3e3e43a0f73c = var_183c96dd52ff3ba3;
        continue;
      }
    }
  }

  return var_f08031c74e36025a;
}

function function_a81dd416b9036f0e(var_5ac1f726a1e2d08, quest_ref) {
  var_81178cae396655e9 = function_85a9a5fa1c313296(var_5ac1f726a1e2d08, quest_ref);

  if(var_81178cae396655e9) {
    function_62242b3a7443794e(var_5ac1f726a1e2d08);
  }
}

function private function_ff00532081a20cce(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc) {
  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.global;

    if(!var_5ac1f726a1e2d08) {
      var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.players[self getentitynumber()];
    }

    return (isDefined(var_d7c4ad9ae113abbc.prev_node) || isDefined(var_d7c4ad9ae113abbc.next_node) || var_42a73e69d1a996ea.root == var_d7c4ad9ae113abbc);
  }

  return false;
}

function private function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.global;

  if(!var_5ac1f726a1e2d08) {
    var_42a73e69d1a996ea = level.var_bf3c2011b07eba63.players[self getentitynumber()];
  }

  key = function_9e9560e12d39bdb(quest_ref, var_fe0e62bba060478e);

  if(!isDefined(var_42a73e69d1a996ea)) {
    return;
  }

  if(isDefined(key)) {
    return var_42a73e69d1a996ea.list[key];
  }
}

function private function_6029a1fbca9c133d() {
  var_cdc5eba0347d3a97 = level.var_bf3c2011b07eba63.global.root;
  var_7df8c64893b91aeb = level.var_bf3c2011b07eba63.players[self getentitynumber()].root;
  var_3612b24a4eeb0908 = var_cdc5eba0347d3a97;

  if(isDefined(var_7df8c64893b91aeb.var_b41d9fcf8a505145)) {
    if(isDefined(var_cdc5eba0347d3a97.var_b41d9fcf8a505145)) {
      if(var_7df8c64893b91aeb.var_b41d9fcf8a505145 >= var_cdc5eba0347d3a97.var_b41d9fcf8a505145) {
        var_3612b24a4eeb0908 = var_7df8c64893b91aeb;
      }
    } else {
      var_3612b24a4eeb0908 = var_7df8c64893b91aeb;
    }
  }

  return var_3612b24a4eeb0908;
}

function function_209ca091001f4c64(quest_ref) {
  var_cdc5eba0347d3a97 = level.var_bf3c2011b07eba63.global.root;

  if(var_cdc5eba0347d3a97.quest_ref == quest_ref) {
    return true;
  }

  return false;
}

function function_625cc874b6861487(quest_ref, var_fe0e62bba060478e) {
  var_cdc5eba0347d3a97 = level.var_bf3c2011b07eba63.global.root;

  if(var_cdc5eba0347d3a97.quest_ref == quest_ref && var_cdc5eba0347d3a97.var_fe0e62bba060478e == var_fe0e62bba060478e) {
    return true;
  }

  return false;
}

function private function_abfda2143c855ed2() {
  var_cefc1535758a24b0 = function_6029a1fbca9c133d();

  if(isDefined(var_cefc1535758a24b0)) {
    var_df4780164b035ff3 = level.var_d5276f667352396b[var_cefc1535758a24b0.quest_ref].global_index + 1;
    var_d61d72b59ec1d8a3 = level.var_7cdd031e33789da7[var_cefc1535758a24b0.quest_ref][var_cefc1535758a24b0.var_fe0e62bba060478e].global_index + 1;
    var_17e61d2519aebb98 = self getclientomnvar("ui_zm_current_quest_id") != var_df4780164b035ff3 || self getclientomnvar("ui_zm_current_quest_step_id") != var_d61d72b59ec1d8a3;
    self setclientomnvar("ui_zm_current_quest_id", int(var_df4780164b035ff3));
    self setclientomnvar("ui_zm_current_quest_step_id", int(var_d61d72b59ec1d8a3));

    if(var_17e61d2519aebb98 || self getclientomnvar("ui_zm_current_quest_status") != var_cefc1535758a24b0.var_5efd1d8b987c3763) {
      self setclientomnvar("ui_zm_current_quest_status", int(var_cefc1535758a24b0.var_5efd1d8b987c3763));
      self setclientomnvar("ui_zm_current_quest_status_notify", gettime());
    }

    if(var_17e61d2519aebb98) {
      self setclientomnvar("ui_zm_current_quest_step_time", int(var_cefc1535758a24b0.var_f8c1ed2ac25c4f2a));
      self setclientomnvar("ui_zm_current_quest_step_time_notify", gettime());
    }

    self setclientomnvar("ui_zm_current_quest_step_time_frozen", var_cefc1535758a24b0.var_1413e3c592a7c183);
    self setclientomnvar("ui_zm_current_quest_step_progress", int(var_cefc1535758a24b0.var_ec8dee02665b8f6c));
    self setclientomnvar("ui_zm_current_quest_step_progress_max", int(var_cefc1535758a24b0.var_314d56282a534ba7));
    self setclientomnvar("ui_zm_current_quest_step_placement", int(var_cefc1535758a24b0.var_b9fb7efe7963267a));
    self setclientomnvar("ui_zm_current_quest_step_max_placement", int(var_cefc1535758a24b0.var_598b5faa7acff56b));
    return;
  }

  function_b95dd121b2b40ce8();
}

function function_fba942a1cfd85f5d(is_active, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  haschanged = 0;
  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  isinqueue = function_ff00532081a20cce(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc);

  if(is_active) {
    if(!isinqueue) {
      var_d7c4ad9ae113abbc = function_d085c2e911088eb6(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
    } else {
      function_45c2c5b0c12434f3(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc);
    }

    haschanged = 1;
  } else if(isinqueue) {
    haschanged = function_aaea541a715b8d13(var_5ac1f726a1e2d08, var_d7c4ad9ae113abbc);
  }

  if(haschanged) {
    function_62242b3a7443794e(var_5ac1f726a1e2d08);

    if(isDefined(level.var_1e1564f4cf6aa674) && isDefined(var_d7c4ad9ae113abbc) && is_active) {
      if(var_d7c4ad9ae113abbc.var_b41d9fcf8a505145 == level.var_7dc4bd9a391322b0[#"mainquest"]) {
        level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed = var_fe0e62bba060478e;
        level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1 = quest_ref;
      }
    }
  }
}

function function_fb3af5600f6a9441(status, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_5efd1d8b987c3763 = status;
    function_62242b3a7443794e(var_5ac1f726a1e2d08);
  }
}

function function_62242b3a7443794e(var_5ac1f726a1e2d08) {
  if(var_5ac1f726a1e2d08) {
    foreach(player in level.players) {
      player function_abfda2143c855ed2();
    }

    return;
  }

  function_abfda2143c855ed2();
}

function private function_b95dd121b2b40ce8() {
  level endon(#"game_ended");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  if(!isDefined(self)) {
    return;
  }

  self setclientomnvar("ui_zm_current_quest_id", 0);
  self setclientomnvar("ui_zm_current_quest_step_id", 0);
  self setclientomnvar("ui_zm_current_quest_status", 0);
  self setclientomnvar("ui_zm_current_quest_status_notify", gettime());
  self setclientomnvar("ui_zm_current_quest_step_time", 0);
  self setclientomnvar("ui_zm_current_quest_step_time_frozen", 1);
  self setclientomnvar("ui_zm_current_quest_step_progress", 0);
  self setclientomnvar("ui_zm_current_quest_step_progress_max", 1);
  self setclientomnvar("ui_zm_current_quest_step_placement", 1);
  self setclientomnvar("ui_zm_current_quest_step_max_placement", 1);
}

function function_e66ab24194b8627e(var_5ac1f726a1e2d08) {
  if(var_5ac1f726a1e2d08) {
    foreach(player in level.players) {
      player function_b95dd121b2b40ce8();
    }

    return;
  }

  function_b95dd121b2b40ce8();
}

function function_612a9ad0db22c29c(time, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(!isDefined(time)) {
    time = 0;
  }

  if(isDefined(var_d7c4ad9ae113abbc)) {
    if(time < 0) {
      time = 0;
    }

    var_d7c4ad9ae113abbc.var_f8c1ed2ac25c4f2a = time;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_time", int(var_8c13100b59496325.var_f8c1ed2ac25c4f2a));
          player setclientomnvar("ui_zm_current_quest_step_time_notify", gettime());
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_time", int(var_8c13100b59496325.var_f8c1ed2ac25c4f2a));
      self setclientomnvar("ui_zm_current_quest_step_time_notify", gettime());
    }
  }
}

function function_194bde735238c397(var_e5557a1483620915, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(!isDefined(var_e5557a1483620915)) {
    var_e5557a1483620915 = 0;
  }

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_1413e3c592a7c183 = var_e5557a1483620915;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_time_frozen", var_8c13100b59496325.var_1413e3c592a7c183);
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_time_frozen", var_8c13100b59496325.var_1413e3c592a7c183);
    }
  }
}

function function_9f49b2a045ece8ae(progress, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  if(!isDefined(progress)) {
    progress = 0;
  }

  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_ec8dee02665b8f6c = progress;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_progress", int(var_8c13100b59496325.var_ec8dee02665b8f6c));
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_progress", int(var_8c13100b59496325.var_ec8dee02665b8f6c));
    }
  }
}

function function_c2af37f835cd840b(progress = 0, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_314d56282a534ba7 = progress;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_progress_max", int(var_8c13100b59496325.var_314d56282a534ba7));
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_progress_max", int(var_8c13100b59496325.var_314d56282a534ba7));
    }
  }
}

function function_bf63bf6d044ad598(placement, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  if(!isDefined(placement)) {
    placement = 1;
  }

  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_b9fb7efe7963267a = placement;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_placement", int(var_8c13100b59496325.var_b9fb7efe7963267a));
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_placement", int(var_8c13100b59496325.var_b9fb7efe7963267a));
    }
  }
}

function function_49f2a6a3c1320a6d(placement, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  if(!isDefined(placement)) {
    placement = 1;
  }

  var_d7c4ad9ae113abbc = function_9cae2ea135b91a5a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_d7c4ad9ae113abbc)) {
    var_d7c4ad9ae113abbc.var_598b5faa7acff56b = placement;

    if(var_5ac1f726a1e2d08) {
      foreach(player in level.players) {
        var_8c13100b59496325 = player function_6029a1fbca9c133d();

        if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
          player setclientomnvar("ui_zm_current_quest_step_max_placement", int(var_8c13100b59496325.var_598b5faa7acff56b));
        }
      }

      return;
    }

    var_8c13100b59496325 = function_6029a1fbca9c133d();

    if(isDefined(var_8c13100b59496325) && var_d7c4ad9ae113abbc == var_8c13100b59496325) {
      self setclientomnvar("ui_zm_current_quest_step_max_placement", int(var_8c13100b59496325.var_598b5faa7acff56b));
    }
  }
}

function function_69122a4776ff975e(quest_ref, var_fe0e62bba060478e) {
  return !function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e).var_9f1a5c448531eb7a && (get_quest(quest_ref).var_94c5b7d04e0c2501 || function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e).var_94c5b7d04e0c2501 || function_6a1f8c4f4bf33bf1(quest_ref));
}

function function_8e570ed3ac04e96(quest_ref, var_fe0e62bba060478e) {
  var_6f7921a1289e081d = get_quest(quest_ref).var_6f7921a1289e081d || function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e).var_6f7921a1289e081d;
  return var_6f7921a1289e081d || level.issplitscreen || function_975c4749f485038f();
}

function function_697c7591d2f4da93(var_ae3c213304111693) {
  refs = level.var_fc0bd7abe0e47b86[var_ae3c213304111693 - 1];

  if(!isDefined(refs)) {
    assertmsg("<dev string:x592>" + var_ae3c213304111693);
    return;
  }

  var_f1fda4194b5323db = level.var_7cdd031e33789da7[refs.quest_ref][refs.var_fe0e62bba060478e];
  var_f1fda4194b5323db notify(#"hash_a625cbef8957f1b6");
}

function function_29eaf2494ccb0cb6(var_ae3c213304111693) {
  refs = level.var_fc0bd7abe0e47b86[var_ae3c213304111693 - 1];

  if(!isDefined(refs)) {
    assertmsg("<dev string:x592>" + var_ae3c213304111693);
    return;
  }

  var_f1fda4194b5323db = level.var_7cdd031e33789da7[refs.quest_ref][refs.var_fe0e62bba060478e];
  var_f1fda4194b5323db notify(#"hash_a0a98d92a4f74f0f");
}

function function_cd1f2fee4749fb0a(var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e) {
  if(function_6a1f8c4f4bf33bf1(quest_ref)) {
    return;
  }

  function_fba942a1cfd85f5d(1, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  function_fb3af5600f6a9441(2, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
}

function private function_1912aecb9ed77aff(player, is_visible) {
  player setclientomnvar("ui_zm_current_quest_show_placement_splash", is_visible);
}

function private function_ac9bb37d2942fbdd(player, is_visible) {
  player setclientomnvar("ui_zm_current_quest_show_leaderboard", is_visible);
}

function private function_70dc572d6b709cbc(is_visible) {
  foreach(player in level.players) {
    function_1912aecb9ed77aff(player, is_visible);
  }
}

function private function_6f97c749d0484b66(is_visible) {
  foreach(player in level.players) {
    function_ac9bb37d2942fbdd(player, is_visible);
  }
}

function private function_e783b21173683415(place, squad_index) {
  var_f28daf16d8ba46f = 0 + squad_index * 2;
  omnvar_utility::function_85d5f88af471ac4b("ui_zm_current_quest_team_members_places", var_f28daf16d8ba46f, 2, place);
}

function private function_cffa725b1e187c68(score, squad_index) {
  var_f28daf16d8ba46f = 0 + squad_index * 8;
  omnvar_utility::function_85d5f88af471ac4b("ui_zm_current_quest_team_members_scores", var_f28daf16d8ba46f, 8, score);
}

function function_e4996840a6b66669(var_5b59102de18d291e) {
  for(i = 0; i < var_5b59102de18d291e.size; i++) {
    result_info = var_5b59102de18d291e[i];
    var_25f925f48ee1e217 = result_info.player.sessionuimemberindex;

    if(var_25f925f48ee1e217 != -1) {
      for(j = 0; j < var_5b59102de18d291e.size; j++) {
        var_5b59102de18d291e[j].player function_e783b21173683415(result_info.rank, var_25f925f48ee1e217);
        var_5b59102de18d291e[j].player function_cffa725b1e187c68(result_info.score, var_25f925f48ee1e217);
      }
    }
  }
}

function function_6d7031e8661536c8(var_6b1393930e8fd367, var_d402b955ee8d426f, var_e0bbb18dbea3c7d = level.players) {
  if(var_6b1393930e8fd367) {
    foreach(player in var_e0bbb18dbea3c7d) {
      function_1912aecb9ed77aff(player, var_6b1393930e8fd367);
    }
  }

  if(var_d402b955ee8d426f) {
    foreach(player in var_e0bbb18dbea3c7d) {
      function_ac9bb37d2942fbdd(player, var_d402b955ee8d426f);
    }
  }
}

function function_2e24ab669108dde5(player) {
  function_1912aecb9ed77aff(player, 0);
  function_ac9bb37d2942fbdd(player, 0);
}

function function_f3521e80c38a757e(var_e4a8080d8d9d0c6b, wave_index, var_6e5cd19ed7dc7079, var_d2dea1eb5c269d79 = 1, var_8e4c78eb67893204, var_2fb6a110d014431d, var_8e4c7beb6789389d, var_2fb69e10d0143c84, var_8e4c7aeb6789366a, var_2fb69f10d0143eb7) {
  if(!isDefined(level.var_e3064ad51e263dae)) {
    level.var_e3064ad51e263dae = [];
  }

  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b] = [];
  }

  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"] = [];
  }

  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"][wave_index])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"][wave_index] = spawnStruct();
  }

  path = level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"][wave_index];

  if(!isDefined(path.var_e81803ba3b3baab4)) {
    path.var_e81803ba3b3baab4 = 0;
  }

  if(!isDefined(path.var_7e9cd55e351bec55)) {
    path.var_7e9cd55e351bec55 = [];
  }

  if(!isDefined(path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size])) {
    path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size] = spawnStruct();
  }

  path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_6e5cd19ed7dc7079 = var_6e5cd19ed7dc7079;
  path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_d2dea1eb5c269d79 = var_d2dea1eb5c269d79;
  path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_8e4c3aeb6788a9aa = [];

  for(i = 1; i < 4; i++) {
    switch (i) {
      case 1:
        zombie_type = var_8e4c78eb67893204;
        spawn_weight = var_2fb6a110d014431d;
        break;
      case 2:
        zombie_type = var_8e4c7beb6789389d;
        spawn_weight = var_2fb69e10d0143c84;
        break;
      case 3:
        zombie_type = var_8e4c7aeb6789366a;
        spawn_weight = var_2fb69f10d0143eb7;
        break;
      default:
        break;
    }

    if(isDefined(zombie_type)) {
      if(!isDefined(path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_8e4c3aeb6788a9aa[i])) {
        path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_8e4c3aeb6788a9aa[i] = spawnStruct();
      }

      path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_8e4c3aeb6788a9aa[i].zombie_type = zombie_type;
    }

    if(isDefined(spawn_weight)) {
      path.var_7e9cd55e351bec55[path.var_7e9cd55e351bec55.size - 1].var_8e4c3aeb6788a9aa[i].spawn_weight = spawn_weight;
    }
  }
}

function function_cbb3f5643d6c0a01(var_e4a8080d8d9d0c6b, var_16844d15159f04df) {
  var_a65a556e144e8c0b = utility::getStructArray(var_16844d15159f04df, "target");

  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"] = [];
  }

  foreach(spawner in var_a65a556e144e8c0b) {
    if(isDefined(spawner.script_noteworthy)) {
      var_9c99761dce6c924 = strtok(spawner.script_noteworthy, "|");

      foreach(subclass in var_9c99761dce6c924) {
        if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][subclass])) {
          level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][subclass] = [];
        }

        level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][subclass][level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][subclass].size] = spawner;
      }

      continue;
    }

    if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"])) {
      level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"] = [];
    }

    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"][level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"].size] = spawner;
  }
}

function function_86c8e7751b4764f0(var_e4a8080d8d9d0c6b, str_targetname, var_8e3b9e4dc9fcc8c = 0) {
  if(!isDefined(zombie_type)) {
    zombie_type = "zombie_base";
  }

  if(var_8e3b9e4dc9fcc8c) {
    var_d2a6a0c2cf61e6ba = level.var_1d03be60f0a95b1c[str_targetname];

    if(!isDefined(var_d2a6a0c2cf61e6ba)) {
      iprintlnbold("<dev string:x5bf>" + str_targetname + "<dev string:x5e7>" + var_e4a8080d8d9d0c6b + "<dev string:x611>");

      return;
    }
  } else {
    var_d2a6a0c2cf61e6ba = utility::getStructArray(utility::getStruct(str_targetname, "targetname").target, "targetname");
  }

  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"] = [];
  }

  foreach(spawner in var_d2a6a0c2cf61e6ba) {
    if(isDefined(spawner.script_noteworthy)) {
      if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][spawner.script_noteworthy])) {
        level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][spawner.script_noteworthy] = [];
      }

      level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][spawner.script_noteworthy][level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][spawner.script_noteworthy].size] = spawner;
      continue;
    }

    if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"])) {
      level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"] = [];
    }

    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"][level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"].size] = spawner;
  }
}

function function_e6735ac3988bc705(var_e4a8080d8d9d0c6b) {
  if(!isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b])) {
    level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b] = [];
  }

  level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b] = [];
}

function function_9488b7fb21f3ab49(params, var_82a9e1b3da572654) {
  if(self.var_9ee436be1a5adf9c) {
    if(var_82a9e1b3da572654.var_badb51b09196e156 && self.var_eca06233a4cdf7b) {
      return;
    }

    thread function_c80938ebe76dfa2b();
  }
}

function function_27f77ea735342058(params) {
  if(self.var_9ee436be1a5adf9c) {
    self.var_eca06233a4cdf7b = 1;
    thread function_c80938ebe76dfa2b();
  }
}

function function_e1cd49cb5cfe7833(var_e4a8080d8d9d0c6b, var_c7d01611d5e34366, var_5935245036c752b7, var_a7068df5cdd622b0 = 1, var_ffa6ea7f5c1ee0b8, var_badb51b09196e156 = 0, var_57341a32b9e64d77, b_ignore_cleanup = 1, var_363281f5cecd774b = 1, var_53b9cbd8aea1973e) {
  level endon(var_e4a8080d8d9d0c6b + "stop_wave_spawner");
  level endon(#"game_ended");
  var_82a9e1b3da572654 = spawnStruct();
  var_82a9e1b3da572654.var_badb51b09196e156 = var_badb51b09196e156;
  level callback::add(#"on_ai_killed", &function_9488b7fb21f3ab49, var_82a9e1b3da572654);

  if(var_badb51b09196e156) {
    level callback::add("on_turned", &function_27f77ea735342058);
  }

  if(isDefined(var_5935245036c752b7)) {
    round_difficulty = var_5935245036c752b7;
  } else {
    round_difficulty = zm_round_logic::function_c00961f92fc28240();
  }

  if(isDefined(var_c7d01611d5e34366)) {
    var_d56ab63392383831 = var_c7d01611d5e34366;
  } else {
    var_d56ab63392383831 = 5;
  }

  var_2058c4fab9ad342a = level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"];
  function_3329c782f2fda682(var_2058c4fab9ad342a);

  while(true) {
    foreach(wave_index, wave_info in var_2058c4fab9ad342a) {
      level thread function_2e182317dbf918cd(var_e4a8080d8d9d0c6b, wave_info, var_ffa6ea7f5c1ee0b8);
      wait 1;

      foreach(info in wave_info.var_7e9cd55e351bec55) {
        info.var_5c5167560f751114 = wave_info;
        info.var_e4a8080d8d9d0c6b = var_e4a8080d8d9d0c6b;
        info.round_difficulty = round_difficulty;
        info.var_a7068df5cdd622b0 = var_a7068df5cdd622b0;
        info.var_57341a32b9e64d77 = var_57341a32b9e64d77;
        info.b_ignore_cleanup = b_ignore_cleanup;
        info.var_363281f5cecd774b = var_363281f5cecd774b;
        info.var_53b9cbd8aea1973e = var_53b9cbd8aea1973e;
        info thread function_6eacdfd917e4fb23();
      }

      iprintlnbold("<dev string:x613>" + wave_index + "<dev string:x618>");

      level waittill(#"hash_7e06161e5410128c");

      if(wave_index < var_2058c4fab9ad342a.size - 1) {
        wait var_d56ab63392383831;
      }
    }

    break;
  }

  iprintlnbold(var_e4a8080d8d9d0c6b + "<dev string:x627>");

  level callback::remove(#"on_ai_killed", &function_9488b7fb21f3ab49);
  level callback::remove("on_turned", &function_27f77ea735342058);
}

function function_9414c909ca3295c4(var_e4a8080d8d9d0c6b, var_c7d01611d5e34366, var_5935245036c752b7, var_a7068df5cdd622b0 = 1, var_57341a32b9e64d77, b_ignore_cleanup = 1, var_363281f5cecd774b = 1, var_53b9cbd8aea1973e, var_7ba715da94e238e2 = 0, var_a852315056f0d085 = 0) {
  level endon(var_e4a8080d8d9d0c6b + "stop_wave_spawner");
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_killed", &function_9488b7fb21f3ab49)) {
    level callback::add(#"on_ai_killed", &function_9488b7fb21f3ab49);
  }

  if(isDefined(var_5935245036c752b7)) {
    round_difficulty = zm_round_logic::function_c00961f92fc28240() > var_5935245036c752b7 ? zm_round_logic::function_c00961f92fc28240() : var_5935245036c752b7;
  } else {
    round_difficulty = zm_round_logic::function_c00961f92fc28240();
  }

  if(isDefined(var_c7d01611d5e34366)) {
    var_d56ab63392383831 = var_c7d01611d5e34366;
  } else {
    var_d56ab63392383831 = 5;
  }

  var_2058c4fab9ad342a = level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"];
  function_3329c782f2fda682(var_2058c4fab9ad342a);

  while(true) {
    foreach(wave_index, wave_info in var_2058c4fab9ad342a) {
      flag_index = 0;
      var_1cd8051df3e205d9 = [];

      foreach(info in wave_info.var_7e9cd55e351bec55) {
        info.var_5c5167560f751114 = wave_info;
        info.var_c8e962bb47f43b0 = var_e4a8080d8d9d0c6b + wave_index + flag_index + "finish_spawn";
        info.var_e4a8080d8d9d0c6b = var_e4a8080d8d9d0c6b;
        info.round_difficulty = round_difficulty;
        info.var_a7068df5cdd622b0 = var_a7068df5cdd622b0;
        info.var_57341a32b9e64d77 = var_57341a32b9e64d77;
        info.b_ignore_cleanup = b_ignore_cleanup;
        info.var_363281f5cecd774b = var_363281f5cecd774b;
        info.var_53b9cbd8aea1973e = var_53b9cbd8aea1973e;
        info.var_7ba715da94e238e2 = var_7ba715da94e238e2;
        info.var_a852315056f0d085 = var_a852315056f0d085;
        info thread function_6eacdfd917e4fb23();
        var_1cd8051df3e205d9[var_1cd8051df3e205d9.size] = info.var_c8e962bb47f43b0;
        flag_index++;
      }

      level utility::flag_wait_all_array(var_1cd8051df3e205d9);

      foreach(flag in var_1cd8051df3e205d9) {
        level utility::flag_clear(flag);
      }

      iprintlnbold("<dev string:x613>" + wave_index + "<dev string:x630>");

      wait var_d56ab63392383831;
    }
  }

  iprintlnbold(var_e4a8080d8d9d0c6b + "<dev string:x627>");

  level callback::remove(#"on_ai_killed", &function_9488b7fb21f3ab49);
}

function function_c058b90bfd86cc05(var_e4a8080d8d9d0c6b, var_c7d01611d5e34366, var_5935245036c752b7, var_a7068df5cdd622b0 = 1, var_57341a32b9e64d77, b_ignore_cleanup = 1, var_363281f5cecd774b = 1, var_53b9cbd8aea1973e, var_7ba715da94e238e2 = 0) {
  level endon(var_e4a8080d8d9d0c6b + "stop_wave_spawner");
  level endon(#"game_ended");

  if(isDefined(var_5935245036c752b7)) {
    round_difficulty = zm_round_logic::function_c00961f92fc28240() > var_5935245036c752b7 ? zm_round_logic::function_c00961f92fc28240() : var_5935245036c752b7;
  } else {
    round_difficulty = zm_round_logic::function_c00961f92fc28240();
  }

  if(isDefined(var_c7d01611d5e34366)) {
    var_d56ab63392383831 = var_c7d01611d5e34366;
  } else {
    var_d56ab63392383831 = 5;
  }

  var_2058c4fab9ad342a = level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["wave_info"];
  function_3329c782f2fda682(var_2058c4fab9ad342a);

  while(true) {
    var_1cd8051df3e205d9 = [];

    foreach(wave_index, wave_info in var_2058c4fab9ad342a) {
      flag_index = 0;

      foreach(info in wave_info.var_7e9cd55e351bec55) {
        info.var_5c5167560f751114 = wave_info;
        info.var_c8e962bb47f43b0 = var_e4a8080d8d9d0c6b + wave_index + flag_index + "finish_spawn";
        info.var_e4a8080d8d9d0c6b = var_e4a8080d8d9d0c6b;
        info.round_difficulty = round_difficulty;
        info.var_a7068df5cdd622b0 = var_a7068df5cdd622b0;
        info.var_57341a32b9e64d77 = var_57341a32b9e64d77;
        info.b_ignore_cleanup = b_ignore_cleanup;
        info.var_363281f5cecd774b = var_363281f5cecd774b;
        info.var_53b9cbd8aea1973e = var_53b9cbd8aea1973e;
        info.var_7ba715da94e238e2 = var_7ba715da94e238e2;
        info thread function_6eacdfd917e4fb23();
        var_1cd8051df3e205d9[var_1cd8051df3e205d9.size] = info.var_c8e962bb47f43b0;
        flag_index++;
      }

      iprintlnbold("<dev string:x613>" + wave_index + "<dev string:x630>");
    }

    level utility::flag_wait_all_array(var_1cd8051df3e205d9);

    foreach(flag in var_1cd8051df3e205d9) {
      level utility::flag_clear(flag);
    }

    iprintlnbold(var_e4a8080d8d9d0c6b + "<dev string:x627>");

    wait var_d56ab63392383831;
  }
}

function stop_wave_spawner(var_e4a8080d8d9d0c6b, var_c0a3d00c43043412, var_2e559d7f79adfa96) {
  level notify(var_e4a8080d8d9d0c6b + "stop_wave_spawner");
  level callback::remove(#"on_ai_killed", &function_9488b7fb21f3ab49);

  if(var_2e559d7f79adfa96) {
    return;
  }

  if(var_c0a3d00c43043412) {
    if(isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawned_zombies"])) {
      level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawned_zombies"] = utility::array_removedead_or_dying(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawned_zombies"]);

      if(isDefined(level.players[0])) {
        level.players[0] thread nuke::function_6c5906115e825d8f(level.players[0].origin, level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawned_zombies"], "nuke", 1);
      }
    }

    return;
  }

  function_97dffdc4f7e787fe(1, undefined, undefined, undefined, 1, 1, 1);
}

function function_2e182317dbf918cd(var_e4a8080d8d9d0c6b, wave_info, var_ffa6ea7f5c1ee0b8) {
  level endon(#"game_ended");
  level endon(var_e4a8080d8d9d0c6b + "stop_wave_spawner");

  if(!isDefined(wave_info.var_e81803ba3b3baab4)) {
    return;
  }

  level.var_604c48c3d6a79635 = 0;
  time = 0;

  while(true) {
    if(level.var_604c48c3d6a79635 >= wave_info.var_e81803ba3b3baab4) {
      break;
    }

    wait 0.1;

    if(isDefined(var_ffa6ea7f5c1ee0b8)) {
      time += 0.1;

      if(time >= var_ffa6ea7f5c1ee0b8) {
        break;
      }
    }
  }

  iprintlnbold("<dev string:x63f>");

  level notify(#"hash_7e06161e5410128c");
}

function function_3329c782f2fda682(var_2058c4fab9ad342a) {
  foreach(wave_info in var_2058c4fab9ad342a) {
    wave_info.var_e81803ba3b3baab4 = 0;

    foreach(info in wave_info.var_7e9cd55e351bec55) {
      wave_info.var_e81803ba3b3baab4 += info.var_6e5cd19ed7dc7079;
    }
  }
}

function function_6eacdfd917e4fb23() {
  level endon(#"game_ended");
  level endon(self.var_e4a8080d8d9d0c6b + "stop_wave_spawner");
  var_c8e962bb47f43b0 = self.var_c8e962bb47f43b0;
  sparams = spawnStruct();
  sparams.var_e4a8080d8d9d0c6b = self.var_e4a8080d8d9d0c6b;
  sparams.round_difficulty = self.round_difficulty;
  sparams.var_a7068df5cdd622b0 = self.var_a7068df5cdd622b0 ?? 0;
  sparams.var_57341a32b9e64d77 = self.var_57341a32b9e64d77;
  sparams.b_ignore_cleanup = self.b_ignore_cleanup;
  sparams.var_7ba715da94e238e2 = self.var_7ba715da94e238e2;
  var_aad97459ddb147b7 = self.var_53b9cbd8aea1973e ?? level.var_a009ab14ee0d3223.var_63a0ca44b877a390;
  sparams.var_a852315056f0d085 = self.var_a852315056f0d085;
  spawn_count = 0;

  while(true) {
    if(spawn_count >= self.var_6e5cd19ed7dc7079) {
      break;
    }

    var_71386e3f25e25f9d = 0;
    zombies = zm_utility::function_90d4623569c6a861();

    if(self.var_363281f5cecd774b) {
      foreach(zombie in zombies) {
        if(!zombie.b_ignore_cleanup) {
          var_71386e3f25e25f9d = 1;
          break;
        }
      }
    }

    if((zombies.size >= var_aad97459ddb147b7 || getfreeagentcount() == 0) && !var_71386e3f25e25f9d) {
      wait 0.1;
      continue;
    }

    sparams.zombie_type = function_c01371b502b197a0();
    println("<dev string:x655>" + self.var_6e5cd19ed7dc7079 + "<dev string:x664>" + sparams.zombie_type + "<dev string:x666>" + zombies.size);

    if(!sparams.var_a7068df5cdd622b0) {
      sparams.spawner = function_58c8a68cf9b24ed1(self.var_e4a8080d8d9d0c6b, sparams.zombie_type);
      sparams.origin = sparams.spawner.origin;

      if(var_71386e3f25e25f9d) {
        zombie = zm_utility::function_9f6754719bfeaeb1(["normal"], &function_e12f244597701aef, sparams, undefined, self.var_53b9cbd8aea1973e);
      } else {
        zombie = function_e12f244597701aef(sparams);
      }
    } else if(var_71386e3f25e25f9d) {
      zombie = zm_utility::function_9f6754719bfeaeb1(["normal"], &function_a7df932b183d9ab9, sparams, undefined, self.var_53b9cbd8aea1973e);
    } else {
      zombie = function_a7df932b183d9ab9(sparams);
    }

    if(isai(zombie) && isalive(zombie)) {
      params = spawnStruct();
      params.zombie = zombie;
      callback::callback("wave_spawner_zombie_spawned", params);
      spawn_count++;

      if(spawn_count >= self.var_6e5cd19ed7dc7079) {
        break;
      }
    }

    var_d2dea1eb5c269d79 = self.var_d2dea1eb5c269d79 == 0 ? 0.1 : self.var_d2dea1eb5c269d79;

    if(spawn_count < int(self.var_6e5cd19ed7dc7079 / 3)) {
      var_d2dea1eb5c269d79 = 0.1;
    }

    wait var_d2dea1eb5c269d79;
    quest_throttle_wait();
  }

  if(isDefined(var_c8e962bb47f43b0)) {
    level utility::flag_set(var_c8e962bb47f43b0);
  }
}

function private function_e12f244597701aef(sparams) {
  zombie = agent_manager::spawn_agent(sparams.zombie_type, sparams.origin, (0, 0, 0), "team_two_hundred");
  function_1dc39137e6d96f4b(zombie, sparams);
  return zombie;
}

function private function_a7df932b183d9ab9(sparams) {
  zombie = agent_spawner::spawn_agent(sparams.zombie_type);

  if(!isDefined(zombie)) {
    iprintlnbold("<dev string:x67a>" + sparams.zombie_type + "<dev string:x69b>");

    return;
  }

  function_1dc39137e6d96f4b(zombie, sparams);
  return zombie;
}

function private function_1dc39137e6d96f4b(zombie, sparams) {
  if(zombie) {
    zombie.no_powerups = 1;
    zombie val::set("zm_quest_spawn_wave", "ignore_cleanup", sparams.b_ignore_cleanup);
    zombie.ignore_enemy_count = 1;
    zombie.var_9ee436be1a5adf9c = 1;
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_e4a8080d8d9d0c6b = sparams.var_e4a8080d8d9d0c6b;

    if(isDefined(sparams.var_57341a32b9e64d77)) {
      if(!isfunction(sparams.var_57341a32b9e64d77)) {
        assertmsg("<dev string:x6ac>");
      } else {
        zombie.var_50c96a5c56dab386 = sparams.var_57341a32b9e64d77;
      }
    }

    if(!isDefined(level.var_e3064ad51e263dae[sparams.var_e4a8080d8d9d0c6b]["spawned_zombies"])) {
      level.var_e3064ad51e263dae[sparams.var_e4a8080d8d9d0c6b]["spawned_zombies"] = [];
    }

    level.var_e3064ad51e263dae[sparams.var_e4a8080d8d9d0c6b]["spawned_zombies"][level.var_e3064ad51e263dae[sparams.var_e4a8080d8d9d0c6b]["spawned_zombies"].size] = zombie;

    if(!isDefined(sparams.var_7ba715da94e238e2)) {
      sparams.var_7ba715da94e238e2 = 0;
    }

    if(!sparams.var_7ba715da94e238e2) {
      if(zombie.aicategory == "normal") {
        zombie.kiastring = #"zombie_kia_mission_kill";
      } else if(zombie.aicategory == "special") {
        zombie.kiastring = #"zombie_kia_mission_kill_special";
      } else {
        zombie.kiastring = #"zombie_kia_mission_kill_elite";
      }
    }

    zombie zombie_utils::function_b9f07a39b299f9d6(sparams.round_difficulty);
    move_speed = zm_round_spawning::function_6211dbc10409aa10(sparams.round_difficulty);
    zombie zombie_utils::function_a8ce00e0448cb6f0(move_speed, "zm_quest", 6);

    if(sparams.var_a852315056f0d085) {
      zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    }

    if(isDefined(sparams.spawner.script_animation)) {
      zombie thread zone_spawner::function_ce10e453e7f7bb8e(sparams.spawner);
    }
  }
}

function function_c01371b502b197a0() {
  if(self.var_8e4c3aeb6788a9aa.size == 1) {
    return self.var_8e4c3aeb6788a9aa[1].zombie_type;
  }

  random_index = randomintrange(0, 100);
  var_c9cbe1c002172058 = 0;

  foreach(info in self.var_8e4c3aeb6788a9aa) {
    if(random_index <= info.spawn_weight + var_c9cbe1c002172058) {
      return info.zombie_type;
    }

    var_c9cbe1c002172058 += info.spawn_weight;
  }
}

function function_58c8a68cf9b24ed1(var_e4a8080d8d9d0c6b, aitype) {
  if(aitype == "zombie_base_armored_heavy" || aitype == "zombie_base_armored_light" || aitype == "zombie_vermin") {
    aitype = "zombie_base";
  } else if(issubstr(aitype, "zombie_viper")) {
    aitype = ["zombie_amalgam", "zombie_ghoul"];
  }

  if(isarray(aitype)) {
    var_3e17f9697d47cf1c = [];

    foreach(ai in aitype) {
      var_3e17f9697d47cf1c = arraycombine(var_3e17f9697d47cf1c, level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][ai]);
    }

    return utility::array_random(var_3e17f9697d47cf1c);
  }

  if(isDefined(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][aitype])) {
    return utility::array_random(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"][aitype]);
  }

  return utility::array_random(level.var_e3064ad51e263dae[var_e4a8080d8d9d0c6b]["spawner"]["common_spawner"]);
}

function function_97f4d1f4a32be7bc() {
  switch (level.players.size) {
    case 1:
      return 1;
    case 2:
      return 1.25;
    case 3:
      return 1.5;
    case 4:
      return 2;
  }
}

function function_c80938ebe76dfa2b() {
  if(isDefined(level.var_604c48c3d6a79635)) {
    level.var_604c48c3d6a79635++;
  }

  level notify(#"hash_3459a61ae0881b15");
}

function function_2e003fa13e881f92(var_d7ccf0d8e3b13a65) {
  if(isstruct(var_d7ccf0d8e3b13a65)) {
    var_dd2e2c2ff10ba73c = var_d7ccf0d8e3b13a65.origin;
  } else if(isstring(var_d7ccf0d8e3b13a65)) {
    var_4cdfafebe4a5fdf6 = utility::getStruct(var_d7ccf0d8e3b13a65, "targetname");
    var_dd2e2c2ff10ba73c = var_4cdfafebe4a5fdf6.origin;
  } else if(isvector(var_d7ccf0d8e3b13a65)) {
    var_dd2e2c2ff10ba73c = var_d7ccf0d8e3b13a65;
  }

  if(!isDefined(var_dd2e2c2ff10ba73c)) {
    return;
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_3a97f7b452e7a88c);
  var_47db4f21d0d68f63 = s_bundle.spawnradius;
  var_60632a5620f703cb = s_bundle.var_8c6f42ca360c4a91 ?? 0;
  var_9bc2b60491678146 = s_bundle.var_6a0d8cc2d9099bd3 ?? 0;
  var_6226dcaf2e9e418b = s_bundle.var_b3732fec0494ad32 ?? 0;
  var_2c38398602ea9595 = s_bundle.var_a607ad63a429223b ?? 0;
  var_4e02982db4f3126b = s_bundle.var_cbc9b50f6b5fa287 ?? 0;
  var_e00193286517c534 = s_bundle.var_73ec52440c1f96d5 ?? 0;
  var_55b43e8a14e3ed7 = s_bundle.var_ed7b9cc7a088dad0 ?? 0;
  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_60632a5620f703cb);

  for(i = 0; i < random_points.size; i++) {
    powerups::powerup_drop("bonus_points_team", random_points[i] + (0, 0, 32), undefined, undefined, "quest");
  }

  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_9bc2b60491678146);
  var_42527d39242189fe = common_item::function_e36125b8d87d8baf(s_bundle.currencyitemspawnlist, var_9bc2b60491678146);

  for(i = 0; i < random_points.size; i++) {
    if(!isDefined(var_42527d39242189fe[i])) {
      continue;
    }

    item = common_item::function_a87dc047f584d2c7(var_42527d39242189fe[i], random_points[i]);
  }

  foreach(player in level.players) {
    if(isalive(player) && !player.inlaststand) {
      player thread function_154144be2ce27a8d();
    }
  }

  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_6226dcaf2e9e418b);
  var_dcc8c923a36fb895 = common_item::function_e36125b8d87d8baf(s_bundle.wonderweaponitemspawnlist, var_6226dcaf2e9e418b);

  for(i = 0; i < random_points.size; i++) {
    if(!isDefined(var_dcc8c923a36fb895[i])) {
      continue;
    }

    spawnoptions = common_item::function_65c7b093a7001815(random_points[i]);
    var_6f5c655e1990e050 = getscriptbundle(var_dcc8c923a36fb895[i]);
    item = item_weapon::function_b960bc85ea91de14(var_6f5c655e1990e050, spawnoptions);
  }

  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_2c38398602ea9595);
  var_578ef8c6d450cad1 = common_item::function_e36125b8d87d8baf(s_bundle.weaponitemspawnlist, var_2c38398602ea9595);

  for(i = 0; i < random_points.size; i++) {
    if(!isDefined(var_578ef8c6d450cad1[i])) {
      continue;
    }

    var_755f5673ed9220d4 = hashcat(var_578ef8c6d450cad1[i], "_orange");
    spawnoptions = common_item::function_65c7b093a7001815(random_points[i]);
    var_6f5c655e1990e050 = getscriptbundle(var_755f5673ed9220d4);

    if(!isDefined(var_6f5c655e1990e050)) {
      var_6f5c655e1990e050 = getscriptbundle(var_578ef8c6d450cad1[i]);
    }

    item = item_weapon::function_b960bc85ea91de14(var_6f5c655e1990e050, spawnoptions);
  }

  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_e00193286517c534);
  var_776c7f05ec2b3c6c = common_item::function_e36125b8d87d8baf(s_bundle.ammomoditemspawnlist, var_e00193286517c534);

  for(i = 0; i < random_points.size; i++) {
    if(!isDefined(var_776c7f05ec2b3c6c[i])) {
      continue;
    }

    common_item::function_a87dc047f584d2c7(var_776c7f05ec2b3c6c[i], random_points[i]);
  }

  random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_4e02982db4f3126b);
  var_7cab07b711bece69 = common_item::function_e36125b8d87d8baf(s_bundle.upgradeitemspawnlist, var_4e02982db4f3126b);

  for(i = 0; i < random_points.size; i++) {
    if(!isDefined(var_7cab07b711bece69[i])) {
      continue;
    }

    common_item::function_a87dc047f584d2c7(var_7cab07b711bece69[i], random_points[i]);
  }

  if(s_bundle.var_891db1e772825cb) {
    random_points = getrandomnavpoints(var_dd2e2c2ff10ba73c, var_47db4f21d0d68f63, var_55b43e8a14e3ed7);
    var_7cab07b711bece69 = common_item::function_e36125b8d87d8baf(s_bundle.var_891db1e772825cb, var_55b43e8a14e3ed7);

    for(i = 0; i < random_points.size; i++) {
      if(!isDefined(var_7cab07b711bece69[i])) {
        continue;
      }

      common_item::function_a87dc047f584d2c7(var_7cab07b711bece69[i], random_points[i]);
    }
  }
}

function private function_154144be2ce27a8d() {
  self endon(#"death_or_disconnect");
  valid_perks = zombie_perks::function_9cd609120f472112();

  if(isDefined(valid_perks) && valid_perks.size != 0) {
    perk_name = valid_perks[0];
    gesture = level._custom_perks[perk_name].perk_bottle_weapon ?? "cer_zm_vm_ges_001";
    utility::function_72b6372d2d8c997(gesture, 1);

    foreach(perk in valid_perks) {
      if(!zombie_perks::has_perk(perk)) {
        zombie_perks::give_perk(perk, undefined, perk_name === valid_perks[0]);
      }

      wait 0.1;
    }
  }
}

function update_guidance(var_f876db4a720ad76b, quest_ref, var_fe0e62bba060478e, var_ea6cb90f36a2e7bf = 0) {
  level endon(#"game_ended");
  function_b5d75b34f712db9a();

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  if(!var_ea6cb90f36a2e7bf) {
    if(isDefined(level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1)) {
      if(level.var_7cdd031e33789da7[level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1][level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed] === utility::function_f1933af772476229(level.var_7cdd031e33789da7[level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1]) && !level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9) {
        function_fb3af5600f6a9441(4, 1, level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1, level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed);
        waitframe();
        function_a81dd416b9036f0e(1, level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1);
        level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9 = 1;
        wait 10;

        if(!level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9 || level.var_7cdd031e33789da7[level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1][level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed] != utility::function_f1933af772476229(level.var_7cdd031e33789da7[level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1])) {
          level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9 = 0;
          return;
        }

        level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9 = 0;
      }
    }
  }

  if(isDefined(var_f876db4a720ad76b)) {
    foreach(var_12112c5cb5d8d638 in var_f876db4a720ad76b) {
      if(isDefined(var_12112c5cb5d8d638[0])) {
        var_73fb6215ee18ec22 = spawnStruct();
        var_73fb6215ee18ec22.index = level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size;
        var_73fb6215ee18ec22.offset = var_12112c5cb5d8d638[1];
        var_73fb6215ee18ec22.radius = var_12112c5cb5d8d638[2];
        var_73fb6215ee18ec22.var_7658622ac37ea4e5 = var_12112c5cb5d8d638[4];
        var_73fb6215ee18ec22.var_895bdd0db4c4515 = (isDefined(var_12112c5cb5d8d638[5]) && !isarray(var_12112c5cb5d8d638[5]) ? [var_12112c5cb5d8d638[5]] : var_12112c5cb5d8d638[5]) ?? [];
        var_73fb6215ee18ec22.origin = isvector(var_12112c5cb5d8d638[0]) ? var_12112c5cb5d8d638[0] : var_12112c5cb5d8d638[0].origin;
        level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size] = var_73fb6215ee18ec22;

        if(isDefined(var_12112c5cb5d8d638[0]) && !isDefined(var_73fb6215ee18ec22.radius)) {
          if(!isDefined(var_73fb6215ee18ec22.offset)) {
            var_73fb6215ee18ec22.offset = 20;
          }

          if(isent(var_12112c5cb5d8d638[0])) {
            var_73fb6215ee18ec22.objindex = function_dc297429579c6e7f(string(var_73fb6215ee18ec22.index), 0, "ui_icon_zm_objective", undefined, "current", var_12112c5cb5d8d638[0], var_73fb6215ee18ec22.offset, var_12112c5cb5d8d638[3], undefined, 1, 0, undefined, var_73fb6215ee18ec22.var_895bdd0db4c4515);
          } else {
            var_73fb6215ee18ec22.objindex = function_b98d4144845ffc13(string(var_73fb6215ee18ec22.index), 0, "ui_icon_zm_objective", undefined, "current", var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.offset, var_12112c5cb5d8d638[3], undefined, 1, 0, var_73fb6215ee18ec22.var_895bdd0db4c4515);
          }

          continue;
        }

        if(isDefined(var_73fb6215ee18ec22.radius)) {
          if(var_73fb6215ee18ec22.offset > 0) {
            level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_create("testCircle_Orange", utility::getrandompointincircle(var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.offset), var_73fb6215ee18ec22.radius);
          } else {
            level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_create("testCircle_Orange", var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.radius);
          }

          if(var_73fb6215ee18ec22.var_7658622ac37ea4e5) {
            level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size - 1] thread game_utility::function_de7fe184eb0e834c();
            continue;
          }

          level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_showtoall();
        }
      }
    }
  }

  if(isDefined(quest_ref) && isDefined(var_fe0e62bba060478e)) {
    var_f1fda4194b5323db = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

    if(level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed != var_fe0e62bba060478e || level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1 != quest_ref) {
      function_fba942a1cfd85f5d(1, 1, quest_ref, var_fe0e62bba060478e);

      if(level.var_7cdd031e33789da7[quest_ref][var_fe0e62bba060478e] == utility::array_get_first_item(level.var_7cdd031e33789da7[quest_ref])) {
        function_fb3af5600f6a9441(1, 1, quest_ref, var_fe0e62bba060478e);
        return;
      }

      function_fb3af5600f6a9441(2, 1, quest_ref, var_fe0e62bba060478e);
    }
  }
}

function function_38cacc34ddb8431c(player) {
  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  foreach(var_12112c5cb5d8d638 in level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3) {
    if(isDefined(var_12112c5cb5d8d638.radius) == 0) {
      objidpoolmanager::objective_playermask_hidefrom(var_12112c5cb5d8d638.objindex, player);
      continue;
    }

    var_12112c5cb5d8d638 game_utility::questcircle_hidefromplayer(player);
  }
}

function function_1a1a1e0bd84ac45e(player) {
  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  foreach(var_12112c5cb5d8d638 in level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3) {
    if(isDefined(var_12112c5cb5d8d638.radius) == 0) {
      objidpoolmanager::objective_playermask_addshowplayer(var_12112c5cb5d8d638.objindex, player);
      continue;
    }

    var_12112c5cb5d8d638 game_utility::questcircle_showtoplayer(player);
  }
}

function function_5b5c737326035ea(var_f6faf92a6f00f654) {
  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  foreach(var_12112c5cb5d8d638 in level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3) {
    if(var_12112c5cb5d8d638.index == var_f6faf92a6f00f654) {
      if(isDefined(var_12112c5cb5d8d638.radius) == 0) {
        function_935902a323ff8f4a(string(var_12112c5cb5d8d638.index));
      } else {
        var_12112c5cb5d8d638 game_utility::questcircle_delete();
      }

      level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = arrayremove(level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3, var_12112c5cb5d8d638);
      break;
    }
  }
}

function function_317ab028e5aff982() {
  if(isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674.var_b75d36ea70a4ebc9 = 0;
    level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed = undefined;
    level.var_1e1564f4cf6aa674.var_ec54378cf831e7c1 = undefined;
    function_e66ab24194b8627e(1);
  }

  function_b5d75b34f712db9a();
}

function function_b5d75b34f712db9a() {
  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  foreach(var_12112c5cb5d8d638 in level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3) {
    if(isDefined(var_12112c5cb5d8d638.radius) == 0) {
      function_935902a323ff8f4a(string(var_12112c5cb5d8d638.index));
      continue;
    }

    var_12112c5cb5d8d638 game_utility::questcircle_delete();
  }

  level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = [];
}

function function_b0a5181ebe7bb905() {
  return isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_fb36c54defe6a3e0", 0);
}

function function_ad7936cf139a7fd7(var_7c9e4e64512f6acc, var_db116d47ae64a6f2, var_151a167f3d733235 = 5) {
  if(isDefined(level.var_1e1564f4cf6aa674)) {
    if(var_7c9e4e64512f6acc > zm_round_logic::function_67630f81d99519bb() || var_db116d47ae64a6f2 == 1) {
      zm_round_logic::function_6fb49b416d0067a7(var_7c9e4e64512f6acc);
      wait var_151a167f3d733235;
      zm_utility::function_3558e91cc9f432c1(zm_round_logic::function_67630f81d99519bb());
    }
  }
}

function function_f0baf1d85e044baf() {
  level thread function_ad7936cf139a7fd7(15);
}

function function_7fab7522eb770d3d() {
  level thread function_ad7936cf139a7fd7(10);
}

function quest_throttle_wait() {
  if(!isDefined(level.zm_quest_throttle)) {
    level.zm_quest_throttle = throttle::throttle_initialize("zm_quest_throttle", 1, level.framedurationseconds);
  }

  var_8a2ff2df4df7d721 = spawnStruct();
  throttle::throttle_wait_in_queue(level.zm_quest_throttle, var_8a2ff2df4df7d721);
}

function function_9b18c35fba5c3d31() {
  if(utility::ent_flag("field_upgrade_in_use")) {
    return true;
  }

  return false;
}

function function_3cd20480f3896964(pos) {
  foreach(player in level.players) {
    player predictstreamposuntilcleared(pos, 3);
  }
}

function function_7f9022845008a2f9(pos) {
  foreach(player in level.players) {
    player clearpredictedstreampos(pos);
  }
}

function function_2850bf8c7015dc92(var_bd9125e451671092) {
  if(!isarray(var_bd9125e451671092) && var_bd9125e451671092.size != 0) {
    return;
  }

  items = scriptable_group::function_dbae202082772159("common_items");
  items = function_5713d46873b29625(items);

  foreach(item in items) {
    if(isDefined(item)) {
      quest_throttle_wait();

      foreach(zone in var_bd9125e451671092) {
        current_zone = zone_manager::function_90e5c3e2272b0130(item.origin);

        if(!isDefined(current_zone)) {
          continue;
        }

        var_e752ee6e1fff1818 = zone_manager::function_2bcd755aabfd3cad(current_zone);

        if(isDefined(var_e752ee6e1fff1818) && arraycontains(var_bd9125e451671092, var_e752ee6e1fff1818)) {
          level thread common_item::function_869d7676e359a627(item);
          break;
        }
      }
    }
  }
}

function function_ad467a9e3a104c8e(v_position, v_angles, item) {
  spawnoptions = common_item::function_bc5ff2958b71a708(v_position, v_angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  return common_item::function_61c2c0251e742ffd(item, 1, spawnoptions);
}

function function_f6c8318893f5557b(v_position, v_angles, item) {
  item_bundle = getscriptbundle(item);
  spawnoptions = common_item::function_bc5ff2958b71a708(v_position, v_angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  positioningdata = common_item::function_b4bee4333994e45a(v_position, v_angles);
  return common_item::function_2352d25db9e97696(item_bundle, 1, positioningdata, spawnoptions);
}

function function_cfc1e3884ae813ac(v_position, var_e49dbf61bc99e612, item) {
  return common_item::function_47324f290423b2d1(item, v_position, var_e49dbf61bc99e612, 1, 1);
}

function function_fe144040df1a30f5() {
  var_e20a53a4691be8de = 0;

  foreach(weapon in self.primaryinventory) {
    if(!isDefined(weapon) || weapon::isunderwaterweapon(weapon) || weapon::isclimbweapon(weapon) || weapon::isgunlessweapon(weapon) || weapon::ismeleeoverrideweapon(weapon) || weapon.basename == "none" || weapon.inventorytype != "primary") {
      continue;
    }

    var_e20a53a4691be8de++;
  }

  if(var_e20a53a4691be8de > 3) {
    item_weapon::function_d5633f7b51532440({
      #dontdrop: 0, #slotname: #"hash_95573b006ee1ee86"});
    return true;
  }

  return false;
}

function function_55fa563df88a2834(quest_ref, item_ref, var_41f8529e24f6fb4b, player) {
  if(!player) {
    return;
  }

  var_55d1b16ebceb15c7 = function_adfca4f77ce9eb77(quest_ref, player getentitynumber());
  var_de62e2ee16779fce = function_23669314446ef229(quest_ref, player);
  var_96e4faf416364416 = function_4fb414c4dfe38da5(quest_ref, var_de62e2ee16779fce, item_ref, player);
  var_1d501fd0a26de022 = var_41f8529e24f6fb4b;

  if(isDefined(var_55d1b16ebceb15c7) && isDefined(var_de62e2ee16779fce) && isDefined(var_96e4faf416364416) && isDefined(var_1d501fd0a26de022)) {
    var_1541441b498a1355 = function_58a56454a0055b02(var_55d1b16ebceb15c7, var_de62e2ee16779fce, var_96e4faf416364416, var_1d501fd0a26de022);

    foreach(var_704a5c9f731d405a in level.players) {
      var_704a5c9f731d405a thread hud_message::showsplash("zm_quest_item_picked_up", var_1541441b498a1355, player);
    }
  }
}

function private function_58a56454a0055b02(var_24d18526b42f1954, var_af069c5b14ddd941, item_idx, var_70308f36f5a5d868) {
  bitwidth = 4;
  bitshift = 4;
  bitmask = (1 << bitwidth) - 1;
  result = 0;
  result = (result << bitshift) + (var_24d18526b42f1954 &bitmask);
  result = (result << bitshift) + (var_af069c5b14ddd941 &bitmask);
  result = (result << bitshift) + (item_idx &bitmask);
  result = (result << bitshift) + (var_70308f36f5a5d868 &bitmask);
  return result;
}

function function_c3c490f409120802(params) {
  if(isfunction(level.var_fbdc588490ca877d)) {
    level thread[[level.var_fbdc588490ca877d]]();
  }

  quest = get_quest(getxhash(params[0]));
  var_25f11e450f2971b9 = int(params[1] ?? 0) > 0;

  if(!quest.started) {
    iprintlnbold("The quest [" + params[0] + "] has not been started yet!");
    return;
  }

  if(quest.completed) {
    iprintlnbold("The quest [" + params[0] + "] has already been completed!");
    return;
  }

  i = 0;

  while(i < quest.steps.size - 1) {
    function_e65609834444650c(quest.steps[i], 0);
    i += 1;
  }

  if(var_25f11e450f2971b9) {
    function_e65609834444650c(quest.steps[quest.steps.size - 1], 0);
  }
}

function function_11b75e2232ce3d4(params) {
  var_7ca737ef340248b0 = getxhash(params[0]);
  var_25f11e450f2971b9 = int(params[1] ?? 0) > 0;

  foreach(quest_name, var_ce3e191e00ec67c9 in level.var_d5276f667352396b) {
    if(!level.var_d5276f667352396b[quest_name].started) {
      continue;
    }

    if(level.var_d5276f667352396b[quest_name].completed) {
      continue;
    }

    if(!isDefined(level.var_d5276f667352396b[quest_name].steps)) {
      continue;
    }

    var_d9a45ff691ceb40f = function_5cfd067cd06d4e3a(quest_name, level.var_d5276f667352396b[quest_name], var_7ca737ef340248b0);

    if(var_d9a45ff691ceb40f) {
      break;
    }
  }

  if(!isDefined(var_d9a45ff691ceb40f)) {
    return;
  }

  quest = level.var_d5276f667352396b[var_d9a45ff691ceb40f];

  if(!quest.started) {
    iprintlnbold("The quest [" + params[0] + "] has not been started yet!");
    return;
  }

  if(quest.completed) {
    iprintlnbold("The quest [" + params[0] + "] has already been completed!");
    return;
  }

  var_2b724bddd84e15f5 = function_878e500f7d327f32(getxhash(var_d9a45ff691ceb40f), var_7ca737ef340248b0);
  function_17814e7b1d03d00f(var_2b724bddd84e15f5, var_25f11e450f2971b9);
}

function private function_5cfd067cd06d4e3a(quest_name, step, var_7ca737ef340248b0) {
  if(step.ref == var_7ca737ef340248b0) {
    return quest_name;
  }

  if(step.steps.size > 0) {
    foreach(var_ca114aa12dee1e8e in step.steps) {
      var_d9a45ff691ceb40f = function_5cfd067cd06d4e3a(quest_name, var_ca114aa12dee1e8e, var_7ca737ef340248b0);

      if(var_d9a45ff691ceb40f) {
        return var_d9a45ff691ceb40f;
      }
    }
  }
}

function private function_17814e7b1d03d00f(var_2b724bddd84e15f5, var_25f11e450f2971b9 = 0) {
  for(var_56596c3b6373faad = var_2b724bddd84e15f5; isDefined(var_56596c3b6373faad.var_d502348c16c8d691); var_56596c3b6373faad = var_56596c3b6373faad.var_d502348c16c8d691) {
    if(var_56596c3b6373faad.var_d502348c16c8d691.var_e2b145e9336b99d1) {
      i = 0;

      while(i < var_56596c3b6373faad.index) {
        function_e65609834444650c(var_56596c3b6373faad.var_d502348c16c8d691.steps[i], 0);
        i += 1;
      }
    }
  }

  i = 0;

  while(i < var_56596c3b6373faad.index) {
    function_e65609834444650c(var_2b724bddd84e15f5.quest.steps[i], 0);
    i += 1;
  }

  if(var_25f11e450f2971b9) {
    function_e65609834444650c(var_2b724bddd84e15f5, 0);
  }
}

function function_e4eb2d1c1bd8fc4e(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!params.var_27fce690e19877a5) {
    self setscriptablepartstate("sndCrafting", "crafting", 0);
  }

  function_eb3a5a6c3f4f3ba6(params);
  zm_interaction::function_307c21197e0798d4(params.var_c606ae2ef145f67e);
  result = zm_interaction::function_df340931f1a0fe6e(params.hold_time, params.var_b35caf93a1ae502d, params.radius, params.var_ab427d3665ee48f7, params.var_53e80457bcd11c41, params.var_f0d87f75743a9881);

  if(isDefined(self.var_a0de55e36be21b7a)) {
    zm_interaction::function_7c7ed762cd4d0333();
  }

  if(!params.var_5ac1788a1dff4c92) {
    if(result) {
      self setscriptablepartstate("sndCrafting", "success", 0);
    } else {
      self setscriptablepartstate("sndCrafting", "fail", 0);
    }
  }

  function_b94186b3fb991490(params);
  return istrue(result);
}

function function_eb3a5a6c3f4f3ba6(params) {
  assert(isDefined(params.var_d7c6a535c5ff30e1));
  assert(!self.is_crafting);
  function_de7d2c55cb4ba874(params.var_d7c6a535c5ff30e1, params.allow_movement);
  inventory_utility::givegunlessweapon();
  thread utility::function_72b6372d2d8c997(params.gesture ?? "cer_zm_vm_ges_knucklecrack", 1);
}

function function_b94186b3fb991490(params) {
  assert(isDefined(params.var_d7c6a535c5ff30e1));
  assert(self.is_crafting);
  function_76d6e55d7697a2a4(params.var_d7c6a535c5ff30e1);
  inventory_utility::takegunlessweapon();
  self takeweapon(params.gesture ?? "cer_zm_vm_ges_knucklecrack");
}

function private function_de7d2c55cb4ba874(reason, allow_movement) {
  self.is_crafting = 1;
  val::set(reason, "allow_movement", istrue(allow_movement));
  val::set(reason, "killstreaks", 0);
  val::set(reason, "melee", 0);
  val::set(reason, "armor", 0);
  val::set(reason, "usability", 0);
  disable_specific_player_bgb(1);
}

function private function_76d6e55d7697a2a4(reason) {
  self.is_crafting = 0;
  val::reset_all(reason);
  disable_specific_player_bgb(0);
}

function function_7e22d229b62ebe8d() {
  foreach(dawg in level.var_5e6217ef7ffd4108) {
    dawg dodamage(dawg.health, dawg.origin, undefined, undefined, "MOD_CRUSH");
  }

  var_294f90bddc79e02d = getEntArray("veh_remote_turret_zm", "targetname");

  foreach(turret in var_294f90bddc79e02d) {
    turret notify(#"kill_turret", 0, 0, 0);
  }
}

function function_3d98cd2b7249fcbd(var_dc58879cfee40e71, var_ed466fad37317edc, var_cd4667836c1fcc24, var_cd6e6acf7cc22818 = 1) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"blackhole_teleporting");
  self endon(#"hash_319c8abafd318fa");

  if(self.var_a0de55e36be21b7a && self.var_a0de55e36be21b7a Interactionholding::is_open(self)) {
    assertmsg("<dev string:x6e7>");
    return;
  }

  thread zm_interaction::function_307c21197e0798d4(var_ed466fad37317edc, var_cd4667836c1fcc24);
  start_time = gettime();

  while(true) {
    if(utility::ent_flag("pause_quicktime_progress_bar")) {
      waitframe();
      continue;
    }

    time_elapsed = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

    if(time_elapsed >= var_dc58879cfee40e71) {
      thread zm_interaction::function_7c7ed762cd4d0333();
      self notify(#"hash_ac35a31662bb63f");
      return;
    }

    if(var_cd6e6acf7cc22818) {
      progress = time_elapsed / var_dc58879cfee40e71;
    } else {
      progress = (var_dc58879cfee40e71 - time_elapsed) / var_dc58879cfee40e71;
    }

    zm_interaction::function_45e51da251cd5e3a(progress);
    waitframe();
  }
}

function function_2adcdbfad350618() {
  utility::ent_flag_set("pause_quicktime_progress_bar");
}

function function_22b6ab0c275ce00b() {
  utility::ent_flag_clear("pause_quicktime_progress_bar");
}

function function_6adb74d5d90e96f6() {
  self notify(#"hash_319c8abafd318fa");
  utility::ent_flag_clear("pause_quicktime_progress_bar");
  zm_interaction::function_7c7ed762cd4d0333();
}

function private function_6b4dc9f1f5413551(quest) {
  var_c97c1fa76d5f85fe = "<dev string:x753>" + getxhashsourcename(quest.ref) + "<dev string:x75d>";
  devgui::function_9082edeb5db93280(var_c97c1fa76d5f85fe);
  devgui::function_cd4e263c1f3018ae("<dev string:x75f>", "<dev string:x76b>" + getxhashsourcename(quest.ref), &function_6ee9d9e603c42d7a);
  devgui::function_cd4e263c1f3018ae("<dev string:x778>", "<dev string:x786>" + getxhashsourcename(quest.ref), &function_246534d336883f59);
  devgui::function_cd4e263c1f3018ae("<dev string:x795>", "<dev string:x7a0>" + getxhashsourcename(quest.ref), &function_4adc1bae5470d4f3);
  devgui::function_77df7fe7dd273e10();

  foreach(var_f1fda4194b5323db in quest.steps) {
    function_6f2fe2e00a070608(var_f1fda4194b5323db, var_c97c1fa76d5f85fe);
  }
}

function private function_6f2fe2e00a070608(var_f1fda4194b5323db, var_1f08e1dae1c58d65) {
  var_c97c1fa76d5f85fe = var_1f08e1dae1c58d65 + "<dev string:x7ac>" + var_f1fda4194b5323db.index + "<dev string:x7ae>" + getxhashsourcename(var_f1fda4194b5323db.ref) + "<dev string:x75d>";
  devgui::function_9082edeb5db93280(var_c97c1fa76d5f85fe);
  devgui::function_cd4e263c1f3018ae("<dev string:x7b1>", "<dev string:x7be>" + getxhashsourcename(var_f1fda4194b5323db.quest.ref) + "<dev string:x7c7>" + getxhashsourcename(var_f1fda4194b5323db.ref), &function_a92a7831b6b55322);
  devgui::function_cd4e263c1f3018ae("<dev string:x7c9>", "<dev string:x7d7>" + getxhashsourcename(var_f1fda4194b5323db.quest.ref) + "<dev string:x7c7>" + getxhashsourcename(var_f1fda4194b5323db.ref), &function_f4862fe4218197b2);
  devgui::function_77df7fe7dd273e10();

  foreach(var_7542f759b12f5dfb in var_f1fda4194b5323db.steps) {
    function_6f2fe2e00a070608(var_7542f759b12f5dfb, var_c97c1fa76d5f85fe);
  }
}

function function_bc99f123a684344f(quest_ref) {
  var_61fd43f665394cc2 = get_quest(quest_ref);

  if(isDefined(var_61fd43f665394cc2)) {
    devgui::function_9082edeb5db93280("<dev string:x753>" + getxhashsourcename(quest_ref) + "<dev string:x7e1>");
  }
}

function function_c1400a2f4670c23f() {
  devgui::function_77df7fe7dd273e10();
}

function function_1b5b11caffa04d9a(quest_ref, var_fe0e62bba060478e) {
  var_2b724bddd84e15f5 = function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

  if(isDefined(var_2b724bddd84e15f5)) {
    var_56596c3b6373faad = var_2b724bddd84e15f5;

    for(var_c97c1fa76d5f85fe = "<dev string:x7ac>" + var_56596c3b6373faad.index + "<dev string:x7ae>" + getxhashsourcename(var_56596c3b6373faad.ref) + "<dev string:x75d>"; isDefined(var_56596c3b6373faad.var_d502348c16c8d691); var_c97c1fa76d5f85fe = "<dev string:x7ac>" + var_56596c3b6373faad.index + "<dev string:x7ae>" + getxhashsourcename(var_56596c3b6373faad.ref) + "<dev string:x75d>" + var_c97c1fa76d5f85fe) {
      var_56596c3b6373faad = var_56596c3b6373faad.var_d502348c16c8d691;
    }

    devgui::function_9082edeb5db93280("<dev string:x753>" + getxhashsourcename(quest_ref) + "<dev string:x75d>" + var_c97c1fa76d5f85fe + "<dev string:x7eb>");
  }
}

function function_394bdba74beda0aa() {
  devgui::function_77df7fe7dd273e10();
}

function function_6ee9d9e603c42d7a(params) {
  thread start_quest(getxhash(params[0]));
}

function function_246534d336883f59(params) {
  thread restart_quest(getxhash(params[0]));
}

function function_4adc1bae5470d4f3(params) {
  thread quit_quest(getxhash(params[0]));
}

function function_a92a7831b6b55322(params) {
  quest_ref = params[0];
  var_fe0e62bba060478e = params[1];
  var_2b724bddd84e15f5 = function_878e500f7d327f32(getxhash(quest_ref), getxhash(var_fe0e62bba060478e));

  if(!isDefined(var_2b724bddd84e15f5)) {
    return;
  }

  if(!var_2b724bddd84e15f5.quest.started) {
    iprintlnbold("<dev string:x7f4>" + quest_ref + "<dev string:x800>");
    return;
  }

  if(var_2b724bddd84e15f5.quest.completed) {
    iprintlnbold("<dev string:x7f4>" + quest_ref + "<dev string:x81c>");
    return;
  }

  if(var_2b724bddd84e15f5.completed) {
    iprintlnbold("<dev string:x83a>" + var_fe0e62bba060478e + "<dev string:x81c>");
    return;
  }

  function_17814e7b1d03d00f(var_2b724bddd84e15f5);
}

function function_f4862fe4218197b2(params) {
  quest_ref = params[0];
  var_fe0e62bba060478e = params[1];
  var_2b724bddd84e15f5 = function_878e500f7d327f32(getxhash(quest_ref), getxhash(var_fe0e62bba060478e));

  if(!isDefined(var_2b724bddd84e15f5)) {
    return;
  }

  if(!var_2b724bddd84e15f5.quest.started) {
    iprintlnbold("<dev string:x7f4>" + quest_ref + "<dev string:x800>");
    return;
  }

  if(var_2b724bddd84e15f5.quest.completed) {
    iprintlnbold("<dev string:x7f4>" + quest_ref + "<dev string:x81c>");
    return;
  }

  if(var_2b724bddd84e15f5.completed) {
    iprintlnbold("<dev string:x83a>" + var_fe0e62bba060478e + "<dev string:x81c>");
    return;
  }

  function_a92a7831b6b55322(params);
  function_e65609834444650c(var_2b724bddd84e15f5, 0);
}

function private function_b94da42e778631ae(quest_ref) {
  devgui::function_9082edeb5db93280("<dev string:x84b>" + getxhashsourcename(quest_ref) + "<dev string:x75d>");
  devgui::function_cd4e263c1f3018ae("<dev string:x85f>", "<dev string:x877>" + getxhashsourcename(quest_ref), &function_b4fb7852a224c117);
  devgui::function_77df7fe7dd273e10();
}

function private function_b4fb7852a224c117(params) {
  visibility = function_86adcc348d04ff29(getxhash(params[0]), level.player);
  function_98432f89334662d5(getxhash(params[0]), !visibility, level.player);
  function_44fe3dcaa8005357();
}

function private function_efe1c13dd1edb00e(quest_ref, var_1e562e6847201882) {
  var_1088e35aa116a6af = function_dc4d707e25ce44d6(quest_ref, var_1e562e6847201882);

  if(isDefined(var_1088e35aa116a6af)) {
    devgui::function_9082edeb5db93280("<dev string:x84b>" + getxhashsourcename(quest_ref) + "<dev string:x75d>" + getxhashsourcename(var_1088e35aa116a6af) + "<dev string:x75d>");
    devgui::function_cd4e263c1f3018ae("<dev string:x889>", "<dev string:x893>" + getxhashsourcename(quest_ref) + "<dev string:x7c7>" + var_1e562e6847201882, &function_3e5012b361ddb2b8);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_3e5012b361ddb2b8(params) {
  quest_ref = getxhash(params[0]);
  var_1e562e6847201882 = int(params[1]);
  function_414f5738fd71d248(quest_ref, var_1e562e6847201882, level.player);
  function_a57d1f0655542b50(quest_ref, var_1e562e6847201882, level.player);
}

function private function_eea02feb5226b324(quest_ref, var_1e562e6847201882, item_ref, var_806bd72297e91cb4) {
  var_1088e35aa116a6af = function_dc4d707e25ce44d6(quest_ref, var_1e562e6847201882);

  if(isDefined(var_1088e35aa116a6af)) {
    devgui::function_9082edeb5db93280("<dev string:x84b>" + getxhashsourcename(quest_ref) + "<dev string:x75d>" + getxhashsourcename(var_1088e35aa116a6af) + "<dev string:x75d>" + getxhashsourcename(item_ref) + "<dev string:x75d>");
    devgui::function_cd4e263c1f3018ae("<dev string:x8a4>", "<dev string:x8bb>" + getxhashsourcename(quest_ref) + "<dev string:x7c7>" + var_1e562e6847201882 + "<dev string:x7c7>" + getxhashsourcename(item_ref), &function_207a09ecb827c436);

    for(i = 0; i <= var_806bd72297e91cb4; i++) {
      display_text = i == 0 ? "<dev string:x8cb>" : "<dev string:x8d2>" + i;
      devgui::function_cd4e263c1f3018ae(display_text, "<dev string:x8dd>" + getxhashsourcename(quest_ref) + "<dev string:x7c7>" + var_1e562e6847201882 + "<dev string:x7c7>" + getxhashsourcename(item_ref) + "<dev string:x7c7>" + i, &function_8b5efc61a4c8ef7c);
    }

    devgui::function_77df7fe7dd273e10();
  }
}

function private function_207a09ecb827c436(params) {
  quest_ref = getxhash(params[0]);
  var_1e562e6847201882 = int(params[1]);
  item_ref = getxhash(params[2]);
  visibility = function_a2de3395f4d17e42(quest_ref, var_1e562e6847201882, item_ref, level.player);
  function_db2af38a83f7fdc6(quest_ref, var_1e562e6847201882, item_ref, !visibility, level.player);
  function_a57d1f0655542b50(quest_ref, var_1e562e6847201882, level.player);
}

function private function_8b5efc61a4c8ef7c(params) {
  quest_ref = getxhash(params[0]);
  var_1e562e6847201882 = int(params[1]);
  item_ref = getxhash(params[2]);
  var_41f8529e24f6fb4b = int(params[3]);
  function_b5d10e9625f13230(quest_ref, var_1e562e6847201882, item_ref, var_41f8529e24f6fb4b, level.player);
  function_a57d1f0655542b50(quest_ref, var_1e562e6847201882, level.player);
}

function private function_8591adf86cb2e575(params) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x8ee>", 1);
    player setclientomnvar("<dev string:x909>", gettime());
  }
}

function private function_f1ea915fbc8355ce(params) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x8ee>", 2);
    player setclientomnvar("<dev string:x909>", gettime());
  }
}

function private function_88da86e42e9af5ea(params) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x8ee>", 3);
    player setclientomnvar("<dev string:x909>", gettime());
  }
}

function private function_fd9cfe1d0888120c(params) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x8ee>", 4);
    player setclientomnvar("<dev string:x909>", gettime());
  }
}

function private function_71b25956f0df424f(params) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x8ee>", 0);
    player setclientomnvar("<dev string:x909>", gettime());
  }
}

function private function_509752a4eed3d65b() {
  devgui::function_9082edeb5db93280("<dev string:x92b>");
  devgui::function_cd4e263c1f3018ae("<dev string:x941>", "<dev string:x94b>", &function_8591adf86cb2e575);
  devgui::function_cd4e263c1f3018ae("<dev string:x961>", "<dev string:x96c>", &function_f1ea915fbc8355ce);
  devgui::function_cd4e263c1f3018ae("<dev string:x983>", "<dev string:x990>", &function_fd9cfe1d0888120c);
  devgui::function_cd4e263c1f3018ae("<dev string:x9a9>", "<dev string:x9b4>", &function_88da86e42e9af5ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x9cb>", "<dev string:x9d6>", &function_71b25956f0df424f);
  devgui::function_77df7fe7dd273e10();
}

function private function_6a1f8c4f4bf33bf1(quest_ref) {
  return istrue(get_quest(quest_ref).var_f932d7ebb6cec30e);
}