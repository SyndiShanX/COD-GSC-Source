/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots.gsc
**************************************/

#using scripts\common\ai\aitypes\bt_util.gsc;
#using script_194f8050b4a6d3a1;
#using script_2105f331571342b9;
#using script_2444b97a3516cbb0;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_3bdadfff7554ceba;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\telemetry_utils;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_debug;
#using scripts\mp\bots\bots_killstreaks;
#using scripts\mp\bots\bots_loadout;
#using scripts\mp\bots\bots_personality;
#using scripts\mp\bots\bots_strategy;
#using scripts\mp\bots\bots_util;
#using scripts\mp\door;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;
#using scripts\mp\hostmigration;
#using scripts\mp\loot\common_item;
#using scripts\mp\menus;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;
#using scripts\mp\teams;

#namespace bots;

function event_handler[bots_main] main() {
  if(isDefined(level.createfx_enabled) && level.createfx_enabled) {
    return;
  }

  if(getdvarint(@ "hash_e6afce2cf5cf7515")) {
    return;
  }

  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  namespace_a60e6d7e4e2fbfbf::init();

  if(bots_util::function_deef484b5b3a3977()) {
    bt_util::init();
    autopilot::initialize();
  }

  setup_callbacks();
  bots_personality::setup_personalities();
  bots_killstreaks::bot_killstreak_setup();
  wait 1.4;
  level thread init();
  level.var_4552bbd1719ea85e = 1;
  level.var_7b3547487b68a2cb = 1;
  callback::add(#"player_death", &onkilled);

  bots_debug::main();
}

function setup_callbacks() {
  level callback::add(#"player_disconnect", &on_player_disconnect);
  function_16ee54a35257162d();

  if(!isDefined(level.var_459ccf2d40b9dfe8["watch_enemy"])) {
    level.var_459ccf2d40b9dfe8["watch_enemy"] = &bot_think_watch_enemy;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["tactical_goals"])) {
    level.var_459ccf2d40b9dfe8["tactical_goals"] = &namespace_e66958b802aa4fc3::function_ca3149966da05d3d;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["seek_dropped_weapon"])) {
    level.var_459ccf2d40b9dfe8["seek_dropped_weapon"] = &bot_think_seek_dropped_weapons;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["revive"])) {
    level.var_459ccf2d40b9dfe8["revive"] = &bot_think_revive;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["crate"])) {
    level.var_459ccf2d40b9dfe8["crate"] = &bot_think_crate;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["crate_blocking_path"])) {
    level.var_459ccf2d40b9dfe8["crate_blocking_path"] = &bot_think_crate_blocking_path;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["usable_objects"])) {
    level.var_459ccf2d40b9dfe8["usable_objects"] = &bot_think_usable_objects;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["fieldupgrades"])) {
    level.var_459ccf2d40b9dfe8["fieldupgrades"] = &function_5d8b39d7ac7f4136;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["killstreak"])) {
    level.var_459ccf2d40b9dfe8["killstreak"] = &bots_killstreaks::bot_think_killstreak;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["watch_aerial_killstreak"])) {
    level.var_459ccf2d40b9dfe8["watch_aerial_killstreak"] = &bots_killstreaks::bot_think_watch_aerial_killstreak;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["dynamic_doors"])) {
    level.var_459ccf2d40b9dfe8["dynamic_doors"] = &bot_think_dynamic_doors;
  }

  if(!isDefined(level.var_459ccf2d40b9dfe8["nvg"])) {
    level.var_459ccf2d40b9dfe8["nvg"] = &bot_think_nvg;
  }

  if(!isDefined(level.var_3b46458ac8430bf0["<dev string:x24>"])) {
    level.var_3b46458ac8430bf0["<dev string:x24>"] = &bots_debug::bot_think_debug;
  }

  if(!isDefined(level.bot_funcs["bots_spawn"])) {
    level.bot_funcs["bots_spawn"] = &spawn_bots;
  }

  if(!isDefined(level.bot_funcs["should_pickup_weapons"])) {
    level.bot_funcs["should_pickup_weapons"] = &bot_should_pickup_weapons;
  }

  if(!isDefined(level.bot_funcs["leader_dialog"])) {
    level.bot_funcs["leader_dialog"] = &namespace_c54aa8935cdfac9f::bot_leader_dialog;
  }

  if(!isDefined(level.bot_funcs["should_start_cautious_approach"])) {
    level.bot_funcs["should_start_cautious_approach"] = &bots_strategy::should_start_cautious_approach_default;
  }

  if(!isDefined(level.bot_funcs["know_enemies_on_start"])) {
    level.bot_funcs["know_enemies_on_start"] = &bot_know_enemies_on_start;
  }

  if(!isDefined(level.bot_funcs["dropped_weapon_think"])) {
    level.bot_funcs["dropped_weapon_think"] = &bot_think_seek_dropped_weapons;
  }

  if(!isDefined(level.bot_funcs["dropped_weapon_cancel"])) {
    level.bot_funcs["dropped_weapon_cancel"] = &should_stop_seeking_weapon;
  }

  if(!isDefined(level.bot_funcs["crate_can_use"])) {
    level.bot_funcs["crate_can_use"] = &crate_can_use_always;
  }

  if(!isDefined(level.bot_funcs["crate_low_ammo_check"])) {
    level.bot_funcs["crate_low_ammo_check"] = &crate_low_ammo_check;
  }

  if(!isDefined(level.bot_funcs["crate_should_claim"])) {
    level.bot_funcs["crate_should_claim"] = &crate_should_claim;
  }

  if(!isDefined(level.bot_funcs["crate_wait_use"])) {
    level.bot_funcs["crate_wait_use"] = &crate_wait_use;
  }

  if(!isDefined(level.bot_funcs["crate_in_range"])) {
    level.bot_funcs["crate_in_range"] = &crate_in_range;
  }

  if(!isDefined(level.bot_funcs["bot_set_difficulty"])) {
    level.bot_funcs["bot_set_difficulty"] = &namespace_c54aa8935cdfac9f::bot_set_difficulty;
  }

  if(!isDefined(level.bot_funcs["bot_set_personality"])) {
    level.bot_funcs["bot_set_personality"] = &namespace_c54aa8935cdfac9f::bot_set_personality;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["capture"])) {
    level.var_60b0dc5ab729292a["capture"] = &namespace_14346d439f44a158::function_7cec708f5701acfc;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["capture_zone"])) {
    level.var_60b0dc5ab729292a["capture_zone"] = &namespace_14346d439f44a158::function_c0a033de446b16d3;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["protect"])) {
    level.var_60b0dc5ab729292a["protect"] = &namespace_14346d439f44a158::function_1cd96bc453e3e9f5;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["protect_zone"])) {
    level.var_60b0dc5ab729292a["protect_zone"] = &namespace_14346d439f44a158::function_23c77d885f361d30;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["bodyguard"])) {
    level.var_60b0dc5ab729292a["bodyguard"] = &namespace_14346d439f44a158::function_f4f6eb50019ab23b;
  }

  if(!isDefined(level.var_60b0dc5ab729292a["patrol"])) {
    level.var_60b0dc5ab729292a["patrol"] = &namespace_14346d439f44a158::function_e5230b5053455cc;
  }

  if(!bots_util::function_deef484b5b3a3977()) {
    if(!isDefined(level.bot_funcs["gametype_think"])) {
      level.bot_funcs["gametype_think"] = &bot_default_think;
    }
  }

  flags::gameflaginit("bots_setup_callbacks_ended", 1);
}

function bot_default_think() {
  self notify(#"hash_e4d5cd055a700fcf");
  self endon(#"hash_e4d5cd055a700fcf");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    self[[self.personality_update_function]]();
    wait 0.05;
  }
}

function event_handler[leader_dialog] leader_dialog(data) {
  if(isDefined(level.bot_funcs["leader_dialog"])) {
    self[[level.bot_funcs["leader_dialog"]]](data.dialog, data.location);
  }
}

function init() {
  initbotlevelvariables();
  setmatchdata("hasBots", 1);
  level thread bot_connect_monitor();
  level thread bots_util::function_3ff7f45558bc6443();
}

function initbotlevelvariables() {
  if(!isDefined(level.crateownerusetime)) {
    level.crateownerusetime = 500;
  }

  if(!isDefined(level.cratenonownerusetime)) {
    level.cratenonownerusetime = 3000;
  }

  level.bot_out_of_combat_time = 3000;
  level.bot_respawn_launcher_name = "iw6_panzerfaust3";
  level.bot_fallback_weapon = "iw9_me_knife";
  level.bot_light_volumes = getEntArray("bot_light_area", #targetname);
  level.bot_dark_volumes = getEntArray("bot_dark_area", #targetname);
  createthreatbiasgroup("Bots");
  setthreatbias("Killstreak_Static", "Bots", -200);
  level.bot_variables_initialized = 1;
}

function bot_player_spawned() {
  bots_debug::bot_player_spawned();

  if(isDefined(level.bot_funcs["player_spawned_gamemode"])) {
    self[[level.bot_funcs["player_spawned_gamemode"]]]();
  }

  bots_loadout::bot_set_loadout_class();
}

function watch_players_connecting() {
  while(true) {
    level waittill(#"connected", player);

    if(!isai(player) && level.players.size > 0) {
      level.players_waiting_to_join[level.players_waiting_to_join.size] = player;
      childthread bots_notify_on_spawn(player);
      childthread bots_notify_on_disconnect(player);
      childthread bots_remove_from_array_on_notify(player);
    }
  }
}

function bots_notify_on_spawn(player) {
  player endon(#"bots_human_disconnected");

  while(!arraycontains(level.players, player)) {
    wait 0.05;
  }

  player notify(#"bots_human_spawned");
}

function bots_notify_on_disconnect(player) {
  player endon(#"bots_human_spawned");
  player waittill(#"disconnect");
  player notify(#"bots_human_disconnected");
}

function bots_remove_from_array_on_notify(player) {
  player utility::waittill_any("bots_human_spawned", "bots_human_disconnected");
  level.players_waiting_to_join = arrayremove(level.players_waiting_to_join, player);
}

function monitor_pause_spawning() {
  level.players_waiting_to_join = [];
  childthread watch_players_connecting();

  while(true) {
    if(level.players_waiting_to_join.size > 0) {
      level.pausing_bot_connect_monitor = 1;
    } else {
      level.pausing_bot_connect_monitor = 0;
    }

    wait 0.5;
  }
}

function bot_can_join_team(team) {
  if(game_utility_mp::matchmakinggame()) {
    return true;
  }

  if(!level.teambased) {
    return true;
  }

  if(teams::getjointeampermissions(team)) {
    return true;
  }

  return false;
}

function bot_allowed_to_switch_teams() {
  if(isDefined(level.bots_disable_team_switching) && level.bots_disable_team_switching) {
    return false;
  }

  if(isDefined(level.matchrules_switchteamdisabled) && level.matchrules_switchteamdisabled) {
    return false;
  }

  return true;
}

function bot_connect_monitor() {
  level endon(#"game_ended");
  self notify(#"bot_connect_monitor");
  self endon(#"bot_connect_monitor");
  level.pausing_bot_connect_monitor = 0;
  childthread monitor_pause_spawning();
  childthread bot_monitor_team_limits();
  var_708441dfff10b35b = 1.5;
  var_a1ce9357f21dd729 = isDefined(level.uibotmanager);

  for(;;) {
    if(getdvarint(@ "scr_spawnbots", -1) != -1) {
      utility::error("<dev string:x2a>");
    }

    if(getDvar(@ "hash_9e5da81386e98d36", "<dev string:x61>") != "<dev string:x61>") {
      utility::error("<dev string:x69>");
    }

    var_ab0ff98eefc81b2 = level.pausing_bot_connect_monitor;

    if(getdvarint(@ "hash_bf83ab2fda368593", 0) != 0) {
      var_ab0ff98eefc81b2 = 1;
    }

    if(var_ab0ff98eefc81b2) {
      hostmigration::waitlongdurationwithhostmigrationpause(var_708441dfff10b35b);
      continue;
    }

    dropbotsifnecessary();
    utility::callsharedfunc(#"bots", #"hash_b4affa645366edaa");
    new_bots = spawnbotsifnecessary(var_a1ce9357f21dd729);

    for(i = 0; i < new_bots.size; i++) {
      bots_debug::function_3a932c51f82f0f37();

      if(new_bots[i].team == "free") {
        new_bots[i].bot.bot_team = "autoassign";
      } else {
        new_bots[i].bot.bot_team = new_bots[i].team;
      }

      var_467fde514b3e3c19 = new_bots[i].squad;
      new_bots[i].bot.bot_squad = var_467fde514b3e3c19;
      new_bots[i].bot.loadoutdata = level.loadoutdata;

      if(new_bots[i].istestclient) {
        new_bots[i].bot playerlogic::spawnspectator();
        new_bots[i].bot.btestclient = 1;
        new_bots[i].bot menus::autoassign();
        class = "class" + randomint(3);
        new_bots[i].bot notify(#"loadout_class_selected", class);
        new_bots[i].bot ui::lui_notify_callback("class_select", class);
      } else {
        new_bots[i].bot.equipment_enabled = 1;
      }

      new_bots[i].bot namespace_ddca46d216b096e2::function_30b9db7247f23009();
      new_bots[i].bot function_563d895a9182e75f();

      new_bots[i].bot thread bots_debug::function_2d7d75ca7c5cbc98();
    }

    if(new_bots.size > 0) {
      level notify(#"spawned_bots");
    }

    hostmigration::waitlongdurationwithhostmigrationpause(var_708441dfff10b35b);
  }
}

function function_563d895a9182e75f() {
  if(isDefined(self.xuid) && self.xuid != "") {
    return;
  }

  if(isDefined(self.uibotprofile) && isDefined(self.uibotprofile.xuid) && self.uibotprofile.xuid != "") {
    self.xuid = self.uibotprofile.xuid;
    return;
  }

  self.xuid = self getplayerunoid();
}

function bot_monitor_team_limits() {
  level endon(#"game_ended");
  self notify(#"bot_monitor_team_limits");
  self endon(#"bot_monitor_team_limits");
  level.bot_max_players_on_team["allies"] = 0;
  level.bot_max_players_on_team["axis"] = 0;
  hostmigration::waitlongdurationwithhostmigrationpause(0.5);
  var_708441dfff10b35b = 1.5;

  if(!level.var_ae4d3fde002fedb4) {
    return;
  }

  while(true) {
    if(level.hasbots) {
      level.bot_max_players_on_team["allies"] = 0;
      level.bot_max_players_on_team["axis"] = 0;

      foreach(player in level.players) {
        if(isDefined(player.team) && (player.team == "allies" || player.team == "axis")) {
          level.bot_max_players_on_team[player.team]++;
        }
      }

      update_max_players_from_team_agents();
    }

    hostmigration::waitlongdurationwithhostmigrationpause(var_708441dfff10b35b);
  }
}

function update_max_players_from_team_agents() {
  if(isDefined(level.agentarray) && level.var_62f4f0f64754e5dc) {
    foreach(agent in level.agentarray) {
      if(agent.isactive && namespace_e4660467b9c59405::isteamparticipant(agent) && isDefined(agent.team) && (agent.team == "allies" || agent.team == "axis")) {
        level.bot_max_players_on_team[agent.team]++;
      }
    }
  }
}

function bot_get_player_team() {
  var_7237854e3be197ca = self.team;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = self.pers["team"];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function bot_get_host_team() {
  foreach(player in level.players) {
    if(!isai(player) && player ishost()) {
      return player bot_get_player_team();
    }
  }

  return "spectator";
}

function bot_get_human_picked_team() {
  havehost = 0;
  var_a84bbdf46a9dccc9 = 0;
  var_d5575773c44baa8 = 0;

  foreach(player in level.players) {
    if(!isai(player)) {
      if(player ishost()) {
        havehost = 1;
      }

      if(player_picked_team(player)) {
        var_a84bbdf46a9dccc9 = 1;

        if(player ishost()) {
          var_d5575773c44baa8 = 1;
        }
      }
    }
  }

  return var_d5575773c44baa8 || var_a84bbdf46a9dccc9 && !havehost;
}

function player_picked_team(player) {
  if(isDefined(player.team) && player.team != "spectator") {
    return true;
  }

  if(isDefined(player.spectating_actively) && player.spectating_actively) {
    return true;
  }

  if(player iscodcaster() && isDefined(player.team) && player.team == "spectator") {
    return true;
  }

  return false;
}

function bot_get_human_picked_class() {
  havehost = 0;
  var_a84bbdf46a9dccc9 = 0;
  var_d5575773c44baa8 = 0;

  foreach(player in level.players) {
    if(!isai(player)) {
      if(player ishost()) {
        havehost = 1;
      }

      if(isDefined(player.class)) {
        var_a84bbdf46a9dccc9 = 1;

        if(player ishost()) {
          var_d5575773c44baa8 = 1;
        }
      }
    }
  }

  return var_d5575773c44baa8 || var_a84bbdf46a9dccc9 && !havehost;
}

function bot_client_counts() {
  clientcounts = [];

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isDefined(player) && isDefined(player.team)) {
      clientcounts = cat_array_add(clientcounts, "all");
      clientcounts = cat_array_add(clientcounts, player.team);

      if(isbot(player)) {
        clientcounts = cat_array_add(clientcounts, "bots");
        clientcounts = cat_array_add(clientcounts, "bots_" + player.team);
        continue;
      }

      clientcounts = cat_array_add(clientcounts, "humans");
      clientcounts = cat_array_add(clientcounts, "humans_" + player.team);
    }
  }

  return clientcounts;
}

function cat_array_add(arraycounts = [], category) {
  if(!isDefined(arraycounts[category])) {
    arraycounts[category] = 0;
  }

  arraycounts[category] += 1;
  return arraycounts;
}

function cat_array_get(arraycounts, category) {
  if(!isDefined(arraycounts)) {
    return 0;
  }

  if(!isDefined(arraycounts[category])) {
    return 0;
  }

  return arraycounts[category];
}

function bot_drop() {
  assert(isbot(self));
  assert(self.connected);
  kick(self.entity_number, &"exe/playerkicked_bot_balance");
  wait 0.1;
}

function drop_bots(count, team) {
  bots = [];

  foreach(player in level.players) {
    if(isDefined(player.connected) && player.connected && isbot(player) && (!isDefined(team) || player.team == team)) {
      bots[bots.size] = player;
    }
  }

  for(i = bots.size - 1; i >= 0; i--) {
    if(count <= 0) {
      break;
    }

    if(!bots[i] player::isreallyalive()) {
      bots[i] bot_drop();
      bots = arrayremove(bots, bots[i]);
      count--;
    }
  }

  for(i = bots.size - 1; i >= 0; i--) {
    if(count <= 0) {
      break;
    }

    bots[i] bot_drop();
    count--;
  }
}

function bot_lui_convert_team_to_int(team_name) {
  if(team_name == "axis") {
    return 0;
  }

  if(team_name == "allies") {
    return 1;
  }

  if(team_name == "autoassign" || team_name == "random") {
    return 2;
  }

  return 3;
}

function spawn_bot_latent(team, botcallback, connecting) {
  var_38b3ffcd2cc4e066 = gettime() + 60000;

  while(!self canspawnbotortestclient()) {
    if(gettime() >= var_38b3ffcd2cc4e066) {
      kick(self.entity_number, &"exe/playerkicked_bot_balance");
      connecting.abort = 1;
      println("<dev string:xb2>");
      return;
    }

    wait 0.05;

    if(!isDefined(self)) {
      connecting.abort = 1;
      println("<dev string:xe2>");
      return;
    }
  }

  if(!isDefined(self)) {
    connecting.abort = 1;
    println("<dev string:x11f>");
    return;
  }

  self spawnbotortestclient();
  self.equipment_enabled = 1;
  self.bot_team = team;
  self.bot_squad = connecting.bot_squad;

  if(!isDefined(connecting.difficulty)) {
    connecting.difficulty = "regular";
  }

  if(isDefined(connecting.difficulty)) {
    namespace_c54aa8935cdfac9f::bot_set_difficulty(connecting.difficulty);
  }

  if(isDefined(connecting.mind_personality)) {
    self.mind_personality = connecting.mind_personality;
  }

  if(isDefined(botcallback)) {
    self[[botcallback]]();
  }

  connecting.ready = 1;
}

function spawn_bots(num_bots, team, botcallback, var_96b053bb0e850a74, var_84f55f032a811f8f, difficulty, fixedspawndata) {
  if(getdvarint(@ "hash_bf83ab2fda368593", 0) != 0) {
    return;
  }

  level.var_bf3ce9ff992e6a4f = 1;
  var_38b3ffcd2cc4e066 = gettime() + 15000;
  connectingarray = [];
  squad_index = connectingarray.size;

  bots_debug::function_3a932c51f82f0f37();

  while(level.players.size < namespace_c54aa8935cdfac9f::bot_get_client_limit() && connectingarray.size < num_bots && gettime() < var_38b3ffcd2cc4e066) {
    hostmigration::waitlongdurationwithhostmigrationpause(0.05);
    bot = addbot("");

    if(!isDefined(bot)) {
      if(gettime() >= var_38b3ffcd2cc4e066) {
        println("<dev string:x15c>");
      } else {
        println("<dev string:x199>");
      }

      if(var_96b053bb0e850a74) {
        if(isDefined(var_84f55f032a811f8f)) {
          self notify(var_84f55f032a811f8f);
        }

        return;
      }

      hostmigration::waitlongdurationwithhostmigrationpause(1);
      continue;
    }

    connecting = spawnStruct();
    connecting.bot = bot;
    connecting.ready = 0;
    connecting.abort = 0;
    connecting.index = squad_index;
    connecting.difficulty = difficulty;
    connectingarray[connectingarray.size] = connecting;

    if(isDefined(fixedspawndata)) {
      bot.pers[#"hash_c2cf97cc1cced6a1"] = 1;
      bot.pers[#"fixedspawnorigin"] = fixedspawndata.origin;
      bot.pers[#"fixedspawnangles"] = fixedspawndata.angles;

      if(!isDefined(level.var_babeef910c65a469)) {
        level.var_babeef910c65a469 = [];
      }

      level.var_babeef910c65a469[level.var_babeef910c65a469.size] = bot;
    }

    connecting.bot thread spawn_bot_latent(team, botcallback, connecting);
    squad_index++;
  }

  if(gettime() >= var_38b3ffcd2cc4e066) {
    println("<dev string:x1d4>");
  }

  connectedcomplete = 0;
  var_38b3ffcd2cc4e066 = gettime() + 60000;

  while(connectedcomplete < connectingarray.size && gettime() < var_38b3ffcd2cc4e066) {
    connectedcomplete = 0;

    foreach(connecting in connectingarray) {
      if(connecting.ready || connecting.abort) {
        connectedcomplete++;
      }
    }

    wait 0.05;
  }

  if(isDefined(var_84f55f032a811f8f)) {
    self notify(var_84f55f032a811f8f);
  }

  level.var_bf3ce9ff992e6a4f = undefined;
}

function function_24a88f687d01018a() {
  if(game_utility_mp::matchmakinggame() && self.sessionteam != "none") {
    allow_choice = 0;
  } else if(!game_utility_mp::matchmakinggame() && !game_utility_mp::denysystemicteamchoice() && game_utility_mp::doesmodesupportplayerteamchoice()) {
    allow_choice = 1;
  } else {
    allow_choice = 0;
  }

  return allow_choice;
}

function function_d368124e9c5a1809() {
  if(level.bots_gametype_handles_class_choice) {
    return false;
  }

  if(game_utility_mp::allowclasschoice()) {
    return true;
  }

  if(game_utility_mp::allowclasschoice(1)) {
    return true;
  }

  return false;
}

function bot_is_ready_to_spawn() {
  if(!isDefined(self.classcallback)) {
    if(function_d368124e9c5a1809()) {
      return false;
    }
  }

  return true;
}

function function_9b6e2d66066b7627() {
  self notify(#"hash_8b4f5a77ce27a4d8");
  self endon(#"hash_8b4f5a77ce27a4d8");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"hash_3f02b54a95773416", new_difficulty);
    namespace_c54aa8935cdfac9f::bot_set_difficulty(new_difficulty);
  }
}

function function_7226c9d17a3ed27(firstspawn, var_380a0a237e98a972) {
  assert(isDefined(self.team) || isDefined(self.pers["<dev string:x1f0>"]));
  difficulty = self.pers["bot_difficulty"] ?? self botgetdifficulty();
  namespace_c54aa8935cdfac9f::bot_set_difficulty(difficulty);

  if(firstspawn) {
    thread function_9b6e2d66066b7627();
  }

  personality = undefined;

  if(!isDefined(personality)) {
    if(isDefined(self.pers["personality"])) {
      personality = self.pers["personality"];
    }
  }

  if(var_380a0a237e98a972) {
    self.var_9bb25959617b9a1c = 1;
  } else if(!isDefined(personality)) {
    var_f5eafd5bca0967e8 = self botgetdifficultysetting("advancedPersonality");

    if(firstspawn && isDefined(var_f5eafd5bca0967e8) && var_f5eafd5bca0967e8 != 0) {
      personality = bots_personality::function_e29000cf21a9c3be();
    }
  }

  if(!isDefined(personality)) {
    personality = self botgetpersonality();
  }

  namespace_c54aa8935cdfac9f::bot_set_personality(personality);
}

function function_fa199354d6a14b4b() {
  self notify(#"hash_b9c711cf0a76ec27");
  self endon(#"hash_b9c711cf0a76ec27");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"hash_2d4bde50812f715c");
    wait randomfloatrange(1, 3);

    if(getdvarint(@ "hash_6e8b31590c83b6", 0)) {
      self notify(#"hash_41cbc9bffae05856");
      continue;
    }

    if(level.leagueplaymatch) {
      self notify(#"hash_41cbc9bffae05856");
    }
  }
}

function function_da11fef8993884fd() {
  self.enemyselector = % "enemyselector_bot";
  self.var_33737daecbeeab6e = "botsight";
  self function_630eac6fd6900a61(self.var_33737daecbeeab6e, 1);

  if(!threatbiasgroupexists("Bots")) {
    createthreatbiasgroup("Bots");
  }

  self setthreatbiasgroup("Bots");
}

function bot_think() {
  self notify(#"bot_think");
  self endon(#"bot_think");
  self endon(#"disconnect");

  while(!level.botloadouts.initialized) {
    waitframe();
  }

  bots_loadout::function_869a511557a60ad4();

  while(!isDefined(self.pers["team"])) {
    waitframe();
  }

  function_7226c9d17a3ed27(1);
  thread function_fa199354d6a14b4b();

  while(!level.bot_variables_initialized) {
    waitframe();
  }

  level.hasbots = 1;

  if(!function_24a88f687d01018a()) {
    self.bot_team = self.pers["team"];
  }

  team = self.bot_team;

  if(!isDefined(team)) {
    team = self.pers["team"];
  }

  self.entity_number = self getentitynumber();
  firstspawn = 0;

  if(!isDefined(self.bot_spawned_this_round)) {
    firstspawn = 1;
    self.bot_spawned_this_round = 1;

    if(function_24a88f687d01018a()) {
      var_492cb3987da1a243 = self.pers["team"] != "spectator" && !isDefined(self.bot_team);

      if(!var_492cb3987da1a243) {
        var_f42bac3561ef5fc9 = isDefined(self.bot_team) && self.bot_team != self.pers["team"];

        if(var_f42bac3561ef5fc9) {
          ui::lui_notify_callback("team_select", bot_lui_convert_team_to_int(team));
        }

        wait 0.5;

        if(self.pers["team"] == "spectator") {
          bot_drop();
          return;
        }
      }
    }
  }

  while(true) {
    function_7226c9d17a3ed27();

    if(firstspawn) {
      if(isDefined(level.bot_funcs["class_select_override"])) {
        self[[level.bot_funcs["class_select_override"]]]();
      } else {
        bots_loadout::bot_set_loadout_class();

        if(function_d368124e9c5a1809()) {
          if(self.connecttime == gettime()) {
            waittillframeend();
            waittillframeend();
          }

          while(!game_utility_mp::allowclasschoice()) {
            waitframe();
          }

          ui::lui_notify_callback("class_select", self.bot_class);
        }
      }

      if(self.health == 0) {
        self.bwaitingforteamselect = 1;
        self notify(#"hash_df28b3ea97310afa");
        self waittill(#"spawned_player");
        self.bwaitingforteamselect = undefined;
        self.bot_team = team;
      }

      function_da11fef8993884fd();

      if(isDefined(level.bot_funcs["know_enemies_on_start"])) {
        self thread[[level.bot_funcs["know_enemies_on_start"]]]();
      }

      firstspawn = 0;
      function_abd267784d89d474();
      namespace_c54aa8935cdfac9f::function_3a78b8550144eb18();
    }

    self function_630eac6fd6900a61(self.var_33737daecbeeab6e, 1);
    bot_modify_behavior_from_tweakables();
    bot_restart_think_threads();
    wait 0.1;

    if(isalive(self)) {
      self waittill(#"death");
    }

    function_d6d7302eef28e1ae();
    respawn_watcher();
    self waittill(#"spawned_player");
  }
}

function function_d6d7302eef28e1ae() {
  if(isalive(self)) {
    bots_util::function_b5df752f95e3ba();
  }

  if(isDefined(level.bot_funcs["post_death_func"])) {
    self[[level.bot_funcs["post_death_func"]]]();
  }
}

function onkilled(params) {
  if(params.victim && (isbot(params.victim) || isautopilot(params.victim))) {
    function_133c89f13891f3e1();
  }
}

function function_133c89f13891f3e1() {
  self.var_daf57745f9274b82 = gettime();
  bots_util::function_b5df752f95e3ba();
}

function bot_modify_behavior_from_tweakables() {
  if(level.headshotsonly) {
    self botsetflag("only_headshots", 1);
  }
}

function respawn_watcher() {
  self endon(#"started_spawnplayer");

  while(!self.waitingtospawn) {
    wait 0.05;
  }

  if(playerlogic::needsbuttontorespawn()) {
    while(self.waitingtospawn) {
      if(self.sessionstate == "spectator") {
        if(level.numlives == 0 || self.pers["lives"] > 0) {
          self botpressbutton("use", 0.5);
        }
      }

      wait 1;
    }
  }
}

function function_c84d79ce363ba645(crate) {
  return true;
}

function crate_can_use_always(crate) {
  if(isagent(self) && !isDefined(crate.boxtype)) {
    return false;
  }

  if(!function_c84d79ce363ba645(crate)) {
    return false;
  }

  return true;
}

function get_human_player() {
  result = undefined;
  players = getEntArray("player", #classname);

  if(isDefined(players)) {
    for(index = 0; index < players.size; index++) {
      if(isDefined(players[index]) && players[index].connected && !isai(players[index]) && (!isDefined(result) || result.team == "spectator")) {
        result = players[index];
      }
    }
  }

  return result;
}

function bot_damage_callback(eattacker, idamage, smeansofdeath, sweapon, einflictor, shitloc, vpoint, lightarmordamage = 0, idflags) {
  if(!isalive(self)) {
    return;
  }

  if(smeansofdeath == "MOD_FALLING" || smeansofdeath == "MOD_SUICIDE" || smeansofdeath == "MOD_BUMP") {
    return;
  }

  if(idamage <= 0 && lightarmordamage <= 0) {
    return;
  }

  if(!isDefined(einflictor)) {
    if(!isDefined(eattacker)) {
      return;
    }

    einflictor = eattacker;
  }

  if(isDefined(einflictor)) {
    if(isDefined(self.fnbotdamagecallback)) {
      self[[self.fnbotdamagecallback]](eattacker, idamage, smeansofdeath, sweapon, einflictor, shitloc, vpoint, lightarmordamage, idflags);
    }

    if(!isDefined(self.damageinfo)) {
      self.damageinfo = [];
    }

    self.damageinfo["DamageTaken"] = idamage;
    self.damageinfo["ArmorDamageTaken"] = lightarmordamage;
    self.damageinfo["DamageSource"] = getweaponbasename(sweapon);
    self.damageinfo["HitLocation"] = shitloc;
    self.damageinfo["HitBy"] = eattacker.name;

    if(level.teambased) {
      if(einflictor.team == self.team) {
        return;
      } else if(isDefined(eattacker) && eattacker.team == self.team) {
        return;
      }
    }

    attacker_ent = namespace_c54aa8935cdfac9f::bot_get_known_attacker(eattacker, einflictor);

    if(isent(attacker_ent)) {
      self botsetattacker(attacker_ent);
    }
  }

  if(isagent(self)) {
    self notify(#"hash_ee7b0ac426388923");
  }
}

function on_bot_killed(einflictor, attacker, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  self botclearscriptenemy();
  self botclearscriptgoal();
  attacker_ent = namespace_c54aa8935cdfac9f::bot_get_known_attacker(attacker, einflictor);

  if(isDefined(attacker_ent) && isDefined(attacker_ent.helitype) && (attacker_ent.classname == "script_vehicle" || attacker_ent.classname == "script_model")) {
    respawn_chance = self botgetdifficultysetting("launcherRespawnChance");

    if(randomfloat(1) < respawn_chance) {
      self.respawn_with_launcher = 1;
    }
  }

  var_95adb156630eec22 = 0.1;

  if(randomfloat(1) < var_95adb156630eec22) {
    bots_loadout::function_605c93dfe43e02ee();
  }

  bots_debug::function_f4ab7b07a673d429(objweapon);
}

function function_be8d6ad4371f7b67(attacker, inflictor, victim, deathdata) {
  killing_entity = namespace_c54aa8935cdfac9f::bot_get_known_attacker(attacker, inflictor);

  if(isDefined(killing_entity)) {
    if(namespace_e4660467b9c59405::isaigameparticipant(victim) && !isagent(victim)) {
      assert(!isDefined(killing_entity.classname) || killing_entity.classname != "<dev string:x1f5>" && killing_entity.classname != "<dev string:x200>");
      victim botmemoryevent("death", deathdata.weaponfullstring, killing_entity.origin, victim.origin, killing_entity);
    }

    if(namespace_e4660467b9c59405::isaigameparticipant(attacker) && !isagent(attacker)) {
      var_379e3f48b7f15f20 = 1;

      if(isDefined(killing_entity.classname) && (killing_entity.classname == "script_vehicle" && isDefined(killing_entity.helitype) || killing_entity.classname == "rocket" || killing_entity.classname == "misc_turret")) {
        var_379e3f48b7f15f20 = 0;
      }

      if(var_379e3f48b7f15f20) {
        attacker botmemoryevent("kill", deathdata.weaponfullstring, killing_entity.origin, victim.origin, victim);
      }
    }
  }
}

function bot_should_do_killcam() {
  if(game["isLaunchChunk"]) {
    return true;
  }

  if(bots_debug::function_499f7032a6a4fbb8()) {
    return false;
  }

  var_d580f1d81c4135b2 = 0;
  bot_difficulty = self botgetdifficulty();

  if(bot_difficulty == "recruit") {
    var_d580f1d81c4135b2 = 0.1;
  } else if(bot_difficulty == "regular") {
    var_d580f1d81c4135b2 = 0.4;
  } else if(bot_difficulty == "hardened") {
    var_d580f1d81c4135b2 = 0.7;
  } else if(bot_difficulty == "veteran") {
    var_d580f1d81c4135b2 = 1;
  } else if(bot_difficulty == "elite") {
    var_d580f1d81c4135b2 = 1;
  } else if(bot_difficulty == "master") {
    var_d580f1d81c4135b2 = 1;
  }

  var_d580f1d81c4135b2 = getdvarfloat(@ "hash_9465918bde5118eb", var_d580f1d81c4135b2);

  return randomfloat(1) < 1 - var_d580f1d81c4135b2;
}

function bot_should_pickup_weapons() {
  return true;
}

function bot_restart_think_threads() {
  thread bot_think_gametype();
  var_23621b57ead5e58f = isDefined(self.bt);

  if(var_23621b57ead5e58f) {
    self.var_e97e3258eda72385 = 1;
    self notify(#"bt_think_called");
    function_c6f7fcc4ed5a585c(self.var_b0000032ff7f222e);
    return;
  }

  function_c6f7fcc4ed5a585c("all");

  function_ea4a1a6d7705b7ec("<dev string:x20d>");
}

function function_c6f7fcc4ed5a585c(threads) {
  if(!isDefined(threads) || isarray(threads) && threads.size == 0) {
    return;
  }

  if(isstring(threads) && threads == "all") {
    foreach(var_ec9fb9d0637d028f in level.var_459ccf2d40b9dfe8) {
      self thread[[var_ec9fb9d0637d028f]]();
    }

    return;
  }

  assert(isarray(threads));

  foreach(var_8ff0ba336e89ebd in threads) {
    var_ec9fb9d0637d028f = level.var_459ccf2d40b9dfe8[var_8ff0ba336e89ebd];
    assert(isDefined(var_ec9fb9d0637d028f));
    self thread[[var_ec9fb9d0637d028f]]();
  }
}

function function_ea4a1a6d7705b7ec(threads) {
  if(!isDefined(threads) || isarray(threads) && threads.size == 0) {
    return;
  }

  if(isstring(threads) && threads == "<dev string:x20d>") {
    foreach(var_ec9fb9d0637d028f in level.var_3b46458ac8430bf0) {
      self thread[[var_ec9fb9d0637d028f]]();
    }

    return;
  }

  assert(isarray(threads));

  foreach(var_8ff0ba336e89ebd in threads) {
    var_ec9fb9d0637d028f = level.var_3b46458ac8430bf0[var_8ff0ba336e89ebd];
    assert(isDefined(var_ec9fb9d0637d028f));
    self thread[[var_ec9fb9d0637d028f]]();
  }
}

function bot_think_dynamic_doors() {
  self notify(#"bot_think_dynamic_doors");
  self endon(#"bot_think_dynamic_doors");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    doorpos = self getmodifierlocationonpath("door", 64);

    if(isDefined(doorpos)) {
      doorlist = getentarrayinradius("dynamic_door", #targetname, doorpos, 64);

      if(doorlist.size > 0) {
        door = function_47c86977a18df38b(doorlist, doorpos, 64);

        if(isDefined(door.state) && door door::door_can_open_check()) {
          door thread door::cheapopen(self);
        }
      }
    }

    wait 0.05;
  }
}

function bot_think_nvg() {
  self notify(#"bot_think_nvg");
  self endon(#"bot_think_nvg");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  isnightmap = utility::isnightmap();

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    indarkvolume = 0;
    var_bc9b6c8c56df2939 = 0;

    if(isDefined(level.bot_light_volumes)) {
      foreach(vol in level.bot_light_volumes) {
        if(self istouching(vol)) {
          var_bc9b6c8c56df2939 = 1;
          break;
        }
      }
    }

    if(isDefined(level.bot_dark_volumes)) {
      foreach(vol in level.bot_dark_volumes) {
        if(self istouching(vol)) {
          indarkvolume = 1;
          break;
        }
      }
    }

    if(self.inmotionlight) {
      var_bc9b6c8c56df2939 = 1;
    }

    if(indarkvolume || isnightmap && !var_bc9b6c8c56df2939) {
      self botsetflag("in_dark_area", 1);
      self.indarkarea = 1;
    } else if(!indarkvolume && self.indarkarea) {
      self botsetflag("in_dark_area", 0);
      self.indarkarea = 0;
    }

    wait 0.25;
  }
}

function bot_think_watch_enemy(bendondeath) {
  self notify(#"bot_think_watch_enemy");
  self endon(#"bot_think_watch_enemy");
  self endon(#"exit_autopilot");
  self endon(#"disconnect");

  if(bendondeath) {
    self endon(#"death");
  }

  level endon(#"game_ended");
  self.last_enemy_sight_time = 0;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    if(isDefined(self.enemy)) {
      if(self botcanseeentity(self.enemy)) {
        self.last_enemy_sight_time = gettime();
      }
    }

    wait 0.05;
  }
}

function bot_think_seek_dropped_weapons() {
  self notify(#"bot_think_seek_dropped_weapons");
  self endon(#"bot_think_seek_dropped_weapons");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait randomfloatrange(0.25, 0.75);

    if(bots_util::bot_out_of_ammo() && !bots_util::bot_is_remote_or_linked()) {
      var_e3d8f794705bee1f = level.bot_funcs["should_pickup_weapons"];
      should_pickup_weapons = self[[var_e3d8f794705bee1f]]();

      if(should_pickup_weapons) {
        dropped_weapons = getEntArray("dropped_weapon", #targetname);
        dropped_weapons_sorted = utility::get_array_of_closest(self.origin, dropped_weapons);

        if(dropped_weapons_sorted.size > 0) {
          dropped_weapon = dropped_weapons_sorted[0];

          if(!dropped_weapon.calculated_closest_point) {
            dropped_weapon.var_25346c448bb89a37 = self getclosestreachablepointonnavmesh(dropped_weapon.origin);
            dropped_weapon.calculated_closest_point = 1;
          }

          if(isDefined(dropped_weapon.var_25346c448bb89a37)) {
            bot_seek_dropped_weapon(dropped_weapon);
          }
        }
      }
    }

    if(!bots_util::bot_in_combat() && !bots_util::bot_is_remote_or_linked() && self botgetdifficultysetting("strategyLevel") > 0) {
      bot_lethal = self botfirstavailablegrenade("lethal");
      bot_tactical = self botfirstavailablegrenade("tactical");
      var_32dcf1762bd26509 = undefined;

      if(isDefined(bot_lethal) && bot_lethal.classname == "throwingknife") {
        var_32dcf1762bd26509 = bot_lethal;
      } else if(isDefined(bot_tactical) && bot_tactical.classname == "throwingknife") {
        var_32dcf1762bd26509 = bot_tactical;
      }

      if(isDefined(var_32dcf1762bd26509)) {
        if(self getammocount(var_32dcf1762bd26509) == 0) {
          if(isDefined(self.going_for_knife)) {
            wait 5;
            continue;
          }

          dropped_knives = arraycombine(getEntArray("dropped_knife", #targetname), getEntArray("dropped_combataxe", #targetname));
          dropped_knives_sorted = utility::get_array_of_closest(self.origin, dropped_knives);

          foreach(knife in dropped_knives_sorted) {
            if(!isDefined(knife.calculated_closest_point)) {
              knife.var_25346c448bb89a37 = self getclosestreachablepointonnavmesh(knife.origin);
              knife.calculated_closest_point = 1;
            }

            if(isDefined(knife.var_25346c448bb89a37)) {
              self.going_for_knife = 1;
              bot_seek_dropped_weapon(knife);
            }
          }

          continue;
        }

        self.going_for_knife = undefined;
      }
    }
  }
}

function bot_seek_dropped_weapon(dropped_weapon) {
  if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("seek_dropped_weapon", dropped_weapon) == 0) {
    action_thread = undefined;

    if(dropped_weapon.targetname == "dropped_weapon") {
      var_9d66e89aefc3eae7 = 1;
      heldweapons = self getweaponslistprimaries();

      foreach(held_weapon in heldweapons) {
        if(dropped_weapon.model == getweaponmodel(held_weapon)) {
          var_9d66e89aefc3eae7 = 0;
        }
      }

      if(var_9d66e89aefc3eae7) {
        action_thread = &bot_pickup_weapon;
      }
    }

    extra_params = spawnStruct();
    extra_params.object = dropped_weapon;
    extra_params.script_goal_radius = 12;
    extra_params.should_abort = level.bot_funcs["dropped_weapon_cancel"];
    extra_params.action_thread = action_thread;
    location = dropped_weapon.var_25346c448bb89a37 ?? dropped_weapon.origin;
    namespace_e66958b802aa4fc3::function_c26e2e035338c78e("seek_dropped_weapon", location, 100, extra_params);
  }
}

function bot_pickup_weapon(goal) {
  self botpressbutton("use", 2);
  wait 2;
}

function should_stop_seeking_weapon(goal) {
  if(!isDefined(goal.object)) {
    self.going_for_knife = undefined;
    return true;
  }

  if(goal.object.targetname == "dropped_weapon") {
    if(!bots_util::bot_out_of_ammo()) {
      return true;
    }
  } else if(goal.object.targetname == "dropped_knife" || goal.object.targetname == "dropped_combataxe") {
    if(bots_util::bot_in_combat()) {
      self.going_for_knife = undefined;
      return true;
    }
  }

  return false;
}

function crate_in_range(crate) {
  if(!isDefined(crate.owner) || crate.owner != self) {
    if(distancesquared(self.origin, crate.origin) > 4194304) {
      return false;
    }
  }

  return true;
}

function bot_crate_valid(crate) {
  if(!isDefined(crate)) {
    return false;
  }

  cratecanuse = self[[level.bot_funcs["crate_can_use"]]](crate);

  if(!cratecanuse) {
    if(game_utility::getgametype() == "grnd") {
      cratecanuse = 1;
    }
  }

  assert(isDefined(cratecanuse), "<dev string:x211>");

  if(!cratecanuse) {
    return false;
  }

  if(!crate_landed_and_on_path_grid(crate)) {
    return false;
  }

  if(level.teambased && isDefined(crate.bomb) && isDefined(crate.team) && crate.team == self.team) {
    return false;
  }

  if(!self[[level.bot_funcs["crate_in_range"]]](crate)) {
    return false;
  }

  if(isDefined(crate.boxtype)) {
    if(isDefined(level.boxsettings[crate.boxtype]) && ![[level.boxsettings[crate.boxtype].canusecallback]]()) {
      return false;
    }

    if(isDefined(crate.disabled_use_for[self getentitynumber()]) && crate.disabled_use_for[self getentitynumber()]) {
      return false;
    }

    if(isDefined(level.bot_can_use_box_by_type) && !isDefined(level.bot_can_use_box_by_type[crate.boxtype])) {
      assertmsg("<dev string:x25f>" + crate.boxtype + "<dev string:x26c>");
      return false;
    }

    if(!isDefined(level.bot_can_use_box_by_type) || !self[[level.bot_can_use_box_by_type[crate.boxtype]]](crate)) {
      return false;
    }
  } else if(bot_has_streak_in_crate(crate)) {
    return false;
  }

  return isDefined(crate);
}

function bot_has_streak_in_crate(crate) {
  return false;
}

function crate_landed_and_on_path_grid(crate) {
  assert(isDefined(crate));

  if(!crate_has_landed(crate)) {
    return false;
  }

  assert(isDefined(crate));

  if(!crate_is_on_path_grid(crate)) {
    return false;
  }

  return isDefined(crate);
}

function crate_has_landed(crate) {
  if(isDefined(crate.boxtype)) {
    return (gettime() > crate.birthtime + 1000);
  } else {
    if(isDefined(crate.droppingtoground)) {
      return !crate.droppingtoground;
    }

    if(isDefined(crate.animname)) {
      return false;
    }

    if(isDefined(crate.avlinvel)) {
      return (crate.avlinvel < 0.01);
    }
  }

  return false;
}

function crate_is_on_path_grid(crate) {
  assert(crate_has_landed(crate));

  if(!isDefined(crate.on_navmesh)) {
    function_a1e5e87a80b9cfa1(crate);
  }

  return isDefined(crate) && crate.on_navmesh;
}

function function_21d83e99839aefa3(tacpoint, crate) {
  if(crate.boxtype == "scavenger_bag") {
    return (abs(tacpoint.groundpos[0] - crate.origin[0]) < 36 && abs(tacpoint.groundpos[0] - crate.origin[0]) < 36 && abs(tacpoint.groundpos[0] - crate.origin[0]) < 18);
  }

  var_a992640cc8be60e2 = getdvarfloat(@ "hash_a62badf83a03d925");
  var_111d32f14aeda84b = distancesquared(crate.origin, tacpoint.groundpos + (0, 0, 40));
  return var_111d32f14aeda84b <= var_a992640cc8be60e2 * var_a992640cc8be60e2;
}

function function_a1e5e87a80b9cfa1(crate) {
  assert(!isDefined(crate.nearest_tacpoints));
  assert(!isDefined(crate.on_navmesh));
  crate thread crate_monitor_position();
  crate.on_navmesh = 0;
  var_58798902d6b8be37 = undefined;
  var_7efce52ca66df9db = undefined;

  if(isDefined(crate.forcedisconnectuntil)) {
    var_58798902d6b8be37 = crate.forcedisconnectuntil;
    var_7efce52ca66df9db = gettime() + 30000;
    crate.forcedisconnectuntil = var_7efce52ca66df9db;
    crate notify(#"hash_db6880152f8ae7d1");
  }

  wait 0.05;

  if(!isDefined(crate)) {
    return;
  }

  nearest_tacpoints = function_27314afb2c064a96(crate);

  if(!isDefined(crate)) {
    return;
  }

  if(isDefined(nearest_tacpoints) && nearest_tacpoints.size > 0) {
    crate.nearest_tacpoints = nearest_tacpoints;
    crate.on_navmesh = 1;
  } else {
    var_a992640cc8be60e2 = getdvarfloat(@ "hash_a62badf83a03d925");
    closest_tacpoint = function_7801d05a86b06144(crate.origin, var_a992640cc8be60e2 * 2, 0)[0];
    var_5df930e61c2938fe = crate getpointinbounds(0, 0, -1);
    nearest_point = undefined;

    if(crate.boxtype == "scavenger_bag") {
      if(bots_util::function_443e66298844a5a(crate.origin, var_a992640cc8be60e2)) {
        nearest_point = crate.origin;
      }
    } else {
      nearest_point = getclosestpointonnavmesh(crate.origin);
    }

    if(isDefined(closest_tacpoint) && isDefined(nearest_point) && abs(closest_tacpoint.groundpos[2] - var_5df930e61c2938fe[2]) < 30) {
      crate.nearest_points = [nearest_point];
      crate.nearest_tacpoints = [closest_tacpoint];
      crate.on_navmesh = 1;
    }
  }

  if(isDefined(crate.forcedisconnectuntil)) {
    if(crate.forcedisconnectuntil == var_7efce52ca66df9db) {
      crate.forcedisconnectuntil = var_58798902d6b8be37;
    }
  }
}

function function_27314afb2c064a96(crate) {
  tacpoints = function_7801d05a86b06144(crate.origin, 256, 0);

  for(i = tacpoints.size; i > 0; i--) {
    tacpoints[i] = tacpoints[i - 1];
  }

  tacpoints[0] = findclosesttacpointinsight(crate.origin);
  var_cdad07fbc92a9642 = [];
  tacpoints_wanted = 1;

  if(!isDefined(crate.boxtype)) {
    tacpoints_wanted = 2;
  }

  for(i = 0; i < tacpoints.size; i++) {
    tacpoint = tacpoints[i];

    if(!(isDefined(tacpoint) && isDefined(crate))) {
      continue;
    }

    if(!function_21d83e99839aefa3(tacpoint, crate)) {
      if(i == 0) {
        continue;
      } else {
        break;
      }
    }

    wait 0.05;

    if(!isDefined(crate)) {
      break;
    }

    if(sighttracepassed(crate.origin, tacpoint.groundpos + (0, 0, 55), 0, crate)) {
      wait 0.05;

      if(!isDefined(crate)) {
        break;
      }

      var_cdad07fbc92a9642[var_cdad07fbc92a9642.size] = tacpoint;

      if(var_cdad07fbc92a9642.size == tacpoints_wanted) {
        return var_cdad07fbc92a9642;
      }
    }
  }
}

function crate_get_bot_target(crate) {
  if(isDefined(crate.nearest_points)) {
    return crate.nearest_points[0];
  }

  if(isDefined(crate.nearest_tacpoints) && crate.nearest_tacpoints.size > 0) {
    if(crate.nearest_tacpoints.size > 1) {
      tacpoints_sorted = arrayreverse(self bottacpointscoremultiple(crate.nearest_tacpoints, "exposed"));
      return utility::random_weight_sorted(tacpoints_sorted).groundpos;
    } else {
      return crate.nearest_tacpoints[0].groundpos;
    }
  }

  assertmsg("<dev string:x288>");
}

function crate_get_bot_target_check_distance(crate, use_radius) {
  var_7cbde54b5d13cacb = crate_get_bot_target(crate);
  var_7cbde54b5d13cacb = getclosestpointonnavmesh(var_7cbde54b5d13cacb, self);
  testradiussq = use_radius * 0.9;
  testradiussq *= testradiussq;

  if(distancesquared(crate.origin, var_7cbde54b5d13cacb) <= testradiussq) {
    return var_7cbde54b5d13cacb;
  }

  return;
}

function bot_think_crate() {
  self notify(#"bot_think_crate");
  self endon(#"bot_think_crate");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_a992640cc8be60e2 = getdvarfloat(@ "hash_a62badf83a03d925");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait_time = randomfloatrange(2, 4);
    utility::waittill_notify_or_timeout("new_crate_to_take", wait_time);

    if(isDefined(self.boxes) && self.boxes.size == 0) {
      self.boxes = undefined;
    }

    all_crates = level.carepackages;

    if(!bots_util::bot_in_combat() && isDefined(self.boxes)) {
      all_crates = arraycombine(all_crates, self.boxes);
    }

    if(isDefined(level.bot_scavenger_bags) && isDefined(self.perks["specialty_scavenger"])) {
      all_crates = arraycombine(all_crates, level.bot_scavenger_bags);
    }

    if(isDefined(level.cratedata)) {
      foreach(crate in level.cratedata.crates) {
        if(isDefined(crate)) {
          all_crates[all_crates.size] = crate;
        }
      }
    }

    all_crates = function_5713d46873b29625(all_crates);

    if(all_crates.size == 0) {
      continue;
    }

    if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("airdrop_crate") || self botgetscriptgoaltype() == "tactical" || bots_util::bot_is_remote_or_linked()) {
      continue;
    }

    var_d3b759499078bdfd = [];

    foreach(crate in all_crates) {
      if(bot_crate_valid(crate)) {
        var_d3b759499078bdfd[var_d3b759499078bdfd.size] = crate;
      }
    }

    var_d3b759499078bdfd = arrayremoveduplicates(var_d3b759499078bdfd);

    if(var_d3b759499078bdfd.size == 0) {
      continue;
    }

    var_d3b759499078bdfd = utility::get_array_of_closest(self.origin, var_d3b759499078bdfd);
    nearest_tacpoint_bot = self getnearesttacpoint();

    if(!isDefined(nearest_tacpoint_bot)) {
      continue;
    }

    ammolow = self[[level.bot_funcs["crate_low_ammo_check"]]]();
    var_4fe21a47728f7e5e = (ammolow || randomint(100) < 50) && !emp_debuff::is_empd();
    crate_to_take = undefined;

    foreach(crate in var_d3b759499078bdfd) {
      var_22994441b25ebdaa = 0;

      if(crate.owner != self && !isDefined(crate.boxtype)) {
        var_ea02e1806d2a8d35 = [];

        foreach(player in level.players) {
          if(!isDefined(player.team)) {
            continue;
          }

          if(!isai(player) && level.teambased && player.team == self.team) {
            if(distancesquared(player.origin, crate.origin) < 490000) {
              var_ea02e1806d2a8d35[var_ea02e1806d2a8d35.size] = player;
            }
          }
        }

        if(var_ea02e1806d2a8d35.size > 0) {
          nearest_tacpoint_human = var_ea02e1806d2a8d35[0] getnearesttacpoint();

          if(isDefined(nearest_tacpoint_human)) {
            var_22994441b25ebdaa = 0;

            foreach(tacpoint in crate.nearest_tacpoints) {
              var_22994441b25ebdaa = var_22994441b25ebdaa || tacpointsvisible(nearest_tacpoint_human, tacpoint);
            }
          }
        }
      }

      if(!var_22994441b25ebdaa) {
        var_f11b44622f21f678 = isDefined(crate.var_f3af1ded1a89f317) && crate.var_f3af1ded1a89f317[self.team];
        var_860c440701874158 = 0;

        foreach(tacpoint in crate.nearest_tacpoints) {
          var_860c440701874158 = var_860c440701874158 || tacpointsvisible(nearest_tacpoint_bot, tacpoint);
        }

        if(var_860c440701874158 || var_4fe21a47728f7e5e && !var_f11b44622f21f678) {
          crate_to_take = crate;
          break;
        }
      }
    }

    if(isDefined(crate_to_take)) {
      if(self[[level.bot_funcs["crate_should_claim"]]]()) {
        if(!isDefined(crate_to_take.boxtype)) {
          function_af2127e934127d9a(crate_to_take);
        }
      }

      extra_params = spawnStruct();
      extra_params.object = crate_to_take;
      extra_params.start_thread = &watch_bot_died_during_crate;
      extra_params.should_abort = &crate_picked_up;
      crate_dest = undefined;

      if(isDefined(crate_to_take.boxtype)) {
        if(isDefined(crate_to_take.boxtouchonly) && crate_to_take.boxtouchonly) {
          extra_params.script_goal_radius = 16;
          extra_params.action_thread = undefined;
          crate_dest = crate_to_take.origin;
        } else {
          extra_params.script_goal_radius = 50;
          extra_params.action_thread = &use_box;
          var_97bae113935cd79c = crate_get_bot_target_check_distance(crate_to_take, var_a992640cc8be60e2);

          if(!isDefined(var_97bae113935cd79c)) {
            continue;
          }

          var_97bae113935cd79c -= crate_to_take.origin;
          scale = length(var_97bae113935cd79c) * randomfloat(1);
          crate_dest = crate_to_take.origin + vectorNormalize(var_97bae113935cd79c) * scale + (0, 0, 12);
        }
      } else {
        extra_params.action_thread = &use_crate;
        extra_params.end_thread = &stop_using_crate;
        crate_dest = crate_get_bot_target_check_distance(crate_to_take, var_a992640cc8be60e2);

        if(!isDefined(crate_dest)) {
          continue;
        }

        extra_params.script_goal_radius = var_a992640cc8be60e2 - distance(crate_to_take.origin, crate_dest + (0, 0, 40));
        crate_dest += (0, 0, 24);
      }

      if(isDefined(extra_params.script_goal_radius)) {
        assert(extra_params.script_goal_radius >= 0);
      }

      crate_to_take notify(#"hash_db6880152f8ae7d1");
      wait 0.05;

      if(!isDefined(crate_to_take)) {
        continue;
      }

      namespace_e66958b802aa4fc3::function_c26e2e035338c78e("airdrop_crate", crate_dest, 30, extra_params);
    }
  }
}

function bot_should_use_ballistic_vest_crate(crate) {
  return true;
}

function crate_should_claim() {
  return true;
}

function crate_low_ammo_check() {
  return false;
}

function bot_should_use_ammo_crate(crate) {
  if(getcompleteweaponname(self getcurrentweapon()) == level.boxsettings[crate.boxtype].minigunweapon) {
    return false;
  }

  return true;
}

function bot_pre_use_ammo_crate(crate) {
  inventory_utility::_switchtoweapon(self.secondaryweapon);
  wait 1;
}

function bot_post_use_ammo_crate(crate) {
  inventory_utility::_switchtoweapon(nullweapon());
  self.secondaryweapon = self getcurrentweapon();
}

function bot_should_use_scavenger_bag(crate) {
  if(bots_util::bot_get_low_on_ammo(0.66)) {
    nearest_tacpoint_bot = self getnearesttacpoint();

    if(isDefined(crate.nearest_tacpoints[0]) && isDefined(nearest_tacpoint_bot)) {
      if(tacpointsvisible(nearest_tacpoint_bot, crate.nearest_tacpoints[0], 1)) {
        if(self function_6c6e0a8bb89a022e(crate.origin)) {
          return true;
        }
      }
    }
  }

  return false;
}

function bot_should_use_grenade_crate(crate) {
  offhand_list = self getweaponslistoffhands();

  foreach(weapon in offhand_list) {
    if(self getweaponammostock(weapon) == 0) {
      return true;
    }
  }

  return false;
}

function bot_should_use_juicebox_crate(crate) {
  return true;
}

function crate_monitor_position() {
  self notify(#"crate_monitor_position");
  self endon(#"crate_monitor_position");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    lastpos = self.origin;
    wait 0.5;

    if(!isDefined(self)) {
      return;
    }

    if(!namespace_c54aa8935cdfac9f::bot_vectors_are_equal(self.origin, lastpos)) {
      self.on_navmesh = undefined;
      self.nearest_tacpoints = undefined;
      self.nearest_points = undefined;
    }
  }
}

function crate_wait_use() {
  wait 0.5;
}

function crate_picked_up(goal) {
  if(!isDefined(goal.object)) {
    return true;
  }

  return false;
}

function use_crate(goal) {
  if(isagent(self)) {
    val::reset_all("agent_use");
    goal.object enableplayeruse(self);
    wait 0.05;
  }

  self[[level.bot_funcs["crate_wait_use"]]]();

  if(goal.object.owner == self) {
    time = level.crateownerusetime / 1000 + 0.5;
  } else {
    time = level.cratenonownerusetime / 1000 + 1;
  }

  self botpressbutton("use", time);

  while(time > 0 && isDefined(goal.object)) {
    wait 0.05;
    time -= 0.05;
  }

  if(time > 0) {
    wait randomfloatrange(0.05, 0.5);
  }

  if(isagent(self)) {
    val::set("agent_use", "usability", 0);

    if(isDefined(goal.object)) {
      goal.object disableplayeruse(self);
    }
  }
}

function use_box(goal) {
  if(isagent(self)) {
    val::reset_all("agent_use");
    goal.object enableplayeruse(self);
    wait 0.05;
  }

  if(isDefined(goal.object) && isDefined(goal.object.boxtype)) {
    boxtype = goal.object.boxtype;

    if(isDefined(level.bot_pre_use_box_of_type[boxtype])) {
      self[[level.bot_pre_use_box_of_type[boxtype]]](goal.object);
    }

    if(isDefined(goal.object)) {
      time = level.boxsettings[goal.object.boxtype].usetime / 1000 + 0.5;
      self botpressbutton("use", time);
      wait time;

      if(isDefined(level.bot_post_use_box_of_type[boxtype])) {
        self[[level.bot_post_use_box_of_type[boxtype]]](goal.object);
      }
    }
  }

  if(isagent(self)) {
    val::set("agent_use", "usability", 0);

    if(isDefined(goal.object)) {
      goal.object disableplayeruse(self);
    }
  }
}

function watch_bot_died_during_crate(goal) {
  thread bot_watch_for_death(goal.object);
}

function stop_using_crate(goal) {
  if(isDefined(goal.object)) {
    goal.object.var_f3af1ded1a89f317[self.team] = undefined;
    self notify(#"hash_b99ce750982e0388");
  }
}

function bot_watch_for_death(object) {
  self endon(#"hash_b99ce750982e0388");
  object endon(#"death_or_disconnect");
  object endon(#"revived");
  object endon(#"hash_f5e26f43de27a937");
  level endon(#"game_ended");
  prev_team = self.team;
  self waittill(#"death_or_disconnect");

  if(isDefined(object)) {
    object.var_f3af1ded1a89f317[prev_team] = undefined;
  }
}

function bot_think_crate_blocking_path() {
  self notify(#"bot_think_crate_blocking_path");
  self endon(#"bot_think_crate_blocking_path");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  radius = getdvarfloat(@ "hash_a62badf83a03d925");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 3;

    if(self useButtonPressed()) {
      continue;
    }

    if(utility::isusingremote()) {
      continue;
    }

    crates = level.carepackages;

    for(i = 0; i < crates.size; i++) {
      crate = crates[i];

      if(!isDefined(crate)) {
        continue;
      }

      use_ent = self getplayeruseentity();

      if(use_ent != crate) {
        continue;
      }

      if(distancesquared(self.origin, crate.origin) < radius * radius) {
        if(!bot_has_streak_in_crate(crate)) {
          if(crate.owner == self) {
            self botpressbutton("use", level.crateownerusetime / 1000 + 0.5);
            continue;
          }

          self botpressbutton("use", level.cratenonownerusetime / 1000 + 0.5);
        }
      }
    }
  }
}

function bot_think_usable_objects() {
  self notify(#"bot_think_usable_objects");
  self endon(#"bot_think_usable_objects");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 2;

    if(self useButtonPressed()) {
      continue;
    }

    if(utility::isusingremote()) {
      continue;
    }

    use_ent = self getplayeruseentity();

    if(isDefined(use_ent)) {
      if(use_ent.equipmentref == "equip_tac_insert") {
        self botpressbutton("use", 1);
      }
    }
  }
}

function function_5d8b39d7ac7f4136() {
  self notify(#"hash_3bed3253daf20693");
  self endon(#"hash_3bed3253daf20693");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    wait 1;

    if(isDefined(self.super.riotshielddata)) {
      self botsetflag("prefer_shield_out_all", 1);
    }

    if(self function_bece775663e54d92()) {
      continue;
    }

    if(!level.allowsupers) {
      continue;
    }

    if(getdvarint(@ "hash_690838cdefdef7ad", 0) == 1) {
      continue;
    }

    if(bots_util::bot_in_combat()) {
      continue;
    }

    superinfo = supers_mp::getcurrentsuper();

    if(isDefined(superinfo)) {
      if(supers_mp::issuperready(superinfo)) {
        self botpressbutton("special");

        if(isDefined(superinfo.var_7ef7600ff6978d76) && superinfo.var_7ef7600ff6978d76.var_5e3a1c87edc1edd5 == #"riotshield") {
          self botsetflag("prefer_shield_out_all", 1);
        }
      }
    }
  }
}

function function_c1b2be64e31aa38b() {
  var_42f57202e4fc73c = level.laststandreviveents;
  var_305e931569264c04 = var_42f57202e4fc73c;

  if(!isDefined(var_305e931569264c04)) {
    var_305e931569264c04 = [];
  }

  return var_305e931569264c04;
}

function bot_think_revive() {
  self notify(#"bot_think_revive");
  self endon(#"bot_think_revive");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!level.teambased) {
    return;
  }

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    waittime = 2;

    if(function_c1b2be64e31aa38b().size > 0) {
      waittime = 0.05;
    }

    wait waittime;

    if(!bot_can_revive()) {
      continue;
    }

    var_305e931569264c04 = function_c1b2be64e31aa38b();

    if(var_305e931569264c04.size == 0) {
      continue;
    }

    if(var_305e931569264c04.size > 1) {
      var_305e931569264c04 = sortbydistance(var_305e931569264c04, self.origin);

      if(isDefined(self.owner)) {
        for(i = 0; i < var_305e931569264c04.size; i++) {
          if(var_305e931569264c04[i].owner != self.owner) {
            continue;
          }

          if(i == 0) {
            break;
          }

          var_cc1677d8768839af = var_305e931569264c04[i];
          var_305e931569264c04[i] = var_305e931569264c04[0];
          var_305e931569264c04[0] = var_cc1677d8768839af;
          break;
        }
      }
    }

    foreach(var_a1bfc18c1677a79f in var_305e931569264c04) {
      player = var_a1bfc18c1677a79f.owner;

      if(!isDefined(player)) {
        continue;
      }

      if(player == self) {
        continue;
      }

      if(game_utility_mp::islaststandenabled() && (!isalive(player) || isDefined(player.fauxdead) || player.delayedspawnedplayernotify)) {
        continue;
      }

      if(player.team != self.team) {
        continue;
      }

      if(game_utility_mp::islaststandenabled() && !player.inlaststand && !game_utility_mp::isteamreviveenabled()) {
        continue;
      }

      if(isDefined(player.var_f3af1ded1a89f317) && player.var_f3af1ded1a89f317[self.team]) {
        continue;
      }

      if(game_utility_mp::islaststandenabled()) {
        reviveorigin = player.origin;
      } else {
        reviveorigin = var_a1bfc18c1677a79f.origin;
      }

      if(distancesquared(self.origin, reviveorigin) < 4194304) {
        extra_params = spawnStruct();
        extra_params.object = player;
        extra_params.script_goal_radius = 64;

        if(isDefined(self.last_revive_fail_time) && gettime() - self.last_revive_fail_time < 1000) {
          extra_params.script_goal_radius = 32;
        }

        extra_params.start_thread = &watch_bot_died_during_revive;
        extra_params.end_thread = &stop_reviving;
        extra_params.should_abort = &function_887f1dcb03612b38;
        extra_params.action_thread = &revive_player;
        revivepriority = 60;

        if(teams::getteamdata(self.team, "aliveCount") == 1) {
          revivepriority = 100;
        }

        namespace_e66958b802aa4fc3::function_c26e2e035338c78e("revive", reviveorigin, revivepriority, extra_params);
        function_af2127e934127d9a(player);
        break;
      }
    }
  }
}

function function_af2127e934127d9a(object) {
  if(!isDefined(object.var_f3af1ded1a89f317)) {
    object.var_f3af1ded1a89f317 = [];
  }

  object.var_f3af1ded1a89f317[self.team] = 1;
}

function watch_bot_died_during_revive(goal) {
  if(game_utility_mp::islaststandenabled()) {
    thread bot_watch_for_death(goal.object);
  }
}

function stop_reviving(goal) {
  if(isDefined(goal.object)) {
    goal.object.var_f3af1ded1a89f317[self.team] = undefined;
    self notify(#"hash_b99ce750982e0388");
  }
}

function function_887f1dcb03612b38(goal) {
  if(game_utility_mp::islaststandenabled()) {
    if(!isDefined(goal.object) || goal.object.health <= 0) {
      return true;
    }

    if(!goal.object.inlaststand) {
      return true;
    }
  } else if(!isDefined(goal.object) || player::isreallyalive(goal.object)) {
    return true;
  }

  assert(isDefined(goal.object));
  var_41127ff833f7bf15 = 64;

  if(distancesquared(goal.object.origin, goal.goal_position) > var_41127ff833f7bf15) {
    return true;
  }

  return false;
}

function revive_player(goal) {
  if(isDefined(goal.object)) {
    goal.object.var_f3af1ded1a89f317[self.team] = 1;
  }

  if(distancesquared(self.origin, goal.goal_position) > 4900) {
    self.last_revive_fail_time = gettime();
    return;
  }

  if(isagent(self)) {
    val::reset_all("agent_use");
    goal.object enableplayeruse(self);
    wait 0.05;
  }

  prev_team = self.team;

  if(game_utility_mp::islaststandenabled()) {
    use_time = level.laststandrevivetimer;
  } else if(isDefined(goal.object.usetime)) {
    use_time = goal.object.usetime / 1000;
  } else {
    use_time = 3;
  }

  self botlookatpoint(goal.goal_position, use_time + 1, "script_forced");
  wait 0.5;
  self botpressbutton("use", use_time + 0.5);
  wait use_time + 1.5;

  if(isDefined(goal.object)) {
    goal.object.var_f3af1ded1a89f317[prev_team] = undefined;
  }

  if(isagent(self)) {
    val::set("agent_use", "usability", 0);

    if(isDefined(goal.object)) {
      goal.object disableplayeruse(self);
    }
  }
}

function bot_can_revive() {
  if(self.laststand == 1) {
    return false;
  }

  if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("revive")) {
    return false;
  }

  if(bots_util::bot_is_remote_or_linked()) {
    return false;
  }

  if(namespace_14346d439f44a158::function_737443eaedb33690()) {
    return true;
  }

  if(isDefined(level.bot_funcs["tactical_revive_override"])) {
    result = self[[level.bot_funcs["tactical_revive_override"]]]();

    if(result) {
      return true;
    }
  }

  goaltype = self botgetscriptgoaltype();

  if(goaltype == "none" || goaltype == "hunt" || goaltype == "guard") {
    return true;
  }

  if(goaltype == "objective") {
    goal = self botgetscriptgoal();

    if(distance(self.origin, goal) > 500) {
      return true;
    }
  }

  return false;
}

function revive_watch_for_finished(player) {
  self endon(#"death_or_disconnect");
  self endon(#"bad_path");
  self endon(#"goal");
  player utility::waittill_any("death", "revived");
  self notify(#"bad_path");
}

function bot_know_enemies_on_start() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(gettime() > 15000) {
    return;
  }

  while(!game_utility_mp::gamehasstarted() || !flags::gameflag("prematch_done")) {
    wait 0.05;
  }

  chosenenemy = undefined;
  var_6fc3a534207c4f59 = undefined;

  for(enemyidx = 0; enemyidx < level.players.size; enemyidx++) {
    otherplayer = level.players[enemyidx];

    if(isDefined(otherplayer) && isDefined(self.team) && isDefined(otherplayer.team) && !isalliedsentient(self, otherplayer)) {
      if(!isDefined(otherplayer.bot_start_known_by_enemy)) {
        chosenenemy = otherplayer;
      }

      if(isai(otherplayer) && !isDefined(otherplayer.bot_start_know_enemy)) {
        var_6fc3a534207c4f59 = otherplayer;
      }
    }
  }

  if(isDefined(chosenenemy)) {
    self.bot_start_know_enemy = 1;
    chosenenemy.bot_start_known_by_enemy = 1;
    self getenemyinfo(chosenenemy);
  }

  if(isDefined(var_6fc3a534207c4f59)) {
    var_6fc3a534207c4f59.bot_start_know_enemy = 1;
    self.bot_start_known_by_enemy = 1;
    var_6fc3a534207c4f59 getenemyinfo(self);
  }
}

function bot_think_gametype() {
  self notify(#"hash_4d3a3a1f216255f2");
  self endon(#"hash_4d3a3a1f216255f2");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_7ef09a825ac4c8ad = 0;

  if(isbrgamemode()) {
    var_7ef09a825ac4c8ad = 1;
  }

  if(!var_7ef09a825ac4c8ad) {
    flags::gameflagwait("prematch_done");
  }

  waitframe();

  if(isDefined(level.bot_funcs["gametype_think"])) {
    self childthread[[level.bot_funcs["gametype_think"]]]();
  }
}

function bot_add_scavenger_bag(dropbag) {
  added = 0;
  dropbag.boxtype = "scavenger_bag";
  dropbag.boxtouchonly = 1;

  if(!isDefined(level.bot_scavenger_bags)) {
    level.bot_scavenger_bags = [];
  }

  foreach(index, existingbag in level.bot_scavenger_bags) {
    if(!isDefined(existingbag)) {
      added = 1;
      level.bot_scavenger_bags[index] = dropbag;
      break;
    }
  }

  if(!added) {
    level.bot_scavenger_bags[level.bot_scavenger_bags.size] = dropbag;
  }

  foreach(participant in level.participants) {
    if(isai(participant) && isDefined(participant.perks["specialty_scavenger"])) {
      participant notify(#"new_crate_to_take");
    }
  }
}

function function_e8c1a1cd1aaa5f82(entity) {
  assert(isDefined(entity));

  if(!isagent(entity)) {
    return false;
  }

  if(!isDefined(entity.subclass)) {
    return false;
  }

  return entity.subclass == "capture_bot";
}

function private on_player_disconnect(params) {
  if(isai(self) || isautopilot(self)) {
    function_2bc9768ae531395e();
  }
}

function function_abd267784d89d474() {
  behaviortreeasset = bots_util::function_37a3a6193a454294();

  if(isDefined(behaviortreeasset)) {
    self.behaviortreeasset = behaviortreeasset;
    bt_util::bt_init();
  }
}

function function_2bc9768ae531395e() {
  var_23621b57ead5e58f = isDefined(self.bt);

  if(var_23621b57ead5e58f) {
    self btterminatetreeinstance();
    self.bt = undefined;
  }
}

function private function_16ee54a35257162d() {
  if(getdvarint(@ "hash_cc119b5cd59fa611", 1) == 0) {
    return;
  }

  level callback::add(#"player_item_pickup", &on_player_item_pickup);
  level callback::add(#"killstreak_activated", &function_e1bf128c2a2289ef);
  level callback::add(#"on_used_super", &function_a42f65575fa6e87c);
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_end", &function_c026a2ace0336630);
}

function private function_c026a2ace0336630(data) {
  function_f640a4078bc4a1e2();
}

function private function_736320900a3806d4(botxuid) {
  if(!isDefined(level.var_51157fca226e9990)) {
    level.var_51157fca226e9990 = [];
  }

  if(!isDefined(level.var_51157fca226e9990[botxuid])) {
    level.var_51157fca226e9990[botxuid] = {
      #fieldupgrades: [], #killstreaks: []
    };
  }

  return level.var_51157fca226e9990[botxuid];
}

function private function_8bf57ac40783d82c(botxuid, kferef) {
  kfeinfo = function_736320900a3806d4(botxuid);

  if(!isDefined(kfeinfo.killstreaks[kferef])) {
    kfeinfo.killstreaks[kferef] = {
      #usecount: 0, #pickupcount: 0
    };
  }

  return kfeinfo.killstreaks[kferef];
}

function private function_734e4103815ea321(botxuid, kferef) {
  kfeinfo = function_736320900a3806d4(botxuid);

  if(!isDefined(kfeinfo.fieldupgrades[kferef])) {
    kfeinfo.fieldupgrades[kferef] = {
      #usecount: 0, #pickupcount: 0
    };
  }

  return kfeinfo.fieldupgrades[kferef];
}

function private function_bcc5c610355e250d(kferef) {
  botxuid = self.xuid;

  if(!botxuid) {
    return;
  }

  killstreakinfo = function_8bf57ac40783d82c(botxuid, kferef);
  killstreakinfo.pickupcount++;
}

function private function_146ef055d396900c(kferef) {
  botxuid = self.xuid;

  if(!botxuid) {
    return;
  }

  killstreakinfo = function_8bf57ac40783d82c(botxuid, kferef);
  killstreakinfo.usecount++;
}

function private function_5bfcacfa3a30b67a(kferef) {
  botxuid = self.xuid;

  if(!botxuid) {
    return;
  }

  fieldupgradeinfo = function_734e4103815ea321(botxuid, kferef);
  fieldupgradeinfo.pickupcount++;
}

function private function_595eee5739af6a89(kferef) {
  botxuid = self.xuid;

  if(!botxuid) {
    return;
  }

  fieldupgradeinfo = function_734e4103815ea321(botxuid, kferef);
  fieldupgradeinfo.usecount++;
}

function private on_player_item_pickup(param) {
  if(isbot(self)) {
    itemtype = common_item::function_16e8c106491eeaca(param.itembundle);

    if(itemtype == "killstreak") {
      function_bcc5c610355e250d(param.itembundle.ref);
      return;
    }

    if(itemtype == "super") {
      function_5bfcacfa3a30b67a(param.itembundle.ref);
    }
  }
}

function private function_e1bf128c2a2289ef(param) {
  if(isbot(self)) {
    ref = param.streakitem.streakname;
    function_146ef055d396900c(ref);
  }
}

function private function_a42f65575fa6e87c(param) {
  if(isbot(self)) {
    ref = param.superinfo.staticdata.ref;
    function_595eee5739af6a89(ref);
  }
}

function private function_42ed897127b75258(var_5957bfeffd4b833c, killstreak, fieldupgrade) {
  if(var_5957bfeffd4b833c.size > 0) {
    dlogok = dlog_recordevent("dlog_event_bot_kfe_use_telemetry", ["killstreak_counts", killstreak.countarr, "killstreak_names", killstreak.namearr, "killstreak_pickup_counts", killstreak.var_141d7c25643e4f3c, "killstreak_use_counts", killstreak.var_d51a35dc6aefbe8f, "field_upgrade_counts", fieldupgrade.countarr, "field_upgrade_names", fieldupgrade.namearr, "field_upgrade_pickup_counts", fieldupgrade.var_141d7c25643e4f3c, "field_upgrade_use_counts", fieldupgrade.var_d51a35dc6aefbe8f, "bot_unoids", var_5957bfeffd4b833c]);
    assert(dlogok, "<dev string:x294>");
  }
}

function private function_f640a4078bc4a1e2() {
  var_5957bfeffd4b833c = [];
  killstreak = {};
  fieldupgrade = {};

  foreach(botxuid, kfeinfo in level.var_51157fca226e9990) {
    var_5957bfeffd4b833c[var_5957bfeffd4b833c.size] = botxuid;

    if(!isDefined(killstreak.countarr)) {
      killstreak.countarr = [];
    }

    if(!isDefined(fieldupgrade.countarr)) {
      fieldupgrade.countarr = [];
    }

    killstreak.countarr[killstreak.countarr.size] = kfeinfo.killstreaks.size;
    fieldupgrade.countarr[fieldupgrade.countarr.size] = kfeinfo.fieldupgrades.size;

    if(!isDefined(killstreak.namearr)) {
      killstreak.namearr = [];
    }

    if(!isDefined(killstreak.var_141d7c25643e4f3c)) {
      killstreak.var_141d7c25643e4f3c = [];
    }

    if(!isDefined(killstreak.var_d51a35dc6aefbe8f)) {
      killstreak.var_d51a35dc6aefbe8f = [];
    }

    foreach(kferef, killstreakinfo in kfeinfo.killstreaks) {
      killstreak.namearr[killstreak.namearr.size] = kferef;
      killstreak.var_141d7c25643e4f3c[killstreak.var_141d7c25643e4f3c.size] = killstreakinfo.pickupcount;
      killstreak.var_d51a35dc6aefbe8f[killstreak.var_d51a35dc6aefbe8f.size] = killstreakinfo.usecount;
    }

    if(!isDefined(fieldupgrade.namearr)) {
      fieldupgrade.namearr = [];
    }

    if(!isDefined(fieldupgrade.var_141d7c25643e4f3c)) {
      fieldupgrade.var_141d7c25643e4f3c = [];
    }

    if(!isDefined(fieldupgrade.var_d51a35dc6aefbe8f)) {
      fieldupgrade.var_d51a35dc6aefbe8f = [];
    }

    foreach(kferef, fieldupgradeinfo in kfeinfo.fieldupgrades) {
      fieldupgrade.namearr[fieldupgrade.namearr.size] = kferef;
      fieldupgrade.var_141d7c25643e4f3c[fieldupgrade.var_141d7c25643e4f3c.size] = fieldupgradeinfo.pickupcount;
      fieldupgrade.var_d51a35dc6aefbe8f[fieldupgrade.var_d51a35dc6aefbe8f.size] = fieldupgradeinfo.usecount;
    }

    if(var_5957bfeffd4b833c.size >= 100) {
      function_42ed897127b75258(var_5957bfeffd4b833c, killstreak, fieldupgrade);
      var_5957bfeffd4b833c = [];
      killstreak = {};
      fieldupgrade = {};
    }
  }

  function_42ed897127b75258(var_5957bfeffd4b833c, killstreak, fieldupgrade);
  level.var_51157fca226e9990 = undefined;
}