/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom\zombie_loom_ride.gsc
**********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_8d8cc5ae549765e3;

function precache(aitypescriptbundle) {}

function init() {
  callback::add("on_turned", &function_c43ae7844f78ed94);
  callback::add("force_ride_loom", &force_ride_loom);
  callback::add("stop_riding", &function_3f29e4e7b7291742);
  callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
  callback::add("friendly_zombie_damage", &on_zombie_ai_damaged);
  callback::add(#"on_ai_killed", &on_death);

  if(!level callback::exists(#"on_ping", &function_2f156a6f5afabe5e)) {
    level callback::add(#"on_ping", &function_2f156a6f5afabe5e);
  }

  level utility::flag_set("ride_init_complete");
}

function private function_c43ae7844f78ed94(params) {
  self notify(#"hash_871cc77eb2e1cd6");
  self function_dc61b81ec6b63cc4(0);

  if(self.var_5c607bf4774f4f4a) {
    self function_786bb6aa1b76c7ee("in_ride_mode", 0);
    thread function_8f7454e07cd183d8(self.var_5c607bf4774f4f4a);
  }
}

function private on_zombie_ai_damaged(params) {
  if(params.smeansofdeath != "MOD_MELEE") {
    return;
  }

  if(!isPlayer(params.eattacker) || !getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  player_origin = params.eattacker.origin;

  if(player_origin[2] > self.origin[2]) {
    if(player_origin[2] - self.origin[2] > 24) {
      var_b780e51eacfd004e = 64;

      if(distance2d(self.origin, player_origin) < var_b780e51eacfd004e && !params.eattacker.var_beebcae9dc0d087a) {
        function_c0cff956156f364(params.eattacker);
      }
    }
  }

  if(isPlayer(self.var_5c607bf4774f4f4a)) {
    if(!isDefined(self.var_b99b98941e6d53fa)) {
      self.var_b99b98941e6d53fa = 0;
    }

    self.var_b99b98941e6d53fa += params.idamage;
    var_d648d1dbc51f0b0f = self.maxhealth * 0.15;

    if(self.var_b99b98941e6d53fa >= var_d648d1dbc51f0b0f) {
      function_146e4078d5104641(self.var_5c607bf4774f4f4a);
    }
  }
}

function private on_death(params) {
  if(self.var_5c607bf4774f4f4a) {
    function_146e4078d5104641(self.var_5c607bf4774f4f4a, 1);
  }

  if(self.var_d6b32847ade34976) {
    self.var_d6b32847ade34976 delete();
  }
}

function private function_b1209d322a2dfd14(player) {
  self endon(#"death");
  self endon(#"hash_871cc77eb2e1cd6");

  while(isPlayer(player) && isalive(player) && player.var_beebcae9dc0d087a && isalive(self) && zombie_utils::function_bf1464d09f4e4b40()) {
    var_15fec23762b853a1 = (self.origin[0], self.origin[1], self.origin[2] + 64);
    var_e92e19deca338400 = (self.origin[0], self.origin[1], self.origin[2] + 156);
    var_f2d12d7715c9c95 = trace::ray_trace_passed(var_15fec23762b853a1, var_e92e19deca338400, player);

    if(!var_f2d12d7715c9c95) {
      function_146e4078d5104641(player);
      return;
    }

    waitframe();
  }
}

function private function_2f156a6f5afabe5e(params) {
  player = params.player;

  if(isPlayer(player)) {
    var_e26e9f45f32b9571 = params.pingindex;
    var_18dc8313f595bdc5 = player calloutmarkerping_getorigin(var_e26e9f45f32b9571);

    if(player.var_beebcae9dc0d087a && player.var_2255f63da40f3f78 zombie_utils::function_bf1464d09f4e4b40() && var_18dc8313f595bdc5) {
      new_pos = getclosestpointonnavmesh(var_18dc8313f595bdc5);

      if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", new_pos)) {
        player.var_2255f63da40f3f78 clearpath();
        player.var_2255f63da40f3f78 setbtgoalpos(3, new_pos);
      }
    }
  }
}

function private function_8f7454e07cd183d8(player) {
  self endon(#"death");
  self endon(#"hash_871cc77eb2e1cd6");

  if(zombie_utils::function_bf1464d09f4e4b40()) {
    while(isPlayer(player) && isalive(player) && player.var_beebcae9dc0d087a && isalive(self) && zombie_utils::function_bf1464d09f4e4b40()) {
      wait 1;
    }

    function_146e4078d5104641(player);
    return;
  }

  var_9a90260e8d298501 = gettime();
  self function_786bb6aa1b76c7ee("in_ride_mode", 1);
  asm::function_7256f5ba459c840b("stun_ride_in");
  var_808c3359d34eba87 = self.angles;
  var_a486f1d1629803ac = isPlayer(player) && player.var_6df713f21e9075d1.var_73e37bf886655ce7.ref == "zmloot_scarab_loom_ride_ee_mask";
  var_48aa3ccf233fc3fa = 5000;

  if(var_a486f1d1629803ac) {
    var_48aa3ccf233fc3fa = 10000;
  }

  var_48aa3ccf233fc3fa = clamp(var_48aa3ccf233fc3fa - self.var_131488064947ccb9 * var_48aa3ccf233fc3fa * 0.15, 2000, 10000);

  while(gettime() - var_9a90260e8d298501 < var_48aa3ccf233fc3fa) {
    var_3fe9c2cd85c4a476 = randomintrange(0, 4);

    switch (var_3fe9c2cd85c4a476) {
      case 0:
        var_808c3359d34eba87 = (var_808c3359d34eba87[0], var_808c3359d34eba87[1] + 90, var_808c3359d34eba87[2]);
        break;
      case 1:
        var_808c3359d34eba87 = (var_808c3359d34eba87[0], var_808c3359d34eba87[1] - 90, var_808c3359d34eba87[2]);
        break;
      case 2:
        var_808c3359d34eba87 = (var_808c3359d34eba87[0], var_808c3359d34eba87[1] + 45, var_808c3359d34eba87[2]);
        break;
      case 3:
        var_808c3359d34eba87 = (var_808c3359d34eba87[0], var_808c3359d34eba87[1] - 90, var_808c3359d34eba87[2]);
        break;
    }

    self orientmode("face angle 3d", var_808c3359d34eba87);
    wait 1;
  }

  function_146e4078d5104641(player);
}

function private function_c0cff956156f364(player) {
  if(player.var_1562c243072577ee) {
    return;
  }

  if(self isintraverse()) {
    return;
  }

  if(isPlayer(self.var_5c607bf4774f4f4a)) {
    return;
  }

  self notify(#"hash_4d903a106d68ba76");
  self.var_bb233fbf81eeaddd = zombie_utils::function_bf1464d09f4e4b40();

  if(!isDefined(self.var_d6b32847ade34976)) {
    var_2607ab6d1f808dd9 = spawn("script_model", self.origin);
    var_2607ab6d1f808dd9 setModel("tag_origin");
    var_f8f8947f9fc1fab4 = self gettagorigin("tag_ride");
    var_66789fc2dee0510a = abs(var_f8f8947f9fc1fab4[2] - self.origin[2]);
    var_2607ab6d1f808dd9 linkTo(self, "tag_origin", (0, 0, var_66789fc2dee0510a), (0, 0, 0));
    self.var_d6b32847ade34976 = var_2607ab6d1f808dd9;
  } else {
    var_f8f8947f9fc1fab4 = self gettagorigin("tag_ride");
    var_66789fc2dee0510a = abs(var_f8f8947f9fc1fab4[2] - self.origin[2]);
    self.var_d6b32847ade34976 linkTo(self, "tag_origin", (0, 0, var_66789fc2dee0510a), (0, 0, 0));
  }

  if(!isDefined(self.var_131488064947ccb9)) {
    self.var_131488064947ccb9 = 0;
  }

  self.var_131488064947ccb9++;
  self.var_5c607bf4774f4f4a = player;
  self.collide_with_ai = 0;
  self enabletraversals(0);
  player.var_beebcae9dc0d087a = 1;
  player.var_2255f63da40f3f78 = self;
  player setstance("crouch", 1, 1);
  player val::set("riding_loom", "stance_change", 0);
  var_71111552d0e1f25d = self.var_bb233fbf81eeaddd ? 180 : 90;
  player playerlinkTo(self.var_d6b32847ade34976, "tag_origin", 1, var_71111552d0e1f25d, var_71111552d0e1f25d, var_71111552d0e1f25d, var_71111552d0e1f25d, 0);
  player callback::add(#"player_laststand", &function_cdcb4590421e60c2, {
    #var_95296ebfef60e3c3: self
  });
  player callback::callback("on_ride_loom");
  thread function_8f7454e07cd183d8(player);
  thread function_b1209d322a2dfd14(player);
}

function function_146e4078d5104641(player, var_f703a80d37a11436) {
  if(!self.var_bb233fbf81eeaddd) {
    thread function_d904306b8bb72756();
  }

  self.var_bb233fbf81eeaddd = undefined;
  self.var_5c607bf4774f4f4a = undefined;
  self.var_b99b98941e6d53fa = undefined;
  self.collide_with_ai = 1;
  self enabletraversals(1);
  self clearpath();
  self clearbtgoal(3);
  self function_786bb6aa1b76c7ee("in_ride_mode", 0);

  if(isPlayer(player) && isalive(player) && player.var_beebcae9dc0d087a) {
    player unlink(1);
    player val::reset("riding_loom", "stance_change");
    player.var_beebcae9dc0d087a = undefined;
    player.var_2255f63da40f3f78 = undefined;

    if(var_f703a80d37a11436) {
      player unlink();
      player thread function_7366507e747a3d34();
    } else {
      player thread function_7ed2b756d8c1c17a(self);
    }

    player setstance("stand", 1, 1);
    player callback::remove(#"player_laststand", &function_cdcb4590421e60c2);
  }
}

function private function_7ed2b756d8c1c17a(var_904ee913f7d90487) {
  self setstance("stand", 1, 1);
  var_8954ce3c68f5f734 = 0;
  var_52885f0819289ef0 = (0, 0, 0);
  points = getrandomnavpoints(var_904ee913f7d90487.origin, 128, 10, undefined, undefined, undefined, undefined, undefined, 127);

  foreach(point in points) {
    var_8954ce3c68f5f734 = utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", point);

    if(var_8954ce3c68f5f734) {
      var_52885f0819289ef0 = point;
      break;
    }
  }

  if(!var_8954ce3c68f5f734) {
    points = getrandomnavpoints(var_904ee913f7d90487.origin, 256, 10, undefined, undefined, undefined, undefined, undefined, 255);

    foreach(point in points) {
      var_8954ce3c68f5f734 = utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", point);

      if(var_8954ce3c68f5f734) {
        var_52885f0819289ef0 = point;
        break;
      }
    }
  }

  var_15fec23762b853a1 = (self.origin[0], self.origin[1], self.origin[2] + 64);
  var_e92e19deca338400 = (self.origin[0], self.origin[1], self.origin[2] + 256);
  var_f9c0cbf3f54da04d = trace::ray_trace_passed(var_15fec23762b853a1, var_e92e19deca338400, self);
  e_mover = spawn("script_model", self.origin);
  e_mover setModel("tag_origin");
  self playerlinkTo(e_mover);

  if(!var_8954ce3c68f5f734 || !var_f9c0cbf3f54da04d) {
    if(!var_8954ce3c68f5f734) {
      self unlink();
    } else {
      e_mover moveTo(var_52885f0819289ef0, 0.2, 0.1);
      wait 0.3;
    }
  } else {
    time = e_mover fake_physicslaunch(var_52885f0819289ef0, 250);
    wait time;
  }

  if(isPlayer(self)) {
    self unlink();
    thread function_7366507e747a3d34();
  }

  e_mover delete();
}

function private fake_physicslaunch(target_pos, power) {
  start_pos = self.origin;

  if(!power) {
    power = 250;
  }

  gravity = getdvarfloat(@ "bg_gravity", 0) * -1;
  dist = distance(start_pos, target_pos);
  time = dist / power;

  if(!time) {
    time = 1;
  }

  delta = target_pos - start_pos;
  drop = 0.5 * gravity * time * time;
  velocity = (delta[0] / time, delta[1] / time, (delta[2] - drop) / time);
  self movegravity(velocity, time);
  return time;
}

function private function_d904306b8bb72756() {
  self endon(#"death");
  self endon(#"hash_4d903a106d68ba76");
  self function_dc61b81ec6b63cc4(1);
  wait 10;
  self function_dc61b81ec6b63cc4(0);
}

function private function_7366507e747a3d34() {
  self endon(#"death_or_disconnect");
  wait 1;

  if(isPlayer(self) && isalive(self)) {
    var_52885f0819289ef0 = getclosestpointonnavmesh(self.origin);
    self setOrigin(var_52885f0819289ef0);

    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", self.origin)) {
      if(isDefined(self.var_5b28480c7d2cbeff)) {
        var_2ce3dc2482e72cc9 = utility::getStructArray(self.var_5b28480c7d2cbeff.target, "targetname");
        var_5fc9666ddf44b5a0 = var_2ce3dc2482e72cc9[self getentitynumber()];
        self setadditionalstreamposuntilcleared(var_5fc9666ddf44b5a0.origin);
        utility::callsharedfunc(#"zm_utility", #"hash_aa5e3e963ec5ea62", var_5fc9666ddf44b5a0.origin, var_5fc9666ddf44b5a0.angles, "teleport_out_of_map", 0, 0.25, 0, 0.25);
        self clearadditionalstreampos();
        return;
      }

      var_2ce3dc2482e72cc9 = utility::getStructArray(level.var_1552925d1fc3e4aa.target, "targetname");
      var_5fc9666ddf44b5a0 = var_2ce3dc2482e72cc9[self getentitynumber()];
      utility::callsharedfunc(#"zm_utility", #"hash_aa5e3e963ec5ea62", var_5fc9666ddf44b5a0.origin, var_5fc9666ddf44b5a0.angles, "teleport_out_of_map", 0, 0.25, 0, 0.25);
      self clearadditionalstreampos();
    }
  }
}

function private function_cdcb4590421e60c2(params, additional_params) {
  var_95296ebfef60e3c3 = additional_params.var_95296ebfef60e3c3;
  var_95296ebfef60e3c3 function_146e4078d5104641(self);
}

function private function_3f29e4e7b7291742(params) {
  self notify(#"hash_871cc77eb2e1cd6");

  if(isPlayer(params.player)) {
    function_146e4078d5104641(params.player);
  }
}

function force_ride_loom(params) {
  if(isPlayer(params.player)) {
    function_c0cff956156f364(params.player);
  }
}