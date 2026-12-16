/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7538d03c7799ea13.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\utility\damage_utility;

#namespace specialty_heal_on_headshot;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_heal_on_headshot", undefined, &function_de390c85dc1d972a);
    level callback::add(#"on_ai_killed", &function_75b617ef3ce8e9d);
  }
}

function private function_de390c85dc1d972a() {
  if(isPlayer(self)) {
    self notify(#"hash_509a7fa94d2da64a");
  }
}

function private function_75b617ef3ce8e9d(params) {
  if(isPlayer(params.eattacker) && isDefined(params.eattacker.perks["specialty_heal_on_headshot"])) {
    params.eattacker endon(#"death");
    params.eattacker endon(#"hash_509a7fa94d2da64a");

    if(damage_utility::isheadshot(params.shitloc, params.smeansofdeath, params.eattacker)) {
      var_d98b7671c8949f91 = level.perkbundles["specialty_heal_on_headshot"].var_8a90bc8fa03c2587;
      var_28aaf1be21e2d58f = params.eattacker.maxhealth - params.eattacker.health;

      if(var_28aaf1be21e2d58f < var_d98b7671c8949f91) {
        params.eattacker.health += var_28aaf1be21e2d58f;
        return;
      }

      params.eattacker.health += var_d98b7671c8949f91;
    }
  }
}