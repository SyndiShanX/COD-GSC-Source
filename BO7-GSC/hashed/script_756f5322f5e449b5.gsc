/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_756f5322f5e449b5.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_239a365a92ee4476;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using script_32d93a194074fa6a;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_6395e6ab2f9d20a6;
#using script_6981400abfcd765c;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_d661692006989e6;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item_redeploy_token;

#namespace br_gametype_highoctane;

function private autoexec __init__system__() {
  system::register(#"hash_8583453dd41873b7", #"br_ftue", undefined, &function_29927148bcf75a3e);
}

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
  common_kiosk::function_f687bd211d712b96();
}

function init() {
  level.var_4173a52de3841013 = spawnStruct();
  level.var_4173a52de3841013.disabled = 0;
  level.var_4173a52de3841013.end_circle = getdvarint(@ "hash_98c61313bf26418f", 8);
  level.var_4173a52de3841013.respawn_delay = getdvarfloat(@ "hash_1a009f312c991e57", 10);
  level.var_4173a52de3841013.var_4f8c245d2a3f5a74 = getdvarint(@ "hash_b65cceb61432621f", 3);
  utility::registersharedfunc(#"gametype", #"hash_c58d6a4317d0041e", &playerdropplunderondeath);
  utility::registersharedfunc(#"gametype", #"circletimer", &circletimer);
  utility::registersharedfunc(#"gametype", #"postplunder", &postplunder);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &markplayeraseliminatedonkilled);
  utility::registersharedfunc(#"gametype", #"playergulagautowinwait", &playergulagautowinwait);
  utility::registersharedfunc(#"gametype", #"triggerrespawnoverlay", &triggerrespawnoverlay);
  audio_utility::snd_transient_load("scriptables_brloot_buystation");
  level callback::add("currency_add", &postplunder);
  level callback::add("currency_sub", &postplunder);
  level callback::add("currency_set", &postplunder);
  level callback::add(#"hash_bc53f926031ea3f6", &function_d6cc5a041384d57d);
  level callback::add(#"hash_dd3cc659d7255154", &function_d6cc5a041384d57d);
  level callback::add(#"loadout_given", &function_9cd6f2e7c37b4eea);
  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"hash_856067c342f8f1a5");
  br_gametypes::disablefeature(#"hash_b371d9c9c0a6f2f3");
  thread initcallbacks();
  level.var_557ca452c24fc971 = &function_c3fb035e70701242;
}

function initcallbacks() {
  callback::add(#"player_spawned", &onplayerspawned);
}

function onplayerspawned(params) {
  updaterespawnstatus();
}

function playercanbuyrespawn() {
  if(!isDefined(level.var_4173a52de3841013.cost)) {
    level.var_4173a52de3841013.cost = common_kiosk::function_a1c1cc5cf66f2de9("teamrevive").cost;
  }

  return level.br_prematchstarted && !self.br_iseliminated && !level.var_4173a52de3841013.disabled && self.plundercount >= level.var_4173a52de3841013.cost;
}

function playerdropplunderondeath(dropstruct, attacker) {
  if(self.respawningfromtoken) {
    item_currency::remove_currency({
      #count: level.var_4173a52de3841013.cost
    });
  }

  return false;
}

function circletimer(circleindex) {
  endcircle = level.var_4173a52de3841013.end_circle;

  if(!level.var_4173a52de3841013.disabled && circleindex >= endcircle) {
    level.var_4173a52de3841013.disabled = 1;
  }

  return false;
}

function postplunder(data) {
  skipsplash = 0;

  if(isDefined(data)) {
    skipsplash = data.skipsplash || self.health <= 0;
  }

  updaterespawnstatus(skipsplash);
}

function updaterespawnstatus(skipsplash) {
  if(playercanbuyrespawn()) {
    if(!br_public::hasrespawntoken()) {
      br_pickups::addrespawntoken(1);

      if(!skipsplash) {
        thread hud_message::showsplash("br_highoctane_respawn_token_granted");
      }
    }

    return;
  }

  if(br_public::hasrespawntoken()) {
    namespace_2afd1329f38a0c5e::function_16ab0a48337237ef();

    if(!skipsplash) {
      thread hud_message::showsplash("br_highoctane_respawn_token_lost");
    }
  }
}

function function_4b384aa96f4ef0c2() {
  self playlocalsound("uin_cer_mp_splash_high_octane");
  wait 5;

  if(br_public::hasrespawntoken()) {
    hud_message::showsplash("br_highoctane_respawn_token_granted");
    return;
  }

  hud_message::showsplash("br_highoctane_respawn_token_lost");
}

function function_78c98827d248f06b(timer) {
  br_gametype_resurgence::function_12b97810099f2b4d();
  br_gametype_resurgence::function_6f6222b4837d3c31(timer);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);

  while(timer > 0) {
    if(isalive(self)) {
      timer = 0;
    } else {
      br_gametype_resurgence::function_6f6222b4837d3c31(timer);
    }

    wait 1;
    timer--;
  }

  br_gametype_resurgence::function_e9f3e6b5a7d226b0();
  br_gametype_resurgence::function_6f6222b4837d3c31(0);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);
  self setclientomnvar("ui_br_highoctane_respawn_state", 0);
}

function showrespawntimer(timer) {
  waittillframeend();
  lower_message::setlowermessageomnvar("waiting_to_spawn", int(gettime() + timer * 1000));
  br_gulag::setplayeringulagjailextrainfo(1);
  hiderespawntimer(timer);
}

function hiderespawntimer(waittime) {
  self endon(#"disconnect");

  if(isDefined(waittime)) {
    wait waittime;
  }

  self notify(#"hash_9a942932a413f280");
  br_gulag::setplayeringulagjailextrainfo(0);
  lower_message::setlowermessageomnvar("clear_lower_msg");
}

function getsetplundercountdatanosplash() {
  data = spawnStruct();
  data.skipsplash = 1;
  return data;
}

function markplayeraseliminatedonkilled() {
  return false;
}

function function_c3fb035e70701242(victim) {
  self notify(#"hash_a74609f4c9679173");
  self endon(#"hash_a74609f4c9679173");
  self endon(#"disconnect");

  if(level.var_4173a52de3841013.respawn_delay) {
    respawndelay = level.var_4173a52de3841013.respawn_delay;
    thread function_672a9eb1f3d7bea5(victim);
    showrespawntimer(respawndelay);
  }
}

function function_672a9eb1f3d7bea5(victim) {
  self endon(#"hash_a74609f4c9679173");
  self endon(#"disconnect");
  victim endon(#"spawned_player");
  self endon(#"hash_9a942932a413f280");
  victim waittill(#"disconnect");
  thread hiderespawntimer();
}

function playergulagautowinwait(sponsor, tokenused) {
  if(!isDefined(sponsor)) {
    if(level.var_4173a52de3841013.respawn_delay) {
      respawndelay = level.var_4173a52de3841013.respawn_delay;
      thread showrespawntimer(respawndelay);
      self.respawndelay = respawndelay;
      wait respawndelay;
      self.respawndelay = 0;
      thread function_4b384aa96f4ef0c2();
      return true;
    }
  }

  return false;
}

function triggerrespawnoverlay(overlaytype) {
  return true;
}

function function_d6cc5a041384d57d(params) {
  if(level.var_4173a52de3841013.var_4f8c245d2a3f5a74 > 0) {
    params.struct.loadoutequipmentsecondary = "equip_grappling_hook";
  }
}

function function_9cd6f2e7c37b4eea(params) {
  if(level.var_4173a52de3841013.var_4f8c245d2a3f5a74 > 0) {
    equipment_mp::setequipmentammo("equip_grappling_hook", level.var_4173a52de3841013.var_4f8c245d2a3f5a74);
  }
}

function private function_29927148bcf75a3e() {
  if(!ftue_progress::ftue_enabled() || !level.var_4173a52de3841013) {
    return;
  }

  namespace_44e8cefed76aa88e::function_feeeaf4be5bd0641(&function_5a7a3a02a258055f);
}

function private function_5a7a3a02a258055f() {
  ftue_tip::function_d454ba9425f5164c(59, "highoctaneBuystation", &function_e10b709cfe9ed80);
  ftue_tip::function_d454ba9425f5164c(60, "highoctaneAutoBuyback", &function_11b263c092b53a4c);
}

function private function_e10b709cfe9ed80(params) {
  return self isonground();
}

function private function_11b263c092b53a4c(params) {
  return self isonground();
}