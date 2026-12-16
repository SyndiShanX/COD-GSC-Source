/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1dcff6bbe8de311c.gsc
**********************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\playerhealth;

#namespace namespace_c23a90831c0cb043;

function private autoexec __init__system__() {
  system::register(#"hash_d08ad7e45d69eac6", undefined, undefined, &init);
}

function init() {
  level utility::flag_wait("scriptables_ready");
  level.var_506022c3af2830ca = getnoentvolumearray("teleport_back_noent_trigger", #targetname);
  level.var_506022c3af2830ca = arraycombine(level.var_506022c3af2830ca, getEntArray("teleport_back_ent_trigger", #script_noteworthy));
  teleport_back_pos = utility::getStruct("teleport_back_pos", "targetname");
  level.var_1552925d1fc3e4aa = utility::getStructArray(teleport_back_pos.target, "targetname");

  if(!isDefined(level.var_506022c3af2830ca) || level.var_506022c3af2830ca.size == 0) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  if(!isDefined(level.var_1552925d1fc3e4aa) || level.var_1552925d1fc3e4aa.size == 0) {
    iprintlnbold("<dev string:x64>");

    return;
  }

  function_9cebbcdad9237b7d();

  foreach(volume in level.var_506022c3af2830ca) {
    level thread function_e4e90dd693e8683d(volume);
  }

  level thread function_e61ca31aa569466d();
  level._effect["teleport_splash_3p"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");

  level thread init_devgui();
}

function init_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x9b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb8>", "<dev string:xd5>", &function_3fad50817ef7102f, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_3fad50817ef7102f() {
  while(true) {
    foreach(var_c6da28efcaeed9fa in level.var_506022c3af2830ca) {
      print3d(var_c6da28efcaeed9fa.origin, "<dev string:xfa>" + var_c6da28efcaeed9fa.origin);
    }

    foreach(var_7fa4e8b5622386c8 in level.var_1552925d1fc3e4aa) {
      print3d(var_7fa4e8b5622386c8.origin, "<dev string:x113>" + var_7fa4e8b5622386c8.origin);
    }

    waitframe();
  }
}

function function_e61ca31aa569466d() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(isalive(player) && ispointonnavmesh(player.origin, player)) {
        var_578b346747ea54e7 = sortbydistance(level.var_1552925d1fc3e4aa, player.origin);

        foreach(i, var_beacc48761fddfda in var_578b346747ea54e7) {
          if(!isalive(player)) {
            break;
          }

          if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_beacc48761fddfda.origin) || !utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
            player.var_5b28480c7d2cbeff = var_beacc48761fddfda;
            break;
          }

          if(i > 0 && i % 4 == 0) {
            waitframe();
          }
        }
      }
    }

    wait 1;
  }
}

function function_e4e90dd693e8683d(check_volume) {
  level endon(#"game_ended");
  check_volume endon(#"death");

  while(true) {
    check_volume waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle() && isPlayer(ent.owner) && !ent.var_996c0e8784d84c2c) {
      ent thread function_db93bd694bff2be6();
    }

    if(!isPlayer(ent)) {
      continue;
    }

    player = ent;

    if(player isnoclip() || player isufo() || player.var_b591aaffe204ef9b) {
      continue;
    }

    if(utility::issharedfuncdefined(#"bgb", #"hash_e47d9b7a1bc28040") && !player utility::callsharedfunc(#"bgb", #"hash_e47d9b7a1bc28040")) {
      continue;
    }

    if(player.var_996c0e8784d84c2c) {
      continue;
    }

    if(player.sessionstate == "spectator") {
      continue;
    }

    player.var_996c0e8784d84c2c = 1;
    player thread function_db8fc76a5e533125(check_volume);
  }
}

function private function_db93bd694bff2be6() {
  self endon(#"death");
  player = self.owner;
  self.var_996c0e8784d84c2c = 1;
  playFX(level._effect["teleport_splash_3p"], player.var_5b28480c7d2cbeff.origin);
  self vehicle_teleport(player.var_5b28480c7d2cbeff.origin, player.var_5b28480c7d2cbeff.angles, 0);
  wait 0.1;
  self.var_996c0e8784d84c2c = undefined;
}

function function_db8fc76a5e533125(check_volume) {
  self endon(#"disconnect");

  if(self.var_b8f7685b92948edf && isarray(self.var_b8f7685b92948edf) && self.var_b8f7685b92948edf.size > 0) {
    foreach(var_b2908b55947c7307 in self.var_b8f7685b92948edf) {
      if(!isfunction(var_b2908b55947c7307)) {
        continue;
      }

      self[[var_b2908b55947c7307]](check_volume);
    }
  }

  val::set("teleport_hide_hud", "show_hud", 0);
  self setclientomnvar("ui_keep_world_fade_on_pause", 1);

  if(isDefined(self.var_5b28480c7d2cbeff)) {
    function_530dd8c997a5c843();
    var_2ce3dc2482e72cc9 = utility::getStructArray(self.var_5b28480c7d2cbeff.target, "targetname");
    teleport_pos = var_2ce3dc2482e72cc9[self getentitynumber()];

    if(level.var_b341f20a5a35982b) {
      teleport_pos = function_26d517e5816dad68(teleport_pos);
    }

    self setadditionalstreamposuntilcleared(teleport_pos.origin);
    callback::callback(#"hash_1a475dbe27e5bdde", {
      #teleport_pos: teleport_pos, #volume: check_volume
    });
    zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 1, 0.25, 0, 0.25);
    thread function_2730bd27555e61e2(0.25);
    damage_dealt = function_c8b5c790334752c6();
    self clearadditionalstreampos();
    callback::callback(#"hash_6391eced0d5aa525", {
      #damage_dealt: damage_dealt, #teleport_pos: teleport_pos, #volume: check_volume
    });
  } else {
    function_530dd8c997a5c843();
    var_5b28480c7d2cbeff = sortbydistance(level.var_1552925d1fc3e4aa, self.origin)[0];
    var_2ce3dc2482e72cc9 = utility::getStructArray(var_5b28480c7d2cbeff.target, "targetname");
    teleport_pos = var_2ce3dc2482e72cc9[self getentitynumber()];

    if(level.var_b341f20a5a35982b) {
      teleport_pos = function_26d517e5816dad68(teleport_pos);
    }

    self setadditionalstreamposuntilcleared(teleport_pos.origin);
    callback::callback(#"hash_1a475dbe27e5bdde", {
      #teleport_pos: teleport_pos, #volume: check_volume
    });
    zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 1, 0.25, 0, 0.25);
    thread function_2730bd27555e61e2(0.25);
    damage_dealt = function_c8b5c790334752c6();
    self clearadditionalstreampos();
    callback::callback(#"hash_6391eced0d5aa525", {
      #damage_dealt: damage_dealt, #teleport_pos: teleport_pos, #volume: check_volume
    });
  }

  thread function_4073c42f3bfa3cde();
  wait 0.1;
  self.var_996c0e8784d84c2c = 0;
}

function function_2730bd27555e61e2(duration = 0.25) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait duration;
  val::reset_all("teleport_hide_hud");
  self setclientomnvar("ui_keep_world_fade_on_pause", 0);
}

function function_26d517e5816dad68(teleport_pos, search_radius = 1000, var_74a7a2532330a840 = 24) {
  if(!isDefined(teleport_pos) || !isDefined(teleport_pos.origin)) {
    return teleport_pos;
  }

  var_187448a86b914658 = getaiarrayinradius(teleport_pos.origin, search_radius, level.var_ece703e3d116381c);

  if(var_187448a86b914658.size == 0) {
    return teleport_pos;
  }

  var_9769f2423cd8015f = teleport_pos.origin;
  var_275d609c68e26c32 = function_4fc9f9e41aebb9a3(var_9769f2423cd8015f, var_187448a86b914658);

  for(attempt = 0; attempt < var_74a7a2532330a840; attempt++) {
    if(attempt % 5 == 0) {
      waitframe();
    }

    var_47a8bf3b386be5a5 = randomfloat(360);
    random_dist = randomfloat(search_radius);
    var_5d5eef00a2918fa4 = teleport_pos.origin + (cos(var_47a8bf3b386be5a5) * random_dist, sin(var_47a8bf3b386be5a5) * random_dist, 0);
    var_56ef6b553eeebefd = navtrace(teleport_pos.origin, var_5d5eef00a2918fa4, self, 1);
    var_41dc13623b70103a = var_56ef6b553eeebefd["position"];

    if(!isDefined(var_41dc13623b70103a)) {
      continue;
    }

    var_41dc13623b70103a = getrandomnavpoint(var_41dc13623b70103a, 200, undefined, 1, 1);

    if(!isDefined(var_41dc13623b70103a)) {
      continue;
    }

    if(distance(var_41dc13623b70103a, teleport_pos.origin) < 64) {
      continue;
    }

    if(!ispointonnavmesh(var_41dc13623b70103a, self)) {
      continue;
    }

    var_8a58c999d2a2c57b = function_4fc9f9e41aebb9a3(var_41dc13623b70103a, var_187448a86b914658);

    if(var_8a58c999d2a2c57b > var_275d609c68e26c32) {
      var_275d609c68e26c32 = var_8a58c999d2a2c57b;
      var_9769f2423cd8015f = var_41dc13623b70103a;
    }
  }

  if(var_9769f2423cd8015f == teleport_pos.origin) {
    return teleport_pos;
  }

  if(isDefined(self.var_cc4fa0bed9fa656b)) {
    if(isvector(self.var_cc4fa0bed9fa656b)) {
      var_e034a9aa0c9aaeaa = self.var_cc4fa0bed9fa656b;
    } else {
      var_e034a9aa0c9aaeaa = self.var_cc4fa0bed9fa656b.origin;
    }

    var_dd15aaf41d859c6c = vectortoangles(var_e034a9aa0c9aaeaa - var_9769f2423cd8015f);
    teleport_pos.angles = (teleport_pos.angles[0], var_dd15aaf41d859c6c[1], teleport_pos.angles[2]);
  }

  return {
    #angles: teleport_pos.angles, #origin: var_9769f2423cd8015f
  };
}

function private function_4fc9f9e41aebb9a3(var_93690ef41c0ef3c3, a_ai) {
  closest_distance = undefined;

  foreach(ai in a_ai) {
    if(!isalive(ai) || !isDefined(ai.origin)) {
      continue;
    }

    var_2faaa452c53fee52 = distance(var_93690ef41c0ef3c3, ai.origin);

    if(!isDefined(closest_distance) || var_2faaa452c53fee52 < closest_distance) {
      closest_distance = var_2faaa452c53fee52;
    }
  }

  return closest_distance ?? 0;
}

function function_4073c42f3bfa3cde() {
  if(isDefined(level.var_c89ffb0ce61b7bf4)) {
    [[level.var_c89ffb0ce61b7bf4]](self);
  }
}

function function_a7464203b6956dd7() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  waitframe();
  self setscriptablepartstate("oob_teleport_sfx", "in", 0);
  playFX(level._effect["teleport_splash_3p"], self.origin);

  if(level.var_82a2ecb4e88e12b) {
    utility::function_7c10ea82c1e305b8("timetravel_fx", "timetravel");

    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    if(!isDefined(self.defaultbasefov)) {
      self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
    }

    self modifybasefov(self.defaultbasefov * 1.5, 0.125);
    wait 0.125;
    utility::function_32b24db3127bff40("timetravel_fx", "off");

    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    self modifybasefov(self.defaultbasefov, 0.25);
  }
}

function function_530dd8c997a5c843() {
  val::set("post_teleport_back_out_of_map", "health_regen", 0);
  self setscriptablepartstate("oob_teleport_sfx", "out", 0);

  if(level.var_82a2ecb4e88e12b) {
    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    if(!isDefined(self.defaultbasefov)) {
      self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
    }

    self modifybasefov(self.defaultbasefov * 0.7, 0.125);
    utility::function_7c10ea82c1e305b8("timetravel_fx", "warm_up");
    wait 0.25;
  }
}

function function_7e309777fa560cd3() {
  self endon(#"death");
  wait 4;
  waitframe();
  playerhealth::forcehealthregen(self, 1);
}

function function_c8b5c790334752c6(deal_damage = 1) {
  self notify(#"post_teleport_back_out_of_map");
  utility::delaythreadendon(4, ["disconnect", "post_teleport_back_out_of_map"], &val::reset, "post_teleport_back_out_of_map", "health_regen");
  thread function_a7464203b6956dd7();
  thread function_3f0aea77323b200a();
  level thread zm_quest::function_835556fe63cd2edd(self.origin, 256, level.var_e04fc4037b04adbd, undefined, undefined, undefined, undefined, undefined, 1);
  damage_dealt = 0;

  if(deal_damage) {
    damage_dealt = function_3c2be87f2b55e5c4();

    if(damage_dealt == 0) {
      thread function_7e309777fa560cd3();
    }
  }

  return damage_dealt;
}

function private function_3f0aea77323b200a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(isPlayer(self) && isalive(self)) {
    if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
      thread zm_round_spawning::function_4ac257955c0b5c16(1);
    }

    if(level utility::flag("its_raining")) {
      if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
        utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
      }
    }
  }
}

function function_3c2be87f2b55e5c4() {
  if(self.var_6724f41dcbff45c) {
    damage = self.var_6724f41dcbff45c;
    damage = clamp(damage, 1, self.maxhealth);
  } else {
    damage = self.health / 2;
    damage = clamp(damage, 1, self.maxhealth);
  }

  if(damage > 1) {
    if(!isDefined(level.var_a43ba61f9fd6349f)) {
      function_9cebbcdad9237b7d();
    }

    self dodamage(damage, self.origin, level.var_a43ba61f9fd6349f);
  } else {
    return 0;
  }

  return damage;
}

function private function_9cebbcdad9237b7d() {
  level.var_a43ba61f9fd6349f = utility::spawn_tag_origin((0, 0, 0), (0, 0, 0));
  level.var_a43ba61f9fd6349f show();
}