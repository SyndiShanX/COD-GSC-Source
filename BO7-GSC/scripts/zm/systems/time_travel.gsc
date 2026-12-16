/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\time_travel.gsc
**********************************************/

#using scripts\zm\zm_player.gsc;
#using scripts\mp\utility\vision_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\zm\systems\zm_save;
#using scripts\zm\systems\zone_manager;

#namespace namespace_45988aed0166403c;

function private autoexec __init__system__() {
  system::register(#"hash_35a8a38414b22d5", undefined, undefined, &init);
}

function init() {
  var_6fc961f720aab3b2 = getactivemapinfobundle();
  var_76d96954c97cf1c4 = var_6fc961f720aab3b2.timetravel;

  if(!var_6fc961f720aab3b2.var_fcd91061d7e81f90 || level.timetravel_disabled) {
    return;
  }

  utility::registersharedfunc(#"hash_35a8a38414b22d5", #"enable", &enable);
  utility::registersharedfunc(#"hash_35a8a38414b22d5", #"disable", &disable);
  utility::registersharedfunc(#"hash_35a8a38414b22d5", #"timetravel", &timetravel);
  callback::add(#"player_spawned", &on_player_spawn);
  callback::add(#"player_death", &on_player_death);
  level.timetravel = {
    #var_d7164c9e89c397d4: !getdvarint(@ "hash_85377a3aaf03d7c", 0), #var_ec6e23442a9e77f: [], #data: {
      #var_392ad383c8b02cf2: var_76d96954c97cf1c4.var_52019e15f32d8099, #var_ba6d6287e3d47832: var_76d96954c97cf1c4.var_bfcd07c0d886ac00, #var_fbdd1c7fd7cf640f: var_76d96954c97cf1c4.var_df28255ab9f18c1c, #var_7ee8ab88af0a9fc0: var_76d96954c97cf1c4.var_68ddf7bb32df8398, #var_c490a0705bbacaa5: var_76d96954c97cf1c4.var_149cb2aad2ab4721, #var_3da5f45db86c5d0d: var_76d96954c97cf1c4.var_642d352843479213, #var_f7db73d2dd862dbb: var_76d96954c97cf1c4.var_951cee1911f8c0d1, #var_8fc49e4b5c99b29a: var_76d96954c97cf1c4.var_498fefd7c2aecc86, #var_2ca1cd018ecc2b85: var_76d96954c97cf1c4.var_118ce4e5b8a79d72 + var_76d96954c97cf1c4.var_25b51faafa6c40af + var_76d96954c97cf1c4.var_25b51faafa6c40af / 2 * var_76d96954c97cf1c4.var_df28255ab9f18c1c + 1, #var_7637b7d83be7adf4: var_76d96954c97cf1c4.var_25b51faafa6c40af, #var_112499166fd9e386: var_76d96954c97cf1c4.var_118ce4e5b8a79d72
    }, #var_320fca7b67b6b7d2: [], #enabled: 1
  };

  if(level.timetravel.data.var_ba6d6287e3d47832) {
    level.var_1a7d5de49b6970b1 = 1;
  }

  if(var_76d96954c97cf1c4.var_26f1cfe8964e8fc) {
    powerups::function_ec104e299cd2d1(&function_e335d0399f1f72c1);
  }

  var_7bc0c8e5eca4097b = utility::getStructArray("timeline", "targetname");

  for(i = 0; i < var_7bc0c8e5eca4097b.size; i++) {
    var_46aa39d5361363ea = var_7bc0c8e5eca4097b[i];
    var_f07454be8ad5b9de = {};
    var_f07454be8ad5b9de.name = var_46aa39d5361363ea.script_noteworthy;
    var_f07454be8ad5b9de.origin = var_46aa39d5361363ea.origin;
    var_f07454be8ad5b9de.visionset = var_46aa39d5361363ea.script_parameters;
    level.timetravel.var_320fca7b67b6b7d2[i] = var_f07454be8ad5b9de;
  }

  level.timetravel.timeline = level.timetravel.var_320fca7b67b6b7d2[0];

  if(zm_save::function_fcccc3d2a616b1c7()) {
    zm_save::function_1f44a48caae2acbf();
    var_8e42ac4cc32daebd = utility::callsharedfunc(#"zombie", #"hash_2374f6b87d717717") ?? "";
    level.timetravel.timeline = function_5ea459e5e03d5e3e(var_8e42ac4cc32daebd) ?? level.timetravel.timeline;
  }

  function_a7faa0f707e09ed0();
  function_3fb403c6a6712f17();
  function_d06407744a0f84cd(var_76d96954c97cf1c4.var_69c24d1e1e80f8c7, &enable);
  function_d06407744a0f84cd(var_76d96954c97cf1c4.var_4ef09e95bd65a1f2, &disable);
  utility::flag_set("timetravel_system_ready");
  var_f0044768b5dc8778 = getDvar(@ "hash_614c73605c999a65", var_76d96954c97cf1c4.var_2d084b0d82825900);
  var_a566634dda7aa664 = getdvarfloat(@ "hash_2185a348d3e2a74b", var_76d96954c97cf1c4.var_acfa65726c20c7dc);

  if(isDefined(var_f0044768b5dc8778)) {
    if(isDefined(var_76d96954c97cf1c4.var_b4c592cb31cbacf1)) {
      level waittill(var_76d96954c97cf1c4.var_b4c592cb31cbacf1);
    }

    enable();
    level callback::add(var_f0044768b5dc8778, &timetravel, {
      #delay: var_a566634dda7aa664
    });
  }
}

function private on_player_spawn(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  utility::flag_wait("timetravel_system_ready");

  if(!isDefined(self.timetravel)) {
    self.timetravel = {};
  }

  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = self playergetzoomfov();
  }

  if(level.timetravel.data.var_ba6d6287e3d47832) {
    thread function_e806113b056ebb96();
  }

  if(utility::flag("timetravel_ongoing") && !self.var_4650205471d46d22) {
    level waittill(#"timetravel_done");
  }

  if(isDefined(self) && function_aabe6993e4bc263d() != level.timetravel.timeline) {
    thread function_3722cb7433cd3b44(level.timetravel.timeline, {});
  }
}

function private on_player_death(params) {
  utility::function_32b24db3127bff40("timetravel_fx", "off");
}

function private function_a7faa0f707e09ed0() {
  level._effect[#"hash_b42e9deaf612973e"] = loadfxasset(level.timetravel.data.var_3da5f45db86c5d0d);
  level._effect[#"hash_ba98c57b39719d73"] = loadfxasset(level.timetravel.data.var_392ad383c8b02cf2.var_ac61d24a5ecfd982);
}

function private function_d06407744a0f84cd(events, func) {
  if(isDefined(events)) {
    foreach(event in events) {
      level callback::add(event.id, func);
    }
  }
}

function timetravel(var_b19ce51dfc12b7f8, params) {
  self notify("256519bbbd127e5");
  self endon("256519bbbd127e5");

  if(!level.timetravel.enabled) {
    return;
  }

  utility::flag_set("timetravel_ongoing");

  if(isDefined(params.delay)) {
    level utility::waittill_notify_or_timeout("timetravel_abort_delay", params.delay);
  }

  function_994e32e90cc2ff71();
  var_e1602be2522e3e23 = function_7b4162b8c772a518();
  level callback::callback("pre_timetravel_done", params);
  level notify(#"pre_timetravel_done", var_e1602be2522e3e23);
  function_d86e4733352bd141(var_e1602be2522e3e23, params);
  function_c0f0bfb304158b12(var_e1602be2522e3e23, params);
  wait level.timetravel.data.var_2ca1cd018ecc2b85;
  level.timetravel.timeline = var_e1602be2522e3e23;
  utility::flag_clear("timetravel_ongoing");
  function_1d3829d6fef4d65c();
  level callback::callback("timetravel_done", params);
  level notify(#"timetravel_done", level.timetravel.timeline.name);
}

function private function_d86e4733352bd141(timeline, params) {
  foreach(player in level.players) {
    if(player.sessionstate == "playing" && player.hasspawned) {
      player thread function_3722cb7433cd3b44(timeline, params);
    }
  }
}

function private function_3722cb7433cd3b44(timeline, params) {
  if(self.var_4650205471d46d22) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_1fea1afdcad724b();
  self.var_4650205471d46d22 = 1;
  warm_up(timeline);
  travel(timeline);
  function_e824f7e5d185e530();
  self.var_4650205471d46d22 = 0;
  callback::callback("timetravel_player_done", params);
  self notify(#"timetravel_player_done");
}

function private warm_up(var_e1602be2522e3e23) {
  var_f5a228ba6b1cbdbb = function_aabe6993e4bc263d();
  var_7416b40233af8087 = var_e1602be2522e3e23.origin - var_f5a228ba6b1cbdbb.origin;
  var_112499166fd9e386 = level.timetravel.data.var_112499166fd9e386;
  self setadditionalstreamposuntilcleared(self.origin + var_7416b40233af8087, 3);
  hintfx(utility::getfx(#"hash_b42e9deaf612973e"), self.origin, int(var_112499166fd9e386) * 1000);
  utility::function_32b24db3127bff40("timetravel_fx", "warm_up");
  wait var_112499166fd9e386;
}

function private travel(var_e1602be2522e3e23) {
  var_f5a228ba6b1cbdbb = function_aabe6993e4bc263d();
  var_7637b7d83be7adf4 = level.timetravel.data.var_7637b7d83be7adf4;
  var_40036e577105db91 = var_7637b7d83be7adf4 / 2;
  var_fbdd1c7fd7cf640f = level.timetravel.data.var_fbdd1c7fd7cf640f;
  var_c490a0705bbacaa5 = level.timetravel.data.var_c490a0705bbacaa5;
  var_7ee8ab88af0a9fc0 = level.timetravel.data.var_7ee8ab88af0a9fc0;

  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  thread function_849fc1b6f0d55eaa(var_fbdd1c7fd7cf640f, var_7637b7d83be7adf4);
  self modifybasefov(self.defaultbasefov * var_c490a0705bbacaa5, var_40036e577105db91);
  utility::function_32b24db3127bff40("timetravel_fx", "timetravel");
  wait var_40036e577105db91;

  if(isDefined(var_f5a228ba6b1cbdbb.visionset)) {
    vision_utility::function_6cb9d8e0202ee81(var_f5a228ba6b1cbdbb.visionset);
  }

  if(isDefined(var_e1602be2522e3e23.visionset)) {
    vision_utility::function_89d3efe42060754c(var_e1602be2522e3e23.visionset, var_40036e577105db91);
  }

  self modifybasefov(self.defaultbasefov * var_7ee8ab88af0a9fc0, var_40036e577105db91);
  wait var_40036e577105db91;

  if(self islinked()) {
    self unlink();
  }

  if(self.sessionstate != "playing") {
    return;
  }

  var_1df39315c7b15c89 = self.origin - var_f5a228ba6b1cbdbb.origin;
  var_362fbd31c55601f8 = var_e1602be2522e3e23.origin + var_1df39315c7b15c89;
  var_362fbd31c55601f8 = function_d4fffecdd4b3331a(var_362fbd31c55601f8);

  while(distancesquared(self.origin, var_362fbd31c55601f8) > 1000) {
    self setOrigin(var_362fbd31c55601f8);
    waitframe();
  }

  playFX(utility::getfx(#"hash_b42e9deaf612973e"), var_362fbd31c55601f8);
  self modifybasefov(self.defaultbasefov, var_7637b7d83be7adf4);
  utility::function_32b24db3127bff40("timetravel_fx", "off");
  self clearadditionalstreampos();

  if(!function_cfdb3554fcf6261d()) {
    if(level.timetravel.data.var_ba6d6287e3d47832) {
      waitframe();
      function_ba6d6287e3d47832();
      return;
    }

    function_c1dbe7970a509a39(var_362fbd31c55601f8);
  }
}

function private function_849fc1b6f0d55eaa(factor, duration) {
  level endon(#"game_ended");

  if(!level.timetravel.var_d7164c9e89c397d4 || level.timetravel.var_aab45770c18b020) {
    return;
  }

  level.timetravel.var_aab45770c18b020 = 1;
  setslowmotion(1, factor, duration / 2);
  wait duration;
  setslowmotion(factor, 1, duration / 2);
  level.timetravel.var_aab45770c18b020 = 0;
}

function private function_c0f0bfb304158b12(timeline, params) {
  foreach(entity in level.timetravel.var_ec6e23442a9e77f) {
    if(!isDefined(entity) || !isDefined(entity.timetravel)) {
      level.timetravel.var_ec6e23442a9e77f = arrayremove(level.timetravel.var_ec6e23442a9e77f, entity);
      continue;
    }

    entity thread function_47d99afae03e262e(timeline, params);
  }
}

function private function_47d99afae03e262e(timeline, params) {
  if(self.var_4650205471d46d22) {
    return;
  }

  self.var_4650205471d46d22 = 1;
  var_f5a228ba6b1cbdbb = function_aabe6993e4bc263d();
  var_7416b40233af8087 = timeline.origin - var_f5a228ba6b1cbdbb.origin;
  var_7637b7d83be7adf4 = level.timetravel.data.var_112499166fd9e386 + level.timetravel.data.var_7637b7d83be7adf4;
  wait var_7637b7d83be7adf4;

  if(!isDefined(self) || !isDefined(self.timetravel)) {
    return;
  }

  var_362fbd31c55601f8 = self.origin + var_7416b40233af8087;
  self.origin = var_362fbd31c55601f8;
  self.var_4650205471d46d22 = 0;
  callback::callback("timetravel_entity_done", params);
  self notify(#"timetravel_entity_done");
}

function function_b981ae62bbb5502f(var_ebb239619e603dcf) {
  self.var_4650205471d46d22 = 1;
  var_f5a228ba6b1cbdbb = function_aabe6993e4bc263d();
  var_f1cf00aeb3bc3ac3 = function_5ea459e5e03d5e3e(var_ebb239619e603dcf);
  var_7416b40233af8087 = var_f1cf00aeb3bc3ac3.origin - var_f5a228ba6b1cbdbb.origin;
  var_7637b7d83be7adf4 = level.timetravel.data.var_112499166fd9e386 + level.timetravel.data.var_7637b7d83be7adf4;
  wait var_7637b7d83be7adf4;

  if(!isDefined(self)) {
    return;
  }

  var_362fbd31c55601f8 = self.origin + var_7416b40233af8087;
  self.origin = var_362fbd31c55601f8;
  self.var_4650205471d46d22 = 0;
  self notify(#"timetravel_entity_done");
}

function function_5ea459e5e03d5e3e(var_ebb239619e603dcf) {
  foreach(timeline in level.timetravel.var_320fca7b67b6b7d2) {
    if(timeline.name == var_ebb239619e603dcf) {
      return timeline;
    }
  }
}

function function_c81048da0a68bc6e() {
  return level.timetravel.timeline;
}

function private function_aabe6993e4bc263d() {
  return function_b21056d585c710d(level.timetravel.var_320fca7b67b6b7d2, self.origin);
}

function function_7b4162b8c772a518() {
  for(i = 0; i < level.timetravel.var_320fca7b67b6b7d2.size; i++) {
    if(level.timetravel.var_320fca7b67b6b7d2[i] == level.timetravel.timeline) {
      var_65b3b3bdd6cf0f10 = i + 1 >= level.timetravel.var_320fca7b67b6b7d2.size ? 0 : i + 1;
      return level.timetravel.var_320fca7b67b6b7d2[var_65b3b3bdd6cf0f10];
    }
  }
}

function private function_d4fffecdd4b3331a(var_362fbd31c55601f8) {
  var_9142ba986e0b2e36 = var_362fbd31c55601f8;

  if(!ispointonnavmesh(var_9142ba986e0b2e36, self, 1)) {
    var_9142ba986e0b2e36 = getclosestpointonnavmesh(var_9142ba986e0b2e36);
    var_e3b9a46bd7ad7dea = vectornormalize2(var_9142ba986e0b2e36 - var_362fbd31c55601f8);
    function_f8c6f648b7457dc1(var_9142ba986e0b2e36);

    for(i = 5; i > 0; i--) {
      if(ispointonnavmesh(var_9142ba986e0b2e36, self, 1) && zone_manager::function_90e5c3e2272b0130(var_9142ba986e0b2e36) && function_11015e8a0fdc6f73(var_9142ba986e0b2e36)) {
        return var_9142ba986e0b2e36;
      }

      var_9142ba986e0b2e36 += var_e3b9a46bd7ad7dea * 100;
      var_9142ba986e0b2e36 = getclosestpointonnavmesh(var_9142ba986e0b2e36);
      waitframe();
    }

    var_9142ba986e0b2e36 = function_9636b4740d24ceb3(var_362fbd31c55601f8).origin + (0, 0, 50);
  }

  return var_9142ba986e0b2e36;
}

function private function_cfdb3554fcf6261d() {
  if(isDefined(level.zone_manager) && !namespace_af5a2e4a7277c1d::function_83f76a6615ec6637() && (!namespace_af5a2e4a7277c1d::function_eebc26d3ebcc3852() || namespace_af5a2e4a7277c1d::function_cb6f435613626945()) && !namespace_af5a2e4a7277c1d::function_8a01a51e9195d1e8() || function_216bcfe1137cf85()) {
    return false;
  }

  return true;
}

function function_ff2da1e34e2b4e1a(var_70ca0f2b8b042feb, origin, var_b31f3d24413b898e, var_dc2c969049629303, var_7eb420660b828488) {
  var_392ad383c8b02cf2 = level.timetravel.data.var_392ad383c8b02cf2;
  var_f9f1cac6259d5d88 = vectorNormalize(var_b31f3d24413b898e - origin);
  var_f9f1cbc6259d5fbb = vectorNormalize(var_dc2c969049629303 - origin);
  var_f9f1ccc6259d61ee = vectorNormalize(var_7eb420660b828488 - origin);
  width = distance(origin, var_b31f3d24413b898e);
  length = distance(origin, var_dc2c969049629303);
  height = distance(origin, var_7eb420660b828488);
  bounds = {
    #height: height, #length: length, #width: width, #var_f9f1ccc6259d61ee: var_f9f1ccc6259d61ee, #var_f9f1cbc6259d5fbb: var_f9f1cbc6259d5fbb, #var_f9f1cac6259d5d88: var_f9f1cac6259d5d88, #origin: origin
  };

  if(!isDefined(var_392ad383c8b02cf2.var_6c235a76bb951952)) {
    var_392ad383c8b02cf2.var_6c235a76bb951952 = [];
  }

  var_392ad383c8b02cf2.var_6c235a76bb951952[var_70ca0f2b8b042feb] = bounds;
}

function function_4350005d1d5c2a0f(var_70ca0f2b8b042feb) {
  var_392ad383c8b02cf2 = level.timetravel.data.var_392ad383c8b02cf2;

  if(var_392ad383c8b02cf2.var_6c235a76bb951952 && var_392ad383c8b02cf2.var_6c235a76bb951952[var_70ca0f2b8b042feb]) {
    var_392ad383c8b02cf2.var_6c235a76bb951952[var_70ca0f2b8b042feb] = undefined;
  }
}

function private function_216bcfe1137cf85() {
  var_6c235a76bb951952 = level.timetravel.data.var_392ad383c8b02cf2.var_6c235a76bb951952;

  if(!isDefined(var_6c235a76bb951952)) {
    return false;
  }

  foreach(bounds in var_6c235a76bb951952) {
    if(!isDefined(bounds)) {
      continue;
    }

    var_f9b84ec5e8e402af = self.origin - bounds.origin;
    local_x = vectordot(var_f9b84ec5e8e402af, bounds.var_f9f1cac6259d5d88);
    local_y = vectordot(var_f9b84ec5e8e402af, bounds.var_f9f1cbc6259d5fbb);
    local_z = vectordot(var_f9b84ec5e8e402af, bounds.var_f9f1ccc6259d61ee);

    if(local_x >= 0 && local_x <= bounds.width && local_y >= 0 && local_y <= bounds.length && local_z >= 0 && local_z <= bounds.height) {
      return true;
    }
  }

  return false;
}

function private function_11015e8a0fdc6f73(position) {
  var_673e06bcf0df4f07 = self getcollision("stand");
  player_radius = var_673e06bcf0df4f07.capsule_radius;
  var_59ccade27a975a03 = var_673e06bcf0df4f07.capsule_halfheight + var_673e06bcf0df4f07.capsule_midpoint_height + var_673e06bcf0df4f07.capsule_radius - 5;
  trace = trace::capsule_get_closest_point(position + (0, 0, 5), player_radius, var_59ccade27a975a03, undefined, 0, self);

  if(trace["hittype"] == "hittype_none") {
    return true;
  }

  return false;
}

function private function_e806113b056ebb96() {
  self endon(#"disconnect");
  var_392ad383c8b02cf2 = level.timetravel.data.var_392ad383c8b02cf2;

  if(!isDefined(var_392ad383c8b02cf2.var_fa21e11f8ef09d42)) {
    var_392ad383c8b02cf2.var_fa21e11f8ef09d42 = 0.5;
  }

  while(true) {
    wait var_392ad383c8b02cf2.var_fa21e11f8ef09d42;
    var_392ad383c8b02cf2.var_fa21e11f8ef09d42 = clamp(var_392ad383c8b02cf2.var_fa21e11f8ef09d42 + 0.5, 0.5, 3);

    if(self.var_40ecaafdee9445f1 || val::get("ignore_playable_area_check") || !isalive(self) || self.sessionstate == "spectator" || self.sessionstate == "playing_but_spectating" || self function_e7d19d7e4403c48() || self.var_3e117ace01f16233) {
      continue;
    }

    if(!function_cfdb3554fcf6261d()) {
      function_ba6d6287e3d47832();
    }
  }
}

function private function_ba6d6287e3d47832() {
  if(self.var_3e117ace01f16233) {
    return;
  }

  var_392ad383c8b02cf2 = level.timetravel.data.var_392ad383c8b02cf2;

  if(function_f8c6f648b7457dc1(self.origin)) {
    return;
  }

  self.var_3e117ace01f16233 = 1;
  self allowreload(0);

  if(isDefined(var_392ad383c8b02cf2.var_68976340fcbc39c9)) {
    self playsoundtoplayer(var_392ad383c8b02cf2.var_68976340fcbc39c9, self);
  }

  if(isDefined(var_392ad383c8b02cf2.var_33b4a80f92653e6c)) {
    pbgpostfxbundlestart(self, var_392ad383c8b02cf2.var_33b4a80f92653e6c, 5);
  }

  var_bd5ca1ddd65a1392 = 1;
  i = 0;

  while(i < var_392ad383c8b02cf2.var_b76f058988457e1d) {
    if(function_cfdb3554fcf6261d()) {
      var_bd5ca1ddd65a1392 = 0;
      break;
    }

    wait 0.1;
    i += 0.1;
  }

  if(var_bd5ca1ddd65a1392) {
    function_c09619064e1f807f(var_392ad383c8b02cf2);
  }

  self.var_3e117ace01f16233 = 0;
  self allowreload(1);
  self stopsounds();

  if(isDefined(var_392ad383c8b02cf2.var_33b4a80f92653e6c)) {
    pbgpostfxbundleend(self, var_392ad383c8b02cf2.var_33b4a80f92653e6c, 10);
  }

  var_392ad383c8b02cf2.var_fa21e11f8ef09d42 = 0.5;
}

function private function_f8c6f648b7457dc1(position) {
  var_11f172c42893e5fc = strtok(level.timetravel.data.var_392ad383c8b02cf2.var_5216a4d131aa6687, ",");
  zone = zone_manager::function_90e5c3e2272b0130(position);

  if(zone && arraycontains(var_11f172c42893e5fc, zone.zone_name)) {
    function_c1dbe7970a509a39(position);
    return true;
  }

  return false;
}

function private function_c09619064e1f807f(var_392ad383c8b02cf2) {
  if(self.sessionstate != "playing" || !self.hasspawned) {
    return;
  }

  var_3bebb77479cd039b = function_9636b4740d24ceb3(self.origin);
  function_a4efdbf05ae19239(0);
  self.var_e3ece88b671c9b77 = 1;

  if(isnullweapon(self gethighpriorityweapon()) && !weapon::isakimbo(self getcurrentweapon()) && !self function_5616aa6e4686fae5()) {
    self playviewmodelanim(removesubstr(var_392ad383c8b02cf2.var_9d7700b40e6ef686.name, "@sbundle"), 1);
  }

  self playsoundtoplayer(var_392ad383c8b02cf2.var_f6fee756a725b4ea, self);
  self setscriptablepartstate("timetravel_fx", "bad_place");
  wait var_392ad383c8b02cf2.var_3438ca14943c7821;
  pbgpostfxbundleend(self, var_392ad383c8b02cf2.var_33b4a80f92653e6c, 5);
  playFX(utility::getfx(#"hash_ba98c57b39719d73"), var_3bebb77479cd039b.origin);
  self setscriptablepartstate("timetravel_fx", "off");
  self setOrigin(var_3bebb77479cd039b.origin + (0, 0, var_392ad383c8b02cf2.var_138aa49995535171));
  self setplayerangles(var_3bebb77479cd039b.angles);
  function_a4efdbf05ae19239(1);
  self.var_e3ece88b671c9b77 = 0;
}

function private function_9636b4740d24ceb3(origin) {
  var_140448c0deb90e2f = zone_manager::function_31e3d31ce876498();
  target_zone = function_47c86977a18df38b(var_140448c0deb90e2f, origin);
  var_85dc5a62b18c307e = function_4c03c68b9f8fe408(target_zone);
  return var_85dc5a62b18c307e;
}

function private function_4c03c68b9f8fe408(target_zone) {
  target_zone = isstring(target_zone) ? target_zone : target_zone.zone_name;
  spawn_points = zone_manager::function_9dd25e9fb0ecd45b(target_zone);
  spawn_points = utility::array_randomize(spawn_points);

  foreach(spawn_point in spawn_points) {
    var_f448a26cf56f4a2a = spawn_point.var_f448a26cf56f4a2a;

    if(var_f448a26cf56f4a2a.size == 0) {
      continue;
    }

    foreach(spawn_location in var_f448a26cf56f4a2a) {
      if(spawn_location.var_cd50a251b9a64f76) {
        continue;
      }

      spawn_location thread function_287687b078239d34();
      return spawn_location;
    }
  }

  return spawn_points[randomint(spawn_points.size)];
}

function private function_287687b078239d34() {
  self.var_cd50a251b9a64f76 = 1;
  wait 2;
  self.var_cd50a251b9a64f76 = 0;
}

function private function_a4efdbf05ae19239(enable) {
  self allowmovement(enable);
  self allowfire(enable);
  self allowads(enable);

  if(enable) {
    val::reset(#"hash_35a8a38414b22d5", "weapon_switch");
    val::reset(#"hash_35a8a38414b22d5", "weapon_first_raise_anims");
    return;
  }

  val::set(#"hash_35a8a38414b22d5", "weapon_switch", 0);
  val::set(#"hash_35a8a38414b22d5", "weapon_first_raise_anims", 0);
}

function private function_c1dbe7970a509a39(var_362fbd31c55601f8) {
  if(isDefined(level.zone_manager) && !zone_manager::function_65305a611c6226d9(var_362fbd31c55601f8)) {
    var_9d99d9a0b53107b1 = zone_manager::function_90e5c3e2272b0130(var_362fbd31c55601f8);
    zone_manager::function_b59ce32b3b1a7b17(var_9d99d9a0b53107b1.script_zone_name, 1);
  }
}

function function_e335d0399f1f72c1(entity) {
  utility::flag_wait("timetravel_system_ready");
  entity.timetravel = {
    #timeline: function_b21056d585c710d(level.timetravel.var_320fca7b67b6b7d2, entity.origin)
  };
  level.timetravel.var_ec6e23442a9e77f[level.timetravel.var_ec6e23442a9e77f.size] = entity;

  if(utility::flag("timetravel_ongoing") && !entity.var_4650205471d46d22) {
    level waittill(#"timetravel_done");
  }

  if(isDefined(entity) && entity function_aabe6993e4bc263d() != level.timetravel.timeline) {
    entity function_47d99afae03e262e(level.timetravel.timeline, {});
  }
}

function private enable(params) {
  level.timetravel.enabled = 1;
  callback::callback("timetravel_enabled", params);
}

function private disable(params) {
  level.timetravel.enabled = 0;
  callback::callback("timetravel_disabled", params);
}

function private function_1d3829d6fef4d65c() {
  level val::reset(#"hash_35a8a38414b22d5", "allow_exfil");
}

function private function_994e32e90cc2ff71() {
  level val::set(#"hash_35a8a38414b22d5", "allow_exfil", 0);
  level utility::callsharedfunc(#"zombie", #"hash_65a745e533d4f086");
}

function private function_e824f7e5d185e530() {
  val::reset(#"hash_35a8a38414b22d5", "allow_teleport");
  val::reset(#"hash_35a8a38414b22d5", "disallow_magicbox");
  val::reset(#"hash_35a8a38414b22d5", "mount_side");
  val::reset(#"hash_35a8a38414b22d5", "mount_top");
  val::reset(#"hash_35a8a38414b22d5", "allow_ping");
  val::reset(#"hash_35a8a38414b22d5", "killstreaks");
  val::reset(#"hash_35a8a38414b22d5", "mantle");
  calloutmarkerping::function_5a33bcee47519dd6();
  self.var_2314a9263fbe04b9 = 0;
}

function private function_1fea1afdcad724b() {
  val::set(#"hash_35a8a38414b22d5", "allow_teleport", 0);
  val::set(#"hash_35a8a38414b22d5", "disallow_magicbox", 1);
  val::set(#"hash_35a8a38414b22d5", "mount_side", 0);
  val::set(#"hash_35a8a38414b22d5", "mount_top", 0);
  val::set(#"hash_35a8a38414b22d5", "allow_ping", 0);
  val::set(#"hash_35a8a38414b22d5", "killstreaks", 0);
  val::set(#"hash_35a8a38414b22d5", "mantle", 0);
  calloutmarkerping::function_5a33bcee47519dd6();
  self.var_2314a9263fbe04b9 = 1;
  self notify(#"cancel_all_killstreak_deployments");
}

function private function_3fb403c6a6712f17() {
  if(!isDefined(level.timetravel.var_12c1b3e1c28572b4)) {
    level.timetravel.var_12c1b3e1c28572b4 = [];
  }

  level.timetravel.var_12c1b3e1c28572b4[#"hash_a3307870f3489d97"] = &timetravel;
  level.timetravel.var_12c1b3e1c28572b4[#"enable"] = &enable;
  level.timetravel.var_12c1b3e1c28572b4[#"disable"] = &disable;
  setDvar(@ "hash_a16da1867b1c0848", 1);
  utility::callsharedfunc(#"dev", #"register_dev_console_callback", #"hash_35a8a38414b22d5", &function_e99665ca16fea021);
}

function private function_e99665ca16fea021(params) {
  var_97c0a93cd455770e = level.players;
  var_563ec056c39dc8d9 = getDvar(@ "hash_6680968c4b8d69c3");

  if(var_563ec056c39dc8d9 != "") {
    foreach(player in level.players) {
      if(player.name == var_563ec056c39dc8d9) {
        var_97c0a93cd455770e = [player];
        break;
      }
    }
  }

  var_fc73eda6e806b2e8 = level.timetravel.var_12c1b3e1c28572b4[getxhash(params[0])];

  if(!var_fc73eda6e806b2e8) {
    println("<dev string:x24>" + params[0]);
    return;
  }

  foreach(player in var_97c0a93cd455770e) {
    player[[var_fc73eda6e806b2e8]]();
  }
}