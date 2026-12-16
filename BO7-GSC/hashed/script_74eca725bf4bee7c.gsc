/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74eca725bf4bee7c.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using script_7b1e082b2533e255;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;

#namespace vehicle_summoner;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");

  if(!isDefined(bundle)) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_vehicle_summoner", undefined, undefined, &begin_use);
  supers_mp::registersuperextraweapon("super_vehicle_summoner", "dirt_bike_mp");
  supers_mp::registersuperextraweapon("super_vehicle_summoner", "super_sat_blood_burner_aetherpulse");
  level callback::add(#"on_ai_killed", &function_938f8dcd925927bd);
  level callback::add(#"player_death", &function_938f8dcd925927bd);
  level callback::add(#"player_vehicle_enter", &ENTER_VEHICLE);
  level callback::add(#"player_vehicle_exit", &EXIT_VEHICLE);
}

function private begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");
  assert(isDefined(bundle), "<dev string:x24>");
  init_data();
  function_3f567b33b3d3a5db(bundle);

  if(function_8848e63a90a7de13()) {
    return spawn_vehicle();
  }

  function_999387294357da87();
  return 0;
}

function private cancel(params) {
  self notify(#"hash_796247df7f426db9");

  if(self.var_aa5b1ad67e8382a8) {
    occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self.var_aa5b1ad67e8382a8, 0);

    if(isDefined(occupants)) {
      foreach(occupant in occupants) {
        vehicle_occupancy::exit(self.var_aa5b1ad67e8382a8, undefined, occupant, undefined, 1);
      }
    }

    self.var_aa5b1ad67e8382a8 delete();
    self.var_aa5b1ad67e8382a8 = undefined;
  }

  if(self.var_55ec876aa23b7e23) {
    self.var_55ec876aa23b7e23 function_aff7ef33df65c536();
    self.var_55ec876aa23b7e23 = undefined;
  }
}

function private init_data() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");
  assert(isDefined(bundle.var_1f377d00ae0ba8aa), "<dev string:x84>");
  self.var_3ad218a44938a44e = {
    #var_c18df4ab2cf8436d: bundle.var_a105bdfe87c322f4, #var_88b48b064885aa5c: bundle.var_bfdf7b0b85914760, #var_22f5cfddb8a7fd1a: bundle.var_56122b2a3efaacda, #var_f72853afd883a8c: bundle.var_ce6c597f3eb43b4c, #var_939ac182e20cbe7c: bundle.var_c652fd63dc5b403c, #var_89deb1013f125984: bundle.var_2f74734be3cafa98, #vehicleduration: bundle.var_f2621ba7627a50ae, #var_9562450d4e201797: bundle.var_46b1606971d99e27, #var_6e245ad662b1d09a: bundle.var_36ffa7bb4bc71b9a, #var_dcff4c45efac6acd: bundle.var_467305ddd5ba625b, #var_c55e7d94cb676856: bundle.var_f4cb06becb256792, #delaytime: bundle.var_8909831655a3e58, #spawnheight: bundle.var_84b3c10a62d43dfa, #var_7d289323649cc2ec: bundle.var_1f377d00ae0ba8aa
  };
}

function private function_8848e63a90a7de13() {
  if(level.var_f303fef7aac37e7d) {
    return false;
  }

  if(!self isonground() || self isskydiving() || self isswimming() || self ishanging() || self isvehicleactive() || self isonladder()) {
    return false;
  }

  return true;
}

function private spawn_vehicle() {
  self endon(#"hash_796247df7f426db9");

  if(vehicle_spawn::can_spawn_vehicle(self.var_3ad218a44938a44e.var_7d289323649cc2ec)) {
    var_36819b40b4a7489b = vehicle::get_data(self.var_3ad218a44938a44e.var_7d289323649cc2ec);

    if(!isDefined(var_36819b40b4a7489b.vehicle) && !isDefined(var_36819b40b4a7489b.vehicleoverride)) {
      function_999387294357da87();
      return false;
    }

    var_fe716a66badfe41d = getdvarint(@ "hash_62e600f6825dd208", 0) == 1;
    var_ecf786cdad75e291 = function_a7236d0eaf9a29cf();
    var_1ba0e9af8ef199ee = var_ecf786cdad75e291;

    if(isDefined(self.var_3ad218a44938a44e.spawnheight) && var_1ba0e9af8ef199ee && var_fe716a66badfe41d) {
      var_1ba0e9af8ef199ee += (0, 0, self.var_3ad218a44938a44e.spawnheight);
    }

    if(isDefined(var_1ba0e9af8ef199ee)) {
      function_24d3756d39d209a7();
      spawn_data = spawnStruct();
      spawn_data.origin = var_1ba0e9af8ef199ee;
      spawn_data.angles = self.angles;
      spawn_data.owner = self;

      if(self.var_3ad218a44938a44e.delaytime) {
        wait self.var_3ad218a44938a44e.delaytime;
      }

      if(var_fe716a66badfe41d) {
        chute = function_b337b05d03bca170(spawn_data);
      }

      if(self.var_3ad218a44938a44e.var_939ac182e20cbe7c) {
        self playsoundevent(self.var_3ad218a44938a44e.var_939ac182e20cbe7c);
      }

      var_c48212a6de68c2d3 = vehicle::spawn(self.var_3ad218a44938a44e.var_7d289323649cc2ec, spawn_data);
      var_c48212a6de68c2d3.var_f39bb880c3d3c092 = self;
      var_c48212a6de68c2d3.var_f1c2227e07d1be4f = [];
      var_c48212a6de68c2d3.var_7f5ce6ddfce8ac62 = [];
      self.var_aa5b1ad67e8382a8 = var_c48212a6de68c2d3;

      if(var_fe716a66badfe41d) {
        chute thread function_e8149a9f7118b3bf(var_c48212a6de68c2d3, self.var_3ad218a44938a44e.var_dcff4c45efac6acd);
        chute function_950c9b18faf7d67();
        var_c48212a6de68c2d3 thread function_f2dadc090548ef87(var_ecf786cdad75e291, self.var_3ad218a44938a44e.var_6e245ad662b1d09a);
        thread function_ded3efd3c87a688c(var_ecf786cdad75e291, var_c48212a6de68c2d3, 1);
        chute thread function_e464fecf45e88d66(var_c48212a6de68c2d3);
        self.var_55ec876aa23b7e23 = chute;
      } else {
        thread function_ded3efd3c87a688c(var_ecf786cdad75e291, var_c48212a6de68c2d3, 0);
      }

      function_21740006ed4c1779();
      var_c48212a6de68c2d3.var_2f93269fa97c970d = gettime() / 1000;
      var_c48212a6de68c2d3 thread function_f064792b086e7333(self);
      var_c48212a6de68c2d3 thread function_dc0b237d388b32aa(self);
      return true;
    }
  }

  function_999387294357da87();
  return false;
}

function private function_a7236d0eaf9a29cf() {
  player_origin = self.origin + (0, 0, 20);
  forward_vector = anglesToForward(self.angles);
  spawn_position = player_origin + forward_vector * getdvarint(@ "hash_4cb8de5bd3ff566c", 125);
  var_c66fd07051d28ca7 = trace::ray_trace(player_origin, spawn_position, undefined, undefined, undefined, undefined, 1);

  if(var_c66fd07051d28ca7["normal"] != (0, 0, 0)) {
    spawn_position = function_ecb8915514dc0929(var_c66fd07051d28ca7, player_origin);
  }

  var_34f80c5693214481 = trace::ray_trace(spawn_position, spawn_position + (0, 0, 1500))["normal"];

  if(var_34f80c5693214481 == (0, 0, 0)) {
    if(function_d2b3888a244a0e96(spawn_position)) {
      return vehicle::drop_to_ground(self.var_3ad218a44938a44e.var_7d289323649cc2ec, spawn_position);
    }
  }
}

function private function_ecb8915514dc0929(var_c66fd07051d28ca7, player_origin) {
  dist = distance2d(player_origin, var_c66fd07051d28ca7["position"]);
  var_ba2f006234ab4d57 = dist / 2;
  return var_c66fd07051d28ca7["position"] + var_c66fd07051d28ca7["normal"] * var_ba2f006234ab4d57;
}

function private function_d2b3888a244a0e96(spawn_position) {
  var_1ee22348ced85e75 = utility::drop_to_ground(spawn_position);
  var_9960a3e610972cb7 = math::point_in_fov(var_1ee22348ced85e75, cos(45), 1);
  var_8cdf4d67df2a2a78 = outofbounds::ispointinoutofbounds(var_1ee22348ced85e75);
  var_ba1d21034448fc03 = utility::ispointinwater(var_1ee22348ced85e75);
  contents = physics_createcontents(["physicscontents_vehicle", "physicscontents_characterproxy"]);

  if(var_9960a3e610972cb7 && !var_8cdf4d67df2a2a78 && vehicle_spawn::function_c49e68f891a06e6f(var_1ee22348ced85e75, self.var_3ad218a44938a44e.var_7d289323649cc2ec, contents) && !var_ba1d21034448fc03) {
    return true;
  }

  return false;
}

function private function_b337b05d03bca170(spawn_data) {
  chute = spawn("script_model", spawn_data.origin);
  chute.angles = spawn_data.origin;
  chute setModel(self.var_3ad218a44938a44e.var_c55e7d94cb676856);
  return chute;
}

function private function_e8149a9f7118b3bf(vehicle, var_6d3efbfd9786e393) {
  if(!isDefined(var_6d3efbfd9786e393)) {
    assertmsg("<dev string:xb3>");
    var_6d3efbfd9786e393 = 2;
  }

  self linkTo(vehicle, "tag_origin", (0, 0, 0), (0, 0, 0));
  utility::waittill_notify_or_timeout("death", var_6d3efbfd9786e393);
  vehicle notify(#"hash_526983337744ba7b");

  if(self) {
    self unlink();
  }

  vehicle notify(#"hash_d394761b832792aa");
}

function private function_ded3efd3c87a688c(var_4e92051de0fe1e1, vehicle, var_f5b10e8f7ca73fab) {
  if(var_f5b10e8f7ca73fab) {
    self.var_aa5b1ad67e8382a8 waittill(#"hash_d394761b832792aa");
  }

  if(self.var_aa5b1ad67e8382a8) {
    if(var_f5b10e8f7ca73fab && self.var_3ad218a44938a44e.var_9562450d4e201797) {
      self.var_aa5b1ad67e8382a8 function_f2dadc090548ef87(var_4e92051de0fe1e1, self.var_3ad218a44938a44e.var_9562450d4e201797);
    }
  }

  fx_position = var_4e92051de0fe1e1;

  if(self.var_3ad218a44938a44e.var_89deb1013f125984) {
    fx_position = var_4e92051de0fe1e1 + (0, 0, self.var_3ad218a44938a44e.var_89deb1013f125984);
  }

  if(self.var_3ad218a44938a44e.var_f72853afd883a8c) {
    self playsoundevent(self.var_3ad218a44938a44e.var_f72853afd883a8c);
  }

  if(self isskydiving() || self iswingsuitdeployed() || self isparachutedeployed() || self isswimming() || vehicle::is_in_vehicle(1) || self isonladder() || player::isinlaststand(self)) {
    vehicle notify(#"hash_e67e0494c7e2208d");
    function_24d3756d39d209a7();
    return 0;
  }

  self function_b14dead5d492aa48(1);
  thread vehicle_occupancy::enter(vehicle, "driver", self, undefined, 1);
  self function_b14dead5d492aa48(0);
  vehicle.playerentered = 1;
  thread function_dab2110dd0635f7a(fx_position);
}

function private function_950c9b18faf7d67() {
  var_bbdd8f5feb7305da = animation::function_cd8b99431e720772("care_package_chute", "care_package_drop");
  utility::self_func("scriptModelPlayAnim", level.scr_anim["care_package_chute"]["care_package_drop"], undefined, 7, var_bbdd8f5feb7305da);
}

function private function_e464fecf45e88d66(vehicle) {
  self endon(#"death");
  vehicle waittill(#"hash_d394761b832792aa");
  var_4e92051de0fe1e1 = self.origin + (0, 0, 5000);
  function_f2dadc090548ef87(var_4e92051de0fe1e1, 4);
  function_aff7ef33df65c536();
}

function private function_aff7ef33df65c536() {
  self setscriptablepartstate(#"visibility", #"hide", 0);
  self delete();
}

function private function_24d3756d39d209a7() {
  if(isDefined(self.var_aa5b1ad67e8382a8)) {
    self.var_aa5b1ad67e8382a8 vehicle::explode();
  }
}

function private function_dab2110dd0635f7a(position) {
  if(utility::fxexists("vehicle_summoner_spawn_fx")) {
    playFX(utility::getfx("vehicle_summoner_spawn_fx"), position, anglesToForward(self.var_aa5b1ad67e8382a8.angles), anglestoup(self.var_aa5b1ad67e8382a8.angles));
  }
}

function private function_3f567b33b3d3a5db(bundle) {
  if(isDefined(level._effect["vehicle_summoner_spawn_fx"])) {
    return;
  }

  if(isDefined(bundle.var_15eaec6a8e65a06b)) {
    level._effect["vehicle_summoner_spawn_fx"] = loadfxasset(bundle.var_15eaec6a8e65a06b);
  }
}

function private ENTER_VEHICLE(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");

  if(isDefined(params.vehicle.var_f39bb880c3d3c092) && !arraycontains(params.vehicle.var_f1c2227e07d1be4f, params.player)) {
    if(params.player == params.vehicle.var_f39bb880c3d3c092) {
      params.player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_af46789c2b6936bc);
    } else if(!params.vehicle.var_f39bb880c3d3c092 player_utility::isenemy(params.player) && !arraycontains(params.vehicle.var_7f5ce6ddfce8ac62, params.player)) {
      if(!isDefined(params.vehicle.var_7f5ce6ddfce8ac62)) {
        params.vehicle.var_7f5ce6ddfce8ac62 = [];
      }

      params.vehicle.var_7f5ce6ddfce8ac62[params.vehicle.var_7f5ce6ddfce8ac62.size] = params.player;
      params.vehicle.var_f39bb880c3d3c092 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_b771af07d46d71e2);
    }

    if(!isDefined(params.vehicle.var_f1c2227e07d1be4f)) {
      params.vehicle.var_f1c2227e07d1be4f = [];
    }

    params.vehicle.var_f1c2227e07d1be4f[params.vehicle.var_f1c2227e07d1be4f.size] = params.player;
    params.player callback::callback("super_vehicle_summoner_enter_passenger", {
      #vehicle: params.vehicle
    });
  }
}

function private EXIT_VEHICLE(params) {
  if(isDefined(params.vehicle.var_f39bb880c3d3c092) && arraycontains(params.vehicle.var_f1c2227e07d1be4f, params.player)) {
    params.vehicle.var_f1c2227e07d1be4f = arrayremove(params.vehicle.var_f1c2227e07d1be4f, params.player);
    params.player callback::callback("super_vehicle_summoner_exit_passenger", {
      #vehicle: params.vehicle
    });
  }
}

function private function_938f8dcd925927bd(params) {
  if(!isDefined(params.victim)) {
    return;
  }

  attacker = params.attacker ?? params.eattacker;
  inflictor = params.inflictor ?? params.einflictor;

  if(!isDefined(attacker) && !isDefined(inflictor)) {
    return;
  }

  if(isPlayer(attacker) && attacker player_utility::isenemy(params.victim) && isDefined(inflictor.var_f1c2227e07d1be4f) && arraycontains(inflictor.var_f1c2227e07d1be4f, attacker)) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");

    if(attacker.var_aa5b1ad67e8382a8 == inflictor) {
      attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_265b0031114c6fa8);
      return;
    }

    if(!inflictor.var_f39bb880c3d3c092 player_utility::isenemy(attacker)) {
      inflictor.var_f39bb880c3d3c092 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_a74fe1db02065693);
    }
  }
}

function private function_dc0b237d388b32aa(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self waittill(#"hash_e67e0494c7e2208d");
  player thread supers_mp::superusefinished(undefined, undefined, undefined, 1, undefined, undefined, #"tactical");

  if(player.var_3ad218a44938a44e.var_22f5cfddb8a7fd1a) {
    player playsoundevent(player.var_3ad218a44938a44e.var_22f5cfddb8a7fd1a);
  }
}

function private function_f064792b086e7333(player) {
  level endon(#"game_ended");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vehicle_summoner");

  if(!bundle.var_8b9eade13fbfb044) {
    return;
  }

  waitframe();

  if(player && !player callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    player callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  self waittill(#"death");

  if(player && player callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    player callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_21740006ed4c1779() {
  if(isDefined(self.var_f6ce3f6c3c2ead86.bundle.var_31b3947af6712f08)) {
    self.var_aa5b1ad67e8382a8.health = int(self.var_aa5b1ad67e8382a8.health * self.var_f6ce3f6c3c2ead86.bundle.var_31b3947af6712f08);
  }
}

function private function_999387294357da87() {
  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/VEHICLE_SUMMONER_CANNOT_USE");
  }
}

function private function_f2dadc090548ef87(var_f1202df822675b7c, var_6a802d00fef30e24) {
  self endon(#"hash_526983337744ba7b");
  self endon(#"death");

  if(!isDefined(var_6a802d00fef30e24)) {
    self.origin = var_f1202df822675b7c;
    return;
  }

  var_75fbb8c94bed04ed = 0;
  var_ca9fe654e96763bb = 0;
  origin_position = self.origin;

  while(var_ca9fe654e96763bb < 1) {
    var_ca9fe654e96763bb = clamp(var_75fbb8c94bed04ed / var_6a802d00fef30e24, 0, 1);
    new_position = vectorlerp(origin_position, var_f1202df822675b7c, var_ca9fe654e96763bb);
    self.origin = new_position;
    var_75fbb8c94bed04ed += level.framedurationseconds;
    waitframe();
  }
}