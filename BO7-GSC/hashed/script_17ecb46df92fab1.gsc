/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17ecb46df92fab1.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2b51dca51198db31;
#using script_30a611dc97bb45c;
#using script_48437a83a49fc22f;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\visibility_mode;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\sentientpoolmanager;

#namespace namespace_afd630c962d60666;

function private autoexec main() {
  scriptable::scriptable_adddamagedcallback(&function_8a1319f5b1d357fa);
}

function function_d664e23d9508b462(spawnoptions, drone) {
  if(!drone) {
    drone = spawn("script_model", spawnoptions.spawnpos);
  }

  drone setModel(%"veh_sat_mil_air_drone_dart_leader_guild");
  drone setCanDamage(spawnoptions.candamage);

  if(spawnoptions.enableaimassist) {
    drone enableaimassist();
  }

  drone.spawn_pos = spawnoptions.spawnpos;
  drone.angles = spawnoptions.spawn_angles ?? (0, 0, 0);
  drone.canmove = spawnoptions.canmove;
  drone.var_9022408701f3753a = spawnoptions.var_2e324f70088600b3;
  drone.goal = spawnoptions.goal ?? #"none";
  drone.var_688e07a34705454 = spawnoptions.var_688e07a34705454 ?? 1;
  drone.var_ab7bc43443a29388 = spawnoptions.var_ab7bc43443a29388;
  drone.var_1cb68d8eeac5c90d = spawnoptions.var_1cb68d8eeac5c90d ?? 0;
  drone.var_1b31c832a6f16282 = spawnoptions.var_1b31c832a6f16282 ?? 0;
  drone.showhealthbar = spawnoptions.showhealthbar ?? 1;
  drone.var_56650dc2c7bb34db = spawnoptions.var_56650dc2c7bb34db ?? 1;
  drone.vehiclename = "ob_guild_drone";
  drone.hackable = spawnoptions.hackable ?? 1;
  drone.var_d2239bfa942af92e = spawnoptions.var_d2239bfa942af92e ?? 0;
  drone.var_26ad585bf3f8d930 = spawnoptions.var_2858c1d9ffae3f84;
  drone.difficulty = spawnoptions.difficulty_region;
  function_2021bb53c318b078(drone);
  drone.type = % "hash_75c76fe24e93a2fe";
  drone.var_d62ad5bfd64ba592 = "tag_origin";
  drone sentientpoolmanager::registersentient("Drone", "team_hundred_ninety");
  drone.maxarmorhealth = drone.armorhealth;

  if(drone.showhealthbar) {
    drone.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_206c315a33469052");
    drone.var_24954f14e27b448d = 1;
  }

  drone.memory = {
    #var_81bb986a1433bb6c: [], #var_2a5c0d88e54aec6b: []
  };
  drone.var_b2d6e771d0fc22c9 = 0.5;
  drone.var_6d88f8399971800f = spawnoptions.var_6d88f8399971800f ?? 0;

  if(!level utility::issharedfuncdefined(#"flying_drone_unit", #"hack")) {
    level utility::registersharedfunc(#"flying_drone_unit", #"hack", &function_3ebe82fd94134869);
  }

  drone emp_debuff::set_start_emp_callback(&function_845783c9545e30d0);
  drone emp_debuff::set_clear_emp_callback(&remove_emp);
  drone thread function_cf1cc23975f9c938();

  if(drone.canmove) {
    drone thread function_afbbd06f0ab74b0b(undefined, undefined, "main_drone_destroyed");
    drone thread functionals_utility::function_3d1c0cb00ce4d44e(20, 10, 7, "main_drone_destroyed");
    drone thread function_ee97628f4ae363d2(1, drone.var_cf18d9f8c9aadf2c ?? 1, "main_drone_destroyed");
  }

  visibility_mode::function_3afc3bc470c80e61(drone, "team_hundred_ninety");

  if(!isDefined(level.var_2bf7293aea305a40)) {
    level.var_2bf7293aea305a40 = [];
  }

  level.var_2bf7293aea305a40[level.var_2bf7293aea305a40.size] = drone;
  drone thread function_c905b1cd9125edb3();
  drone enableplayermarks(#"air_killstreak");
  return drone;
}

function private function_cf1cc23975f9c938() {
  self endon(#"main_drone_destroyed");

  while(true) {
    utility::waittill_any("player_scanned", "damage");
    thread function_987267bfa7b86c4d();
  }
}

function private function_ee97628f4ae363d2(var_814a15afca8d55db, var_bb87da9f15b57fae, var_6e280f6980dd5e8d = "death") {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self endon(var_6e280f6980dd5e8d);

  while(true) {
    waitframe();

    if(!self.targetplayer) {
      continue;
    }

    if(function_80f6e0b383eae3aa(var_814a15afca8d55db)) {
      self.var_9e9bed3107ce8f37 = self.targetplayer.origin;

      if(var_bb87da9f15b57fae) {
        wait var_bb87da9f15b57fae;
      }

      radius = var_814a15afca8d55db ? self.var_82cedb79f1d56e1 : self.options.var_75fab83acb648e4e ?? 500;
      function_9878399de2b61b61(var_814a15afca8d55db, radius);

      if(!self.targetplayer && var_814a15afca8d55db) {
        self.goal = #"surveying";
        function_e0de4dce57ae487();
        self.undamaged = 1;
        thread function_dbc3536438aea5e0();
      }
    }
  }
}

function private function_80f6e0b383eae3aa(var_814a15afca8d55db) {
  if(self.targetplayer.ignoreme || self.targetplayer.notarget) {
    return true;
  }

  if(var_814a15afca8d55db) {
    var_3a6934f5e814b149 = squared(self.var_2062fb08de3993a8 ?? 3000);
    distance_to_target = distancesquared(self.origin, self.targetplayer.origin);
    return (distance_to_target > var_3a6934f5e814b149);
  }

  return false;
}

function private function_d3c06f20610ba5d2(new_target, debug) {
  player_name = new_target ? new_target.name : "<dev string:x24>";

  if(debug && getdvarint(@ "hash_b6b8f93be406d1f", 0)) {
    iprintlnbold(self.model + "<dev string:x2e>" + player_name);
  }

  self.targetplayer = new_target;
}

function private function_987267bfa7b86c4d() {
  self endon(#"main_drone_destroyed");
  self endon(#"hash_53309d9cf6cef8");
  function_b62d57c03a13139d();
  utility::waittill_any_timeout(self.var_4922a62c04b53c20, "engage_phase");
  function_5366327c25ea5eb2();
}

function private function_9878399de2b61b61(var_814a15afca8d55db, range, var_2a92d0455c1abe24) {
  nearby_players = function_8d5702a78871a50a(range, var_814a15afca8d55db);
  var_d9e7ebc44f3efd40 = get_closest_player(nearby_players, self.origin, range, var_2a92d0455c1abe24);
  function_d3c06f20610ba5d2(var_d9e7ebc44f3efd40);
}

function private get_closest_player(players, origin, range, var_2a92d0455c1abe24) {
  closest_player = undefined;

  if(players.size > 0) {
    closest_player = function_47c86977a18df38b(players, origin, range);
  }

  if(!closest_player && var_2a92d0455c1abe24) {
    closest_player = function_c2373db857efa03(self);
  }

  return closest_player;
}

function private function_8d5702a78871a50a(var_67f9e5a5f6aed92, var_b395025508cd4e57) {
  if(var_b395025508cd4e57) {
    var_f6d222dbcda46de3 = self.var_6f8e1815c814e080;
    var_c173c434c2094226 = var_f6d222dbcda46de3 / 2;
    scanradius = function_ee89ab08490d7bc9();
    var_ca7a4c4ac978f83a = (self.origin[0], self.origin[1], self.origin[2] - var_f6d222dbcda46de3);
    nearbyplayers = utility::playersincylinder(var_ca7a4c4ac978f83a, scanradius, undefined, var_c173c434c2094226);
  } else {
    nearbyplayers = getplayersinradius(self.origin, var_67f9e5a5f6aed92);
  }

  if(nearbyplayers) {
    validplayers = [];

    foreach(player in nearbyplayers) {
      if(!player.ignoreme && !player.notarget) {
        validplayers[validplayers.size] = player;
      }
    }
  }

  return validplayers;
}

function private function_2021bb53c318b078(drone) {
  var_3af1960784817aa8 = drone.var_26ad585bf3f8d930.var_3af1960784817aa8;
  var_5b5f27d5b9e3ff84 = drone.var_26ad585bf3f8d930.dronedifficulty;
  var_f263818e27888a37 = drone.var_26ad585bf3f8d930.var_16f2e0e09b0d8793;

  if(!var_3af1960784817aa8 || !var_5b5f27d5b9e3ff84 || !var_f263818e27888a37) {
    assertmsg("<dev string:x42>");
  }

  difficultysettings = drone function_2d29a63cff8b23fc(var_5b5f27d5b9e3ff84, var_f263818e27888a37);
  function_992019640fb9a57e(drone, difficultysettings.difficulty);
  drone.var_1c67e5c5413c223 = difficultysettings.lootitemlist;
  drone.var_930b0c0fc700f36a = difficultysettings.var_96656a7c0b586e3e;
  drone.var_d13e9fbd20acbc22 = squared(var_3af1960784817aa8.var_d527fe070d34d975);
  drone.var_6f8e1815c814e080 = var_3af1960784817aa8.var_9d6e5c4f83529fed;
  drone.var_6f6b0e15c7ee82ca = var_3af1960784817aa8.var_9d4b464f832c27d3;
  drone.var_5e66b7c01aeca260 = var_3af1960784817aa8.var_6f91fe8c43809c29;
  drone.var_a4680a90389f44d6 = var_3af1960784817aa8.var_1b296c2e6e6d9a93;
  drone.var_4922a62c04b53c20 = var_3af1960784817aa8.var_e78c1777d326e787;
  drone.pingtimeout = var_3af1960784817aa8.var_492ad2865ab05fc4;
  drone.var_82cedb79f1d56e1 = var_3af1960784817aa8.var_9fc76fa9c11fbf46;
  drone.var_93d0a1ef52131fb1 = var_3af1960784817aa8.var_f12362f801752580;
  drone.var_cf18d9f8c9aadf2c = var_3af1960784817aa8.var_ba9d47e7795035fc;
  drone.var_2062fb08de3993a8 = var_3af1960784817aa8.var_91c5217173fdf4fb;
}

function private function_2d29a63cff8b23fc(var_5b5f27d5b9e3ff84, var_f263818e27888a37) {
  var_e4a80e08afb25296 = var_5b5f27d5b9e3ff84.lvl1difficulty;
  var_ebb91a48b05fc839 = var_f263818e27888a37.var_fded57a906944459;

  switch (self.difficulty) {
    case #"hash_af83e47edfa8900a":
      var_e4a80e08afb25296 = var_5b5f27d5b9e3ff84.lvl2difficulty;
      var_ebb91a48b05fc839 = var_f263818e27888a37.var_2a3903fe77396bac;
      break;
    case #"hash_5343b465e56ec9a4":
      var_e4a80e08afb25296 = var_5b5f27d5b9e3ff84.lvl3difficulty;
      var_ebb91a48b05fc839 = var_f263818e27888a37.var_a10af3d6b2113d87;
      break;
    case #"hash_651f76c0ad6741ec":
    case #"hash_c0250ffc2e87f2ff":
      var_e4a80e08afb25296 = var_5b5f27d5b9e3ff84.var_bd1cf01969b3d151;
      var_ebb91a48b05fc839 = var_f263818e27888a37.var_af4d91a169ad1dfa;
      break;
    default:
      break;
  }

  return {
    #var_96656a7c0b586e3e: var_ebb91a48b05fc839.var_d34b703260bcafbe, #lootitemlist: var_ebb91a48b05fc839.var_2850ce95abe69659, #difficulty: var_e4a80e08afb25296
  };
}

function private function_992019640fb9a57e(drone, difficultysettings) {
  drone.var_7be6faaa1a6873c6 = difficultysettings.dronemovement.var_b3026cfc7e4daf26;
  drone.var_c48a311adb63f5da = difficultysettings.dronemovement.var_edf875e30f2f8517;
  drone.var_7a09c045385eacee = difficultysettings.dronemovement.var_9afdf5191ed4751;
  drone.movedistance = difficultysettings.dronemovement.drone_movedistance;
  drone.var_d81786679468d05d = difficultysettings.dronemovement.var_68dfdedd55faba72;
  drone.var_4f9479db21cbaf60 = difficultysettings.dronemovement.var_aed01ab7cb6658fb;
  drone.var_3a68c0422a84c874 = difficultysettings.dronemovement.var_f6e6c625fc0fcdf1;
  drone.var_3416f07ffe6613e3 = difficultysettings.dronemovement.var_87d7945fbecb2fe2;
  drone.var_7d8f0434357faafa = difficultysettings.dronemovement.var_a5037729afceb0c5;
  drone.var_f1228992dbd300e1 = difficultysettings.dronemovement.var_582bb0ca7e32e33e;
  drone.var_9c314d416ddd1b3b = difficultysettings.var_2f81e488ee941e35.var_a7be53be8c562950 * 0.01;
  drone.var_5872025589d5212a = difficultysettings.var_2f81e488ee941e35.var_dba813c2547d1e65;
  drone.var_1fb9c0976545cc48 = difficultysettings.var_2f81e488ee941e35.var_26be19cde5d33b33;
  drone.var_5d4aa07606eb3b32 = difficultysettings.var_2f81e488ee941e35.var_2031e83d46a7615f;
  drone.var_a05cdaf885c11d8f = difficultysettings.var_2f81e488ee941e35.var_f8c8a53f06d60950;
  drone.var_8dfccfdc3bf47ba0 = difficultysettings.var_2f81e488ee941e35.var_5989e4df12b17be5;
  drone.var_bbaa752c5f96f86a = difficultysettings.var_2f81e488ee941e35.var_44b8cd2df6b9d533;
  drone.var_1ea01df8fa00c328 = difficultysettings.var_2f81e488ee941e35.var_cbd002da22a03c11;
  drone.var_1ddf4d1db13ee342 = difficultysettings.var_2f81e488ee941e35.var_662f523ec7d4c3a7;
  drone.maxhealth = difficultysettings.drone_maxhealth;
  drone.health = drone.maxhealth;
}

function function_ca8bc107d17150f6() {
  self notify(#"hash_1c1eb1e44b7c3811");
  self endon(#"hash_1c1eb1e44b7c3811");

  if(!self) {
    assertmsg("<dev string:x9f>");
    return;
  }

  if(self.activity_instance) {
    self.activity_instance endon(#"activity_ended");
    self.activity_instance endon(#"instance_destroyed");
  }

  self endon(#"main_drone_destroyed");
  self endon(#"hash_84941674cca5e76d");
  self endon(#"drone_cleaned_up");

  var_a0a51261374b507b = int(function_fca6a3a6f6163080(self) * 1 / level.framedurationseconds);

  while(true) {
    if(getdvarint(@ "harvesterorb_move", 1) == 0) {
      wait 1;
      continue;
    }

    if(!self.alert && self.targetplayer && distancesquared(self.targetplayer.origin, self.origin) < squared(self.var_a4680a90389f44d6)) {
      waitframe();
      continue;
    }

    if(self.var_6d88f8399971800f && !(self.alert || self.var_f6891b6fecc0bdbb)) {
      waitframe();
      continue;
    }

    move_time = function_fca6a3a6f6163080(self);
    var_b1dd718a8fbb3c1c = function_58b0e89a196a240(self.movedistance, 0, move_time);

    if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
      line(self.origin, var_b1dd718a8fbb3c1c, (0, 1, 0), 1, 0, var_a0a51261374b507b);
      debugstar(var_b1dd718a8fbb3c1c, (0, 1, 0), var_a0a51261374b507b, "<dev string:xd3>", 1);
    }

    function_ec33665e633e73f0(var_b1dd718a8fbb3c1c, move_time, 1);

    if(self.goal == #"surveying") {
      wait self.var_f1228992dbd300e1;
    }

    waitframe();
  }
}

function function_aba08bf509c70293(node) {
  self notify(#"hash_eb817ddaa909b735");
  self endon(#"hash_eb817ddaa909b735");

  if(!self) {
    assertmsg("<dev string:xdd>");
    return;
  }

  self endon(#"main_drone_destroyed");
  self endon(#"hash_84941674cca5e76d");
  self endon(#"drone_cleaned_up");
  move_time = function_fca6a3a6f6163080(self);
  currnode = node;

  while(currnode && currnode.target) {
    nextnode = utility::getStruct(currnode.target, "targetname");

    if(nextnode) {
      function_ec33665e633e73f0(nextnode.origin, move_time);
    }

    currnode = nextnode;
    wait self.var_f1228992dbd300e1;
  }
}

function function_e0de4dce57ae487() {
  self notify(#"hash_53309d9cf6cef8");
  self setscriptablepartstate(#"audio_loop", #"on");
  self setscriptablepartstate(#"Scanner", #"on");
  self setscriptablepartstate(#"light", #"on_idle");
}

function function_b62d57c03a13139d() {
  self.alert = 1;
  self setscriptablepartstate(#"Scanner", #"off");
  self setscriptablepartstate(#"audio_loop", #"on_alarm");
}

function function_5366327c25ea5eb2() {
  if(!self) {
    return;
  }

  self.alert = 0;
  self.var_f6891b6fecc0bdbb = 1;
  scriptable_state = self.var_56650dc2c7bb34db ? #"on_alarm" : #"on";
  utility::function_32b24db3127bff40(#"audio_loop", scriptable_state);
  self setscriptablepartstate(#"light", #"on_engaged");
}

function function_f24c24a7f6b84ad5() {
  self.canmove = 0;

  if(self.activity_instance) {
    self.activity_instance endon(#"activity_ended");
    self.activity_instance endon(#"instance_destroyed");
  }

  self endon(#"main_drone_destroyed");
  self endon(#"stop_moving");
  self endon(#"drone_cleaned_up");
  self notify(#"hash_84941674cca5e76d");

  var_a0a51261374b507b = int(4.5 / level.framedurationseconds);

  var_b1dd718a8fbb3c1c = function_58b0e89a196a240(self.var_d81786679468d05d, 0, self.var_7d8f0434357faafa);

  if(getdvarint(@ "hash_35fd8d2baf7e74ff", 0)) {
    line(self.origin, var_b1dd718a8fbb3c1c, (1, 0.5, 0), 1, 0, var_a0a51261374b507b);
    debugstar(var_b1dd718a8fbb3c1c, (1, 0.5, 0), var_a0a51261374b507b, "<dev string:x11a>", 1);
  }

  function_ec33665e633e73f0(var_b1dd718a8fbb3c1c, self.var_7d8f0434357faafa, 1);
  self setscriptablepartstate("audio_move", "drone_move");
  thread function_ca8bc107d17150f6();
  self.canmove = 1;
}

function private function_754154cc2de43d5a(hackeffect, attacker) {
  if(hackeffect.var_bfc0167eb5f93d9d) {
    function_f6e4872b1d4f2fd4(self);
  }
}

function private function_3ebe82fd94134869(hackeffect, attacker) {
  if(hackeffect.hackduration) {
    foreach(ent in level.var_2bf7293aea305a40) {
      if(ent != self) {
        ent thread function_a153a610e50d7d7d(hackeffect.speedscale, hackeffect.hackduration * 0.001);
      }
    }
  }

  if(hackeffect.var_bfc0167eb5f93d9d) {
    function_f6e4872b1d4f2fd4(self);
    return;
  }

  if(hackeffect.hackduration) {
    thread function_a153a610e50d7d7d(hackeffect.speedscale, hackeffect.hackduration * 0.001);
  }
}

function private function_c905b1cd9125edb3() {
  drone = self;

  if(drone.activity_instance) {
    drone.activity_instance endon(#"activity_ended");
    drone.activity_instance endon(#"instance_destroyed");
  }

  drone endon(#"main_drone_destroyed");
  drone endon(#"drone_cleaned_up");
  drone.undamaged = 1;

  while(true) {
    waitframe();
    drone waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);
    dmg_struct = spawnStruct();
    dmg_struct.einflictor = einflictor;
    dmg_struct.objweapon = objweapon;
    dmg_struct.idamage = idamage;
    dmg_struct.smeansofdeath = smeansofdeath;
    drone.health += idamage;

    if(!isPlayer(eattacker)) {
      if(isPlayer(eattacker.owner)) {
        eattacker = eattacker.owner;
      } else {
        continue;
      }
    }

    drone damage_utility::function_723dcec170ec23be(eattacker);
    dmg_struct.eattacker = eattacker;
    drone function_98e8387747817ac(dmg_struct, eattacker, objweapon, smeansofdeath);
    drone.health -= int(dmg_struct.idamage);

    if(drone.undamaged) {
      drone.undamaged = 0;
      drone notify(#"hash_12d8e3ac3a2908a8");
    }

    if(drone.activity_instance) {
      if(drone.activity_instance.state == "Idle") {
        activity_instance_common::function_46135a69bddfec2c(drone.activity_instance);
      }

      if(!activity_participation::function_e7fc1202ac164928(drone.activity_instance, eattacker)) {
        drone.activity_instance activity_participation::function_bc67362dace4370c(drone.activity_instance, eattacker, "PlayerJoinedDamage");
      }
    }

    if(!drone function_e8d97a70c54ec7e7()) {
      drone thread smoke();
    }

    if(drone.canmove) {
      if(getdvarint(@ "harvesterorb_move", 1)) {
        drone thread function_f24c24a7f6b84ad5();
        drone function_d3c06f20610ba5d2(eattacker, 1);

        if(drone.goal == #"surveying" && drone.targetplayer) {
          drone.goal = #"follow";
        }
      }
    }

    if(drone.health <= 0) {
      foreach(player in drone.var_57700436ec65d38c) {
        if(player == eattacker) {
          eattacker thread utility::callsharedfunc(#"player", #"doscoreevent", #"guild_drone_destroyed");
          continue;
        }

        player thread utility::callsharedfunc(#"player", #"doscoreevent", #"hash_65948b41ca684799");
      }
    }

    drone thread function_96802b2371d041a0(vdir, vpoint, dmg_struct);
  }
}

function private function_98e8387747817ac(dmg_struct, eattacker, objweapon, smeansofdeath) {
  function_6229eec46b16b31f(eattacker.var_1a7d1b6efaad038f, dmg_struct);
  dmg_struct.idamage = skill_damage_upgrade::function_d58c577b1023f91(dmg_struct.idamage, objweapon, eattacker);
  dmg_struct.idamage = function_8eab21742cb4b1d3(dmg_struct);

  if(isexplosivedamagemod(smeansofdeath) && self.var_93d0a1ef52131fb1) {
    dmg_struct.idamage *= self.var_93d0a1ef52131fb1;
  }
}

function private function_8a1319f5b1d357fa(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, modelindex, partname) {
  if(instance.type != "sat_ob_activity_drone_hunt") {
    return;
  }

  function_5464cd28c06e40b2(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, modelindex, partname);
}

function private function_5464cd28c06e40b2(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, modelindex, partname) {
  if(!isPlayer(eattacker)) {
    eattacker = eattacker.owner;
  }

  if(!eattacker || !isPlayer(eattacker) || !eattacker isconnected()) {
    return;
  }

  drone = instance.entity;
  dmg_struct = spawnStruct();
  dmg_struct.einflictor = einflictor;
  dmg_struct.objweapon = objweapon;
  dmg_struct.idamage = idamage;
  dmg_struct.smeansofdeath = smeansofdeath;
  dmg_struct.eattacker = eattacker;
  function_98e8387747817ac(dmg_struct, eattacker, objweapon, smeansofdeath);
  mp_agent_damage::function_eb8ba16055d6da7c(eattacker, drone, "none", smeansofdeath, objweapon, int(dmg_struct.idamage), shitloc, 0, undefined, 0, 0);
  eattacker damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
}

function private function_6229eec46b16b31f(var_f10bf13538ca77c6, dmg_struct) {
  foreach(func in var_f10bf13538ca77c6) {
    new_damage = self[[func]](dmg_struct);

    if(new_damage && new_damage != -1) {
      dmg_struct.idamage = new_damage;
    }
  }
}

function function_c2373db857efa03(playerparticipants) {
  drone = self;
  var_20f21aced9bb2d70 = undefined;

  if(playerparticipants.size > 0) {
    randomindex = randomintrange(0, playerparticipants.size);
    var_20f21aced9bb2d70 = playerparticipants[randomindex];
  }

  drone function_d3c06f20610ba5d2(var_20f21aced9bb2d70);
}

function private function_e8d97a70c54ec7e7() {
  return isDefined(self.vfx_smoke);
}

function private smoke() {
  self notify(#"hash_12bc25e0c41eb6d1");
  self endon(#"hash_12bc25e0c41eb6d1");
  self endon(#"death");

  if(!isDefined(self.vfx_smoke)) {
    self.vfx_smoke = utility::getfx("drone_damaged_smoke_vfx");
    playFXOnTag(self.vfx_smoke, self, "tag_origin");
  }

  utility::waittill_any("drone_cleaned_up");
  killfxontag(self.vfx_smoke, self, "tag_origin");
  self.vfx_smoke = undefined;
}

function function_dbc3536438aea5e0() {
  self notify(#"hash_b8d868f0ac5faa5a");
  self endon(#"hash_b8d868f0ac5faa5a");
  drone = self;
  drone endon(#"death");
  drone endon(#"damage");

  while(true) {
    scanradius = drone function_ee89ab08490d7bc9();
    nearbyplayers = function_8d5702a78871a50a(scanradius, 1);

    if(nearbyplayers.size >= 1) {
      var_9f089c22925181cf = nearbyplayers[0];
      drone notify(#"player_scanned");

      if(drone.activity_instance) {
        if(!activity_participation::function_e7fc1202ac164928(drone.activity_instance, var_9f089c22925181cf)) {
          activity_participation::function_bc67362dace4370c(drone.activity_instance, var_9f089c22925181cf, "PlayerJoinedOther");
        }

        if(drone.activity_instance.state == "Idle") {
          drone notify(#"hash_84941674cca5e76d");
          activity_instance_common::function_46135a69bddfec2c(drone.activity_instance);
          drone thread function_ca8bc107d17150f6();
        }
      }

      drone function_d3c06f20610ba5d2(var_9f089c22925181cf, 1);

      if(drone.goal == #"surveying") {
        drone.goal = #"follow";
      }

      break;
    }

    if(getdvarint(@ "hash_544d0f0b10ec00a4", 0)) {
      var_f6d222dbcda46de3 = drone.var_6f8e1815c814e080;
      var_ca7a4c4ac978f83a = (drone.origin[0], drone.origin[1], drone.origin[2] - var_f6d222dbcda46de3);
      utility::draw_capsule(var_ca7a4c4ac978f83a, scanradius, var_f6d222dbcda46de3, undefined, undefined, undefined, 5);
    }

    wait 0.5;
  }
}

function private function_ee89ab08490d7bc9() {
  var_f6d222dbcda46de3 = self.var_6f8e1815c814e080;
  return var_f6d222dbcda46de3 * tan(40);
}

function private function_fca6a3a6f6163080(drone) {
  if(drone.var_f6891b6fecc0bdbb) {
    return drone.var_3416f07ffe6613e3;
  }

  if(drone.alert) {
    return drone.var_3a68c0422a84c874;
  }

  return drone.var_4f9479db21cbaf60;
}

function private function_58b0e89a196a240(var_ebc0c3f579b79d49, var_d813b41229ff5a22, var_7992879a8f28af29) {
  drone = self;
  var_553798b39630e5e0 = var_ebc0c3f579b79d49 / 2;
  var_a551f98745155b38 = 0;
  var_444fd2dad0a6522b = 0;
  var_de3362ee26543401 = 0;
  var_60c587048d8780dc = 10;
  var_561b7e37bc25733b = 6;
  directions = drone function_1b697f7c55150386(var_d813b41229ff5a22);
  var_9d3948a6379e4780 = 0;

  var_a0a51261374b507b = int(var_7992879a8f28af29 * 1 / level.framedurationseconds);

  new_pos = drone.origin;

  while(true) {
    if(getdvarint(@ "hash_c686b2680dbb00a2", 0) == 2) {
      new_pos = drone function_8d581c582c31e50a();

      if(isDefined(new_pos)) {
        line(drone.origin, new_pos, (0, 1, 0), 1, 0, var_a0a51261374b507b);
        debugstar(new_pos, (0, 1, 0), var_a0a51261374b507b, "<dev string:x124>", 1);
        break;
      }
    }

    if(var_9d3948a6379e4780 >= directions.size) {
      directions = drone function_1b697f7c55150386(var_d813b41229ff5a22);
      var_9d3948a6379e4780 = 0;
      waitframe();
    }

    direction_vec = directions[var_9d3948a6379e4780];
    var_9d3948a6379e4780++;
    move_distance = var_ebc0c3f579b79d49;

    if(var_9d3948a6379e4780 > 1) {
      move_distance = randomfloatrange(var_553798b39630e5e0, var_ebc0c3f579b79d49);
    }

    forward = vectorNormalize(direction_vec) * move_distance + drone.origin;
    ground_pos = function_9449b8c8732d5b40(forward);
    elevation = function_8399761ad6cf92b7(drone);

    if(direction_vec == (0, 0, 1)) {
      if(elevation < var_553798b39630e5e0) {
        elevation = randomfloatrange(elevation, var_553798b39630e5e0);
      }
    }

    new_pos = (ground_pos[0], ground_pos[1], ground_pos[2] + elevation);
    exclude = drone function_ff84fddba0052fb4(new_pos);

    if(!exclude) {
      drone.var_2d79ae35ed58827b = 0;
    } else if(!drone.var_2d79ae35ed58827b) {
      var_de3362ee26543401++;
      throttle::throttle_wait_in_queue(level.var_3d0e64bfc40b241b, drone);

      if(var_de3362ee26543401 > var_60c587048d8780dc) {
        new_pos = drone function_8d581c582c31e50a();

        if(isDefined(new_pos)) {
          break;
        } else {
          drone.var_2d79ae35ed58827b = 1;
        }
      } else {
        continue;
      }
    }

    if(!drone function_ab7b5c2e05aa6b0f(new_pos) && var_444fd2dad0a6522b < 10) {
      var_444fd2dad0a6522b++;
      throttle::throttle_wait_in_queue(level.var_3d0e64bfc40b241b, drone);
      continue;
    }

    trace = drone function_5f430a07467a815e(drone.origin, new_pos);

    if(trace["fraction"] >= 1) {
      break;
    }

    if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
      trace::draw_trace(trace, (1, 0, 0), 1, var_a0a51261374b507b);
    }

    var_946fe9624ab11d5d = distance(drone.origin, new_pos) * trace["fraction"] - 50;

    if(var_946fe9624ab11d5d > var_553798b39630e5e0) {
      move_distance = randomfloatrange(var_553798b39630e5e0, var_946fe9624ab11d5d);
      new_pos = vectorNormalize(new_pos - drone.origin) * move_distance + drone.origin;

      if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
        line(drone.origin, new_pos, (0, 1, 1), 1, 0, var_a0a51261374b507b);
        debugstar(new_pos, (0, 1, 1), var_a0a51261374b507b, "<dev string:x134>", 1);
      }

      break;
    }

    var_a551f98745155b38++;

    if(var_a551f98745155b38 >= var_561b7e37bc25733b) {
      forward = anglesToForward(drone.angles) * 50 + drone.origin;
      ground_pos = utility::drop_to_ground(forward, 3500, -1000);
      elevation = abs(ground_pos[2] - drone.origin[2]) + function_8399761ad6cf92b7(drone);
      new_pos = (drone.origin[0], drone.origin[1], ground_pos[2] + elevation);

      if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
        line(drone.origin, new_pos, (1, 0.75, 0.75), 1, 0, var_a0a51261374b507b);
        debugstar(new_pos, (1, 0.75, 0.75), var_a0a51261374b507b, "<dev string:x13f>", 1);
      }

      contentsoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 1, 1);
      trace = drone function_36b59443bc6b6eb2(drone.origin + (0, 0, 25), new_pos, 50);
      ascend = trace["fraction"] >= 1 || trace["fraction"] == 0;

      if(!ascend) {
        drone function_84ca92ad891f6496(drone.origin);

        if(drone function_f75ba697583360af() > 3) {
          if(randomint(100) > 50) {
            new_pos = drone function_96acffdc781d88f4();
          }
        }

        new_pos = drone function_8d581c582c31e50a();

        if(new_pos && getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
          line(drone.origin, new_pos, (1, 0.5, 1), 1, 0, var_a0a51261374b507b);
          debugstar(new_pos, (1, 0.5, 1), var_a0a51261374b507b, "<dev string:x124>", 1);
        }

        if(!isDefined(new_pos)) {
          wait 1;
          continue;
        }
      }

      break;
    }

    throttle::throttle_wait_in_queue(level.var_3d0e64bfc40b241b, drone);
  }

  return new_pos;
}

function private function_1b697f7c55150386(var_d813b41229ff5a22 = 0) {
  directions = [];
  directions[directions.size] = function_3e4625cb05272411();
  directions[directions.size] = function_3e4625cb05272411();
  var_f808d87da1865879 = directions[0];
  var_6d2f5f4f5eb3da5d = 4;
  var_37a73e5a8a8cc973 = 2;
  angles = vectortoangles(var_f808d87da1865879);
  var_703d4e9a02c2dee8 = [0, 1, 3, 2];

  for(i = 1; i < var_6d2f5f4f5eb3da5d; i++) {
    if(var_d813b41229ff5a22 && i > var_37a73e5a8a8cc973) {
      break;
    }

    if(i == var_6d2f5f4f5eb3da5d - 1) {
      directions[directions.size] = (0, 0, 1);
    }

    yaw = angleclamp(angles[1] + var_703d4e9a02c2dee8[i] * 360 / var_6d2f5f4f5eb3da5d);
    forward = anglesToForward((angles[0], yaw, angles[2]));
    directions[directions.size] = forward;
  }

  return directions;
}

function private function_96802b2371d041a0(var_a21c0ba6ea3deb5d, contact_point, dmg_struct) {
  drone = self;

  if(drone.activity_instance) {
    drone.activity_instance endon(#"activity_ended");
    drone.activity_instance endon(#"instance_destroyed");
  }

  drone endon(#"main_drone_destroyed");
  drone endon(#"drone_cleaned_up");

  if(getdvarint(@ "hash_7ac01265efe4f622", 0)) {
    drone thread function_f1c7ccc36f7ee3ab(var_a21c0ba6ea3deb5d, contact_point, dmg_struct);
    return;
  }

  if(drone.health / drone.maxhealth <= drone.var_9c314d416ddd1b3b) {
    drone notify(#"engage_phase");
  }

  if(drone.health <= 0) {
    drone.health = 1;
    drone.var_24954f14e27b448d = 0;
    visibility_mode::function_4e6c654251b854e0(drone);

    if(drone.activity_instance) {
      namespace_9085ae059032a84f::updateprogress(1, drone.activity_instance);
    }

    drone thread function_f1c7ccc36f7ee3ab(var_a21c0ba6ea3deb5d, contact_point, dmg_struct);
    return;
  }
}

function private function_ab7b5c2e05aa6b0f(origin) {
  if(!origin) {
    return false;
  }

  memory = self.memory;
  tolerance = squared(100);

  for(index = memory.var_81bb986a1433bb6c.size - 1; index >= 0; index--) {
    if(index < memory.var_81bb986a1433bb6c.size - 10) {
      break;
    }

    if(distancesquared(memory.var_81bb986a1433bb6c[index], origin) < tolerance) {
      debugstar(origin, (1, 0, 0), 500, "<dev string:x14b>", 1);
      line(memory.var_81bb986a1433bb6c[index], origin, (1, 0, 0), 1, 0, 500);

      return false;
    }
  }

  if(!self.var_1b31c832a6f16282) {
    for(index = memory.var_2a5c0d88e54aec6b.size - 1; index >= 0; index--) {
      if(index < memory.var_2a5c0d88e54aec6b.size - 10) {
        break;
      }

      if(distancesquared(memory.var_2a5c0d88e54aec6b[index], origin) < tolerance) {
        debugstar(origin, (1, 0, 0), 500, "<dev string:x156>", 1);
        line(memory.var_2a5c0d88e54aec6b[index], origin, (1, 0, 0), 1, 0, 500);

        return false;
      }
    }
  }

  return true;
}

function private function_ec33665e633e73f0(var_b1dd718a8fbb3c1c, move_time, var_e2bff4ea89583c4b = 0) {
  drone = self;

  if(drone.var_889310f877f9cb4e) {
    move_time *= drone.var_b2d6e771d0fc22c9;
  }

  accel_time = move_time * drone.var_c48a311adb63f5da / 100;
  var_af19742ed09a0a72 = move_time * drone.var_7a09c045385eacee / 100;
  drone moveTo(var_b1dd718a8fbb3c1c, move_time, accel_time, var_af19742ed09a0a72);
  wait move_time;

  if(var_e2bff4ea89583c4b) {
    drone function_244a614c6273b6f1(var_b1dd718a8fbb3c1c);
  }
}

function private function_8d581c582c31e50a(var_1632690bc73b3619 = 1) {
  memory = self.memory;

  if(memory.var_2a5c0d88e54aec6b.size <= 1) {
    return;
  }

  last_pos = memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size - 2];

  if(var_1632690bc73b3619) {
    memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size - 1] = undefined;
    memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size - 1] = undefined;
  }

  return last_pos;
}

function private function_9449b8c8732d5b40(origin) {
  navmesh_pos = getclosestpointonnavmesh(origin);
  ground_pos = utility::drop_to_ground(navmesh_pos, 3500, -1000);
  return (navmesh_pos[0], navmesh_pos[1], ground_pos[2]);
}

function private function_8399761ad6cf92b7(drone) {
  return randomfloatrange(drone.var_6f6b0e15c7ee82ca, drone.var_6f8e1815c814e080);
}

function private function_ff84fddba0052fb4(point) {
  drone = self;

  if(drone.goal == #"surveying") {
    exclude = 0;

    if(distance2dsquared(point, drone.spawn_pos) > drone.var_d13e9fbd20acbc22) {
      exclude = 1;
    }

    if(!exclude) {
      foreach(area in self.var_4531031c457be57b) {
        if(distance2dsquared(point, area.origin) <= squared(area.radius)) {
          exclude = 1;
        }
      }
    }

    if(getdvarint(@ "hash_c686b2680dbb00a2", 0) && exclude) {
      debugstar(point, (1, 0, 0), 500, "<dev string:x161>", 1);
    }

    return exclude;
  }

  return 0;
}

function private function_5f430a07467a815e(start, end) {
  drone = self;
  height = 200;
  offset = (0, 0, height / 2);
  contentsoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 1, 0);
  return trace::capsule_trace(start - offset, end - offset, 50, height, undefined, [drone], contentsoverride);
}

function private function_36b59443bc6b6eb2(start, end, radius) {
  drone = self;
  contentsoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 1, 0);
  return trace::sphere_trace(start, end, radius, [drone], contentsoverride);
}

function private function_84ca92ad891f6496(origin) {
  memory = self.memory;

  if(memory.var_81bb986a1433bb6c.size >= 20) {
    for(index = 0; index < 10; index++) {
      memory.var_81bb986a1433bb6c[index] = memory.var_81bb986a1433bb6c[10 + index];
    }

    for(index = 19; index >= 10; index--) {
      memory.var_81bb986a1433bb6c[index] = undefined;
    }
  }

  memory.var_81bb986a1433bb6c[memory.var_81bb986a1433bb6c.size] = origin;
}

function private function_f75ba697583360af() {
  memory = self.memory;
  return memory.var_2a5c0d88e54aec6b.size;
}

function private function_96acffdc781d88f4() {
  memory = self.memory;

  if(memory.var_2a5c0d88e54aec6b.size < 1) {
    return;
  }

  last_pos = memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size - 1];
  memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size - 1] = undefined;
  return last_pos;
}

function private function_3e4625cb05272411() {
  drone = self;
  activity_instance = self.activity_instance;

  if(drone.goal == #"follow") {
    if(drone.targetplayer) {
      point = drone function_de9fae46bc8e22dc(drone.targetplayer);
      return vectorNormalize(point - drone.origin);
    }
  }

  return utility::randomvector(1);
}

function function_f1c7ccc36f7ee3ab(damagedirection, impactpoint, dmg_struct) {
  level endon(#"game_ended");
  drone = self;
  drone notify(#"stop_moving");
  drone notify(#"hash_84941674cca5e76d");
  drone setCanDamage(0);
  drone setscriptablepartstate(#"audio_loop", #"on_death");
  callback::callback(#"guild_drone_destroyed", dmg_struct);

  if(drone.var_688e07a34705454) {
    drone function_ab08c932b914cae4(damagedirection, impactpoint);
  } else {
    drone notify(#"explode");
    drone setscriptablepartstate(#"exit", #"first_explode");
    wait 3;
    drone setscriptablepartstate(#"exit", #"second_explode");
  }

  if(drone.var_9022408701f3753a) {
    drone function_3966d4c5fee88857();
  }

  drone notify(#"main_drone_destroyed");
  drone function_b7d56f9ba2283ea5();
}

function private function_ab08c932b914cae4(damagedirection, impactpoint) {
  drone = self;
  var_b4e09bfa2a5556f4 = 1;
  impulse = 200;
  launchforce = 3000;
  newpos = drone.origin;

  if(isDefined(damagedirection)) {
    newpos = drone.origin + vectorNormalize(damagedirection) * impulse;
  }

  groundpos = getgroundposition(newpos, 1);
  var_319e94ad6e31410b = (0, 0, newpos[2] - groundpos[2]);

  if(!ispointonnavmesh(newpos) && !drone.var_1cb68d8eeac5c90d) {
    var_b4e09bfa2a5556f4 = 0;
    newpos = getclosestpointonnavmesh(newpos) + var_319e94ad6e31410b;
  }

  trace = drone function_36b59443bc6b6eb2(drone.origin, newpos, 25);

  if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
    trace::draw_trace(trace, (1, 0, 1), 1, 1000);
  }

  if(trace["fraction"] < 1) {
    newpos = trace["shape_position"];
    var_b4e09bfa2a5556f4 = 0;
  }

  drone setscriptablepartstate(#"exit", #"first_explode");

  if(getdvarint(@ "hash_7ac01265efe4f622", 0)) {
    line(newpos, newpos + (0, 0, -500), (1, 0, 0), 1, 1, 1000);
    iprintlnbold(var_b4e09bfa2a5556f4 ? "<dev string:x178>" : "<dev string:x17d>");
  }

  if(!var_b4e09bfa2a5556f4) {
    drone moveTo(newpos, 0.5, 0.5);
    drone setscriptablepartstate("audio_move", "drone_move");
    wait 0.5;
    damagedirection = (0, 0, 1);
    drone setscriptablepartstate(#"exit", #"second_explode");
  }

  drone notify(#"explode");

  if(drone.var_d2239bfa942af92e) {
    drone notify(#"main_drone_destroyed");
  }

  linked_children = drone getlinkedchildren();

  foreach(child in linked_children) {
    child unlink();
    child delete();
  }

  drone setnonstick(0);
  drone setnodeploy(0);
  waitframe();
  drone.moverdoesnotkill = 1;
  drone physicslaunchserver(impactpoint, damagedirection * launchforce);
  drone physics_registerforcollisioncallback();
  drone thread function_1d579e383a6d4812();
  drone waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
  surface = physics_getsurfacetypefromflags(flag1);
  surfacetype = surface["name"];

  if(surfacetype == "surftype_water") {
    drone.var_b5cabd2b9c85e129 = 1;
  }

  drone setscriptablepartstate(#"exit", #"collide_explode");

  if(!drone.var_b5cabd2b9c85e129) {
    drone waittill(#"hash_f2a659003fa946c");
  }

  if(drone.var_d2239bfa942af92e) {
    drone notify(#"hash_c5b00d1f474077b8");
  }
}

function function_814a15afca8d55db() {
  if(self.type == % "hash_75c76fe24e93a2fe") {
    return true;
  }

  return false;
}

function private function_60565c02f10c727a() {
  return "light" + "_" + self.type;
}

function private function_3966d4c5fee88857() {
  groundposition = getgroundposition(self.origin, 1);
  spawnoptions = common_item::function_65c7b093a7001815(groundposition);
  level common_item::function_38cde6a6acb68ea6(self.var_1c67e5c5413c223, self.var_930b0c0fc700f36a, spawnoptions);
  utility::function_7c10ea82c1e305b8("item_spawn", "spawn");
}

function private function_244a614c6273b6f1(origin) {
  memory = self.memory;

  if(memory.var_2a5c0d88e54aec6b.size >= 20) {
    for(index = 0; index < 10; index++) {
      memory.var_2a5c0d88e54aec6b[index] = memory.var_2a5c0d88e54aec6b[10 + index];
    }

    for(index = 19; index >= 10; index--) {
      memory.var_2a5c0d88e54aec6b[index] = undefined;
    }
  }

  memory.var_2a5c0d88e54aec6b[memory.var_2a5c0d88e54aec6b.size] = origin;
}

function private function_de9fae46bc8e22dc(var_57f06685d6d47d0f) {
  drone = self;
  playerorigin = var_57f06685d6d47d0f.origin;
  var_66832341c726d162 = function_8399761ad6cf92b7(drone);
  newposition = function_78a5b128a3e32460(playerorigin, drone.var_a4680a90389f44d6, drone.var_5e66b7c01aeca260);
  return (newposition[0], newposition[1], var_66832341c726d162);
}

function private function_1d579e383a6d4812() {
  level endon(#"game_ended");
  self endon(#"death");
  var_ccaefc2719b8a5bb = 0.1;
  var_c641e562522b878d = 1;
  var_37f4afc4654b8870 = utility::function_4b74c15943231980(5);
  var_d55e0529e902c184 = gettime();

  while(true) {
    wait var_ccaefc2719b8a5bb;
    bodyid = self physics_getbodyid(0);
    linearvelocity = length(physics_getbodylinvel(bodyid));

    if(getdvarint(@ "hash_7ac01265efe4f622", 0)) {
      debugstar(self.origin, (1, 1, 0), int(var_ccaefc2719b8a5bb * 1 / level.framedurationseconds), "<dev string:x186>" + linearvelocity, 0.7);
    }

    if(linearvelocity < var_c641e562522b878d || gettime() - var_d55e0529e902c184 > var_37f4afc4654b8870) {
      self.var_b5cabd2b9c85e129 = 1;
      self notify(#"hash_f2a659003fa946c");
      return;
    }
  }
}

function private function_78a5b128a3e32460(origin, radius, minradius = 0) {
  if(minradius == 0) {
    return math::function_78a5b128a3e32460(origin, radius);
  }

  theta = randomfloat(360);
  radius = sqrt(randomfloatrange(squared(minradius), squared(radius)));
  offset = (radius * cos(theta), radius * sin(theta), 0);
  randompoint = origin + offset;
  randompoint = getclosestpointonnavmesh(randompoint);
  return randompoint;
}

function function_50b8681675cdb7f6(var_1564b16dac510452) {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone notify(#"stop_moving");
  drone notify(#"hash_84941674cca5e76d");
  var_8610c6497eb5309 = (drone.origin[0], drone.origin[1], drone.origin[2] + var_1564b16dac510452);
  move_time = drone.var_4f9479db21cbaf60;
  drone moveTo(var_8610c6497eb5309, move_time);
  wait move_time;
  function_c0165b4dc7f4983c();
}

function function_afbbd06f0ab74b0b(var_31fe29b7c09cbb46 = 7.5, var_4be93e36d0153d0c = 1, var_6e280f6980dd5e8d = "death") {
  self notify(#"hash_e910841b9821b193");
  self endon(var_6e280f6980dd5e8d);
  level endon(#"game_ended");
  self endon(#"hash_e910841b9821b193");
  self.previousorigin = self.origin;
  self.targetangles = self.angles;

  while(isDefined(self)) {
    stepvector = self.origin - self.previousorigin;
    length = distancesquared(self.previousorigin, self.origin);
    max_length = var_31fe29b7c09cbb46 * var_31fe29b7c09cbb46;
    yawangle = self.targetangles[1];

    if(self.targetplayer && !self.targetplayer.ignoreme) {
      yawangle = vectortoangles(self.targetplayer.origin - self.origin)[1];
    } else if(length >= var_4be93e36d0153d0c) {
      yawangle = vectortoangles(stepvector)[1];
    }

    v_diff = vectorNormalize(stepvector);
    var_d90c62a13a1d87e6 = vectordot(v_diff, anglesToForward(self.angles));
    var_999d2f0daa335631 = vectordot(v_diff, anglestoright(self.angles));
    cross = vectorcross(v_diff, (0, 0, 1));
    proportion = length / max_length;
    var_78aad7e94592ce97 = proportion * 20;
    var_78aad7e94592ce97 = clamp(var_78aad7e94592ce97, 0, 20);

    if(length(cross) <= 0.1) {
      var_c237c90ce17fbec9 = 0;
      var_d5bf8e851d5fe696 = 0;
    } else {
      var_c237c90ce17fbec9 = var_78aad7e94592ce97 * var_d90c62a13a1d87e6;
      var_d5bf8e851d5fe696 = var_78aad7e94592ce97 * var_999d2f0daa335631;
    }

    self.previousorigin = self.origin;
    self.targetangles = (var_c237c90ce17fbec9, yawangle, var_d5bf8e851d5fe696);
    waitframe();
  }
}

function private function_b7d56f9ba2283ea5() {
  drone = self;

  if(!drone.var_d2239bfa942af92e) {
    drone setscriptablepartstate(#"exit", #"final_explode");
  }

  drone setscriptablepartstate(#"audio_loop", #"off");
  drone setscriptablepartstate(#"Scanner", #"off");
  drone setscriptablepartstate(#"light", #"off");

  if(drone.var_d2239bfa942af92e) {
    waitframe();
  } else {
    wait 0.75;
  }

  drone function_25c91463a5c7d654();
}

function private function_8eab21742cb4b1d3(dmg_struct) {
  objweapon = dmg_struct.objweapon;
  eattacker = dmg_struct.eattacker;
  smeansofdeath = dmg_struct.smeansofdeath;

  if(utility::issharedfuncdefined(#"zombie_damage", #"hash_d276db87d69299de")) {
    var_b92817d29e3cb812 = utility::callsharedfunc(#"zombie_damage", #"hash_d276db87d69299de", objweapon, eattacker);
    dmg_struct.idamage *= var_b92817d29e3cb812;
  }

  rarity = eattacker zombie_damage::function_af20e81da38c49bc(objweapon);
  var_b92817d29e3cb812 = zombie_damage::function_6786d0923b8261db(objweapon, smeansofdeath, rarity);
  dmg_struct.idamage *= var_b92817d29e3cb812;
  return dmg_struct.idamage;
}

function function_a04a87ce2edcdd82() {
  level.var_ca8bc9130358e5fb = [];
  function_b1cd9819ba8df2c8("shock", %"veh_sat_mil_air_drone_dart_guild", &function_c0aa26d740692fa);
  function_b1cd9819ba8df2c8("turret", %"veh_sat_mil_air_drone_dart_guild", &function_e67024275ed875c6, &function_502d098bc9daec02);
  function_b1cd9819ba8df2c8("explosive", %"veh_sat_mil_air_drone_dart_guild", &function_ddc816a8f78dfe57);

  thread function_76bc89c08728368f();

  level utility::flag_set("helper_drones_setup_done");
}

function function_b1cd9819ba8df2c8(typename, model, var_962998050ff4527a, cleanupfunc, var_820c88b5ddecdf47 = 0) {
  var_de286fe0655773a6 = spawnStruct();
  var_de286fe0655773a6.model = model;
  var_de286fe0655773a6.behavior = var_962998050ff4527a;
  var_de286fe0655773a6.cleanup = cleanupfunc;
  var_de286fe0655773a6.var_820c88b5ddecdf47 = var_820c88b5ddecdf47;

  if(!level.var_ca8bc9130358e5fb[typename]) {
    level.var_ca8bc9130358e5fb[typename] = var_de286fe0655773a6;
  }
}

function function_b6314e90da277a0b(dronetype, target, var_350f37df6d18d2ac, start_struct, options, var_549eab4252c605ef = 1) {
  if(!isDefined(self.var_3d63469bbfad6750)) {
    self.var_3d63469bbfad6750 = [];
  }

  if(!var_350f37df6d18d2ac && !start_struct) {
    return;
  }

  var_649331f6f6fc5046 = undefined;

  if(var_350f37df6d18d2ac) {
    var_649331f6f6fc5046 = var_350f37df6d18d2ac;
  } else if(start_struct && isstruct(start_struct)) {
    var_649331f6f6fc5046 = function_d63ff69db1351d68(start_struct);
  }

  if(!var_649331f6f6fc5046) {
    return;
  }

  spawnlocation = var_649331f6f6fc5046[0];
  var_649331f6f6fc5046[0] = undefined;

  if(isint(0)) {
    function_cdc669dbc8ea2101(var_649331f6f6fc5046);
  }

  var_4a2ecdf7c2ab2198 = level.var_ca8bc9130358e5fb[dronetype];
  assert(isDefined(var_4a2ecdf7c2ab2198), "<dev string:x18b>" + dronetype + "<dev string:x197>");
  drone = spawn("script_model", spawnlocation);

  if(!drone) {
    return;
  }

  drone setModel(var_4a2ecdf7c2ab2198.model);
  drone.angles = (0, vectortoyaw(target.origin - spawnlocation), 0);
  drone setCanDamage(1);
  drone enableaimassist();
  drone.type = dronetype;
  drone.health = 5;
  drone.maxhealth = 5;
  drone.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_2c342785e20cc7ff");
  drone.var_24954f14e27b448d = 1;
  drone.options = options;
  drone.var_c48a311adb63f5da = 25;
  drone.var_7a09c045385eacee = 25;
  drone.var_649331f6f6fc5046 = var_649331f6f6fc5046;
  drone.subclass = "ob_helper_drone";
  drone.hackable = options.hackable ?? 1;
  drone.state = 1;
  drone setscriptablepartstate("audio_engine", "on");
  function_9b4053e9dd5084eb(drone);
  drone enableplayermarks(#"air_killstreak");

  if(var_549eab4252c605ef) {
    drone sentientpoolmanager::registersentient("Drone", "team_hundred_ninety");
  } else {
    drone.team = "team_hundred_ninety";
  }

  visibility_mode::function_3afc3bc470c80e61(drone, "team_hundred_ninety");
  turret::function_6697525b8034338a(drone);
  self.var_3d63469bbfad6750[self.var_3d63469bbfad6750.size] = drone;

  if(!level utility::issharedfuncdefined(#"flying_drone_unit_helper", #"hack")) {
    level utility::registersharedfunc(#"flying_drone_unit_helper", #"hack", &function_754154cc2de43d5a);
  }

  if(!isDefined(level.var_2bf7293aea305a40)) {
    level.var_2bf7293aea305a40 = [];
  }

  level.var_2bf7293aea305a40[level.var_2bf7293aea305a40.size] = drone;

  if(getdvarint(@ "hash_b6b8f93be406d1f", 0)) {
    iprintlnbold("<dev string:x1a8>" + dronetype + "<dev string:x1bd>" + spawnlocation);
  }

  thread function_5ae034b6d42f2fe5(drone, var_4a2ecdf7c2ab2198.behavior);
  return drone;
}

function private function_5ae034b6d42f2fe5(drone, var_962998050ff4527a) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");
  thread function_3e66ed07c1b80733(drone);
  thread function_c57f5ca81e7cb55e(drone);
  drone thread function_c773fc369f62c529();
  drone thread function_f7e5cb4fafcf4c9a();
  drone thread function_afbbd06f0ab74b0b();
  drone thread functionals_utility::function_3d1c0cb00ce4d44e(20, 10, 7);

  if(drone.var_649331f6f6fc5046) {
    foreach(position in drone.var_649331f6f6fc5046) {
      if(position == drone.origin) {
        continue;
      }

      move_time = isnumber(drone.options.var_bd2b4756836f0b9a) ? drone.options.var_bd2b4756836f0b9a : 3;
      drone function_ec33665e633e73f0(position, move_time);
    }
  }

  thread function_fca49ea8cdbb18c6(drone);
  self thread[[var_962998050ff4527a]](drone);
  drone thread function_5391f630c9faf4b2();
  drone thread function_ee97628f4ae363d2();

  if(drone.options.var_8a083c4864a3c7aa) {
    thread function_b1c761ec31834456(drone);
  }
}

function function_b3d1306c7310aa49(node, move_time = 3) {
  self notify(#"hash_f0065af481cb758d");
  self endon(#"hash_f0065af481cb758d");

  if(!self) {
    assertmsg("<dev string:x1c2>");
    return;
  }

  self endon(#"entitydeleted");
  self endon(#"death");

  for(currnode = node; currnode && currnode.target; currnode = nextnode) {
    nextnode = utility::getStruct(currnode.target, "targetname");

    if(nextnode) {
      function_ec33665e633e73f0(nextnode.origin, move_time);
    }
  }
}

function private function_3e66ed07c1b80733(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone waittill(#"death");
  self.var_3d63469bbfad6750 = arrayremove(self.var_3d63469bbfad6750, drone);
  level.var_2bf7293aea305a40 = arrayremove(level.var_2bf7293aea305a40, drone);
  var_4a2ecdf7c2ab2198 = level.var_ca8bc9130358e5fb[drone.type];

  if(isDefined(var_4a2ecdf7c2ab2198.cleanup)) {
    self[[var_4a2ecdf7c2ab2198.cleanup]](drone);
  }

  visibility_mode::function_4e6c654251b854e0(drone);
  drone setscriptablepartstate("exit", "explose");
  drone setscriptablepartstate("audio_engine", "off");
  drone setscriptablepartstate("type_light", "off");
  drone setscriptablepartstate("scanner", "off");
  drone function_76b76816d532b680();
  waitframe();
  drone delete();
}

function private function_c773fc369f62c529() {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self endon(#"death");

  while(true) {
    waitframe();

    if(self.var_66c636139bfb8bff) {
      continue;
    }

    if(self.state == 1) {
      utility::function_32b24db3127bff40(#"engage_light", #"off");
      continue;
    }

    if(self.state == 2) {
      utility::function_32b24db3127bff40(#"engage_light", #"on");
    }
  }
}

function private function_c57f5ca81e7cb55e(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");

  while(true) {
    drone waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon, origin, angles, normal, inflictor);

    if(!isPlayer(eattacker)) {
      if(!isPlayer(eattacker.owner)) {
        drone.health += idamage;
        continue;
      } else {
        eattacker = eattacker.owner;
      }
    }

    drone damage_utility::function_723dcec170ec23be(eattacker);
    eattacker damagefeedback::updatehitmarker("standard", drone.health == 0, 0, 1, "hitequip");

    if(drone.health <= 0) {
      drone notify(#"death");
      eattacker thread utility::callsharedfunc(#"player", #"doscoreevent", #"hash_eed5397ff48259b2");
      drone callback::callback(#"hash_86d4084ead08d3be", {
        #meansofdeath: smeansofdeath, #objweapon: objweapon, #damage: idamage, #inflictor: eattacker, #attacker: eattacker
      });
    }
  }
}

function private function_5391f630c9faf4b2() {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self endon(#"death");
  self endon(#"stop_movement");
  var_75fab83acb648e4e = self.options.var_75fab83acb648e4e ?? 500;

  while(true) {
    if(self.var_889310f877f9cb4e) {
      waitframe();
      continue;
    }

    function_d3c06f20610ba5d2(undefined);
    self.state = 1;
    closeplayers = getplayersinradius(self.origin, var_75fab83acb648e4e);

    if(closeplayers.size > 0) {
      foreach(player in closeplayers) {
        invehicle = player isvehicleactive();
        content_override = trace::create_contents(1, 1, 1, 1, 0, !invehicle);
        var_90867e9c050d37b = trace::ray_trace_passed(self.origin, player getEye(), [self, player], content_override);

        if(player.ignoreme || player.notarget || !var_90867e9c050d37b) {
          continue;
        }

        function_d3c06f20610ba5d2(player);
        self.state = 2;
        self notify(#"target_player");
        break;
      }
    }

    waitframe();
  }
}

function private function_b1c761ec31834456(drone) {
  level endon(#"game_ended");
  drone endon(#"death");
  drone endon(#"entitydeleted");
  drone setscriptablepartstate("scanner", "on");
  drone utility::waittill_any("damage", "target_player");
  drone setscriptablepartstate("scanner", "off");
}

function private function_fca49ea8cdbb18c6(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");
  drone endon(#"stop_movement");
  drone.centerpos = drone.origin;
  hovertime = isnumber(drone.options.hovertime) ? drone.options.hovertime : randomfloatrange(1.5, 2);
  drone setscriptablepartstate("idle_vfx", "visible");

  while(true) {
    dir = utility::randomvector(1);
    goal = drone.centerpos + dir * 15;
    drone function_ec33665e633e73f0(goal, hovertime);
  }
}

function private function_d63ff69db1351d68(startstruct) {
  path_array = [];
  path_array[path_array.size] = startstruct.origin;

  for(currnode = startstruct; currnode && currnode.target; currnode = nextnode) {
    nextnode = utility::getStruct(currnode.target, "targetname");

    if(nextnode) {
      path_array[path_array.size] = nextnode.origin;
    }
  }

  return path_array;
}

function private function_f7e5cb4fafcf4c9a() {
  waittime = isnumber(self.options.activationdelay) ? self.options.activationdelay : 2;
  utility::waittill_any_timeout(waittime, "target_player");
  function_9022369d3fc8a419(self);
  self setscriptablepartstate(#"type_light", function_60565c02f10c727a());
}

function private function_e67024275ed875c6(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  thread function_aa022112ed9c7c9f(drone, "<dev string:x1f6>", (1, 1, 1));

  function_a16c0e06ce3e344(drone);
  thread function_b72b3902287fe149(drone);
}

function private function_b72b3902287fe149(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  while(true) {
    waittime = 1;

    if(drone.targetplayer) {
      function_248c85759dbc66de(drone);
      waittime = drone.options.var_d0089c3b20eff2fd ?? 3;
    } else if(drone.turret) {
      drone.turret laseroff();
    }

    wait waittime;
  }
}

function private function_248c85759dbc66de(drone) {
  level endon(#"game_ended");

  if(!drone.turret) {
    return;
  }

  drone endon(#"death", #"entitydeleted");
  drone.turret endon(#"death", #"entitydeleted");
  drone.turret laseroff();
  target = drone.targetplayer;

  for(i = 0; i < 3; i++) {
    if(!target) {
      break;
    }

    targetloc = target gettagorigin("j_spine4");
    heightoffset = targetloc - target.origin;
    drone.turret snaptotargetentity(target, heightoffset);
    drone.turret shootturret();
    wait 0.2;
  }

  drone.turret laseron();
}

function private function_a16c0e06ce3e344(drone) {
  turretweapon = spawnturret("misc_turret", drone.origin, %"sat_ob_invis_turret_drone");
  turretweapon setModel(%"sat_ob_invis_turret");
  turretweapon.angles = drone.angles;
  turretweapon linkTo(drone);
  turretweapon turretfireenable();
  turretweapon setdefaultdroppitch(0);
  turretweapon setmode("manual");
  turretweapon setnodeploy(1);
  turretweapon maketurretinoperable();
  turretweapon setusableenabled(0);
  turretweapon setturretteam("team_hundred_ninety");
  turretweapon.owner = drone;
  drone.turret = turretweapon;
}

function function_502d098bc9daec02(drone) {
  if(drone.turret) {
    drone.turret laseroff();
    drone.turret delete();
  }
}

function private function_c0aa26d740692fa(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  thread function_aa022112ed9c7c9f(drone, "<dev string:x203>", (0, 0, 1));

  thread function_22f4a9c948f496cd(drone);
}

function private function_22f4a9c948f496cd(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  while(true) {
    waittime = 1;

    if(drone.targetplayer) {
      function_3b33d641fd3a8730(drone);
      waittime = 3;
    }

    wait waittime;
  }
}

function private function_3b33d641fd3a8730(drone) {
  if(!isDefined(drone.var_2db42cf2b39085c1)) {
    drone.var_2db42cf2b39085c1 = 0;
  }

  var_8b0c4e78c85d9963 = randomfloat(360);

  for(i = 0; i < 1; i++) {
    if(drone.var_2db42cf2b39085c1 >= 3) {
      break;
    }

    var_374b2994374fef27 = randomintrange(150, 300);
    var_a3031508254beebf = randomintrange(75, 150);
    var_776adb24dadcf602 = vectorNormalize(anglesToForward((0, function_63a2ef74ebcc6413(var_8b0c4e78c85d9963 + 120 * i), 0)));
    shockstick = magicgrenademanual("shock_stick_mp", drone.origin + var_776adb24dadcf602 * 30 + (0, 0, 50), var_776adb24dadcf602 * var_374b2994374fef27 + (0, 0, var_a3031508254beebf));
    shockstick setscriptablepartstate("electric", "active", 0);
    shockstick setscriptablepartstate("detonate", "detonate", 0);
    drone.var_2db42cf2b39085c1++;
    shockstick thread function_394f12a68648f1f5(drone);
  }
}

function private function_394f12a68648f1f5(drone) {
  self endon(#"death");
  var_5f1fe77dfc376ae4 = [];

  for(var_99734d34b9b3181c = 0; var_99734d34b9b3181c <= 50; var_99734d34b9b3181c++) {
    var_fc34ba2af1bf33a4 = getplayersinradius(self.origin, 150);

    foreach(player in var_fc34ba2af1bf33a4) {
      if(arraycontains(var_5f1fe77dfc376ae4, player) || player isvehicleactive()) {
        continue;
      }

      thread function_d90ec76e938c0430(player);
      var_5f1fe77dfc376ae4[var_5f1fe77dfc376ae4.size] = player;
    }

    var_43c431f78dc2a70b = getaiarrayinradius(self.origin, 150);

    foreach(ai in var_43c431f78dc2a70b) {
      if(arraycontains(var_5f1fe77dfc376ae4, ai)) {
        continue;
      }

      if(drone.options.var_878695de330ec11a && ai.team == drone.options.var_878695de330ec11a) {
        continue;
      }

      if(isDefined(ai.type)) {
        if(ai.type == "human") {
          thread function_8dd23e8abf8c79a5(ai);
        } else if(ai.type == "zombie") {
          thread function_75755563c691e96f(ai);
        }

        var_5f1fe77dfc376ae4[var_5f1fe77dfc376ae4.size] = ai;
      }
    }

    wait 0.1;
  }

  if(drone) {
    drone.var_2db42cf2b39085c1--;
  }

  shock_stick::shockstick_destroy();
}

function private function_8dd23e8abf8c79a5(victim) {
  victim endon(#"death");
  firstshock = gettime() > victim._blackboard.var_ba9517cfc0287af8 + 4;
  victim._blackboard.var_ba9517cfc0287af8 = gettime();

  if(victim asmhaspainstate(victim.asmname) && firstshock) {
    victim asmevalpaintransition(victim.asmname);
  }

  victim setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  victim dodamage(1, victim.origin);
  wait 4;

  if(isalive(victim) && victim getscriptablehaspart("shockStickVfx")) {
    victim setscriptablepartstate("shockStickVfx", "off", 0);
  }
}

function private function_75755563c691e96f(victim) {
  victim endon(#"death");
  victim zombie_stun::stun_ai(4);
  victim setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  wait 4;

  if(isalive(victim) && victim getscriptablehaspart("shockStickVfx")) {
    victim setscriptablepartstate("shockStickVfx", "off", 0);
  }
}

function private function_13ca95bae226de37() {
  self setscriptablepartstate("emp", "on");
  self.var_889310f877f9cb4e = 1;
  self.targetplayer = undefined;
  self.state = 1;
}

function private clear_emp() {
  self setscriptablepartstate("emp", "off");
  self.var_889310f877f9cb4e = undefined;
}

function private function_a153a610e50d7d7d(speed_scale, var_5ff489aa5b485c7d) {
  self endon(#"main_drone_destroyed");
  self.var_b2d6e771d0fc22c9 = speed_scale;
  function_845783c9545e30d0();
  wait var_5ff489aa5b485c7d;
  remove_emp();
  self.var_b2d6e771d0fc22c9 = 0.5;
}

function private function_845783c9545e30d0(data) {
  if(!isDefined(self.var_c89e5b2444c6faa4)) {
    self.var_c89e5b2444c6faa4 = 0;
  }

  self.var_c89e5b2444c6faa4++;

  if(self.var_c89e5b2444c6faa4 == 1) {
    function_13ca95bae226de37();
  }
}

function private remove_emp(var_39bf183c57b8c062) {
  self.var_c89e5b2444c6faa4--;

  if(self.var_c89e5b2444c6faa4 == 0) {
    clear_emp();
  }
}

function function_d90ec76e938c0430(victim) {
  if(isPlayer(victim)) {
    gestureref = "vm_ges_shockstick_react";
    curweapon = victim getcurrentweapon();

    if(weapon::isfistweapon(curweapon)) {
      gestureref = "vm_ges_shockstick_react_fists";
    }
  }

  function_587b716c0017a582(victim, gestureref);
  function_31824bd75805628(victim, gestureref);
}

function private function_587b716c0017a582(victim, gestureref) {
  if(!player::isreallyalive(victim)) {
    return;
  }

  victim endon(#"death_or_disconnect");
  victim shock_stick::function_904e61c3aefb61c2(1);

  if(victim.revivingteammate) {
    victim.var_45ab03788f1a0a4d = 1;
  }

  victim setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  victim setscriptablepartstate("harvesterOrbSfx", "sfx_start", 0);
  currentweapon = victim getcurrentweapon();

  if(gestureref && currentweapon && !isnullweapon(currentweapon)) {
    while(!victim isgestureplaying(gestureref)) {
      victim forceplaygestureviewmodel(gestureref);
      waitframe();
    }
  }

  victim startforcedfire();

  if(!victim.isjuggernaut) {
    victim shock_stick::function_ef03efbecb279b8a(1);
  }

  victim setmovespeedscale(0.8);
  victim setempjammed(1);
  wait 4;
}

function private function_31824bd75805628(victim, gestureref) {
  if(!victim) {
    return;
  }

  victim shock_stick::function_904e61c3aefb61c2(0);
  victim stopgestureviewmodel(gestureref);
  victim stopforcedfire();
  victim setscriptablepartstate("shockStickVfx", "off", 0);
  victim setscriptablepartstate("harvesterOrbSfx", "sfx_done", 0);
  victim shock_stick::function_ef03efbecb279b8a(0);
  victim setmovespeedscale(1);
  victim setempjammed(0);
}

function private function_ddc816a8f78dfe57(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  thread function_aa022112ed9c7c9f(drone, "<dev string:x211>", (1, 0, 0));

  while(true) {
    if(drone.targetplayer) {
      thread function_59be79642701ad4e(drone);
      break;
    }

    waitframe();
  }
}

function private function_59be79642701ad4e(drone) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");

  if(drone.targetplayer) {
    target = drone.targetplayer;
    drone notify(#"stop_movement");
    drone setscriptablepartstate("audio_lock", "tracker");
    var_861ad406b117f046 = drone.options.var_b18a266dca6eb55f ?? 3;
    wait var_861ad406b117f046;

    if(target != drone.targetplayer) {
      target = drone.targetplayer;

      if(!drone.targetplayer) {
        targetpos = drone.var_9e9bed3107ce8f37;
        thread function_61dc1961b4f6928c(drone, targetpos);
        return;
      }
    }

    targetpos = target gettagorigin("j_spine4");
    drone setscriptablepartstate("audio_lock", "locked_on");
    thread function_61dc1961b4f6928c(drone, targetpos);
  }
}

function private function_61dc1961b4f6928c(drone, targetpos) {
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"death");
  vectorforward = vectorNormalize(targetpos - drone.origin);
  var_c8a03ccc00ba6806 = gettime() + 5000;

  while(gettime() < var_c8a03ccc00ba6806) {
    var_7c4a5b9ed05b577f = drone.origin + vectorforward * 25;

    if(getdvarint(@ "hash_736c13ebede01a1b", 0)) {
      line(drone.origin, var_7c4a5b9ed05b577f, (0, 1, 0), 1, 0, 30);
      debugstar(var_7c4a5b9ed05b577f, (0, 1, 0), 30, "<dev string:x221>", 1);
    }

    var_90867e9c050d37b = trace::ray_trace_passed(drone.origin, var_7c4a5b9ed05b577f, drone);

    if(!var_90867e9c050d37b) {
      function_f6e4872b1d4f2fd4(drone);
      return;
    }

    drone.origin = var_7c4a5b9ed05b577f;
    waitframe();
  }

  function_f6e4872b1d4f2fd4(drone);
}

function private function_f6e4872b1d4f2fd4(drone) {
  var_c599e0e5b830e888 = drone.options.var_ae7ccfca8ea91285 ?? 20;
  var_14abad88d1088fa2 = drone.options.var_acea9f0acc0e62c3 ?? 50;
  drone radiusdamage(drone.origin, 50, var_14abad88d1088fa2, var_c599e0e5b830e888, drone);
  drone notify(#"death");
}

function function_6395a1838cd983f5(drone, var_cdffe119ed60d14d) {
  drone endon(#"main_drone_destroyed");
  drone endon(#"drone_cleaned_up");

  if(!drone || drone.health <= 0) {
    return;
  }

  type = "shock";

  while(true) {
    if(drone.var_889310f877f9cb4e) {
      waitframe();
      continue;
    }

    if(drone.targetplayer && distancesquared(drone.targetplayer.origin, drone.origin) < squared(drone.var_82cedb79f1d56e1)) {
      var_b03867be973a5fa7 = randomintrange(drone.var_5872025589d5212a, drone.var_1fb9c0976545cc48);
      var_ddf17f01750c5a57 = randomintrange(1, drone.var_5d4aa07606eb3b32 + 1);

      if(self.var_3d63469bbfad6750) {
        if(drone.var_ab7bc43443a29388) {
          var_ddf17f01750c5a57 = drone.var_a05cdaf885c11d8f - self.var_3d63469bbfad6750.size;
        } else {
          function_783366e3adbf39df(drone, var_ddf17f01750c5a57);
        }
      }

      while(var_ddf17f01750c5a57 > 0) {
        var_ddf17f01750c5a57--;
        var_7f0f284a1230caaf = undefined;
        trycount = 0;
        var_9324dbdc8a9851e6 = spawnStruct();
        var_9324dbdc8a9851e6.var_d0089c3b20eff2fd = drone.var_8dfccfdc3bf47ba0;
        var_9324dbdc8a9851e6.var_b18a266dca6eb55f = drone.var_bbaa752c5f96f86a;
        var_9324dbdc8a9851e6.var_ae7ccfca8ea91285 = drone.var_1ea01df8fa00c328;
        var_9324dbdc8a9851e6.var_acea9f0acc0e62c3 = drone.var_1ddf4d1db13ee342;
        var_9324dbdc8a9851e6.hackable = drone.hackable;

        while(!isDefined(var_7f0f284a1230caaf) && trycount < 3) {
          var_7f0f284a1230caaf = function_c666b4fea591ec3(drone.targetplayer.origin);
          trycount++;
        }

        if(isDefined(var_7f0f284a1230caaf) && !drone.var_889310f877f9cb4e) {
          thread function_b6314e90da277a0b(type, drone.targetplayer, var_7f0f284a1230caaf, undefined, var_9324dbdc8a9851e6);
        }
      }

      wait var_b03867be973a5fa7;
    }

    waitframe();
  }
}

function private function_783366e3adbf39df(drone, count) {
  var_385a9d36375d1a5c = self.var_3d63469bbfad6750.size + count - drone.var_a05cdaf885c11d8f;

  if(var_385a9d36375d1a5c > 0) {
    function_628bac9faa9d1e86(self.var_3d63469bbfad6750, drone.origin, 1);

    for(index = 0; index < var_385a9d36375d1a5c; index++) {
      self.var_3d63469bbfad6750[index] notify(#"death");
    }
  }
}

function function_c666b4fea591ec3(centerpos) {
  locations = [];
  target_location = function_78a5b128a3e32460(centerpos, 500) + (0, 0, 150);
  locations[locations.size] = target_location;
  spawn_location = target_location + (0, 0, 300);
  locations = arraycombine([spawn_location], locations);

  if(getdvarint(@ "hash_8dc748569b10ed9", 0)) {
    level thread debug::drawsphere(target_location, 45, 3, (1, 0.75, 0.75));
  }

  contentsoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 1, 1);

  if(trace::sphere_trace_passed(spawn_location, target_location, 45, undefined, contentsoverride)) {
    return locations;
  }
}

function private function_5ec8799ff2596a96() {
  var_5de8720be690db32 = [];

  foreach(var_f3dc352df97f52c8, var_cdffe119ed60d14d in level.var_ca8bc9130358e5fb) {
    if(!var_cdffe119ed60d14d.var_820c88b5ddecdf47) {
      var_5de8720be690db32[var_f3dc352df97f52c8] = var_cdffe119ed60d14d;
    }
  }

  return utility::random_key(var_5de8720be690db32);
}

function function_9b4053e9dd5084eb(drone) {
  if(drone.var_66c636139bfb8bff) {
    return;
  }

  drone.var_66c636139bfb8bff = 1;

  if(isDefined(drone getscriptablepartstate("active_camo_fx", 0))) {
    drone setscriptablepartstate("active_camo_fx", "on", 0);
    return;
  }

  assertmsg("<dev string:x231>");
}

function function_9022369d3fc8a419(drone) {
  if(!drone.var_66c636139bfb8bff) {
    return;
  }

  drone.var_66c636139bfb8bff = 0;

  if(isDefined(drone getscriptablepartstate("active_camo_fx", 0))) {
    drone setscriptablepartstate("active_camo_fx", "deactivate", 0);
    return;
  }

  assertmsg("<dev string:x231>");
}

function private function_76b76816d532b680() {
  var_4c605e6c23f89562 = % "itemspawnentry:ob_sat_item_ammo";
  spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
  common_item::function_61c2c0251e742ffd(var_4c605e6c23f89562, undefined, spawnoptions);
}

function function_c0165b4dc7f4983c() {
  self notify(#"drone_cleaned_up");
  self.activity_instance thread function_5b08f8a38f67c6f2(self);
  level.var_2bf7293aea305a40 = arrayremove(level.var_2bf7293aea305a40, self);
}

function function_5b08f8a38f67c6f2(var_e355a77fc1e7f8e7) {
  function_a08f109bc062fffe();

  if(var_e355a77fc1e7f8e7) {
    var_e355a77fc1e7f8e7 function_25c91463a5c7d654();
  }
}

function private function_25c91463a5c7d654() {
  self notify(#"hash_872025021fe27f7");
  self endon(#"hash_872025021fe27f7");

  if(!self) {
    return;
  }

  if(isDefined(level.ob.drones) && arraycontains(level.ob.drones, self)) {
    level.ob.drones = arrayremove(level.ob.drones, self);
  }

  if(self.activity_instance) {
    self.activity_instance.drone = undefined;
  }

  self delete();
}

function function_a08f109bc062fffe() {
  self notify(#"hash_b7a5cc1e7cc9f093");
  self endon(#"hash_b7a5cc1e7cc9f093");

  foreach(drone in self.var_3d63469bbfad6750) {
    drone notify(#"death");
  }
}

function function_5fc6b44c9edd444a() {
  drone = self;

  if(drone.activity_instance) {
    drone.activity_instance endon(#"activity_ended");
    drone.activity_instance endon(#"instance_destroyed");
  }

  drone endon(#"death");
  drone endon(#"drone_cleaned_up");

  while(true) {
    if(getdvarint(@ "hash_c686b2680dbb00a2", 0)) {
      sphere(drone.spawn_pos, drone.var_26ad585bf3f8d930.var_3af1960784817aa8.var_d527fe070d34d975, (0, 0, 1), 1);
      str = "<dev string:x269>";

      switch (drone.goal) {
        case #"surveying":
          str += "<dev string:x26f>";
          break;
        case #"follow":
          str += "<dev string:x276>";
          break;
      }

      if(drone.var_2d79ae35ed58827b) {
        str += "<dev string:x27d>";
      }

      debugstar(drone.origin, (1, 1, 0), 1, str, 0.7);
      memory = drone.memory;

      if(memory.var_2a5c0d88e54aec6b.size > 0) {
        for(i = 0; i < memory.var_2a5c0d88e54aec6b.size; i++) {
          sphere(memory.var_2a5c0d88e54aec6b[i], 50, (1, 1, 0), 0);
          debugstar(memory.var_2a5c0d88e54aec6b[i], (1, 1, 0), 1, "<dev string:x286>" + i, 0.7);

          if(i < memory.var_2a5c0d88e54aec6b.size - 1) {
            line(memory.var_2a5c0d88e54aec6b[i], memory.var_2a5c0d88e54aec6b[i + 1], (1, 1, 0), 1, 0);
          }
        }
      }

      if(memory.var_81bb986a1433bb6c.size > 0) {
        for(i = 0; i < memory.var_81bb986a1433bb6c.size; i++) {
          sphere(memory.var_81bb986a1433bb6c[i], 50, (1, 0, 0), 0);
          debugstar(memory.var_81bb986a1433bb6c[i], (1, 0, 0), 1, "<dev string:x28f>" + i, 0.7);
        }
      }
    }

    waitframe();
  }
}

function private function_aa022112ed9c7c9f(drone, name, color) {
  level endon(#"game_ended");

  if(drone.activity_instance) {
    drone.activity_instance endon(#"activity_ended");
    drone.activity_instance endon(#"instance_destroyed");
  }

  drone endon(#"entitydeleted");
  drone endon(#"death");

  while(true) {
    if(drone.centerpos) {
      print3d(drone.centerpos + (0, 0, 25), name, color, 1, 0.25, 60, 1);
    }

    wait 1;
  }
}

function private function_76bc89c08728368f() {
  level endon(#"game_ended");

  while(true) {
    dronetype = getDvar(@ "hash_529e071d05d4d0bf", "<dev string:x299>");

    if(dronetype != "<dev string:x299>") {
      setDvar(@ "hash_529e071d05d4d0bf", "<dev string:x299>");
      var_4a2ecdf7c2ab2198 = level.var_ca8bc9130358e5fb[dronetype];

      if(!isDefined(var_4a2ecdf7c2ab2198)) {
        assertmsg("<dev string:x18b>" + dronetype + "<dev string:x197>");
        continue;
      }

      pos = level.players[0].origin + anglesToForward(level.players[0].angles) * 200;
      var_83af36daad2905ff = spawn("<dev string:x29a>", pos + (0, 0, 100));
      var_83af36daad2905ff setModel(var_4a2ecdf7c2ab2198.model);
      var_83af36daad2905ff function_d3c06f20610ba5d2(level.players[0]);
      var_83af36daad2905ff.angles = (0, vectortoyaw(var_83af36daad2905ff.targetplayer.origin - pos), 0);
      wait 3;
      self[[function_688e9353411f5a0(dronetype)]](var_83af36daad2905ff);
      wait 2;

      if(isDefined(var_4a2ecdf7c2ab2198.cleanup)) {
        self[[var_4a2ecdf7c2ab2198.cleanup]](var_83af36daad2905ff);
      }

      var_83af36daad2905ff delete();
    }

    wait 0.2;
  }
}

function private function_688e9353411f5a0(dronetype) {
  switch (dronetype) {
    case #"hash_1f1d7b3efcb82111":
      return &function_3b33d641fd3a8730;
    case #"hash_d4850e4dfbc48417":
      return &function_248c85759dbc66de;
    default:
      break;
  }
}

# /