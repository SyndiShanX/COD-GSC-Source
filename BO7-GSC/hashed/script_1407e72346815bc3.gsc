/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1407e72346815bc3.gsc
**********************************************/

#using script_762e73cd6088bff;
#using script_c81008889f9230;
#using scripts\common\utility;

#namespace manager_mp;

function init() {}

function init_player() {
  self waittill(#"giveloadout");

  if(isDefined(level.stealth.fnsixthsense)) {
    [[level.stealth.fnsixthsense]]();
  }
}

function sixthsense_init() {
  self endon(#"death");
  self.sixthsense = spawnStruct();
  self.sixthsense.active = 1;

  setdvarifuninitialized(@ "hash_3a87475a75de0350", 0);

  perk::giveperk("specialty_ai_stealth_sixth_sense");
}

function dropaiaccuracy() {
  if(!utility::level_supports_ai()) {
    return;
  }

  assert(isPlayer(self), "<dev string:x24>");
  utility::setattackeraccuracy(0.1);
}

function revertaiaccuracy() {
  if(!utility::level_supports_ai()) {
    return;
  }

  assert(isPlayer(self), "<dev string:x24>");
  utility::setattackeraccuracy(1);
}