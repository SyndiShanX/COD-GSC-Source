/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_558518eba9c11afd.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;

#namespace specialty_ping_enemy_on_spawn;

function autoexec main() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_ping_enemy_on_spawn", &function_ae0970e964f19c5e, &function_7240c4d084011383, [], &function_f0052d4c28c8b211);
  }
}

function function_f0052d4c28c8b211() {
  callback::add(#"player_spawned", &onplayerspawned);
}

function private function_ae0970e964f19c5e() {
  bundle = self.var_9842326056fd7207 ?? level.perkbundles["specialty_ping_enemy_on_spawn"];

  if(!bundle) {
    return;
  }

  self.var_c4732c27a3dc4fc6 = {
    #var_fe58e6b9af6beddf: bundle.var_12d9a45a90683cf ?? 3, #var_e5d697c1330f0cc9: bundle.var_226aa1f3d6fb0059 ?? 5, #var_9bd13f5b0635a5a4: bundle.var_918c1e8e77a8804c ?? 5000, #var_bfa44977e94ae199: bundle.var_e0404199b8098881 ?? 15
  };
}

function private function_7240c4d084011383() {
  self.var_c4732c27a3dc4fc6 = undefined;
}

function onplayerspawned(params) {
  if(!isDefined(self.perks["specialty_ping_enemy_on_spawn"])) {
    return;
  }

  thread function_38317f3ce21c18d8(0.2);
}

function private function_38317f3ce21c18d8(delay) {
  self notify(#"hash_851e58341c7c8497");
  self endon(#"hash_851e58341c7c8497");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_bd17c7edd0822f5d = self;

  if(delay > 0) {
    wait delay;
  }

  if(!isPlayer(var_bd17c7edd0822f5d)) {
    return;
  }

  var_51c7610d3b8a2032 = var_bd17c7edd0822f5d function_f2ba1de3bcce7175();

  if(!isDefined(var_51c7610d3b8a2032)) {
    return;
  }

  function_686709f541a3aad7(self, var_51c7610d3b8a2032);
}

function function_ac09a058df12066d(weaponobj, attacker, inflictor, meansofdeath) {
  victim = self;

  if(!player_utility::playersareenemies(victim, attacker)) {
    return false;
  }

  var_479df90b918cb380 = attacker.var_c4732c27a3dc4fc6.var_479df90b918cb380 ?? -1;

  if(var_479df90b918cb380 > 0) {
    var_80af201340498a0f = gettime() / 1000 - var_479df90b918cb380;

    if(var_80af201340498a0f < attacker.var_c4732c27a3dc4fc6.var_e5d697c1330f0cc9) {
      return false;
    }
  }

  return true;
}

function private function_f2ba1de3bcce7175() {
  var_bd17c7edd0822f5d = self;

  if(!var_bd17c7edd0822f5d.var_c4732c27a3dc4fc6) {
    return;
  }

  if(level.teambased) {
    var_be97f42abdee91d5 = team_utility::getotherteam(var_bd17c7edd0822f5d.team);
  } else {
    var_be97f42abdee91d5 = undefined;
  }

  var_cba238c931080ae0 = player_utility::script_getplayersinradius(var_bd17c7edd0822f5d.origin, var_bd17c7edd0822f5d.var_c4732c27a3dc4fc6.var_9bd13f5b0635a5a4, var_be97f42abdee91d5);
  var_b675f3ab0e91f5e6 = var_bd17c7edd0822f5d utility::function_5fdf0884f9b2d470(var_cba238c931080ae0, &function_7a4b1a6e8244b540);

  if((var_b675f3ab0e91f5e6.size ?? 0) <= 0) {
    return;
  }

  if(var_b675f3ab0e91f5e6.size == 1) {
    return var_b675f3ab0e91f5e6[0];
  }

  [var_deafd51c13ce1bf1] = sortbydistance(var_b675f3ab0e91f5e6, var_bd17c7edd0822f5d.origin);
  return var_deafd51c13ce1bf1;
}

function private function_7a4b1a6e8244b540(var_51c7610d3b8a2032) {
  if(!player::isreallyalive(var_51c7610d3b8a2032)) {
    return false;
  }

  if(var_51c7610d3b8a2032 isplayerghost()) {
    return false;
  }

  if(var_51c7610d3b8a2032 == self) {
    return false;
  }

  if(var_51c7610d3b8a2032.team == self.team) {
    return false;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"jamming_system"][#"hash_f3a152be2dbc14b9"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    var_626a13847dde2fa9 = var_51c7610d3b8a2032[[var_32dbca3143d9c4a5]]();
  } else {
    var_626a13847dde2fa9 = 0;
  }

  if(var_626a13847dde2fa9) {
    return false;
  }

  return true;
}

function private function_91ccda3cee679184(attacker, var_51c7610d3b8a2032) {
  self notify(#"hash_9e9612528bd1d335");
  self endon(#"hash_9e9612528bd1d335");
  var_51c7610d3b8a2032 endon(#"death");
  var_51c7610d3b8a2032 endon(#"disconnect");
  endtime = gettime() + attacker.var_c4732c27a3dc4fc6.var_fe58e6b9af6beddf * 1000;

  while(gettime() < endtime) {
    if(!(isDefined(attacker.origin) && isDefined(var_51c7610d3b8a2032.origin))) {
      return;
    }

    var_2c6ef5693d530d6 = utility::flatten_vector(var_51c7610d3b8a2032.origin - attacker.origin);
    playerforward = utility::flatten_vector(anglesToForward(attacker.angles));
    angle = angleclamp(math::anglebetweenvectorssigned(playerforward, var_2c6ef5693d530d6, (0, 0, 1)));
    angle = angleclamp(angle + 22.5);
    var_838ee5ff14d1781c = int(floor(angle / 45)) + 1;
    attacker setclientomnvar("ui_hunter_instinct_minimap_section", var_838ee5ff14d1781c);
    waitframe();
  }
}

function private function_686709f541a3aad7(attacker, var_51c7610d3b8a2032) {
  if(!isDefined(attacker.var_c4732c27a3dc4fc6)) {
    return;
  }

  var_51c7610d3b8a2032 endon(#"disconnect");
  attacker thread function_91ccda3cee679184(attacker, var_51c7610d3b8a2032);
  attacker function_1fca3a43aa63c0bc(var_51c7610d3b8a2032);
  attacker.var_c4732c27a3dc4fc6.var_479df90b918cb380 = gettime() / 1000;
  attackerentnum = attacker.entnum ?? utility::get_entity_number(attacker);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"perceptive"][#"incrementcount"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    var_51c7610d3b8a2032[[var_32dbca3143d9c4a5]](attackerentnum);
  }

  var_51c7610d3b8a2032 utility::waittill_any_timeout(attacker.var_c4732c27a3dc4fc6.var_fe58e6b9af6beddf, "death");
  attacker setclientomnvar("ui_hunter_instinct_minimap_section", 0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"perceptive"][#"decrementcount"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    var_51c7610d3b8a2032[[var_32dbca3143d9c4a5]](attackerentnum);
  }
}