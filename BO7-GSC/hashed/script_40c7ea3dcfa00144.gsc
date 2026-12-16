/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40c7ea3dcfa00144.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\laststand;
#using scripts\mp\supers;

#namespace namespace_6d1d2210f004187b;

function private autoexec __init__system__() {
  system::register(#"healing_aura", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_healing_aura");

  if(!isDefined(superbundle)) {
    return;
  }

  level._effect["field_upgrade_healing_aura_pillar"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_healing_aura_3p_lvl5");
  utility::flag_wait("supers_initialized");
  level.var_e6e55ccba9ef0e84 = 0;
  supers_mp::function_48aaa60b2ce7b8a1("super_healing_aura", undefined, undefined, &function_63cd1f89d55bfe9c, &function_17ac078d61e28c, undefined);
  utility::registersharedfunc(#"zombie", #"hash_34f560d1caebae7e", &function_df686f983bf16c2b);
  utility::registersharedfunc(#"zombie", #"hash_f32d27d0e19d136a", &function_107233ea77c5384a);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4c>");
  devgui::add_devgui_command("<dev string:x7a>", "<dev string:x8f>");
  devgui::function_77df7fe7dd273e10();

  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
  callback::add(#"player_laststand_exit", &function_725b1e9364877965);
  scene::function_85b13b837056bc8b(&function_6bfb6c5bb03e18cf);
}

function function_63cd1f89d55bfe9c() {
  if(isDefined(level.var_926e98bf69477553["super_healing_aura"])) {
    var_22beca35a0d672cb = level.var_926e98bf69477553["super_healing_aura"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_22beca35a0d672cb, "super_healing_aura");

    if(isDefined(level.var_63cd1f89d55bfe9c) && !self[[level.var_63cd1f89d55bfe9c]]()) {
      return false;
    }

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        self setscriptablepartstate("wand_fx", "wand_on_healing_aura", 0);
      }

      self.var_f63c536af17c9d97 = gettime();
      thread function_32fa36a73479f1f4();
      self notify(#"using_healing_aura");
      callback::callback("player_used_healing_aura");
      level callback::callback("using_healing_aura", {
        #user: self
      });
      return true;
    }
  }

  return false;
}

function function_17ac078d61e28c(fromdeath, attacker) {
  wait_time = utility::function_6f5d2e1f1ff70482(5000);
  utility::delaythread(wait_time, &callback::callback, "field_upgrade_ended", {
    #ref: "super_healing_aura"});
  return false;
}

function function_32fa36a73479f1f4() {
  thread function_a7165d4c9e393915();
}

function function_a7165d4c9e393915() {
  players = function_cbf76909143add96();

  foreach(player in players) {
    if(!isalive(player)) {
      continue;
    }

    player function_d96690fecfaefec8(self);

    if(isDefined(level.var_b626b7280fca71fa) && isDefined(level.var_b626b7280fca71fa["id_healing_aura_heal"])) {
      self[[level.var_b626b7280fca71fa["id_healing_aura_heal"]]]();
    }
  }

  if(self.var_c3a548af33ffe2ef) {
    thread function_7ebc4a7f65247e40();
  }
}

function function_d96690fecfaefec8(reviver) {
  self notify(#"healing_aura_healed");
  thread function_107233ea77c5384a(1);
  var_4b3848955f37d3ff = 1;

  if(var_4b3848955f37d3ff && self.inlaststand) {
    reviver.var_c3a548af33ffe2ef = 1;
    thread function_8673df44708f54ac();
    thread revive_player(reviver);
    reviver callback::callback("field_upgrade_stats_track", {
      #stats: "revives", #ref: "super_healing_aura", #player: reviver
    });
  } else {
    if(!reviver.var_c3a548af33ffe2ef && self.health / self.maxhealth < 0.25) {
      reviver.var_c3a548af33ffe2ef = 1;

      if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
        utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", reviver, #"bc_super_healing_aura_success");
      }
    }

    function_77f92f35dc9ec531();
  }

  sparams = spawnStruct();
  sparams.healer = reviver;
  sparams.var_e34c1d13a96a74ef = 0;
  callback::callback("on_healingaura_healed", sparams);
}

function function_107233ea77c5384a(duration) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.var_14237761a6491554)) {
    var_bc848277cbadf6f9 = self.var_14237761a6491554;
  } else if(player::isinlaststand(self)) {
    var_bc848277cbadf6f9 = "super_fx_on_downed_player";
  } else {
    var_bc848277cbadf6f9 = "super_fx_on";
  }

  self setscriptablepartstate("healing_aura_fx", var_bc848277cbadf6f9, 0);
  wait duration;
  self setscriptablepartstate("healing_aura_fx", "super_fx_off", 0);
}

function function_725b1e9364877965(sparams) {
  self.beingremoterevived = undefined;
}

function revive_player(reviver, var_1e80c3e97aac08b4) {
  self notify(#"hash_46412c9efb98d38e");
  self endon(#"hash_46412c9efb98d38e");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  n_timeout = 8;

  while(player::isinlaststand(self) && !self.var_cc09887c7db65ab5) {
    if(n_timeout <= 0) {
      break;
    }

    waitframe();
    n_timeout -= level.framedurationseconds;
  }

  self notify(#"last_stand_exit");

  if(hasomnvar("ui_scoreboard_enabled")) {
    self setclientomnvar("ui_scoreboard_enabled", 0);
    waitframe();
    self setclientomnvar("ui_scoreboard_enabled", 1);
  }

  laststand::function_75e6bc3d39e1f2bb(reviver, "last_stand_revived_healing_aura");
}

function function_8673df44708f54ac(var_6ddcbfd5a5aa356f) {
  self notify(#"heal_player_from_revive");
  self endon(#"heal_player_from_revive");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self waittill(#"last_stand_exit");
  function_77f92f35dc9ec531();

  if(var_6ddcbfd5a5aa356f) {}
}

function function_cbf76909143add96() {
  bundle = field_upgrades::function_85291aac92653c7f();
  affected_radius = bundle.var_f95209b619ed3460;
  players = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(self.team != player.team) {
      continue;
    }

    if(player utility::ent_flag("disable_player_heal_items")) {
      continue;
    }

    var_f701773818298fb4 = 1;

    if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
      var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
    }

    if(!var_f701773818298fb4) {
      continue;
    }

    if(isDefined(affected_radius) && distancesquared(player.origin, self.origin) > squared(affected_radius)) {
      continue;
    }

    players[players.size] = player;
  }

  return players;
}

function function_77f92f35dc9ec531() {
  self.health = self.maxhealth;
  damage_effects::onexitdeathsdoor(1);
}

function function_df686f983bf16c2b(owner, player) {
  level endon(#"game_ended");
  level endon(#"hash_5872f13e4be1c312");

  if(!isPlayer(player) || !isPlayer(owner)) {
    return;
  }

  level.var_e6e55ccba9ef0e84++;

  if(level.var_e6e55ccba9ef0e84 > 4) {
    return;
  }

  duration = level.zombie_augments[#"healingaura_pillar_of_light"].var_aa9010e3054d6327 ?? 10;
  ticktime = level.zombie_augments[#"healingaura_pillar_of_light"].var_1ddb6bd26d1a550b ?? 1;
  var_575fa5fcfb8b6b1c = level.zombie_augments[#"healingaura_pillar_of_light"].var_b575f1d4268f1e97 ?? 50;
  range = level.zombie_augments[#"healingaura_pillar_of_light"].var_c3ad4ea16f1994a8 ?? 8;
  pillar = spawn("script_model", player.origin);
  pillar setModel("tag_origin");
  pillar.fx = playFXOnTag(utility::getfx("field_upgrade_healing_aura_pillar"), pillar, "tag_origin");
  duration *= 1000;
  starttime = gettime();
  lasttime = gettime();
  owner notify(#"hash_63cb19726e08f6fc");

  if(!owner val::get("toggle_remote_revive")) {
    owner val::set("healing_aura_pillar_revive", "toggle_remote_revive", 1);
  }

  while(lasttime - starttime < duration) {
    nearbyplayers = getplayersinradius(pillar.origin, range, undefined, undefined, undefined, owner.team);

    foreach(var_43d5ece0fc1109b1 in nearbyplayers) {
      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](owner, var_43d5ece0fc1109b1);
      }

      if(var_f701773818298fb4 && var_43d5ece0fc1109b1.inlaststand) {
        var_43d5ece0fc1109b1 thread function_8673df44708f54ac();
        var_43d5ece0fc1109b1 thread revive_player(owner, 1);
      }
    }

    foreach(var_659e8e83eeaeb675 in level.players) {
      if(!var_659e8e83eeaeb675.inlaststand && var_659e8e83eeaeb675.team == owner.team) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](owner, var_659e8e83eeaeb675);
        }

        if(var_f701773818298fb4) {
          var_659e8e83eeaeb675 function_f3ab211c0cd9fd21(owner, var_575fa5fcfb8b6b1c, ticktime);
        }
      }
    }

    lasttime = gettime();
    wait ticktime;
  }

  owner thread function_d5e47ee83e71c421();
  level.var_e6e55ccba9ef0e84--;
  level.var_e6e55ccba9ef0e84 = int(clamp(level.var_e6e55ccba9ef0e84, 0, 4));
  killfxontag(level._effect["field_upgrade_healing_aura_pillar"], pillar, "tag_origin");

  if(level.var_e6e55ccba9ef0e84 == 0) {
    owner callback::callback(#"hash_8c65892ba685a482", {});
  }
}

function function_d5e47ee83e71c421() {
  self notify(#"hash_f9529382557352db");
  self endon(#"hash_f9529382557352db");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_63cb19726e08f6fc");
  var_e71d4811bfa1d660 = 1;

  while(var_e71d4811bfa1d660) {
    var_e71d4811bfa1d660 = 0;

    foreach(player in level.players) {
      if(player.beingremoterevived) {
        var_e71d4811bfa1d660 = 1;
        break;
      }
    }

    waitframe();
  }

  val::reset("healing_aura_pillar_revive", "toggle_remote_revive");
}

function function_f3ab211c0cd9fd21(healer, var_575fa5fcfb8b6b1c, var_84170890314d90d4) {
  if(isPlayer(self) && isalive(self)) {
    function_107233ea77c5384a(var_84170890314d90d4);

    if(isPlayer(self) && isalive(self)) {
      var_29f18b0ab91f918e = self.health + var_575fa5fcfb8b6b1c;
      self.health = int(clamp(var_29f18b0ab91f918e, self.health, self.maxhealth));
      sparams = spawnStruct();
      sparams.healer = healer;
      sparams.var_e34c1d13a96a74ef = 1;
      callback::callback("on_healingaura_healed", sparams);
    }
  }
}

function function_37166055579c5e17() {
  level endon(#"game_ended");
  players = function_cbf76909143add96();

  foreach(player in players) {
    if(!isalive(player)) {
      continue;
    }

    var_1342f94d76d06801 = utility::groundpos(player.origin);
    var_cd79df12e48136a2 = spawn("script_model", var_1342f94d76d06801);
    var_cd79df12e48136a2 setModel("tag_origin");
    var_cd79df12e48136a2 linkTo(player);
    var_2568565ee3f4564f = spawn("script_model", var_1342f94d76d06801);
    var_2568565ee3f4564f setModel("tag_origin");
    var_2568565ee3f4564f linkTo(var_cd79df12e48136a2);
    var_cd79df12e48136a2.var_2568565ee3f4564f = var_2568565ee3f4564f;
    var_cd79df12e48136a2 thread function_5266fe4c4795bae3(self);
  }
}

function function_7f442d2911583adb(var_a6deffd8b974de91) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  waitframe();
  playFXOnTag(utility::getfx(var_a6deffd8b974de91), self, "tag_origin");
}

function function_5266fe4c4795bae3(user_player) {
  self endon(#"death");
  time = 0;
  settings = user_player field_upgrades::function_85291aac92653c7f();
  duration = settings.var_2c196ab256fa1634;
  tick = settings.var_6c1439592839d9b5;
  beam_radius = settings.beam_radius;

  while(time <= duration) {
    players = user_player function_cbf76909143add96();

    foreach(player in players) {
      if(!isalive(player)) {
        continue;
      }

      if(distance2dsquared(self.origin, player.origin) <= squared(beam_radius)) {
        player function_d96690fecfaefec8(user_player);
      }
    }

    time += tick;
    wait tick;
  }

  wait tick;
  self delete();
}

function function_2380be09d78ea998() {
  level endon(#"game_ended");
  players = function_cbf76909143add96();

  foreach(player in players) {
    if(!isalive(player)) {
      continue;
    }

    player thread function_a7c8a63b7d7389c3(self);
  }
}

function function_a7c8a63b7d7389c3(user_player) {
  id = self getentitynumber();
  self notify("do_player_regen" + id);
  self endon("do_player_regen" + id);
  self endon(#"death_or_disconnect");
  time = 0;
  settings = user_player field_upgrades::function_85291aac92653c7f();
  duration = settings.var_fde81f7a4cd36329;
  tick = settings.var_b31a2270454894c;
  var_824bb7c48629baae = settings.var_45e991ba88539595;

  while(time <= duration) {
    if(!self.inlaststand) {
      if(isnumber(self.health) && isnumber(self.maxhealth)) {
        self.health = int(min(self.health + var_824bb7c48629baae, self.maxhealth));
      }
    }

    time += tick;
    wait tick;
  }

  waitframe();
}

function private on_killed_medal(params) {
  player = params.attacker;

  if(player.var_c3a548af33ffe2ef || isDefined(player.rapidkill_data["healing_aura"]) && player.rapidkill_data["healing_aura"].rapidkill_count > 0) {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      player utility::callsharedfunc(#"medal", #"track_rapid_kill", "healing_aura");
    }

    if(isDefined(player.rapidkill_data["healing_aura"]) && player.rapidkill_data["healing_aura"].rapidkill_count == 5) {
      player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_combatmedic");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        player utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_combatmedic");
      }
    }
  }

  if(player.var_f63c536af17c9d97 && player.var_f63c536af17c9d97 + 5000 > gettime()) {
    params = {
      #stats: "kills_while_active", #ref: "super_healing_aura", #field_upgrade: "healing_aura", #victim: params.victim, #player: player
    };
    player callback::callback("on_field_upgrade_kill_track", params);
  }
}

function private function_7ebc4a7f65247e40() {
  self endon(#"death_or_disconnect");
  wait 2;
  self.var_c3a548af33ffe2ef = undefined;
}

function private function_6bfb6c5bb03e18cf() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    player utility::function_7c10ea82c1e305b8("healing_aura_fx", "super_fx_off");
  }
}