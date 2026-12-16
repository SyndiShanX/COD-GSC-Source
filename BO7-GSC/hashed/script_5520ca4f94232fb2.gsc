/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5520ca4f94232fb2.gsc
**********************************************/

#using script_234514c84a4a2895;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_646ec7796410954f;
#using script_762e73cd6088bff;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\parachute;

#namespace br_gametype_resurgence_loaded;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  level br_gametype_resurgence::init();
  level thread init_callbacks();
  thread function_16e21b9e4987388d();
}

function init_callbacks() {
  level callback::add(#"player_connect", &on_player_connect);
  flags::function_2f3408423ccc9b2e("br_ready_to_jump");
  level callback::add(#"loadout_given", &function_326f7bee23831186);
  level callback::add(#"player_death", &on_player_death);

  if(level.brgametype.var_2b9758b920ef9e26) {
    level callback::add(#"hash_eb54ccc016130a88", &function_c01acc025ced4447);
    level callback::add(#"elimination_assist", &function_c01acc025ced4447);
  }

  if(level.brgametype.loadoutrestore) {
    level.parachutecompletecb = &function_4262ee717fa42ca5;
    level.parachuterestoreweaponscb = &function_66d80248c16cbfc2;
    utility::registersharedfunc(#"gametype", #"hash_e0509a91e608241", &function_4d133214cf1996f5);
  }

  utility::registersharedfunc(#"telemetry", #"hash_c2ff97bbe61f0a3f", &function_db2e4f5a5ec5fa51);
}

function function_16e21b9e4987388d() {
  level endon(#"game_ended");
  level waittill(#"hash_378db2177ffe407a");
  function_6eb3a8084da9a5e9();
  function_394157e11731eff1();
  utility::flag_wait("common_items_init");
  utility::registersharedfunc(#"perk", #"hash_5d3a73dd61783fb1", &function_5b77e2df86bae7c7);

  utility::registersharedfunc(#"loaded", #"hash_92c69cebc395b9e7", &function_644fb8ce5e0d35c5);
}

function function_6eb3a8084da9a5e9() {
  audio_utility::snd_transient_load("mp_gametype_resurgence_loaded");
  level.brgametype.dialogprefix = "dx_br_brdm_";
  game["dialog"]["match_start"] = "ldre_wzan_gmty";
  game["dialog"]["primary_objective_solo"] = "ldre_wzan_gmds";
  game["dialog"]["primary_objective"] = "ldre_wzan_gmds";
}

function function_394157e11731eff1() {
  level.brgametype.settingsbundle = game_utility_mp::function_4b7180ed8c2e9742(#"gametypebundle_resurgence_loaded");
  settingsbundle = level.brgametype.settingsbundle;
  level.brgametype.var_403fa52c46fb8e30 = utility::function_edc4cc03e9e60b3e(@ "hash_f3ebf8dc53417f0d", 1, settingsbundle.specialistquest);

  if(!level.brgametype.var_403fa52c46fb8e30) {
    return;
  }

  level.brgametype.var_9b73a18aa43bd598 = utility::function_edc4cc03e9e60b3e(@ "hash_c86d28c8307edba0", 5, settingsbundle.var_11555365ad4d1e45);
  level.brgametype.var_ce098e89b6ac7591 = utility::function_edc4cc03e9e60b3e(@ "hash_e38f60dee284ade7", 0, settingsbundle.var_e442e22cb6e18e68);
  level.brgametype.var_360de2e5cc1f7e8b = utility::function_edc4cc03e9e60b3e(@ "hash_d1b72153fbee9070", 0, settingsbundle.var_72ab60cab6ba2bb2);
  level.brgametype.var_b1ce9184c443f0f = utility::function_edc4cc03e9e60b3e(@ "hash_9f2645e0d7d2f1db", 1, settingsbundle.var_9be9df7a0ad733bc);
  level.brgametype.var_2b3568093368cdfb = utility::function_edc4cc03e9e60b3e(@ "hash_7782a249fa82a9a0", 1, settingsbundle.var_c4285f0ba4b1de7d);
  level.brgametype.var_2b9758b920ef9e26 = utility::function_edc4cc03e9e60b3e(@ "hash_d4b8d128a548f8cd", 1, settingsbundle.var_2b9758b920ef9e26);
  level.brgametype.loadoutrestore = utility::function_edc4cc03e9e60b3e(@ "hash_924c0684815f2648", 1, settingsbundle.var_fc7d8f99fe681164);
  var_9d7c211bc7637698 = utility::function_49a778e73bbb0f58(@ "hash_d24224c59133e90d", "", settingsbundle.var_9d7c211bc7637698);
  level.brgametype.var_9d7c211bc7637698 = [];

  if(isarray(var_9d7c211bc7637698)) {
    foreach(perk in var_9d7c211bc7637698) {
      level.brgametype.var_9d7c211bc7637698[level.brgametype.var_9d7c211bc7637698.size] = perk.ref;
    }
  } else if(isstring(var_9d7c211bc7637698)) {
    level.brgametype.var_9d7c211bc7637698 = strtok(var_9d7c211bc7637698, ",");
  }

  function_18aedd49792e833e();
  function_7cc635af40e88b79();
}

function function_18aedd49792e833e() {
  var_9dff554a4d28215b = level.perkbundles[level.var_d846c03ec30479ec];
  perklist = specialist_wz::function_3e278e7a9ecce24(var_9dff554a4d28215b);
  perklist = arrayremove(perklist, level.brgametype.var_9d7c211bc7637698);
  level.brgametype.perklist = arrayrandomize(perklist);
}

function function_7cc635af40e88b79() {
  var_fdeadb90ae4759db = level.brgametype.var_9b73a18aa43bd598 + 3;
  assert(var_fdeadb90ae4759db <= 15, "<dev string:x24>");
  level.brgametype.var_cfe82ed90886df00 = utility::array_slice(level.brgametype.perklist, 0, var_fdeadb90ae4759db);
}

function function_30c41469cc7f496f(player, loadoutperks) {
  var_3632a087f9f8e5d9 = [];

  for(index = 0; index < level.brgametype.var_cfe82ed90886df00.size; index++) {
    var_e8624192c63bd52 = var_3632a087f9f8e5d9.size < level.brgametype.var_9b73a18aa43bd598 - 1 ? level.brgametype.var_cfe82ed90886df00[index] : level.var_d846c03ec30479ec;

    if(var_3632a087f9f8e5d9.size >= level.brgametype.var_9b73a18aa43bd598) {
      break;
    }

    if(arraycontains(loadoutperks, var_e8624192c63bd52)) {
      continue;
    }

    var_3632a087f9f8e5d9[var_3632a087f9f8e5d9.size] = var_e8624192c63bd52;
  }

  player.var_9ac7e92c8fc49e31 = var_3632a087f9f8e5d9;
}

function function_274bc4108caee104(player) {
  if(level.gameended) {
    return;
  }

  if(player.var_9ac7e92c8fc49e31.size == 0) {
    loadoutperks = function_a85007d0f11b2a33(player);
    player.var_de38ab3a1731ddfa = loadoutperks;
    function_30c41469cc7f496f(player, loadoutperks);
  }

  if(isPlayer(player) && player::isreallyalive(player) && player.var_5ce06821cf5d5459 < level.brgametype.var_9b73a18aa43bd598) {
    var_49bcbabb372980c3 = player.var_9ac7e92c8fc49e31[player.var_5ce06821cf5d5459] == level.var_d846c03ec30479ec;

    if(var_49bcbabb372980c3) {
      foreach(perk in player.var_da3d5e60fff4deb0) {
        if(isDefined(player.perks[perk])) {
          player perk::removeperk(perk);
        }
      }
    }

    if(!isDefined(player.var_9ac7e92c8fc49e31[player.var_5ce06821cf5d5459])) {
      var_252df44c68aa2e25 = "";
      logstring("[LOADED GAMEMODE] Undefined perk name using quest perk index. Specialist Quest Perk Index : " + player.var_5ce06821cf5d5459);
      logstring("[LOADED GAMEMODE] Elimination Count for Specialist : " + level.brgametype.var_9b73a18aa43bd598);

      foreach(perkname in player.var_9ac7e92c8fc49e31) {
        var_252df44c68aa2e25 += perkname + " ";
      }

      logstring("[LOADED GAMEMODE] Perk List in pool : " + var_252df44c68aa2e25);
    }

    player perk::giveperk(player.var_9ac7e92c8fc49e31[player.var_5ce06821cf5d5459]);
    player thread points::doscoreevent(#"hash_66e08a2c099227ff");
    var_362d72c356b64e2c = var_49bcbabb372980c3 ? #"hash_b2303a59d6056f56" : #"hash_e1d344dd9cbf9d85";
    player playlocalsound(var_362d72c356b64e2c);

    if(!isDefined(player.var_da3d5e60fff4deb0)) {
      player.var_da3d5e60fff4deb0 = [];
    }

    player.var_da3d5e60fff4deb0[player.var_da3d5e60fff4deb0.size] = player.var_9ac7e92c8fc49e31[player.var_5ce06821cf5d5459];
    function_c1b8f4d072ad74d4(player);
    player.var_5ce06821cf5d5459++;

    if(player.var_5ce06821cf5d5459 > player.var_526c3f4b93e0afe8) {
      player.var_526c3f4b93e0afe8 = player.var_5ce06821cf5d5459;
    }
  }
}

function function_d78d8212de58811f(player) {
  if(player namespace_e23161b62724bb79::hasspecialist()) {
    player namespace_e23161b62724bb79::function_ec503f4c3a80f26b();
  }

  foreach(perk in player.var_da3d5e60fff4deb0) {
    player perk::removeperk(perk);
  }

  player.var_da3d5e60fff4deb0 = [];
}

function function_47046302739c58c7(player) {
  function_d78d8212de58811f(player);

  if(function_369dd21b80a56972(player) && !player namespace_e23161b62724bb79::hasspecialist()) {
    player perk::giveperk(level.var_d846c03ec30479ec);
  } else if(!function_369dd21b80a56972(player)) {
    for(index = 0; index < player.var_5ce06821cf5d5459; index++) {
      player perk::giveperk(player.var_9ac7e92c8fc49e31[index]);

      if(!isDefined(player.var_da3d5e60fff4deb0)) {
        player.var_da3d5e60fff4deb0 = [];
      }

      player.var_da3d5e60fff4deb0[player.var_da3d5e60fff4deb0.size] = player.var_9ac7e92c8fc49e31[index];
    }
  }

  function_c1b8f4d072ad74d4(player);
}

function function_a7397b26fd6bc695(player) {
  if(player.var_5ce06821cf5d5459 > 0 && !function_369dd21b80a56972(player)) {
    player.var_5ce06821cf5d5459--;
  }
}

function function_c1b8f4d072ad74d4(player) {
  player.var_af6bc38331c414d = player.var_da3d5e60fff4deb0;
  player namespace_e23161b62724bb79::function_173a7a25c20d9891();
}

function on_player_connect(params) {
  player = self;
  player.var_5ce06821cf5d5459 = 0;
  player.var_da3d5e60fff4deb0 = [];
  player.var_9ac7e92c8fc49e31 = [];
  player.var_de38ab3a1731ddfa = [];
  player.var_526c3f4b93e0afe8 = 0;
}

function on_player_death(deathdata, victim = deathdata.victim, attacker = deathdata.attacker) {
  if(attacker != victim && !level.brgametype.var_2b9758b920ef9e26) {
    function_274bc4108caee104(attacker);
  }

  if(level.brgametype.var_b1ce9184c443f0f) {
    function_a7397b26fd6bc695(victim);
  }
}

function function_c01acc025ced4447(params) {
  if(isDefined(self)) {
    function_274bc4108caee104(self);
  }
}

function function_326f7bee23831186(params) {
  player = self;
  loadoutperks = function_a85007d0f11b2a33(player);

  if(loadoutperks.size <= 0) {
    logstring("[LOADED GAMEMODE] Player has no loadout perks set:" + player.name);
  }

  if(function_94045952d433bb26(player, loadoutperks)) {
    player.var_5ce06821cf5d5459 = 0;
  }

  if(player.var_de38ab3a1731ddfa.size == 0 || !arraycompare(player.var_de38ab3a1731ddfa, loadoutperks)) {
    function_30c41469cc7f496f(player, loadoutperks);
    player.var_de38ab3a1731ddfa = loadoutperks;
  }

  function_47046302739c58c7(player);
  player.var_bbf688d90abc1e52 = self.class;
}

function function_4262ee717fa42ca5() {
  parachute::parachutecompletedefault();
  self.var_cfc7100274835531 = 1;
}

function function_66d80248c16cbfc2() {
  if(self.var_cfc7100274835531) {
    br::nakeddrop();
    return;
  }

  br::loadoutdrop();
}

function function_4d133214cf1996f5() {
  self.var_cfc7100274835531 = undefined;
}

function function_5b77e2df86bae7c7(spawnoptions) {}

function function_94045952d433bb26(player, loadoutperks) {
  shouldreset = 0;

  if(function_369dd21b80a56972(player)) {
    return 0;
  }

  if(level.brgametype.var_360de2e5cc1f7e8b) {
    return 1;
  }

  if(level.brgametype.var_ce098e89b6ac7591) {
    if(player.var_bbf688d90abc1e52 != player.class) {
      shouldreset = 1;
    } else if(!arraycompare(player.var_de38ab3a1731ddfa, loadoutperks)) {
      shouldreset = 1;
    }
  }

  return shouldreset;
}

function function_a85007d0f11b2a33(player) {
  return player.pers["loadoutPerks"];
}

function function_369dd21b80a56972(player) {
  return player.var_5ce06821cf5d5459 == level.brgametype.var_9b73a18aa43bd598 && level.brgametype.var_2b3568093368cdfb;
}

function function_db2e4f5a5ec5fa51() {
  player = self;
  player dlog_recordplayerevent("dlog_event_br_res_loaded_match_end_supp", ["has_specialist", player namespace_e23161b62724bb79::hasspecialist(), "perks_unlocked", player.var_526c3f4b93e0afe8 ?? 0, "game_type", game_utility::function_e9de4eeab29754c3()]);
}

function function_644fb8ce5e0d35c5(args) {
  if(args.size == 0) {
    return;
  }

  command = args[0];
  player = level.player;

  if(command == "<dev string:xaa>") {
    function_274bc4108caee104(player);
    return;
  }

  if(command == "<dev string:xb4>") {
    if(player.var_5ce06821cf5d5459 > 0) {
      player.var_5ce06821cf5d5459--;
      function_47046302739c58c7(player);
    }
  }
}

# /