/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_equipment_oob.gsc
******************************************************/

#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_9fef9c96e2cb928b;

function init() {
  level.var_99972f03748a2ee7 = getEntArray("equipment_ignore_oob_volume", #script_noteworthy);
  level.var_65c5957bebc58d92 = getEntArray("equipment_force_oob_volum", #script_noteworthy);
  utility::registersharedfunc(#"equipment", #"hash_e0ab82e8a3d12d1d", &function_22c557fc0817e9f3);
  utility::registersharedfunc(#"equipment", #"hash_72c7c53eb92e361f", &function_80fd10a2ad8a9aa5);
  utility::registersharedfunc(#"equipment", #"hash_b423513c70018ac2", &function_596c095bd19ec454);
  utility::registersharedfunc(#"equipment", #"hash_1b48910965b8556e", &function_6ab86b677dd220e1);
}

function function_22c557fc0817e9f3(var_f69f33599ee0de50, var_adfffe798cf97bc2, var_ae99083e3625e115, var_2a909dd2c68b7619) {
  if(isDefined(level.var_99972f03748a2ee7)) {
    foreach(volume in level.var_99972f03748a2ee7) {
      if(self istouching(volume)) {
        return true;
      }
    }
  }

  var_ce1489ecfb0be2ba = function_6ab86b677dd220e1();

  if(var_ce1489ecfb0be2ba.size > 0) {
    foreach(volume in var_ce1489ecfb0be2ba) {
      if(self istouching(volume)) {
        return false;
      }
    }
  }

  zone_struct = zone_manager::function_90e5c3e2272b0130(var_f69f33599ee0de50);

  if(!isDefined(zone_struct) || !zone_struct.is_enabled) {
    return false;
  }

  var_25346c448bb89a37 = self.var_25346c448bb89a37;
  var_9ea2aedbb79faf73 = utility::function_7c45b71b8e0d3cff(self);

  if(isDefined(var_9ea2aedbb79faf73)) {
    if(var_9ea2aedbb79faf73.groundent vehicle::is_vehicle() && var_9ea2aedbb79faf73.groundent vehicle::is_boat()) {
      return false;
    } else if(var_9ea2aedbb79faf73.groundent.var_680baa076be6d8b) {
      return true;
    }

    var_25346c448bb89a37 = getclosestpointonnavmesh(var_f69f33599ee0de50, undefined, 1, 0, 1, 0, 0, 0, var_ae99083e3625e115 ?? 0, var_2a909dd2c68b7619 ?? 0);
  }

  if(!isDefined(var_25346c448bb89a37)) {
    return false;
  }

  if(var_adfffe798cf97bc2) {
    return (distance2dsquared(var_f69f33599ee0de50, var_25346c448bb89a37) < 2025 && abs(var_25346c448bb89a37[2] - var_f69f33599ee0de50[2]) <= 200);
  }

  var_9b6ed8c717a0e55f = 400;

  if(abs(var_25346c448bb89a37[2] - var_f69f33599ee0de50[2]) <= 20) {
    var_170d7e53c44e74cd = sighttracepassed(var_f69f33599ee0de50, var_25346c448bb89a37 + (0, 0, 5), 0, self);

    if(var_170d7e53c44e74cd) {
      var_9b6ed8c717a0e55f = 2025;
    }
  }

  return distancesquared(var_f69f33599ee0de50, var_25346c448bb89a37) < var_9b6ed8c717a0e55f;
}

function function_80fd10a2ad8a9aa5(volume) {
  if(!isent(volume)) {
    return;
  }

  if(!isDefined(level.var_5be91b0ccba3a2ff)) {
    level.var_5be91b0ccba3a2ff = [];
  }

  level.var_5be91b0ccba3a2ff = arraycombineunique(level.var_5be91b0ccba3a2ff, [volume]);
}

function function_596c095bd19ec454(volume) {
  if(!isent(volume)) {
    return;
  }

  if(!isarray(level.var_5be91b0ccba3a2ff)) {
    return;
  }

  level.var_5be91b0ccba3a2ff = arrayremove(level.var_5be91b0ccba3a2ff, volume);
}

function function_6ab86b677dd220e1() {
  var_e1732d251aa7e240 = level.var_65c5957bebc58d92 ?? [];
  var_e5c75964824fb630 = level.var_5be91b0ccba3a2ff ?? [];
  return arraycombineunique(var_e1732d251aa7e240, var_e5c75964824fb630);
}