/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e5d438a96481031.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace vendetta;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_4297f68cc6806962);
}

function function_4297f68cc6806962(params) {
  bundle = level.perkbundles["specialty_vendetta"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_vendetta", &vendetta_set, &vendetta_unset, [], &initvendetta);
  }
}

function vendetta_set() {
  self.var_eba3cdcee01e4ddb = 0;
}

function vendetta_unset() {
  self.var_eba3cdcee01e4ddb = undefined;
}

function initvendetta() {
  level callback::add(#"player_death", &function_297a907f5fda5fd6);
  level callback::add(#"player_spawned", &function_254e929f524b83ea);
  level.var_76a8f2fd66e2cd91 = 1;
}

function private function_297a907f5fda5fd6(params) {
  attacker = params.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  victim = params.victim;

  if(attacker.vendettatarget == victim) {
    attacker thread points::doscoreevent(#"hash_9feecd09d2a04352");
    attacker.vendettatarget = undefined;
  }

  if(!isDefined(victim.perks["specialty_vendetta"])) {
    return;
  }

  if(!victim player_utility::isenemy(attacker)) {
    return;
  }

  if(isDefined(attacker.perks["specialty_perceptive"])) {
    if(victim.vendettatarget == attacker) {
      victim.vendettatarget = undefined;
    }

    return;
  }

  if(!isDefined(attacker.var_eba3cdcee01e4ddb)) {
    attacker.var_eba3cdcee01e4ddb = 0;
  }

  bundle = level.perkbundles["specialty_vendetta"];

  if(attacker.var_eba3cdcee01e4ddb >= (bundle.var_e0c13d5649ad141f ?? 3)) {
    return;
  }

  victim.vendettatarget = attacker;
}

function private function_254e929f524b83ea(params) {
  if(!isDefined(self.perks["specialty_vendetta"])) {
    return;
  }

  vendettaowner = self;
  target = vendettaowner.vendettatarget;

  if(target) {
    target.var_eba3cdcee01e4ddb += 1;
    vendettaowner function_18a3132e09ed114c();
    target thread function_9f23e85751b7ef8d();
    target thread function_ec8ada8ef7dc1309();
  }
}

function private function_18a3132e09ed114c() {
  bundle = level.perkbundles["specialty_vendetta"];
  var_ef1e97ff1a96dfb7 = bundle.var_a1a96e6ad4c09ad1;
  vendettaowner = self;
  vendettaowner.var_d9ee0921d2499a2b = objidpoolmanager::requestobjectiveid(1);
  vendettaowner thread function_3b036b208d965f78(vendettaowner.var_d9ee0921d2499a2b, &"mp_ingame_only/vendetta_perk_target", var_ef1e97ff1a96dfb7);
  vendettaowner thread function_9c5af5ce1bb0869d();
  vendettaowner thread function_a4e931dcdf6df653();
  vendettaowner thread function_7182ee702c8b30ba();
}

function private function_3b036b208d965f78(objid, objlabel, objicon) {
  level endon(#"game_ended");
  target = self.vendettatarget;

  if(!isPlayer(target) || !isalive(target) || !issentient(target)) {
    return;
  }

  vendettaowner = self;
  objective_setbackground(objid, 1);
  objective_setzoffset(objid, 30);
  objective_position(objid, target getEye() + (0, 0, 14));
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, undefined);
  objective_icon(objid, objicon);
  objective_settint(objid, 245, 245, 245);
  objective_setshowdistance(objid, 0);
  objidpoolmanager::function_e4d6a71507372662(objid, 0);
  vendettaowner objidpoolmanager::objective_playermask_single(vendettaowner.var_d9ee0921d2499a2b, vendettaowner);
}

function private function_9f23e85751b7ef8d() {
  self notify(#"hash_5dd4e47b0d1bda1a");
  self endon(#"hash_5dd4e47b0d1bda1a");
  level endon(#"game_ended");
  target = self;

  if(!target) {
    return;
  }

  if(target getclientomnvar("ui_perceptive")) {
    return;
  }

  target setclientomnvar("ui_perceptive", 1);
  target setclientomnvar("ui_perceptive_indicator", 2);
}

function private function_ec8ada8ef7dc1309() {
  self notify(#"hash_243324f8d8e0a678");
  self endon(#"hash_243324f8d8e0a678");
  target = self;
  level endon(#"game_ended");

  while(target && target.var_eba3cdcee01e4ddb) {
    waitframe();
  }

  if(target) {
    target function_3e42c1af36c02aa2();
  }
}

function private function_3e42c1af36c02aa2() {
  if(!self getclientomnvar("ui_perceptive")) {
    return;
  }

  self setclientomnvar("ui_perceptive", 0);
  self setclientomnvar("ui_perceptive_indicator", 0);
}

function private function_7182ee702c8b30ba() {
  vendettaowner = self;
  target = vendettaowner.vendettatarget;
  level utility::waittill_any_ents(target, "death", target, "disconnect");

  if(target) {
    target.var_eba3cdcee01e4ddb = 0;
  }

  vendettaowner function_ecf568642b42b0d5();
}

function private function_a4e931dcdf6df653() {
  self notify(#"hash_ec6c57e0710fa3cb");
  self endon(#"hash_ec6c57e0710fa3cb");
  vendettaowner = self;
  target = vendettaowner.vendettatarget;
  target endon(#"death");
  target endon(#"disconnect");
  bundle = level.perkbundles["specialty_vendetta"];
  duration = bundle.var_ad784aa585f8e45e ?? 9;
  msg = level utility::waittill_any_ents_or_timeout_return(duration, vendettaowner, "death", vendettaowner, "disconnect");

  if(target.var_eba3cdcee01e4ddb) {
    target.var_eba3cdcee01e4ddb -= 1;
  }

  if(vendettaowner) {
    vendettaowner.var_d60e459a1a32188f = vendettaowner.vendettatarget;
    vendettaowner.vendettatarget = undefined;
    vendettaowner.var_f70fa0618b1b1559 = gettime();
    vendettaowner function_ecf568642b42b0d5();
  }
}

function private function_ecf568642b42b0d5() {
  vendettaowner = self;

  if(vendettaowner.var_d9ee0921d2499a2b) {
    objective_delete(vendettaowner.var_d9ee0921d2499a2b);
    objidpoolmanager::returnobjectiveid(vendettaowner.var_d9ee0921d2499a2b);
  }

  if(vendettaowner) {
    vendettaowner.var_d9ee0921d2499a2b = undefined;
  }
}

function private function_9c5af5ce1bb0869d() {
  self notify(#"hash_8a56557d5b518a4");
  self endon(#"hash_8a56557d5b518a4");
  vendettaowner = self;
  target = vendettaowner.vendettatarget;
  bundle = level.perkbundles["specialty_vendetta"];
  interval = bundle.var_a76ac7bd84f031d6 ?? 1.5;

  while(isDefined(vendettaowner) && isDefined(vendettaowner.var_d9ee0921d2499a2b) && isDefined(target)) {
    if(!isPlayer(target) || !isalive(target) || !issentient(target)) {
      return;
    }

    if(!target utility::isusingremote()) {
      objidpoolmanager::update_objective_position(vendettaowner.var_d9ee0921d2499a2b, target getEye() + (0, 0, 14));
      objective_ping(vendettaowner.var_d9ee0921d2499a2b);
    }

    wait interval;
  }
}