/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b410863a37372e4.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_208a12cbcccbfa63;
#using script_2a9058c1321cd25d;
#using script_37a744a25af7aac9;
#using script_5f4167d72f7173b;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\mp_agent;

#namespace namespace_b78db510544e185;

function private autoexec __init__system__() {
  system::register(#"hash_f7b260a1970c10c0", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_CHASE";
  activity_common::registeractivitytype("OB_CAPRICORN_CHASE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_CHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_CHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_CHASE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_CHASE");
  level._effect["chase_spotlight"] = loadfxasset("vfx_sat_ob_capricorn_heli_spotlight");
  level._effect["chase_visibility_helper"] = loadfxasset("vfx_sat_ob_capricorn_enemy_glow_red_bright");
  level._effect["truck_front_light"] = loadfxasset("vfx_sat_ob_capricorn_chase_truck_headlight_right");
  level._effect["truck_front_light_left"] = loadfxasset("vfx_sat_ob_capricorn_chase_truck_headlight_left");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  if(getdvarint(@ "hash_7efdcab64f83fdf1", 0)) {
    function_e152920bdd129dcd();
  } else {
    function_67bdc04b6c4549d6();
  }

  function_9faa81ba4158c95e();
  thread mp_sat_ob_capricorn::function_c89c8c8e27d1c8ec();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private function_5037faf32949034f() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3adc59b07825c1d");

  while(true) {
    level waittill(#"enter_vehicle", vehicle, player);

    if(vehicle == self) {
      player thread function_381bfc1f500770c0();

      if(vehicle_occupancy::get_all_occupants(self).size >= level.players.size) {
        utility::flag_set("flag_chase_all_players_in_truck");
        return;
      }
    }
  }
}

function private function_e12cdf45c9224258() {
  seatids = vehicle_occupancy::function_8a8e1601e7e6610(self);

  foreach(seatid in seatids) {
    occupant = vehicle_occupancy::function_604f6aa3a5ef5250(self, seatid);

    if(isDefined(occupant)) {
      occupant val::reset("capricorn_chase", "vehicle_exit");
      occupant notify(#"hash_6b83864779e25ce9");
    }
  }

  vehicle_occupancy::eject_all_occupants(self);
  self notify(#"hash_3adc59b07825c1d");
}

function private function_1e0062412e86919b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3adc59b07825c1d");
  truck = self;

  for(var_5a262f1b28bc7315 = 0; true; var_5a262f1b28bc7315 = var_fbcec0b9a96a2f10) {
    waitframe();
    driver = vehicle_occupancy::get_driver(self);

    if(isDefined(driver)) {
      var_fbcec0b9a96a2f10 = driver isinvehicleleanout();

      if(var_fbcec0b9a96a2f10 != truck.var_5db9486957328216) {
        function_3c1c43bc88d2e368(driver, truck);
      }

      if(var_5a262f1b28bc7315 != var_fbcec0b9a96a2f10) {
        if(!var_fbcec0b9a96a2f10) {
          driver function_8633deb2f2354bfa();
        }
      }
    }
  }
}

function private function_381bfc1f500770c0() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_6b83864779e25ce9");

  while(true) {
    self waittill(#"hash_ef47b53296157ce6");
    currentweapon = self getcurrentweapon();

    if(currentweapon) {
      self setweaponammostock(currentweapon, 1000);
    }
  }
}

function private function_8633deb2f2354bfa() {
  currentweapon = self getcurrentweapon();

  if(currentweapon) {
    clipsize = weaponclipsize(currentweapon);
    self setweaponammoclip(currentweapon, clipsize);
  }
}

function function_67bdc04b6c4549d6() {
  if(!isDefined(level.Capricorn.truck)) {
    struct = utility::getStruct("veh_chase_spawn");
    truck = vehicle::spawn(%"hash_27d8413adc83eab", struct);
    level.Capricorn.truck = truck;
  } else {
    foreach(player in level.players) {
      player val::set("chase_truck", "vehicle_use", 1);
    }

    truck = level.Capricorn.truck;
    truck vehicle_occupancy::unlock();
  }

  truck.activity = self;
  truck.maxhealth = 20000;
  truck.health = 20000;
  truck.team = level.players[0].team;
  truck.var_1c590489c81560c9 = 1;
  truck thread function_5037faf32949034f();
  truck thread function_1e0062412e86919b();
  truck thread function_c5ce2b7d0239c249();

  if(getdvarint(@ "hash_cd048d5dbec283f6", 0)) {
    thread function_a98cad1cfc2719e4(level.Capricorn.truck);
  }

  vehicle_damage::set_pre_mod_damage_callback(%"hash_27d8413adc83eab", &function_4ab8d68edc2e29eb);
  function_34c2385cb4e4888e();
}

function private function_4ab8d68edc2e29eb(data) {
  reducedamage = self.health - data.damage < self.maxhealth / 2;

  if(reducedamage) {
    newdamage = data.damage / 2;
    data.damage = newdamage > 0 ? newdamage : 1;
  }

  return true;
}

function function_e152920bdd129dcd() {
  struct = utility::getStruct("veh_chase_spawn");
  var_e5ca8555823fdc68 = spawnVehicle("veh_sat_mil_drone_gdu", "script_vehicle", getscriptbundle(%"hash_268c8dddfa57ef43").var_44c0f5b92d188a90, struct.origin, struct.angles ?? (0, 0, 0));
  function_34c2385cb4e4888e();
  function_a886b49e6217085f(var_e5ca8555823fdc68);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance main();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(level.var_f57461bacf7db410) {
    level.var_f57461bacf7db410 delete();
  }
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function start() {
  activity_instance = self;
}

function main() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_f9cd1c1793438654 = &namespace_276282d3095ce278::function_7a7fa4f5b2a2cd38;
  function_837e94ba536e53b6();
  function_82ff47923f818d4e();
  function_4aa8ef2b8adfca31();
  function_ff193cd8f0bde2cd();
  function_fe9664686b72b7e1();
}

function function_82ff47923f818d4e() {
  truck = level.Capricorn.truck;
  thread ob_story_mission_utils::function_689502f655e7322f("ob_capricorn_chase_get_in_truck");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(truck.origin);
  utility::flag_wait("flag_chase_all_players_in_truck");

  if(!getdvarint(@ "hash_f612ed6f69fa107f", 0)) {
    playFXOnTag(utility::getfx("truck_front_light"), level.Capricorn.truck, "tag_light_front_right_d0");
    playFXOnTag(utility::getfx("truck_front_light_left"), level.Capricorn.truck, "tag_light_front_left_d0");
  }

  foreach(player in level.players) {
    player val::set("capricorn_chase", "vehicle_exit", 0);
    player setclientomnvar("ui_veh_disable_fade_out", 1);
  }

  truck setCanDamage(1);
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_4aa8ef2b8adfca31() {
  var_c6dd5da921406bc7 = getEnt("chase_garage_door_opener", #targetname);

  if(!isDefined(var_c6dd5da921406bc7)) {
    return;
  }

  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_c6dd5da921406bc7.origin);
  var_c6dd5da921406bc7 setCanDamage(1);
  var_c6dd5da921406bc7.health = 150;
  thread function_4cd42e2ee8517291(var_c6dd5da921406bc7, obj_id);
  thread ob_story_mission_utils::function_689502f655e7322f("ob_capricorn_chase_get_out_of_garage");

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_lean_out", &"sat_ob_story_missions_capricorn/ob_capricorn_lean_out_hint", 10);
  }

  utility::flag_wait("flag_chase_garage_door_opening");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);

  if(getdvarint(@ "hash_3127c1e765a0a766", 0) == 1) {
    function_fe9664686b72b7e1();
  }
}

function function_4cd42e2ee8517291(var_c6dd5da921406bc7, obj_id) {
  while(var_c6dd5da921406bc7.health > 0) {
    wait 1;
  }

  var_c6dd5da921406bc7 hide();
  iprintlnbold("Breaker box destroyed, opening garage door ");
  utility::flag_set("flag_chase_garage_door_opening");
  door = getEnt("chase_garage_door", #targetname);
  door hide();
  utility::flag_set("flag_chase_garage_door_opened");
}

function function_ff193cd8f0bde2cd() {
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_CHASE");
  function_679ec1d9671e6463(undefined, undefined, "ai_encounter_capricorn_chase_01");
  thread function_83ced0f36cca3e57();
  utility::flag_wait("flag_chase_activity_completed");
}

function function_9f6e8853ec51fc85() {}

function function_837e94ba536e53b6() {
  level.var_7e042633946b6ff = [];
  var_1193414d8518213c = getnoentvolumearray("chase_encounter_spawn", #targetname);

  foreach(vol in var_1193414d8518213c) {
    trigger::makeenterexittrigger(vol, &function_679ec1d9671e6463, undefined, undefined, undefined, undefined, vol.script_noteworthy);
  }

  var_440c7140352df2e0 = getnoentvolumearray("chase_encounter_delete", #targetname);

  foreach(vol in var_440c7140352df2e0) {
    trigger::makeenterexittrigger(vol, &function_d7bfb3093d2e1ab8, undefined, undefined, undefined, undefined, vol.script_noteworthy);
  }

  level.var_de0074d9320cc42f["sat_dawg_sm"] = getscriptbundle(%"hash_293b1171162b92be");
  level.Capricorn.var_e4b2d97fdce81860 = getscriptbundle(%"hash_268c8dddfa57ef43");
  level.Capricorn.var_5b3e8e1acce5010 = getscriptbundle(%"hash_507504286cbeef87");
  level.var_d466d0939b123240 = [];
}

function function_679ec1d9671e6463(ent, trigger, var_9190a125fb44a540) {
  iprintlnbold("Adding " + var_9190a125fb44a540 + " into chase");
  level notify(var_9190a125fb44a540 + "_spawned");
  level.var_7e042633946b6ff[var_9190a125fb44a540] = level.current_activity namespace_76de21d55cf80789::function_dd54dae45031dade(var_9190a125fb44a540, 1, 1, 1, 1);

  foreach(var_671b55344bb0546d in level.var_7e042633946b6ff[var_9190a125fb44a540]) {
    function_ef57f478f96b050c(var_671b55344bb0546d, 1);
  }

  level.var_7bdb4b53d78db382[var_9190a125fb44a540] = function_6c5b094da231fb60(var_9190a125fb44a540);
  level.var_7ebea884f26de733[var_9190a125fb44a540] = function_38a7bcac881d6b9(var_9190a125fb44a540);
  var_870a2fc3f112a2d7 = function_6812f7d0ae662fee(var_9190a125fb44a540);

  if(isarray(var_870a2fc3f112a2d7) && var_870a2fc3f112a2d7.size > 0) {
    level.var_d466d0939b123240 = arraycombineunique(level.var_d466d0939b123240, var_870a2fc3f112a2d7);
  }
}

function function_d7bfb3093d2e1ab8(ent, trigger, var_9190a125fb44a540) {
  iprintlnbold("Removing " + var_9190a125fb44a540 + " from chase");
  level notify(var_9190a125fb44a540 + "_deleted");

  foreach(var_671b55344bb0546d in level.var_7e042633946b6ff[var_9190a125fb44a540]) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(var_671b55344bb0546d);
  }

  foreach(dawg in level.var_7bdb4b53d78db382[var_9190a125fb44a540]) {
    if(dawg.health > 0) {
      dawg dodamage(dawg.maxhealth, (0, 0, 0), dawg.owner);
    }
  }

  foreach(var_e5ca8555823fdc68 in level.var_7ebea884f26de733[var_9190a125fb44a540]) {
    var_e5ca8555823fdc68 delete();
  }

  foreach(drone in level.var_f19a1e70735abcc3[var_9190a125fb44a540]) {
    drone delete();
  }
}

function function_6c5b094da231fb60(var_9190a125fb44a540) {
  if(getdvarint(@ "hash_19a700d765ae085c", 0)) {
    return;
  }

  var_5e6217ef7ffd4108 = [];
  spawnstructs = utility::getStructArray(var_9190a125fb44a540 + "_dawg");

  foreach(struct in spawnstructs) {
    dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "team_hundred_ninety");
    var_5e6217ef7ffd4108 = arraycombineunique(var_5e6217ef7ffd4108, [dawg]);
    dawg callback::add(#"on_ai_killed", &function_4f287fd828efac0c, var_9190a125fb44a540);
    owner = utility::spawn_tag_origin(struct.origin, struct.angles);
    owner.team = "team_hundred_ninety";

    if(struct.script_noteworthy == "sentry") {
      dawg.mode = "sentry";
    }

    waitframe();
    var_d519d283a3562852 = {
      #var_c4e26a8fd03fdeea: 1, #var_dd69126acf83ac6a: 1
    };
    dawg dawg::function_870a7c5b157cdffb(owner, var_d519d283a3562852);
    path_array = function_506c3bb91fa75265(struct);

    if(path_array.size > 1) {
      dawg notify(#"hash_3b24999c66a02ed5");
      dawg.mode = "sentry";
      dawg thread function_96e1c40c6b59de62(path_array);
    }
  }

  if(isarray(level.var_7bdb4b53d78db382[var_9190a125fb44a540]) && level.var_7bdb4b53d78db382[var_9190a125fb44a540].size > 0) {
    return arraycombine(var_5e6217ef7ffd4108, level.var_7bdb4b53d78db382[var_9190a125fb44a540]);
  }

  return var_5e6217ef7ffd4108;
}

function private function_96e1c40c6b59de62(path_array) {
  foreach(waypoint in path_array) {
    self setbtgoalpos(0, waypoint.origin);
    self setbtgoalRadius(0, 128);

    self notify(#"hash_5a6edf6195ca3454");
    thread function_1051ed92179be90a(waypoint);

    self waittill(#"bt_goal");
  }
}

function private function_1051ed92179be90a(node) {
  self endon(#"hash_5a6edf6195ca3454");
  debugenabled = getdvarint(@ "hash_22d32601a8c0d7a8", 0);

  while(debugenabled) {
    line(self.origin, node.origin, (0, 1, 0));
    sphere(node.origin, 128);
    waitframe();
  }
}

function private function_4f287fd828efac0c(params, var_9190a125fb44a540) {
  if(level.var_7bdb4b53d78db382[var_9190a125fb44a540]) {
    level.var_7bdb4b53d78db382[var_9190a125fb44a540] = utility::array_removedead_or_dying(level.var_7bdb4b53d78db382[var_9190a125fb44a540]);
  }
}

function function_38a7bcac881d6b9(var_9190a125fb44a540) {
  if(getdvarint(@ "hash_f03e7c4d47615e89", 0)) {
    return;
  }

  spawnstructs = utility::getStructArray(var_9190a125fb44a540 + "_gdu");
  var_9c3f560d72710f61 = [];

  foreach(struct in spawnstructs) {
    var_7d71392f1c4acfcd = namespace_276282d3095ce278::function_b231c81d76200f10(struct);
    var_7d71392f1c4acfcd function_a3b0eac36b7684e5();
    var_9c3f560d72710f61 = arraycombineunique(var_9c3f560d72710f61, [var_7d71392f1c4acfcd]);
  }

  if(isarray(level.var_7ebea884f26de733[var_9190a125fb44a540]) && level.var_7ebea884f26de733[var_9190a125fb44a540].size > 0) {
    var_9c3f560d72710f61 = arraycombine(var_9c3f560d72710f61, level.var_7ebea884f26de733[var_9190a125fb44a540]);
  }

  return var_9c3f560d72710f61;
}

function function_5012a6974dd80c0d(var_e5ca8555823fdc68) {
  var_e5ca8555823fdc68.var_239b0e32a4be1b5f = 1;
  var_e5ca8555823fdc68.var_29ef84e3365b0b24 = 1;
  var_e5ca8555823fdc68.var_5800352c39c9d945 = level.Capricorn.truck.team;
}

function function_fe9664686b72b7e1() {
  level.Capricorn.truck.animname = "veh";
  level.Capricorn.truck function_e12cdf45c9224258();
  level.Capricorn.truck notify(#"hash_86096887582075b3");

  foreach(player in level.players) {
    player setclientomnvar("ui_veh_disable_fade_out", 0);
    ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
  }

  var_471442f457a3f75d = getdvarint(@ "hash_5c819876c8bd36a4", 1);
  var_c611f6e9faf1da57 = utility::getStruct("sat_scene_cin_chase_end_crash", "targetname");
  var_b910552c02746d02 = utility::getStruct("sat_scene_cin_chase_end_wake_up", "targetname");

  if(isDefined(var_c611f6e9faf1da57) && isDefined(var_b910552c02746d02) && var_471442f457a3f75d) {
    var_c611f6e9faf1da57 = utility::getStruct("sat_scene_cin_chase_end_crash", "targetname");
    var_c611f6e9faf1da57 scene::init(undefined, "init");
    var_c611f6e9faf1da57 scene::play(level.Capricorn.truck);

    foreach(player in level.players) {
      player thread hud_util::fade_out(0.5, "black");
    }

    wait 3;

    foreach(player in level.players) {
      player thread hud_util::fade_in(0.5, "black");
    }

    var_b910552c02746d02 = utility::getStruct("sat_scene_cin_chase_end_wake_up", "targetname");
    var_b910552c02746d02 scene::init(undefined, "init");
    var_b910552c02746d02 scene::play();
  } else {
    coop::function_dd1f5272db910886("sat_wc_cap_chase_end_previz", {
      #timeout: 10.5
    });
    ob_story_mission_utils::function_2686bb512b355040("OB_CAPRICORN_ROJI");
  }

  ob_story_mission_utils::function_f20a9fe6c594f5b3(0);
  utility::flag_set("chase_activity_complete");
}

function function_a3b0eac36b7684e5() {
  self endon(#"death_or_disconnect");

  if(level.Capricorn.truck) {
    level.Capricorn.truck endon(#"death_or_disconnect");
  }

  light_ent = spawn("script_model", (0, 0, 0));
  light_ent setModel("tag_origin");
  light_ent forcenetfieldhighlod(1);
  light_ent linkTo(self, "tag_origin");
  playFXOnTag(utility::getfx("chase_visibility_helper"), light_ent, "tag_origin");
}

function function_83ced0f36cca3e57() {
  level waittill(#"hash_53a1ea78c4e841fd");

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_lean_out", &"sat_ob_story_missions_capricorn/ob_capricorn_lean_out_hint", 10);
  }
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}

function function_32f883eb8d71cec3() {}

function function_34c2385cb4e4888e() {
  level.var_8b52a2ec028e9797[0] = function_506c3bb91fa75265("car_chase_path_01_start");

  if(!isDefined(level.var_8b52a2ec028e9797[0])) {
    assertmsg("<dev string:x24>");
  }

  if(getdvarint(@ "hash_780c8bb30ac01b0f", 0)) {
    level.var_8b52a2ec028e9797[3] = function_88533d96f76311e4();
  }

  if(getdvarint(@ "hash_4694ddfad6ee484", 0)) {
    function_b765d597f14478c2(level.var_8b52a2ec028e9797);
  }
}

function private function_3c1c43bc88d2e368(player, vehicle) {
  if(vehicle.var_5db9486957328216) {
    function_7d17d76b39f59530(vehicle);
    return;
  }

  function_c69dd9beb2bd4f3a(vehicle);
}

function private function_c69dd9beb2bd4f3a(vehicle) {
  var_13a0a1fe34c5bbb6 = 2.5;
  current_speed = vehicle vehicle_getspeed(var_13a0a1fe34c5bbb6);

  if(current_speed <= var_13a0a1fe34c5bbb6) {
    return;
  }

  bestpath = function_5e9d51574968d2f4(vehicle, level.var_8b52a2ec028e9797);

  if(!isDefined(bestpath)) {
    iprintlnbold("<dev string:x3f>");

    return;
  }

  vehicle.var_5db9486957328216 = 1;
  vehicle vehicle_ai::function_c439ae025b2bf434();
  vehicle setconfigvalue("p2p", "brakeAtGoal", 0);
  vehicle setconfigvalue("p2p", "goalThreshold", 500);
  vehicle setconfigvalue("p2p", "steeringMultiplier", 2);
  vehicle setconfigvalue("p2p", "stuckTime", 4);
  vehicle thread function_132de2f505856d4d(bestpath, current_speed, 1, 1);
  thread function_b9b5620c320759d7(vehicle, current_speed);
}

function private function_5e9d51574968d2f4(vehicle, var_bd7609c65eca3804) {
  if(!isDefined(var_bd7609c65eca3804)) {
    assertmsg("<dev string:x62>" + vehicle.name);
    return;
  }

  var_fc0855fa2437a745 = -1;
  var_4d6d8371a32a1894 = -1;
  mindistancesq = 2147483647;

  foreach(pathindex, subpath in var_bd7609c65eca3804) {
    foreach(nodeindex, node in subpath) {
      distancesq = distancesquared(vehicle.origin, node.origin);

      if(mindistancesq > distancesq) {
        mindistancesq = distancesq;
        var_4d6d8371a32a1894 = pathindex;
        var_fc0855fa2437a745 = nodeindex;
      }
    }
  }

  if(mindistancesq == 2147483647) {
    assertmsg("<dev string:x99>");
    return;
  }

  if(!isDefined(var_bd7609c65eca3804[var_4d6d8371a32a1894][var_fc0855fa2437a745 + 1])) {
    return utility::array_slice(var_bd7609c65eca3804[var_4d6d8371a32a1894], var_fc0855fa2437a745);
  }

  vehicleforward = vectornormalize2(anglesToForward(vehicle.angles));
  var_5f6e0834209fd2f2 = vectornormalize2(var_bd7609c65eca3804[var_4d6d8371a32a1894][var_fc0855fa2437a745].origin - vehicle.origin);
  pathdir = vectornormalize2(var_bd7609c65eca3804[var_4d6d8371a32a1894][var_fc0855fa2437a745 + 1].origin - var_bd7609c65eca3804[var_4d6d8371a32a1894][var_fc0855fa2437a745].origin);
  nodedot = clamp(vectordot(vehicleforward, var_5f6e0834209fd2f2), -0.999999, 0.999999);
  var_ca0340bf3c5a7ca0 = clamp(vectordot(vehicleforward, pathdir), -0.999999, 0.999999);

  if(getdvarint(@ "hash_4694ddfad6ee484", 0)) {
    printtoscreen2d(1200, 820, "<dev string:xcb>" + acos(nodedot), (0, 1, 0), 2, 60);
    printtoscreen2d(1200, 800, "<dev string:xd6>" + acos(var_ca0340bf3c5a7ca0), (1, 0, 0), 2, 60);
  }

  if(90 > acos(var_ca0340bf3c5a7ca0)) {
    if(90 < acos(nodedot)) {
      var_fc0855fa2437a745++;
    }

    return utility::array_slice(var_bd7609c65eca3804[var_4d6d8371a32a1894], var_fc0855fa2437a745);
  }

  return;
}

function private function_7d17d76b39f59530(vehicle) {
  vehicle notify(#"hash_89cb3aad9261cf8a");
  vehicle notify(#"hash_78bbf69320e665ba");
  vehicle.var_5db9486957328216 = 0;
}

function function_506c3bb91fa75265(startstruct) {
  patharray = [];

  if(isstruct(startstruct)) {
    var_6796e216a881305e = startstruct;
  } else {
    var_6796e216a881305e = utility::getStruct(startstruct, "targetname");
  }

  if(!isDefined(var_6796e216a881305e)) {
    return;
  }

  patharray[patharray.size] = var_6796e216a881305e;

  for(currentstruct = var_6796e216a881305e; true; currentstruct = var_b51612cf2ce2c9de) {
    if(!isDefined(currentstruct.target)) {
      break;
    }

    var_b51612cf2ce2c9de = utility::getStruct(currentstruct.target, "targetname");

    if(!isDefined(var_b51612cf2ce2c9de)) {
      break;
    }

    patharray[patharray.size] = var_b51612cf2ce2c9de;
  }

  return patharray;
}

function private function_b9b5620c320759d7(truck, var_df7f0d1d02c9d369) {
  self notify(#"hash_63680e6ff8ae14a1");
  self endon(#"hash_63680e6ff8ae14a1");
  truck endon(#"death_or_disconnect");
  truck endon(#"hash_3adc59b07825c1d");
  truck endon(#"hash_78bbf69320e665ba");

  if(getdvarint(@ "hash_5b1b537d9af01113", 0)) {
    return;
  }

  wait 5;

  iprintlnbold("<dev string:xe1>" + 5 + "<dev string:xf3>");

  var_ce8d6df7e1cdcec3 = gettime();
  lerpfrac = 0;

  while(lerpfrac <= 1) {
    time = gettime();
    lerpfrac = clamp((time - var_ce8d6df7e1cdcec3) / 5000, 0, 1);
    var_50b5f09dd0d126ad = math::lerp(var_df7f0d1d02c9d369, 0, lerpfrac);
    truck setconfigvalue("p2p", "manualSpeed", utility::mph_to_ips(var_50b5f09dd0d126ad));
    wait 0.1;
  }
}

function private function_a886b49e6217085f(var_e5ca8555823fdc68) {
  var_e5ca8555823fdc68 vehicle_ai::function_c439ae025b2bf434();
  var_e5ca8555823fdc68 setconfigvalue("p2p", "brakeAtGoal", 0);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "goalThreshold", 500);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "steeringMultiplier", 2);
  var_e5ca8555823fdc68 setconfigvalue("p2p", "stuckTime", 4);
  var_e5ca8555823fdc68 thread function_132de2f505856d4d(level.var_8b52a2ec028e9797[0], 100, 300, 1);
}

function function_5d8870b91505c8e4() {}

function private function_6812f7d0ae662fee(var_9190a125fb44a540) {
  if(getdvarint(@ "hash_1664aee2f3a70148", 0)) {
    return;
  }

  spawnstructs = utility::getStructArray(var_9190a125fb44a540 + "_truck");
  trucks = [];

  foreach(var_1d524e1d297c3e1f in spawnstructs) {
    var_af9911eb2ed81274 = function_1efe1e2b8e1833d(var_1d524e1d297c3e1f);
    trucks = arraycombineunique(trucks, [var_af9911eb2ed81274]);
  }

  return trucks;
}

function private function_1efe1e2b8e1833d(var_1d524e1d297c3e1f) {
  var_af9911eb2ed81274 = function_7eb7b01f8b8f493f(var_1d524e1d297c3e1f);
  path = function_506c3bb91fa75265(var_1d524e1d297c3e1f);

  if(getdvarint(@ "hash_4694ddfad6ee484", 0)) {
    drawpath(path, (1, 0, 0));
  }

  var_af9911eb2ed81274 thread function_4b76c3bf4fdabdaf(path, var_1d524e1d297c3e1f);
  return var_af9911eb2ed81274;
}

function private function_7eb7b01f8b8f493f(var_1d524e1d297c3e1f) {
  var_1d524e1d297c3e1f.initai = 1;
  vehicle = vehicle::spawn(%"hash_532658b12d3530d5", var_1d524e1d297c3e1f);
  vehicle.team = "team_hundred_ninety";
  vehicle setscriptablepartstate("tag_light_front_right", "on");

  if(!vehicle hascomponent("p2p")) {
    vehicle addcomponent("p2p");
  }

  vehicle setconfigvalue("p2p", "brakeAtGoal", 0);
  vehicle setconfigvalue("p2p", "goalThreshold", 150);
  vehicle setconfigvalue("p2p", "steeringMultiplier", 1);
  vehicle setconfigvalue("p2p", "stuckTime", 4);

  if(var_1d524e1d297c3e1f.script_parameters) {
    function_31120fd67761fd56(vehicle, var_1d524e1d297c3e1f.script_parameters);
  } else {
    function_de28a6f9605befa6(vehicle);
  }

  return vehicle;
}

function private function_31120fd67761fd56(vehicle, var_15ba9cee61c14c39) {
  var_5200bf723a8daf6 = strtok(var_15ba9cee61c14c39, ",");

  foreach(var_dca0c4583999e3a8 in var_5200bf723a8daf6) {
    var_ed77f006c3cf0cd0 = int(var_dca0c4583999e3a8[0]);

    if(var_ed77f006c3cf0cd0 > 1 && !vehicle.var_c19293e28cbc4187) {
      vehicle.var_c19293e28cbc4187 = 1;
    }

    if(var_ed77f006c3cf0cd0 > 7) {
      assertmsg("<dev string:x10c>");
      continue;
    }

    agent_type = "sat_ob_enemy_basic_grunt";
    var_ef88d4a0e1014bf5 = strtok(var_dca0c4583999e3a8, "_");

    if(var_ef88d4a0e1014bf5[1]) {
      switch (var_ef88d4a0e1014bf5[1]) {
        case #"hash_b2116949ba13eb10":
          break;
        case #"hash_9720226c58ca6428":
          agent_type = "sat_ob_enemy_specialist_rocketeer";
          break;
        case #"hash_fa50aff6bd82e7df":
          agent_type = "sat_ob_enemy_basic_grunt_sg";
          break;
        case #"hash_9005b46c55264681":
          agent_type = "sat_ob_enemy_basic_soldier";
          break;
        case #"hash_fa50aef6bd82e64c":
          agent_type = "sat_ob_enemy_basic_specialforce";
          break;
        case #"hash_90029a6c5523defc":
          agent_type = "sat_ob_enemy_basic_grunt_sniper";
          break;
        case #"hash_2f2d546c2247838f":
          agent_type = "sat_ob_enemy_basic_grunt_lmg";
          break;
      }
    }

    agent = mp_agent::spawnnewagentaitype(agent_type, (0, 0, 0), (0, 0, 0), "team_hundred_ninety");
    agent.script_startingposition = var_ed77f006c3cf0cd0;
    vehicle thread vehicle_aianim::guy_enter(agent);
    function_457ea77103c1978d(agent);
  }
}

function private function_de28a6f9605befa6(vehicle) {
  var_e060b1928b0814d3 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");
  var_e060b1928b0814d3.script_startingposition = 0;
  vehicle thread vehicle_aianim::guy_enter(var_e060b1928b0814d3);
  var_e060b2928b081706 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt", (0, 0, 0), "team_hundred_ninety");
  var_e060b2928b081706.script_startingposition = 2;
  vehicle thread vehicle_aianim::guy_enter(var_e060b2928b081706);
  var_e060b3928b081939 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");
  var_e060b3928b081939.script_startingposition = 3;
  vehicle thread vehicle_aianim::guy_enter(var_e060b3928b081939);
  function_457ea77103c1978d(var_e060b2928b081706);
  function_457ea77103c1978d(var_e060b3928b081939);
  vehicle.var_c19293e28cbc4187 = 1;
}

function private function_d3bc986d6d221fd() {
  vehicle = self;
  driver = vehicle.driver;
  var_a2ba0bedbbe51c3e = isDefined(driver);
  var_6b38855a3a7f3c5e = driver.health > 0;
  var_f0996de1a28b9cb0 = vehicle.health / vehicle.maxhealth > 0;
  return !var_a2ba0bedbbe51c3e || !var_6b38855a3a7f3c5e || !var_f0996de1a28b9cb0;
}

function private function_657277de0ae90c88() {
  vehicle = self;

  if(!vehicle.var_c19293e28cbc4187) {
    return false;
  }

  foreach(agent in vehicle.riders) {
    if(isalive(agent) && agent.vehicle_position > 1) {
      return false;
    }
  }

  return true;
}

function private function_4b76c3bf4fdabdaf(var_9333b5d1569348f4, var_1d524e1d297c3e1f) {
  vehicle = self;
  player_vehicle = level.Capricorn.truck;
  vehicle endon(#"death_or_disconnect");
  player_vehicle endon(#"death_or_disconnect");
  player_speed = player_vehicle vehicle_gettopspeedforward();
  start_speed = var_1d524e1d297c3e1f.script_noteworthy ? int(var_1d524e1d297c3e1f.script_noteworthy) : player_speed;
  var_3cd33f58dcf3619c = var_1d524e1d297c3e1f.script_label ? int(var_1d524e1d297c3e1f.script_label) : 3000;
  var_c602fb1e8880a1de = var_1d524e1d297c3e1f.script_objective ? int(var_1d524e1d297c3e1f.script_objective) : 90;
  vehicle.var_58a985c3f04f387d = start_speed;
  vehicle vehicle_settopspeedforward(player_speed + 15);
  vehicle.state = "idle";
  vehicle.var_400c01d4a3648df4 = vehicle.var_58a985c3f04f387d;
  var_4f959e5dfb46229b = 2147483647;
  last_node = utility::function_f1933af772476229(var_9333b5d1569348f4);

  if(getdvarint(@ "hash_1e71d9df8945c052", 0)) {
    thread function_5557fa85db59f120(vehicle);
  }

  while(true) {
    waitframe();
    var_8b3960e85bd45b44 = vehicle vehicle_getspeed(0.5);
    var_82fc813f395da0e9 = length(player_vehicle.origin - vehicle.origin);

    if(vehicle.state == "idle") {
      if(var_82fc813f395da0e9 < var_3cd33f58dcf3619c) {
        vehicle thread function_132de2f505856d4d(var_9333b5d1569348f4, vehicle.var_400c01d4a3648df4, 1, 1);
        vehicle setconfigvalue("p2p", "checkStuck", 1);
        vehicle.path = var_9333b5d1569348f4;
        vehicle.state = "active";
      }

      continue;
    }

    if(vehicle.state == "active") {
      if(vehicle function_d3bc986d6d221fd()) {
        vehicle.state = getdvarint(@ "hash_f34e277cd7d49b67", 0) ? "done" : "crash";
        continue;
      }

      if(vehicle function_657277de0ae90c88() && !getdvarint(@ "hash_f34e277cd7d49b67", 0)) {
        vehicle.state = "crash";
        continue;
      }

      var_d84bf6079efd2249 = length2dsquared(last_node.origin - vehicle.origin);

      if(var_d84bf6079efd2249 < 90000) {
        vehicle.state = "done";
        continue;
      }

      var_82fc813f395da0e9 = length(player_vehicle.origin - vehicle.origin);
      var_23acde581789b5ca = var_82fc813f395da0e9 < var_4f959e5dfb46229b;
      var_9092fdb77933d313 = var_82fc813f395da0e9 > var_3cd33f58dcf3619c;
      var_7c0e21ae08c25b8 = vectornormalize2(anglesToForward(vehicle.angles));
      var_ebc4e5ae2fe76e42 = vectornormalize2(player_vehicle.origin - vehicle.origin);
      var_7b04e4f34cbe486f = clamp(vectordot(var_7c0e21ae08c25b8, var_ebc4e5ae2fe76e42), -1, 1);
      var_5154e5d2ce0495af = var_c602fb1e8880a1de > acos(var_7b04e4f34cbe486f);

      if(var_5154e5d2ce0495af && var_1d524e1d297c3e1f.script_objective) {
        var_50b5f09dd0d126ad = player_vehicle vehicle_getspeed();
        vehicle setconfigvalue("p2p", "manualSpeed", utility::mph_to_ips(var_50b5f09dd0d126ad));
        vehicle.var_400c01d4a3648df4 = var_50b5f09dd0d126ad;
        vehicle setconfigvalue("p2p", "goalThreshold", 150);
      } else if(!var_9092fdb77933d313) {
        vehicle.var_400c01d4a3648df4 = min(vehicle.var_58a985c3f04f387d, vehicle.var_400c01d4a3648df4 + 1);
        vehicle setconfigvalue("p2p", "manualSpeed", utility::mph_to_ips(vehicle.var_400c01d4a3648df4));
      } else {
        vehicle.var_400c01d4a3648df4 = max(0, vehicle.var_400c01d4a3648df4 - 1);
        vehicle setconfigvalue("p2p", "manualSpeed", utility::mph_to_ips(vehicle.var_400c01d4a3648df4));
      }
    }

    var_4f959e5dfb46229b = var_82fc813f395da0e9;

    if(vehicle.state == "done") {
      vehicle setconfigvalue("p2p", "brakeAtGoal", 1);
      break;
    }

    if(vehicle.state == "crash") {
      vehicle notify(#"hash_89cb3aad9261cf8a");
      current_speed = vehicle vehicle_getspeed();
      var_a3bd7152bb362326 = vectornormalize2(vehicle.origin - player_vehicle.origin);
      var_61737a7fa60755d7 = vectornormalize2(anglestoright(vehicle.angles));
      var_87252ee3478f9bcd = vectordot(var_a3bd7152bb362326, var_61737a7fa60755d7) > 0 ? var_61737a7fa60755d7 : var_61737a7fa60755d7 * -1;
      forward_distance = mapfloat(0, utility::mph_to_ips(vehicle.var_58a985c3f04f387d), 1000, 1500, current_speed);
      var_287dd1eda5e53859 = var_87252ee3478f9bcd * 300 + anglesToForward(vehicle.angles) * forward_distance;
      var_563077355ebfb20d = vehicle.origin + var_287dd1eda5e53859;
      vehicle function_eb88c4e66edbc855("p2p", "goalPoint", var_563077355ebfb20d);

      if(getdvarint(@ "hash_4eac145793cb91a0", 0)) {
        sphere(var_563077355ebfb20d, 48, (1, 0, 1), 0, 3000);
        line(vehicle.origin, var_563077355ebfb20d, (1, 1, 1), 1, 0, 3000);
      }

      result = utility::waittill_any_return("near_goal", "collision");
      vehicle function_eb88c4e66edbc855("p2p", "brake", 1);
      vehicle.state = "done";
      break;
    }
  }
}

function function_132de2f505856d4d(struct_array, speed, setmaxspeed, var_a806fa27d4c8f0a8) {
  self notify(#"hash_89cb3aad9261cf8a");
  self endon(#"hash_89cb3aad9261cf8a");
  self endon(#"hash_c8ed063a05f880b1");
  self endon(#"death");
  self endon(#"unloaded");

  if(!isDefined(speed) && !isDefined(self.var_2c37025c6a0e1fe9)) {
    assertmsg("<dev string:x180>");
    return "path_blocked";
  }

  if(setmaxspeed && isDefined(speed)) {
    self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed));
  }

  var_f77c932278f5d416 = undefined;

  if(var_a806fa27d4c8f0a8) {
    var_f77c932278f5d416 = utility::function_f1933af772476229(struct_array);
  }

  foreach(var_91924ab1040d73db in struct_array) {
    var_c65210324564022c = 22500;

    if(isDefined(self.var_c65210324564022c)) {
      var_c65210324564022c = self.var_c65210324564022c;
    }

    if(distancesquared(self.origin, var_91924ab1040d73db.origin) < var_c65210324564022c) {
      continue;
    }

    self function_eb88c4e66edbc855("p2p", "goalPoint", var_91924ab1040d73db.origin);

    if(var_a806fa27d4c8f0a8 && var_91924ab1040d73db.origin == var_f77c932278f5d416.origin) {
      self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
    }

    self.goalpoint = var_91924ab1040d73db.origin;
    result = utility::waittill_any_return("near_goal", "path_blocked");

    if(var_91924ab1040d73db.script_noteworthy) {
      var_c45c37f6440d19a7 = int(var_91924ab1040d73db.script_noteworthy);
      self.var_58a985c3f04f387d = var_c45c37f6440d19a7;
    }

    if(result == "path_blocked") {
      return "path_blocked";
    }
  }

  return "near_goal";
}

function private function_cab63db743a4c131() {
  var_393c1221201528c9 = undefined;
  min_distance = 3.40282e+38;

  foreach(truck in level.var_d466d0939b123240) {
    if(!isDefined(truck)) {
      continue;
    }

    if(1 && truck.state != "active") {
      continue;
    }

    if(true) {
      var_2552bae07c2a7d91 = anglesToForward(self.angles);
      player_forward = vectornormalize2((var_2552bae07c2a7d91[0], var_2552bae07c2a7d91[1], 0));
      var_6c41bbfbf850fbb5 = vectornormalize2((truck.origin[0] - self.origin[0], truck.origin[1] - self.origin[1], 0));
      var_f9dc7e9810ca18bc = 45;
      var_f33be2f542a753e9 = cos(var_f9dc7e9810ca18bc);
      var_fd455b3446a036c1 = vectordot(player_forward, var_6c41bbfbf850fbb5);
      var_149e221deeac3498 = var_fd455b3446a036c1 > var_f33be2f542a753e9;

      if(!var_149e221deeac3498) {
        continue;
      }
    }

    distance = distance(self.origin, truck.origin);

    if(distance < min_distance) {
      min_distance = distance;
      var_393c1221201528c9 = truck;
    }
  }

  return [var_393c1221201528c9, min_distance];
}

function private function_e98b86ab3b390a85(var_393c1221201528c9, var_e821dee218e0c546) {
  var_b6a4d336bdd64ace = self vehicle_getspeed();
  printtoscreen2d(1000, 800, "<dev string:x1e9>" + var_b6a4d336bdd64ace + "<dev string:x1f8>" + var_e821dee218e0c546, (1, 1, 1), 1.5, 1);

  if(isDefined(var_393c1221201528c9)) {
    sphere(var_393c1221201528c9.origin, 500, (1, 0, 1), 0, 1);
  }

  if(true) {
    player_forward = anglesToForward(self.angles);
    debug::function_cccfaecda82a4343(self.origin, player_forward, 750, 45, (1, 1, 0), 1, 2);
  }
}

function private function_c5ce2b7d0239c249() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3adc59b07825c1d");
  var_e821dee218e0c546 = 55;
  target_speed = var_e821dee218e0c546;
  var_c2eca9d83e0864ba = 0;
  var_222d757d6718e79e = var_e821dee218e0c546;
  var_b8e8869257893c1c = 0;

  while(true) {
    [var_393c1221201528c9, min_distance] = function_cab63db743a4c131();

    if(isDefined(var_393c1221201528c9)) {
      if(min_distance <= 500) {
        var_ef3af3696216e4e4 = 48;
      } else {
        var_ef3af3696216e4e4 = 55;
      }

      if(target_speed != var_ef3af3696216e4e4) {
        var_c2eca9d83e0864ba = gettime();
        var_222d757d6718e79e = var_e821dee218e0c546;
        target_speed = var_ef3af3696216e4e4;
        var_b8e8869257893c1c = 1;
      }

      if(var_b8e8869257893c1c) {
        elapsed_time = (gettime() - var_c2eca9d83e0864ba) / 1000;
        var_25a84f765ff9a9d1 = clamp(elapsed_time / 1, 0, 1);
        var_e821dee218e0c546 = math::lerp(var_222d757d6718e79e, target_speed, var_25a84f765ff9a9d1);
        self vehicle_settopspeedforward(var_e821dee218e0c546);

        if(var_25a84f765ff9a9d1 >= 1) {
          var_b8e8869257893c1c = 0;
          var_e821dee218e0c546 = target_speed;
        }
      }
    }

    if(getdvarint(@ "hash_b6adc4f82d2dd9d1", 0)) {
      function_e98b86ab3b390a85(var_393c1221201528c9, var_e821dee218e0c546);
    }

    waitframe();
  }
}

function function_872eef42ae5b98f1() {}

function private function_457ea77103c1978d(agent) {
  agent.favoriteenemy = vehicle_occupancy::get_driver(level.Capricorn.truck);
  agent function_2ef9eb3349906d00(100000);
  agent function_630eac6fd6900a61("sat_ob_combat_capricorn_high_vis", 1);
  agent.baseaccuracy = 1000;
}

function function_3350619277db6691() {}

function private function_9faa81ba4158c95e() {
  var_5758cedd68c9cb89 = getnoentvolumearray("chase_chopper_trigger_start", #targetname)[0];
  trigger::makeenterexittrigger(var_5758cedd68c9cb89, &function_c6027491f81f8c90, undefined, undefined, undefined, undefined, undefined);
}

function private function_c6027491f81f8c90(ent, trigger) {
  if(getdvarint(@ "hash_f07d736fd646cba8", 0)) {
    return;
  }

  namespace_a3ded3dd139b27f7::chopper_init();
  function_827c34f759466fe1();
  spawn_struct = utility::getStruct("chase_chopper_start", "targetname");
  var_27e831c98e50e8f8 = spawnStruct();
  var_27e831c98e50e8f8.var_b2596b0f06a9e7a1 = [];
  var_27e831c98e50e8f8.bossname = "chopper";
  var_27e831c98e50e8f8.spawned = 0;
  var_27e831c98e50e8f8.activity = self;
  var_27e831c98e50e8f8.var_8c78435105a9f582 = 1;
  var_27e831c98e50e8f8.spawnloc = spawn_struct.origin;
  var_27e831c98e50e8f8.patrolpath = spawn_struct;
  var_27e831c98e50e8f8 namespace_a3ded3dd139b27f7::chopper_spawn();
  thread function_40c0179791f410b7(var_27e831c98e50e8f8.chopper);
  thread function_b735fbecb64ddc6d(var_27e831c98e50e8f8.chopper);
  level.var_f57461bacf7db410 = var_27e831c98e50e8f8.chopper;
}

function private function_b735fbecb64ddc6d(chopper) {
  chopper endon(#"death_or_disconnect");
  chopper.var_739dc5b5cc2a65e9 = 1;
  chopper.currentstate = "idle";
  chopper notify(#"state_change");
  chopper vehicle_setspeed(80, 30, 50);
  chopper setmaxpitchroll(10, 10);
  chopper setneargoalnotifydist(300);
  childthread function_fe59b22d3ba6dadd(chopper, "chase_chopper_start");
  var_a2c61dce4a892484 = getnoentvolumearray("chase_chopper_trigger_barricade", #targetname)[0];
  var_a2c61dce4a892484 waittill(#"trigger", player);
  childthread function_fe59b22d3ba6dadd(chopper, "chase_chopper_barricade");
  var_9f966983b0b5b1b6 = getnoentvolumearray("chase_chopper_trigger_end", #targetname)[0];
  var_9f966983b0b5b1b6 waittill(#"trigger", player);
  childthread function_fe59b22d3ba6dadd(chopper, "chase_chopper_end");
  chopper childthread function_5905cbc09eec1749();

  iprintlnbold("<dev string:x205>");
}

function private function_20f911f14580114(chopper, var_b8b3fa6f824aa45c, spawn_struct) {
  chopper endon(#"death_or_disconnect");
  chopper.var_739dc5b5cc2a65e9 = 1;
  chopper.currentstate = "idle";
  chopper notify(#"state_change");
  var_7c47e572f61777fd = spawnStruct();
  var_829ec0edd2facc82 = var_b8b3fa6f824aa45c[1].origin - var_b8b3fa6f824aa45c[0].origin;
  var_7c47e572f61777fd.origin = var_829ec0edd2facc82 * 0.9 + var_b8b3fa6f824aa45c[0].origin;
  var_7c47e572f61777fd.angles = vectortoangles(var_829ec0edd2facc82 * -1);
  chopper vehicle_helisetai(chopper.origin, 0, undefined, undefined, undefined, 1, 180, undefined, 0, 1, 0, 0, 1);
  wait 1;
  chopper vehicle_teleport(var_7c47e572f61777fd.origin, var_7c47e572f61777fd.angles, 0);
  var_29599ea9a802ec2b = getnoentvolumearray("chase_chopper_video", #targetname);

  if(!var_29599ea9a802ec2b[0]) {
    assertmsg("<dev string:x21d>");
    return;
  }

  var_29599ea9a802ec2b[0] waittill(#"trigger");
  chopper.var_739dc5b5cc2a65e9 = 0;
  chopper.fpatrol = 1;
  chopper vehicle_setspeed(150, 100);
}

function private function_40c0179791f410b7(chopper, var_fdd9f4374ec4c129) {
  chopper endon(#"death_or_disconnect");

  if(level.Capricorn.truck) {
    level.Capricorn.truck endon(#"death_or_disconnect");
  }

  var_9e3832fb888b40b4 = spawn("script_model", (0, 0, 0));
  var_9e3832fb888b40b4 setModel("tag_origin");
  var_9e3832fb888b40b4 forcenetfieldhighlod(1);
  var_9e3832fb888b40b4 linkTo(chopper, "tag_turret_attach", (0, 0, -15), (10, 0, 0));
  playFXOnTag(utility::getfx("chase_spotlight"), var_9e3832fb888b40b4, "tag_origin");
}

function private function_827c34f759466fe1() {
  level.var_db391e86c6c1bbc2 = 250;
  level.var_adaaa86b7b5a18b6 = 160000;
  level.var_c582f0f1f598788e = 2;
  level.var_da9d0112ff45d16b = 5;
  level.var_1c413c0f520b77a1 = 1000;
  level.var_ef819189ba3c6250 = 15000;
  level.var_1b807c86f79fc8d6 = 32;
  level.var_c15d0d0ad1e767fb = 18;
  level.var_3375c4f7793b4ccb = 8;
  level.var_1be27c807e9e9d09 = 6;
  level.var_c915f7191eab3985 = 155;
  level.var_c915f4191eab32ec = 75;
  level.var_c915f5191eab351f = 10;
  level.var_e05429687d6711be = 1;
  level.var_9b32f3255542d1f7 = 12000;
  level.var_89ef72f6589587f0 = 0;
  level.var_a9f499aba9fe4113 = 1;
  level.var_59e1d7f72751378 = 1;
  level.var_be17f6f2696e1d1a = 0;
}

function private function_fe59b22d3ba6dadd(chopper, var_dc6a4b4b351da087) {
  self notify(#"hash_f24becb67dc62629");
  self endon(#"hash_f24becb67dc62629");
  chopper endon(#"death_or_disconnect");
  start_struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");

  if(!isDefined(start_struct)) {
    return;
  }

  current_struct = start_struct;
  index = 1;

  while(true) {
    var_45d36b246d507920 = !current_struct.target;
    chopper setvehgoalpos(current_struct.origin, var_45d36b246d507920);
    chopper utility::waittill_any("goal_reached", "goal");

    if(var_45d36b246d507920) {
      break;
    }

    next_struct = utility::getStruct(current_struct.target, "targetname");

    if(!isDefined(next_struct)) {
      break;
    }

    current_struct = next_struct;
  }

  chopper notify(#"chase_path_done");
}

function private function_5905cbc09eec1749() {
  level.Capricorn.truck endon(#"death");
  level.Capricorn.truck endon(#"hash_86096887582075b3");
  target = level.Capricorn.truck;
  utility::waittill_any("chase_path_done");
  var_d5589ee5743a6829 = getnoentvolumearray("noent_volume_trigger_flag_set", #classname);

  foreach(trigger in var_d5589ee5743a6829) {
    self.ignorelist[self.ignorelist.size] = trigger;
  }

  self.ignorelist[self.ignorelist.size] = target;
  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0);

  while(true) {
    var_969561182c7d9ad7 = getdvarfloat(@ "hash_234b4dcbf2c2f679", 0.1);
    var_e03161386946a626 = getdvarfloat(@ "hash_381d9451d23bef5", 1);
    var_c160db24b77ab0e8 = getdvarfloat(@ "hash_344dcd11567c9683", 1.5);
    var_4673c6f35a8dfe43 = getdvarfloat(@ "hash_667c4724e3b2fd91", 1);
    canseetarget = trace::ray_trace_passed(target.origin, self.origin, self.ignorelist, contentsoverride);

    if(canseetarget) {
      var_3dd01e37c2b15d16 = vectornormalize2(self.origin - target.origin);
      newtarget = utility::spawn_script_origin(target.origin + var_3dd01e37c2b15d16 * 3000);
      self setturrettargetvec(newtarget.origin);
      self setturretscriptcontrolled(1, 0);
      newtarget moveTo(target.origin, var_4673c6f35a8dfe43);

      if(namespace_a3ded3dd139b27f7::function_bb22e86ba4ac109d(newtarget)) {
        namespace_a3ded3dd139b27f7::function_86c1334ea4ea9021(newtarget, randomfloatrange(var_e03161386946a626, var_c160db24b77ab0e8));
      }

      wait var_969561182c7d9ad7;
    }

    waitframe();
  }
}

function function_3e092c4093945972() {}

function private function_88533d96f76311e4() {
  debugpos = [(-28311, -47902, -1304), (-27906, -47595, -1304), (-26841, -47614, -1304), (-26100, -48037, -1304), (-25447, -48352, -1304)];
  return debugpos;
}

function function_b765d597f14478c2(patharray) {
  debugcolor = [(0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 0)];

  foreach(primaryindex, pathstruct in patharray) {
    drawpath(pathstruct, debugcolor[primaryindex]);
  }
}

function private drawpath(originarray, color) {
  foreach(index, node in originarray) {
    sphere(node, 10, color, 0, 200000);

    if(isDefined(originarray[index + 1])) {
      line(node, originarray[index + 1], (1, 1, 1), 1, 0, 200000);
    }
  }
}

function private function_689617f34139e69d(chopper, var_9e3832fb888b40b4) {
  chopper endon(#"death_or_disconnect");
  sphere(chopper.origin, 48, (0, 1, 1), 0, 20000);

  while(true) {
    sphere(var_9e3832fb888b40b4.origin, 32, (1, 0, 0), 0, 1);
    sphere(chopper.origin, 32, (0, 1, 0), 0, 1);
    waitframe();
  }
}

function private function_5557fa85db59f120(truck) {
  truck endon(#"death_or_disconnect");

  while(true) {
    color["<dev string:x23a>"] = (0, 1, 0);
    color["<dev string:x241>"] = (1, 0, 0);
    color["<dev string:x246>"] = (86, 30, 0);
    color["<dev string:x24c>"] = (1, 1, 1);
    print3d(truck.origin + (0, 0, 120), (truck.state ?? "<dev string:x251>") + "<dev string:x252>" + truck.var_400c01d4a3648df4, color[truck.state] ?? (0, 0, 0), 1, 2, 1, undefined);
    waitframe();
  }
}

function private function_a98cad1cfc2719e4(player_vehicle) {
  player_vehicle endon(#"death_or_disconnect");

  while(true) {
    sphere(player_vehicle.origin, 300, (1, 0, 0), 1, 1);
    player_velocity = player_vehicle vehicle_getvelocity();
    var_7e679d7116a3020c = player_vehicle.origin + player_velocity * 0.12;
    sphere(var_7e679d7116a3020c, 20, (1, 1, 0), 0, 1);
    waitframe();
  }
}

# /