/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e1e8a412acb0d30.gsc
**********************************************/

#using script_3455b106458253e7;
#using script_34b50456e3922412;
#using script_3ec57c71b0b61f00;
#using script_48619caa0ec627d8;
#using script_5f4167d72f7173b;
#using script_636bd827a012af12;
#using script_6e05fdc2c6f5fa06;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\damagefeedback;

#namespace namespace_ddb3227f0defd16b;

function function_8e2d750d9b38b96a(var_dc6a4b4b351da087, encounter_name, var_fcb964ac6f23a112) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_boss";

  if(isDefined(var_fcb964ac6f23a112)) {
    var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  }

  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_1d6c1f3ae5d084d5");
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_a51e7c76bc4bf6e3 = function_57047d22f1ff3ac1(var_dc6a4b4b351da087);
  level.var_a51e7c76bc4bf6e3 thread function_b103014f8ff76a0b();
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(encounter_name, "flag_vtol_boss_dead", 1, 3, 1);
  level.var_a51e7c76bc4bf6e3 waittill(#"death");
  level utility::flag_set("flag_vtol_boss_dead");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  level thread namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"stop_circle");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c();
}

function function_57047d22f1ff3ac1(var_dc6a4b4b351da087) {
  namespace_f2445a4de17ee25::function_316cb76449f3acf7("vtol", &function_d158eacdf2995e22);
  namespace_a3ded3dd139b27f7::chopper_init();
  function_b4e57201bf2904e3();
  var_e8fcf8ac16ac26a9 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_5a7e3e179363b41b = var_e8fcf8ac16ac26a9 namespace_be3150865da9d2f1::get_linked_struct();
  var_27e831c98e50e8f8 = spawnStruct();
  var_27e831c98e50e8f8.var_b2596b0f06a9e7a1 = [];
  var_27e831c98e50e8f8.bossname = "chopper";
  var_27e831c98e50e8f8.var_cb5c81589a3b29d2 = "veh_sat_mil_vtol_ob_gunship_capricorn";
  var_27e831c98e50e8f8.spawned = 0;
  var_27e831c98e50e8f8.activity = self;
  var_27e831c98e50e8f8.var_8c78435105a9f582 = 1;
  var_27e831c98e50e8f8.spawnloc = var_e8fcf8ac16ac26a9.origin;
  var_27e831c98e50e8f8.patrolpath = var_5a7e3e179363b41b;
  var_27e831c98e50e8f8 namespace_a3ded3dd139b27f7::chopper_spawn();
  waitframe();
  var_27e831c98e50e8f8.boss function_9bc266c82649deef();
  var_27e831c98e50e8f8.chopper setturningability(1);
  var_27e831c98e50e8f8.chopper setyawspeed(250, 100, 50, 0.1);
  var_27e831c98e50e8f8.chopper.spawndata = var_27e831c98e50e8f8;
  vehicle_occupancy::register_instance(var_27e831c98e50e8f8.chopper);
  var_27e831c98e50e8f8.chopper.damagecallback = &function_cf93665547ce031d;
  var_27e831c98e50e8f8.chopper.flaresreservecount = 0;
  var_27e831c98e50e8f8.chopper function_dd1f33638eed1c98(0);
  var_27e831c98e50e8f8.chopper.var_9bd743060e96497e = 1;
  var_27e831c98e50e8f8.boss.var_39ecac29b0a5f2b = 1;
  var_27e831c98e50e8f8.boss.var_eb1bfd65428b7b41 = 1;
  var_27e831c98e50e8f8.boss.var_359ce29c63efe084 = [0.7, 0.05, 0.02];
  var_27e831c98e50e8f8.boss.minheight = var_e8fcf8ac16ac26a9.origin[2];
  var_27e831c98e50e8f8.boss.var_19a36b17776e8e85 = 1;
  var_27e831c98e50e8f8.boss.var_28183f43f947bb56 = 0;
  var_27e831c98e50e8f8.boss.originalspeed = 100;
  var_27e831c98e50e8f8.boss.originalaccel = 50;
  var_27e831c98e50e8f8.boss vehicle_setspeed(var_27e831c98e50e8f8.boss.originalspeed, var_27e831c98e50e8f8.boss.originalaccel);
  var_27e831c98e50e8f8.chopper.missileweapon = makeweapon("sat_la_ztron_fireball_virgo");
  var_27e831c98e50e8f8.boss utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "veh_sat_mil_vtol_ob_gunship_capricorn");
  return var_27e831c98e50e8f8.boss;
}

function private function_d158eacdf2995e22(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  return idamage;
}

function private function_b4e57201bf2904e3() {
  var_5ac598bdbe7b1e66 = level.players.size > 0 ? level.players.size : 1;
  level.var_adaaa86b7b5a18b6 = 100000 * var_5ac598bdbe7b1e66;
  level.var_db391e86c6c1bbc2 = 250;
  level.var_c582f0f1f598788e = 2;
  level.var_da9d0112ff45d16b = 6;
  level.var_1c413c0f520b77a1 = 1000;
  level.var_ef819189ba3c6250 = 15000;
  level.var_1b807c86f79fc8d6 = 32;
  level.var_c15d0d0ad1e767fb = 18;
  level.var_3375c4f7793b4ccb = 8;
  level.var_be17f6f2696e1d1a = 2500;
  level.var_1be27c807e9e9d09 = 5.75;
  level.var_679b2cb4aec6cf81 = 0.7;
  level.var_9275920438b54a87 = 4;
  level.var_9298800438db6aa9 = 4;
  level.var_99790c03689d056 = 1.75;
  level.var_146d94309e2e75bb = 2;
  level.var_c915f7191eab3985 = 155;
  level.var_c915f4191eab32ec = 75;
  level.var_c915f5191eab351f = 10;
  level.var_e05429687d6711be = 1;
  level.var_9b32f3255542d1f7 = 12000;
  level.var_89ef72f6589587f0 = 0;
  level.var_99cc0ae0a9c90f54 = 1;
  level.var_a9f499aba9fe4113 = 0;
  level.var_59e1d7f72751378 = 1;
  level.var_6f9c69487979a715 = 1;
  level.var_ac384fdf4664f6cc = 1;
}

function function_9bc266c82649deef() {
  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_advanced_guild_vtol", self);
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_cf93665547ce031d(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(namespace_7161222aac9ca916::function_bcc82514dd1dd6ff()) {
    if(level.var_9fe4187b1b7cd52e) {
      attacker damagefeedback::updatedamagefeedback("hitimmune", 0, 0);
    }

    return;
  }

  if(attacker == self) {
    return;
  }

  damage *= 20;
  [[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
}

function function_dd1f33638eed1c98(value) {
  namespace_cf9a4f547edbca10::function_495220db898177a0(value);

  foreach(player in level.players) {
    if(value) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
      continue;
    }

    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }
}

function function_b103014f8ff76a0b(var_22ef1bb6bef5ba13, var_22ef1cb6bef5bc46, var_83cc04b6ba0d775) {
  level endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, attachtagname, partname, dflags, objweapon);
    function_395ca69e4bd74f7b(amount, self.max_health);
  }
}

function function_395ca69e4bd74f7b(damage, max_health) {
  health_frac = self.health / self.maxhealth;

  foreach(player in level.players) {
    if(self.health > 0) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1, health_frac * 100, 100);
      continue;
    }

    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }
}

function function_d7403c8d301ad79(target) {
  iprintln("<dev string:x24>");
}

# /