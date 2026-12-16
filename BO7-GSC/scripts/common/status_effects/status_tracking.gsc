/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\status_tracking.gsc
*************************************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace status_tracking;

function autoexec main() {
  if(!getdvarint(@ "hash_ab96d4e560e43394", 0) && !level.gamemodebundle.var_168d3f1d0b6cf209) {
    level callback::add(#"hash_244314ef9125e636", &function_a34aef984160a893);
    level callback::add(#"player_death", &onplayerdeath);
    level callback::add(#"player_disconnect", &onplayerdisconnect);
    level.var_38f84e6d5f274bb = {
      #statustracker: [], #statusguid: -1, #var_8cd831a3c0cc9bdc: -1
    };
  }
}

function function_25399da4af77eea1() {
  if(level.gamemodebundle.var_168d3f1d0b6cf209 || getdvarint(@ "hash_ab96d4e560e43394", 0)) {
    return;
  }

  level.var_38f84e6d5f274bb.var_8cd831a3c0cc9bdc = level.var_38f84e6d5f274bb.var_8cd831a3c0cc9bdc + 1 & 2147483647;
  return level.var_38f84e6d5f274bb.var_8cd831a3c0cc9bdc;
}

function private function_a5de84a2cfd56f30() {
  level.var_38f84e6d5f274bb.statusguid = level.var_38f84e6d5f274bb.statusguid + 1 & 2147483647;
  return level.var_38f84e6d5f274bb.statusguid;
}

function applystatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statustype, additionalparams) {
  victimguid = recipient.guid;

  if(!victimguid) {
    assertmsg("<dev string:x24>");
    return;
  }

  attackerguid = var_1e4624a03ea41715.guid ?? #"void_guid";

  if((var_8cd831a3c0cc9bdc ?? -1) < 0) {
    assertmsg("<dev string:x61>");
    return;
  }

  if(!statustype) {
    assertmsg("<dev string:xa7>");
    return;
  }

  statustracker = level.var_38f84e6d5f274bb.statustracker;

  if(!isDefined(statustracker[victimguid])) {
    statustracker[victimguid] = [];
  }

  var_be4e2ebacfe6baea = statustracker[victimguid];

  if(!isDefined(var_be4e2ebacfe6baea[attackerguid])) {
    var_be4e2ebacfe6baea[attackerguid] = [];
  }

  var_d69f8fd224466b7c = var_be4e2ebacfe6baea[attackerguid];

  if(!isDefined(var_d69f8fd224466b7c[var_8cd831a3c0cc9bdc])) {
    var_d69f8fd224466b7c[var_8cd831a3c0cc9bdc] = [];
  }

  var_b331bb5138deb68 = var_d69f8fd224466b7c[var_8cd831a3c0cc9bdc];
  statusguid = function_a5de84a2cfd56f30();

  if(!isDefined(var_b331bb5138deb68[statusguid])) {
    var_b331bb5138deb68[statusguid] = [];
  }

  statusstruct = {
    #supportscoreevent: additionalparams.supportscoreevent, #timeapplied: gettime(), #statustype: statustype
  };
  var_b331bb5138deb68[statusguid] = statusstruct;
  return statusguid;
}

function function_820d05797324eca0(recipient, statustype, additionalparams) {
  if(!recipient) {
    assertmsg("<dev string:xe6>");
    return;
  }

  if(!statustype) {
    assertmsg("<dev string:x132>");
    return;
  }

  if(!isDefined(recipient.var_2bee526696230275)) {
    recipient.var_2bee526696230275 = [];
  }

  recipient.var_2bee526696230275[statustype] = gettime();
}

function function_646b346a2f15596c(recipient, statustype, additionalparams) {
  if(!recipient) {
    return;
  }

  if(!statustype) {
    assertmsg("<dev string:x180>");
    return;
  }

  if(recipient.var_2bee526696230275) {
    recipient.var_2bee526696230275[statustype] = undefined;

    if(!recipient.var_2bee526696230275.size) {
      recipient.var_2bee526696230275 = undefined;
    }
  }
}

function function_67efe0a002b0b0a5(recipient, statustype, expirytime, additionalparams) {
  if(!(expirytime > 0)) {
    assertmsg("<dev string:x1cf>");
    return;
  }

  wait expirytime;
  function_646b346a2f15596c(recipient, statustype);
}

function function_f16113ca997f5b39(recipient, statustype, expirytime, var_1c383e957506b3e2, notifyhash, additionalparams) {
  if(!(expirytime > 0)) {
    assertmsg("<dev string:x227>");
    return;
  }

  if(!notifyhash) {
    assertmsg("<dev string:x287>");
    return;
  }

  if(!var_1c383e957506b3e2) {
    assertmsg("<dev string:x2e7>");
    return;
  }

  var_1c383e957506b3e2 utility::waittill_notify_or_timeout(notifyhash, expirytime);
  function_646b346a2f15596c(recipient, statustype);
}

function function_be3ac604aeea243c(recipient, statustype, var_1c383e957506b3e2, notifyhash, additionalparams) {
  if(!notifyhash) {
    assertmsg("<dev string:x352>");
    return;
  }

  if(!var_1c383e957506b3e2) {
    assertmsg("<dev string:x3a9>");
    return;
  }

  var_1c383e957506b3e2 endon(#"disconnect");
  var_1c383e957506b3e2 waittill(notifyhash);
  function_646b346a2f15596c(recipient, statustype);
}

function function_97d762c26d26677b(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, expirytime, additionalparams) {
  if(!(expirytime > 0)) {
    assertmsg("<dev string:x40b>");
    return;
  }

  wait expirytime;
  removestatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid);
}

function function_6b3c6d51642efdb0(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, var_1c383e957506b3e2, notifyhash, additionalparams) {
  if(!notifyhash) {
    assertmsg("<dev string:x454>");
    return;
  }

  if(!var_1c383e957506b3e2) {
    assertmsg("<dev string:x49c>");
    return;
  }

  var_1c383e957506b3e2 endon(#"disconnect");
  var_1c383e957506b3e2 childthread function_a8b79a9ea3d704d5(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, notifyhash);
  var_1c383e957506b3e2 waittill(notifyhash);
  removestatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid);
}

function private function_a8b79a9ea3d704d5(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, notifyhash) {
  self endon(notifyhash);
  self waittill(#"disconnect");
  removestatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid);
}

function function_ef445664dd9d9137(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, expirytime, var_1c383e957506b3e2, notifyhash, additionalparams) {
  if(!(expirytime > 0)) {
    assertmsg("<dev string:x4ef>");
    return;
  }

  if(!notifyhash) {
    assertmsg("<dev string:x540>");
    return;
  }

  if(!var_1c383e957506b3e2) {
    assertmsg("<dev string:x591>");
    return;
  }

  var_1c383e957506b3e2 utility::waittill_notify_or_timeout(notifyhash, expirytime);
  removestatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid);
}

function removestatus(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc, statusguid, additionalparams) {
  victimguid = recipient.guid;

  if(!victimguid) {
    return;
  }

  attackerguid = var_1e4624a03ea41715.guid ?? #"void_guid";

  if((var_8cd831a3c0cc9bdc ?? -1) < 0) {
    assertmsg("<dev string:x5ed>");
    return;
  }

  if((statusguid ?? -1) < 0) {
    assertmsg("<dev string:x634>");
    return;
  }

  statustracker = level.var_38f84e6d5f274bb.statustracker;
  statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc][statusguid] = undefined;

  if(!statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc].size) {
    statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc] = undefined;
  }

  if(!statustracker[victimguid][attackerguid].size) {
    statustracker[victimguid][attackerguid] = undefined;
  }

  if(!statustracker[victimguid].size) {
    statustracker[victimguid] = undefined;
  }
}

function function_1195d97831be7b57(var_1e4624a03ea41715, var_8cd831a3c0cc9bdc) {
  attackerguid = var_1e4624a03ea41715.guid ?? #"void_guid";

  if((var_8cd831a3c0cc9bdc ?? -1) < 0) {
    assertmsg("<dev string:x674>");
    return;
  }

  statustracker = level.var_38f84e6d5f274bb.statustracker;

  foreach(victimguid, attackerentries in statustracker) {
    if(!attackerentries[attackerguid][var_8cd831a3c0cc9bdc]) {
      continue;
    }

    statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc] = undefined;

    if(!statustracker[victimguid][attackerguid].size) {
      statustracker[victimguid][attackerguid] = undefined;
    }

    if(!statustracker[victimguid].size) {
      statustracker[victimguid] = undefined;
    }
  }
}

function function_758095091e5512be(recipient, var_1e4624a03ea41715, var_8cd831a3c0cc9bdc) {
  victimguid = recipient.guid;

  if(!victimguid) {
    assertmsg("<dev string:x6c9>");
    return;
  }

  attackerguid = var_1e4624a03ea41715.guid ?? #"void_guid";

  if((var_8cd831a3c0cc9bdc ?? -1) < 0) {
    assertmsg("<dev string:x712>");
    return;
  }

  statustracker = level.var_38f84e6d5f274bb.statustracker;

  if(!statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc]) {
    return;
  }

  statustracker[victimguid][attackerguid][var_8cd831a3c0cc9bdc] = undefined;

  if(!statustracker[victimguid][attackerguid].size) {
    statustracker[victimguid][attackerguid] = undefined;
  }

  if(!statustracker[victimguid].size) {
    statustracker[victimguid] = undefined;
  }
}

function private function_a34aef984160a893(params) {
  victimguid = params.victim.guid;

  if(!victimguid) {
    assertmsg("<dev string:x764>");
    return;
  }

  statustracker = level.var_38f84e6d5f274bb.statustracker;

  if(!statustracker[victimguid]) {
    return;
  }

  foreach(var_391fe36d290b053f in statustracker[victimguid]) {
    foreach(var_a17ea2330d52188 in var_391fe36d290b053f) {
      foreach(individualstatus in var_a17ea2330d52188) {
        individualstatus.timeofdeath = params.deathtime;
      }
    }
  }
}

function private onplayerdeath(params) {
  if(!params.victim.guid) {
    assertmsg("<dev string:x7af>");
    return;
  }

  level.var_38f84e6d5f274bb.statustracker[params.victim.guid] = undefined;
}

function private onplayerdisconnect(params) {
  if(!self.guid) {
    if(self.connected) {
      assertmsg("<dev string:x7f2>");
    }

    return;
  }

  level.var_38f84e6d5f274bb.statustracker[self.guid] = undefined;

  foreach(attackerentries in level.var_38f84e6d5f274bb.statustracker) {
    if(!attackerentries[self.guid]) {
      continue;
    }

    if(!isDefined(attackerentries[#"void_guid"])) {
      attackerentries[#"void_guid"] = [];
    }

    foreach(var_8cd831a3c0cc9bdc, var_a4dc068fc28ab895 in attackerentries[self.guid]) {
      attackerentries[#"void_guid"][var_8cd831a3c0cc9bdc] = var_a4dc068fc28ab895;
    }

    attackerentries[self.guid] = undefined;
  }
}

function statusactive(attacker, victim, statustype) {
  attackerguid = attacker.guid ?? #"void_guid";
  var_c3c4cf80f02eacdd = level.var_38f84e6d5f274bb.statustracker[victim.guid][attackerguid];

  foreach(statussource in var_c3c4cf80f02eacdd) {
    if(function_389a4f515c2668d4(statussource, #statustype, statustype)) {
      return true;
    }
  }

  if(!victim.guid) {
    assertmsg("<dev string:x83a>");
  }

  if(!statustype) {
    assertmsg("<dev string:x877>");
  }

  return false;
}

function function_61a2753e4d5a34a2(requestedinstance, statustype) {
  var_c3c4cf80f02eacdd = level.var_38f84e6d5f274bb.statustracker[self.guid][self.guid];

  switch (requestedinstance) {
    case #"hash_c4bf47eac7ecc80c":
      foreach(statussource in var_c3c4cf80f02eacdd) {
        if(function_389a4f515c2668d4(statussource, #statustype, statustype)) {
          return statussource;
        }
      }

      break;
    default:
      assertmsg("<dev string:x8cf>");
      break;
  }

  if(!self.guid) {
    assertmsg("<dev string:x931>");
  }

  if(!statustype) {
    assertmsg("<dev string:x992>");
  }
}