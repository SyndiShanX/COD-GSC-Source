/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_606e2df9a1cbce1b.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\powerups;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a90d86f6ec9364c;

function private autoexec __init__system__() {
  system::register(#"powerups_ee", #"zm_quest", &function_ceb8a568cb31fdd, &function_5168be25e40bb562);
}

function function_ceb8a568cb31fdd() {
  setdvarifuninitialized(@ "hash_c5a3ce6529ef6314", 0);

  if(!getdvarint(@ "hash_c5a3ce6529ef6314", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_quest::register_quest_step(#"powerups_ee", #"get_powerups", &function_e8accf79fde49a25, &function_e3b6816ce8005f78);
  zm_quest::register_quest_step(#"powerups_ee", #"final_powerup", &function_8da1b4a054be8d08, &function_976a5928bf74f094);
}

function function_5168be25e40bb562(var_6f88a6bfefadea5e) {
  if(!getdvarint(@ "hash_c5a3ce6529ef6314", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("zm_powerups_init_done");
  zm_save::function_1f44a48caae2acbf();
  scriptable::scriptable_adddamagedcallback(&function_a25ea7eadca352f3);
  level thread zm_quest::start_quest(#"powerups_ee");
}

function function_e3b6816ce8005f78(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    var_7d1749d76868cceb = utility::getStructArray("pu_ee_spawn", "targetname");

    foreach(s_spawn in var_7d1749d76868cceb) {
      if(isDefined(s_spawn.scriptable) && isPlayer(level.players[0])) {
        s_spawn.scriptable function_dfc7b5f6e088c1f1(level.players[0]);
      }
    }
  }
}

function function_e8accf79fde49a25(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(var_97787b06ac7d7c0f && isDefined(zm_quest::function_73720cdf21c3cfd7(#"powerups_ee", #"fire_sale"))) {
    return;
  }

  level utility::flag_wait("init_powerups_complete");
  var_b06607667f4568a5 = zm_quest::get_quest(#"powerups_ee").save_kvps.size;
  var_7d1749d76868cceb = utility::getStructArray("pu_ee_spawn", "targetname");

  foreach(s_spawn in var_7d1749d76868cceb) {
    var_7e6429656ae89659 = powerups::function_f8915bbacc690486(s_spawn.script_noteworthy);

    if(!(isDefined(var_7e6429656ae89659) && isDefined(var_7e6429656ae89659.model))) {
      continue;
    }

    if(var_b06607667f4568a5 && !isDefined(zm_quest::function_73720cdf21c3cfd7(#"powerups_ee", getxhash(s_spawn.script_noteworthy)))) {
      var_7d1749d76868cceb = arrayremove(var_7d1749d76868cceb, s_spawn);
      continue;
    }

    if(!isDefined(s_spawn.angles)) {
      s_spawn.angles = (0, 0, 0);
    }

    scriptable = spawnscriptable(var_7e6429656ae89659.model + "_ee_scriptable", s_spawn.origin, s_spawn.angles);
    scriptable.s_spawn = s_spawn;
    s_spawn.scriptable = scriptable;
    zm_quest::function_4eefe6de31f5ddab(#"powerups_ee", getxhash(s_spawn.script_noteworthy), 1);
    scriptable thread function_563f9699d797327e();
    waitframe();
  }

  level utility::flag_set("init_pu_ee_models");
  utility::array_wait(var_7d1749d76868cceb, "powerup_complete");
}

function function_a25ea7eadca352f3(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance)) {
    return;
  }

  if(!instance getscriptablehaspart("powerup_ee_model")) {
    return;
  }

  if(isarray(instance.var_d3160b7951e076d5)) {
    foreach(func in instance.var_d3160b7951e076d5) {
      var_9da5db4cafd64dce = [[func]](einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname);

      if(var_9da5db4cafd64dce) {
        return;
      }
    }
  }

  if(isPlayer(eattacker) && isDefined(instance.s_spawn)) {
    instance notify(#"hash_351715e05372a3f1", eattacker);
  }

  return 0;
}

function private function_563f9699d797327e() {
  self endon(#"death");
  self waittill(#"hash_351715e05372a3f1", eattacker);
  thread function_dfc7b5f6e088c1f1(eattacker);
}

function function_dfc7b5f6e088c1f1(eattacker) {
  self.s_spawn.scriptable = undefined;
  self.s_spawn notify(#"powerup_complete");
  zm_quest::function_6265be8d0549e1b1(#"powerups_ee", getxhash(self.s_spawn.script_noteworthy));
  eattacker thread powerups::function_7275e99e3c9ca9a2(self.s_spawn.script_noteworthy, eattacker.origin, "hidden_ee");
  self setscriptablepartstate("model_health", "off");
  utility::delaycall(1, &freescriptable);
}

function function_8da1b4a054be8d08(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("init_powerups_complete");
  var_cf8178bc59665bb6 = utility::getStructArray("pu_ee_complete_spawn", "targetname");

  if(var_cf8178bc59665bb6[0].script_noteworthy == "fire_sale") {
    var_fe804e5b5b5423c2 = var_cf8178bc59665bb6[0];
    var_1441037fdbe5fd6b = var_cf8178bc59665bb6[1];
  } else {
    var_fe804e5b5b5423c2 = var_cf8178bc59665bb6[1];
    var_1441037fdbe5fd6b = var_cf8178bc59665bb6[0];
  }

  if(!zm_save::function_fcccc3d2a616b1c7() || zm_quest::function_73720cdf21c3cfd7(#"powerups_ee", #"fire_sale")) {
    level thread function_e3380be9df7de254(var_fe804e5b5b5423c2);
  }

  if(!zm_save::function_fcccc3d2a616b1c7() || zm_quest::function_73720cdf21c3cfd7(#"powerups_ee", #"free_perk")) {
    level thread function_d009b81a570f51a1(var_1441037fdbe5fd6b);
  }

  utility::array_wait(var_cf8178bc59665bb6, "powerup_complete");
}

function private function_e3380be9df7de254(var_fe804e5b5b5423c2) {
  var_bf25b635b36775ce = powerups::function_f8915bbacc690486(var_fe804e5b5b5423c2.script_noteworthy);

  if(isDefined(var_bf25b635b36775ce)) {
    scriptable = spawnscriptable(var_bf25b635b36775ce.model + "_ee_scriptable", var_fe804e5b5b5423c2.origin, var_fe804e5b5b5423c2.angles);
    scriptable.s_spawn = var_fe804e5b5b5423c2;
    var_fe804e5b5b5423c2.scriptable = scriptable;
    zm_quest::function_4eefe6de31f5ddab(#"powerups_ee", getxhash(var_fe804e5b5b5423c2.script_noteworthy), 1);
    scriptable thread function_563f9699d797327e();
  }
}

function private function_d009b81a570f51a1(var_1441037fdbe5fd6b) {
  var_62d28a8c426263e5 = powerups::function_f8915bbacc690486(var_1441037fdbe5fd6b.script_noteworthy);

  if(isDefined(var_62d28a8c426263e5)) {
    scriptable = spawnscriptable(var_62d28a8c426263e5.model + "_ee_scriptable", var_1441037fdbe5fd6b.origin, var_1441037fdbe5fd6b.angles);
    scriptable.s_spawn = var_1441037fdbe5fd6b;
    var_1441037fdbe5fd6b.scriptable = scriptable;
    zm_quest::function_4eefe6de31f5ddab(#"powerups_ee", getxhash(var_1441037fdbe5fd6b.script_noteworthy), 1);
    scriptable thread function_563f9699d797327e();
  }
}

function function_976a5928bf74f094(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  if(b_skipped) {
    var_cf8178bc59665bb6 = utility::getStructArray("pu_ee_complete_spawn", "targetname");

    if(var_cf8178bc59665bb6[0].script_noteworthy == "fire_sale") {
      var_e09ce97ccc6f1062 = var_cf8178bc59665bb6[0];
      var_d3da5cb6187f9e43 = var_cf8178bc59665bb6[1];
    } else {
      var_e09ce97ccc6f1062 = var_cf8178bc59665bb6[1];
      var_d3da5cb6187f9e43 = var_cf8178bc59665bb6[0];
    }

    if(isDefined(var_e09ce97ccc6f1062.scriptable) && isPlayer(level.players[0])) {
      var_e09ce97ccc6f1062.scriptable function_dfc7b5f6e088c1f1(level.players[0]);
    }

    if(isDefined(var_d3da5cb6187f9e43.scriptable) && isPlayer(level.players[0])) {
      var_d3da5cb6187f9e43.scriptable function_dfc7b5f6e088c1f1(level.players[0]);
    }
  }
}