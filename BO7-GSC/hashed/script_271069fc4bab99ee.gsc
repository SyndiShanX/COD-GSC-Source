/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_271069fc4bab99ee.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_3edd59d0d3fc3262;
#using script_4f9ce8d249a99f4a;
#using script_636bd827a012af12;
#using script_77e5fd6d42701ec1;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_428e8296940d82f;

function private autoexec __init__system__() {
  system::register(#"hash_a19c0fc4b410fd33", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_RIVER_JUNGLE";
  activity_common::registeractivitytype("OB_ARIES_RIVER_JUNGLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_JUNGLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_JUNGLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_JUNGLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_RIVER_JUNGLE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_6ebca32596469abf();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  namespace_299913de46d0a77::mark_complete(level.players, #"aries_launch");
  activity_instance function_2cca153dfc990ce8();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_f6587b4851d706ee(player);
  }
}

function function_6ebca32596469abf() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5();
}

function function_2cca153dfc990ce8() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  namespace_828503b7950aaa5d::function_ff8302797d7d1756();
  activity_instance thread chyron::function_d41002779543c80e();
  level thread namespace_7d9329bd579b518e::function_5708884067303551();
  activity_instance thread function_43d699447dea5816();
  activity_instance thread function_901d9a3f6f488d67();
  level thread function_35127c9b8bb9d31f();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_river_jungle_weapon", "flag_river_trail_ambush", 1);
  activity_instance thread namespace_431f49c04df538e7::function_e9dab9bdf043397d();
  activity_instance thread namespace_431f49c04df538e7::function_66e2b6b02ac05427();
  level utility::flag_wait("flag_look_for_woods_jungle_01");
}

function function_f6587b4851d706ee(player) {
  activity_instance = self;
  activity_instance thread function_915fa23c7ad24757(player);
  player ob_story_mission_utils::function_2383fc8bfc3074d2();
  player ob_story_mission_utils::function_288fdad79fa2a11();
}

function function_901d9a3f6f488d67() {
  var_223282e319f2ce31 = getEnt("trig_jungle_intro_grapple", #targetname);
  var_223282e319f2ce31 waittill(#"trigger");
  level utility::flag_set("river_jungle_update_wp_1");

  if(isDefined(var_223282e319f2ce31)) {
    var_223282e319f2ce31 delete();
  }
}

function function_35127c9b8bb9d31f() {
  namespace_828503b7950aaa5d::function_619b5a0410cf1a0a("e_river_trail_vtol", "hide");
}

function function_215737ca5dda02a4() {}

function function_43d699447dea5816() {
  activity_instance = self;
  level endon(#"hash_d24f1e3cffdb2b0b", #"hash_de389439306f958d", #"OB_ARIES_RIVER_MINEFIELD");
  level.var_5fe1c01595a2e32b = [];
  level utility::flag_wait_or_timeout("flag_jungle_vo_find_woods_complete", 10);
  ob_story_mission_utils::function_31f2c265b77aa2c1(1);
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_look_for_woods_jungle");
  level utility::flag_wait("flag_grapple_hook_vo");
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_grapple_hook_jungle");
  activity_instance thread function_227164c53c6c785e();
  level utility::flag_wait("flag_look_for_woods_jungle_01");
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_227164c53c6c785e() {
  if(ob::nightmare()) {
    return;
  }

  activity_instance = self;
  wait 3;

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_grapple_hook", &"sat_ob/hint_grapple_hook", 10);

    if(!player getcamerathirdperson() && player::isaliveandnotinlaststand(player)) {
      if(!player isswitchingweapon() && !player isreloading() && !player ismantling() && !player isthrowinggrenade() && !player israisingweapon() && !player ismeleeing() && !player function_41360f0bcfc012aa() && player isonground()) {
        player thread function_c03fce1b4112cce6();
      }
    }
  }
}

function function_c03fce1b4112cce6() {
  player = self;
  player val::set("grapple_inspect", "damageshield", 1);
  player val::set("grapple_inspect", "damage", 0);
  player val::set("grapple_inspect", "show_hud", 0);
  player val::set("grapple_inspect", "fire", 0);
  player val::set("grapple_inspect", "ads", 0);
  player val::set("grapple_inspect", "reload", 0);
  player val::set("grapple_inspect", "weapon_switch", 0);
  player val::set("grapple_inspect", "offhand_weapons", 0);
  player val::set("grapple_inspect", "armor", 0);
  player val::set("grapple_inspect", "melee", 0);
  player thread function_9b50e1e787a11c73();
  var_6820656b0c949167 = player.primaryweapons[0];

  if(player getcurrentweapon() == player.primaryweapons[1]) {
    var_6820656b0c949167 = player.primaryweapons[1];
  }

  player takeweapon(var_6820656b0c949167);
  var_90bf85699e10b169 = makeweapon("sat_wpn_prop_grappling_gun");
  player giveweapon(var_90bf85699e10b169);
  level utility::flag_set("flag_grapple_hook_vo_start");
  player switchtoweapon(var_90bf85699e10b169);
  wait 2.5;

  if(!isDefined(player)) {
    return;
  }

  var_e0251b944869414e = player namespace_828503b7950aaa5d::function_862a02480e506c14();

  if(isDefined(var_e0251b944869414e)) {
    self takeweapon(var_e0251b944869414e);
  }

  player giveweapon(var_6820656b0c949167, 0, 0, 0, 1);
  player switchtoweapon(var_6820656b0c949167);
  player ob_story_mission_utils::function_ec74a55c78cc831(1);
  player val::reset_all("grapple_inspect");
}

function function_9b50e1e787a11c73() {
  self endon(#"hash_c280c79b99811a3e");
  self waittill(#"hash_f748f19c333879e8");
  var_e0251b944869414e = namespace_828503b7950aaa5d::function_862a02480e506c14();

  if(isDefined(var_e0251b944869414e)) {
    self takeweapon(var_e0251b944869414e);
  }
}

function function_915fa23c7ad24757(player) {
  activity_instance = self;
  player endon(#"ent_flag_jungle_clear_wp_1", #"death_or_disconnect");
  player utility::ent_flag_wait("ent_flag_grapple_hook_vo");
  var_ca3c5845910b0b5d = utility::getStruct("s_wp_jungle_cliffs_1", "targetname");
  activity_instance thread namespace_828503b7950aaa5d::function_e6895f5efd1feb56(player, var_ca3c5845910b0b5d.origin, undefined, undefined, player, "ent_flag_jungle_clear_wp_1", undefined, 2500);
}