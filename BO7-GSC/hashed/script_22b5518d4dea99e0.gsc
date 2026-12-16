/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22b5518d4dea99e0.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_734dce84c468439b;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\escort_horde_abilities;
#using scripts\mp\hud_util;

#namespace namespace_e1bdb0f108987648;

function function_cd777845c2baaf18() {
  var_d2ed5ad2291a9ace = level.var_4479e9972597d33.var_1eaef6af3ddd0b92;
  escort_horde_abilities::addpowerbutton(level.var_4479e9972597d33.zombie, "shout", "+frag", &function_3aa50e36094f7a2a, 0, undefined, undefined, undefined, &"hash_462acc9f5ed15a5f", undefined, var_d2ed5ad2291a9ace, "shoutStatus", "shoutProgress");
}

function function_3aa50e36094f7a2a(powerstruct, powerref) {
  zombie = self;

  if(!isDefined(zombie)) {
    return;
  }

  zombie.var_eee053c8f4042fe6 = undefined;

  if(!zombie function_37299b65091c804()) {
    zombie escort_horde_abilities::function_22b061104142a21e();
    zombie escort_horde_abilities::function_37287d7567e2a847(zombie.var_eee053c8f4042fe6);
    zombie thread escort_horde_abilities::function_689938e798c377b5(powerstruct, powerref);
    return;
  }

  if(zombie weapon::grenadeinpullback()) {
    zombie canceloffhands();
  }

  zombie thread function_307e8b021dbec2b9(powerstruct, powerref);
  zombie thread function_e28b91aa73e58621(powerstruct, powerref);
  zombie thread function_d0690a30b0732d7();
}

function function_37299b65091c804() {
  zombie = self;

  if(!isDefined(zombie) || !zombie game_utility_mp::ismutationgamemodezombie()) {
    return false;
  }

  if(zombie isswimunderwater()) {
    zombie.var_eee053c8f4042fe6 = "MP_BR_INGAME/ZMB_SHOUT_ERROR_UNDERWATER";
    return false;
  }

  if(zombie isonladder()) {
    zombie.var_eee053c8f4042fe6 = "MP_BR_INGAME/ZMB_SHOUT_ERROR_LADDER";
    return false;
  }

  return true;
}

function function_e28b91aa73e58621(powerstruct, powerref) {
  zombie = self;

  if(!isPlayer(zombie)) {
    return;
  }

  zombie endon(#"death");
  zombie endon(#"disconnect");
  zombie endon(#"zombie_unset");
  level endon(#"game_ended");
  zombie.shouting = 1;

  if(isDefined(powerstruct.powers[powerref].statusupdate)) {
    escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].statusupdate, 4);
  }

  self setscriptablepartstate("zombieRageVfx", "fx_start", 0);
  wait level.var_4479e9972597d33.var_1eaef6af3ddd0b92;
  zombie.shouting = 0;
  zombie notify(#"hash_42b50acb9b4a25fa");
  zombie.buffed = 1;
  zombie thread function_7b626f8ddbca1005();
  self setscriptablepartstate("zombieBuffVfx", "on", 0);
  wait level.var_4479e9972597d33.var_16c64f75da8b736c;
  self setscriptablepartstate("zombieBuffVfx", "off", 0);
  self setscriptablepartstate("zombieRageVfx", "fx_end", 0);

  if(isDefined(powerstruct.powers[powerref].statusupdate)) {
    escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].statusupdate, 1);
  }

  zombie.movespeedscaler = 1;

  if(zombie common::function_8ff835bf23198a0("moveSpeedScaler")) {
    zombie common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  zombie setmovespeedscale(zombie.movespeedscaler);
  zombie setswimspeedscale(zombie.movespeedscaler);
  zombie.buffed = 0;
  zombie notify(#"hash_16accd74812034f0");
}

function function_7b626f8ddbca1005() {
  zombie = self;
  zombie endon(#"death");
  zombie endon(#"disconnect");
  zombie endon(#"zombie_unset");
  zombie endon(#"hash_16accd74812034f0");
  level endon(#"game_ended");

  if(!isDefined(zombie) || !zombie game_utility_mp::ismutationgamemodezombie()) {
    return;
  }

  zombie setswimspeedscale(level.var_4479e9972597d33.var_36d899986585686f);

  while(true) {
    zombie.movespeedscaler = zombie function_7ad3d25412dd3e11();

    if(zombie.movespeedscaler > 0) {
      zombie common::function_a0f5c85d465c5f0a("moveSpeedScaler", zombie.movespeedscaler - 1);
      zombie setmovespeedscale(zombie.movespeedscaler);
    }

    waitframe();
  }
}

function function_7ad3d25412dd3e11() {
  zombie = self;

  if(!isDefined(zombie) || !zombie game_utility_mp::ismutationgamemodezombie()) {
    return;
  }

  if(zombie isswimming()) {
    return;
  }

  if(zombie issprintsliding()) {
    return level.var_4479e9972597d33.var_947af16d87b33e88;
  }

  return level.var_4479e9972597d33.var_f25225a855293950;
}

function function_99eb2d5c0bcb928a(time) {
  if(isDefined(time)) {
    wait time;
  }

  self enableplayerbreathsystem(1);
}

function function_307e8b021dbec2b9(powerstruct, powerref) {
  if(level.var_4479e9972597d33.hudserver) {
    self.powershud[powerref].barelem hud_util::updatebar(1, 0);
  } else {
    self.powershud[powerref].frac = 1;
  }

  thread escort_horde_abilities::playerpowerstartcooldown(powerstruct, powerref);
}

function function_fc58af0f234f72ec(powerstruct, powerref) {
  self notify(#"playerzombiegasorshout");
}

function function_d0690a30b0732d7() {
  zombie = self;
  zombie endon(#"hash_16accd74812034f0");
  utility::waittill_any_ents(zombie, "death", zombie, "disconnect", level, "game_ended", zombie, "zombie_unset");

  if(!isDefined(zombie)) {
    return;
  }

  if(zombie.shouting) {
    stopFXOnTag(level._effect["zombie_shout"], zombie, "j_head");
    stopFXOnTag(level._effect["zombie_shout_shockwaves"], zombie, "tag_origin");

    if(zombie isgestureplaying("ges_zombie_shout")) {
      zombie stopgestureviewmodel("ges_zombie_shout");
    }
  }

  if(zombie.buffed) {
    zombie setscriptablepartstate("zombieBuffVfx", "off", 0);
    zombie setscriptablepartstate("zombieRageVfx", "off", 0);
    zombie.movespeedscaler = 1;

    if(zombie common::function_8ff835bf23198a0("moveSpeedScaler")) {
      zombie common::function_d85a92c557ea5a52("moveSpeedScaler");
    }

    zombie setmovespeedscale(zombie.movespeedscaler);
  }

  zombie.shouting = 0;
  zombie.buffed = 0;
}