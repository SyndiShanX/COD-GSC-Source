/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6dad8bf6f8fe7a9a.gsc
**********************************************/

#using script_6802bb17a0c535f3;
#using scripts\common\callbacks;

#namespace medals;

function autoexec register_init() {
  aar_tracking::function_e32d863f90d794a1(#"medals", &function_6e0b1b20723f19b0);
  level.var_705cfa989075904f = &function_392096d2b50a12d0;
}

function private function_6e0b1b20723f19b0(aar_tracking_ref) {
  if(level.aartracking.trackmedals) {
    callback::add(#"medal_earned", &track_medal);
    callback::add(#"player_connect", &on_player_connect);
  }
}

function private function_392096d2b50a12d0(ref, splashbundle) {
  if(!level.aartracking.trackmedals) {
    level.var_705cfa989075904f = undefined;
    return;
  }

  if(!isDefined(level.var_61098ea01390d8f4)) {
    level.var_61098ea01390d8f4 = [];
  }

  level.var_61098ea01390d8f4[ref] = splashbundle;
}

function private on_player_connect(params) {
  function_81fb7aaf48f3b593();
}

function private function_81fb7aaf48f3b593() {
  if(getdvarint(@ "hash_10d3948a554a7839", 0)) {
    return;
  }

  if(self.pers[#"hash_11255497043fc174"]) {
    return;
  }

  self.pers[#"hash_11255497043fc174"] = 1;
  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;
  self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medalcount", 0);
  thread function_51011926b305318f(var_6f9b00680ed002d8);
}

function private function_51011926b305318f(var_6f9b00680ed002d8) {
  self endon(#"disconnect");
  var_4b93648b95dd83b0 = getdvarint(@ "hash_2611841fb194ec3e", 16);

  if(var_4b93648b95dd83b0 <= 0) {
    var_4b93648b95dd83b0 = 16;
  }

  for(medalindex = 0; medalindex < 512; medalindex++) {
    if(medalindex % var_4b93648b95dd83b0 == 0 && medalindex >= var_4b93648b95dd83b0) {
      waitframe();
    }

    self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medals", medalindex, #"medalref", %"");
    self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medals", medalindex, #"count", 0);
  }
}

function private track_medal(params) {
  medalref = params.ref;
  splashbundle = level.var_61098ea01390d8f4[medalref];

  if(!isDefined(splashbundle)) {
    return;
  }

  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;
  aarmedalinfo = self.pers[#"aarmedalinfo"];

  if(!isDefined(aarmedalinfo)) {
    aarmedalinfo = {};
    self.pers[#"aarmedalinfo"] = aarmedalinfo;
  }

  if(!isDefined(aarmedalinfo.var_246109ef9290fdca)) {
    aarmedalinfo.var_246109ef9290fdca = [];
  }

  medalindex = aarmedalinfo.var_246109ef9290fdca[medalref];

  if(!isDefined(medalindex)) {
    medalindex = self getplayerdata(var_6f9b00680ed002d8, #"aardata", #"medalcount");

    if(medalindex >= 512) {
      return;
    }

    aarmedalinfo.var_246109ef9290fdca[medalref] = medalindex;
    self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medalcount", medalindex + 1);
  }

  medalcount = self getplayerdata(var_6f9b00680ed002d8, #"aardata", #"medals", medalindex, #"count");

  if(medalcount == 0) {
    self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medals", medalindex, #"medalref", splashbundle);
  }

  self setplayerdata(var_6f9b00680ed002d8, #"aardata", #"medals", medalindex, #"count", medalcount + 1);
}