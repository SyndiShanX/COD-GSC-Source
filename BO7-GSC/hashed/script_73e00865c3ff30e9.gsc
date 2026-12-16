/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73e00865c3ff30e9.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_floating_rocks.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_236edd51aea4c314;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_sa.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_69ee36c55377599;

function private autoexec __init__system__() {
  system::register(#"hash_709d77ab2b2005c5", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  level.var_7da7a066d4c8cd9f = spawnStruct();
  level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216 = [];
  level.var_7da7a066d4c8cd9f.var_770c7f37c9e3f8b8 = getdvarint(@ "hash_6d0beee32f12ec66", 8);
  level.var_7da7a066d4c8cd9f.var_b86e2286c92d1298 = getdvarint(@ "hash_6aa0b6c480b579ae", 12);
  level.var_7da7a066d4c8cd9f.var_3e6e28049fd7e7c5 = getdvarint(@ "hash_112028fbfcea3173", 8);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"collect_parts", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"access_crypt", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"place_chain", &function_d83b7c9dbb71bb4c, &function_7820966986bcfeef);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"reveal_crypt", &function_d83b7f9dbb71c1e5, &function_7820976986bd0122);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"crypt_puzzle", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"place_lantern", &function_e963d59dc8feaa07, &function_66f87d6979309cf4);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"solve_lantern", &function_e963d69dc8feac3a, &function_66f880697930a38d);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"follow_astrid", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"through_market", &function_31f8869dfe36254a, &function_cc5da069c3749c2d);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_8608a512dec03657", &function_31f8859dfe362317, &function_cc5d9d69c3749594);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"through_town", &function_31f8849dfe3620e4, &function_cc5d9e69c37497c7);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_b5da1436fd9abf9f", &function_31f8839dfe361eb1, &function_cc5d9b69c374912e);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"first_platform", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_a04e081e6c73f928", &function_3fd49f9e08230205, &function_c0b54769bbf47a32);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_bf47589ba1ce4c67", &function_3fd49c9e0822fb6c, &function_c0b54669bbf477ff);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"second_platform", &function_7d6d623ab952c2a4, &function_60062648e78b7f6f);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_6788103f99950122", &function_1529189de92bdd20, &function_af8e3269ae6a5403);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"hash_29cb9aa108531abb", &function_15291b9de92be3b9, &function_af8e3369ae6a5636);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"enter_lighthouse", &function_7d6d633ab952c4d7, &function_60062548e78b7d3c);
  zm_quest::register_quest_step(#"hash_709d77ab2b2005c5", #"craft_ww", &function_7d6d583ab952aca6, &function_60062c48e78b8ca1);
}

function private post_main() {
  magicbox::function_2e49cd8681e36211(1);

  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_34b1bfdc9b9b643f();
  level thread function_82ddcd178f598134();
  level thread function_1734d59763d5edca();
  level thread function_9d0a4e3f78f7f571();
  level thread function_c947b5662067ef3();
  level thread function_6fdda0ba8f43fdb();
  level thread function_5a6d1d3725fc1ff1();
  zm_save::function_1f44a48caae2acbf();
  function_6965e07e21a497ba();

  debug_init();

  level thread zm_quest::start_quest(#"hash_709d77ab2b2005c5");
}

function private function_6fdda0ba8f43fdb() {
  utility::flag_wait("scriptables_ready");
  var_50b178839e234675 = {};
  var_50b178839e234675.clip = getEnt("wwq_path_1_clip", #targetname);
  var_50b178839e234675.var_d3823b80b1397854 = getEnt("wwq_path_1_tube", #targetname);
  var_50b175839e233fdc = {};
  var_50b175839e233fdc.var_d3823b80b1397854 = getEnt("wwq_path_2_tube", #targetname);
  var_50b175839e233fdc.blocker = getEnt("wwq_lh_blocker", #targetname);
  var_50b175839e233fdc.blocker.RUBBLE = getEnt("wwq_rubble", #targetname);
  var_c5ca08c7cd3b0867 = getEntArray("lighthouse_skyclip", #targetname);
  var_50b175839e233fdc.blocker.RUBBLE hide();
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1db371718a99f78b", var_50b178839e234675);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1db372718a99f93e", var_50b175839e233fdc);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_84e704211a1a2beb", var_c5ca08c7cd3b0867);
  level callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);
}

function private function_700076fbcf0ce6de(params) {
  zone = zone_manager::get_current_zone();

  if(zone.zone_name == "zone_lighthouse_int_puzzle" || zone.zone_name == "zone_lighthouse_int_puzzle_3") {
    utility::ent_flag_set("dissolve_purple");
    utility::ent_flag_set("dark_aether_bubble");
    self.var_a13bed1ac47e1b2c = 1;
  }
}

function private function_cbc2b5be482c0375(params) {
  var_9cd609ac58b28792 = params.var_8ae71adf8dda3776;
  new_zone = params.zone_struct;

  if(bgb::is_active("anywhere_but_here") || bgb::is_active("nowhere_but_there")) {
    return;
  }

  if(var_9cd609ac58b28792.zone_name == "zone_lighthouse_int_puzzle") {
    if(!(new_zone.zone_name == "zone_lighthouse_int_puzzle_2" || new_zone.zone_name == "zone_downtown_dock" || new_zone.zone_name == "zone_lighthouse")) {
      namespace_ec1c163bfa0ead27::function_b8628007359aae67();
      return;
    }

    return;
  }

  if(var_9cd609ac58b28792.zone_name == "zone_lighthouse_int_puzzle_3") {
    if(!(new_zone.zone_name == "zone_lighthouse_int_puzzle_2" || new_zone.zone_name == "zone_lighthouse_int_puzzle_4")) {
      namespace_ec1c163bfa0ead27::function_b8628007359aae67();
      return;
    }
  }
}

function private function_46c6f25766d87633() {
  self notify(#"hash_92230617a1bd378");
  self endon(#"hash_92230617a1bd378");
  level endon(#"game_ended");
  level endon(#"ww_step_08");

  for(;;) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(player.var_7274aa95f3d0a24e) {
        continue;
      }

      if(player function_265bf714eef2b2a5(self.var_d3823b80b1397854, (0, 0, -8), player getboundshalfsize())) {
        if(utility::flag("ww_step_08")) {
          spawn_point = player zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, undefined, undefined, 1);
        } else if(utility::flag("ww_reset")) {
          var_8da3990005974b01 = ["zone_downtown", "zone_downtown_dock", "zone_downtown_meadhall", "zone_downtown_middle_street"];
          spawn_point = player zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, var_8da3990005974b01, undefined, 1);
        }

        player thread namespace_ec1c163bfa0ead27::function_b8628007359aae67(spawn_point);
      }
    }

    wait 0.1;
  }
}

function private function_5a6d1d3725fc1ff1() {
  utility::flag_wait("scriptables_ready");
  utility::add_fx("lighthouse_light_fx", "vfx_sat_levels_zm_locust_lighthouse_light");
  lighthouse_light = getEnt("lighthouse_light", #targetname);
  lighthouse_light forcenetfieldhighlod(1);
  var_fa64d5e8c08839e5 = getEnt("lighthouse_lgt_2", #targetname);
  var_fa64d5e8c08839e5 linkTo(lighthouse_light);
  lighthouse_light.starting_angles = lighthouse_light.angles;
  lighthouse_light thread function_64ef5a7ebb109000();
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_38fed593597fe23", lighthouse_light);
  blocker = getEnt("wwq_lh_door_clip", #targetname);
  blocker.door = getEnt("wwq_door_2", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_33e2a7ad596be4d9", blocker);
}

function private function_64ef5a7ebb109000() {
  self endon(#"hash_e5cdf1aeb7b5c36f");
  activateworldevent("we_lighthouse_light");
  self setscriptablepartstate("base", "on");
  playFXOnTag(utility::getfx("lighthouse_light_fx"), self, "tag_beam");

  while(true) {
    self rotateYaw(360, 15);
    self waittill(#"rotatedone");
  }
}

function function_d9bd466e1cf4c4a4() {
  self notify(#"hash_e5cdf1aeb7b5c36f");
  deactivateworldevent("we_lighthouse_light");
  self rotateTo(self.starting_angles, 1);
  self setscriptablepartstate("base", "off");
  killfxontag(utility::getfx("lighthouse_light_fx"), self, "tag_beam");
}

function private function_88375527c4f924f(flag, first = 0, skipped = 0, var_d44cedc740933da = 0, var_fe0e62bba060478e, var_3cb17b7c4441d109 = 0) {
  self notify(#"hash_5387d4962bec44ba");
  self endon(#"hash_5387d4962bec44ba");
  level endon(flag);
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] ENTER | flag: " + flag + " | first: " + first + " | skipped: " + skipped + " | skip_initial: " + var_d44cedc740933da + " | spawns_platforms: " + var_3cb17b7c4441d109);
  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] astrid defined: " + isDefined(Astrid) + " | astrid.path defined: " + isDefined(Astrid.path) + " | astrid.origin: " + Astrid.origin);
  var_88f506307854c76e = 0;

  if(skipped) {
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - fast forwarding astrid position");
    var_bb760a9ce53f7c96 = Astrid.path;

    for(;;) {
      if(!isDefined(var_bb760a9ce53f7c96.target)) {
        namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - no more targets, breaking");
        break;
      }

      if(var_88f506307854c76e && var_bb760a9ce53f7c96.script_noteworthy == "end") {
        namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - found 'end' node, breaking");
        Astrid.path = var_bb760a9ce53f7c96;
        break;
      }

      var_bb760a9ce53f7c96 = utility::getStruct(var_bb760a9ce53f7c96.target);

      if(!isDefined(var_bb760a9ce53f7c96)) {
        namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - getstruct returned undefined, breaking");
        break;
      }

      Astrid scriptmodelclearanim();
      Astrid dontinterpolate();
      Astrid.origin = var_bb760a9ce53f7c96.origin;
      Astrid.angles = var_bb760a9ce53f7c96.angles;
      var_88f506307854c76e = 1;
    }

    if(Astrid.HOLDOUT && namespace_e495dd30b8e3f508::function_af18f666095ad854(Astrid.HOLDOUT.name)) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - ending active holdout: " + Astrid.HOLDOUT.name);
      namespace_e495dd30b8e3f508::function_19389ef61ee729d0(Astrid.HOLDOUT.name);
      level thread namespace_e495dd30b8e3f508::function_e87fbeb96f6b390f(#"hash_709d77ab2b2005c5", Astrid.HOLDOUT.var_fe0e62bba060478e);
      Astrid.HOLDOUT = undefined;
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] SKIP PATH - setting flag: " + flag);
    utility::flag_set(flag);
  }

  var_745e00e80693f707 = Astrid.path;

  if(isDefined(var_745e00e80693f707.target)) {
    var_bb760a9ce53f7c96 = utility::getStruct(var_745e00e80693f707.target);
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] this_loc defined: " + isDefined(var_745e00e80693f707) + " | this_loc.target defined: " + isDefined(var_745e00e80693f707.target) + " | next_loc defined: " + isDefined(var_bb760a9ce53f7c96));

  if(first) {
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] FIRST - playing intro scene");
    var_2bb3c93124521d70 = ["intro_spawn", "intro_dialogue", "teleport_out"];
    level thread function_739003bbba5c3ec7(12);
    var_745e00e80693f707 scene::play(Astrid, var_2bb3c93124521d70);
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] FIRST - intro scene completed");
    closest_player = namespace_e495dd30b8e3f508::function_5446559f4762b2c3(Astrid.origin, 256);
    level thread function_f60e2ecf41697e81(closest_player);
    Astrid scriptmodelclearanim();
    waitframe();

    if(isDefined(var_bb760a9ce53f7c96)) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] FIRST - starting wisp move");
      Astrid function_381bb66e5c649be7(var_745e00e80693f707, var_bb760a9ce53f7c96);
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] FIRST - wisp move completed");
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set("ww_dm_follow");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] entering main loop | can_skip: " + var_88f506307854c76e + " | skip_initial: " + var_d44cedc740933da);
  iteration = 0;

  for(;;) {
    iteration++;
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] LOOP iteration " + iteration + " | this_loc.target defined: " + isDefined(var_745e00e80693f707.target) + " | can_skip: " + var_88f506307854c76e + " | skip_initial: " + var_d44cedc740933da);

    if(!isDefined(var_745e00e80693f707.target)) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] LOOP BREAK - this_loc.target is undefined");
      break;
    }

    if(var_88f506307854c76e && var_745e00e80693f707.script_noteworthy == "end") {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] LOOP BREAK - found 'end' node with can_skip");
      Astrid.path = var_745e00e80693f707;
      break;
    }

    if(var_d44cedc740933da) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] LOOP CONTINUE - skip_initial, skipping first node");
      var_d44cedc740933da = 0;
      continue;
    }

    var_bb760a9ce53f7c96 = utility::getStruct(var_745e00e80693f707.target);

    if(!isDefined(var_bb760a9ce53f7c96)) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] LOOP BREAK - next_loc getstruct returned undefined");
      break;
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] moving astrid to next_loc | origin: " + var_bb760a9ce53f7c96.origin + " | script_string: " + var_bb760a9ce53f7c96.script_string + " | script_noteworthy: " + var_bb760a9ce53f7c96.script_noteworthy + " | script_label: " + var_bb760a9ce53f7c96.script_label + " | radius: " + var_bb760a9ce53f7c96.radius);
    Astrid dontinterpolate();
    Astrid.origin = var_bb760a9ce53f7c96.origin;
    Astrid.angles = var_bb760a9ce53f7c96.angles;
    waitframe();
    var_2bb3c93124521d70 = ["teleport_in", "wait_idle"];
    var_bb760a9ce53f7c96 thread scene::play(Astrid, var_2bb3c93124521d70);

    if(Astrid) {
      wait 0.25;
      Astrid show();
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] astrid shown, waiting for player proximity | radius: " + (var_bb760a9ce53f7c96.script_radius ?? 600) + " | astrid.origin: " + Astrid.origin + " | next_loc.origin: " + var_bb760a9ce53f7c96.origin);
    player = namespace_e495dd30b8e3f508::function_abbae1f498a00649(flag, var_bb760a9ce53f7c96.origin + (0, 0, 40), var_bb760a9ce53f7c96.script_radius ?? 600);
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] player proximity triggered | player defined: " + isDefined(player));
    Astrid.var_38314501c5f78fb4 = player;
    exit_anim = "teleport_out";

    if(var_bb760a9ce53f7c96.script_label == "right") {
      exit_anim = "teleport_right";
    } else if(var_bb760a9ce53f7c96.script_label == "left") {
      exit_anim = "teleport_left";
    }

    if(isDefined(var_bb760a9ce53f7c96.script_string)) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] HOLDOUT NODE - starting holdout: " + var_bb760a9ce53f7c96.script_string + " | spawn_zone: " + var_bb760a9ce53f7c96.script_parameters + " | holdout_radius: " + var_bb760a9ce53f7c96.radius);
      level thread function_739003bbba5c3ec7(17);
      var_2bb3c93124521d70 = ["weakened_intro", "weakened_dialogue", "weakened_idle"];
      var_bb760a9ce53f7c96 thread scene::play(Astrid, var_2bb3c93124521d70);
      namespace_e495dd30b8e3f508::function_d500031798dc2c12(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e);
      var_5cfd36d664316522 = level.players.size == 1 ? level.var_7da7a066d4c8cd9f.var_770c7f37c9e3f8b8 : level.var_7da7a066d4c8cd9f.var_b86e2286c92d1298;
      params = {
        #var_fe0e62bba060478e: var_fe0e62bba060478e, #radius: var_bb760a9ce53f7c96.radius, #var_9d7b3b4bffe7b1e1: 0, #var_73084c1e6806715b: 0, #var_201aaa0c57618626: 0, #var_700076fbcf0ce6de: &function_97e29f763b6c5d12, #var_aad97459ddb147b7: var_5cfd36d664316522, #var_98f23c369371e8ec: 1, #var_d346909023f61570: 1, #var_b364a320004f626c: function_679d83d9264e985f(), #var_17701b6cda5a0d3a: "zombie_base_luna", #var_1e899b25f3766233: 1, #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53(var_bb760a9ce53f7c96.script_parameters)], #name: var_bb760a9ce53f7c96.script_string
      };
      Astrid.HOLDOUT = params;

      if(zm_quest::function_b0a5181ebe7bb905()) {
        Astrid game_utility::questcircle_create("testCircle_Orange", Astrid.origin, params.radius);
        Astrid game_utility::questcircle_showtoall();
      }

      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] HOLDOUT - calling holdout_event (BLOCKING) | name: " + params.name + " | max_active: " + var_5cfd36d664316522);
      namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] HOLDOUT - holdout_event returned | absorb_count: " + params.var_73084c1e6806715b + " | pending_count: " + params.var_9d7b3b4bffe7b1e1);
      namespace_e495dd30b8e3f508::function_e87fbeb96f6b390f(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e);

      if(zm_quest::function_b0a5181ebe7bb905()) {
        Astrid game_utility::questcircle_delete();
      }

      Astrid dialogue::stop_dialogue(1, 1);
      level thread function_739003bbba5c3ec7(6);

      if(var_3cb17b7c4441d109 && zm_quest::function_b0a5181ebe7bb905()) {
        utility::flag_set("ww_dm_spawn_platforms");
        level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
      }

      var_2bb3c93124521d70 = var_3cb17b7c4441d109 ? ["powered_up", "summon_platforms", exit_anim] : ["powered_up", exit_anim];
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] HOLDOUT - playing post-holdout shots | spawns_platforms: " + var_3cb17b7c4441d109 + " | exit_anim: " + exit_anim);
    } else {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] NORMAL NODE - no holdout");
      var_400457ef54b7f0f = getdvarint(@ "hash_aa859622b58a4108", 50);

      if(var_400457ef54b7f0f > randomint(100) && !utility::flag("ww_step_05")) {
        level thread function_739003bbba5c3ec7(4);
        Astrid dialogue::say_self("dx_zm_lown_low2_alvn_lw2astbrdcrm");
      }

      var_2bb3c93124521d70 = var_3cb17b7c4441d109 ? ["summon_platforms", exit_anim] : [exit_anim];
    }

    if(var_bb760a9ce53f7c96.target) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] playing exit scene (BLOCKING) | has next target: true");
      var_bb760a9ce53f7c96 scene::play(Astrid, var_2bb3c93124521d70);
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] exit scene completed");
    } else {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] FINAL NODE - playing exit scene (threaded) and breaking");
      var_bb760a9ce53f7c96 scene::add_scene_func(var_bb760a9ce53f7c96, &function_2fd466df37571031, "callback_done");
      var_bb760a9ce53f7c96 thread scene::play(Astrid, var_2bb3c93124521d70);
      break;
    }

    Astrid scriptmodelclearanim();
    var_88f506307854c76e = 1;
    waitframe();
    var_745e00e80693f707 = var_bb760a9ce53f7c96;

    if(isDefined(var_745e00e80693f707.target)) {
      var_bb760a9ce53f7c96 = utility::getStruct(var_745e00e80693f707.target);
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] starting wisp move to next node | this_loc.origin: " + var_745e00e80693f707.origin + " | next_loc defined: " + isDefined(var_bb760a9ce53f7c96));
    Astrid function_381bb66e5c649be7(var_745e00e80693f707, var_bb760a9ce53f7c96);
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] wisp move completed | astrid.origin: " + Astrid.origin);
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", var_fe0e62bba060478e, "[astrid_follow_path] EXIT - setting flag: " + flag);
  utility::flag_set(flag);
}

function private function_2fd466df37571031() {
  [Astrid] = scene::get_entities();
  Astrid hide();
  scene::remove_scene_func(self, &function_2fd466df37571031, "callback_done");
}

function private function_381bb66e5c649be7(var_745e00e80693f707, var_bb760a9ce53f7c96) {
  self notify(#"hash_8d550f754e0d5915");
  self endon(#"hash_8d550f754e0d5915");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_61f7df5fddf96cd1();
  }

  if(self.wisp) {
    self.wisp setscriptablepartstate(#"default", #"off");
    self.wisp delete();
  }

  self.wisp = utility::spawn_model(%"sat_zm_actor_dewey_02", var_745e00e80693f707.origin + (0, 0, 48), self.angles);
  self.wisp setscriptablepartstate(#"default", #"hash_e1a0951856896cfb");
  move_direction = vectorNormalize(var_bb760a9ce53f7c96.origin - self.origin);
  var_3f76cbde1c9556de = distance(self.origin, var_bb760a9ce53f7c96.origin);
  var_3905b7e97a5918b8 = var_3f76cbde1c9556de * 0.5;
  var_1bd34eb538aefa50 = self.wisp.origin + move_direction * var_3905b7e97a5918b8;
  self.wisp moveTo(var_1bd34eb538aefa50, 2);

  for(i = 0; i < 3; i++) {
    level thread namespace_e495dd30b8e3f508::function_e202f5a7f8d0e89f(var_745e00e80693f707.origin + (0, 0, 48), var_1bd34eb538aefa50 + utility::randomvectorrange(-16, 16));
  }

  self.wisp waittill(#"movedone");

  if(self.wisp) {
    self.wisp setscriptablepartstate(#"default", #"off");
    self.wisp delete();
  }

  wait 0.25;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_a62dc5b7c911530();
  }
}

function private function_97e29f763b6c5d12(params, additional_params) {
  if(!params.eattacker || params.eattacker.classname == "worldspawn") {
    return;
  }

  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", additional_params.var_fe0e62bba060478e, "astrid: " + isDefined(Astrid));

  if(distance2dsquared(self getcentroid(), Astrid.origin) > squared(additional_params.radius)) {
    return;
  }

  level thread function_d35b9af266495e5a(self, Astrid, additional_params);
}

function private function_d35b9af266495e5a(zombie, Astrid, params) {
  level endon(#"ww_step_04");

  if(params.var_9d7b3b4bffe7b1e1 + params.var_73084c1e6806715b >= level.var_7da7a066d4c8cd9f.var_3e6e28049fd7e7c5) {
    return;
  }

  params.var_9d7b3b4bffe7b1e1++;
  namespace_e495dd30b8e3f508::function_e202f5a7f8d0e89f(zombie getcentroid(), Astrid gettagorigin("j_spineupper"), #"soul_capture");
  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  Astrid setscriptablepartstate(#"effects", #"soul_capture");
  params.var_9d7b3b4bffe7b1e1--;
  params.var_73084c1e6806715b++;

  if(params.var_73084c1e6806715b >= level.var_7da7a066d4c8cd9f.var_3e6e28049fd7e7c5 && namespace_e495dd30b8e3f508::function_af18f666095ad854(params.name)) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0(params.name);
    return;
  }

  level namespace_e495dd30b8e3f508::function_68d02dd51f9cb2d4(#"hash_709d77ab2b2005c5", params.var_fe0e62bba060478e, undefined, undefined, params.var_73084c1e6806715b);
}

function private function_679d83d9264e985f() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    round_difficulty = zm_utility::get_round_number();
  } else {
    round_difficulty = clampint(zm_utility::get_round_number(), 10, 20);
  }

  return round_difficulty;
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"collect_parts", skipped, var_e4988207ae5366a6);
  ww_lighthouse_middle = getnoentvolumearray("ww_lighthouse_middle", #targetname)[0];
  ww_lighthouse_middle thread function_dfd3d34858418f3a(1);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_175544b61d605ccd();
  utility::flag_wait("ww_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"collect_parts", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_01");

    if(skipped && !var_e4988207ae5366a6) {
      if(!zm_quest::function_99235977fdf12feb(#"hash_b92f39da6a91c324")) {
        pap_quest = zm_quest::get_quest(#"hash_b92f39da6a91c324");

        foreach(step in pap_quest.steps) {
          zm_quest::function_e65609834444650c(step, var_e4988207ae5366a6, skipped);
        }
      }

      if(!zm_quest::function_99235977fdf12feb(#"hash_eb1a9e1e9b73ed64")) {
        var_66db3d63c621912e = zm_quest::get_quest(#"hash_eb1a9e1e9b73ed64");

        foreach(step in var_66db3d63c621912e.steps) {
          zm_quest::function_e65609834444650c(step, var_e4988207ae5366a6, skipped);
        }
      }

      if(!zm_quest::function_99235977fdf12feb(#"hash_4f8df8efe261fec1")) {
        var_4b1bb5a4f757a593 = zm_quest::get_quest(#"hash_4f8df8efe261fec1");

        foreach(step in var_4b1bb5a4f757a593.steps) {
          zm_quest::function_e65609834444650c(step, var_e4988207ae5366a6, skipped);
        }
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_175544b61d605ccd() {
  level endon(#"ww_step_01");
  utility::flag_wait_all("ww_billiam_core", "ww_burgess_core");
  utility::flag_set("ww_step_01");
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"access_crypt", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"access_crypt", skipped, var_e4988207ae5366a6);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f73be8e16cb86d09")) {
    var_a20c0590ebd5533c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
    var_a20c0590ebd5533c delete();
  }

  utility::flag_set("ww_step_02");
  profilestop();
}

function private function_34b1bfdc9b9b643f() {
  utility::flag_wait("scriptables_ready");
  var_ab74e6ce12116466 = getEntArray("village_crypt_door", #targetname)[0];
  var_ab74e6ce12116466.doors = getEntArray("wwq_door_1", #targetname);
  var_ab74e6ce12116466.var_aa7815b0d70e8c6d = getEnt("crypt_locking_mechanism", #targetname);
  var_ab74e6ce12116466.var_aa7815b0d70e8c6d scriptmodelplayanim("sat_zm_locust_billiam_closing_anim", "crypt_unlocking", undefined, 8);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_d3a172311502ebff");
  }

  var_edb6d83a514892f8 = utility::getStruct("cr_do_ch");
  var_4a60f999f9d50805 = interaction::register_interact(var_edb6d83a514892f8.origin, 64, &function_eab6307d51704314, hint);
  var_ab74e6ce12116466.chain = var_4a60f999f9d50805;
  var_ab74e6ce12116466.chain setusableenabled(1);
  var_97e3e5dfef8ae5bb = utility::getStruct("cr_do_fx");
  var_ab74e6ce12116466.var_11a9b722c6601cd1 = spawnscriptable(%"sat_zm_locust_billiam_door_fx", var_97e3e5dfef8ae5bb.origin, var_97e3e5dfef8ae5bb.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f73be8e16cb86d09", var_ab74e6ce12116466);

  if(zm_save::function_1dda3554974a999e()) {
    utility::flag_wait("zm_save_level_restore_keys_complete");
    var_8aad97ca9cf9c977 = zm_quest::function_73720cdf21c3cfd7(#"hash_709d77ab2b2005c5", #"hash_b4541a2d22a942a8");
    var_b4106796eeebdc6a = zm_quest::function_81d3aa805b848ed8(#"hash_709d77ab2b2005c5", #"reveal_crypt");

    if(var_8aad97ca9cf9c977 && !var_b4106796eeebdc6a) {
      utility::flag_set("ww_step_02_a");
      level function_4d7c22337a40fb0b(undefined, 1);
    }
  }
}

function private function_d83b7c9dbb71bb4c(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"place_chain", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ww_step_02_a");
}

function private function_7820966986bcfeef(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"place_chain", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f73be8e16cb86d09")) {
      var_64a3cbc824c722cb = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
      var_64a3cbc824c722cb.chain function_eab6307d51704314();
    } else if(!utility::flag("ww_step_02_a")) {
      utility::flag_set("ww_step_02_a");

      if(zm_quest::function_b0a5181ebe7bb905()) {
        level thread zm_quest::function_ad7936cf139a7fd7(8, 1, 0);
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_eab6307d51704314(player) {
  var_ab74e6ce12116466 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");

  if(!isDefined(player)) {
    utility::flag_set("ww_step_02_a");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::function_ad7936cf139a7fd7(8, 1, 0);
    }

    var_ab74e6ce12116466.var_aa7815b0d70e8c6d setscriptablepartstate("model", "chain_visible");
    interaction::function_9dc19595e406d839(&function_ddb359e9dfd0ef5b);
    self setusableenabled(1);
    return;
  }

  if(!zm_quest::function_99235977fdf12feb(#"hash_eb1a9e1e9b73ed64")) {
    return;
  }

  playsoundatpos(self.origin, "evt_ww_chain_placed");
  earthquake(0.33, 1, self.origin, 64);
  playrumbleonposition("grenade_rumble", self.origin);
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setusableenabled(0);
  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  var_ab74e6ce12116466.var_aa7815b0d70e8c6d setscriptablepartstate("model", "chain_visible");
  utility::flag_set_delayed("ww_step_02_a", 1);
  interaction::function_9dc19595e406d839(&function_ddb359e9dfd0ef5b);
  self setusableenabled(1);
}

function private function_d83b7f9dbb71c1e5(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"reveal_crypt", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ww_step_02_b");
}

function private function_7820976986bd0122(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"reveal_crypt", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_4d7c22337a40fb0b(undefined, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_ddb359e9dfd0ef5b(player) {
  self setusableenabled(0);
  thread function_ccf5f00230e7e1db(player);
}

function private function_ccf5f00230e7e1db(player) {
  self notify(#"hash_19fec044ed02be7");
  self endon(#"hash_19fec044ed02be7");

  if(!isDefined(self.var_eccd1859f73eca6a)) {
    self.var_eccd1859f73eca6a = 10;
  }

  self.repairing = 1;
  self notify(#"hash_6081257174863e59");
  wait 0.1;
  thread function_3d1473103dfb46dd();
  params = {
    #var_c606ae2ef145f67e: &"SHARED_HINTSTRINGS/OPENING", #use_object: self, #hold_time: self.var_eccd1859f73eca6a, #var_d7c6a535c5ff30e1: #"hash_7b421ca5b8f7d1c"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);
  self.repairing = 0;

  if(result) {
    thread function_4d7c22337a40fb0b(player);
    return;
  }

  wait 0.1;
  thread function_3ac792cef455887e();
  utility::delaycall(0.1, &setusableenabled, 1);
}

function private function_3d1473103dfb46dd() {
  var_ab74e6ce12116466 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
  start_time = gettime();
  var_bc9f8747d0409fa4 = 10 - self.var_eccd1859f73eca6a;
  var_ab74e6ce12116466.var_aa7815b0d70e8c6d setscriptablepartstate("fx", "opening");
  var_ab74e6ce12116466.var_aa7815b0d70e8c6d scriptmodelplayanim("sat_zm_locust_billiam_opening_anim", "crypt_unlocking", var_bc9f8747d0409fa4);

  while(self.repairing) {
    waitframe();
  }

  var_ab74e6ce12116466.var_aa7815b0d70e8c6d setscriptablepartstate("fx", "stop_opening");
  end_time = gettime();
  use_time = (end_time - start_time) / 1000;
  self.var_eccd1859f73eca6a = max(self.var_eccd1859f73eca6a - use_time + 0.1, 0);
}

function private function_3ac792cef455887e() {
  var_ab74e6ce12116466 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
  var_ad1ea99fc9bf2e2d = gettime();
  self.closing = 1;
  thread function_8339d3664248aa42(var_ab74e6ce12116466.var_aa7815b0d70e8c6d);

  while(!self.repairing && self.closing) {
    waitframe();
  }

  if(self.repairing) {
    var_35720e0cce347ecb = (gettime() - var_ad1ea99fc9bf2e2d) / 1000 * 6;
    self.var_eccd1859f73eca6a = min(self.var_eccd1859f73eca6a + var_35720e0cce347ecb + 0.6, 10);
    self.closing = 0;
  }
}

function private function_8339d3664248aa42(var_aa7815b0d70e8c6d) {
  self endon(#"hash_6081257174863e59");
  var_c15746849d2d2869 = self.var_eccd1859f73eca6a / 6;
  close_time = 1.66667 - var_c15746849d2d2869 - 0.25;
  var_aa7815b0d70e8c6d setscriptablepartstate("fx", "closing");
  var_aa7815b0d70e8c6d scriptmodelplayanim("sat_zm_locust_billiam_closing_anim", "crypt_unlocking", var_c15746849d2d2869 * 2, 2);

  if(close_time > 0) {
    wait close_time;
  } else {
    waittillframeend();
  }

  self.closing = 0;
  self.var_eccd1859f73eca6a = 10;
  var_aa7815b0d70e8c6d setscriptablepartstate("fx", "slam_shut");
  earthquake(0.35, 0.25, var_aa7815b0d70e8c6d.origin, 450);
}

function private function_4d7c22337a40fb0b(player, skipped = 0) {
  zm_quest::function_4eefe6de31f5ddab(#"hash_709d77ab2b2005c5", #"hash_b4541a2d22a942a8", 1);

  if(utility::flag("ww_step_02_b")) {
    return;
  }

  utility::flag_set("zone_village_crypt_opened");
  var_ab74e6ce12116466 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
  blocker = var_ab74e6ce12116466;
  doors = blocker.doors;
  var_aa7815b0d70e8c6d = blocker.var_aa7815b0d70e8c6d;
  time = !skipped ? 1.5 : level.framedurationseconds;
  var_aa7815b0d70e8c6d setscriptablepartstate("model", "chain_hidden");
  var_aa7815b0d70e8c6d setscriptablepartstate("fx", "doors_opening");
  var_aa7815b0d70e8c6d notsolid();

  if(player) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_e0a3833cbf58736c", #"hash_5212ed7ec42f115a");
  }

  foreach(door in doors) {
    door rotateYaw(door.script_noteworthy == "left" ? 120 : -120, time);
  }

  if(!skipped) {
    blocker.var_11a9b722c6601cd1 setscriptablepartstate("fx", "opening");
    earthquake(0.33, 1, blocker.origin, 64);
    playrumbleonposition("grenade_rumble", blocker.origin);
    wait time / 2;
  } else {
    var_aa7815b0d70e8c6d scriptmodelplayanim("sat_zm_locust_billiam_opening_anim", "crypt_unlocking", undefined, 8);
  }

  blocker connectpaths();
  blocker.chain delete();
  blocker delete();
  utility::flag_set("ww_step_02_b");
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"crypt_puzzle", skipped, var_e4988207ae5366a6);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f73be8e16cb86d09")) {
    var_64a3cbc824c722cb = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
    var_64a3cbc824c722cb.chain delete();
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"crypt_puzzle", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_03");
  }

  profilestop();
}

function private function_82ddcd178f598134() {
  utility::flag_wait("scriptables_ready");
  var_6628460af75e6020 = utility::getStruct("cr_la_lo");
  var_bf9b63afc23ac168 = spawnscriptable(%"sat_zm_interact_locust", var_6628460af75e6020.origin + (0, 0, 4), var_6628460af75e6020.angles);
  var_7d4f405befa5083d = utility::spawn_model(%"sat_wm_ww_locust_rec_prop", var_6628460af75e6020.origin, var_6628460af75e6020.angles, undefined, 0.67);
  var_7d4f405befa5083d.failed = 0;
  var_7d4f405befa5083d hide();
  interaction::function_2558ae94964fd952(var_bf9b63afc23ac168, &function_1034031afb760d40);
  var_232d398a832749e2 = function_53f4cb8199723ecd(var_6628460af75e6020.origin, 300, 30);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_90013a88c1591def", var_7d4f405befa5083d);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_190817d488858e56", var_bf9b63afc23ac168);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c98526cdf85af191", var_232d398a832749e2);
}

function private function_4b476356c6be9b6b(yaw) {
  if(yaw >= 20 && yaw <= 65) {
    return 1;
  }

  if(yaw >= 110 && yaw <= 155) {
    return 2;
  }

  if(yaw >= 200 && yaw <= 245) {
    return 3;
  }

  if(yaw >= 290 && yaw <= 335) {
    return 4;
  }
}

function private function_53f4cb8199723ecd(origin, radius, points, padding) {
  var_b10bfc253ed159a9 = [];
  random_points = utility::function_950fed9c7e18b522(origin, radius, points, 0, padding);

  foreach(point in random_points) {
    angles = vectortoangles(point - origin);
    yaw = angles[1];
    quad = function_4b476356c6be9b6b(yaw);

    if(!isDefined(quad)) {
      continue;
    }

    var_895ed73e628158aa = randomintrange(74, 134);
    point = (point[0], point[1], var_895ed73e628158aa);
    angles = (angles[0], angles[1], randomintrange(-50, 50));
    var_e1ef4150464200e5 = {
      #yaw: yaw, #quad: quad, #angles: angles, #origin: point
    };
    var_b10bfc253ed159a9[var_b10bfc253ed159a9.size] = var_e1ef4150464200e5;
  }

  return var_b10bfc253ed159a9;
}

function private function_1734d59763d5edca() {
  var_cf7b7ba56d6b8819 = [];
  var_49847d1b8112b2c2 = utility::getStructArray("cr_co_wa");

  foreach(var_d00b39dfc3c0d445 in var_49847d1b8112b2c2) {
    var_633b58333893f8f0 = utility::spawn_model(%"sat_zm_constellation_evan", var_d00b39dfc3c0d445.origin, var_d00b39dfc3c0d445.angles);
    var_633b58333893f8f0.script_index = var_d00b39dfc3c0d445.script_index;
    var_633b58333893f8f0 hide();
    var_633b58333893f8f0 forcenetfieldhighlod(1);
    var_cf7b7ba56d6b8819[var_633b58333893f8f0.script_index] = var_633b58333893f8f0;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_96b27119d936f549", var_cf7b7ba56d6b8819);
  level.var_7da7a066d4c8cd9f.var_d423660d79252da3 = 0;
}

function private function_9d0a4e3f78f7f571() {
  var_da1ec26feccbab84 = [];
  var_5f3203ffe2e609bf = utility::getStructArray("cr_co_si");

  foreach(var_51184a74dc06c636 in var_5f3203ffe2e609bf) {
    var_c35b518bcb384a1f = utility::spawn_model(%"sat_zm_constellation_evan", var_51184a74dc06c636.origin, var_51184a74dc06c636.angles);
    var_c35b518bcb384a1f.script_index = var_51184a74dc06c636.script_index;
    var_c35b518bcb384a1f hide();
    var_c35b518bcb384a1f forcenetfieldhighlod(1);
    var_da1ec26feccbab84[var_c35b518bcb384a1f.script_index] = var_c35b518bcb384a1f;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7f9c7f6342c2d8a", var_da1ec26feccbab84);
}

function private function_e963d59dc8feaa07(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"place_lantern", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_bf9b63afc23ac168 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_190817d488858e56");
  var_bf9b63afc23ac168 setscriptablepartstate("interact", "enabled_64");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", %"sat_wm_ww_locust_rec_prop");
    var_bf9b63afc23ac168 interaction::function_316e9b54139e4683(hint);
  }

  utility::flag_wait("ww_step_03_a");
}

function private function_66f87d6979309cf4(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"place_lantern", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_190817d488858e56")) {
      var_bf9b63afc23ac168 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_190817d488858e56");
      var_bf9b63afc23ac168 function_1034031afb760d40();
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_1034031afb760d40(player) {
  utility::flag_set("ww_step_03_a");
  var_7d4f405befa5083d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
  var_7d4f405befa5083d show();
  var_7d4f405befa5083d setscriptablepartstate(#"body", #"visible");
  var_7d4f405befa5083d setscriptablepartstate(#"effects", #"crypt");
  var_7d4f405befa5083d playLoopSound("mus_constellation_loop");
  self freescriptable();
  interaction::register_interact(var_7d4f405befa5083d, 64, &function_c103bc2134fb03e1);
  var_7d4f405befa5083d setusableenabled(0);

  if(player) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    level thread function_b662116e38a91d3b();
  }
}

function private function_b662116e38a91d3b() {
  var_ec428ca55ae51c0e = ["dx_zm_lown_low2_lvtw_lw2pllana1ln1", "dx_zm_lown_low2_detw_lw2pllana1ln2"];
  var_ec428ba55ae519db = ["dx_zm_lown_low2_detw_lw2pllana2ln1", "dx_zm_lown_low2_lvtw_lw2pllana2ln2"];
  namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
}

function private function_e963d69dc8feac3a(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"solve_lantern", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_9f2ee58cdca459e9(level.var_7da7a066d4c8cd9f.var_d423660d79252da3);
  utility::flag_wait("ww_step_03_b");
}

function private function_66f880697930a38d(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"solve_lantern", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_03_b");
  }

  var_633b58333893f8f0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_96b27119d936f549");
  var_c35b518bcb384a1f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7f9c7f6342c2d8a");
  var_29afe62f3d4c4e14 = arraycombine(var_633b58333893f8f0, var_c35b518bcb384a1f);
  utility::array_delete(var_29afe62f3d4c4e14);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c98526cdf85af191")) {
    var_232d398a832749e2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c98526cdf85af191");

    foreach(var_e1ef4150464200e5 in var_232d398a832749e2) {
      if(isDefined(var_e1ef4150464200e5.object)) {
        var_e1ef4150464200e5.object delete();
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_7d4f405befa5083d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
  var_7d4f405befa5083d setscriptablepartstate(#"body", #"hidden");
  var_7d4f405befa5083d setscriptablepartstate(#"effects", #"disabled");
  var_7d4f405befa5083d stoploopsound("mus_constellation_loop");
  playsoundatpos(var_7d4f405befa5083d.origin, "mus_constellation_stinger");
  var_7d4f405befa5083d hide();
  profilestop();
}

function private function_9f2ee58cdca459e9(var_1e77188bbab73740) {
  self notify(#"hash_afd70d945d198160");
  self endon(#"hash_afd70d945d198160");
  level endon(#"ww_step_03_b");
  level endon(#"ww_step_03");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation index: " + var_1e77188bbab73740);
  var_6cbf858c1897165d = function_c3494fbaee83d3aa();
  var_2a119e2385084838 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_269c0a0b24041534");

  if(var_1e77188bbab73740 >= 0) {
    var_84b7b0222ad287d2 = utility::array_slice(var_2a119e2385084838, var_1e77188bbab73740, var_2a119e2385084838.size);
  }

  var_6cbf858c1897165d = arrayremove(var_6cbf858c1897165d, var_84b7b0222ad287d2);
  Lantern = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
  Quads = [];
  var_232d398a832749e2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c98526cdf85af191");

  foreach(idx, var_e1ef4150464200e5 in var_232d398a832749e2) {
    if(isDefined(var_e1ef4150464200e5.object)) {
      var_e1ef4150464200e5.object delete();
    }

    origin = var_e1ef4150464200e5.origin;
    angles = (0, vectortoyaw(Lantern.origin - origin), 0);
    var_e1ef4150464200e5.object = utility::spawn_model(%"sat_zm_constellation_evan", origin, angles);
    var_e1ef4150464200e5.object.var_e1ef4150464200e5 = var_e1ef4150464200e5;
    var_e1ef4150464200e5.object forcenetfieldhighlod(1);

    if(!isDefined(Quads[var_e1ef4150464200e5.quad - 1])) {
      Quads[var_e1ef4150464200e5.quad - 1] = [];
    }

    Quads[var_e1ef4150464200e5.quad - 1][Quads[var_e1ef4150464200e5.quad - 1].size] = var_e1ef4150464200e5;
  }

  for(i = 0; i < Quads.size; i++) {
    var_d79c0616f465abca = 0;
    base_chance = 100 / Quads[i].size;
    var_a0d39763f7d8b3ba = arrayrandomize(Quads[i]);

    foreach(idx, var_e1ef4150464200e5 in var_a0d39763f7d8b3ba) {
      if(!var_d79c0616f465abca && utility::percent_chance(base_chance * (idx + 1))) {
        var_d79c0616f465abca = 1;
        var_e1ef4150464200e5.letter = var_2a119e2385084838[i];
        var_e1ef4150464200e5.special = 1;
      } else {
        var_e1ef4150464200e5.letter = var_6cbf858c1897165d[idx % var_6cbf858c1897165d.size];
        var_e1ef4150464200e5.special = 0;
      }

      var_e1ef4150464200e5.object setscriptablepartstate(getxhash("type_" + var_e1ef4150464200e5.letter), #"active");
      wait randomfloatrange(0.05, 0.2);
    }

    assert(var_d79c0616f465abca, "<dev string:x24>");
  }

  Specials = function_85c78ea46077db9(var_232d398a832749e2, #letter, var_2a119e2385084838[var_1e77188bbab73740]);
  assert(Specials.size == 1, "<dev string:x46>");

  Lantern setscriptablepartstate(#"effects", #"crypt");
  function_c094c9a1a3eb063d(var_232d398a832749e2, Lantern);

  if(var_1e77188bbab73740 == 0) {
    var_633b58333893f8f0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_96b27119d936f549");

    foreach(entry in var_633b58333893f8f0) {
      entry setscriptablepartstate("type_" + var_2a119e2385084838[entry.script_index], #"active");
      entry show();
    }
  }
}

function private function_c094c9a1a3eb063d(var_232d398a832749e2, Lantern) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_74b3d58bf2db2276", #"hash_832fdaa6674df3c1");
  }

  utility::array_thread(var_232d398a832749e2, &function_673f5663037d10a, Lantern, hint);
}

function private function_673f5663037d10a(pivot, hint) {
  self notify(#"hash_3277a4bc6f7b39a");
  self endon(#"hash_3277a4bc6f7b39a");
  self.object endon(#"death");
  var_1e1564f4cf6aa674 = zm_quest::function_b0a5181ebe7bb905();

  if(var_1e1564f4cf6aa674) {
    var_2a119e2385084838 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_269c0a0b24041534");
    var_363c9fb74713766b = var_2a119e2385084838[level.var_7da7a066d4c8cd9f.var_d423660d79252da3] == self.letter;
  }

  interaction::register_interact(self.object, 36, &function_dc799b7cc58574ac, hint);
  self.object childthread function_88055a836028b536(pivot, var_363c9fb74713766b);
  self.object childthread namespace_e495dd30b8e3f508::function_3fa3cd4714495cf7(300, 70, pivot, 1, undefined, 1);
}

function private function_88055a836028b536(pivot, objective = 0) {
  if(objective) {
    utility::function_32b24db3127bff40(#"objective", #"enabled");
  }

  for(;;) {
    angles = vectortoangles(self.origin - pivot.origin);
    yaw = angles[1];
    quad = function_4b476356c6be9b6b(yaw);

    if(quad != self.var_e1ef4150464200e5.quad) {
      if(!isDefined(quad) && self function_45c212dce7227aa7()) {
        utility::function_32b24db3127bff40(getxhash("type_" + self.var_e1ef4150464200e5.letter), #"deactivate");
        self setusableenabled(0);

        if(objective) {
          utility::function_32b24db3127bff40(#"objective", #"disabled");
        }
      } else if(isDefined(quad) && !self function_45c212dce7227aa7()) {
        utility::function_32b24db3127bff40(getxhash("type_" + self.var_e1ef4150464200e5.letter), #"active");
        self setusableenabled(1);

        if(objective) {
          utility::function_32b24db3127bff40(#"objective", #"enabled");
        }
      }

      self.var_e1ef4150464200e5.quad = quad;
    }

    waitframe();
  }
}

function private function_dc799b7cc58574ac(player) {
  self notify(#"hash_f29a5d58545c74d5");
  self endon(#"hash_f29a5d58545c74d5");
  level endon(#"ww_step_03_b");
  level endon(#"ww_step_03");
  level endon(#"ww_step_04");
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  code = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_269c0a0b24041534");
  idx = level.var_7da7a066d4c8cd9f.var_d423660d79252da3;
  letter = self.var_e1ef4150464200e5.letter;
  valid = code[idx] == letter;

  if(valid) {
    level.var_7da7a066d4c8cd9f.var_d423660d79252da3++;
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation index: " + idx + " | valid: " + valid);
  origin = self.origin;
  function_382d34d96df75056();
  Lantern = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
  namespace_e495dd30b8e3f508::function_e202f5a7f8d0e89f(origin, Lantern.origin, #"hash_f143f07110d06a38");
  var_c35b518bcb384a1f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7f9c7f6342c2d8a");
  var_c35b518bcb384a1f[idx] setscriptablepartstate("type_" + letter, #"active");
  var_c35b518bcb384a1f[idx] show();
  var_c35b518bcb384a1f[idx].letter = letter;
  assert(isDefined(var_c35b518bcb384a1f[idx].letter));

  level notify(#"hash_ac2a9ea419df0e70");

  if(valid) {
    if(level.var_7da7a066d4c8cd9f.var_d423660d79252da3 == code.size) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation puzzle done");
      Lantern setscriptablepartstate(#"status", #"complete");
      utility::flag_set("ww_step_03_b");
      return;
    } else {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation puzzle continue");
      Lantern setscriptablepartstate(#"status", #"success");
      Lantern utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"status", #"default");
    }
  } else {
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation puzzle failed");

    if(!Lantern.var_712e47eb7a324e22) {
      level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
    }

    Lantern.failed = 1;
    Lantern.var_712e47eb7a324e22 = 1;
    var_8bfead18bb91db60 = level.var_7da7a066d4c8cd9f.var_d423660d79252da3 + 1;
    level.var_7da7a066d4c8cd9f.var_d423660d79252da3 = 0;

    if(!zm_quest::function_b0a5181ebe7bb905()) {
      Lantern setusableenabled(1);
      Lantern setscriptablepartstate(#"status", #"failed");
      level waittill("ww_step_03_b" + "_redo");
    } else {
      zm_quest::function_b5d75b34f712db9a();
    }

    Lantern.failed = 0;
    Lantern setscriptablepartstate(#"status", #"released");

    foreach(site in var_c35b518bcb384a1f) {
      if(!isDefined(site.letter)) {
        continue;
      }

      site setscriptablepartstate(getxhash("type_" + site.letter), #"hidden");
      site.letter = undefined;
    }

    var_2a119e2385084838 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_269c0a0b24041534");
    var_633b58333893f8f0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_96b27119d936f549");

    foreach(entry in var_633b58333893f8f0) {
      entry setscriptablepartstate(getxhash("type_" + var_2a119e2385084838[entry.script_index]), #"hidden");
    }

    points = function_53f4cb8199723ecd(Lantern.origin, 300, 20);

    for(i = 1; i <= var_8bfead18bb91db60; i++) {
      point = undefined;

      foreach(p in points) {
        if(p.quad == i) {
          point = p.origin;
          break;
        }
      }

      if(i != var_8bfead18bb91db60) {
        level thread namespace_e495dd30b8e3f508::function_e202f5a7f8d0e89f(Lantern.origin, point, #"hash_f143f07110d06a38");
        continue;
      }

      namespace_e495dd30b8e3f508::function_e202f5a7f8d0e89f(Lantern.origin, point, #"hash_f143f07110d06a38");
    }

    wait 0.25;

    if(zm_quest::function_81d3aa805b848ed8(#"hash_709d77ab2b2005c5", #"solve_lantern")) {
      return;
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"solve_lantern", "constellation puzzle reset");
    function_6965e07e21a497ba();
  }

  var_232d398a832749e2 = function_53f4cb8199723ecd(Lantern.origin, 300, 30);
  namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_c98526cdf85af191", var_232d398a832749e2);
  level thread function_9f2ee58cdca459e9(level.var_7da7a066d4c8cd9f.var_d423660d79252da3);
}

function private function_6965e07e21a497ba() {
  var_6cbf858c1897165d = function_c3494fbaee83d3aa();
  var_b74d44de5bd99b6a = getarraykeys(var_6cbf858c1897165d);
  var_b263727b5969470b = [];
  var_23824bed261206c5 = 0;

  for(i = 4; i > 0; i--) {
    idx = utility::array_random(var_b74d44de5bd99b6a);
    var_b74d44de5bd99b6a[idx] = undefined;
    var_23824bed261206c5 += int(pow(10, i - 1)) * (idx + 1);
    var_b263727b5969470b[var_b263727b5969470b.size] = var_6cbf858c1897165d[idx];
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_269c0a0b24041534")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_269c0a0b24041534", var_b263727b5969470b);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_269c0a0b24041534", var_b263727b5969470b);
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_709d77ab2b2005c5", #"number", var_23824bed261206c5);
  return var_b263727b5969470b;
}

function private function_c3494fbaee83d3aa() {
  code = ["a", "b", "c", "d", "e", "f", "g", "h", "i"];
  return code;
}

function private function_382d34d96df75056() {
  var_232d398a832749e2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c98526cdf85af191");

  foreach(var_e1ef4150464200e5 in var_232d398a832749e2) {
    var_e1ef4150464200e5.object delete();
    var_e1ef4150464200e5.letter = undefined;
    var_e1ef4150464200e5.special = undefined;
  }
}

function private function_c103bc2134fb03e1(player) {
  if(level.var_7da7a066d4c8cd9f.var_d423660d79252da3 == 0) {
    level notify("ww_step_03_b" + "_redo");
  }

  self setusableenabled(0);
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"follow_astrid", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"follow_astrid", skipped, var_e4988207ae5366a6);
  utility::flag_set("ww_step_04");
  profilestop();
}

function private function_31f8869dfe36254a(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"through_market", skipped, var_e4988207ae5366a6);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(9, 1, 0);
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_88375527c4f924f("ww_step_04_a", 1);
  utility::flag_wait("ww_step_04_a");
}

function private function_cc5da069c3749c2d(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"through_market", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_88375527c4f924f("ww_step_04_a", 1, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set("ww_dm_follow");
  }

  profilestop();
}

function private function_f60e2ecf41697e81(player) {
  var_ec428ca55ae51c0e = ["dx_zm_lown_low2_lvtw_lw2flwasta1ln1", "dx_zm_lown_low2_detw_lw2flwasta1ln2"];
  var_ec428ba55ae519db = ["dx_zm_lown_low2_detw_lw2flwasta2ln1", "dx_zm_lown_low2_lvtw_lw2flwasta2ln2"];
  namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db);

  if(player && isalive(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_e42e15276167436c");
  }
}

function private function_31f8859dfe362317(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_8608a512dec03657", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(utility::flag("ww_reset") && zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level thread function_88375527c4f924f("ww_step_04_b", 0, 0, 1, #"hash_8608a512dec03657");
  utility::flag_wait("ww_step_04_b");
}

function private function_cc5d9d69c3749594(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_8608a512dec03657", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_88375527c4f924f("ww_step_04_b", 0, 1, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_31f8849dfe3620e4(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"through_town", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_88375527c4f924f("ww_step_04_c");
  utility::flag_wait("ww_step_04_c");
}

function private function_cc5d9e69c37497c7(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"through_town", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_88375527c4f924f("ww_step_04_c", 0, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_31f8839dfe361eb1(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_b5da1436fd9abf9f", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_88375527c4f924f("ww_step_04_d", 0, 0, 1, #"hash_b5da1436fd9abf9f", 1);
  level waittill(#"hash_afe42a3aca8555a6");
}

function private function_cc5d9b69c374912e(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_b5da1436fd9abf9f", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_88375527c4f924f("ww_step_04_d", 0, 1, 1);
    utility::flag_set("ww_dm_spawn_platforms");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_c947b5662067ef3() {
  var_25d33d9d2622526c = utility::getStruct("ww_astrid");
  Astrid = utility::spawn_model(%"xcomposite_sat_zmb_dlc3_npc_astrid", var_25d33d9d2622526c.origin, var_25d33d9d2622526c.angles);
  Astrid.path = var_25d33d9d2622526c;
  Astrid hide();
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"ww_astrid", Astrid);
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"first_platform", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"first_platform", skipped, var_e4988207ae5366a6);
  utility::flag_set("ww_step_05");
  profilestop();
}

function private function_3fd49f9e08230205(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_a04e081e6c73f928", skipped, var_e4988207ae5366a6);
  utility::flag_clear("ww_reset");
  var_50b178839e234675 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db371718a99f78b");

  if(isDefined(var_50b178839e234675.var_d3823b80b1397854)) {
    var_50b178839e234675 thread function_46c6f25766d87633();
  }

  if(skipped || var_e4988207ae5366a6) {
    level thread namespace_ec1c163bfa0ead27::function_8d9ff094864287f7("wwq_path_1", 1, 1);
  } else {
    Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
    var_1e934a8caa24e976 = Astrid.origin;
    earthquake(0.15, 10, var_1e934a8caa24e976, 1024);
    level thread namespace_ec1c163bfa0ead27::function_8d9ff094864287f7("wwq_path_1", 1, 1, [0.65, 0.75]);
    level waittill(#"wwq_path_1");
    earthquake(0.35, 1.25, var_1e934a8caa24e976, 1024);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_50b178839e234675.clip hide();
  var_50b178839e234675.var_d3823b80b1397854 show();
  level callback::add("zone_changed", &function_cbc2b5be482c0375);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_84e704211a1a2beb")) {
    var_c5ca08c7cd3b0867 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_84e704211a1a2beb");

    foreach(clip in var_c5ca08c7cd3b0867) {
      clip hide();
    }
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle", 1);
  utility::flag_set("zone_lighthouse_int_puzzle_unlocked");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("zone_changed", &function_5e7628ba44a5d977);
  utility::flag_wait("ww_step_05_a");
}

function private function_c0b54769bbf47a32(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_a04e081e6c73f928", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_05_a");
  }

  level callback::remove("zone_changed", &function_5e7628ba44a5d977);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_2", 1);
  utility::flag_set("zone_lighthouse_int_puzzle_2_unlocked");
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_4", 1);
  utility::flag_set("zone_lighthouse_int_puzzle_4_unlocked");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(10, 1, 0);
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_5e7628ba44a5d977(params) {
  if(params.zone_struct.zone_name == "zone_lighthouse_int_puzzle") {
    utility::flag_set("ww_step_05_a");
  }
}

function private function_3fd49c9e0822fb6c(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_bf47589ba1ce4c67", skipped, var_e4988207ae5366a6);
  level thread function_3e27c9a5447c3d09();

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  params = {
    #flag: "ww_step_05_b", #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53("zone_lighthouse_int_puzzle")], #aitypes: [{
      #type: "zombie_base", #weight: 70
    }, {
      #type: "zombie_base_armored_heavy", #weight: 30
    }], #count: 8
  };
  level thread function_e3fda40c3fe2b3cd(params);
  utility::flag_wait("ww_step_04_d");
  level thread function_88375527c4f924f("ww_step_05_b", 0, 0, 1);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_a7b7555998e8ee50", params);
  utility::flag_wait("ww_step_05_b");
}

function private function_c0b54669bbf477ff(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_bf47589ba1ce4c67", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level thread function_88375527c4f924f("ww_step_05_b", 0, 1);
  }

  level thread function_365c3e506147f11c(skipped || var_e4988207ae5366a6);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_365c3e506147f11c(skipped) {
  if(utility::flag("zone_lighthouse_barrier_broken")) {
    return;
  }

  utility::flag_set("zone_lighthouse_barrier_broken");
  blocker = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_33e2a7ad596be4d9");

  if(!skipped) {
    blocker.door rotateYaw(-95, 1.5);
    wait 0.75;
  } else {
    blocker.door rotateYaw(-95, level.framedurationseconds);
  }

  blocker connectpaths();
  blocker delete();
}

function private function_7d6d623ab952c2a4(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"second_platform", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  player = Astrid.var_38314501c5f78fb4;

  if(player) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_b489432d17673158");
  }
}

function private function_60062648e78b7f6f(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"second_platform", skipped, var_e4988207ae5366a6);
  utility::flag_set("ww_step_06");
  profilestop();
}

function private function_1529189de92bdd20(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_6788103f99950122", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_88375527c4f924f("ww_step_06_a", 0, 0, 1, undefined, 1);

  if(!utility::flag("ww_virgil_shown")) {
    activateworldevent("we_lighthouse_water");
    level thread function_5ae3aca17197e2b3();
  }

  level waittill(#"hash_afe42a3aca8555a6");
}

function private function_5ae3aca17197e2b3() {
  level endon(#"ww_step_08");
  utility::flag_wait("begin_round_logic");
  scene_struct = utility::getStruct("ww_virgil_appear");
  scene_struct scene::add_scene_func(scene_struct, &function_4f2a72acde6192c6, "callback_init");
  scene_struct thread scene::init();
  level waittill(#"hash_402f331e4d28a1c1");
  scene_struct thread scene::pre_stream([scene_struct.var_7e4ab9184003381]);
}

function private function_4f2a72acde6192c6() {
  [var_7e4ab9184003381] = scene::get_entities();
  var_7e4ab9184003381.var_60c99a09945a608e = 1;
  var_5239473c3fae77e8 = utility::spawn_tag_origin(var_7e4ab9184003381.origin, (0, 0, 0));
  var_7e4ab9184003381 linkTo(var_5239473c3fae77e8);
  var_7e4ab9184003381.link = var_5239473c3fae77e8;
  var_7e4ab9184003381 invisiblenotsolid();
  self.var_7e4ab9184003381 = var_7e4ab9184003381;
}

function private function_af8e3269ae6a5403(skipped, var_e4988207ae5366a6) {
  profilestart();
  var_50b175839e233fdc = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db372718a99f93e");
  var_50b175839e233fdc.blocker hide();

  if(isDefined(var_50b175839e233fdc.var_d3823b80b1397854)) {
    var_50b175839e233fdc.var_d3823b80b1397854 show();
    var_50b175839e233fdc thread function_46c6f25766d87633();
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_3", 1);
  utility::flag_set("zone_lighthouse_int_puzzle_3_unlocked");

  if(skipped || var_e4988207ae5366a6) {
    level thread function_88375527c4f924f("ww_step_06_a", 0, 1, 1, undefined, 1);
  }

  profilestop();
}

function private function_15291b9de92be3b9(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_29cb9aa108531abb", skipped, var_e4988207ae5366a6);
  level notify(#"hash_10c7b8fbcd3c41e9");
  level thread function_3e27c9a5447c3d09();

  if(skipped || var_e4988207ae5366a6) {
    level thread namespace_ec1c163bfa0ead27::function_8d9ff094864287f7("wwq_path_2", 1, 1);
    return;
  } else {
    level thread function_31dcac3514df7831();
    level thread function_3767fb7ddd656bf1("wwq_path_2", "ww_li_ba_pl");
    namespace_ec1c163bfa0ead27::function_8d9ff094864287f7("wwq_path_2", 1, 1, [0.4, 0.5]);
  }

  params = {
    #flag: "ww_step_06_b", #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53("zone_lighthouse_int_puzzle_3")], #aitypes: [{
      #type: "zombie_base", #weight: 80
    }, {
      #type: "zombie_base_luna", #weight: 20
    }], #count: 10
  };
  level thread function_e3fda40c3fe2b3cd(params);
  utility::flag_wait("ww_step_06_a");
  level thread function_88375527c4f924f("ww_step_06_b");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_fef47572de8da397", params);
  utility::flag_wait("ww_step_06_b");
}

function private function_3767fb7ddd656bf1(notify_string, struct_targetname) {
  level endon(#"zm_game_over");
  v_location = utility::getStruct(struct_targetname);
  navobstacle = function_8bf6c5fe849106c4(v_location.origin, (0, 0, 0), 6, 128, 96);
  level waittill(notify_string);
  destroynavobstacle(navobstacle);
}

function private function_af8e3369ae6a5636(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_29cb9aa108531abb", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    level function_88375527c4f924f("ww_step_06_b", 0, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_31dcac3514df7831() {
  if(utility::flag("ww_virgil_shown")) {
    return;
  }

  utility::flag_wait("begin_round_logic");
  utility::flag_set("ww_virgil_shown");
  scene_struct = utility::getStruct("ww_virgil_appear");
  scene_struct scene::add_scene_func(scene_struct, &function_f74dd452b046070e, "callback_play");
  scene_struct scene::add_scene_func(scene_struct, &function_f08e257d4eed6584, "callback_done");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_e8405c2a169a1526");
  var_cadf3576b1be8d63 = ["intro", "outro"];
  scene_struct thread scene::play(undefined, var_cadf3576b1be8d63);
}

function private function_f74dd452b046070e() {
  if(!self.var_7e4ab9184003381) {
    [var_7e4ab9184003381] = scene::get_entities();
    var_7e4ab9184003381.var_60c99a09945a608e = 1;
    var_7e4ab9184003381 invisiblenotsolid();
    wait 0.1;
  } else {
    var_7e4ab9184003381 = self.var_7e4ab9184003381;
  }

  if(var_7e4ab9184003381.link) {
    var_7e4ab9184003381.link unlink();
    var_7e4ab9184003381.link delete();
  }

  var_7e4ab9184003381 visiblesolid();
  var_7e4ab9184003381 setsolid(0);
}

function private function_f08e257d4eed6584() {
  deactivateworldevent("we_lighthouse_water");
}

function private function_7d6d633ab952c4d7(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"enter_lighthouse", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ww_step_07");
}

function private function_60062548e78b7d3c(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"enter_lighthouse", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_07");
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_5", 1);
  utility::flag_set("zone_lighthouse_int_puzzle_5_unlocked");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_7d6d583ab952aca6(skipped, var_e4988207ae5366a6) {
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"craft_ww", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  wait 1.5;
  var_c10a27293eaea084 = utility::getStruct("li_de_in");
  var_7d4f405befa5083d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"craft_ww", "lantern: " + isDefined(var_7d4f405befa5083d) + " | pre warp org: " + var_7d4f405befa5083d.origin + " | post warp org: " + var_c10a27293eaea084.origin);
  var_7d4f405befa5083d.origin = var_c10a27293eaea084.origin;
  var_7d4f405befa5083d.angles = var_c10a27293eaea084.angles;
  var_7d4f405befa5083d show();
  var_7d4f405befa5083d setscriptablepartstate(#"body", #"visible");
  var_7d4f405befa5083d setscriptablepartstate(#"effects", #"hash_3c9e50f051b3d6bb");
  lighthouse_light = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_38fed593597fe23");
  wait 5;
  lighthouse_light thread function_d9bd466e1cf4c4a4();
  level thread function_722f98d8815d32e(var_7d4f405befa5083d);
  utility::flag_wait("ww_step_08");
}

function private function_60062c48e78b8ca1(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"craft_ww", skipped, var_e4988207ae5366a6);
  namespace_2164ca828a84571c::function_93f25e062d584684("lighthouse");
  level callback::remove("on_zombie_ai_killed", &function_700076fbcf0ce6de);
  function_7fd05a1a50b6c183();
  function_ffd2e29239fafc39();
  function_6c2764a488236dc3();
  level thread function_f06053b30c7a7fd();
  zone_spawner::function_2ce7db1d59b307d8("zone_lighthouse_int_puzzle");
  zone_spawner::function_2ce7db1d59b307d8("zone_lighthouse_int_puzzle_3");
  level callback::add("fasttravel_finished", &function_3550fa8b6afc3006);
  level utility::delaythread(15, &callback::remove, "fasttravel_finished", &function_3550fa8b6afc3006);
  lighthouse_light = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_38fed593597fe23");
  lighthouse_light utility::delaythread(5, &function_64ef5a7ebb109000);
  level callback::remove(#"player_used_item", &function_ed82df944bd97d07);
  level callback::remove(#"hash_b0301b9d692ed6b1", &function_138c7b0b31e8b1b5);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_step_08");

    if(!var_e4988207ae5366a6) {
      player = level.player ?? level.players[0];
      function_3f18dfc7f3bbf774(1, undefined, undefined, player);
      player namespace_e625df044ece0a58::function_1873ace2fc909565(100);
    }
  }

  var_50b175839e233fdc = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db372718a99f93e");
  var_50b175839e233fdc utility::delaythread(0.25, &function_46c6f25766d87633);
  magicbox::function_6c4ffb8218367c4b(%"hash_4e5e12b8328b46fd", 3);
  magicbox::function_2e49cd8681e36211(0);
  var_18b878691c33c73f = getnoentvolumearray("ww_kill_trigger", #targetname);
  utility::array_thread(var_18b878691c33c73f, &function_ba4223fc3cbfaf23);
  ww_lighthouse_middle = getnoentvolumearray("ww_lighthouse_middle", #targetname)[0];
  ww_lighthouse_middle thread function_dfd3d34858418f3a();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_90013a88c1591def")) {
    Lantern = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
    Lantern delete();
  }

  level thread function_8a4cfc596b7ed190();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_722f98d8815d32e(var_7d4f405befa5083d) {
  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_709d77ab2b2005c5", #"craft_ww", "astrid: " + isDefined(var_7d4f405befa5083d));
  var_fc4be8392a15b161 = utility::getStruct("ww_astrid_lighthouse");
  var_888b2cd32ee08825 = utility::getStruct("li_ww_lo");
  var_fc4be8392a15b161 thread scene::play(Astrid);
  level waittill(#"hash_31497c511a154277");
  var_7d4f405befa5083d setscriptablepartstate(#"effects", #"hash_bf086ae7ba4ff92");
  var_7d4f405befa5083d moveby((0, 0, 21), 2.75, 0.5, 0.5);
  var_7d4f405befa5083d rotateby((0, 3600, 0), 3.6, 1, 1);
  level waittill(#"hash_fe7be0704d843973");
  level thread function_3f18dfc7f3bbf774(0, var_888b2cd32ee08825.origin, var_888b2cd32ee08825.angles);
  var_7d4f405befa5083d delete();
}

function private function_3f18dfc7f3bbf774(skipped = 0, spawn_origin = (0, 0, 0), spawn_angles = (0, 0, 0), player) {
  spawnoptions = common_item::function_bc5ff2958b71a708(spawn_origin, spawn_angles);
  spawnoptions.var_17415ad785d0eab6 = "brloot_weapon_ww_locust";
  itembundle = getscriptbundle(%"hash_4e5e12b8328b46fd");
  item = item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f6df444a205b8f86")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_f6df444a205b8f86", item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f6df444a205b8f86", item);
  }

  if(skipped) {
    if(player) {
      level common_item::function_22b9c8f7c5be4264(item, item function_84ad2f70189ee7c3(), #"visible_original_position_subtle_outline", player, 0);
    }

    return;
  }

  level callback::add(#"player_used_item", &function_ed82df944bd97d07);
  level callback::add(#"hash_b0301b9d692ed6b1", &function_138c7b0b31e8b1b5);
  waitframe();
  item utility::function_7c10ea82c1e305b8("spawn_fx", "max_charge");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_b5d75b34f712db9a();
    item setscriptablepartstate(#"objective", #"enabled");
  }
}

function private function_ed82df944bd97d07(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f6df444a205b8f86")) {
    return;
  }

  ww = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f6df444a205b8f86");

  if(params.item != ww) {
    return;
  }

  thread function_c080999fe682834b();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a7f923e8264a1ae4");
  thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_artifact_2");
  level callback::remove(#"player_used_item", &function_ed82df944bd97d07);
  level callback::remove(#"hash_b0301b9d692ed6b1", &function_138c7b0b31e8b1b5);
  namespace_2164ca828a84571c::function_93f25e062d584684("lighthouse");
  utility::flag_set("ww_step_08");
}

function private function_f06053b30c7a7fd() {
  wait 3.5;
  var_81e5acdb29ddcb79 = getnoentvolumearray("ww_lighthouse_top", #targetname)[0];

  foreach(player in utility::get_alive_players()) {
    if(player istouching(var_81e5acdb29ddcb79) && !player.var_d1c4c78b9fb7d153) {
      player notify(#"hash_544a6aa7b92eaeb5");
    }
  }

  wait 2.5;
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_3", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_5", 0);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    wait 2;
    utility::flag_set("ww_dm_exit_lighthouse");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_c080999fe682834b() {
  level endon(#"zm_game_over");
  self endon(#"death_or_disconnect");

  if(self.var_420915a121e1cc41) {
    val::set(#"ww_quest", "usability", 0);
    self waittill(#"hash_b4a67d49d98f7e29");
    val::reset(#"ww_quest", "usability");
  }

  thread zm_vo::function_8c1a12974bd11f01(#"hash_9123bfdb8a018159");
}

function private function_138c7b0b31e8b1b5(params) {
  if(!arraycontains(level.var_db1ca16030498d75.interactions, params.interact)) {
    item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f6df444a205b8f86");
    level common_item::function_22b9c8f7c5be4264(item, item function_84ad2f70189ee7c3(), #"visible_original_position_subtle_outline", params.player, 0);
  }
}

function private function_ba4223fc3cbfaf23() {
  level endon(#"zm_game_over");
  wait 1.5;

  for(;;) {
    self waittill(#"trigger", entity);

    if(isscriptedai(entity)) {
      entity function_10bb9ac2b125d0cd();
    }
  }
}

function private function_10bb9ac2b125d0cd() {
  self endon(#"death");
  zombie = self;

  if(zombie val::get("ignore_cleanup") || zombie.b_ignore_cleanup || zombie.aicategory == "special" || zombie.aicategory == "elite" || zombie.aicategory == "hvt") {
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
    return;
  }

  zombie zm_cleanup_manager::function_44f5bec4abb163f1(1, 1);
}

function private function_e3fda40c3fe2b3cd(params) {
  if(params.flag) {
    level endon(params.flag);
  }

  if(level.var_a009ab14ee0d3223.state == 0 && !utility::flag("begin_round_logic")) {
    utility::flag_wait("begin_round_logic");
  }

  if(level.var_a009ab14ee0d3223.state == 1) {
    while(!zm_utility::function_922d522db5f1ceda(params.count, ["normal"], undefined)) {
      wait 0.5;
    }
  }

  while(params.count > 0) {
    zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

    if(zombie) {
      params.count--;
    }
  }
}

function private function_3550fa8b6afc3006(params) {
  if(self.var_420915a121e1cc41) {
    zone = zone_manager::function_90e5c3e2272b0130(self.origin);

    if(zone.is_enabled) {
      return;
    }

    waitframe();
    self notify(#"hash_544a6aa7b92eaeb5", 1);
  }
}

function private function_739003bbba5c3ec7(var_aaedac86cd0260b3) {
  self notify(#"hash_c636c2cbdde0e98b");
  self endon(#"hash_c636c2cbdde0e98b");
  utility::flag_set("locust_skip_round_vo");
  wait var_aaedac86cd0260b3;
  utility::flag_clear("locust_skip_round_vo");
}

function private function_dfd3d34858418f3a(immediate = 0) {
  self notify(#"hash_a225e823277ba953");
  self endon(#"hash_a225e823277ba953");
  level endon(#"zm_game_over");
  level endon(#"game_ended");
  level endon(#"hash_10c7b8fbcd3c41e9");

  if(!immediate) {
    wait 5;
  }

  for(;;) {
    self waittill(#"trigger", entity);

    if(isPlayer(entity)) {
      if(entity.var_7274aa95f3d0a24e) {
        continue;
      }

      if(!ispointinvolume(entity.origin, self, 1)) {
        continue;
      }

      spawn_point = entity zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, undefined, undefined, 1);
      entity thread namespace_ec1c163bfa0ead27::function_b8628007359aae67(spawn_point);
    }
  }
}

function private function_8a4cfc596b7ed190() {
  level endon(#"zm_game_over");
  level endon(#"game_ended");
  level callback::add(#"player_death", &function_674f565359a341d1);
  level callback::add(#"player_disconnect", &function_674f565359a341d1);
  level callback::add(#"player_item_drop", &function_c855f7617917942e);
  var_6628460af75e6020 = utility::getStruct("cr_la_lo");

  for(;;) {
    level.var_7da7a066d4c8cd9f utility::ent_flag_wait("is_ww_resp");
    spawnoptions = common_item::function_bc5ff2958b71a708(var_6628460af75e6020.origin + (0, 0, 40), (0, 30, 0));
    spawnoptions.var_17415ad785d0eab6 = "brloot_weapon_ww_locust";
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.critical = 1;
    itembundle = getscriptbundle(%"hash_4e5e12b8328b46fd");
    item = item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);
    item utility::function_7c10ea82c1e305b8("spawn_fx", "max_charge");
    level.var_7da7a066d4c8cd9f utility::ent_flag_clear("is_ww_resp");
  }
}

function private function_674f565359a341d1(sparams) {
  player = sparams.victim ?? self;

  if(player function_3343f083309374e3() || level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216.size > 0) {
    return;
  }

  level.var_7da7a066d4c8cd9f utility::ent_flag_set("is_ww_resp");

  logstring("<dev string:x74>");
}

function private function_c855f7617917942e(sparams) {
  waitframe();

  if(sparams.item.weaponobj.basename != "sat_ww_locust_zm") {
    return;
  }

  if(!isDefined(level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216)) {
    level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216 = [];
  }

  level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216[level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216.size] = sparams.item;
  sparams.item waittill(#"death");

  if(function_3343f083309374e3() || sparams.item.pickedup) {
    level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216 = arrayremove(level.var_7da7a066d4c8cd9f.var_b60c1fd3b1677216, sparams.item);
    return;
  }

  level.var_7da7a066d4c8cd9f utility::ent_flag_set("is_ww_resp");

  logstring("<dev string:xb1>");
}

function private function_3343f083309374e3() {
  foreach(player in utility::get_alive_players()) {
    if(player == self) {
      continue;
    }

    foreach(weapon in player.weaponlist) {
      if(weapon.basename != "sat_ww_locust_zm") {
        continue;
      }

      return true;
    }
  }

  return false;
}

function private function_7fd05a1a50b6c183(var_8da3990005974b01, var_b4751bb5cda927c4 = 1) {
  var_50b175839e233fdc = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db372718a99f93e");
  var_96946048bc00aa94 = arraycombineunique(zone_manager::function_91bf10cdf9f58492("zone_lighthouse_int_puzzle"), zone_manager::function_91bf10cdf9f58492("zone_lighthouse_int_puzzle_3"), zone_manager::function_91bf10cdf9f58492("zone_lighthouse_int_puzzle_4"));

  foreach(player in var_96946048bc00aa94) {
    spawn_point = player zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, var_8da3990005974b01, undefined, 1);
    player thread namespace_ec1c163bfa0ead27::function_b8628007359aae67(spawn_point);
  }

  if(var_b4751bb5cda927c4) {
    foreach(player in utility::get_alive_players()) {
      if(player istouching(var_50b175839e233fdc.blocker) || player istouching(var_50b175839e233fdc.blocker.RUBBLE)) {
        spawn_point = player zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, var_8da3990005974b01, undefined, 1);
        player thread namespace_ec1c163bfa0ead27::function_b8628007359aae67(spawn_point);
      }
    }
  }
}

function private function_ffd2e29239fafc39(var_c80185cebe946da = 1) {
  level callback::remove("zone_changed", &function_cbc2b5be482c0375);
  var_50b178839e234675 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db371718a99f78b");
  var_50b175839e233fdc = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1db372718a99f93e");
  namespace_ec1c163bfa0ead27::function_8662a461d819538a(["wwq_path_1", "wwq_path_2"], 1, 1);
  var_50b178839e234675.clip show();
  var_50b178839e234675.var_d3823b80b1397854 hide();
  var_50b175839e233fdc.var_d3823b80b1397854 hide();

  if(var_c80185cebe946da) {
    var_50b175839e233fdc.blocker show();
    var_50b175839e233fdc.blocker.RUBBLE show();
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_84e704211a1a2beb")) {
    var_c5ca08c7cd3b0867 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_84e704211a1a2beb");
    utility::array_call(var_c5ca08c7cd3b0867, &show);
  }
}

function private function_6c2764a488236dc3() {
  removeallcorpses();
  zombies = zm_utility::function_90d4623569c6a861();
  var_653ad5200e4e41a0 = [];

  foreach(zombie in zombies) {
    zone = zombie zone_manager::get_current_zone();

    if(zone.zone_name == "zone_lighthouse_int_puzzle" || zone.zone_name == "zone_lighthouse_int_puzzle_3") {
      var_653ad5200e4e41a0[var_653ad5200e4e41a0.size] = zombie;
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_a7b7555998e8ee50")) {
    var_1b880641ae3c4e6b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a7b7555998e8ee50");
    namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_a7b7555998e8ee50");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_fef47572de8da397")) {
    var_ebaf66003b273334 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fef47572de8da397");
    namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_fef47572de8da397");
  }

  var_653ad5200e4e41a0 = arraycombineunique(var_653ad5200e4e41a0, var_1b880641ae3c4e6b.var_4c6516944983d5d8 ?? [], var_ebaf66003b273334.var_4c6516944983d5d8 ?? []);
  utility::array_thread(var_653ad5200e4e41a0, &function_10bb9ac2b125d0cd);
}

function private function_3e27c9a5447c3d09() {
  self notify(#"hash_2ba6347d9b6c0d5e");
  self endon(#"hash_2ba6347d9b6c0d5e");
  level endon(#"game_ended");
  level endon(#"zm_game_over");
  level endon(#"ww_step_07");
  var_f12432775bbdda8 = getdvarint(@ "hash_607341848463e7b2", 50);
  var_f1ffece1d6fd9b11 = getdvarfloat(@ "hash_3b5d1b9a9aa35013", 15);

  if(var_f12432775bbdda8 == 0) {
    return;
  }

  while(zm_utility::get_round_number() < var_f12432775bbdda8) {
    level waittill(#"on_round_start");
  }

  wait var_f1ffece1d6fd9b11 * 60;
  var_8da3990005974b01 = ["zone_downtown", "zone_downtown_dock", "zone_downtown_meadhall", "zone_downtown_middle_street"];
  function_7fd05a1a50b6c183(var_8da3990005974b01, 0);
  function_ffd2e29239fafc39(0);
  function_6c2764a488236dc3();
  scene_struct = utility::getStruct("ww_virgil_appear");

  if(scene_struct scene::get_state() != "Playing") {
    [virgil] = scene_struct scene::get_entities();

    if(virgil.link) {
      virgil.link unlink();
      virgil.link delete();
    }

    scene_struct scene::cleanup(1);
  }

  utility::flag_set("ww_reset");
  var_25d33d9d2622526c = utility::getStruct("ww_astrid");
  Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"ww_astrid");
  Astrid.path = var_25d33d9d2622526c;
  utility::flag_clear("zone_lighthouse_int_puzzle_unlocked");
  utility::flag_clear("zone_lighthouse_int_puzzle_3_unlocked");
  utility::flag_clear("zone_lighthouse_int_puzzle_4_unlocked");
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_3", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_4", 0);

  if(!utility::flag("ww_step_05_b")) {
    utility::flag_clear("zone_lighthouse_int_puzzle_2_unlocked");
    zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int_puzzle_2", 0);
  }

  utility::flag_clear("ww_step_04");
  utility::flag_clear("ww_step_04_a");
  utility::flag_clear("ww_step_04_b");
  utility::flag_clear("ww_step_04_c");
  utility::flag_clear("ww_step_04_d");
  utility::flag_clear("ww_step_05");
  utility::flag_clear("ww_step_05_a");
  utility::flag_clear("ww_step_05_b");
  utility::flag_clear("ww_step_06");
  utility::flag_clear("ww_step_06_a");
  utility::flag_clear("ww_step_06_b");
  utility::flag_clear("ww_dm_follow");
  utility::flag_clear("ww_dm_spawn_platforms");
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_709d77ab2b2005c5", #"hash_8608a512dec03657");
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_1b5b11caffa04d9a(#"hash_709d77ab2b2005c5", #"crypt_puzzle");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf1>", "<dev string:xfb>", &function_cd426d24a5d5afd8);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_cd426d24a5d5afd8() {
  level thread function_e3d9dc8cfa8463ad();
}

function private function_e3d9dc8cfa8463ad() {
  level notify(#"hash_ac2a9ea419df0e70");
  level endon(#"hash_ac2a9ea419df0e70");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_269c0a0b24041534")) {
    code = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_269c0a0b24041534");
  } else {
    code = function_6965e07e21a497ba();
  }

  iprintlnbold("<dev string:x108>" + code[0] + code[1] + code[2] + code[3]);
  var_232d398a832749e2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c98526cdf85af191");

  foreach(var_e1ef4150464200e5 in var_232d398a832749e2) {
    if(!isDefined(var_e1ef4150464200e5.object)) {
      return;
    }

    debug::sphere(var_e1ef4150464200e5.object, 10, var_e1ef4150464200e5.special && var_e1ef4150464200e5.letter == code[level.var_7da7a066d4c8cd9f.var_d423660d79252da3] ? (0, 1, 0) : (1, 0, 0), 30, "<dev string:x114>", "<dev string:x124>");
  }
}

# /