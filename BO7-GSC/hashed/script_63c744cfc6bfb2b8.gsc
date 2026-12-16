/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63c744cfc6bfb2b8.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\playerhealth;

#namespace specialty_health_on_hit;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"player_damaged", &function_be8f002a1fe98979);
  level callback::add(#"on_ai_damaged", &function_be8f002a1fe98979);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_health_on_hit", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;
  self.var_8f9b5c910272ba = {
    #var_ebe3d990e669d6af: [], #var_404de07ffaca98d5: bundle.var_d8d72e8353c6498d
  };

  if(bundle.var_2551c9b993316d9a) {
    foreach(item in bundle.var_2551c9b993316d9a) {
      if(!item || !item.hittype || item.hittype == "MOD_UNKNOWN" || !item.var_3e1b5b937879bd0a) {
        continue;
      }

      self.var_8f9b5c910272ba.var_ebe3d990e669d6af[item.hittype] = item.var_3e1b5b937879bd0a;
    }
  }
}

function function_eff5d9a49fdbc5cd() {
  self.var_8f9b5c910272ba = undefined;
}

function function_be8f002a1fe98979(params) {
  if(!isDefined(params)) {
    return;
  }

  attacker = params.eattacker;
  meansofdeath = params.smeansofdeath;

  if(!attacker || !meansofdeath || !attacker.var_8f9b5c910272ba.var_ebe3d990e669d6af[meansofdeath] || !isPlayer(attacker)) {
    return;
  }

  var_ec4d4eaaf675f202 = attacker.var_8f9b5c910272ba.var_ebe3d990e669d6af[meansofdeath];
  var_13beeeff1379440a = clamp(attacker.maxhealth - attacker.health, 0, var_ec4d4eaaf675f202);
  var_6e03a3a422ec6698 = attacker.var_8f9b5c910272ba.var_404de07ffaca98d5;
  var_ebb25bc30311ec53 = attacker.var_dc25f38845adc28a ?? 0;
  var_1cd15acbddb54186 = 0;

  if(var_6e03a3a422ec6698 && var_13beeeff1379440a < var_ec4d4eaaf675f202 && var_ebb25bc30311ec53 < var_6e03a3a422ec6698) {
    var_1cd15acbddb54186 = clamp(var_ec4d4eaaf675f202 - var_13beeeff1379440a, 0, clamp(var_6e03a3a422ec6698 - var_ebb25bc30311ec53, 0, var_ec4d4eaaf675f202));
    playerhealth::function_ed81022bf9702b0a(attacker, var_ebb25bc30311ec53 + var_1cd15acbddb54186);
  }

  attacker.health += var_13beeeff1379440a + var_1cd15acbddb54186;
}