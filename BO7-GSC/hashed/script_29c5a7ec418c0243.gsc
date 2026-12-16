/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29c5a7ec418c0243.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\flags;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\perks\perkfunctions;
#using scripts\mp\utility\player;

#namespace specialty_markequipment;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_markequipment", &setmarkequipment, &unsetmarkequipment, []);
  }
}

function private setmarkequipment() {
  self.var_1d222e257350015f = self.var_9842326056fd7207.var_1d222e257350015f ?? 999;
  self.var_5e4f335fd40f2b70 = self.var_9842326056fd7207.var_5e4f335fd40f2b70 ?? 8 ?? getdvarint(@ "perk_mark_equipment_duration");
  self.var_e68f7662e5a0af98 = self.var_9842326056fd7207.var_e68f7662e5a0af98 ?? 1000000;
  self.var_f3f1714fd025b4f3 = self.var_9842326056fd7207.var_f3f1714fd025b4f3 ?? getdvarint(@ "perk_see_equipment_distance") ?? 1000;
  self.var_aca00f135984de59 = self.var_9842326056fd7207.var_aca00f135984de59 ?? getdvarint(@ "perk_see_killstreak_distance") ?? 5000;
  self.var_879cb83edc05207d = self.var_9842326056fd7207.var_879cb83edc05207d ?? getdvarint(@ "perk_see_air_killstreak_distance") ?? 5000;
  self.var_e142a70849450b9f = self.var_9842326056fd7207.var_e142a70849450b9f ?? "iw8_mp_perk_tactical_recon_marked";

  if(!level.teambased) {
    return;
  }

  self enabletargetmarks();
  thread markequipment_monitorlook();
}

function private unsetmarkequipment() {
  if(!level.teambased) {
    return;
  }

  if(isDefined(self.markequipmentstate)) {
    foreach(ent in self.markequipmentstate.markedents) {
      if(isDefined(ent)) {
        unmarkent(ent);
      }
    }
  }

  self.markequipmentstate = undefined;
  self disabletargetmarks();
  self notify(#"mark_equip_ended");
}

function markequipment_monitorlook() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mark_equip_ended");
  flags::gameflagwait("prematch_done");

  if(!isDefined(self.markequipmentstate)) {
    self.markequipmentstate = spawnStruct();
    self.markequipmentstate.markingtime = 0;
    self.markequipmentstate.markingent = undefined;
    self.markequipmentstate.markedents = [];
    self.markequipmentstate.markedentindex = 0;
    self.markequipmentstate.pastmarkedents = [];
    self.markequipmentstate.pastmarkedentindex = 0;
  }

  while(true) {
    self waittill(#"marks_target_changed", ent);
    startmarking = isDefined(ent) && !isDefined(self.markequipmentstate.markingent);
    self.markequipmentstate.markingent = ent;
    self.markequipmentstate.markingtime = 0;

    if(startmarking) {
      thread markequipment_updatestate();
    }
  }
}

function markequipment_updatestate() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mark_equip_ended");
  lasttime = gettime();
  maxdist = 0;

  if(self entityhasmark(#"air_killstreak", self.markequipmentstate.markingent)) {
    maxdist = getdvarint(@ "perk_see_air_killstreak_distance");
  } else if(self entityhasmark(#"killstreak", self.markequipmentstate.markingent)) {
    maxdist = self.var_aca00f135984de59;
  } else if(self entityhasmark(#"equipment", self.markequipmentstate.markingent)) {
    maxdist = self.var_f3f1714fd025b4f3;
  } else {
    assert(0, "<dev string:x24>");
  }

  maxdistsqrd = maxdist * maxdist;

  while(isDefined(self.markequipmentstate.markingent) && !self.ishacking) {
    if(self entitymarkfilteredin(self.markequipmentstate.markingent)) {
      break;
    }

    if(self.vehicle == self.markequipmentstate.markingent) {
      break;
    }

    if(vehicle_occupancy::function_3080323254ba6900(self) && !self isinvehicleleanout()) {
      break;
    }

    if(distancesquared(self.origin, self.markequipmentstate.markingent.origin) > maxdistsqrd) {
      break;
    }

    currenttime = gettime();
    deltatime = currenttime - lasttime;
    self.markequipmentstate.markingtime += deltatime;

    if(!arraycontains(self.markequipmentstate.markedents, self.markequipmentstate.markingent)) {
      if(player::isplayerads()) {
        markindex = self.markequipmentstate.markedentindex;
        ent = self.markequipmentstate.markedents[markindex];

        if(isDefined(ent)) {
          ent filterinplayermarks(undefined);
          perkfunctions::outlinehelper_updateentityoutline(ent);
        }

        if(level.teambased) {
          self.markequipmentstate.markingent filterinplayermarks(self.team);
        } else {
          self.markequipmentstate.markingent filterinplayermarks(self);
        }

        perkfunctions::outlinehelper_updateentityoutline(self.markequipmentstate.markingent);
        self playlocalsound(self.var_e142a70849450b9f);

        if(level.teambased && vehicle_compass::instance_is_registered(self.markequipmentstate.markingent)) {
          self.markequipmentstate.markingent.teammarkedfor = self.team;
          players = [];

          if(utility::issharedfuncdefined(#"game", #"getteamdata")) {
            players = [[utility::getsharedfunc(#"game", #"getteamdata")]](self.markequipmentstate.markingent.teammarkedfor, "players");
          } else {
            assert("<dev string:x80>");
          }

          vehicle_compass::function_f43158fa5698deb9(self.markequipmentstate.markingent, players);
        }

        self.markequipmentstate.markedents[markindex] = self.markequipmentstate.markingent;
        self.markequipmentstate.markedentindex = (markindex + 1) % self.var_1d222e257350015f;

        if(!arraycontains(self.markequipmentstate.pastmarkedents, self.markequipmentstate.markingent)) {
          killstreaks::givescoreformarktarget(1);
          self.markequipmentstate.pastmarkedents[self.markequipmentstate.pastmarkedentindex] = self.markequipmentstate.markingent;
          self.markequipmentstate.pastmarkedentindex++;
        } else {
          killstreaks::givescoreformarktarget(0);
        }

        thread unmarkafterduration(self.markequipmentstate.markingent);
        break;
      }
    }

    lasttime = currenttime;
    waitframe();
  }

  if(!self.ishacking) {
    self setclientomnvar("ui_securing", 0);
    self setclientomnvar("ui_securing_progress", 0);
  }

  self.markequipmentstate.markingent = undefined;
  self.markequipmentstate.markingtime = 0;
}

function unmarkafterduration(markedent) {
  level endon(#"game_ended");
  self endon(#"mark_equip_ended");
  self endon("unmarkEnt_" + self getentitynumber());
  markedent endon(#"death");
  timeoutduration = self.var_5e4f335fd40f2b70;
  utility::waittill_any_timeout_no_endon_death(timeoutduration, "disconnect");
  unmarkent(markedent);
}

function unmarkent(markedent) {
  markedent filterinplayermarks(undefined);

  if(isDefined(markedent.teammarkedfor)) {
    if(level.teambased && vehicle_compass::instance_is_registered(markedent)) {
      if(utility::issharedfuncdefined(#"game", #"getteamdata")) {
        players = [[utility::getsharedfunc(#"game", #"getteamdata")]](markedent.teammarkedfor, "players");
      } else {
        assertmsg("<dev string:x80>");
      }

      vehicle_compass::function_f43158fa5698deb9(markedent, players);
    }

    markedent.teammarkedfor = undefined;
  }

  if(isDefined(self)) {
    self.markequipmentstate.markedents = arrayremove(self.markequipmentstate.markedents, markedent);
    markedent notify("unmarkEnt_" + self getentitynumber());
  }
}