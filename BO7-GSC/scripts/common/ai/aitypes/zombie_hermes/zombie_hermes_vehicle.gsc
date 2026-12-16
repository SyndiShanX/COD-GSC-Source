/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_vehicle.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;

#namespace namespace_634706d56e26442c;

function function_b963907716ab4fd() {
  foreach(player in level.players) {
    function_71c1b85766dfe6a0(player);
  }

  callback::add(#"player_connect", &function_a0aa6c923788a654);
  callback::add(#"player_vehicle_exit", &function_d1fdc2dc13c7220e);
  level callback::add(#"player_damaged", &function_1ae97ed0f5c61e30);
}

function function_bee380dc920275a9() {
  function_3f5e92f5d7efa3ec("hermes_script_brushmodel");
  function_3f5e92f5d7efa3ec("hermes_vehicle_script_brushmodel");
  utility::callsharedfunc(#"vehicle", #"hash_d619f6815b2b6782", &function_fb7051f02b736e79);
  thread function_50b4b1ce4c8e5562();
  thread function_a7e50f54e8ae473c();

  function_72d0a2d25adc068d();
}

function function_3b675e9a0c959e1d(var_cdca89bc3ffd7e2c, vehicle, dmg_struct) {
  var_e4f16a5e1bf3498a = 1;
  var_e0dbf04e31b92c3c = vehicle vehicle_getspeed() > 25;
  var_17c0464370153965 = vehicle isboosting();
  var_7ed585082334f46c = var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin_fast");

  if(var_e0dbf04e31b92c3c) {
    var_e4f16a5e1bf3498a = 150 * var_cdca89bc3ffd7e2c.var_69406e4f2cb0fc30;

    if(var_17c0464370153965) {
      var_e4f16a5e1bf3498a *= 1.4;
    }

    if(dmg_struct.metabonename && namespace_1f09b8ce1a35ed60::function_579ea20e41126f88(dmg_struct.metabonename)) {
      var_e4f16a5e1bf3498a *= 1.5;
      dmg_struct.var_4f9d5587bf9a2b1e = 1;
    }

    if(dmg_struct.metabonename && namespace_1f09b8ce1a35ed60::function_343158931a6545a6(dmg_struct.metabonename)) {
      var_e4f16a5e1bf3498a *= 2.85;
      dmg_struct.biscritical = 1;
    }

    var_fdc5e4472f1e2a76 = getplayersinradius(var_cdca89bc3ffd7e2c.origin, 3000);

    if(var_fdc5e4472f1e2a76 && var_fdc5e4472f1e2a76.size > 1) {
      var_93c867f111ae739d = var_fdc5e4472f1e2a76.size - 1;
      var_e4f16a5e1bf3498a *= 1 + var_93c867f111ae739d * 0.5;
    }

    if(vehicle utility::ent_flag("aetheric_energy_imbued")) {
      var_e4f16a5e1bf3498a *= 1.1;
    }
  }

  all_occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

  foreach(occupant in all_occupants) {
    function_83bb63594df2b595(occupant, undefined, 0);
  }

  var_226b73c98cfbac52 = vectorNormalize(vehicle vehicle_getvelocity());
  var_c94efb3a5dffadba = var_cdca89bc3ffd7e2c.origin - vehicle.origin;
  var_990a3f100149493e = var_cdca89bc3ffd7e2c.var_6bb79406062b039e;
  var_2efecaefbcb1d611 = var_c94efb3a5dffadba[2] > 50;
  var_df814321779f1968 = undefined;
  var_c2a44a63fab14706 = getdvarfloat(@ "hash_6bbe78f5cccd6d18", 0.1);

  if(!var_e0dbf04e31b92c3c) {
    var_c2a44a63fab14706 *= 0.5;
  }

  var_df814321779f1968 = var_c94efb3a5dffadba * var_c2a44a63fab14706;
  var_3d99bce641604341 = math::function_84e592007021cc09(var_226b73c98cfbac52, var_c94efb3a5dffadba) ? -1 : 1;
  var_ccef547c2a805104 = vectorcross(var_c94efb3a5dffadba, (0, 0, var_3d99bce641604341));

  if(var_17c0464370153965 && !var_7ed585082334f46c) {
    var_2076b6add47a008e = getdvarfloat(@ "hash_39f3233b2fc6c1cc", 0.025);
    var_df814321779f1968 = var_c94efb3a5dffadba * var_2076b6add47a008e + var_c94efb3a5dffadba * var_c2a44a63fab14706 * 0.75;
  }

  var_df814321779f1968 = math::function_235fe1fdb403e4b2(var_df814321779f1968, 40);
  var_b2766e3c6d6d74d = getdvarfloat(@ "hash_beb95e293475908b", 190);
  var_2c659a2d1681e2ee = 2;
  var_f591aa042b547daa = (0, 0, 0);
  var_f591aa042b547daa = utility::flat_origin(var_c94efb3a5dffadba * -1);

  if(lengthsquared(var_f591aa042b547daa) > 1) {
    var_f591aa042b547daa = math::function_235fe1fdb403e4b2(var_f591aa042b547daa, getdvarfloat(@ "hash_674757fae4b47572", -45));
  }

  if(var_7ed585082334f46c) {
    var_2c659a2d1681e2ee += 2;
  }

  if(var_2efecaefbcb1d611) {
    var_b2766e3c6d6d74d = 0;
  }

  for(var_11b5c23a52e311fd = 0; var_11b5c23a52e311fd < var_2c659a2d1681e2ee; var_11b5c23a52e311fd++) {
    if(var_f591aa042b547daa != (0, 0, 0)) {
      vehicle vehphys_impulse(var_f591aa042b547daa, var_b2766e3c6d6d74d, 1);
    }
  }

  dmg_struct.vpoint = function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle);
  var_32f7de2074a3b35 = vehicle getcentroid() + anglesToForward(vehicle.angles) * 30;
  var_819900377c0b9478 = coordtransformtranspose(dmg_struct.vpoint, vehicle.origin, vehicle.angles);
  var_25ef6d069ed29105 = coordtransformtranspose(var_32f7de2074a3b35, vehicle.origin, vehicle.angles);
  var_1b09382b4ca154ee = vehicle getboundsmidpoint();
  var_1642e60a13650895 = vehicle getboundshalfsize();
  var_93b12fd34ffa4e44 = math::function_1243a6cc6a030f2a(var_819900377c0b9478, var_1b09382b4ca154ee, var_1642e60a13650895, vehicle.angles);
  thread function_8c14316ecb4425fe(var_cdca89bc3ffd7e2c, vehicle, var_f591aa042b547daa, var_b2766e3c6d6d74d, var_e0dbf04e31b92c3c, var_17c0464370153965, var_7ed585082334f46c, var_df814321779f1968, dmg_struct);
  thread function_df6d74a07cd9e01a(var_cdca89bc3ffd7e2c, vehicle, var_e0dbf04e31b92c3c);
  thread function_a86a75cd9f6978d0(var_cdca89bc3ffd7e2c, vehicle);
  rumble = var_17c0464370153965 || var_e0dbf04e31b92c3c ? "heavy_1s" : "light_1s";
  var_1488d5b0b0d8e0ea = var_17c0464370153965 || var_e0dbf04e31b92c3c ? 0.4 : 0.2;
  all_occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

  foreach(occupant in all_occupants) {
    if(isPlayer(occupant)) {
      occupant playRumbleOnEntity(rumble);
      occupant earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.6, function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle), 1000);

      if(occupant.vehicle && occupant isinvehicleleanout()) {
        var_862c0945edafb25a = distance(occupant getEye(), dmg_struct.vpoint);

        if(var_862c0945edafb25a < getdvarfloat(@ "hash_dbcb08dd085d6161", 180)) {
          occupant dodamage(100, dmg_struct.vpoint, var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c, "MOD_IMPACT");
          occupant function_489f17e5a9fe932a();
        }

        if(function_d0af3b3dd125072e()) {
          line(occupant getEye(), dmg_struct.vpoint, (1, 0.2, 0.3));
          print3d(averagepoint([occupant getEye(), dmg_struct.vpoint]), "<dev string:x24>" + var_862c0945edafb25a, (1, 0.2, 0.3));
        }
      }
    }
  }

  earthquake(var_1488d5b0b0d8e0ea, 0.6, function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle), 600);
  vehicle notify(#"vehicle_collides_hermes");

  if(var_17c0464370153965) {
    var_cdca89bc3ffd7e2c.var_a1b7a38728db98eb = gettime();
  }

  var_c6f34f8479e667d2 = 2000;
  vehicle dodamage(var_c6f34f8479e667d2, var_cdca89bc3ffd7e2c.origin, var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c, "MOD_IMPACT");

  if(function_d0af3b3dd125072e()) {
    line(vehicle.origin, vehicle.origin + var_f591aa042b547daa, (1, 0, 0.5));
    var_6e5f6cfab653af = (!var_e0dbf04e31b92c3c ? "<dev string:x33>" : "<dev string:x45>") + (var_2efecaefbcb1d611 ? "<dev string:x46>" : "<dev string:x45>");
    print3d(vehicle.origin + var_f591aa042b547daa, "<dev string:x52>" + var_b2766e3c6d6d74d + "<dev string:x6b>" + var_6e5f6cfab653af, (1, 0, 0.5));
    line(var_cdca89bc3ffd7e2c.origin, var_cdca89bc3ffd7e2c.origin + var_cdca89bc3ffd7e2c.var_6bb79406062b039e, (0.3, 1, 0.5));
    print3d(var_cdca89bc3ffd7e2c.origin + var_cdca89bc3ffd7e2c.var_6bb79406062b039e, "<dev string:x6d>", (0.3, 1, 0.5));
  }

  return var_e4f16a5e1bf3498a;
}

function function_183caf1fd798f962(dmg_struct) {
  if(!dmg_struct.eattacker.vehicletype) {
    return 0;
  }

  if(!arraycontains(["MOD_CRUSH"], dmg_struct.smeansofdeath)) {
    return 0;
  }

  vehicle = dmg_struct.eattacker;
  var_cdca89bc3ffd7e2c = self;
  var_c4e64499999d2417 = math::function_1243a6cc6a030f2a(vehicle getcentroid(), var_cdca89bc3ffd7e2c getcentroid(), var_cdca89bc3ffd7e2c getboundshalfsize(), var_cdca89bc3ffd7e2c.angles);
  var_c8a4d880c99d3ed7 = math::function_1243a6cc6a030f2a(var_c4e64499999d2417, vehicle getcentroid(), vehicle getboundshalfsize(), vehicle.angles);
  var_f1b807e36f506e21 = distance2d(var_c8a4d880c99d3ed7, var_c4e64499999d2417);
  result = 0;

  if(var_f1b807e36f506e21 < getdvarfloat(@ "hash_1cc0ef72f34e9725", 100)) {
    result = 1;
  }

  if(function_d0af3b3dd125072e()) {
    col = result ? (0, 1, 0) : (0.4, 0.6, 0);
    utility::draw_entity_bounds(vehicle, level.framedurationseconds, col);
    line(var_c8a4d880c99d3ed7, var_c4e64499999d2417, col);
    print3d(averagepoint([var_c4e64499999d2417, var_c8a4d880c99d3ed7]), "<dev string:x7c>" + var_f1b807e36f506e21, col);
  }

  return result;
}

function private function_fb7051f02b736e79(dmg_struct) {
  if(!isai(dmg_struct.attacker) || dmg_struct.attacker.subclass != "zombie_hermes") {
    return dmg_struct.damage;
  }

  if(dmg_struct.inflictor.classname == "rocket") {
    var_8d8054f97afac594 = dmg_struct.meansofdeath == "MOD_PROJECTILE_SPLASH";

    if(!utility::ent_flag("hermes_missile_impulse_launched")) {
      var_d9a6c2a81cc45c6a = dmg_struct.inflictor.angles;

      if(var_8d8054f97afac594) {
        var_d9a6c2a81cc45c6a = vectortoangles(self getcentroid() - dmg_struct.point);
      }

      var_b317db1338c99c4 = var_d9a6c2a81cc45c6a;
      var_d9a6c2a81cc45c6a = (clamp(var_d9a6c2a81cc45c6a[0], -40, 40), var_d9a6c2a81cc45c6a[1], var_d9a6c2a81cc45c6a[2]);
      var_9fa5cc2d6ab075e4 = anglestoright(var_d9a6c2a81cc45c6a) * utility::array_random([-1, 1]);
      force = getdvarfloat(@ "hash_8f8690381d7e4591", 90);

      if(var_8d8054f97afac594) {
        force = int(force * 0);
      } else {
        self vehphys_impulse(var_9fa5cc2d6ab075e4, force, 1);
        self vehphys_impulse(var_9fa5cc2d6ab075e4, force, 1);
        self vehphys_impulse(var_9fa5cc2d6ab075e4, force, 1);
        self vehphys_impulse(var_9fa5cc2d6ab075e4 * -1, force * 0.25, 0);
      }

      logstring("Hermes Missile Impulse Vector: " + var_9fa5cc2d6ab075e4 + " - Preclamped Impulse Angles: " + var_b317db1338c99c4);
      var_b99b620b858cb1c5 = 1;

      if(!var_8d8054f97afac594) {
        dmg_struct.damage *= getdvarfloat(@ "hash_a6d7262cfea2b7fc", 26);
        var_b99b620b858cb1c5 *= 0.192;
        utility::ent_flag_set("hermes_missile_impulse_launched");
        thread utility::ent_flag_clear_delayed("hermes_missile_impulse_launched", 3);
      } else {
        dmg_struct.damage *= getdvarfloat(@ "hash_166c0bc4c4460de4", 3.6);
        var_b99b620b858cb1c5 *= 0.83;
        dmg_struct.meansofdeath = "MOD_IMPACT";
      }

      occupants = vehicle_occupancy::get_all_occupants(self, 0);

      foreach(occupant in occupants) {
        occupant.var_da9b6be11a3d40b6 = 1;
        occupant dodamage(int(dmg_struct.damage * var_b99b620b858cb1c5), dmg_struct.point, dmg_struct.attacker, dmg_struct.inflictor, dmg_struct.meansofdeath);
        occupant.var_da9b6be11a3d40b6 = undefined;
      }

      if(utility::ent_flag("vehicle_collision_missile_protection")) {
        dmg_struct.damage *= dmg_struct.attacker.var_45dd78b65ba72097 ?? 0.5;
      }

      if(dmg_struct.attacker.var_f290c89ef95473b8 && self.var_e2c27eded7998a2c && !utility::time_has_passed(self.var_e2c27eded7998a2c, 5)) {
        dmg_struct.damage *= 0.25;
      }
    }
  } else if(dmg_struct.meansofdeath == "MOD_PROJECTILE") {
    dmg_struct.damage = getdvarfloat(@ "hash_220df6c1cea4495d", 500);

    if(self.var_e2c27eded7998a2c && !utility::time_has_passed(self.var_e2c27eded7998a2c, 5)) {
      dmg_struct.damage *= 0.25;
    }
  }

  if(dmg_struct.attacker.var_c036c75be54bf29f) {
    dmg_struct.damage *= dmg_struct.attacker.var_c036c75be54bf29f;
  }

  dmg_struct.damage = int(max(min(self.health - 50, dmg_struct.damage), 0));
  return dmg_struct.damage;
}

function private function_50b4b1ce4c8e5562() {
  self endon(#"death");

  while(true) {
    var_4a0533dc220b1c97 = vehicle_getarrayinradius(self.origin, 2000);

    foreach(vehicle in var_4a0533dc220b1c97) {
      if(!vehicle vehicle_isphysveh()) {
        vehicle function_619f21cecfa2ceee("<dev string:x87>");

        continue;
      }

      vehicle thread function_a1e4a1f967e237bd(vehicle);

      if(!vehicle vehicle_isonground()) {
        vehicle function_619f21cecfa2ceee("<dev string:x9b>");

        continue;
      }

      if(angleclamp180(vehicle.angles[0]) > -10) {
        vehicle function_619f21cecfa2ceee("<dev string:xa9>" + angleclamp180(vehicle.angles[0]));

        continue;
      }

      var_67201f1c3d36a958 = vectornormalize2(vehicle vehicle_getvelocity());
      var_f2c7c6d538b4d3ea = vectordot(vectornormalize2(self.origin - vehicle.origin), var_67201f1c3d36a958);

      if(var_f2c7c6d538b4d3ea < 0.93) {
        vehicle function_619f21cecfa2ceee("<dev string:xba>" + var_f2c7c6d538b4d3ea);

        continue;
      }

      var_4c9c337d6d4882c5 = vectordot(vectornormalize2(self.var_59318df1b0262376 - vehicle.origin), var_67201f1c3d36a958);

      if(var_4c9c337d6d4882c5 < 0.9) {
        vehicle function_619f21cecfa2ceee("<dev string:xd5>" + var_f2c7c6d538b4d3ea);

        continue;
      }

      if(vehicle vehicle_getspeed() < 5) {
        vehicle function_619f21cecfa2ceee("<dev string:xfd>" + vehicle vehicle_getspeed());

        continue;
      }

      var_e4e47cbe7913775e = distance2d(self.origin, vehicle.origin);

      if(var_e4e47cbe7913775e > 800) {
        vehicle function_619f21cecfa2ceee("<dev string:x10e>" + var_e4e47cbe7913775e);

        continue;
      }

      if(gettime() < vehicle.var_1a6a77103388069b) {
        vehicle function_619f21cecfa2ceee("<dev string:x127>" + gettime() - vehicle.var_1a6a77103388069b);

        continue;
      }

      if(!self.var_97c3df14b06d14ca || utility::time_has_passed(self.var_97c3df14b06d14ca, 0.25)) {
        vehicle function_619f21cecfa2ceee("<dev string:x135>");

        continue;
      }

      time = getdvarfloat(@ "hash_c09fc1200f4cee39", 2);
      speed_boost = int(getdvarfloat(@ "hash_bc1e30ac54627799", 100));
      var_32f7de2074a3b35 = vehicle getcentroid() + anglesToForward(vehicle.angles) * 50;
      var_25ef6d069ed29105 = coordtransformtranspose(var_32f7de2074a3b35, vehicle.origin, vehicle.angles);
      vehicle vehphys_force((getdvarfloat(@ "hash_dc813ae7196035e1", 500000), 0, -1 * getdvarfloat(@ "hash_ccdda0894b61d088", 0)), var_25ef6d069ed29105, getdvarfloat(@ "hash_1574ca273398eeac", 1));

      if(function_d0af3b3dd125072e()) {
        function_619f21cecfa2ceee("<dev string:x14e>" + var_f2c7c6d538b4d3ea + "<dev string:x169>" + var_4c9c337d6d4882c5, (0, 1, 0));
      }

      vehicle thread function_ca31687c85dacbb1(vehicle, speed_boost, time);
      level callback::callback("hermes_vehicle_modified", {
        #vehicle: vehicle
      });
      vehicle.var_1a6a77103388069b = gettime() + getdvarfloat(@ "hash_69844f82eeec2f0f", 2000);
    }

    waitframe();
  }
}

function private function_a7e50f54e8ae473c() {
  self endon(#"death");
  radius = 400;

  while(true) {
    var_4a0533dc220b1c97 = vehicle_getarrayinradius(self.origin, radius);

    foreach(vehicle in var_4a0533dc220b1c97) {
      players = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

      foreach(player in players) {
        if(!player utility::ent_flag("hermes_vehicle_shake")) {
          player utility::ent_flag_set("hermes_vehicle_shake");
          player thread utility::ent_flag_clear_delayed("hermes_vehicle_shake", 1);
          player earthquakeforplayer(0.2, 1, self.origin, radius * 2);
          player playrumbleonpositionforclient("light_1s", self.origin);
        }
      }
    }

    waitframe();
  }
}

function private function_a1e4a1f967e237bd(vehicle) {
  vehicle endon(#"death");

  if(vehicle utility::ent_flag("hermes_monitoring_collisions")) {
    return;
  }

  vehicle utility::ent_flag_set("hermes_monitoring_collisions");

  while(true) {
    vehicle waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent, collzone);

    if(ent && ent.targetname == "hermes_vehicle_script_brushmodel") {
      ent notsolid();

      while(true) {
        dist2d = distance2d(ent.origin, vehicle.origin);

        if(dist2d > 500) {
          if(function_d0af3b3dd125072e()) {
            print3d(ent.origin, "<dev string:x17d>", (1, 0.2, 0.2));
          }

          break;
        }

        waitframe();
      }

      ent solid();
    }
  }
}

function private function_ca31687c85dacbb1(vehicle, speed_boost, time) {
  vehicle endon(#"death");
  var_7cddadbe0195d28b = vehicle vehicle_gettopspeedforward();
  var_433b39112f3e7d60 = int(var_7cddadbe0195d28b + speed_boost);
  vehicle.var_68c6a01ce741b3f8 = 1;
  vehicle vehicle_settopspeedforward(var_433b39112f3e7d60);
  vehicle utility::waittill_notify_or_timeout("vehicle_collides_hermes", time);
  vehicle notify(#"hash_7e2220d729fcacbd");
  vehicle.var_68c6a01ce741b3f8 = 0;
  var_8b6b1e531818c4ff = vehicle vehicle_gettopspeedforward();

  if(var_8b6b1e531818c4ff > speed_boost) {
    vehicle vehicle_settopspeedforward(int(var_8b6b1e531818c4ff - speed_boost));
  }

  if(function_d0af3b3dd125072e()) {
    function_619f21cecfa2ceee("<dev string:x196>", (0.5, 0.2, 0));
  }
}

function private function_8c14316ecb4425fe(var_cdca89bc3ffd7e2c, vehicle, var_f591aa042b547daa, var_b2766e3c6d6d74d, var_e0dbf04e31b92c3c, var_17c0464370153965, var_7ed585082334f46c, var_df814321779f1968, dmg_struct) {
  vehicle endon(#"death");
  wait getdvarfloat(@ "hash_8e8f13abeab3d31c", 0.1);
  thread function_56337bdeece45a8e(var_cdca89bc3ffd7e2c, vehicle, var_e0dbf04e31b92c3c, var_17c0464370153965, dmg_struct);
  var_b2766e3c6d6d74d = getdvarfloat(@ "hash_aa1a788606ffb2b1", 255);
  var_f591aa042b547daa = utility::flat_origin(var_f591aa042b547daa);
  var_f591aa042b547daa = math::function_235fe1fdb403e4b2(var_f591aa042b547daa, getdvarfloat(@ "hash_3da6822c48d29b58", 1));
  var_2c659a2d1681e2ee = getdvarint(@ "hash_83b99570abcc7037", 0);

  if(var_7ed585082334f46c) {
    var_2c659a2d1681e2ee += 3;
  }

  if(var_17c0464370153965) {
    var_2c659a2d1681e2ee += 0;
  }

  for(var_11b5c23a52e311fd = 0; var_11b5c23a52e311fd < var_2c659a2d1681e2ee; var_11b5c23a52e311fd++) {
    if(var_f591aa042b547daa != (0, 0, 0)) {
      vehicle vehphys_impulse(var_f591aa042b547daa, var_b2766e3c6d6d74d, 1);
    }
  }

  if(var_df814321779f1968) {
    var_cdca89bc3ffd7e2c.var_6bb79406062b039e = var_df814321779f1968;
  }

  var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_pushback_recently");
  var_cdca89bc3ffd7e2c thread utility::ent_flag_clear_delayed("hermes_pushback_recently", 1.5);
}

function private function_e0b41caf654c3cc5(var_f870f618524229fc, targetname) {
  self endon(#"death");

  while(true) {
    var_b44147cf877e9402 = var_f870f618524229fc.health;
    var_f870f618524229fc waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, attachtagname, partname, dflags, objweapon, origin, angles, normal, einflictor, time);

    if(smeansofdeath == "MOD_CRUSH") {
      if(targetname != "hermes_vehicle_script_brushmodel") {
        var_f870f618524229fc.health = var_b44147cf877e9402;
        continue;
      }

      idamage = 200;
    }

    self dodamage(idamage, damagelocation, eattacker, einflictor, smeansofdeath, objweapon, "torso_upper", undefined, dflags);
    var_f870f618524229fc.health = var_b44147cf877e9402;
  }
}

function private function_83bb63594df2b595(player, var_cdca89bc3ffd7e2c, lockon) {
  if(getdvarint(@ "hermes_vehicle_lock_on", 1) <= 0) {
    return;
  }

  vehicle = player.vehicle;

  if(!vehicle) {
    return;
  }

  if(vehicle.occupants.size <= 0) {
    return;
  }

  if(lockon) {
    if(!var_cdca89bc3ffd7e2c) {
      return;
    }

    player function_2c809dbea97c1579(var_cdca89bc3ffd7e2c);
    player utility::ent_flag_set("hermes_camera_locked_on");
    player utility::ent_flag_set("hermes_camera_locked_off_disabled");
    player thread utility::ent_flag_clear_delayed("hermes_camera_locked_off_disabled", 0.25);
    return;
  }

  player function_2c809dbea97c1579();
  player utility::ent_flag_clear("hermes_camera_locked_on");
}

function private function_3b32534d6bc6f915(player) {
  if(!player.vehicle) {
    return;
  }

  var_9d95808a92fa840f = player utility::ent_flag("hermes_camera_locked_on");

  if(!var_9d95808a92fa840f) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(player.origin, undefined, "zombie_hermes", 4000);
    function_83bb63594df2b595(player, var_cdca89bc3ffd7e2c, 1);
    return;
  }

  function_83bb63594df2b595(player, undefined, 0);
}

function private function_71c1b85766dfe6a0(player) {
  player notifyonplayercommand("hermes_vehicle_lock_on", "+speed_throw");
  player notifyonplayercommand("hermes_vehicle_lock_off", "-speed_throw");
  level thread function_2b0860c32e57f0ae(player);
  level thread function_fb3aa53eeb406350(player);
  level thread function_54d2198d0214b015(player);
}

function private function_2b0860c32e57f0ae(player) {
  while(player) {
    player waittill(#"hermes_vehicle_lock_on");

    if(player) {
      var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(player.origin, undefined, "zombie_hermes", 4000);

      if(var_cdca89bc3ffd7e2c) {
        function_83bb63594df2b595(player, var_cdca89bc3ffd7e2c, 1);
      }
    }
  }
}

function private function_fb3aa53eeb406350(player) {
  while(player) {
    player waittill(#"hermes_vehicle_lock_off");

    if(player) {
      player utility::function_adae3a467e19ce3("hermes_camera_locked_off_disabled");
      function_83bb63594df2b595(player, undefined, 0);
    }
  }
}

function private function_54d2198d0214b015(player) {
  var_e81dabb532b35dfb = 1;
  var_4fc9a6101bbe709d = 0;

  while(player) {
    if(!player.vehicle) {
      waitframe();
      continue;
    }

    if(!player usinggamepad()) {
      waitframe();
      continue;
    }

    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(player.origin, undefined, "zombie_hermes", 4000);

    if(!var_cdca89bc3ffd7e2c) {
      waitframe();
      continue;
    }

    if(!player jumpbuttonPressed()) {
      var_e81dabb532b35dfb = 1;
    }

    if(player jumpbuttonPressed() && var_e81dabb532b35dfb) {
      if(!player utility::ent_flag("hermes_camera_locked_on")) {
        function_83bb63594df2b595(player, var_cdca89bc3ffd7e2c, 1);
        var_e81dabb532b35dfb = 0;
      } else {
        function_83bb63594df2b595(player, undefined, 0);
        var_e81dabb532b35dfb = 0;
      }

      waitframe();
      continue;
    }

    var_763044ff7d642433 = player getyawmove();

    if(var_763044ff7d642433 != 0 || var_4fc9a6101bbe709d != 0) {
      if(player utility::ent_flag("hermes_camera_locked_on")) {
        if(abs(var_763044ff7d642433) >= 0.1) {
          function_83bb63594df2b595(player, undefined, 0);
        }
      }
    }

    var_4fc9a6101bbe709d = var_763044ff7d642433;
    waitframe();
  }
}

function private function_a0aa6c923788a654(params) {
  if(!isbot(self)) {
    function_71c1b85766dfe6a0(self);
  }
}

function private function_d1fdc2dc13c7220e(params) {
  function_83bb63594df2b595(self, undefined, 0);
  utility::ent_flag_set("hermes_exit_vehicle_recently");
  thread utility::ent_flag_clear_delayed("hermes_exit_vehicle_recently", 2);
}

function private function_8923afeed1f6b54d(var_cdca89bc3ffd7e2c, var_f870f618524229fc, targetname, offset) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_cdca89bc3ffd7e2c endon(#"fake_death");
  var_cdca89bc3ffd7e2c notify("brushmodel_update_position_" + targetname);
  var_cdca89bc3ffd7e2c endon("brushmodel_update_position_" + targetname);

  while(true) {
    if(!isDefined(var_f870f618524229fc)) {
      assertmsg("<dev string:x1a4>");
      return;
    }

    z_offset = offset[2];
    var_2ddb59ff27b97b24 = anglestoup(var_cdca89bc3ffd7e2c.angles) * z_offset;
    var_f870f618524229fc.origin = var_cdca89bc3ffd7e2c.origin + var_2ddb59ff27b97b24;

    if(targetname != "hermes_vehicle_script_brushmodel") {
      var_f870f618524229fc.angles = var_cdca89bc3ffd7e2c.angles;
    }

    waitframe();
  }
}

function private function_3f5e92f5d7efa3ec(targetname) {
  var_a296c67ce781657d = getEntArray(targetname, "targetname");
  var_f870f618524229fc = isarray(var_a296c67ce781657d) ? var_a296c67ce781657d[0] : undefined;

  if(isDefined(var_f870f618524229fc)) {
    self.var_2c7b11c81a3ee3b5[targetname] = var_f870f618524229fc;

    if(!isDefined(level.var_b5572645bd2e3f88)) {
      level.var_b5572645bd2e3f88 = var_f870f618524229fc.origin;
    }

    var_f870f618524229fc.origin = (0, 0, 0);
    var_f870f618524229fc.health = 1000000;
    offset = (0, 0, getdvarfloat(@ "hash_5a5901704a8d06f1", 300));

    if(targetname == "hermes_vehicle_script_brushmodel") {
      offset = (0, 0, getdvarfloat(@ "hash_ae764eea725beb7a", 200));
    }

    var_f870f618524229fc setCanDamage(1);
    var_f870f618524229fc solid();
    thread function_e0b41caf654c3cc5(var_f870f618524229fc, targetname);
    level thread function_8923afeed1f6b54d(self, var_f870f618524229fc, targetname, offset);
    var_f870f618524229fc.owner = self;
    thread utility::thread_on_notify_no_endon_death("death", &function_d02b178381a4cd93, var_f870f618524229fc);
    thread utility::thread_on_notify_no_endon_death("fake_death", &function_d02b178381a4cd93, var_f870f618524229fc);
  }
}

function private function_d02b178381a4cd93() {
  assert(isDefined(level.var_b5572645bd2e3f88));
  self unlink();
  self.origin = level.var_b5572645bd2e3f88;
}

function private function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle) {
  var_c8a4d880c99d3ed7 = math::function_1243a6cc6a030f2a(var_cdca89bc3ffd7e2c getcentroid(), vehicle getcentroid(), vehicle getboundshalfsize(), vehicle.angles);
  var_c4e64499999d2417 = math::function_1243a6cc6a030f2a(vehicle getcentroid(), var_cdca89bc3ffd7e2c getcentroid(), var_cdca89bc3ffd7e2c getboundshalfsize(), var_cdca89bc3ffd7e2c.angles);
  var_c4e64499999d2417 = (var_c4e64499999d2417[0], var_c4e64499999d2417[1], var_cdca89bc3ffd7e2c getcentroid()[2]);
  impact_point = averagepoint([var_c4e64499999d2417, var_c8a4d880c99d3ed7]);

  if(function_d0af3b3dd125072e()) {
    sphere(impact_point, 15, (1, 0, 0));
    print3d(impact_point, "<dev string:x1c4>", (1, 0, 0));
    line(var_c4e64499999d2417, var_c8a4d880c99d3ed7, (1, 0, 0));
    line(var_c4e64499999d2417, var_cdca89bc3ffd7e2c getcentroid(), (1, 0, 0), 0.3);
    line(var_c8a4d880c99d3ed7, vehicle getcentroid(), (1, 0, 0), 0.3);
  }

  return impact_point;
}

function private function_df6d74a07cd9e01a(var_cdca89bc3ffd7e2c, vehicle, var_88839c319e8d83bd) {
  var_6362e47b38b48b6d = var_cdca89bc3ffd7e2c.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_21d5352af4a1a4b;

  if(!isDefined(var_6362e47b38b48b6d)) {
    return;
  }

  impact_point = function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle);
  var_5fdc62aa5cc96996 = spawnscriptable(var_6362e47b38b48b6d, impact_point, (0, 0, 0));

  if(!isDefined(var_5fdc62aa5cc96996)) {
    return;
  }

  state = "explode_small";

  if(vehicle utility::ent_flag("aetheric_energy_imbued")) {
    state = "explode_aetheric_energy";
  } else if(vehicle isboosting()) {
    state = "explode_boost";
  } else if(var_88839c319e8d83bd) {
    state = "explode_large";
  }

  var_5fdc62aa5cc96996 utility::function_7c10ea82c1e305b8("base", state);
  wait 5;

  if(isDefined(var_5fdc62aa5cc96996)) {
    var_5fdc62aa5cc96996 freescriptable();
  }
}

function private function_56337bdeece45a8e(var_cdca89bc3ffd7e2c, vehicle, var_88839c319e8d83bd, var_243fcf4ad98267da, dmg_struct) {
  if(!var_243fcf4ad98267da && !vehicle utility::ent_flag("aetheric_energy_imbued")) {
    return;
  }

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_beaming")) {
    return;
  }

  if(!isalive(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_226b73c98cfbac52 = vectorNormalize(vehicle vehicle_getvelocity());
  var_23951e347d9ae3d6 = vehicle getcentroid();
  var_136ced1af39b67bc = 500;
  var_c1174d0d728bf9f0 = 150;
  head = dmg_struct.metabonename ?? namespace_1f09b8ce1a35ed60::function_778957e7241af296(dmg_struct, var_23951e347d9ae3d6, var_226b73c98cfbac52, var_136ced1af39b67bc, var_c1174d0d728bf9f0);

  if(!head) {
    return;
  }

  var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(head);
  var_f06c3d8143b76949 = var_cdca89bc3ffd7e2c gettagorigin(var_b8d38d811bdbb4d3);
  var_575d70818faf2548 = vectortoyaw(var_f06c3d8143b76949 - var_cdca89bc3ffd7e2c getcentroid());
  new_yaw = vectortoyaw(var_cdca89bc3ffd7e2c.var_6bb79406062b039e * -1);
  new_yaw = angleclamp(new_yaw - var_575d70818faf2548);
  var_3effc124ba9a831a = [];
  var_3effc124ba9a831a["head"] = head;
  var_41edd71152057b97 = var_cdca89bc3ffd7e2c function_805ca5e408d630c0(var_cdca89bc3ffd7e2c.animsetname, "impact", var_3effc124ba9a831a);
  var_cdca89bc3ffd7e2c function_695b8e1b655c2796("head", var_41edd71152057b97);
  var_cdca89bc3ffd7e2c.var_31dccc1abe7714d0 = gettime();
  var_cdca89bc3ffd7e2c asm::function_7256f5ba459c840b("impact_in");
  var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_le", 1);
  var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_ri", 1);

  if(function_d0af3b3dd125072e()) {
    line(var_cdca89bc3ffd7e2c getcentroid(), var_f06c3d8143b76949, (0, 0, 1));
    print3d(var_f06c3d8143b76949, "<dev string:x1cb>" + head, (0, 0, 1));
  }

  wait 4;
  var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_le", 0);
  var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_ri", 0);
}

function function_14dc876b923f0ccd(var_cdca89bc3ffd7e2c, var_31102a7982c7e389) {
  self endon(#"death");
  self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent, collzone);
  self vehphys_impulse((0, 0, 1), 255, 1);
  earthquake(1, 0.5, position, 2000);
  self.health = 50;
  self dodamage(1, position, var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c, "MOD_IMPACT");
  utility::function_32b24db3127bff40("hermes_ufo", "off");
  var_fdc5e4472f1e2a76 = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(position, 700);

  foreach(enemy in var_fdc5e4472f1e2a76) {
    if(isPlayer(enemy)) {
      var_f3509da5816b69e3 = distance(enemy.origin, position);
      enemy playRumbleOnEntity("heavy_1s");
      var_f36ebd40103c13a5 = vectordot(enemy.origin - position, var_31102a7982c7e389) > 0;
      var_ac67c64fc554de67 = 400;

      if(var_f36ebd40103c13a5) {
        var_ac67c64fc554de67 = 600;
      }

      if(var_f3509da5816b69e3 < var_ac67c64fc554de67) {
        enemy dodamage(100, position, var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c, "MOD_IMPACT");
        var_f33f8b9259fbb7e9 = vectorNormalize(enemy.origin - position);
        var_f33f8b9259fbb7e9 = math::function_235fe1fdb403e4b2(var_f33f8b9259fbb7e9, 45);
        enemy knockback(var_f33f8b9259fbb7e9, 700, 1);
      }
    }
  }
}

function private function_a86a75cd9f6978d0(var_cdca89bc3ffd7e2c, vehicle) {
  if(!vehicle utility::ent_flag("aetheric_energy_imbued")) {
    return;
  }

  impact_pos = function_cdc4b62c4454a6c(var_cdca89bc3ffd7e2c, vehicle);
  nearby_ai = getaiarrayinradius(impact_pos, 500);

  foreach(ai in nearby_ai) {
    if(isalive(ai)) {
      ai zombie_knockdown::function_6fc167d4a3590991(impact_pos, 200, 45);
    }

    waitframe();
  }
}

function private function_1ae97ed0f5c61e30(params) {
  if(isai(params.eattacker) && params.eattacker.subclass == "zombie_hermes") {
    if(self.vehicle && self isinvehicleleanout() && !utility::ent_flag("hermes_leanout_danger")) {
      var_2473d656b09d6dd4 = self.health / self.maxhealth <= 0.5;

      if(var_2473d656b09d6dd4) {
        utility::ent_flag_set("hermes_leanout_danger");
        thread utility::ent_flag_clear_delayed("hermes_leanout_danger", 40);
        utility::ent_flag_set("hermes_vehice_passenger_safe_from_damage");
        thread utility::ent_flag_clear_delayed("hermes_vehice_passenger_safe_from_damage", 5);
        self function_489f17e5a9fe932a();
      }
    }
  }
}

function private function_d0af3b3dd125072e() {
  return getdvarint(@ "hash_15f0d99249b5a47b", 0) > 0;
}

function private function_72d0a2d25adc068d() {
  devgui::function_9082edeb5db93280("<dev string:x1d6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ee>", "<dev string:x1fc>", &function_11b5dc638bc68e95, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x211>", "<dev string:x22e>", &function_fde4952944814a37, 1);
  devgui::function_77df7fe7dd273e10();

  if(function_d0af3b3dd125072e()) {
    level thread function_5349248757cb2210();
  }
}

function private function_11b5dc638bc68e95(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x252>", @ "hash_15f0d99249b5a47b");

  if(function_d0af3b3dd125072e()) {
    level thread function_5349248757cb2210();
    return;
  }

  level notify(#"hash_14799791fcda75b");
}

function private function_fde4952944814a37() {
  function_3b32534d6bc6f915(level.players[0]);
}

function private function_5349248757cb2210() {
  level endon(#"hash_14799791fcda75b");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x267>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

function private function_619f21cecfa2ceee(text, col) {
  if(!isDefined(col)) {
    col = (1, 0, 0);
  }

  if(function_d0af3b3dd125072e()) {
    print3d(self.origin + (0, 0, 70), text, col);
  }
}

# /