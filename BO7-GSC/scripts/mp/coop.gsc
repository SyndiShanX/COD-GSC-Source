/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\coop.gsc
**************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using scripts\mp\agents\agent_utils.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_60cd1c57e94be8d7;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\squad_notification;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace coop;

function private autoexec __init__system__() {
  system::register(#"coop", undefined, &pre_main, undefined);
}

function private pre_main() {
  setdvarifuninitialized(@ "hash_1aafe4e89bdab328", 120);
  setdvarifuninitialized(@ "hash_d5d17ffd60db08fc", 0);
  setdvarifuninitialized(@ "hash_687467591b3414bd", 5);
  setdvarifuninitialized(@ "hash_b69915ff26107a89", -1);
  setdvarifuninitialized(@ "hash_85d1dfb1364cfef4", 0);
  setdvarifuninitialized(@ "hash_70e0b48e9ed1fb6f", 0);
  setdvarifuninitialized(@ "hash_fad480b7b3734a97", 1);
  setdvarifuninitialized(@ "hash_f9e79bfa26284f02", 1);
  setdvarifuninitialized(@ "hash_61fb74018ddc6bea", 0);
  setDvar(@ "hash_a6b2701d60f1b815", 0);
  level._effect["vfx_pullforward_3p_teleport"] = loadfxasset("vfx_sat_wc_chr_pull_forward_burst");
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_37904b06ac0bfaf1);
  level callback::add(#"hash_8f04f402f9d538d4", &function_812baeb225820d88);
  level callback::add(#"hash_6b9543d4417040a", &function_cc279baa40340449);
  level callback::add(#"hash_2f4476d05c5a28e6", &function_98c7be7c1655efc4);
  level.var_c549dc94926fcc57 = &function_64817edb5faeca93;

  setdvarifuninitialized(@ "hash_cb9489aecc9a5cc1", 0);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c4e9a44fe95e0dae", &function_13492774a5b1aa47);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_34381bd9fea7c6ae", &function_8b5e14b5cda75423);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b3da3fa26521a462", &debug_world_fade);
}

function function_dcad0253131f704b() {}

function private function_13492774a5b1aa47(params) {
  cinematicname = params[0] ?? "";
  level thread function_dd1f5272db910886(cinematicname, {
    #players: [self]
  });
}

function private function_8b5e14b5cda75423(params) {
  scenename = params[0] ?? "";
  players = level.players;

  if(isPlayer(self)) {
    squad = teams::function_72b89edf6b47c40a(self);
    players = squad.players;
  }

  setDvar(@ "hash_810e50766e7264d4", 1);
  setDvar(@ "hash_cffb92d798962e79", 0);
  setDvar(@ "hash_75386e2ad496a07a", 3);
  setDvar(@ "r_ssrmode", 2);
  setDvar(@ "r_texfilter", 5);
  setDvar(@ "hash_5b1b97d800e6521a", 2);
  setDvar(@ "hash_143a1e29e4919916", 0);
  setDvar(@ "hash_9dae7d2931a373dd", 0);
  setDvar(@ "hash_f1d740f1f4306d8f", 0);
  setDvar(@ "hash_3dc4c955c68f0e3", 500);
  setDvar(@ "hash_bd8b77266f341d71", 500);

  foreach(s_scene in level.var_8b929db1c0421d07) {
    if(s_scene.script_scenescriptbundle == scenename) {
      s_scene thread debug_igc_thread(scenename, players);
      return;
    }
  }
}

function private debug_world_fade(params) {
  if(isPlayer(self)) {
    if(!self.debug_world_fade) {
      val::set("debug_world_fade", "world_fade", 1);
      val::set("debug_world_fade", "show_hud", 0);
    } else {
      val::reset_all("debug_world_fade");
    }

    self.debug_world_fade = self.debug_world_fade ? undefined : 1;
  }
}

function private debug_igc_thread(scenename, players) {
  self notify(#"hash_62931bad26b7e13b");
  self endon(#"hash_62931bad26b7e13b");
  scene::pre_stream(players, undefined, -1);
  var_5fe6f7bff03b0dc4 = gettime() + 5000;
  msg = "Prestreaming " + scenename + " ";

  if(!isDefined(level.var_5e87f19df8b72ab5)) {
    hudelem = newhudelem();
    hudelem.alignx = "center";
    hudelem.aligny = "middle";
    hudelem.x = 320;
    hudelem.y = 320;
    hudelem.foreground = 1;
    hudelem.color = (1, 0.33, 0.33);
    hudelem.fontscale = 2;
    level.var_5e87f19df8b72ab5 = hudelem;
  }

  foreach(player in players) {
    player val::set("debug_igc_thread", "hide", 2);
    player val::set("debug_igc_thread", "damage", 0);
    player val::set("debug_igc_thread", "ignoreme", 1);
    player val::set("debug_igc_thread", "weapon", 0);
  }

  while(gettime() < var_5fe6f7bff03b0dc4) {
    if(isDefined(level.var_5e87f19df8b72ab5)) {
      level.var_5e87f19df8b72ab5 setdevtext(msg + int((var_5fe6f7bff03b0dc4 - gettime()) / 1000));
    }

    wait 1;
  }

  if(isDefined(level.var_5e87f19df8b72ab5)) {
    level.var_5e87f19df8b72ab5 destroy();
    level.var_5e87f19df8b72ab5 = undefined;
  }

  waitframe();
  scene::play(players);

  foreach(player in players) {
    player val::reset_all("debug_igc_thread");
  }
}

function function_dd1f5272db910886(var_58bb242dbcd8b7e1, options) {
  self notify(#"hash_67e2a4a77a95f8a1");
  self endon(#"hash_67e2a4a77a95f8a1");
  assert(isstring(var_58bb242dbcd8b7e1));
  squad = options.squad;

  while(!isDefined(squad)) {
    if(isstruct(self) && self != level && isarray(self.players)) {
      squad = self;
      break;
    }

    if(isarray(options.players) && isPlayer(options.players[0])) {
      squad = teams::function_72b89edf6b47c40a(options.players[0]);
    } else {
      assert(level.var_91466c5be0885e53);
      squad = teams::function_72b89edf6b47c40a(level.players[0]);
    }

    if(isDefined(squad)) {
      options.squad = squad;
      break;
    }

    waitframe();
  }

  var_48b1eea32dd9b523 = squad function_9bd80c0b7d85aef7();
  assert(isstruct(squad));
  assert(isarray(squad.players));

  if(options.var_1fea8eb2ea91b7ac) {
    squad utility::ent_flag_set("squad_play_begin");
  } else {
    assert(squad utility::ent_flag("<dev string:x24>"), "<dev string:x35>");
  }

  if(isarray(options.structs)) {
    function_4b925fa6e959c883(squad, options.structs);
  }

  squad player_ready_check(squad, 1);

  if(!isDefined(options.var_227ead15d2892709)) {
    options.var_227ead15d2892709 = !options.var_f30dcea9829795ca;
  }

  squad function_164d95b45992525(options);

  if(!function_7ca3c7aac4a3136b()) {
    if(isarray(options.structs)) {
      foreach(player in squad.players) {
        function_c89f335dd8d1333b(squad, player);
      }
    }

    if(isDefined(options.flag)) {
      level utility::flag_set(options.flag);
    }

    foreach(player in squad.players) {
      player utility::letterbox_enable(0, 0);
    }

    return;
  }

  if(utility::issharedfuncdefined(#"OVERLORD", #"hash_5041a8f1a1c8b981")) {
    utility::callsharedfunc(#"OVERLORD", #"hash_5041a8f1a1c8b981", squad.players);
  }

  if(isDefined(options.var_a012c884853e8bb6)) {
    level utility::flag_set(options.var_a012c884853e8bb6);
  }

  squad thread squad_movie_wait(var_58bb242dbcd8b7e1, options);
  squad utility::ent_flag_wait("bink_complete" + "_" + var_58bb242dbcd8b7e1);
  squad utility::ent_flag_clear("bink_complete" + "_" + var_58bb242dbcd8b7e1);

  foreach(player in squad.players) {
    player utility::letterbox_enable(0, 2);
  }

  if(isDefined(options.flag)) {
    level utility::flag_set(options.flag);
  }

  waitframe();
}

function function_7ca3c7aac4a3136b() {
  return !getdvarint(@ "hash_d519483cd05fc667", 0);
}

function function_6b96c51a1cdab478(options) {
  if(!isDefined(options.var_227ead15d2892709)) {
    options.var_227ead15d2892709 = 0;
  }

  if(!isDefined(options.var_9172157ef0919145)) {
    options.var_9172157ef0919145 = 0;
  }

  options.spawnpoints = options.structs;
  function_4b925fa6e959c883(options.squad, options.structs);
  function_a9cf9217d1f518(options);

  foreach(player in options.squad.players) {
    function_c89f335dd8d1333b(options.squad, player);
  }

  foreach(player in options.squad.players) {
    player function_bc948fc39bbbb4bc(1, "teleport_no_cinematic");
  }

  utility::players_stream_wait(options.squad.players);

  foreach(player in options.squad.players) {
    player function_bc948fc39bbbb4bc(0, "teleport_no_cinematic");
  }
}

function function_520fd73ba7d8bf31(var_de6b8b26899ec0b7 = 1, var_1ea11c0cf4f8a35d = 1) {
  level thread callback::callback(#"hash_b36aa9fa15cccf82");
  var_5c34f4fc27000b0f = [];
  assert(level.var_91466c5be0885e53);

  foreach(player in level.players) {
    if(player && player isconnected() && player.sessionstate == "playing") {
      player function_eb6e09941acb48e9();
      var_5c34f4fc27000b0f[var_5c34f4fc27000b0f.size] = player.team;
    }
  }

  var_8dd99459bf87533e = createentitytypemask(["etype_corpse", "etype_missile"]);
  cleanupents = getentarraybytype(var_8dd99459bf87533e);

  foreach(entity in cleanupents) {
    if(!isDefined(entity)) {
      continue;
    }

    entity delete();
  }

  if(isDefined(level.agentarray) && var_de6b8b26899ec0b7) {
    foreach(agent in level.agentarray) {
      if(isalive(agent) && isDefined(agent.team) && !arraycontains(var_5c34f4fc27000b0f, agent.team)) {
        agent.nocorpse = 1;
        agent.var_a13bed1ac47e1b2c = 1;
        agent.dropweapon = 0;

        if(agent.magic_bullet_shield) {
          agent ai::stop_magic_bullet_shield();
        }

        agent agent_utils::despawnagent();
      }
    }
  }

  if(var_1ea11c0cf4f8a35d) {
    lootarray = getlootscriptablearray();

    foreach(loot in lootarray) {
      common_item::function_869d7676e359a627(loot);
    }
  }

  stopallrumbles();
}

function private function_a9cf9217d1f518(options) {
  if(options.ignore_cleanup) {
    return;
  }

  if(level.gametypebundle.var_ed644d8136588392) {
    level function_520fd73ba7d8bf31();
  }

  if(isarray(options.squad.players) && isDefined(level.var_2a486bda36a2b6e1)) {
    options.var_3f2a8f26b3615c7a = 1;

    if(!isDefined(options.var_9172157ef0919145)) {
      options.var_9172157ef0919145 = !options.var_f30dcea9829795ca;
    }

    options.squad[[level.var_2a486bda36a2b6e1]](options);

    if(!options.var_227ead15d2892709 && options.var_9172157ef0919145) {
      foreach(player in options.squad.players) {
        player thread player_fade_with_shader(0, 0.5);
      }
    }
  }
}

function function_84a4cb79f12b855() {
  assert(level.var_91466c5be0885e53);

  foreach(player in level.players) {
    if(player.var_76d11c34dc9ca0bf) {
      player.var_76d11c34dc9ca0bf = undefined;
      player thread playerlogic::spawnclient();
    }
  }
}

function function_4b925fa6e959c883(squad, structarray) {
  squad.var_2a967179b9d0ed94 = structarray;
}

function function_761eb84760d675ac(squad) {
  assert(isPlayer(self));
  result = undefined;

  if(isarray(squad.var_2a967179b9d0ed94) && squad.var_2a967179b9d0ed94.size > 0) {
    foreach(index, squadplayer in squad.players) {
      if(squadplayer == self) {
        index = int(clamp(index, 0, squad.var_2a967179b9d0ed94.size - 1));
        return squad.var_2a967179b9d0ed94[index];
      }
    }
  }

  return result;
}

function function_c89f335dd8d1333b(squad, player) {
  assert(isstruct(squad));
  assert(isPlayer(player));
  var_a1e68c33991c906f = player function_761eb84760d675ac(squad);
  teleport_player(player, var_a1e68c33991c906f);
}

function teleport_player(player, var_a1e68c33991c906f, var_e91a77b6cacb895d = 0) {
  assert(isPlayer(player));

  if(player.sessionstate != "playing") {
    return;
  }

  if(!isDefined(var_a1e68c33991c906f.origin)) {
    return;
  }

  playFX(level._effect["vfx_pullforward_3p_teleport"], var_a1e68c33991c906f.origin + (0, 0, 0));
  player function_bc948fc39bbbb4bc(1, "player_teleport");

  if(player vehicle::is_in_vehicle()) {
    vehicle = player vehicle::get_vehicle();
    seat = vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, player);
    vehicle_occupancy::exit(vehicle, seat, player);
  }

  player notify(#"skydive_end");
  player cancelmantle();
  player dropoffascender();
  player cancelgrapple();
  player skydive_interrupt();
  player function_64f1800c957cf63c();

  if(var_e91a77b6cacb895d) {
    waitframe();
  }

  player dontinterpolate();
  player setOrigin(var_a1e68c33991c906f.origin);

  if(isDefined(var_a1e68c33991c906f.angles)) {
    player setplayerangles(var_a1e68c33991c906f.angles);
  }

  player function_a4a572d8d09b0f46();
  player function_bc948fc39bbbb4bc(0, "player_teleport");
  player setvelocity((0, 0, 0));
  player setstance("stand", 1, 1);
  player cleardamageindicators();
  player utility::callsharedfunc(#"damage_effects", #"hash_7ff5e70e05a98fb0");
  player.var_cdd6f983c2cfdff = var_a1e68c33991c906f.origin;
}

function teleport_players(players, var_2a967179b9d0ed94) {
  assert(isarray(players));
  assert(isarray(var_2a967179b9d0ed94));
  function_4b925fa6e959c883(level, var_2a967179b9d0ed94);

  foreach(player in players) {
    function_c89f335dd8d1333b(level, player);
  }
}

function function_bc948fc39bbbb4bc(var_94d1ab5da995e573, str_id, visible = 1, hidehud = 1) {
  if(var_94d1ab5da995e573) {
    if(player::isinlaststand(self)) {
      val::set(str_id, "fire", 0);
    }

    if(!visible) {
      val::set(str_id, "hide", 2);
    }

    if(hidehud) {
      val::set(str_id, "show_hud", 0);
    }

    val::set(str_id, "action_slot_weapon", 0);
    val::set(str_id, "ads", 0);
    val::set(str_id, "armor", 0);
    val::set(str_id, "crouch", 0);
    val::set(str_id, "damage", 0);
    val::set(str_id, "interactions", 0);
    val::set(str_id, "killstreaks", 0);
    val::set(str_id, "melee", 0);
    val::set(str_id, "allow_movement", 0);
    val::set(str_id, "offhand_primary_weapons", 0);
    val::set(str_id, "offhand_secondary_weapons", 0);
    val::set(str_id, "prone", 0);
    val::set(str_id, "allow_revive_teammate", 0);
    val::set(str_id, "supers", 0);
    val::set(str_id, "usability", 0);
    val::set(str_id, "vehicle_use", 0);
    val::set(str_id, "weapon_switch", 0);
    val::set(str_id, "weapon", 0);
    val::set(str_id, "freezecontrols", 1);
    val::set(str_id, "ignoreme", 1);
    return;
  }

  val::reset_all(str_id);
}

function private function_d4282187ba0b2786(Initiator, structs) {
  if(!isvector(Initiator)) {
    Initiator = Initiator.origin;
  }

  if(!isvector(Initiator)) {
    return;
  }

  if(!structs) {
    return;
  }

  if(!isarray(structs)) {
    structs = [structs];
  }

  foreach(struct in structs) {
    dest = isvector(struct) ? struct : struct.origin;

    if(isvector(dest) && distancesquared(dest, Initiator) > 1000000) {
      return;
    }
  }

  return 1;
}

function player_ready_check(squad = undefined, var_5c2c32049337d029 = 1, var_42ec18d7ef190db7 = 1) {
  start = gettime();

  while(!isDefined(level.players) || level.players.size == 0) {
    waitframe();
  }

  while(!isDefined(squad)) {
    assert(level.var_91466c5be0885e53);
    squad = teams::function_72b89edf6b47c40a(level.players[0]);

    if(isDefined(squad)) {
      break;
    }

    waitframe();
  }

  if(squad utility::ent_flag("player_ready_check")) {
    return true;
  }

  var_b81e67f749bfcd5e = gettime() + getdvarint(@ "hash_1aafe4e89bdab328") * 1000;

  for(waitseconds = 0; gettime() < var_b81e67f749bfcd5e && squad function_fb984b32fc1d9bf9() < squad function_b94746b692bbca7c(); waitseconds++) {
    squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() waiting on party " + squad function_fb984b32fc1d9bf9() + "/" + squad function_b94746b692bbca7c() + " " + waitseconds);
    squad function_58789647c0a8d6fb();
    wait 1;
  }

  if(squad.players.size < squad function_b94746b692bbca7c()) {
    squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() PLAYER_READY_CHECK_TIMEOUT " + squad.players.size + "/" + squad function_b94746b692bbca7c());
  } else {
    squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() party present " + squad function_fb984b32fc1d9bf9() + "/" + squad function_b94746b692bbca7c());
  }

  var_a3cef0578025f18f = 0;
  waitseconds = 0;

  while(var_42ec18d7ef190db7) {
    var_fc4beb30ca2ae42d = 1;

    foreach(player in squad.players) {
      if(player.var_76d11c34dc9ca0bf) {
        continue;
      }

      if(player.sessionstate != "playing") {
        var_fc4beb30ca2ae42d = 0;
        break;
      }
    }

    squad function_58789647c0a8d6fb();

    if(var_fc4beb30ca2ae42d) {
      squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() all spawned");
      break;
    }

    if(gettime() > var_a3cef0578025f18f) {
      squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() waiting for all to spawn " + waitseconds);
      var_a3cef0578025f18f = gettime() + 1000;
      waitseconds++;
    }

    waitframe();
  }

  level utility::flag_set("player_ready_check");
  squad utility::ent_flag_set("player_ready_check");

  if(var_5c2c32049337d029) {
    squad playerlogic::function_d768bf3c1401c6f3(undefined, "Squad player_ready_check() ready.");
    squad utility::ent_flag_wait("squad_play_begin");
  }

  return false;
}

function function_4accf94162189d75() {}

function squad_movie_wait(var_58bb242dbcd8b7e1 = undefined, options = undefined) {
  level endon(#"game_ended");
  squad = self;
  assert(isarray(squad.players));
  squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "squad_movie_wait() called");
  var_8eb50b495cebd4b6 = 0;
  var_75e6d406cbbb7340 = 0;
  var_2dc72a4a57602214 = options.var_2dc72a4a57602214;
  var_3363e9df0e40551b = !isDefined(var_58bb242dbcd8b7e1);
  var_32fbe678a0bfe2e6 = (var_3363e9df0e40551b ? utility::callsharedfunc(#"coop", #"hash_4aaedbb78cff8174", squad.players[0]) : var_58bb242dbcd8b7e1) ?? "";

  if(options.var_85d59f1ffafd1405) {
    if(!isDefined(options.var_17e6d63e925355f9)) {
      options.var_17e6d63e925355f9 = "total_black";
    }
  }

  if(options.var_9f4f6422bf3c04b4) {
    if(!isDefined(options.var_6365704237b3e0fc)) {
      options.var_6365704237b3e0fc = "total_black";
    }
  }

  var_5e35119886b112e6 = var_3363e9df0e40551b ? getdvarint(@ "hash_61fb74018ddc6bea", 0) : 0;
  var_2c714a609b237d9c = getdvarint(@ "hash_687467591b3414bd", 0);
  var_bf3f2de1d9355f7f = var_2c714a609b237d9c * 1000;
  assert(var_3363e9df0e40551b || squad utility::ent_flag("<dev string:x24>"), "<dev string:x7c>");

  if(!var_3363e9df0e40551b && !isDefined(var_2dc72a4a57602214)) {
    squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "squad notify/endon 'squad_movie_all'");
    squad.var_62c7b7472b8ae149 = var_58bb242dbcd8b7e1;
    squad notify(#"squad_movie_all");
    squad endon(#"squad_movie_all");
  } else if(var_3363e9df0e40551b && isDefined(var_2dc72a4a57602214)) {
    assert(var_2dc72a4a57602214.size <= 1);

    foreach(player in var_2dc72a4a57602214) {
      player endon(#"hash_a2507ffa9a254c4f");
    }
  }

  var_2cdcf37002bc8fd = "bink_complete";

  if(!var_3363e9df0e40551b) {
    var_2cdcf37002bc8fd = "bink_complete" + "_" + var_58bb242dbcd8b7e1;
  }

  if(getdvarint(@ "hash_6a0f155a2264c61e") == 1) {
    squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "CINE_FORCE_NONE skipped");
    squad function_e898bd3317a1c67e(var_58bb242dbcd8b7e1, var_2cdcf37002bc8fd, var_2dc72a4a57602214);
    return;
  }

  squad thread function_29b47287de75bde0(var_58bb242dbcd8b7e1, 50, var_2dc72a4a57602214);
  var_7f62e043c6359ad2 = options.skip ?? 1;
  var_26c39e21f22efcb3 = getdvarint(@ "hash_70e0b48e9ed1fb6f", 0);

  if(var_26c39e21f22efcb3) {
    var_fe8f20474765c1e4 = 0;
    var_287d1eb59659426e = 0;

    foreach(player in squad.players) {
      if(isDefined(var_2dc72a4a57602214) && !arraycontains(var_2dc72a4a57602214, player)) {
        continue;
      }

      var_287d1eb59659426e++;

      if(player utility::callsharedfunc(#"cinematic", #"hash_c38a697a104f0b6f", var_32fbe678a0bfe2e6) ?? 1) {
        var_fe8f20474765c1e4++;
      }
    }

    if(var_26c39e21f22efcb3 == 1 && var_fe8f20474765c1e4 == 0 || var_26c39e21f22efcb3 == 2 && var_fe8f20474765c1e4 < var_287d1eb59659426e) {
      if(!isDefined(options)) {
        options = {};
      }

      options.skip = 0;
    }
  }

  foreach(player in squad.players) {
    if(isDefined(var_2dc72a4a57602214) && !arraycontains(var_2dc72a4a57602214, player)) {
      continue;
    }

    player function_5c30b188e14a5ca3(squad, "start", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd);
  }

  if(!var_3363e9df0e40551b && !options.var_f30dcea9829795ca) {
    wait 0.25;
  }

  if(options.var_85d59f1ffafd1405) {
    var_e7e4c462ee30436a = gettime() + options.var_85d59f1ffafd1405 * 1000;
    squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "FadeStartHold " + options.var_85d59f1ffafd1405 + " seconds.");

    while(gettime() < var_e7e4c462ee30436a) {
      foreach(player in squad.players) {
        if(isDefined(var_2dc72a4a57602214) && !arraycontains(var_2dc72a4a57602214, player)) {
          continue;
        }

        player function_5c30b188e14a5ca3(squad, "active_settings", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd);
      }

      waitframe();
    }
  }

  starttime = gettime();
  timeoutms = (options.timeout ?? 0) * 1000;
  timeouttime = starttime + timeoutms;
  var_b8d2e1a718a35f90 = 0;
  var_dafda11a5ae8c158 = undefined;
  var_74807152cbcc81c = isarray(options.structs);
  var_598865406adf5ea9 = undefined;
  var_865e25eef6d35165 = 0;
  var_b00c7a00550d4e87 = 0;
  var_775a7eaa6f811d3e = 0;
  var_2534466c004ea849 = [];
  var_4b12f9a65bf9e30e = [];
  var_4a2f2c9b0f37bfd6 = [];
  var_ebb23af58dc180b = [];
  var_16c231ff8c67f641 = [];
  var_7b9f88da61238c69 = [];

  while(true) {
    now = gettime();
    var_fd39f133321711b1 = var_865e25eef6d35165;
    var_b12c48384a14d89b = var_b00c7a00550d4e87;
    var_865e25eef6d35165 = 0;
    var_b00c7a00550d4e87 = var_2dc72a4a57602214.size ?? squad.players.size;
    var_9e7e94bf96a3c74 = 0;
    var_68efaf8941173f4e = 0;
    var_7ec116158e5dcc5a = 0;
    var_5efbb0c94a856184 = var_8eb50b495cebd4b6;
    var_d75da918241e14be = var_75e6d406cbbb7340;
    var_c1bf13bce657de68 = [];
    var_d81d24e66a35e4b = var_b12c48384a14d89b > 1 && var_fd39f133321711b1 > 0 && var_fd39f133321711b1 < var_b12c48384a14d89b;

    foreach(player in squad.players) {
      var_47046145f552ee4e = player.sessionsquadid != squad function_9bd80c0b7d85aef7();
      var_86621fdabdcc7992 = function_d0f6d5a10c79bbe5(player);
      playerentnum = player getentitynumber();
      playerkey = player function_f6297ef2ea83ef47();

      if(var_d81d24e66a35e4b) {
        var_7b9f88da61238c69[playerkey] = (var_7b9f88da61238c69[playerkey] ?? 0) + level.framedurationseconds;
      } else {
        var_7b9f88da61238c69[playerkey] = undefined;
      }

      var_c1bf13bce657de68[playerkey] = !isDefined(var_2dc72a4a57602214) || arraycontains(var_2dc72a4a57602214, player);

      if(var_c1bf13bce657de68[playerkey]) {
        var_9e7e94bf96a3c74++;

        if(!player utility::function_9a642b48e5d7a5af()) {
          var_7ec116158e5dcc5a++;
        }
      }

      var_df18e3148ce20c2d = var_5e35119886b112e6 > 0 && !var_4b12f9a65bf9e30e[playerkey] && var_7b9f88da61238c69[playerkey] && var_7b9f88da61238c69[playerkey] >= var_5e35119886b112e6;

      if(var_df18e3148ce20c2d) {
        if(!player utility::ent_flag(var_2cdcf37002bc8fd)) {
          squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Giving up waiting on player " + playerentnum);
        }

        player utility::ent_flag_set(var_2cdcf37002bc8fd);
      }

      var_464438518c40c4fb = function_56e7612ea9a99c63(player.guid);

      if(var_464438518c40c4fb != (var_2534466c004ea849[playerkey] ?? 0)) {
        var_775a7eaa6f811d3e = 0;
      }

      var_2534466c004ea849[playerkey] = var_464438518c40c4fb ? 1 : undefined;
      var_7fecf68298659dfe = !var_3363e9df0e40551b && squad utility::ent_flag("bink_complete") && !player utility::ent_flag("bink_complete");

      if(var_7fecf68298659dfe != (var_4a2f2c9b0f37bfd6[playerkey] ?? 0)) {
        var_775a7eaa6f811d3e = 0;
      }

      var_4a2f2c9b0f37bfd6[playerkey] = var_7fecf68298659dfe ? 1 : undefined;

      if((!var_74807152cbcc81c || player.var_868f53c382d30586 && isvector(player.var_cdd6f983c2cfdff)) && !player.var_b5ee26cfe57fb43a) {
        var_a448652588a96298 = var_74807152cbcc81c ? player.var_cdd6f983c2cfdff : player.origin;
        player setadditionalstreamposuntilcleared(var_a448652588a96298);
        player.var_b5ee26cfe57fb43a = now;
      }

      var_16c231ff8c67f641[playerkey] = player.var_b5ee26cfe57fb43a && now - player.var_b5ee26cfe57fb43a < player utility::function_8088d408510470b8() && !player isadditionalstreamposready();

      if(var_16c231ff8c67f641[playerkey]) {
        var_d75da918241e14be &= ~var_86621fdabdcc7992;
      } else {
        var_d75da918241e14be |= var_86621fdabdcc7992;
      }

      if(var_464438518c40c4fb || var_7fecf68298659dfe || isautopilot(player) || isbot(player) || var_47046145f552ee4e || !var_c1bf13bce657de68[playerkey]) {
        if(var_c1bf13bce657de68[playerkey]) {
          var_865e25eef6d35165++;

          if(!player utility::function_9a642b48e5d7a5af()) {
            var_68efaf8941173f4e++;
          }
        }

        if(!var_4b12f9a65bf9e30e[playerkey]) {
          var_775a7eaa6f811d3e = 0;
        }

        var_4b12f9a65bf9e30e[playerkey] = 1;
        var_5efbb0c94a856184 |= var_86621fdabdcc7992;

        if(var_7fecf68298659dfe) {
          player.var_93c66a5b4b95f54e = 1;
        }

        continue;
      }

      if(!var_7fecf68298659dfe) {
        if(!var_3363e9df0e40551b) {
          if(!isDefined(player.var_dc89f0b26466673e) && (var_ebb23af58dc180b[playerkey] ?? 0)) {
            squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Waiting " + var_2c714a609b237d9c + " sec to start late join scripted bink - Player " + playerentnum);
            player.var_dc89f0b26466673e = now + var_bf3f2de1d9355f7f;
          }

          if(player.var_dc89f0b26466673e) {
            player function_b5a19bcadac968bd(player.var_dc89f0b26466673e - level.frameduration);
          }

          if(now >= player.var_dc89f0b26466673e) {
            player.var_dc89f0b26466673e = undefined;
            var_5efbb0c94a856184 &= ~var_86621fdabdcc7992;
            var_8eb50b495cebd4b6 &= ~var_86621fdabdcc7992;
            var_4b12f9a65bf9e30e[playerkey] = undefined;
            player notify(#"hash_a2507ffa9a254c4f");
            player.var_5b418207f7cbf491 = undefined;
            player.var_3e9257ceac1a3a23 = undefined;
            player function_5c30b188e14a5ca3(squad, "start", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd);
          }
        }

        if(!isDefined(player.var_dc89f0b26466673e)) {
          if(!var_b8d2e1a718a35f90) {
            starttime = now;
            var_b8d2e1a718a35f90 = 1;
          }

          player function_5c30b188e14a5ca3(squad, "active", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd, now - starttime);
        }
      }

      player function_5c30b188e14a5ca3(squad, "active_settings", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd, now - starttime);

      if(player utility::ent_flag(var_2cdcf37002bc8fd) && !var_16c231ff8c67f641[playerkey]) {
        var_865e25eef6d35165++;

        if(!player utility::function_9a642b48e5d7a5af()) {
          var_68efaf8941173f4e++;
        }

        if(!var_4b12f9a65bf9e30e[playerkey]) {
          var_775a7eaa6f811d3e = 0;
        }

        var_4b12f9a65bf9e30e[playerkey] = 1;
        var_5efbb0c94a856184 |= var_86621fdabdcc7992;
        continue;
      }

      if(var_4b12f9a65bf9e30e[playerkey]) {
        var_775a7eaa6f811d3e = 0;
      }

      var_4b12f9a65bf9e30e[playerkey] = undefined;
    }

    if(var_7f62e043c6359ad2 && var_7ec116158e5dcc5a > 0 && var_68efaf8941173f4e >= var_7ec116158e5dcc5a) {
      if(!isDefined(options)) {
        options = {};
      }

      if(!options.skip) {
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Opening ui_is_bink_skippable = true for everyone in squad");
      }

      options.skip = 1;
    }

    var_5771ad473b2e1ba3 = isDefined(options.timeout) && now > timeouttime;

    if(var_8eb50b495cebd4b6 != var_5efbb0c94a856184 || var_75e6d406cbbb7340 != var_d75da918241e14be) {
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "state changed: PM:" + var_8eb50b495cebd4b6 + " NM:" + var_5efbb0c94a856184 + " PL:" + var_75e6d406cbbb7340 + " NL:" + var_d75da918241e14be + " Done: " + var_865e25eef6d35165 + " Target: " + var_b00c7a00550d4e87 + " Timeout: " + var_5771ad473b2e1ba3);
    }

    if(now >= var_775a7eaa6f811d3e) {
      var_4c6e997efdda1a85 = squad function_5dfad59e8e99843e(var_c1bf13bce657de68, var_4b12f9a65bf9e30e, var_2534466c004ea849, var_4a2f2c9b0f37bfd6, var_16c231ff8c67f641);
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Waiting. " + var_4c6e997efdda1a85 + " Done: " + var_865e25eef6d35165 + " Target: " + var_b00c7a00550d4e87 + " Sec: " + (now - starttime) / 1000);
      var_775a7eaa6f811d3e = now + 1000;
    }

    var_8eb50b495cebd4b6 = var_5efbb0c94a856184;
    var_75e6d406cbbb7340 = var_d75da918241e14be;
    var_ebb23af58dc180b = arraycopy(var_4a2f2c9b0f37bfd6);

    if(var_865e25eef6d35165 == var_b00c7a00550d4e87 || var_5771ad473b2e1ba3) {
      finished = 1;

      if(options.var_9f4f6422bf3c04b4) {
        if(!isDefined(var_598865406adf5ea9)) {
          squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "FadeEndHold " + options.var_9f4f6422bf3c04b4 + " seconds.");
          var_598865406adf5ea9 = now + options.var_9f4f6422bf3c04b4 * 1000;

          foreach(player in squad.players) {
            playerkey = player function_f6297ef2ea83ef47();
            playerentnum = player getentitynumber();

            if(!var_c1bf13bce657de68[playerkey]) {
              continue;
            }

            squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "FadeEndHold stop cinematic - Player: " + playerentnum);
            player stopcinematicforplayer(1, 1);
            player setclientomnvar("ui_coop_bink_overlay_state", 0);
          }
        }

        if(now < var_598865406adf5ea9) {
          finished = 0;
        }
      }

      if(finished) {
        if(var_3363e9df0e40551b && !isDefined(var_dafda11a5ae8c158) && !isDefined(var_2dc72a4a57602214)) {
          squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "READY. Waiting " + var_2c714a609b237d9c + " seconds before continuing. Count: " + var_865e25eef6d35165 + " Target: " + var_b00c7a00550d4e87 + " Timeout: " + var_5771ad473b2e1ba3);
          var_dafda11a5ae8c158 = now;
        }

        if(var_3363e9df0e40551b && var_dafda11a5ae8c158) {
          var_71435dea6601e5dc = var_dafda11a5ae8c158 + var_bf3f2de1d9355f7f;

          foreach(player in squad.players) {
            playerkey = player function_f6297ef2ea83ef47();

            if(!var_c1bf13bce657de68[playerkey] || var_4a2f2c9b0f37bfd6[playerkey] && !isautopilot(player) && !isbot(player)) {
              continue;
            }

            player function_b5a19bcadac968bd(var_71435dea6601e5dc - level.frameduration);
          }
        }

        if(!isDefined(var_dafda11a5ae8c158) || now - var_dafda11a5ae8c158 >= var_bf3f2de1d9355f7f) {
          var_4c6e997efdda1a85 = squad function_5dfad59e8e99843e(var_c1bf13bce657de68, var_4b12f9a65bf9e30e, var_2534466c004ea849, var_4a2f2c9b0f37bfd6, var_16c231ff8c67f641);
          squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "DONE. " + var_4c6e997efdda1a85 + " Done: " + var_865e25eef6d35165 + " Target: " + var_b00c7a00550d4e87 + " Timeout: " + var_5771ad473b2e1ba3);

          foreach(player in squad.players) {
            playerkey = player function_f6297ef2ea83ef47();

            if(!var_3363e9df0e40551b && player.var_93c66a5b4b95f54e) {
              player.var_93c66a5b4b95f54e = undefined;
            }

            if(!var_c1bf13bce657de68[playerkey] || var_4a2f2c9b0f37bfd6[playerkey] && !isautopilot(player) && !isbot(player)) {
              continue;
            }

            player function_5c30b188e14a5ca3(squad, "finished", var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd);
            player utility::callsharedfunc(#"cinematic", #"hash_3778ec1073d58943", var_32fbe678a0bfe2e6, 1);
          }

          squad function_e898bd3317a1c67e(var_58bb242dbcd8b7e1, var_2cdcf37002bc8fd, var_2dc72a4a57602214);
          squad thread function_29b47287de75bde0(var_58bb242dbcd8b7e1, -1, var_2dc72a4a57602214);
          return;
        }
      }
    } else {
      var_dafda11a5ae8c158 = undefined;
    }

    if(var_9e7e94bf96a3c74 == 0 && now - starttime > 1000) {
      squad thread function_29b47287de75bde0(var_58bb242dbcd8b7e1, -1, var_2dc72a4a57602214);
      return;
    }

    waitframe();
  }

  squad thread function_29b47287de75bde0(var_58bb242dbcd8b7e1, -1, var_2dc72a4a57602214);
}

function private function_5dfad59e8e99843e(var_c1bf13bce657de68, var_4b12f9a65bf9e30e, var_2534466c004ea849, var_4a2f2c9b0f37bfd6, var_16c231ff8c67f641) {
  squad = self;
  assert(self != level);
  assert(isarray(squad.players));
  var_4c6e997efdda1a85 = " ";

  foreach(player in squad.players) {
    playerkey = player function_f6297ef2ea83ef47();

    if(!var_c1bf13bce657de68[playerkey]) {
      continue;
    }

    playerentnum = player getentitynumber();
    var_4c6e997efdda1a85 = var_4c6e997efdda1a85 + playerentnum + ":";
    var_4c6e997efdda1a85 = var_4c6e997efdda1a85 + (player.name ?? "??") + ":";
    var_4c6e997efdda1a85 += var_4b12f9a65bf9e30e[playerkey] ? "D" : var_16c231ff8c67f641[playerkey] ? "s" : "w";
    var_4c6e997efdda1a85 += var_2534466c004ea849[playerkey] ? "L " : var_4a2f2c9b0f37bfd6[playerkey] ? "J " : " ";
  }

  return "players:<" + var_4c6e997efdda1a85 + ">";
}

function private function_e898bd3317a1c67e(var_58bb242dbcd8b7e1, var_2cdcf37002bc8fd, var_2dc72a4a57602214) {
  squad = self;
  assert(self != level);
  assert(isarray(squad.players));
  var_3363e9df0e40551b = !isDefined(var_58bb242dbcd8b7e1);

  foreach(player in squad.players) {
    var_c1bf13bce657de68 = !isDefined(var_2dc72a4a57602214) || arraycontains(var_2dc72a4a57602214, player);

    if(!var_c1bf13bce657de68) {
      continue;
    }

    if(!var_3363e9df0e40551b) {
      player utility::ent_flag_clear(var_2cdcf37002bc8fd, 1);
    }

    if(!player utility::ent_flag("squad_play_begin")) {
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "SQUAD_PLAY_BEGIN flag set for player " + (isent(player) ? player getentitynumber() : "<unknown>"));
    }

    player utility::ent_flag_set("squad_play_begin");
  }

  if(var_3363e9df0e40551b && !isDefined(var_2dc72a4a57602214)) {
    if(!squad utility::ent_flag("squad_play_begin")) {
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "SQUAD_PLAY_BEGIN flag set for squad " + (squad.index ?? "<unknown>"));
    }

    squad utility::ent_flag_set("squad_play_begin");

    if(!level utility::flag("squad_play_begin")) {
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "SQUAD_PLAY_BEGIN flag set for level");
    }

    level utility::flag_set("squad_play_begin");
  }

  squad utility::ent_flag_set(var_2cdcf37002bc8fd);

  if(!var_3363e9df0e40551b && !isDefined(var_2dc72a4a57602214) && squad.var_62c7b7472b8ae149 == var_58bb242dbcd8b7e1) {
    squad.var_62c7b7472b8ae149 = undefined;
  }

  squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, var_2cdcf37002bc8fd + " flag set for squad");
}

function private function_a3b614d6201361b8(var_75e6d406cbbb7340) {
  assert(isPlayer(self));
  player = self;
  var_138c35ede0f285c3 = getdvarint(@ "hash_b69915ff26107a89", -1);

  if(var_138c35ede0f285c3 >= 0 && gettime() < 30000) {
    var_75e6d406cbbb7340 &= ~(1 << var_138c35ede0f285c3);
  }

  player setclientomnvar("ui_player_load_state", var_75e6d406cbbb7340);
}

function private function_5c30b188e14a5ca3(squad, state, var_58bb242dbcd8b7e1, var_8eb50b495cebd4b6, var_75e6d406cbbb7340, options, var_2cdcf37002bc8fd, var_10e9e1fdbbd10ab0 = 0) {
  assert(isPlayer(self));
  player = self;
  playerentnum = player getentitynumber();
  var_74807152cbcc81c = isarray(options.structs);
  player setclientomnvar("ui_player_movie_state", var_8eb50b495cebd4b6);
  player function_a3b614d6201361b8(var_75e6d406cbbb7340);

  switch (state) {
    case #"hash_c6514c88e37149bf":
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Player start : ui_player_movie_state: " + var_8eb50b495cebd4b6 + ", Player: " + playerentnum);
      player val::set("squad_movie_wait_hud", "show_hud", 0);

      if(isDefined(var_58bb242dbcd8b7e1)) {
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Player notify 'squad_movie_all', " + var_2cdcf37002bc8fd + " cleared for Player: " + playerentnum);
        player notify(#"squad_movie_all");
        player.var_f8e3ddb304fc7caf = var_58bb242dbcd8b7e1;
        player utility::ent_flag_clear(var_2cdcf37002bc8fd, 1);
      }

      if(isDefined(var_58bb242dbcd8b7e1) && !options.var_f30dcea9829795ca && !player.var_f7b891d8cdeddf0) {
        player thread player_fade_with_shader(1, 0.25, options.var_17e6d63e925355f9 ?? "black");
      } else if((options.var_17e6d63e925355f9 ?? "black") != "none") {
        player thread player_fade_with_shader(1, 0, options.var_17e6d63e925355f9 ?? "black");
      }

      player.var_f7b891d8cdeddf0 = undefined;
      player setclientomnvar("ui_is_bink_skippable", options.skip ?? 1);
      player setclientomnvar("ui_player_movie_fade", 0);
      player.var_868f53c382d30586 = undefined;
      player.var_b5ee26cfe57fb43a = undefined;
      player.var_cdd6f983c2cfdff = undefined;

      if((isautopilot(player) || isbot(player)) && var_74807152cbcc81c && !player.var_868f53c382d30586) {
        function_c89f335dd8d1333b(squad, player);
        player.var_868f53c382d30586 = 1;
      }

      break;
    case #"hash_bee8aefcdf5a9a8f":
      if(isDefined(var_58bb242dbcd8b7e1) && !player.var_f83d003b37bd66ba[var_58bb242dbcd8b7e1]) {
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "PlayCinematicForPlayer('" + var_58bb242dbcd8b7e1 + "') - Player: " + playerentnum);
        player playcinematicforplayer(var_58bb242dbcd8b7e1, 1, undefined, undefined, var_10e9e1fdbbd10ab0);
        player.var_f83d003b37bd66ba[var_58bb242dbcd8b7e1] = 1;
        player utility::ent_flag_set("cinematic_playing");
      }

      if(var_74807152cbcc81c && !player.var_868f53c382d30586) {
        var_a2ae9555f63e9411 = max(0, (options.var_44c84d5e4144e704 ?? 0) - float((var_10e9e1fdbbd10ab0 ?? 0) / 1000));
        squad utility::delaythreadendon(var_a2ae9555f63e9411, "squad_movie_all", &function_c89f335dd8d1333b, squad, player);
        player.var_868f53c382d30586 = 1;
      }

      var_77c8e17e4af4d9e0 = isDefined(var_58bb242dbcd8b7e1) ? 1 : 3;

      if(player.var_2977cfad7dc5beb4 != var_77c8e17e4af4d9e0) {
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "ui_coop_bink_overlay_state" + " set: " + var_77c8e17e4af4d9e0 + ", Player: " + playerentnum);
        player setclientomnvar("ui_coop_bink_overlay_state", var_77c8e17e4af4d9e0);
        player.var_2977cfad7dc5beb4 = var_77c8e17e4af4d9e0;
      }

      if(options.var_6365704237b3e0fc && var_10e9e1fdbbd10ab0 > 500 && !player.var_3e9257ceac1a3a23) {
        player thread player_fade_with_shader(1, 0, options.var_6365704237b3e0fc);
        player.var_3e9257ceac1a3a23 = 1;
      }

      break;
    case #"hash_e1b459fa6d1d6fdd":
      player setclientomnvar("ui_is_bink_skippable", options.skip ?? 1);

      if(!player.var_5b418207f7cbf491) {
        if(isDefined(var_58bb242dbcd8b7e1)) {
          player.var_f8e3ddb304fc7caf = var_58bb242dbcd8b7e1;
        }

        player function_bc948fc39bbbb4bc(1, "squad_movie_wait", 0, 0);
        player.var_5b418207f7cbf491 = 1;
      }

      break;
    case #"hash_498c64936fbf5103":
      squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Player finished - Player: " + playerentnum);

      if(player.var_149d4dd34a19276f) {
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Player had load movie hold. Leaving cinematic and bink overlay state active - Player: " + playerentnum);
      }

      if(isDefined(var_58bb242dbcd8b7e1) || !player.var_93c66a5b4b95f54e) {
        if(isDefined(var_58bb242dbcd8b7e1) && player.var_f83d003b37bd66ba[var_58bb242dbcd8b7e1]) {
          player.var_f83d003b37bd66ba[var_58bb242dbcd8b7e1] = undefined;

          if(!player.var_149d4dd34a19276f) {
            player stopcinematicforplayer(1, 1);
            player utility::ent_flag_clear("cinematic_playing", 1);
          }
        }

        var_ed5ae355801d491c = options.var_ed5ae355801d491c ?? level.framedurationseconds * 2;
        player utility::delaythreadendon(var_ed5ae355801d491c, "squad_movie_all", &function_bc948fc39bbbb4bc, 0, "squad_movie_wait");

        if(!options.var_8f8f55b6ea6d7aff) {
          player utility::delaythreadendon(var_ed5ae355801d491c + level.framedurationseconds * 1, "squad_movie_all", &player_fade_with_shader, 0, 0.4, options.var_6365704237b3e0fc ?? "black");
          player utility::delaythreadendon(var_ed5ae355801d491c + 0.4 + level.framedurationseconds * 1, "squad_movie_all", &val::reset_all, "player_fade_with_shader");
          player utility::delaythreadendon(var_ed5ae355801d491c + level.framedurationseconds * 3, "squad_movie_all", &val::reset_all, "squad_movie_wait_hud");
        }

        player.var_93c66a5b4b95f54e = undefined;
        player.var_dc89f0b26466673e = undefined;
        player.var_5b418207f7cbf491 = undefined;
        player.var_2977cfad7dc5beb4 = undefined;
        player.var_868f53c382d30586 = undefined;
        player.var_f8e3ddb304fc7caf = undefined;
        player.var_3e9257ceac1a3a23 = undefined;

        if(player.var_b5ee26cfe57fb43a) {
          player clearadditionalstreampos();
          player.var_b5ee26cfe57fb43a = undefined;
        }

        if(!player.var_149d4dd34a19276f) {
          player setclientomnvar("ui_coop_bink_overlay_state", 0);
        }

        player setclientomnvar("ui_is_bink_skippable", 0);
        player setclientomnvar("ui_player_movie_fade", 0);
        squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "Player finished : Enable Controls, Show Hud, ui_is_bink_skippable 0, " + "ui_coop_bink_overlay_state" + " " + 0 + ", Player: " + playerentnum);
      }

      break;
    default:
      assert(0, "<dev string:xd4>" + state + "<dev string:xfe>");
      break;
  }
}

function private function_b5a19bcadac968bd(var_71435dea6601e5dc) {
  assert(isPlayer(self));
  max_value = 63;
  player = self;
  now = gettime();
  var_6711a333e33da0ee = 0;
  var_d4d7c50dd1b9a6ff = 1000;
  var_7d650414729a6f15 = var_71435dea6601e5dc - var_d4d7c50dd1b9a6ff;

  if(now > var_7d650414729a6f15) {
    var_6711a333e33da0ee = clamp(float(now - var_7d650414729a6f15) / float(var_d4d7c50dd1b9a6ff), 0, 1);
  }

  player setclientomnvar("ui_player_movie_fade", int(var_6711a333e33da0ee * max_value));
}

function function_367a5824a0d5edd4(player) {
  player.var_149d4dd34a19276f = 1;
  player playerlogic::function_d768bf3c1401c6f3(undefined, "Load movie hold acquired - Player: " + player getentitynumber());
}

function function_c3c78f0c69cbacc5(player) {
  if(player.var_149d4dd34a19276f) {
    player.var_149d4dd34a19276f = undefined;
    var_3f227eef24195957 = 0;

    if(!isDefined(player.var_f8e3ddb304fc7caf)) {
      var_3f227eef24195957 = 1;
      player stopcinematicforplayer(1, 1);
      player setclientomnvar("ui_coop_bink_overlay_state", 0);
      player utility::ent_flag_clear("cinematic_playing", 1);
    }

    player playerlogic::function_d768bf3c1401c6f3(undefined, "Releasing load movie hold. - Player: " + player getentitynumber() + " MovieStopped: " + var_3f227eef24195957);
  }
}

function private function_812baeb225820d88(params) {
  self notify(#"squad_movie_all");
}

function private function_58789647c0a8d6fb() {
  assert(isarray(self.players));
  var_75e6d406cbbb7340 = 0;

  foreach(player in self.players) {
    var_75e6d406cbbb7340 |= function_d0f6d5a10c79bbe5(player);
  }

  foreach(player in self.players) {
    player function_a3b614d6201361b8(var_75e6d406cbbb7340);
  }
}

function private function_d0f6d5a10c79bbe5(player) {
  playerentnum = player getentitynumber();
  assert(playerentnum < 32);
  return 1 << playerentnum;
}

function private function_e06b3278f97c59c7() {
  squad = self;
  assert(isarray(squad.players));

  if(!squad.var_4dbb4ab0ed21aab5) {
    squad.var_4dbb4ab0ed21aab5 = 1;

    if(!squad utility::ent_flag("bink_complete")) {
      if(!level.coop_reload) {
        squad thread squad_movie_wait();
        squad utility::ent_flag_wait("bink_complete");
      }

      level utility::flag_set("bink_complete");
      squad utility::ent_flag_set("bink_complete");
    }
  }
}

function private function_fb984b32fc1d9bf9() {
  squad = self;
  assert(isarray(squad.players));
  var_219a5a278e231aa5 = 0;
  connected = [];

  foreach(player in squad.players) {
    connected[player.guid] = 1;
    var_219a5a278e231aa5++;
  }

  var_aded34b6ee78b27f = getpartyinfo();

  foreach(var_b65868f322a1314b in var_aded34b6ee78b27f) {
    var_c3a69aba587eb18f = teams::getsquaddata(var_b65868f322a1314b.team, var_b65868f322a1314b.sessionsquadid);

    if(var_c3a69aba587eb18f != squad) {
      continue;
    }

    if(!connected[var_b65868f322a1314b.xuid] && function_56e7612ea9a99c63(var_b65868f322a1314b.xuid)) {
      var_219a5a278e231aa5++;
    }
  }

  return var_219a5a278e231aa5;
}

function private function_b94746b692bbca7c() {
  squad = self;
  assert(isarray(squad.players));
  var_219a5a278e231aa5 = 0;

  if(level.onlinegame) {
    var_aded34b6ee78b27f = getpartyinfo();

    foreach(var_b65868f322a1314b in var_aded34b6ee78b27f) {
      var_c3a69aba587eb18f = teams::getsquaddata(var_b65868f322a1314b.team, var_b65868f322a1314b.sessionsquadid);

      if(var_c3a69aba587eb18f != squad) {
        continue;
      }

      var_219a5a278e231aa5++;
    }
  } else if(isdedicatedserver()) {
    var_7c8e85bdcf4722fb = getdvarint(@ "hash_10a81f3d3159dfd6", 0);
    var_f52e2f2af3cdb7af = getdvarint(@ "hash_d5d17ffd60db08fc", 0);
    var_ffc409c605b57d71 = level.maxsquadsize ?? 4;
    var_219a5a278e231aa5 = int(min(var_ffc409c605b57d71, var_7c8e85bdcf4722fb > 0 ? var_7c8e85bdcf4722fb : var_f52e2f2af3cdb7af > 0 ? var_f52e2f2af3cdb7af : 4));
  }

  return var_219a5a278e231aa5;
}

function function_9bd80c0b7d85aef7() {
  squad = self;
  assert(isarray(squad.players));
  var_6027bcabacd3a0a8 = -1;
  var_51ba7a8884885dfc = [];
  var_13441f8ced62ac01 = 0;
  var_47046145f552ee4e = 0;

  foreach(player in squad.players) {
    var_51ba7a8884885dfc[player.sessionsquadid] = (var_51ba7a8884885dfc[player.sessionsquadid] ?? 0) + 1;

    if(var_13441f8ced62ac01 < var_51ba7a8884885dfc[player.sessionsquadid]) {
      var_13441f8ced62ac01 = var_51ba7a8884885dfc[player.sessionsquadid];
      var_6027bcabacd3a0a8 = player.sessionsquadid;
    }

    if(player.sessionsquadid != var_6027bcabacd3a0a8) {
      var_47046145f552ee4e = 1;
    }
  }

  if(var_47046145f552ee4e && gettime() - (squad.var_a3966b32e8f7d61e ?? 0) > 5000) {
    msg = "SQUAD_PARTY_ID_MISMATCH: ";

    foreach(player in squad.players) {
      msg = msg + "<" + (player.name ?? "?") + ":" + player.sessionsquadid + "> ";
    }

    msg += "\n";
    logstring(msg);

    iprintlnbold(msg);

    squad.var_a3966b32e8f7d61e = gettime();
  }

  return var_6027bcabacd3a0a8;
}

function function_ca1c6723a350447f(options) {
  options.triggerradius = options.triggerradius ?? 200;

  if(!isDefined(options.squad)) {
    if(isarray(options.players) && isPlayer(options.players[0])) {
      options.squad = teams::function_72b89edf6b47c40a(options.players[0]);
    } else {
      options.squad = teams::function_72b89edf6b47c40a(level.players[0]);
    }
  }

  if(isDefined(options.Initiator)) {
    var_5995890512ad1fbe = options.Initiator.origin;
  }

  function_164d95b45992525(options);

  if(options.triggertargetname) {
    var_59cd38745514df1a = getEnt(options.triggertargetname, #targetname);
  } else if(var_5995890512ad1fbe) {
    if(isvector(options.Initiator.origin)) {
      var_59cd38745514df1a = spawn("trigger_radius", var_5995890512ad1fbe, 0, options.triggerradius, 90);
    }
  }

  var_b0c8e210a11835de = [];

  if(var_59cd38745514df1a) {
    foreach(player in options.squad.players) {
      var_2b71685cf8d4703a = player istouching(var_59cd38745514df1a);

      if(!var_2b71685cf8d4703a) {
        var_b0c8e210a11835de[var_b0c8e210a11835de.size] = player;
      }
    }
  }

  if(isarray(options.var_2a967179b9d0ed94) && var_b0c8e210a11835de.size > 0) {
    teleport_players(var_b0c8e210a11835de, options.var_2a967179b9d0ed94);
  }

  if(isDefined(options.var_bca30a29134c57a6)) {
    level utility::flag_set(options.var_bca30a29134c57a6);
  }
}

function function_164d95b45992525(options) {
  triggertargetname = options.triggertargetname;
  triggerradius = options.triggerradius ?? 400;
  Initiator = options.Initiator;
  options.var_c730a865d18af814 = [];

  if(!isDefined(options.var_de58f4091168696e)) {
    options.var_de58f4091168696e = 1;
  }

  if(!isDefined(options.var_bc9975ee52154653)) {
    options.var_bc9975ee52154653 = 60;
  }

  if(!isDefined(options.countdown)) {
    options.countdown = options.var_30215d8ee868ab1b ?? 5;
  }

  if(!isDefined(options.squad)) {
    if(isarray(options.players) && options != level && isPlayer(options.players[0])) {
      options.squad = teams::function_72b89edf6b47c40a(options.players[0]);
    } else {
      assert(level.var_91466c5be0885e53);
      options.squad = teams::function_72b89edf6b47c40a(level.players[0]);
    }
  }

  squad = options.squad;

  foreach(player in options.squad.players) {
    player setclientomnvar("ui_coop_activity_squad_ready_count", 0);
  }

  if(options.countdown <= 0 || squad.players.size <= 1 && !getdvarint(@ "hash_85d1dfb1364cfef4", 0)) {
    options.var_227ead15d2892709 = 1;
    function_3e380f3e105e720e(options);
    return;
  }

  if(isDefined(triggertargetname)) {
    var_59cd38745514df1a = getEnt(triggertargetname, #targetname);
  }

  if(!isDefined(var_59cd38745514df1a) && !isvector(Initiator.origin)) {
    options.var_cd36d07b9fd39207 = 1;
  }

  if(!isDefined(options.var_26b2e95b36391387)) {
    options.var_26b2e95b36391387 = function_d4282187ba0b2786(Initiator, options.structs);
  }

  if(!options.var_cd36d07b9fd39207) {
    if(isDefined(triggertargetname)) {
      assert(isDefined(var_59cd38745514df1a), "<dev string:x100>" + triggertargetname + "<dev string:x11b>");
    }

    if(!isDefined(var_59cd38745514df1a)) {
      if(isvector(Initiator.origin)) {
        options.var_59cd38745514df1a = spawn("trigger_radius", Initiator.origin + (0, 0, -35), 0, triggerradius, 120);
      } else {
        assertmsg("<dev string:x129>");
        function_3e380f3e105e720e(options);
        return;
      }

      var_59cd38745514df1a = options.var_59cd38745514df1a;
    }

    bounds = var_59cd38745514df1a getboundscorners();
    center = vectorlerp(bounds[0], bounds[1], 0.5);
    options.var_8acf37bb8e644fd0 = spawnquestcircle("Quest_Ob", center[0], center[1], distance(bounds[1], center) * 0.7, undefined);
    options.var_8acf37bb8e644fd0 hide();

    if(!options.var_53b92de89ec442c4 && isDefined(level.gametypebundle.var_eaa79060d068dbfa)) {
      options.obj_id = level namespace_d7fa4530141146a5::function_f94c04cdce542f08(level.gametypebundle.var_eaa79060d068dbfa);
      objidpoolmanager::objective_set_play_intro(options.obj_id, 1);
      objidpoolmanager::objective_set_play_outro(options.obj_id, 1);
      var_eaa6120145895e65 = isvector(Initiator.origin) ? Initiator.origin : center;
      var_eaa6120145895e65 = getgroundposition(var_eaa6120145895e65 + (0, 0, 1), 5);
      objidpoolmanager::update_objective_position(options.obj_id, var_eaa6120145895e65 + (0, 0, 32));
      objidpoolmanager::function_47538e88c008b84b(options.obj_id);
      function_2b8e3d3ae2a6414a(options.obj_id, 0);
    }

    if(!options.var_b21856a93fe74bc4) {
      foreach(player in squad.players) {
        var_1a2b03ec7506797d = function_6303f951225dbd49(player);

        foreach(objid in var_1a2b03ec7506797d) {
          objidpoolmanager::objective_playermask_hidefrom(objid, player);
        }
      }
    }

    foreach(player in squad.players) {
      playerkey = player function_f6297ef2ea83ef47();
      options.var_c730a865d18af814[playerkey] = player istouching(var_59cd38745514df1a) || !(player.sessionstate == "playing" && !player::isinlaststand(player));
      options.var_8acf37bb8e644fd0 showtoplayer(player);
    }

    trigger::makeenterexittrigger(var_59cd38745514df1a, &function_dde632a1594ac256, &function_bfcbfbb629488b20, undefined, undefined, &function_c3684ef19ddc6510, options);
  }

  squad thread function_77421d983614ec57(options);
  squad utility::ent_flag_wait("COOP_SQUAD_REGROUP_COMPLETE");
  squad utility::ent_flag_clear("COOP_SQUAD_REGROUP_COMPLETE");
  function_3e380f3e105e720e(options);
}

function private function_3e380f3e105e720e(options, var_93eeff1e49a17998 = 0) {
  var_48b1eea32dd9b523 = "squad_id_not_found";

  if(options.squad) {
    var_48b1eea32dd9b523 = options.squad function_9bd80c0b7d85aef7();
  }

  if(isDefined(options.var_59cd38745514df1a)) {
    options.var_59cd38745514df1a delete();
    options.var_59cd38745514df1a = undefined;
  }

  if(isDefined(options.var_8acf37bb8e644fd0)) {
    options.var_8acf37bb8e644fd0 delete();
    options.var_8acf37bb8e644fd0 = undefined;
  }

  if(isDefined(options.obj_id)) {
    level namespace_d7fa4530141146a5::function_501e44ea1cb9219d(options.obj_id);
    options.obj_id = undefined;
  }

  foreach(player in options.squad.players) {
    player.var_de884b95ddb0f44 = undefined;

    if(player.var_752047c2c0651b50) {
      player.var_752047c2c0651b50 = undefined;
      player clearadditionalstreampos();
    }
  }

  if(var_93eeff1e49a17998) {
    return;
  }

  level function_a9cf9217d1f518(options);

  if(isDefined(options.var_cf3cd026b466658c)) {
    level utility::flag_set(options.var_cf3cd026b466658c);
  }

  foreach(player in options.squad.players) {
    player setclientomnvar("ui_coop_activity_squad_ready_count", 0);
  }
}

function private function_77421d983614ec57(options) {
  assert(isstruct(self));
  assert(self != level);
  assert(isarray(self.players));
  squad = self;
  squad endon(#"COOP_SQUAD_REGROUP_COMPLETE");

  if(!options.var_cd36d07b9fd39207) {
    squad function_89d9f28c0ea96fe7(options, 1, options.var_bc9975ee52154653, options.countdown);
  }

  squad function_89d9f28c0ea96fe7(options, 2, options.countdown);
  squad utility::ent_flag_set("COOP_SQUAD_REGROUP_COMPLETE");
}

function private function_dde632a1594ac256(ent, trigger, options) {
  if(ent vehicle::is_vehicle()) {
    var_95cedd0ef96afa11 = vehicle_occupancy::get_all_occupants(ent);

    foreach(player in var_95cedd0ef96afa11) {
      if(isPlayer(player) && isDefined(options.squad.players) && arraycontains(options.squad.players, player)) {
        player function_33e1e1cf2898439e(options);
      }
    }

    return;
  }

  if(isPlayer(ent)) {
    ent function_33e1e1cf2898439e(options);
  }
}

function private function_bfcbfbb629488b20(player, trigger, options) {
  if(options.var_2b79828dcc50cbcc && isPlayer(player)) {
    playerkey = player function_f6297ef2ea83ef47();
    options.var_c730a865d18af814[playerkey] = 0;
  }
}

function private function_c3684ef19ddc6510(ent, trigger, options) {
  if(ent vehicle::is_vehicle()) {
    return false;
  }

  if(!isPlayer(ent)) {
    return true;
  }

  if(isDefined(options.squad.players) && !arraycontains(options.squad.players, ent)) {
    return true;
  }

  return false;
}

function private function_33e1e1cf2898439e(options) {
  player = self;
  playerkey = player function_f6297ef2ea83ef47();
  options.var_c730a865d18af814[playerkey] = 1;
}

function private function_b1fefba5894618ff(options) {
  var_7b65f8b92373d30a = 0;

  foreach(player in options.squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    playerkey = player function_f6297ef2ea83ef47();

    if(options.var_c730a865d18af814[playerkey] || isautopilot(player) || isbot(player)) {
      var_7b65f8b92373d30a++;
    }
  }

  foreach(squadplayer in options.squad.players) {
    if(!isPlayer(squadplayer)) {
      continue;
    }

    squadplayer setclientomnvar("ui_coop_activity_squad_ready_count", var_7b65f8b92373d30a);
  }

  if(getdvarint(@ "hash_85d1dfb1364cfef4", 0)) {
    var_7b65f8b92373d30a = 0;
  }

  if(var_7b65f8b92373d30a >= options.squad.players.size || options.var_cbb55a54b632ec96 || options.var_cd36d07b9fd39207) {
    foreach(player in options.squad.players) {
      player squad_notification::close("squad_notification");
      player.var_de884b95ddb0f44 = undefined;
      player.var_d95b1a0515b61111 = undefined;
      player.var_aecda9778743c358 = undefined;
      player setclientomnvar("ui_coop_activity_squad_ready_count", 0);
    }

    function_3e380f3e105e720e(options, 1);
    options.squad utility::ent_flag_set("COOP_SQUAD_REGROUP_COMPLETE");
  }
}

function function_89d9f28c0ea96fe7(options, var_c49e3a4e0c12e8e4, starttime, endtime = 0) {
  self notify(#"hash_108ae6f4ec70ac38");
  self endon(#"hash_108ae6f4ec70ac38");
  assert(isstruct(self));
  assert(self != level);
  assert(isarray(self.players));
  squad = self;
  squad endon(#"COOP_SQUAD_REGROUP_COMPLETE");

  switch (var_c49e3a4e0c12e8e4) {
    case 2:
      scriptedwidget = level.gametypebundle.var_2fb304cdde78a01d;
      var_f354cdc3b111873c = 1;
      default_str = &"coop_game_play/squad_notification_syncing";
      var_88a024ac4a605522 = options.var_560eecb53e318cbf ? 0 : 1;
      break;
    case 1:
      scriptedwidget = "scripted_widget_squad_notification_mp_sat_ob_low";
      var_f354cdc3b111873c = 0;
      default_str = &"coop_game_play/squad_notification_objective_engaged_regroup";
      var_c08d5d798de8a94d = &"coop_game_play/squad_notification_objective_engaged_waiting";
      var_88a024ac4a605522 = 0;
      break;
    case 0:
    default:
      scriptedwidget = undefined;
      var_f354cdc3b111873c = 0;
      var_88a024ac4a605522 = 0;
      break;
  }

  var_29474af0cf462b9f = starttime - endtime;
  endtimems = gettime() + var_29474af0cf462b9f * 1000;

  while(gettime() < endtimems) {
    foreach(player in squad.players) {
      playerkey = player function_f6297ef2ea83ef47();

      if(!(player isconnected() && player.sessionstate == "playing")) {
        options.var_c730a865d18af814[playerkey] = 1;
        continue;
      }

      if(player::isinlaststand(player)) {
        var_6a008b9c5948dbbc = int(max(player.var_eb94252c823f3478 ?? 0, player.laststandstarttime ?? 0));
        var_1e0253700c4383d3 = gettime() - var_6a008b9c5948dbbc > 1500;
        options.var_c730a865d18af814[playerkey] = var_1e0253700c4383d3 ? 1 : undefined;
      }
    }

    function_b1fefba5894618ff(options);

    foreach(player in squad.players) {
      assert(isPlayer(player));

      if(!(player isconnected() && player.sessionstate == "playing")) {
        continue;
      }

      playerkey = player function_f6297ef2ea83ef47();

      if(isDefined(scriptedwidget)) {
        if(player.var_de884b95ddb0f44 != scriptedwidget) {
          if(isDefined(player.var_de884b95ddb0f44)) {
            player squad_notification::close("squad_notification");
          }

          player thread squad_notification::create("squad_notification", scriptedwidget, var_f354cdc3b111873c ? starttime + 1 : 0, undefined, default_str);
          player.var_de884b95ddb0f44 = scriptedwidget;
        } else if(isDefined(var_c08d5d798de8a94d) && player scripted_widgets::is_active("squad_notification")) {
          if(options.var_c730a865d18af814[playerkey]) {
            player thread squad_notification::update_message("squad_notification", var_c08d5d798de8a94d);
          } else if(options.var_2b79828dcc50cbcc) {
            player thread squad_notification::update_message("squad_notification", default_str);
          }
        }
      }

      if(var_88a024ac4a605522 && !player.var_d95b1a0515b61111) {
        player utility::letterbox_enable(1, starttime);
        player.var_d95b1a0515b61111 = 1;
      } else if(!var_88a024ac4a605522 && player.var_d95b1a0515b61111) {
        player utility::letterbox_enable(0, gettime());
        player.var_d95b1a0515b61111 = undefined;
      }

      if(options.var_26b2e95b36391387 && var_c49e3a4e0c12e8e4 == 2 && options.var_8acf37bb8e644fd0) {
        var_b5b930b42a5526e9 = distancesquared(player.origin, options.var_8acf37bb8e644fd0.origin) > 1000000;

        if(var_b5b930b42a5526e9 && !player.var_752047c2c0651b50) {
          player setadditionalstreamposuntilcleared(options.var_8acf37bb8e644fd0.origin);
          player.var_752047c2c0651b50 = 1;
        } else if(!var_b5b930b42a5526e9 && player.var_752047c2c0651b50) {
          player.var_752047c2c0651b50 = undefined;
          player clearadditionalstreampos();
        }
      }

      if(isDefined(options.obj_id)) {
        objidpoolmanager::objective_playermask_addshowplayer(options.obj_id, player);
      }
    }

    waitframe();
  }
}

function private function_29b47287de75bde0(var_58bb242dbcd8b7e1, dist, var_2dc72a4a57602214) {
  assert(isstruct(self));
  assert(self != level);
  assert(isarray(self.players));
  var_a360fe75443556f1 = "squad_stream_mates_" + (var_58bb242dbcd8b7e1 ?? "LOAD");

  if(var_2dc72a4a57602214 && var_2dc72a4a57602214.size > 0) {
    var_a360fe75443556f1 = var_a360fe75443556f1 + "_" + var_2dc72a4a57602214[0].guid;
  }

  squad = self;
  squad notify(var_a360fe75443556f1);
  squad endon(var_a360fe75443556f1);

  if(!getdvarint(@ "hash_f9e79bfa26284f02", 0)) {
    return;
  }

  if(dist >= 0) {
    squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "squad_stream_mates starting...");

    while(true) {
      foreach(player in squad.players) {
        if(isDefined(var_2dc72a4a57602214) && !arraycontains(var_2dc72a4a57602214, player)) {
          continue;
        }

        foreach(otherplayer in squad.players) {
          if(player == otherplayer) {
            continue;
          }

          player prestreamasset("entity", otherplayer, dist);
        }
      }

      waitframe();
    }
  }

  foreach(player in squad.players) {
    if(isDefined(var_2dc72a4a57602214) && !arraycontains(var_2dc72a4a57602214, player)) {
      continue;
    }

    foreach(otherplayer in squad.players) {
      if(player == otherplayer) {
        continue;
      }

      player prestreamasset("entity", otherplayer, dist);
    }
  }

  squad playerlogic::function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, "squad_stream_mates finished.");
}

function function_5f7caa8f260a1c22() {}

function private function_f6297ef2ea83ef47() {
  assert(isPlayer(self));
  return self.guid;
}

function private function_98c7be7c1655efc4(params) {
  self.var_eb94252c823f3478 = gettime();
}

function function_eb6e09941acb48e9() {
  assert(isPlayer(self));
  player = self;

  if(player isconnected() && player.sessionstate == "playing") {
    player killstreak_utility::killstreak_cancel();
    player canceloffhands();
    player releaseoffhand();
    player stopgestureviewmodel();

    if(player isviewmodelanimplaying()) {
      player stopviewmodelanim();
    }

    player thread callback::callback(#"hash_c01295ba6fceedef");
  }
}

function function_cc279baa40340449(params) {
  self.var_da890394bac5ecb9 = gettime() + 30000;
}

function player_fade_with_shader(fadeout, time, shader = "black") {
  var_6b1d4f126d9b18b9 = getdvarint(@ "hash_6e9c46287d470d9b", 0);
  var_e08d163654bd3390 = getdvarint(@ "hash_83fc05b450670092", 1);

  if(var_6b1d4f126d9b18b9 && !var_e08d163654bd3390) {
    fadeout = 0;
    time = 0;
  }

  if(self.player_fade_with_shader && shader != self.player_fade_with_shader) {
    if(self.player_fade_with_shader == "black") {
      utility::fadetoblackforplayerkeepui(self, 0, 0, undefined, "player_fade_with_shader");
      val::reset_all("player_fade_with_shader");
    } else {
      hud_util::fade_in(0, self.player_fade_with_shader == "total_black" ? "black" : self.player_fade_with_shader);
    }
  }

  if(fadeout) {
    self.player_fade_with_shader = shader;

    if(shader == "black") {
      utility::fadetoblackforplayerkeepui(self, 1, time, undefined, "player_fade_with_shader");
      val::set("player_fade_with_shader", "show_hud", 0);
    } else {
      hud_util::fade_out(time, shader == "total_black" ? "black" : shader);
    }

    return;
  }

  if(shader == "black") {
    utility::fadetoblackforplayerkeepui(self, 0, time, undefined, "player_fade_with_shader");
    utility::delaythread(time + level.framedurationseconds, &val::reset, "player_fade_with_shader", "show_hud");
  } else {
    hud_util::fade_in(time, shader == "total_black" ? "black" : shader);
  }

  self.player_fade_with_shader = undefined;
}

function function_806fae511d5f0af8(var_b321eb6cdb8168ba, var_5bb4915247227c7c = 1) {
  assert(isstring(var_b321eb6cdb8168ba));
  playerlist = level.players;

  if(isarray(self.players)) {
    playerlist = self.players;
  } else if(isPlayer(self)) {
    playerlist = [self];

    if(var_5bb4915247227c7c) {
      squad = teams::function_72b89edf6b47c40a(self);

      if(isarray(squad.players)) {
        playerlist = squad.players;
      }
    }
  }

  foreach(player in playerlist) {
    level callback::callback(#"hash_6c71d319dc089c27", {
      #var_b321eb6cdb8168ba: var_b321eb6cdb8168ba, #player: player, #event: #"hash_8b56ff2486a9569f"});
  }
}

function private function_56e7612ea9a99c63(var_cc255fcf5cecb729) {
  var_464438518c40c4fb = 0;

  if((level.gametypebundle.var_272df6d1a6e8a6eb ?? 0) > 0) {
    var_92ae61e7baa5022c = function_ba559a90ebdd3a2(var_cc255fcf5cecb729);
    var_464438518c40c4fb = var_92ae61e7baa5022c > level.gametypebundle.var_272df6d1a6e8a6eb * 1000;
  }

  return var_464438518c40c4fb;
}

function private function_64817edb5faeca93(soundevent) {
  if(level.gametypebundle.var_46b7ca041d39ad29) {
    var_af3e05c061fb3b4d = overlord::function_3802335534c6ffd3();
    return !var_af3e05c061fb3b4d;
  }

  return true;
}

function function_eb2a926c201ed7b1() {}

function private function_37904b06ac0bfaf1(params) {
  assert(isPlayer(self));
  assert(isDefined(params.squad));
  player = self;
  squad = params.squad;

  if(squad.respawning) {
    level thread game_utility::fadetoblackforplayer(player, 0, 0);
  }

  var_cf57dbdaf36ef880 = " player " + player getentitynumber() + ":" + (player.name ?? "<unknown>");
  squad playerlogic::function_d768bf3c1401c6f3(undefined, "Joined Squad -" + var_cf57dbdaf36ef880);

  if(player utility::ent_flag("squad_play_begin")) {
    return;
  }

  player thread function_1df25f9a519a07f5();

  if(isDefined(level.gametypebundle.var_b2753c83057ab87a)) {
    if(player.var_b2753c83057ab87a) {
      return;
    }

    player.var_b2753c83057ab87a = 1;
    var_a27d8aed45f06525 = player_ready_check(squad, 0);
    squad thread function_e06b3278f97c59c7();

    if(!squad utility::ent_flag("bink_complete")) {
      return;
    }

    if(var_a27d8aed45f06525) {
      squad playerlogic::function_d768bf3c1401c6f3(undefined, "coop::on_player_connect() trigger isolated squad movie wait for" + var_cf57dbdaf36ef880);
      squad thread squad_movie_wait(undefined, {
        #var_2dc72a4a57602214: [player]
      });

      if(ob::nightmare()) {
        player thread function_73377144b1490274("bink_complete");
      }
    }

    return;
  }

  level utility::flag_set("bink_complete");
  level utility::flag_set("squad_play_begin");
  squad utility::ent_flag_set("bink_complete");
  squad utility::ent_flag_set("squad_play_begin");
  player utility::ent_flag_set("bink_complete");
  player utility::ent_flag_set("squad_play_begin");
  player setclientomnvar("ui_player_movie_state", -1);
  player setclientomnvar("ui_player_load_state", -1);
}

function private function_73377144b1490274(var_9a1db17822324ef1) {
  self notify(#"hash_a08f4f2402aba5fc");
  self endon(#"hash_a08f4f2402aba5fc");
  assert(isPlayer(self));
  player = self;
  player endon(#"disconnect");
  var_1bff7d9d2e7125e5 = "invuln_until_a";
  var_8e5fd65ed35c145b = "invuln_until_b";
  level.var_ddd4489f3a9d5b8f = 1;
  player val::set(var_1bff7d9d2e7125e5, "damage", 0);
  player val::set(var_1bff7d9d2e7125e5, "ignoreme", 1);
  player val::set(var_8e5fd65ed35c145b, "freezecontrols", 1);
  player val::set(var_8e5fd65ed35c145b, "freezecontrols_allowlook", 1);
  player utility::ent_flag_wait(var_9a1db17822324ef1);
  player val::reset_all(var_8e5fd65ed35c145b);
  wait 3;
  player val::reset_all(var_1bff7d9d2e7125e5);
}

function private function_1df25f9a519a07f5() {
  self notify(#"hash_b6104ffad5205fb8");
  self endon(#"hash_b6104ffad5205fb8");
  assert(isPlayer(self));
  player = self;
  player endon(#"disconnect");
  hudelem = newclienthudelem(player);
  hudelem.alignx = "<dev string:x177>";
  hudelem.aligny = "<dev string:x17e>";
  hudelem.x = 320;
  hudelem.y = 300;
  hudelem.foreground = 1;
  hudelem.color = (1, 0.5, 0.5);
  hudelem.fontscale = 2;
  lastvalue = 1;

  while(true) {
    var_ecf1b0bfe3103b57 = !getdvarint(@ "hash_cb9489aecc9a5cc1", 0) || player function_64817edb5faeca93();

    if(var_ecf1b0bfe3103b57 != lastvalue) {
      hudelem setdevtext(var_ecf1b0bfe3103b57 ? "<dev string:x185>" : "<dev string:x186>");
    }

    lastvalue = var_ecf1b0bfe3103b57;
    wait 0.25;
  }
}

# /