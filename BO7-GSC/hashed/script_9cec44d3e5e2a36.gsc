/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9cec44d3e5e2a36.gsc
*********************************************/

#using scripts\common\omnvar_utility;
#using scripts\mp\class;

#namespace namespace_9197bf71f178e483;

function init() {
  if(!isenabled()) {
    return;
  }

  if(!hasomnvar(o "hash_fa5bb6076b0a251")) {
    return;
  }

  level.var_c1f961e35dbfa0b7 = [];

  for(i = 1; i <= 12; i++) {
    name = "custom" + i;
    assert(isDefined(level.classmap[name]));
    level.var_c1f961e35dbfa0b7[name] = level.var_c1f961e35dbfa0b7.size;
  }

  for(i = 1; i <= 10; i++) {
    name = "default" + i;
    assert(isDefined(level.classmap[name]));
    level.var_c1f961e35dbfa0b7[name] = level.var_c1f961e35dbfa0b7.size;
  }

  [var_ff644f7a819c2222, var_6a89ebf7d842b1e0] = getomnvarrange(o "hash_fa5bb6076b0a251");
  assert(0 == var_ff644f7a819c2222);
  assert(4194303 == var_6a89ebf7d842b1e0 + 1);
  assert(-1);
}

function isenabled() {
  return getdvarint(@ "hash_af3bf4cd77d62050", 0) != 0;
}

function function_68e3b15f653b3fd5(player, classname) {
  if(!isDefined(player.var_51f583488ef1de93)) {
    return true;
  }

  var_21e819608790812b = level.var_c1f961e35dbfa0b7[classname];

  if(!isDefined(var_21e819608790812b)) {
    return true;
  }

  var_1373848dd05b736a = omnvar_utility::unpackvalue(var_21e819608790812b, 1, player.var_51f583488ef1de93);
  return var_1373848dd05b736a == 0;
}

function function_be94f77b05514b0d(player, classname, isavailable) {
  var_21e819608790812b = level.var_c1f961e35dbfa0b7[classname];

  if(!isDefined(var_21e819608790812b)) {
    assertmsg("<dev string:x24>" + classname);
    return;
  }

  var_7d3aa8628c32b2ec = isavailable ? 0 : 1;
  player.var_51f583488ef1de93 = omnvar_utility::repackomnvar(var_21e819608790812b, 1, player.var_51f583488ef1de93 ?? 0, var_7d3aa8628c32b2ec);
  player setclientomnvar(o "hash_fa5bb6076b0a251", player.var_51f583488ef1de93);
  assert(function_68e3b15f653b3fd5(player, classname) == isavailable);
  assert(isDefined(function_424a4c2ee3c0b6f3(player)), "<dev string:x4e>");
  assert(isDefined(function_5f14c290b4fae2a5(player)), "<dev string:xc1>");
}

function function_aebf5d1d6daa2011(player, var_9e9ea0264ef16e89) {
  if(var_9e9ea0264ef16e89.size == 0) {
    assertmsg("<dev string:x133>");
    return;
  }

  if(!isDefined(player.var_51f583488ef1de93)) {
    player.var_51f583488ef1de93 = 0;
  }

  player.var_51f583488ef1de93 |= 4190208;

  foreach(classname in var_9e9ea0264ef16e89) {
    function_be94f77b05514b0d(player, classname, 1);
  }
}

function function_424a4c2ee3c0b6f3(player) {
  var_f0edce8b10f0b1f6 = min(10, class::function_868832c7872f848e(level.classtablename));
  i = 1;

  while(i <= var_f0edce8b10f0b1f6) {
    name = "default" + i;

    if(function_68e3b15f653b3fd5(player, name)) {
      return name;
    }

    i += 1;
  }
}

function function_5f14c290b4fae2a5(player) {
  i = 1;

  while(i <= 12) {
    name = "custom" + i;

    if(function_68e3b15f653b3fd5(player, name)) {
      return name;
    }

    i += 1;
  }
}