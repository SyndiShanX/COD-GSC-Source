/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_370d11cca09b32b0.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\emp_debuff;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\weapon;
#using scripts\mp\utility\weapon_utility;

#namespace namespace_1d8dd3b4eadef62b;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_stealth_perks"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_stealth_perks", &function_c070f3bb99a0ede8, &function_e552219968010c19, &begin_use, &function_19f42d9dba97596b, undefined, undefined, undefined);
  supers_mp::function_19492daedcf2689a("super_stealth_perks", &function_2fce8aef8488612);
  level callback::add(#"player_death", &on_player_death);
}

function on_player_death(params) {
  if((isPlayer(params.attacker) || isagent(params.attacker)) && params.attacker function_c11a882197727aee()) {
    params.attacker function_b7522f5432104830(params);
  }
}

function function_c11a882197727aee() {
  return supers_mp::getcurrentsuperref() == "super_stealth_perks" && supers_mp::issuperinuse();
}

function function_c070f3bb99a0ede8() {}

function function_e552219968010c19() {}

function begin_use() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_stealth_perks");
  assert(isDefined(bundle), "<dev string:x24>");
  result = utility::waittill_any_in_array_or_timeout(["death", "disconnect"], 0.2121);

  if(result != "timeout") {
    return false;
  }

  self.var_7eba2618f941d234 = 0;
  activate();
  return true;
}

function function_2fce8aef8488612(superinfo) {
  var_6a156066c04d7a5 = 0;
  bundle = level.superglobals.staticsuperdata["super_stealth_perks"].bundle;

  if(bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_stealth_perks", bundle.var_c7709714d768097c)) {
    assert(bundle.var_cd182e5bd9f80bea, "<dev string:x81>");
    var_6a156066c04d7a5 = bundle.var_cd182e5bd9f80bea ?? 10;
  }

  return superinfo.staticdata.usetime + var_6a156066c04d7a5;
}

function function_19f42d9dba97596b(fromdeath, attacker) {
  deactivate();
}

function function_7b32246a76067ab5() {
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
    #postfxbundlename: % "sat_mp_stealth_perks"}, 1, 1);
}

function function_12945fbc24ae45f0() {
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
    #postfxbundlename: % "sat_mp_stealth_perks"});
}

function function_b7522f5432104830(params) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_stealth_perks");
  var_655f71cab9fadd41 = bundle.var_1ea280707fa9126b ?? 4;
  objweapon = params.objweapon;

  if(!weapon_utility::isbulletweapon(objweapon) && !weapon::function_1344ad15d2d7bd21(objweapon)) {
    if(weapon::iskillstreakweapon(objweapon)) {
      return;
    }

    if(weapon_utility::function_c1972d0d01397a22(objweapon) || weapon_utility::function_186e07887b6bbeb1(objweapon)) {
      return;
    }

    isthrowingknife = weapon::function_e1a6c47f66c6de20(objweapon);

    if((weapon_utility::isgrenadeweapon(objweapon) || weapon_utility::isoffhandweapon(objweapon)) && !isthrowingknife) {
      return;
    }

    switch (params.meansofdeath) {
      case #"hash_19fbc34dda39832e":
      case #"hash_1b5395c651f95456":
      case #"hash_61e42661ac27b9f2":
      case #"hash_a5123f4d02745600":
        break;
      default:
        if(!isthrowingknife) {
          return;
        }

        break;
    }
  }

  self.var_7eba2618f941d234++;

  if(self.var_7eba2618f941d234 == 3) {
    thread points::doscoreevent(#"sound_veil_triple");
  }

  thread points::function_f8a0deb1a12da52e(#"sound_veil_kill", undefined, bundle.lootid);
  self stoplocalsound("fup_mute_field_extend_plr");
  self playlocalsound("fup_mute_field_extend_plr");
  supers_mp::function_9f116b8da4a01a94(var_655f71cab9fadd41);
}

function activate() {
  self.var_72b61792b6ee117a = [];
  superinfo = supers_mp::getcurrentsuper();
  var_50ea59bb1ee006a2 = superinfo.staticdata.objweapon;
  telemetry_mp::function_80a95f340a7c8f67(self, self, var_50ea59bb1ee006a2, 0);

  foreach(var_1d177686ea22f45a in ["specialty_canvas_sneakers", "specialty_ghost", "specialty_coldblooded_and_hidden"]) {
    if(isDefined(self.perks[var_1d177686ea22f45a])) {
      continue;
    }

    perk::giveperk(var_1d177686ea22f45a);
    self.var_72b61792b6ee117a[self.var_72b61792b6ee117a.size] = var_1d177686ea22f45a;
  }

  bundle = supers::function_5ffd3dfa9cc1e8de("super_stealth_perks");

  if(bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_stealth_perks", bundle.var_e36b84555e7df1d3)) {
    player::function_e4f77222086e66b(1);
  }

  function_7b32246a76067ab5();
  var_b3ae7e591a3b7d2d = bundle.var_69f6dbcc11db6bb ?? 0;

  if(var_b3ae7e591a3b7d2d) {
    function_66ceeedaef99bfea(bundle.var_300c083dcc2e6224 ?? 0);
  }

  self.var_d342c9285c347435 = 1;
  self setscriptablepartstate(#"hash_88d9be08a7108afe", #"on", 0);
}

function private function_66ceeedaef99bfea(duration) {
  emp_debuff::add_emp_ent(self);
  self.var_300c083dcc2e6224 = duration;
  thread function_d954a3bcacba390a();
}

function private function_d954a3bcacba390a() {
  self endon(#"hash_bba2cc9f766be8a0");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"emp_applied");
    self.var_fd27fa43eb22014c = 1;

    foreach(var_36ce6004adc672c3 in self.var_72b61792b6ee117a) {
      perk::removeperk(var_36ce6004adc672c3);
    }

    function_12945fbc24ae45f0();
    self setscriptablepartstate(#"hash_88d9be08a7108afe", #"off", 0);

    if(self.var_300c083dcc2e6224 > 0) {
      wait self.var_300c083dcc2e6224;
    } else {
      self waittill(#"emp_removed");
    }

    self.var_fd27fa43eb22014c = undefined;

    foreach(var_163a13774caef3d5 in self.var_72b61792b6ee117a) {
      perk::giveperk(var_163a13774caef3d5);
    }

    function_7b32246a76067ab5();
    self setscriptablepartstate(#"hash_88d9be08a7108afe", #"on", 0);
  }
}

function deactivate() {
  superinfo = supers_mp::getcurrentsuper();
  var_50ea59bb1ee006a2 = superinfo.staticdata.objweapon;
  telemetry_mp::function_c4080f7bf60d4131(self, var_50ea59bb1ee006a2, 0);

  foreach(var_36ce6004adc672c3 in self.var_72b61792b6ee117a) {
    perk::removeperk(var_36ce6004adc672c3);
  }

  bundle = supers::function_5ffd3dfa9cc1e8de("super_stealth_perks");

  if(bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_stealth_perks", bundle.var_e36b84555e7df1d3)) {
    player::function_e4f77222086e66b(0);
  }

  function_12945fbc24ae45f0();
  self.var_72b61792b6ee117a = undefined;
  self notify(#"hash_bba2cc9f766be8a0");
  self.var_7eba2618f941d234 = undefined;
  self.var_d342c9285c347435 = undefined;
  self.var_9f977223c1d2bf5 = gettime();
  self playlocalsound("fup_mute_field_end_plr");
  self setscriptablepartstate(#"hash_88d9be08a7108afe", #"off", 0);
}