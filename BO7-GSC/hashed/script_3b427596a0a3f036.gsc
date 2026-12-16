/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b427596a0a3f036.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\armor;

#namespace specialty_armor_on_kill;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"player_death", &onplayerkilled);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_armor_on_kill", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;
  self.var_3fb76470a46d1a74 = {
    #type: bundle.var_4a6d552e9c12a7d7, #amount: bundle.var_446e490576d3f5c0
  };
}

function function_eff5d9a49fdbc5cd() {
  self.var_3fb76470a46d1a74 = undefined;
}

function onplayerkilled(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  var_b35a756844fd4ad1 = 0;

  if(attacker.var_3fb76470a46d1a74 && attacker != victim && attacker.team != victim.team) {
    amount = attacker.var_3fb76470a46d1a74.amount;

    if(!isDefined(amount)) {
      return;
    }

    switch (attacker.var_3fb76470a46d1a74.type) {
      case #"hash_f764e81c86d1a274":
        var_b35a756844fd4ad1 = amount;
        break;
      case #"hash_7c7c0cdffe207815":
        var_b35a756844fd4ad1 = amount / 100 * attacker.maxarmorhealth;
        break;
      case #"hash_9662a5dbe1fadf4":
        var_b35a756844fd4ad1 = attacker armor::function_cb22658f54166b6b() * amount;
        break;
      case #"hash_db653a4972b3c13b":
      default:
        return;
    }

    armoramount = int(clamp(attacker armor::function_7cab715322b410f3() + var_b35a756844fd4ad1, 0, attacker.maxarmorhealth));
    attacker armor::setarmorhealth(armoramount);
  }
}