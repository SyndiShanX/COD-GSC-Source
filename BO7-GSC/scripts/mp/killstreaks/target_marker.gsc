/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\target_marker.gsc
****************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\hud_message;
#using scripts\mp\supers;
#using scripts\mp\utility\debug_utility;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\player;

#namespace target_marker;

function init() {
  val::group_register("target_marker", ["usability", "gesture", "sprint", "weapon_switch", "offhand_weapons", "melee", "execution_attack", "ladder_placement", "supers"]);
  val::register("targetmarker_on_failed_stop", 0, 0);
  val::register("targetmarker_on_air_stop", 0, 0);
  val::register("targetmarker_on_obstruction_stop", 0, 0);
}

function gettargetmarker(streakinfo, var_ff3ad3c9d65b87ae, var_825ad58d5c4b9461, var_1898021067b12378, deployweaponobj) {
  assert(isPlayer(self), "<dev string:x24>");

  if(!player::isreallyalive()) {
    return;
  }

  val::group_set("target_marker", 0);

  if(!var_1898021067b12378) {
    entity::_enableequipdeployvfx();
  }

  if(var_ff3ad3c9d65b87ae) {
    self notify(#"target_marker_begin_non_cancellable");
  }

  if(!isDefined(streakinfo.weaponname) && isDefined(streakinfo.deployweaponobj)) {
    streakinfo.weaponname = weapon::getweaponname(streakinfo.deployweaponobj);
  }

  if(isDefined(streakinfo.weaponname)) {
    weapon = makeweaponfromstring(streakinfo.weaponname);
  }

  markerinfo = undefined;

  if(isDefined(weapon)) {
    thread watchforinvalidweapon(weapon, streakinfo);
    thread watchforammouse(weapon, streakinfo);
  }

  thread watchforempapply(streakinfo);
  thread function_c6d314c7f9d0e61d(streakinfo);
  thread watchforlaststand(streakinfo);
  thread function_83c7ab68e81bcbc2(streakinfo);
  thread function_d186354d04ca5283(streakinfo);
  thread function_8ccd04ac04fdd8d4(streakinfo);
  thread function_1da1f77f2452c0be(streakinfo);
  thread function_30973f8732940bcc(streakinfo);
  thread function_1100484bac8f71e3(level.var_d9b64c8c2369f915, streakinfo);
  thread function_b335eda706eb54ad(level.var_d9b64c8c2369f915, streakinfo);

  if(!var_ff3ad3c9d65b87ae) {
    if(!isai(self)) {
      self notifyonplayercommand("equip_deploy_end", "+weapnext");
      self notifyonplayercommand("equip_deploy_end", "+weapprev");
      self notifyonplayercommand("equip_deploy_end", "+actionslot 4");

      if(!self isconsoleplayer()) {
        self notifyonplayercommand("equip_deploy_end", "+actionslot 5");
        self notifyonplayercommand("equip_deploy_end", "+actionslot 6");
        self notifyonplayercommand("equip_deploy_end", "+actionslot 7");
      }
    }
  }

  if(common_inventory::function_5c64d2b24a8c3e18()) {
    self setclientomnvar("ui_br_inventory_disabled", 1);
  }

  if(var_1898021067b12378 && deployweaponobj) {
    self function_2d1ebae13fd5c511(deployweaponobj);
    markerinfo = waittill_succeed_fail_end("equip_deploy_succeeded", "equip_deploy_failed", "equip_deploy_end", "equip_deploy_cancel", "giveLoadout_start");
  } else {
    while(true) {
      markerinfo = waittill_succeed_fail_end("equip_deploy_succeeded", "equip_deploy_failed", "equip_deploy_end", "equip_deploy_cancel", "giveLoadout_start");

      if(markerinfo.string == "equip_deploy_cancel") {
        break;
      }

      if(markerinfo.string == "equip_deploy_end") {
        if(!var_ff3ad3c9d65b87ae) {
          break;
        } else {
          hud_message::showerrormessage(%"killstreaks/cannot_switch");
        }

        continue;
      }

      if(markerinfo.string == "equip_deploy_failed") {
        hud_message::showerrormessage(%"killstreaks/cannot_be_placed");

        if(val::get("targetmarker_on_failed_stop")) {
          markerinfo = undefined;
          break;
        }

        continue;
      }

      if(isDefined(markerinfo) && markerinfo.string == "equip_deploy_succeeded") {
        var_73ee08fbcb402012 = function_d6e4569bd981ff9(markerinfo);

        if(isDefined(var_73ee08fbcb402012)) {
          hud_message::showerrormessage(var_73ee08fbcb402012);

          if(val::get("targetmarker_on_obstruction_stop")) {
            markerinfo = undefined;
            break;
          }

          continue;
        } else if(!self isonground() || self isonladder()) {
          hud_message::showerrormessage(%"killstreaks/cannot_be_placed_air");

          if(val::get("targetmarker_on_air_stop")) {
            markerinfo = undefined;
            break;
          }

          continue;
        } else if(isDefined(level.var_59abd25eeb5b2fed)) {
          canplant = self[[level.var_59abd25eeb5b2fed]](markerinfo.location);

          if(!canplant) {
            hud_message::showerrormessage(%"killstreaks/cannot_be_placed");
            continue;
          }
        } else if(isDefined(var_825ad58d5c4b9461) && self[[var_825ad58d5c4b9461]](markerinfo)) {
          continue;
        }
      }

      break;
    }
  }

  if(isDefined(markerinfo.location) && isDefined(markerinfo.angles)) {
    starttrace = markerinfo.location + (0, 0, 80);
    endtrace = markerinfo.location + (0, 0, -1000);
    contentsplacement = ["physicscontents_aiclip", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_playerclip", "physicscontents_item"];
    contentsoverride = physics_createcontents(contentsplacement);
    platformtrace = trace::sphere_trace(starttrace, endtrace, 20, undefined, contentsoverride);
    moving_platform = platformtrace["entity"];

    if(function_9816e67f7022702d(moving_platform)) {
      markerinfo.moving_platform = moving_platform;
      var_4f45ae116dd5a53a = markerinfo.location - moving_platform.origin;
      var_ef00cc6756764c1d = vectordot(var_4f45ae116dd5a53a, anglesToForward(moving_platform.angles));
      var_ef00cb67567649ea = -1 * vectordot(var_4f45ae116dd5a53a, anglestoright(moving_platform.angles));
      var_ef00ca67567647b7 = vectordot(var_4f45ae116dd5a53a, anglestoup(moving_platform.angles));
      markerinfo.moving_platform_offset = (var_ef00cc6756764c1d, var_ef00cb67567649ea, var_ef00ca67567647b7);
      markerinfo.moving_platform_angles_offset = combineangles(invertangles(moving_platform.angles), markerinfo.angles);
    } else if(getdvarint(@ "hash_50998d037e0d13b9", 0)) {
      if(platformtrace["hittype"] != "hittype_none" && isDefined(platformtrace["position"])) {
        thread debug_utility::drawsphere(markerinfo.location, 5, 30, (1, 0, 0));
        thread debug_utility::drawsphere(platformtrace["<dev string:x58>"], 5, 30, (0, 1, 0));

        anchorzoffset = (0, 0, 0);

        if(distancesquared(markerinfo.location, platformtrace["position"]) >= 100) {
          anchorzoffset = (0, 0, 10);
        }

        markerinfo.location = (markerinfo.location[0], markerinfo.location[1], platformtrace["position"][2]) - anchorzoffset;
      }
    }
  }

  if(common_inventory::function_5c64d2b24a8c3e18()) {
    self setclientomnvar("ui_br_inventory_disabled", 0);
  }

  if(player::isreallyalive(self)) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    val::reset_all("watchPlacement");
  }

  if(!var_1898021067b12378) {
    entity::_disableequipdeployvfx();
  }

  thread utility::delaythread(0.05, &val::group_reset, "target_marker");

  if(var_ff3ad3c9d65b87ae) {
    thread utility::delaythread(0.05, &utility::send_notify, "target_marker_end_non_cancellable");
  }

  return markerinfo;
}

function function_9816e67f7022702d(movingplatform) {
  if(!isDefined(movingplatform)) {
    return false;
  }

  if(isDefined(movingplatform.helperdronetype)) {
    return false;
  }

  if(movingplatform vehicle::is_vehicle() && movingplatform vehicle::get_ref() == % "hash_13a0340a4961ca24") {
    return false;
  }

  if(movingplatform.targetname == "dropped_weapon") {
    return false;
  }

  return true;
}

function isplacementplayerobstructed(marker) {
  var_254338994178d570 = 0;
  placementposition = marker.location;

  if(!trace::sphere_trace_passed(placementposition + (0, 0, 100), placementposition, 20, undefined, trace::create_character_contents())) {
    var_254338994178d570 = 1;
  }

  return var_254338994178d570;
}

function function_d6e4569bd981ff9(marker) {
  var_55d329b619f1c72d = undefined;
  placementposition = marker.location;
  trace = trace::sphere_trace(placementposition + (0, 0, 100), placementposition, 20, undefined, trace::create_character_contents());

  if(!isDefined(trace) || trace["hittype"] == "hittype_none") {
    return;
  }

  if(isPlayer(trace["entity"])) {
    var_55d329b619f1c72d = % "killstreaks/cannot_be_placed_player";
  } else {
    var_55d329b619f1c72d = % "hash_3ef62dd61cc48de6";
  }

  return var_55d329b619f1c72d;
}

function function_30973f8732940bcc(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"equip_deploy_succeeded");
  level endon(#"game_ended");

  if(!supers_mp::issuper(streakinfo.streakname)) {
    return;
  }

  utility::waittill_any("equip_deploy_end", "equip_deploy_cancel");
  thread supers_mp::refundsuper();
}

function watchforinvalidweapon(weapon, streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  while(true) {
    if(self getcurrentweapon().basename != weapon.basename) {
      if(isnullweapon(self getcurrentweapon())) {
        self notify(#"equip_deploy_cancel");
      } else {
        self notify(#"equip_deploy_end");
      }

      break;
    }

    waitframe();
  }
}

function watchforammouse(weapon, streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  totalclipammo = self getweaponammoclip(weapon);

  while(true) {
    self waittill(#"weapon_fired", objweapon);

    if(objweapon == weapon) {
      self setweaponammoclip(objweapon, totalclipammo);
    }
  }
}

function watchforempapply(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  self waittill(#"emp_applied");
  self notify(#"equip_deploy_end");
}

function function_c6d314c7f9d0e61d(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  while(true) {
    if(self isswimming()) {
      hud_message::showerrormessage(%"killstreaks/placement_canceled_water");
      self notify(#"equip_deploy_cancel");
      break;
    }

    waitframe();
  }
}

function watchforlaststand(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  waittillframeend();

  if(!self.inlaststand) {
    self waittill(#"last_stand_enter");
  }

  hud_message::showerrormessage(%"killstreaks/placement_canceled");
  self notify(#"equip_deploy_cancel");
}

function function_83c7ab68e81bcbc2(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  self waittill(#"meatshield_victim_grabbed");
  self notify(#"equip_deploy_cancel");
}

function function_d186354d04ca5283(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  while(true) {
    if(self isparachuting()) {
      hud_message::showerrormessage(%"killstreaks/placement_canceled");
      self notify(#"equip_deploy_cancel");
      break;
    }

    waitframe();
  }
}

function function_8ccd04ac04fdd8d4(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  waittillframeend();

  if(!self.oob) {
    self waittill(#"oob_cooldown_end");
  }

  self notify(#"equip_deploy_failed");
}

function function_1100484bac8f71e3(var_ace775178450f991, streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  if(isDefined(level.var_d9b64c8c2369f915)) {
    var_fb8f2ecd8ddf2904 = [];

    foreach(var_22621f521668d2c7 in var_ace775178450f991) {
      var_fb8f2ecd8ddf2904[var_fb8f2ecd8ddf2904.size] = var_22621f521668d2c7.origin;
    }

    while(true) {
      foreach(var_ea73240a5e60569f in var_fb8f2ecd8ddf2904) {
        var_817d2cfad4165fc2 = distancesquared(self.origin, var_ea73240a5e60569f);

        if(var_817d2cfad4165fc2 <= level.var_85b6ad765e4e6748) {
          self.var_b279b4c1d0ebfd9a = 1;
          val::set("watchPlacement", "fire", 0);
          break;
        }

        self.var_b279b4c1d0ebfd9a = 0;
      }

      waitframe();
    }
  }
}

function function_b335eda706eb54ad(var_ace775178450f991, streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  if(isDefined(level.var_d9b64c8c2369f915)) {
    self notifyonplayercommand("deploy_attempt", "+attack");
    thread function_b3905f7942488620(streakinfo);

    while(true) {
      self waittill(#"deploy_attempt");

      if(self.var_b279b4c1d0ebfd9a) {
        hud_message::showerrormessage(%"killstreaks/cannot_be_placed");
      }

      waitframe();
    }
  }
}

function function_b3905f7942488620(streakinfo) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  streakinfo waittill(#"killstreak_finished_with_deploy_weapon");
  self notifyonplayercommandremove("deploy_attempt", "+attack");
}

function function_1da1f77f2452c0be(streakinfo) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  while(true) {
    if(self isinexecutionattack() || self isinexecutionvictim()) {
      self notify(#"equip_deploy_cancel");
      break;
    }

    waitframe();
  }
}

function watchforplacementfirestate(streakinfo, endonnotify, weaponobj) {
  self endon(endonnotify);
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");

  if(isDefined(weaponobj) && !killstreakdeploy::candeploykillstreak(streakinfo, weaponobj)) {
    return;
  }

  allowplacement = self function_83761e0b59aa9607() && !entity::touchingoobtrigger();

  if(!allowplacement) {
    val::set("watchPlacement", "fire", 0);
  }

  val::set("watchPlacement", "usability", 0);
  thread function_e29c7ef2e20b1b21(streakinfo, endonnotify);

  while(true) {
    self waittill(#"hash_d800703acd152163", placementstate);

    if(!placementstate) {
      if(allowplacement) {
        allowplacement = 0;
        val::set("watchPlacement", "fire", 0);
      }

      continue;
    }

    if(!entity::touchingoobtrigger()) {
      if(!allowplacement) {
        allowplacement = 1;
        val::set("watchPlacement", "fire", 1);
      }
    }
  }
}

function function_e29c7ef2e20b1b21(streakinfo, endonnotify) {
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  self waittill(endonnotify);
  val::reset_all("watchPlacement");
}

function waittill_succeed_fail_end(confirmstring, failstring, endstring, cancelstring, var_6e4dc9aabbd3af67) {
  ent = spawnStruct();

  if(isDefined(confirmstring)) {
    childthread waittill_return(confirmstring, ent);
  }

  if(isDefined(failstring)) {
    childthread waittill_return(failstring, ent);
  }

  if(isDefined(endstring)) {
    childthread waittill_return(endstring, ent);
  }

  if(isDefined(cancelstring)) {
    childthread waittill_return(cancelstring, ent);
  }

  if(isDefined(var_6e4dc9aabbd3af67)) {
    childthread waittill_return(var_6e4dc9aabbd3af67, ent);
  }

  childthread waittill_return("death", ent);
  ent waittill(#"returned", vfxoffset, weaponname, location, angle, string);
  ent notify(#"die");
  returninfo = spawnStruct();
  returninfo.weapon = weaponname;
  returninfo.location = location;
  returninfo.angles = angle;
  returninfo.string = string;
  returninfo.fxoffset = vfxoffset;
  return returninfo;
}

function waittill_return(confirmstring, ent) {
  if(confirmstring != "death") {
    self endon(#"death");
  }

  ent endon(#"die");
  self waittill(confirmstring, vfxoffset, weapon, location, angle);
  ent notify(#"returned", vfxoffset, weapon, location, angle, confirmstring);
}