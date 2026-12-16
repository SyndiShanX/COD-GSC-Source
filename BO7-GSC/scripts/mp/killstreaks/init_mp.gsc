/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\init_mp.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\gametypes\jugg_mosh;
#using scripts\mp\killstreaks\airdrop_escort_mp;
#using scripts\mp\killstreaks\airdrop_mp;
#using scripts\mp\killstreaks\airdrop_multiple_mp;
#using scripts\mp\killstreaks\airstrike_mp;
#using scripts\mp\killstreaks\chopper_support_mp;
#using scripts\mp\killstreaks\circle_peek;
#using scripts\mp\killstreaks\cluster_spike_mp;
#using scripts\mp\killstreaks\cruise_predator_mp;
#using scripts\mp\killstreaks\death_switch;
#using scripts\mp\killstreaks\deployablebox;
#using scripts\mp\killstreaks\emp_drone_mp;
#using scripts\mp\killstreaks\emp_drone_targeted_mp;
#using scripts\mp\killstreaks\helicopter;
#using scripts\mp\killstreaks\helper_drone_mp;
#using scripts\mp\killstreaks\hover_jet_mp;
#using scripts\mp\killstreaks\juggernaut_mp;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\manual_turret_mp;
#using scripts\mp\killstreaks\mapselect;
#using scripts\mp\killstreaks\nuke_mp;
#using scripts\mp\killstreaks\remote_turret_mp;
#using scripts\mp\killstreaks\remoteturret;
#using scripts\mp\killstreaks\sentry_gun_mp;
#using scripts\mp\killstreaks\target_marker;
#using scripts\mp\killstreaks\throwback_marker;
#using scripts\mp\killstreaks\toma_strike_mp;
#using scripts\mp\killstreaks\uav_bigmap_mp;
#using scripts\mp\killstreaks\uav_mp;
#using scripts\mp\killstreaks\white_phosphorus_mp;
#using scripts\mp\outofbounds;
#using scripts\mp\utility\game;
#using scripts\mp\utility\lui_game_event_aggregator;

#namespace init_mp;

function init() {
  level.killstreaktriggeredfunc = &killstreaks::streakglobals_onkillstreaktriggered;
  level.killstreakbeginusefunc = &killstreaks::streakglobals_onkillstreakbeginuse;
  callback::add(#"killstreak_finish_use", &killstreaks::streakglobals_onkillstreakfinishuse);
  killstreaks::initkillstreakdata();

  if(!isDefined(level.killstreaksetups)) {
    level.killstreaksetups = [];
  }

  thread target_marker::init();
  thread mapselect::init();
  thread throwback_marker::init();
  thread helicopter::init();

  if(getdvarint(@ "hash_41e841cf6efad236", 0) || getDvar(@ "ui_gametype", "") == "conf_jugg") {
    thread jugg_mosh::init();
  }

  thread deployablebox::init();
  thread remoteturret::init();
  thread death_switch::init();
  thread circle_peek::init();
  utility::registersharedfunc(#"cruise_predator", #"init", &cruise_predator_mp::init);
  utility::registersharedfunc(#"sentry_gun", #"init", &sentry_gun_mp::init);
  utility::registersharedfunc(#"airstrike", #"init", &airstrike_mp::init);
  utility::registersharedfunc(#"juggernaut", #"init", &juggernaut_mp::init);
  utility::registersharedfunc(#"airdrop", #"init", &airdrop_mp::init);
  utility::registersharedfunc(#"airdrop_multiple", #"init", &airdrop_multiple_mp::airdrop_multiple_init);
  utility::registersharedfunc(#"airdrop_escort", #"init", &airdrop_escort_mp::airdrop_escort_init);
  utility::registersharedfunc(#"white_phosphorus", #"init", &white_phosphorus_mp::init);
  utility::registersharedfunc(#"manual_turret", #"init", &manual_turret_mp::init);
  utility::registersharedfunc(#"toma_strike", #"init", &toma_strike_mp::init);
  utility::registersharedfunc(#"chopper_support", #"init", &chopper_support_mp::init);
  utility::registersharedfunc(#"uav", #"init", &uav_mp::init_uav_mp);
  utility::registersharedfunc(#"uav_bigmap", #"init", &uav_bigmap_mp::init);
  utility::registersharedfunc(#"emp_drone", #"init", &emp_drone_mp::init);
  utility::registersharedfunc(#"hash_90ba2d14c68718c9", #"init", &emp_drone_targeted_mp::init);
  utility::registersharedfunc(#"helper_drone", #"init", &helper_drone_mp::helper_drone_init);
  utility::registersharedfunc(#"nuke", #"init", &nuke_mp::init);
  utility::registersharedfunc(#"hover_jet", #"init", &hover_jet_mp::init);
  utility::registersharedfunc(#"cluster_spike", #"init", &cluster_spike_mp::init);
  utility::registersharedfunc(#"remote_turret", #"init", &remote_turret_mp::init);
  weapon::initkillstreakweaponmap();

  if(isDefined(level.mapcustomkillstreakfunc)) {
    [[level.mapcustomkillstreakfunc]]();
  }

  level.killstreakrounddelay = getmatchrulesdata("commonOption", "killstreakDelay");
  level.killstreakactivatedtime = [];

  if(game_utility_mp::function_57f7c589ea92d695() && getdvarint(@ "hash_4d5bd224f3f2f0bf", 1)) {
    setDvar(@ "hash_daa203ef7cfc6ee2", 1);
    killstreak1 = getDvar(@ "hash_328d09718871cea9", "none");
    killstreak2 = getDvar(@ "hash_328d06718871c810", "uav");
    killstreak3 = getDvar(@ "hash_328d07718871ca43", "directional_uav");
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 1), killstreak1);
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 2), killstreak2);
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 3), killstreak3);
  }

  if(game_utility_mp::ismutationgamemode() && getdvarint(@ "hash_52510a23c3e3de3c", 1)) {
    setDvar(@ "hash_daa203ef7cfc6ee2", 1);
    killstreak1 = getDvar(@ "hash_a534c1c236717066", "cluster_spike");
    killstreak2 = getDvar(@ "hash_a534c0c236716e33", "airdrop_escort");
    killstreak3 = getDvar(@ "hash_a534bfc236716c00", "directional_uav");
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 1), killstreak1);
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 2), killstreak2);
    setDvar(hashcat(@ "hash_7129c8b31055dff8", 3), killstreak3);
  }

  if(!isDefined(level.var_9394f65c684e87fb)) {
    level.var_9394f65c684e87fb = getdvarint(@ "hash_daa203ef7cfc6ee2", 0);
  }

  level thread killstreaks::onplayerconnect();
  level thread killstreaks::storescorestreakpointsongameend();
  outofbounds::killstreakregisteroobcallbacks();
  callback::add(#"player_spawned", &killstreaks::onplayerspawned);
  lui_game_event_aggregator::registeronluieventcallback(&killstreaks::listenkillstreakaction);
  lui_game_event_aggregator::registeronluieventcallback(&killstreaks::function_8b7328ae6e5f8f71);
  level thread killstreaks::function_5ccf864a8230c0ce();

  setdevdvarifuninitialized(@ "hash_2c01d701bac5d9d3", 0);
  setdevdvarifuninitialized(@ "hash_698613e6c8c52243", 0);
}