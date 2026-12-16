/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75a89e6cb31aa85b.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_6a6b17b75cc2959d;

function autoexec init() {
  if(getdvarint(@ "hash_4b63d2a9e202f9e7", 0)) {
    return;
  }

  utility::registersharedfunc(#"hash_969c382600ba3000", #"hash_50ce2f30fe6fcf4f", &function_22fd2be0c9dea984);
  utility::registersharedfunc(#"hash_969c382600ba3000", #"on_hit", &function_93d0ec5660685218);
  utility::registersharedfunc(#"hash_969c382600ba3000", #"ignore_damage", &function_9da5db4cafd64dce);
}

function private function_9da5db4cafd64dce(hitent, attacker, inflictor, objweapon) {
  var_47ac67a3401b4f9c = equipment_mp::function_fdc4a655fbde0dec(objweapon.basename);

  if(var_47ac67a3401b4f9c) {
    interactdata = function_9602dc329a8bad7a(hitent.bundle, var_47ac67a3401b4f9c);
    return (interactdata && interactdata.var_64af015c841e7db2 != "None");
  }
}

function private function_93d0ec5660685218(hitent, attacker, inflictor, objweapon) {
  var_47ac67a3401b4f9c = function_b82216aa9154e9d3(inflictor);

  if(var_47ac67a3401b4f9c) {
    function_22fd2be0c9dea984(var_47ac67a3401b4f9c, hitent, inflictor);
  }
}

function private function_22fd2be0c9dea984(var_47ac67a3401b4f9c, hitent, sourceent) {
  if(!var_47ac67a3401b4f9c || !hitent) {
    return;
  }

  bundle = function_78936b793294ede2(hitent);

  if(bundle) {
    interactdata = function_9602dc329a8bad7a(bundle, var_47ac67a3401b4f9c);
    thread function_2472940316de03c1(hitent, sourceent, interactdata);
  }
}

function private function_2472940316de03c1(hitent, sourceent, interactdata, equipref) {
  if(!hitent || !interactdata || hitent == sourceent) {
    return;
  }

  hitent endon(#"death");
  level endon(#"game_ended");
  data = {
    #interactdata: interactdata, #equipref: equipref, #objweapon: sourceent.weapon_object, #attacker: sourceent.owner, #inflictor: sourceent, #eattacker: sourceent.owner, #einflictor: sourceent
  };

  switch (interactdata.var_64af015c841e7db2) {
    case #"hash_8b334e5d348bcaa3":
      hitent function_ee2e1119f1f0fcd(data);
      break;
    case #"hash_1c08764f8e45c0f8":
      hitent function_dd80cd6c0eb941fa(data);
      break;
    case #"hash_6cf35387c33a46b7":
      hitent function_64592bc74afa1c7e(data);
      break;
    default:
      println("<dev string:x24>" + interactdata.var_64af015c841e7db2 + "<dev string:x53>");
      break;
  }
}

function private function_ee2e1119f1f0fcd(data) {
  self notify(#"hash_998ac0c7db61b52e");
  self endon(#"hash_998ac0c7db61b52e");
  waitduration = function_5c73159fe980aced(data, 1);
  function_a78b752c7c94e288(data);
  wait waitduration;
  function_2ed783abb4f7eb7b(data);
}

function private function_64592bc74afa1c7e(data) {
  self notify(#"hash_a1a45bb676cdb9b4");
  self endon(#"hash_a1a45bb676cdb9b4");

  if(function_455b57bff82f1114(data, #"interactdestroy")) {
    return;
  }

  if(self.var_f0373ba4d3ef9451) {
    self[[self.var_f0373ba4d3ef9451]](data);
    return;
  }
}

function private function_a78b752c7c94e288(data) {
  self notify(#"hash_41c0298509d860db");
  self endon(#"hash_41c0298509d860db");

  if(function_455b57bff82f1114(data, #"interactdisable")) {
    return;
  }

  if(self.var_76e0022c201862c6) {
    self[[self.var_76e0022c201862c6]](data);
    return;
  }

  self.isjammed = 1;

  if(self getscriptablehaspart("jammed")) {
    self setscriptablepartstate("jammed", "on", 0);
  }
}

function private function_2ed783abb4f7eb7b(data) {
  self notify(#"hash_ba3574b0abae6393");
  self endon(#"hash_ba3574b0abae6393");

  if(function_455b57bff82f1114(data, #"interactenable")) {
    return;
  }

  if(self.var_f0373ba4d3ef9451) {
    self[[self.var_f0373ba4d3ef9451]](data);
    return;
  }

  self.isjammed = undefined;

  if(self getscriptablehaspart("jammed")) {
    self setscriptablepartstate("jammed", "off", 0);
  }
}

function private function_dd80cd6c0eb941fa(data) {
  self notify(#"hash_65d50ada2dc3c513");
  self endon(#"hash_65d50ada2dc3c513");
  waitduration = function_5c73159fe980aced(data, 1);
  function_472642920bc83675(data);
  wait waitduration;
  function_a529cd7665f20441(data);
}

function private function_472642920bc83675(data) {
  self notify(#"hash_5f31951939d1754b");
  self endon(#"hash_5f31951939d1754b");

  if(function_455b57bff82f1114(data, #"hash_4dc9e6a6a37c45b8")) {
    return;
  }

  if(self.var_379f7c1956fc87d7) {
    self[[self.var_379f7c1956fc87d7]](data);
    return;
  }
}

function private function_a529cd7665f20441(data) {
  self notify(#"hash_a594720706e6dabd");
  self endon(#"hash_a594720706e6dabd");

  if(function_455b57bff82f1114(data, #"hash_e67962dfd5c63cde")) {
    return;
  }

  if(self.var_6b8e3628a9b8d99f) {
    self[[self.var_6b8e3628a9b8d99f]](data);
    return;
  }
}

function private function_455b57bff82f1114(data, funcname) {
  equipref = function_b82216aa9154e9d3(self);

  if(equipref && utility::issharedfuncdefined(getxhash(equipref), funcname)) {
    utility::callsharedfunc(getxhash(equipref), funcname, data);
    return 1;
  }
}

function private function_b82216aa9154e9d3(ent) {
  if(ent.equipmentref) {
    return ent.equipmentref;
  }

  if(ent.weapon_object.basename) {
    return equipment_mp::function_fdc4a655fbde0dec(ent.weapon_object.basename);
  }
}

function private function_78936b793294ede2(ent) {
  equipref = function_b82216aa9154e9d3(ent);

  if(level.equipment.table[equipref].bundle) {
    return level.equipment.table[equipref].bundle;
  }

  if(ent.bundle) {
    return ent.bundle;
  }
}

function private function_9602dc329a8bad7a(bundle, type) {
  if(!bundle || !bundle.equipmentinteractions) {
    return;
  }

  foreach(data in bundle.equipmentinteractions) {
    if(tolower(data.interactsource) == tolower(type)) {
      return data;
    }
  }
}

function private function_2a4ca99dcc58244f(type, timestamp, duration) {
  if(!self) {
    return;
  }

  if(!isDefined(self.var_596a068ffd7d414c)) {
    self.var_596a068ffd7d414c = [];
  }

  if(!isDefined(self.var_596a068ffd7d414c[type])) {
    self.var_596a068ffd7d414c[type] = {};
  }

  self.var_596a068ffd7d414c[type].timestamp = timestamp;
  self.var_596a068ffd7d414c[type].duration = duration;
}

function private function_fd77e39bd52a470b(type) {
  if(!self) {
    return;
  }

  if(!isDefined(self.var_596a068ffd7d414c)) {
    self.var_596a068ffd7d414c = [];
  }

  if(!isDefined(self.var_596a068ffd7d414c[type])) {
    self.var_596a068ffd7d414c[type] = {
      #duration: 0, #timestamp: 0
    };
  }

  return self.var_596a068ffd7d414c[type];
}

function private function_5c73159fe980aced(data, var_d012d1aa615293e8) {
  timestamp = gettime();
  duration = data.interactdata.var_a1a37ae70d23e3fe;
  var_dc318b9df78a36d1 = function_fd77e39bd52a470b(data.interactdata.var_64af015c841e7db2);
  var_4d3dc7679d380479 = var_dc318b9df78a36d1.timestamp + var_dc318b9df78a36d1.duration * 1000;
  remainingtime = (var_4d3dc7679d380479 - timestamp) / 1000;

  if(remainingtime > duration) {
    duration = remainingtime;
  }

  if(var_d012d1aa615293e8) {
    function_2a4ca99dcc58244f(data.interactdata.var_64af015c841e7db2, timestamp, duration);
  }

  return duration;
}