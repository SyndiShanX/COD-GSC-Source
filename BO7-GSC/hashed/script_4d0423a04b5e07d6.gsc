/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d0423a04b5e07d6.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_2d7afcaab397c334;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace drone_launcher;

function private autoexec main() {
  level callback::add(#"register_super", &init);
  level callback::add(#"hash_244314ef9125e636", &onplayerdeath);
  level callback::add(#"player_damaged", &onplayerdamaged);
}

function init(params) {
  if(!isDefined(supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher"))) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_drone_launcher", undefined, undefined, &begin_use);
  weapons::registerusedcallback(#"drone_launcher", &used);
  weapons::function_2cd25260a11d5e40(#"drone_launcher", &onpullback);
  utility::registersharedfunc(#"drone_launcher", #"hack", &function_8c26023bd26169c8);
  utility::registersharedfunc(#"active_drone", #"hack", &function_ea1d633ed41c456e);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  if(bundle.var_b99a5e45cef63605 > 1) {
    level scriptable::scriptable_addnotifycallback("drone_reload_finished", &function_1eace12fdc647c78);
  }

  setdvarifuninitialized(@ "hash_83cd8e0336b8fec", 0, 0, 1);

  if(level.var_6ee986c6c0f5d22c) {
    setDvar(@ "hash_83cd8e0336b8fec", 1);
  }

  level thread function_bc9eba1afe698427();
}

function function_bc9eba1afe698427() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_9050dcaff6c443eb", 0) && level.var_54c2f5dfe418e393.size > 0) {
      foreach(trigger in level.var_54c2f5dfe418e393) {
        if(trigger && trigger.origin && trigger.radius && trigger.height) {
          cylinder(trigger.origin, trigger.origin + (0, 0, trigger.height), trigger.radius, (1, 1, 0), 0);
        }
      }
    }

    waitframe();
  }
}

function begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  self.var_e70fa9aae35c2659 = bundle.var_e70fa9aae35c2659;
  var_bf755c695dd8baf8 = vehicle_tracking::can_spawn_vehicle(bundle.var_daf16bc64663e298 ?? 3);

  if(var_bf755c695dd8baf8 && bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return var_bf755c695dd8baf8;
}

function private cancel(params) {
  if(self.var_bb76fda8247c793d) {
    foreach(drone in self.var_bb76fda8247c793d) {
      if(drone) {
        drone thread function_29a35e16524e5519(undefined, undefined, 1);
      }
    }

    self.var_bb76fda8247c793d = undefined;
  }

  foreach(drone_launcher in self.var_f51fa21712b0d266) {
    drone_launcher function_8ef85b782b966479(undefined, 1);
    self.var_f51fa21712b0d266 = arrayremove(self.var_f51fa21712b0d266, drone_launcher);
  }

  self.var_f51fa21712b0d266 = undefined;
  self notify(#"hash_1a8fc861af8758cd");
}

function private onpullback(params) {
  if(weapon::function_ecbdce6df0e16a2a(#"drone_launcher")) {
    weapons::denyusage();
  }
}

function used(Launcher) {
  Launcher endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  Launcher.superref = "super_drone_launcher";
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  Launcher.lifetimeendtime = ((bundle.var_551a0d886d7e6e9b ?? 1) + function_bd13fa19d815420c() * (bundle.var_daf16bc64663e298 ?? 3)) * 1000 + gettime();

  if(bundle.var_c09bcb03233e2db3 == #"drone_launcher_pro_mod") {
    Launcher.var_62c15331b77ebc75 = bundle.var_e36b84555e7df1d3 && Launcher.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3);
  }

  Launcher.var_e463b0a79e72711f = [[level.sharedfuncs[#"supers"][#"hash_dc23d30a02afb5f0"]]]();
  Launcher thread weapons::function_6f087ec2ebe4f6a4(&function_8ef85b782b966479);
  Launcher childthread equipment_mp::function_81b73085ebfc1bd(&function_8ef85b782b966479);
  thread function_333f4e9897f3ce58(Launcher);
  var_e737a16e85eb1aea = Launcher.origin;
  Launcher waittill(#"missile_stuck", stuckto);

  if(isent(stuckto) && stuckto ismovingplatform()) {
    Launcher linkTo(stuckto);
  }

  if(bundle.var_e0943ac1082c6f53 || getdvarint(@ "hash_83cd8e0336b8fec", 0)) {
    if(!ispointonnavmesh(Launcher.origin)) {
      var_821eae838b632875 = 1;
    }
  }

  var_e089bd58b8948268 = bundle.var_a0ab78391707dca0;

  if(var_e089bd58b8948268 && distancesquared(Launcher.origin, var_e737a16e85eb1aea) >= pow(var_e089bd58b8948268, 2)) {
    var_821eae838b632875 = 1;
  }

  if(var_821eae838b632875) {
    thread function_1cf869d8f8075549(Launcher, undefined, 1);
    return;
  }

  Launcher function_adc020479da78c8c(self);
  Launcher thread function_77be4c27c0cdbd5c();

  if(Launcher.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = Launcher.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = Launcher.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = Launcher.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    var_15913c55d463f848 = isagent(Launcher.owner);
    Launcher thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, Launcher.team, var_15913c55d463f848);
  }
}

function private function_333f4e9897f3ce58(Launcher) {
  self notify(#"hash_79bb6c330354030c");
  self endon(#"hash_79bb6c330354030c");
  Launcher endon(#"death");
  self waittill(#"disconnect");

  foreach(drone in self.var_bb76fda8247c793d) {
    drone thread function_29a35e16524e5519(undefined, 0, 0);
  }

  foreach(drone_launcher in self.var_f51fa21712b0d266) {
    drone_launcher thread function_8ef85b782b966479(undefined, 0);
  }
}

function function_77be4c27c0cdbd5c() {
  self endon(#"hash_5f24ffe18238819a");
  self endon(#"death");
  self.owner endon(#"disconnect");
  utility::function_969f9f5596dba07a(self, &function_8ef85b782b966479);
  wait self.bundle.var_551a0d886d7e6e9b ?? 1;

  if(!self.owner callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    self.owner callback::add(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }

  self.owner thread function_12aa05888f56a090();
  function_c7620170282b567f(self.bundle);
  thread function_8ef85b782b966479();
}

function private function_c7620170282b567f(bundle) {
  var_b69af7f65ccae26d = function_9c96f6af8e94cee1(bundle);
  var_4b8d213d2cfd8a13 = function_bd13fa19d815420c();

  for(var_4b9bfcf850010551 = 0; var_4b9bfcf850010551 < var_b69af7f65ccae26d; var_4b9bfcf850010551++) {
    var_45cd6945670e4420 = function_4bb113162c63ff9();

    for(var_bdae4d37c836162b = 0; var_bdae4d37c836162b < var_45cd6945670e4420; var_bdae4d37c836162b++) {
      while(self.var_3e0f12057afe35e5 || self.isjammed) {
        waitframe();
      }

      thread function_ce2f163c2b3be6c0(var_bdae4d37c836162b, var_4b9bfcf850010551);
      self.var_c304df1d3b8377f9 = var_bdae4d37c836162b + 1;
      currentinterval = max(var_4b8d213d2cfd8a13 - (self.var_9e87e3028beb60bf ?? 0), 0);
      wait currentinterval;
    }

    if(var_4b9bfcf850010551 == 0 && (bundle.var_e0943ac1082c6f53 || getdvarint(@ "hash_83cd8e0336b8fec", 0))) {
      initialdelay = 1.2;
      self.owner thread function_8cb2d155e28c8365(initialdelay);
    }

    self.var_b51dfec17165959f = var_4b9bfcf850010551 + 1;
    self.var_c304df1d3b8377f9 = 0;

    if(var_b69af7f65ccae26d > 1) {
      function_345fda3f3add16bc(var_4b9bfcf850010551, var_4b8d213d2cfd8a13, var_b69af7f65ccae26d, bundle);
    }
  }
}

function private function_345fda3f3add16bc(var_4b9bfcf850010551, var_4b8d213d2cfd8a13, var_b69af7f65ccae26d, bundle) {
  var_2b87c262f2f6c703 = bundle.var_d8ef26152c07a5ed;
  var_800b9fce93437d4 = bundle.var_dcaa06deea0d0bb2;
  var_cc2ecf188176b14f = var_4b9bfcf850010551 < var_b69af7f65ccae26d - 1;
  var_49b14135a0cee227 = var_cc2ecf188176b14f ? var_800b9fce93437d4 : var_4b8d213d2cfd8a13 + var_800b9fce93437d4;

  if(var_cc2ecf188176b14f) {
    wait var_2b87c262f2f6c703;
    self setscriptablepartstate(#"reload", #"active");
    self waittill(#"reload_finished");
  }

  wait var_49b14135a0cee227;
}

function private function_1eace12fdc647c78(instance, note, param, var_64ffacba090c91be) {
  self notify(#"reload_finished");
}

function private function_4bb113162c63ff9() {
  var_45cd6945670e4420 = self.bundle.var_daf16bc64663e298 ?? 3;

  if(self.var_c304df1d3b8377f9) {
    var_45cd6945670e4420 -= self.var_c304df1d3b8377f9;
  }

  var_f5a39cd2dd959f70 = getdvarint(@ "hash_6a87e9fdaf1b7cdf", 0);

  if(var_f5a39cd2dd959f70 > 0) {
    var_45cd6945670e4420 = var_f5a39cd2dd959f70;
  }

  return var_45cd6945670e4420;
}

function private function_bd13fa19d815420c() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_4b8d213d2cfd8a13 = bundle.drone_launcher_deploy_interval ?? 3.2;

  if(self.bundle.var_c7709714d768097c && self.weapon_object hasattachmenthash(self.bundle.var_c7709714d768097c)) {
    var_4b8d213d2cfd8a13 = self.bundle.var_26ff4cdd43ee1417 ?? 2.3;
  }

  return var_4b8d213d2cfd8a13;
}

function private function_9c96f6af8e94cee1(bundle) {
  var_bd6236302289e513 = bundle.var_b99a5e45cef63605;
  var_4a12505db49ffb63 = self.owner utility::callsharedfunc("super_drone_launcher", #"hash_3e5d87be73b16451") ?? 0;
  var_bd6236302289e513 += var_4a12505db49ffb63;
  var_dc3a4675d4bca229 = var_bd6236302289e513 - (self.var_b51dfec17165959f ?? 0);
  return var_dc3a4675d4bca229;
}

function function_adc020479da78c8c(owner) {
  self setscriptablepartstate(#"visibility", #"show", 0);
  self.bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  self.issuper = 1;
  self.superref = "super_drone_launcher";
  self.superid = self.bundle.id;
  self.owner = owner;
  self.team = owner.team;
  self.var_30656af96b2ac2a4 = [];
  self.add_buff = &add_buff;
  self.remove_buff = &remove_buff;
  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(self, &function_b0376966cd0c2c6a);
  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", self, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);
  self.angles = vectortoangles(vectorNormalize((self.origin - self.spawnpos) * (1, 1, 0)));
  icondata = entityheadicons::function_76fdf2d96729e6eb(self.bundle);
  icondata.offset = 30;
  imageoverride = self.var_30656af96b2ac2a4.size > 0 ? self.bundle.buffedheadicon : undefined;
  self.headiconid = entityheadicons::setheadicon_fieldupgrade(self, imageoverride, undefined, undefined, icondata);
  max_health = self.bundle.maxhealth ?? 150;
  thread damage::monitordamage(max_health, "hitequip", &function_8ef85b782b966479, &function_521d276234d66fba);

  if(!isDefined(owner.var_f51fa21712b0d266)) {
    owner.var_f51fa21712b0d266 = [];
  }

  owner.var_f51fa21712b0d266[owner.var_f51fa21712b0d266.size] = self;
  owner weapons::onequipmentplanted(self, "equip_drone_launcher", &function_8ef85b782b966479);
  self setscriptablepartstate(#"activate", #"activate", 0);
  self setscriptablepartstate(#"active", #"active", 0);
}

function function_521d276234d66fba(damage_data) {
  if(function_32c96a48256124b0(damage_data)) {
    damage_data.damage *= self.bundle.var_f5bc1a6e115b9d2 ?? 1;
  }

  if(function_dbfd923950baaf9b(damage_data)) {
    damage_data.damage *= self.bundle.var_801b4d7dd03079a3 ?? 1;
  }

  return damage_data.damage;
}

function function_32c96a48256124b0(damage_data) {
  return damage_data.inflictor && damage_data.inflictor.var_15472d809015c64d == self;
}

function function_dbfd923950baaf9b(damage_data) {
  return damage_data.attacker == self.owner;
}

function function_8ef85b782b966479(damage_data, var_cdc043ceb443c130) {
  level endon(#"game_ended");

  if(self.is_destroyed) {
    return;
  }

  self.is_destroyed = 1;
  self notify(#"death");
  utility::callsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d", self);

  if(isDefined(damage_data.attacker) && damage_data.attacker != self.owner) {
    if(isPlayer(self.owner)) {
      self.owner thread equipment_utility::function_72a91d0610eb601c(self.superref, #"destroyed", #"destroyed_multiple");
    }

    damage_data.attacker thread points::doscoreevent(#"super_drone_launcher_destroyed", damage_data.objweapon, undefined, undefined, self);
  }

  if(self.owner) {
    self.owner weapons::removeequip(self);

    if(self.owner.var_f51fa21712b0d266) {
      self.owner.var_f51fa21712b0d266 = arrayremove(self.owner.var_f51fa21712b0d266, self);
    }

    if(self.owner function_ea9e8cb54098c946()) {
      bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

      if(bundle.var_8b9eade13fbfb044 && self.owner callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
        self.owner callback::remove(#"hash_c01295ba6fceedef", &cancel);
      }

      self.owner notify(#"hash_1a8fc861af8758cd");
    }

    if(isbrgamemode()) {
      self.owner supers_mp::clearsuper();
    }
  }

  if(self) {
    if(!var_cdc043ceb443c130) {
      self setscriptablepartstate(#"destroy", #"active", 0);
      wait self.bundle.var_4094171eef2bdff4 ?? 0.1;
    }

    if(self) {
      self delete();
    }
  }
}

function function_ce2f163c2b3be6c0(var_8e3ed6aa3ecbadb, var_e850d63576f48f16) {
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");
  assert(var_8e3ed6aa3ecbadb <= 2, "<dev string:x24>");
  var_e91cdbdd691d82d2 = self.bundle.var_18f6603527072ff1;
  assert(isDefined(var_e91cdbdd691d82d2), "<dev string:x58>");
  var_f0f94783530f2b3f = self.var_4cd3e9607eb21843.drone_model ?? self.bundle.var_f54fb8958b991230;
  assert(isDefined(var_f0f94783530f2b3f), "<dev string:xa2>");
  var_41aa90a70f0609ea = undefined;
  var_2872e68f20597b0d = 0;

  switch (var_8e3ed6aa3ecbadb) {
    case 0:
      var_41aa90a70f0609ea = #"launch_1st_drone";
      var_2872e68f20597b0d = 0.4;
      break;
    case 1:
      var_41aa90a70f0609ea = #"launch_2nd_drone";
      var_2872e68f20597b0d = 0.7;
      break;
    case 2:
      var_41aa90a70f0609ea = #"launch_3rd_drone";
      var_2872e68f20597b0d = 0.8;
      break;
    default:
      break;
  }

  self setscriptablepartstate(var_41aa90a70f0609ea, #"launch");
  wait var_2872e68f20597b0d;
  self setscriptablepartstate(var_41aa90a70f0609ea, #"hide");
  spawnorigin = self gettagorigin("j_drone_03", 0, 1);
  spawnangle = self gettagangles("j_drone_03", 0, 1);

  if(self.var_4cd3e9607eb21843.var_c0cd87a7863a50c4) {
    return self[[self.var_4cd3e9607eb21843.var_c0cd87a7863a50c4]](spawnorigin, spawnangle, var_8e3ed6aa3ecbadb, var_e850d63576f48f16);
  }

  drone = spawn_drone(spawnorigin, spawnangle, var_e91cdbdd691d82d2, var_f0f94783530f2b3f, var_8e3ed6aa3ecbadb, var_e850d63576f48f16);

  if(drone) {
    drone.var_62c15331b77ebc75 = self.var_62c15331b77ebc75;
  }

  return drone;
}

function private function_fdbf14cf2546ae79(drone) {
  if(!isDefined(level.var_d4fb6c8f927db90d)) {
    level.var_d4fb6c8f927db90d = [];
  }

  level.var_d4fb6c8f927db90d[level.var_d4fb6c8f927db90d.size] = drone;
  var_a98dfcb2ca5e95bf = [];

  foreach(var_ab003be494980a36 in level.var_d4fb6c8f927db90d) {
    if(isDefined(var_ab003be494980a36)) {
      var_a98dfcb2ca5e95bf[var_a98dfcb2ca5e95bf.size] = var_ab003be494980a36;
    }
  }

  var_c10e71a797c7c859 = getdvarint(@ "hash_9411060b797a40d2", function_5426ab0abe3e55b5());

  if(var_a98dfcb2ca5e95bf.size > var_c10e71a797c7c859) {
    var_65329136b0f53ce2 = max(var_a98dfcb2ca5e95bf.size - var_c10e71a797c7c859, 0);

    for(var_10e8f54ca8343e14 = 0; var_10e8f54ca8343e14 < var_65329136b0f53ce2; var_10e8f54ca8343e14++) {
      var_c85a5366b31f1757 = var_a98dfcb2ca5e95bf[var_10e8f54ca8343e14];
      var_c85a5366b31f1757 function_66eeda40c88833f();
    }
  }

  level.var_d4fb6c8f927db90d = var_a98dfcb2ca5e95bf;
}

function spawn_drone(spawn_origin, spawn_angles, var_e91cdbdd691d82d2, var_f0f94783530f2b3f, var_8e3ed6aa3ecbadb, var_e850d63576f48f16) {
  spawn_data = {
    #modelname: var_f0f94783530f2b3f, #vehicletype: var_e91cdbdd691d82d2, #targetname: "drone_launcher_bomb_drone_" + var_e850d63576f48f16 + "-" + var_8e3ed6aa3ecbadb, #angles: spawn_angles, #origin: spawn_origin
  };
  var_b6b8af0e3de481af = {};
  drone = vehicle_tracking::spawn_vehicle(spawn_data, var_b6b8af0e3de481af);
  drone.var_e463b0a79e72711f = self.var_e463b0a79e72711f;

  if(!isDefined(drone)) {
    debug_print("<dev string:xef>" + spawn_data.targetname + "<dev string:xf1>" + "<dev string:xf4>" + (var_b6b8af0e3de481af.fail ?? "<dev string:x10b>"));

    thread function_8ef85b782b966479();
    return;
  }

  drone endon(#"death");
  drone function_5ac725e74cd15f66(self);
  drone.var_8e3ed6aa3ecbadb = var_8e3ed6aa3ecbadb;
  drone.var_4ad7fb4ebf47f686 = gettime();
  drone.var_71a82a9a92732e40 = drone.origin;
  drone.var_8958572f8db5a345 = 128;
  function_fdbf14cf2546ae79(drone);

  if(!isDefined(self.var_a98dfcb2ca5e95bf)) {
    self.var_a98dfcb2ca5e95bf = [];
  }

  self.var_a98dfcb2ca5e95bf[self.var_a98dfcb2ca5e95bf.size] = drone;

  if(!isDefined(self.owner.var_bb76fda8247c793d)) {
    self.owner.var_bb76fda8247c793d = [];
  }

  self.owner.var_bb76fda8247c793d[self.owner.var_bb76fda8247c793d.size] = drone;
  drone.var_71dba0bd59e7569b = "active_drone";

  if(level.var_36218e71baa7e689) {
    level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = drone;
  }

  if(level.var_5b962e1e56ced11) {
    level.var_1a371ac7284992a5[level.var_1a371ac7284992a5.size] = drone;
    drone.var_b50582a8004f118e = 1;
  }

  drone setnonstick(1);
  drone setnodeploy(1);

  if(getdvarint(@ "hash_9b840ef118910d45", 0)) {
    drone thread function_3341654bbbbed6c6();
    return drone;
  }

  drone thread function_27c4a99167818c57();
  drone thread function_4a25a230d1a8efba();

  drone thread function_dd453ef5b94bed6();

  return drone;
}

function function_4a25a230d1a8efba() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  if(bundle.var_c862525655439c83) {
    thread function_4c834db1017fc373();
    self waittill(#"found_target");
  }

  thread function_438c02f614cccd19();
  thread function_65dcfaef5243b7c3();
  thread function_ec50b5e9b6b01216();
  thread function_5f0e1c7e92bea551();
  thread function_b290501e20b2596b();
  thread vehicle_roads::watch_stuck();
  thread vehicle_roads::watch_interrupt();
  wait 2;
  thread function_52075ab2909789f3();
  thread function_2c63939b0117f247();
}

function private function_52075ab2909789f3() {
  self endon(#"death", #"hash_fd9587ed614226db");

  while(true) {
    utility::waittill_any("vehicleNavSplineInterrupted", "vehicleStuckNavSpline");
    self notify(#"reload_path");
    waitframe();
  }
}

function private function_2c63939b0117f247() {
  self endon(#"death", #"hash_fd9587ed614226db");
  var_ef97a944d7885995 = 10000;
  var_e1b53a0e2422581 = 1;

  for(prevpos = self.origin; true; prevpos = self.origin) {
    wait var_e1b53a0e2422581;

    if(distancesquared(self.origin, prevpos) < var_ef97a944d7885995) {
      self notify(#"reload_path");
    }
  }
}

function function_5ac725e74cd15f66(Launcher) {
  self.issuper = Launcher.issuper;
  self.superref = Launcher.superref;
  self.superid = Launcher.superid;
  self.owner = Launcher.owner;
  self.var_15472d809015c64d = Launcher;
  self.var_54ae3a087350bf6f = 1;
  self.var_4cd3e9607eb21843 = Launcher.var_4cd3e9607eb21843;
  self setotherent(self.owner);
  self.team = Launcher.team;
  self setvehicleteam(self.team);
  vehicle_damage::set_can_damage(1);
  vehicle_damage::function_f22ce6c0cf2d903b(self);
  self.var_834d2fe4fbff807 = Launcher.bundle.var_5b38e3cfff02c448;
  self.weapon_name = Launcher.weapon_name;
  self.var_331f7e56b7a9891b = 1;
  self.var_f2e44aa6b74ea18e = Launcher.birthtime;
  imageoverride = self.var_30656af96b2ac2a4.size > 0 ? Launcher.bundle.buffedheadicon : undefined;
  self.headiconid = entityheadicons::setheadicon_fieldupgrade(self, imageoverride);
  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(self, &function_ea8d7ef1fa4cc9aa);
  max_health = self.health ?? 50;
  thread damage::monitordamage(max_health, "hitequip", &function_29a35e16524e5519, &function_4cfd644e92efdde4);
  self setscriptablepartstate(#"breacher_setup", #"on", 0);
  function_990752ebe0ad52b5();
  self enableplayermarks(#"equipment");

  if(level.teambased) {
    self filteroutplayermarks(self.owner.team);
  } else {
    self filteroutplayermarks(self.owner);
  }

  killcamentity = spawn("script_model", self.origin + anglesToForward(self.angles) * -50 + anglestoup(self.angles));
  killcamentity.angles = self.angles;
  killcamentity linkTo(self);
  self.killcament = killcamentity;

  if(Launcher.bundle.var_26824f9a933a74be) {
    self.var_36a62e391219a1b3 = Launcher.bundle.var_26824f9a933a74be;
  }

  self.var_a5675fc28e71ed9a = Launcher.bundle.var_c74b892376d39dbc;
  vehicle_tracking::register_instance(self);
}

function function_4cfd644e92efdde4(damage_data) {
  return damage_data.damage;
}

function private function_ea9e8cb54098c946() {
  var_1216cd60f48e5525 = !self.var_bb76fda8247c793d || self.var_bb76fda8247c793d.size == 0;
  var_c673b91628fc1d05 = !self.var_f51fa21712b0d266 || self.var_f51fa21712b0d266.size == 0;
  return var_1216cd60f48e5525 && var_c673b91628fc1d05;
}

function function_29a35e16524e5519(damage_data, var_7bf86b7f5cecf76b, var_cdc043ceb443c130) {
  level endon(#"game_ended");

  if(self.is_destroyed) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  self setCanDamage(0);
  self.is_destroyed = 1;

  if(self.owner) {
    if(self.owner.var_bb76fda8247c793d && arraycontains(self.owner.var_bb76fda8247c793d, self)) {
      self.owner.var_bb76fda8247c793d = arrayremove(self.owner.var_bb76fda8247c793d, self);
    }

    if(self.owner function_ea9e8cb54098c946()) {
      if(bundle.var_8b9eade13fbfb044 && self.owner callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
        self.owner callback::remove(#"hash_c01295ba6fceedef", &cancel);
      }

      self.owner notify(#"hash_1a8fc861af8758cd");
    }
  }

  self notify(#"death");

  if(isDefined(damage_data.attacker) && damage_data.attacker != self.owner) {
    damage_data.attacker thread points::doscoreevent(#"super_drone_launcher_bomb_destroyed", damage_data.objweapon, undefined, undefined, self);
  }

  if(self.var_7c58c9a8fee43a3c) {
    self.var_7c58c9a8fee43a3c.var_2f673dbfd4588b5e = undefined;
    self.var_7c58c9a8fee43a3c = undefined;
  }

  if(self) {
    if(!var_cdc043ceb443c130) {
      if(!var_7bf86b7f5cecf76b) {
        self setscriptablepartstate(#"explode", #"on_nodamage", 0);
      }

      wait bundle.var_33a65d1746d3658d ?? 0.1;
    }

    if(self.killcament) {
      self.killcament delete();
    }

    if(self) {
      vehicle_tracking::deregister_instance(self);
      vehicle_tracking::delete_vehicle(self);
    }
  }
}

function function_990752ebe0ad52b5() {
  if(!self hascomponent("p2p")) {
    self addcomponent("p2p");
  }

  if(!self hascomponent("path")) {
    self addcomponent("path");
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  height_offset = bundle.var_96b019e92f7a68cd ?? 35;
  speed_mph = self vehicle_gettopspeedforward(1) ?? 16;
  self vehicle_setspeed(speed_mph);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed_mph));
  self function_eb88c4e66edbc855("p2p", "checkStuck", 1);
  self function_eb88c4e66edbc855("p2p", "stuckDistanceThreshold", 5);
  self function_eb88c4e66edbc855("p2p", "automaticFast", 0);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 30);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 2);
  self function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
  self function_eb88c4e66edbc855("p2p", "steeringMultiplier", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
  self function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentInfluenceRange", 40);
  self function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputSlowDownDistance", 2);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightThreshold", 2);
  self function_eb88c4e66edbc855("path", "advanceOnStart", 1);
  self function_eb88c4e66edbc855("path", "navSplinePathHeightOffset", height_offset);
  self function_eb88c4e66edbc855("path", "radiusToStep", 125);
  self function_eb88c4e66edbc855("path", "warpOnStart", 0);
  self function_eb88c4e66edbc855("path", "useManualSpeed", 1);
  self function_eb88c4e66edbc855("path", "navSplineUseDroneStepMethod", 1);
  self function_eb88c4e66edbc855("path", "stepSpeedFactor", 0);
  self function_eb88c4e66edbc855("path", "stepProximityFactor", 0);
}

function function_438c02f614cccd19() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_8396bca2a15bc8d8 = 10;

  if(bundle.var_23fbb4496155e025) {
    var_9332fc0f7b588353 = bundle.var_23fbb4496155e025 * bundle.var_23fbb4496155e025;
  }

  while(true) {
    function_7ac48080700aa101();
    function_3cd932ffc94a6b40();
    function_e5f07e8eb94f2aca(bundle, var_9332fc0f7b588353);
    reason = utility::waittill_any_timeout(var_8396bca2a15bc8d8, "target_changed", "reached_end_node", "reload_path");

    if(self.var_e97c123d6685d87d && reason == "reload_path") {
      var_a31dc6b7db991d76 = 0;

      foreach(trigger in level.var_54c2f5dfe418e393) {
        if(trigger.type == #"hash_d2c03b65714a93e1" && self istouching(trigger)) {
          var_a31dc6b7db991d76 = 1;
          break;
        }
      }

      if(!var_a31dc6b7db991d76) {
        wait 1;
        reason = utility::waittill_any_timeout(var_8396bca2a15bc8d8, "target_changed", "reached_end_node", "reload_path");
      }
    }

    function_a21ee9ed362cd22f(reason);
  }
}

function function_e5f07e8eb94f2aca(bundle, var_9332fc0f7b588353) {
  if(!bundle.var_23fbb4496155e025 || !bundle.var_4b8f5d7988084b45 || !bundle.var_78046550d184aaef) {
    return;
  }

  var_80a5f7e096aaa9d7 = distance2dsquared(self.origin, self.destination);
  var_a7a91ee1d68fbd59 = self.destination[2] - self.origin[2];

  if(var_80a5f7e096aaa9d7 <= var_9332fc0f7b588353 && var_a7a91ee1d68fbd59 > bundle.var_4b8f5d7988084b45) {
    self vehphys_impulse((0, 0, 1), bundle.var_78046550d184aaef);
  }
}

function function_a21ee9ed362cd22f(reason) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  if(!isDefined(self.var_daddef814cbede91)) {
    self.var_daddef814cbede91 = bundle.var_b775c533c02fc949 ?? 0;
  }

  if(self.var_daddef814cbede91 > 0 && (reason == "timeout" || reason == "reload_path")) {
    if(!isDefined(self.var_9aca10b800e8b1c2)) {
      self.var_9aca10b800e8b1c2 = 1;
    }

    if(self.var_9aca10b800e8b1c2 >= self.var_daddef814cbede91) {
      debug_print("<dev string:xef>" + self.targetname + "<dev string:xf1>" + "<dev string:x10c>");

      thread function_66eeda40c88833f();
    } else {
      debug_print("<dev string:xef>" + self.targetname + "<dev string:xf1>" + "<dev string:x13d>" + reason + "<dev string:x148>" + self.var_9aca10b800e8b1c2 + "<dev string:x14b>" + self.var_daddef814cbede91 + "<dev string:x154>");

      self.var_9aca10b800e8b1c2++;
    }

    return;
  }

  if(self.targetname && reason) {
    debug_print("<dev string:xef>" + self.targetname + "<dev string:xf1>" + "<dev string:x13d>" + reason);
  }
}

function function_7ac48080700aa101() {
  if(self.var_7c58c9a8fee43a3c.origin) {
    self.destination = self.var_7c58c9a8fee43a3c.origin;
    return;
  }

  if(!isDefined(level.var_647eed1bc0140154)) {
    level.var_647eed1bc0140154 = [];
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_45cd6945670e4420 = bundle.var_daf16bc64663e298 ?? 3;
  level.var_647eed1bc0140154[self.team] = rotatevector(level.var_647eed1bc0140154[self.team] ?? (0, 1000, 0), vectortoangles((0, 360 / var_45cd6945670e4420, 0)));
  center_point = level.mapcenter;
  var_820f24a3218841c = 2000;

  if(distance(self.origin, center_point + level.var_647eed1bc0140154[self.team]) > var_820f24a3218841c) {
    center_point = self.origin;
  }

  self.destination = getclosestpointonnavmesh(center_point + level.var_647eed1bc0140154[self.team]);
}

function function_3cd932ffc94a6b40() {
  if(!isDefined(level.var_742fe44c29ce1b30)) {
    level.var_742fe44c29ce1b30 = throttle::throttle_initialize("drone_launcher_spline", 1);
  }

  throttle::throttle_wait_in_queue(level.var_742fe44c29ce1b30, self);

  if(!isDefined(self)) {
    return;
  }

  function_bc9229285cf0f009();
  var_acd1d0de24cfedd6 = 50;
  disttodest = distance(self.origin, self.destination);

  if(disttodest < 500) {
    var_acd1d0de24cfedd6 = disttodest / 10;
  }

  forward_vector = anglesToForward(self.angles);
  start_position = getclosestpointonnavmesh(self.origin);
  var_9ad94f56a280437c = forward_vector;
  goal_position = self.destination;
  var_14196494ad74c38f = (0, 0, 0);
  var_b1d8f9370180cb36 = 200;
  var_29fe8d802ef4103e = 500;
  var_57df39b49bd0c3a0 = 50;
  var_8aed07398d240158 = 0.25;
  var_ae56803786e8ef91 = self.var_d63763ca24363a7a ?? 0;
  var_7e389ac656d3b4aa = "drone";
  var_cb13dd5972eb94bf = "human";
  var_1335ea56474f4302 = 1;
  var_e97c123d6685d87d = self.var_e97c123d6685d87d ? 2 : 1;

  if(self.var_e97c123d6685d87d) {
    assert(level.var_c571213f3d764338, "<dev string:x156>");
  }

  var_ad73dc98288cbce5 = distance(start_position, goal_position);
  function_1d44f32bbd313a67(#"hash_961231b82b703b67", var_ad73dc98288cbce5);
  splinepoints = self findsplinepath(start_position, goal_position, var_b1d8f9370180cb36, var_29fe8d802ef4103e, var_acd1d0de24cfedd6, var_9ad94f56a280437c, var_14196494ad74c38f, var_57df39b49bd0c3a0, var_8aed07398d240158, var_ae56803786e8ef91, var_7e389ac656d3b4aa, var_cb13dd5972eb94bf, var_1335ea56474f4302, var_e97c123d6685d87d);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  if(!splinepoints) {
    var_ae56803786e8ef91 = 1;
    splinepoints = self findsplinepath(start_position, goal_position, var_b1d8f9370180cb36, var_29fe8d802ef4103e, var_acd1d0de24cfedd6, var_9ad94f56a280437c, var_14196494ad74c38f, var_57df39b49bd0c3a0, var_8aed07398d240158, var_ae56803786e8ef91, var_7e389ac656d3b4aa, var_cb13dd5972eb94bf, var_1335ea56474f4302, var_e97c123d6685d87d);

    if(!splinepoints) {
      if(bundle.var_e0943ac1082c6f53 || getdvarint(@ "hash_83cd8e0336b8fec", 0)) {
        if(!self.owner.var_e86b768afd3ad21e) {
          thread function_66eeda40c88833f();
        }
      } else {
        errormsg = "No valid path for Drone Launcher Drone from " + (start_position ?? "undefined") + " to " + (goal_position ?? "undefined") + ". Drone is using NAV_LINK_DRONE traversal and NAV_LAYER_HUMAN layer. " + "Did you configure map traversal nodes and nav_modifier (obstacles) properly?";
        assertmsg(errormsg);
        script::function_2e2007575f92910d(errormsg);
        thread function_66eeda40c88833f();
      }
    }
  }

  if(bundle.var_88d3071e66f14d00 && splinepoints.size <= bundle.var_88d3071e66f14d00) {
    var_102f613e4849c4cd = 1;

    if(splinepoints.size >= 2 && bundle.var_4a6d4306ae110584) {
      var_872cdccc571f75ec = 0;

      for(i = 1; i < splinepoints.size; i++) {
        var_872cdccc571f75ec += distancesquared(splinepoints[i - 1], splinepoints[i]);
      }

      min_dist_squared = bundle.var_4a6d4306ae110584 * bundle.var_4a6d4306ae110584;
      var_102f613e4849c4cd = var_872cdccc571f75ec < min_dist_squared;
    }

    if(var_102f613e4849c4cd) {
      splinepoints = self findsplinepath(start_position, goal_position, var_b1d8f9370180cb36, var_29fe8d802ef4103e, var_acd1d0de24cfedd6, var_9ad94f56a280437c, var_14196494ad74c38f, var_57df39b49bd0c3a0, var_8aed07398d240158, var_ae56803786e8ef91, bundle.var_2960789a1b2f80f9, var_cb13dd5972eb94bf, var_1335ea56474f4302, var_e97c123d6685d87d);
    }
  }

  if(var_e97c123d6685d87d == 2) {
    var_c4f49537939b2c7b = 1;

    if(splinepoints.size >= 48) {
      splinepoints = utility::array_slice(splinepoints, 0, 47);
    } else if(!splinepoints || splinepoints.size < 4) {
      var_c4f49537939b2c7b = 0;
      splinepoints = self findsplinepath(start_position, goal_position, var_b1d8f9370180cb36, var_29fe8d802ef4103e, var_acd1d0de24cfedd6, var_9ad94f56a280437c, var_14196494ad74c38f, var_57df39b49bd0c3a0, var_8aed07398d240158, var_ae56803786e8ef91, var_7e389ac656d3b4aa, var_cb13dd5972eb94bf, var_1335ea56474f4302, var_e97c123d6685d87d - 1);
    }

    if(var_c4f49537939b2c7b) {
      heightoffset = self.var_98c0855bbece064e ?? bundle.var_96b019e92f7a68cd ?? 35;

      for(i = 0; i < splinepoints.size; i++) {
        splinepoints[i] += (0, 0, heightoffset);
      }

      speedmph = self vehicle_gettopspeedforward() ?? 16;
      speedips = utility::mph_to_ips(speedmph);
      var_f2031896fbadeb97 = function_c3ee0922b548bb43(splinepoints, speedips);
      splineid = function_53253e8ea222ed60(splinepoints, var_f2031896fbadeb97, 0);
      self setconfigvalue("path", "catmullRomId", splineid);
      thread function_f9cb2bf4cc4227c4(splinepoints);
    }
  }

  if(splinepoints && getdvarint(@ "hash_9050dcaff6c443eb", 0)) {
    thread vehicle_roads::function_2b723e6a5a86a006(splinepoints, (1, 0, 0));
  }
}

function private function_bc9229285cf0f009() {
  if(!level.var_54c2f5dfe418e393) {
    return;
  }

  var_9b3ff8ba891e4292 = 0;

  foreach(trigger in level.var_54c2f5dfe418e393) {
    switch (trigger.type) {
      case #"hash_d2c03b65714a93e1":
        if(!var_9b3ff8ba891e4292) {
          level.var_c571213f3d764338 = 1;
          var_9b3ff8ba891e4292 = 1;
        }

        break;
      default:
        assertmsg("<dev string:x1f2>");
        break;
    }
  }

  if(var_9b3ff8ba891e4292) {
    self.var_e97c123d6685d87d = 1;
    return;
  }

  self.var_e97c123d6685d87d = 0;
}

function private function_f9cb2bf4cc4227c4(splinepoints) {
  self notify(#"hash_2efa329dd98a209c");
  self endon(#"hash_2efa329dd98a209c");
  assert(self.var_e97c123d6685d87d && level.var_c571213f3d764338, "<dev string:x230>" + "<dev string:x156>");
  self endon(#"death", #"hash_fd9587ed614226db");
  var_f5f0cdb9e21fd885 = 20;
  self.var_fd9f726140780a1d = [];
  self.var_e677af273ecef292 = 0;

  for(i = 0; i < splinepoints.size - 1; i++) {
    var_78a9bbaea0e11692 = splinepoints[i + 1][2] - splinepoints[i][2];

    if(var_78a9bbaea0e11692 > var_f5f0cdb9e21fd885 || var_78a9bbaea0e11692 < var_f5f0cdb9e21fd885 * -1) {
      var_df47dde729f2921c = {
        #var_78a9bbaea0e11692: var_78a9bbaea0e11692, #topoint: splinepoints[i + 1], #frompoint: splinepoints[i]
      };
      self.var_fd9f726140780a1d[self.var_fd9f726140780a1d.size] = var_df47dde729f2921c;
    }
  }

  var_ada681e7f13d46e1 = 35;
  var_da7b217523edd9f9 = 0.38;
  var_af30c1f1baf00242 = 0;
  tracecontents = trace::create_contents(0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0);
  var_5d97acafc6f586f5 = 2500;
  var_352b430571c4ad6f = 200;

  while(self.var_e677af273ecef292 < self.var_fd9f726140780a1d.size) {
    if(distance2dsquared(self.origin, self.var_fd9f726140780a1d[self.var_e677af273ecef292].frompoint) < var_5d97acafc6f586f5) {
      var_78a9bbaea0e11692 = self.var_fd9f726140780a1d[self.var_e677af273ecef292].var_78a9bbaea0e11692;
      currtime = gettime();
      var_1c505c00c9ab1300 = self.var_8b8127423201d25f ? currtime - self.var_8b8127423201d25f > var_352b430571c4ad6f : 1;

      if(var_78a9bbaea0e11692 < 0 && self.origin[2] > self.var_fd9f726140780a1d[self.var_e677af273ecef292].topoint[2]) {
        if(var_af30c1f1baf00242) {
          impulse = maxint(var_ada681e7f13d46e1, int(abs(var_78a9bbaea0e11692 * var_af30c1f1baf00242)));

          if(impulse > 255) {
            impulse = 255;
          }

          self vehphys_impulse((0, 0, -1), impulse, 1);
        } else {
          tracestart = self.origin;
          traceend = self.var_fd9f726140780a1d[self.var_e677af273ecef292].topoint;

          if(!trace::ray_trace_passed(tracestart, traceend, self, tracecontents) && var_1c505c00c9ab1300) {
            self.var_8b8127423201d25f = currtime;
            self vehphys_impulse((0, 0, 1), var_ada681e7f13d46e1, 1);
          }
        }
      } else if(var_78a9bbaea0e11692 > 0 && self.origin[2] < self.var_fd9f726140780a1d[self.var_e677af273ecef292].topoint[2]) {
        if(var_1c505c00c9ab1300) {
          self.var_8b8127423201d25f = currtime;
          impulse = maxint(var_ada681e7f13d46e1, int(abs(var_78a9bbaea0e11692 * var_da7b217523edd9f9)));

          if(impulse > 255) {
            impulse = 255;
          }

          self vehphys_impulse((0, 0, 1), impulse, 1);
        }
      }

      self.var_e677af273ecef292++;
    }

    waitframe();
  }

  self.var_fd9f726140780a1d = [];
  self.var_e677af273ecef292 = 0;
}

function private function_c3ee0922b548bb43(splinepoints, speedips) {
  durations = [];
  assert(splinepoints.size <= 48);

  if(splinepoints.size >= 2) {
    for(index = 0; index < splinepoints.size - 1; index++) {
      currentpoint = splinepoints[index];
      nextpoint = splinepoints[index + 1];
      durations[durations.size] = function_f58660c39afe99d1(currentpoint, nextpoint, speedips);
    }

    durations[durations.size] = durations[durations.size - 1];
  }

  return durations;
}

function private function_f58660c39afe99d1(startpos, endpos, speed) {
  segmentlength = distance(startpos, endpos);
  moverate = segmentlength / speed;

  if(moverate < 0.05) {
    moverate = 0.05;
  }

  return moverate;
}

function function_27c4a99167818c57() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  while(true) {
    new_target = undefined;
    var_ff95459d37aba530 = bundle.drone_launcher_max_range ?? 2500;

    if(self.var_a5675fc28e71ed9a) {
      nearby_players = getplayersinradius(self.origin, var_ff95459d37aba530);
      new_target = function_c0e404cac756f595(nearby_players);
    }

    if(!new_target) {
      var_fdc5e4472f1e2a76 = !self.var_a5675fc28e71ed9a ? getplayersandaiarrayinradius(self.origin, var_ff95459d37aba530) : getaiarrayinradius(self.origin, var_ff95459d37aba530);

      if(bundle.var_bd4ea80813a676b) {
        var_88f4e44ddcaef219 = utility::callsharedfunc(#"guild_drone", #"hash_68c86563573d840e", self.origin, var_ff95459d37aba530) ?? [];
        var_fdc5e4472f1e2a76 = arraycombine(var_fdc5e4472f1e2a76, var_88f4e44ddcaef219);
      }

      new_target = function_c0e404cac756f595(var_fdc5e4472f1e2a76);
    }

    if(new_target && new_target.ridingvehicle) {
      new_target = new_target.ridingvehicle;
    }

    if(self.var_75cc8e75607ef368 && !new_target) {
      new_target = self.owner;
    }

    function_3d34cb86456e9edf(new_target);
    waitframe();
  }
}

function private function_c0e404cac756f595(targets) {
  var_3dfd794abd0de9b4 = sortbydistance(targets, self.origin);

  foreach(current_target in var_3dfd794abd0de9b4) {
    if(function_59fb39487166f319(current_target)) {
      self notify(#"found_target");
      return current_target;
    }
  }
}

function function_59fb39487166f319(target) {
  if(!isDefined(target)) {
    return false;
  }

  if(!isalive(target)) {
    return false;
  }

  if(target.var_1b42fde5e2f63855) {
    return false;
  }

  if(!isDefined(target.team) || target.team === self.team) {
    return false;
  }

  if(isDefined(target.perks["specialty_blindeye"])) {
    return false;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

  if(!bundle.var_c0b947b65cc33158 && target.var_2f673dbfd4588b5e && target.var_2f673dbfd4588b5e != self) {
    return false;
  }

  return true;
}

function function_3d34cb86456e9edf(new_target) {
  if(!isDefined(new_target) && !isDefined(self.var_7c58c9a8fee43a3c)) {
    return;
  }

  if(new_target != self.var_7c58c9a8fee43a3c) {
    if(self.var_7c58c9a8fee43a3c.var_2f673dbfd4588b5e) {
      self.var_7c58c9a8fee43a3c.var_2f673dbfd4588b5e = undefined;
    }

    self.var_7c58c9a8fee43a3c = new_target;

    if(self.var_7c58c9a8fee43a3c) {
      self.var_7c58c9a8fee43a3c.var_2f673dbfd4588b5e = self;
    }

    self notify(#"target_changed");
  }
}

function function_36b71e2e67392a98() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  minimapid = objidpoolmanager::createobjective(bundle.var_a5982b5b2d7f67d2, self.team, 1, 0, 0);
  objidpoolmanager::function_e4d6a71507372662(minimapid, 0);
  function_38c992e07c477802(minimapid, 0);
  var_4c49d70cb8b07d56 = getuavstrengthlevelneutral();

  foreach(player in teams::getfriendlyplayers(self.team, 1)) {
    player thread function_5351b302f159a53b(minimapid, var_4c49d70cb8b07d56);
  }

  level thread function_ccc9ef3293795dc7(minimapid);
  level thread function_f4857bebfa34036b(minimapid);
}

function function_ccc9ef3293795dc7(minimapid) {
  level endon("drone_launcher_returned_objective_id" + minimapid);
  wait self.bundle.var_fa24fe24a9e661e3 ?? 6;
  objidpoolmanager::returnobjectiveid(minimapid);
  level notify("drone_launcher_returned_objective_id" + minimapid);
}

function function_f4857bebfa34036b(minimapid) {
  level endon("drone_launcher_returned_objective_id" + minimapid);
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_826bb6027178b356");
    objidpoolmanager::returnobjectiveid(minimapid);
    level notify("drone_launcher_returned_objective_id" + minimapid);
  }
}

function function_5351b302f159a53b(minimapid, var_4c49d70cb8b07d56) {
  self endon(#"death_or_disconnect");
  level endon("drone_launcher_returned_objective_id" + minimapid);
  level endon(#"game_ended");
  isshown = 1;

  while(true) {
    if(isshown) {
      if(self.radarstrength < var_4c49d70cb8b07d56 || self.empcount) {
        objidpoolmanager::objective_playermask_hidefrom(minimapid, self);
        isshown = 0;
      }
    } else if(self.radarstrength >= var_4c49d70cb8b07d56 && !self.empcount) {
      objidpoolmanager::objective_playermask_addshowplayer(minimapid, self);
      isshown = 1;
    }

    wait 0.5;
  }
}

function function_65dcfaef5243b7c3() {
  self endon(#"death");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_f3bed41e67a166dc = bundle.var_fb31e0ac3f71f0fd ?? 100;
  var_fc788b351b18f5ca = var_f3bed41e67a166dc * var_f3bed41e67a166dc;
  var_5e478c31ce6e6e2d = 0.1;
  var_4631d02733b7547f = 1.2;
  var_c10b4d3501588c5c = 0;

  if(self.explosiondelay) {
    wait self.explosiondelay;
  }

  while(true) {
    if(self.var_7c58c9a8fee43a3c && distancesquared(self.var_7c58c9a8fee43a3c.origin, self.origin) <= var_fc788b351b18f5ca && self.owner != self.var_7c58c9a8fee43a3c) {
      if(!function_3352945073970cb7(self.var_7c58c9a8fee43a3c) && var_c10b4d3501588c5c < var_4631d02733b7547f) {
        var_c10b4d3501588c5c += var_5e478c31ce6e6e2d;
        wait var_5e478c31ce6e6e2d;
        continue;
      }

      if(self.var_62c15331b77ebc75) {
        thread function_36b71e2e67392a98();
      }

      if(isPlayer(self.var_7c58c9a8fee43a3c) && self.owner) {
        self.var_7c58c9a8fee43a3c.var_898e85ceb5f62e0c[self.owner getentitynumber()] = gettime();
      }

      thread function_66eeda40c88833f();
      break;
    }

    waitframe();
  }
}

function private function_3352945073970cb7(target) {
  if(!target) {
    return false;
  }

  tracecontents = trace::create_contents(0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0);
  tracepoints = [target.origin];

  if(isPlayer(target)) {
    tracepoints[tracepoints.size] = target utility::function_f02ebab438642e16();
    tracepoints[tracepoints.size] = target utility::function_68061c3d21a6d57a();
  }

  ignorelist = [self, target];

  for(i = 0; i < tracepoints.size; i++) {
    traceresult = trace::ray_trace(self.origin, tracepoints[i], ignorelist, tracecontents, 0, 0, 0, undefined, self.team);

    if(traceresult["fraction"] > 0.9) {
      return true;
    }
  }

  return false;
}

function function_ec50b5e9b6b01216() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_6a53416b879686fe = (bundle.var_fb31e0ac3f71f0fd ?? 100) + 500;
  var_efe6f8c4b050a268 = var_6a53416b879686fe * var_6a53416b879686fe;

  while(true) {
    if(self.var_7c58c9a8fee43a3c && distancesquared(self.var_7c58c9a8fee43a3c.origin, self.origin) <= var_efe6f8c4b050a268) {
      if(self getscriptablepartstate(#"locked_on") != #"on") {
        self setscriptablepartstate(#"locked_on", #"on", 0);
      }

      self waittill(#"target_changed");
      self setscriptablepartstate(#"locked_on", #"off", 0);
    }

    wait 0.1;
  }
}

function function_66eeda40c88833f() {
  if(self.is_destroyed) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  damage_radius = bundle.var_ae42ee7a7f41300f ?? 150;
  var_a45682402aaf604e = bundle.var_5d9fe5771cddee3d ?? 125;
  var_d795e8197507b57b = bundle.var_5ee07d82b5c7c108 ?? 75;

  if(self.var_4cd3e9607eb21843) {
    var_a45682402aaf604e = self.var_4cd3e9607eb21843.var_b6942603b770a629 ?? var_a45682402aaf604e;
    var_d795e8197507b57b = self.var_4cd3e9607eb21843.var_ce5b6ca4e6c2675c ?? var_d795e8197507b57b;
  }

  if(game_utility::function_ae97372c83da7acc()) {
    var_a45682402aaf604e *= bundle.var_d6460e66e0cafce9 ?? 1;
    var_d795e8197507b57b *= bundle.var_32ba0b3cbbec1e0c ?? 1;
  }

  self radiusdamage(self.origin, damage_radius, var_a45682402aaf604e, var_d795e8197507b57b, self.owner ?? undefined, "MOD_EXPLOSIVE", self.weapon_name);

  if(self.owner) {
    self.owner utility::callsharedfunc("super_drone_launcher", #"hash_a7193167626b402f", {
      #damage_radius: damage_radius, #var_8e3ed6aa3ecbadb: self.var_8e3ed6aa3ecbadb, #origin: self.origin
    });
  }

  self setscriptablepartstate(#"explode", #"on", 0);

  if(self.owner) {
    self.owner callback::callback("drone_destroyed", {
      #drone: self, #origin: self.origin
    });
  }

  thread function_29a35e16524e5519(undefined, 1);
}

function function_5f0e1c7e92bea551() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  lifetime = bundle.var_8e485d52d7b8b72 ?? 0;

  if(self.var_a23474b3f693e18c) {
    lifetime = self.var_a23474b3f693e18c;
  }

  if(lifetime <= 0) {
    return;
  }

  wait lifetime;

  debug_print("<dev string:xef>" + self.targetname + "<dev string:x294>");

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_f702f334aceea61e = bundle.var_f051da120e9e0b83 ?? 0;

  if(var_f702f334aceea61e) {
    thread function_66eeda40c88833f();
    return;
  }

  thread function_29a35e16524e5519();
}

function function_b290501e20b2596b() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_b290501e20b2596b = bundle.var_b38455ab917dca67 ?? 1;

  if(!var_b290501e20b2596b) {
    return;
  }

  radius = 96;

  while(true) {
    var_4049537beff91e38 = getentitylessscriptablearray(undefined, undefined, self.origin, radius, "door");

    foreach(door in var_4049537beff91e38) {
      if(door.sliding_door) {
        door.sliding_door notify(#"trigger", self);
        continue;
      }

      if(door.var_e958f5af05f687d1) {
        door.var_e958f5af05f687d1 notify(#"trigger", self);
      }
    }

    nearestdoor = function_6cf720856f2ecd74(self.origin, radius);

    if(isDefined(nearestdoor) && nearestdoor isscriptableinstance() && nearestdoor scriptabledoorisclosed() && !nearestdoor function_4f79c45e0fd47b7f()) {
      nearestdoor scriptabledooropen("away", self.origin);
    }

    waitframe();
  }
}

function function_522dc7652f4c60a6() {
  self endon(#"death", #"hash_fd9587ed614226db");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  var_522dc7652f4c60a6 = bundle.var_4f00f5de25a28042 ?? 1;

  if(!var_522dc7652f4c60a6) {
    return;
  }

  self vehphys_enablecollisioncallback(1);
  var_922ca61d1748da38 = bundle.var_f0fa8d00422b1610 ?? 3;
  self.var_12780f484f6e7a87 = 0;

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);

    if(impulse > 0) {
      self.var_12780f484f6e7a87++;
    }

    if(self.var_12780f484f6e7a87 > var_922ca61d1748da38) {
      debug_print("<dev string:xef>" + self.targetname + "<dev string:x2bc>");

      thread function_66eeda40c88833f();
      break;
    }

    wait 1;
  }
}

function private function_f2fdd019aa1d97a6(var_2cf21aecf93cffea) {
  var_2cf21aecf93cffea.isjammed = 1;
}

function private function_655bd8caffa5d850(var_2cf21aecf93cffea) {
  var_2cf21aecf93cffea.isjammed = undefined;
}

function private function_b0376966cd0c2c6a(data) {
  self.var_3e0f12057afe35e5 = 1;
  self setscriptablepartstate(#"emped", #"on", 0);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");
  disabletime = bundle.var_bad088ae2f55a5e3 ?? data.inflictor.bundle.var_8a2c2a952c83b5d6 ?? 3;

  if(data.attacker) {
    data.attacker thread utility::callsharedfunc(#"player", #"doscoreevent", #"emped_player");
  }

  if(function_4bb113162c63ff9() > 0) {
    self.lifetimeendtime += disabletime * 1000;
  }

  wait disabletime;

  if(self) {
    self.var_3e0f12057afe35e5 = 0;
    self setscriptablepartstate(#"emped", #"off", 0);
  }
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_1d0c464f713f3bc8") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_1d0c464f713f3bc8", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_5ffd6a7c85f19d10", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      if(isDefined(self.headiconid) && isDefined(self.bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, self.bundle.buffedheadicon, 1);
      }

      self.var_9e87e3028beb60bf = params.bundle.var_114136d1aa809113 ?? undefined;
    }
  }
}

function remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_a43747faa623d1b0)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_a43747faa623d1b0, 1);
        }

        self.var_9e87e3028beb60bf = undefined;
      }
    }
  }
}

function private function_ea8d7ef1fa4cc9aa(data) {
  data.attacker thread points::doscoreevent(#"super_drone_launcher_bomb_destroyed", data.objweapon);
  function_29a35e16524e5519();
}

function private function_ea1d633ed41c456e(hackeffect, attacker) {
  self notify(#"hash_fd9587ed614226db");
  self endon(#"death");

  if(!hackeffect.var_30e7de3d76d5a085 || !attacker) {
    return;
  }

  attacker endon(#"disconnect");

  if(self.owner && isPlayer(self.owner)) {
    self.owner thread equipment_utility::function_364a1a0e0c018518("super_drone_launcher", #"hash_fafbc443e86409a2");
    self.owner.var_bb76fda8247c793d = arrayremove(self.owner.var_bb76fda8247c793d, self);
  }

  self.owner = attacker;
  self setotherent(attacker);
  self.team = attacker.team;
  self setvehicleteam(attacker.team);
  self setscriptablepartstate(#"breacher_setup", #"on", 0);
  self setscriptablepartstate(#"hacked", #"stolen", 0);
  self enableplayermarks(#"equipment");

  if(level.teambased) {
    self filteroutplayermarks(self.owner.team);
  } else {
    self filteroutplayermarks(self.owner);
  }

  self.var_70e5107fa80844df = self.var_15472d809015c64d.var_70e5107fa80844df;
  thread function_27c4a99167818c57();
  thread function_4a25a230d1a8efba();
}

function function_8c26023bd26169c8(hackeffect, attacker) {
  self notify(#"hash_5f24ffe18238819a");
  self endon(#"death");

  if(!hackeffect.var_30e7de3d76d5a085 || !attacker) {
    return;
  }

  attacker endon(#"disconnect");

  if(self.owner && isPlayer(self.owner)) {
    self.owner thread equipment_utility::function_364a1a0e0c018518("super_drone_launcher", #"hash_582158a7b0e57770");
  }

  equipment_interact::function_2e1b95de8d0440b9();

  if(self.drone_launcher) {
    self.drone_launcher thread function_8ef85b782b966479();
  }

  if(self.owner) {
    self.owner.var_f51fa21712b0d266 = arrayremove(self.owner.var_f51fa21712b0d266, self);
  }

  self.owner = attacker;
  self.team = attacker.team;

  if(!isDefined(self.owner.var_f51fa21712b0d266)) {
    self.owner.var_f51fa21712b0d266 = [];
  }

  self.owner.var_f51fa21712b0d266[self.owner.var_f51fa21712b0d266.size] = self;

  if(level.teambased) {
    self filteroutplayermarks(attacker.team);
  } else {
    self filteroutplayermarks(attacker);
  }

  utility::callsharedfunc(#"jamming_system", #"hash_bdfef7c0d312ab04", self);
  thread function_77be4c27c0cdbd5c();
  self setscriptablepartstate(#"hacked", #"stolen", 0);

  foreach(var_ab003be494980a36 in self.var_a98dfcb2ca5e95bf) {
    var_ab003be494980a36 function_ea1d633ed41c456e(hackeffect, attacker);
  }

  if(self.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = self.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = self.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = self.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, self.team);
  }
}

function function_4c834db1017fc373() {
  self endon(#"death", #"hash_fd9587ed614226db");
  self endon(#"found_target");
  self function_eb88c4e66edbc855("p2p", "stopAtGoal", 1);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 30);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", 1);
  origin = self.origin;

  while(true) {
    var_aa26cba92542869c = origin + (0, 0, 52.5);
    self function_eb88c4e66edbc855("p2p", "goalPoint", var_aa26cba92542869c);
    self waittill(#"near_goal");
  }
}

function function_12aa05888f56a090() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_1a8fc861af8758cd");

  if(callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::remove(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function debug_print(message) {
  if(getdvarint(@ "hash_1095c4c642357690", 0)) {
    iprintln(message);
  }
}

function function_3341654bbbbed6c6() {
  self endon(#"death");
  self endon(#"found_target");
  self function_eb88c4e66edbc855("<dev string:x2da>", "<dev string:x2de>", 1);
  self function_eb88c4e66edbc855("<dev string:x2da>", "<dev string:x2e9>", 30);
  self function_eb88c4e66edbc855("<dev string:x2da>", "<dev string:x2f7>", 1);
  origin = self.origin;

  while(true) {
    var_aa26cba92542869c = origin + (0, 0, 52.5);
    self function_eb88c4e66edbc855("<dev string:x2da>", "<dev string:x313>", var_aa26cba92542869c);
    self waittill(#"near_goal");
  }
}

function function_dd453ef5b94bed6() {
  self endon(#"death");

  while(true) {
    if(self.var_7c58c9a8fee43a3c) {
      line(self.origin, self.var_7c58c9a8fee43a3c.origin, (1, 0, 0));
    }

    waitframe();
  }
}

function onplayerdamaged(data) {
  if(data.objweapon.var_25b0062cbe4d9c99 == #"drone_launcher" && data.victim && data.eattacker && player::isreallyalive(data.victim)) {
    if(!data.victim player_utility::isenemy(data.eattacker)) {
      return;
    }

    info = {
      #var_f2e44aa6b74ea18e: data.einflictor.var_f2e44aa6b74ea18e, #hittime: gettime(), #objweapon: data.objweapon, #player: data.eattacker
    };
    attackerentnum = data.eattacker.entnum ?? utility::get_entity_number(data.eattacker);

    if(!isDefined(data.victim.var_268c314ec3159b15)) {
      data.victim.var_268c314ec3159b15 = [];
    }

    data.victim.var_268c314ec3159b15[attackerentnum] = info;
    data.eattacker thread points::doscoreevent(#"hash_280efb2a42584eca", data.objweapon);
  }
}

function onplayerdeath(data) {
  foreach(entry in data.victim.var_268c314ec3159b15) {
    attacker = entry.player;

    if(!attacker) {
      continue;
    }

    if(isnumber(entry.hittime) && gettime() - entry.hittime < 5000) {
      if(attacker != data.attacker) {
        attacker thread points::doscoreevent(#"super_drone_launcher_assist", undefined);
      }

      if(data.objweapon != entry.objweapon) {
        attacker thread gamelogic_mp::threadedsetweaponstatbyname(entry.objweapon, 1, "kills");
      }

      attacker telemetry_mp::function_89a5d8fb8ed3a4fe(data, attacker, entry.var_f2e44aa6b74ea18e, entry.objweapon);
    }
  }

  if(data.victim) {
    data.victim.var_48b94f3a701a8500 = [];
  }

  inflictor = data.inflictor;

  if(data.objweapon.var_25b0062cbe4d9c99 == #"drone_launcher" && !inflictor.var_15472d809015c64d.var_1c86ff2a06f6e86b) {
    if(inflictor.var_15472d809015c64d && inflictor.owner) {
      inflictor.var_15472d809015c64d.var_1c86ff2a06f6e86b = 1;
      inflictor.owner thread points::doscoreevent(#"drone_launcher_3_kills", data.objweapon);
    }
  }
}

function private function_a31bf077b88f64ce(params) {
  inflictor = params.einflictor;
  victim = params.victim;

  if(inflictor.superref == "super_drone_launcher") {
    if(victim.var_e70fa9aae35c2659 && victim == self) {
      params.idamage *= victim.var_e70fa9aae35c2659;
      return;
    }

    if(inflictor.var_36a62e391219a1b3) {
      params.idamage *= params.einflictor.var_36a62e391219a1b3;
    }
  }
}

function private function_8cb2d155e28c8365(initialdelay) {
  self notify(#"hash_8e8b419e63818435");
  self endon(#"hash_8e8b419e63818435");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_e86b768afd3ad21e = 1;
  wait initialdelay;
  currenttimems = gettime();
  var_620e4366d89d77e3 = 22500;
  var_f9ded15c54a2f5d0 = 2500;
  var_7b5db0f5f513d3f5 = 1000;
  dronelocations = [];
  var_336b972931b2dc11 = 0;

  foreach(drone in self.var_bb76fda8247c793d) {
    dronelocations[dronelocations.size] = drone.origin;

    if(!var_336b972931b2dc11 && currenttimems - drone.var_4ad7fb4ebf47f686 > var_7b5db0f5f513d3f5 && distancesquared(drone.var_71a82a9a92732e40, drone.origin) < var_620e4366d89d77e3) {
      var_336b972931b2dc11 = 1;
    }
  }

  if(var_336b972931b2dc11) {
    for(i = 0; i < dronelocations.size; i++) {
      for(j = i + 1; j < dronelocations.size; j++) {
        if(distancesquared(dronelocations[i], dronelocations[j]) < var_f9ded15c54a2f5d0) {
          thread function_1cf869d8f8075549(undefined, undefined, 1);
          self.var_e86b768afd3ad21e = 0;
          return;
        }
      }
    }
  }

  self.var_e86b768afd3ad21e = undefined;
}

function private function_1cf869d8f8075549(var_513aa0bbc68f7e1b, var_d1c8b816b9822fbf, shouldrefund) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(var_513aa0bbc68f7e1b) {
    var_513aa0bbc68f7e1b thread function_8ef85b782b966479(undefined, 0);
  }

  if(var_d1c8b816b9822fbf) {
    var_d1c8b816b9822fbf thread function_66eeda40c88833f();
  }

  if(!var_513aa0bbc68f7e1b && !var_d1c8b816b9822fbf) {
    foreach(drone in self.var_bb76fda8247c793d) {
      drone thread function_29a35e16524e5519(undefined, 0, 0);
    }

    self.var_bb76fda8247c793d = undefined;

    foreach(drone_launcher in self.var_f51fa21712b0d266) {
      drone_launcher thread function_8ef85b782b966479(undefined, 0);
    }

    self.var_f51fa21712b0d266 = undefined;
  }

  if(shouldrefund && !isai(self)) {
    supers_mp::refundsuper();
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_drone_launcher");

    if(bundle.var_78b610b38089e834 && isPlayer(self)) {
      hud_message::showerrormessage(%"hash_1d00b68283542718");
    }
  }
}