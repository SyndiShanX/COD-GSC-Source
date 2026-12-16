/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_respawn.gsc
**************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace br_respawn;

function init() {
  setdvarifuninitialized(@ "scr_br_respawn", 0);
  level.br_respawn_enabled = getdvarint(@ "scr_br_respawn", 0) != 0;

  if(!level.br_respawn_enabled) {
    removeambulances();
    return;
  }

  level._effect["ambulance_light"] = loadfxasset("vfx_iw8_level_stpetersburg_stpburg_police_lights");
  level.br_respawnambulances = [];
  br_circle::registercirclecallbacks(6, &dangercircletick);
  thread setuphud();

  thread debugrespawn();
}

function removeambulances() {
  var_6307029e247af592 = utility::getStructArray("br_respawn_station", "targetname");

  for(i = 0; i < var_6307029e247af592.size; i++) {
    collision = getEnt(var_6307029e247af592[i].target, #targetname);

    if(isDefined(collision)) {
      collision delete();
    }
  }
}

function spawnambulance(struct) {
  if(!level.br_respawn_enabled) {
    return;
  }

  ambulance = spawn("script_model", struct.origin);

  if(isDefined(struct.angles)) {
    ambulance.angles = struct.angles;
  } else {
    ambulance.angles = (0, 0, 0);
  }

  ambulance setModel("veh8_civ_lnd_palfa_ambulance_ukraine");
  ambulance.struct = struct;
  ambulance ambulancesetup(struct);
  ambulance thread ambulancethink();
  level.br_respawnambulances[level.br_respawnambulances.size] = ambulance;
  return ambulance;
}

function ambulancesetup(struct) {
  thread ambulancelights();
  def_struct = utility::getStruct(struct.target, "targetname");

  if(!isDefined(self.defibrillator)) {
    defibrillator = spawn("script_model", def_struct.origin);

    if(isDefined(def_struct.angles)) {
      defibrillator.angles = def_struct.angles;
    }

    defibrillator setModel("medical_defibrillator_wall_01");
    defibrillator makeusable();
    defibrillator setCursorHint("HINT_NOICON");
    defibrillator setuseholdduration("duration_medium");
    defibrillator sethintdisplayfov(120);
    defibrillator setusefov(120);
    defibrillator setuserange(80);
    defibrillator setHintString(&"mp/br_respawn_take");
    defibrillator hudoutlineenable("outline_depth_red");
    defibrillator setusepriority(-1);
    defibrillator setasgametypeobjective();
    self.defibrillator = defibrillator;
  }

  objectiveiconid = objidpoolmanager::requestobjectiveid(1);
  self.objectiveiconid = objectiveiconid;

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "invisible", (0, 0, 0));
    objidpoolmanager::update_objective_onentity(objectiveiconid, self);
    objidpoolmanager::update_objective_state(objectiveiconid, "active");
    objidpoolmanager::update_objective_icon(objectiveiconid, "hud_icon_respawn");
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 1);
  }
}

function ambulancelights() {
  wait 1;
  dir = anglesToForward(self.angles);
  self.fx = spawnfx(utility::getfx("ambulance_light"), self.origin + (0, 0, 75), dir, (0, 0, 1));
  triggerfx(self.fx);
}

function ambulancethink() {
  self endon(#"death");

  while(true) {
    self.defibrillator waittill(#"trigger", player);
    ambulancedefibrillator(player);
  }
}

function setuphud() {
  level.br_deadcountdownhud = [];
}

function initplayer() {
  if(!level.br_respawn_enabled) {
    return;
  }

  hideallambulancesforplayer(self);
  disableallambulancesforplayer(self);
}

function hideallambulancesforteam(team, var_4ff48faaaeb3d3b0) {
  if(var_4ff48faaaeb3d3b0) {
    respawnableplayers = getrespawnableplayers(team);

    if(respawnableplayers.size > 0) {
      return;
    }
  }

  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player)) {
      hideallambulancesforplayer(player);
    }
  }
}

function hideallambulancesforplayer(player) {
  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(isDefined(ambulance) && !ambulance.disabled) {
      ambulance ambulancehidefromplayer(player);
    }
  }
}

function ambulancehidefromplayer(player) {
  if(isDefined(self.defibrillator)) {
    self.defibrillator hudoutlinedisableforclient(player);
  }

  objidpoolmanager::objective_playermask_hidefrom(self.objectiveiconid, player);
}

function disableallambulancesforplayer(player) {
  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(isDefined(ambulance) && !ambulance.disabled) {
      ambulance ambulancemakeunusabletoplayer(player);
    }
  }
}

function ambulancemakeunusabletoplayer(player) {
  if(isDefined(self.defibrillator)) {
    self.defibrillator disableplayeruse(player);
  }
}

function showallambulancesforteam(team) {
  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player)) {
      showallambulancesforplayer(player);
    }
  }
}

function showallambulancesforplayer(player) {
  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(isDefined(ambulance) && !ambulance.disabled) {
      ambulance ambulanceshowtoplayer(player);
    }
  }
}

function ambulanceshowtoplayer(player) {
  self.defibrillator hudoutlineenableforclient(player, "outline_depth_red");
  objidpoolmanager::objective_playermask_addshowplayer(self.objectiveiconid, player);
}

function ambulanceenabletoteam(team) {
  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player)) {
      ambulancemakeusabletoplayer(player);
    }
  }
}

function ambulancedisabletoteam(team) {
  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player)) {
      ambulancemakeunusabletoplayer(player);
    }
  }
}

function ambulancemakeusabletoplayer(player) {
  self.defibrillator enableplayeruse(player);
}

function ambulancedisable() {
  self notify(#"disabled");
  self.disabled = 1;
  self.defibrillator makeunusable();
  self.defibrillator hudoutlinedisable();
  objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
  objidpoolmanager::returnobjectiveid(self.objectiveiconid);

  if(isDefined(self.fx)) {
    self.fx delete();
  }
}

function ambulancemakeunsabletoall() {
  self.defibrillator setHintString(&"mp/br_respawn_charging");
  self.defibrillator setuseholdduration("duration_none");
}

function ambulancemakeusable() {
  self.defibrillator setHintString(&"mp/br_respawn_take");
  self.defibrillator setuseholdduration("duration_medium");
  players = getallrespawnableplayers();

  foreach(player in players) {
    player.respawnent useentsetupcloseambulance(player.team);
  }
}

function anyambulancesavailable() {
  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(isDefined(ambulance) && !ambulance.disabled) {
      return true;
    }
  }

  return false;
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  var_1bdc861911b3625e = dangercircleradius + thresholdradius;

  if(!level.br_respawn_enabled) {
    return;
  }

  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(isDefined(ambulance) && !ambulance.disabled && distance2dsquared(dangercircleorigin, ambulance.origin) > var_1bdc861911b3625e * var_1bdc861911b3625e) {
      ambulance ambulancedisable();
      disablerespawnscenarios(ambulance);
    }
  }
}

function disablerespawnscenarios(ambulance) {
  disableall = !anyambulancesavailable();

  if(!disableall && !isDefined(ambulance)) {
    return;
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.respawnent) && disableall) {
      player.respawnent notify(#"respawnComplete", 0);
      continue;
    }

    if(player.usedambulance == ambulance) {
      player notify(#"defibrillator_done");
      player notify(#"portable_defibrillator_done");
    }
  }
}

function playershoulddofauxdeath() {
  return level.br_respawn_enabled && anyambulancesavailable() && (self.brwasinlaststand || isDefined(self.respawnent));
}

function playersetinlaststand() {
  self.brwasinlaststand = 1;
  br_public::setplayerdownedextrainfo(1);
}

function playerdied(attacker, objweapon) {
  if(!level.br_respawn_enabled) {
    return;
  }

  if(!anyambulancesavailable()) {
    if(self.fauxdead) {
      thread playerlogic::spawnspectator(self.origin, self.angles);
    }

    return;
  }

  self.brwasinlaststand = undefined;
  team = self.team;

  if(getdvarint(@ "hash_f315dc496ea2abba", 0) != 0) {
    host = gamelogic_mp::gethostplayer();
    team = host.team;
  }

  if(level.teamdata[team]["alivePlayers"].size == 0) {
    foreach(player in level.teamdata[team]["players"]) {
      if(!isDefined(player)) {
        continue;
      }

      if(isDefined(player.respawnent)) {
        player.respawnent notify(#"respawnComplete", 0);
      }
    }

    return;
  }

  if(isDefined(self.body)) {
    self.body delete();
  } else {
    self.nocorpse = 1;
  }

  player_utility::function_dbe5a52a6654a982();
  player_utility::function_9d378d725bb4831e("br_respawn::playerDied()");
  self.health = 1;
  thread playerkeeploadingstreamedassets();
  useent = createpickupuseent(self.origin, team);
  useent.timerhud = createplayerdeadcountdownhud(team, 180);
  updatecountdownhudlist(useent.timerhud);
  useent.drophud = createdropplayerhud(team);
  useent thread useentrespawntimeout(180, self, team);
  useent thread useentrespawncomplete(self, team);
  useent thread useentpickupbody(self, team);
  useent useentsetupcloseambulance(team);
  self.respawnent = useent;
  playerfakespectate(1);
}

function updatecountdownhudlist(timerhud) {
  var_8ddb0f187442f5da = -50;
  var_8ddb10187442f80d = -100;
  var_960025d42da40dd1 = -15;

  if(isDefined(timerhud)) {
    level.br_deadcountdownhud[level.br_deadcountdownhud.size] = timerhud;
  }

  for(i = 1; i < level.br_deadcountdownhud.size; i++) {
    huditem = level.br_deadcountdownhud[i];

    for(j = i - 1; j >= 0 && getsoonerhud(huditem, level.br_deadcountdownhud[j]) == huditem; j--) {
      level.br_deadcountdownhud[j + 1] = level.br_deadcountdownhud[j];
    }

    level.br_deadcountdownhud[j + 1] = huditem;
  }

  for(i = 0; i < level.br_deadcountdownhud.size; i++) {
    huditem = level.br_deadcountdownhud[i];

    if(isDefined(huditem)) {
      huditem hud_util::setpoint("BOTTOM RIGHT", "BOTTOM RIGHT", var_8ddb0f187442f5da, var_8ddb10187442f80d + var_960025d42da40dd1 * i);
    }
  }
}

function getsoonerhud(huda, hudb) {
  if(!isDefined(hudb)) {
    return huda;
  }

  if(!isDefined(huda)) {
    return hudb;
  }

  if(huda.starttime <= hudb.starttime) {
    return huda;
  }

  return hudb;
}

function playerfakespectate(enabled) {
  allowactions = !enabled;
  self allowmelee(allowactions);
  self allowads(allowactions);
  self allowfire(allowactions);
  self allowcrouch(allowactions);
  self allowprone(allowactions);
  self allowreload(allowactions);
  self setCanDamage(allowactions);

  if(allowactions) {
    self enableusability();
    self enableoffhandweapons();
    self unlink();
    self setcamerathirdperson(0);
    self notify(#"stopfakespectate");
    self setclientomnvar("ui_show_spectateHud", -1);
    return;
  }

  self disableusability();
  self disableoffhandweapons();
  thread playerfakespectatecontrols();
  self setcamerathirdperson(1);
}

function playerfakespectatecontrols() {
  self endon(#"death_or_disconnect");
  self endon(#"stopfakespectate");
  var_b610d2c9716d3022 = undefined;

  while(true) {
    next = self fragButtonPressed();
    prev = self secondaryoffhandbuttonPressed();

    if(next || prev || !isalive(var_b610d2c9716d3022) || isDefined(var_b610d2c9716d3022.respawnent) || var_b610d2c9716d3022.fauxdead) {
      var_6b2110e6873b34fb = getplayertospectate(self.team, var_b610d2c9716d3022, next || !isDefined(var_b610d2c9716d3022));

      if(var_b610d2c9716d3022 != var_6b2110e6873b34fb) {
        var_b610d2c9716d3022 = var_6b2110e6873b34fb;
        self playerlinktodelta(var_b610d2c9716d3022, "tag_eye");
        self setclientomnvar("ui_show_spectateHud", var_b610d2c9716d3022 getentitynumber());
        player_utility::function_dbe5a52a6654a982();
        player_utility::function_9d378d725bb4831e("br_respawn::playerFakeSpectateControls()");
      }

      if(next) {
        while(self fragButtonPressed()) {
          waitframe();
        }
      } else if(prev) {
        while(self secondaryoffhandbuttonPressed()) {
          waitframe();
        }
      }
    }

    waitframe();
  }
}

function getplayertospectate(team, current, getnext) {
  curindex = 0;

  if(isDefined(current)) {
    for(i = 0; i < level.teamdata[team]["alivePlayers"].size; i++) {
      player = level.teamdata[team]["alivePlayers"][i];

      if(player == current) {
        curindex = i;
        break;
      }
    }
  }

  if(getnext) {
    curindex = (curindex + 1) % level.teamdata[team]["alivePlayers"].size;
  } else {
    curindex--;

    if(curindex < 0) {
      curindex = level.teamdata[team]["alivePlayers"].size - 1;
    }
  }

  return level.teamdata[team]["alivePlayers"][curindex];
}

function playerkeeploadingstreamedassets() {
  self endon(#"disconnect");
  self waittill(#"spawned");
  self endon(#"spawned");

  while(true) {
    loadoutstruct = class::preloadandqueueclass(self.class, 1);
    playerassets = playerlogic::getplayerassets(loadoutstruct);

    while(!playerlogic::allplayershaveassetsloaded(playerassets)) {
      wait 0.1;
    }

    while(playerlogic::allplayershaveassetsloaded(playerassets)) {
      wait 1;
    }
  }
}

function useentrespawntimeout(countdowntime, deadplayer, team) {
  self endon(#"respawnComplete");
  deadplayer utility::waittill_any_timeout_no_endon_death(countdowntime, "disconnect");
  self notify(#"timeout");
  waittillframeend();

  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player) && player.usedambulance == self.ambulance) {
      player notify(#"defibrillator_done");
    }
  }

  if(isDefined(deadplayer)) {
    deadplayer playerfakespectate(0);
    deadplayer thread playerlogic::spawnspectator(deadplayer.respawnent.origin, deadplayer.respawnent.angles);
  }

  cleanupbodydrop(self, team);
}

function useentrespawncomplete(deadplayer, team) {
  self endon(#"timeout");
  deadplayer endon(#"disconnect");
  self waittill(#"respawnComplete", result);

  if(result) {
    if(isDefined(deadplayer.body)) {
      deadplayer.body delete();
    }

    deadplayer playerrespawn(self.origin, self.angles);
  } else if(isDefined(deadplayer)) {
    deadplayer playerfakespectate(0);
    deadplayer thread playerlogic::spawnspectator(deadplayer.respawnent.origin, deadplayer.respawnent.angles);
  }

  waittillframeend();
  cleanupbodydrop(self, team);
}

function playerrespawn(origin, angles) {
  playerfakespectate(0);
  self.forcespawnorigin = origin;
  self.forcespawnangles = angles;
  self.isrespawn = 1;
  self.alreadyaddedtoalivecount = 1;
  playerlogic::spawnplayer(0, 0);
}

function useentpickupbody(deadplayer, team) {
  self endon(#"respawnComplete");
  self endon(#"timeout");
  deadplayer endon(#"disconnect");

  while(true) {
    self waittill(#"trigger", player);

    if(isDefined(deadplayer.body)) {
      deadplayer.body delete();
    }

    if(player.team != team) {
      continue;
    }

    useenthide(team);
    player playerpickupbody(self, team);
    useentshow(team);
  }
}

function useenthide(team) {
  self makeunusable();
  objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
}

function useentshow(team) {
  self makeusable();
  objidpoolmanager::objective_teammask_single(self.objectiveiconid, team);
  objective_setplayintro(self.objectiveiconid, 0);
}

function playerpickupbody(useent, team) {
  self endon(#"hash_ba52b812664b1c35");
  holdingbodyhud = hud_util::createfontstring("default", 1.5);
  holdingbodyhud hud_util::setpoint("CENTER", "CENTER", 0, 120);
  holdingbodyhud.label = &"mp/br_respawn_body";
  self.holdingbodyhud = holdingbodyhud;

  if(isDefined(useent.ambulance)) {
    useent.ambulance ambulancedisabletoteam(team);
    useent.ambulance = undefined;
  }

  useent scriptmodelplayanim("sdr_cp_hostage_walk_hostage");
  useent linkTo(self, "j_clavicle_le", (0, 0, 0), (0, 0, 0));
  useent thread useentdropbodyonplayerdone(self, holdingbodyhud, team);
  useent thread useentdropbodywhencomplete(self, holdingbodyhud, team);
  useent thread useentmonitorambulances(team);
  self allowads(0);
  self allowcrouch(0);
  self allowprone(0);
  self allowjump(0);
  playersetcarryteammates(1);
  showallambulancesforteam(team);

  foreach(player in level.teamdata[team]["players"]) {
    if(isDefined(player)) {
      player notify(#"defibrillator_done");
      player thread hud_message::showsplash("br_respawn_start");
    }
  }

  while(!self stancebuttonPressed() || !self isonground()) {
    waitframe();
  }

  dropbody(useent, self, holdingbodyhud, team);
}

function playersetcarryteammates(carrying) {
  self.carrying = carrying;
  teammates = level.teamdata[self.team]["players"];

  if(getdvarint(@ "hash_f315dc496ea2abba", 0) != 0) {
    teammates = level.players;
  }

  foreach(player in teammates) {
    if(isDefined(player.respawnent)) {
      if(!carrying) {
        player.respawnent enableplayeruse(self);
        continue;
      }

      player.respawnent disableplayeruse(self);
    }
  }
}

function useentdropbodyonplayerdone(playerholding, holdingbodyhud, team) {
  self endon(#"hash_ba52b812664b1c35");
  playerholding utility::waittill_any("disconnect", "death", "last_stand_enter");
  dropbody(self, playerholding, holdingbodyhud, team);
}

function useentdropbodywhencomplete(playerholding, holdingbodyhud, team) {
  self endon(#"hash_ba52b812664b1c35");
  utility::waittill_any("timeout", "respawnComplete");
  dropbody(self, playerholding, holdingbodyhud, team);
}

function dropbody(useent, playerholding, holdingbodyhud, team) {
  if(isDefined(playerholding)) {
    playerholding allowads(1);
    playerholding allowcrouch(1);
    playerholding allowprone(1);
    playerholding allowjump(1);
    playerholding playersetcarryteammates(0);
  }

  if(isDefined(holdingbodyhud)) {
    holdingbodyhud destroy();
  }

  if(useent islinked()) {
    useent unlink();
  }

  origin = undefined;

  if(isDefined(playerholding)) {
    useent.angles = playerholding.angles;
    origin = playerholding.origin;
    useent.origin = origin + (0, 0, 40);
  } else {
    origin = useent.origin;
    useent.origin = origin + (0, 0, 40);
  }

  useent.drophud.alpha = 0;
  useent useentsetupcloseambulance(team);
  useent scriptmodelplayanim("sdr_cp_hostage_dropoff_ground_idle_pilot");
  useent scriptmodelpauseanim(1);
  useent.origin = origin + (0, 0, 1);
  useent notify(#"hash_ba52b812664b1c35");
}

function useentsetupcloseambulance(team) {
  ambulance = getcloseambulance(self.origin);

  if(isDefined(ambulance)) {
    self.ambulance = ambulance;
    ambulance ambulanceenabletoteam(team);
  }
}

function createpickupuseent(origin, team) {
  useent = spawn("script_model", origin + (0, 0, 1));
  useent setModel("fullbody_usmc_ar_scriptmover");
  useent scriptmodelplayanim("sdr_cp_hostage_dropoff_ground_idle_pilot");
  useent scriptmodelpauseanim(1);
  useent makeusable();
  useent setCursorHint("HINT_NOICON");
  useent setuseholdduration("duration_medium");
  useent setuserange(120);
  useent setHintString(&"mp/br_pickup_player");
  useent setusepriority(0);
  useent hudoutlineenable("outlinefill_nodepth_red");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player.team == team) {
      useent hudoutlineenableforclient(player, "outlinefill_nodepth_red");

      if(!player.carrying) {
        useent enableplayeruse(player);
      }

      continue;
    }

    useent disableplayeruse(player);
    useent hudoutlinedisableforclient(player);
  }

  objectiveiconid = objidpoolmanager::requestobjectiveid(1);
  useent.objectiveiconid = objectiveiconid;

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "invisible", (0, 0, 0));
    objidpoolmanager::update_objective_onentity(objectiveiconid, useent);
    objidpoolmanager::update_objective_setzoffset(objectiveiconid, 40);
    objidpoolmanager::update_objective_state(objectiveiconid, "current");
    objidpoolmanager::update_objective_icon(objectiveiconid, "passive_icon_health_on_kill");
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 1);
    objidpoolmanager::objective_teammask_single(objectiveiconid, team);
  }

  return useent;
}

function createplayerdeadcountdownhud(team, countdowntime) {
  timerhud = hud_util::createservertimer("objective", 1.4, team);
  timerhud.label = &"mp/br_respawn_death_countdown";
  timerhud settimer(countdowntime);
  timerhud.starttime = gettime();
  thread countdownhudpulse(timerhud);
  return timerhud;
}

function countdownhudpulse(timerhud) {
  var_f97916dc25067a9 = 0.5;
  var_9b2390f9f47109f2 = 2;
  originalscale = timerhud.fontscale;
  timerhud changefontscaleovertime(var_f97916dc25067a9);
  timerhud.fontscale = var_9b2390f9f47109f2;
  wait var_f97916dc25067a9;

  if(isDefined(timerhud)) {
    timerhud changefontscaleovertime(var_f97916dc25067a9);
    timerhud.fontscale = originalscale;
  }
}

function cleanupbodydrop(useent, team) {
  if(isDefined(useent.timerhud)) {
    useent.timerhud destroy();
  }

  updatecountdownhudlist();

  if(isDefined(useent.drophud)) {
    useent.drophud destroy();
  }

  if(isDefined(useent.ambulance)) {
    useent.ambulance ambulancedisabletoteam(team);
    useent.ambulance = undefined;
  }

  objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
  objidpoolmanager::returnobjectiveid(self.objectiveiconid);
  useent delete();
  hideallambulancesforteam(team, 1);
}

function useentmonitorambulances(team) {
  self endon(#"hash_ba52b812664b1c35");
  var_f9b9ea4bf32f95c3 = 0;

  while(true) {
    anyoneclose = 0;

    for(i = 0; i < level.br_respawnambulances.size; i++) {
      ambulance = level.br_respawnambulances[i];

      if(!isDefined(ambulance) || ambulance.disabled) {
        continue;
      }

      org = ambulance.origin;

      foreach(player in level.teamdata[team]["players"]) {
        if(!isDefined(player)) {
          continue;
        }

        distsq = distancesquared(org, player.origin);

        if(distsq < 65536) {
          anyoneclose = 1;
          break;
        }
      }

      if(anyoneclose) {
        break;
      }
    }

    if(!var_f9b9ea4bf32f95c3 && anyoneclose) {
      self.drophud.alpha = 1;
    } else if(var_f9b9ea4bf32f95c3 && !anyoneclose) {
      self.drophud.alpha = 0;
    }

    var_f9b9ea4bf32f95c3 = anyoneclose;
    wait 0.1;
  }
}

function createdropplayerhud(team) {
  fontscale = 1.3;
  fontelem = newteamhudelem(team);
  fontelem.elemtype = "font";
  fontelem.font = "default";
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem hud_util::setparent(level.uiparent);
  fontelem.hidden = 0;
  fontelem.alpha = 0;
  fontelem hud_util::setpoint("CENTER", "CENTER", 0, 100);
  fontelem.label = &"mp/br_respawn_drop_body";
  return fontelem;
}

function getrespawnableplayers(team) {
  teammates = level.teamdata[team]["players"];

  if(getdvarint(@ "hash_f315dc496ea2abba", 0) != 0) {
    teammates = level.players;
  }

  respawnableplayers = [];

  foreach(player in teammates) {
    if(isDefined(player.respawnent)) {
      respawnableplayers[respawnableplayers.size] = player;
    }
  }

  return respawnableplayers;
}

function getallrespawnableplayers() {
  respawnableplayers = [];

  foreach(player in level.players) {
    if(isDefined(player.respawnent)) {
      respawnableplayers[respawnableplayers.size] = player;
    }
  }

  return respawnableplayers;
}

function getcloseambulance(point) {
  for(i = 0; i < level.br_respawnambulances.size; i++) {
    ambulance = level.br_respawnambulances[i];

    if(!isDefined(ambulance) || ambulance.disabled) {
      continue;
    }

    distsq = distancesquared(ambulance.origin, point);

    if(distsq < 65536) {
      return ambulance;
    }
  }
}

function ambulancedefibrillator(player) {
  if(player hasweapon("iw8_defibrillator_mp")) {
    player switchtoweapon("iw8_defibrillator_mp");
    return;
  }

  thread ambulancedosiren();
  player.usedambulance = self;
  self.defibrillator hide();
  teammaterevived = player playergivedefibrillator(self);

  if(isDefined(player)) {
    player notify(#"defibrillator_done");
    player.usedambulance = undefined;
  }

  self.defibrillator show();

  if(isDefined(teammaterevived)) {
    teammaterevived.respawnent notify(#"respawnComplete", 1);
    ambulancedelayreuse();
  }
}

function ambulancedelayreuse() {
  self endon(#"disabled");
  ambulancemakeunsabletoall();
  wait 30;
  ambulancemakeusable();
}

function ambulancedosiren() {
  self notify(#"ambulancedosiren");
  self endon(#"ambulancedosiren");
  self playLoopSound("siren_ambulance_lp");
  wait 30;
  self stoploopsound();
}

function playergivedefibrillator(ambulance) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"last_stand_enter");
  self endon(#"defibrillator_done");
  deadteammates = getrespawnableplayers(self.team);

  if(deadteammates.size == 0) {
    self iprintlnbold("No dead teammates");
    return;
  }

  self.lastweaponrespawn = self getcurrentprimaryweapon();
  var_5c3248f675c0913a = makeweapon("iw8_defibrillator_mp");
  self giveweapon(var_5c3248f675c0913a);
  self switchtoweapon(var_5c3248f675c0913a);
  thread playermonitorweaponchange(var_5c3248f675c0913a);
  thread playertakeawaydefibrillator(var_5c3248f675c0913a);
  thread playermonitordistancefromambulance(ambulance);
  return playerdodefibrillator(1);
}

function playerdodefibrillator(var_51b7120c943d35c7) {
  while(true) {
    self waittill(#"melee_fired", objweapon);

    if(objweapon.basename != "iw8_defibrillator_mp") {
      if(!self hasweapon("iw8_defibrillator_mp")) {
        return;
      }

      continue;
    }

    eye = self getEye();
    dirfacing = anglesToForward(self getplayerangles());
    deadteammates = getrespawnableplayers(self.team);
    var_a4bfccadea72fb3 = 0;

    for(i = 0; i < deadteammates.size; i++) {
      teammate = deadteammates[i];

      if(!(isDefined(teammate) && isDefined(teammate.respawnent))) {
        continue;
      }

      var_a4bfccadea72fb3 = 1;
      origin = teammate.respawnent.origin + (0, 0, 40);
      var_2aecc0964d3d7b48 = vectorNormalize(origin - eye);
      dot = vectordot(var_2aecc0964d3d7b48, dirfacing);

      if(dot < 0.5) {
        continue;
      }

      distsq = distancesquared(self.origin, origin);

      if(distsq > 10000) {
        continue;
      }

      return teammate;
    }

    if(!var_a4bfccadea72fb3 && var_51b7120c943d35c7) {
      self iprintlnbold("No teammates to revive");
      return;
    }
  }
}

function playermonitorweaponchange(var_5c3248f675c0913a) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"last_stand_enter");
  self endon(#"defibrillator_done");

  while(true) {
    self waittill(#"weapon_change", newweapon);

    if(!issameweapon(var_5c3248f675c0913a, newweapon)) {
      self notify(#"defibrillator_done");
      return;
    }
  }
}

function playertakeawaydefibrillator(var_5c3248f675c0913a) {
  utility::waittill_any("death", "disconnect", "last_stand_enter", "defibrillator_done");

  if(isDefined(self) && self hasweapon(var_5c3248f675c0913a)) {
    self takeweapon(var_5c3248f675c0913a);
    self switchtoweapon(self.lastweaponrespawn);
  }
}

function playermonitordistancefromambulance(ambulance) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"last_stand_enter");
  self endon(#"defibrillator_done");

  while(true) {
    distsq = distancesquared(ambulance.origin, self.origin);

    if(distsq > 65536) {
      self notify(#"defibrillator_done");
      return;
    }

    wait 0.1;
  }
}

function giveweaponpickup(weaponname) {
  self endon(#"death");
  self endon(#"disconnect");

  if(!level.br_respawn_enabled) {
    return;
  }

  if(weaponname != "iw8_defibrillator_mp") {
    return;
  }

  teammate = playerdoportabledefibrillator();

  if(isDefined(teammate)) {
    if(isDefined(teammate.body)) {
      teammate.body delete();
    }

    teammate.respawnent notify(#"respawnComplete", 1);
  }
}

function playerdoportabledefibrillator() {
  self endon(#"portable_defibrillator_done");
  return playerdodefibrillator();
}

function debugrespawn() {
  setdvarifuninitialized(@ "hash_f315dc496ea2abba", 0);
  setdvarifuninitialized(@ "hash_17d2b0226f2a84db", "<dev string:x24>");

  while(true) {
    cmd = getDvar(@ "hash_17d2b0226f2a84db", "<dev string:x24>");

    if(cmd != "<dev string:x24>") {
      setDvar(@ "hash_17d2b0226f2a84db", "<dev string:x24>");

      if(cmd == "<dev string:x25>") {
        for(i = 0; i < level.br_respawnambulances.size; i++) {
          ambulance = level.br_respawnambulances[i];

          if(isDefined(ambulance) && !ambulance.disabled) {
            ambulance ambulancedisable();
            disablerespawnscenarios(ambulance);
          }
        }
      } else if(cmd == "<dev string:x38>") {
        for(i = 0; i < level.br_respawnambulances.size; i++) {
          ambulance = level.br_respawnambulances[i];

          if(isDefined(ambulance) && ambulance.disabled) {
            ambulance.disabled = undefined;
            ambulance ambulancesetup(ambulance.struct);
          }
        }
      } else if(cmd == "<dev string:x4a>") {
        host = gamelogic_mp::gethostplayer();
        bot = getbot(host);

        if(isDefined(bot) && isDefined(host.respawnent)) {
          host.respawnent notify(#"trigger", bot);
        }
      } else if(cmd == "<dev string:x51>") {
        host = gamelogic_mp::gethostplayer();

        if(isDefined(host.respawnent)) {
          host.respawnent notify(#"respawnComplete", 1);
        }
      } else if(cmd == "<dev string:x59>") {
        host = gamelogic_mp::gethostplayer();
        bot = getbot(host);

        if(isDefined(host.respawnent) && bot.carrying) {
          thread dropbody(host.respawnent, bot, bot.holdingbodyhud, host.team);
        }
      } else if(cmd == "<dev string:x5e>") {
        host = gamelogic_mp::gethostplayer();
        botfriend = getbot(host, 0, 1);
        botenemy = getbot(host, 1);
        botfriend.donotmodifydamage = 1;
        botfriend dodamage(150, botenemy.origin, botenemy, botenemy, "<dev string:x63>");
        botfriend.donotmodifydamage = undefined;
      } else if(cmd == "<dev string:x6d>") {
        host = gamelogic_mp::gethostplayer();
        botenemy = getbot(host, 1);
        var_5c3248f675c0913a = makeweapon("<dev string:x76>");
        host.donotmodifydamage = 1;
        host dodamage(150, host.origin, botenemy, botenemy, "<dev string:x63>", var_5c3248f675c0913a);
        host.donotmodifydamage = undefined;
      }
    }

    wait 0.1;
  }
}

function getbot(host, oppositeteam, alive) {
  foreach(player in level.players) {
    if(!isDefined(player) || alive && (isDefined(player.respawnent) || player.fauxdead)) {
      continue;
    }

    if(isbot(player) || istestclient(player)) {
      if(!oppositeteam && player.team == host.team || oppositeteam && player.team != host.team) {
        return player;
      }
    }
  }
}

# /