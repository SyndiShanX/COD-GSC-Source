/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1070be3357c9454c.gsc
**********************************************/

#using script_60e83c26eb0cc317;

#namespace namespace_cd4eb2f247ddf0b6;

function init_dev() {
  setdevdvarifuninitialized(@ "hash_db53798b3c5b4e9a", -1);
  setdevdvarifuninitialized(@ "hash_4f76d4cdd982e0cb", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_7f3daeba250a9d7d", 0);
  setdevdvarifuninitialized(@ "hash_98784b47329ab19", 0);
  thread function_f3d477b30d47a42(@ "hash_db53798b3c5b4e9a", -1, 0.5, &function_9a35edb51f0a3517);
  thread function_c497dda2c6b56204(@ "hash_4f76d4cdd982e0cb", "<dev string:x24>", 0.5, &function_fe6bd588fee80d50);
  thread function_f3d477b30d47a42(@ "hash_98784b47329ab19", 0, 0.5, &function_5079db809423f297);
  thread function_25c9d73a7964457e(@ "hash_7f3daeba250a9d7d", 0.5, &function_359bae875fca1c39);
}

function init() {
  var_3c10fe39ca9d24b8 = ["t10_sprint_variants", "t10_sprint_variant_a", "t10_sprint_variant_b", "t10_sprint_variant_c"];
  level.var_c8f7969883e8e38 = arrayrandomize(var_3c10fe39ca9d24b8);
  join_team_aggregator::registeronplayerjointeamnospectatorcallback(&function_240722675ab9236d);

  init_dev();
}

function function_beae88adc99a924b() {
  return level.var_c8f7969883e8e38;
}

function function_240722675ab9236d(player) {
  assert(isDefined(player));
  locomotion_variants = function_beae88adc99a924b();

  if(locomotion_variants.size == 0) {
    return;
  }

  if(!isDefined(level.teamdata[player.team]["teamAddedCount"])) {
    level.teamdata[player.team]["teamAddedCount"] = 0;
  }

  var_96dbf40b1de99efb = level.teamdata[player.team]["teamAddedCount"] % locomotion_variants.size;
  player.var_3dd213154cf9d516 = locomotion_variants[var_96dbf40b1de99efb];
  player function_921130e2e9e03389();
  level.teamdata[player.team]["teamAddedCount"]++;
}

function function_bc3188b261420638(moveset) {
  if(isDefined(self.var_9f59790cd0c192f0)) {
    return;
  }

  self setmoveset(moveset);
}

function function_b86ccdbd2d66db5c() {
  var_7237854e3be197ca = self.var_9f59790cd0c192f0;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return self.var_3dd213154cf9d516;
}

function function_921130e2e9e03389() {
  if(!isDefined(self.var_3dd213154cf9d516)) {
    return;
  }

  function_bc3188b261420638(self.var_3dd213154cf9d516);
}

function function_a4ea9da7cf2d5123(index) {
  assert(isint(index));
  locomotion_variants = function_beae88adc99a924b();
  assert(index >= 0 && index < locomotion_variants.size);
  return locomotion_variants[index];
}

function function_8da85f0f432dca08(index) {
  overridename = function_a4ea9da7cf2d5123(index);
  function_233829233148c48c(overridename);
}

function function_233829233148c48c(name) {
  assert(isstring(name));
  self.var_9f59790cd0c192f0 = name;
  self setmoveset(name);
}

function function_2061413ea8eb0c4b() {
  self.var_9f59790cd0c192f0 = undefined;
  function_921130e2e9e03389();
}

function function_c497dda2c6b56204(dvar, dvar_default, waitinterval, onchange) {
  level endon(#"game_ended");

  for(prevval = undefined; true; prevval = val) {
    wait waitinterval;
    val = getDvar(dvar, dvar_default);

    if(val != prevval) {
      [[onchange]](val, prevval);
    }
  }
}

function function_f3d477b30d47a42(dvar, dvar_default, waitinterval, onchange) {
  level endon(#"game_ended");

  for(prevval = undefined; true; prevval = val) {
    wait waitinterval;
    val = getdvarint(dvar, dvar_default);

    if(val != prevval) {
      [[onchange]](val, prevval);
    }
  }
}

function function_25c9d73a7964457e(dvar, waitinterval, onset) {
  level endon(#"game_ended");

  while(true) {
    wait waitinterval;

    if(getdvarint(dvar, 0) != 0) {
      [[onset]]();
      setDvar(dvar, 0);
    }
  }
}

function function_9a35edb51f0a3517(val, prev) {
  if(val == -1) {
    function_2061413ea8eb0c4b();
    return;
  }

  locomotion_variants = function_beae88adc99a924b();

  if(val < 0 || val >= locomotion_variants.size) {
    return;
  }

  foreach(player in level.players) {
    player function_8da85f0f432dca08(val);
  }

  setDvar(@ "hash_4f76d4cdd982e0cb", "<dev string:x24>");
}

function function_fe6bd588fee80d50(val, prev) {
  if(val == "<dev string:x24>") {
    function_2061413ea8eb0c4b();
    return;
  }

  foreach(player in level.players) {
    player function_233829233148c48c(val);
  }

  setDvar(@ "hash_db53798b3c5b4e9a", -1);
}

function function_611c31d20f7bfddd() {
  level notify(#"hash_b213a6ca1be9d61d");
  level endon(#"hash_b213a6ca1be9d61d");

  while(true) {
    waitframe();

    foreach(player in level.players) {
      print3d(player.origin + (0, 0, 60), player function_b86ccdbd2d66db5c() ?? "<dev string:x25>", undefined, undefined, 0.5, undefined, 1);
    }
  }
}

function function_5079db809423f297(val, prev) {
  if(val == 1) {
    thread function_611c31d20f7bfddd();
    return;
  }

  level notify(#"hash_b213a6ca1be9d61d");
}

function function_359bae875fca1c39() {
  println("<dev string:x31>");
  println("<dev string:x42>");

  foreach(variant in function_beae88adc99a924b()) {
    println(variant);
  }

  println("<dev string:x4f>");

  foreach(player in level.players) {
    println("<dev string:x5f>" + player getentitynumber() + "<dev string:x68>" + player.var_3dd213154cf9d516 + "<dev string:x78>" + (player function_b86ccdbd2d66db5c() ?? "<dev string:x25>"));
  }
}

# /