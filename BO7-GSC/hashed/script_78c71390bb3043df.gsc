/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78c71390bb3043df.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_5cc4a9ffe5bb8433;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_tracking;

#namespace namespace_10644456bd81b45c;

function function_8c4132f54dd98107() {
  namespace_29caf8aabe5dc574::function_33034e8d7d0b1fef();

  if(!function_516cca136bef547f()) {
    return;
  }

  if(isDefined(level.var_b447b86d9f2c6586)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_b447b86d9f2c6586 = spawnStruct();
  level.var_b447b86d9f2c6586.limits = namespace_f072bc6489450c19::function_7b19c0b83db8fcdc();
  level.var_b447b86d9f2c6586.var_134b19f98368bff0 = [];
  level.var_b447b86d9f2c6586.counts = undefined;
  level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974 = function_8f8b736001dcdbb5();
  level.var_b447b86d9f2c6586.entities = [];
  level.var_b447b86d9f2c6586.scriptables = [];
  level.var_b447b86d9f2c6586.vehicles = [];

  if(getbuildversion() != "SHIP") {
    level.var_b447b86d9f2c6586.var_3d97375b4a8008e8 = 1;
    level.var_b447b86d9f2c6586.var_586b30d2c3c0f071 = function_33913e883ed9bb61();
  }

  level.var_5e65abc19ba3eb5 = &function_89510998bc951047;
  level.var_e329c742a19114f5 = &function_7f5c2a90a99ca583;
  level.var_7d97c947e61323ca = &function_384922ba02218144;
  function_6b9b0a698b7b6527();

  if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
    level thread function_52126d875f245349();
    level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7 = {
      #varianttag: "ambient"};
  }

  utility::registersharedfunc(#"hash_e8e361e25979d82d", #"spawn_entity", &function_3d53a3c4bd631ec3);
  utility::registersharedfunc(#"hash_e8e361e25979d82d", #"spawn_vehicle", &function_5ff6eedd0b208f48);
}

function function_516cca136bef547f() {
  return getdvarint(@ "rm_enabled", 1) != 0;
}

function private function_8f8b736001dcdbb5() {
  var_d7afb3729d610012 = [];

  foreach(resource in ["entities", "scriptables", "vehicles"]) {
    var_d7afb3729d610012[resource] = 0;
  }

  return var_d7afb3729d610012;
}

function private function_89510998bc951047() {}

function private function_7f5c2a90a99ca583() {}

function private function_384922ba02218144() {}

function function_33913e883ed9bb61() {
  container = [];

  foreach(resource in ["entities", "scriptables", "vehicles"]) {
    container[resource] = [];
  }

  return container;
}

function private function_379bfa96ac471769() {
  container = [];
  var_198a30d4bf7f5853 = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(self);
  container["entities"] = var_198a30d4bf7f5853.var_622af9ed9146813f.activityresources.var_565837295b09914e ?? 0;
  container["scriptables"] = var_198a30d4bf7f5853.var_622af9ed9146813f.activityresources.var_70b4e90213acebe3 ?? 0;
  container["vehicles"] = var_198a30d4bf7f5853.var_622af9ed9146813f.activityresources.var_9b8d447f054a4d70 ?? 0;
  return container;
}

function private function_6b9b0a698b7b6527() {
  assert(!isDefined(level.var_b447b86d9f2c6586.counts));
  classes = namespace_f072bc6489450c19::function_13745445d5f57d2a();

  foreach(class in classes) {
    level.var_b447b86d9f2c6586.counts[class] = function_8f8b736001dcdbb5();
  }

  level.var_b447b86d9f2c6586.counts["ambient"] = function_8f8b736001dcdbb5();
  assert(level.var_b447b86d9f2c6586.var_134b19f98368bff0.size == 0);
  level.var_b447b86d9f2c6586.var_134b19f98368bff0["entities"] = int(max(getdvarint(@ "hash_4dc99f3054df38f1", 500), 0));
  level.var_b447b86d9f2c6586.var_134b19f98368bff0["scriptables"] = int(max(getdvarint(@ "hash_5d026b677a8c5410", 1300), 0));
  level.var_b447b86d9f2c6586.var_134b19f98368bff0["vehicles"] = int(max(getdvarint(@ "hash_8145cf83bbc69bd7", 80), 0));
}

function private function_5bce7b1656341629(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, amount, var_e46ce3bdb7e7f4af) {
  if(!isDefined(amount) || amount <= 0) {
    return 1;
  }

  var_cc940e55034069c0 = level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974[resourcetype];
  var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];
  var_ddbfce3b2ab0f8ae = var_cc940e55034069c0 + amount <= var_9ba55644dfb96131;

  if(var_e46ce3bdb7e7f4af && !var_ddbfce3b2ab0f8ae) {
    if(!isDefined(var_e46ce3bdb7e7f4af.var_ebc56c8eb6ccfb37)) {
      var_e46ce3bdb7e7f4af.var_ebc56c8eb6ccfb37 = [];
    }

    var_e46ce3bdb7e7f4af.var_ebc56c8eb6ccfb37[resourcetype] = var_cc940e55034069c0 + amount - var_9ba55644dfb96131;
  }

  if(resourcetype == "vehicles") {
    var_aed18290476b25c = vehicle_tracking::can_spawn_vehicle(amount);

    if(var_e46ce3bdb7e7f4af && var_ddbfce3b2ab0f8ae && !var_aed18290476b25c) {
      var_e46ce3bdb7e7f4af.var_ebc56c8eb6ccfb37[resourcetype] = amount;
    }

    return (var_ddbfce3b2ab0f8ae && var_aed18290476b25c);
  }

  return var_ddbfce3b2ab0f8ae;
}

function function_343895fa5dadad10(var_a98d07f7a054ff29, activitytype, activityname, resourcebundle, var_6120b5ea34b5a382) {
  if(!isDefined(resourcebundle)) {
    return 1;
  }

  var_471303dcf2cce24a = level.var_b447b86d9f2c6586.limits[var_a98d07f7a054ff29];

  if(isDefined(var_471303dcf2cce24a)) {}

  if(var_6120b5ea34b5a382) {
    if(!isDefined(var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37)) {
      var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37 = [];
    }

    var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["entities"] = 0;
    var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["scriptables"] = 0;
    var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["vehicles"] = 0;
  }

  result = 1;

  if(!function_5bce7b1656341629("entities", var_a98d07f7a054ff29, activitytype, activityname, resourcebundle.var_565837295b09914e, var_6120b5ea34b5a382)) {
    result = 0;
  }

  if(!function_5bce7b1656341629("scriptables", var_a98d07f7a054ff29, activitytype, activityname, resourcebundle.var_70b4e90213acebe3, var_6120b5ea34b5a382)) {
    result = 0;
  }

  if(!function_5bce7b1656341629("vehicles", var_a98d07f7a054ff29, activitytype, activityname, resourcebundle.var_9b8d447f054a4d70, var_6120b5ea34b5a382)) {
    result = 0;
  }

  return result;
}

function function_ecad2cf1cfb8379e(var_a98d07f7a054ff29, activitytype, activityname, resourcebundle, var_1135871b5eefde8a) {
  if(var_1135871b5eefde8a) {
    var_1135871b5eefde8a.var_d7be4c9e0ea581ee = [];
    var_1135871b5eefde8a.var_e43253eb66526600 = 0;
    var_1135871b5eefde8a.var_aea72c7f42d1b235 = " Activity Instances Cleaned up: ";
  }

  profilestart();

  foreach(activityinstance in level.activities.instances) {
    activitystate = activityinstance.state;

    if(activitystate != "Idle") {
      continue;
    }

    var_6120b5ea34b5a382 = {};
    var_ddbfce3b2ab0f8ae = function_343895fa5dadad10(var_a98d07f7a054ff29, activitytype, activityname, resourcebundle, var_6120b5ea34b5a382);

    if(var_1135871b5eefde8a) {
      if(!isDefined(var_1135871b5eefde8a.var_107ec35884b5f30)) {
        var_1135871b5eefde8a.var_107ec35884b5f30 = var_6120b5ea34b5a382;
      }
    }

    if(var_ddbfce3b2ab0f8ae) {
      profilestop();
      return 1;
    }

    var_8ce2777d39cf9bc8 = 0;

    if(var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["entities"] > 0 && activityinstance.var_d3254054df6fc17a["entities"] > 0) {
      var_8ce2777d39cf9bc8 = 1;
    } else if(var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["scriptables"] > 0 && activityinstance.var_d3254054df6fc17a["scriptables"] > 0) {
      var_8ce2777d39cf9bc8 = 1;
    } else if(var_6120b5ea34b5a382.var_ebc56c8eb6ccfb37["vehicles"] > 0 && activityinstance.var_d3254054df6fc17a["vehicles"] > 0) {
      var_8ce2777d39cf9bc8 = 1;
    }

    if(var_8ce2777d39cf9bc8) {
      if(var_1135871b5eefde8a) {
        var_1135871b5eefde8a.var_e43253eb66526600++;
        var_1135871b5eefde8a.var_aea72c7f42d1b235 = var_1135871b5eefde8a.var_aea72c7f42d1b235 + "[" + activityinstance.varianttag + "] ";
      }

      activity_instance_common::function_9aeeabe50fc9cc3e(activityinstance);
      continue;
    }
  }

  var_6120b5ea34b5a382 = {};
  var_ddbfce3b2ab0f8ae = function_343895fa5dadad10(var_a98d07f7a054ff29, activitytype, activityname, resourcebundle, var_6120b5ea34b5a382);

  if(var_1135871b5eefde8a) {
    if(!isDefined(var_1135871b5eefde8a.var_107ec35884b5f30)) {
      var_1135871b5eefde8a.var_107ec35884b5f30 = var_6120b5ea34b5a382;
    }
  }

  profilestop();
  return var_ddbfce3b2ab0f8ae;
}

function private function_d30353d0d33cd44(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, amount) {
  if(!isDefined(amount) || amount <= 0) {
    return;
  }

  level.var_b447b86d9f2c6586.counts[var_a98d07f7a054ff29][resourcetype] += amount;
  level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974[resourcetype] += amount;
}

function private function_2df2e72d750cf03d(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, var_bc1a896f3fee5ad8) {
  level endon(#"game_ended");

  if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
    level.var_b447b86d9f2c6586.var_586b30d2c3c0f071[resourcetype][activityname] = arraycombine(level.var_b447b86d9f2c6586.var_586b30d2c3c0f071[resourcetype][activityname], var_bc1a896f3fee5ad8);
  }

  for(totalamount = var_bc1a896f3fee5ad8.size; totalamount > 0; totalamount = var_bc1a896f3fee5ad8.size) {
    utility::waittill_any_ents_array(var_bc1a896f3fee5ad8, "entitydeleted");
    var_bc1a896f3fee5ad8 = function_5713d46873b29625(var_bc1a896f3fee5ad8);

    if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
      level.var_b447b86d9f2c6586.var_586b30d2c3c0f071[resourcetype][activityname] = function_5713d46873b29625(level.var_b447b86d9f2c6586.var_586b30d2c3c0f071[resourcetype][activityname]);
    }

    function_c059c82404107b02(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, totalamount - var_bc1a896f3fee5ad8.size);
  }
}

function private function_c059c82404107b02(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, amount, var_bc1a896f3fee5ad8 = undefined) {
  if(!isDefined(amount) || amount <= 0) {
    return;
  }

  var_a71a9a0fb80c6444 = amount;

  if(isDefined(var_bc1a896f3fee5ad8)) {
    var_bc1a896f3fee5ad8 = function_5713d46873b29625(var_bc1a896f3fee5ad8);

    if(var_bc1a896f3fee5ad8.size > 0) {
      var_a71a9a0fb80c6444 = max(0, amount - var_bc1a896f3fee5ad8.size);
      assert(amount >= var_bc1a896f3fee5ad8.size, "<dev string:x53>" + var_bc1a896f3fee5ad8.size + "<dev string:x7d>" + amount + "<dev string:x85>" + activityname);
      level thread function_2df2e72d750cf03d(resourcetype, var_a98d07f7a054ff29, activitytype, activityname, var_bc1a896f3fee5ad8);
    }
  }

  level.var_b447b86d9f2c6586.counts[var_a98d07f7a054ff29][resourcetype] -= var_a71a9a0fb80c6444;
  level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974[resourcetype] -= var_a71a9a0fb80c6444;
  assert(level.var_b447b86d9f2c6586.counts[var_a98d07f7a054ff29][resourcetype] >= 0);
  assert(level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974[resourcetype] >= 0);
}

function function_4fe4605f81a69697() {
  activityinstance = self;
  var_a98d07f7a054ff29 = activityinstance.category;
  activitytype = activityinstance.type;
  activityname = activityinstance.varianttag;
  var_9ba55644dfb96131 = activityinstance.var_d3254054df6fc17a;

  if(!isDefined(self.var_41964d9110b1cf5)) {
    self.var_41964d9110b1cf5 = [];
  }

  function_c059c82404107b02("entities", var_a98d07f7a054ff29, activitytype, activityname, var_9ba55644dfb96131["entities"], self.var_41964d9110b1cf5["entities"]);
  function_c059c82404107b02("scriptables", var_a98d07f7a054ff29, activitytype, activityname, var_9ba55644dfb96131["scriptables"], self.var_41964d9110b1cf5["scriptables"]);
  function_c059c82404107b02("vehicles", var_a98d07f7a054ff29, activitytype, activityname, var_9ba55644dfb96131["vehicles"], self.var_41964d9110b1cf5["vehicles"]);
}

function function_2fdf4c6f6ce33a2a() {
  activityinstance = self;
  var_a98d07f7a054ff29 = activityinstance.category;
  activitytype = activityinstance.type;
  activityname = activityinstance.varianttag;
  activityinstance.var_d3254054df6fc17a = function_379bfa96ac471769();
  var_b74c4a1c5249c873 = activityinstance.var_d3254054df6fc17a;
  additionalspawndata = activity_instance_common::function_a45920af4495e9f(activityinstance);
  var_e206e40c465fa7bd = additionalspawndata.parent && additionalspawndata.var_e206e40c465fa7bd;

  if(var_e206e40c465fa7bd) {
    function_5d7f4ceba0aeeb46(additionalspawndata.parent, activityinstance);
    return;
  }

  function_d30353d0d33cd44("entities", var_a98d07f7a054ff29, activitytype, activityname, var_b74c4a1c5249c873["entities"]);
  function_d30353d0d33cd44("scriptables", var_a98d07f7a054ff29, activitytype, activityname, var_b74c4a1c5249c873["scriptables"]);
  function_d30353d0d33cd44("vehicles", var_a98d07f7a054ff29, activitytype, activityname, var_b74c4a1c5249c873["vehicles"]);
}

function private function_9bc70e4cf10315c(resource, resourcetype) {
  if(!isDefined(self.var_41964d9110b1cf5)) {
    self.var_41964d9110b1cf5 = function_33913e883ed9bb61();
  }

  if(!isDefined(self.var_41964d9110b1cf5[resourcetype])) {
    self.var_41964d9110b1cf5[resourcetype] = [];
  }

  self.var_41964d9110b1cf5[resourcetype][self.var_41964d9110b1cf5[resourcetype].size] = resource;

  if(self.varianttag == "ambient") {
    return;
  }

  if(self.var_41964d9110b1cf5[resourcetype].size > self.var_d3254054df6fc17a[resourcetype]) {
    assertmsg("<dev string:x90>" + self.var_d3254054df6fc17a[resourcetype] + "<dev string:xb6>" + resourcetype + "<dev string:xb7>" + self.varianttag + "<dev string:xc3>" + (resource.classname ?? "<dev string:xb6>") + "<dev string:xd0>" + resource.origin + "<dev string:xda>");
  }
}

function private function_177432dbc690cbad(resource, resourcetype) {
  if(!isDefined(self.var_41964d9110b1cf5)) {
    assertmsg("<dev string:x121>" + (self.varianttag ?? self.type) + "<dev string:x134>" + resourcetype + "<dev string:x161>" + (resource.classname ?? "<dev string:x166>") + "<dev string:x170>" + (resource.origin ?? "<dev string:x166>"));
    return;
  }

  assert(arraycontains(self.var_41964d9110b1cf5[resourcetype], resource), "<dev string:x175>" + resourcetype + "<dev string:x161>" + (resource.classname ?? "<dev string:x166>") + "<dev string:x170>" + (resource.origin ?? "<dev string:x166>") + "<dev string:x187>" + (self.varianttag ?? self.type));
  self.var_41964d9110b1cf5[resourcetype] = arrayremove(self.var_41964d9110b1cf5[resourcetype], resource);
}

function function_3d53a3c4bd631ec3(classname, origin, spawnflags, var_7d2a90fa4ff676a2, var_3085cda132eb754) {
  assert(activity_instance_common::isactivityinstance(self));
  ent = spawn(classname, origin, spawnflags, var_7d2a90fa4ff676a2, var_3085cda132eb754);

  if(function_516cca136bef547f() && isDefined(ent)) {
    function_9bc70e4cf10315c(ent, "entities");
  }

  return ent;
}

function function_fc3309a378736988(count = 1) {
  if(!function_516cca136bef547f()) {
    return 1;
  }

  assert(activity_instance_common::isactivityinstance(self));

  if(self.varianttag == "ambient") {
    return function_5bce7b1656341629("entities", "ambient", undefined, undefined, count);
  }

  if(!isDefined(self.var_41964d9110b1cf5)) {
    self.var_41964d9110b1cf5 = function_33913e883ed9bb61();
  }

  return self.var_41964d9110b1cf5["entities"].size + count <= self.var_d3254054df6fc17a["entities"];
}

function function_5ff6eedd0b208f48(vehicleref, spawndata, faildata) {
  assert(activity_instance_common::isactivityinstance(self));
  vehicle = vehicle::spawn(vehicleref, spawndata, faildata);

  if(function_516cca136bef547f() && isDefined(vehicle)) {
    function_9bc70e4cf10315c(vehicle, "vehicles");
    function_9bc70e4cf10315c(vehicle, "entities");
    vehicle callback::add(#"vehicle_husk_spawn", &function_deb651bb99f2e8e4);
  }

  return vehicle;
}

function function_5833e4ba6b50b615(vehicleref, spawndata, faildata) {
  if(!function_516cca136bef547f()) {
    return vehicle::spawn(vehicleref, spawndata, faildata);
  }

  if(!function_5bce7b1656341629("vehicles", "ambient", undefined, undefined, 1)) {
    return;
  }

  vehicle = vehicle::spawn(vehicleref, spawndata, faildata);

  if(isDefined(vehicle)) {
    function_ae795d845f3e495f(vehicle);
  }

  return vehicle;
}

function private function_ae795d845f3e495f(vehicle) {
  function_d30353d0d33cd44("vehicles", "ambient", undefined, undefined, 1);
  function_d30353d0d33cd44("entities", "ambient", undefined, undefined, 1);
  vehicle callback::add(#"vehicle_delete", &function_3c06735926de699d);
  vehicle callback::add(#"vehicle_husk_spawn", &function_958415906e0bde7d);

  if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
    level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7 function_9bc70e4cf10315c(vehicle, "vehicles");
  }
}

function private function_3c06735926de699d(var_f99117948d608e) {
  function_c059c82404107b02("vehicles", "ambient", undefined, undefined, 1);
  function_c059c82404107b02("entities", "ambient", undefined, undefined, 1);

  if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
    level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7.var_41964d9110b1cf5["vehicles"] = arrayremove(level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7.var_41964d9110b1cf5["vehicles"], self);
  }
}

function private function_958415906e0bde7d(params) {
  function_3c06735926de699d(params);
  function_deb651bb99f2e8e4(params);
}

function private function_deb651bb99f2e8e4(params) {
  husk = params.husk;

  if(isent(husk)) {
    function_ae795d845f3e495f(husk);
  }
}

function function_4d956586279ad989(ent) {
  if(!function_516cca136bef547f()) {
    return;
  }

  assert(isent(ent));
  assert(isDefined(self.var_41964d9110b1cf5) || activity_instance_common::isactivityinstance(self));
  function_9bc70e4cf10315c(ent, "entities");
}

function function_360d7e0860217cf4(ent) {
  if(!function_516cca136bef547f()) {
    return;
  }

  assert(isent(ent));
  assert(isDefined(self.var_41964d9110b1cf5) || activity_instance_common::isactivityinstance(self));
  function_177432dbc690cbad(ent, "entities");
}

function function_48d484295fa706f6(veh) {
  if(!function_516cca136bef547f()) {
    return;
  }

  assert(isDefined(veh) && veh vehicle::is_vehicle());
  assert(activity_instance_common::isactivityinstance(self));
  function_9bc70e4cf10315c(veh, "vehicles");
  function_9bc70e4cf10315c(veh, "entities");
  veh callback::add(#"vehicle_husk_spawn", &function_deb651bb99f2e8e4);
}

function function_2948ca4364d60860(vehiclecount, var_13de8a19948f49e8, scriptablecount) {
  if(!function_516cca136bef547f()) {
    return;
  }

  activityinstance = self;
  var_a98d07f7a054ff29 = activityinstance.category;
  ActivityTypeName = activityinstance.type;
  var_5383457952d414cf = activityinstance.varianttag;

  if(vehiclecount) {
    assert(self.var_d3254054df6fc17a["<dev string:x1aa>"] >= vehiclecount);
    self.var_d3254054df6fc17a["vehicles"] = self.var_d3254054df6fc17a["vehicles"] - vehiclecount;
    function_c059c82404107b02("vehicles", var_a98d07f7a054ff29, ActivityTypeName, var_5383457952d414cf, vehiclecount);
  }

  if(var_13de8a19948f49e8) {
    assert(self.var_d3254054df6fc17a["<dev string:x1b3>"] >= var_13de8a19948f49e8);
    self.var_d3254054df6fc17a["entities"] = self.var_d3254054df6fc17a["entities"] - var_13de8a19948f49e8;
    function_c059c82404107b02("entities", var_a98d07f7a054ff29, ActivityTypeName, var_5383457952d414cf, var_13de8a19948f49e8);
  }

  if(scriptablecount) {
    assert(self.var_d3254054df6fc17a["<dev string:x1bc>"] >= scriptablecount);
    self.var_d3254054df6fc17a["scriptables"] = self.var_d3254054df6fc17a["scriptables"] - scriptablecount;
    function_c059c82404107b02("scriptables", var_a98d07f7a054ff29, ActivityTypeName, var_5383457952d414cf, scriptablecount);
  }
}

function function_7e6ceb9ece0c87e7(resourcetype, amount) {
  activityinstance = self;

  if(!function_516cca136bef547f()) {
    return;
  }

  var_cc940e55034069c0 = level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974[resourcetype];
  var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];
  amount = min(var_9ba55644dfb96131 - var_cc940e55034069c0, amount);

  if(amount > 0) {
    var_a98d07f7a054ff29 = activityinstance.category;
    ActivityTypeName = activityinstance.type;
    var_5383457952d414cf = activityinstance.varianttag;
    self.var_d3254054df6fc17a[resourcetype] += amount;
    function_d30353d0d33cd44(resourcetype, var_a98d07f7a054ff29, ActivityTypeName, var_5383457952d414cf, amount);
  }

  return amount;
}

function private function_5d7f4ceba0aeeb46(var_75d82c4ae5159f9f, var_31c22dd780723221) {
  if(!function_516cca136bef547f()) {
    return;
  }

  vehiclecount = var_31c22dd780723221.var_d3254054df6fc17a["vehicles"];
  var_13de8a19948f49e8 = var_31c22dd780723221.var_d3254054df6fc17a["entities"];
  scriptablecount = var_31c22dd780723221.var_d3254054df6fc17a["scriptables"];
  var_75d82c4ae5159f9f function_2948ca4364d60860(vehiclecount, var_13de8a19948f49e8, scriptablecount);
  var_d7cdbfc2868c8ecd = var_31c22dd780723221.category;
  var_955d4e8d65b9a348 = var_31c22dd780723221.type;
  var_4461dc53e879a8b = var_31c22dd780723221.varianttag;

  if(vehiclecount) {
    function_d30353d0d33cd44("vehicles", var_d7cdbfc2868c8ecd, var_955d4e8d65b9a348, var_4461dc53e879a8b, vehiclecount);
  }

  if(var_13de8a19948f49e8) {
    function_d30353d0d33cd44("entities", var_d7cdbfc2868c8ecd, var_955d4e8d65b9a348, var_4461dc53e879a8b, var_13de8a19948f49e8);
  }

  if(scriptablecount) {
    function_d30353d0d33cd44("scriptables", var_d7cdbfc2868c8ecd, var_955d4e8d65b9a348, var_4461dc53e879a8b, scriptablecount);
  }
}

function private function_52126d875f245349() {
  while(true) {
    wait 1;

    if(getdvarint(@ "hash_18f2ea3d7c6ff542", 0) == 0) {
      continue;
    }

    var_232e3fc2c318322b = getdvarint(@ "hash_2709063c6d7e365a", 0);

    if(var_232e3fc2c318322b) {
      setDvar(@ "hash_2709063c6d7e365a", 0);
      logstring("[RM] Dump Begin =====================================");
      var_2c8295f0b1c8c4f9 = [];

      foreach(activityinstance in level.activities.instances) {
        text = activityinstance.varianttag;
        var_33e06da9e2967ea3 = activityinstance.state;
        logstring("[RM] activity instance:" + text + " | State:" + var_33e06da9e2967ea3);

        foreach(resourcetype, limit in activityinstance.var_d3254054df6fc17a) {
          used = activityinstance.var_41964d9110b1cf5[resourcetype].size ?? 0;

          if(!used && !limit) {
            continue;
          }

          text = resourcetype + " " + used + " / " + limit;
          logstring("[RM] " + text);

          if(!isDefined(var_2c8295f0b1c8c4f9[resourcetype])) {
            var_2c8295f0b1c8c4f9[resourcetype] = {
              #var_b7c765711f3f79eb: 0, #current: 0
            };
          }

          var_2c8295f0b1c8c4f9[resourcetype].current += used;
          var_2c8295f0b1c8c4f9[resourcetype].var_b7c765711f3f79eb += limit;
        }
      }

      if(isDefined(level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7.var_41964d9110b1cf5)) {
        logstring("[RM] Ambient Resources");

        foreach(resourcetype, resources in level.var_b447b86d9f2c6586.var_e89c1ce0df45b5c7.var_41964d9110b1cf5) {
          if(resources.size == 0) {
            continue;
          }

          text = resourcetype + " " + resources.size;
          logstring("[RM] " + text);

          if(!isDefined(var_2c8295f0b1c8c4f9[resourcetype])) {
            var_2c8295f0b1c8c4f9[resourcetype] = 0;
          }

          var_2c8295f0b1c8c4f9[resourcetype].current += resources.size;
        }
      }

      logstring("[RM] Dump Spawn Counts ==============================");

      foreach(resourcetype, count in var_2c8295f0b1c8c4f9) {
        var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];
        text = resourcetype + " spawn:" + count.current + " alloc:" + count.var_b7c765711f3f79eb + " limit:" + var_9ba55644dfb96131;
        logstring("[RM] " + text);
      }
    }

    foreach(resourcetype, count in level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974) {
      var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];

      if(count >= var_9ba55644dfb96131 * 0.85 || var_232e3fc2c318322b) {
        logstring("[RM] High resource usage:" + resourcetype + " " + count + " / " + var_9ba55644dfb96131);

        if(resourcetype == "scriptables") {
          var_ebc7a908c778aece = function_7bcc0dcd4d7ee24f();
          logstring("[RM] Free scriptables:" + var_ebc7a908c778aece);
        }
      }
    }

    foreach(resourcetype, activities in level.var_b447b86d9f2c6586.var_586b30d2c3c0f071) {
      if(resourcetype == "scriptables") {
        continue;
      }

      if(activities.size == 0) {
        continue;
      }

      count = 0;

      foreach(activityname, resources in activities) {
        count += resources.size;

        if(var_232e3fc2c318322b && resources.size > 0) {
          logstring("[RM] Dump Unreleased resources:" + resourcetype + " count:" + resources.size + " activity:" + activityname);
        }
      }

      if(count > 0) {
        logstring("[RM] Unreleased resources:" + resourcetype + " count:" + count);
      }
    }
  }
}