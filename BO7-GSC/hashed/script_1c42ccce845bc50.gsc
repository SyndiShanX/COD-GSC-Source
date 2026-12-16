/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c42ccce845bc50.gsc
*********************************************/

#using script_3fe8ff087627520e;
#using scripts\common\callbacks;
#using scripts\common\swim_common;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;

#namespace swim_cp_mp;

function main() {
  swim_common::initcommonswim(&getbreathtime, &function_161a44d32adfebb5, &function_13351f0697c90de4, &enterfunc, &exitfunc, &surfacefunc, &descendfunc, &playsoundfunc, &visionsetfunc, &drownfunc, &function_3869cac93d7db6df, &function_394f3efa6a3b3a4d);
  function_953f2f60d47ab91b();
  function_575b2b0e020ed463();
  callback::add(#"player_spawned", &function_b9d9121a3e9dfdf3);
}

function function_b9d9121a3e9dfdf3(params) {
  thread swim_common::function_5f2e885971e27d50();
}

function function_575b2b0e020ed463(breathnormal, breathsprint) {
  if(!isDefined(level.swim.breathtimes)) {
    level.swim.breathtimes = spawnStruct();
  }

  level.swim.breathtimes.normal = breathnormal ?? level.gametypebundle.var_f2982b738a12cd8b ?? 27.5;
  level.swim.breathtimes.sprint = breathsprint ?? level.gametypebundle.var_dd7575f8c8603ec ?? 14;
}

function getbreathtime() {
  if(self isswimsprinting()) {
    breathtime = level.swim.breathtimes.sprint;
  } else {
    breathtime = level.swim.breathtimes.normal;
  }

  if(getdvarfloat(@ "hash_59466cf1acb31334", -1) > 0) {
    breathtime = getdvarfloat(@ "hash_59466cf1acb31334", -1);

    if(self isswimsprinting()) {
      if(getdvarfloat(@ "hash_eb6fc369d3b1d968", -1) > 0) {
        breathtime = getdvarfloat(@ "hash_eb6fc369d3b1d968", -1);
      }
    }
  }

  return breathtime;
}

function function_161a44d32adfebb5() {
  if(self isswimsprinting()) {
    return 4;
  }

  return 6;
}

function function_13351f0697c90de4() {
  return 6;
}

function surfacefunc() {
  if(isDefined(self.perks["specialty_swimming"])) {
    utility::callsharedfunc(#"perk", #"removeperk", "specialty_swimming");
  }

  if(utility::issharedfuncdefined(#"stealth", #"revertaiaccuracy")) {
    self[[utility::getsharedfunc(#"stealth", #"revertaiaccuracy")]]();
  }

  if(utility::issharedfuncdefined(#"player", #"hash_db590c602f05adda")) {
    self[[utility::getsharedfunc(#"player", #"hash_db590c602f05adda")]]();
  }

  if(utility::callsharedfunc(#"scubagasmask", #"hash_850fcb1897ad4146", self)) {
    utility::callsharedfunc(#"scubagasmask", #"updatescubagasmask", self, 0);
  }
}

function descendfunc() {
  if(utility::issharedfuncdefined(#"perk", #"giveperk")) {
    self[[utility::getsharedfunc(#"perk", #"giveperk")]]("specialty_swimming");
  }

  if(utility::issharedfuncdefined(#"stealth", #"hash_88f1e6bd1abde097")) {
    self[[utility::getsharedfunc(#"stealth", #"hash_88f1e6bd1abde097")]]();
  }

  if(utility::callsharedfunc(#"scubagasmask", #"hash_850fcb1897ad4146", self)) {
    utility::callsharedfunc(#"scubagasmask", #"updatescubagasmask", self, 1);
    thread utility::callsharedfunc(#"scubagasmask", #"monitorscubagasmaskdamage");
  }
}

function enterfunc() {
  if(utility::issharedfuncdefined(#"ftue", #"hash_adc3d7dea9a81dd7")) {
    self[[utility::getsharedfunc(#"ftue", #"hash_adc3d7dea9a81dd7")]]("br_ftue_swimming");
  }

  mtx_weapon::function_8647be440ecf68e9();
}

function exitfunc() {}

function playsoundfunc(firstpersonalias, thirdpersonalias, soundsource = self) {
  if(isDefined(thirdpersonalias)) {
    self playSound(thirdpersonalias, self);
  }

  soundsource playsoundtoplayer(firstpersonalias, self, soundsource);
}

function drownfunc() {
  if(vehicle::is_in_vehicle(1)) {
    if(utility::isusingremote()) {} else {
      data = spawnStruct();
      data.allowairexit = 1;
      data.exittype = "INVOLUNTARY";
      thread vehicle_occupancy::exit(self.vehicle, undefined, self, data, 1);

      while(self isvehicleactive()) {
        waitframe();
      }
    }
  }

  utility::trycall(level.custom_drownfunc);
  return makeweapon(level.projectbundle.var_68c894f5d919aa16 ?? "iw9_drown_mp");
}

function visionsetfunc(visionset, transitiontime) {
  self visionsetnakedforplayer(visionset, transitiontime);
}

function function_1e1adfdb14b5e1d1(objweapon) {
  if(!isDefined(objweapon.basename)) {
    return false;
  }

  return level.projectbundle.var_68c894f5d919aa16 == objweapon.basename || objweapon.basename == "iw9_drown_mp";
}

function function_3869cac93d7db6df() {
  return self function_65267a768ced48a0();
}

function function_953f2f60d47ab91b() {
  for(currentid = 1; currentid <= 4; currentid++) {
    currenttriggers = getEntArray("trigger_multiple_mp_proto_current_" + currentid, #classname);

    foreach(currenttrigger in currenttriggers) {
      currenttrigger.currentid = currentid;

      if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
        [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](currenttrigger, &function_a295767a33af6c89, &function_5f20b15515490689);
      }
    }
  }
}

function function_a295767a33af6c89(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  player setwatercurrent(trigger.currentid, 1);
}

function function_5f20b15515490689(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  player setwatercurrent(trigger.currentid, 0);
}

function function_394f3efa6a3b3a4d(vfx, notify_kill, timeout) {
  self endon(#"disconnect");
  var_a24c880f138d9bc6 = 0;
  var_43c48a2184fe84c7 = 0;

  if(!isDefined(self.model) || self.model == "") {
    var_a24c880f138d9bc6 = 1;
  }

  if(!utility::hastag(self.model, "tag_eye")) {
    var_43c48a2184fe84c7 = 1;
  }

  if(var_a24c880f138d9bc6) {
    iprintlnbold("<dev string:x24>" + self getentitynumber() + "<dev string:x48>");
  }

  if(var_43c48a2184fe84c7) {
    iprintlnbold("<dev string:x60>" + self.model + "<dev string:x83>");
  }

  if(var_a24c880f138d9bc6 || var_43c48a2184fe84c7) {
    return;
  }

  playfxontagforclients(level._effect[vfx], self, "tag_eye", self);

  if(isDefined(notify_kill)) {
    swim_common::function_bd47027c4d3e9288(notify_kill, "death", timeout);
    killfxontag(level._effect[vfx], self, "tag_eye");
  }
}