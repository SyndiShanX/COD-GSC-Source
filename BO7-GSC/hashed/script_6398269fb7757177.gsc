/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6398269fb7757177.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_3c8ea7f78632414c;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;

#namespace honeypot;

function function_8a1e4a1295179fbc() {
  hud_message::showerrormessage(%"t10_splashes/honeypot_activated");
  thread function_438c7d57533a5ac7();
  function_7430e2193f64e1e3();
  callback::add(#"player_disconnect", &onplayerdisconnect);
  battlechatter_mp::function_f3ffc3fa6aa3a992();
  self sethoneypotactive(1);
  self.var_7cc8a103782afa4c = 0;
  function_2fc19bc354eea0bf();
  self.var_ff8191a6766785f6 = 1;
  return true;
}

function function_2fc19bc354eea0bf() {
  audioplayer = spawn("script_model", self.origin);
  audioplayer setModel(supers_mp::getcurrentsuper().staticdata.bundle.var_1281686a0d5dfb49);
  audioplayer setotherent(self);
  audioplayer linkTo(self, "tag_origin", (0, 0, 0), (0, 0, 0));
  audioplayer setscriptablepartstate(#"hash_f5c739735d99506c", #"on", 0);
  thread function_6274387a1a09c5ad(audioplayer);
}

function function_6274387a1a09c5ad(audioplayer) {
  self waittill(#"hash_8de8a2e421bc94c1");
  audioplayer delete();
}

function function_9e58ff472f719f2c(attacker) {
  callback::remove(#"player_disconnect", &onplayerdisconnect);

  if(isDefined(attacker) && attacker != self) {
    attacker thread points::doscoreevent(#"super_honeypot_killed");
  }

  function_3fcfdc930c3d1aa7();

  if(self.ishvt) {
    outline::_hudoutlineviewmodelenable("outlinefill_friendly_hvt", 0);
  }

  self sethoneypotactive(0);
  self.var_7cc8a103782afa4c = undefined;
  self notify(#"hash_8de8a2e421bc94c1");
  self.var_ff8191a6766785f6 = undefined;
  self.var_37986f991e47f03 = gettime();
  return false;
}

function onplayerdisconnect(params) {
  self notify(#"hash_8de8a2e421bc94c1");
  function_3fcfdc930c3d1aa7();
}

function private function_438c7d57533a5ac7() {
  self endon(#"death");
  var_b16fa48da2276d94 = supers_mp::getcurrentsuper();
  var_23e4341e30d5cbbc = var_b16fa48da2276d94.staticdata.objweapon;
  wait var_b16fa48da2276d94.staticdata.usetime;
  thread points::doscoreevent(#"super_honeypot_survive", var_23e4341e30d5cbbc);
}

function function_894a81aaf80f7b0b(victim) {
  attacker = self;
  superinfo = attacker supers_mp::getcurrentsuper();
  var_23e4341e30d5cbbc = superinfo.staticdata.objweapon;
  attacker points::function_aa3f27bc29d005fc(#"super_honeypot_kill", var_23e4341e30d5cbbc);
  attacker.var_bf16e02ff43a6a37 = 1;
  attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_23e4341e30d5cbbc, 1, "debuff_kills");
  attacker telemetry_mp::function_89a5d8fb8ed3a4fe(undefined, attacker, superinfo.usestarttime, var_23e4341e30d5cbbc);
  victim thread gamelogic_mp::threadedsetweaponstatbyname(var_23e4341e30d5cbbc, 1, "killed_while_debuffed_by", undefined, attacker);
  attacker.var_7cc8a103782afa4c += 1;

  if(attacker.var_7cc8a103782afa4c == 3) {
    attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"honeypot_triple", var_23e4341e30d5cbbc);
    attacker thread battlechatter_mp::trysaylocalsound(self, #"bc_combat_killfirm_signal_lure", 0.75);
    attacker.var_f35bae2c4488483b = 1;
  }
}

function private function_7430e2193f64e1e3() {
  self.var_bae627af17551c5c = objidpoolmanager::requestobjectiveid(1);
  objid = self.var_bae627af17551c5c;
  objidpoolmanager::function_e4d6a71507372662(objid, 0);
  var_b16fa48da2276d94 = supers_mp::getcurrentsuper();
  bundle = var_b16fa48da2276d94.staticdata.bundle;
  minimapicon = bundle.minimapicon ?? "hud_icon_death_spawn";
  objidpoolmanager::objective_add_objective(objid, "invisible", self.origin, minimapicon);
  objective_setminimapiconsize(objid, "icon_regular");
  objective_setplayintro(objid, 0);
  objective_setrotateonminimap(objid, 1);
  objective_setbackground(objid, 1);
  objective_state(objid, "active");
  objective_setpings(objid, 1);
  objective_settint(objid, 255, 100, 100);

  if(level.teambased) {
    foreach(player in level.players) {
      if(player.team != self.team) {
        objective_addclienttomask(objid, player);
      }
    }

    objective_setownerteam(objid, self.team);
  } else {
    foreach(player in level.players) {
      objective_addclienttomask(objid, player);
    }

    objective_setownerclient(objid, self);
  }

  var_84f33108a5a7c55b = istrue(bundle.var_7cd7c5240d25d7e6);

  if(var_84f33108a5a7c55b) {
    objective_addclienttomask(objid, self);
  } else {
    objective_removeclientfrommask(objid, self);
  }

  objective_showtoplayersinmask(objid);
  self.var_241e30c3cb7bc138 = objidpoolmanager::requestobjectiveid(1);
  objid = self.var_241e30c3cb7bc138;
  objidpoolmanager::function_e4d6a71507372662(objid, 0);
  objective_icon(objid, minimapicon);
  objective_setminimapiconsize(objid, "icon_regular");
  objective_setplayintro(objid, 1);
  objective_onentity(objid, self);
  objective_setrotateonminimap(objid, 1);
  objective_setbackground(objid, 0);
  objective_state(objid, "active");
  objective_setpings(objid, 1);
  objective_addclienttomask(objid, self);
  objective_showtoplayersinmask(objid);
  thread function_af0cd279ada55a9c();
}

function private function_3fcfdc930c3d1aa7() {
  if(isDefined(self.var_bae627af17551c5c)) {
    self notify(#"remove_waypoint");
    objidpoolmanager::returnobjectiveid(self.var_bae627af17551c5c);
    objidpoolmanager::returnobjectiveid(self.var_241e30c3cb7bc138);
    self.var_bae627af17551c5c = undefined;
    self.var_241e30c3cb7bc138 = undefined;
  }
}

function private function_ec59f3dd08596b39() {
  outline::_hudoutlineviewmodelenable("outlinefill_nodepth_orange", 0);
  wait 0.5;
  outline::_hudoutlineviewmodeldisable();
}

function private function_af0cd279ada55a9c() {
  self endon(#"death");
  self endon(#"remove_waypoint");
  var_b16fa48da2276d94 = supers_mp::getcurrentsuper();
  bundle = var_b16fa48da2276d94.staticdata.bundle;
  revealinterval = bundle.var_fa307a0d5bb87279 ?? 0;
  var_9f47d3d739e659ff = istrue(bundle.var_5f199007b2336602);

  while(true) {
    objidpoolmanager::update_objective_position(self.var_bae627af17551c5c, self.origin);

    if(revealinterval == 0) {
      waitframe();
      continue;
    }

    objective_ping(self.var_bae627af17551c5c);
    objective_ping(self.var_241e30c3cb7bc138);

    if(var_9f47d3d739e659ff) {
      thread function_ec59f3dd08596b39();
    }

    wait revealinterval;
  }
}