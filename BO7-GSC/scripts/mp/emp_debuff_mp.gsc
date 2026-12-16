/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\emp_debuff_mp.gsc
****************************************/

#using script_6995a3eb7d571a9f;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace emp_debuff_mp;

function emp_debuff_init() {
  utility::registersharedfunc(#"emp", #"hash_24292c1f5df2e9dd", &setplayerempimmune);
  utility::registersharedfunc(#"emp", #"hash_1ffae9c7bf3f1bac", &onplayeremped);
  utility::registersharedfunc(#"emp", #"onvehicleemped", &onvehicleemped);
}

function setplayerempimmune(isimmune) {
  if(isimmune) {
    perk::giveperk("specialty_empimmune");
    return;
  }

  perk::removeperk("specialty_empimmune");
}

function onplayeremped(data) {
  if(data.inflictor.var_7563c9e8d353ca9a || data.doscoreevent == 0) {
    return;
  }

  if(data.var_7563c9e8d353ca9a) {
    [[data.var_7563c9e8d353ca9a]](data);
    return;
  }

  attacker = data.attacker;

  if(player_utility::playersareenemies(self, attacker)) {
    attacker thread killstreaks::givescoreforempedplayer();
  }
}

function onvehicleemped(data) {
  if(data.inflictor.var_7563c9e8d353ca9a || data.doscoreevent == 0) {
    return;
  }

  if(data.var_7563c9e8d353ca9a) {
    [[data.var_7563c9e8d353ca9a]](data);
    return;
  }

  attacker = data.attacker;

  if(self.turrets.size > 0) {
    function_cd79c6d9a491a780(data);
  }

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker killstreaks::givescoreforempedvehicle();
    return;
  }

  if(vehicle::is_boss()) {
    attacker killstreaks::givescoreforempedvehicle();
  }
}

function function_cd79c6d9a491a780(data) {
  if(data.inflictor.var_7563c9e8d353ca9a || data.doscoreevent == 0) {
    return;
  }

  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker killstreaks::function_8b448160c6542f37();
  }
}