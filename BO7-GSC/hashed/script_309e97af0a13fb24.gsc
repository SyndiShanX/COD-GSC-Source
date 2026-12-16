/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_309e97af0a13fb24.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_e137f55124338968;

function private autoexec __init__system__() {
  system::register(#"hash_7bed02019e6c9db3", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_9977cea9e8e46540", #"vehicle", &function_ea727f2a8e4d5740);
  utility::registersharedfunc(#"hash_c0543f4480543c68", #"vehicle", &function_12bdfd3fd5ad87c6);
  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"vehicle", &function_a3e10cb868818fa8);

  utility::registersharedfunc(#"hash_957e5882bc1fa7c5", #"vehicle", &function_f7e29d453612651c);
  utility::registersharedfunc(#"hash_da0b3038771ec485", #"vehicle", &function_f455d7b04ff59498);

  callback::add(#"hash_e6c52cbe24abf037", &function_badc6b37e81a3292);
  thread function_d6cdbfafaf8f329d();
}

function private function_a3e10cb868818fa8(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  vehicleref = var_9515ae8f5098529b.vehicle;

  if(!isDefined(vehicleref)) {
    return;
  }

  if(level.projectbundle.var_53c4124af039142e) {
    assert(!isxhashasset(vehicleref), "<dev string:x24>");

    if(!vehicle::has_data(vehicleref)) {
      vehicle::generic_init(vehicleref);
    }

    hybrid = function_568f797e7642c672("vehicle", vehicleref);
    var_43afd42204b001ce.vehicleref = hybrid.bundle.ref;
    return;
  }

  var_43afd42204b001ce.vehicleref = vehicleref;
}

function private function_ea727f2a8e4d5740() {
  return level.package_airdrop.activevehicles.size < level.package_airdrop.var_c2589d35bd6eef07;
}

function private function_12bdfd3fd5ad87c6(var_43afd42204b001ce, position, destination, angles, initialvelocity = undefined, var_e9a9d186782e327b = 1) {
  profilestart();
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  spawndata = {
    #showheadicon: var_9515ae8f5098529b.var_43d2b221d9148ad4, #spawntype: "GAME_MODE", #angles: angles ?? utility::randomvectorrange(var_9515ae8f5098529b.var_fd22a4c72bf7eec3, var_9515ae8f5098529b.var_fd459ac72c1e207d), #origin: position
  };
  vehicle = vehicle::spawn(var_9ae4b3950522d64e.vehicleref, spawndata);

  if(!isDefined(vehicle)) {
    profilestop();
    return;
  }

  vehicle.var_43afd42204b001ce = var_43afd42204b001ce;

  if(!var_e9a9d186782e327b) {
    vehicle vehphys_forcekeyframedmotion();
    vehicle.var_fe2a17068a3c0fa6 = &function_4cf5ab8f4ac304ce;
    vehicle.var_2e302f3dfd4df090 = destination;
    vehicle.var_fc294d70bf464363 = initialvelocity;
  } else if(var_9515ae8f5098529b.useparachute) {
    vehicle.var_c31e57afa9361a26 = initialvelocity;
    vehicle vehphys_forcekeyframedmotion();
    vehicle thread function_488647245d770afd(var_43afd42204b001ce, destination);
  } else if(initialvelocity) {
    vehicle vehicle_setvelocity(initialvelocity);
    vehicle thread function_db7c7c16eb55b911(var_43afd42204b001ce);
  } else {
    var_6fa2e853c7a59cff = utility::randomvectorrange(var_9515ae8f5098529b.var_c336f10e174b7863, var_9515ae8f5098529b.var_c35ae70e1773dd1d);
    var_fd400403342b1a24 = utility::randomvectorrangeflat(var_9515ae8f5098529b.var_bc92f2b225b0cb8a, var_9515ae8f5098529b.var_bcb5fcb225d72940);
    vehicle vehphys_force(var_fd400403342b1a24, vehicle.origin + var_6fa2e853c7a59cff, 2);
    vehicle thread function_db7c7c16eb55b911(var_43afd42204b001ce);
  }

  vehicle thread namespace_9f3964457e09acb7::function_4c121ea2c29854e8(var_43afd42204b001ce);
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];
  vehicle namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_f35f0e2b6123474f", var_43afd42204b001ce);
  vehicle namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_22c31697cc6f93d3", var_43afd42204b001ce);
  level.package_airdrop.activevehicles[level.package_airdrop.activevehicles.size] = vehicle;
  profilestop();
  return vehicle;
}

function private function_4cf5ab8f4ac304ce() {
  var_43afd42204b001ce = self.var_43afd42204b001ce;
  destination = self.var_2e302f3dfd4df090;
  initialvelocity = self.var_fc294d70bf464363;
  self.var_fe2a17068a3c0fa6 = undefined;
  self.var_2e302f3dfd4df090 = undefined;
  self.var_fc294d70bf464363 = undefined;
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  self unlink();

  if(var_9515ae8f5098529b.useparachute) {
    self.var_c31e57afa9361a26 = initialvelocity;
    thread function_488647245d770afd(var_43afd42204b001ce, destination);
    return;
  }

  if(initialvelocity) {
    self vehphys_setdefaultmotion();
    self vehicle_setvelocity(initialvelocity);
    thread function_db7c7c16eb55b911(var_43afd42204b001ce);
    return;
  }

  var_6fa2e853c7a59cff = utility::randomvectorrange(var_9515ae8f5098529b.var_c336f10e174b7863, var_9515ae8f5098529b.var_c35ae70e1773dd1d);
  var_fd400403342b1a24 = utility::randomvectorrangeflat(var_9515ae8f5098529b.var_bc92f2b225b0cb8a, var_9515ae8f5098529b.var_bcb5fcb225d72940);
  self vehphys_setdefaultmotion();
  self vehphys_force(var_fd400403342b1a24, self.origin + var_6fa2e853c7a59cff, 2);
  thread function_db7c7c16eb55b911(var_43afd42204b001ce);
}

function private function_488647245d770afd(var_43afd42204b001ce, destination) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(destination)) {
    self vehphys_setdefaultmotion();
    return;
  }

  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  parachutemodel = var_9515ae8f5098529b.var_2d0164ad6e60d442;
  heightoffset = var_9515ae8f5098529b.var_49cba12d3aadd38d;
  var_ea017b6909282e7 = var_9515ae8f5098529b.var_8859346574a0d4a8;
  var_b0072eff2e63c8e4 = var_9515ae8f5098529b.var_6774c2fff36f19c1;
  groundz = destination[2] + var_b0072eff2e63c8e4;
  parachute = spawn("script_model", self.origin);
  parachute setModel(parachutemodel);
  parachute linkTo(self, "tag_origin", (0, 0, heightoffset), (0, 0, 0));
  childthread function_e42ee46f203b780a(parachute);
  currentangles = self.angles;
  var_8bc4c357ee8aa66f = (self.origin[2] - groundz) / var_ea017b6909282e7;
  var_a3ce82e2f5cbf6a6 = 1;
  timeout = (var_8bc4c357ee8aa66f + var_a3ce82e2f5cbf6a6) * 1000 + gettime();
  var_a88e691bf94f063b = getdvarint(@ "hash_93a2dd6878797bb1", 0);

  while(isDefined(self)) {
    if(self.origin[2] <= groundz) {
      break;
    }

    if(gettime() > timeout) {
      break;
    }

    newz = max(self.origin[2] - var_ea017b6909282e7 * level.framedurationseconds, groundz);

    if(var_a88e691bf94f063b) {
      neworigin = (destination[0], destination[1], newz);
    } else {
      neworigin = (self.origin[0], self.origin[1], newz);
    }

    self function_df84c23b1e53ff82(neworigin, currentangles);

    sphere(destination, 50);

    waitframe();
  }

  self vehphys_setdefaultmotion();

  if(isDefined(self.var_c31e57afa9361a26)) {
    self vehicle_setvelocity(self.var_c31e57afa9361a26);
    self.var_c31e57afa9361a26 = undefined;
  }

  if(isDefined(parachute)) {
    parachute notify(#"hash_d96c1b360d75ab60");
    parachute unlink();
    parachute delete();
  }
}

function private function_e42ee46f203b780a(parachute) {
  level endon(#"game_ended");
  parachute endon(#"hash_d96c1b360d75ab60");
  self waittill(#"death");
  self vehphys_setdefaultmotion();

  if(isDefined(parachute)) {
    parachute unlink();
    parachute delete();
  }
}

function private function_db7c7c16eb55b911(var_43afd42204b001ce) {
  level endon(#"game_ended");
  self endon(#"death");
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_7059afea6cfc38c7 = var_9515ae8f5098529b.var_6008a308c88c3667;
  self.var_300686ebe3a78e39 = 1;

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);

    if(ent.classname == "worldspawn") {
      break;
    }
  }

  wait var_7059afea6cfc38c7;
  self.var_300686ebe3a78e39 = undefined;
}

function private function_badc6b37e81a3292(params) {
  if(isDefined(self)) {
    level.package_airdrop.activevehicles = arrayremove(level.package_airdrop.activevehicles, self);
    return;
  }

  level.package_airdrop.activevehicles = function_5713d46873b29625(level.package_airdrop.activevehicles);
}

function private function_d6cdbfafaf8f329d() {
  level endon(#"game_ended");
  utility::flag_wait("vehicle_init_done");
  var_a617b899942dd557 = level.var_1748c2bca9f0c5f0 ?? level.maxvehiclecount / 2;
  level.package_airdrop.var_c2589d35bd6eef07 = getdvarfloat(@ "hash_aead1c696bcc59f5", var_a617b899942dd557);
}

function private function_f7e29d453612651c() {
  foreach(vehicle in level.package_airdrop.activevehicles) {
    vehicle.dontspawnhusk = 1;
    vehicle::death(vehicle);
  }
}

function private function_f455d7b04ff59498() {
  foreach(vehicle in level.package_airdrop.activevehicles) {
    if(!vehicle) {
      continue;
    }

    namespace_9f3964457e09acb7::function_cbfae468752db826(vehicle.origin, vehicle.var_43afd42204b001ce.var_80bfe8b1a7e67c58, (1, 0.5, 0));
  }
}

# /