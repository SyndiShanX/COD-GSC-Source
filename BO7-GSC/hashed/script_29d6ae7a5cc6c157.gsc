/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29d6ae7a5cc6c157.gsc
**********************************************/

#using script_762e73cd6088bff;
#using scripts\common\callbacks;

#namespace specialty_tracker_victim;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_4784c98d0a70d54f);
  level callback::add(#"player_damaged", &onplayerdamaged);
}

function private function_4784c98d0a70d54f(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_tracker_victim", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player thread function_d323db4b32b1e5f5();
}

function private function_eff5d9a49fdbc5cd() {}

function private function_d323db4b32b1e5f5() {
  player = self;
  player notify(#"hash_8ba05a7c6c9e9132");
  player endon(#"hash_8ba05a7c6c9e9132");
  wait 10;
  player perk::removeperk("specialty_tracker_victim");
}

function private onplayerdamaged(params) {
  victim = self;

  if(1 && isDefined(params.eattacker) && params.eattacker == victim) {
    return;
  }

  if(!isDefined(params.eattacker)) {
    return;
  }

  if(isDefined(params.eattacker.perks["specialty_combat_tracker"])) {
    victim perk::giveperk("specialty_tracker_victim");
  }
}