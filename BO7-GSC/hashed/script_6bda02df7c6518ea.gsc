/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6bda02df7c6518ea.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\playerhealth;

#namespace specialty_give_revivee_temp_health;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"hash_8a9074faaf7b732f", &onplayerrevived);
  level callback::add(#"player_laststand", &function_def1e1d24ede9b70);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_give_revivee_temp_health", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  if(!isDefined(self.var_9842326056fd7207.var_ccd4e989fc3ea42)) {
    return;
  }

  self.var_86d9240adad283cb = {
    #var_d29cd2fbc5f97e14: self.var_9842326056fd7207.var_e5420647155ee35c, #var_dc25f38845adc28a: self.var_9842326056fd7207.var_ccd4e989fc3ea42
  };
}

function function_eff5d9a49fdbc5cd() {
  self.var_86d9240adad283cb = undefined;
}

function function_def1e1d24ede9b70(params) {
  if(params.victim) {
    var_522b870f8e086aae = params.meansofdeath != "MOD_FALLING";

    if(params.attacker) {
      var_522b870f8e086aae &= params.victim.team != params.attacker.team;
    }

    params.victim.var_522b870f8e086aae = var_522b870f8e086aae ? 1 : undefined;
  }
}

function onplayerrevived(params) {
  reviver = params.reviver;
  revivee = params.victim;

  if(!revivee || !revivee.var_522b870f8e086aae) {
    return;
  }

  revivee.var_522b870f8e086aae = undefined;

  if(!reviver || !reviver.var_86d9240adad283cb) {
    return;
  }

  if(reviver.var_86d9240adad283cb.var_dc25f38845adc28a <= 0 || reviver == revivee && !reviver.var_86d9240adad283cb.var_d29cd2fbc5f97e14) {
    return;
  }

  playerhealth::function_ed81022bf9702b0a(revivee, reviver.var_86d9240adad283cb.var_dc25f38845adc28a);
  revivee thread playerhealth::function_e32a83bf4c298600(undefined, 3, {
    #amount: 1000, #var_97c708515ebd0b28: 1
  });
}