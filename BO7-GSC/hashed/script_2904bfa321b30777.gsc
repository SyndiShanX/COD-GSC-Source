/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2904bfa321b30777.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using script_3edd59d0d3fc3262;
#using script_55b30772fa27258;
#using script_5ee6e4822826d120;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_72c560c01b74f3db;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\save;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;

#namespace namespace_42924d1fcc6ad94f;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_955a9eae445038a6", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_ESCAPE_1";
  activity_common::registeractivitytype("OB_LIBRA_ESCAPE_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ESCAPE_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ESCAPE_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ESCAPE_1", 3, &function_d4acef179eb9f9b2);
  level.var_7229e74abf36c408 = &function_116ed14568087311;
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_92a18d0f692a346b();
  activity_instance thread function_ed344c08f4a3e7a7();
  level utility::flag_wait("flag_escape_done");

  if(ob::nightmare()) {
    struct = utility::getStruct("mech_center", "targetname");
    level thread namespace_e9f211e55bd34cf6::function_bdfc59a4dde49eb0(struct.origin);
    var_1e4789c484eb49d7 = utility::getStructArray("boss_ff_base", "targetname");
    level thread namespace_4759598db99787a0::function_ae870145fa18889e();
  }

  namespace_b451b5202140ccde::completed(level.players);
  wait 0.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, undefined, undefined, undefined, 1);
  level utility::flag_set("flag_escape_done_fade_out");

  foreach(player in level.players) {
    player hud_util::function_be7e0db0a4ea532(1);
    player thread coop::player_fade_with_shader(1, 2, "white");
  }

  wait 2;
  level utility::flag_set("flag_escape_really_done");
  level notify(#"hash_866273063a45342c");

  if(ob::nightmare()) {
    namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("escape_swim");
    ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

    foreach(player in level.players) {
      player thread hud_util::fade_in(1.5, "white");
      player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", "libra");
    }

    struct = utility::getStruct("mech_center", "targetname");
    ob_story_mission_utils::function_e1f7ae6f70c4b0c1(struct.origin, struct.angles, undefined, "OB_LIBRA_BOSS_1");
  }

  options = spawnStruct();
  options.timeout = 99;
  options.countdown = 0;
  options.var_17e6d63e925355f9 = "white";
  options.var_f30dcea9829795ca = 1;
  options.var_85d59f1ffafd1405 = 2;
  options.var_6365704237b3e0fc = "black";
  coop::function_dd1f5272db910886("sat_libra_outro", options);
  options = spawnStruct();
  options.timeout = 17;
  options.countdown = 0;
  options.var_17e6d63e925355f9 = "black";
  options.var_f30dcea9829795ca = 1;
  options.var_6365704237b3e0fc = "black";
  options.var_ed5ae355801d491c = 10;
  coop::function_dd1f5272db910886("sat_end_rotate", options);

  foreach(player in level.players) {
    player val::reset("libra_escape", "deathShieldThreshold");
  }

  setDvar(@ "hash_2a4f08bc79265550", 0);
  namespace_299913de46d0a77::mark_complete(level.players, #"libra_complete");
  namespace_299913de46d0a77::mark_complete(level.players, #"avalon_freeroam");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(level.players, "sat_wc_mission10and11", [#"taurus_cradle_vents", #"libra_complete"]);
  coop::function_806fae511d5f0af8("sat_wc_completecampaign");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_ESCAPE_1");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
}

function function_ed344c08f4a3e7a7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_escape");
  var_ddf418d05908b2d6 = utility::getStruct("ability_struct_escape", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_mega_jump", "super_grappling_hook_sm", #"tactical");
  }

  activateworldevent("VFX_Libra_Escape_Ambient");
  level thread namespace_e9f211e55bd34cf6::function_32af1b5674a040bb("escape_alarms", "flag_escape_done");
  level utility::flag_wait("story_mission_party_check_complete");
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, undefined, undefined, undefined, 1);
  level.var_6598438008e489bc = 1;
  level.var_49dba571eb2cc910 = 1;
  level thread function_40071a0f1d66d316();
  level thread escape_kill_trigger();
  thread function_a686652a5157fa98();
  level thread function_486393efd31d11ac();
  level thread namespace_e9f211e55bd34cf6::function_6d686326777f3856("escape_robotic_module", "flag_escape_done");
  activity_name = "OB_LIBRA_ESCAPE_1";
  level thread namespace_bb2bd5f5af696f59::function_5ed94cf0e6c32e48();
  level thread namespace_bb2bd5f5af696f59::function_1055913c2de99997();
  level thread namespace_e9f211e55bd34cf6::function_d2bb8bdd5246e2ca("flag_escape_done");
  level thread namespace_bb2bd5f5af696f59::function_53fc9b9527441de2();
  level thread namespace_bb2bd5f5af696f59::function_d27b358b542085d0();
  level thread function_2e07f3df450d608();
  thread escape_swim();
  level thread namespace_e9f211e55bd34cf6::function_666afe336bbc23e3("escape_ambient_moment_trigger");
  level thread namespace_e9f211e55bd34cf6::function_7beb2eae4a2ffc52("escape_looping_ambient_structs");
  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  level.a_s_start = [];

  foreach(spawn_point in a_spawn_points) {
    if(spawn_point.script_noteworthy == activity_name) {
      level.a_s_start[level.a_s_start.size] = spawn_point;
    }
  }

  level.a_s_start = arrayrandomize(level.a_s_start);

  foreach(player in level.players) {
    player val::set("libra_escape", "deathShieldThreshold", 3);
    player skydive_setdeploymentstatus(0);
    player skydive_autodeployoff();
    player thread function_7c02ef55fc956e63();
  }

  utility::exploder("escape_looping_cradle_gas_01");
  utility::exploder("escape_cargo_sub_lights");
  utility::exploder("escape_grappling_hook_crate");
  utility::exploder("door_water_pressure");
  level thread function_9eae82faa8bb8391();
  level thread function_de40bfdf15aa782a();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "escape_objective_org", undefined, "escape_objective_org_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_escape_gauntlet_solo_door_burst", "escape_objective_org");
  function_3aca32551c806f0c();
}

function function_9eae82faa8bb8391() {
  while(true) {
    utility::trigger_off("intermittent_cradle_gas_triggers", #targetname);
    utility::stop_exploder("intermittent_cradle_gas");
    wait 3;
    utility::trigger_on("intermittent_cradle_gas_triggers", #targetname);
    utility::exploder("intermittent_cradle_gas");
    wait 3;
  }
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function function_de40bfdf15aa782a() {
  var_de40bfdf15aa782a = getEntArray("escape_cradle_lift_mover", #targetname);

  if(isDefined(var_de40bfdf15aa782a)) {
    utility::array_thread(var_de40bfdf15aa782a, &function_ea535d648c90de5d);
  }
}

function function_ea535d648c90de5d() {
  if(isDefined(self.target)) {
    if(isDefined(self.script_linkto)) {
      self.linked_ents = utility::get_linked_ents();

      if(isDefined(self.linked_ents)) {
        if(isarray(self.linked_ents)) {
          foreach(ent in self.linked_ents) {
            if(isDefined(ent)) {
              ent linkTo(self);
              ent.var_c8692c885ac9b10d = self;
            }
          }
        } else if(isDefined(ent)) {
          ent linkTo(self);
          ent.var_c8692c885ac9b10d = self;
        }
      }
    }

    start_struct = utility::getStruct(self.target);

    if(isDefined(start_struct.target)) {
      var_fe41cd39c047e1b9 = utility::getStruct(start_struct.target);
    }

    if(isDefined(start_struct.script_delay)) {
      wait start_struct.script_delay;
    }

    while(true) {
      self moveTo(var_fe41cd39c047e1b9.origin, var_fe41cd39c047e1b9.script_duration, 0, 0);
      playsoundatpos(var_fe41cd39c047e1b9.origin, "tmp_libra_boss_escape_platforms_move");
      self waittill(#"movedone");

      if(isDefined(var_fe41cd39c047e1b9.script_wait)) {
        wait var_fe41cd39c047e1b9.script_wait;
      }

      self moveTo(start_struct.origin, start_struct.script_duration, 0, 0);
      playsoundatpos(start_struct.origin, "tmp_libra_boss_escape_platforms_move");
      self waittill(#"movedone");

      if(isDefined(start_struct.script_wait)) {
        wait start_struct.script_wait;
      }
    }
  }
}

function function_3aca32551c806f0c() {
  level.var_eac8661c65340a4f = getEntArray("escape_gauntlet_catwalk", #targetname);

  if(isDefined(level.var_eac8661c65340a4f)) {
    foreach(Catwalk in level.var_eac8661c65340a4f) {
      Catwalk escape_gauntlet_catwalk();
    }

    utility::flag_set("flag_escape_gauntlet_catwalks_ready");
    level thread escape_gauntlet_catwalk_01();
    level thread escape_gauntlet_catwalk_03();
    level thread escape_gauntlet_door_burst_01();
    level thread escape_gauntlet_catwalk_06();
  }
}

function escape_gauntlet_catwalk() {
  if(isDefined(self.script_linkto)) {
    var_c8692c885ac9b10d = utility::get_linked_ent();

    if(isDefined(var_c8692c885ac9b10d)) {
      self linkTo(var_c8692c885ac9b10d);
      var_c8692c885ac9b10d.var_c8692c885ac9b10d = self;
    }
  }

  var_2625efdafde82b32 = getEntArray(self.target, #targetname);

  if(isDefined(var_2625efdafde82b32)) {
    foreach(ent in var_2625efdafde82b32) {
      ent linkTo(self);
    }
  }
}

function escape_gauntlet_catwalk_01() {
  Catwalk = getEnt("escape_gauntlet_catwalk_01", #script_noteworthy);

  if(isDefined(Catwalk)) {
    utility::flag_wait("flag_escape_gauntlet_catwalk_01");
    shakeduration = 0.75;
    var_39bbe706cd34d2ec = 0.25;
    var_39deeb06cd5b2370 = 0.15;
    var_39def506cd5b396e = 0.08;
    radiusscalemax = 200;
    radiusscalemid = 400;
    radiusscalemin = 600;
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(Catwalk.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    utility::exploder("escape_gauntlet_catwalk_01");
    Catwalk thread namespace_275c1ca75ab16d5::function_9efda6347b7516e6((-1952, 14093, 3414));
    wait 0.3;
    Catwalk rotateby((2, 0, 8), 0.1);
    Catwalk waittill(#"rotatedone");

    if(isDefined(Catwalk.var_c8692c885ac9b10d)) {
      Catwalk.var_c8692c885ac9b10d unlink();
      Catwalk.var_c8692c885ac9b10d rotateby((2, 0, 6), 0.1);
    }
  }
}

function escape_gauntlet_catwalk_03() {
  var_ef3382d4a8dc97e5 = getEnt("escape_gauntlet_catwalk_03", #script_noteworthy);
  var_ef337bd4a8dc8880 = getEnt("escape_gauntlet_catwalk_04", #script_noteworthy);
  var_ef337cd4a8dc8ab3 = getEnt("escape_gauntlet_catwalk_05", #script_noteworthy);

  if(isDefined(var_ef3382d4a8dc97e5)) {
    utility::flag_wait("flag_escape_gauntlet_catwalk_03");
    shakeduration = 0.75;
    var_39bbe706cd34d2ec = 0.25;
    var_39deeb06cd5b2370 = 0.15;
    var_39def506cd5b396e = 0.08;
    radiusscalemax = 200;
    radiusscalemid = 400;
    radiusscalemin = 600;
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(var_ef3382d4a8dc97e5.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    utility::exploder("escape_gauntlet_catwalk_03");
    var_ef3382d4a8dc97e5 thread namespace_275c1ca75ab16d5::function_9efda6347b7516e6((-1986, 13726, 3415));
    wait 0.3;
    var_ef3382d4a8dc97e5 rotateby((4, 0, 18), 0.1);
    var_ef337bd4a8dc8880 movez(-3000, 2, 0.5);
    var_ef337bd4a8dc8880 rotateTo((10, 2, 4), 2, 0.5);
    var_ef337cd4a8dc8ab3 rotateby((2, 0, -15), 0.1);
    var_ef337bd4a8dc8880 waittill(#"movedone");
    var_ef337bd4a8dc8880 delete();
  }
}

function escape_gauntlet_door_burst_01() {
  var_13237222c7fee14c = getEnt("escape_gauntlet_door_burst_01", #targetname);

  if(isDefined(var_13237222c7fee14c)) {
    utility::flag_wait("flag_escape_gauntlet_door_burst_01");

    if(ob::nightmare()) {
      level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 1, 0.25);
    }

    shakeduration = 0.75;
    var_39bbe706cd34d2ec = 0.25;
    var_39deeb06cd5b2370 = 0.15;
    var_39def506cd5b396e = 0.08;
    radiusscalemax = 200;
    radiusscalemid = 400;
    radiusscalemin = 600;
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(var_13237222c7fee14c.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    utility::exploder("escape_gauntlet_door_burst_01");
    playsoundatpos(var_13237222c7fee14c.origin, "tmp_libra_boss_escape_door_burst_water");
    var_13237222c7fee14c rotateYaw(-100, 0.2, 0.2);
    trigger = getEnt("escape_gauntlet_door_burst_trigger_01", #targetname);

    if(isDefined(trigger)) {
      trigger thread function_3b74ef7f9985a472();
    }
  }
}

function escape_gauntlet_catwalk_06() {
  var_ef337dd4a8dc8ce6 = getEnt("escape_gauntlet_catwalk_06", #script_noteworthy);
  var_ef337ed4a8dc8f19 = getEnt("escape_gauntlet_catwalk_07", #script_noteworthy);
  var_ef3387d4a8dca2e4 = getEnt("escape_gauntlet_catwalk_08", #script_noteworthy);

  if(isDefined(var_ef337dd4a8dc8ce6)) {
    utility::flag_wait("flag_escape_gauntlet_catwalk_06");
    shakeduration = 0.75;
    var_39bbe706cd34d2ec = 0.25;
    var_39deeb06cd5b2370 = 0.15;
    var_39def506cd5b396e = 0.08;
    radiusscalemax = 200;
    radiusscalemid = 400;
    radiusscalemin = 600;
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(var_ef337dd4a8dc8ce6.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(var_ef3387d4a8dca2e4.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    utility::exploder("escape_gauntlet_catwalk_06");
    utility::exploder("escape_gauntlet_catwalk_07");
    var_ef337dd4a8dc8ce6 thread namespace_275c1ca75ab16d5::function_9efda6347b7516e6((-1978, 13213, 3447));
    wait 0.1;
    var_ef3387d4a8dca2e4 rotateby((6, 0, 20), 0.1);
    var_ef337dd4a8dc8ce6 rotateby((2, 0, -26), 0.1);
    var_ef337dd4a8dc8ce6 waittill(#"rotatedone");
    utility::flag_wait("flag_escape_gauntlet_catwalk_07");
    var_ef337ed4a8dc8f19.var_6942397b429845b8 = var_ef337ed4a8dc8f19 getlinkedparent();
    var_ef337ed4a8dc8f19 unlink();
    namespace_e9f211e55bd34cf6::function_498ff697c894f5f1(var_ef337ed4a8dc8f19.origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);
    utility::exploder("escape_gauntlet_catwalk_07");
    wait 0.1;
    var_ef337ed4a8dc8f19 rotateby((4, 0, -10), 0.1);
    var_ef337ed4a8dc8f19 waittill(#"rotatedone");
  }
}

function function_3b74ef7f9985a472() {
  self endon(#"death");
  level endon(#"game_ended");
  self.var_3cdec69c27957bc5 = utility::getStruct(self.target);

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && isalive(ent) && !isDefined(ent.var_34f8bc74674592db) && !ent isskydiving()) {
      thread function_b1be32512384c2cf(ent);
      ent playsoundtoplayer("tmp_libra_boss_escape_water_hit_plr", ent);
    }

    waitframe();
  }
}

function function_b1be32512384c2cf(ent) {
  self endon(#"death");
  ent endon(#"death");

  while(isDefined(ent) && ent istouching(self)) {
    ent.var_34f8bc74674592db = 1;
    v_forward = vectorNormalize(ent.origin - self.var_3cdec69c27957bc5.origin) * 20;
    ent pushplayervector(v_forward, 1);
    ent setwatersheeting(1, 1);
    wait 0.5;
  }

  ent pushplayervector((0, 0, 0));
  ent setwatersheeting(0);
  ent.var_34f8bc74674592db = undefined;
}

function escape_kill_trigger() {
  level endon(#"hash_588f17d6287ad24d");
  escape_kill_trigger = getEnt("escape_kill_trigger", #targetname);

  if(isDefined(escape_kill_trigger)) {
    while(true) {
      escape_kill_trigger waittill(#"trigger", player);

      if(isalive(player)) {
        player thread player_teleport();
      }
    }
  }
}

function player_teleport() {
  self notify(#"hash_f0af94965f81a893");
  self endon(#"hash_f0af94965f81a893");
  self endon(#"death_or_disconnect");
  player = self;

  if(isDefined(player.ground_ref_ent)) {
    player playersetgroundreferenceent(undefined);
    player.ground_ref_ent delete();
  }

  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", undefined, undefined, player, undefined, undefined, 1);
  player.health = player.maxhealth;
  player notify(#"healed");
  weapons = player getweaponslistprimaries();

  foreach(weapon in weapons) {
    player givemaxammo(weapon);
    player setweaponammoclip(weapon, weaponclipsize(weapon));
  }

  if(isDefined(player.var_36cdf0e7922741a3)) {
    coop::teleport_player(player, player.var_36cdf0e7922741a3, 1);
  } else {
    coop::teleport_player(player, utility::array_random(level.a_s_start), 1);
  }

  player playsoundtoplayer("evt_libra_boss_escape_plr_reset", player);
}

function function_7c02ef55fc956e63() {
  level endon(#"hash_588f17d6287ad24d");
  self.disabletakecoverwarning = 1;

  while(true) {
    if(self.health < 5) {
      thread player_teleport();
    }

    waitframe();
  }
}

function function_486393efd31d11ac() {
  var_3308b3511c49728e = utility::getStructArray("escape_hull_tube_link_pos");

  if(isDefined(var_3308b3511c49728e)) {
    utility::array_thread(var_3308b3511c49728e, &function_dd7a69b000e863e5);
  }
}

function function_dd7a69b000e863e5() {
  level endon(#"flag_escape_really_done");
  level endon(#"hash_5e03b2ab1dff65c5");
  linker = utility::spawn_tag_origin();
  linker dontinterpolate();
  linker.linked_ents = getEntArray(self.target, #targetname);

  if(isDefined(linker.linked_ents)) {
    foreach(ent in linker.linked_ents) {
      ent linkTo(linker);
      ent thread namespace_275c1ca75ab16d5::function_ab96b19a993a95db(ent);

      if(ent.model == "sat_libra_capsule_hull_shipwrecked_01") {
        ent thread function_65906908ffa106f5("tag_ring_1_light_fx_", 6);
        continue;
      }

      if(ent.model == "sat_libra_capsule_hull_shipwrecked_02") {
        ent thread function_65906908ffa106f5("tag_ring_2_light_fx_", 7);
      }
    }

    if(isDefined(self.script_parameters)) {
      switch (self.script_parameters) {
        case #"hash_c9b3133a17a3b2d0":
          rotation = -360;
          break;
        case #"hash_96815ce4f2a3dbc5":
          rotation = 360;
          break;
        default:
          rotation = 360;
          break;
      }
    }

    while(true) {
      linker rotateroll(rotation, self.script_speed * 4);
      linker waittill(#"rotatedone");
    }
  }
}

function function_65906908ffa106f5(var_350521cb032a6577, var_fa57252b1c997082) {
  var_908f9ee4e595f9ee = 0;

  for(i = 1; i <= var_fa57252b1c997082; i++) {
    tag = var_350521cb032a6577 + i;

    if(self tagexists(tag)) {
      playFXOnTag(utility::getfx("escape_ring_window_light"), self, tag);
      var_908f9ee4e595f9ee++;

      if(var_908f9ee4e595f9ee == 4) {
        waitframe();
        var_908f9ee4e595f9ee = 0;
      }
    }
  }
}

function function_a686652a5157fa98() {
  thread function_83e610ced020d47d();
  thread function_83e60fced020d24a();
  thread function_83e60eced020d017();
  thread function_83e60dced020cde4();
  thread function_83e60cced020cbb1();
  thread function_83e60bced020c97e();
}

function function_83e610ced020d47d() {
  ai_spawn_director::array_spawn_function_noteworthy("escape_enemies", &function_1d434f2135fa5895);
  wait 3;
  escape_enemies_01 = ai_spawn_director::array_spawn_targetname("escape_enemies_00");
}

function function_83e60fced020d24a() {
  level utility::flag_wait("flag_spawn_encounter_libra_escape_01");
  escape_enemies_01 = ai_spawn_director::array_spawn_targetname("escape_enemies_01");
}

function function_83e60eced020d017() {
  level utility::flag_wait("flag_spawn_encounter_libra_escape_02");
  escape_enemies_02 = ai_spawn_director::array_spawn_targetname("escape_enemies_02");
}

function function_83e60dced020cde4() {
  level utility::flag_wait("flag_spawn_encounter_libra_escape_03");
  escape_enemies_03 = ai_spawn_director::array_spawn_targetname("escape_enemies_03");
}

function function_83e60cced020cbb1() {
  level utility::flag_wait("flag_spawn_encounter_libra_escape_04");
  escape_enemies_04 = ai_spawn_director::array_spawn_targetname("escape_enemies_04");
}

function function_83e60bced020c97e() {
  level utility::flag_wait("flag_spawn_encounter_libra_escape_05");
  escape_enemies_05 = ai_spawn_director::array_spawn_targetname("escape_enemies_05");
}

function function_1d434f2135fa5895() {
  self.health = int(self.health * 0.25);
  self.maxhealth = self.health;
}

function function_2e07f3df450d608() {
  level endon(#"stop_catwalk_gauntlet_groundref_monitor");

  while(true) {
    foreach(player in level.players) {
      if(player.sessionstate != "playing") {
        continue;
      }

      if(isDefined(player.var_a5f59fcd482d9c3c)) {
        continue;
      }

      player thread function_a5f59fcd482d9c3c("stop_catwalk_gauntlet_groundref_monitor", "flag_player_in_escape_catwalk_gauntlet");
      player.var_a5f59fcd482d9c3c = 1;
    }

    waitframe();
  }
}

function function_a5f59fcd482d9c3c(ender, var_9a1db17822324ef1) {
  self endon(#"death_or_disconnect");
  level endon(ender);
  var_d441a9bc3df8e0fe = 2;
  var_46bb321df9581ae7 = 1;
  new_angles = (-20, 0, 0);

  while(true) {
    utility::ent_flag_wait(var_9a1db17822324ef1);

    if(!isDefined(self.ground_ref_ent)) {
      self.ground_ref_ent = utility::function_1808878d1c511ce8(self.origin, (0, 0, 0));
      self.ground_ref_ent dontinterpolate();
      self playersetgroundreferenceent(self.ground_ref_ent);
    }

    if(self.ground_ref_ent) {
      self.ground_ref_ent rotateTo(new_angles, var_d441a9bc3df8e0fe);
    }

    utility::function_adae3a467e19ce3(var_9a1db17822324ef1);

    if(self.ground_ref_ent) {
      self.ground_ref_ent rotateTo((0, 0, 0), var_46bb321df9581ae7);
    }
  }
}

function escape_swim() {
  function_f3a6772c8b060a41(0);
  level utility::flag_wait("flag_escape_gauntlet_solo_door_burst");
  water_entrance_door_sfx = utility::getStruct("water_entrance_door_sfx");

  if(isDefined(water_entrance_door_sfx)) {
    playsoundatpos(water_entrance_door_sfx.origin, "tmp_libra_boss_escape_door_burst_water");
  }

  utility::exploder("escape_gauntlet_exit_door_burst_01");
  utility::exploder("water_door_bubbles_vfx");
  utility::stop_exploder("door_water_pressure");
  level thread namespace_e9f211e55bd34cf6::function_4f33c858a708f9d4("escape_swim_sphere", 1, 4, 5, 10);
  level thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("water_entrance_door");
  level thread function_92623a99bd109187();
  level thread function_2ba34e628213b8e5();

  foreach(player in level.players) {
    if((player.model ?? "") != "" && modelhastag(player.model, "tag_origin")) {
      playfxontagforclients(utility::getfx("vfx_sat_levels_mp_ob_libra_vistaroom_bubbles_surfacebursts_ch_3"), player, "tag_origin", player);
    }

    player earthquakeforplayer(0.4, 0.75, player.origin, 200);
    player playrumbleonpositionforclient("damage_heavy", player.origin);
  }

  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, undefined, undefined, undefined, 1);
  wait 0.4;
  fadetime = 0.3;

  foreach(player in level.players) {
    player hud_util::function_be7e0db0a4ea532(1);
    player thread hud_util::fade_out(fadetime, "black");
  }

  wait fadetime + 0.05;
  deactivateworldevent("VFX_Libra_Escape_Ambient");
  activateworldevent("VFX_Libra_Escape_Swimming_Ambient");
  setDvar(@ "hash_2a4f08bc79265550", 1);
  level notify(#"hash_866273063a45342c");
  level notify(#"hash_588f17d6287ad24d");
  level notify(#"stop_catwalk_gauntlet_groundref_monitor");
  level thread namespace_e9f211e55bd34cf6::function_7beb2eae4a2ffc52("escape_looping_ambient_structs_underwater");
  escape_swim_player_starts = utility::getStructArray("escape_swim_player_starts");

  foreach(player in level.players) {
    player thread function_142481e469704efd(escape_swim_player_starts);
  }

  wait 0.1;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, undefined, undefined, undefined, 1);
  fadetime = 0.5;

  foreach(player in level.players) {
    player thread hud_util::fade_in(fadetime, "black");
  }

  wait fadetime;
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "escape_swim", undefined, "escape_swim_breadcrumb_done", undefined, undefined, 0, 0);
  level utility::flag_set("flag_escape_under_water");
}

function function_142481e469704efd(starts) {
  val::set("player_swim_values", "death", 0);
  self.health = self.maxhealth;
  self notify(#"healed");
  thread function_d84af59b53611dcd();

  if(isDefined(self.ground_ref_ent)) {
    self playersetgroundreferenceent(undefined);
    self.ground_ref_ent delete();
  }

  level thread coop::teleport_player(self, starts[self.sessionuimemberindex], 1);
}

function function_92623a99bd109187() {
  scene_root = utility::getStruct("tag_align_escape_tornado");

  if(isDefined(scene_root)) {
    scene_root thread scene::play(undefined, undefined, "scene_sat_cin_libra_escape_hal");
    level utility::flag_wait("flag_escape_really_done");
    scene_root thread scene::stop();
  }
}

function function_d84af59b53611dcd() {
  self endon(#"death_or_disconnect");
  var_a61491b0a32e905f = 1;
  endvalue = 2;
  duration = 20000;
  wait 2;
  starttime = gettime();
  endtime = starttime + duration;

  while(gettime() < endtime) {
    currenttime = gettime();
    t = (currenttime - starttime) / duration;
    currentvalue = var_a61491b0a32e905f + t * (endvalue - var_a61491b0a32e905f);
    self setswimspeedscale(currentvalue);
    wait 0.1;
  }

  self setswimspeedscale(endvalue);
}

function function_2ba34e628213b8e5() {
  analysis_water_entrance_door = getEnt("analysis_water_entrance_door", #script_noteworthy);

  if(isDefined(analysis_water_entrance_door)) {
    analysis_water_entrance_door thread function_b12b8c2fbdfa6c5b("analysis_water_entrance_door_bubbles");
  }

  analysis_water_exit_door = getEnt("analysis_water_exit_door", #script_noteworthy);

  if(isDefined(analysis_water_exit_door)) {
    analysis_water_exit_door thread function_b12b8c2fbdfa6c5b("analysis_water_exit_door_bubbles");
  }
}

function function_b12b8c2fbdfa6c5b(explodername) {
  trigger = self;

  if(isDefined(trigger)) {
    trigger endon(#"death");

    while(true) {
      wait randomfloatrange(0.1, 1);
      trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("opening");
      utility::exploder(explodername);
      wait randomfloatrange(0.1, 1);
      trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("closing");
    }
  }
}

function function_40071a0f1d66d316() {
  level.var_274737786105a811 = getEntArray("escape_respawn_point_trigger", "targetname");

  if(isDefined(level.var_274737786105a811)) {
    utility::array_thread(level.var_274737786105a811, &function_4baa3ba049e2af39);
  }
}

function function_4baa3ba049e2af39() {
  level endon(#"hash_866273063a45342c");
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", triggerer);
    triggerer.var_36cdf0e7922741a3 = utility::getStruct(self.target);
  }
}

function function_116ed14568087311() {
  var_87a7ab332bcebe7a = [103, 101, 102, 100];

  foreach(player in level.players) {
    hasStartedAvalonFreeroam = player getplayerdata(level.var_6f9b00680ed002d8, "hasStartedAvalonFreeroam");

    if(!hasStartedAvalonFreeroam) {
      squad = teams::function_72b89edf6b47c40a(player);

      if(!isDefined(squad)) {
        continue;
      }

      missiondata = save::function_1c77864e253647fc();
      var_3626df613c277694 = missiondata.squads[squad.index];
      var_b19d8caf59cb31b6 = var_3626df613c277694.var_cb57883a946fccc8[player.guid];

      if(var_b19d8caf59cb31b6 >= 0 && var_b19d8caf59cb31b6 < var_87a7ab332bcebe7a.size) {
        dmzActiveOperatorSlot = var_87a7ab332bcebe7a[var_b19d8caf59cb31b6];
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzActiveOperatorSlot", dmzActiveOperatorSlot);
      }
    }
  }

  waitframe();

  foreach(player in level.players) {
    player function_432458e83a394206(3);
  }
}