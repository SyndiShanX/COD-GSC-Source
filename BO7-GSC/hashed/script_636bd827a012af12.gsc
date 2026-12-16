/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_636bd827a012af12.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using script_194f8050b4a6d3a1;
#using script_2304453c69e996e2;
#using script_2498b7c75f1dee2d;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_33603468db56cdce;
#using script_3edd59d0d3fc3262;
#using script_400030cfadc03f31;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using script_56e2519a4d33f9a2;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5a7f5653d552ce86;
#using scripts\common\waypoint.gsc;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_734dce84c468439b;
#using script_79385a9417dacb61;
#using script_96d3ed6f46e10f4;
#using script_9b5f893c39bde3a;
#using scripts\mp\telemetry_coop.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\save;
#using scripts\common\scripted_widgets;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\anim;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\ob\systems\countdown_timer;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace ob_story_mission_utils;

function function_748eea17e27f7d83(var_76b8c083275af62d = 1) {
  region_difficulty = "difficulty_easy";

  switch (var_76b8c083275af62d) {
    default:
      region_difficulty = "difficulty_easy";
      break;
    case 2:
      region_difficulty = "difficulty_normal";
      break;
    case 3:
      region_difficulty = "difficulty_hard";
      break;
    case 4:
      region_difficulty = "difficulty_darkaether";
      break;
    case 5:
      region_difficulty = "difficulty5";
      break;
    case 6:
      region_difficulty = "difficulty6";
      break;
  }

  level.region_difficulty_manager.var_45bfc3f9664787a8.difficulty = region_difficulty;
  level.region_difficulty_manager.var_45bfc3f9664787a8.difficultyint = var_76b8c083275af62d;
}

function function_7145656aae3ae057() {
  if(isDefined(level.region_difficulty_manager.var_45bfc3f9664787a8.difficulty)) {
    return level.region_difficulty_manager.var_45bfc3f9664787a8.difficulty;
  }

  return "difficulty_undefined";
}

function function_695f0dcb1b47e6d9() {
  if(isDefined(level.region_difficulty_manager.var_45bfc3f9664787a8.difficultyint)) {
    return level.region_difficulty_manager.var_45bfc3f9664787a8.difficultyint;
  }

  return 1;
}

function function_7e7dace10145207c() {}

function function_d1036f8fc4599286(activity_name) {
  a_s_start = undefined;

  if(isDefined(activity_name)) {
    a_spawn_points = getspawnarray("mp_ob_spawn_start");
    a_s_start = [];

    foreach(spawn_point in a_spawn_points) {
      if(spawn_point.script_noteworthy == activity_name) {
        a_s_start[a_s_start.size] = spawn_point;
      }
    }

    if(a_s_start.size == 0) {
      iprintln("<dev string:x24>");

      a_s_start = undefined;
    }
  }

  return a_s_start;
}

function function_2686bb512b355040(activity_name, var_e91a77b6cacb895d) {
  a_s_start = function_d1036f8fc4599286(activity_name);

  if(!isarray(a_s_start)) {
    return;
  }

  for(i = 0; i < level.players.size; i++) {
    coop::teleport_player(level.players[i], a_s_start[i], var_e91a77b6cacb895d);
  }
}

function function_b0bc4cf3be6ad752(var_507ae67f6b877306, var_b60496d5b429ae0f, var_1914b857d0737c04) {
  var_dd6573115c117362 = getEntArray(var_507ae67f6b877306, "targetname");
  var_18712cb628f59709 = getnoentvolumearray(var_507ae67f6b877306, "targetname");
  var_48fe398512194651 = arraycombine(var_dd6573115c117362, var_18712cb628f59709);
  utility::array_thread(var_48fe398512194651, &function_2a735260e43c6b2d, var_1914b857d0737c04);

  if(isDefined(var_b60496d5b429ae0f)) {
    level thread function_b4962a1d9327dacf(var_b60496d5b429ae0f, var_48fe398512194651);
  }
}

function function_2a735260e43c6b2d(var_1914b857d0737c04) {
  self endon(#"death");
  self endon(#"hash_24928a6c9cd6611f");

  while(true) {
    self waittill(#"trigger", triggerer);

    if(ob::nightmare()) {
      if(triggerer.classname == "script_vehicle") {
        vehicle = triggerer;

        foreach(occupant in vehicle.occupants) {
          if(!isPlayer(occupant) || !isalive(occupant)) {
            continue;
          }

          data = {
            #exittype: "INVOLUNTARY", #allowairexit: 1
          };
          thread vehicle_occupancy::exit(vehicle, vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, occupant), occupant, data, 1);
          occupant val::reset_all("vehicle_occupant");
        }
      }

      if(triggerer.var_86184f3722256cb4 == 1) {
        return;
      }

      player = triggerer;

      if(!player.var_26bcb229e9c1fb8c) {
        if(isDefined(level.var_6ac65a56e9e60396)) {
          structs = function_d1036f8fc4599286(level.var_6ac65a56e9e60396);

          if(structs.size) {
            player thread function_46a15fc0faec0c82(self, structs);
          }
        }
      }
    }

    if(!isPlayer(triggerer)) {
      continue;
    }

    player = triggerer;

    if(!player.var_26bcb229e9c1fb8c) {
      if(var_1914b857d0737c04.fails) {
        player.var_a2a2c3e5ca1c23b = (player.var_a2a2c3e5ca1c23b ?? 0) + 1;

        if(player.var_a2a2c3e5ca1c23b > var_1914b857d0737c04.fails) {
          player thread function_46a15fc0faec0c82(self, var_1914b857d0737c04.structs);
          player.var_a2a2c3e5ca1c23b = undefined;
          waitframe();
          continue;
        }
      } else {
        player.var_a2a2c3e5ca1c23b = undefined;
      }

      player thread function_46a15fc0faec0c82(self);
    }

    waitframe();
  }
}

function function_46a15fc0faec0c82(trigger, var_4a625b5d6feb1618) {
  player = self;
  player endon(#"death_or_disconnect");
  var_f2ed17ffcf433977 = var_4a625b5d6feb1618 ?? utility::getStructArray(trigger.target, "targetname");

  if(!isDefined(var_f2ed17ffcf433977) || var_f2ed17ffcf433977.size <= 0) {
    iprintlnbold("<dev string:x61>");

    return;
  }

  player freezecontrols(1);
  waitframe();
  player notify(#"player_teleport_start");
  var_f2ed17ffcf433977 = sortbydistance(var_f2ed17ffcf433977, player.origin);
  var_c2e33096abc73b4d = undefined;

  for(i = 0; i < var_f2ed17ffcf433977.size; i++) {
    players = getplayersinradius(var_f2ed17ffcf433977[i].origin, 32);

    if(players.size == 0) {
      var_c2e33096abc73b4d = var_f2ed17ffcf433977[i];
      break;
    }
  }

  if(!var_c2e33096abc73b4d) {
    var_c2e33096abc73b4d = var_f2ed17ffcf433977[0];
  }

  player telemetry_coop::function_48065623105118c3();
  player.var_26bcb229e9c1fb8c = 1;
  player playsoundtoplayer("evt_plr_out_of_bounds_respawn_fall", player);
  player notify(#"skydive_end");
  player setvelocity((0, 0, 0));
  player function_fa215e46adf60c7d();
  player skydive_interrupt();
  player dontinterpolate();
  player function_5c764e554642cf04();
  player thread function_909630e8d19e7cf();
  fade_time = 0.25;
  player hud_util::fade_out(fade_time, "white");
  wait fade_time;

  iprintlnbold("<dev string:xab>");

  player setOrigin(var_c2e33096abc73b4d.origin, 1);
  player setplayerangles(var_c2e33096abc73b4d.angles, 1);
  player playsoundtoplayer("evt_plr_out_of_bounds_respawn", player);
  wait fade_time;
  player hud_util::fade_in(fade_time, "white");
  player freezecontrols(0);
  player.var_26bcb229e9c1fb8c = 0;
  player notify(#"hash_f748f19c333879e8");
  namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 3, undefined, player);
}

function function_b4962a1d9327dacf(var_b60496d5b429ae0f, var_48fe398512194651) {
  level utility::flag_wait(var_b60496d5b429ae0f);

  foreach(trig in var_48fe398512194651) {
    trig notify(#"hash_24928a6c9cd6611f");

    if(isent(trig)) {
      trig delete();
    }
  }
}

function function_909630e8d19e7cf() {
  self endon(#"disconnect");
  self endon(#"hash_f748f19c333879e8");
  self waittill(#"death");
  hud_util::fade_in(0, "white");
  self.var_26bcb229e9c1fb8c = 0;
}

function function_bc948fc39bbbb4bc(var_94d1ab5da995e573, str_id) {
  if(var_94d1ab5da995e573) {
    if(player::isinlaststand(self)) {
      val::set(str_id, "fire", 0);
    }

    val::set(str_id, "weapon", 0);
    val::set(str_id, "allow_movement", 0);
    val::set(str_id, "ignoreme", 1);
    val::set(str_id, "freezecontrols", 1);
    val::set(str_id, "killstreaks", 0);
    val::set(str_id, "show_hud", 0);
    val::set(str_id, "interactions", 0);
    val::set(str_id, "usability", 0);
    val::set(str_id, "allow_revive_teammate", 0);
    val::set(str_id, "damage", 0);
    val::set(str_id, "vehicle_use", 0);
    return;
  }

  val::reset_all(str_id);
}

function function_951c981f223e8243(spawnstructs) {
  if(!isDefined(level.on_player_spawned_starts)) {
    level.on_player_spawned_starts = [];
  }

  if(spawnstructs.size > 0 && isstruct(spawnstructs[0]) && isDefined(spawnstructs[0].origin)) {
    level.on_player_spawned_starts = spawnstructs;

    for(iplayer = 0; iplayer < level.players.size && iplayer < level.on_player_spawned_starts.size; iplayer++) {
      player = level.players[iplayer];
      start = level.on_player_spawned_starts[iplayer];

      if(!isPlayer(player) || !isDefined(start.origin)) {
        continue;
      }

      player.var_30ee31fc6dba492a = start.origin;
      player.var_5acd906128ef37bd = start.angles;
    }

    return;
  }

  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae(level.var_a382d6287e313bba);
}

function function_9187113603e3519(player, animname, anime, var_ce9b4efa84bfbd08 = 0.5, var_a44c0f554eac2f99 = undefined, gunless = 0) {
  if(!isDefined(var_a44c0f554eac2f99)) {
    var_a44c0f554eac2f99 = self;
  }

  if(var_ce9b4efa84bfbd08 > 0) {
    player.linktoent = player utility::spawn_tag_origin(player.origin, player getplayerangles(0));
    player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 0, 0, 1, 0);
    player.linktoent moveTo(var_a44c0f554eac2f99.origin, var_ce9b4efa84bfbd08, 0.05, 0.05);
    player.linktoent rotateTo(var_a44c0f554eac2f99.angles, var_ce9b4efa84bfbd08, 0.05, 0.05);
  }

  if(gunless) {
    var_ed2a546b70aa8095 = function_1ba6b994c69e7065(player, var_ce9b4efa84bfbd08);
    wait var_ed2a546b70aa8095;
  }

  create_player_rig(player, animname);
  anim_mp::anim_player_solo(player, player.var_9c077eda1131c35f, anime);

  if(gunless) {
    player thread inventory_utility::takegunlessweapon();
  }

  remove_player_rig(player);
}

function function_1ba6b994c69e7065(player, var_ce9b4efa84bfbd08) {
  var_a0892d74cbac4dc7 = gettime();
  player inventory_utility::givegunlessweapon();
  var_1cf22deb50656964 = gettime();
  return max(0, var_ce9b4efa84bfbd08 - (var_1cf22deb50656964 - var_a0892d74cbac4dc7) / 1000);
}

function create_player_rig(player, animname) {
  player.animname = animname;
  var_9c077eda1131c35f = spawn("script_arms", player.origin, 0, 0, player);
  player.var_9c077eda1131c35f = var_9c077eda1131c35f;
  var_9c077eda1131c35f.origin = player.origin;
  var_9c077eda1131c35f.angles = player.angles;
  var_9c077eda1131c35f.player = player;
  var_9c077eda1131c35f.animname = animname;
  var_9c077eda1131c35f useanimtree(level.scr_animtree[animname]);
  var_9c077eda1131c35f.updatedversion = 1;
  var_9c077eda1131c35f hide(1);
  var_9c077eda1131c35f showonlytoplayer(player);
  player playerlinktoabsolute(var_9c077eda1131c35f, "tag_player");
}

function remove_player_rig(player) {
  player notify(#"remove_rig");
  player unlink();
  player stopviewmodelanim();

  if(player.var_9c077eda1131c35f) {
    if(player.var_9c077eda1131c35f islinked()) {
      player.var_9c077eda1131c35f unlink();
    }

    player.var_9c077eda1131c35f delete();
  }
}

function function_5d03384bb6625b2e(var_6b5bb36852ce83aa = 0) {
  players = level.players;

  foreach(player in players) {
    if(player.sessionstate != "playing") {
      players = arrayremove(players, player);
    }

    if(var_6b5bb36852ce83aa && player player::isinlaststand()) {
      players = arrayremove(players, player);
    }
  }

  return players;
}

function function_a3fe3162ab9f95f3(var_31fca1348e82e1a2, var_570adf05842ae792, var_41cdbebf0a2d6a8a, scriptable_part, var_31bfe7041ba1c754 = (0, 0, 0), var_c6e67faf3395bcb2 = #"visible", var_ab79ca4f34f7532c = #"hidden") {
  var_be5eb81be0e4f2ea = spawnscriptable(var_570adf05842ae792, var_31fca1348e82e1a2, var_31bfe7041ba1c754);
  interaction::function_2558ae94964fd952(var_be5eb81be0e4f2ea, var_41cdbebf0a2d6a8a);
  var_be5eb81be0e4f2ea function_7653c765b6c7b815();
  var_be5eb81be0e4f2ea.scriptable_part = scriptable_part;
  var_be5eb81be0e4f2ea.var_c6e67faf3395bcb2 = var_c6e67faf3395bcb2;
  var_be5eb81be0e4f2ea.var_ab79ca4f34f7532c = var_ab79ca4f34f7532c;
  return var_be5eb81be0e4f2ea;
}

function function_c6e736cde48c3fe0(scriptable, squad_leader, var_f0e96d5349fbc992 = 48, var_a61316b87ec66c66 = 0) {
  var_23c610a7d97adb6c = var_a61316b87ec66c66 ? "sat_ob_objectivemarker_storymissionstart" : undefined;
  squad = squad_leader squad_utility::getsquadmembers(squad_leader.team);

  if(!isDefined(scriptable.objective_id)) {
    objective_id = function_b9cb179f9577f32a(scriptable.origin, var_f0e96d5349fbc992, squad, var_23c610a7d97adb6c);
    scriptable.objective_id = objective_id;
  } else {
    function_b4f8ffb53f1b8f04(scriptable.objective_id, squad);
  }

  scriptable setscriptablepartstate(scriptable.scriptable_part, scriptable.var_c6e67faf3395bcb2);

  foreach(player in squad) {
    scriptable enablescriptableplayeruse(player);
  }
}

function function_688cddd74c21cd39(scriptable, squad_leader) {
  squad = squad_leader squad_utility::getsquadmembers(squad_leader.team);

  if(isDefined(scriptable.objective_id)) {
    function_356faab252b1720a(scriptable.objective_id, squad);
  }

  scriptable setscriptablepartstate(scriptable.scriptable_part, scriptable.var_c6e67faf3395bcb2);

  foreach(player in squad) {
    scriptable disablescriptableplayeruse(player);
  }
}

function function_6314f03dfe2adbc5(var_94d1ab5da995e573 = 1) {
  level.var_1fe9ae2fed8cc836 = var_94d1ab5da995e573;
}

function function_d8ac17b321722058() {}

function function_56960723e6738b6c(ob_activity_name, var_4a1d9581626cb3f6, var_c1755bc470c6e142, var_3172cc47163b6d34, var_2ec40eb41a3473d8, var_1288e7582a6bdb5, var_a48e2baba70253e9 = 1, var_37b53ff85831ed1c = 1, z_offset = 32, var_5c1f800a3c13ca38, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d) {
  if(!var_c1755bc470c6e142) {
    var_c1755bc470c6e142 = {
      #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"};
  }

  level thread namespace_5e1dd1f448586556::function_5e1dd1f448586556(&function_55b3307d41ec4624, var_4a1d9581626cb3f6, var_3172cc47163b6d34, var_2ec40eb41a3473d8, var_1288e7582a6bdb5, var_c1755bc470c6e142, var_37b53ff85831ed1c, var_a48e2baba70253e9, z_offset, var_5c1f800a3c13ca38, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d);
  waitframe();

  if(isDefined(ob_activity_name)) {
    thread function_689502f655e7322f(ob_activity_name);
  }
}

function function_55b3307d41ec4624(var_aa23cefad18cb0ef) {
  if(!var_aa23cefad18cb0ef.origin) {
    if(var_aa23cefad18cb0ef.var_dc21504e32f2eda6.id) {
      objidpoolmanager::returnobjectiveid(var_aa23cefad18cb0ef.var_dc21504e32f2eda6.id);
      var_aa23cefad18cb0ef.var_dc21504e32f2eda6 = undefined;
    }

    if(var_aa23cefad18cb0ef.var_6981b8d2b2c9b3c0.id) {
      objidpoolmanager::returnobjectiveid(var_aa23cefad18cb0ef.var_6981b8d2b2c9b3c0.id);
      var_aa23cefad18cb0ef.var_6981b8d2b2c9b3c0 = undefined;
    }

    return;
  }

  if(!var_aa23cefad18cb0ef.var_dc21504e32f2eda6.id) {
    bundle = var_aa23cefad18cb0ef.waypoint.data.var_c1755bc470c6e142;
    var_aa23cefad18cb0ef.var_dc21504e32f2eda6 = {
      #state: "", #id: function_4b3016572e74f2c1(isstruct(bundle) ? bundle.objective : bundle)
    };
    objective_sethideelevation(var_aa23cefad18cb0ef.var_dc21504e32f2eda6.id, var_aa23cefad18cb0ef.waypoint.data.var_6f58bdb65b55705a);

    if(isstruct(bundle)) {
      var_aa23cefad18cb0ef.var_6981b8d2b2c9b3c0 = {
        #state: "", #id: function_4b3016572e74f2c1(bundle.waypoint)
      };
      objective_sethideelevation(var_aa23cefad18cb0ef.var_6981b8d2b2c9b3c0.id, var_aa23cefad18cb0ef.waypoint.data.var_6f58bdb65b55705a);
    }
  }

  if(var_aa23cefad18cb0ef.var_dc21504e32f2eda6.id) {
    var_aa23cefad18cb0ef thread function_554d82609324bcf0(self);
  }
}

function private function_4b3016572e74f2c1(bundle) {
  bundlexhash = hashcat(%"hash_334a4b8da1c7fd3f", bundle);
  var_1348ae8d95a313d0 = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(bundlexhash);

  if(isDefined(var_1348ae8d95a313d0) && var_1348ae8d95a313d0 != -1) {
    objective_removeallfrommask(var_1348ae8d95a313d0);
    objective_addclienttomask(var_1348ae8d95a313d0, self);
    objective_showtoplayersinmask(var_1348ae8d95a313d0);
    objective_setplayintro(var_1348ae8d95a313d0, 0);
  } else {
    assertmsg("<dev string:xd5>" + getxhashsourcename(bundlexhash));
  }

  return var_1348ae8d95a313d0;
}

function private function_554d82609324bcf0(player) {
  self notify(#"hash_ee78c2d16bd0408f");
  self endon(#"hash_ee78c2d16bd0408f");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self endon(#"hash_5a5522484fb8382a");
  wait 0.25;
  origin = function_e26af94e909b88ba(player);
  marker = self.var_6981b8d2b2c9b3c0.id && !self.var_68f6ba82f82341ed ? self.var_6981b8d2b2c9b3c0 : self.var_dc21504e32f2eda6;
  objidpoolmanager::update_objective_position(marker.id, origin);
  self.var_f6419ccac6eff8e4 = undefined;

  if(self.var_a48e2baba70253e9 && !self.var_68f6ba82f82341ed) {
    var_cc35f8266f2f1505 = player waypoint::function_9d574fd4df1af10f();

    foreach(var_49af60e20ebf8394 in var_cc35f8266f2f1505) {
      if(var_49af60e20ebf8394.var_dc21504e32f2eda6.id == self.var_dc21504e32f2eda6.id) {
        continue;
      }

      var_c92885bb7c51279e = var_49af60e20ebf8394 function_e26af94e909b88ba(player);

      if(!var_49af60e20ebf8394.var_f6419ccac6eff8e4 && distancesquared(origin, var_c92885bb7c51279e) <= 1024) {
        self.var_f6419ccac6eff8e4 = 1;
        break;
      }
    }
  }

  if(self.var_f6419ccac6eff8e4) {
    if(self.var_6981b8d2b2c9b3c0.id && !self.var_68f6ba82f82341ed) {
      self.var_dc21504e32f2eda6 function_98ed90d7a45c80ba("empty");
    }

    marker function_98ed90d7a45c80ba("empty");
    return;
  }

  if(self.var_6981b8d2b2c9b3c0.id) {
    var_455657c0122f69e4 = self.var_68f6ba82f82341ed ? self.var_6981b8d2b2c9b3c0 : self.var_dc21504e32f2eda6;
    var_455657c0122f69e4 function_98ed90d7a45c80ba("empty");
  }

  marker function_98ed90d7a45c80ba(!self.waypoint.data.var_37b53ff85831ed1c || self.var_68f6ba82f82341ed ? "current" : "active");
}

function private function_98ed90d7a45c80ba(state) {
  if(self.state != state) {
    self.state = state;
    objective_state(self.id, state);
  }
}

function private function_e26af94e909b88ba(player) {
  origin = self.origin;
  var_4f7b74c5c9df434b = !self.var_68f6ba82f82341ed && !self.var_3e509260f3e3f2a4;

  if(self.var_f3b59f9269a0cfae) {
    var_797bca6393af3b4a = player namespace_5e1dd1f448586556::function_ce3c53ff7662012e(self.origin);

    if(var_797bca6393af3b4a) {
      origin = var_797bca6393af3b4a.origin;
      var_4f7b74c5c9df434b &= !var_797bca6393af3b4a.var_f9e656b1894a327c;
    }
  }

  if(var_4f7b74c5c9df434b) {
    return (getgroundposition(origin, 6, 500, 0) + (0, 0, self.z_offset));
  }

  return origin + (self.var_68f6ba82f82341ed ? self.waypoint.data.var_188b36f6a8c963d : (0, 0, 0));
}

function function_49e5ca8428537e14(ob_activity_name, var_3ca8aff3d1e9fc14, var_cfb0a4fa7c25a4a5, z_offset = 32, var_2e66ac816a078895 = 0, var_959ca5265664189f = 0) {
  assert(isDefined(ob_activity_name), "<dev string:x106>");
  assert(isDefined(var_3ca8aff3d1e9fc14), "<dev string:x14a>");

  if(isDefined(var_cfb0a4fa7c25a4a5)) {
    level endon(var_cfb0a4fa7c25a4a5);
  }

  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_b562cf166ddfb76b = spawnStruct();
  var_b562cf166ddfb76b.obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_location", 0, 1);
  waitframe();

  if(!var_959ca5265664189f) {
    thread function_689502f655e7322f(ob_activity_name);
  }

  var_c7b1aae8162d8b58 = 0;
  var_b562cf166ddfb76b.struct_array = function_42090a66c6e40d99(var_3ca8aff3d1e9fc14);
  var_b562cf166ddfb76b.obj_id = function_b9cb179f9577f32a(var_b562cf166ddfb76b.struct_array[0].origin);
  objidpoolmanager::objective_set_play_intro(var_b562cf166ddfb76b.obj_id, !var_2e66ac816a078895);
  objidpoolmanager::objective_set_play_outro(var_b562cf166ddfb76b.obj_id, !var_2e66ac816a078895);
  objidpoolmanager::objective_playermask_showtoall(var_b562cf166ddfb76b.obj_id);
  function_2b8e3d3ae2a6414a(var_b562cf166ddfb76b.obj_id, 1);
  waitframe();

  while(var_c7b1aae8162d8b58 < var_b562cf166ddfb76b.struct_array.size) {
    objidpoolmanager::update_objective_position(var_b562cf166ddfb76b.obj_id, var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].origin + (0, 0, z_offset));

    foreach(player in level.players) {
      thread function_9655c5ac2ca33fe(var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58);
    }

    var_b562cf166ddfb76b waittill(#"update_objective_position", var_c7b1aae8162d8b58);

    if(isDefined(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag)) {
      level utility::flag_set(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag);
    }

    var_c7b1aae8162d8b58++;
  }

  function_356faab252b1720a(var_b562cf166ddfb76b.obj_id);

  if(isDefined(var_cfb0a4fa7c25a4a5)) {
    level notify(var_cfb0a4fa7c25a4a5);
  }
}

function function_42090a66c6e40d99(var_3ca8aff3d1e9fc14) {
  struct_array = [];
  var_a7e592730ca3725f = utility::getStruct(var_3ca8aff3d1e9fc14, "targetname");

  while(true) {
    struct_array[struct_array.size] = var_a7e592730ca3725f;

    if(!isDefined(var_a7e592730ca3725f.target)) {
      break;
    }

    var_4284f14914bb21db = utility::getStruct(var_a7e592730ca3725f.target, "targetname");

    if(!isDefined(var_4284f14914bb21db)) {
      return;
    }

    var_a7e592730ca3725f = var_4284f14914bb21db;
    waitframe();
  }

  return struct_array;
}

function function_9655c5ac2ca33fe(var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58) {
  player endon(#"death");
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  var_b562cf166ddfb76b endon(#"update_objective_position");
  waitframe();

  if(isDefined(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag_wait)) {
    level utility::flag_wait(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag_wait);
  } else {
    var_7ae605d773736268 = squared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].radius);

    while(distance2dsquared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].origin, player.origin) > var_7ae605d773736268) {
      waitframe();
    }
  }

  var_b562cf166ddfb76b notify(#"update_objective_position", var_c7b1aae8162d8b58);
}

function function_689502f655e7322f(var_930bd298a1235e7d, value, time_remaining) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_d3aa02fc5d62637d(var_930bd298a1235e7d, level.players);

  if(isDefined(value)) {
    namespace_b451b5202140ccde::function_855fd697c30b090c(value);
  }

  if(isDefined(time_remaining)) {
    namespace_b451b5202140ccde::function_e2652264f8a4b37c(time_remaining, level.players);
  }
}

function function_a20b40a12195dad1(objective_marker, players) {
  waitframe();

  if(!players || players.size <= 0) {
    players = level.players;
  }

  foreach(player in players) {
    origin = objective_getlocation(objective_marker, 0);
    var_fde0095eb6897bea = player calloutmarkerping::function_5d7b7302e94b97c2(objective_marker, origin);

    if(isDefined(var_fde0095eb6897bea)) {
      player thread calloutmarkerping::function_3c501da3379eca0a(player, var_fde0095eb6897bea, undefined, ["death_or_disconnect"]);
    }

    if(!isDefined(player.var_100965a2898fa20b)) {
      player.var_100965a2898fa20b = [];
    }

    player.var_100965a2898fa20b[objective_marker] = var_fde0095eb6897bea;
  }
}

function function_6c52650cb36dd9d3(objective_marker, players) {
  if(!isDefined(objective_marker)) {
    return;
  }

  function_e7dea8423bedc2b6(objective_marker, players);

  if(!players || players.size <= 0) {
    players = level.players;
  }

  foreach(player in players) {
    if(isDefined(player.var_100965a2898fa20b[objective_marker])) {
      player.var_100965a2898fa20b[objective_marker] = undefined;
    }
  }
}

function function_e7dea8423bedc2b6(objective_marker, players) {
  if(!players || players.size <= 0) {
    players = level.players;
  }

  foreach(player in players) {
    if(!isDefined(player.var_100965a2898fa20b[objective_marker]) || !player calloutmarkerping::isowner(player.var_100965a2898fa20b[objective_marker])) {
      continue;
    }

    player calloutmarkerping::function_7c0ee9d4b604e6d6(player.var_100965a2898fa20b[objective_marker]);
  }
}

function function_315d79883d962ba7(value, max) {
  activity_instance = self;
  namespace_b451b5202140ccde::setprogress(value, max, level.players);
}

function function_31f2c265b77aa2c1(difficulty) {
  namespace_b451b5202140ccde::setdifficulty(difficulty, level.players);
}

function function_52b66f28b690b7cd(timeinseconds) {
  namespace_b451b5202140ccde::function_e2652264f8a4b37c(timeinseconds, level.players);
}

function function_b3e9457491e7af72(var_930bd298a1235e7d, players, value, time_remaining, state = 2, difficulty = undefined) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_d3aa02fc5d62637d(var_930bd298a1235e7d, players, state);

  if(isDefined(value)) {
    namespace_b451b5202140ccde::function_fe5a48019d0d2e33(value, players);
  }

  if(isDefined(time_remaining)) {
    namespace_b451b5202140ccde::function_e2652264f8a4b37c(time_remaining, players);
  }

  if(isDefined(difficulty)) {
    namespace_b451b5202140ccde::setdifficulty(difficulty, players);
  }
}

function function_df17069800bcd43() {
  activity_instance = self;
  namespace_b451b5202140ccde::function_dac15947c2d451e9(level.players);
}

function function_94bd9141862a4ba6(players) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_dac15947c2d451e9(players);
}

function private function_95bc3e670c16c041(player, var_930bd298a1235e7d) {
  level endon(#"game_ended");
  player endon(#"death");
  player endon(#"disconnect");
  player notifyonplayercommand("toggle_map", "+focus");
  player notifyonplayercommand("toggle_map_kbm", "togglemap");

  while(true) {
    if(player istacmapactive()) {
      player utility::waittill_any("toggle_map", "toggle_map_kbm");
    }

    result = player utility::waittill_any_in_array_or_timeout(["toggle_map", "toggle_map_kbm"], 5);

    if(result == "timeout" && !player istacmapactive()) {
      namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);

      if(isDefined(self.var_b8a81212f5cac515) && self.var_b8a81212f5cac515.size > 0) {
        foreach(obj_id in self.var_b8a81212f5cac515) {
          function_f8ad706c61de1955(obj_id, [player]);
        }
      }

      player utility::waittill_any("toggle_map", "toggle_map_kbm");
      namespace_b451b5202140ccde::function_d3aa02fc5d62637d(var_930bd298a1235e7d, [player]);

      if(isDefined(self.var_b8a81212f5cac515) && self.var_b8a81212f5cac515.size > 0) {
        foreach(obj_id in self.var_b8a81212f5cac515) {
          function_b4f8ffb53f1b8f04(obj_id, [player]);
        }
      }
    }
  }

  player notifyonplayercommandremove("toggle_map", "+focus");
  player notifyonplayercommandremove("toggle_map_kbm", "togglemap");
}

function function_b6384ff1268c6282() {
  self notify(#"hash_c193e2fa73158792");
  self endon(#"hash_c193e2fa73158792");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", message);

    switch (message) {
      case #"hash_8a66337b71ccec4c":
        self notify(#"hash_c7eecb7d7db80288");
        break;
      case #"hash_899f65d5013659d0":
        self notify(#"hash_a97f19e0cc759bc4");
        break;
    }
  }
}

function function_b0fb462142682571(var_23282659da705907, a_players, z_offset = 32) {
  obj_id = function_804834359f20ef5a(var_23282659da705907, z_offset, a_players);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  return obj_id;
}

function function_c5f68c5406e92c4d(obj_origin, a_players, var_cb376812bb809328 = 0, z_offset = 32) {
  var_2458f64ebcf5f627 = var_cb376812bb809328 ? "sat_ob_objectivemarker_storymissionstart" : "sat_ob_objectivemarker_location";
  obj_id = function_b9cb179f9577f32a(obj_origin, z_offset, a_players, var_2458f64ebcf5f627);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  return obj_id;
}

function function_d5c26a8718a339cd(obj_id, a_players) {
  function_b4f8ffb53f1b8f04(obj_id, a_players);
  function_2b8e3d3ae2a6414a(obj_id, 0);
}

function function_bf67716fb8dfd3d4(obj_id, a_players) {
  function_f8ad706c61de1955(obj_id, a_players);
  function_2b8e3d3ae2a6414a(obj_id, 1);
}

function function_db37c902cddcf209(obj_id, a_players) {
  function_356faab252b1720a(obj_id, a_players);
}

function function_b9cb179f9577f32a(obj_origin, z_offset = 0, a_players, var_2458f64ebcf5f627 = "sat_ob_objectivemarker_storymissionmain", var_a5963fd6f5dfd4e1 = 1, var_82cbdb7aaa4626db = 0, var_d887717ef35fee6a = 1) {
  profilestart();

  if(!isDefined(obj_origin)) {
    iprintln("<dev string:x19d>");

    profilestop();
    return;
  }

  if(isPlayer(self)) {
    self endon(#"death_or_disconnect");
  } else {
    self endon(#"activity_ended", #"instance_destroyed");
  }

  if(!isDefined(self)) {
    profilestop();
    return;
  } else if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3(var_2458f64ebcf5f627);
  self.var_b8a81212f5cac515[self.var_b8a81212f5cac515.size] = obj_id;

  if(var_a5963fd6f5dfd4e1) {
    objidpoolmanager::objective_set_play_intro(obj_id, 1);
    objidpoolmanager::objective_set_play_outro(obj_id, 1);
  } else {
    objidpoolmanager::objective_set_play_intro(obj_id, 0);
    objidpoolmanager::objective_set_play_outro(obj_id, 0);
  }

  objidpoolmanager::update_objective_position(obj_id, obj_origin + (0, 0, z_offset));
  objidpoolmanager::function_47538e88c008b84b(obj_id);
  function_b4f8ffb53f1b8f04(obj_id, a_players, var_82cbdb7aaa4626db);
  function_2b8e3d3ae2a6414a(obj_id, var_d887717ef35fee6a);
  profilestop();
  return obj_id;
}

function function_804834359f20ef5a(var_23282659da705907, z_offset = 80, a_players) {
  profilestart();

  if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  if(isDefined(self.var_9be376218db54aba)) {
    obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3(self.var_9be376218db54aba);
  } else {
    obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_location");
  }

  self.var_b8a81212f5cac515[self.var_b8a81212f5cac515.size] = obj_id;
  objidpoolmanager::objective_set_play_intro(obj_id, 1);
  objidpoolmanager::objective_set_play_outro(obj_id, 1);
  objidpoolmanager::update_objective_onentity(obj_id, var_23282659da705907);
  objidpoolmanager::update_objective_setzoffset(obj_id, z_offset);
  function_b4f8ffb53f1b8f04(obj_id, a_players);
  function_2b8e3d3ae2a6414a(obj_id, 1);
  profilestop();
  return obj_id;
}

function function_b4f8ffb53f1b8f04(obj_id, a_players, var_82cbdb7aaa4626db) {
  if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  if(isDefined(obj_id)) {
    if(isarray(obj_id)) {
      var_739b761382aa3203 = obj_id;
    } else {
      var_739b761382aa3203 = [obj_id];
    }
  } else {
    var_739b761382aa3203 = self.var_b8a81212f5cac515;
  }

  foreach(obj_id in var_739b761382aa3203) {
    assert(arraycontains(self.var_b8a81212f5cac515, obj_id), "<dev string:x1e3>");

    if(!isDefined(a_players)) {
      objidpoolmanager::objective_playermask_showtoall(obj_id);
    } else {
      foreach(player in a_players) {
        objidpoolmanager::objective_playermask_addshowplayer(obj_id, player);
      }
    }

    function_2b8e3d3ae2a6414a(obj_id, 0);

    if(var_82cbdb7aaa4626db) {
      thread function_a20b40a12195dad1(obj_id, a_players);
    }
  }
}

function function_f8ad706c61de1955(obj_id, a_players) {
  if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  if(isDefined(obj_id)) {
    if(isarray(obj_id)) {
      var_b27e7e8baa89dbe = obj_id;
    } else {
      var_b27e7e8baa89dbe = [obj_id];
    }
  } else {
    var_b27e7e8baa89dbe = self.var_b8a81212f5cac515;
  }

  foreach(obj_id in var_b27e7e8baa89dbe) {
    assert(arraycontains(self.var_b8a81212f5cac515, obj_id), "<dev string:x1e3>");

    if(!isDefined(a_players)) {
      objidpoolmanager::objective_playermask_hidefromall(obj_id);
    } else {
      foreach(player in a_players) {
        objidpoolmanager::objective_playermask_hidefrom(obj_id, player);
      }
    }

    function_2b8e3d3ae2a6414a(obj_id, 1);
    function_e7dea8423bedc2b6(obj_id, a_players);
  }
}

function function_356faab252b1720a(obj_id, players) {
  if(isPlayer(self)) {
    self endon(#"death_or_disconnect");
  }

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  if(isDefined(obj_id)) {
    if(isarray(obj_id)) {
      var_6700fe567cc8f0ef = obj_id;
    } else {
      var_6700fe567cc8f0ef = [obj_id];
    }
  } else {
    var_6700fe567cc8f0ef = self.var_b8a81212f5cac515;
  }

  foreach(obj_id in var_6700fe567cc8f0ef) {
    if(arraycontains(self.var_b8a81212f5cac515, obj_id)) {
      function_6c52650cb36dd9d3(obj_id, players);
      self.var_b8a81212f5cac515 = arrayremove(self.var_b8a81212f5cac515, obj_id);
      namespace_d7fa4530141146a5::function_501e44ea1cb9219d(obj_id);
    }
  }
}

function function_c74ebb143a777f9a() {
  if(!isDefined(level.objectiveidpool.active) || level.objectiveidpool.active.size == 0) {
    return;
  }

  foreach(obj in level.objectiveidpool.active) {
    if(objidpoolmanager::function_fb05d646a96ed99e(obj.objid)) {
      continue;
    }

    objidpoolmanager::returnobjectiveid(obj.objid);
  }
}

function function_ab06e28322870f4(obj_origin, var_a0ba6d83e3c5a462, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  var_8acf37bb8e644fd0 = spawnquestcircle("Quest_Ob", obj_origin[0], obj_origin[1], var_a0ba6d83e3c5a462, undefined);
  self.var_e2ea023d354f6c8c[self.var_e2ea023d354f6c8c.size] = var_8acf37bb8e644fd0;
  function_ea26b2af32d9cfda(var_8acf37bb8e644fd0, a_players);
  return var_8acf37bb8e644fd0;
}

function function_ea26b2af32d9cfda(var_8acf37bb8e644fd0, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x20b>");

  if(isDefined(a_players)) {
    foreach(player in a_players) {
      var_8acf37bb8e644fd0 showtoplayer(player);
    }

    return;
  }

  var_8acf37bb8e644fd0 show();
}

function function_2006c93a321c0277(var_8acf37bb8e644fd0, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x20b>");

  if(isDefined(a_players)) {
    foreach(player in a_players) {
      var_8acf37bb8e644fd0 hidefromplayer(player);
    }

    return;
  }

  var_8acf37bb8e644fd0 hide();
}

function function_352aa3aab98a0618(var_8acf37bb8e644fd0) {
  if(!isDefined(var_8acf37bb8e644fd0)) {
    return;
  }

  if(isDefined(self)) {
    if(!isDefined(self.var_e2ea023d354f6c8c)) {
      self.var_e2ea023d354f6c8c = [];
    }

    assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x20b>");
    self.var_e2ea023d354f6c8c = arrayremove(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0);
  }

  var_8acf37bb8e644fd0 delete();
}

function function_f64e4ff11c980e4e() {}

function function_f20a9fe6c594f5b3(var_5310aea068a35a30) {
  if(var_5310aea068a35a30) {
    foreach(player in level.players) {
      foreach(player in level.players) {
        player val::set("cinematic", "allow_jump", 0);
        player val::set("cinematic", "allow_movement", 0);
        player val::set("cinematic", "crouch", 0);
        player val::set("cinematic", "prone", 0);
        player val::set("cinematic", "melee", 0);
        player val::set("cinematic", "offhand_primary_weapons", 0);
        player val::set("cinematic", "offhand_secondary_weapons", 0);
        player val::set("cinematic", "weapon", 0);
        player val::set("cinematic", "damage", 0);
        player val::set("cinematic", "killstreaks", 0);
        player val::set("cinematic", "ignoreme", 1);
        player val::set("cinematic", "freezecontrols", 1);
        player val::set("cinematic", "ads", 0);
        player val::set("cinematic", "weapon_switch", 0);
        player val::set("cinematic", "action_slot_weapon", 0);
        player val::set("cinematic", "armor", 0);
        player val::set("cinematic", "supers", 0);
        player val::set("cinematic", "show_hud", 0);
        player playerhide(1);
      }
    }

    return;
  }

  foreach(player in level.players) {
    player val::reset_all("cinematic");
    player playershow(1);
  }
}

function function_30e437309fa64903() {
  while(true) {
    if(utility::flag("story_mission_party_check_complete")) {
      return;
    }

    iprintlnbold("<dev string:x237>");

    wait 3;
  }
}

function function_b6605cd0fe35df2a(players, var_6df9fdc87392858, activity_name) {
  if(coop::function_7ca3c7aac4a3136b()) {
    if(!isarray(var_6df9fdc87392858)) {
      var_6df9fdc87392858 = [var_6df9fdc87392858];
    }

    fade_time = 0.5;

    foreach(player in players) {
      player thread hud_util::fade_out(fade_time, "black");
      player val::set("cinematic", "allow_movement", 0);
      player val::set("cinematic", "crouch", 0);
      player val::set("cinematic", "prone", 0);
      player val::set("cinematic", "melee", 0);
      player val::set("cinematic", "offhand_primary_weapons", 0);
      player val::set("cinematic", "offhand_secondary_weapons", 0);
      player val::set("cinematic", "weapon", 0);
      player val::set("cinematic", "damage", 0);
      player val::set("cinematic", "killstreaks", 0);
      player val::set("cinematic", "ignoreme", 1);
      player val::set("cinematic", "freezecontrols", 1);
      player val::set("cinematic", "ads", 0);
      player val::set("cinematic", "weapon_switch", 0);
      player val::set("cinematic", "action_slot_weapon", 0);
      player val::set("cinematic", "armor", 0);
      player val::set("cinematic", "supers", 0);
    }

    wait fade_time;

    foreach(var_55627990143f4e3b in var_6df9fdc87392858) {
      iprintlnbold(var_55627990143f4e3b);
      wait 3.5;
    }
  }

  function_2686bb512b355040(activity_name);

  foreach(player in players) {
    player val::reset_all("cinematic");
    player thread hud_util::fade_in(fade_time, "black");
  }
}

function function_ecffad6077c8f9dc(var_ecffad6077c8f9dc = 1) {
  if(var_ecffad6077c8f9dc) {
    val::set("vm_animation", "ignoreme", 1);
    val::set("vm_animation", "damage", 0);
    return;
  }

  val::reset_all("vm_animation");
}

function function_b12e83e970aa412b() {}

function function_e6799e9a19df2365(targetname, var_e9564cd22ae43276 = % "hash_2b9705ca7545e18e", var_f0d51e21121cfb61 = 4) {
  var_1a00a5a2ba836d4d = utility::getStructArray(targetname, "targetname");

  foreach(struct in var_1a00a5a2ba836d4d) {
    var_aa66026453428ae1 = (int(struct.origin[0]), int(struct.origin[1]), int(struct.origin[2]));
    cache = common_cache::spawncache(%"hash_678525efe1c116c5", var_aa66026453428ae1, struct.angles);

    if(struct.origin != var_aa66026453428ae1) {
      logstring("<dev string:x25f>" + struct.origin + "<dev string:x351>" + var_aa66026453428ae1);
    }

    if(isDefined(struct.script_noteworthy) && issubstr(struct.script_noteworthy, "ob_sat_item_select_")) {
      var_33e1f9622e337b17 = hashcat(%"itemspawnentry:", struct.script_noteworthy);
      var_6a21abb6c002bb54 = % "itemspawnentry:ob_sat_item_ammo";
      common_cache::function_a09e7cf5bad99b64(cache, [var_33e1f9622e337b17, var_6a21abb6c002bb54, var_6a21abb6c002bb54], 1);
      continue;
    }

    if(isDefined(struct.script_noteworthy) && issubstr(struct.script_noteworthy, "ob_sat_items_")) {
      var_c0c8d61469033c0 = hashcat(%"itemspawnlist:", struct.script_noteworthy) ?? var_e9564cd22ae43276;
      var_48b75d5ffb85428f = struct.script_parameters ?? var_f0d51e21121cfb61;
      common_cache::function_a136b84fc5c0dfab(cache, var_c0c8d61469033c0, var_48b75d5ffb85428f, 1);
      continue;
    }

    var_c0c8d61469033c0 = var_e9564cd22ae43276;
    var_48b75d5ffb85428f = struct.script_parameters ?? var_f0d51e21121cfb61;
    common_cache::function_a136b84fc5c0dfab(cache, var_c0c8d61469033c0, var_48b75d5ffb85428f, 1);
  }
}

function function_74568e1a469e1eba(struct_targetname, var_b60496d5b429ae0f, var_dad609719caf0c21 = 0, var_6ea9e2b9c2a094a2 = undefined, var_1ef4f95baf2e9170 = 0, var_83e99b21affeb459 = 0, var_202dc88476e1ca7e, var_f441b2b30952ec08 = 0) {
  if(var_83e99b21affeb459) {
    level._effect["cradle_cracks_ground"] = loadfxasset("vfx_sat_wc_cradle_cracks_ground_med_a");
  }

  if(!isDefined(level.var_63e86bbd3cb81383)) {
    level.var_63e86bbd3cb81383 = throttle::throttle_initialize("loot_drop_script", 1, level.framedurationseconds);
  }

  var_4bafb039caff5240 = utility::getStructArray(struct_targetname, "targetname");

  if(var_4bafb039caff5240.size == 0) {
    return;
  }

  if(isDefined(var_202dc88476e1ca7e)) {
    var_202dc88476e1ca7e = minint(var_202dc88476e1ca7e, var_4bafb039caff5240.size);
    var_4bafb039caff5240 = arrayrandomize(var_4bafb039caff5240);
  } else {
    var_202dc88476e1ca7e = var_4bafb039caff5240.size;
  }

  for(i = 0; i < var_202dc88476e1ca7e; i++) {
    var_fe68cd50dcda7fdc = var_4bafb039caff5240[i];
    var_eaa569a7b782818 = undefined;
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_fe68cd50dcda7fdc);

    if(!isDefined(var_fe68cd50dcda7fdc.angles)) {
      var_fe68cd50dcda7fdc.angles = (0, 0, 0);
    }

    var_a431d11c02d5b1fb = var_fe68cd50dcda7fdc.angles - (0, 90, 0);

    if(var_dad609719caf0c21) {
      var_cbaf484f2135e080 = common_item::function_bc5ff2958b71a708(var_fe68cd50dcda7fdc.origin, var_a431d11c02d5b1fb);
    } else {
      var_cbaf484f2135e080 = common_item::function_65c7b093a7001815(var_fe68cd50dcda7fdc.origin, var_a431d11c02d5b1fb);
    }

    var_cbaf484f2135e080.var_90cdc5dbcd319e5d = 1;
    var_cbaf484f2135e080.var_fd47e835523b473f = 1;
    var_cbaf484f2135e080.var_8d4f327170228364 = 1;
    var_cbaf484f2135e080.var_9161cf0784b6951d = 1;
    var_cbaf484f2135e080.dropradiusscale = 0;
    var_cbaf484f2135e080.var_23d3495c57d61bdf = 1;
    var_cbaf484f2135e080.var_f25da776b853019d = var_6ea9e2b9c2a094a2;
    var_5b97ae4b727ee516 = strtok(var_fe68cd50dcda7fdc.script_noteworthy, ",");
    var_456230307237d211 = "base";

    if(getdvarint(@ "hash_b10ac56024891c37", 0) > 0) {
      var_e253648c3c41f277 = getdvarint(@ "hash_b10ac56024891c37", 0);
      var_1770c474ff95cd41 = ["base", "green", "blue", "purple", "orange"];
      var_e253648c3c41f277 = clampint(var_e253648c3c41f277, 1, 5);
      var_456230307237d211 = var_1770c474ff95cd41[var_e253648c3c41f277 - 1];
    } else if(isDefined(var_5b97ae4b727ee516[1])) {
      if(isstartstr(var_5b97ae4b727ee516[1], "region_") && isDefined(function_695f0dcb1b47e6d9())) {
        region_difficulty = function_695f0dcb1b47e6d9();

        switch (var_5b97ae4b727ee516[1]) {
          case #"hash_6536cab10ab5b441":
            if(utility::percent_chance(75)) {
              var_e253648c3c41f277 = region_difficulty;
            } else if(utility::percent_chance(50)) {
              var_e253648c3c41f277 = region_difficulty + 1;
            } else {
              var_e253648c3c41f277 = region_difficulty - 1;
            }

            break;
          case #"hash_3bb983fc97af2bdc":
            if(utility::percent_chance(75)) {
              var_e253648c3c41f277 = region_difficulty;
            } else {
              var_e253648c3c41f277 = region_difficulty - 1;
            }

            var_e253648c3c41f277 = randomintrange(region_difficulty - 1, region_difficulty + 1);
            break;
          case #"hash_294284bc6ba746b6":
            if(utility::percent_chance(75)) {
              var_e253648c3c41f277 = region_difficulty;
            } else {
              var_e253648c3c41f277 = region_difficulty + 1;
            }

            break;
          case #"hash_3394d11ccc22c5dc":
            var_e253648c3c41f277 = region_difficulty - 1;
            break;
          case #"hash_cb16ee6efda2b4b6":
            var_e253648c3c41f277 = region_difficulty + 1;
            break;
          case #"hash_3d93571cd20d96e8":
          default:
            var_e253648c3c41f277 = region_difficulty;
            break;
        }

        var_1770c474ff95cd41 = ["base", "green", "blue", "purple", "orange"];
        var_e253648c3c41f277 = clampint(var_e253648c3c41f277, 1, 5);
        var_456230307237d211 = var_1770c474ff95cd41[var_e253648c3c41f277 - 1];
      } else {
        var_456230307237d211 = var_5b97ae4b727ee516[1];

        if(isDefined(var_5b97ae4b727ee516[2]) && utility::cointoss()) {
          var_456230307237d211 = var_5b97ae4b727ee516[2];
        }
      }
    }

    if(isstartstr(var_5b97ae4b727ee516[0], "zm_") || isstartstr(var_5b97ae4b727ee516[0], "ob_")) {
      var_d241a1b4b17516e6 = undefined;
      var_add573b009e9c6de = var_5b97ae4b727ee516[0];

      if(isDefined(var_456230307237d211) && var_456230307237d211 != "base") {
        var_add573b009e9c6de = var_5b97ae4b727ee516[0] + "_" + var_456230307237d211;
      }

      var_d241a1b4b17516e6 = getscriptbundle("itemspawnentry:" + var_add573b009e9c6de);

      if(isDefined(var_d241a1b4b17516e6)) {
        var_eaa569a7b782818 = item_weapon::function_b960bc85ea91de14(var_d241a1b4b17516e6, var_cbaf484f2135e080);
      }
    } else {
      switch (var_5b97ae4b727ee516[0]) {
        case #"hash_98dcd2e7e7e3c632":
        case #"hash_fa18d2f6bd57925a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_ar_sm_";
          break;
        case #"hash_589e620d9c37ef93":
        case #"hash_fa0ed9f6bd4f4e9a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_dm_sm_";
          break;
        case #"hash_ba39cac9c099d4f1":
        case #"hash_fa27bdf6bd62aa3e":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_la_sm_";
          break;
        case #"hash_2f2d546c2247838f":
        case #"hash_bb3bd3f7cd7a8a5c":
        case #"hash_fa27b9f6bd62a3f2":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_lm_sm_";
          break;
        case #"hash_40a94c5d9e4e265b":
        case #"hash_fa24ddf6bd609e07":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_me_sm_";
          break;
        case #"hash_719417cb1de832b6":
        case #"hash_fa4dbdf6bd80bf52":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_pi_sm_";
          break;
        case #"hash_23209741b93850b5":
        case #"hash_fa50b4f6bd82efbe":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sh_sm_";
          break;
        case #"hash_900cb96c552c5e8e":
        case #"hash_fa50b9f6bd82f79d":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sm_sm_";
          break;
        case #"hash_6191aaef9f922f96":
        case #"hash_fa50b6f6bd82f2e4":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sn_sm_";
          break;
        default:
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_story_";
          break;
      }

      var_eaa569a7b782818 = common_item::function_38cde6a6acb68ea6(var_9cb62c92f7bfc852 + var_456230307237d211, 1, var_cbaf484f2135e080);
    }

    if(isDefined(var_eaa569a7b782818)) {
      ammo_count = undefined;

      if(isDefined(var_fe68cd50dcda7fdc.script_ammo_clip)) {
        ammo_count = var_fe68cd50dcda7fdc.script_ammo_clip;
      } else if(isDefined(var_fe68cd50dcda7fdc.script_ammo_extra)) {
        ammo_count = var_fe68cd50dcda7fdc.script_ammo_extra;
      }

      if(isDefined(ammo_count)) {
        if(isarray(var_eaa569a7b782818)) {
          foreach(wpn in var_eaa569a7b782818) {
            wpn.weaponstockammo = ammo_count;
          }
        } else {
          var_eaa569a7b782818.weaponstockammo = ammo_count;
        }
      }

      thread function_f302452c38e46202(var_eaa569a7b782818, var_b60496d5b429ae0f, var_f441b2b30952ec08);
    }

    if(var_83e99b21affeb459) {
      playFX(utility::getfx("cradle_cracks_ground"), var_fe68cd50dcda7fdc.origin);
    }

    wait var_1ef4f95baf2e9170;
    waitframe();
  }
}

function function_958a0d193f39ddaa(struct_targetname, var_b60496d5b429ae0f, var_dad609719caf0c21 = 0, var_6ea9e2b9c2a094a2 = undefined, var_1ef4f95baf2e9170 = 0, var_83e99b21affeb459 = 0, var_d619dbb0208ed226, var_f441b2b30952ec08 = 0) {
  if(var_83e99b21affeb459) {
    level._effect["cradle_cracks_ground"] = loadfxasset("vfx_sat_wc_cradle_cracks_ground_med_a");
  }

  if(!isDefined(level.var_63e86bbd3cb81383)) {
    level.var_63e86bbd3cb81383 = throttle::throttle_initialize("loot_drop_script", 1, level.framedurationseconds);
  }

  var_f93ee7c428171e9c = utility::getStructArray(struct_targetname, "targetname");

  if(var_f93ee7c428171e9c.size == 0) {
    return;
  }

  if(isDefined(var_d619dbb0208ed226)) {
    var_d619dbb0208ed226 = minint(var_d619dbb0208ed226, var_f93ee7c428171e9c.size);
    var_f93ee7c428171e9c = arrayrandomize(var_f93ee7c428171e9c);
  } else {
    var_d619dbb0208ed226 = var_f93ee7c428171e9c.size;
  }

  for(var_5051585ca3ef1508 = 0; var_5051585ca3ef1508 < var_d619dbb0208ed226; var_5051585ca3ef1508++) {
    var_9de525f8e3d4c600 = var_f93ee7c428171e9c[var_5051585ca3ef1508];
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_9de525f8e3d4c600);
    var_20cb062e6c21e1ee = 1;

    if(isDefined(var_9de525f8e3d4c600.script_count) || isDefined(var_9de525f8e3d4c600.script_count_min) || isDefined(var_9de525f8e3d4c600.script_count_max)) {
      if(isDefined(var_9de525f8e3d4c600.script_count_max)) {
        var_412196a948eaf371 = 0;

        if(isDefined(var_9de525f8e3d4c600.script_count_min)) {
          var_412196a948eaf371 = var_9de525f8e3d4c600.script_count_min;
        }

        var_20cb062e6c21e1ee = randomintrange(var_412196a948eaf371, var_9de525f8e3d4c600.script_count_max + 1);
      } else if(isDefined(var_9de525f8e3d4c600.script_count) || isDefined(var_9de525f8e3d4c600.script_count_min)) {
        var_20cb062e6c21e1ee = var_9de525f8e3d4c600.script_count;
      }
    }

    if(var_20cb062e6c21e1ee == 0) {
      waitframe();
      continue;
    } else if(var_dad609719caf0c21 && var_20cb062e6c21e1ee == 1) {
      if(!isDefined(var_9de525f8e3d4c600.angles)) {
        var_9de525f8e3d4c600.angles = (0, 0, 0);
      }

      switch (var_9de525f8e3d4c600.script_noteworthy) {
        case #"hash_edfcca2b8fe9abe0":
          var_9de525f8e3d4c600.angles += (-90, 0, 0);
          var_9de525f8e3d4c600.origin += anglestoup(var_9de525f8e3d4c600.angles) * -5;
          break;
        case #"hash_a40b479c6ab366":
          var_9de525f8e3d4c600.origin += anglestoup(var_9de525f8e3d4c600.angles) * -1;
          break;
        case #"hash_e20a1cb721478068":
          var_9de525f8e3d4c600.angles += (0, -180, 0);
          break;
        case #"hash_557ba94ba739c4c":
        case #"hash_3455fe1fe35951ab":
        case #"hash_419eab1e8a7645bb":
        case #"hash_45e32d5105d66e18":
        case #"hash_49112deb8c7b381e":
        case #"hash_4a8ef2d0cc3b55f6":
        case #"hash_4ed02928ce59f855":
        case #"hash_6a7008c7d35dbd31":
        case #"hash_724516071c9bb3b5":
        case #"hash_bf62c5c4f75e5dd7":
        case #"hash_c0e50f898fc13a44":
        case #"hash_db804599f154aaf2":
        case #"hash_fe6ab434e1c513ae":
        case #"hash_fee35589f858a150":
          var_9de525f8e3d4c600.origin += anglestoup(var_9de525f8e3d4c600.angles) * -5;
          break;
        case #"hash_5b62411c9a2b7afa":
        default:
          break;
      }

      var_f15559ccbf3d6063 = common_item::function_bc5ff2958b71a708(var_9de525f8e3d4c600.origin, var_9de525f8e3d4c600.angles);
    } else {
      var_f15559ccbf3d6063 = common_item::function_65c7b093a7001815(var_9de525f8e3d4c600.origin, var_9de525f8e3d4c600.angles);
    }

    var_f15559ccbf3d6063.var_90cdc5dbcd319e5d = 1;
    var_f15559ccbf3d6063.var_fd47e835523b473f = 1;
    var_f15559ccbf3d6063.var_f25da776b853019d = var_6ea9e2b9c2a094a2;

    if(var_20cb062e6c21e1ee > 1) {
      if(isDefined(var_9de525f8e3d4c600.radius)) {
        var_f15559ccbf3d6063.dropradiusscale = var_9de525f8e3d4c600.radius / 64;
      } else {
        var_f15559ccbf3d6063.dropradiusscale = 1;
      }
    } else {
      var_f15559ccbf3d6063.var_8d4f327170228364 = 1;
      var_f15559ccbf3d6063.var_9161cf0784b6951d = 1;
      var_f15559ccbf3d6063.dropradiusscale = 0;
      var_f15559ccbf3d6063.var_23d3495c57d61bdf = 1;
    }

    var_30d00c3340111baf = var_9de525f8e3d4c600.script_noteworthy;

    if(isstartstr(var_30d00c3340111baf, "zm_") || isstartstr(var_30d00c3340111baf, "ob_")) {
      var_d2a1c791ad5ef59f = undefined;
      var_d2a1c791ad5ef59f = getscriptbundle("itemspawnentry:" + var_30d00c3340111baf);

      if(isDefined(var_d2a1c791ad5ef59f)) {
        var_374e06da9a87b6f7 = common_item::function_61c2c0251e742ffd(var_d2a1c791ad5ef59f, var_20cb062e6c21e1ee, var_f15559ccbf3d6063);
      }
    } else {
      switch (var_30d00c3340111baf) {
        case #"hash_339227cb650975db":
          var_3e6d6f5e056aed5f = "ob_sat_items_lethals";
          break;
        case #"hash_850999d7864fa3b4":
          var_3e6d6f5e056aed5f = "ob_sat_items_tacticals";
          break;
        case #"hash_293629fa55ab7dd3":
          var_3e6d6f5e056aed5f = "ob_sat_items_zm_lethals";
          break;
        case #"hash_4d1dbaaa0bfd6c7c":
          var_3e6d6f5e056aed5f = "ob_sat_items_zm_tacticals";
          break;
        case #"hash_ed740cdc7ab43d5":
          var_3e6d6f5e056aed5f = "ob_sat_items_field_upgrades";
          break;
        default:
          var_3e6d6f5e056aed5f = "ob_sat_items_equipment_sm";
          break;
      }

      var_374e06da9a87b6f7 = common_item::function_38cde6a6acb68ea6(var_3e6d6f5e056aed5f, 1, var_f15559ccbf3d6063);

      if(var_20cb062e6c21e1ee > 1) {
        var_d2a1c791ad5ef59f = undefined;
        var_d2a1c791ad5ef59f = common_item::function_6b8ff3d5f2688336(var_374e06da9a87b6f7[0]);

        if(isDefined(var_d2a1c791ad5ef59f)) {
          for(var_d3fc17e3e0f6a67d = 0; var_d3fc17e3e0f6a67d < var_20cb062e6c21e1ee - 1; var_d3fc17e3e0f6a67d++) {
            var_61514cb8ab34b9a = common_item::function_61c2c0251e742ffd(var_d2a1c791ad5ef59f, var_20cb062e6c21e1ee, var_f15559ccbf3d6063);
            var_374e06da9a87b6f7[var_374e06da9a87b6f7.size] = var_61514cb8ab34b9a;
          }
        }
      }
    }

    if(isDefined(var_374e06da9a87b6f7)) {
      thread function_f302452c38e46202(var_374e06da9a87b6f7, var_b60496d5b429ae0f, var_f441b2b30952ec08);
    }

    if(var_83e99b21affeb459) {
      playFX(utility::getfx("cradle_cracks_ground"), var_9de525f8e3d4c600.origin);
    }

    wait var_1ef4f95baf2e9170;
    waitframe();
  }
}

function function_f302452c38e46202(item, var_b60496d5b429ae0f, var_f441b2b30952ec08 = 0) {
  if(var_f441b2b30952ec08) {
    return;
  }

  utility::waittill_any("activity_ended", "instance_destroyed");

  if(isDefined(var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_b60496d5b429ae0f);
  }

  if(!isarray(item)) {
    var_f0110ccab3f4a8a6 = [item];
  } else {
    var_f0110ccab3f4a8a6 = item;
  }

  foreach(item in var_f0110ccab3f4a8a6) {
    if(isDefined(item)) {
      item.var_8bb8a5f40b911466 = 0;
      item.var_fd47e835523b473f = 0;
      item thread common_item::items_scriptable_waitandcleanup(90);
    }
  }
}

function function_fe3c20270b6e910a(var_b0ca7734f892c402) {
  elevator = getEnt(var_b0ca7734f892c402, #targetname);
  var_147999ba87340b1d = getscriptablearray("elevator_ammo_restock_crate", #script_noteworthy);

  if(!isDefined(elevator) || !isDefined(var_147999ba87340b1d)) {
    iprintlnbold("<dev string:x364>");

    return;
  }

  foreach(ammo_crate in var_147999ba87340b1d) {
    if(isDefined(ammo_crate)) {
      ammo_crate enablelinkTo();
      wait 1;
      ammo_crate linkTo(elevator);
    }
  }
}

function function_fa27c4afc0f886da(str_targetname = "lootSpawn", var_b60496d5b429ae0f, var_dad609719caf0c21 = 0, var_6ea9e2b9c2a094a2 = undefined, var_1ef4f95baf2e9170 = 0, var_83e99b21affeb459 = 0, var_f441b2b30952ec08 = 0) {
  var_4f5151b48d88f020 = utility::getStructArray(str_targetname, "targetname");

  foreach(var_c5fb7b9c0ca383b7 in var_4f5151b48d88f020) {
    type = var_c5fb7b9c0ca383b7.script_noteworthy;

    if(!isDefined(type)) {
      waitframe();
      continue;
    }

    item_ref = undefined;

    switch (type) {
      case #"hash_7b000c17064a1f80":
        item_ref = "equip_armorplate";
        break;
    }

    if(!isDefined(item_ref)) {
      waitframe();
      continue;
    }

    name = common_item_database::function_a4f0a21951180013(item_ref);
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_c5fb7b9c0ca383b7);

    if(!isDefined(var_c5fb7b9c0ca383b7.angles)) {
      var_c5fb7b9c0ca383b7.angles = (0, 0, 0);
    }

    var_c5fb7b9c0ca383b7.angles -= (0, 90, 0);

    if(var_dad609719caf0c21) {
      spawn_options = common_item::function_bc5ff2958b71a708(var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
    } else {
      spawn_options = common_item::function_65c7b093a7001815(var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
    }

    spawn_options.var_90cdc5dbcd319e5d = 1;
    spawn_options.var_fd47e835523b473f = 1;
    spawn_options.var_8d4f327170228364 = 1;
    spawn_options.var_9161cf0784b6951d = 1;
    spawn_options.dropradiusscale = 0;
    spawn_options.var_23d3495c57d61bdf = 1;
    spawn_options.var_f25da776b853019d = var_6ea9e2b9c2a094a2;
    var_7e03606c14a6558a = common_item::function_61c2c0251e742ffd(name, 1, spawn_options);

    if(isDefined(var_7e03606c14a6558a)) {
      thread function_f302452c38e46202(var_7e03606c14a6558a, var_b60496d5b429ae0f, var_f441b2b30952ec08);
    }

    if(var_83e99b21affeb459) {
      playFX(utility::getfx("cradle_cracks_ground"), var_c5fb7b9c0ca383b7.origin);
    }

    wait var_1ef4f95baf2e9170;
    waitframe();
  }
}

function function_97fcb77435f4ba9b(player, position) {
  var_af12f26fc76b4683 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

  switch (var_af12f26fc76b4683.key) {
    case #"sag_intro":
    case #"sag_mini_boss":
    case #"sag_stronghold":
      return "ob_sat_story_items_zone_def_tier_1";
    default:
      return namespace_20068dc888f24d36::function_11635f111a5a5ae3(position);
  }
}

function function_c1304ccc6920b0ec() {}

function function_5bc70e604efd304() {
  supers_mp::givesuper("super_survival_life_drain", undefined, 1);
}

function function_49277deccb8e5215() {
  supers_mp::givesuper("super_frost_blast", undefined, 1);
}

function function_288fdad79fa2a11(var_85a31aa28ae2fc7a = 1) {
  if(var_85a31aa28ae2fc7a) {
    equipment_mp::giveequipment("equip_super_grappling_hook_sm", "secondary");
    return;
  }

  equipment_mp::giveequipment("equip_super_grappling_hook", "secondary");
}

function function_a1cd17816bae5f6() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  mega_jump = "equip_super_mega_jump";
  equipment_mp::giveequipment(mega_jump, "secondary");
  equipment_mp::setequipmentammo(mega_jump, 3);
}

function function_f7d0042d74a8305e() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_17468ca0327c5fd5");
  mega_jump = "equip_super_mega_jump";

  while(true) {
    if(equipment_mp::hasequipment(mega_jump)) {
      var_f6d1f05c41cc8aeb = equipment_mp::getequipmentammo(mega_jump);
      var_f0a78fa090433bda = equipment_mp::getequipmentmaxammo(mega_jump);

      if(!isDefined(var_f6d1f05c41cc8aeb) || var_f6d1f05c41cc8aeb < var_f0a78fa090433bda) {
        equipment_mp::incrementequipmentammo(mega_jump, var_f0a78fa090433bda);
      }
    }

    wait 0.5;
  }
}

function function_2383fc8bfc3074d2() {
  supers_mp::givesuper("super_war_machine", undefined, 1);
}

function function_a67ead85ff821fdf(amount) {
  self.perkpackagedata.overridepointsneeded = amount;
  superinfo = supers_mp::getcurrentsuper(#"tactical");
  superinfo.staticdata.pointsneeded = amount;
}

function function_7ce217a3236fe968(save_field_name) {
  self endon(#"death_or_disconnect");
  var_4dafad3f0f3d987d = function_7f0187a26ed61d22(self);
  save::function_5365ff0fe18cd25(save_field_name, var_4dafad3f0f3d987d);
}

function function_7f0187a26ed61d22(player) {
  player utility::function_adae3a467e19ce3("restoring_loadout");
  currentloadout = spawnStruct();
  currentloadout.rechargeEquipment = player.pers["rechargeEquipment"];

  if(isDefined(player.primaryweapons[0])) {
    currentloadout.primary = player namespace_8847b452ba111ea8::function_34f09daaeaad639e(player.primaryweapons[0]);
    currentloadout.var_3d5e863b7a2bfa86 = player getweaponammoclip(player.primaryweapons[0]);
    currentloadout.var_a6be616e2b2f3a5e = player getweaponammostock(player.primaryweapons[0]);
  }

  if(isDefined(player.primaryweapons[1])) {
    currentloadout.secondary = player namespace_8847b452ba111ea8::function_34f09daaeaad639e(player.primaryweapons[1]);
    currentloadout.var_4ea2baa5f4a2fd56 = player getweaponammoclip(player.primaryweapons[1]);
    currentloadout.var_3c7d66707df342ee = player getweaponammostock(player.primaryweapons[1]);
  }

  if(isDefined(player.currentprimaryweapon)) {
    currentloadout.currentweapon = getweaponbasename(player.currentprimaryweapon);
  }

  if(isDefined(player.meleeweapons[0])) {
    currentloadout.tertiary = player namespace_8847b452ba111ea8::function_34f09daaeaad639e(player.meleeweapons[0]);
  }

  currentloadout.primaryequipment = player equipment_mp::getcurrentequipment("primary");
  currentloadout.var_c547153026652d56 = player equipment_mp::getequipmentslotammo("primary");
  currentloadout.secondaryequipment = player equipment_mp::getcurrentequipment("secondary");
  currentloadout.var_6a168be0e4faa066 = player equipment_mp::getequipmentslotammo("secondary");

  if(isDefined(player.super)) {
    currentloadout.currentsuper = player.super.staticdata.ref;
  }

  return currentloadout;
}

function function_381fa2e725bb88d1(player, loadoutstruct, var_df3a53d8ae54579b = 1) {
  if(!isPlayer(player)) {
    return;
  }

  player endon(#"disconnect");

  if(level.coop_reload) {
    streakdata = structcopy(player.streakdata, 1);
    player killstreaks::clearkillstreaks();

    foreach(streak in streakdata.streaks) {
      player killstreaks::awardkillstreak(streak.streakname, "other", undefined, undefined, undefined, 1);
    }
  }

  if(!isDefined(loadoutstruct)) {
    assertmsg("<dev string:x3c1>");
  }

  player.pers["rechargeEquipment"] = loadoutstruct.rechargeEquipment;
  player perkpackage::perkpackage_initpersdata();

  foreach(weapon in player.primaryweapons) {
    player takeweapon(weapon);
  }

  player utility::ent_flag_set("restoring_loadout");
  player equipment_mp::takeequipment("primary");
  player equipment_mp::takeequipment("secondary");
  weaponprimary = undefined;
  var_f8995ffbf8047610 = undefined;

  if(loadoutstruct.primary.lootid) {
    weaponprimary = player namespace_8847b452ba111ea8::function_ba123c1855fc926(loadoutstruct.primary);

    if(isDefined(weaponprimary)) {
      player inventory_utility::_giveweapon(weaponprimary, undefined, undefined, 1);

      if(isDefined(loadoutstruct.primary.rarity)) {
        player utility::delaythread(0.1, &item_weapon::function_40e1cbd0e1f47d1a, weaponprimary, loadoutstruct.primary.rarity);
      }

      clipammo = loadoutstruct.var_3d5e863b7a2bfa86;
      stockammo = loadoutstruct.var_a6be616e2b2f3a5e;

      if(var_df3a53d8ae54579b) {
        clipsize = weaponclipsize(weaponprimary);
        clipammo = clipsize;
        stockammo = int(max(stockammo, clipsize * 2));
      }

      player setweaponammoclip(weaponprimary, clipammo);
      player setweaponammostock(weaponprimary, stockammo);
      weapon::fixupplayerweapons(player, weaponprimary);
    }
  }

  if(loadoutstruct.secondary.lootid) {
    var_f8995ffbf8047610 = player namespace_8847b452ba111ea8::function_ba123c1855fc926(loadoutstruct.secondary);

    if(isDefined(var_f8995ffbf8047610)) {
      player inventory_utility::_giveweapon(var_f8995ffbf8047610, undefined, undefined, 1);

      if(isDefined(loadoutstruct.secondary.rarity)) {
        player utility::delaythread(0.1, &item_weapon::function_40e1cbd0e1f47d1a, var_f8995ffbf8047610, loadoutstruct.secondary.rarity);
      }

      clipammo = loadoutstruct.var_4ea2baa5f4a2fd56;
      stockammo = loadoutstruct.var_3c7d66707df342ee;

      if(var_df3a53d8ae54579b) {
        clipsize = weaponclipsize(var_f8995ffbf8047610);
        clipammo = clipsize;
        stockammo = int(max(stockammo, clipsize * 2));
      }

      player setweaponammoclip(var_f8995ffbf8047610, clipammo);
      player setweaponammostock(var_f8995ffbf8047610, stockammo);
      weapon::fixupplayerweapons(player, var_f8995ffbf8047610);
    }
  }

  if(loadoutstruct.tertiary.lootid) {
    var_219adf46810119b0 = player namespace_8847b452ba111ea8::function_ba123c1855fc926(loadoutstruct.tertiary);

    if(isDefined(var_219adf46810119b0)) {
      player inventory_utility::_giveweapon(var_219adf46810119b0, undefined, undefined, 1);
      player weapon::function_b4c9549dee5d0fc5(var_219adf46810119b0);

      if(isDefined(loadoutstruct.tertiary.rarity)) {
        player utility::delaythread(0.1, &item_weapon::function_40e1cbd0e1f47d1a, var_219adf46810119b0, loadoutstruct.tertiary.rarity);
      }
    }
  }

  if(isDefined(loadoutstruct.primaryequipment)) {
    var_c547153026652d56 = int(max(loadoutstruct.var_c547153026652d56, var_df3a53d8ae54579b ? 1 : 0));
    player equipment_mp::giveequipment(loadoutstruct.primaryequipment, "primary");
    player equipment_mp::setequipmentammo(loadoutstruct.primaryequipment, var_c547153026652d56);
  }

  if(isDefined(loadoutstruct.secondaryequipment)) {
    var_6a168be0e4faa066 = int(max(loadoutstruct.var_6a168be0e4faa066, var_df3a53d8ae54579b ? 1 : 0));
    player equipment_mp::giveequipment(loadoutstruct.secondaryequipment, "secondary");
    player equipment_mp::setequipmentammo(loadoutstruct.secondaryequipment, var_6a168be0e4faa066);
    player function_1de701092565167(loadoutstruct.secondaryequipment, var_6a168be0e4faa066);
  }

  if(isDefined(loadoutstruct.currentweapon)) {
    if(isDefined(weaponprimary) && loadoutstruct.currentweapon == getweaponbasename(weaponprimary)) {
      player inventory_utility::domonitoredweaponswitch(weaponprimary, 1);
    } else if(isDefined(var_f8995ffbf8047610) && loadoutstruct.currentweapon == getweaponbasename(var_f8995ffbf8047610)) {
      player inventory_utility::domonitoredweaponswitch(var_f8995ffbf8047610, 1);
    }
  }

  if(isDefined(loadoutstruct.currentsuper)) {
    player perkpackage::perkpackage_giveoverridefieldupgrades(loadoutstruct.currentsuper);
    player supers_mp::givesuper(loadoutstruct.currentsuper, undefined, 1);
  } else {
    player perkpackage::perkpackage_giveoverridefieldupgrades("none");
    player supers_mp::givesuper("none", undefined, 1);
  }

  wait 1;
  var_5685c9b6a55dbcf2 = [weaponprimary, var_f8995ffbf8047610];
  var_cd7bb6f332ee144e = undefined;

  foreach(weapon in var_5685c9b6a55dbcf2) {
    if(isDefined(loadoutstruct.currentweapon) && weapon.basename == loadoutstruct.currentweapon || !isDefined(var_cd7bb6f332ee144e)) {
      var_cd7bb6f332ee144e = weapon;
    }
  }

  if(player utility::ent_flag_exist("restoring_loadout")) {
    player utility::ent_flag_clear("restoring_loadout");
  }

  player thread function_97b6d033ac66e1bd(var_cd7bb6f332ee144e);
}

function private function_97b6d033ac66e1bd(var_cd7bb6f332ee144e) {
  assert(isPlayer(self));
  assert(isthreaded());
  self endon(#"death_or_disconnect");

  if(!isDefined(var_cd7bb6f332ee144e)) {
    return;
  }

  while(val::get("freezecontrols")) {
    waitframe();
  }

  currentweapon = self.currentprimaryweapon;

  if(!currentweapon || isnullweapon(currentweapon)) {
    foreach(var_5bffb6edff803e27 in self.primaryweapons) {
      if(var_5bffb6edff803e27 && var_5bffb6edff803e27.basename == var_cd7bb6f332ee144e.basename) {
        self switchtoweaponimmediate(var_5bffb6edff803e27);
        break;
      }
    }
  }
}

function function_6fd9c77130917eb1() {
  assert(isPlayer(self));
  self endon(#"death_or_disconnect");
  wait 1;

  foreach(weapon in self.primaryweapons) {
    clipsize = weaponclipsize(weapon);
    stockammo = utility::get_max_stock_ammo(weapon, 0);
    self setweaponammoclip(weapon, clipsize);
    self setweaponammostock(weapon, stockammo);
  }
}

function private function_1de701092565167(equipmentref, equipmentammo) {
  assert(isPlayer(self));
  player = self;
  tableinfo = equipment_mp::getequipmenttableinfo(equipmentref);
  superinfo = player.tacticalsuper;

  if(isDefined(tableinfo) && isDefined(superinfo) && level.var_b7e70fa484e134dc) {
    if(tableinfo.bundle.issuper && tableinfo.bundle.superref == superinfo.staticdata.ref) {
      maxammo = player equipment_mp::getequipmentmaxammo(equipmentref);
      var_c72220043cd6bb2 = 0;

      if(maxammo > 0) {
        var_c72220043cd6bb2 = equipmentammo * superinfo.staticdata.pointsneeded / maxammo;
      }

      superinfo.basepoints = var_c72220043cd6bb2;
    }
  }
}

function function_c512e98688e4e357(player) {
  level endon(#"game_ended");
  player notify(#"hash_d919500479ffb0a8");
  player endon(#"hash_d919500479ffb0a8");
  player endon(#"death_or_disconnect");
  player notifyonplayercommand("<dev string:x3db>", "<dev string:x3ee>");
  player notifyonplayercommand("<dev string:x3fa>", "<dev string:x40d>");

  while(getdvarint(@ "hash_6430560bc1ca31b1", 0)) {
    result = player utility::waittill_any_return("<dev string:x3db>", "<dev string:x3fa>");

    if(result == "<dev string:x3db>") {
      iprintlnbold("<dev string:x415>");
      player.debugloadout = function_7f0187a26ed61d22(player);
    } else {
      iprintlnbold("<dev string:x42b>");
      function_381fa2e725bb88d1(player, player.debugloadout);
    }

    waitframe();
  }
}

function function_8ab21bfbb3882050(classtable) {
  loadouttable = isxhashasset(classtable) ? classtable : "classtable:" + classtable;
  var_2f4e6505b731029a = class::function_868832c7872f848e(loadouttable);
  loadouts = [];

  for(classindex = 0; classindex < var_2f4e6505b731029a; classindex++) {
    loadoutentry = spawnStruct();
    loadoutentry.loadout = function_440ec2638d557c55(classindex, loadouttable);
    loadouts[loadouts.size] = loadoutentry;
  }

  return loadouts;
}

function function_440ec2638d557c55(classindex, table) {
  var_596fc0475db17612 = class::function_1446f6ac59acb34a(table, classindex);
  return class::function_79947c7814a64d0e(var_596fc0475db17612);
}

function function_e78f206896829a34(ref) {
  loadout = function_7f0187a26ed61d22(self);
  save::function_5365ff0fe18cd25(ref, loadout);
}

function function_e2adc03861e49ea7(ref) {
  restoredloadout = save::player_get_data(ref);

  if(isDefined(restoredloadout)) {
    function_381fa2e725bb88d1(self, restoredloadout);
  }
}

function validate_activity_name(activity_name) {
  if(!isDefined(level.var_f70927b18ee5867c)) {
    level.var_f70927b18ee5867c = [];

    foreach(index, activity in level.activity_array) {
      level.var_f70927b18ee5867c[tolower(activity["activity_name"])] = index;
    }
  }

  if(!isDefined(level.var_f70927b18ee5867c[tolower(activity_name)])) {
    firstactivity = level.activity_array[0]["activity_name"];
    return firstactivity;
  }

  return activity_name;
}

function function_d4b28732504a2a08(fauxspawn, revivespawn) {
  player = self;
  player endon(#"disconnect");
  var_4aa3ed20a1b7c1e1 = level.coop_reload == 2;
  var_a8326d2bc4fd9c60 = isDefined(player save::player_get_data("ob_sm_checkpoint_loadout"));

  if(isDefined(level.var_4f5a28dc55958c3)) {
    missiondata = utility::callsharedfunc(#"save", #"mission_get_data");

    if(isDefined(missiondata.activity_current)) {
      activity_name = missiondata.activity_current;
    } else {
      activity_name = validate_activity_name(getDvar(@ "start", level.activity_array[0]["activity_name"]));
    }

    var_4aa3ed20a1b7c1e1 = var_4aa3ed20a1b7c1e1 || level.var_9bef01ac1984cb4[activity_name];
    player function_c7a852929e36a3ee(level.var_4f5a28dc55958c3, level.activity_loadout[activity_name].index, level.activity_loadout[activity_name].rarity, undefined, level.activity_loadout[activity_name].var_f91170067a6d805c);
  }

  if(!var_4aa3ed20a1b7c1e1 && var_a8326d2bc4fd9c60) {
    player thread ob_gametype_story_mission::function_4cded001aa8458fb();
  }

  if(level.coop_reload == 2) {
    player utility::delaythread(level.framedurationseconds * 2, &ob_gametype_story_mission::function_7ce217a3236fe968, "ob_sm_checkpoint_loadout");
  }
}

function function_3b9c5aa009cba304(classtablename, tableindex, var_5b721fadd9a64191, var_cb97d9c847fb01e3 = "primary", var_f91170067a6d805c = 1, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced) {
  thread function_ab4f5b5109e40545(classtablename, tableindex, var_5b721fadd9a64191, var_cb97d9c847fb01e3, var_f91170067a6d805c, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced);
}

function private function_ab4f5b5109e40545(classtablename, tableindex, var_5b721fadd9a64191, var_cb97d9c847fb01e3 = "primary", var_f91170067a6d805c = 1, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced) {
  self notify(#"hash_b5cae59c3ff11bdd");
  self endon(#"hash_b5cae59c3ff11bdd");
  player = self;
  player endon(#"disconnect");
  player utility::ent_flag_wait("squad_play_begin");
  function_c7a852929e36a3ee(classtablename, tableindex, var_5b721fadd9a64191, var_cb97d9c847fb01e3, var_f91170067a6d805c, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced);
}

function private function_c7a852929e36a3ee(classtablename, tableindex, var_5b721fadd9a64191, var_cb97d9c847fb01e3 = "primary", var_f91170067a6d805c = 1, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced) {
  player = self;
  loadouts = function_8ab21bfbb3882050(classtablename);
  function_eed8f50b586358d0(player, loadouts[tableindex].loadout, var_5b721fadd9a64191, var_cb97d9c847fb01e3, var_f91170067a6d805c, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced);
}

function function_96a2f57e9afcdff1(player, loadout, var_5b721fadd9a64191, var_cb97d9c847fb01e3 = "primary", var_f91170067a6d805c = 1) {
  assert(isthreaded());
  player = self;
  player endon(#"disconnect");
  player utility::ent_flag_wait("squad_play_begin");
  function_eed8f50b586358d0(player, loadout, var_5b721fadd9a64191, var_cb97d9c847fb01e3, var_f91170067a6d805c);
}

function private function_eed8f50b586358d0(player, loadout, var_5b721fadd9a64191, var_cb97d9c847fb01e3 = "primary", var_f91170067a6d805c = 1, var_49468aa1bd33a9a5, var_97ac80a32f14fa32, var_54a5bc149727fced) {
  if(player.primaryweaponobj) {
    player ammo_mod::function_e6267ae500506234(player.primaryweaponobj, 1);
  }

  player.pers["gamemodeLoadout"] = loadout;
  player.class = "gamemode";
  struct = player class::loadout_getclassstruct();
  struct = player class::loadout_updateclass(struct, "gamemode");
  player class::preloadandqueueclassstruct(struct, 1, 1);
  options = {};

  if(ob::function_3cc23382db426150()) {
    options.var_94683f3fbd409483 = 1;
  }

  level.var_ddd4489f3a9d5b8f = 1;
  player class::giveloadout(player.team, "gamemode", 0, 0, undefined, undefined, undefined, undefined, options);
  selfReviveCount = min(loadout["selfReviveCount"] ?? 0, player laststand::function_a40d280a3420d81());

  if(!player laststand::hasselfrevivetoken() && selfReviveCount > 0) {
    player laststand::function_39844c1e879cc048(selfReviveCount);
  }

  weapons = player getweaponslistprimaries();

  foreach(weapon in weapons) {
    player givestartammo(weapon);
    player givemaxammo(weapon);
  }

  if(!isDefined(var_5b721fadd9a64191)) {
    var_5b721fadd9a64191 = 0;
  }

  if(var_5b721fadd9a64191 != 0) {
    player function_ec74a55c78cc831(var_5b721fadd9a64191);
  }

  primaryweapons = self getweaponslist("primary");
  var_c64da7f35550614b = loadout["loadoutPrimaryRarity"] ?? "NONE";
  var_6661c50a9495333b = loadout["loadoutSecondaryRarity"] ?? "NONE";

  foreach(weapon in primaryweapons) {
    if(weapon.classname == "fist") {
      continue;
    }

    if(issubstr(weapon.basename, "knife")) {
      continue;
    }

    var_b34024c18a4091f9 = player.primaryweaponobj && weapon == player.primaryweaponobj;
    var_5801cef44ff8ce11 = player.secondaryweaponobj && weapon == player.secondaryweaponobj;
    var_ffac8df1025fd743 = player.var_cc1262e66dbb1c79 && weapon == player.var_cc1262e66dbb1c79;

    if(var_b34024c18a4091f9 && level.var_6ecea52a1c8dd49c[var_c64da7f35550614b] > 0) {
      function_19c759cdd09945bd(weapon, level.var_6ecea52a1c8dd49c[var_c64da7f35550614b] - 1);
    } else if(var_5801cef44ff8ce11 && level.var_6ecea52a1c8dd49c[var_6661c50a9495333b] > 0) {
      function_19c759cdd09945bd(weapon, level.var_6ecea52a1c8dd49c[var_6661c50a9495333b] - 1);
    }

    if(!var_b34024c18a4091f9 && !var_5801cef44ff8ce11 && !var_ffac8df1025fd743) {
      player takeweapon(weapon);
    }
  }

  switch (var_cb97d9c847fb01e3) {
    case #"hash_511d3c24fcedcdb1":
      player thread inventory_utility::domonitoredweaponswitch(player.secondaryweaponobj);
      break;
    case #"hash_a7832978dd2b6523":
      player thread inventory_utility::domonitoredweaponswitch(player.var_cc1262e66dbb1c79);
      break;
    default:
      player thread inventory_utility::domonitoredweaponswitch(player.primaryweaponobj);
      break;
  }

  if(player.primaryweaponobj) {
    var_b25d2daa896fd72 = loadout["loadoutPrimaryAmmoMod"];

    if(var_b25d2daa896fd72) {
      player ammo_mod::add_ammo_mod_to_weapon(player.primaryweaponobj, var_b25d2daa896fd72);
    }
  }

  if(var_f91170067a6d805c) {
    fieldupgrade = loadout["loadoutFieldUpgrade1"];

    if(fieldupgrade && fieldupgrade != "none") {
      player perkpackage::perkpackage_giveimmediate(fieldupgrade);
    }
  }

  if(var_49468aa1bd33a9a5) {
    if(isnumber(loadout["loadoutPowerTier"])) {
      player namespace_cfae64f3a0392b9e::function_69df1bfb965b995d(1 + loadout["loadoutPowerTier"]);
      player namespace_cfae64f3a0392b9e::function_75cc84297f5ba7ab();
    } else {
      assertmsg("<dev string:x441>" + loadout["<dev string:x467>"]);
    }
  }

  var_1db23e0735771ec5 = player.var_1db23e0735771ec5 ?? 0;
  var_38cdb896b8360654 = player.var_38cdb896b8360654 ?? 0;

  if(var_97ac80a32f14fa32) {
    skills = loadout["loadoutSkills"] ?? [];

    foreach(skill in skills) {
      if(!isstring(skill.skillref) || !isnumber(skill.skillupgrade) || skill.skillupgrade <= 0) {
        continue;
      }

      skillbundle = level.var_5ff959d4abc65644[getxhash(skill.skillref)][skill.skillupgrade - 1];

      if(skillbundle) {
        player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, 1);

        switch (getxhash(skillbundle.skillcategory)) {
          case #"end_game":
            var_1db23e0735771ec5 = (skill.skilllevel ?? 0) + 1;
            break;
          case #"nightmare":
            var_38cdb896b8360654 = (skill.skilllevel ?? 0) + 1;
            break;
        }

        continue;
      }

      assertmsg("<dev string:x478>" + skill.skillref + "<dev string:x49a>" + skill.skillupgrade + "<dev string:x4a6>");
    }
  }

  if(var_54a5bc149727fced) {
    skilltracks = loadout["loadoutSkillTracks"] ?? [];

    foreach(var_bae191290246e653 in skilltracks) {
      var_a1d9a4fc1932ccec = "skilltrack:" + var_bae191290246e653.skilltrackref;

      var_1613b47d2178a8ae = undefined;

      foreach(skilltrack in level.skilltracklist) {
        if(var_a1d9a4fc1932ccec == skilltrack.ref) {
          if(player.var_dca458d5323eaa16) {
            player.skilltracks[skilltrack.lootid] = skilltrack;
          } else {
            player.loadoutSkillTracks[skilltrack.lootid] = skilltrack;
          }

          var_1613b47d2178a8ae = 1;

          break;
        }
      }

      if(!var_1613b47d2178a8ae) {
        assertmsg("<dev string:x4a8>" + var_bae191290246e653);
      }
    }

    if(self.powertier < 61) {
      player.var_37fab1707f1681e8 = [];
      player utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_9a28d6cd3de8589e", self.powertier);
    }
  }
}

function function_612f504f4ace9525() {
  var_9557029912cceca1 = utility::spawn_tag_origin();
  var_fda6f8fcad6fd904 = (0, randomintrange(0, 360), 0);
  var_9557029912cceca1.origin += anglesToForward(var_9557029912cceca1.angles) * randomfloatrange(1, 4);
  spawn_options = {
    #spawningentity: self, #dropradiusscale: 1.1, #baseangles: var_9557029912cceca1.angles, #baseorigin: var_9557029912cceca1.origin, #spawnpositionindex: 0
  };

  if(isDefined(var_9557029912cceca1)) {
    var_9557029912cceca1 delete();
  }

  return spawn_options;
}

function function_e1e5cc9738265deb() {
  function_f7835d70cbf459fc();
}

function function_f7835d70cbf459fc() {
  spawn_options = function_612f504f4ace9525();

  for(index = self.primaryinventory.size - 1; index >= 0; index--) {
    if(self.primaryinventory[index].basename != "sat_me_knife_mp") {
      item_weapon::function_d5633f7b51532440({
        #spawnoptions: spawn_options, #dontdrop: 0, #weapon: self.primaryinventory[index]
      });
    }
  }
}

function function_4657f38861c52871(var_36e9046af8b9dbe9, var_9e8c289f387a7659) {
  if(!isDefined(self)) {
    iprintln("<dev string:x4cf>");

    return;
  }

  if(isDefined(self.primaryweaponobj)) {
    self takeweapon(self.primaryweaponobj);
  }

  if(isDefined(level.defaultfist)) {
    self takeweapon(level.defaultfist);
  }

  primary_weapon = weapon::buildweapon(var_36e9046af8b9dbe9);
  inventory_utility::_giveweapon(primary_weapon);

  if(isDefined(var_9e8c289f387a7659)) {
    secondary_weapon = weapon::buildweapon(var_9e8c289f387a7659);
    inventory_utility::_giveweapon(secondary_weapon);
  }

  inventory_utility::domonitoredweaponswitch(primary_weapon, 1);
}

function function_56b8e693a8061a3d(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  wait 5;

  while(true) {
    if(getdvarint(@ "hash_be9614909b273753", -1) >= 0) {
      function_96b272e2782629af(player);
    }

    wait 1;
  }
}

function function_96b272e2782629af(player) {
  var_44a6f55dceaa913c = function_8ab21bfbb3882050("mp_sat_ob_perf_class");

  if(!isDefined(var_44a6f55dceaa913c[getdvarint(@ "hash_be9614909b273753", 0)])) {
    assertmsg("<dev string:x52b>" + "<dev string:x577>");
  } else {
    player.pers["gamemodeLoadout"] = var_44a6f55dceaa913c[getdvarint(@ "hash_be9614909b273753", 0)].loadout;
    player.class = "gamemode";
    struct = player class::loadout_getclassstruct();
    struct = player class::loadout_updateclass(struct, "gamemode");
    player class::preloadandqueueclassstruct(struct, 1, 1);
    player class::giveloadout(player.team, "gamemode", 0, 0);
    self givestartammo(struct.loadoutprimaryobject);
    self givestartammo(struct.loadoutsecondaryobject);
  }

  setDvar(@ "hash_be9614909b273753", -1);
}

function function_5a1d93f004f86c8b(var_7c0d29caa7b948c6) {
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_b10ac56024891c37", 0) > 0) {
    var_7c0d29caa7b948c6 = getdvarint(@ "hash_b10ac56024891c37", 0);
  }

  weapon = function_b6e2a31c8b9ffa86();
  var_7c0d29caa7b948c6 = clampint(var_7c0d29caa7b948c6, 1, 5);
  item_weapon::function_40e1cbd0e1f47d1a(weapon, var_7c0d29caa7b948c6);
}

function function_ec74a55c78cc831(var_7c0d29caa7b948c6) {
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_b10ac56024891c37", 0) > 0) {
    var_7c0d29caa7b948c6 = getdvarint(@ "hash_b10ac56024891c37", 0);
  }

  var_7c0d29caa7b948c6 = clampint(var_7c0d29caa7b948c6, 1, 5);
  currentweapons = self getweaponslistall();

  foreach(weap in currentweapons) {
    item_weapon::function_40e1cbd0e1f47d1a(weap, var_7c0d29caa7b948c6);
  }
}

function function_19c759cdd09945bd(weapon, var_7c0d29caa7b948c6) {
  var_7c0d29caa7b948c6 = clampint(var_7c0d29caa7b948c6, 1, 5);

  if(isweapon(weapon)) {
    item_weapon::function_40e1cbd0e1f47d1a(weapon, var_7c0d29caa7b948c6);
  }
}

function private function_b6e2a31c8b9ffa86() {
  self endon(#"death_or_disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function function_6a2aeb8be89f91be() {}

function function_53ca684fc4aa8af3(owner, spawnpoint, var_200246c1dd23140f, var_80202e4759a01c2f = 1, var_b886249539d9bab4 = 1, airdrop = 0, var_35efbbc9c198b2f3 = 0, var_7718e1c4f0b159) {
  function_3ab5475619b9cb62();
  crate = undefined;

  if(airdrop) {
    streakinfo = killstreak_utility::createstreakinfo("airdrop", owner);
    scenenode = airdrop::dropcratefromscriptedheli(owner, owner.team, "wc_sm_supply_drop", spawnpoint, (0, randomint(360), 0), spawnpoint, undefined, streakinfo, var_35efbbc9c198b2f3);

    if(scenenode.crates.size) {
      crate = scenenode.crates[getfirstarraykey(scenenode.crates)];
      crate.var_88accb953478a622 hide();
      crate.var_b410f5d243619d25 hide();
    }
  } else {
    crate = airdrop::dropcrate(owner, owner.team, "wc_sm_supply_drop", spawnpoint, (0, randomint(360), 0), spawnpoint, undefined, undefined, var_35efbbc9c198b2f3);
  }

  if(isDefined(crate)) {
    crate.nochute = 0;
    crate.var_dbd8dfc4d8cbaf6c = 0;
    crate.nevertimeout = 1;
    crate.var_200246c1dd23140f = var_200246c1dd23140f;
    crate.var_b886249539d9bab4 = var_b886249539d9bab4;
    crate.var_80202e4759a01c2f = var_80202e4759a01c2f;
    crate.var_7718e1c4f0b159 = var_7718e1c4f0b159;
  }

  return crate;
}

function private function_3ab5475619b9cb62() {
  if(utility::flag("wc_sm_supply_drop_initialized")) {
    return;
  }

  leveldata = airdrop::getleveldata("wc_sm_supply_drop");
  leveldata.capturestring = &"mp/generic_loot_crate_capture";
  leveldata.basemodel = "streak_sat_vm_care_package_physics_ob_story_mission";
  leveldata.var_f49b9544396e05ea = undefined;
  leveldata.supportsownercapture = 0;
  leveldata.headicon = "hud_icon_minimap_killstreak_carepackage";
  leveldata.minimapicon = "hud_icon_minimap_killstreak_carepackage";
  leveldata.usefov = 180;
  leveldata.friendlyuseonly = 1;
  leveldata.usepriority = -1;
  leveldata.ownerusetime = 1.25;
  leveldata.otherusetime = 1.25;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.capturecallback = &function_f403b2c70d558360;
  leveldata.isdropcrate = 1;
  dropstruct = br_supply_drops_common::function_2c34853680769fd9("wc_sm_supply_drop", "streak_sat_vm_care_package_physics_ob_story_mission", undefined, &function_f403b2c70d558360);
  utility::flag_set("wc_sm_supply_drop_initialized");
}

function private function_f403b2c70d558360(player) {
  items = isarray(self.var_200246c1dd23140f) ? self.var_200246c1dd23140f : [self.var_200246c1dd23140f];

  if(isDefined(self.var_7718e1c4f0b159)) {
    var_7e4c770aca52ee40 = [[self.var_7718e1c4f0b159]](player);
    items = arraycombine(items, var_7e4c770aca52ee40);
  }

  if(self.var_80202e4759a01c2f) {
    items[items.size] = % "itemspawnentry:ob_sat_item_ammo";
  }

  if(self.var_b886249539d9bab4) {
    items[items.size] = % "itemspawnentry:ob_sat_item_ammo";
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);

  foreach(item in items) {
    itembundle = getscriptbundle(item);
    count = 1;

    if(itembundle.var_d3af3f4e323ff7b0 && isDefined(itembundle.baseweapon)) {
      count = weaponclipsize(itembundle.baseweapon);
    }

    common_item::function_61c2c0251e742ffd(itembundle, count, spawnoptions);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"airdrop"][#"hash_59b4e0bb0811b551"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](self);
  }
}

function function_6a3edca9aa3ae05b() {}

function function_ac2a2440f56b2342(var_7bbedc81b421e1b7, var_cf085ffbb5a50735 = 0) {
  if(!isalive(self) || self.type != "zombie") {
    return;
  }

  assert(isDefined(var_7bbedc81b421e1b7));

  switch (var_7bbedc81b421e1b7) {
    case #"hash_f0e8c026bb8fb1fd":
      var_1d8712ee8243f426 = -2;
      break;
    case #"hash_9f3885591ed40969":
      var_1d8712ee8243f426 = -1;
      break;
    case #"hash_3d933bdf927d88f1":
      var_1d8712ee8243f426 = 2;
      break;
    case #"hash_18706e65c6bc0f65":
      var_1d8712ee8243f426 = 1;
      break;
    case #"hash_98861f591b81e8d1":
    default:
      var_1d8712ee8243f426 = 0;
      break;
  }

  if(getdvarint(@ "hash_2bf520a29416472b", 0) != 0) {
    var_1d8712ee8243f426 = getdvarint(@ "hash_2bf520a29416472b", 0);
  }

  var_c817bb8b65abaf02 = function_695f0dcb1b47e6d9();
  var_23da23c1b4f0ef72 = clampint(var_c817bb8b65abaf02 + var_1d8712ee8243f426, 1, 5);

  if(getdvarint(@ "hash_53dc66fb0443db4e", 0) > 0) {
    var_23da23c1b4f0ef72 = clampint(getdvarint(@ "hash_53dc66fb0443db4e", 0), 1, 5);
  }

  new_difficulty = region_difficulty_manager::function_dc53171229eb2097(var_23da23c1b4f0ef72);
  function_b29ff7916234a2b5(new_difficulty, var_cf085ffbb5a50735);
}

function function_b29ff7916234a2b5(new_difficulty, var_cf085ffbb5a50735 = 0) {
  if(!isalive(self) || self.type != "zombie") {
    return;
  }

  assert(isDefined(new_difficulty));
  assert(arraycontains(region_difficulty_manager::function_ca02c3577d55b5f6(), new_difficulty));

  if(self.var_e9fe6f9e3c1024a4 == new_difficulty) {
    return;
  }

  if(isDefined(self.difficulty)) {
    self.var_e9fe6f9e3c1024a4 = self.difficulty;
  }

  if(!var_cf085ffbb5a50735) {
    self.difficulty = new_difficulty;
    var_8d885b4aed0bef01 = region_difficulty_manager::function_d33b93a54f11258d(new_difficulty);

    if(isDefined(self.var_d6894f01a36b4ff3.healthscriptbundle)) {
      ai::function_38dbe69f03da5207(namespace_775af9b7afedb6d1::function_28795222258b3cca(self.var_d6894f01a36b4ff3.healthscriptbundle, var_8d885b4aed0bef01));
      self.health = self.maxhealth;
    }

    utility::callsharedfunc(#"zombie", #"hash_e27e55920dabe660", var_8d885b4aed0bef01);
    zombie_utils::function_b9f07a39b299f9d6(var_8d885b4aed0bef01);
    return;
  }

  region_difficulty_manager::function_410b4f83b0a5b98(new_difficulty);
}

function function_9e2975b75559bdef() {
  if(!isalive(self) || self.type != "zombie") {
    return;
  }

  if(isDefined(self.var_e9fe6f9e3c1024a4)) {
    function_b29ff7916234a2b5(self.var_e9fe6f9e3c1024a4);
    return;
  }

  if(isDefined(function_7145656aae3ae057())) {
    function_b29ff7916234a2b5(function_7145656aae3ae057());
    return;
  }

  zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a());
}

function function_307260f80ff54a8() {}

function function_273dfd9583646854(var_191b02fa18381023, e_trigger, var_3f1a771117d6ebee = 0, var_8919c45caaaa126, var_5a8098f4d94983ed = 20, var_5060286bf85d1deb = 40, var_769fc78c391f1a3 = 1, var_c15750c2c3cd4e1c, var_6c23b146de6beec5, var_35ded5b75c27f888 = 0, var_1e4b31426513d89c = 0, var_d8ed17bac388a5ba = 256, var_ad524c95e59df290 = undefined, var_ac842ae178819fa2 = 0) {
  activity_instance = self;
  namespace_ce85cc21d0b1c0d8::function_fb53b392296c145c();
  function_f763d2e9e3ba5eba(var_5a8098f4d94983ed, var_5060286bf85d1deb, var_c15750c2c3cd4e1c, var_6c23b146de6beec5);
  var_f4a3774933a4ada = utility::getStruct(var_191b02fa18381023, "targetname");

  if(var_769fc78c391f1a3) {
    activity_instance.start_location = undefined;
    activity_instance.var_2a47db6ce749f4a9 = undefined;
    activity_instance.start_location = var_f4a3774933a4ada;
    activity_instance namespace_ce85cc21d0b1c0d8::function_b87502f500f8c6e1(%"hash_3de08ee4ce53144f", 0);
    activity_instance.var_2a47db6ce749f4a9.var_24954f14e27b448d = 0;

    if(var_35ded5b75c27f888) {
      objidpoolmanager::objective_playermask_hidefromall(activity_instance.var_2a47db6ce749f4a9.objidnum);
    }

    if(var_3f1a771117d6ebee) {
      activity_instance.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f4a3774933a4ada.origin, 1, undefined, 1, self.var_2a47db6ce749f4a9.angles[1], 1, 5, 5, undefined, undefined, 1);
    }
  } else {
    var_8896d707202f1d9d = spawnStruct();
    var_8896d707202f1d9d.start_location = var_f4a3774933a4ada;
    var_8896d707202f1d9d.start_location.origin = var_f4a3774933a4ada.origin + (0, 0, 10);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 = namespace_28acf6540b1bc740::function_6e45a2d6c3928441(var_8896d707202f1d9d.start_location, %"hash_3de08ee4ce53144f", var_3f1a771117d6ebee, 1);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 forcenetfieldhighlod(1);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 vehicleshowonminimap(0);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread namespace_ce85cc21d0b1c0d8::function_ff5870f68a2a6d1f(1);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 setmaxpitchroll(15, 15);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 setneargoalnotifydist(var_d8ed17bac388a5ba);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 setturningability(0.02);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.var_3385081c0a479f21 = 0;
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.var_cba0a291b124c7cb = 0;
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.heightoffset = (0, 0, 0);
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.damagestate = 0;
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.var_24954f14e27b448d = 0;
    var_8896d707202f1d9d.var_2a47db6ce749f4a9.pathgoaldistance = var_d8ed17bac388a5ba;

    if(var_3f1a771117d6ebee) {
      var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f4a3774933a4ada.origin, 1, undefined, 1, self.var_2a47db6ce749f4a9.angles[1], 1, 5, 5, undefined, undefined, 1);
    }

    if(var_ac842ae178819fa2) {
      var_8896d707202f1d9d.var_2a47db6ce749f4a9 vehicle_allowplayerstandon(0);
    }
  }

  if(e_trigger) {
    e_trigger waittill(#"trigger");
  } else if(var_8919c45caaaa126) {
    utility::flag_wait(var_8919c45caaaa126);
  }

  if(var_769fc78c391f1a3) {
    activity_instance function_c9291118d6afd212(var_3f1a771117d6ebee);

    if(isDefined(var_ad524c95e59df290) && isDefined(activity_instance.var_2a47db6ce749f4a9)) {
      activity_instance.var_2a47db6ce749f4a9 playrumblelooponentity(var_ad524c95e59df290);
    }

    return;
  }

  var_8896d707202f1d9d.var_2a47db6ce749f4a9 endon(#"death");
  var_f0a264ca52a727a1 = utility::getStruct(var_8896d707202f1d9d.start_location.target, "targetname");

  if(var_3f1a771117d6ebee && isDefined(var_8896d707202f1d9d.var_2a47db6ce749f4a9)) {
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 vehicle_occupancy::function_474d87fe62493d22();
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 vehicle_occupancy::function_b901181db6fc2774();
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 playsoundonmovingent("veh_vtol_ob_takeoff");
  }

  var_8896d707202f1d9d.var_2a47db6ce749f4a9 notify(#"takeoff");
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 setyawspeed(100, 25, 25, 0.1);
  var_8896d707202f1d9d.var_2a47db6ce749f4a9.var_66985f8f48b0cef7 = 0;
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f0a264ca52a727a1, 0, undefined, 1, var_8896d707202f1d9d.var_2a47db6ce749f4a9.angles[1], 0, level.var_60312a4146f172ee, level.var_328258b5444888ed);
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_all", 0);
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 setscriptablepartstate("thrusters", "horizontal", 0);
  var_8896d707202f1d9d.var_2a47db6ce749f4a9.speed = level.var_4211d1e162e82fb2;
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 vehicle_setspeed(level.var_4211d1e162e82fb2, level.var_76d7e14e4d6491e9, level.var_6110fc2f90352874);

  if(isDefined(var_ad524c95e59df290)) {
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 playrumblelooponentity(var_ad524c95e59df290);
  }

  if(var_1e4b31426513d89c) {
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread function_c5455762aa9a92e6(var_f0a264ca52a727a1);
  } else {
    var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_f0a264ca52a727a1);
  }

  var_8896d707202f1d9d.var_2a47db6ce749f4a9 utility::waittill_any("leaving", "follow_path_complete");
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "booster", 0);
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread vehicle::godon();
  waitframe();
  var_8896d707202f1d9d notify(#"heli_escaped");
  var_8896d707202f1d9d.var_2a47db6ce749f4a9.var_3385081c0a479f21 = 1;
  var_8896d707202f1d9d.var_2a47db6ce749f4a9 thread namespace_ce85cc21d0b1c0d8::function_ec2bfddde8f4bf8d();
}

function private function_c5455762aa9a92e6(start_node, forceheight, var_bddf8c5a07aa920e, isdrone, var_80dbe74d75ca3a2c) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"hash_f51aead73b982c4c");

  if(!isDefined(start_node)) {
    assertmsg("<dev string:x58c>");
    return;
  }

  self.next_target = start_node;
  path_end = 0;
  self setturningability(self.var_25ced6dafb5b15f0);
  self setneargoalnotifydist(self.pathgoaldistance);

  while(!path_end) {
    if(isDefined(self.next_target)) {
      speedoverride = var_bddf8c5a07aa920e;

      if(isDefined(self.next_target.speed)) {
        speedoverride = self.next_target.speed;
      }

      if(isDefined(self.next_target.script_wait)) {
        wait self.next_target.script_wait;
      }

      namespace_28acf6540b1bc740::function_7fb408948b1225e0(self.next_target, path_end, forceheight, 1, undefined, undefined, speedoverride, undefined, undefined, isdrone, 0);

      if(isDefined(self.next_target.script_flag_wait)) {
        utility::flag_wait(self.next_target.script_flag_wait);
      }
    }

    if(self.next_target.target) {
      if(utility::issharedfuncdefined(#"hash_bd3211c9481a757d", #"hash_4e9284bb6b290f31")) {
        self.next_target = utility::callsharedfunc(#"hash_bd3211c9481a757d", #"hash_4e9284bb6b290f31", self, self.next_target.target);
      } else if(isstruct(self.next_target)) {
        self.next_target = utility::getStruct(self.next_target.target, "targetname");
      } else if(isent(self.next_target)) {
        self.next_target = getEnt(self.next_target.target, #targetname);
      } else {
        self.next_target = getvehiclenode(self.next_target.target, #targetname);
      }
    } else {
      self.next_target = undefined;
    }

    if(!isDefined(self.next_target) || !var_80dbe74d75ca3a2c && !isDefined(self.next_target.target)) {
      path_end = 1;
    }

    waitframe();
  }

  self notify(#"follow_path_complete");
}

function private function_c9291118d6afd212(var_3f1a771117d6ebee = 0) {
  activity_instance = self;
  activity_instance.var_2a47db6ce749f4a9 endon(#"death");

  if(var_3f1a771117d6ebee) {
    activity_instance namespace_ce85cc21d0b1c0d8::function_95401236ea7e4f70();
  }

  activity_instance namespace_ce85cc21d0b1c0d8::function_e016f8e40b55e835();
}

function function_f763d2e9e3ba5eba(var_5a8098f4d94983ed = 20, var_5060286bf85d1deb = 40, var_c15750c2c3cd4e1c, var_6c23b146de6beec5) {
  level.var_60312a4146f172ee = var_5a8098f4d94983ed;
  level.var_328258b5444888ed = var_5a8098f4d94983ed / 4;
  level.var_595350916585c0f8 = var_5a8098f4d94983ed / 4;
  level.var_4211d1e162e82fb2 = var_5060286bf85d1deb;
  level.var_76d7e14e4d6491e9 = var_5060286bf85d1deb / 8;
  level.var_6110fc2f90352874 = var_5060286bf85d1deb / 4;

  if(isDefined(var_c15750c2c3cd4e1c)) {
    level.var_328258b5444888ed = var_c15750c2c3cd4e1c;
    level.var_76d7e14e4d6491e9 = var_c15750c2c3cd4e1c;
  }

  if(isDefined(var_6c23b146de6beec5)) {
    level.var_595350916585c0f8 = var_6c23b146de6beec5;
    level.var_6110fc2f90352874 = var_6c23b146de6beec5;
  }
}

function function_c53d15bafcd3d979() {}

function function_516cfe2bb1eed11f(origin, abilityRef1, abilityRef2, slot, angles, parent, var_13833a5f12ac2abd, var_d409121c7cf489ee) {
  if(!isDefined(origin)) {
    function_1421ee46061ec3a6("origin");
  }

  if(!isDefined(abilityRef1)) {
    function_1421ee46061ec3a6("abilityRef1");
  }

  if(!isDefined(abilityRef2)) {
    function_1421ee46061ec3a6("abilityRef2");
  }

  if(!isDefined(slot)) {
    function_1421ee46061ec3a6("slot");
  }

  var_10b7fd740ddff589 = #"default";

  if(slot == "tactical") {
    var_10b7fd740ddff589 = #"tactical";
  }

  activity_instance = self;

  if(var_13833a5f12ac2abd) {
    foreach(player in level.players) {
      player thread function_9cd30509999d8a27(var_13833a5f12ac2abd);
    }
  }

  if(var_d409121c7cf489ee) {
    foreach(player in level.players) {
      player thread function_9cd30509999d8a27(var_d409121c7cf489ee);
    }
  }

  return namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(origin, abilityRef1, abilityRef2, var_10b7fd740ddff589, angles, parent);
}

function function_9cd30509999d8a27(options) {
  player = self;
  level endon(#"game_ended");

  if(options.endon_string) {
    level endon(options.endon_string);
  }

  var_930bd298a1235e7d = player usinggamepad() ? options.var_a9496e34ebda5db : options.var_b53628100ef29954;

  while(true) {
    player waittill(#"hash_1654571e780f94b6", ref);

    if(ref == options.equipment_ref) {
      wait options.delay ?? 0;
      player utility::callsharedfunc(#"hint", #"add_simple", options.var_6b5540ee0d534b31, var_930bd298a1235e7d, options.var_c177aafbde219660 ?? 5);
    }
  }
}

function function_1421ee46061ec3a6(var_5a1c0f3d18fe810f) {
  iprintln("<dev string:x5b1>" + var_5a1c0f3d18fe810f + "<dev string:x5b9>");
}

function private function_5bca454cf2a2b2bb(params) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_2d7fcebdb901d4cf");

  if(player.var_71c37977095602df) {
    var_7630155d23924009 = player.var_1bf81c9daec05b30;

    if(isstruct(var_7630155d23924009) || isalive(var_7630155d23924009)) {
      player utility::ent_flag_set("restoring_boss_healthbar");
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
      wait 0.1;

      if(player.var_27d2b2e566325b32 != "boss_healthbar_hide") {
        player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8(player.var_71c37977095602df, var_7630155d23924009);
        player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(var_7630155d23924009.health);

        if(player.var_27d2b2e566325b32 == "boss_healthbar_immune") {
          player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
        }
      }

      player utility::ent_flag_clear("restoring_boss_healthbar");
    }
  }
}

function function_16e0adef86e5d052(var_bcbe92dff36a4ceb, var_82472a5ddedc03b8) {
  player = self;
  assert(!isDefined(player.var_71c37977095602df));
  assert(!callback::exists(#"player_spawned", &function_5bca454cf2a2b2bb));
  player.var_71c37977095602df = var_bcbe92dff36a4ceb;
  player.var_1bf81c9daec05b30 = var_82472a5ddedc03b8;
  player.var_27d2b2e566325b32 = "boss_healthbar_show";
  player callback::add(#"player_spawned", &function_5bca454cf2a2b2bb);
  player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8(var_bcbe92dff36a4ceb, var_82472a5ddedc03b8);
}

function function_6d307def1435e5d5() {
  self endon(#"death_or_disconnect");
  player = self;
  level utility::flag_wait("scripted_widgets_initialized");
  player thread scripted_widgets::function_9ce93e3d909b00fb("boss_healthbar_streamer", "scripted_widget_boss_healthbar");
}

function function_2e1c3a1a4f92857d() {
  player = self;
  player thread scripted_widgets::function_b98f30e715fd13b8("boss_healthbar_streamer", "scripted_widget_boss_healthbar");
}

function function_6ec505041dcea08e(var_82472a5ddedc03b8) {
  player = self;

  if(!var_82472a5ddedc03b8) {
    return false;
  }

  if(!player.var_1bf81c9daec05b30) {
    return true;
  }

  var_2638d3ff91377abc = player.var_1bf81c9daec05b30.var_de78bb36bf41406e ?? 0;
  var_f583d1c051e54980 = var_82472a5ddedc03b8.var_de78bb36bf41406e ?? 0;

  if(var_f583d1c051e54980 > var_2638d3ff91377abc) {
    return true;
  }

  return false;
}

function function_5a707116af438c92() {
  player = self;
  player notify(#"hash_2d7fcebdb901d4cf");
  player callback::remove(#"player_spawned", &function_5bca454cf2a2b2bb);
  player.var_27d2b2e566325b32 = undefined;
  player.var_1bf81c9daec05b30 = undefined;
  player.var_71c37977095602df = undefined;
  player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
}

function function_8461cd72518a3a5b() {
  player = self;
  assert(player.var_71c37977095602df);
  player.var_27d2b2e566325b32 = "boss_healthbar_show";

  if(!player utility::ent_flag("restoring_boss_healthbar")) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8(player.var_71c37977095602df, player.var_1bf81c9daec05b30);
  }
}

function function_3b2d60bb28baec16() {
  player = self;
  player.var_27d2b2e566325b32 = "boss_healthbar_hide";

  if(!player utility::ent_flag("restoring_boss_healthbar")) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function function_c3ec2281422ef667() {
  player = self;
  assert(player.var_71c37977095602df);
  player.var_27d2b2e566325b32 = "boss_healthbar_immune";

  if(!player utility::ent_flag("restoring_boss_healthbar")) {
    player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
  }
}

function function_e231206f1628d4c6(var_5b8e8935d10a44bb, var_c80787b925cce664, maxhealthoverride) {
  player = self;

  if(!player.var_71c37977095602df) {
    return;
  }

  new_health = var_c80787b925cce664 ?? player.var_1bf81c9daec05b30.health;
  var_46b63e1fa3237394 = maxhealthoverride ?? player.var_1bf81c9daec05b30.maxhealth;
  player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(new_health, var_46b63e1fa3237394);

  if(var_5b8e8935d10a44bb) {
    player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(new_health);
  }
}

function function_ecbb860d6714e9f3(index, var_cb34c97f4beb7f2f = 0, var_ad30c944bbd232d7 = 1) {
  if(!ob::nightmare()) {
    return;
  }

  if(var_cb34c97f4beb7f2f) {
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  }
}

function function_e1f7ae6f70c4b0c1(location, angles = (0, 0, 0), reward, activity_name, var_77003b8ff637fde8) {
  if(isDefined(activity_name)) {
    function_2686bb512b355040(activity_name);
  }

  thread function_6927a7f37a763921();
  common_item::function_61c2c0251e742ffd(%"hash_38127804fdc77167", undefined, common_item::function_bc5ff2958b71a708(location, angles));
  obj_id = function_b9cb179f9577f32a(location + (0, 0, 64));
  function_2b8e3d3ae2a6414a(obj_id, 0);
  var_c249ac40ca65140f = 60;
  level thread function_5dfe8156b3da8e71("flag_nightmare_done", var_c249ac40ca65140f);
  level utility::flag_wait_or_timeout("flag_nightmare_done", var_c249ac40ca65140f);

  if(getdvarint(@ "hash_e84ea0d344a80ce3", 0)) {
    level waittill(#"_never_");
  }
}

function function_c49b55e09c319e01(players, countdowntime) {
  if(countdowntime <= 0) {
    return;
  }

  level notify(#"hash_dcd45e0ad6cba6be");
  level endon(#"hash_dcd45e0ad6cba6be");

  foreach(player in players) {
    if(!player scripted_widgets::is_active("nightmare_chest_timer")) {
      player thread countdown_timer::create("nightmare_chest_timer", "scripted_widget_countdown_banner", countdowntime, undefined, &"sat_wc/escape_in");
    }
  }

  level utility::flag_wait_or_timeout("flag_nightmare_done", countdowntime);

  foreach(player in players) {
    player thread countdown_timer::close("nightmare_chest_timer");
  }
}

function private function_6927a7f37a763921() {
  activity_instance = self;

  foreach(player in activity_instance.playerparticipants) {
    player val::set("nm_end_ks_restore", "killstreaks", 0);

    if(player.var_80b4ca5db77982c1) {
      var_d72cd7643b60619b = player common_item::function_c4c43ebb7aa636dc("killstreak");

      if(!var_d72cd7643b60619b || !var_d72cd7643b60619b.count) {
        player utility::callsharedfunc(#"killstreak", #"awardkillstreak", player.var_80b4ca5db77982c1.ref, "other", undefined, undefined, undefined, 1);
      }
    }
  }
}

function private function_5dfe8156b3da8e71(var_84606e1be541519c, seconds = 60) {
  level.var_22e593ce3c4004c2 = seconds;

  while(seconds > 0 && !level utility::flag(var_84606e1be541519c)) {
    seconds -= 1;
    level.var_22e593ce3c4004c2 = seconds;
    wait 1;
  }
}

function function_31c7566912ea8e9f() {}

function function_5e3119d7ac0da406(var_7fbb1b6fdc3285a1) {
  foreach(player in level.players) {
    player thread function_c62d1fe8cfa27b0e(var_7fbb1b6fdc3285a1);
  }
}

function private function_c62d1fe8cfa27b0e(var_7fbb1b6fdc3285a1) {
  player = self;
  player giveachievement(var_7fbb1b6fdc3285a1);
}

function function_f21cd61a6b760846(params) {
  player = self;

  if(isPlayer(player)) {
    player function_c62d1fe8cfa27b0e("sat_wc_dontdieonme");
  }
}

function function_e89ed2a08ce38bbf(var_be8c500ec8ec1ee4, var_9aff88299c81b311, radius = 512, height = 512) {
  assert(!isDefined(self.var_788c863298bef1fd) || self.var_788c863298bef1fd.var_be8c500ec8ec1ee4 == var_be8c500ec8ec1ee4 && self.var_788c863298bef1fd.var_9aff88299c81b311 == var_9aff88299c81b311, "<dev string:x609>");

  if(self.var_788c863298bef1fd) {
    return;
  }

  level utility::flag_wait("scripted_widgets_initialized");
  self.var_788c863298bef1fd = spawn("noent_volume_trigger_radius", self.origin, 0, radius, height);
  self.var_788c863298bef1fd.var_be8c500ec8ec1ee4 = var_be8c500ec8ec1ee4;
  self.var_788c863298bef1fd.var_9aff88299c81b311 = var_9aff88299c81b311;
  self.var_788c863298bef1fd thread function_af045c990841e3c1();
  thread function_98876f12ae4bbad();
}

function function_b0619f8519b7f826() {
  if(self.var_788c863298bef1fd) {
    self.var_788c863298bef1fd notify("remove_connection_puzzle_streaming_volume_" + self.var_788c863298bef1fd.var_be8c500ec8ec1ee4);

    foreach(player in level.players) {
      player scripted_widgets::function_b98f30e715fd13b8(self.var_788c863298bef1fd.var_be8c500ec8ec1ee4, self.var_788c863298bef1fd.var_9aff88299c81b311);
    }

    self.var_788c863298bef1fd delete();
    self.var_788c863298bef1fd = undefined;
  }
}

function private function_af045c990841e3c1() {
  self endon(#"death");
  self endon("remove_connection_puzzle_streaming_volume_" + self.var_be8c500ec8ec1ee4);
  self.var_50a88292323ed49 = [];

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && !isautopilot(ent) && !self.var_50a88292323ed49[ent getentitynumber()]) {
      self.var_50a88292323ed49[ent getentitynumber()] = ent;
      ent scripted_widgets::function_9ce93e3d909b00fb(self.var_be8c500ec8ec1ee4, self.var_9aff88299c81b311);
      ent thread function_8c5c5b1aefc6b381(self);
    }
  }
}

function private function_8c5c5b1aefc6b381(volume) {
  self notify("watch_for_puzzle_streaming_volume_exit_" + volume.var_be8c500ec8ec1ee4);
  self endon(#"death_or_disconnect");
  self endon("watch_for_puzzle_streaming_volume_exit_" + volume.var_be8c500ec8ec1ee4);
  volume endon("remove_connection_puzzle_streaming_volume_" + volume.var_be8c500ec8ec1ee4);

  while(isDefined(volume)) {
    if(!self istouching(volume)) {
      volume.var_50a88292323ed49[self getentitynumber()] = undefined;
      scripted_widgets::function_b98f30e715fd13b8(volume.var_be8c500ec8ec1ee4, volume.var_9aff88299c81b311);
      return;
    }

    wait 1;
  }
}

function private function_98876f12ae4bbad() {
  self notify(#"hash_9f407d48622b55c1");
  self endon(#"hash_9f407d48622b55c1");
  self endon("remove_connection_puzzle_streaming_volume_" + self.var_788c863298bef1fd.var_be8c500ec8ec1ee4);
  self waittill(#"death");
  thread function_b0619f8519b7f826();
}

function function_9d7c461c00f2f588(var_8c5067d0870248c8, var_cc8f9a53a9ec507f = 0) {
  self notify(#"hash_9d391fa2f829d621");
  self endon(#"hash_9d391fa2f829d621");
  assert(isPlayer(self));
  assert(isDefined(var_8c5067d0870248c8));
  player = self;
  player endon(#"disconnect");

  while(!isDefined(player.var_dca458d5323eaa16)) {
    waitframe();
  }

  player utility::callsharedfunc(#"hash_a10db0602f417877", #"reset");
  player.var_8c5067d0870248c8 = var_8c5067d0870248c8;
  squad = teams::function_72b89edf6b47c40a(player);

  if(isDefined(squad)) {
    squad.var_8c5067d0870248c8 = var_8c5067d0870248c8;
  }

  if(var_8c5067d0870248c8 > 0) {
    var_ce441c5dd91822a = level.var_bb86f77304f193c4.var_b048aaa76b661eb8[var_8c5067d0870248c8 - 1];
  }

  var_63f5d251ce5e4cc7 = level.var_bb86f77304f193c4.var_b048aaa76b661eb8[var_8c5067d0870248c8];
  var_223e3017a8acb28d = var_63f5d251ce5e4cc7.var_9863884f2d02bf19;

  if(var_223e3017a8acb28d) {
    skillbundle = level.var_5ff959d4abc65644[#"health_upgrade"][var_223e3017a8acb28d - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_9863884f2d02bf19 != var_63f5d251ce5e4cc7.var_9863884f2d02bf19;
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_3a7fb967d38eca8 = var_63f5d251ce5e4cc7.var_60de73fc67dffea8;

  if(var_3a7fb967d38eca8) {
    skillbundle = level.var_5ff959d4abc65644[#"armor_upgrade"][var_3a7fb967d38eca8 - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_60de73fc67dffea8 != var_63f5d251ce5e4cc7.var_60de73fc67dffea8;
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_4e511b604e8b02c8 = var_63f5d251ce5e4cc7.var_e85dfdcd7b1359c8;

  if(var_4e511b604e8b02c8) {
    skillbundle = level.var_5ff959d4abc65644[#"move_speed_upgrade"][var_4e511b604e8b02c8 - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_e85dfdcd7b1359c8 != var_63f5d251ce5e4cc7.var_e85dfdcd7b1359c8;
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_51a31e11c3f6b95a = var_63f5d251ce5e4cc7.var_4d17635b3a5e4eae;

  if(var_51a31e11c3f6b95a) {
    skillbundle = level.var_5ff959d4abc65644[#"damage_upgrade"][var_51a31e11c3f6b95a - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_4d17635b3a5e4eae != var_63f5d251ce5e4cc7.var_4d17635b3a5e4eae;
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_7f056493a27459cb = var_63f5d251ce5e4cc7.var_ce3ce9809563cd53;

  if(var_7f056493a27459cb) {
    skillbundle = level.var_5ff959d4abc65644[#"equipment_hound"][var_7f056493a27459cb - 1];

    if(isDefined(skillbundle)) {
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f);
    }
  }
}

function function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35) {
  var_8c5067d0870248c8 = var_64bb57aa2d6e8b35.var_8c5067d0870248c8 ?? 0;
  var_8c5067d0870248c8++;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player function_9d7c461c00f2f588(var_8c5067d0870248c8);
  }
}