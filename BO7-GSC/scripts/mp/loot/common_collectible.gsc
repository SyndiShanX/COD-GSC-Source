/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_collectible.gsc
**************************************************/

#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_acd51863d8e76fde;

function private autoexec init() {
  if(!isenabled() || !level.gamemodebundle.var_5c4bdf0355593494) {
    return;
  }

  var_7c629feeb04414ed = utility::getStructArray("dmz_collectable", "targetname");

  if(!var_7c629feeb04414ed || !var_7c629feeb04414ed.size) {
    return;
  }

  utility::flag_wait("items_database_init");
  var_c53e83a6df25c683 = undefined;
  var_4d60369c227dcd1e = [];

  foreach(var_1abb3089b5d16517 in level.gamemodebundle.var_5c4bdf0355593494) {
    itembundle = getscriptbundle(var_1abb3089b5d16517.itembundle);

    if(!itembundle.var_8a9549b4f03f9f54 || itembundle.var_8a9549b4f03f9f54 == "") {
      var_c53e83a6df25c683 = itembundle;
      continue;
    }

    var_4d60369c227dcd1e[itembundle.var_8a9549b4f03f9f54] = itembundle;
  }

  level.var_5c4bdf0355593494 = [];

  foreach(node in var_7c629feeb04414ed) {
    var_d5bee7fc56d756a2 = var_c53e83a6df25c683;

    if(node.script_noteworthy && node.script_noteworthy != "") {
      var_d98b36d665504e4f = strtok(node.script_noteworthy, "_");
      ref = var_d98b36d665504e4f[0];
      var_d5bee7fc56d756a2 = var_4d60369c227dcd1e[ref] ?? var_c53e83a6df25c683;
    }

    spawnoptions = common_item::function_bc5ff2958b71a708(node.origin, node.angles);
    item = common_item::function_61c2c0251e742ffd(var_d5bee7fc56d756a2, 1, spawnoptions);
    item.critical = 1;
    item.var_7d4df1f818ef01dd = int(var_d98b36d665504e4f[1]) - 1;
    level.var_5c4bdf0355593494[item.var_7d4df1f818ef01dd] = item;
  }

  callback::add(#"player_connect", &onplayerconnect);
}

function isenabled() {
  isenabled = level.gamemodebundle.var_53c6c5ff22849ac2 && getdvarint(@ "hash_20a83f8c0e8a3eca", 1);
  return isenabled;
}

function function_298fe524afe3c923(itembundle, item) {
  if(getdvarint(@ "hash_e5c06f61c163000a", 0) && !isDefined(item.var_7d4df1f818ef01dd)) {
    item.var_7d4df1f818ef01dd = 0;
  }

  if(!isDefined(item.var_7d4df1f818ef01dd) || item.var_7d4df1f818ef01dd >= 32 || item.var_7d4df1f818ef01dd < 0) {
    return false;
  }

  if(!isDefined(self.collectibles)) {
    self.collectibles = [];
  }

  if(!isDefined(self.collectibles[itembundle.ref])) {
    self.collectibles[itembundle.ref] = 0;
  }

  self.collectibles[itembundle.ref] |= 1 << item.var_7d4df1f818ef01dd;

  if(level.gamemodebundle.var_443649868588d3bc && level.gamemodebundle.var_443649868588d3bc != "") {
    self setplayerdata(level.var_6f9b00680ed002d8, level.gamemodebundle.var_443649868588d3bc, self.collectibles[itembundle.ref]);
  }

  scriptable::function_982b533206bc78a5(item, self);

  if(!isDefined(self.var_25c19e1c8214cc90)) {
    self.var_25c19e1c8214cc90 = 0;
  }

  self.var_25c19e1c8214cc90++;

  if(!isDefined(self.var_1297579f40122829)) {
    self.var_1297579f40122829 = 0;
  }

  self.var_1297579f40122829 += itembundle.var_7d8ff7f81937a8a8 ?? 100;
  return true;
}

function private onplayerconnect(params) {
  if(!level.gamemodebundle.var_443649868588d3bc || !level.var_5c4bdf0355593494 || !level.var_5c4bdf0355593494.size) {
    return;
  }

  currentvalue = self getplayerdata(level.var_6f9b00680ed002d8, level.gamemodebundle.var_443649868588d3bc);

  foreach(scriptable in level.var_5c4bdf0355593494) {
    if(currentvalue &scriptable.var_7d4df1f818ef01dd) {
      scriptable::function_982b533206bc78a5(scriptable, self);
    }
  }
}