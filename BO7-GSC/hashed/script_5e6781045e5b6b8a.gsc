/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e6781045e5b6b8a.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_prone_firing;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"hash_474490f7ce8b74d0", &function_c82afa17324df035);
  setDvar(@ "hash_1cb9c93df413efa7", 0.9);
  setDvar(@ "hash_e2207ae6dfe0025f", 0.75);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_prone_firing", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {}

function function_eff5d9a49fdbc5cd() {}

function function_c82afa17324df035(params) {
  player = self;

  if(!isDefined(player.perks["specialty_prone_firing"])) {
    return;
  }

  currentstance = player getstance();

  if(!player.var_8781dd54c42a0a50) {
    player.var_8781dd54c42a0a50 = 0;

    if(currentstance == "crouch" || currentstance == "prone") {
      player namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_prone_firing");
      player.var_8781dd54c42a0a50 = 1;
      player thread function_72a672b279f551e9();
    }
  }
}

function function_72a672b279f551e9() {
  player = self;
  player endon(#"disconnect");
  level endon(#"game_ended");
  wait 5;
  player.var_8781dd54c42a0a50 = undefined;
}