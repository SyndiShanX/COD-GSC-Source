/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d7113533e31281c.gsc
**********************************************/

#using script_1847cd33f2e06647;
#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_5151aa1c43d055dc;
#using script_5560f3066718e34c;
#using script_678806a161fee2b3;
#using script_6dcf9f54cbf3594f;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9d38d51ba84d0299;

function private autoexec __init__system__() {
  system::register(#"hash_ecbd72842fe7b508", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"dawg", #"use", &function_a5d618474714c1eb);

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = "sat_ztron_dawg_missile";
  namespace_c6844df2197438db::function_4ac735395b173fe("dawg_impact_OS", "evt_ztron_pickup_sentry_land");
  namespace_c6844df2197438db::function_4ac735395b173fe("dawg_takeoff_OS", "evt_ztron_pickup_sentry_takeoff");
}

function function_a5d618474714c1eb(params) {
  player = params.player;
  item_data = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  var_f75a378d34a18294 = params.scriptable.var_f75a378d34a18294 ?? 0;
  var_4f41655560136ded = params.scriptable.var_4f41655560136ded ?? 0;
  spawn_pos = player.origin;
  duration_seconds = namespace_5dacfe5e65973b06::function_10777122eee28fa8(item_data.duration);

  if(var_f75a378d34a18294 && !var_4f41655560136ded) {
    duration_seconds = params.scriptable.params.duration;
  }

  player spawn_dawg(spawn_pos, duration_seconds, 1, var_f75a378d34a18294);
}

function private function_42342434cd7a15ab() {
  return self.var_f5504d8297a553b3;
}

function spawn_dawg(spawn_pos, var_f5504d8297a553b3, var_2b17124ad9f41cf2 = 1, var_f75a378d34a18294 = 0) {
  var_447e72e2bf4be91 = spawn_pos + (0, 0, 3000);
  dawg = dawg_mp::spawn_dawg(var_447e72e2bf4be91, (0, 0, 0));

  if(isDefined(dawg)) {
    dawg.var_f225572ed4a40adf = 1;
    dawg.nogib = 1;
    dawg.var_d89c9a083a4bef17 = 1;
    dawg.disallow_knockdown = 1;
    dawg.var_2fcd685f7ad2dc63 = 1;
    dawg val::set("ztron_dawg", "damage", 0);
    dawg val::set("ztron_dawg", "death", 0);
    dawg val::set("ztron_dawg", "damageshield", 1);
    dawg.turret val::set("ztron_dawg", "damage", 0);
    dawg.turret val::set("ztron_dawg", "death", 0);
    dawg.turret val::set("ztron_dawg", "damageshield", 1);
    dawg utility::callsharedfunc(#"ai", #"hash_d1ade7b3c059cba9", "ztron_dawg", 1);
    var_4ebc0d0c5c752edb = "ztron_player_trail_" + self.ztron.color;
    dawg.var_4ebc0d0c5c752edb = var_4ebc0d0c5c752edb;
    dawg.var_f5504d8297a553b3 = int(var_f5504d8297a553b3);

    if(var_f75a378d34a18294) {
      save = spawnStruct();
      save.ref = "ztron_store_60min_dawg";
      save.entity = dawg;
      save.var_c93abd0f18db7640 = &function_42342434cd7a15ab;
      thread namespace_4b0a1786c7f90781::function_70c11aca4f83fcda(save);
    }

    if(var_2b17124ad9f41cf2) {
      dawg function_d30e5fdc666ead48(spawn_pos, 1);
    } else {
      waitframe();
      playFXOnTag(utility::getfx(self.var_4ebc0d0c5c752edb), self, "tag_origin");
      dawg.origin = spawn_pos;
    }

    dawg.enemyselector = % "enemyselector_dawg_ztron";
    dawg thread function_aa2d1090c3470946(self, var_f75a378d34a18294);
    dawg thread function_40b6a2f651d24856();
    dawg thread function_d53c795e41502e35();
    dawg.var_3729e99427f12e73 = 1;
    dawg function_7f8988ce63c1623d(0);
  }

  return dawg;
}

function function_d53c795e41502e35() {
  self endon(#"death");
  self.var_63c94fe1b2260b34 = 1;
  self.var_818c06f9a89fb0ba = 4;
  self.var_36dfdbd7ab796f0f = 5;
  self.var_7f36f7ec71efe8b1 = 1;
  self.var_cce7c67ea2da8902 = self.var_f5504d8297a553b3;
  self.var_d165d33ad4f00e17 = self.var_cce7c67ea2da8902;

  while(self.var_cce7c67ea2da8902 >= 0) {
    wait 1;
    self.var_cce7c67ea2da8902 = self.var_f5504d8297a553b3;
  }

  self.var_7f36f7ec71efe8b1 = 0;
  self.var_63c94fe1b2260b34 = 0;
}

function function_d30e5fdc666ead48(end_pos, duration_seconds) {
  self endon(#"death");
  self.mode = "inactive";
  function_9dbd79da73d883d7(end_pos, duration_seconds, 0, 1);
  waitframe();
  playFX(utility::getfx("turret_impact"), end_pos);
  playFXOnTag(utility::getfx(self.var_4ebc0d0c5c752edb), self, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("dawg_impact_OS", self.origin);
  self.mode = "attack";
  self notify(#"hash_e6c13758de7f6451");
}

function function_d1b68932dcfa7066(despawn = 1) {
  namespace_c6844df2197438db::function_877f67a87f79e14d("dawg_takeoff_OS", self.origin);
  self.mode = "inactive";
  function_9dbd79da73d883d7(self.origin + (0, 0, 5000), 3);

  if(despawn) {
    val::set("ztron_dawg", "damage", 1);
    val::set("ztron_dawg", "death", 1);
    val::set("ztron_dawg", "damageshield", 0);

    if(self.turret) {
      self.turret val::set("ztron_dawg", "damage", 1);
      self.turret val::set("ztron_dawg", "death", 1);
      self.turret val::set("ztron_dawg", "damageshield", 0);
    }

    self.var_4e066f8aa40be1ae = 1;
    self.var_c4e26a8fd03fdeea = 1;
    self hide();
    self kill();
    return;
  }

  if(isDefined(self) && isDefined(self.var_4ebc0d0c5c752edb)) {
    stopFXOnTag(utility::getfx(self.var_4ebc0d0c5c752edb), self, "tag_origin");
  }
}

function function_9dbd79da73d883d7(end_pos, duration_seconds, var_c3ac96b3e3e60101 = 0, var_c2094498e28a6b76 = 0) {
  self motionwarpcancel();
  mover = utility::spawn_tag_origin(self.origin, (0, 0, 0));
  self linkTo(mover, "tag_origin", (0, 0, 0), (0, 0, 0));
  mover moveTo(end_pos, duration_seconds, var_c3ac96b3e3e60101, var_c2094498e28a6b76);
  wait duration_seconds;
  mover unlink();
  mover delete();
}

function private function_aa2d1090c3470946(player, var_f75a378d34a18294 = 0) {
  self endon(#"death");

  if(var_f75a378d34a18294 == 0) {
    thread function_2db8c1101e846fb2(player);
  } else {
    thread function_5c1a7f5562f72ff8(player);
  }

  while(self.var_f5504d8297a553b3 > 0) {
    if(var_f75a378d34a18294 == 0) {
      msg = player utility::waittill_any_timeout_no_endon_death(1, "disconnect", "ztron_exit_taken", "ztron_teleporter_taken", "send_dawg_back");
    } else {
      msg = player utility::waittill_any_timeout_no_endon_death(1, "disconnect", "clear_active_item");
    }

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 || namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
      self.var_f5504d8297a553b3--;
    }

    if(msg != "timeout") {
      break;
    }
  }

  var_fb7dd22bc09d4a02 = self.origin;
  thread function_d1b68932dcfa7066();
  wait 0.2;

  if(msg == "timeout") {
    function_f2d40f311c030c71(var_fb7dd22bc09d4a02, 500, 20);
  }
}

function private function_5c1a7f5562f72ff8(player) {
  self notify(#"hash_1db227f33fcdeaf0");
  self endon(#"hash_1db227f33fcdeaf0");
  self endon(#"death");

  while(true) {
    level utility::waittill_any("ztron_teleporter_taken", "ztron_slayerportal_taken", "arena_round_leaving", "slayer_event_finished", "arena_completed");
    thread function_d1b68932dcfa7066(0);
    level utility::waittill_any("round_begin", "ztron_slayer_active");
    var_e1a48532359de75c = utility::callsharedfunc(#"player", #"hash_9bc79685259c8dd2");
    thread function_d30e5fdc666ead48(var_e1a48532359de75c, 3);
  }
}

function private function_2db8c1101e846fb2(player) {
  self notify(#"hash_1b5b70d33b2b212f");
  self endon(#"hash_1b5b70d33b2b212f");
  self endon(#"death");
  player endon(#"disconnect");
  level utility::waittill_any("bonus_room_completed", "slayer_event_finished");
  player notify(#"send_dawg_back");
}

function private function_40b6a2f651d24856() {
  self notify(#"hash_5e4cab582d05775e");
  self endon(#"hash_5e4cab582d05775e");
  self endon(#"death");
  var_f1431cb6ad846f35 = 7;
  wait 2;

  while(self.var_f5504d8297a553b3 > 0) {
    if(self.mode == "inactive") {
      self waittill(#"hash_e6c13758de7f6451");
    }

    var_8e7fbd6783035d7d = 4 + randomint(6);
    var_255232a5c5895cf6 = getaiarrayinradius(self.origin, 1000, zm_utility::function_bd2c15d9f0354e97());
    var_255232a5c5895cf6 = arrayrandomize(var_255232a5c5895cf6);
    target_array = [];

    foreach(zombie in var_255232a5c5895cf6) {
      if(!isalive(zombie) || !zombie getcandamage()) {
        continue;
      }

      var_a84b8ba7fab958ff = self.turret function_6382f336b5e5cdca(0);
      var_cddeaa294700b521 = self.turret getturretworldangles(0);
      var_31fadcaef96efba4 = anglesToForward(var_cddeaa294700b521);
      target_dir = zombie.origin - var_a84b8ba7fab958ff;
      var_6b24f5881b8eebe8 = math::anglebetweenvectors(var_31fadcaef96efba4, target_dir);

      if(var_6b24f5881b8eebe8 >= 90) {
        continue;
      }

      target_array[target_array.size] = zombie.origin;

      if(target_array.size >= var_8e7fbd6783035d7d) {
        break;
      }
    }

    if(target_array.size > 0) {
      for(var_783392678738da58 = 0; target_array.size < var_8e7fbd6783035d7d; var_783392678738da58 = (var_783392678738da58 + 1) % target_array.size) {
        target_array[target_array.size] = target_array[var_783392678738da58];
      }

      foreach(target in target_array) {
        thread function_914361f9d531b7c4(target);
        wait 0.3;
      }

      wait var_f1431cb6ad846f35;
      continue;
    }

    wait 1;
  }
}

function private function_f2d40f311c030c71(var_f38f63a2e928ca07, max_radius, var_8e7fbd6783035d7d) {
  self notify(#"hash_99b36aebd0c77515");
  self endon(#"hash_99b36aebd0c77515");
  angle_delta = 360 / var_8e7fbd6783035d7d;
  position_offset = (max_radius, 0, 0);

  for(var_6aa99a493fc4f8aa = 0; var_6aa99a493fc4f8aa < var_8e7fbd6783035d7d; var_6aa99a493fc4f8aa++) {
    thread function_914361f9d531b7c4(var_f38f63a2e928ca07 + position_offset * randomfloatrange(0.5, 1));
    position_offset = rotatepointaroundvector((0, 0, 1), position_offset, angle_delta);
  }
}

function private function_914361f9d531b7c4(position) {
  if(isDefined(self.owner)) {
    fakefireweapon = makeweapon("sat_ztron_dawg_missile");
    var_eb1f96c921ef5095 = self.turret gettagorigin("tag_gunner_flash1");
    var_e25692e2ecbba687 = var_eb1f96c921ef5095 + (position - var_eb1f96c921ef5095) * 0.5 + (0, 0, 800);
    proj = weapon_utility::_magicbullet(fakefireweapon, var_eb1f96c921ef5095 + (0, 0, 30), var_e25692e2ecbba687, self.owner);
    wait 0.7;

    if(isDefined(proj)) {
      offset = (randomintrange(-50, 50), randomintrange(-50, 50), 0);
      proj missile_settargetpos(position + offset);
    }
  }
}