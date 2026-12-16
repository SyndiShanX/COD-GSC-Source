/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\disguise.gsc
****************************************************/

#using script_4f9ce8d249a99f4a;
#using script_636b34758a0fb434;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\disguise_controller;
#using scripts\mp\execution;
#using scripts\mp\hud_message;
#using scripts\mp\operator;

#namespace disguise;

function disguise_init() {
  level.var_f2ee834629c13a05 = spawnStruct();
  function_33f3b3d6ca1b9905();

  if(level.mapname == "mp_br_mechanics" && getdvarint(@ "hash_8fa9d384348cb11b", 0)) {
    concealprefab = getEnt("player_conceal", #targetname);
    concealclip = spawn("script_model", (0, 0, 0));
    concealclip.angles = (0, 0, 0);
    concealclip clonebrushmodeltoscriptmodel(concealprefab);
    concealclip dontinterpolate();
    level.var_f2ee834629c13a05.concealclip = concealclip;
  }

  level.var_472bbfc72aecc961 = &function_7671f848d2296f12;
}

function private function_7671f848d2296f12(event) {
  if(!isDefined(event.type) || !isPlayer(event.entity)) {
    return;
  }

  if(event.type != "bulletwhizby" && event.type != "damage") {
    return;
  }

  if(!event.entity function_bc13e7208281eb0c()) {
    return;
  }

  event.entity disguise_finished();
  self setbattlechatterflag("target_was_disguised", 1, 5);
}

function function_33f3b3d6ca1b9905() {
  if(!isDefined(level.var_f2ee834629c13a05)) {
    return;
  }

  level.var_f2ee834629c13a05.disguises = [];
  function_61441cda31a90067("alqatala", %"milsim_eastern_1", %"fu_disguise_aq", "vestlight", "milhvygr");
  function_61441cda31a90067("shadowcompany", %"milsim_eastern_1", %"fu_disguise_shadow", "nylon", "millghtgr");
  function_61441cda31a90067("konnig", %"milsim_eastern_1", %"fu_disguise_konnig", "nylon", "millghtgr");

  if(utility::issharedfuncdefined(#"disguise", #"hash_5880576d3a19b4e8")) {
    utility::callsharedfunc(#"disguise", #"hash_5880576d3a19b4e8");
  }
}

function function_505bc569e1ba6100(factionname) {
  assert(isDefined(level.var_f2ee834629c13a05.disguises[factionname]), "<dev string:x24>");
  return level.var_f2ee834629c13a05.disguises[factionname];
}

function function_5f908a51fd953cec(factionname) {
  assert(isDefined(level.var_f2ee834629c13a05.disguises[factionname]), "<dev string:x24>");
  return level.var_f2ee834629c13a05.disguises[factionname].skin;
}

function function_61441cda31a90067(key, operator, skin, cloth, gear) {
  outfitstruct = spawnStruct();
  outfitstruct.operator = operator;
  outfitstruct.skin = skin;
  outfitstruct.cloth = cloth;
  outfitstruct.gear = gear;
  level.var_f2ee834629c13a05.disguises[key] = outfitstruct;
}

function function_799e75a619199fb3() {
  subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", self.origin);
  nationality = ai_mp_controller::function_d8829485c05e8c1();

  if(isDefined(subarea) && isDefined(subarea.nationalityoverride)) {
    nationality = subarea.nationalityoverride;
  }

  return function_505bc569e1ba6100(function_905d11a0b674e207(nationality));
}

function function_905d11a0b674e207(nationality) {
  assert(isDefined(nationality), "<dev string:x72>");

  if(utility::issharedfuncdefined(#"disguise", #"hash_24e733244cea2100")) {
    return utility::callsharedfunc(#"disguise", #"hash_24e733244cea2100");
  }

  switch (nationality) {
    case #"hash_916b14e9c168191":
    case #"hash_19b89634f50eeda4":
      return "shadowcompany";
    case #"hash_fa18d1f6bd5790c7":
      return "alqatala";
    case #"hash_fa53bdf6bd853c80":
      return "konnig";
    default:
      return "alqatala";
  }
}

function disguise_used(itemslotindex, durability, itembundle, var_1f88345b6ac6ff1a, var_48e721d9cc06ade, var_a20a88555a563d28) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.operatorcustomization)) {
    return false;
  }

  function_d1af3c82def6407e(1);
  self.disguised = 1;
  function_5f8ae5d89925e995(1);
  function_4a6349f599993a4d(itemslotindex, durability, var_a20a88555a563d28, itembundle);
  self playSound("fly_dmz_disguise_on");
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"disguise_start", [self]);

  if(isDefined(var_48e721d9cc06ade) && !self.var_7d8f815745a82164) {
    self forceplaygestureviewmodel(var_48e721d9cc06ade);
  }

  var_5f4537d178f8a049 = getdvarfloat(@ "hash_62171a84e10129ab", 0.35);
  childthread function_56d2e7b88e491789(var_5f4537d178f8a049, 1, var_1f88345b6ac6ff1a);
  childthread function_18a591d9757f496(1, var_5f4537d178f8a049);
  thread function_14201426cc125ecc();

  if(utility::issharedfuncdefined(#"disguise", #"hash_2507ec6dd1ca2e7a")) {
    utility::callsharedfunc(#"disguise", #"hash_2507ec6dd1ca2e7a");
  }

  utility::delaythread(var_5f4537d178f8a049, &function_d1af3c82def6407e, 0);
  return true;
}

function function_4a6349f599993a4d(itemslotindex, durability, var_a20a88555a563d28, itembundle) {
  dstruct = spawnStruct();
  dstruct.executionref = execution::execution_getrefbyplayer(self);
  dstruct.operator = self.operatorcustomization.operatorref;
  dstruct.skin = self.operatorcustomization.skinref;
  dstruct.health = durability;
  dstruct.maxhealth = 108;

  if(isDefined(itembundle) && isDefined(itembundle.maxcount)) {
    dstruct.maxhealth = itembundle.maxcount;
  }

  dstruct.backpackslot = itemslotindex;
  dstruct.var_a20a88555a563d28 = var_a20a88555a563d28;
  dstruct.var_d260fc4aa8c9fdef = itembundle.var_b491c072b0b949e4;
  self.var_84e9765a894b2482 = dstruct;
}

function function_d3f6e117ed9a1795(newindex) {
  var_f2ee834629c13a05 = function_8d106ba9f2beec05();

  if(!isDefined(var_f2ee834629c13a05)) {
    return 0;
  }

  var_f2ee834629c13a05.backpackslot = newindex;
}

function function_8452df3e9df17e5a(index) {
  if(!self.disguised) {
    return false;
  }

  var_f2ee834629c13a05 = function_8d106ba9f2beec05();

  if(!isDefined(var_f2ee834629c13a05)) {
    return false;
  }

  if(var_f2ee834629c13a05.backpackslot == index) {
    return true;
  }

  return false;
}

function function_238f475b0a18fa8() {
  self.var_84e9765a894b2482 = undefined;
}

function function_8d106ba9f2beec05() {
  assert(isDefined(self.var_84e9765a894b2482), "<dev string:xa8>");
  return self.var_84e9765a894b2482;
}

function function_d1af3c82def6407e(istransitioning) {
  self.var_674e2ac21b82d02 = istransitioning;

  if(istransitioning) {
    array = ["offhand_weapons"];
    val::set_array("disguise", array, 0);
    return;
  }

  val::reset_all("disguise");
}

function function_ef201423b6658dfa() {
  return istrue(self.var_674e2ac21b82d02);
}

function function_3df4725865f3e51e(itemslotindex, durability, itembundle) {
  if(self.var_2c295eef90cc7c48 || !disguise_controller::function_c0504b97209f6146()) {
    hud_message::showerrormessage(%"mp/cannot_use_generic");
    return 0;
  }

  if(function_ef201423b6658dfa()) {
    return 0;
  }

  return disguise_used(itemslotindex, durability, itembundle, undefined, "iw9_vm_ges_disguise_on");
}

function toggle(player, durability, itembundle) {
  if(!player function_bc13e7208281eb0c()) {
    player thread function_3df4725865f3e51e(undefined, durability, itembundle);
    return;
  }

  player function_f7776d7012343e70();
}

function function_56d2e7b88e491789(delaytime, ison, var_1f88345b6ac6ff1a) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait delaytime;

  if(ison) {
    function_528e99891a874a85(1);

    if(isDefined(var_1f88345b6ac6ff1a.execution)) {
      execution::_giveexecution(var_1f88345b6ac6ff1a.execution);
    } else {
      function_6c48f27f6e373236();
    }

    var_9c38d74d1598a885 = var_1f88345b6ac6ff1a ?? function_799e75a619199fb3();
    operator::function_44f7d464da13e4f6(var_9c38d74d1598a885.operator, var_9c38d74d1598a885.skin);
    self setclothtype(var_9c38d74d1598a885.cloth);
    self setgeartype(var_9c38d74d1598a885.gear);
    thread disguise_controller::function_eb742d3b36f4ccf1(var_1f88345b6ac6ff1a);
    utility::delaythread(1, &function_528e99891a874a85, 0);
    return;
  }

  if(isDefined(self.var_84e9765a894b2482)) {
    execution::_giveexecution(self.var_84e9765a894b2482.executionref);
  }

  self setscriptablepartstate("disguise", "off", 0);
  operator::function_44f7d464da13e4f6(self.operatorcustomization.operatorref, self.operatorcustomization.skinref);
  function_238f475b0a18fa8();
}

function function_528e99891a874a85(ison) {
  state = ison ? "on" : "off";
  self setscriptablepartstate("disguise", state, 0);
}

function function_bc13e7208281eb0c() {
  if(!self.disguised) {
    return 0;
  }

  return 1;
}

function function_f7776d7012343e70(var_3961c21bd8aa49ae) {
  if(!self.disguised || function_ef201423b6658dfa() || !disguise_controller::function_9b4a3491d0fde433()) {
    return;
  }

  disguise_finished(var_3961c21bd8aa49ae);
}

function disguise_finished(var_4bea79b57a27413d) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!self.disguised) {
    return;
  }

  instancedata = function_8d106ba9f2beec05();
  function_d1af3c82def6407e(1);
  function_5f8ae5d89925e995(0);
  self playSound("fly_dmz_disguise_off");
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_951631ca7792e574", [self]);
  currentweapon = self getcurrentweapon();

  if(!self.var_7d8f815745a82164 && isDefined(currentweapon) && !isnullweapon(currentweapon)) {
    if(isDefined(instancedata.var_a20a88555a563d28)) {
      self forceplaygestureviewmodel(instancedata.var_a20a88555a563d28);
    }
  }

  takeoffdelay = getdvarfloat(@ "hash_307d1884bcaef28f", 0.45);
  function_141c01e7aed61b1a(takeoffdelay);

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_7cfd736971d32c06) {
    self setclientomnvar("ui_dmz_disguise_sixth_sense_glow", 0);
  }

  utility::delaythread(takeoffdelay, &function_d1af3c82def6407e, 0);
  self notify(#"hash_28c0da9a31c62665");
}

function function_141c01e7aed61b1a(takeoffdelay) {
  childthread function_56d2e7b88e491789(takeoffdelay, 0);
  childthread function_18a591d9757f496(0, takeoffdelay);
  self.disguised = undefined;

  if(isDefined(self.operatorcustomization) && isDefined(self.operatorcustomization.clothtype) && self.operatorcustomization.clothtype != "") {
    self setclothtype(self.operatorcustomization.clothtype);
  } else {
    self setclothtype("vestlight");
  }

  if(isDefined(self.operatorcustomization) && isDefined(self.operatorcustomization.geartype) && self.operatorcustomization.geartype != "") {
    self setgeartype(self.operatorcustomization.geartype);
  } else {
    self setgeartype("millghtgr");
  }

  self setclientomnvar("ui_dmz_disguise_sixth_sense_glow", 0);
  utility::delaythread(takeoffdelay, &function_d1af3c82def6407e, 0);

  if(utility::issharedfuncdefined(#"disguise", #"hash_82989a4dd1cf569f")) {
    utility::callsharedfunc(#"disguise", #"hash_82989a4dd1cf569f");
  }
}

function function_18a591d9757f496(ison, delay) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait delay;

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_7cfd736971d32c06) {
    self setclientomnvar("ui_dmz_disguise_state", ison);
  }

  if(utility::issharedfuncdefined(#"disguise", #"hash_bd4edd498d37e6e9")) {
    var_e876a2cf0eb8112e = utility::callsharedfunc(#"disguise", #"hash_bd4edd498d37e6e9");
  }

  if(isDefined(var_e876a2cf0eb8112e)) {
    if(ison) {
      vision_utility::function_89d3efe42060754c(var_e876a2cf0eb8112e);
      return;
    }

    vision_utility::function_6cb9d8e0202ee81(var_e876a2cf0eb8112e);
  }
}

function function_5f8ae5d89925e995(shouldactivate) {
  if(isDefined(level.var_f2ee834629c13a05.concealclip)) {
    if(shouldactivate) {
      var_8fedcb5cef093978 = level.var_f2ee834629c13a05.concealclip;
      var_8fedcb5cef093978.origin = self.origin;
      var_8fedcb5cef093978.angles = self.angles;
      var_8fedcb5cef093978.owner = self;
      var_8fedcb5cef093978 linkTo(self);
      self.var_ee0e8a7964dff6a0.concealclip = var_8fedcb5cef093978;
    } else {
      self.var_ee0e8a7964dff6a0.concealclip unlink();
      self.var_ee0e8a7964dff6a0.concealclip.origin = (0, 0, 0);
      self.var_ee0e8a7964dff6a0.concealclip.owner = undefined;
      self.var_ee0e8a7964dff6a0.concealclip = undefined;
    }

    return;
  }

  setstealthdisguised(self, shouldactivate);
}

function function_14201426cc125ecc() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_28c0da9a31c62665");

  if(getdvarint(@ "hash_8303972c0cfbece0", 1) != 1) {
    return;
  }

  while(true) {
    function_942240cc1342b62c();
    waitframe();
  }
}

function function_353f336a0e9e77c2() {
  origin = self.origin;
  radius = getdvarfloat(@ "hash_1ef2c1fad9dad02f", 1000);
  var_1d20ee25e9a541fe = undefined;

  if(level.var_f8f564d5b2b09e05 ?? utility::function_645a77750f1850b5()) {
    var_1d20ee25e9a541fe = getentitiesinradiusfrompartitiongrid(origin, radius, createentitytypemask(["etype_ai"]), undefined, undefined);
  } else {
    var_1d20ee25e9a541fe = getaiarrayinradius(origin, radius);
  }

  return var_1d20ee25e9a541fe;
}

function function_942240cc1342b62c() {
  process = 0;
  sightmask = 0;
  time = getsystemtimeinmicroseconds();

  if(!isDefined(self)) {
    return 0;
  }

  if(!self.disguised) {
    return 0;
  }

  var_1d20ee25e9a541fe = function_353f336a0e9e77c2();
  var_f103cd961c74f5cf = utility::function_68061c3d21a6d57a();

  foreach(agent in var_1d20ee25e9a541fe) {
    if(process >= 25) {
      process = 0;
      waitframe();
    }

    if(!function_e7fc5bf76b2ebe83(agent)) {
      continue;
    }

    process++;
    threatlevel = agent getthreatsight(self);

    if(threatlevel < 0.25) {
      continue;
    }

    sightmask |= function_6af3fbfd54e85755(agent);
  }

  function_f7400126e291a80f(sightmask);

  if(sightmask != 0) {
    if(!isDefined(self.var_d77d39ebb5d2ad58) || (gettime() - self.var_d77d39ebb5d2ad58) / 1000 >= 4) {
      self playlocalsound("iw9_mp_disguise_alert");
      self.var_d77d39ebb5d2ad58 = gettime();
    }
  }
}

function function_e7fc5bf76b2ebe83(agent) {
  if(!isDefined(self)) {
    return;
  }

  if(!player::isreallyalive()) {
    return 0;
  }

  if(!isDefined(agent)) {
    return 0;
  }

  if(!isalive(agent)) {
    return 0;
  }

  if(utility::isusingremote()) {
    return 0;
  }

  return 1;
}

function function_6af3fbfd54e85755(agent) {
  forward = vectorNormalize(anglesToForward(self getplayerangles()));
  toenemy = vectorNormalize(agent.origin - self.origin);
  dot = vectordot(forward, toenemy);

  if(dot >= 0.92388) {
    return 2;
  }

  if(dot >= 0.707107) {
    return (utility::isleft2d(self.origin, forward, agent.origin) ? 4 : 1);
  }

  if(dot >= 0.5) {
    return (utility::isleft2d(self.origin, forward, agent.origin) ? 128 : 64);
  }

  if(dot >= -0.707107) {
    return (utility::isleft2d(self.origin, forward, agent.origin) ? 32 : 8);
  }

  return 16;
}

function function_f7400126e291a80f(sightmask) {
  if(isDefined(level.gametypebundle) && level.gametypebundle.var_7cfd736971d32c06) {
    self setclientomnvar("ui_dmz_disguise_sixth_sense_glow", sightmask);
  }
}

function function_6c48f27f6e373236() {
  var_6d69742ce2fb8092 = ["000", "001", "022", "023"];
  randomidx = var_6d69742ce2fb8092[randomint(var_6d69742ce2fb8092.size)];
  execref = "execution_" + randomidx;
  execution::_giveexecution(execref);
}