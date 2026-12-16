/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37a744a25af7aac9.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_3c8ea7f78632414c;
#using script_4b410863a37372e4;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\entityheadicons;

#namespace namespace_276282d3095ce278;

function init() {
  level.Capricorn.var_e4b2d97fdce81860 = getscriptbundle(%"hash_268c8dddfa57ef43");
}

function function_b231c81d76200f10(struct) {
  var_e5ca8555823fdc68 = spawnVehicle("veh_sat_mil_drone_gdu", "script_vehicle", getscriptbundle(%"hash_268c8dddfa57ef43").var_44c0f5b92d188a90, struct.origin, struct.angles ?? (0, 0, 0));
  var_e5ca8555823fdc68.streakinfo = spawnStruct();
  var_e5ca8555823fdc68.streakinfo.streakname = "ground_drone_unit";
  vehicle_occupancy::set_team(var_e5ca8555823fdc68, "team_hundred_ninety");
  var_e5ca8555823fdc68 setscriptablepartstate(#"lights", #"on");
  var_e5ca8555823fdc68 setscriptablepartstate(#"alert", #"on");
  var_e5ca8555823fdc68 function_1ce150963f35e897();
  var_e5ca8555823fdc68 function_9161fa2e08a9db02();
  var_e5ca8555823fdc68 thread function_c9ae207b56b3968(struct);
  return var_e5ca8555823fdc68;
}

function function_6513d947dcf52c70() {}

function function_1ce150963f35e897() {
  var_e5ca8555823fdc68 = self;
  var_e5ca8555823fdc68.maxhealth = 20;
  var_e5ca8555823fdc68.currenthealth = 20;
  var_e5ca8555823fdc68 vehicle_damage::set_can_damage(1);
  scorepopup = "destroyed_" + var_e5ca8555823fdc68.streakinfo.streakname;
  vodestroyed = "destroyed_" + var_e5ca8555823fdc68.streakinfo.streakname;
  destroyedsplash = "callout_destroyed_" + var_e5ca8555823fdc68.streakinfo.streakname;
  var_c96bcef6709d6df1 = &function_7ff5ba4dbc520e59;
  var_d188942a41771ea1 = &function_699413a1967a0049;
  premoddamagecallback = &function_f40b77e4cab37b73;
  postmoddamagecallback = &function_da1cdd50d799b6f2;
  deathcallback = &function_e9bf374dd83f91e3;
  namespace_9d8e359c3b1041e5::killstreak_setupvehicledamagefunctionalitysharedfunc(var_e5ca8555823fdc68.streakinfo.streakname, var_e5ca8555823fdc68, scorepopup, vodestroyed, destroyedsplash, var_c96bcef6709d6df1, var_d188942a41771ea1, premoddamagecallback, postmoddamagecallback, deathcallback);
  vehicle_tracking::register_instance(self, self.owner, self.owner.team);
}

function function_7ff5ba4dbc520e59(data) {}

function function_699413a1967a0049(data) {}

function function_f40b77e4cab37b73(data) {
  if(level.var_deb9d2b3de25799b) {
    var_2e92350940c6845e = level.sharedfuncs[#"killstreak"][#"getmodifieddamageusingdamagetuning"];

    if(var_2e92350940c6845e) {
      data.damage = self[[var_2e92350940c6845e]](data.attacker, data.objweapon, data.meansofdeath, data.damage, self.maxhealth, self.bundle.var_20cb8f4e47f3353e, data);
    }
  }

  return true;
}

function function_da1cdd50d799b6f2(data) {
  if(data.inflictor.team == self.team) {
    data.damage = 0;
  }

  self.currenthealth -= data.damage;
  namespace_9d8e359c3b1041e5::killstreak_updatedamagestatesharedfunc(self.currenthealth);
  return true;
}

function function_e9bf374dd83f91e3(data) {
  self notify(#"death");
  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  vehicle_damage::set_can_damage(0);

  if(isDefined(data.attacker)) {
    data.attacker thread points::doscoreevent(#"hash_731419bf767945ec");
  }

  thread explode();
  return false;
}

function function_8e1dc8647a911529() {}

function function_9161fa2e08a9db02() {
  var_e5ca8555823fdc68 = self;
  var_e5ca8555823fdc68.headiconid = entityheadicons::setheadicon_killstreak(var_e5ca8555823fdc68);
}

function function_571b0f15a6624e28() {}

function function_c9ae207b56b3968(struct) {
  var_e5ca8555823fdc68 = self;
  var_b9ae907c2c3b6281 = namespace_b78db510544e185::function_506c3bb91fa75265(struct);
  var_e5ca8555823fdc68 vehicle_ai::function_c439ae025b2bf434();
  var_e5ca8555823fdc68 setconfigvalue("p2p", "brakeAtGoal", 0);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "goalThreshold", 500);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "steeringMultiplier", 2);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "stuckTime", 4);
  var_e5ca8555823fdc68 thread[[level.var_f9cd1c1793438654]]();

  if(var_b9ae907c2c3b6281) {
    var_e5ca8555823fdc68 namespace_b78db510544e185::function_132de2f505856d4d(var_b9ae907c2c3b6281, 150, 1, 1);
  }
}

function function_d9d4b79f80d998a2() {
  self endon(#"death");
  self.TargetPlayerOnly = 1;
  self setconfigvalue("p2p", "goalThreshold", 10);
  self vehicle_setspeed(15);
  childthread function_dd2505f8cb6b1510();

  while(self) {
    var_765cdec4d0da45b4 = utility::get_closest_player();

    if(var_765cdec4d0da45b4) {
      var_3cabff132fd92c67 = utility::within_fov(self.origin, self.angles, var_765cdec4d0da45b4.origin, cos(45));
      dist = distance(var_765cdec4d0da45b4.origin, self.origin);

      if(dist < 500 && var_3cabff132fd92c67) {
        function_f8f3b3e5a09e898(var_765cdec4d0da45b4);
        return;
      }
    }

    waitframe();
  }
}

function function_dd2505f8cb6b1510() {
  while(self) {
    var_4ec328e85d3f730d = getplayersinradius(self.origin, 100);

    if(var_4ec328e85d3f730d.size > 0) {
      thread explode();
      return;
    }

    waitframe();
  }
}

function function_7a7fa4f5b2a2cd38() {
  self endon(#"death");
  level.Capricorn.truck endon(#"death");
  var_e5ca8555823fdc68 = self;
  truck = level.Capricorn.truck;
  collisioncontents = physics_createcontents(["physicscontents_playerclip", "physicscontents_characterproxy", "physicscontents_vehicleclip", "physicscontents_item", "physicscontents_ainoshoot", "physicscontents_playernosight"]);

  while(isDefined(var_e5ca8555823fdc68)) {
    dist = distance(level.Capricorn.truck.origin, var_e5ca8555823fdc68.origin);

    if(dist < 4000) {
      hitents = physics_raycast(var_e5ca8555823fdc68.origin + anglestoup(var_e5ca8555823fdc68.angles) * 10, truck.origin, collisioncontents, [var_e5ca8555823fdc68, truck], 0, "physicsquery_all");

      if(hitents.size == 0) {
        var_e5ca8555823fdc68 function_f8f3b3e5a09e898(truck);
        return;
      }
    }

    waitframe();
  }
}

function function_f8f3b3e5a09e898(target) {
  var_e5ca8555823fdc68 = self;
  var_e5ca8555823fdc68 setscriptablepartstate(#"speed_up", #"on");
  predictedpos = target.origin;

  if(target vehicle::is_vehicle()) {
    var_e5ca8555823fdc68 thread function_625a1771a213d302();
    var_25374e63f70159ee = vectornormalize2(anglesToForward(target.angles));
    predictedpos = getclosestpointonnavmesh(target.origin + var_25374e63f70159ee * 450);
  }

  var_9ea376206a81802a = var_e5ca8555823fdc68.TargetPlayerOnly ? 50 : 300;
  var_e5ca8555823fdc68 vehicle_ai::go_to_path([predictedpos], 300, 1, 1);
  var_e5ca8555823fdc68 thread explode();
}

function function_625a1771a213d302() {
  self endon(#"death");
  level.Capricorn.truck endon(#"death");
  var_e5ca8555823fdc68 = self;

  while(isDefined(var_e5ca8555823fdc68)) {
    truck = level.Capricorn.truck;
    var_de4bc8ef4d1c5cbd = truck vehicle_getspeed();
    var_f4c0966424bf4754 = truck vehicle_gettopspeedforward();
    var_a4ec8f192ced84e2 = math::function_1243a6cc6a030f2a(var_e5ca8555823fdc68.origin, truck getcentroid(), truck getboundshalfsize(), truck.angles);
    var_af3da0fd7b8eab13 = mapfloat(0, var_f4c0966424bf4754, 75, 150, var_de4bc8ef4d1c5cbd);
    player_speed = level.Capricorn.truck vehicle_getvelocity();
    var_40a0ba237fc871cf = var_a4ec8f192ced84e2 + player_speed * 0.2;
    dist = distance(var_40a0ba237fc871cf, var_e5ca8555823fdc68.origin);
    test = vectorNormalize(var_a4ec8f192ced84e2 - var_40a0ba237fc871cf);
    test = abs(vectordot(test, anglesToForward(truck.angles)));
    var_4be54a6232f335a4 = mapfloat(0, 1, 0.45, 0.9, test);

    if(dist < var_af3da0fd7b8eab13 * var_4be54a6232f335a4) {
      var_e5ca8555823fdc68 thread explode();
      return;
    }

    waitframe();
  }
}

function explode() {
  self notify(#"death");
  var_e5ca8555823fdc68 = self;
  mindamage = var_e5ca8555823fdc68.TargetPlayerOnly ? 30 : 400;
  maxdamage = var_e5ca8555823fdc68.TargetPlayerOnly ? 45 : 400;
  var_e5ca8555823fdc68 radiusdamage(var_e5ca8555823fdc68.origin, 200, maxdamage, mindamage, var_e5ca8555823fdc68, "MOD_EXPLOSIVE", "ground_drone_unit");
  var_e5ca8555823fdc68 setscriptablepartstate(#"explode", #"Capricorn");
  waitframe();

  if(isDefined(var_e5ca8555823fdc68)) {
    var_e5ca8555823fdc68 delete();
  }
}