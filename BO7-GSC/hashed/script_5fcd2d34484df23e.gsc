/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fcd2d34484df23e.gsc
**********************************************/

#namespace namespace_c936d2b26616ec38;

function private function_5b952b472b1594f5(name) {
  vals = self.var_c936d2b26616ec38 ?? [];

  if(!vals[name]) {
    vals[name] = function_101a9189c343a6da();
  }

  self.var_c936d2b26616ec38 = vals;
}

function private function_101a9189c343a6da() {
  struct = spawnStruct();
  struct.funcs = [];
  struct.var_67ff693afef73354 = [];
  return struct;
}

function private function_a9cceea8bb82b393(name, modref, modvalue, type) {
  function_5b952b472b1594f5(name);
  struct = spawnStruct();
  struct.ref = modref;
  struct.val = modvalue;

  if(!isDefined(self.var_c936d2b26616ec38[name].funcs[type])) {
    self.var_c936d2b26616ec38[name].funcs[type] = [];
  }

  self.var_c936d2b26616ec38[name].funcs[type][modref] = struct;
  self.var_c936d2b26616ec38[name] function_7ee718e37746376a(type);
  self.var_c936d2b26616ec38[name].base = undefined;
}

function private function_601f070b6fa7d5e6(name, modref, type) {
  if(!isDefined(self.var_c936d2b26616ec38[name].funcs[type][modref])) {
    return;
  }

  self.var_c936d2b26616ec38[name].funcs[type][modref] = undefined;
  self.var_c936d2b26616ec38[name] function_7ee718e37746376a(type);
  self.var_c936d2b26616ec38[name].base = undefined;
}

function private function_7ee718e37746376a(type) {
  self.var_67ff693afef73354[type] = 0;

  foreach(struct in self.funcs[type]) {
    self.var_67ff693afef73354[type] += struct.val;
  }
}

function function_14d05d73e63e1f9e(name, value) {
  if(!isDefined(value) || !isDefined(self.var_c936d2b26616ec38[name])) {
    return value;
  }

  if(self.var_c936d2b26616ec38[name].base == value) {
    return self.var_c936d2b26616ec38[name].var_f5ff424098b1d5f9;
  }

  self.var_c936d2b26616ec38[name].base = value;
  struct = self.var_c936d2b26616ec38[name];
  value *= struct.var_67ff693afef73354[2] ?? 1;
  value /= struct.var_67ff693afef73354[3] ?? 1;
  value += struct.var_67ff693afef73354[0] ?? 0;
  value -= struct.var_67ff693afef73354[1] ?? 0;
  self.var_c936d2b26616ec38[name].var_f5ff424098b1d5f9 = value;
  return value;
}

function add(name, modref, modvalue) {
  function_a9cceea8bb82b393(name, modref, modvalue, 0);
}

function function_5c707a1342e5975a(name, modref, modvalue) {
  function_a9cceea8bb82b393(name, modref, modvalue, 1);
}

function function_200ffcde884aee82(name, modref, modvalue) {
  function_a9cceea8bb82b393(name, modref, modvalue, 2);
}

function function_175fdacc04e4775b(name, modref, modvalue) {
  function_a9cceea8bb82b393(name, modref, modvalue, 3);
}

function function_250ccb7bdb4f341d(name, modref) {
  function_601f070b6fa7d5e6(name, modref, 0);
}

function function_e9fb603d1486f2ea(name, modref) {
  function_601f070b6fa7d5e6(name, modref, 1);
}

function function_72b1c8140e33bf66(name, modref) {
  function_601f070b6fa7d5e6(name, modref, 2);
}

function function_309cb941477d946b(name, modref) {
  function_601f070b6fa7d5e6(name, modref, 3);
}