/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_sa.gsc
*****************************************************************/

#using scripts\mp\zm\systems\zm_fasttravel_core.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rej.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2164ca828a84571c;

function private autoexec __init__system__() {
  system::register(#"safe_area", undefined, undefined, &post_main);
}

function private post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  nodes = [];
  var_25402f20d5661304 = utility::getStructArray("safe_area_node");

  foreach(node in var_25402f20d5661304) {
    subnodes = utility::getStructArray(node.target);
    assert(subnodes.size == 2, "<dev string:x24>");
    main_node = spawnStruct();

    foreach(subnode in subnodes) {
      if(!isDefined(subnode.script_noteworthy) || !(subnode.script_noteworthy == "enter" || subnode.script_noteworthy == "exit")) {
        assertmsg("<dev string:x42>");
        continue;
      }

      interact = spawnscriptable(%"sat_zm_interact_locust", subnode.origin, subnode.angles);
      interact.var_464c79a1c25fb248 = subnode.script_noteworthy;
      interact.script_radius = subnode.script_radius;
      interact.script_label = subnode.script_label;
      interact.script_type = subnode.script_type ? getxhash("in_safe_area_" + subnode.script_type) : #"in_safe_area";
      interact.main_node = main_node;
      interact.main_node.var_81911744c94ea36e = [];
      interact.destination = {
        #target: subnode.target, #origin: interact.origin
      };
      interaction::function_2558ae94964fd952(interact, &function_d3800ee2a9f74819, undefined, undefined, &function_a4f83afa9257e6f5);

      switch (interact.var_464c79a1c25fb248) {
        case #"hash_ad26743aa94a54ed":
          main_node.enter = interact;
          interact.var_8f18f87ddcf9e3d0 = [];
          interact.script_int = subnode.script_int ?? 45;
          break;
        case #"hash_cf84b0041cf92be5":
          main_node.exit = interact;
          break;
      }

      interact thread function_dd912845ca18693f();

      if(isDefined(subnode.script_flag_wait)) {
        interact.script_flag_wait = subnode.script_flag_wait;
        interact thread function_2b3fcb683241d591();
      }

      if(isDefined(subnode.script_flag_set)) {
        interact.script_flag_set = subnode.script_flag_set;
      }

      if(isDefined(subnode.script_string)) {
        interact.script_string = subnode.script_string;
      }

      if(isDefined(subnode.script_parameters)) {
        interact.script_sound = subnode.script_parameters;
      }
    }

    assert(isDefined(main_node.enter) && isDefined(main_node.exit), "<dev string:x77>");
    nodes[nodes.size] = main_node;
  }

  if(nodes.size > 0) {
    function_5c759755bf5a9cfb();
    function_fff8803f7fcc8087();
    level callback::add("on_round_start", &on_round_start);
    level callback::add("zone_changed", &function_50102e6d6b9832c9);
    level callback::add("on_agent_spawned", &function_24bb5c2aa0708efb);
    level callback::add(#"player_spawned", &on_player_spawned);
    level callback::add(#"hash_a533dd0ef17a6d8f", &function_25400073d7c664d8);
    zm_quest::function_3c363613c60958f5("safe_area_disabled");
    level.safe_area = {
      #nodes: nodes
    };
  }
}

function private function_d3800ee2a9f74819(player) {
  if(isDefined(self.var_8f18f87ddcf9e3d0) && arraycontains(self.var_8f18f87ddcf9e3d0, player)) {
    return;
  }

  if(player zm_quest::function_9b18c35fba5c3d31()) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  if(level callback::response(1, #"hash_70cbab924cc4ae29", {
      #type: self.var_464c79a1c25fb248, #interact: self, #player: player
    })) {
    return;
  }

  player thread function_3b5f002c0f1e6207(self);
}

function private function_a4f83afa9257e6f5(interact, player) {
  if(isDefined(interact.var_8f18f87ddcf9e3d0) && arraycontains(interact.var_8f18f87ddcf9e3d0, player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_hud/safe_area_cooldown", #type: "HINT_NOBUTTON"};
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_disabled", #type: "HINT_NOBUTTON"};
  }

  if(interact.var_464c79a1c25fb248 == "enter") {
    if(isDefined(interact.script_string)) {
      switch (interact.script_string) {
        case #"hash_785c3dd957dac4c2":
          return {
            #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_enter_robot_head", #type: "HINT_BUTTON"};
        case #"hash_9a2adde286aaf659":
          return {
            #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_enter_lighthouse", #type: "HINT_BUTTON"};
      }
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_enter", #type: "HINT_BUTTON"};
  }

  if(interact.var_464c79a1c25fb248 == "exit") {
    if(isDefined(interact.script_string)) {
      switch (interact.script_string) {
        case #"hash_a039e87976410ba8":
          return {
            #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_exit_robot_shoulder", #type: "HINT_BUTTON"};
        case #"hash_48d5c3ce1ec05a04":
          return {
            #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_exit_robot_foot", #type: "HINT_BUTTON"};
      }
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_sa_exit", #type: "HINT_BUTTON"};
  }
}

function private function_3b5f002c0f1e6207(interact) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  callback::callback(#"hash_525068440908e3dc", {
    #type: interact.var_464c79a1c25fb248, #interact: interact, #player: self
  });

  if(interact.var_464c79a1c25fb248 == "enter") {
    if(self.var_420915a121e1cc41) {
      return;
    }

    childthread function_be7830fc95692d7e(interact);
    return;
  }

  if(isDefined(self.var_420915a121e1cc41) && !self.var_420915a121e1cc41) {
    return;
  }

  childthread function_13d2bc75a82f1974(interact);
}

function private function_be7830fc95692d7e(interact) {
  function_96eed93cb9eae83f("enter", interact);

  if(!isalive(self)) {
    return;
  }

  childthread function_ed46a236b17a07dd(interact);

  if(level callback::response(1, #"hash_56b1183ac349c9a4", {
      #player: self, #interact: interact
    })) {
    return;
  }

  interact.main_node.var_81911744c94ea36e[interact.main_node.var_81911744c94ea36e.size] = self;
  childthread function_3820e965c4fdaf6f(interact);

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    function_feb153fc05d143de(interact);
  }
}

function private function_13d2bc75a82f1974(interact, var_6779a2f075a575a3 = 0, var_db0acafdcffb1931 = 0, was_timeout = 0) {
  result = function_96eed93cb9eae83f("exit", interact, var_6779a2f075a575a3, var_db0acafdcffb1931, was_timeout);

  if(!isalive(self) || !result) {
    return;
  }

  childthread function_aac21b520ad82c51(0, 0, 1);
}

function private function_96eed93cb9eae83f(type, interact, var_6779a2f075a575a3 = 0, var_db0acafdcffb1931 = 0, was_timeout = 0) {
  self notify(#"hash_f4eea3c51e587cc5");
  self endon(#"hash_f4eea3c51e587cc5");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(interact.script_flag_set) && !utility::flag(interact.script_flag_set)) {
    utility::flag_set(interact.script_flag_set);
  }

  if(type == "enter") {
    val::set("zm_safe_area_unlock", "killstreaks", 0);
    val::set("zm_safe_area_unlock", "supers", 0);
    val::set("zm_safe_area_unlock", "ignore_afk", 1);
    val::set("zm_safe_area_unlock", "round_spawning_ignore_player", 1);
    val::set("zm_safe_area_unlock", "ignore_playable_area_check", 1);
    zm_quest::disable_specific_player_bgb(1);
    self.var_420915a121e1cc41 = 1;
    self setclientomnvar("ui_zm_is_in_vault", 1);
    self setthreatbiasgroup("zm_vault_threat_player");

    if(!var_db0acafdcffb1931) {
      level thread namespace_152f7b00a4d40a84::function_cbb08198e7c84adf(interact.main_node.enter.destination, self, undefined, 0, undefined, 3.5);
      self playsoundevent(getxhashasset(interact.main_node.enter.script_sound));
    }

    callback::callback(#"hash_ced83715576a5279", {
      #type: type, #interact: interact, #player: self
    });
  } else {
    self notify(#"hash_158754c5a64d9261");
    callback::callback(#"hash_b0301b9d692ed6b1", {
      #type: type, #interact: interact, #player: self
    });
    var_fae8954046834557 = {
      #was_timeout: was_timeout, #player: self, #node: interact.main_node
    };
    var_7dc86aab7e9320bf = level callback::response(0, #"hash_3f5e2e699aadded2", var_fae8954046834557);

    if(var_7dc86aab7e9320bf) {
      var_db0acafdcffb1931 = 1;
      var_6779a2f075a575a3 = 1;
    }

    if(!var_db0acafdcffb1931) {
      level thread namespace_152f7b00a4d40a84::function_cbb08198e7c84adf(interact.main_node.exit.destination, self, undefined, 0, undefined, 3.5);
      self playsoundevent(getxhashasset(interact.main_node.exit.script_sound));
    }
  }

  if(!var_6779a2f075a575a3) {
    self waittill(#"fasttravel_finished");
  }

  if(type == "exit" && isDefined(self)) {
    var_a101d48e26ccfddb = function_15e1d39bcf76b81(self);

    if(var_a101d48e26ccfddb) {
      thread function_d96af6edac5ca79c(var_a101d48e26ccfddb);
    }

    callback::callback(#"hash_e7672bcc96148159", {
      #type: type, #interact: interact, #player: self
    });
    self notify(#"hash_b4a67d49d98f7e29");
    val::reset_all("zm_safe_area_unlock");
    zm_quest::disable_specific_player_bgb(0);
    self.var_420915a121e1cc41 = 0;
    self setclientomnvar("ui_zm_is_in_vault", 0);
    self setthreatbiasgroup("player_team");

    if(var_7dc86aab7e9320bf && var_fae8954046834557.type == "ejection") {
      destination = namespace_e34b8c1692e43f7d::function_b938ebbbff3b0b39(level.var_8fe3af26d8a02f6e.var_3a542af1ed1de2be, 1);
      var_d3823b80b1397854 = {
        #angles: self.angles, #origin: self.origin, #destination: destination
      };
      params = {
        #var_3d43a63b0ace2da6: 1, #var_a8f377bd77c5267e: 1, #player: self, #var_d3823b80b1397854: var_d3823b80b1397854
      };
      level thread namespace_e34b8c1692e43f7d::function_282a6b6d6476db81(params);
      return 0;
    }

    return 1;
  }
}

function private function_15e1d39bcf76b81(player, var_5527cdc0b445c976 = 0) {
  var_a101d48e26ccfddb = undefined;

  foreach(node in level.safe_area.nodes) {
    if(arraycontains(node.var_81911744c94ea36e, player)) {
      var_a101d48e26ccfddb = node.exit;
      break;
    }
  }

  if(var_a101d48e26ccfddb) {
    player thread function_f47706ff86e7d6cd(var_a101d48e26ccfddb, var_5527cdc0b445c976);
  }

  return var_a101d48e26ccfddb;
}

function private function_d96af6edac5ca79c(interact) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_c14f946ebf4aaea3");

  if(interact.main_node.enter.var_8f18f87ddcf9e3d0.size == 0 || !arraycontains(interact.main_node.enter.var_8f18f87ddcf9e3d0, self)) {
    interact.main_node.enter.var_8f18f87ddcf9e3d0[interact.main_node.enter.var_8f18f87ddcf9e3d0.size] = self;
  }

  level waittill(#"hash_ecec8218b8ffedc1");
  interact.main_node.enter.var_8f18f87ddcf9e3d0 = arrayremove(interact.main_node.enter.var_8f18f87ddcf9e3d0, self);
}

function private function_3820e965c4fdaf6f(interact) {
  self notify(#"hash_d5e9aa2035d14c02");
  self endon(#"hash_d5e9aa2035d14c02");
  self endon(#"hash_c14f946ebf4aaea3");
  self endon(#"hash_b4a67d49d98f7e29");
  self endon(#"hash_158754c5a64d9261");
  childthread function_48e0f22e44a793d3(interact);
  childthread function_64a58cd635805010(1, "safe_area_last_ten_secs");
  childthread function_af90a685c8c1540e(interact);
  wait interact.script_int - 10;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    function_feb153fc05d143de(interact, 10000);
  }

  self notify(#"safe_area_last_ten_secs");
  childthread function_64a58cd635805010(0, "safe_area_cut_countdown");
  wait 10;
  self notify(#"safe_area_cut_countdown");
  thread function_13d2bc75a82f1974(interact, 0, 0, 1);
}

function private function_48e0f22e44a793d3(interact) {
  self notify(#"hash_13a72adadd3e453c");
  self endon(#"hash_13a72adadd3e453c");
  self endon(#"hash_b4a67d49d98f7e29");
  self endon(#"hash_158754c5a64d9261");
  self waittill(#"hash_544a6aa7b92eaeb5", var_6779a2f075a575a3, var_db0acafdcffb1931, was_timeout);
  thread function_13d2bc75a82f1974(interact, var_6779a2f075a575a3, var_db0acafdcffb1931, was_timeout);
}

function private function_af90a685c8c1540e(interact) {
  self notify(#"hash_70f1418f2b6f1e4e");
  self endon(#"hash_70f1418f2b6f1e4e");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"death");
  thread function_13d2bc75a82f1974(interact, 1, 1);
}

function private function_ed46a236b17a07dd(interact) {
  self notify(#"hash_921e767e7eab8488");
  self endon(#"hash_921e767e7eab8488");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b4a67d49d98f7e29");
  self endon(#"hash_158754c5a64d9261");

  while(self.var_420915a121e1cc41) {
    self waittill(#"zone_changed", zone_name);
    assert(zone_manager::function_427ae6b3bc10b5ac(self.origin, zone_name), "<dev string:xae>" + self.origin + "<dev string:xc0>" + zone_name);
    zone = zone_manager::function_14488b22d0abde53(zone_name);

    if(self.var_420915a121e1cc41 && interact.main_node.exit.zone.zone_name != zone_name || !zone.is_enabled || !zone_manager::function_65305a611c6226d9(self.origin)) {
      thread function_13d2bc75a82f1974(interact, 1, 1);
    }
  }
}

function private on_round_start(var_8582cc5f29b6732c) {
  level notify(#"hash_ecec8218b8ffedc1");
}

function private function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct) && isDefined(params.zone_struct.zone_name)) {
    self notify(#"zone_changed", params.zone_struct.zone_name);
  }
}

function private function_24bb5c2aa0708efb(params) {
  self setthreatbiasgroup("zm_vault_threat");
}

function private on_player_spawned(params) {
  self setthreatbiasgroup("player_team");
}

function private function_5c759755bf5a9cfb() {
  if(!threatbiasgroupexists("zm_vault_threat_player")) {
    createthreatbiasgroup("zm_vault_threat_player");
  }

  if(!threatbiasgroupexists("zm_vault_threat")) {
    createthreatbiasgroup("zm_vault_threat");
  }

  if(!threatbiasgroupexists("player_team")) {
    createthreatbiasgroup("player_team");
  }

  if(!threatbiasgroupexists("zm_vault_threat_inside_zombie")) {
    createthreatbiasgroup("zm_vault_threat_inside_zombie");
  }

  setignoremegroup("zm_vault_threat_player", "zm_vault_threat");
}

function private function_fff8803f7fcc8087() {
  utility::add_fx(#"hash_8379ab465048305d", "vfx_t10_levels_zm_quartz_clearing_blast");
}

function private function_dd912845ca18693f() {
  utility::flag_wait("zone_setup_finished");
  self.zone = zone_manager::function_90e5c3e2272b0130(self.origin);
}

function private function_2b3fcb683241d591() {
  utility::flag_wait(self.script_flag_wait);
  self setscriptablepartstate("interact", "enabled_" + self.script_radius);

  if(self.var_464c79a1c25fb248 == "enter" && self.script_label == "objective") {
    self setscriptablepartstate("objective", self.main_node.enter.script_string);
  }
}

function private function_aac21b520ad82c51(var_8473f30fa3f8a348 = 1, var_79aebce64a2c1ae4 = 1, var_8c9e277ebb899529 = 0) {
  self playsoundevent(%"sndevent_vault_clear_blast");
  playFXOnTag(utility::getfx(#"hash_8379ab465048305d"), self, "tag_origin");
  zm_quest::function_835556fe63cd2edd(self.origin, 256, 0, 1, var_8473f30fa3f8a348, var_79aebce64a2c1ae4, var_8c9e277ebb899529, 0);
}

function private function_64a58cd635805010(var_6f1a82b73d7d6094, var_c8b29b5ba5c03e99) {
  if(isDefined(var_c8b29b5ba5c03e99)) {
    self endon(var_c8b29b5ba5c03e99);
  }

  while(self.var_420915a121e1cc41) {
    if(var_6f1a82b73d7d6094) {
      self playsoundtoplayer(#"hash_9a83ce5da0e5e56d", self);
    } else {
      self playsoundtoplayer(#"hash_fc4cc1352a8de4af", self);
    }

    wait 1;
  }
}

function private function_25400073d7c664d8(params) {
  function_15e1d39bcf76b81(params.player, 1);
}

function function_93f25e062d584684(ref) {
  foreach(node in level.safe_area.nodes) {
    if(node.enter.script_string == ref) {
      node.enter setscriptablepartstate(#"interact", #"default");
      node.exit setscriptablepartstate(#"interact", #"default");
      node.enter.disabled = 1;
      node.exit.disabled = 1;
    }
  }
}

function private function_feb153fc05d143de(interact, time) {
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"safe_area", interact.script_type);
  zm_quest::function_fb3af5600f6a9441(2, 0, #"safe_area", interact.script_type);

  if(!isDefined(time)) {
    time = interact.script_int * 1000;
  }

  zm_quest::function_612a9ad0db22c29c(time, 0, #"safe_area", interact.script_type);
}

function private function_f47706ff86e7d6cd(interact, var_5527cdc0b445c976 = 0) {
  if(!var_5527cdc0b445c976) {
    interact.main_node.var_81911744c94ea36e = arrayremove(interact.main_node.var_81911744c94ea36e, self);
  }

  zm_quest::function_194bde735238c397(0, 0, #"safe_area", interact.script_type);
  zm_quest::function_fb3af5600f6a9441(0, 0, #"safe_area", interact.script_type);
  waitframe();
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"safe_area", interact.script_type);
}