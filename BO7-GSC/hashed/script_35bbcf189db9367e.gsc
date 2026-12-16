/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35bbcf189db9367e.gsc
**********************************************/

#using scripts\common\squad_notification.gsc;
#using script_41ca4cfec8297132;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\trigger;

#namespace namespace_1f3f9eb1e9681da5;

function function_5c3509d0ef194141(activity_instance, var_14d8832d368edd7c, var_4e1c68599e0a265e, var_b0c8e210a11835de, countdown_time = 5) {
  var_678759dcf4f532b7 = function_ffc96a24d6f74919(var_14d8832d368edd7c, activity_instance, var_4e1c68599e0a265e, countdown_time);

  if(!isDefined(var_678759dcf4f532b7)) {
    return;
  }

  if(isarray(var_b0c8e210a11835de)) {
    var_678759dcf4f532b7.var_b0c8e210a11835de = var_b0c8e210a11835de;
  } else {
    var_678759dcf4f532b7.var_b0c8e210a11835de = activity_instance.playerparticipants;
  }

  foreach(player in var_678759dcf4f532b7.var_b0c8e210a11835de) {
    player val::set("squad_notification", "damage", 0);
    player val::set("squad_notification", "vehicle_use", 0);

    if(player isvehicleactive()) {
      player leavevehicle(0, 1);
    }
  }

  var_678759dcf4f532b7 thread function_7f03db7e6d64b353(countdown_time);

  foreach(player in activity_instance.playerparticipants) {
    function_dcbcb7287b57b18(player, countdown_time);
  }
}

function function_9dbeaf9ca833864(activity_instance, var_14d8832d368edd7c, var_4e1c68599e0a265e, countdown_time = 5, var_7931c8b98d8aa1c8, var_678759dcf4f532b7, var_dc122ae7f4a6434b = 0) {
  if(!var_678759dcf4f532b7) {
    var_678759dcf4f532b7 = function_ffc96a24d6f74919(var_14d8832d368edd7c, activity_instance, var_4e1c68599e0a265e, countdown_time, var_7931c8b98d8aa1c8);
  }

  if(!isDefined(var_678759dcf4f532b7)) {
    return;
  }

  var_678759dcf4f532b7.trigger = getEnt(var_678759dcf4f532b7.var_30be74fbdfe5bbae.target, #targetname);
  var_678759dcf4f532b7.var_dc122ae7f4a6434b = var_dc122ae7f4a6434b;
  var_678759dcf4f532b7.var_b0c8e210a11835de = activity_instance.playerparticipants;

  foreach(player in activity_instance.playerparticipants) {
    if(player istouching(var_678759dcf4f532b7.trigger)) {
      var_678759dcf4f532b7.var_b0c8e210a11835de = arrayremove(var_678759dcf4f532b7.var_b0c8e210a11835de, player);
    }
  }

  trigger::makeenterexittrigger(var_678759dcf4f532b7.trigger, &function_636639102eeb77c5, &function_16c9cf0a1d1d2f8f, undefined, undefined, &function_b3a4eb7a9647e2ba, var_678759dcf4f532b7);
}

function function_ffc96a24d6f74919(targetname, activity_instance, var_4e1c68599e0a265e, countdown_time, var_7931c8b98d8aa1c8) {
  var_2b0fa2a97f5259a7 = activity_common::function_d54f02a6971bb9ab(activity_instance.type);

  foreach(struct in var_2b0fa2a97f5259a7.linkedstructs) {
    if(struct.targetname == targetname) {
      var_30be74fbdfe5bbae = struct;
    }
  }

  if(!isDefined(var_30be74fbdfe5bbae)) {
    if(isDefined(var_7931c8b98d8aa1c8)) {
      utility::flag_set(var_7931c8b98d8aa1c8);
    }

    if(isDefined(var_4e1c68599e0a265e)) {
      utility::flag_set(var_4e1c68599e0a265e);
    }

    iprintlnbold("<dev string:x24>" + targetname + "<dev string:x4c>");

    return;
  }

  var_2a967179b9d0ed94 = var_30be74fbdfe5bbae utility::get_linked_structs();
  ob_story_mission_utils::function_951c981f223e8243(var_2a967179b9d0ed94);
  var_678759dcf4f532b7 = {
    #var_7931c8b98d8aa1c8: var_7931c8b98d8aa1c8, #var_30be74fbdfe5bbae: var_30be74fbdfe5bbae, #var_2a967179b9d0ed94: var_2a967179b9d0ed94, #var_7912a25e470ce933: countdown_time, #countdown_time: countdown_time, #var_4e1c68599e0a265e: var_4e1c68599e0a265e, #activity_instance: activity_instance, #id: targetname
  };
  return var_678759dcf4f532b7;
}

function private function_636639102eeb77c5(player, trigger, payload) {
  var_678759dcf4f532b7 = payload;

  if(arraycontains(var_678759dcf4f532b7.var_b0c8e210a11835de, player)) {
    var_678759dcf4f532b7.var_b0c8e210a11835de = arrayremove(var_678759dcf4f532b7.var_b0c8e210a11835de, player);
  }

  if(!utility::flag(payload.id + "_first_triggered")) {
    utility::flag_set(payload.id + "_first_triggered");

    foreach(var_3fc589275c8a6f55 in payload.activity_instance.playerparticipants) {
      var_3fc589275c8a6f55 val::set("squad_notification", "damage", 0);
    }

    var_678759dcf4f532b7 thread function_7f03db7e6d64b353(var_678759dcf4f532b7.countdown_time);

    foreach(player in var_678759dcf4f532b7.var_b0c8e210a11835de) {
      function_dcbcb7287b57b18(player, var_678759dcf4f532b7.var_7912a25e470ce933);
    }
  } else {
    function_35c3f43dbf143af5(player);
  }

  if(var_678759dcf4f532b7.var_b0c8e210a11835de.size == 0) {
    var_678759dcf4f532b7 function_1c4ce3aab4cf48dc();
  }
}

function private function_16c9cf0a1d1d2f8f(player, trigger, payload) {
  var_678759dcf4f532b7 = payload;
  function_dcbcb7287b57b18(player, var_678759dcf4f532b7.var_7912a25e470ce933);

  if(!arraycontains(var_678759dcf4f532b7.var_b0c8e210a11835de, player)) {
    var_678759dcf4f532b7.var_b0c8e210a11835de[var_678759dcf4f532b7.var_b0c8e210a11835de.size] = player;
  }
}

function function_b3a4eb7a9647e2ba(player, trigger, payload) {
  if(isai(player)) {
    return 1;
  }
}

function function_7f03db7e6d64b353(var_a44d70a15368de39) {
  self.activity_instance endon(#"hash_8b70d222c16de1d9");
  var_678759dcf4f532b7 = self;

  for(i = 0; i < var_a44d70a15368de39; i++) {
    var_678759dcf4f532b7.var_7912a25e470ce933 = var_a44d70a15368de39 - i;

    if(var_678759dcf4f532b7.var_7912a25e470ce933 == 1 && isDefined(self.var_7931c8b98d8aa1c8)) {
      utility::flag_set(self.var_7931c8b98d8aa1c8);
    }

    wait 1;
  }

  foreach(player in self.var_b0c8e210a11835de) {
    player thread function_ffe63c844d53a59d(self);
  }

  function_a4d977b99bf31108();
  function_1c4ce3aab4cf48dc();
}

function function_ffe63c844d53a59d(var_678759dcf4f532b7) {
  player::_freezecontrols(1);
  player::_freezelookcontrols(1);
  var_a1e68c33991c906f = var_678759dcf4f532b7.var_2a967179b9d0ed94[self.sessionuimemberindex];

  if(self getclientomnvar("ui_world_fade") > 0) {
    game_utility::fadetoblackforplayerkeepui(self, 1, 1.5);
  }

  if(self getclientomnvar("ui_total_fade") > 0) {
    game_utility::fadetoblackforplayer(self, 1, 1.5);
  }

  coop::teleport_player(self, var_a1e68c33991c906f);

  if(self getclientomnvar("ui_world_fade") > 0) {
    game_utility::fadetoblackforplayerkeepui(self, 0, 1.5);
  }

  if(self getclientomnvar("ui_total_fade") > 0) {
    game_utility::fadetoblackforplayer(self, 0, 1.5);
  }

  utility::ent_flag_init(var_678759dcf4f532b7.id + "_player_teleported");
  utility::ent_flag_set(var_678759dcf4f532b7.id + "_player_teleported");
  player::_freezecontrols(0);
  player::_freezelookcontrols(0);
}

function private function_a4d977b99bf31108() {
  var_fcb4ae47e2aa4903 = 0;

  while(!var_fcb4ae47e2aa4903) {
    var_fcb4ae47e2aa4903 = 1;

    foreach(player in self.var_b0c8e210a11835de) {
      if(!player || !player isconnected()) {
        continue;
      }

      if(!player utility::flag(self.id + "_player_teleported")) {
        var_fcb4ae47e2aa4903 = 0;
        break;
      }
    }

    wait 0.1;
  }
}

function function_1c4ce3aab4cf48dc() {
  foreach(player in self.activity_instance.playerparticipants) {
    player val::reset_all("squad_notification");
  }

  if(isDefined(self.var_7931c8b98d8aa1c8) && !utility::flag(self.var_7931c8b98d8aa1c8)) {
    utility::flag_set(self.var_7931c8b98d8aa1c8);
  }

  if(isDefined(self.var_4e1c68599e0a265e)) {
    utility::flag_set(self.var_4e1c68599e0a265e);
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  self.activity_instance notify(#"hash_8b70d222c16de1d9");
}

function function_35c3f43dbf143af5(player) {
  player squad_notification::close("squad_notification");
}

function function_dcbcb7287b57b18(player, var_322bec20097cad70) {
  if(!isDefined(level.gametypebundle.var_2fb304cdde78a01d)) {
    return;
  }

  if(!(player isconnected() && player.sessionstate == "playing")) {
    return;
  }

  player thread squad_notification::create("squad_notification", level.gametypebundle.var_2fb304cdde78a01d, var_322bec20097cad70, undefined, &"coop_game_play/squad_notification_syncing");
}