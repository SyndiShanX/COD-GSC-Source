/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\visibility_mode_mp.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;

#namespace visibility_mode_mp;

function function_fb0d6f33cb09e933() {
  funcarray = [];
  funcarray["shouldRun"] = &visibilitymode_shouldrun;
  funcarray["enableForClient"] = &visibilitymode_enable;
  funcarray["disable"] = &visibilitymode_disable;
  funcarray["checkForDataUpdates"] = &function_4711e4a6b8fbdb41;
  funcarray["getADSWeaponDist"] = &visibilitymode_getadsweapondist;
  funcarray["getTargetArray"] = &visibilitymode_gettargetarray;
  funcarray["outlineOccluded"] = &visibilitymode_outlineoccluded;
  funcarray["toggleDarkBackground"] = &visibilitymode_toggledarkbackground;
  funcarray["updateUnpackValue"] = &function_c299f6aae35ccaca;
  return funcarray;
}

function visibilitymode_shouldrun() {
  level endon(#"game_ended");

  if(game_utility_mp::ismlgmatch() || game_utility_mp::isanymlgmatch()) {
    return 0;
  }

  canrun = istrue(level.gametypebundle.var_cfff08369a1a9e4f);
  return canrun;
}

function visibilitymode_enable(client, assetname, prioritygroup) {
  return outline::outlineenableforplayer(self, client, assetname, prioritygroup);
}

function visibilitymode_disable(id) {
  outline::outlinedisable(id, self);
}

function visibilitymode_getadsweapondist() {
  weapon = self getcurrentweapon();

  if(weaponclass(weapon) == "sniper") {
    return 8192;
  }

  return 2048;
}

function visibilitymode_gettargetarray(client) {
  friendlyplayers = [];
  enemyplayers = [];

  if(isDefined(client.team)) {
    friendlyplayers = teams::getfriendlyplayers(client.team);
    enemyplayers = teams::getenemyplayers(client.team);
  }

  var_1beb5c04c6ccb23e = getdvarint(@ "hash_747b9c2796316a9a", 4096);

  if(isDefined(level.var_e9bce67d0022b869)) {
    var_1beb5c04c6ccb23e = level.var_e9bce67d0022b869;
  }

  aiarray = getaiarrayinradius(client.origin, var_1beb5c04c6ccb23e);
  return arraycombine(friendlyplayers, enemyplayers, aiarray);
}

function visibilitymode_outlineoccluded(startpoint, endpoint) {
  return outline::outlineoccluded(startpoint, endpoint);
}

function function_c299f6aae35ccaca(unused) {
  self notify(#"hash_50480948fb8af071");
  self endon(#"hash_50480948fb8af071");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(self.visibilitymode)) {
    self.visibilitymode = spawnStruct();
  }

  host = self;

  foreach(player in level.players) {
    if(player ishost()) {
      host = player;
      break;
    }
  }

  while(host isclientpaused()) {
    waitframe();
  }

  self.visibilitymode.enablevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeEnabled"];
  self.visibilitymode.outlinevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeOutlineOnly"];
  self.visibilitymode.allytypevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeAllies"];
  self.visibilitymode.enemytypevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeEnemies"];
  self.visibilitymode.neutraltypevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeNeutrals"];
  self.visibilitymode.contestedtypevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeContested"];
  self.visibilitymode.interactabletypevalue = self.pers["sharedGamerProfiles"]["highVisibilityModeInteractables"];
  self.visibilitymode.darkbackgroundvalue = self.pers["sharedGamerProfiles"]["highVisibilityModeDarkBackground"];
  self.visibilitymode.var_f267cef642aaada7 = self.pers["sharedGamerProfiles"]["highVisibilityModeSoundAssist"];
  visibility_mode::visibilitymode_unpackvalue();
}

function function_bb0de382d337ed2e(param) {
  if(self iscodcaster()) {
    return;
  }

  utility::function_e16c621f95fe3acf(&function_c299f6aae35ccaca, ["highVisibilityModeEnabled", "highVisibilityModeOutlineOnly", "highVisibilityModeAllies", "highVisibilityModeEnemies", "highVisibilityModeNeutrals", "highVisibilityModeContested", "highVisibilityModeInteractables", "highVisibilityModeDarkBackground"]);
  function_c299f6aae35ccaca();
  thread function_c9d0a2248a011804();
}

function function_4711e4a6b8fbdb41() {
  level endon(#"game_ended");

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      player function_bb0de382d337ed2e();
    }
  }

  level callback::add(#"player_connect", &function_bb0de382d337ed2e);
}

function visibilitymode_toggledarkbackground(intoggle) {
  if(intoggle) {
    if(isvisionsetloaded("accessibility_nosaturation")) {
      self visionsetnakedforplayer("accessibility_nosaturation", 1);
    }

    pbgpostfxbundlestart(self, %"cer_vismode_nosaturation");
    val::set("accessibility_darkbackground", "reduce_damage_effects", 1);
    val::set("accessibility_darkbackground", "whizby", 0);
    return;
  }

  self visionsetnakedforplayer("", 1);
  pbgpostfxbundlekill(self, %"cer_vismode_nosaturation");
  val::reset_all("accessibility_darkbackground");
}

function function_ee2a94369ecfe4d2() {
  if(gettime() - 1000 <= 0) {
    return true;
  }

  return false;
}

function private function_c9d0a2248a011804() {
  self notify(#"hash_18e8c282317a3458");
  self endon(#"hash_18e8c282317a3458");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(level.visibilitymode.funcs["toggleCheckData"])) {
    while(true) {
      if(self[[level.visibilitymode.funcs["toggleCheckData"]]]()) {
        if(isDefined(level.visibilitymode.funcs["updateUnpackValue"])) {
          self[[level.visibilitymode.funcs["updateUnpackValue"]]]();
        }
      }

      wait 1;
    }
  }
}