/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\deployablebox.gsc
****************************************************/

#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\gameobjects;
#using scripts\mp\hostmigration;
#using scripts\mp\movers;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\shellshock;
#using scripts\mp\utility\dialog;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;

#namespace deployablebox;

function init() {
  if(!isDefined(level.boxsettings)) {
    level.boxsettings = [];
  }
}

function begindeployableviamarker(streakinfo, lifeid, boxtype, projectileentity, weaponname, damagefuncoverride, deathfuncoverride, var_8313fa50c6c6aa8b) {
  thread cleanupdeployablemarkerondisconnect(projectileentity);
  thread watchdeployablemarkerplacement(streakinfo, boxtype, lifeid, projectileentity, weaponname, damagefuncoverride, deathfuncoverride, var_8313fa50c6c6aa8b);
  return true;
}

function watchdeployablemarkerplacement(streakinfo, boxtype, lifeid, marker, weaponname, damagefunc, deathfunc, timeoutfunc) {
  self endon(#"spawned_player");
  self endon(#"disconnect");

  if(!isDefined(marker)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(weaponname)) {
    assertmsg("<dev string:x93>");
    return;
  }

  if(!player::isreallyalive(self)) {
    marker delete();
  }

  marker makecollidewithitemclip(1);
  self notify(#"hash_fbf4ed024e2e446d");
  marker.owner = self;
  marker.weaponname = weaponname;
  self.marker = marker;

  if(isgrenadedeployable(boxtype)) {
    self thread[[level.boxsettings[boxtype].grenadeusefunc]](marker);
    return;
  }

  marker playsoundtoplayer(level.boxsettings[boxtype].deployedsfx, self);
  marker thread markeractivate(streakinfo, lifeid, boxtype, &box_setactive, damagefunc, deathfunc, timeoutfunc);
}

function cleanupdeployablemarkerondisconnect(marker) {
  marker endon(#"death");
  marker endon(#"late_missile_stuck");
  marker thread script::notifyafterframeend("missile_stuck", "late_missile_stuck");
  self waittill(#"disconnect");
  marker delete();
}

function override_box_moving_platform_death(data) {
  self.isdestroyed = 1;
  self notify(#"death");
}

function markeractivate(streakinfo, lifeid, boxtype, usedcallback, damagecallback, deathcallback, timeoutcallback) {
  self notify(#"markeractivate");
  self endon(#"markeractivate");
  self waittill(#"missile_stuck");
  owner = self.owner;
  position = self.origin;

  if(!isDefined(owner)) {
    return;
  }

  box = createboxforplayer(boxtype, position, owner);
  data = spawnStruct();
  data.linkparent = self getlinkedparent();

  if(isDefined(data.linkparent) && isDefined(data.linkparent.model) && data.linkparent.model != "") {
    box.origin = data.linkparent.origin;
    grandparent = data.linkparent getlinkedparent();

    if(isDefined(grandparent)) {
      data.linkparent = grandparent;
    } else {
      data.linkparent = undefined;
    }
  }

  data.deathoverridecallback = &override_box_moving_platform_death;
  box thread movers::handle_moving_platforms(data);
  box.moving_platform = data.linkparent;
  box setotherent(owner);
  waitframe();
  box thread[[usedcallback]](damagecallback, deathcallback, timeoutcallback);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
  self delete();

  if(isDefined(box) && box entity::touchingbadtrigger()) {
    self.isdestroyed = 1;
    box notify(#"death");
  }
}

function deployableexclusion(parentmodel) {
  if(parentmodel == "mp_satcom") {
    return true;
  } else if(issubstr(parentmodel, "paris_catacombs_iron")) {
    return true;
  } else if(issubstr(parentmodel, "mp_warhawk_iron_gate")) {
    return true;
  }

  return false;
}

function createboxforplayer(boxtype, position, owner) {
  assert(isDefined(owner), "<dev string:xff>");
  var_c4f5dd9e93589565 = level.boxsettings[boxtype];
  box = spawn("script_model", position - (0, 0, 1));
  box setModel(var_c4f5dd9e93589565.modelbase);
  box.health = 999999;
  box.maxhealth = var_c4f5dd9e93589565.maxhealth;
  box.angles = owner.angles;
  box.boxtype = boxtype;
  box.owner = owner;
  box.team = owner.team;
  box.id = var_c4f5dd9e93589565.id;

  if(isDefined(var_c4f5dd9e93589565.dpadname)) {
    box.dpadname = var_c4f5dd9e93589565.dpadname;
  }

  if(isDefined(var_c4f5dd9e93589565.maxuses)) {
    box.usesremaining = var_c4f5dd9e93589565.maxuses;
  }

  box box_setinactive();
  box thread box_handleownerdisconnect();
  box addboxtolevelarray();
  return box;
}

function box_setactive(damagecallback, deathcallback, timeoutcallback) {
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];
  self.inuse = 0;
  curobjid = objidpoolmanager::requestobjectiveid(1);

  if(curobjid == -1) {
    return;
  }

  objidpoolmanager::objective_add_objective(curobjid, "invisible", (0, 0, 0));

  if(!isDefined(self getlinkedparent())) {
    objidpoolmanager::update_objective_position(curobjid, self.origin);
  } else {
    objidpoolmanager::update_objective_onentity(curobjid, self);
  }

  objidpoolmanager::update_objective_state(curobjid, "active");
  objidpoolmanager::update_objective_icon(curobjid, var_c4f5dd9e93589565.shadername);
  objidpoolmanager::update_objective_setbackground(curobjid, 1);
  self.objidfriendly = curobjid;

  if(level.teambased) {
    if(curobjid != -1) {
      objidpoolmanager::objective_teammask_single(curobjid, self.team);
    }

    box_seticon(self.team, var_c4f5dd9e93589565.streakname, var_c4f5dd9e93589565.headiconoffset);

    foreach(player in level.players) {
      if(self.team != player.team) {
        continue;
      }

      if(isDefined(var_c4f5dd9e93589565.canusecallback) && !player[[var_c4f5dd9e93589565.canusecallback]](self)) {
        if(isDefined(self.boxiconid)) {
          entityheadicons::setheadicon_removeclientfrommask(self.boxiconid, player);
        }
      }
    }
  } else {
    if(curobjid != -1) {
      objidpoolmanager::objective_playermask_single(curobjid, self.owner);
    }

    if(!isDefined(var_c4f5dd9e93589565.canusecallback) || self.owner[[var_c4f5dd9e93589565.canusecallback]](self)) {
      box_seticon(self.owner, var_c4f5dd9e93589565.streakname, var_c4f5dd9e93589565.headiconoffset);
    }
  }

  self makeusable();
  self setCursorHint("HINT_NOICON");
  self setHintString(var_c4f5dd9e93589565.hintstring);
  self setusehideprogressbar(1);
  self.isusable = 1;
  self setCanDamage(1);

  if(isDefined(damagecallback)) {
    self thread[[damagecallback]]();
  } else {
    thread box_handledamage();
  }

  if(isDefined(deathcallback)) {
    self thread[[deathcallback]]();
  } else {
    thread box_handledeath();
  }

  if(isDefined(timeoutcallback)) {
    self thread[[timeoutcallback]]();
  } else {
    thread box_timeout();
  }

  sentientpoolmanager::registersentient("Tactical_Ground", self.owner);

  if(isDefined(self.owner)) {
    self.owner notify(#"new_deployable_box", self);
  }

  if(level.teambased) {
    foreach(player in level.participants) {
      if(var_c4f5dd9e93589565.isteamless) {
        _box_setactivehelper(player, 1, var_c4f5dd9e93589565.canusecallback);
      } else {
        _box_setactivehelper(player, self.team == player.team, var_c4f5dd9e93589565.canusecallback);
      }

      if(!isai(player)) {
        thread box_playerjoinedteam(player);
      }
    }
  } else {
    foreach(player in level.participants) {
      _box_setactivehelper(player, self.owner == player, var_c4f5dd9e93589565.canusecallback);
    }
  }

  thread box_playerconnected();
  thread box_agentconnected();

  if(isDefined(var_c4f5dd9e93589565.ondeploycallback)) {
    self[[var_c4f5dd9e93589565.ondeploycallback]](var_c4f5dd9e93589565);
  }
}

function _box_setactivehelper(player, bactivate, canusefunc) {
  if(bactivate) {
    if(!isDefined(canusefunc) || player[[canusefunc]](self)) {
      box_enableplayeruse(player);
    } else {
      box_disableplayeruse(player);
      thread doubledip(player);
    }

    thread boxthink(player);
    return;
  }

  box_disableplayeruse(player);
}

function box_playerconnected() {
  self endon(#"death");

  while(true) {
    level waittill(#"connected", player);
    childthread box_waittill_player_spawn_and_add_box(player);
  }
}

function box_agentconnected() {
  self endon(#"death");

  while(true) {
    level waittill(#"hash_9d131336aa866afd", agent);
    box_addboxforplayer(agent);
  }
}

function box_waittill_player_spawn_and_add_box(player) {
  player waittill(#"spawned_player");

  if(level.teambased) {
    box_addboxforplayer(player);
    thread box_playerjoinedteam(player);
  }
}

function box_playerjoinedteam(player) {
  self endon(#"death");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"joined_team");

    if(level.teambased) {
      box_addboxforplayer(player);
    }
  }
}

function box_addboxforplayer(player) {
  if(self.team == player.team || level.boxsettings[self.boxtype].isteamless) {
    box_enableplayeruse(player);
    thread boxthink(player);
    return;
  }

  box_disableplayeruse(player);

  if(isDefined(self.boxiconid)) {
    entityheadicons::setheadicon_removeclientfrommask(self.boxiconid, player);
  }
}

function box_seticon(player, streakname, voffset) {
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];
  headicon = killstreak::getkillstreakoverheadicon(streakname);

  if(isDefined(var_c4f5dd9e93589565.headicon)) {
    headicon = var_c4f5dd9e93589565.headicon;
  }

  if(!game_utility::function_d3f8957534dc62af()) {
    self.boxiconid = entityheadicons::setheadicon_singleimage(player, headicon, voffset, 1);
  }
}

function box_enableplayeruse(player) {
  if(isPlayer(player)) {
    self enableplayeruse(player);
  }

  self.disabled_use_for[player getentitynumber()] = 0;
}

function box_disableplayeruse(player) {
  if(isPlayer(player)) {
    self disableplayeruse(player);
  }

  self.disabled_use_for[player getentitynumber()] = 1;
}

function box_setinactive() {
  self makeunusable();
  self.isusable = 0;

  if(isDefined(self.objidfriendly)) {
    objidpoolmanager::returnobjectiveid(self.objidfriendly);
  }
}

function box_handledamage() {
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];
  damage::monitordamage(var_c4f5dd9e93589565.maxhealth, var_c4f5dd9e93589565.damagefeedback, &box_handledeathdamage, &box_modifydamage, 1);
}

function box_modifydamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];

  if(var_c4f5dd9e93589565.allowmeleedamage) {
    modifieddamage = utility::handlemeleedamage(objweapon, type, modifieddamage);
  }

  modifieddamage = damage::handlemissiledamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handlegrenadedamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage, attacker);
  return modifieddamage;
}

function box_handledeathdamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  self.destroyedbydamage = 1;
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];
  notifyattacker = damage::onkillstreakkilled("deployable_ammo", attacker, objweapon, type, damage, var_c4f5dd9e93589565.scorepopup, var_c4f5dd9e93589565.vodestroyed);
}

function box_handledeath() {
  self waittill(#"death");

  if(!isDefined(self)) {
    return;
  }

  box_setinactive();
  removeboxfromlevelarray();
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];

  if(!self.destroyedbydamage) {
    playFX(var_c4f5dd9e93589565.deathvfx, self.origin);
    self playSound("mp_killstreak_disappear");
  } else {
    damagespawnpos = self.origin + (0, 0, var_c4f5dd9e93589565.headiconoffset);

    if(isDefined(var_c4f5dd9e93589565.deathdamagemax)) {
      owner = undefined;

      if(isDefined(self.owner)) {
        owner = self.owner;
      }

      if(isDefined(var_c4f5dd9e93589565.explodevfx)) {
        playFX(var_c4f5dd9e93589565.explodevfx, self.origin);
        self playSound("c4_expl_trans");
      }

      radiusdamage(damagespawnpos, var_c4f5dd9e93589565.deathdamageradius, var_c4f5dd9e93589565.deathdamagemax, var_c4f5dd9e93589565.deathdamagemin, owner, "MOD_EXPLOSIVE", "support_box_mp");
      thread shellshock::grenade_earthquakeatposition(self.origin, 1);
    }
  }

  self notify(#"deleting");
  self delete();
}

function box_handleownerdisconnect() {
  self endon(#"death");
  level endon(#"game_ended");
  self notify(#"box_handleowner");
  self endon(#"box_handleowner");
  childthread box_watchownerstatus("disconnect");
  childthread box_watchownerstatus("joined_team");
  childthread box_watchownerstatus("joined_spectators");
}

function box_watchownerstatus(notifymsg) {
  self.owner waittill(notifymsg);
  self.isdestroyed = 1;
  self notify(#"death");
}

function boxthink(player) {
  self endon(#"death");
  thread boxcapturethink(player);

  if(!isDefined(player.boxes)) {
    player.boxes = [];
  }

  player.boxes[player.boxes.size] = self;
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];

  for(;;) {
    self waittill(#"captured", capturer);

    if(capturer == player) {
      player playlocalsound(var_c4f5dd9e93589565.onusesfx);

      if(isDefined(var_c4f5dd9e93589565.onusecallback)) {
        player[[var_c4f5dd9e93589565.onusecallback]](self);
      }

      if(isDefined(self.owner) && player != self.owner && !player_utility::playersareenemies(self.owner, player)) {
        self.owner thread points::doscoreevent(#"support", undefined, var_c4f5dd9e93589565.usexp);
      }

      if(isDefined(self.usesremaining)) {
        self.usesremaining--;

        if(self.usesremaining == 0) {
          box_leave();
          break;
        }
      }

      if(var_c4f5dd9e93589565.canuseotherboxes) {
        foreach(box in level.deployable_box[var_c4f5dd9e93589565.streakname]) {
          box box_disableplayeruse(player);

          if(isDefined(box.boxiconid)) {
            entityheadicons::setheadicon_removeclientfrommask(box.boxiconid, player);
          }

          box thread doubledip(player);
        }

        continue;
      }

      if(var_c4f5dd9e93589565.canreusebox) {
        continue;
      }

      if(isDefined(self.boxiconid)) {
        entityheadicons::setheadicon_removeclientfrommask(self.boxiconid, player);
      }

      box_disableplayeruse(player);
      thread doubledip(player);
    }
  }
}

function doubledip(player) {
  self endon(#"death");
  player endon(#"disconnect");
  player waittill(#"death");

  if(level.teambased) {
    if(self.team == player.team) {
      if(isDefined(self.boxiconid)) {
        entityheadicons::setheadicon_addclienttomask(self.boxiconid, player);
      }

      box_enableplayeruse(player);
    }

    return;
  }

  if(self.owner == player) {
    if(isDefined(self.boxiconid)) {
      entityheadicons::setheadicon_addclienttomask(self.boxiconid, player);
    }

    box_enableplayeruse(player);
  }
}

function boxcapturethink(player) {
  level endon(#"game_ended");

  while(isDefined(self)) {
    self waittill(#"trigger", triggerer);

    if(level.boxsettings[self.boxtype].nousekillstreak && weapon::iskillstreakweapon(player getcurrentweapon())) {
      continue;
    }

    if(triggerer == player && useholdthink(player, level.boxsettings[self.boxtype].usetime)) {
      self notify(#"captured", player);
    }
  }
}

function isfriendlytobox(box) {
  return level.teambased && self.team == box.team;
}

function box_timeout() {
  self endon(#"death");
  level endon(#"game_ended");
  var_c4f5dd9e93589565 = level.boxsettings[self.boxtype];
  lifespan = var_c4f5dd9e93589565.lifespan;
  hostmigration::waitlongdurationwithhostmigrationpause(lifespan);

  if(isDefined(var_c4f5dd9e93589565.vogone)) {
    self.owner thread dialog::leaderdialogonplayer(var_c4f5dd9e93589565.vogone);
  }

  box_leave();
}

function box_leave() {
  waitframe();
  self.isdestroyed = 1;
  self notify(#"death");
}

function deleteonownerdeath(owner) {
  wait 0.25;
  self linkTo(owner, "tag_origin", (0, 0, 0), (0, 0, 0));
  owner waittill(#"death");
  box_leave();
}

function box_modelteamupdater(var_5d9289b5976f67df) {
  self endon(#"death");
  self hide();

  foreach(player in level.players) {
    if(player.team == var_5d9289b5976f67df) {
      self showtoplayer(player);
    }
  }

  for(;;) {
    level waittill(#"joined_team");
    self hide();

    foreach(player in level.players) {
      if(player.team == var_5d9289b5976f67df) {
        self showtoplayer(player);
      }
    }
  }
}

function useholdthink(player, usetime) {
  movers::script_mover_link_to_use_object(player);
  player val::set("useHold", "weapon", 0);
  player.boxparams = spawnStruct();
  player.boxparams.curprogress = 0;
  player.boxparams.inuse = 1;
  player.boxparams.userate = 0;
  player.boxparams.id = self.id;

  if(isDefined(usetime)) {
    player.boxparams.usetime = usetime;
  } else {
    player.boxparams.usetime = 3000;
  }

  result = useholdthinkloop(player);
  assert(isDefined(result));

  if(isalive(player)) {
    player val::reset_all("useHold");
    movers::script_mover_unlink_from_use_object(player);
  }

  if(!isDefined(self)) {
    return 0;
  }

  player.boxparams.inuse = 0;
  player.boxparams.curprogress = 0;
  return result;
}

function useholdthinkloop(player) {
  config = player.boxparams;

  while(player isplayerusingbox(config)) {
    if(!player movers::script_mover_use_can_link(self)) {
      player gameobjects::updateuiprogress(config, 0);
      return 0;
    }

    config.curprogress += level.frameduration * config.userate;

    if(isDefined(player.objectivescaler)) {
      config.userate = 1 * player.objectivescaler;
    } else {
      config.userate = 1;
    }

    player gameobjects::updateuiprogress(config, 1);

    if(config.curprogress >= config.usetime) {
      player gameobjects::updateuiprogress(config, 0);
      return player::isreallyalive(player);
    }

    waitframe();
  }

  player gameobjects::updateuiprogress(config, 0);
  return 0;
}

function addboxtolevelarray() {
  level.deployable_box[self.boxtype][self getentitynumber()] = self;
}

function removeboxfromlevelarray() {
  level.deployable_box[self.boxtype][self getentitynumber()] = undefined;
}

function isplayerusingbox(box) {
  return !level.gameended && isDefined(box) && player::isreallyalive(self) && self useButtonPressed() && !self isonladder() && !self meleeButtonPressed() && box.curprogress < box.usetime && !self.teleporting;
}

function isgrenadedeployable(boxtype) {
  isgrenade = 0;
  isgrenade = 0;
  return isgrenade;
}