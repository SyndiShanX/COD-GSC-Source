/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_floating_rocks.gsc
*****************************************************************************/

#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d250c1a364843aa;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using script_61b40095fd0502f0;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using script_71028291285363d;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\sentientpoolmanager;

#namespace namespace_ec1c163bfa0ead27;

function private autoexec __init__system__() {
  system::register(#"floating_rocks", undefined, undefined, &post_main);
}

function private post_main() {
  level thread init();
}

function private init() {
  utility::flag_wait("scriptables_ready");
  level.floating_rocks = {};
  level.floating_rocks.groups = [];
  level.floating_rocks.var_4b2a51f353fa52d4 = [];
  level.floating_rocks.var_42172d6bff47782b = [];
  level.floating_rocks.var_2e3da9d8f4a7838 = [];
  rocks = getentitylessscriptablearray("floating_rocks", #targetname);

  foreach(rock in rocks) {
    function_2b8283a697ecbf6d(rock, rock.script_noteworthy);

    if(rock.target) {
      group = rock.script_noteworthy;

      for(;;) {
        rock = getentitylessscriptablearray(rock.target, #targetname)[0];
        function_2b8283a697ecbf6d(rock, group);

        if(!isDefined(rock.target)) {
          break;
        }
      }
    }
  }

  debug_init();
}

function private function_2b8283a697ecbf6d(rock, group) {
  assert(rock getscriptablehaspart(#"model"), "<dev string:x24>");
  assert(rock getscriptablehaspart(#"effects"), "<dev string:x37>");
  assert(!isent(rock) && rock isscriptableinstance(), "<dev string:x4c>");
  rock.nodes = getnodearray(rock.script_noteworthy, #script_noteworthy);

  foreach(node in rock.nodes) {
    if(node.type == "Begin") {
      function_30dc1efdafe7681e(node, 0);
    }
  }

  if(!isDefined(level.floating_rocks.groups[group])) {
    level.floating_rocks.groups[group] = [];
  }

  level.floating_rocks.groups[group][level.floating_rocks.groups[group].size] = rock;
  level.floating_rocks.var_4b2a51f353fa52d4[level.floating_rocks.var_4b2a51f353fa52d4.size] = rock;

  if(rock.type != % "sat_zm_rock_watson_04") {
    level.floating_rocks.var_42172d6bff47782b[level.floating_rocks.var_42172d6bff47782b.size] = rock;
  }
}

function get_group(group_name) {
  assert(isDefined(level.floating_rocks.groups[group_name]) && level.floating_rocks.groups[group_name].size > 0, "<dev string:x71>" + group_name);
  return level.floating_rocks.groups[group_name];
}

function function_8d9ff094864287f7(group_name, var_52148de64a0e4c6b = 0, var_fe92bdcbfcdbb61 = 0, var_e53dae43122412f8) {
  if(isarray(group_name)) {
    var_b7400e172a026646 = group_name;

    foreach(group_name in var_b7400e172a026646) {
      foreach(rock in get_group(group_name)) {
        function_6eb6c0ca3fe980b5(rock, var_52148de64a0e4c6b, var_fe92bdcbfcdbb61, var_e53dae43122412f8);
      }

      activateworldevent("we_" + group_name + "_show");
    }
  } else {
    foreach(rock in get_group(group_name)) {
      function_6eb6c0ca3fe980b5(rock, var_52148de64a0e4c6b, var_fe92bdcbfcdbb61, var_e53dae43122412f8);
    }

    activateworldevent("we_" + group_name + "_show");
  }

  level notify(group_name);
}

function function_8662a461d819538a(group_name, var_52148de64a0e4c6b = 0, var_1e890f15569f1b48 = 0, var_e53dae43122412f8) {
  if(isarray(group_name)) {
    var_b7400e172a026646 = group_name;

    foreach(group_name in var_b7400e172a026646) {
      foreach(rock in get_group(group_name)) {
        function_aa3cae56455afb5a(rock, var_52148de64a0e4c6b, var_1e890f15569f1b48, var_e53dae43122412f8);
      }

      deactivateworldevent("we_" + group_name + "_show");
    }

    return;
  }

  foreach(rock in get_group(group_name)) {
    function_aa3cae56455afb5a(rock, var_52148de64a0e4c6b, var_1e890f15569f1b48, var_e53dae43122412f8);
  }

  deactivateworldevent("we_" + group_name + "_show");
}

function function_6eb6c0ca3fe980b5(rock, var_52148de64a0e4c6b = 0, var_fe92bdcbfcdbb61 = 0, var_e53dae43122412f8) {
  if(var_e53dae43122412f8) {
    assert(var_e53dae43122412f8.size == 2);
    assert(var_e53dae43122412f8[0] < var_e53dae43122412f8[1]);

    if(isDefined(rock.script_parameters)) {
      f_delay = script::stringtofloat(rock.script_parameters);
      wait f_delay;
    } else {
      wait randomfloatrange(var_e53dae43122412f8[0], var_e53dae43122412f8[1]);
    }
  }

  rock utility::function_7c10ea82c1e305b8(#"model", #"visible");
  function_e66219e6ec4938ad(rock);

  if(var_52148de64a0e4c6b) {
    rock utility::function_7c10ea82c1e305b8(#"effects", #"spawn_in");
  }

  if(var_fe92bdcbfcdbb61) {
    foreach(node in rock.nodes) {
      function_30dc1efdafe7681e(node, 1);
    }
  }
}

function function_aa3cae56455afb5a(rock, var_52148de64a0e4c6b = 0, var_1e890f15569f1b48 = 0, var_e53dae43122412f8) {
  if(var_e53dae43122412f8) {
    assert(var_e53dae43122412f8.size == 2);
    assert(var_e53dae43122412f8[0] < var_e53dae43122412f8[1]);
    wait randomfloatrange(var_e53dae43122412f8[0], var_e53dae43122412f8[1]);
  }

  profilestart();
  var_f089e9fea8462fc5 = function_b6d5afaddcac8de2();
  var_4dd22dd80689b7a8 = function_4c7a429eb024b0d0(rock, var_f089e9fea8462fc5);
  function_d7f112c494a55aee(var_4dd22dd80689b7a8);
  var_b02eb145e4e4cf63 = function_905b0ef6c0784627(rock);
  function_15dc626270558a9d(var_b02eb145e4e4cf63);
  profilestop();
  rock utility::function_7c10ea82c1e305b8(#"model", #"default");

  if(var_52148de64a0e4c6b) {
    rock utility::function_7c10ea82c1e305b8(#"effects", #"spawn_out");
  }

  if(var_1e890f15569f1b48) {
    foreach(node in rock.nodes) {
      function_30dc1efdafe7681e(node, 0);
    }
  }
}

function function_e66219e6ec4938ad(rock) {
  assert(rock.model, "<dev string:x88>");

  if(isDefined(level.floating_rocks.var_2e3da9d8f4a7838[rock.model])) {
    return;
  }

  level.floating_rocks.var_2e3da9d8f4a7838[rock.model] = {
    #midpoint: function_caaf4dc13b656242(rock.model), #halfsize: function_decb653c5689e4ca(rock.model)
  };
}

function function_12e40f27d7414fb(rock) {
  return level.floating_rocks.var_2e3da9d8f4a7838[rock.model];
}

function private function_4c7a429eb024b0d0(rock, var_f089e9fea8462fc5) {
  data = function_12e40f27d7414fb(rock);

  if(!isDefined(data)) {
    return [];
  }

  if(rock.type == % "sat_zm_rock_watson_05") {
    origin = rock.origin + anglesToForward(rock.angles) * data.halfsize + (0, 0, data.halfsize[2] * 2);
    triggers = getnoentvolumearray("ww_kill_trigger", #targetname);
    trigger = function_47c86977a18df38b(triggers, origin);
    var_3cfb8aa3ec13e7eb = [];

    foreach(sentient in var_f089e9fea8462fc5) {
      if(!sentient istouching(trigger)) {
        continue;
      }

      var_3cfb8aa3ec13e7eb[var_3cfb8aa3ec13e7eb.size] = sentient;
    }

    radius = data.halfsize[1] * 1.1;
    utility::draw_circle(origin, radius, (0, 1, 0), 1, 0, int(5 / level.framedurationseconds));

    return var_3cfb8aa3ec13e7eb;
  }

  origin = rock.origin + (0, 0, data.halfsize[2] * 2);
  radius = data.halfsize[1] * 1.1;
  var_f089e9fea8462fc5 = function_6a293b884c444a20(var_f089e9fea8462fc5, origin, radius);

  utility::draw_circle(origin, radius, (0, 1, 0), 1, 0, int(5 / level.framedurationseconds));

  return var_f089e9fea8462fc5;
}

function private function_d7f112c494a55aee(var_f089e9fea8462fc5) {
  profilestart();

  foreach(sentient in var_f089e9fea8462fc5) {
    if(sentient.equipmentref == "equip_mini_sentry") {
      sentient thread mini_sentry::function_ec8447ff35a8ead4();
      continue;
    }

    if(sentient.streakname == "dawg") {
      sentient.owner notify(#"killstreak_cancel");
      sentient thread dawg::function_f98e1e6151761c09();
      continue;
    }

    if(sentient.streakname == "remote_turret") {
      sentient.owner notify(#"killstreak_cancel");
      sentient notify(#"kill_turret", 1, 1, 0, 1);
      continue;
    }

    if(sentient.streakname == "rcxd") {
      sentient.owner notify(#"killstreak_cancel");
      sentient thread rcxd_shared::rcxd_explode();
      continue;
    }

    if(sentient.equipmentref == "equip_smart_seeker") {
      sentient thread smart_seeker::function_16e1c3f278107106();
      continue;
    }

    if(sentient.equipmentref == "equip_combataxe") {
      sentient[[sentient.var_57f1223343e5e9dd]]();
      continue;
    }

    if(sentient.equipmentref == "equip_molotov") {
      sentient molotov::function_884f345c3db7df55(1);
      continue;
    }

    if(sentient.equipmentref == "equip_shockstick") {
      sentient shock_stick::function_5ea9a3b277397a1b();
      continue;
    }

    if(level.var_80ec21e17cb08bce && arraycontains(level.var_80ec21e17cb08bce, sentient)) {
      sentient thread utility::callsharedfunc(#"hash_9c7175ca99712a52", #"hash_5be81aa03d585570", 1);
      continue;
    }

    if(level.var_514a41bbe88f801d && arraycontains(level.var_514a41bbe88f801d, sentient)) {
      sentient thread utility::callsharedfunc(#"hash_164d868b715756f5", #"hash_74e2166164e298df");
      continue;
    }

    if(sentient.health > 0) {
      sentient notify(#"damage", sentient.health, level.players[0], (0, 0, 0), sentient.origin, "MOD_EXPLOSIVE_BULLET");
      continue;
    }

    sentient delete();
    assert(!sentient, "<dev string:xa8>" + sentient.code_classname + "<dev string:xb9>" + (sentient.equipmentref ?? sentient.streakname ?? "<dev string:xbb>"));
  }

  profilestop();
}

function private function_905b0ef6c0784627(rock) {
  data = function_12e40f27d7414fb(rock);

  if(!isDefined(data)) {
    return [];
  }

  if(rock.type == % "sat_zm_rock_watson_05") {
    origin = rock.origin + anglesToForward(rock.angles) * data.halfsize + (0, 0, data.halfsize[2] * 2);
    radius = data.halfsize[1] * 4;
    triggers = getnoentvolumearray("ww_kill_trigger", #targetname);
    trigger = function_47c86977a18df38b(triggers, origin);
    scriptables = getentitylessscriptablearray(undefined, undefined, origin, radius);
    var_b02eb145e4e4cf63 = [];

    foreach(scriptable in scriptables) {
      if(!common_item::function_53e85a5b17c16888(scriptable.type)) {
        continue;
      }

      if(!ispointinvolume(scriptable.origin, trigger)) {
        continue;
      }

      var_b02eb145e4e4cf63[var_b02eb145e4e4cf63.size] = scriptable;
    }

    utility::draw_circle(origin, radius, (1, 0, 0), 1, 0, int(5 / level.framedurationseconds));

    return var_b02eb145e4e4cf63;
  }

  origin = rock.origin + (0, 0, data.halfsize[2] * 2);
  radius = data.halfsize[1] * 1.1;
  scriptables = getentitylessscriptablearray(undefined, undefined, origin, radius);
  var_b02eb145e4e4cf63 = [];

  foreach(scriptable in scriptables) {
    if(!common_item::function_53e85a5b17c16888(scriptable.type)) {
      continue;
    }

    var_b02eb145e4e4cf63[var_b02eb145e4e4cf63.size] = scriptable;
  }

  utility::draw_circle(origin, radius, (1, 0, 0), 1, 0, int(5 / level.framedurationseconds));

  return var_b02eb145e4e4cf63;
}

function private function_15dc626270558a9d(loot) {
  profilestart();

  foreach(item in loot) {
    common_item::function_869d7676e359a627(item);
  }

  profilestop();
}

function function_b8628007359aae67(override) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self isnoclip() || self isufo()) {
    return;
  }

  self setscriptablepartstate("oob_teleport_sfx", "out", 0);

  if(!override) {
    z_offset = (0, 0, 128);
    var_5f7d7606b72ac83f = function_47c86977a18df38b(level.floating_rocks.var_42172d6bff47782b, self.origin - z_offset);
    closest_tacpoint = function_a4a0660084b84def(var_5f7d7606b72ac83f.origin, 1);
    position = closest_tacpoint.origin;
    angles = self getplayerangles();
  } else {
    position = override.origin;
    angles = override.angles;
  }

  self.var_7274aa95f3d0a24e = 1;
  zm_utility::teleport_player(position, angles, "teleport_out_of_map", 0, 0.5);
  self.var_7274aa95f3d0a24e = 0;
  thread namespace_8a6b6b859e6fcad::function_a7464203b6956dd7();
  level thread zm_quest::function_835556fe63cd2edd(self.origin, 256);
  damage = self.health / 2;
  damage = clamp(damage, 1, self.maxhealth);

  if(damage > 1) {
    self dodamage(damage, self.origin, self, self, "MOD_TRIGGER_HURT");
  }
}

function function_b6d5afaddcac8de2() {
  var_f089e9fea8462fc5 = sentientpoolmanager::function_ad3d873516899a0e();
  var_f089e9fea8462fc5 = arraycombineunique(var_f089e9fea8462fc5, level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e(), level.activekillstreaks, level.vehicle.all, level.cratedata.crates, level.var_80ec21e17cb08bce, level.var_514a41bbe88f801d);
  var_f089e9fea8462fc5 = function_5713d46873b29625(var_f089e9fea8462fc5);
  return var_f089e9fea8462fc5;
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  function_5be608cf275b855();
}

function private function_5be608cf275b855() {
  foreach(key, arr in level.floating_rocks.groups) {
    devgui::function_9082edeb5db93280("<dev string:xc2>");
    devgui::function_cd4e263c1f3018ae(key, "<dev string:xf3>" + key, &function_8a6105431e8c3408);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x10a>");
    devgui::function_cd4e263c1f3018ae(key, "<dev string:x13b>" + key, &function_35493267b4c9ae61);
    devgui::function_77df7fe7dd273e10();
  }

  devgui::function_9082edeb5db93280("<dev string:x152>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x178>", "<dev string:x184>", &function_2c83598d5e28d571);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19b>", "<dev string:x1ab>", &function_da73e52f148a673b);
  devgui::function_77df7fe7dd273e10();
}

function private function_8a6105431e8c3408(args) {
  level thread function_8d9ff094864287f7(args[0], 1, 1, [0.65, 0.75]);
}

function private function_35493267b4c9ae61(args) {
  level thread function_8662a461d819538a(args[0], 1, 1);
}

function private function_2c83598d5e28d571() {
  foreach(rock in level.floating_rocks.var_4b2a51f353fa52d4) {
    if(rock utility::function_9f2c41c1dcc8c94(#"model", #"default")) {
      continue;
    }

    var_b02eb145e4e4cf63 = function_905b0ef6c0784627(rock);
    function_15dc626270558a9d(var_b02eb145e4e4cf63);
  }
}

function private function_da73e52f148a673b() {
  var_f089e9fea8462fc5 = function_b6d5afaddcac8de2();

  foreach(rock in level.floating_rocks.var_4b2a51f353fa52d4) {
    if(rock utility::function_9f2c41c1dcc8c94(#"model", #"default")) {
      continue;
    }

    var_4dd22dd80689b7a8 = function_4c7a429eb024b0d0(rock, var_f089e9fea8462fc5);
    function_d7f112c494a55aee(var_4dd22dd80689b7a8);
  }
}

# /