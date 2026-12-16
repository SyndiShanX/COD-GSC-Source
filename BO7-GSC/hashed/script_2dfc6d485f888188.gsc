/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dfc6d485f888188.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4df5b93e9af983e2;

function private autoexec __init__system__() {
  system::register(#"hash_497e414c8c7ab29d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_ELITE_ENEMY", &function_4e61ed465dce1eb7);
}

function function_4e61ed465dce1eb7() {
  activity_common::function_944074f3079c1d4e("BONGO_ELITE_ENEMY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_ELITE_ENEMY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_ELITE_ENEMY", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BONGO_ELITE_ENEMY", 4, &function_5073eefc1d4b4099);

  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b["saw_bongo_activity_elite_enemy_objective_marker"] = % "ping_location_go";

  function_e843548d6ce02b75();
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_d7902a99156f281e = &function_d7902a99156f281e;
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private activity_begin() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");
  origin = activity_instance_common::function_776ee11e7acc64a5(activity);
  activity.request_id = ai_spawn_director::spawn_request(activity.var_332f929de1894b2b.encounter, origin, activity.var_332f929de1894b2b.spawnradius, 1, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(activity.request_id, &function_a5f4042f20177c8c, activity);
  ai_spawn_director::function_a49c35b72d6b6fea(activity.request_id, &function_e6648940e35ee232, activity);

  if(getdvarint(@ "hash_ca6d17d4ab9cb22b", 1)) {
    function_64ac8c4e752f4dca(activity.request_id, 0);
  }
}

function private function_d4acef179eb9f9b2() {
  activity = self;

  if(activity.request_id) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(activity.request_id);
  }
}

function private function_5073eefc1d4b4099() {
  activity = self;
  return utility::function_8391781ea0784541(activity.enemies)[0].origin;
}

function private function_d7902a99156f281e(player) {
  activity = self;

  foreach(agent in activity.enemies) {
    if(agent.enemy == player) {
      return true;
    }
  }

  return false;
}

function private function_a5f4042f20177c8c(requestid, activity, agent, data) {
  agent.var_1588af4d0f09a140 = &function_17cb46a9b5ceded1;
  agent.activity = activity;
  var_42488f59f4eb0372 = getDvar(@ "hash_36fca0d53d90faa4", "veh_sat_mil_light_heli_wz");
  agent.var_c9852ed12f30a7ab = strtok(var_42488f59f4eb0372, ",");
  agent callback::add("on_zombie_ai_damaged", &function_975bf5c275577adc);
  namespace_5c4d20478f7c27fb::function_ea8a208a766d0524(requestid, activity, agent, data);

  if(!isDefined(activity.enemies)) {
    activity.enemies = [];
  }

  activity.enemies = arraycombineunique(activity.enemies, [agent]);
  agent playSound(#"hash_d3f4d8220a0ee7a4");
  agent waittill(#"death");
  namespace_5c4d20478f7c27fb::function_333e692c891758bb(activity.var_47e6a16ebba92f77, "specialEnemiesKilled");

  foreach(player in activity_instance_common::function_4225efca86f0dea9(activity)) {
    player thread hud_message::showsplash("br_bongo_cradle_breach_mangler_eliminated");
  }

  var_d7be089922e42461 = namespace_5c4d20478f7c27fb::function_501ceea91ee698e7(agent.lastattacker);

  if(var_d7be089922e42461) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity, "Mangler killed by " + var_d7be089922e42461.name);
    agent playSound(#"hash_b8fd3ef1618826a8");

    if(activity.var_332f929de1894b2b.var_b305ed5a5ed070bd) {
      activity thread function_a5801350398fdea1(var_d7be089922e42461, agent.origin);
    }

    return;
  }

  agent playSound(#"hash_b0cb20c628ad5867");
}

function private function_975bf5c275577adc(dmg_struct) {
  if(dmg_struct.einflictor.vehiclename && arraycontains(self.var_c9852ed12f30a7ab, dmg_struct.einflictor.vehiclename)) {
    dmg_struct.idamage = 0;
  }

  if(isPlayer(dmg_struct.eattacker) && self.activity) {
    thread function_2219d354659834ca();

    if(!isDefined(self.activity.var_47e6a16ebba92f77)) {
      self.activity.var_47e6a16ebba92f77 = [];
    }

    self.activity.var_47e6a16ebba92f77 = arraycombineunique(self.activity.var_47e6a16ebba92f77, [dmg_struct.eattacker]);
    namespace_9085ae059032a84f::function_16b3cfd89a1669f7(1, self.activity, {
      #players: [dmg_struct.eattacker]
    });
  }
}

function private function_2219d354659834ca() {
  self endon(#"death");

  if(!getdvarint(@ "hash_bcdc3703be391e83", 1) || self.var_5d2ae75e1048091a || self.enemy) {
    return;
  }

  self.var_5d2ae75e1048091a = 1;
  wait getdvarint(@ "hash_458131472a5765af", 5);

  if(!self.enemy) {
    self.health = self.maxhealth;
  }

  self.var_5d2ae75e1048091a = 0;
}

function private function_17cb46a9b5ceded1(agent) {
  spawnoptions = common_item::function_b5f9898fe07a29f9(agent);
  killingteam = agent.lastattacker.team;

  if(killingteam) {
    spawnoptions.payload = [#"teamselect", killingteam];
    spawnoptions.var_86e1dfe484f8411a = killingteam;
  }

  return spawnoptions;
}

function private function_fd11a1b2ef69f1ef(player, weaponscriptable) {
  level endon(#"game_ended");
  objective = objidpoolmanager::requestobjectiveid(0);
  objidpoolmanager::objective_add_objective(objective, "current", weaponscriptable.origin, "icn_loadout", "icon_regular");
  objidpoolmanager::objective_playermask_hidefromall(objective);
  objidpoolmanager::objective_playermask_addshowplayer(objective, player);
  objidpoolmanager::objective_showdistance(objective, 0);
  objective_setbackground(objective, 1);
  objective_setzoffset(objective, 30);
  weaponscriptable waittill(#"death");

  if(objective) {
    objective_delete(objective);
  }
}

function private function_a5801350398fdea1(player, origin) {
  favoriteloadout = player class::function_c076a1e54ebf636a();
  weapon = favoriteloadout.loadoutprimaryobject;

  if(!weapon) {
    defaultloadout = player class::loadout_getorbuildclassstruct("default1");
    weapon = defaultloadout.loadoutprimaryobject;
  }

  assert(weapon);
  weapondata = {
    #count: item_weapon::function_40acef7fe7fe290(weapon, weapon.var_e4de3f79b4ac164f), #var_2cb6d045c209a9ff: weapon
  };
  spawnoptions = common_item::function_65c7b093a7001815(origin);
  weaponscriptable = item_weapon::function_53da2af5697709f8(weapon, weapondata, spawnoptions);
  wait self.var_332f929de1894b2b.var_aabadbe3a3365142 ?? 1.5;

  if(!weaponscriptable) {
    return;
  }

  thread function_fd11a1b2ef69f1ef(player, weaponscriptable);
}

function private function_e6648940e35ee232(request_id, activity_instance, data) {
  if(activity_instance_common::function_be0fb090edaf64f(activity_instance) == 0) {
    return;
  }

  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_e843548d6ce02b75() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x33>", "<dev string:x50>", &function_385518107ff2081);
  devgui::function_77df7fe7dd273e10();
}

function private function_385518107ff2081() {
  player = level.players[0];
  thread function_a5801350398fdea1(player, player.origin);
}

# /