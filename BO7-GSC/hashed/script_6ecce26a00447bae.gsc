/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ecce26a00447bae.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_629fd7d4479d556d;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;

#namespace mapselect;

function init() {
  function_b3b7241c1e94e3b1();
}

function function_b3b7241c1e94e3b1() {
  if(namespace_9d8e359c3b1041e5::function_f67fae8ef25c92b9()) {
    val::group_register("map_select", ["usability", "killstreaks", "supers", "fire", "weapon_switch", "allow_jump", "mantle"]);
    return;
  }

  if(namespace_9d8e359c3b1041e5::function_cfb5f8c2e930a89b()) {
    val::group_register("map_select", ["usability", "killstreaks", "supers", "fire", "weapon_switch", "allow_movement", "allow_jump", "mantle"]);
    return;
  }

  val::group_register("map_select", ["usability", "killstreaks", "supers", "gesture", "fire", "weapon_switch", "allow_movement", "offhand_weapons", "allow_jump", "mantle"]);
}

function mapselect_getweapon() {
  return "ks_remote_map_mp";
}

function function_ec95e9f1b6d329fb(info, selectnum, directionalselection, var_dc92dfb129a68d17) {
  if(!isDefined(info)) {
    assertmsg("<dev string:x24>");
    return;
  }

  issuper = self.super == info;
  val::group_set("map_select", 0);
  self setsoundsubmix("mp_killstreak_overlay");
  navmesh = 0;

  if(isDefined(info.streakname)) {
    if(killstreak::isnavmeshkillstreak(info.streakname)) {
      navmesh = 1;
    }

    bundle = killstreak_utility::function_f943c0602acdc2af(info.streakname);
  }

  if(!isDefined(selectnum)) {
    selectnum = 1;
  }

  if(!isDefined(directionalselection)) {
    directionalselection = 0;
  }

  thread function_69177d8b738592ac(info, issuper, var_dc92dfb129a68d17);
  thread function_ca3543d35768c635();
  thread function_5b311b65301a42bf();
  thread function_3619065a1edee424();
  thread function_830301e42c450b64();
  mappointinfo = undefined;
  streakref = info.streakname;

  if(issuper) {
    streakref = info.staticdata.ref;
  }

  killstreak_shared::starttabletscreen(streakref, 0.05);
  mappointinfo = function_35ca097d25bb247c(info, selectnum, directionalselection);

  if(isDefined(self)) {
    time = bundle.var_12c7cf79dc02d806 ?? 0.75;

    if(self.var_45ab03788f1a0a4d) {
      time = 0;
    }

    killstreak_shared::stoptabletscreen(streakref, time);

    if(player::isreallyalive(self)) {
      val::group_reset("map_select");
    }

    self clearsoundsubmix("mp_killstreak_overlay");
  }

  return mappointinfo;
}

function function_35ca097d25bb247c(info, selectnum, directionalselection) {
  self endon(#"disconnect");
  self notify(#"hash_ed43f44202433dc4");
  usehints = 1;

  if(selectnum <= 1) {
    self setclientomnvar("ui_map_select_uses", -1);
    usehints = 0;
  }

  self.mapselectpickcounter = 0;
  self.previousmapselectioninfo = undefined;
  locationinfo = [];
  var_51fc6f0df6b32c0e = 1;

  if(isDefined(info) && isDefined(info.var_8e2398ebc25b545c)) {
    var_51fc6f0df6b32c0e = info.var_8e2398ebc25b545c;
  }

  if(var_51fc6f0df6b32c0e) {
    thread function_62eab80d224d780(info);
  }

  if(usehints) {
    self setclientomnvar("ui_map_select_uses", selectnum);
    self setclientomnvar("ui_map_select_count", selectnum);
  }

  returninfo = undefined;
  self dlog_recordplayerevent("dlog_event_killstreak_tablet", ["file_line_info", "Before ui_map_select_uses"]);
  streakbundle = level.streakglobals.streakbundles[info.streakname];

  while(self.mapselectpickcounter < selectnum) {
    returninfo = function_7aa8aa7be2286f69();

    if(!isDefined(returninfo) || returninfo.string == "death") {
      self.var_45ab03788f1a0a4d = 1;
      locationinfo = undefined;
      break;
    } else if(returninfo.string == "cancel_location") {
      locationinfo = undefined;
      var_d9b7bdd8a28490d1 = level.projectbundle.var_e76a983ae9b28b00 ? level.projectbundle.var_e76a983ae9b28b00 : "iw9_ks_tablet_ui_select_final_plr";
      self playlocalsound(streakbundle.var_4963939b443090a ?? var_d9b7bdd8a28490d1);
      break;
    }

    var_3e6b5f079ea6ae9e = returninfo.location + (0, 0, 10000);
    var_2ba7a759e251c071 = returninfo.location - (0, 0, 10000);
    var_847f780b10d918e5 = level.activekillstreaks;
    contentoverride = trace::create_contents(0, 1, 0, 1, 1);
    locationtrace = trace::ray_trace(var_3e6b5f079ea6ae9e, var_2ba7a759e251c071, var_847f780b10d918e5, contentoverride, 0, 1);
    returninfo.location = locationtrace["position"];
    locationinfo[locationinfo.size] = returninfo;
    self.mapselectpickcounter++;
    var_291633f99eb4e62d = level.projectbundle.var_a9ba1289bff6b02c ? level.projectbundle.var_a9ba1289bff6b02c : "iw9_ks_tablet_ui_select_plr";
    self playlocalsound(streakbundle.var_2b0bbdf66f603816 ?? var_291633f99eb4e62d);

    if(usehints) {
      self setclientomnvar("ui_map_select_uses", selectnum - self.mapselectpickcounter);
    }
  }

  self dlog_recordplayerevent("dlog_event_killstreak_tablet", ["file_line_info", "After ui_map_select_uses"]);
  self notify(#"map_select_exit", returninfo);
  return locationinfo;
}

function function_7aa8aa7be2286f69() {
  if(isbot(self)) {
    hostplayer = undefined;

    foreach(player in level.players) {
      if(player ishost()) {
        hostplayer = player;
        break;
      }
    }

    returninfo = spawnStruct();
    returninfo.location = hostplayer.origin;
    returninfo.angles = randomintrange(0, 360);
    returninfo.string = "<dev string:x59>";
    return returninfo;
  }

  return waittill_confirm_or_cancel("confirm_location", "cancel_location", "death");
}

function function_62eab80d224d780(info) {
  self endon(#"map_select_exit");
  weaponname = info.weaponname ?? "ks_remote_map_mp";

  while(true) {
    currentweapon = self getcurrentweapon();

    if(currentweapon.basename != weaponname) {
      self notify(#"cancel_location");
      break;
    }

    waitframe();
  }
}

function function_69177d8b738592ac(info, issuper, var_dc92dfb129a68d17) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"map_select_exit", exitinfo);
  function_ce397939dde8936c(info, issuper, exitinfo, var_dc92dfb129a68d17);
}

function function_ca3543d35768c635() {
  self endon(#"disconnect");
  self endon(#"map_select_exit");
  level endon(#"game_ended");

  while(true) {
    if(emp_debuff::is_empd()) {
      self notify(#"cancel_location");
      break;
    }

    waitframe();
  }
}

function function_5b311b65301a42bf() {
  self endon(#"disconnect");
  self endon(#"map_select_exit");
  level endon(#"game_ended");
  self waittill(#"meatshield_victim_grabbed");
  self.var_45ab03788f1a0a4d = 1;
  self notify(#"cancel_location");
}

function function_3619065a1edee424() {
  self endon(#"disconnect");
  self endon(#"map_select_exit");
  level waittill(#"game_ended");
  self notify(#"cancel_location");
}

function function_830301e42c450b64() {
  self endon(#"disconnect");
  self endon(#"map_select_exit");
  level endon(#"game_ended");
  self setclientomnvar("ui_location_selection_countdown", gettime() + 30000);
  utility::waittill_any_timeout(30, "death", "last_stand_enter");
  self notify(#"cancel_location");
}

function function_74e31405d43e142(navmesh, directionalselection, directionaltype, selectortype, info, selectorradius, var_a99f66222c6d27ff, var_a86b041c65e59e27, radarshowenemydirection, var_51fc6f0df6b32c0e) {
  if(!isDefined(self.pers["startedMapSelect"])) {
    self.pers["startedMapSelect"] = [];

    if(!info.var_d53d8dea4a240bbc) {
      thread mapselect_watchdeath();
    }
  }

  if(radarshowenemydirection) {
    info.var_aac388534ddaf898 = 1;
    info.var_80b8aead1e08d421 = self.radarshowenemydirection;
    self.radarshowenemydirection = radarshowenemydirection;
  }

  if(isDefined(info)) {
    thread function_46abfb247ace08cc(info, var_a86b041c65e59e27);
  }

  if(!isDefined(navmesh)) {
    navmesh = 0;
  }

  if(!isDefined(directionalselection)) {
    directionalselection = 0;
  }

  if(!isDefined(directionaltype)) {
    directionaltype = "circle_marker";
  }

  if(!isDefined(selectortype)) {
    selectortype = 0;
  }

  if(!isDefined(selectorradius)) {
    selectorradius = 1000;
  }

  if(!isDefined(var_a99f66222c6d27ff)) {
    var_a99f66222c6d27ff = 0;
  }

  if(!isDefined(var_51fc6f0df6b32c0e)) {
    var_51fc6f0df6b32c0e = 1;
  }

  self dlog_recordplayerevent("dlog_event_killstreak_tablet", ["file_line_info", "Before BeginLocationSelection"]);
  self beginlocationselection(navmesh, directionalselection, directionaltype, var_51fc6f0df6b32c0e, selectortype, selectorradius, var_a99f66222c6d27ff);
  self dlog_recordplayerevent("dlog_event_killstreak_tablet", ["file_line_info", "After BeginLocationSelection"]);
  fallbackdeploysound = level.projectbundle.var_6427aafc6515c1f7 ? level.projectbundle.var_6427aafc6515c1f7 : "iw9_ks_tablet_ui_screen_plr";
  self playlocalsound(info.bundle.var_b3fb9f5453fca2ad ?? fallbackdeploysound);
}

function function_46abfb247ace08cc(info, var_a86b041c65e59e27) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  info endon(#"killstreak_finished_with_deploy_weapon");

  if(!isDefined(info.var_82be507d9fedab93)) {
    info.var_82be507d9fedab93 = 0;
  }

  var_c9183273cee4c209 = function_ad14c192df8a569e(info);

  if(function_14311091c6300ba5(info) || self.pers["startedMapSelect"][var_c9183273cee4c209].var_82be507d9fedab93 < var_a86b041c65e59e27) {
    if(!isDefined(self.pers["startedMapSelect"][var_c9183273cee4c209])) {
      self.pers["startedMapSelect"][var_c9183273cee4c209] = info;
    }

    if(isDefined(info.streakname)) {
      if(!info.bundle.var_21a1e0703ae543ce) {
        if(!isDefined(var_a86b041c65e59e27)) {
          var_a86b041c65e59e27 = 1;
        }

        while(self.pers["startedMapSelect"][var_c9183273cee4c209].var_82be507d9fedab93 < var_a86b041c65e59e27) {
          triggeroneoffradarsweep(self, info.bundle.var_4770547a59d815d4);
          self.pers["startedMapSelect"][var_c9183273cee4c209].var_82be507d9fedab93++;

          if(self.pers["startedMapSelect"][var_c9183273cee4c209].var_82be507d9fedab93 < var_a86b041c65e59e27) {
            wait getradarupdatetime(self) / 1000;
          }
        }
      }
    }
  }
}

function function_ce397939dde8936c(info, issuper, exitinfo, var_dc92dfb129a68d17) {
  self.mapselectpickcounter = undefined;
  self.mapselectdircounter = undefined;
  self.previousmapselectioninfo = undefined;

  if(info.var_aac388534ddaf898) {
    info.var_aac388534ddaf898 = undefined;
    self.radarshowenemydirection = info.var_80b8aead1e08d421;
  }

  if(player::isreallyalive(self)) {
    if(exitinfo.string != "cancel_location" && var_dc92dfb129a68d17) {} else if(issuper) {
      self notify(#"hash_9d962d5d615b5103");
    } else {
      info notify(#"killstreak_finished_with_deploy_weapon");
    }
  }

  if(exitinfo.string == "confirm_location" || exitinfo.string == "death" && !info.var_d53d8dea4a240bbc) {
    var_c9183273cee4c209 = function_ad14c192df8a569e(info);
    self.pers["startedMapSelect"][var_c9183273cee4c209] = undefined;
  }

  hostmigration::function_e4966571d4968fe9(0.25);

  if(isDefined(self)) {
    self endlocationselection();
    self setclientomnvar("ui_map_select_count", -1);

    if(isDefined(info) && info.var_c91cbd0522730b07) {
      namespace_9d8e359c3b1041e5::function_f04bdccad87bc790();
    }
  }
}

function private function_14311091c6300ba5(info) {
  var_65552c0bb22aabe4 = self.pers["startedMapSelect"];

  if(isDefined(var_65552c0bb22aabe4)) {
    foreach(instance in var_65552c0bb22aabe4) {
      if(!function_154739a8e4468691(instance, info)) {
        return false;
      }

      if(!function_313f3d12b0bca8bc(instance, info)) {
        return false;
      }
    }
  }

  return true;
}

function private function_154739a8e4468691(var_d0061ee1708770d9, newinfo) {
  if(isDefined(var_d0061ee1708770d9.staticdata) && isDefined(newinfo.staticdata)) {
    if(var_d0061ee1708770d9.staticdata.ref == newinfo.staticdata.ref && var_d0061ee1708770d9.lifeid == newinfo.lifeid) {
      return false;
    }
  }

  return true;
}

function private function_313f3d12b0bca8bc(var_d0061ee1708770d9, newinfo) {
  if(isDefined(var_d0061ee1708770d9.streakname) && isDefined(newinfo.streakname)) {
    if(var_d0061ee1708770d9.streakname == newinfo.streakname && var_d0061ee1708770d9.lifeid == newinfo.lifeid) {
      return false;
    }
  }

  return true;
}

function private mapselect_watchdeath() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"death");
    self.pers["startedMapSelect"] = [];
  }
}

function private function_ad14c192df8a569e(info) {
  var_c9183273cee4c209 = undefined;

  if(isDefined(info.staticdata)) {
    var_c9183273cee4c209 = info.staticdata.ref;
  } else if(isDefined(info.streakname)) {
    var_c9183273cee4c209 = info.streakname;
  }

  if(!isDefined(var_c9183273cee4c209)) {
    iprintln("<dev string:x6a>");
  }

  return var_c9183273cee4c209;
}

function waittill_confirm_or_cancel(confirmstring, cancelstring, endstring) {
  if(confirmstring != "death" && cancelstring != "death" && endstring != "death") {
    self endon(#"death");
  }

  ent = spawnStruct();

  if(isDefined(confirmstring)) {
    childthread waittill_return(confirmstring, ent);
  }

  if(isDefined(cancelstring)) {
    childthread waittill_return(cancelstring, ent);
  }

  if(isDefined(endstring)) {
    childthread waittill_return(endstring, ent);
  }

  ent waittill(#"returned", location, angle, string);
  ent notify(#"die");
  returninfo = spawnStruct();
  returninfo.location = location;
  returninfo.angles = angle;
  returninfo.string = string;
  return returninfo;
}

function private waittill_return(confirmstring, ent) {
  if(confirmstring != "death") {
    self endon(#"death");
  }

  ent endon(#"die");
  self waittill(confirmstring, location, angle);
  ent notify(#"returned", location, angle, confirmstring);
}