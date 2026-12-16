/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_139e50ae926aab38.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using script_4f9ce8d249a99f4a;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\supers;

#namespace namespace_e35ae275c4ce8724;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_28c84e1fcdd77521", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_NM_2";
  activity_common::registeractivitytype("OB_LIBRA_NM_2", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_2", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_2", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_2", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LIBRA_NM_2");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_a44b4ab217df84f2();
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  if(isDefined(level.var_95fd020b64b6c1cc)) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_core", level.var_95fd020b64b6c1cc);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LIBRA_NM_2";
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_hela_medkit", "flag_libra_nm_2_complete", 1);
  struct = utility::getStruct("struct_nm_2_crate", "targetname");

  if(struct) {
    namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", "super_grappling_hook", #"tactical");
  }

  level thread function_dbfef6ef4cb8202d();
  scriptable::scriptable_adddamagedcallback(&function_cb524e07fd6bc0cf);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["mars_projectile_explosion"] = loadfxasset("vfx_sat_mp_ob_ari_boss_orb_impact_1");
  level._effect["laser_spawn_vfx"] = loadfxasset("vfx_sat_levels_wc_cradle_site_laser");
  level._effect["blast_vfx"] = loadfxasset("vfx_sat_levels_wc_cradle_site_clean_blast");
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door");
  var_1b6d9fe7e499bf2f = utility::getStruct("struct_nm_core", "targetname");

  if(isDefined(var_1b6d9fe7e499bf2f)) {
    level.var_3f72832b4746997b = spawnscriptable("sat_ob_scorpio_interior_core", var_1b6d9fe7e499bf2f.origin, var_1b6d9fe7e499bf2f.angles);
  }

  var_23cb6433677e4f05 = utility::getStruct("struct_nm_shield", "targetname");

  if(isDefined(var_23cb6433677e4f05)) {
    level.var_b927e7593b4f050d = spawnscriptable("sat_ob_scorpio_interior_core_shield", var_23cb6433677e4f05.origin, var_23cb6433677e4f05.angles);
  }

  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  function_514736d36bc0c378();
  level utility::flag_set("flag_libra_nm_2_complete");
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_LIBRA_NM_3");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_libra_nm_2", "OB_LIBRA_NM_3");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_dbfef6ef4cb8202d() {
  var_283fd4f6b94aa90a = getEnt("biosphere_clip", "targetname");

  if(isDefined(var_283fd4f6b94aa90a)) {
    var_283fd4f6b94aa90a delete();
  }

  cradle_sphere = getEnt("cradle_sphere", "targetname");

  if(isDefined(cradle_sphere)) {
    cradle_sphere delete();
  }
}

function function_514736d36bc0c378() {
  level utility::flag_set("flag_multi_capture_event");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  ob_story_mission_utils::function_689502f655e7322f(%"hash_5d3b92682f639bf8");
  level.var_981ab64d3d775a6a = gettime();
  level.var_1cc11b93738dabe2 = 660;
  ob_story_mission_utils::function_52b66f28b690b7cd(level.var_1cc11b93738dabe2);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(level.var_1cc11b93738dabe2);
  level.var_ef60075745b69ef9 = 5;
  thread function_85fbc6936eccb50b();
  level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
  scriptable::scriptable_adddamagedcallback(&function_908381cfefafabb3);
  a_structs = utility::getStructArray("struct_nm_2_capture_point", "targetname");
  a_structs = arrayrandomize(a_structs);
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  level.var_6300fea966601734 = [6, 10, 14, 18];
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_2_boss", "flag_hell_dead");
  i = 0;

  while(!level utility::flag("flag_hell_dead")) {
    namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_capture_next");
    namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_capture_boss");
    struct = a_structs[i % a_structs.size];
    var_b752c99efe14d6cc = namespace_f2edc2f859db17b9::function_b484cb1cc50eab74(struct, "nightmare_capture_zone_" + i);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 0, 100);
    namespace_f2edc2f859db17b9::function_27b6e8fc4f843b8d(var_b752c99efe14d6cc, "flag_capture_complete" + i, 1, 128);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 100, 100);
    namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_boss_capture_end");
    i++;
    function_6ded83735402c634();
    level thread function_621c41cc93b0e1a5(a_structs[i % a_structs.size]);
  }

  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_756af27a7de1bb31);
  struct = utility::getStruct("struct_nm_shield", "targetname");
  playFX(level._effect["blast_vfx"], struct.origin + (0, 0, -155));
  function_a44b4ab217df84f2();
  level.var_3f72832b4746997b setscriptablepartstate("health", "inactive");
  level.var_3f72832b4746997b setscriptablepartstate("base", "destroyed");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  wait 2;
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  level utility::flag_clear("flag_enable_super_sprint");
  level utility::flag_clear("flag_multi_capture_event");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_set("flag_capture_zone_event_complete");
  level utility::flag_clear("nightmare_encouter_active");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_boss_end");
}

function function_6ded83735402c634() {
  level.var_b927e7593b4f050d setscriptablepartstate("model", "hidden");
  level.var_b927e7593b4f050d setscriptablepartstate("health", "inactive");
  level.var_3f72832b4746997b setscriptablepartstate("health", "damageable");
  level utility::flag_set("flag_core_exposed");
  level.var_95fd020b64b6c1cc.immune = 0;
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_f401e4226f3484a");
  current_time = gettime();
  duration = abs(current_time - level.var_981ab64d3d775a6a);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_1cc11b93738dabe2 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);
  function_68eb2f3b0a8d487b();
  struct = utility::getStruct("struct_nm_shield", "targetname");
  tag = utility::function_1808878d1c511ce8(struct.origin + (0, 0, -155));
  tag.angles = (180, 0, 0);
  playFXOnTag(level._effect["laser_spawn_vfx"], tag, "tag_origin");
  function_396c7780a726a0ea();
  level thread function_56177077ac5c8b66();
  function_a0309a7f8cdb2d97();
  stopFXOnTag(level._effect["laser_spawn_vfx"], tag, "tag_origin");
  tag delete();
}

function function_621c41cc93b0e1a5(struct) {
  if(!isDefined(level.var_fde6448cc9f761c7)) {
    spawners = ["sat_ob_enemy_cradle_hvt_jugg_minigun", "sat_ob_enemy_cradle_hvt_jugg_minigun", "sat_ob_enemy_cradle_hvt_jugg_minigun"];
    level.var_fde6448cc9f761c7 = mp_agent::spawnnewagentaitype(utility::array_random(spawners), struct.origin, struct.angles, "team_two_hundred");
    level.var_fde6448cc9f761c7 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_capture_zone_event_complete");
    level.var_fde6448cc9f761c7 waittill(#"death");
    level.var_fde6448cc9f761c7 = undefined;
  }
}

function function_33bf11a82b6db5f1(player) {
  return player supers_mp::getcurrentsuperref() == "super_active_camo" && player supers_mp::issuperinuse();
}

function function_396c7780a726a0ea() {
  if(isDefined(level.var_557acd48313b93fb)) {
    return;
  }

  var_23cb6433677e4f05 = utility::getStruct("struct_nm_shield", "targetname");

  if(!isDefined(var_23cb6433677e4f05)) {
    return;
  }

  level.var_557acd48313b93fb = snd::play("evt_libra_nm2_core_beam_lp", var_23cb6433677e4f05.origin + (0, 0, -155));
}

function function_a44b4ab217df84f2() {
  if(!isDefined(level.var_557acd48313b93fb)) {
    return;
  }

  snd::stop(level.var_557acd48313b93fb, 0.15);
  level.var_557acd48313b93fb = undefined;
}

function function_56177077ac5c8b66() {
  level endon(#"hash_b089fe689ede5086");
  wait 5;

  while(level utility::flag("flag_core_exposed")) {
    drop = randomfloatrange(-256, -64);
    level thread function_ef395567dfcad1d(drop);
    wait 5;
  }
}

function function_a0309a7f8cdb2d97() {
  level endon(#"hash_aa4c1c2dbd005ce2");
  var_23cb6433677e4f05 = utility::getStruct("struct_nm_shield", "targetname");
  level.var_756af27a7de1bb31 = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_b9cb179f9577f32a(var_23cb6433677e4f05.origin);
  wait 40;
  level.var_95fd020b64b6c1cc.immune = 1;
  struct = utility::getStruct("struct_core_blast", "targetname");
  level thread namespace_f2edc2f859db17b9::function_fa2a4a74d04185e(struct.origin);
  function_68eb2f3b0a8d487b();
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_756af27a7de1bb31);
  level utility::flag_clear("flag_core_exposed");
  level notify(#"hash_b089fe689ede5086");
  function_a44b4ab217df84f2();
  level.var_b927e7593b4f050d setscriptablepartstate("model", "visible");
  level.var_b927e7593b4f050d setscriptablepartstate("health", "damageable");
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_5d3b92682f639bf8");
  current_time = gettime();
  duration = abs(current_time - level.var_981ab64d3d775a6a);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_1cc11b93738dabe2 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);
}

function function_908381cfefafabb3(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isPlayer(eattacker)) {
    return;
  }

  if(instance.type != "sat_ob_scorpio_interior_core") {
    return;
  }

  if(!level utility::flag("flag_core_exposed")) {
    return;
  }

  inflictor = einflictor;
  damage = idamage;
  dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, undefined, undefined, undefined, undefined, objweapon);
  damage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
  var_23cb6433677e4f05 = utility::getStruct("struct_nm_shield", "targetname");

  if(isDefined(objweapon.basename)) {
    switch (objweapon.basename) {
      case #"hash_c36e3b989848ebc9":
        damage = 0;
        break;
      case #"hash_12d387fd04678fe8":
        damage *= 0.5;
        break;
      default:
        break;
    }
  }

  if(damage > 0) {
    var_d40e25796067f9fe = var_23cb6433677e4f05.origin;
    mp_agent_damage::function_eb8ba16055d6da7c(eattacker, self, "undefined", smeansofdeath, objweapon, damage, var_d40e25796067f9fe, 0, undefined, 0, 0);
  }

  Core = instance;

  if(level.var_95fd020b64b6c1cc.immune) {
    return;
  }

  level.var_95fd020b64b6c1cc.health -= damage;

  if(level.var_95fd020b64b6c1cc.health <= 0) {
    level utility::flag_set("flag_hell_dead");
    level notify(#"hash_aa4c1c2dbd005ce2");
  }

  function_68eb2f3b0a8d487b();
  eattacker damagefeedback::updatehitmarker("standard", 0, 0, 1);
  eattacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);
}

function function_85fbc6936eccb50b() {
  activity_instance = self;
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.maxhealth = 600000;

  if(level.players.size) {
    var_d084144714e08adc.maxhealth = 600000 * level.players.size;
  }

  var_d084144714e08adc.health = var_d084144714e08adc.maxhealth;
  var_d084144714e08adc.immune = 1;
  level.var_95fd020b64b6c1cc = var_d084144714e08adc;
  level.var_95fd020b64b6c1cc.immune = 1;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_core", level.var_95fd020b64b6c1cc);
  }

  function_68eb2f3b0a8d487b();
}

function function_68eb2f3b0a8d487b() {
  foreach(player in level.players) {
    thread function_a3efcbd47b8ad257(player);
  }
}

function private function_a3efcbd47b8ad257(player) {
  if(!level.var_95fd020b64b6c1cc) {
    return;
  }

  player endon(#"disconnect");

  if(player.var_71c37977095602df == "ob_boss_nm_core") {
    if(level.var_95fd020b64b6c1cc.immune) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    } else {
      player thread ob_story_mission_utils::function_8461cd72518a3a5b();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1, level.var_95fd020b64b6c1cc.health, level.var_95fd020b64b6c1cc.max_health);
  }
}

function function_aaee5f86a991b81f(var_8893a84c86b51c, target_player) {
  a_structs = utility::getStructArray("struct_nm_hell_shoot", "targetname");

  if(!isDefined(a_structs)) {
    return;
  }

  struct = utility::array_random(a_structs);
  var_8fa1597c801fa4e5 = struct.origin;
  var_6c781c970ee7be3b = struct.angles;
  var_8893a84c86b51c = spawn("script_model", var_8fa1597c801fa4e5);
  var_8893a84c86b51c.angles = var_6c781c970ee7be3b;
  var_8893a84c86b51c setModel("c_sat_aries_mars_boss_projectile");
  var_8893a84c86b51c setCanDamage(1);
  var_8893a84c86b51c hudoutlineenable("outline_nodepth_red");
  var_8893a84c86b51c.health = 200;

  if(!isDefined(self.ignore_list)) {
    self.ignore_list = [];
  }

  self.ignore_list = function_5713d46873b29625(self.ignore_list);
  self.ignore_list[self.ignore_list.size] = var_8893a84c86b51c;
  target_direction = vectortoangles(target_player.origin - var_8893a84c86b51c.origin);
  var_8893a84c86b51c setCanDamage(1);
  var_8893a84c86b51c.lifetime = 0;
  var_8893a84c86b51c.movement_speed = 25;
  var_8893a84c86b51c.var_da5505781817efe7 = 0.6;
  var_8893a84c86b51c thread function_6294533bbd09c059(self);
  var_8893a84c86b51c thread function_c2f9ad91613083af(target_player, var_6c781c970ee7be3b);
  var_8893a84c86b51c utility::waittill_any_in_array_or_timeout(["destroyed", "death"], 30);
  playFX(level._effect["mars_projectile_explosion"], var_8893a84c86b51c.origin);
  var_8893a84c86b51c delete();
}

function function_6294533bbd09c059(mars) {
  self endon(#"death");
  wait 0.5;
  var_62ddc858cee09ea = physics_createcontents(["physicscontents_playerclip", "physicscontents_clipshot", "physicscontents_characterproxy"]);
  var_fca64e6d43316fe8 = physics_createcontents(["physicscontents_characterproxy"]);

  while(true) {
    var_5752da8002ea4859 = self.origin;
    var_ff621bc65348dd4c = var_5752da8002ea4859 + anglesToForward(self.angles) * 50;
    var_cf5ef9b4d334b298 = physics_spherecast(var_5752da8002ea4859, var_ff621bc65348dd4c, 15, var_62ddc858cee09ea, mars.ignore_list, "physicsquery_any");
    var_140728395f8b50ce = physics_spherecast(var_5752da8002ea4859, var_ff621bc65348dd4c, 35, var_fca64e6d43316fe8, mars.ignore_list, "physicsquery_any");

    if(var_cf5ef9b4d334b298 || var_140728395f8b50ce) {
      if(var_cf5ef9b4d334b298) {
        snd::play("evt_libra_nm2_core_orb_homing_impt", self.origin);
      } else {
        snd::play("evt_libra_nm2_core_orb_homing_plr_impt", self.origin);
      }

      function_56b2a28ef5d790(mars, mars.ignore_list);
      self notify(#"destroyed");
    }

    wait 0.1;
  }
}

function function_c2f9ad91613083af(target_player, var_6c781c970ee7be3b) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon(#"entity_deleted");

  if(!isDefined(target_player)) {
    self notify(#"destroyed");
    return;
  }

  var_d722011cf54d3d5b = self.origin;
  var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
  self.var_ea82abf596b826f8 = self.angles;
  forward = anglesToForward(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.5, self.movement_speed * 1.5);
  right = anglestoright(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.75, self.movement_speed * 2.5) * (randomint(2) * 2 - 1);
  up = anglestoup(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.5, self.movement_speed * 1.5) * (randomint(2) * 2 - 1);
  var_5a0e7d0feed71455 = self.origin + anglesToForward(var_6c781c970ee7be3b) * self.movement_speed;

  var_5a0e7d0feed71455 = var_5a0e7d0feed71455 + forward + right + up;
  var_e77ffdbc91796c3e = 0;

  while(self.lifetime < 1.3) {
    if(distancesquared(self.origin, var_5a0e7d0feed71455) < squared(50)) {
      var_e77ffdbc91796c3e = 1;
    }

    if(!var_e77ffdbc91796c3e) {
      var_267d01d2be2d145 = function_124c909b64a9e036(var_5a0e7d0feed71455, self.var_da5505781817efe7);
    } else {
      var_267d01d2be2d145 = anglesToForward(self.var_ea82abf596b826f8) * self.movement_speed;
    }

    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = vectortoangles(new_pos - self.origin);

    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;
    var_becbab6b2957d3ea = distancesquared(self.origin, var_5a0e7d0feed71455);

    if(self.lifetime >= 0.52 && self.movement_speed > 15) {
      self.movement_speed *= 0.65;
    }

    if(self.lifetime >= 0.91) {
      self setscriptablepartstate("vfx", "active");
    }
  }

  var_658e30ab648bfd47 = self.lifetime + 0.5;
  self.var_da5505781817efe7 = 0.1;

  while(self.lifetime < var_658e30ab648bfd47) {
    var_267d01d2be2d145 = anglesToForward(self.var_ea82abf596b826f8) * self.movement_speed * 0.5;
    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = function_62eaad298de84854(var_6e2ee2d896bbec08, self.var_da5505781817efe7);
    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;

    if(player::isaliveandnotinlaststand(target_player)) {
      if(!isDefined(target_player)) {
        self notify(#"destroyed");
        return;
      }

      var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
    }

    if(self.var_da5505781817efe7 < 0.6) {
      self.var_da5505781817efe7 += 0.2;
    }
  }

  self.var_da5505781817efe7 = 0.6;
  var_88717b9ebef1a384 = 7;
  var_c925f95abe106d37 = 3;
  var_70ad3d2b67564946 = 4;
  var_42eb2fd8a6098ee6 = 0;

  while(true) {
    if(var_42eb2fd8a6098ee6 < var_c925f95abe106d37) {
      self.movement_speed += var_88717b9ebef1a384;
      var_88717b9ebef1a384 += 10;
      var_42eb2fd8a6098ee6++;
    }

    var_267d01d2be2d145 = function_124c909b64a9e036(var_6e2ee2d896bbec08, self.var_da5505781817efe7);
    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = vectortoangles(new_pos - self.origin);
    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;

    if(player::isaliveandnotinlaststand(target_player)) {
      if(!isDefined(target_player)) {
        self notify(#"destroyed");
        return;
      }

      var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
    }

    self.movement_speed += 2;

    if(var_70ad3d2b67564946 > 0) {
      self.var_da5505781817efe7 += 0.05;
      var_70ad3d2b67564946--;
      continue;
    }

    if(self.var_da5505781817efe7 > 0.15) {
      self.var_da5505781817efe7 -= 0.05;
    }
  }
}

function function_56b2a28ef5d790(mars, ignore_list) {
  var_6f69c2de53a9549a = getentarrayinradius(undefined, undefined, self.origin, 200);
  damage = 30;

  foreach(var_3a43bf5172bb98c1 in var_6f69c2de53a9549a) {
    if(isPlayer(var_3a43bf5172bb98c1)) {
      var_3a43bf5172bb98c1 namespace_f2edc2f859db17b9::function_ce258bccf32cf64b(self.origin);
    }
  }
}

function function_cb524e07fd6bc0cf(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "aries_boss_homing_projectile" || instance.destroyed) {
    return;
  }

  if(isPlayer(eattacker)) {
    eattacker damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  } else if(isPlayer(eattacker.owner)) {
    eattacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  }

  if(instance.entity.health <= 0) {
    instance.entity notify(#"destroyed");
    snd::play("evt_libra_nm2_core_orb_homing_impt", instance.entity);
    return;
  }

  instance setscriptablepartstate("health", "damageable");
}

function function_124c909b64a9e036(target_pos, var_60ab41322253e19f) {
  current_angles = self.var_ea82abf596b826f8;
  var_ecd4fa56cce1a01b = anglesToForward(current_angles);
  normal = vectorNormalize(target_pos - self.origin);
  dot = vectordot(var_ecd4fa56cce1a01b, normal);

  if(dot > 0 || self.lifetime < 3) {
    target_angles = function_68874feeafbc6f03(target_pos);
    var_c299fc0ba419775f = math::angle_lerp(current_angles[0], target_angles[0], var_60ab41322253e19f);
    var_c299fb0ba419752c = math::angle_lerp(current_angles[1], target_angles[1], var_60ab41322253e19f);
    var_c299fe0ba4197bc5 = math::angle_lerp(current_angles[2], target_angles[2], var_60ab41322253e19f);
    var_562085c3a13bb970 = (var_c299fc0ba419775f, var_c299fb0ba419752c, var_c299fe0ba4197bc5);
    forward_dir = anglesToForward(var_562085c3a13bb970);
  } else {
    forward_dir = anglesToForward(self.angles);
  }

  return vectorNormalize(forward_dir) * self.movement_speed;
}

function private function_68874feeafbc6f03(target_pos) {
  target_angles = vectortoangles(target_pos - self.origin);
  return target_angles;
}

function private function_62eaad298de84854(target_pos, var_60ab41322253e19f) {
  current_angles = self.var_ea82abf596b826f8;
  target_angles = function_68874feeafbc6f03(target_pos);
  var_c299fc0ba419775f = math::angle_lerp(current_angles[0], target_angles[0], var_60ab41322253e19f);
  var_c299fb0ba419752c = math::angle_lerp(current_angles[1], target_angles[1], var_60ab41322253e19f);
  var_c299fe0ba4197bc5 = math::angle_lerp(current_angles[2], target_angles[2], var_60ab41322253e19f);
  return (var_c299fc0ba419775f, var_c299fb0ba419752c, var_c299fe0ba4197bc5);
}

function function_786772134de85587(einflictor, attacker, idamage, idflags, damagetype, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  inflictor = einflictor;
  damage = idamage;
  dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, damagetype, objweapon, vpoint, vdir, undefined, undefined, undefined, undefined, objweapon);
  damage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);

  if(damage > 0) {
    var_d40e25796067f9fe = self.origin + (0, 0, 180);
    mp_agent_damage::function_eb8ba16055d6da7c(attacker, self, shitloc, damagetype, sweapon, damage, var_d40e25796067f9fe, 0, undefined, 0, 0);
  }

  return damage;
}

function function_ef395567dfcad1d(var_5ce7247c39daec4d = -256) {
  level endon(#"hash_b089fe689ede5086");
  radius = 256;
  var_bbf0fa162edd3ce6 = 60;
  var_5ec3ba15b2917d51 = 360 / var_bbf0fa162edd3ce6;
  offset = (0, 0, var_5ce7247c39daec4d);
  struct = utility::getStruct("struct_nm_shield", "targetname");

  if(!level utility::flag("flag_core_exposed")) {
    return;
  }

  if(level utility::flag("flag_hell_dead")) {
    return;
  }

  for(i = 0; i < var_bbf0fa162edd3ce6; i++) {
    snd::play("evt_libra_nm2_core_projectile_launch", struct.origin);
    x = 64 * cos(0.5 * var_5ec3ba15b2917d51 * i);
    var_ee2e84569040601f = offset + (0, 0, x);
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;
    var_629371fa3f22523f = coordtransform(var_738b5e1306edaa79, struct.origin, (0, 0, 0));
    var_c51354dbd2d7aa43 = vectortoangles(var_629371fa3f22523f - struct.origin);
    var_92e98f9fcbf20d0 = coordtransform(var_738b5e1306edaa79, var_629371fa3f22523f, (0, 0, 0));
    shooter = getaiarray("team_two_hundred")[0];

    if(!isDefined(shooter)) {
      shooter = level.players[0];
    }

    if(level utility::flag("flag_core_exposed")) {
      missile = magicbullet("sat_la_ztron_fireball_virgo_nm", var_629371fa3f22523f + (0, 0, -96), var_92e98f9fcbf20d0 + var_ee2e84569040601f, shooter);
      level.var_3f72832b4746997b thread function_a2503dbe6dd43e49(var_92e98f9fcbf20d0 + var_ee2e84569040601f);
    }

    waitframe();
  }

  if(!level utility::flag("flag_core_exposed")) {
    return;
  }

  if(level utility::flag("flag_hell_dead")) {
    return;
  }

  for(i = 0; i < level.players.size; i++) {
    if(level utility::flag("flag_core_exposed")) {
      level.var_3f72832b4746997b thread function_aaee5f86a991b81f(undefined, level.players[i]);
    }

    wait 0.2;
  }
}

function function_a2503dbe6dd43e49(var_1b09367d2088bed7) {
  level endon(#"hash_b089fe689ede5086");
  wait 0.12;
  snd::play("evt_libra_nm2_core_orb_impt", var_1b09367d2088bed7);
}

function function_51cfe6cb912064b1(var_5ce7247c39daec4d = -256) {
  radius = 256;
  var_bbf0fa162edd3ce6 = 18;
  var_5ec3ba15b2917d51 = 360 / var_bbf0fa162edd3ce6;
  offset = (0, 0, var_5ce7247c39daec4d);
  struct = utility::getStruct("struct_nm_shield", "targetname");

  if(level utility::flag("flag_hell_dead")) {
    return;
  }

  for(i = 0; i < var_bbf0fa162edd3ce6; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;
    var_629371fa3f22523f = coordtransform(var_738b5e1306edaa79, struct.origin, (0, 0, 0));
    var_c51354dbd2d7aa43 = vectortoangles(var_629371fa3f22523f - struct.origin);
    var_92e98f9fcbf20d0 = coordtransform(var_738b5e1306edaa79, var_629371fa3f22523f, (0, 0, 0));
    missile = magicbullet("sat_la_ztron_fireball_virgo_nm", var_629371fa3f22523f, var_92e98f9fcbf20d0 + offset, level.players[0]);
    level.var_3f72832b4746997b thread function_a2503dbe6dd43e49(var_92e98f9fcbf20d0 + offset);
    wait 0.05;
  }

  if(level utility::flag("flag_hell_dead")) {
    return;
  }

  offset = (0, 0, var_5ce7247c39daec4d / 2);

  for(i = 0; i < var_bbf0fa162edd3ce6; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;
    var_629371fa3f22523f = coordtransform(var_738b5e1306edaa79, struct.origin, (0, 0, 0));
    var_c51354dbd2d7aa43 = vectortoangles(var_629371fa3f22523f - struct.origin);
    var_92e98f9fcbf20d0 = coordtransform(var_738b5e1306edaa79, var_629371fa3f22523f, (0, 0, 0));
    missile = magicbullet("sat_la_ztron_fireball_virgo_nm", var_629371fa3f22523f, var_92e98f9fcbf20d0 + offset, level.players[0]);
    level.var_3f72832b4746997b thread function_a2503dbe6dd43e49(var_92e98f9fcbf20d0 + offset);
    wait 0.05;
  }
}