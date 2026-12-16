/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_bank.gsc
***********************************************/

#using script_208a12cbcccbfa63;
#using scripts\common\utility;

#namespace br_bank;

function init() {
  level.br_bank_alarm_enabled = getdvarint(@ "hash_bbb179520c2c4a14", 0);

  if(!level.br_bank_alarm_enabled) {
    return;
  }

  level._effect["poi_light_bank"] = loadfxasset("vfx_iw8_br_gameplay_poi_light_bank");
  level.bankalltriggers = getEntArray("bank_entry_detector", #targetname);

  foreach(trigger in level.bankalltriggers) {
    if(!isDefined(trigger)) {
      continue;
    }

    trigger.playersinsidebank = 0;
    trigger.alarmstillplaying = 0;
    trigger.banklights = utility::getStructArray(trigger.target, "targetname");
    trigger thread trigger::makeenterexittrigger(trigger, &bankplayerentering, &bankplayerexiting);
  }
}

function bankplayerentering(player, banktrigger) {
  if(!isDefined(banktrigger)) {
    return;
  }

  banktrigger.playersinsidebank += 1;

  if(banktrigger.playersinsidebank != 1) {
    return;
  }

  banktrigger thread bankturnonalarm();
}

function bankplayerexiting(player, banktrigger) {
  if(!isDefined(banktrigger)) {
    return;
  }

  assert(banktrigger.playersinsidebank > 0, "<dev string:x24>");
  banktrigger.playersinsidebank = max(banktrigger.playersinsidebank - 1, 0);

  if(banktrigger.playersinsidebank == 0) {
    banktrigger thread bankturnoffalarm();
  }
}

function bankplunderdeposited() {
  if(!level.br_bank_alarm_enabled) {
    return;
  }

  player = self;
  player notify(#"hash_ca66d0f3444a24fa");
  player endon(#"hash_ca66d0f3444a24fa");
  var_f24c2a0c5a9fbe7a = function_47c86977a18df38b(level.bankalltriggers, player.origin, 90000);

  if(!isDefined(var_f24c2a0c5a9fbe7a)) {
    return;
  }

  var_f24c2a0c5a9fbe7a bankturnoffalarm();
  var_d1f4ba83758fc9bc = getdvarint(@ "hash_32eab55ff865c3c", 15);
  wait var_d1f4ba83758fc9bc;

  if(var_f24c2a0c5a9fbe7a.playersinsidebank > 0) {
    var_f24c2a0c5a9fbe7a bankturnonalarm();
  }
}

function bankturnonalarm() {
  self notify(#"bank_alarm_triggered");
  banktrigger = self;
  banktrigger.alarmstillplaying = 1;
  banktrigger playLoopSound("bank_alarm_lp");

  foreach(banklight in banktrigger.banklights) {
    if(!isDefined(banklight.fx)) {
      forwardvect = anglesToForward(banklight.angles);
      upvect = anglestoup(banklight.angles);
      banklight.fx = spawnfx(level._effect["poi_light_bank"], banklight.origin + forwardvect * 5, forwardvect, upvect);
      triggerfx(banklight.fx);
    }
  }

  var_29d805bae109ef01 = getdvarint(@ "hash_5b11f68d6b008181", 5);
  wait var_29d805bae109ef01;
  banktrigger.alarmstillplaying = 0;

  if(banktrigger.playersinsidebank == 0) {
    banktrigger bankturnoffalarm();
  }
}

function bankturnoffalarm() {
  self endon(#"bank_alarm_triggered");
  banktrigger = self;

  if(banktrigger.alarmstillplaying) {
    return;
  }

  wait 3;
  banktrigger stoploopsound();

  foreach(banklight in banktrigger.banklights) {
    if(isDefined(banklight.fx)) {
      banklight.fx delete();
    }
  }
}