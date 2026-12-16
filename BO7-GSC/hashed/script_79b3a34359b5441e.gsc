/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79b3a34359b5441e.gsc
**********************************************/

#using scripts\mp\utility\callback_group.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace gun_shield;

function init() {
  if(level.gamemodebundle.var_e48b8277af5ed4c6 && function_4042d2fbe6237835(#"hash_3d32c35e8ac8445e")) {
    level.gamemodebundle.var_e48b8277af5ed4c6 = 0;
  }

  if(!level.gamemodebundle.var_e48b8277af5ed4c6) {
    return;
  }

  function_ae3f61230ba94d1("gunShield_le");
  function_ae3f61230ba94d1("gunShield_ri");
  level.onweapondropcreated callback_group::callback_subscribe(&function_5d3b296d069a2c39, level);
  level.onweapondroppickedup callback_group::callback_subscribe(&function_3fbfbbe598a58956, level);
  level callback::add(#"player_death", &function_fdded5931503737d);
  level callback::add(#"hash_d9bade91bf637702", &function_fdded5931503737d);
  level callback::add(#"player_weapon_change", &function_5ebbb1f91e2134c2);
}

function private function_ae3f61230ba94d1(partname) {
  if(!isDefined(level.var_24bc17eff58aa2df)) {
    level.var_24bc17eff58aa2df = spawnStruct();
  }

  if(!isDefined(level.var_24bc17eff58aa2df.partdata)) {
    level.var_24bc17eff58aa2df.partdata = [];
  }

  statearr = [];
  statearr[0] = function_c37d0cafdf9dcf86(partname, "new", 0);
  statearr[1] = function_c37d0cafdf9dcf86(partname, "med_dmg", 50);
  statearr[2] = function_c37d0cafdf9dcf86(partname, "destroyed", 100);
  level.var_24bc17eff58aa2df.partdata[partname] = statearr;
}

function private function_c37d0cafdf9dcf86(partname, statename, damagethreshold) {
  struct = spawnStruct();
  struct.scriptablestatename = statename;
  struct.damagethreshold = damagethreshold;
  return struct;
}

function private function_e539b145986ad48f() {
  return self.var_d75e248ea30872bf;
}

function function_5ebbb1f91e2134c2(params) {
  if(isDefined(params.lastweapon) && function_54c8ea2c3ac8673d(params.lastweapon)) {
    function_1ef8fc6af93aa30f();
  }

  if(isDefined(params.weapon) && function_54c8ea2c3ac8673d(params.weapon)) {
    function_57d8913f045a2fa6(params.weapon);
  }
}

function private function_57d8913f045a2fa6(objweapon) {
  if(!level.gamemodebundle.var_e48b8277af5ed4c6) {
    return;
  }

  if(!isDefined(self.var_2add38b6cc4ee67e)) {
    self.var_2add38b6cc4ee67e = [];
  }

  if(self isalternatemode(objweapon, 1, 0)) {
    objweapon = objweapon getnoaltweapon();
  }

  var_d75e248ea30872bf = function_94a870e0327f1476(objweapon);

  if(!isDefined(var_d75e248ea30872bf)) {
    var_d75e248ea30872bf = function_80d1036055e876ef(objweapon);
    newarray = [];
    newarray[newarray.size] = var_d75e248ea30872bf;

    foreach(data in self.var_2add38b6cc4ee67e) {
      foreach(weapon in self.primaryweapons) {
        if(data.weapon == weapon) {
          newarray[newarray.size] = data;
        }
      }
    }

    self.var_2add38b6cc4ee67e = newarray;
  }

  self.var_d75e248ea30872bf = var_d75e248ea30872bf;
  self setscriptablepartstate("gunShield_le", var_d75e248ea30872bf.parts["gunShield_le"].state, 0);
  self setscriptablepartstate("gunShield_ri", var_d75e248ea30872bf.parts["gunShield_ri"].state, 0);
  thread function_2ef69112ff392bf4();
}

function private function_1ef8fc6af93aa30f() {
  self.var_d75e248ea30872bf = undefined;
}

function private function_54c8ea2c3ac8673d(objweapon) {
  return getweaponhasperk(objweapon, "specialty_gunshield");
}

function private function_94a870e0327f1476(objweapon) {
  for(i = 0; i < self.var_2add38b6cc4ee67e.size; i++) {
    if(self.var_2add38b6cc4ee67e[i].weapon == objweapon) {
      return self.var_2add38b6cc4ee67e[i];
    }
  }
}

function function_fdded5931503737d(params) {
  self.var_2add38b6cc4ee67e = undefined;
  self.var_d75e248ea30872bf = undefined;
}

function private function_e14340502c29acc0(objweapon) {
  newarray = [];

  for(i = 0; i < self.var_2add38b6cc4ee67e.size; i++) {
    if(self.var_2add38b6cc4ee67e[i].weapon != objweapon) {
      newarray[newarray.size] = self.var_2add38b6cc4ee67e[i];
    }
  }

  self.var_2add38b6cc4ee67e = newarray;
}

function private function_80d1036055e876ef(weapon) {
  var_94e4511cea1840bd = spawnStruct();
  var_94e4511cea1840bd.parts = [];
  var_94e4511cea1840bd.parts["gunShield_le"] = function_b6dc9bc5c34be6aa("gunShield_le");
  var_94e4511cea1840bd.parts["gunShield_ri"] = function_b6dc9bc5c34be6aa("gunShield_ri");
  var_94e4511cea1840bd.weapon = weapon;
  return var_94e4511cea1840bd;
}

function private function_b6dc9bc5c34be6aa(partname) {
  partdata = spawnStruct();
  partdata.health = 300;
  partdata.state = "new";
  self setscriptablepartstate(partname, "new", 0);
  return partdata;
}

function function_3fbfbbe598a58956(weaponentity, var_5b2075a06ef16da1, weaponobj) {
  if(!isDefined(weaponentity.var_94e4511cea1840bd)) {
    return;
  }

  var_94e4511cea1840bd = weaponentity.var_94e4511cea1840bd;

  if(isDefined(var_5b2075a06ef16da1.var_2add38b6cc4ee67e)) {
    var_5b2075a06ef16da1.var_2add38b6cc4ee67e[var_5b2075a06ef16da1.var_2add38b6cc4ee67e.size] = var_94e4511cea1840bd;
    return;
  }

  var_5b2075a06ef16da1.var_2add38b6cc4ee67e = [];
  var_5b2075a06ef16da1.var_2add38b6cc4ee67e[0] = var_94e4511cea1840bd;
}

function function_5d3b296d069a2c39(weaponentity, droppingplayer, weaponobj) {
  if(!(isDefined(weaponentity) && isDefined(droppingplayer))) {
    return;
  }

  var_94e4511cea1840bd = droppingplayer function_94a870e0327f1476(weaponobj);

  if(!isDefined(var_94e4511cea1840bd)) {
    return;
  }

  weaponentity setscriptablepartstate("gunShield_le", var_94e4511cea1840bd.parts["gunShield_le"].state, 0);
  weaponentity setscriptablepartstate("gunShield_ri", var_94e4511cea1840bd.parts["gunShield_ri"].state, 0);
  weaponentity.var_94e4511cea1840bd = var_94e4511cea1840bd;
  droppingplayer function_e14340502c29acc0(weaponobj);
}

function gunshield_ondamage(var_b2e625e39c968112, idamage, bonename, eattacker) {
  var_94e4511cea1840bd = function_e539b145986ad48f();

  if(!isDefined(var_94e4511cea1840bd)) {
    return;
  }

  if(var_b2e625e39c968112.isdestroyed) {
    return;
  }

  if(getdvarint(@ "hash_6ce346498d3080e2", 0)) {
    var_94e4511cea1840bd.parts["gunShield_le"].health = var_94e4511cea1840bd.parts["gunShield_le"].health - idamage;
    var_94e4511cea1840bd.parts["gunShield_ri"].health = var_94e4511cea1840bd.parts["gunShield_ri"].health - idamage;
    function_7751a8f12595b6ca(var_b2e625e39c968112, "gunShield_le", var_94e4511cea1840bd);
    function_7751a8f12595b6ca(var_b2e625e39c968112, "gunShield_ri", var_94e4511cea1840bd);
    return;
  }

  part = function_f1ecc5aacf7b6608(bonename);
  var_94e4511cea1840bd.parts[part].health -= idamage;
  function_7751a8f12595b6ca(var_b2e625e39c968112, part, var_94e4511cea1840bd);
}

function private function_f1ecc5aacf7b6608(bonenamehash) {
  partname = "";

  switch (bonenamehash) {
    case #"tag_shield_le":
      partname = "gunShield_le";
      break;
    case #"tag_shield_le_new":
      partname = "gunShield_le";
      break;
    case #"tag_shield_le_dmg":
      partname = "gunShield_le";
      break;
    case #"tag_shield_ri":
      partname = "gunShield_ri";
      break;
    case #"tag_shield_ri_new":
      partname = "gunShield_ri";
      break;
    case #"tag_shield_ri_dmg":
      partname = "gunShield_ri";
      break;
  }

  return partname;
}

function private function_7751a8f12595b6ca(var_b2e625e39c968112, partname, var_94e4511cea1840bd) {
  damagetaken = 300 - var_94e4511cea1840bd.parts[partname].health;
  damagestates = level.var_24bc17eff58aa2df.partdata[partname];
  assert(isDefined(damagestates), "<dev string:x24>");
  scriptablestatename = "";

  foreach(state in damagestates) {
    if(damagetaken >= state.damagethreshold) {
      scriptablestatename = state.scriptablestatename;
    }
  }

  if(scriptablestatename != "" && scriptablestatename != var_94e4511cea1840bd.parts[partname].state) {
    var_b2e625e39c968112 setscriptablepartstate(partname, scriptablestatename, 0);
    var_94e4511cea1840bd.parts[partname].state = scriptablestatename;
  }
}

function private function_bcca683c66e7e140(eattacker) {
  class = weaponclass(eattacker getcurrentweapon());
  flinch = 0;

  switch (class) {
    case #"hash_8cdaf2e4ecfe5b51":
      flinch = 0.4;
      break;
    case #"hash_719417cb1de832b6":
      flinch = 0.1;
      break;
    case #"hash_900cb96c552c5e8e":
      flinch = 0.1;
      break;
    case #"hash_690c0d6a821b42e":
      flinch = 0.5;
      break;
    case #"hash_fa24dff6bd60a12d":
      flinch = 0.5;
      break;
    case #"hash_6191aaef9f922f96":
      flinch = 0.8;
      break;
  }

  self viewkick(0, self.origin);
  self earthquakeforplayer(0.04, 0.1, self.origin, 10);
}

function private function_2ef69112ff392bf4() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"weapon_change");

  while(true) {
    self waittill(#"weapon_switch_started");
    childthread function_246f62c0a92ea3c3();
    self setscriptablepartstate("gunShield_le", "stowed", 0);
    self setscriptablepartstate("gunShield_ri", "stowed", 0);
  }
}

function function_246f62c0a92ea3c3() {
  self notify("5749ab4eefffbb9a");
  self endon("5749ab4eefffbb9a");

  while(true) {
    utility::waittill_any("weapon_switch_canceled", "grenade_pullback", "offhand_pullback", "grenade_fire", "offhand_fired");
    self setscriptablepartstate("gunShield_le", self.var_d75e248ea30872bf.parts["gunShield_le"].state, 0);
    self setscriptablepartstate("gunShield_ri", self.var_d75e248ea30872bf.parts["gunShield_ri"].state, 0);
  }
}