/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_42b685d02067d903.gsc
**********************************************/

#using script_4e8ed387df0e1b96;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\ob\systems\ob_exfil;

#namespace namespace_d1769a0a2ddc2bef;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_99c38010d3e975a4", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "ACTIVITY_STORY_RETURN";
  activity_common::registeractivitytype("ACTIVITY_STORY_RETURN", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("ACTIVITY_STORY_RETURN", 1, &function_477932e3884ea1fd);
}

function function_477932e3884ea1fd() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  var_64ffacba090c91be = undefined;
  setnojiptime(1);

  if(level.var_bb86f77304f193c4.var_85d3e2feeb63a69c) {
    foreach(player in level.players) {
      if(player.sessionstate == "playing") {
        player.var_5cd415442d3a3551 = 1;
        player.s_exfil = {
          #var_c3bb490855720c7f: 1
        };
        level thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(player);
      }
    }

    return;
  }

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player val::set("activity_return", "damage", 0);
    player val::set("activity_return", "death", 0);
    player val::set("activity_return", "ignoreme", 1);
    player setclientdvar(@ "ui_opensummary", getdvarint(@ "hash_b96228242dc09e3e", 0));

    if(!isDefined(var_64ffacba090c91be)) {
      var_64ffacba090c91be = player;
    }
  }

  if(isfunction(level.var_7229e74abf36c408)) {
    level[[level.var_7229e74abf36c408]]();
  }

  namespace_b3838f71602cbab1::function_a19af5e33ad1e493();

  if(!level.onlinegame) {
    foreach(player in level.players) {
      player val::set("activity_return", "world_fade", 1);
      player val::set("activity_return", "show_hud", 0);
      player thread hud_util::fade_out(0, level.var_8899b54bb25b4c92 ?? "black");
    }

    var_9d7aad92ea8a6b71 = getDvar(@ "hash_ca08f59b64628422", "");

    if(var_9d7aad92ea8a6b71) {
      coop::function_dd1f5272db910886(var_9d7aad92ea8a6b71, {
        #var_f30dcea9829795ca: 1, #countdown: 0
      });
    }

    foreach(player in level.players) {
      player val::reset_all("activity_return");
      player hud_util::fade_in(0, "black");
    }

    hudelem = newhudelem();
    hudelem.alignx = "<dev string:x24>";
    hudelem.aligny = "<dev string:x2b>";
    hudelem.x = 320;
    hudelem.y = 320;
    hudelem.foreground = 1;
    hudelem.color = (1, 0.33, 0.33);
    hudelem.fontscale = 2;
    hudelem setdevtext("<dev string:x32>");
  } else {
    if(level.coop_reload == 2) {
      foreach(player in level.players) {
        player val::set("activity_return", "world_fade", 1);
        player val::set("activity_return", "show_hud", 0);
        player thread hud_util::fade_out(0, level.var_8899b54bb25b4c92 ?? "black");
      }

      hudelem = newhudelem();
      hudelem.alignx = "<dev string:x24>";
      hudelem.aligny = "<dev string:x2b>";
      hudelem.x = 320;
      hudelem.y = 320;
      hudelem.foreground = 1;
      hudelem.color = (1, 0.33, 0.33);
      hudelem.fontscale = 2;
      hudelem setdevtext("<dev string:x4b>");

      wait 3;
    }

    level thread namespace_b3838f71602cbab1::function_5f3a1579cbc6ac1e(var_64ffacba090c91be);
  }

  activity_instance waittill(#"_never_");
}