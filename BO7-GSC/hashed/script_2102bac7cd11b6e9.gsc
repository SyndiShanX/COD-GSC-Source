/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2102bac7cd11b6e9.gsc
**********************************************/

#namespace namespace_49cd3c04d658bc70;

function init() {
  if(!isDefined(level.var_1561fa793d1553f6)) {
    level.var_1561fa793d1553f6 = [];
    level.var_f2f2ba39db7a0c2f = [];
  }

  level thread function_c55f66d48e128bb4();
}

function function_c55f66d48e128bb4() {
  for(;;) {
    level waittill(#"connected", player);
    player thread function_315c5f3690ac5ca();
    player thread function_7e8a259122b69a8b();
  }
}

function function_d13dd0aff56a8cab(callback) {
  if(!isDefined(level.var_1561fa793d1553f6)) {
    level.var_1561fa793d1553f6 = [];
  }

  level.var_1561fa793d1553f6[level.var_1561fa793d1553f6.size] = callback;
}

function function_5eeee05d25c3e703(weapondropcallback) {
  temparray = [];

  foreach(callback in level.var_1561fa793d1553f6) {
    if(weapondropcallback != callback) {
      temparray[temparray.size] = callback;
    }
  }

  level.var_1561fa793d1553f6 = temparray;
}

function function_23f91b1f576c522e(callback) {
  if(!isDefined(level.var_f2f2ba39db7a0c2f)) {
    level.var_f2f2ba39db7a0c2f = [];
  }

  level.var_f2f2ba39db7a0c2f[level.var_f2f2ba39db7a0c2f.size] = callback;
}

function function_6ce5877d66798fe0(var_56c78075c80ad4bf) {
  temparray = [];

  foreach(callback in level.var_f2f2ba39db7a0c2f) {
    if(var_56c78075c80ad4bf != callback) {
      temparray[temparray.size] = callback;
    }
  }

  level.var_f2f2ba39db7a0c2f = temparray;
}

function function_315c5f3690ac5ca() {
  self endon(#"disconnect");

  for(;;) {
    self waittill(#"weapon_dropped", droppedentity, weaponobject);

    foreach(callback in level.var_1561fa793d1553f6) {
      self[[callback]](droppedentity, weaponobject);
    }
  }
}

function function_7e8a259122b69a8b() {
  self endon(#"disconnect");

  for(;;) {
    self waittill(#"hash_f90264c8a9c4106c", droppedweapon, secondparam, soundposition);

    foreach(callback in level.var_f2f2ba39db7a0c2f) {
      self[[callback]](droppedweapon, secondparam, soundposition);
    }
  }
}