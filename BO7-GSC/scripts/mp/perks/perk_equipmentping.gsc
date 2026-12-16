/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\perks\perk_equipmentping.gsc
***************************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace perk_equipmentping;

function init() {
  level._effect["perk_equipmentping"] = loadfxasset("vfx_core_equip_snap_gren_pulse");
}

function runequipmentping(ignore, lastpingtime, useoutline) {
  if(!level.equipmentpingactive) {
    return;
  }

  self endon(#"death");
  self.owner endon(#"disconnect");
  owner = self.owner;

  if(!isDefined(lastpingtime)) {
    lastpingtime = 0;
  }

  self.equipping_lastpingtime = lastpingtime;

  if(isDefined(owner.perks["specialty_equipment_ping"])) {
    while(true) {
      shouldping = 0;

      if(gettime() >= self.equipping_lastpingtime + 3000) {
        pingplayers = utility::playersincylinder(self.origin, 300);

        foreach(player in pingplayers) {
          if(!player::isreallyalive(player)) {
            continue;
          }

          if(!owner player_utility::isenemy(player)) {
            continue;
          }

          if(isDefined(player.perks["specialty_covert_ops"])) {
            continue;
          }

          if(isDefined(player.outlined)) {
            continue;
          }

          contentignore = arraycombine(level.players, [self]);

          if(isDefined(ignore)) {
            contentignore[contentignore.size] = ignore;
          }

          originoffset = self.origin + anglestoup(self.angles) * 10;

          if(trace::ray_trace_passed(originoffset, player gettagorigin("j_head"), contentignore)) {
            if(!isDefined(player.perks["specialty_gpsjammer"])) {
              owner thread markasrelaysource(player);
            }

            shouldping = 1;
          }
        }

        if(shouldping) {
          if(!self.eyespyalerted) {
            self.eyespyalerted = 1;
          }

          if(useoutline) {
            playsoundatpos(self.origin, "iw9_snapshot_expl");
            markents = [self, player];
            playFX(level._effect["perk_equipmentping"], self.origin);
            thread outline::function_67e3226e79560595(markents, self.owner, self.owner, 1, "ddos_target_non_player", "perk_superior");
          } else {
            triggerportableradarping(self.origin, owner, 400, 800);
          }

          wait 3;
        }
      }

      waitframe();
    }
  }
}

function markdangerzoneonminimap(target, equipment) {
  target endon(#"death_or_disconnect");

  if(!isDefined(target) || !player::isreallyalive(target)) {
    return;
  }

  thread markasrelaysource(target);
  objid = objidpoolmanager::requestobjectiveid(10);

  if(objid == -1) {
    return;
  }

  objidpoolmanager::objective_add_objective(objid, "active", equipment.origin, "cb_compassping_eqp_ping", "icon_large");
  objidpoolmanager::objective_playermask_single(objid, self);
  target thread watchfordeath(objid);
  wait 3;
  objidpoolmanager::returnobjectiveid(objid);
}

function watchfordeath(objid) {
  self waittill(#"death_or_disconnect");
  objidpoolmanager::returnobjectiveid(objid);
}

function markasrelaysource(otherplayer) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  idx = otherplayer getentitynumber();

  if(!isDefined(self.relaysource)) {
    self.relaysource = [];
  } else if(isDefined(self.relaysource[idx])) {
    self notify(#"hash_dc1a915074276564");
    self endon(#"hash_dc1a915074276564");
  }

  self.relaysource[idx] = 1;
  otherplayer utility::waittill_any_timeout(10, "death_or_disconnect");
  self.relaysource[idx] = 0;
}