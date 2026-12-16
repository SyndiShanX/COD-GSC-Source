/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22f017feaff40d81.gsc
**********************************************/

#using script_cb233a7d6343014;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_15f38d27526a0cb0;

function private autoexec __init__system__() {
  system::register(#"hash_efbbb82bcff99fd5", undefined, undefined, &post_main);
}

function private post_main() {
  setdvarifuninitialized(@ "hash_aff440fc91eb32e2", 0);

  thread function_b8a61851e35dfd7b();
}

function private function_b8a61851e35dfd7b() {
  if(!(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.stealthbundle))) {
    return;
  }

  stealthbundle = getscriptbundle(level.gamemodebundle.stealthbundle);

  if(!isDefined(stealthbundle)) {
    return;
  }

  level.var_714a3a88037afca2 = stealthbundle.var_714a3a88037afca2;
  level.var_6a0d42b756d9f731 = stealthbundle.var_6a0d42b756d9f731;
  level.var_cb4ff070198cb06f = stealthbundle.var_cb4ff070198cb06f;
  utility::flag_wait("stealth_enabled");

  if(isDefined(level.stealth)) {
    level.stealth.var_ae213a088f33e772 = &function_ac84650e3338e58e;
    level.stealth.var_808af9e51b9c548a = &function_20918bc0487a3915;
    level utility::flag_set("threat_sight_rumble_enabled");
  }
}

function private function_ac84650e3338e58e(anycansee, maxthreat) {
  assert(isPlayer(self));
  player = self;

  if(!(isDefined(player.stealth) && isDefined(level.var_714a3a88037afca2) && isDefined(level.var_cb4ff070198cb06f))) {
    return;
  }

  if(player stealth_manager::anyone_in_combat()) {
    player function_fc17d149bafe7054(undefined);

    if(player.stealth.previousmaxthreat > 0) {
      player playRumbleOnEntity(level.var_cb4ff070198cb06f);
    }

    maxthreat = 0;
  } else if((!isDefined(player.stealth.previousmaxthreat) || player.stealth.previousmaxthreat < 1) && maxthreat >= 1) {
    player function_fc17d149bafe7054(undefined);
    player playRumbleOnEntity(level.var_cb4ff070198cb06f);
  } else if(maxthreat >= 0.6) {
    player function_fc17d149bafe7054(level.var_6a0d42b756d9f731 ?? level.var_714a3a88037afca2);
  } else if(maxthreat > 0) {
    player function_fc17d149bafe7054(level.var_714a3a88037afca2);
  } else {
    player function_fc17d149bafe7054(undefined);
  }

  player.stealth.previousmaxthreat = maxthreat;
}

function private function_fc17d149bafe7054(rumble) {
  assert(isPlayer(self));
  player = self;

  if((rumble ?? "") != (player.stealth.var_c9ae4c8cdd5ce9df ?? "")) {
    if(isDefined(player.stealth.var_c9ae4c8cdd5ce9df)) {
      player stoprumble(player.stealth.var_c9ae4c8cdd5ce9df);
    }

    if(isDefined(rumble)) {
      player playrumblelooponentity(rumble);
    }

    player.stealth.var_c9ae4c8cdd5ce9df = rumble;

    if(getdvarint(@ "hash_aff440fc91eb32e2", 0) && !isDefined(player.stealth.var_b8a1ee7dae4460ec)) {
      hudelem = newclienthudelem(player);
      hudelem.alignx = "<dev string:x24>";
      hudelem.aligny = "<dev string:x2b>";
      hudelem.x = 320;
      hudelem.y = 300;
      hudelem.foreground = 1;
      hudelem.color = (1, 1, 1);
      hudelem.fontscale = 2;
      player.stealth.var_b8a1ee7dae4460ec = hudelem;
    }

    if(isDefined(player.stealth.var_b8a1ee7dae4460ec)) {
      if(isDefined(rumble)) {
        player.stealth.var_b8a1ee7dae4460ec setdevtext("<dev string:x32>" + rumble);
        return;
      }

      player.stealth.var_b8a1ee7dae4460ec setdevtext("<dev string:x43>");
    }
  }
}

function private function_20918bc0487a3915() {
  assert(isPlayer(self));
  function_fc17d149bafe7054(undefined);
}