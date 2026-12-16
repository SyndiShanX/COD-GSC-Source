/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6956e74a0b6836f8.gsc
**********************************************/

#using script_13865ca76df87ea;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace cluster_grenade;

function private autoexec function_81c9faf98624c121() {
  level callback::add("init_grenade", &cluster_init);

  if(level.var_ee980b280f978ae) {
    level callback::add(#"player_damaged", &onplayerdamaged);
  }
}

function cluster_init(params) {
  weapons::registerusedcallback("cluster_grenade", &cluster_used);
  equipment_mp::registercallback("equip_cluster_grenade", "onDestroyedByTrophy", &function_9a577de6fbef432b);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #customhit: 1, #equipref: "equip_cluster_grenade"});
}

function function_9a577de6fbef432b() {
  if(!self) {
    return;
  }

  self stopsounds();
  waitframe();

  if(self) {
    self delete();
  }
}

function cluster_used(grenade) {
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_object.basenamehash);
  grenade.tableinfo = equipment_mp::getequipmenttableinfo(ref);
  bundle = grenade.tableinfo.bundle;

  if(!isDefined(level.var_1de668bdb367b433[bundle.cluster_grenadesubmunition])) {
    level.var_1de668bdb367b433[bundle.cluster_grenadesubmunition] = ref;
  }

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  grenade_owner = grenade.owner;
  grenade setscriptablepartstate(#"visual", #"visible", 0);
  var_454a54817babd12 = bundle.var_8a83c2cd856419ed ?? 6;
  var_821ef0ee41bff0ca = bundle.var_2a868527ab04ec81 ?? 350;
  var_811e86dda80a5a10 = bundle.var_7ebf0ef44d0572b3 ?? 350;
  var_752d40aa4237b7ac = bundle.var_871189fe3242791f ?? 35;
  var_29aa529fc3f21896 = bundle.var_d26c1297928ce3a5 ?? 10;
  var_32dc73b83c73b6f8 = bundle.var_901b5f79af979eb2 ?? 5.5;
  var_31461f2463d385ba = bundle.var_81b2e9d4d16f1890 ?? 5;

  if(bundle.var_c7709714d768097c && grenade.weapon_object hasattachmenthash(bundle.var_c7709714d768097c)) {
    var_3d1bd1f3765592db = bundle.var_cac040ac7c3c098a ?? 2;
    var_454a54817babd12 += var_3d1bd1f3765592db;
  }

  var_9577343e6ed74769 = grenade getentitynumber();
  var_5caa49c181d18e1c = grenade.birthtime;

  if(level.var_ee980b280f978ae) {
    grenade thread function_6e09018aa2e60c03(var_9577343e6ed74769);
  }

  grenade waittill(#"explode", detonationposition);

  if(!grenade_owner) {
    return;
  }

  var_90e95e5d0783f95 = namespace_de7b719e85d98dcc::function_59f0aef415632a71(grenade, "submunition_weapon") ?? makeweapon(bundle.cluster_grenadesubmunition);

  for(i = 0; i < var_454a54817babd12; i++) {
    launch_force = var_821ef0ee41bff0ca;

    if(var_811e86dda80a5a10 < var_821ef0ee41bff0ca) {
      launch_force = randomfloatrange(var_811e86dda80a5a10, var_821ef0ee41bff0ca);
    }

    launch_angle = var_752d40aa4237b7ac;

    if(var_29aa529fc3f21896 < var_752d40aa4237b7ac) {
      launch_angle = randomfloatrange(var_29aa529fc3f21896, var_752d40aa4237b7ac);
    }

    launch_direction = (cos(launch_angle), 0, sin(launch_angle));
    launch_offset_position = launch_direction * 30;
    angle_progress = i / var_454a54817babd12;
    submunition_yaw = angle_progress * 6.28318 * 57.2958;
    submunition_direction = rotatevector(launch_direction, (0, submunition_yaw, 0));
    launch_velocity = submunition_direction * launch_force;
    fuse_time = var_32dc73b83c73b6f8;

    if(var_31461f2463d385ba < var_32dc73b83c73b6f8) {
      fuse_time = randomfloatrange(var_31461f2463d385ba, var_32dc73b83c73b6f8);
    }

    submunition = magicgrenademanual(var_90e95e5d0783f95, detonationposition + launch_offset_position, launch_velocity, fuse_time, grenade_owner);
    weapons::grenadeinitialize(submunition, var_90e95e5d0783f95);
    submunition.var_a7803e45d8e63517 = var_9577343e6ed74769;
    submunition.equipmentref = "equip_cluster_grenade_submunition";
    submunition.eventid = grenade.eventid;
    submunition.var_de862ee85e3e2f42 = var_5caa49c181d18e1c;
    submunition setscriptablepartstate(#"visual", #"visible", 0);
    submunition setCanDamage(0);
    submunition thread function_bd2d58526614fa90(fuse_time);

    if(!isDefined(var_e13d86757c0d53fe)) {
      var_e13d86757c0d53fe = [];
    }

    var_e13d86757c0d53fe[var_e13d86757c0d53fe.size] = submunition;
  }

  if(level.var_ee980b280f978ae) {
    thread function_bc39314fbfaf9317(var_e13d86757c0d53fe, grenade.eventid);
  }
}

function private function_bd2d58526614fa90(fusetime) {
  self endon(#"explode", #"death");
  var_f8b4b4ba7a660e2 = 10;
  var_cdf5e322ac34c48 = 5;
  var_29aba6824ebd3969 = var_f8b4b4ba7a660e2 - var_cdf5e322ac34c48;
  var_11aec10861fb8f9e = 0.1;
  var_d0f62f2df36663c9 = var_11aec10861fb8f9e / fusetime;
  var_9d0b83be54d3a038 = 1 - var_d0f62f2df36663c9 * var_cdf5e322ac34c48;
  var_f6656d347387d035 = 0.05;
  var_a4c1deade4a45765 = var_9d0b83be54d3a038 / var_29aba6824ebd3969 + (var_29aba6824ebd3969 - 1) * var_f6656d347387d035 / 2;
  var_d9474a2e98b48a62 = fusetime * var_a4c1deade4a45765;

  for(var_c8e1c4fd0c8610fc = 0; true; var_c8e1c4fd0c8610fc = 1) {
    self setscriptablepartstate(#"hash_f3459f8487ea2afe", #"active", 0);
    wait var_11aec10861fb8f9e / 2;
    self setscriptablepartstate(#"hash_f3459f8487ea2afe", #"inactive", 0);
    wait var_11aec10861fb8f9e / 2;

    if(!var_c8e1c4fd0c8610fc) {
      var_17f25bd7c6c4df1f = var_d9474a2e98b48a62 - var_11aec10861fb8f9e;

      if(var_17f25bd7c6c4df1f <= 0) {
        var_c8e1c4fd0c8610fc = 1;
      } else {
        wait var_17f25bd7c6c4df1f;
      }

      var_a4c1deade4a45765 -= var_f6656d347387d035;

      if(var_a4c1deade4a45765 < var_d0f62f2df36663c9) {
        var_a4c1deade4a45765 = var_d0f62f2df36663c9;
        var_c8e1c4fd0c8610fc = 1;
      }

      var_d9474a2e98b48a62 = fusetime * var_a4c1deade4a45765;

      if(var_d9474a2e98b48a62 < var_11aec10861fb8f9e) {
        var_d9474a2e98b48a62 = var_11aec10861fb8f9e;
      }
    }
  }
}

function function_6e09018aa2e60c03(var_9577343e6ed74769) {
  eventdata = utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #equipref: "equip_cluster_grenade", #attacker: self.owner, #einflictor: self
  });

  if(eventdata) {
    self.eventid = eventdata.eventid;
  }
}

function private onplayerdamaged(params) {
  if(params.einflictor.equipmentref == "equip_cluster_grenade_submunition" || utility::callsharedfunc(#"equipment", #"getequipmentreffromweapon", params.objweapon) == "equip_cluster_grenade") {
    var_13365d95d2d286cd = {
      #armordamage: params.lightarmordamage, #healthdamage: params.healthdamage, #victim: params.victim, #attacker: params.eattacker, #equipref: "equip_cluster_grenade", #eventid: params.einflictor.eventid
    };
    thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", var_13365d95d2d286cd);
  }
}

function private function_bc39314fbfaf9317(var_e13d86757c0d53fe, eventid) {
  var_53a3104f8dc56f17 = var_e13d86757c0d53fe && isarray(var_e13d86757c0d53fe) ? arraycopy(var_e13d86757c0d53fe) : [];

  while(var_53a3104f8dc56f17.size > 0) {
    var_53a3104f8dc56f17 = function_5713d46873b29625(var_53a3104f8dc56f17);
    wait 0.1;
  }

  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #equipref: "equip_cluster_grenade", #eventid: eventid, #owner: self
  });
}