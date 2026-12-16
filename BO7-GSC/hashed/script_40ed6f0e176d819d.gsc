/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40ed6f0e176d819d.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\utility\game;
#using scripts\mp\utility\game_utility;

#namespace namespace_9d055687ffe7a8f4;

function function_ab5801f54c55eee8(var_c726feff36c500a2) {
  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return 0;
  }

  if(isint(var_c726feff36c500a2)) {
    return (var_c726feff36c500a2 &level.var_bd8514fd3f70e2f1);
  }

  if(isarray(var_c726feff36c500a2)) {
    assertmsg("<dev string:x24>");

    switch (level.var_bd8514fd3f70e2f1) {
      case 2:
        var_85573c86aec4cca2 = #"br";
        break;
      case 8:
        var_85573c86aec4cca2 = #"ob";
        break;
      case 1:
        var_85573c86aec4cca2 = #"mp";
        break;
      case 4:
        var_85573c86aec4cca2 = #"zm";
        break;
    }

    return arraycontains(var_c726feff36c500a2, var_85573c86aec4cca2);
  }

  assert(!isDefined(var_c726feff36c500a2), "<dev string:x61>");
  return 0;
}

function function_9f6656b47d8779ee() {
  if(getdvarint(@ "hash_2c0a995859575abf", 1) == 0) {
    return false;
  }

  if(utility::issp()) {
    return false;
  }

  if(level.istrainingcourse) {
    return false;
  }

  return true;
}

function function_944c6d9098e40dfb(victim) {
  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return false;
  }

  if(getdvarint(@ "hash_d54a42b2ebad49af", 0) == 1) {
    return true;
  }

  if(isPlayer(victim) || isbot(victim)) {
    return true;
  }

  if(isagent(victim) && level.var_bd8514fd3f70e2f1 == 8) {
    return true;
  }

  return false;
}

function function_f78eef1203724422() {
  var_7237854e3be197ca = self.var_f3f3e16847bb9f5e;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(self)) {
    return 0;
  }

  if(isai(self) || !isPlayer(self)) {
    self.var_f3f3e16847bb9f5e = 0;
    return 0;
  }

  if(!function_9f6656b47d8779ee()) {
    self.var_f3f3e16847bb9f5e = 0;
    return 0;
  }

  if(gamelogic_mp::inprematch() && isbrgamemode()) {
    return 0;
  }

  self.var_f3f3e16847bb9f5e = 1;
  return self.var_f3f3e16847bb9f5e;
}

function function_c7f73c82e4054e10(var_7e2e012bec81f493, omnvarname, value = 1, var_7641799389b97b6d) {
  self endon(#"disconnect");

  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  if(!isDefined(self.pers[var_7e2e012bec81f493])) {
    self.pers[var_7e2e012bec81f493] = 0;
  }

  self.pers[var_7e2e012bec81f493] += value;
  function_e142f5a45733e061(self.pers[var_7e2e012bec81f493], omnvarname, var_7641799389b97b6d);
}

function function_46061476250367dd(var_7e2e012bec81f493, omnvarname, value, var_7641799389b97b6d) {
  self endon(#"disconnect");

  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  if(!value) {
    return;
  }

  if(!isDefined(self.pers[var_7e2e012bec81f493])) {
    self.pers[var_7e2e012bec81f493] = 0;
  }

  self.pers[var_7e2e012bec81f493] = value;
  function_e142f5a45733e061(self.pers[var_7e2e012bec81f493], omnvarname, var_7641799389b97b6d);
}

function function_272e03c2ab47fa34(var_7e2e012bec81f493, weaponname, omnvarname, value = 1, var_7641799389b97b6d) {
  self endon(#"disconnect");

  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  if(!isDefined(self.pers[var_7e2e012bec81f493])) {
    self.pers[var_7e2e012bec81f493] = [];
  }

  if(!isDefined(self.pers[var_7e2e012bec81f493][weaponname])) {
    self.pers[var_7e2e012bec81f493][weaponname] = 0;
  }

  self.pers[var_7e2e012bec81f493][weaponname] += value;
  function_e142f5a45733e061(self.pers[var_7e2e012bec81f493][weaponname], omnvarname, var_7641799389b97b6d);
}

function function_aa2d78134e623dd9(var_7e2e012bec81f493, weaponname, omnvarname, value, var_7641799389b97b6d) {
  self endon(#"disconnect");

  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  if(!value) {
    return;
  }

  if(!isDefined(self.pers[var_7e2e012bec81f493])) {
    self.pers[var_7e2e012bec81f493] = [];
  }

  self.pers[var_7e2e012bec81f493][weaponname] = value;
  function_e142f5a45733e061(value, omnvarname, var_7641799389b97b6d);
}

function private function_1ba499b14e24ecd2(slotindex) {
  if(slotindex == 2) {
    return "sec";
  } else if(slotindex == 3) {
    return "ter";
  } else if(slotindex == 4) {
    return "mule";
  }

  return "pri";
}

function function_138547b76fca2153(var_7e2e012bec81f493) {
  var_1312881f0ca313c9 = isDefined(self.pers[var_7e2e012bec81f493]) ?? 0;
  omnvarname = "ui_gameplay_telemetry_" + var_7e2e012bec81f493;

  if(self function_5c766d1d0140b86(omnvarname)) {
    range = getomnvarrange(omnvarname);

    if(range) {
      var_1312881f0ca313c9 = clamp(var_1312881f0ca313c9, range[0], range[1]);
    }

    self setclientomnvar(omnvarname, var_1312881f0ca313c9);
  }
}

function function_393d5636f0bd5c27(var_7e2e012bec81f493, weapons, var_9041955e3144f854) {
  var_d396eb51a31fb313 = 0;

  foreach(playerweapon in weapons) {
    var_d396eb51a31fb313++;

    if(!isDefined(playerweapon)) {
      continue;
    }

    weaponname = playerweapon.basename;

    if(!isDefined(self.pers[var_7e2e012bec81f493])) {
      self.pers[var_7e2e012bec81f493] = [];
    }

    var_1312881f0ca313c9 = self.pers[var_7e2e012bec81f493][weaponname] ?? 0;
    weaponslot = function_1ba499b14e24ecd2(var_d396eb51a31fb313);

    if(weaponslot) {
      omnvarname = "ui_gameplay_telemetry_" + weaponslot + "_" + var_7e2e012bec81f493;

      if(self function_5c766d1d0140b86(omnvarname)) {
        range = getomnvarrange(omnvarname);

        if(range) {
          var_1312881f0ca313c9 = clamp(var_1312881f0ca313c9, range[0], range[1]);
        }

        self setclientomnvar(omnvarname, var_1312881f0ca313c9);
      }
    }
  }
}

function private function_e142f5a45733e061(result, omnvarname, var_7641799389b97b6d = 1) {
  if(!self function_5c766d1d0140b86(omnvarname)) {
    return;
  }

  self setclientomnvar(omnvarname, var_7641799389b97b6d ? int(result) : result, 1);
}

function function_87e071d9cdce86a7(var_74a5df96688a4b1f) {
  if(self.var_603514195edd5aa6.basename == var_74a5df96688a4b1f) {
    return "pri";
  }

  if(self.var_ebc72ab4e92da81a.basename == var_74a5df96688a4b1f) {
    return "sec";
  }

  if(self.var_e8ffb5dcbfc1952a.basename == var_74a5df96688a4b1f) {
    return "ter";
  }

  if(self.var_3bf72dcd2775aa78.basename == var_74a5df96688a4b1f) {
    return "mule";
  }
}

function function_8437da42a22966b4(var_74a5df96688a4b1f) {
  if(self.var_603514195edd5aa6.basename == var_74a5df96688a4b1f) {
    return "ui_gameplay_telemetry_pri_";
  }

  if(self.var_ebc72ab4e92da81a.basename == var_74a5df96688a4b1f) {
    return "ui_gameplay_telemetry_sec_";
  }

  if(self.var_e8ffb5dcbfc1952a.basename == var_74a5df96688a4b1f) {
    return "ui_gameplay_telemetry_ter_";
  }

  if(self.var_3bf72dcd2775aa78.basename == var_74a5df96688a4b1f) {
    return "ui_gameplay_telemetry_mule_";
  }
}

function function_8f71c8ffb480ebc3() {
  if(!isPlayer(self) || isai(self)) {
    return 0;
  }

  currentscore = level.teambased ? self.score : self.pers["gamemodeScore"];

  if(!isDefined(currentscore)) {
    return 0;
  }

  minutespassed = game_utility_mp::getgamelength() / 60000;

  if(minutespassed <= 0) {
    return 0;
  }

  spm = currentscore / minutespassed;

  if(spm > 100000) {
    spm = 100000;
  }

  return spm;
}

function function_7e116413984d3a47(primaryweaponobj, secondaryweaponobj, var_cc1262e66dbb1c79) {
  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  self.var_1933958cb3f38a47 = primaryweaponobj;
  self.var_8aa3e89e1457f783 = secondaryweaponobj;
  self.var_802dab83a7e79e8d = var_cc1262e66dbb1c79;
  function_36707ddf39464a70(primaryweaponobj, secondaryweaponobj, var_cc1262e66dbb1c79);
}

function function_36707ddf39464a70(primaryweaponobj, secondaryweaponobj, var_cc1262e66dbb1c79) {
  if(!(self.var_f3f3e16847bb9f5e ?? function_f78eef1203724422())) {
    return;
  }

  self.var_603514195edd5aa6 = primaryweaponobj ?? self function_a4f068798d87b7ea(0);
  self.var_ebc72ab4e92da81a = secondaryweaponobj ?? self function_a4f068798d87b7ea(1);
  self.var_e8ffb5dcbfc1952a = var_cc1262e66dbb1c79 ?? self getweaponmeleeslot();
}

function function_7e422cf7672bb058(isendgame) {
  var_9dbeba9a26baf851 = self.var_603514195edd5aa6;
  var_b24ccbd57c90e821 = self.var_ebc72ab4e92da81a;
  var_adf051cfec55aa81 = self.var_e8ffb5dcbfc1952a;
  var_388092cb2ca04058 = self.var_3bf72dcd2775aa78;

  if(isendgame) {
    if(isbrgamemode()) {
      var_9dbeba9a26baf851 = self.var_6f07c4187e8e3a06;
      var_b24ccbd57c90e821 = self.var_cdc77dd39cc1462e;
    } else if(!game_utility::function_6131f69cfe56ed90()) {
      var_9dbeba9a26baf851 = self.var_1933958cb3f38a47;
      var_b24ccbd57c90e821 = self.var_8aa3e89e1457f783;
      var_adf051cfec55aa81 = self.var_802dab83a7e79e8d;
    }
  }

  return [var_9dbeba9a26baf851, var_b24ccbd57c90e821, var_adf051cfec55aa81, var_388092cb2ca04058];
}