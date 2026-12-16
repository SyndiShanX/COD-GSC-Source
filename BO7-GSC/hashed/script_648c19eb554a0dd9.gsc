/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_648c19eb554a0dd9.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_deb7e8716a628725;

function init() {
  if(!getdvarint(@ "hash_e98eca6eda18788a", 1)) {
    return;
  }

  thread movementinit();
}

function movementinit() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  wait 1;
  triggers = getnoentvolumearray("movementalarm", #script_noteworthy);

  foreach(trigger in triggers) {
    trigger.detectors = getentitylessscriptablearray(trigger.target, #targetname);

    if(isDefined(trigger.detectors)) {
      trigger thread function_aec53d4c3cc29518();
    }
  }
}

function function_aec53d4c3cc29518() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", player);

    if(!isDefined(player.perks["specialty_coldblooded"])) {
      startalarm();
    }
  }
}

function startalarm() {
  level endon(#"game_ended");

  if(!isDefined(self.detectors)) {
    return;
  }

  alarmduration = getdvarint(@ "hash_5c27f1538b104979", 20);

  foreach(element in self.detectors) {
    element setscriptablepartstate("onoff", "on", 1);
  }

  wait alarmduration;

  while(utility::waittill_notify_or_timeout_return("trigger", 1) == "trigger") {
    wait alarmduration;
  }

  foreach(element in self.detectors) {
    element setscriptablepartstate("onoff", "off", 1);
  }
}