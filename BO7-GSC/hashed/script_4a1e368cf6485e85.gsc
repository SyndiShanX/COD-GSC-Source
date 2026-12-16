/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a1e368cf6485e85.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace stamina;

function init() {
  level.gamemodebundle.var_b58d15ea46fe2fd4 = level.gamemodebundle.var_b58d15ea46fe2fd4 && !function_4042d2fbe6237835(#"stamina");

  if(!function_da3d7ff7d93437c0()) {
    return;
  }

  callback::add(#"player_spawned", &onplayerspawned);

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      player thread function_906e9bf3cd10e029();
    }
  }
}

function onweaponchange() {
  if(!function_da3d7ff7d93437c0()) {
    return;
  }

  if(isDefined(self.perks["specialty_infinitestamina"])) {
    function_bd1bc3ce73ea3e9a();
  } else {
    function_ce2b6b08ec01d2ec();
  }

  if(isDefined(self.perks["specialty_loadout_fast"]) || isDefined(self.perks["specialty_loadout_veryfast"])) {
    function_efae72d35b53f832();
    return;
  }

  function_70c1cad1d9d14544();
}

function private function_bd1bc3ce73ea3e9a() {
  if(!isDefined(self.stamina)) {
    self.stamina = {};
  }

  if(self.stamina.meterfadeout) {
    return;
  }

  self setclientomnvar("ui_stamina_infinite", 1);
  self.stamina.meterfadeout = 1;
}

function private function_ce2b6b08ec01d2ec() {
  if(!self.stamina.meterfadeout) {
    return;
  }

  self setclientomnvar("ui_stamina_infinite", 0);
  self.stamina.meterfadeout = undefined;
}

function private function_efae72d35b53f832() {
  if(self.stamina.var_577dcfe983f7faee) {
    return;
  }

  self setclientomnvar("ui_stamina_high", 1);
  self.stamina.var_577dcfe983f7faee = 1;
}

function private function_70c1cad1d9d14544() {
  if(!self.stamina.var_577dcfe983f7faee) {
    return;
  }

  self setclientomnvar("ui_stamina_high", 0);
  self.stamina.var_577dcfe983f7faee = undefined;
}

function private onplayerspawned(params) {
  thread function_906e9bf3cd10e029();
}

function private initplayer() {
  if(!isDefined(self.stamina)) {
    self.stamina = {};
  }

  if(self.stamina.var_24963c5760993509) {
    function_89449c1c33ab049a();
  }
}

function private function_906e9bf3cd10e029() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  initplayer();
  var_24963c5760993509 = 0;
  var_2220fbf6b61a3c5c = 0;

  while(true) {
    sprintfrac = self getsprintmeterfraction();

    if(var_2220fbf6b61a3c5c) {
      var_2220fbf6b61a3c5c = sprintfrac <= 0.1;
    } else if(sprintfrac <= 0.1) {
      callback::callback(#"hash_a382cb0476596a3c", {});
      var_2220fbf6b61a3c5c = 1;
    }

    if(self issupersprinting()) {
      if(!var_24963c5760993509) {
        childthread function_ec12ee28842f7c5e();
        var_24963c5760993509 = 1;
      }
    } else if(var_24963c5760993509) {
      childthread function_89449c1c33ab049a();
      var_24963c5760993509 = 0;
    }

    waitframe();
  }
}

function function_ec12ee28842f7c5e() {
  if(!function_174a99892dc20502()) {
    return;
  }

  self endon(#"hash_cc58b033916abce");
  self notify(#"hash_e300327a96aadc0");
  var_44bcc52360c4a0f4 = 0;
  self.stamina.var_24963c5760993509 = 1;

  while(true) {
    sprintfrac = self getsprintmeterfraction();

    if(sprintfrac >= 0.75 && !var_44bcc52360c4a0f4) {
      self modifybasefov(66.7, 0.4, 0, 0.2);
      var_44bcc52360c4a0f4 = 1;
    } else if(sprintfrac < 0.75 && var_44bcc52360c4a0f4) {
      self modifybasefov(65, 1);
      var_44bcc52360c4a0f4 = 0;
    }

    waitframe();
  }
}

function function_89449c1c33ab049a() {
  if(!function_174a99892dc20502()) {
    return;
  }

  self endon(#"hash_e300327a96aadc0");
  self notify(#"hash_cc58b033916abce");
  self.stamina.var_24963c5760993509 = undefined;
  self modifybasefov(65, 0.5, 0.15, 0.35);
}

function private function_da3d7ff7d93437c0() {
  return level.gamemodebundle.var_b58d15ea46fe2fd4;
}

function private function_174a99892dc20502() {
  return getdvarint(@ "hash_3b62a9a09a07e56b", 0);
}