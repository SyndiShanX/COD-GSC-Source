/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6592742921d4bd1c.gsc
**********************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\time_travel.gsc;
#using script_2b51dca51198db31;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damage;

#namespace namespace_8d749fb13cfa52;

function init() {
  utility::flag_init(#"hash_efc6bdef9b97fdc5");
  function_fff8803f7fcc8087();
  data = {
    #var_7abdd9805d692624: 0, #var_aad587c7e2c0ab0c: 15, #var_3dcfee587d9412a7: 0, #var_9f9432741e058419: function_c52d78f1e65f149f()
  };
  level.var_c5f7d1ce60726379.var_1e5d963acb8a335e = data;
  function_72a549c6ed84b3ce();
  utility::flag_set(#"hash_efc6bdef9b97fdc5");
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait(#"hash_efc6bdef9b97fdc5");
  level callback::add("on_zombie_ai_killed", &function_b0ff1f884422adca);
  thread function_58a9a334f7f075b9();
  utility::flag_wait_any("papq_fight_done", "open_sesame");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  thread electric_power_switch::function_2d462dbfcc76b0db(1);
  thread zm_quest::function_97dffdc4f7e787fe(0, undefined, level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_8d76a36eab2546bd.origin, 1200, 1, 1, 1);
  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");
  level val::reset(#"hash_69a26aa656916aca", "task_logic_activate");
  level zm_quest::function_ad7936cf139a7fd7(5);

  if(var_e4988207ae5366a6) {
    return;
  }

  thread function_e9dafee5a9a5089c();
  function_700c24f8b93da0b6();
  function_fe645622a2809ee0();
}

function private function_fff8803f7fcc8087() {
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_despawn"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_despawn");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_knot_impact"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_knot_impact");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_beam"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_beam");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_beam_zombie"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_beam_zombie");
  level._effect["vfx_sat_zm_mantis_papq_pap_ascend"] = loadfxasset("vfx_sat_zm_mantis_papq_pap_ascend");
  level._effect["vfx_sat_zm_mantis_papq_pap_assemble"] = loadfxasset("vfx_sat_zm_mantis_papq_pap_assemble");
  level._effect["vfx_sat_levels_zm_mantis_pap_machine_lands"] = loadfxasset("vfx_sat_levels_zm_mantis_pap_machine_lands");
}

function private function_c52d78f1e65f149f() {
  function_979b1db26b3ca8f5();
  var_9f9432741e058419 = level.var_db52bcfd04d45a7a[0];
  return var_9f9432741e058419;
}

function private function_72a549c6ed84b3ce() {
  if(zm_save::function_fcccc3d2a616b1c7()) {
    zm_save::function_1f44a48caae2acbf();

    if(zm_quest::function_99235977fdf12feb(#"hash_69a26aa656916aca")) {
      return;
    }
  }

  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_9f9432741e058419 = var_d9dc85da8753dbe1.var_9f9432741e058419;
  var_9f9432741e058419.var_370acb837a3a86c3.origin += (0, 0, -300);
  var_d9dc85da8753dbe1.var_cba766c739102b3 = function_187af229b6893149(var_9f9432741e058419);
  var_d9dc85da8753dbe1.var_8d76a36eab2546bd = function_7dbfaf58607edfc5();
  function_eb31fb7ec12b761d();
  function_d943f1059577d55c();
}

function private function_187af229b6893149(var_9f9432741e058419) {
  var_cba766c739102b3 = [];

  foreach(model in ["sat_zm_pap_clean_panel", "sat_zm_pap_clean_top_gears", "sat_zm_pap_clean_bottom_gears", "sat_zm_pap_clean_body"]) {
    var_bf5c9cf5da353342 = utility::spawn_model(model, var_9f9432741e058419.origin, var_9f9432741e058419.angles);
    namespace_45988aed0166403c::function_e335d0399f1f72c1(var_bf5c9cf5da353342);
    var_cba766c739102b3[var_cba766c739102b3.size] = var_bf5c9cf5da353342;
  }

  return var_cba766c739102b3;
}

function function_979b1db26b3ca8f5() {
  if(level.var_db52bcfd04d45a7a.size == 0) {
    level waittill(#"hash_3c00bc13d8b0818d");
  }
}

function private function_7dbfaf58607edfc5() {
  var_12c88f1e8c5a4992 = utility::getStruct("zm_sat_mantis_papq_storm", "targetname");
  var_8d76a36eab2546bd = spawnfx(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm"), var_12c88f1e8c5a4992.origin, anglesToForward(var_12c88f1e8c5a4992.angles));
  var_8d76a36eab2546bd.node = var_12c88f1e8c5a4992;
  namespace_45988aed0166403c::function_e335d0399f1f72c1(var_8d76a36eab2546bd);
  var_8d76a36eab2546bd callback::add("timetravel_entity_done", &function_eb31fb7ec12b761d);
  return var_8d76a36eab2546bd;
}

function private function_eb31fb7ec12b761d(params) {
  var_8d76a36eab2546bd = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_8d76a36eab2546bd;
  triggerfx(var_8d76a36eab2546bd);
}

function private function_e9dafee5a9a5089c() {
  var_8d76a36eab2546bd = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_8d76a36eab2546bd;
  var_2f433106230d5977 = utility::spawn_model("tag_origin", var_8d76a36eab2546bd.origin);
  waitframe();
  playFXOnTag(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm"), var_2f433106230d5977, "tag_origin");
  waitframe();
  stopFXOnTag(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm"), var_2f433106230d5977, "tag_origin");
  playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_despawn"), var_8d76a36eab2546bd.origin);
  playsoundatpos(var_8d76a36eab2546bd.origin, "evt_temporal_storm_despawn");
  var_8d76a36eab2546bd delete();
  var_2f433106230d5977 delete();
}

function private function_8bf361d1bd324adb(var_8d76a36eab2546bd) {
  var_8aa6ddf83738d4d9 = utility::getStructArray("zm_sat_mantis_papq_storm_knot", "targetname");
  var_46ce226951425b83 = [];

  foreach(var_6c344b95777da9c7 in var_8aa6ddf83738d4d9) {
    var_c291cc343ddf87a0 = utility::spawn_model("sat_zm_mantis_papq_knot", var_8d76a36eab2546bd.origin, var_6c344b95777da9c7.angles);
    var_c291cc343ddf87a0 setscriptablepartstate("body", "spawn");
    var_c291cc343ddf87a0.node = var_6c344b95777da9c7;
    var_c291cc343ddf87a0.var_bd3c9756b4ff1d80 = var_6c344b95777da9c7.origin - var_8d76a36eab2546bd.node.origin;
    var_c291cc343ddf87a0.var_45014f590a46000e = 15;
    namespace_45988aed0166403c::function_e335d0399f1f72c1(var_c291cc343ddf87a0);
    var_46ce226951425b83[var_46ce226951425b83.size] = var_c291cc343ddf87a0;
  }

  return var_46ce226951425b83;
}

function private function_700c24f8b93da0b6() {
  var_46ce226951425b83 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_46ce226951425b83;

  foreach(var_aefb555866741102 in var_46ce226951425b83) {
    if(isDefined(var_aefb555866741102.beam)) {
      var_aefb555866741102.beam delete();
    }

    if(isDefined(var_aefb555866741102.var_f40c57f4559a917b)) {
      foreach(beam in var_aefb555866741102.var_f40c57f4559a917b) {
        beam delete();
      }
    }

    var_aefb555866741102 delete();
  }
}

function private function_58a9a334f7f075b9() {
  level endon(#"hash_c8d716238d703c33");
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  function_825b088cf71f1f22();
  function_f70484cecd0a1df9(var_d9dc85da8753dbe1);
}

function private function_825b088cf71f1f22() {
  var_8d76a36eab2546bd = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_8d76a36eab2546bd;
  var_9f9432741e058419 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_9f9432741e058419;

  if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && isDefined(var_8d76a36eab2546bd)) {
    var_d8497b7c9dc3d4a3 = namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_8d76a36eab2546bd, "papq_fight", 100, 0);
  }

  while(true) {
    foreach(player in level.players) {
      if(!isDefined(player) || !isDefined(var_9f9432741e058419.var_370acb837a3a86c3)) {
        continue;
      }

      if(distance2d(player.origin, var_9f9432741e058419.var_370acb837a3a86c3.origin) <= 1200) {
        if(isDefined(var_d8497b7c9dc3d4a3)) {
          zm_quest::function_935902a323ff8f4a(var_d8497b7c9dc3d4a3);
        }

        playsoundatpos(var_9f9432741e058419.var_370acb837a3a86c3.origin, "dx_zm_ffet_esdt_ltwn_ffesdtsgn");
        playsoundatpos(var_9f9432741e058419.var_370acb837a3a86c3.origin, "dx_zm_ffet_esdt_dtwn_ffesdtsgn");
        var_9f9432741e058419.var_370acb837a3a86c3 playLoopSound("mus_mantis_underscore_pap");
        return;
      }
    }

    wait 1;
  }
}

function private function_d943f1059577d55c() {
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_9f9432741e058419 = var_d9dc85da8753dbe1.var_9f9432741e058419;
  var_cba766c739102b3 = var_d9dc85da8753dbe1.var_cba766c739102b3;
  var_8d76a36eab2546bd = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_8d76a36eab2546bd;
  var_9f9432741e058419.var_370acb837a3a86c3 setscriptablepartstate("minimap_icon", "idle");
  playFX(utility::getfx("vfx_sat_zm_mantis_papq_pap_ascend"), var_9f9432741e058419.origin);

  foreach(var_bf5c9cf5da353342 in var_cba766c739102b3) {
    var_bf5c9cf5da353342 function_a82ad42c0dcf465d(250, 4.5, 2);
    var_bf5c9cf5da353342 moveTo(var_8d76a36eab2546bd.origin, 4.5, 2);
    var_bf5c9cf5da353342 thread function_dbde4441d5dd52a();
    wait 0.2;
  }
}

function private function_dbde4441d5dd52a() {
  level endon(#"hash_c8d716238d703c33");
  self waittill(#"movedone");

  while(true) {
    function_a82ad42c0dcf465d(150, 5, 0, 0);
    self waittill(#"rotatedone");
  }
}

function private function_f70484cecd0a1df9(var_d9dc85da8753dbe1) {
  var_8d76a36eab2546bd = var_d9dc85da8753dbe1.var_8d76a36eab2546bd;
  var_46ce226951425b83 = function_8bf361d1bd324adb(var_8d76a36eab2546bd);
  var_d9dc85da8753dbe1.var_46ce226951425b83 = var_46ce226951425b83;

  for(i = 0; i < var_46ce226951425b83.size; i++) {
    var_c291cc343ddf87a0 = var_46ce226951425b83[i];
    var_c291cc343ddf87a0.var_42d42e83c4887f21 = vectorNormalize(var_c291cc343ddf87a0.node.origin - var_8d76a36eab2546bd.node.origin) * 85;
    var_c291cc343ddf87a0.beam = function_f5f8abcd7522eee2(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_beam"), var_8d76a36eab2546bd.origin + var_c291cc343ddf87a0.var_42d42e83c4887f21, var_c291cc343ddf87a0.origin);
    var_c291cc343ddf87a0 setscriptablepartstate("body", "spawn");
    var_c291cc343ddf87a0 thread damage::monitordamage(getdvarint(@ "hash_d37b2335f30a90f", 200), "hithealth", &function_11fc03df4121898d, &function_cdd24ec41f303fc2);
    damage_utility::function_f03cc5d85cc9cc1d(var_c291cc343ddf87a0, zm_utility::function_bd2c15d9f0354e97());
    var_c291cc343ddf87a0 thread function_73f96b4ccb85146a(var_d9dc85da8753dbe1);
    var_c291cc343ddf87a0 thread function_55ce2482f767917b(var_d9dc85da8753dbe1);

    if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && isDefined(var_c291cc343ddf87a0)) {
      var_c291cc343ddf87a0.var_d8497b7c9dc3d4a3 = namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_c291cc343ddf87a0, "papq_fight", 100, 0);
    }

    wait 0.1;
  }
}

function private function_73f96b4ccb85146a(var_d9dc85da8753dbe1) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"hash_32bf64017c828e1c");
  var_8d76a36eab2546bd = var_d9dc85da8753dbe1.var_8d76a36eab2546bd;

  while(isDefined(self.beam)) {
    self.beam function_13a61377e568d700(var_8d76a36eab2546bd.origin + self.var_42d42e83c4887f21, self.origin);
    waitframe();
  }
}

function private function_55ce2482f767917b(var_d9dc85da8753dbe1) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"hash_c1562de35331dc9a");
  var_8d76a36eab2546bd = var_d9dc85da8753dbe1.var_8d76a36eab2546bd;
  time = randomfloat(var_d9dc85da8753dbe1.var_aad587c7e2c0ab0c);

  while(true) {
    var_6453b6e576484010 = math::function_8e0d0a2392b676f2(time, 15, 5, 10, 2, 3, 5);
    target_position = var_8d76a36eab2546bd.origin + self.var_bd3c9756b4ff1d80 + var_6453b6e576484010;
    self.origin = target_position;
    time += level.framedurationseconds * var_d9dc85da8753dbe1.var_aad587c7e2c0ab0c;
    wait level.framedurationseconds;
  }
}

function private function_a82ad42c0dcf465d(var_7bd01b01fee01d9e, var_4dfec929b4a0bad4, var_1c2167512a3766de = 0, var_648a5c515f3f1147 = 0) {
  pitch = (randomint(2) == 0 ? 1 : -1) * var_7bd01b01fee01d9e;
  yaw = (randomint(2) == 0 ? 1 : -1) * var_7bd01b01fee01d9e;
  self rotateby((pitch, yaw, 0), var_4dfec929b4a0bad4, var_1c2167512a3766de, var_648a5c515f3f1147);
}

function private function_cdd24ec41f303fc2(data) {
  if(level.var_c5f7d1ce60726379.var_1e5d963acb8a335e.var_7abdd9805d692624) {
    return 0;
  }

  playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_knot_impact"), self.origin);
  return data.damage;
}

function private function_11fc03df4121898d(params) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"hash_32bf64017c828e1c");
  data = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_8c5c6658681f3a6e = data.var_3dcfee587d9412a7 == 0;
  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");
  function_84f8bcd93471fd1d(self);

  if(var_8c5c6658681f3a6e) {
    params.attacker thread function_cada59450a849aef();
  }

  thread function_28e89d5352ed47e2(getdvarint(@ "hash_5964fab32d307bc3", 4));
  function_15ee4021447d3702();
  damage::monitordamageend();
  damage_utility::function_b84e11c8ca9801fe(self, zm_utility::function_bd2c15d9f0354e97());
  self setscriptablepartstate("body", "destroyed");
  wait 0.5;
  self.beam delete();

  if(isDefined(self.var_f40c57f4559a917b)) {
    foreach(beam in self.var_f40c57f4559a917b) {
      beam delete();
    }
  }

  function_491cfde8cc53e90c();

  if(var_8c5c6658681f3a6e) {
    thread function_b6a441fa38cafe67(self.origin);
  }

  data.var_3dcfee587d9412a7++;

  if(data.var_3dcfee587d9412a7 == data.var_46ce226951425b83.size) {
    params.attacker thread function_4490584d75d52fef(self.origin);
    utility::flag_set("papq_fight_done");
  }

  self notify(#"hash_32bf64017c828e1c");
}

function private function_84f8bcd93471fd1d(var_9e34c31cdb4de81d) {
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_d9dc85da8753dbe1.var_7abdd9805d692624 = 1;
  var_d9dc85da8753dbe1.var_aad587c7e2c0ab0c = 30;

  foreach(var_c291cc343ddf87a0 in var_d9dc85da8753dbe1.var_46ce226951425b83) {
    if(var_c291cc343ddf87a0 getscriptablepartstate("body") == "destroyed") {
      continue;
    }

    var_c291cc343ddf87a0 setscriptablepartstate("body", "locked");
    var_c291cc343ddf87a0 notify(#"hash_c1562de35331dc9a");
    waitframe();

    if(var_c291cc343ddf87a0 != var_9e34c31cdb4de81d) {
      playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_knot_impact"), var_c291cc343ddf87a0.origin);
      var_c291cc343ddf87a0 playsoundonmovingent("evt_temporal_storm_lock_knots");
      var_c291cc343ddf87a0.var_bd3c9756b4ff1d80 = var_9e34c31cdb4de81d.var_bd3c9756b4ff1d80;
      var_c291cc343ddf87a0 moveby(var_9e34c31cdb4de81d.origin - var_c291cc343ddf87a0.origin, 0.1);
      wait 0.1;
      var_c291cc343ddf87a0 thread function_55ce2482f767917b(var_d9dc85da8753dbe1);
    }
  }
}

function private function_491cfde8cc53e90c() {
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_d9dc85da8753dbe1.var_7abdd9805d692624 = 0;
  var_d9dc85da8753dbe1.var_aad587c7e2c0ab0c = 15;

  foreach(var_c291cc343ddf87a0 in var_d9dc85da8753dbe1.var_46ce226951425b83) {
    if(var_c291cc343ddf87a0 getscriptablepartstate("body") == "destroyed") {
      continue;
    }

    var_c291cc343ddf87a0 setscriptablepartstate("body", "healthy");
    var_c291cc343ddf87a0 notify(#"hash_c1562de35331dc9a");
    waitframe();
    var_c291cc343ddf87a0 playsoundonmovingent("evt_temporal_storm_free_knots");
    var_c291cc343ddf87a0.var_bd3c9756b4ff1d80 = var_c291cc343ddf87a0.node.origin - var_d9dc85da8753dbe1.var_8d76a36eab2546bd.node.origin;
    var_c291cc343ddf87a0 moveby(var_c291cc343ddf87a0.node.origin - var_c291cc343ddf87a0.origin, 0.1);
    wait 0.1;
    var_c291cc343ddf87a0 thread function_55ce2482f767917b(var_d9dc85da8753dbe1);

    if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && isDefined(var_c291cc343ddf87a0)) {
      var_c291cc343ddf87a0.var_d8497b7c9dc3d4a3 = namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_c291cc343ddf87a0, "papq_fight", 100, 0);
    }
  }
}

function private function_28e89d5352ed47e2(amount) {
  level endon(#"hash_c8d716238d703c33");
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  utility::flag_set("papq_cannonball_zombies_active");

  for(i = amount; i > 0; i--) {
    if(utility::flag("timetravel_ongoing")) {
      level waittill(#"timetravel_done");
    }

    playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse"), self.origin);
    playsoundatpos(self.origin, "evt_temporal_storm_knot_pulse_spawn_zombie");
    var_342976f572f635d7 = undefined;
    var_f5a228ba6b1cbdbb = level.timetravel.timeline.name;

    if(var_f5a228ba6b1cbdbb != "past") {
      var_342976f572f635d7 = function_b3988325430ce242("zombie_base");
    } else {
      var_342976f572f635d7 = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", "stam_zm_sat_mantis_past");
    }

    zombie = zm_quest::function_75b5ce2a6ca0c943(var_342976f572f635d7, self.origin, 1, 0, undefined, 1, undefined, 1)[0];
    zombie val::set(#"hash_69a26aa656916aca", "damage", 0);
    zombie val::set(#"hash_69a26aa656916aca", "allow_brot", 0);
    waitframe();

    if(!isDefined(zombie)) {
      amount++;
      continue;
    }

    zombie.var_9759b16e41ec27bf = 1;
    zombie.var_aefb555866741102 = self;
    zombie thread function_b2c8080802968641(self);
    namespace_45988aed0166403c::function_e335d0399f1f72c1(zombie);
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie setOrigin(self.origin);
    target_position = var_d9dc85da8753dbe1.var_9f9432741e058419.origin + anglesToForward(var_d9dc85da8753dbe1.var_9f9432741e058419.angles) * 600;
    target_position = utility::getrandompointincircle(target_position, 120);
    launch_direction = target_position - self.origin;
    beam_target = zombie function_a18b43656e601486();
    beam = function_f5f8abcd7522eee2(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_beam_zombie"), zombie gettagorigin(beam_target, 1) ?? zombie.origin, self.origin);

    if(!isDefined(self.var_f40c57f4559a917b)) {
      self.var_f40c57f4559a917b = [];
    }

    self.var_f40c57f4559a917b[self.var_f40c57f4559a917b.size] = beam;
    zombie.beam = beam;
    zombie thread function_6cb208e0d80a9c4e(self);
    zombie thread namespace_5ab1d264026f6371::function_24f16fda82b04529(launch_direction, 600, namespace_5ab1d264026f6371::function_7675d8c512712a21(1, 40, 0, 300), "roll_forward");
    wait 1;
    zombie val::set(#"hash_69a26aa656916aca", "damage", 1);
  }

  utility::flag_clear("papq_cannonball_zombies_active");
}

function private function_a18b43656e601486() {
  if(isDefined(self.model)) {
    return (modelhastag(self.model, "j_spineupper") ? "j_spineupper" : "tag_origin");
  }

  return "tag_origin";
}

function private function_6cb208e0d80a9c4e(var_aefb555866741102) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"death");

  while(isDefined(self.beam)) {
    beam_target = function_a18b43656e601486();

    if(!isDefined(beam_target) && isDefined(self.beam)) {
      self.beam delete();
      return;
    }

    self.beam function_13a61377e568d700(self gettagorigin(beam_target, 1) ?? self.origin, var_aefb555866741102.origin);
    waitframe();
  }
}

function private function_b2c8080802968641(var_aefb555866741102) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"death_or_disconnect");

  while(true) {
    if(distancesquared(self.origin, var_aefb555866741102.origin) > squared(1200)) {
      self kill(undefined, var_aefb555866741102);
      return;
    }

    wait 1;
  }
}

function private function_15ee4021447d3702() {
  self.var_f109c8ae1b7b81e0 = 0;

  while(isDefined(self) && self.var_f109c8ae1b7b81e0 < getdvarint(@ "hash_5964fab32d307bc3", 4)) {
    wait 1;

    if(!isDefined(self)) {
      return;
    }

    var_8fde1c5ef7e1d652 = 0;
    var_92c084d589447cb8 = getaiarrayinradius(self.origin, 1300, "team_two_hundred");

    foreach(zombie in var_92c084d589447cb8) {
      if(isDefined(zombie.var_aefb555866741102)) {
        var_8fde1c5ef7e1d652++;
      }
    }

    if(var_8fde1c5ef7e1d652 == 0 && self.var_f109c8ae1b7b81e0 < getdvarint(@ "hash_5964fab32d307bc3", 4) && !utility::flag("papq_cannonball_zombies_active")) {
      thread function_28e89d5352ed47e2(getdvarint(@ "hash_5964fab32d307bc3", 4) - self.var_f109c8ae1b7b81e0);
    }
  }
}

function private function_b0ff1f884422adca(params) {
  if(!isDefined(self.var_aefb555866741102)) {
    return;
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");

  if(isDefined(self.beam)) {
    self.beam delete();
  }

  if(params.eattacker != self.var_aefb555866741102) {
    self.var_aefb555866741102.var_f109c8ae1b7b81e0++;
    return;
  }

  self.var_aefb555866741102 thread function_28e89d5352ed47e2(1);
}

function private function_fe645622a2809ee0() {
  level notify(#"hash_c8d716238d703c33");
  data = level.var_c5f7d1ce60726379.var_1e5d963acb8a335e;
  var_14685976ac2b41b7 = data.var_9f9432741e058419;
  var_9f9432741e058419 = var_14685976ac2b41b7.var_370acb837a3a86c3;
  var_cba766c739102b3 = data.var_cba766c739102b3;
  var_12c88f1e8c5a4992 = utility::getStruct("zm_sat_mantis_papq_storm", "targetname");
  var_8aa6ddf83738d4d9 = utility::getStructArray("zm_sat_mantis_papq_storm_knot", "targetname");

  for(i = 0; i < var_cba766c739102b3.size; i++) {
    target_offset = vectorNormalize(var_8aa6ddf83738d4d9[i].origin - var_12c88f1e8c5a4992.origin) * 120;
    var_cba766c739102b3[i] moveby(target_offset, 0.8, 0.1, 0.5);
  }

  wait 1.2;
  playsoundatpos(var_14685976ac2b41b7.origin + (0, 0, 100), "evt_quest_pap_flying_down");

  for(i = 0; i < var_cba766c739102b3.size; i++) {
    var_bf5c9cf5da353342 = var_cba766c739102b3[i];
    var_d685d2d31df29679 = i == var_cba766c739102b3.size - 1 ? 1 : 0;
    var_bf5c9cf5da353342 moveby(var_14685976ac2b41b7.origin + (0, 0, 100) / 2 - var_bf5c9cf5da353342.origin, 4, 0, 2);
    var_bf5c9cf5da353342 rotateTo(var_14685976ac2b41b7.angles + (-65, 0, 0), 2, 1, var_d685d2d31df29679);
  }

  wait 2;

  foreach(var_bf5c9cf5da353342 in var_cba766c739102b3) {
    var_bf5c9cf5da353342 rotateTo(var_14685976ac2b41b7.angles, 2, 0, 1);
  }

  wait 2;
  playsoundatpos(var_14685976ac2b41b7.origin + (0, 0, 100), "evt_quest_pap_assemble");

  if(!var_9f9432741e058419) {
    return;
  }

  var_9f9432741e058419 function_dbdb45ae04d252b6(var_cba766c739102b3[0].origin, var_14685976ac2b41b7.angles);
  var_9f9432741e058419 setscriptablepartstate("minimap_icon", "active");

  foreach(var_bf5c9cf5da353342 in var_cba766c739102b3) {
    var_bf5c9cf5da353342 delete();
  }

  waitframe();
  playFXOnTag(utility::getfx("vfx_sat_zm_mantis_papq_pap_assemble"), var_9f9432741e058419, "tag_origin");
  wait 0.3;

  if(!var_9f9432741e058419) {
    return;
  }

  var_9f9432741e058419 moveby(var_14685976ac2b41b7.origin + (0, 0, 150) - var_9f9432741e058419.origin, 2, 1, 1);
  wait 2;

  if(!var_9f9432741e058419) {
    return;
  }

  var_9f9432741e058419 moveby(var_14685976ac2b41b7.origin - var_9f9432741e058419.origin, 0.1);
  wait 0.1;
  playFX(utility::getfx("vfx_sat_levels_zm_mantis_pap_machine_lands"), var_14685976ac2b41b7.origin, anglesToForward(var_14685976ac2b41b7.angles));
  playsoundatpos(var_9f9432741e058419.origin, "evt_quest_pap_move_land");
  var_9f9432741e058419 stoploopsound("mus_mantis_underscore_pap");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_f65352c5c3ebcf80");
  var_4ec328e85d3f730d = getplayersinradius(var_14685976ac2b41b7.origin, 150, 800);

  foreach(player in var_4ec328e85d3f730d) {
    direction = anglesToForward(var_14685976ac2b41b7.angles);
    player setOrigin(getclosestpointonnavmesh(player.origin + direction * 50 + (0, 0, 20)), 0);
  }

  namespace_a7211835085600d5::function_e524e3a82390272(var_14685976ac2b41b7.origin, 150);
  zm_utility::function_1d82e63812f9640a(var_14685976ac2b41b7.origin, 400, 1);
  function_619b51463e8f50a0();
}

function function_619b51463e8f50a0() {
  var_f2109b375eb10ff5 = utility::getent_or_struct_array("pap_collision", "script_noteworthy");

  if(!isDefined(var_f2109b375eb10ff5) || var_f2109b375eb10ff5.size <= 0) {
    iprintlnbold("WARNING: No pap_collision entities found in show_pap_machine_collision.");
    return;
  }

  foreach(var_893f35d55b1c0d44 in var_f2109b375eb10ff5) {
    if(!isDefined(var_893f35d55b1c0d44)) {
      continue;
    }

    var_893f35d55b1c0d44 disconnectPaths();
    var_893f35d55b1c0d44 solid();
    var_893f35d55b1c0d44 show();
  }
}

function private function_cada59450a849aef() {
  if(!isPlayer(self)) {
    return;
  }

  wait 1;
  zm_vo::function_8c1a12974bd11f01(#"hash_19bacff8f9d68592", #"hash_5212ed7ec42f115a");
}

function private function_b6a441fa38cafe67(location) {
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mpwp_mapp_lvtw_mpp2ntkn1st");
  } else {
    playsoundatpos(location, "dx_zm_mpwp_mapp_detw_mpp2ntkn1st");
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function private function_4490584d75d52fef(location) {
  wait 2;

  if(isPlayer(self)) {
    zm_vo::function_8c1a12974bd11f01(#"hash_5dc84c538a9da0b6", #"bc_flavor_player_positive");
  }

  wait 4;
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mpwp_mapp_lvtw_mpp2acppra1ln1");
    wait 3;
    playsoundatpos(location, "dx_zm_mpwp_mapp_detw_mpp2acppra1ln2");
    wait 2;
  } else {
    playsoundatpos(location, "dx_zm_mpwp_mapp_detw_mpp2acppra2ln1");
    wait 6.5;
    playsoundatpos(location, "dx_zm_mpwp_mapp_lvtw_mpp2acppra2ln2");
    wait 4;
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}