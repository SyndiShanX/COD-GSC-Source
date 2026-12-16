/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76f5f1eaf33e3f1b.gsc
**********************************************/

#using script_31ee2a173f3499b7;
#using script_5151aa1c43d055dc;
#using scripts\common\callbacks;
#using scripts\mp\playerstats_interface;

#namespace namespace_4f98d1d7dc3196d;

function function_9c32dbc4437d54dc() {
  level callback::add("ztron_meta_token_awarded", &namespace_a9612201fa22447e::function_b4c1134ed6d00708);
}

function function_52dc9580e315dc05() {
  self.ztron.meta = spawnStruct();
  self.ztron.meta.fleetFeet = 0;
  self.ztron.meta.deadshot = 0;
  self.ztron.meta.thickSkin = 0;
  self.ztron.meta.timeThief = 0;
  self.ztron.meta.armory = 0;
  self.ztron.meta.chronoCollector = 0;
  self.ztron.meta.diseaseInflictor = 0;
  self.ztron.meta.Scavenger = 0;
  self.ztron.meta.secondWind = 0;
  self.ztron.meta.masterBlaster = 0;
  self.ztron.meta.tokens = 0;

  if(level.ztron.var_3ec5e0368fd535e4) {
    function_f9c85e6f5eb03a52();
  }
}

function function_f9c85e6f5eb03a52() {
  self.ztron.meta.fleetFeet = function_445b4f13d1176e50("fleetFeet");
  self.ztron.meta.deadshot = function_445b4f13d1176e50("deadshot");
  self.ztron.meta.thickSkin = function_445b4f13d1176e50("thickSkin");
  self.ztron.meta.timeThief = function_445b4f13d1176e50("timeThief");
  self.ztron.meta.armory = function_445b4f13d1176e50("armory");
  self.ztron.meta.chronoCollector = function_445b4f13d1176e50("chronoCollector");
  self.ztron.meta.diseaseInflictor = function_445b4f13d1176e50("diseaseInflictor");
  self.ztron.meta.Scavenger = function_445b4f13d1176e50("scavenger");
  self.ztron.meta.secondWind = function_445b4f13d1176e50("secondWind");
  self.ztron.meta.masterBlaster = function_445b4f13d1176e50("masterBlaster");
  self.ztron.meta.tokens = function_445b4f13d1176e50("tokens", 65535);
}

function function_c2b0649474e1e376() {
  function_21397ed1c2570741("fleetFeet", self.ztron.meta.fleetFeet);
  function_21397ed1c2570741("deadshot", self.ztron.meta.deadshot);
  function_21397ed1c2570741("thickSkin", self.ztron.meta.thickSkin);
  function_21397ed1c2570741("timeThief", self.ztron.meta.timeThief);
  function_21397ed1c2570741("armory", self.ztron.meta.armory);
  function_21397ed1c2570741("chronoCollector", self.ztron.meta.chronoCollector);
  function_21397ed1c2570741("diseaseInflictor", self.ztron.meta.diseaseInflictor);
  function_21397ed1c2570741("scavenger", self.ztron.meta.Scavenger);
  function_21397ed1c2570741("secondWind", self.ztron.meta.secondWind);
  function_21397ed1c2570741("masterBlaster", self.ztron.meta.masterBlaster);
  function_21397ed1c2570741("tokens", self.ztron.meta.tokens);
}

function function_156f5e9e41ac12aa() {
  level.ztron.meta = spawnStruct();
  level.ztron.meta.var_8f9c170d5e9ba5ba = 0;
  level.ztron.meta.var_241754ec74436d4f = 0;
  level.ztron.meta.tokens = 0;
  level callback::add("player_match_end", &function_ec69210ff289630e);
  function_9c32dbc4437d54dc();
}

function function_f98b4c0914bb9044(count) {
  if(!isDefined(level.ztron.meta)) {
    return;
  }

  self.ztron.meta.tokens += count;

  if(self.ztron.meta.tokens > 65535) {
    self.ztron.meta.tokens = 65535;
  }

  function_21397ed1c2570741("tokens", self.ztron.meta.tokens);
  data = spawnStruct();
  data.player = self;
  data.var_8f043866645d0c80 = count;
  data.var_abe37d5e31a6b83e = self.ztron.meta.tokens;
  level callback::callback("ztron_meta_token_awarded", data);
}

function function_f7216127c5e1d966(count) {
  foreach(player in level.players) {
    player thread function_f98b4c0914bb9044(count);
  }
}

function function_41e30e89d071b06f(attribute) {
  if(self.ztron.meta.tokens <= 0) {
    return false;
  }

  currentlevel = function_cc6891967c0b7207(attribute);

  if(!isDefined(currentlevel) || currentlevel >= 5) {
    return false;
  }

  self.ztron.meta.tokens--;
  function_7db706bc5b8e879b(attribute, currentlevel + 1);
  function_c2b0649474e1e376();
  return true;
}

function function_64f7efe5d5024f66() {
  return self.ztron.meta.tokens;
}

function function_36f7e718fb0fa424(attribute) {
  return function_cc6891967c0b7207(attribute);
}

function function_996793ae2b9b6a3c(player, attribute) {
  val = player function_cc6891967c0b7207(attribute);

  if(!isDefined(val)) {
    val = 0;
  }

  return val;
}

function function_e9e1a6763af103a() {
  return ["fleetFeet", "deadshot", "armory", "timeThief", "thickSkin", "chronoCollector", "diseaseInflictor", "scavenger", "secondWind", "masterBlaster"];
}

function function_fce15efedadce8f9() {
  var_868a2a6ea40f13cf = function_e9e1a6763af103a();

  foreach(var_a901dbc5df3aa7a9 in var_868a2a6ea40f13cf) {
    function_7db706bc5b8e879b(var_a901dbc5df3aa7a9, 0);
  }

  self.ztron.meta.tokens = 0;
  function_c2b0649474e1e376();
}

function function_73a3e89c13fc9c2() {
  var_868a2a6ea40f13cf = function_e9e1a6763af103a();

  foreach(var_a901dbc5df3aa7a9 in var_868a2a6ea40f13cf) {
    function_7db706bc5b8e879b(var_a901dbc5df3aa7a9, 5);
  }

  function_c2b0649474e1e376();
}

function function_929384f55e44537f() {
  var_868a2a6ea40f13cf = function_e9e1a6763af103a();

  foreach(var_a901dbc5df3aa7a9 in var_868a2a6ea40f13cf) {
    if(function_cc6891967c0b7207(var_a901dbc5df3aa7a9) < 5) {
      return false;
    }
  }

  return true;
}

function function_de5c10056990b7da(attribute) {
  var_acecf1de8ec2250a = 0;

  foreach(player in level.players) {
    if(isDefined(player.ztron) && isDefined(player.ztron.meta)) {
      LVL = player function_cc6891967c0b7207(attribute);

      if(LVL > var_acecf1de8ec2250a) {
        var_acecf1de8ec2250a = LVL;
      }
    }
  }

  return var_acecf1de8ec2250a;
}

function private function_445b4f13d1176e50(key, maxval = 5) {
  val = playerstats_interface::getplayerstat("ztronPlayerStats", "meta" + key, undefined, undefined, undefined, "zm");

  if(!isDefined(val)) {
    return 0;
  }

  val = int(val);

  if(val < 0) {
    val = 0;
  }

  if(val > maxval) {
    val = maxval;
  }

  return val;
}

function private function_21397ed1c2570741(key, value) {
  playerstats_interface::setplayerstat(value, "ztronPlayerStats", "meta" + key, undefined, undefined, undefined, "zm");
}

function private function_cc6891967c0b7207(attribute) {
  switch (attribute) {
    case #"hash_8dff832c45c7edeb":
      return self.ztron.meta.fleetFeet;
    case #"hash_5500dc6df4b50a47":
      return self.ztron.meta.deadshot;
    case #"hash_264553bbcab45dbb":
      return self.ztron.meta.thickSkin;
    case #"hash_9f73e75df33f9b4c":
      return self.ztron.meta.timeThief;
    case #"hash_46102be38855bbb7":
      return self.ztron.meta.armory;
    case #"hash_333bfd91d443f695":
      return self.ztron.meta.chronoCollector;
    case #"hash_87690cc29d5349dd":
      return self.ztron.meta.diseaseInflictor;
    case #"hash_5c57b61aa79410db":
      return self.ztron.meta.Scavenger;
    case #"hash_4bd276904172cc1f":
      return self.ztron.meta.secondWind;
    case #"hash_72c1e31d3fb5e860":
      return self.ztron.meta.masterBlaster;
    default:
      return;
  }
}

function private function_7db706bc5b8e879b(attribute, value) {
  if(value < 0) {
    value = 0;
  }

  if(value > 5) {
    value = 5;
  }

  switch (attribute) {
    case #"hash_8dff832c45c7edeb":
      self.ztron.meta.fleetFeet = value;
      break;
    case #"hash_5500dc6df4b50a47":
      self.ztron.meta.deadshot = value;
      break;
    case #"hash_264553bbcab45dbb":
      self.ztron.meta.thickSkin = value;
      break;
    case #"hash_9f73e75df33f9b4c":
      self.ztron.meta.timeThief = value;
      break;
    case #"hash_46102be38855bbb7":
      self.ztron.meta.armory = value;
      break;
    case #"hash_333bfd91d443f695":
      self.ztron.meta.chronoCollector = value;
      break;
    case #"hash_87690cc29d5349dd":
      self.ztron.meta.diseaseInflictor = value;
      break;
    case #"hash_5c57b61aa79410db":
      self.ztron.meta.Scavenger = value;
      break;
    case #"hash_4bd276904172cc1f":
      self.ztron.meta.secondWind = value;
      break;
    case #"hash_72c1e31d3fb5e860":
      self.ztron.meta.masterBlaster = value;
      break;
  }
}

function function_ec69210ff289630e(data) {
  player = data.player;

  if(player namespace_5dacfe5e65973b06::function_9abc64ef2cb9cbd()) {
    player function_c2b0649474e1e376();
  }
}