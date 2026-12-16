/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c48b39e8ea7147e.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_fastoffhand;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_fastoffhand");
  }

  level.var_ff0d4d8bcaeda64a["specialty_fastoffhand"] = &function_5f3646eb13ddcac4;
}

function function_5f3646eb13ddcac4() {
  var_a37a2577bcf9e24d = level.var_918d3444c8676d26["specialty_combat_flow"];

  if(isDefined(self.perks["specialty_fastoffhand"][var_a37a2577bcf9e24d])) {
    return var_a37a2577bcf9e24d;
  }
}