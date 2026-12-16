/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74ca8b7474ce48fc.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\omnvar_utility;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\emp_debuff;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\hud_util;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;

#namespace black_hat;

function autoexec main() {
  supers_mp::function_adf2820d5daa2e81(getxhash("super_black_hat"), &function_ed6faa2a5b4e186a);
  utility::registersharedfunc(#"black_hat", #"hash_29fb623c0b4dda71", &function_67f7849d1b909800);
  utility::registersharedfunc(#"black_hat", #"hash_d428d7b9853a90d7", &function_d77bf7a46d5c6fc4);
  level callback::add(#"hash_244314ef9125e636", &function_6a4dc66cc77c88c1);
}

function private function_ed6faa2a5b4e186a() {
  staticdata = level.superglobals.staticsuperdata["super_black_hat"];

  if(!staticdata) {
    return;
  }

  bundle = staticdata.bundle;

  if(!bundle) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_black_hat", &function_d394f8e0ea2f47d8, &function_ca24682e59efb569, &begin_use, &function_42b8ffb39222aa83, &function_8b7f9b85817bf0f9, undefined, undefined);
  function_bc308c115f7c466(bundle);
}

function private function_8b7f9b85817bf0f9(skipfirstraise, isimmediate, var_686ab1c37bca9979, slot) {
  result = supers_mp::function_a456d0290912f49(skipfirstraise, isimmediate, var_686ab1c37bca9979, slot);

  if(result) {
    if(!self.black_hat_data) {
      function_b55e378e90519745();
    }

    if(!self.var_1f395709661e0137) {
      function_2afa0c271607e80c(self.black_hat_data);
    }

    self notify(#"using");
  }

  return result;
}

function private function_8d8aadf5929ab1b0() {
  thread equipment_utility::function_364a1a0e0c018518("super_black_hat", #"hash_bee0342dceb8fa9c");
}

function private function_d394f8e0ea2f47d8() {
  thread function_927d85384297cd73();
}

function private function_ca24682e59efb569() {
  self notify(#"hash_c2f7e009a4820dc");
}

function private function_927d85384297cd73() {
  self notify("a3bd65d5b7d19056");
  self endon("a3bd65d5b7d19056");
  self endon(#"disconnect", #"hash_c2f7e009a4820dc");
  level endon(#"game_ended");

  while(true) {
    msg = utility::waittill_any_return("ui_black_hat_screen_on", "ui_black_hat_screen_off");

    if(msg == "ui_black_hat_screen_on") {
      killstreak_shared::starttabletscreen("super_black_hat", 0, 1);
      continue;
    }

    if(msg == "ui_black_hat_screen_off") {
      killstreak_shared::stoptabletscreen("super_black_hat", 0);
    }
  }
}

function private begin_use() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"black_hat"][#"hash_29fb623c0b4dda71"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"super_black_hat", &function_8d8aadf5929ab1b0);
  }

  black_hat_data = function_b55e378e90519745();
  function_2afa0c271607e80c(black_hat_data);
  thread function_d00a40030e6164e(black_hat_data);
  thread function_cae092ca3c94fd8c(black_hat_data);
  thread function_26dd8562d1c08109();
  self notify(#"using");

  if(black_hat_data.bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return true;
}

function private cancel(params) {
  self notify(#"hash_1b44249e41d54c4d");
  supers_mp::reducesuperusepercent(1, undefined, undefined, #"tactical");
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  self notify(#"hash_a7b3e26a02f26be0");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"black_hat"][#"hash_d428d7b9853a90d7"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"super_black_hat");
  }

  self lerpfovbypreset("default");

  if(self.black_hat_data) {
    function_6190e85c8e8920db(self.black_hat_data, "stowed");
    self.black_hat_data = undefined;
  }

  if(level.superglobals.staticsuperdata["super_black_hat"].bundle.var_8b9eade13fbfb044) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  thread function_e8cdb5c96e326eff();
}

function private function_e8cdb5c96e326eff() {
  self notify("d4f8becdd10068e2");
  self endon("d4f8becdd10068e2");
  self notify(#"player_switched_weapon");
  wait 0.2;

  if(self.var_1f395709661e0137) {
    self.var_1f395709661e0137 delete();
    self.var_1f395709661e0137 = undefined;
  }
}

function private function_bc308c115f7c466(bundle) {
  assert(bundle.var_c42002f2a977d98f.size, "<dev string:x24>");

  if(bundle.blackhatrange) {
    level.var_cc094137ecb800f = squared(bundle.blackhatrange);
  }

  level.var_4486c5fb9db9e222 = [];

  for(i = 0; i < bundle.var_c42002f2a977d98f.size; i++) {
    var_28e21e8b597561d4 = bundle.var_c42002f2a977d98f[i].reference;

    if(isDefined(var_28e21e8b597561d4)) {
      level.var_4486c5fb9db9e222[var_28e21e8b597561d4] = bundle.var_c42002f2a977d98f[i];
      level.var_4486c5fb9db9e222[var_28e21e8b597561d4].var_a8b5c5b59e8ce3e6 = i;
      callbackcategory = bundle.var_c42002f2a977d98f[i].callbackcategory;

      if(!callbackcategory) {
        callbackcategory = utility::callsharedfunc(#"gametype", #"hash_9c548c8168f54b66", var_28e21e8b597561d4);
      }

      if(callbackcategory) {
        level.var_4486c5fb9db9e222[var_28e21e8b597561d4].callbackcategory = callbackcategory;
      }
    }
  }

  level thread function_ea8ed2d9eed62718();
}

function private function_ea8ed2d9eed62718() {
  self notify("fc47d7a27c40c808");
  self endon("fc47d7a27c40c808");
  level endon(#"game_ended");

  while(true) {
    if(level.var_80c6e313f9c36e80) {
      level.var_80c6e313f9c36e80 = function_5713d46873b29625(level.var_80c6e313f9c36e80);

      if(level.var_80c6e313f9c36e80.size == 0) {
        level.var_80c6e313f9c36e80 = undefined;
      }
    }

    wait 10;
  }
}

function private function_b55e378e90519745() {
  self.black_hat_data = {
    #bundle: level.superglobals.staticsuperdata["super_black_hat"].bundle, #weaponref: self getcurrentweapon(), #state: "using", #owner: self
  };
  return self.black_hat_data;
}

function private function_2afa0c271607e80c(black_hat_data) {
  self.var_1f395709661e0137 = spawn("script_model", self gettagorigin("j_head"));
  self.var_1f395709661e0137 setotherent(self);
  self.var_1f395709661e0137 setentityowner(self);
  self.var_1f395709661e0137 setModel(black_hat_data.bundle.var_8af749c3313d96a3);
  self.var_1f395709661e0137 linkTo(self, "j_head");
}

function private function_cae092ca3c94fd8c(black_hat_data) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a7b3e26a02f26be0");

  while(black_hat_data) {
    self waittill(#"weapon_switch_started", weapon);

    if(weapon != black_hat_data.weaponref) {
      function_6190e85c8e8920db(black_hat_data, "stowed");
    }
  }
}

function private function_26dd8562d1c08109() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a7b3e26a02f26be0");

  while(true) {
    if(self isskydiving()) {
      self notify(#"hash_1b44249e41d54c4d");
      thread supers_mp::reducesuperusepercent(1, undefined, undefined, #"tactical");
      break;
    }

    wait 0.5;
  }
}

function private function_d00a40030e6164e(black_hat_data) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a7b3e26a02f26be0");
  var_b697580429b5389 = 0;

  while(black_hat_data) {
    if(self.var_b57d118f387faec7 || self.ksempd || self isswitchingweapon()) {
      waitframe();
      continue;
    }

    var_26bdc72f0e72f62 = self getcurrentweapon() == black_hat_data.weaponref;
    attackbuttonpressed = self attackButtonPressed() && var_26bdc72f0e72f62;

    if(attackbuttonpressed && !var_b697580429b5389) {
      self lerpfovbypreset("black_hat_zoom_in");
      helper_prompts = [];
      helper_prompts["prompt_aim"] = &"hash_7829a41cbe38589a";
      utility::callsharedfunc(#"helper_bar_prompts", #"add_array", "black_hat", helper_prompts, 1);
      function_e979988ab0a88e01(attackbuttonpressed);
    } else if(!attackbuttonpressed && var_b697580429b5389) {
      self lerpfovbypreset("default");

      if(black_hat_data.var_892aa7c3f0e4873a && black_hat_data.bundle.var_8d764b76c9413aea) {
        self notify(#"hash_7cf2cad15a59cd4d");
        black_hat_data.var_892aa7c3f0e4873a = undefined;
      }

      function_e979988ab0a88e01(attackbuttonpressed);
    }

    if(!var_26bdc72f0e72f62) {
      function_6190e85c8e8920db(black_hat_data, "stowed");
      self waittill(#"using");
    } else if(black_hat_data.var_892aa7c3f0e4873a) {
      function_6190e85c8e8920db(black_hat_data, "hacking");
    } else if(!black_hat_data.targetent) {
      function_6190e85c8e8920db(black_hat_data, "using");
    } else if(attackbuttonpressed) {
      function_6190e85c8e8920db(black_hat_data, "hacking");
    } else {
      function_6190e85c8e8920db(black_hat_data, "using");
    }

    if(self.var_1f395709661e0137) {
      if(attackbuttonpressed && !black_hat_data.targetent) {
        self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"hash_f2ec11589b849d5f");
      } else if(self.var_1f395709661e0137 getscriptablepartstate(#"hacking", 1) == #"hash_f2ec11589b849d5f") {
        self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"off");
      }
    }

    function_d2a29e8a4abbf54c(black_hat_data);
    function_3f4ebfd2b731ee91(black_hat_data);
    var_b697580429b5389 = attackbuttonpressed;
    waitframe();
  }
}

function private function_6190e85c8e8920db(black_hat_data, newstate) {
  oldstate = black_hat_data.state;
  black_hat_data.state = newstate;

  if(oldstate != newstate) {
    function_19b1d3d432812bda(newstate);

    if(newstate == "stowed") {
      function_d179aa1a0d290d7a(black_hat_data);
    }

    if(newstate == "hacking") {
      function_cdc8ba50a835d922(black_hat_data);
      return;
    }

    if(oldstate == "hacking") {
      function_b770cc3b02530da(black_hat_data);
    }
  }
}

function private function_d179aa1a0d290d7a(black_hat_data) {
  thread function_7acd421e5925ea0b(black_hat_data, 0);

  if(self.var_1f395709661e0137) {
    self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"off");
  }

  self lerpfovbypreset("default");
}

function private function_d2a29e8a4abbf54c(black_hat_data) {
  if(black_hat_data.state == "using") {
    if(black_hat_data.var_27f531c314c90578 && gettime() - black_hat_data.var_27f531c314c90578 < 200) {
      return;
    }

    prevtarget = black_hat_data.targetent;
    var_3399f030914c73eb = function_4093f47c1f4a04ff(black_hat_data);
    var_627ffa4323870b0a = function_40137c7634157753(var_3399f030914c73eb);
    function_4f6a19bf9c130ab8(var_3399f030914c73eb, black_hat_data.targetref, var_627ffa4323870b0a);

    if(prevtarget != var_3399f030914c73eb || !var_3399f030914c73eb && black_hat_data.var_c63dc78948d98cb7) {
      black_hat_data.var_4f771571f5fc876e = var_627ffa4323870b0a;
      function_3ebf486b28800872(black_hat_data);
      function_f10d8142d524ac1(black_hat_data.targetref);
    } else if(black_hat_data.var_4f771571f5fc876e != var_627ffa4323870b0a) {
      black_hat_data.var_aa778d21f7d75252 = 0;
      black_hat_data.var_4f771571f5fc876e = var_627ffa4323870b0a;
      function_3ebf486b28800872(black_hat_data);
    }

    if(black_hat_data.var_98b9790be7f808ce && black_hat_data.var_aa778d21f7d75252 && black_hat_data.var_98b9790be7f808ce == var_3399f030914c73eb) {
      function_19b1d3d432812bda("hacking");
      function_bdb762bca55b5265(black_hat_data);
    } else {
      function_19b1d3d432812bda("using");
      function_443d9af0ce83272();
    }

    black_hat_data.var_27f531c314c90578 = gettime();
    return;
  }

  if(black_hat_data.state == "hacking") {
    if(!function_d51b75709fe153b4(black_hat_data, black_hat_data.targetent, black_hat_data.targetref) || function_e5f4a5d8a4019d8e(black_hat_data, black_hat_data.targetent, black_hat_data.targetref) || black_hat_data.var_4f771571f5fc876e < function_40137c7634157753(black_hat_data.targetent)) {
      black_hat_data.targetent = undefined;
      function_3ebf486b28800872(black_hat_data);
    }
  }
}

function private function_4f6a19bf9c130ab8(target, ref, var_d91a508cace41bf3) {
  var_3d09df77eb5ab8c = function_901c6ac0c2cbfaa8(target, ref, var_d91a508cace41bf3);
  function_8bde032086301530(var_3d09df77eb5ab8c);
}

function private function_109347567a0d9694(vehicleent) {
  var_45e0d9fe0ee43b7e = vehicleent.driver;
  var_ead66a1e8388ccce = vehicleent.classname;

  if(isagent(var_45e0d9fe0ee43b7e) && vehicleent.riders.size > 0) {
    return (var_ead66a1e8388ccce + "_ai");
  }

  return var_ead66a1e8388ccce;
}

function private function_4093f47c1f4a04ff(black_hat_data) {
  bundle = black_hat_data.bundle;
  black_hat_data.targetent = undefined;
  black_hat_data.targetref = undefined;
  black_hat_data.targetangle = bundle.var_a0e3a29ba15f937c;
  black_hat_data.range = utility::callsharedfunc("super_black_hat", #"hash_58e6af5b72d0a002") ?? bundle.blackhatrange;

  if(level.activekillstreaks.size) {
    killstreakarray = arrayremoveduplicates(level.activekillstreaks);

    foreach(ent in killstreakarray) {
      if(!ent.team || !player_utility::isenemy(ent)) {
        continue;
      }

      function_a8b85eede01a471(black_hat_data, ent, ent.streakname);
    }
  }

  equipmentarray = [[level.getactiveequipmentarray]]();
  function_5713d46873b29625(equipmentarray);

  if(equipmentarray.size) {
    foreach(ent in equipmentarray) {
      if(!ent.team || !player_utility::isenemy(ent)) {
        continue;
      }

      function_a8b85eede01a471(black_hat_data, ent, ent.equipmentref);
    }
  }

  if(level.var_80c6e313f9c36e80.size) {
    foreach(ent in level.var_80c6e313f9c36e80) {
      if(!ent.team || !player_utility::isenemy(ent)) {
        continue;
      }

      function_a8b85eede01a471(black_hat_data, ent, ent.equipmentref ?? ent.superref ?? ent.streakref);
    }
  }

  vehiclearray = vehicle_tracking::function_5820a38c9873992e();

  if(vehiclearray.size) {
    vehiclearray = arrayremove(vehiclearray, killstreakarray, equipmentarray);

    foreach(ent in vehiclearray) {
      if(ent.var_92f27893e3e47b21) {
        continue;
      }

      var_29691d37a9f18dc3 = ent.classname + "_" + ent.vehiclename;
      vehicleref = ent.var_71dba0bd59e7569b ?? (ent.streakname ? ent.streakname : function_109347567a0d9694(ent));

      if(level.var_4486c5fb9db9e222[var_29691d37a9f18dc3]) {
        function_a8b85eede01a471(black_hat_data, ent, var_29691d37a9f18dc3);
        continue;
      }

      function_a8b85eede01a471(black_hat_data, ent, vehicleref);
    }
  }

  aiarray = getaiarrayinradius(self.origin, black_hat_data.range);

  if(aiarray.size) {
    aiarray = arrayremove(aiarray, killstreakarray, equipmentarray);

    foreach(ent in aiarray) {
      if(ent isonladder()) {
        continue;
      }

      var_cd645e578021c8b9 = ent.var_71dba0bd59e7569b ?? ent.type + "_" + ent.agent_type;
      var_e8a8de8fefadb875 = ent namespace_56c17948148b183f::function_93ea8042dfa88681();

      if(var_e8a8de8fefadb875) {
        var_5122bc55770defc9 = ent.type + "_tier" + var_e8a8de8fefadb875;
      }

      if(level.var_4486c5fb9db9e222[var_cd645e578021c8b9]) {
        function_a8b85eede01a471(black_hat_data, ent, var_cd645e578021c8b9);
        continue;
      }

      if(var_5122bc55770defc9 && level.var_4486c5fb9db9e222[var_5122bc55770defc9]) {
        function_a8b85eede01a471(black_hat_data, ent, var_5122bc55770defc9);
        continue;
      }

      function_a8b85eede01a471(black_hat_data, ent, ent.type);
    }
  }

  enemyplayers = level.teambased ? teams::getenemyplayers(self.team) : level.players;

  foreach(ent in teams::getenemyplayers(level.teambased ? self.team : undefined, 1)) {
    if(level.var_4486c5fb9db9e222["remote_robot"] && killstreaks::function_b5fe8b8e8c5ce798("remote_robot") && ent.isjuggernaut) {
      function_a8b85eede01a471(black_hat_data, ent, "remote_robot");
      continue;
    }

    function_a8b85eede01a471(black_hat_data, ent, "player");
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_d12983acf2f30a1b")) {
    var_36c8b1a94946f77 = utility::callsharedfunc(#"gametype", #"hash_d12983acf2f30a1b");

    foreach(target in var_36c8b1a94946f77) {
      ref = target utility::callsharedfunc(#"gametype", #"hash_4874c6337bffafb0");
      function_a8b85eede01a471(black_hat_data, target, ref);
    }
  }

  foreach(ent in level.var_2bf7293aea305a40) {
    if(ent.hackable) {
      var_cdffe119ed60d14d = "flying_drone_unit";

      if(ent.type != % "hash_75c76fe24e93a2fe") {
        var_cdffe119ed60d14d = "flying_drone_unit_helper";
      }

      var_a64830ff65518e0d = utility::callsharedfunc(#"hash_b6a497710e3ba456", #"hash_16a834ed5e7b8a54", self);

      if(var_a64830ff65518e0d || level.var_6488d1fb560a08fb) {
        var_9e31c7752ff3a336 = var_cdffe119ed60d14d + "_sm";

        if(level.var_4486c5fb9db9e222[var_9e31c7752ff3a336]) {
          var_cdffe119ed60d14d = var_9e31c7752ff3a336;
        }
      }

      function_a8b85eede01a471(black_hat_data, ent, var_cdffe119ed60d14d);
    }
  }

  return black_hat_data.targetent;
}

function private function_a8b85eede01a471(black_hat_data, ent, targetref) {
  assert(targetref, "<dev string:x55>");

  if(function_d51b75709fe153b4(black_hat_data, ent, targetref)) {
    var_a6b0d7408430a446 = function_408a2e83fb431ad4(get_target_origin(ent, targetref, 1));

    if(var_a6b0d7408430a446 <= black_hat_data.targetangle && !function_e5f4a5d8a4019d8e(black_hat_data, ent, targetref)) {
      black_hat_data.targetangle = var_a6b0d7408430a446;
      black_hat_data.targetent = ent;
      black_hat_data.targetref = targetref;
    }
  }
}

function private function_f4ccd81edcca6dab(target, ref) {
  if(ref == "player") {
    return false;
  }

  if(level.var_4486c5fb9db9e222[ref].var_3a801ae958e17e84) {
    return false;
  }

  if(level.var_4486c5fb9db9e222[ref].var_1fdf911fde69b5da) {
    return false;
  }

  assert(level.var_4486c5fb9db9e222[ref].var_cfdc710c95f72391, "<dev string:xd8>");

  if(!target.var_70e5107fa80844df) {
    return false;
  }

  var_332793cc0ec2926d = level.var_4486c5fb9db9e222[ref].var_b54ffda5b082d46a.size * level.var_4486c5fb9db9e222[ref].var_cfdc710c95f72391;
  return target.var_70e5107fa80844df >= var_332793cc0ec2926d;
}

function private is_target_in_view(black_hat_data, target, ref) {
  if(isent(target) && !isalive(target) && target.maxhealth > 0) {
    return false;
  }

  var_8daf74bad56d86cf = function_408a2e83fb431ad4(get_target_origin(target, ref, 1));
  var_2673a701b5abf7e8 = black_hat_data.var_98b9790be7f808ce == target ? black_hat_data.bundle.var_3abb6f4ae73e61e2 : black_hat_data.bundle.var_a0e3a29ba15f937c;
  return var_8daf74bad56d86cf <= var_2673a701b5abf7e8;
}

function private function_4bea178f9981072(black_hat_data, target, ref) {
  target_origin = get_target_origin(target, ref);

  if(level.var_4486c5fb9db9e222[ref].aerial) {
    return true;
  }

  return distancesquared(target_origin, self.origin) <= (utility::callsharedfunc("super_black_hat", #"hash_2a678715a290a1b6") ?? level.var_cc094137ecb800f);
}

function private function_e5f4a5d8a4019d8e(black_hat_data, target, ref) {
  if(!black_hat_data.bundle.var_9346fe8a317c9ea0) {
    return false;
  }

  if(black_hat_data.bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_black_hat", black_hat_data.bundle.var_e36b84555e7df1d3)) {
    return false;
  }

  endpos = get_target_origin(target, ref, 1);

  if(level.var_4486c5fb9db9e222[ref].positionoffset) {
    offset_vec = (level.var_4486c5fb9db9e222[ref].positionoffset.xoffset ?? 0, (level.var_4486c5fb9db9e222[ref].positionoffset.yoffset ?? 0) * -1, level.var_4486c5fb9db9e222[ref].positionoffset.zoffset ?? 0);
    endpos += rotatevector(offset_vec, target.angles);
  }

  contents = trace::create_contents(0, 1, 0, 0, 1, 1, 0);
  ignorelist = [];
  result = physics_raycast(self getEye(), endpos, contents, undefined, 0, "physicsquery_closest");
  return result[0] && target != result[0]["entity"];
}

function private function_d51b75709fe153b4(black_hat_data, target, ref) {
  if(!target || !ref) {
    return false;
  }

  if(ref != "player" && !level.var_4486c5fb9db9e222[ref]) {
    return false;
  }

  if(target.var_c3c4d711e69d5ab9) {
    return false;
  }

  if(ref == "player" || ref == "remote_robot") {
    if(self == target) {
      return false;
    }

    if(target.var_b57d118f387faec7) {
      return false;
    }

    if(isDefined(target.perks["specialty_hack_immunity"])) {
      return false;
    }
  } else if(level.teambased && (target.team == self.team || target.owner.team == self.team)) {
    return false;
  }

  if(!function_4bea178f9981072(black_hat_data, target, ref)) {
    return false;
  }

  if(function_f4ccd81edcca6dab(target, ref)) {
    return false;
  }

  if(!is_target_in_view(black_hat_data, target, ref)) {
    return false;
  }

  return true;
}

function private function_408a2e83fb431ad4(origin) {
  return math::anglebetweenvectors(origin - self getvieworigin(), anglesToForward(self getplayerangles()));
}

function private get_target_origin(target, ref, var_a5f4cf5c0c1e356 = 0) {
  if(!var_a5f4cf5c0c1e356) {
    return target.origin;
  }

  bone_override = level.var_4486c5fb9db9e222[ref].var_52ddb565872f3011;

  if(bone_override && target tagexists(bone_override)) {
    return target gettagorigin(bone_override, 1);
  }

  if(level.var_4486c5fb9db9e222[ref].var_8b4be2567b8b19c4) {
    return target getcentroid();
  }

  if(isent(target) && target tagexists("j_mainroot")) {
    return target gettagorigin("j_mainroot", 1);
  }

  if(level.var_4486c5fb9db9e222[ref].positionoffset) {
    offset_vec = (level.var_4486c5fb9db9e222[ref].positionoffset.xoffset ?? 0, (level.var_4486c5fb9db9e222[ref].positionoffset.yoffset ?? 0) * -1, level.var_4486c5fb9db9e222[ref].positionoffset.zoffset ?? 0);
    return (target.origin + rotatevector(offset_vec, target.angles));
  }

  return target.origin;
}

function private function_3f4ebfd2b731ee91(black_hat_data) {
  if(black_hat_data.state == "hacking" && black_hat_data.targetent == black_hat_data.var_98b9790be7f808ce && !function_5a6548076fb07a55(black_hat_data)) {
    function_5eca3afcbbdda087(black_hat_data);

    if(function_5a6548076fb07a55(black_hat_data)) {
      thread function_e2b4e1e75ba23725(black_hat_data);
    }
  }
}

function private function_cdc8ba50a835d922(black_hat_data) {
  if(black_hat_data.targetent) {
    if(black_hat_data.var_98b9790be7f808ce != black_hat_data.targetent) {
      black_hat_data.var_98b9790be7f808ce = black_hat_data.targetent;
      black_hat_data.var_aa778d21f7d75252 = 0;
      black_hat_data.var_11a63b6058455078 = undefined;
      black_hat_data.var_16861543e02db952 = function_a368bb34abc087aa(black_hat_data.targetref, black_hat_data.var_98b9790be7f808ce);
    }

    if(self.var_1f395709661e0137) {
      self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"start");
    }

    black_hat_data.targetent thread utility::callsharedfunc(level.var_4486c5fb9db9e222[black_hat_data.targetref].callbackcategory, #"start_hacking", {
      #hacker: self, #black_hat_data: black_hat_data
    });
  }
}

function private function_5eca3afcbbdda087(black_hat_data) {
  if(black_hat_data.var_11a63b6058455078) {
    increment = gettime() - black_hat_data.var_11a63b6058455078;
    increment *= utility::callsharedfunc("super_black_hat", #"hash_a634ad25367dcf2e") ?? 1;

    if(black_hat_data.bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_black_hat", black_hat_data.bundle.var_c7709714d768097c)) {
      increment *= black_hat_data.bundle.var_13a31706d0d0705a ?? 1;
    }

    black_hat_data.var_aa778d21f7d75252 += increment;
    function_bdb762bca55b5265(black_hat_data);
  }

  black_hat_data.var_11a63b6058455078 = gettime();
}

function private function_b770cc3b02530da(black_hat_data) {
  black_hat_data.var_11a63b6058455078 = undefined;
  black_hat_data.var_16861543e02db952 = undefined;

  if(self.var_1f395709661e0137 getscriptablepartstate(#"hacking") != #"success") {
    self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"interrupted");
  }

  function_443d9af0ce83272();
}

function private function_7acd421e5925ea0b(black_hat_data, var_2e1fb2c92f11e450) {
  self endon(#"death_or_disconnect");
  function_8a031a8ab0c15721(black_hat_data);

  if(self.var_1f395709661e0137) {
    self.var_1f395709661e0137 setscriptablepartstate(#"hash_e5b9d7bf0e2cd120", #"off");
  }

  if(var_2e1fb2c92f11e450) {
    function_4da3de04c17549d1(black_hat_data, black_hat_data.bundle.var_892aa7c3f0e4873a);
  }

  if(black_hat_data) {
    if(var_2e1fb2c92f11e450) {
      black_hat_data.var_98b9790be7f808ce = undefined;
      black_hat_data.var_aa778d21f7d75252 = undefined;
      black_hat_data.var_11a63b6058455078 = undefined;
      black_hat_data.var_9976325965b576cc = undefined;
    }

    black_hat_data.targetent = undefined;
  }

  function_443d9af0ce83272();
}

function function_5a6548076fb07a55(black_hat_data) {
  return black_hat_data.var_9976325965b576cc || black_hat_data.var_98b9790be7f808ce && black_hat_data.var_aa778d21f7d75252 >= function_3f9bbe6ef7cf029(black_hat_data);
}

function private function_e2b4e1e75ba23725(black_hat_data) {
  self endon(#"death_or_disconnect");
  var_149b7232d593011e = level.superglobals.staticsuperdata["super_black_hat"].useweapon;
  black_hat_data.var_9976325965b576cc = 1;
  black_hat_data.var_98b9790be7f808ce.var_b57d118f387faec7 = 1;
  function_73d2ff9bd016634a(black_hat_data);

  if(self.var_1f395709661e0137) {
    self.var_1f395709661e0137 setscriptablepartstate(#"hacking", #"success");
  }

  function_7acd421e5925ea0b(black_hat_data, 1);
  self setweaponammoclip(var_149b7232d593011e, self getcurrentweaponclipammo() - 1);
  superinfo = supers_mp::getcurrentsuper(supers_mp::function_d46fc482bb0d0edd("super_black_hat"));
  superinfo.allowrefund = 0;
  var_149b7232d593011e = level.superglobals.staticsuperdata["super_black_hat"].useweapon;
  self notify(#"weapon_fired", var_149b7232d593011e);
  callback::callback("super_black_hat_success_hack");
}

function private function_4da3de04c17549d1(black_hat_data, cooldown) {
  self notify("32ac1dc2d803504b");
  self endon("32ac1dc2d803504b");
  self endon(#"hash_7cf2cad15a59cd4d", #"death", #"disconnect", #"hash_a7b3e26a02f26be0");

  if(!black_hat_data || !cooldown) {
    return;
  }

  black_hat_data.var_892aa7c3f0e4873a = 1;
  wait cooldown;

  if(black_hat_data) {
    black_hat_data.var_892aa7c3f0e4873a = undefined;
  }
}

function function_c01f5daeb3575bca(target_ent) {
  target_ent.var_70e5107fa80844df = 0;
}

function private function_40137c7634157753(target_ent) {
  return target_ent.var_70e5107fa80844df ?? 0;
}

function private function_901c6ac0c2cbfaa8(target_ent, var_bb518dbbcf4bc35d, var_349d020a50dc08cf) {
  var_d8c364e5b1bcbfbc = level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d];

  if(!var_d8c364e5b1bcbfbc) {
    return 0;
  }

  var_d92606acda87e411 = var_d8c364e5b1bcbfbc.var_b54ffda5b082d46a.size;

  if(target_ent.var_efff1f4e9c80f6a5 && var_349d020a50dc08cf % var_d92606acda87e411 == 0) {
    return var_d92606acda87e411;
  }

  return var_349d020a50dc08cf % var_d92606acda87e411;
}

function private function_a368bb34abc087aa(var_bb518dbbcf4bc35d, target_ent) {
  if(!level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d]) {
    return;
  }

  var_3636bc277324accc = level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d].var_b54ffda5b082d46a;

  if(!var_3636bc277324accc || var_3636bc277324accc.size == 0) {
    return;
  }

  var_1110277e317893f2 = self.black_hat_data.var_4f771571f5fc876e ?? function_40137c7634157753(target_ent);

  if(function_f4ccd81edcca6dab(target_ent, var_bb518dbbcf4bc35d)) {
    return;
  }

  if(level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d].var_3a801ae958e17e84) {
    if(var_1110277e317893f2 >= var_3636bc277324accc.size) {
      var_b70054bec8823252 = var_3636bc277324accc[var_3636bc277324accc.size - 1];
      return var_b70054bec8823252;
    }
  }

  var_e04d39c1e834c8fc = var_1110277e317893f2 % var_3636bc277324accc.size;
  function_194c56b6eb0b075e(var_e04d39c1e834c8fc);
  return var_3636bc277324accc[var_e04d39c1e834c8fc];
}

function private function_12a5c3401fda8898(black_hat_data) {
  ref = black_hat_data.targetref;

  if(!ref) {
    return "";
  }

  var_5e320238033ce8bf = function_a368bb34abc087aa(ref, black_hat_data.targetent);

  if(!var_5e320238033ce8bf) {
    return "";
  }

  return var_5e320238033ce8bf.displaytext;
}

function private function_3f9bbe6ef7cf029(black_hat_data) {
  assert(isDefined(black_hat_data.var_98b9790be7f808ce));
  var_5e320238033ce8bf = function_a368bb34abc087aa(black_hat_data.targetref, black_hat_data.var_98b9790be7f808ce);

  if(!var_5e320238033ce8bf) {
    return;
  }

  var_25aa019c4f8161ab = var_5e320238033ce8bf.var_c9579e1ee394d8e3;
  return var_25aa019c4f8161ab;
}

function private function_ea54a2d54bed3bb8(black_hat_data) {
  if(!isent(black_hat_data.targetent)) {
    return;
  }

  bundle = black_hat_data.bundle;
  targetoutline = bundle.var_584b892b760254e7;

  if(!targetoutline) {
    return;
  }

  var_408b5c71282b4baa = bundle.var_1b7028b97ebcf896;

  if(!var_408b5c71282b4baa) {
    assertmsg("<dev string:x128>");
    return;
  }

  black_hat_data.var_482c93339fb54686 = outline::outlineenableforplayer(black_hat_data.targetent, self, targetoutline, var_408b5c71282b4baa);
  black_hat_data.var_1a16a488b7a373a8 = black_hat_data.targetent;
}

function private function_f4180144ae0a7ecf(black_hat_data) {
  if(!black_hat_data.var_482c93339fb54686) {
    return;
  }

  outline::outlinedisable(black_hat_data.var_482c93339fb54686, black_hat_data.var_3b32f7710e94e243);
  black_hat_data.var_482c93339fb54686 = undefined;
}

function private function_17c59e04339a161f(black_hat_data) {
  text = function_12a5c3401fda8898(black_hat_data);
  black_hat_data.var_e13d3736b8856cd9 = hud_util::createfontstring("default", 1);
  black_hat_data.var_e13d3736b8856cd9.color = (1, 1, 1);
  black_hat_data.var_e13d3736b8856cd9.alpha = 1;
  black_hat_data.var_e13d3736b8856cd9.sort = 1;
  black_hat_data.var_e13d3736b8856cd9 hud_util::setpoint("CENTER", "BOTTOM", 0, -225);
  black_hat_data.var_e13d3736b8856cd9 settext(text);
}

function private function_ee7e6f3ad8730c44(black_hat_data) {
  if(!isDefined(black_hat_data.var_e13d3736b8856cd9)) {
    return;
  }

  black_hat_data.var_e13d3736b8856cd9 hud_util::destroyelem();
  black_hat_data.var_e13d3736b8856cd9 = undefined;
}

function private function_c511d8bb77af850a(black_hat_data) {
  if(black_hat_data.var_3b32f7710e94e243 || black_hat_data.var_c63dc78948d98cb7) {
    function_8a031a8ab0c15721(black_hat_data);
  }

  function_ea54a2d54bed3bb8(black_hat_data);
  black_hat_data.targetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"hash_5ee7124570b94f11", self, black_hat_data.targetent, self, 0, 0);
  function_17c59e04339a161f(black_hat_data);
  black_hat_data.var_3b32f7710e94e243 = black_hat_data.targetent;
  black_hat_data.var_c63dc78948d98cb7 = 1;
}

function private function_8a031a8ab0c15721(black_hat_data) {
  function_f4180144ae0a7ecf(black_hat_data);

  if(isDefined(black_hat_data.targetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(black_hat_data.targetmarkergroup);
    black_hat_data.targetmarkergroup = undefined;
  }

  function_ee7e6f3ad8730c44(black_hat_data);

  if(black_hat_data) {
    black_hat_data.var_3b32f7710e94e243 = undefined;
    black_hat_data.var_c63dc78948d98cb7 = undefined;
  }
}

function private function_3ebf486b28800872(black_hat_data) {
  if(black_hat_data.state != "stowed" && black_hat_data.targetent) {
    function_c511d8bb77af850a(black_hat_data);

    if(self.var_1f395709661e0137) {
      self.var_1f395709661e0137 setscriptablepartstate(#"hash_e5b9d7bf0e2cd120", #"acquired");
    }

    return;
  }

  function_8a031a8ab0c15721(black_hat_data);

  if(self.var_1f395709661e0137) {
    self.var_1f395709661e0137 setscriptablepartstate(#"hash_e5b9d7bf0e2cd120", #"off");
  }
}

function private function_bdb762bca55b5265(black_hat_data) {
  self setclientomnvar("ui_super_hacking_progress", clamp(black_hat_data.var_aa778d21f7d75252 / function_3f9bbe6ef7cf029(black_hat_data), 0, 1));
}

function private function_443d9af0ce83272() {
  self setclientomnvar("ui_super_hacking_progress", 0);
}

function private function_73d2ff9bd016634a(black_hat_data) {
  target_ent = black_hat_data.var_98b9790be7f808ce;
  var_bb518dbbcf4bc35d = black_hat_data.targetref;
  function_ccc96bfbc52ba2bb(black_hat_data);
  var_5e320238033ce8bf = black_hat_data.var_16861543e02db952 ?? function_a368bb34abc087aa(var_bb518dbbcf4bc35d, target_ent);
  utility::callsharedfunc(#"challenges", #"hash_c1ac67fc66891430", "super_black_hat", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"), undefined, istrue(var_5e320238033ce8bf.var_30e7de3d76d5a085), target_ent);
  target_ent.var_c9c451cb47c1bee = gettime();

  if(var_bb518dbbcf4bc35d == "player") {
    thread function_804a23ae7fccc315(black_hat_data, target_ent);
    return;
  }

  thread gamelogic_mp::threadedsetweaponstatbyname(black_hat_data.weaponref, 1, "equipment_steals");
  target_ent.var_1e6b5fa50d2b6d73 = black_hat_data.weaponref;
  target_ent.var_efff1f4e9c80f6a5 = 1;
  target_ent.var_70e5107fa80844df = (black_hat_data.var_4f771571f5fc876e ?? function_40137c7634157753(target_ent)) + 1;
  function_4f6a19bf9c130ab8(target_ent, var_bb518dbbcf4bc35d, target_ent.var_70e5107fa80844df);
  var_5e320238033ce8bf.var_bfc0167eb5f93d9d = target_ent function_7d622cc6e1c4fd5a(var_5e320238033ce8bf.var_96829da7e36878f0);
  target_ent function_31f3397d9a448b16(var_5e320238033ce8bf);
  bundle = black_hat_data.bundle;
  soundevent = var_5e320238033ce8bf.var_30e7de3d76d5a085 ? bundle.var_396477244ef595df : bundle.var_7f4e844e515e0ae9;
  level thread battlechatter_mp::trysaylocalsound(self, soundevent);
  function_4897384019513631(target_ent, var_bb518dbbcf4bc35d, var_5e320238033ce8bf, black_hat_data.weaponref);
  function_3be13921a575c2d4(black_hat_data, target_ent, var_5e320238033ce8bf);
  function_8aa39cd1629aea85(var_5e320238033ce8bf);
  thread function_fc410179f860951e(target_ent, var_bb518dbbcf4bc35d, var_5e320238033ce8bf);
  target_ent thread function_e944ee22d6d82779(var_5e320238033ce8bf.hackduration);
}

function private function_35facb7d868ddf1e(target_ent, var_bb518dbbcf4bc35d) {
  var_d8c364e5b1bcbfbc = level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d];
  var_8233f6be48eaae9d = var_d8c364e5b1bcbfbc.var_b54ffda5b082d46a;
  var_20a64db112c2ad99 = function_a044b7c608d34f7e(target_ent, var_bb518dbbcf4bc35d);

  if(var_20a64db112c2ad99 != 0) {
    return false;
  }

  return !function_f4ccd81edcca6dab(target_ent, var_bb518dbbcf4bc35d);
}

function private function_a044b7c608d34f7e(target_ent, var_bb518dbbcf4bc35d) {
  var_d8c364e5b1bcbfbc = level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d];
  return target_ent.var_70e5107fa80844df % var_d8c364e5b1bcbfbc.var_b54ffda5b082d46a.size;
}

function private function_8aa39cd1629aea85(var_5e320238033ce8bf) {
  loot_id = level.superglobals.staticsuperdata["super_black_hat"].bundle.lootid;

  if(!var_5e320238033ce8bf.var_bfc0167eb5f93d9d && var_5e320238033ce8bf.var_96829da7e36878f0 > 0) {
    thread points::function_f8a0deb1a12da52e(#"blackhat_damage", undefined, loot_id);
  }

  if(var_5e320238033ce8bf.scoreevent) {
    thread points::function_f8a0deb1a12da52e(var_5e320238033ce8bf.scoreevent, undefined, loot_id);
  }
}

function private function_e944ee22d6d82779(var_88d3c3f0a1d6ee69) {
  self endon(#"death_or_disconnect");

  if(var_88d3c3f0a1d6ee69) {
    wait var_88d3c3f0a1d6ee69 * 0.001;
  }

  if(isent(self) && isalive(self)) {
    self.var_b57d118f387faec7 = 0;
  }
}

function private function_31f3397d9a448b16(var_5e320238033ce8bf) {
  if(var_5e320238033ce8bf.var_836e43aa1bc9ce9a) {
    if(!self getscriptableparthasstate(#"hack", #"hash_2ce1c67d1cf880f8")) {
      assertmsg("<dev string:x14a>" + self.classname + "<dev string:x159>");
    }

    if(var_5e320238033ce8bf.var_bfc0167eb5f93d9d) {
      callback::add("killed_body_cloned", &function_7f3a2bf787eb405);
      return;
    }

    self setscriptablepartstate(#"hack", #"hash_2ce1c67d1cf880f8");
  }
}

function private function_7f3a2bf787eb405(params) {
  params.body setscriptablepartstate(#"hack", #"hash_2ce1c67d1cf880f8");
}

function private function_7d622cc6e1c4fd5a(var_9bddbb143777b4eb) {
  if(!var_9bddbb143777b4eb || var_9bddbb143777b4eb == 0) {
    return false;
  }

  if(self.maxhealth) {
    var_53b917216fbc80a8 = self.maxhealth * var_9bddbb143777b4eb;
    return (var_9bddbb143777b4eb == 1 || self.health - var_53b917216fbc80a8 <= 0);
  }

  return self.maxhealth <= 0;
}

function private function_4897384019513631(target_ent, var_bb518dbbcf4bc35d, var_5e320238033ce8bf, weapon_ref) {
  if(var_5e320238033ce8bf.var_c682bb21b0b479dd) {
    thread function_6e6cd8b67cc0b559(target_ent, var_5e320238033ce8bf.hackduration, var_5e320238033ce8bf.var_3a75845dc2e014fb, weapon_ref);
    return;
  }

  var_5e320238033ce8bf.var_fe6111ff085b2063 = 1;
  target_ent thread utility::callsharedfunc(level.var_4486c5fb9db9e222[var_bb518dbbcf4bc35d].callbackcategory, #"hack", var_5e320238033ce8bf, self);
}

function private function_6e6cd8b67cc0b559(target_ent, wait_time, var_fc81b2ac5177993e, weapon_ref) {
  target_ent endon(#"death");
  var_f0f21071d94cee1 = target_ent.team;
  var_dfcb65d17fe2fd44 = target_ent.health;
  target_ent[[utility::getsharedfunc(#"zombie_utils", #"turn_ai")]](self, {
    #state: "brainrot_on", #part: "brainrot"});
  wait wait_time * 0.001;
  target_ent[[utility::getsharedfunc(#"zombie_utils", #"turn_ai_back")]](var_f0f21071d94cee1, "brainrot", "brainrot_off");
  target_ent.skipdeathcount = 1;
  target_ent.health = var_dfcb65d17fe2fd44;
  waitframe();
  target_ent function_5c50f57dc7c80791(self, var_fc81b2ac5177993e, weapon_ref);
}

function private function_5c50f57dc7c80791(attacker, var_fc81b2ac5177993e, weapon_ref) {
  if(var_fc81b2ac5177993e) {
    var_352084feb8221e9c = round(self.maxhealth * var_fc81b2ac5177993e);
    self dodamage(var_352084feb8221e9c, self.origin, attacker, attacker, "MOD_UNKNOWN", weapon_ref, "torso_upper");
  }
}

function private function_fc410179f860951e(target_ent, var_bb518dbbcf4bc35d, var_5e320238033ce8bf) {
  target_ent endon(#"death");
  self endon(#"hash_1b44249e41d54c4d");
  var_4f771571f5fc876e = target_ent.var_70e5107fa80844df;
  hackduration = var_5e320238033ce8bf.hackduration;

  if(hackduration) {
    wait hackduration * 0.001;
  }

  if(target_ent.var_70e5107fa80844df != var_4f771571f5fc876e) {
    return;
  }

  if(var_5e320238033ce8bf.var_51490c6bee880b45) {
    target_ent.var_70e5107fa80844df--;
  }

  if(function_35facb7d868ddf1e(target_ent, var_bb518dbbcf4bc35d)) {
    target_ent.var_efff1f4e9c80f6a5 = undefined;
    function_8bde032086301530(0);
  }
}

function private function_ccc96bfbc52ba2bb(black_hat_data) {
  owner = undefined;

  if(isPlayer(black_hat_data.var_98b9790be7f808ce)) {
    owner = black_hat_data.var_98b9790be7f808ce;
  }

  if(owner) {
    owner utility::function_32b24db3127bff40(#"black_hat", #"off");
    owner utility::function_32b24db3127bff40(#"black_hat", #"hack_success");
  }
}

function function_804a23ae7fccc315(black_hat_data, target) {
  bundle = black_hat_data.bundle;
  black_hat_weapon = black_hat_data.weaponref;
  data = damage_utility::packdamagedata(self, target, 1, black_hat_weapon);
  data.var_7563c9e8d353ca9a = &function_f4e42fe0a77d94b4;
  emp_debuff::apply_emp_struct(data, 0, 1);
  level thread battlechatter_mp::trysaylocalsound(self, bundle.var_7f4e844e515e0ae9);
  gamescore::trackdebuffassist(self, target, black_hat_weapon.basename);
  telemetry_mp::function_594cbdc6a4d8098a(target, black_hat_data.owner, black_hat_data.weaponref, target.var_c9c451cb47c1bee);

  if(bundle.var_2ad1f7a54064db67) {
    target emp_debuff::play_emp_scramble(bundle.var_46cc13ca23ff97dd, 1);
    target utility::function_32b24db3127bff40(#"black_hat", #"jammed");
  }

  if(target.var_f997d7e36fbef3af) {
    foreach(callback in target.var_f997d7e36fbef3af) {
      target[[callback]]();
    }
  }

  target.var_b57d118f387faec7 = 1;
  target.var_efff1f4e9c80f6a5 = 1;
  target.var_dd4aae4990623aea[self getentitynumber()] = gettime();
  target.var_70e5107fa80844df = (black_hat_data.var_4f771571f5fc876e ?? function_40137c7634157753(target)) + 1;
  function_4f6a19bf9c130ab8(target, black_hat_data.targetref, target.var_70e5107fa80844df);
  target thread function_56c1fed3b55a8a5a();
  function_b262ef3b6aea5f88(target, bundle.var_f7dc10c3060ff7e2);

  if(target) {
    target emp_debuff::remove_emp();

    if(bundle.var_2ad1f7a54064db67) {
      target emp_debuff::stop_emp_scramble(bundle.var_46cc13ca23ff97dd, 1);

      if(target getscriptablepartstate(#"black_hat") == #"jammed") {
        target setscriptablepartstate(#"black_hat", #"off");
      }
    }

    if(self && player::isreallyalive(self)) {
      gamescore::untrackdebuffassist(self, target, black_hat_weapon.basename);
      telemetry_mp::function_edb43d25c7bd56c6(target, black_hat_weapon, target.var_c9c451cb47c1bee);
    }

    if(target.var_14a1cc3e3b76a02c) {
      foreach(callback in target.var_14a1cc3e3b76a02c) {
        target[[callback]]();
      }
    }

    target.var_b57d118f387faec7 = undefined;
    target.var_efff1f4e9c80f6a5 = undefined;
    target.var_c9c451cb47c1bee = undefined;
  }
}

function private function_f4e42fe0a77d94b4(data) {
  bundle = level.superglobals.staticsuperdata["super_black_hat"].bundle;
  data.attacker thread points::function_f8a0deb1a12da52e(bundle.var_1205dd579798b374, data.objweapon, bundle.lootid);
}

function private function_b262ef3b6aea5f88(target, duration) {
  target endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait duration;
}

function private function_3be13921a575c2d4(black_hat_data, target_ent, var_5e320238033ce8bf) {
  if(var_5e320238033ce8bf.var_96829da7e36878f0) {
    if(target_ent.maxhealth) {
      target_ent dodamage(target_ent.maxhealth * var_5e320238033ce8bf.var_96829da7e36878f0, self getvieworigin(), self, self, "MOD_UNKNOWN", black_hat_data.weaponref, "torso_upper");
    }
  }
}

function function_67f7849d1b909800(key, var_115cb9b18192655f, var_785b20dd7871f0d2) {
  if(var_115cb9b18192655f) {
    if(!self.var_f997d7e36fbef3af) {
      self.var_f997d7e36fbef3af = [];
    }

    self.var_f997d7e36fbef3af[key] = var_115cb9b18192655f;
  }

  if(var_785b20dd7871f0d2) {
    if(!self.var_14a1cc3e3b76a02c) {
      self.var_14a1cc3e3b76a02c = [];
    }

    self.var_14a1cc3e3b76a02c[key] = var_785b20dd7871f0d2;
  }
}

function function_d77bf7a46d5c6fc4(key) {
  if(self.var_f997d7e36fbef3af) {
    self.var_f997d7e36fbef3af[key] = undefined;
  }

  if(self.var_14a1cc3e3b76a02c) {
    self.var_14a1cc3e3b76a02c[key] = undefined;
  }
}

function function_56c1fed3b55a8a5a() {
  self endon(#"death_or_disconnect");

  while(true) {
    if(!self.var_b57d118f387faec7) {
      return;
    }

    if(self.super.isactive) {
      waitframe();
      continue;
    }

    if(self superbuttonPressed()) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/supers_unavailable");
      }
    }

    waitframe();
  }
}

function function_41c847edf8a2966b() {
  if(self.black_hat_data) {
    black_hat_data = self.black_hat_data;
    return (self getcurrentweapon() == black_hat_data.weaponref);
  }
}

function function_19b1d3d432812bda(var_4c5120256a6273fa) {
  if(isDefined(var_4c5120256a6273fa)) {
    var_76449469140a7d2b = undefined;

    if(var_4c5120256a6273fa == "stowed") {
      var_76449469140a7d2b = 0;
    } else if(var_4c5120256a6273fa == "using") {
      var_76449469140a7d2b = 1;
    } else if(var_4c5120256a6273fa == "hacking") {
      var_76449469140a7d2b = 2;
    }

    if(isDefined(var_76449469140a7d2b)) {
      omnvar_utility::function_85d5f88af471ac4b("ui_super_black_hat_hacking_data", 0, 3, var_76449469140a7d2b);
    }
  }
}

function function_f10d8142d524ac1(ref) {
  targettype = level.var_4486c5fb9db9e222[ref].var_a8b5c5b59e8ce3e6;

  if(!isDefined(targettype)) {
    targettype = -1;
  }

  omnvar_utility::function_85d5f88af471ac4b("ui_super_black_hat_hacking_data", 3, 8, targettype + 1);
}

function function_194c56b6eb0b075e(var_ff61dc169509160c) {
  if(isDefined(var_ff61dc169509160c)) {
    omnvar_utility::function_85d5f88af471ac4b("ui_super_black_hat_hacking_data", 11, 3, var_ff61dc169509160c);
  }
}

function function_8bde032086301530(var_13872b426522c246) {
  if(isDefined(var_13872b426522c246)) {
    omnvar_utility::function_85d5f88af471ac4b("ui_super_black_hat_hacking_data", 14, 3, var_13872b426522c246);
  }
}

function function_e979988ab0a88e01(buttonpressed) {
  omnvar_utility::function_85d5f88af471ac4b("ui_super_black_hat_hacking_data", 17, 1, buttonpressed);
}

function function_6a4dc66cc77c88c1(deathdata) {
  inflictor = deathdata.inflictor;
  victim = deathdata.victim;

  if(inflictor.var_70e5107fa80844df > 0 && isPlayer(inflictor.owner) && player_utility::playersareenemies(inflictor.owner, victim)) {
    inflictor.owner thread points::function_f8a0deb1a12da52e(#"black_hat_kill", deathdata.objweapon, level.superglobals.staticsuperdata["super_black_hat"].bundle.lootid);

    if(inflictor.var_1e6b5fa50d2b6d73 && !isDefined(victim.var_c9c451cb47c1bee)) {
      telemetry_mp::function_594cbdc6a4d8098a(victim, inflictor.owner, inflictor.var_1e6b5fa50d2b6d73, inflictor.var_c9c451cb47c1bee);
    }
  }
}