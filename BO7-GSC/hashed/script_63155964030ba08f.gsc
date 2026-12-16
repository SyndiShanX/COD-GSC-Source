/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63155964030ba08f.gsc
**********************************************/

#using script_53651341190c5aab;
#using scripts\asm\asm;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\challenges;

#namespace grapple;

function initdvars() {
  setdvarifuninitialized(@ "hash_25da7e472740e1b7", 2500);
  setdvarifuninitialized(@ "hash_5c86617c97658e74", 1);

  setdvarifuninitialized(@ "hash_628e57d55bcbc0a", 0);
}

function private function_1c21e8b109ee89ab() {
  return function_8dc5b104b1dc3d3d() && getdvarint(@ "hash_5c86617c97658e74", 1);
}

function private function_8dc5b104b1dc3d3d() {
  return getdvarint(@ "hash_32a63a36d6fdae72", 0);
}

function function_a0d6ef86f55e7cfd(player, var_6d77615d413e473, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc) {
  if(!function_1c21e8b109ee89ab()) {
    return;
  }

  function_a94e14b573700765(player);

  if(!isDefined(player.grapple)) {
    player.grapple = {};
  }

  thread function_f462f5469cfd9cc6(player, "grapple_fire_success");
  thread function_f462f5469cfd9cc6(player, "grapple_fire_fail");
  thread function_f462f5469cfd9cc6(player, "grapple_takeoff");
  thread function_f462f5469cfd9cc6(player, "grapple_detach");
  thread function_f462f5469cfd9cc6(player, "grapple_end");
}

function function_a94e14b573700765(player) {
  if(!function_1c21e8b109ee89ab()) {
    return;
  }

  player notify(#"hash_15ffb00814c5d5bb");
}

function private function_e322c36b9f9d70aa(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc) {
  player endon(#"disconnect");
  player endon(#"game_ended");
  player endon(#"grapple_cleanup");

  while(true) {
    waittillframeend();

    if(!isplayervalid(player)) {
      return;
    }

    var_a3f19643fac8b4a2 = function_a971773db1e139c2(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc);

    if(var_a3f19643fac8b4a2) {
      function_6a0da06bd8b79660(player);
      return;
    }

    player waittill(#"hash_b770976aeaa918d4");
  }
}

function private function_f462f5469cfd9cc6(player, notifyname) {
  player endon(#"disconnect");
  player endon(#"game_ended");
  player endon(#"hash_15ffb00814c5d5bb");
  var_370f6864d0d3e821 = "watching_notify_" + notifyname;
  player notify(var_370f6864d0d3e821);
  player endon(var_370f6864d0d3e821);

  while(true) {
    player waittill(notifyname);

    if(!isDefined(player.grapple.var_30139b3f98ba6aa8)) {
      player.grapple.var_30139b3f98ba6aa8 = [];
    }

    if(!isDefined(player.grapple.var_30139b3f98ba6aa8[notifyname])) {
      player.grapple.var_30139b3f98ba6aa8[notifyname] = 1;
    }

    player notify(#"hash_b770976aeaa918d4");
  }
}

function private function_f7c45ccbfd7800e1(player, notifyname) {
  if(player.grapple.var_30139b3f98ba6aa8[notifyname]) {
    player.grapple.var_30139b3f98ba6aa8[notifyname] = 0;
    return true;
  }

  return false;
}

function private function_6a0da06bd8b79660(player) {
  player.grapple.var_30139b3f98ba6aa8 = [];
}

function private function_176097a37d5ba128(player) {
  player.grapple.var_45a50c491a0aab33 = undefined;
}

function private function_a971773db1e139c2(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc) {
  if(function_f7c45ccbfd7800e1(player, "grapple_fire_fail")) {
    function_b804753244fcec7f(player, var_5f6c4852cd132f94);
    return true;
  }

  if(function_f7c45ccbfd7800e1(player, "grapple_fire_success")) {
    function_4301831c56cf187e(player);
  }

  if(function_f7c45ccbfd7800e1(player, "grapple_takeoff")) {
    function_3fcb91713fb43609(player, var_10e74ff0f4e2f89f);
  }

  if(function_f7c45ccbfd7800e1(player, "grapple_detach")) {
    function_1de2ac7a4ca72fa8(player, var_804822edb660c8fc);
    return true;
  } else if(function_f7c45ccbfd7800e1(player, "grapple_end")) {
    function_176097a37d5ba128(player);
    return true;
  }

  return false;
}

function function_17da84fdf0008ba6(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc) {
  if(function_1c21e8b109ee89ab()) {
    thread function_e322c36b9f9d70aa(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc);
    return;
  }

  thread function_22186b20639ad072(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc);
}

function private function_22186b20639ad072(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f, var_804822edb660c8fc) {
  player notify(#"grapple_fire");
  player endon(#"grapple_fire");
  player endon(#"grapple_cleanup");
  thread function_cd0a45c4e563fa58(player);
  player endon(#"disconnect");
  player endon(#"game_ended");

  if(!player isgrapplefiring()) {
    function_b804753244fcec7f(player, var_5f6c4852cd132f94);
    return;
  }

  function_4301831c56cf187e(player);
  function_e9d7fa91dc050661(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f);

  if(!function_9db6a267e90b4b54(player)) {
    return;
  }

  function_5cf0aa7b9f630cc7(player, var_804822edb660c8fc);
}

function private function_2ae01d849a1278a0(player) {
  startorigin = player.grapple.startorigin;
  endorigin = player.origin;
  dist = int(distance(startorigin, endorigin)) ?? 0;

  if(level.var_3e31ac1c46a58193) {
    var_adc0155d1bded646 = 0.0254;
    dist = int(math::round_float(var_adc0155d1bded646 * dist, 2));
  }

  challenges::function_3d7a169dbae062fb("equip_grappling_hook", player, dist, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"));
  player.var_a0a222315f11cfef = gettime();
}

function function_555d55bf2fb00f5f(player) {
  if(!isPlayer(player)) {
    return;
  }

  player notify(#"grapple_cleanup");
}

function private function_cd0a45c4e563fa58(player) {
  player endon(#"disconnect");
  player endon(#"game_ended");
  player endon(#"grapple_fire_fail");
  player endon(#"grapple_detach");
  player waittill(#"grapple_cleanup");
  function_9ed1092657f1b471(player, 0);
}

function private function_e9d7fa91dc050661(player, var_5f6c4852cd132f94, var_10e74ff0f4e2f89f) {
  starttime = gettime();

  while(true) {
    if(!isplayervalid(player)) {
      return;
    }

    if(player function_4606504606c25e36()) {
      function_3fcb91713fb43609(player, var_10e74ff0f4e2f89f);
      return;
    } else if(!player isgrapplefiring()) {
      function_b804753244fcec7f(player, var_5f6c4852cd132f94);
      return;
    }

    waitframe();
  }
}

function private function_5cf0aa7b9f630cc7(player, var_804822edb660c8fc) {
  while(true) {
    if(!isplayervalid(player)) {
      return;
    }

    if(!player function_41360f0bcfc012aa()) {
      function_1de2ac7a4ca72fa8(player, var_804822edb660c8fc);
      return;
    }

    waitframe();
  }
}

function private function_2120dd6529a4cd1b(player, function) {
  if(isfunction(function) && isPlayer(player)) {
    player thread[[function]]();
  }
}

function private isplayervalid(player) {
  return isPlayer(player) && isalive(player);
}

function private function_9db6a267e90b4b54(player) {
  isvalid = isplayervalid(player);
  var_598f30435a876fa5 = player function_41360f0bcfc012aa();
  return isvalid && var_598f30435a876fa5;
}

function private function_b804753244fcec7f(player, var_5f6c4852cd132f94) {
  player telemetry_utils::function_bce6584b90db3f0d("grapple_miss");

  if(!function_8dc5b104b1dc3d3d()) {
    player notify(#"grapple_fire_fail");
  }

  function_2120dd6529a4cd1b(player, var_5f6c4852cd132f94);
}

function private function_4301831c56cf187e(player) {
  if(!isDefined(player.grapple)) {
    player.grapple = {};
  }

  player.grapple.startorigin = player.origin;
}

function private function_3fcb91713fb43609(player, var_10e74ff0f4e2f89f) {
  player.grapple.var_45a50c491a0aab33 = 1;
  player telemetry_utils::function_bce6584b90db3f0d("grapple_hit");

  if(!function_8dc5b104b1dc3d3d()) {
    player notify(#"grapple_takeoff");
  }

  player callback::callback(#"hash_a37055ba835716e3", {
    #end: "grapple_detach"});
  player callback::callback(#"hash_38e04a6ab5e82438", {
    #origin: player function_ed43d0f767c7f26b()
  });
  thread function_3db18e3d5265f586(player);
  thread function_701bd4842cdf2b48(player);

  if(getdvarint(@ "hash_85c254b804bf6882", 0)) {
    thread function_52074f0089356a7(player);
  }

  function_2120dd6529a4cd1b(player, var_10e74ff0f4e2f89f);
}

function private function_1de2ac7a4ca72fa8(player, var_804822edb660c8fc) {
  player.grapple.var_45a50c491a0aab33 = undefined;

  if(!function_8dc5b104b1dc3d3d()) {
    player notify(#"grapple_detach");
  }

  thread function_6a04ccf982745104(player);
  function_2120dd6529a4cd1b(player, var_804822edb660c8fc);
  function_2ae01d849a1278a0(player);
}

function private function_3db18e3d5265f586(player) {
  targetentity = player getgrappletargetentity();

  if(!isDefined(targetentity) || !targetentity vehicle::is_vehicle() || targetentity vehicle::is_husk()) {
    return;
  }

  var_7f038a4600b5167e = utility::function_edc4cc03e9e60b3e(@ "hash_14f66953f663e919", 0, level.gametypebundle.var_70b3b8bc26607242) || targetentity vehicle::ishelicopter() && utility::function_edc4cc03e9e60b3e(@ "hash_43ee34d5444b33a", 0, level.gametypebundle.var_8646351c4f5e0357);

  if(!var_7f038a4600b5167e) {
    return;
  }

  player endon(#"death_or_disconnect");
  var_b00ddbe0b1111263 = function_f32665645dc08c(player);

  if(!var_b00ddbe0b1111263) {
    return;
  }

  if(!isDefined(targetentity)) {
    return;
  }

  if(!vehicle_interact::function_a6656fc74b98d1c9(player, targetentity)) {
    return;
  }

  if(getdvarint(@ "hash_da6da5029c0d1c9b", 1) == 1) {
    player function_b14dead5d492aa48(1);
  }

  var_6e1b76746c68e961 = vehicle_occupancy::get_driver_seat(targetentity);

  if(vehicle_occupancy::function_42362fb16a07025e(targetentity, var_6e1b76746c68e961, player)) {
    thread vehicle_occupancy::enter(targetentity, var_6e1b76746c68e961, player);
  } else {
    closestseat = vehicle_interact::function_f9d4c251d7f12be(player, targetentity, var_6e1b76746c68e961);
    thread vehicle_occupancy::enter(targetentity, closestseat, player);
  }

  if(getdvarint(@ "hash_da6da5029c0d1c9b", 1) == 1) {
    currtime = 0;

    while(!player vehicle::is_in_vehicle()) {
      if(currtime >= 3) {
        player function_b14dead5d492aa48(0);
        return;
      }

      wait 0.1;
      currtime += 0.1;
    }

    player function_b14dead5d492aa48(0);
  }
}

function private function_f32665645dc08c(player) {
  var_16f6d4858b0ab403 = undefined;

  while(player function_41360f0bcfc012aa()) {
    var_16f6d4858b0ab403 = player function_ed43d0f767c7f26b();
    waitframe();
  }

  if(!isDefined(var_16f6d4858b0ab403)) {
    return false;
  }

  return distancesquared(player.origin, var_16f6d4858b0ab403) <= squared(80);
}

function private function_701bd4842cdf2b48(player) {
  targetent = player getgrappletargetentity();

  if(isalive(targetent)) {
    targetent endon(#"death");

    if(targetent.unittype == "soldier" && !targetent.bhasriotshieldattached && targetent.var_5609d8c260be3f0e && !targetent function_1b4c437a6367712b() && !targetent.doinglongdeath && !targetent isonascender() && !targetent isonladder() && !isDefined(targetent.sceneobjectdata)) {
      if(!isDefined(targetent.var_f5d226da9a5eb677) || targetent.var_f5d226da9a5eb677 < gettime()) {
        var_f1e3929968c10fc0 = vectortoyaw(player.origin - targetent.origin);
        anglediff = angleclamp180(targetent.angles[1] - var_f1e3929968c10fc0);

        if(abs(anglediff) < 45) {
          targetent.var_1109894948927490 = "forward";
        } else if(anglediff > 0 && anglediff < 135) {
          targetent.var_1109894948927490 = "right";
        } else if(anglediff < 0 && anglediff > -135) {
          targetent.var_1109894948927490 = "left";
        } else {
          targetent.var_1109894948927490 = "back";
        }

        targetent.var_f5d226da9a5eb677 = gettime() + 3000;

        if(targetent getinteractionid()) {
          targetent interaction_common::leaveskit();
          waitframe();

          if(targetent getinteractionid()) {
            return;
          }
        }

        targetent asm::function_7256f5ba459c840b("pain_grappled_transition");
      }
    }
  }
}

function private function_6a04ccf982745104(player) {
  self notify(#"hash_81ac69d08eb7fd3a");
  self endon(#"hash_81ac69d08eb7fd3a");
  player endon(#"disconnect");
  player endon(#"game_ended");
  player endon(#"grapple_cleanup");
  function_9ed1092657f1b471(player, 1);
  durationms = getdvarint(@ "hash_25da7e472740e1b7", 2500);
  starttime = gettime();

  for(timeelapsed = 0; timeelapsed < durationms; timeelapsed = gettime() - starttime) {
    if(!isplayervalid(player)) {
      return;
    }

    if(getdvarint(@ "hash_628e57d55bcbc0a", 0)) {
      timeremaining = durationms - timeelapsed;
      debugtext = "<dev string:x24>" + round(float(timeremaining) / 1000, 0.001);
      printtoscreen2d(100, 400, debugtext, (0, 1, 0), 2, 1);
    }

    if(player isonground()) {
      break;
    }

    player.grapple.var_202834a73e3cf7a8 = max(player.grapple.var_202834a73e3cf7a8, player.origin[2]);
    waitframe();
  }

  function_9ed1092657f1b471(player, 0);
}

function private function_9ed1092657f1b471(player, enabled) {
  if(!isDefined(player.grapple)) {
    player.grapple = {};
  }

  player.grapple.var_202834a73e3cf7a8 = enabled ? player.origin[2] : undefined;

  if(enabled) {
    if(!isDefined(player.var_34fe994019b34e58)) {
      player.var_34fe994019b34e58 = [];
    }

    player.var_34fe994019b34e58[#"grapple"] = &modifyfalldamage;
    return;
  }

  if(isDefined(player.var_34fe994019b34e58)) {
    player.var_34fe994019b34e58[#"grapple"] = undefined;
  }
}

function private modifyfalldamage(victim, idamage, idflags, smeansofdeath) {
  var_cb08085fd9740d37 = utility::function_49a778e73bbb0f58(@ "hash_380d9283fc76b65b", "no_damage", level.gametypebundle.var_17dd031edc3cec24);

  switch (var_cb08085fd9740d37) {
    case #"hash_a67986d15c801ae":
      return 0;
    case #"hash_f77803ae169585f7":
      var_f3d6a012d1c3ef3 = victim.grapple.var_202834a73e3cf7a8 - victim.origin[2];
      var_dc0fc0af384fc191 = utility::function_48f723fdc612ec65(@ "hash_79205e8ca5a95c94", -1, level.gametypebundle.var_d6e2298787c67052 ?? getdvarfloat(@ "bg_falldamageminheight", 185));
      var_f9c60c78a13214d3 = utility::function_48f723fdc612ec65(@ "hash_5e29b365643ec236", -1, level.gametypebundle.var_13a6c675bfeb2de4 ?? getdvarfloat(@ "bg_falldamagemaxheight", 300));
      assert(var_f9c60c78a13214d3 != var_dc0fc0af384fc191);
      damagescale = clamp((var_f3d6a012d1c3ef3 - var_dc0fc0af384fc191) / (var_f9c60c78a13214d3 - var_dc0fc0af384fc191), 0, 1);
      return minint(idamage, int(victim.maxhealth * damagescale));
  }

  throw ("grapple::modifyFallDamage reached end of switch(); level.gameTypeBundle.grappleFallDamageProtectionBehavior has an unsupported value.");
  return idamage;
}

function private function_52074f0089356a7(player) {
  player endon(#"death_or_disconnect");
  player endon(#"grapple_detach");

  while(true) {
    if(player function_1984b449042336ef()) {
      sphere(player function_ed43d0f767c7f26b(), 20);
      line(player.origin, player function_ed43d0f767c7f26b());
      sphere(player function_ed43d0f767c7f26b(), 80, (0, 1, 0));
    }

    if(player function_b93a5ea643456f57()) {
      drawentitybounds(player getgrappletargetentity(), (1, 0, 0));
    }

    waitframe();
  }
}

# /