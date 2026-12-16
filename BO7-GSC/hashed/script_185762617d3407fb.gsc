/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_185762617d3407fb.gsc
**********************************************/

#using scripts\aitypes\stealth;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace custom_behavior_framework;

function function_c06fd87aa84b0a85(params) {
  function_89184902993eff38();
  function_9e1c096ce55887a3();
}

function function_9984fdb0e5159ebf(taskid) {
  stealth::initstealthfunctions();
  self.battlechatter = spawnStruct();
  self.phase_list = [];
  level.var_283d677826acfc7f = self;
  self setbasearchetype(self findoverridearchetype("default"));
  assert(isDefined(self.var_91302a889cc8e0b2), "<dev string:x24>");
  function_612f9a423d16414e(self.var_91302a889cc8e0b2);
  callback::add("on_soldier_ai_damaged", &function_eb1306f490dbc8bd);
  function_e84c411fb8a86dc0(self.var_abbebdb114e4f57f);

  function_89184902993eff38();
  function_9e1c096ce55887a3();

  return anim.success;
}

function function_612f9a423d16414e(var_c084e61070ccd23a) {
  settings = getscriptbundle(var_c084e61070ccd23a);
  self.var_3247390eb04ebb5a = settings;
  assert(isDefined(self.var_3247390eb04ebb5a), "<dev string:x58>");
  phase_list = arraysort(self.var_3247390eb04ebb5a.phases, undefined, &function_bbb107e8370823cb);

  foreach(phase in phase_list) {
    function_6c5c0456ca5221cb(phase.phasename, phase.var_183001f8bd598108, phase.movement, phase.var_ef3a82e49ef49e3f, phase.modelname);
  }

  if(self.var_3247390eb04ebb5a.metabones) {
    metabone::init_metabones(self.var_3247390eb04ebb5a);
  }

  self.var_abbebdb114e4f57f = utility::array_get_first_item(self.phase_list);
}

function function_eb1306f490dbc8bd(params) {
  if(isarray(self.var_abbebdb114e4f57f.var_878142f602a95c4a) && self.var_abbebdb114e4f57f.var_878142f602a95c4a.size > 0) {
    var_a08ded5cc0d2825f = [];

    foreach(eval in self.var_abbebdb114e4f57f.var_878142f602a95c4a) {
      var_87ac82910686399f = function_145fbaa91252c73(eval.operation);
      var_bc6b0c6634a0b646 = undefined;

      if(isDefined(eval.var_f01827e32ccd3c46)) {
        var_bc6b0c6634a0b646 = function_6a49954d0b990134(eval.var_f01827e32ccd3c46, eval.var_bc6b0c6634a0b646);
      } else {
        var_bc6b0c6634a0b646 = eval.var_bc6b0c6634a0b646;
      }

      result = [[var_87ac82910686399f]](eval.var_f01826e32ccd3a13.health, var_bc6b0c6634a0b646);

      if(result) {
        var_a08ded5cc0d2825f[var_a08ded5cc0d2825f.size] = eval.var_4964cf3295bc0bd7;
      }
    }

    if(var_a08ded5cc0d2825f.size > 0) {
      var_de221067f1702ab4 = randomintrange(0, var_a08ded5cc0d2825f.size);
      function_7ca8bd566bd3113(var_a08ded5cc0d2825f[var_de221067f1702ab4]);
    }
  }
}

function on_custom_behavior_ai_killed(einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration, dropweapons) {
  iprintln("<dev string:xa2>");

  params_struct = spawnStruct();
  params_struct.einflictor = einflictor;
  params_struct.eattacker = eattacker;
  params_struct.idamage = idamage;
  params_struct.smeansofdeath = smeansofdeath;
  params_struct.objweapon = objweapon;
  params_struct.vdir = vdir;
  params_struct.shitloc = shitloc;
  params_struct.timeoffset = timeoffset;
  params_struct.deathanimduration = deathanimduration;
  params_struct.dropweapons = dropweapons;
  params_struct.origin = self.origin;
  params_struct.var_66f3cbed3259b86f = self.var_66f3cbed3259b86f;
  callback::callback("on_custom_behavior_ai_killed", params_struct);

  if(self._blackboard.var_903cd88c07cfc16b) {
    if(self.magic_bullet_shield) {
      ai::stop_magic_bullet_shield();
    }

    self.var_a13bed1ac47e1b2c = 1;
  }
}

function function_6c5c0456ca5221cb(name, var_9d92f2b604cfc5de, movement, var_ef3a82e49ef49e3f, model) {
  phase = spawnStruct();
  phase.name = name;
  phase.model = model;
  phase.var_a0ba2bd8aec21d38 = movement;
  phase.var_ef3a82e49ef49e3f = [];
  phase.transitions = [];
  self.phase_list[name] = phase;
  phase.var_9d92f2b604cfc5de = arraysort(var_9d92f2b604cfc5de, undefined, &function_bbb107e8370823cb);
  var_29b631f9dc81911d = arraysort(var_ef3a82e49ef49e3f, undefined, &function_bbb107e8370823cb);

  foreach(attack in var_ef3a82e49ef49e3f) {
    function_f52efcb6452dd278(name, attack);
  }
}

function function_f52efcb6452dd278(var_9c6946a8afcc045d, var_1b9503c442b23f3) {
  attack = var_1b9503c442b23f3;
  phase = self.phase_list[var_9c6946a8afcc045d];
  phase.var_ef3a82e49ef49e3f[phase.var_ef3a82e49ef49e3f.size] = attack;
}

function function_5b9fa8182d5835a7(var_9c6946a8afcc045d, var_9d92f2b604cfc5de) {
  transition = spawnStruct();
  transition.var_4964cf3295bc0bd7 = self.phase_list[var_9d92f2b604cfc5de.var_842f6478834da201];
  transition.var_f12dac389616ce61 = var_9d92f2b604cfc5de.var_aa8aa738e5e035c4;
  phase = self.phase_list[var_9c6946a8afcc045d];

  if(transition.var_f12dac389616ce61 == "NOTIFY") {
    transition.var_19f6bec6a45e6b59 = var_9d92f2b604cfc5de.var_be9e269fb2febcd5;
    listener = get_ent(transition.var_19f6bec6a45e6b59.var_7f7322af894b41df);
    thread function_fb3734a3e0cf426c(listener, transition.var_19f6bec6a45e6b59.notifyname, transition);
  } else {
    transition.var_19f6bec6a45e6b59 = var_9d92f2b604cfc5de.var_9824679941d80e48;
    var_f01826e32ccd3a13 = get_ent(transition.var_19f6bec6a45e6b59.ent1);
    var_f01827e32ccd3c46 = get_ent(transition.var_19f6bec6a45e6b59.ent2);

    if(transition.var_19f6bec6a45e6b59.var_21af023ebb333b57 == "HEALTH") {
      if(transition.var_19f6bec6a45e6b59.var_72096b9e950f985) {
        function_9ba7b5f92d9ba86c(phase, var_f01826e32ccd3a13, undefined, float(transition.var_19f6bec6a45e6b59.var_a3c4e30c21b8b8bf), transition.var_19f6bec6a45e6b59.operation, transition.var_4964cf3295bc0bd7);
      } else {
        function_9ba7b5f92d9ba86c(phase, var_f01826e32ccd3a13, var_f01827e32ccd3c46, transition.var_19f6bec6a45e6b59.var_93a9b22afff6089c, transition.var_19f6bec6a45e6b59.operation, transition.var_4964cf3295bc0bd7);
      }
    }
  }

  phase.transitions[phase.transitions.size] = transition;
}

function function_e84c411fb8a86dc0(phase) {
  iprintlnbold("<dev string:xbd>" + phase.name);

  if(phase.model != "") {
    self setModel(phase.model);
  }

  if(isDefined(phase.var_dc4c52ec797579dc)) {
    foreach(part in phase.var_dc4c52ec797579dc) {
      utility::function_32b24db3127bff40(part, part + "_" + phase.name);
    }
  }

  foreach(transition in phase.var_9d92f2b604cfc5de) {
    function_5b9fa8182d5835a7(phase.name, transition);
  }

  self notify(#"hash_da5df81efeb6f9dd", phase.name);
}

function function_7ca8bd566bd3113(var_4964cf3295bc0bd7) {
  if(!isDefined(self.phase_list[var_4964cf3295bc0bd7.name])) {
    assertmsg("<dev string:xcd>");
    return;
  }

  if(self.var_abbebdb114e4f57f == var_4964cf3295bc0bd7) {
    return;
  }

  self.var_abbebdb114e4f57f = var_4964cf3295bc0bd7;
  function_e84c411fb8a86dc0(var_4964cf3295bc0bd7);
}

function function_fb3734a3e0cf426c(listener, notify_name, transition) {
  self endon(#"death");
  listener endon(#"death");
  level endon(#"game_ended");
  listener waittill(notify_name);
  transition.var_585e5e38c3108685 = 1;
  function_7ca8bd566bd3113(transition.var_4964cf3295bc0bd7);
}

function function_9ba7b5f92d9ba86c(var_cd71ac5be94ac8fe, var_f01826e32ccd3a13, var_f01827e32ccd3c46, var_bc6b0c6634a0b646, operation, var_4964cf3295bc0bd7) {
  if(!isDefined(var_cd71ac5be94ac8fe.var_878142f602a95c4a)) {
    var_cd71ac5be94ac8fe.var_878142f602a95c4a = [];
  }

  eval = spawnStruct();
  eval.var_f01826e32ccd3a13 = var_f01826e32ccd3a13;
  eval.var_f01827e32ccd3c46 = var_f01827e32ccd3c46;
  eval.var_bc6b0c6634a0b646 = var_bc6b0c6634a0b646;
  eval.operation = operation;
  eval.var_4964cf3295bc0bd7 = var_4964cf3295bc0bd7;
  var_cd71ac5be94ac8fe.var_878142f602a95c4a[var_cd71ac5be94ac8fe.var_878142f602a95c4a.size] = eval;
}

function function_b2ee2424c19717f0(taskid, params) {
  return true;
}

function function_1395e9d4924c7bb3(taskid, params) {
  return anim.success;
}

function function_edc44db9c79cd378(taskid, params) {
  var_38d856930d702c2a = self.var_abbebdb114e4f57f.var_ef3a82e49ef49e3f;
  var_7d71039289fae4be = [];

  foreach(attack in var_38d856930d702c2a) {
    target = undefined;

    if(distancesquared(self.origin, target.origin) > squared(attack.var_6dcb9880aca844ae)) {
      continue;
    }

    if(isDefined(attack.var_5462b35db981db4a)) {
      self[[attack.var_5462b35db981db4a]]();
    }
  }
}

function function_6d3a5cac8fd09084(taskid, params) {
  return true;
}

function function_fb057831a874b0b3(taskid, params) {
  return true;
}

function function_af7bfb362f30de56(target_type, attack, var_6dcb9880aca844ae, var_3f269d708371dd1e, var_9c6946a8afcc045d) {
  var_79a01ff86d05a91 = spawnStruct();
  var_79a01ff86d05a91.target_type = target_type;
  var_79a01ff86d05a91.var_6dcb9880aca844ae = var_6dcb9880aca844ae;

  if(isstring(attack)) {
    var_79a01ff86d05a91.var_a9e36214a135d7a1 = function_1e7f31cdc89d615d(attack);
  } else {
    var_79a01ff86d05a91.var_a9e36214a135d7a1 = attack;
  }

  var_79a01ff86d05a91.var_5462b35db981db4a = var_3f269d708371dd1e;

  if(isDefined(var_9c6946a8afcc045d)) {
    function_f52efcb6452dd278(var_9c6946a8afcc045d, var_79a01ff86d05a91);
    return;
  }

  self.var_7f22ff3cce952947[self.var_7f22ff3cce952947.size] = attack;
}

function function_1e7f31cdc89d615d(attack) {
  switch (attack) {
    case #"hash_40a94c5d9e4e265b":
      return &function_747cf7a81b0d8790;
    case #"hash_7b6e0a3e1c7b0de2":
      return &function_1bf2766a5083ee17;
    case #"hash_dba37c83a2434dc3":
      return &function_ea747c306406926c;
    default:
      break;
  }
}

function function_747cf7a81b0d8790(target) {
  iprintln("<dev string:x119>");
}

function function_1bf2766a5083ee17(target) {
  iprintln("<dev string:x12e>");
}

function function_ea747c306406926c(target) {
  iprintln("<dev string:x144>");
}

function function_bbb107e8370823cb(a, b) {
  if(!isDefined(a.priority)) {
    return false;
  }

  if(!isDefined(b.priority)) {
    return false;
  }

  return a.priority <= b.priority;
}

function function_5c19b76f265937a7(var_19f6bec6a45e6b59) {
  var_f01826e32ccd3a13 = get_ent(var_19f6bec6a45e6b59.ent1);
  var_bc6b0b6634a0b413 = function_6a49954d0b990134(var_f01826e32ccd3a13, var_19f6bec6a45e6b59.var_21af023ebb333b57);
  var_bc6b0c6634a0b646 = undefined;

  if(var_19f6bec6a45e6b59.var_72096b9e950f985) {
    var_bc6b0c6634a0b646 = var_19f6bec6a45e6b59.var_a3c4e30c21b8b8bf;
  } else {
    var_f01827e32ccd3c46 = get_ent(var_19f6bec6a45e6b59.ent2);
    var_bc6b0c6634a0b646 = function_6a49954d0b990134(var_f01827e32ccd3c46, var_19f6bec6a45e6b59.var_93a9b22afff6089c);
  }

  assert(isDefined(var_bc6b0c6634a0b646));

  switch (var_19f6bec6a45e6b59.operation) {
    case #"hash_311013bc01bd3ec8":
      return (var_bc6b0b6634a0b413 == var_bc6b0c6634a0b646);
    case #"hash_311014bc01bd405b":
      return (var_bc6b0b6634a0b413 < var_bc6b0c6634a0b646);
    case #"hash_f99109f6bcec6092":
      return (var_bc6b0b6634a0b413 <= var_bc6b0c6634a0b646);
    case #"hash_311016bc01bd4381":
      return (var_bc6b0b6634a0b413 > var_bc6b0c6634a0b646);
    case #"hash_f99785f6bcf1a0f4":
      return (var_bc6b0b6634a0b413 >= var_bc6b0c6634a0b646);
    case #"hash_f94f05f6bcb87ee3":
      return (var_bc6b0b6634a0b413 != var_bc6b0c6634a0b646);
    default:
      return 0;
  }
}

function get_ent(ent_type) {
  switch (ent_type) {
    case #"hash_fc2a884ef7c334d7":
      return self;
    case #"hash_789ed5cb6e9d1a86":
      return self.enemy;
    case #"hash_4d21cda7758bb74e":
    default:
      return;
  }
}

function function_6a49954d0b990134(ent, var_9e9233cf6740e618) {
  switch (var_9e9233cf6740e618) {
    case #"hash_4a2ecdc851cc5d2f":
      return ent.health;
    case #"hash_9a7970b268aff3ea":
      return ent.origin;
    case #"hash_789ed5cb6e9d1a86":
      return ent.enemy;
    default:
      return;
  }
}

function function_145fbaa91252c73(operation) {
  switch (operation) {
    case #"hash_311013bc01bd3ec8":
      return &function_9b87d4ef22ab2499;
    case #"hash_311014bc01bd405b":
      return &function_392614131989696c;
    case #"hash_f99109f6bcec6092":
      return &function_ce4e41b7a45f2917;
    case #"hash_311016bc01bd4381":
      return &function_d516a09b82b8f463;
    case #"hash_f99785f6bcf1a0f4":
      return &function_c94a063baa7a04f6;
    case #"hash_f94f05f6bcb87ee3":
      return &function_79b5a8daf7b2771b;
    default:
      return;
  }
}

function function_9b87d4ef22ab2499(var1, var2) {
  return var1 == var2;
}

function function_392614131989696c(var1, var2) {
  return var1 < var2;
}

function function_ce4e41b7a45f2917(var1, var2) {
  return var1 <= var2;
}

function function_d516a09b82b8f463(var1, var2) {
  return var1 > var2;
}

function function_c94a063baa7a04f6(var1, var2) {
  return var1 >= var2;
}

function function_79b5a8daf7b2771b(var1, var2) {
  return var1 != var2;
}

function function_89184902993eff38() {
  devgui::function_9082edeb5db93280("<dev string:x159>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17c>", "<dev string:x19c>", &function_4415345b103cd82a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c5>", "<dev string:x1ee>", &function_2441d36a25843150);
  devgui::function_77df7fe7dd273e10();
}

function function_4415345b103cd82a(notify_name) {
  if(!isDefined(notify_name)) {
    notify_name = getDvar(@ "hash_77a6d98c1322fd33");
  }

  if(notify_name != "<dev string:x218>") {
    level.var_283d677826acfc7f notify(notify_name);
  }
}

function function_2441d36a25843150(notify_name) {
  if(!isDefined(notify_name)) {
    notify_name = getDvar(@ "hash_77a6d98c1322fd33");
  }

  if(notify_name != "<dev string:x218>") {
    level.var_283d677826acfc7f.enemy notify(notify_name);
  }
}

function function_9e1c096ce55887a3() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_da5df81efeb6f9dd");
    iprintln("<dev string:x219>" + self.var_abbebdb114e4f57f.name);
  }
}

# /