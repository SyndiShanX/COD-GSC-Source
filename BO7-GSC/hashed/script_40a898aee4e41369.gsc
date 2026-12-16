/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40a898aee4e41369.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_17ecb46df92fab1;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4d0423a04b5e07d6;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_cea808c219d9690;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\mp_agent;

#namespace namespace_b09cf1ccbf451c22;

function function_50fe26e6f8fbfc65(var_dc6a4b4b351da087, encounter_name, var_fcb964ac6f23a112, var_fe1f2d43c5caacde) {
  utility::add_fx("escort_beam", "vfx_sat_saw_avalon_cradle_warp_portal_sky_beam");
  utility::add_fx("escort_zone", "vfx_sat_zm_weapons_fireworks_fire_wheel_yellow");
  utility::add_fx("laser_spawn_vfx", "vfx_sat_levels_wc_cradle_site_laser");
  utility::add_fx("blast_vfx", "vfx_sat_levels_wc_cradle_site_clean_blast");
  utility::add_fx("smoke_portal", "vfx_sat_levels_mp_odysseus_cradle_smoke_portal");
  nm_escort_beam = utility::getStruct("nm_escort_beam", "targetname");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_location";
  obj_id = ob_story_mission_utils::function_804834359f20ef5a(level.var_30f1e47bbcbb1fd0, 128);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  level utility::flag_clear("flag_nm_escort_event_done");
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7(undefined, "nm_escort_start");

  if(isDefined(var_fcb964ac6f23a112)) {
    var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  }

  level utility::flag_clear("nightmare_encouter_done");
  obj = var_fe1f2d43c5caacde ?? % "hash_3bf31e4ce3a428b6";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  thread function_c598cb04a5da89af();
  function_2c482267b16ce5ad(var_dc6a4b4b351da087);
  ob_story_mission_utils::function_db37c902cddcf209(obj_id);
  level notify(#"hash_a83350907c063d6");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_escort_end");
}

function function_c598cb04a5da89af() {
  iprintlnbold("<dev string:x24>");

  level.var_6300fea966601734 = [10, 14, 18, 22];
  level.var_193d16d74af520ea = 2.5;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("la_nm_activity", "flag_escort_enemy_01_done", 0, 3, 1);
  nm_escort_intro = ai_spawn_director::array_spawn_targetname("nm_escort_intro");

  foreach(guy in nm_escort_intro) {
    guy thread function_5909d91a1830cee8();
  }

  level utility::flag_wait("flag_escort_enemy_02_start");

  iprintlnbold("<dev string:x42>");

  level thread function_6991acc112533fa5();
  level thread function_4fa2c2679bc03149();
  scene_broken_freeway_jets = utility::getStruct("scene_broken_freeway_jets", "targetname");
  scene_broken_freeway_jets thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_broken_freeway_jets.var_98aee7f719b7f32d = 0;
  scene_broken_freeway_jets scene::add_spawn_function(&function_3385df57cd5c04f4);
  scene_broken_freeway_jets thread scene::play();
  level.var_a1381384d2c1cee7 = utility::array_removedead_or_dying(level.var_a1381384d2c1cee7);
  level thread function_bfc51189e2811e1d(level.var_a1381384d2c1cee7, "minion_vol_02");
  nm_escort_mid_ambush = ai_spawn_director::array_spawn_targetname("nm_escort_mid_ambush");

  foreach(guy in nm_escort_mid_ambush) {
    guy thread function_a2d70819db1065e8();
  }

  level.var_6300fea966601734 = [10, 14, 18, 22];
  level.var_193d16d74af520ea = 2.5;
  level.activity_instance thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("la_nm_activity_02", "flag_escort_enemy_02_done");
  level utility::flag_wait("flag_escort_enemy_03_start");

  iprintlnbold("<dev string:x57>");

  nm_escort_end_enemies = ai_spawn_director::array_spawn_targetname("nm_escort_end_enemies");

  foreach(guy in nm_escort_end_enemies) {
    guy thread function_6b03d005e3cd900e();
  }

  level.var_a1381384d2c1cee7 = utility::array_removedead_or_dying(level.var_a1381384d2c1cee7);
  level thread function_bfc51189e2811e1d(level.var_a1381384d2c1cee7, "minion_vol_03");
  level.var_6300fea966601734 = [10, 14, 18, 22];
  level.var_193d16d74af520ea = 2.5;
  level.activity_instance thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("la_nm_activity_03", "flag_escort_enemy_03_done");
}

function function_4fa2c2679bc03149() {
  level utility::flag_wait("flag_spawn_escort_titan");
  scene_nm_jugger = utility::getStruct("scene_nm_jugger", "targetname");
  var_6aa25395592bfbbd = mp_agent::spawnnewagentaitype("sat_ob_enemy_hvt_jugg_minigun", scene_nm_jugger.origin, scene_nm_jugger.angles, "team_hundred_ninety");
  var_6aa25395592bfbbd.animname = "heavy_ai";
  scene_nm_jugger thread scene::play(var_6aa25395592bfbbd);
  var_6aa25395592bfbbd thread function_a1f8b5c15b9ea9f5();
  jugger_vol = getnoentvolumearray("jugger_vol", #targetname)[0];
  var_6aa25395592bfbbd setgoalvolumeauto(jugger_vol);
  scene_crashsite_jets = utility::getStruct("scene_crashsite_jets", "targetname");
  scene_crashsite_jets thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_crashsite_jets.var_98aee7f719b7f32d = 0;
  scene_crashsite_jets scene::add_spawn_function(&function_3385df57cd5c04f4);
  scene_crashsite_jets thread scene::play();
}

function function_6991acc112533fa5() {
  if(level.players.size > 2) {
    level utility::flag_wait("flag_escort_enemy_02_done");
    scene_nm_jugger = utility::getStruct("scene_nm_jugger_0", "targetname");
    var_6aa25395592bfbbd = mp_agent::spawnnewagentaitype("sat_ob_enemy_hvt_jugg_minigun", scene_nm_jugger.origin, scene_nm_jugger.angles, "team_hundred_ninety");
    var_6aa25395592bfbbd.animname = "heavy_ai";
    scene_nm_jugger thread scene::play(var_6aa25395592bfbbd);
    var_6aa25395592bfbbd thread function_a1f8b5c15b9ea9f5();
  }
}

function function_3385df57cd5c04f4() {
  if(!isDefined(self.sceneobjectdata.sceneroot)) {
    return;
  }

  scene_root = self.sceneobjectdata.sceneroot;
  alias = undefined;
  scene_root.var_98aee7f719b7f32d = (scene_root.var_98aee7f719b7f32d ?? 0) + 1;
  alias = scene_root.var_98aee7f719b7f32d == 1 ? "evt_parkour_jet_flyby_01" : "evt_parkour_jet_flyby_02";

  if(isDefined(alias)) {
    snd::play([2.3, alias], self);
  }
}

function function_bfc51189e2811e1d(guys, vol) {
  guys = utility::array_removedead_or_dying(guys);
  goalvolume = getnoentvolumearray(vol, #targetname)[0];

  foreach(guy in guys) {
    if(isalive(guy)) {
      guy thread namespace_61df759ff4848e08::function_c04c50d8c93df4d3(goalvolume);
    }
  }
}

function function_58d0c2af286e443f(vol) {
  self endon(#"death");
  goalvolume = getnoentvolumearray(vol, #targetname)[0];
  thread namespace_61df759ff4848e08::function_c04c50d8c93df4d3(goalvolume);
}

function function_6b03d005e3cd900e() {
  self endon(#"death");
  level utility::flag_wait("flag_nm_escort_event_done");
  playFX(level._effect["enemy_death_cleanup"], self.origin);
  agent_utils::despawnagent();
}

function function_a1f8b5c15b9ea9f5() {
  self endon(#"death");
  minion_vol_03 = getnoentvolumearray("minion_vol_03", #targetname)[0];
  self setgoalvolumeauto(minion_vol_03);
  level utility::flag_wait("flag_nm_escort_event_done");
  playFX(level._effect["enemy_death_cleanup"], self.origin);
  agent_utils::despawnagent();
}

function function_5909d91a1830cee8() {
  self endon(#"death");
  level utility::flag_wait("flag_escort_fallback_intro");

  iprintlnbold("<dev string:x6c>");

  minion_vol_02 = getnoentvolumearray("minion_vol_02", #targetname)[0];
  thread function_58d0c2af286e443f("minion_vol_02");
  level utility::flag_wait("flag_escort_enemy_02_done");

  iprintlnbold("<dev string:x8c>");

  minion_vol_03 = getnoentvolumearray("minion_vol_03", #targetname)[0];
  thread function_58d0c2af286e443f("minion_vol_03");
  level utility::flag_wait("flag_nm_escort_event_done");
  playFX(level._effect["enemy_death_cleanup"], self.origin);
  agent_utils::despawnagent();
}

function function_a2d70819db1065e8() {
  self endon(#"death");
  level utility::flag_wait("flag_escort_enemy_02_start");

  iprintlnbold("<dev string:xac>");

  minion_vol_03 = getnoentvolumearray("minion_vol_03", #targetname)[0];
  self setgoalvolumeauto(minion_vol_03);
  level utility::flag_wait("flag_nm_escort_event_done");
  playFX(level._effect["enemy_death_cleanup"], self.origin);
  agent_utils::despawnagent();
}

function function_a1536766b10bdca1(struct) {
  offset = (0, 0, -40);
  angle = (-90, 0, 0);
  tag_origin = utility::function_1808878d1c511ce8(struct.origin + offset);
  playFXOnTag(level._effect["escort_beam"], tag_origin, "tag_origin");
  level utility::flag_wait("flag_nm_escort_event_done");
  stopFXOnTag(level._effect["escort_beam"], tag_origin, "tag_origin");
}

function function_1d20d98f22b7cdf0() {
  wait 2;
  level utility::flag_set("flag_nm_escort_event_done");
  level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(100, 100);
  level utility::flag_set("flag_escort_complete");
}

function function_52f22472fd719fc9(delay = 5) {
  if(isDefined(delay)) {
    wait delay;
  }

  level.var_287047003668e438 = getvehiclenode("nm_freeway_escort_start", "targetname");
  var_30f1e47bbcbb1fd0 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc("sat_juggerbot_ob_boss_nm", level.var_287047003668e438.origin, level.var_287047003668e438.angles, level.players[0].team);
  var_30f1e47bbcbb1fd0 function_ff8a6d2b239b8587();
  struct = spawnStruct();
  struct.origin = utility::groundpos(level.var_287047003668e438.origin);
  struct.angles = level.var_287047003668e438.angles;
  struct thread scene::play(var_30f1e47bbcbb1fd0, "drop", "scene_sat_nm_rhino_spawn");
  playsoundatpos(struct.origin, #"evt_juggerbot_airdrop_impact_thunderous_02");
  var_30f1e47bbcbb1fd0.var_4fb7740c7ac5d31d = 0;
  level.var_30f1e47bbcbb1fd0 = var_30f1e47bbcbb1fd0;
  var_30f1e47bbcbb1fd0 hudoutlineenable("outline_nodepth_orange");
  level.var_94d7dd4bbfb0a933 = var_30f1e47bbcbb1fd0.health;
  level.var_30f1e47bbcbb1fd0.var_b65c21b6930b6109 = 1;
  level.var_30f1e47bbcbb1fd0.var_70e5107fa80844df = 2;
  level.var_30f1e47bbcbb1fd0.ignoreme = 1;
  level.end_node = getvehiclenode(level.var_287047003668e438.target, "targetname");
  level.var_30f1e47bbcbb1fd0.dontmelee = 1;
  level.var_30f1e47bbcbb1fd0.default_animrate = 0.5;
  level.var_30f1e47bbcbb1fd0 asm::function_d82cb83c9c260d49(0.5);
  level.var_30f1e47bbcbb1fd0 pushplayer(1);
  level.var_30f1e47bbcbb1fd0 setCanDamage(0);
  level.var_30f1e47bbcbb1fd0.var_55bcb1f81e429cb1 = 1;
  var_5ec3ba15b2917d51 = 22.5;

  for(i = 0; i < 16; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * 200;
    var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, level.var_30f1e47bbcbb1fd0.origin, level.var_30f1e47bbcbb1fd0.angles);
    var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - level.var_30f1e47bbcbb1fd0.origin);
    level.var_30f1e47bbcbb1fd0.var_a1a45ddbce7918a5[i] = spawnscriptable("ob_sat_capture_zone_chevron", var_1b838ea3aaad9d30, var_755274a3ed85f55e);
    level.var_30f1e47bbcbb1fd0.var_a1a45ddbce7918a5[i] utility::scriptable_setparententity(level.var_30f1e47bbcbb1fd0, var_738b5e1306edaa79, vectortoangles(var_738b5e1306edaa79));
  }
}

function function_ff8a6d2b239b8587() {
  self.var_24954f14e27b448d = 0;
  self.var_5a860ef77ca33ca2 = 1;
  self.aggressivemode = 1;
  self.ignoresuppression = 1;
  self.set_forcedgoal = 1;
  self.turnanimsenabled = 0;
  self.var_63f1ffef1eafa4e4 = 1;
  self.meleechargedistvsplayer = 0;
  self.meleechargedist = 0;
  self.meleebashmaxdistsq = squared(0);
  self.dontmelee = 1;
  self.goalradius = 16;
}

function function_ad41d76868b38c32() {
  self.var_24954f14e27b448d = 1;
  self.meleechargedistvsplayer = 200;
  self.meleechargedist = 200;
  self.meleebashmaxdistsq = squared(110);
  self.dontmelee = 0;
  self.goalradius = 256;
  self.turnanimsenabled = 1;
}

function function_2c482267b16ce5ad(var_dc6a4b4b351da087) {
  level.var_30f1e47bbcbb1fd0 thread function_a87dde7bd814a80b();
  dist = distance2d(level.var_287047003668e438.origin, level.end_node.origin);
  level utility::flag_set("flag_nm_escort_event_start");
  level.var_30f1e47bbcbb1fd0 function_2faf2655894567dd(dist);
  level utility::flag_set("flag_nm_escort_event_done");
}

function function_69961ef34cea929() {
  var_3c4dcaa639f45521 = self;
  var_3c4dcaa639f45521 endon(#"death");
  var_a98cb6d17a72550d = 5000;
  var_8c33d36d010ba0f4 = var_3c4dcaa639f45521.var_e394d1e674023dd1 ?? 0;

  if(gettime() < var_8c33d36d010ba0f4 + var_a98cb6d17a72550d) {
    return 0;
  }

  var_ee7873751a1ab517 = var_3c4dcaa639f45521 drone_launcher::begin_use();

  if(!var_ee7873751a1ab517) {
    return 0;
  }

  var_3c4dcaa639f45521 function_7431584be2cab477();

  if(!isDefined(var_3c4dcaa639f45521.plantedsuperequip)) {
    var_3c4dcaa639f45521.plantedsuperequip = [];
  }

  var_3b035b7204475b94 = var_3c4dcaa639f45521.origin + (0, 0, 128);
  var_1c53d5ae2e2de845 = anglesToForward(var_3c4dcaa639f45521.angles) * 64;
  Launcher = magicgrenademanual("sat_drone_launcher_ob", var_3b035b7204475b94, var_1c53d5ae2e2de845, 0, var_3c4dcaa639f45521);
  Launcher.var_4cd3e9607eb21843 = {
    #var_c0cd87a7863a50c4: &function_d180c93b8d32fcae
  };
  Launcher.var_3c4dcaa639f45521 = var_3c4dcaa639f45521;
  Launcher.hackable = 0;
  Launcher.var_92f27893e3e47b21 = 1;
  var_3c4dcaa639f45521.var_e394d1e674023dd1 = gettime();
  var_3c4dcaa639f45521.var_72bd0a4922700fac = Launcher;
  var_3c4dcaa639f45521 thread function_27d2f442a943002e();
  Launcher thread function_fe4c7214dd843775();
}

function function_fe4c7214dd843775() {
  self waittill(#"death");
  level notify(#"stop_scripted_shield");
}

function private function_27d2f442a943002e() {
  self notify(#"hash_995bddf447ba3663");
  self endon(#"hash_995bddf447ba3663");
  var_3c4dcaa639f45521 = self;
  var_3c4dcaa639f45521 waittill(#"death");
  var_3c4dcaa639f45521 function_7431584be2cab477();
}

function private function_7431584be2cab477() {
  var_3c4dcaa639f45521 = self;

  if(level.var_ba053330d81f6481.var_3d63469bbfad6750 && level.var_ba053330d81f6481.var_3d63469bbfad6750.size > 0) {
    level.var_ba053330d81f6481 namespace_afd630c962d60666::function_a08f109bc062fffe();
  }

  if(var_3c4dcaa639f45521.var_72bd0a4922700fac) {
    var_3c4dcaa639f45521 callback::callback(#"hash_c01295ba6fceedef");
  }
}

function function_d180c93b8d32fcae(spawnorigin, spawnangle, var_da2e9c233367ed48, var_18057bb510b1d67b) {
  drone_launcher = self;
  launch_angle = drone_launcher.var_c27285d419af12ef ?? spawnangle[1];
  var_2501b9aef17e35f9 = anglesToForward((0, launch_angle, 0));
  drone_launcher.var_c27285d419af12ef = launch_angle + randomintrange(110, 130);

  if(var_da2e9c233367ed48 == 2) {
    drone_launcher.var_c27285d419af12ef += 60;
  }

  var_c6ee14e15410d5bf = var_2501b9aef17e35f9 * randomintrange(5, 15);
  var_6b7e0c6504666cbe = var_2501b9aef17e35f9 * randomintrange(60, 200);
  var_2633fe34944d7fcd = (0, 0, randomintrange(80, 150));
  var_9e4db6d9561aacc2 = spawnorigin + var_2633fe34944d7fcd + var_c6ee14e15410d5bf;
  var_9e4db5d9561aaa8f = spawnorigin + var_2633fe34944d7fcd + var_6b7e0c6504666cbe;
  var_ddb33eb4fe1f4e7d = spawnorigin + anglesToForward(spawnangle) * 100;

  if(!level.var_ba053330d81f6481) {
    level.var_ba053330d81f6481 = {};
  }

  var_3097f34ef2b3a5e5 = {
    #var_878695de330ec11a: drone_launcher.var_3c4dcaa639f45521.team, #activationdelay: 0
  };
  var_df88d47bcdca8416 = [spawnorigin, var_9e4db6d9561aacc2, var_9e4db5d9561aaa8f];
  drone = level.var_ba053330d81f6481 namespace_afd630c962d60666::function_b6314e90da277a0b("shock", {
    #origin: var_ddb33eb4fe1f4e7d
  }, var_df88d47bcdca8416, undefined, var_3097f34ef2b3a5e5);
}

function function_c62751ce9b00d732(launchorigin, var_139ce90b9e096f2c) {
  var_3c4dcaa639f45521 = self;
  var_3c4dcaa639f45521 endon(#"death");
  var_a98cb6d17a72550d = 5000;
  var_8c33d36d010ba0f4 = var_3c4dcaa639f45521.var_e394d1e674023dd1 ?? 0;

  if(gettime() < var_8c33d36d010ba0f4 + var_a98cb6d17a72550d) {
    return 0;
  }

  if(var_3c4dcaa639f45521.var_bb76fda8247c793d && var_3c4dcaa639f45521.var_bb76fda8247c793d.size > 0) {
    foreach(drone in var_3c4dcaa639f45521.var_bb76fda8247c793d) {
      if(drone) {
        drone drone_launcher::function_66eeda40c88833f();
      }
    }

    wait 0.1;
  }

  var_ee7873751a1ab517 = var_3c4dcaa639f45521 drone_launcher::begin_use();

  if(!var_ee7873751a1ab517) {
    return 0;
  }

  if(!isDefined(var_3c4dcaa639f45521.plantedsuperequip)) {
    var_3c4dcaa639f45521.plantedsuperequip = [];
  }

  var_3b035b7204475b94 = launchorigin ?? var_3c4dcaa639f45521.origin + (0, 0, 128);
  var_1c53d5ae2e2de845 = var_139ce90b9e096f2c ?? anglesToForward(var_3c4dcaa639f45521.angles) * 64;
  Launcher = magicgrenademanual("sat_drone_launcher_ob", var_3b035b7204475b94, var_1c53d5ae2e2de845, 0, var_3c4dcaa639f45521);
  var_3c4dcaa639f45521.var_e394d1e674023dd1 = gettime();
  Launcher.var_4cd3e9607eb21843 = {
    #var_b6942603b770a629: 200, #var_ce5b6ca4e6c2675c: 100, #drone_model: "veh_sat_mil_air_drone_launcher_quad_razor"};
  Launcher thread function_fe4c7214dd843775();
  var_3c4dcaa639f45521 thread function_220cd08431fbc90d();
}

function function_220cd08431fbc90d() {
  var_3c4dcaa639f45521 = self;
  var_3c4dcaa639f45521 waittill(#"death");

  if(var_3c4dcaa639f45521.var_bb76fda8247c793d && var_3c4dcaa639f45521.var_bb76fda8247c793d.size > 0) {
    foreach(drone in var_3c4dcaa639f45521.var_bb76fda8247c793d) {
      if(drone) {
        drone drone_launcher::function_66eeda40c88833f();
      }
    }
  }
}

function function_1a10e31d936a7cec(robot) {
  wait 10;

  iprintln("<dev string:xca>");

  robot setgoalpos(robot.origin, 16);
  robot hudoutlineenable("outline_nodepth_orange");
  level utility::flag_set("flag_stop_robot");
  wait 30;

  iprintln("<dev string:xd9>");

  level utility::flag_clear("flag_stop_robot");
}

function function_a87dde7bd814a80b() {
  switch (level.players.size) {
    case 1:
      var_9dd7ca52abe7ccf6 = 200;
      break;
    case 2:
      var_9dd7ca52abe7ccf6 = 200;
      break;
    case 3:
      var_9dd7ca52abe7ccf6 = 200;
      break;
    case 4:
      var_9dd7ca52abe7ccf6 = 200;
      break;
    default:
      var_9dd7ca52abe7ccf6 = 200;
      break;
  }

  trigger = spawn("trigger_radius", self.origin, 0, var_9dd7ca52abe7ccf6, 250);
  var_6cc21092c30fa9a5 = "neutral";
  zone = gameobjects::createuseobject(var_6cc21092c30fa9a5, trigger, [], (0, 0, 70), 0, 0, 1);
  zone gameobjects::setvisibleteam("any");
  zone gameobjects::pinobjiconontriggertouch();
  zone gameobjects::setusetime(0);
  zone.onplayerenter = &function_af81e135ffb1b37e;
  zone.onplayerexit = &function_ae39f76007065ca8;
  zone.trigger enablelinkTo();
  zone.trigger linkTo(self);
  zone.escortent = self;
  self.zone = zone;
  level.zone = zone;
  level.escortent = self;
  zone thread function_d7301d7c57ca016c();
}

function function_af81e135ffb1b37e(player) {
  player.var_2215435b60b9eed1 = 1;
}

function function_ae39f76007065ca8(player) {
  player.var_2215435b60b9eed1 = 0;
}

function function_2faf2655894567dd(dist) {
  self endon(#"death");
  percent = 0;

  while(percent < 99) {
    if(percent > 10) {
      level utility::flag_set("flag_escort_fallback_intro");
    }

    if(percent > 30) {
      level utility::flag_set("flag_escort_enemy_01_done");
      level utility::flag_set("flag_escort_enemy_02_start");
    }

    if(percent > 50) {
      level utility::flag_set("flag_escort_enemy_02_done");
    }

    if(percent > 60) {
      level utility::flag_set("flag_spawn_escort_titan");
    }

    if(percent > 75) {
      level utility::flag_set("flag_escort_enemy_03_start");
    }

    if(percent > 85) {}

    dist_check = distance2d(self.origin, level.end_node.origin);
    frac = dist_check / dist;
    var_f42267ea5f20cb7 = 1 - frac;
    percent = int(var_f42267ea5f20cb7 * 100);
    percent = clamp(percent, 0, 100);
    level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
    wait 1;
  }

  level utility::flag_set("flag_escort_enemy_03_done");
  level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(100, 100);
  level utility::flag_set("flag_escort_complete");
  self hudoutlinedisable();
  level thread function_69c853ebd0ab8daf("off");
}

function function_b113243688ac85ac(var_772501ce9a0c24da = 15) {
  while(isalive(self)) {
    while(self.health > level.var_94d7dd4bbfb0a933 * 0.9) {
      waitframe();
    }

    iprintln("<dev string:xe8>");

    self hudoutlineenable("outline_nodepth_red");
    level utility::flag_set("flag_stop_robot");
    struct = spawnStruct();
    struct.origin = self.origin;
    struct.angles = self.angles;
    struct thread scene::play(self, "enter", "scene_sat_nm_rhino_stunned");
    wait var_772501ce9a0c24da;
    struct scene::play(self, "exit", "scene_sat_nm_rhino_stunned");
    level utility::flag_clear("flag_stop_robot");
    mp_agent::set_agent_health(level.var_94d7dd4bbfb0a933);
    self hudoutlinedisable();
  }
}

function function_d7301d7c57ca016c() {
  zone = self;
  zone.escortent endon(#"death");
  level endon(#"hash_a83350907c063d6");
  wait_time = 0.1;
  level.var_c3d51128c31b5490 = getEnt("escort_chain_start", "targetname");

  while(true) {
    if(function_429cad84bc495db0()) {
      level thread function_69c853ebd0ab8daf("active");

      iprintln("<dev string:xf8>");

      zone.escortent thread function_e3ae6f11e0353401();
      zone.escortent hudoutlineenable("outline_nodepth_cyan");

      while(function_429cad84bc495db0()) {
        wait wait_time;
      }
    } else {
      level thread function_69c853ebd0ab8daf("inactive");

      iprintln("<dev string:x10f>");

      level notify(#"hash_fdb018a03ec479fc");
      waitframe();
      zone.escortent setgoalpos(zone.escortent.origin, 16);
      zone.escortent hudoutlineenable("outline_nodepth_orange");

      while(!function_429cad84bc495db0()) {
        waitframe();
      }
    }

    waitframe();
  }
}

function function_e3ae6f11e0353401() {
  level endon(#"hash_fdb018a03ec479fc");
  self endon(#"death");
  var_c3d733b277acf239 = 1;

  if(distancesquared(self.origin, level.var_c3d51128c31b5490.origin) < squared(128)) {
    if(isDefined(level.var_c3d51128c31b5490.target)) {
      level.var_c3d51128c31b5490 = getEnt(level.var_c3d51128c31b5490.target, "targetname");
    }
  }

  self.goalradius = 16;
  self.default_animrate = 0.5;
  asm::function_d82cb83c9c260d49(0.5);
  self setgoalpos(level.var_c3d51128c31b5490.origin, 16);

  while(var_c3d733b277acf239) {
    function_d18adc4038a0be81();

    if(isDefined(level.var_c3d51128c31b5490.target)) {
      level.var_c3d51128c31b5490 = getEnt(level.var_c3d51128c31b5490.target, "targetname");
      self setgoalpos(level.var_c3d51128c31b5490.origin, 16);
      self.goalradius = 16;
      self.default_animrate = 0.5;
      asm::function_d82cb83c9c260d49(0.5);
      continue;
    }

    var_c3d733b277acf239 = 0;
    waitframe();
  }
}

function function_d18adc4038a0be81() {
  level endon(#"hash_60dec42035171c13");
  self endon(#"goal");
  self endon(#"death");

  while(true) {
    if(distancesquared(self.origin, level.var_c3d51128c31b5490.origin) < squared(64)) {
      level notify(#"hash_60dec42035171c13");
    } else {
      self setgoalpos(level.var_c3d51128c31b5490.origin, 16);
      self.default_animrate = 0.5;
      asm::function_d82cb83c9c260d49(0.5);
    }

    wait 0.2;
  }
}

function function_429cad84bc495db0() {
  foreach(player in level.players) {
    if(isalive(player) && isDefined(player.var_2215435b60b9eed1) && player.var_2215435b60b9eed1) {
      return true;
    }
  }

  return false;
}

function function_69c853ebd0ab8daf(state = "inactive") {
  RHINO = self;
  RHINO endon(#"death");

  foreach(chevron in level.var_30f1e47bbcbb1fd0.var_a1a45ddbce7918a5) {
    chevron setscriptablepartstate("chevron", state);
  }
}