/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b63df18394ee4e1.gsc
*********************************************/

#using scripts\mp\maps\mp_sat_whiteout\mp_sat_whiteout_fx.gsc;
#using script_1f0925d68f1e342a;
#using script_49e4a4c208f44b76;
#using scripts\mp\maps\mp_sat_whiteout\gen\mp_sat_whiteout_art.gsc;
#using scripts\mp\maps\mp_sat_whiteout\mp_sat_whiteout_lighting.gsc;
#using scripts\common\active_env\utility;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\flags;
#using scripts\mp\gametypes\obj_bombzone;
#using scripts\mp\load;
#using scripts\mp\objidpoolmanager;

#namespace namespace_2ff2a28fb1d0a17e;

function main() {
  namespace_4c119bff08404d68::main();
  namespace_41833c7d7f635375::main();
  namespace_cd9c7afb9eb58f83::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_whiteout");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  utility::flag_wait("scriptables_ready");
  var_9349e424962b8eb0 = game_utility::getgametype();

  if(arraycontains(["dom", "koth"], var_9349e424962b8eb0)) {
    flags::function_2f3408423ccc9b2e("chevrons_ready");
  }

  level.var_f2b0511935cc0037 = getEnt("moving_platform_obj", "targetname");
  level.var_f31d6a9929717c6d = 0;
  level.var_9e0358431bbb2a1f = 0;
  level.var_e0f3dca43f9ac98 = getEnt("struct_special", "targetname");
  function_c854d9a790ddeb5e();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  function_e673beaceab40bb1();
  function_860d46fc950fc220();
  function_4e5ab2f37bcfee0f();
  function_bbf440bcf41808b1();
  probe = getEnt("moving_platform", "targetname");
  probe linkTo(level.var_f2b0511935cc0037);
  setDvar(@ "hash_1673bfd92c93a024", 640);
  utility::registersharedfunc(#"hash_a4329d0012f0accf", #"hash_b50f0f1668fc8491", &function_3b7eb150befb8b0e);
}

function function_a4695d1ba575480a(params) {}

function private function_3b7eb150befb8b0e(ent, stuckto) {
  if(isent(stuckto) && stuckto ismovingplatform()) {
    tracecontent = trace::create_contents(0, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0);
    ignorelist = [self, ent];
    traceback = trace::ray_trace(self.origin + (0, 0, 58), ent.origin, ignorelist, tracecontent);

    if(!traceback["entity"] || !traceback["entity"] ismovingplatform()) {
      return;
    }

    tracestartpos = (self.origin + traceback["position"]) / 2 + (0, 0, 1) * 20;
    traceendpos = (self.origin + traceback["position"]) / 2 + (0, 0, 1) * -200;
    traceback = trace::sphere_trace(tracestartpos, traceendpos, 6, ignorelist, tracecontent);

    if(traceback["hittype"] != "hittype_none") {
      if(traceback["entity"] && traceback["entity"] ismovingplatform() || traceback["hittype"] == "hittype_world") {
        utility::draw_capsule(traceendpos, 8, 70, undefined, undefined, undefined, int(1000));

        ent unlink();
        ent.origin = traceback["position"] + (0, 0, 10);
        ent.angles = (0, 0, 0);
      }
    }

    ent linkTo(stuckto);
  }
}

function private function_bbf440bcf41808b1() {
  level.var_a564626bcb66b0e5 = getEnt("safety_counter", #script_noteworthy);

  if(level.var_a564626bcb66b0e5) {
    level.var_a564626bcb66b0e5 setscriptablepartstate(#"ones", #"0");
    level.var_ff4fb06d83c5a070 = 0;
    level callback::add(#"player_death", &on_player_death);
  }
}

function private on_player_death(deathdata) {
  if(deathdata.deathtype == "deathType_suicide" && deathdata.inflictor.classname == "trigger_hurt") {
    level.var_ff4fb06d83c5a070++;
    var_d56422bd52bd8b21 = level.var_ff4fb06d83c5a070 >= 1000 ? getxhash(string(int(level.var_ff4fb06d83c5a070 / 1000) % 10)) : #"off";
    var_45933ecfe81bfabf = level.var_ff4fb06d83c5a070 >= 100 ? getxhash(string(int(level.var_ff4fb06d83c5a070 / 100) % 10)) : #"off";
    tens = level.var_ff4fb06d83c5a070 >= 10 ? getxhash(string(int(level.var_ff4fb06d83c5a070 / 10) % 10)) : #"off";
    ones = getxhash(string(level.var_ff4fb06d83c5a070 % 10));
    level.var_a564626bcb66b0e5 setscriptablepartstate(#"hash_c009b32abe31a508", var_d56422bd52bd8b21);
    level.var_a564626bcb66b0e5 setscriptablepartstate(#"hundreds", var_45933ecfe81bfabf);
    level.var_a564626bcb66b0e5 setscriptablepartstate(#"hash_fa42e7ef19ca8b85", tens);
    level.var_a564626bcb66b0e5 setscriptablepartstate(#"ones", ones);
  }
}

function private function_4e5ab2f37bcfee0f() {
  var_619d6a48f5a56867 = getEntArray("no_equipment_zone", #script_noteworthy);
  weaponfilter = [#"remote_robot": 1, #"super_gas_trap": 1];

  foreach(var_4f16c60769e4f39a in var_619d6a48f5a56867) {
    var_4f16c60769e4f39a.weaponfilter = weaponfilter;
  }

  callback::callback(#"hash_500e33f5505ca842", {
    #var_619d6a48f5a56867: var_619d6a48f5a56867
  });
}

function function_e673beaceab40bb1() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  level.var_75d876dd32afb03f = undefined;
  level.var_89cd62d3122f7052 = undefined;
  scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &function_8bc84d5751ab9a72);
  scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_8bc84d5751ab9a72);
  var_c4c19cd0e72fe598 = getentitylessscriptablearray("button_inclinator", #script_noteworthy);
  var_44caf2e74d046555 = getEntArray("button_trigger", #script_noteworthy);

  foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
    var_75ad01c8720053c0 setusableenabled(1);
    var_75ad01c8720053c0 setHintString(&"mp/use_auto_descender");
    var_75ad01c8720053c0 setusefov(120);
    var_75ad01c8720053c0 setuserange(48);

    if(var_75ad01c8720053c0.script_label == "upper") {
      level.var_75d876dd32afb03f = var_75ad01c8720053c0;
    } else if(var_75ad01c8720053c0.script_label == "lower") {
      level.var_89cd62d3122f7052 = var_75ad01c8720053c0;
    }

    var_75ad01c8720053c0 thread function_757e89694284a1ba();
  }

  function_debb0daa6c74e94f(1);

  if(var_c4c19cd0e72fe598.size + var_44caf2e74d046555.size > 0) {
    level thread function_6a3b2fdef09b778d(var_c4c19cd0e72fe598, var_44caf2e74d046555, level.var_f2b0511935cc0037);
  }
}

function private function_8bc84d5751ab9a72(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  if(e_instance.script_noteworthy == "button_inclinator") {
    level notify(#"hash_8b5baf20b0dcfa0b", e_player);
  }
}

function private function_757e89694284a1ba() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", e_user);
    level notify(#"hash_8b5baf20b0dcfa0b", e_user);
  }
}

function private function_6a3b2fdef09b778d(var_c4c19cd0e72fe598, var_44caf2e74d046555, e_mover) {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_df6b5577b05db5d0", 0)) {
    function_fe2bb82f5d223406(var_c4c19cd0e72fe598);
    return;
  }

  var_a52f3131dc4f5fb7 = 1;

  while(true) {
    level waittill(#"hash_8b5baf20b0dcfa0b", e_user);

    if(var_a52f3131dc4f5fb7) {
      level notify(#"hash_355172a818ac717c");
      var_a52f3131dc4f5fb7 = 0;
    }

    foreach(scr_button in var_c4c19cd0e72fe598) {
      scr_button setscriptablepartstate("arcwire_transmitter", "activate");
    }

    foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
      var_75ad01c8720053c0 setusableenabled(0);
    }

    wait 0.5;
    namespace_7f4016b1e5df5533::function_5dc510628c277e22(e_mover);
    e_mover waittill(#"move_ended");
    wait 4;

    foreach(scr_button in var_c4c19cd0e72fe598) {
      scr_button setscriptablepartstate("arcwire_transmitter", "standby");
    }

    foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
      var_75ad01c8720053c0 setusableenabled(1);
    }

    if(level.var_9e0358431bbb2a1f) {
      function_debb0daa6c74e94f(1);

      foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
        var_75ad01c8720053c0 setHintString(&"mp/use_auto_descender");
      }
    } else {
      function_debb0daa6c74e94f(0);

      foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
        var_75ad01c8720053c0 setHintString(&"mp/use_auto_ascender");
      }

      e_mover thread function_a940d04cf585ab4f();
    }

    level.var_9e0358431bbb2a1f = !level.var_9e0358431bbb2a1f;
  }
}

function function_fe2bb82f5d223406(var_c4c19cd0e72fe598) {
  foreach(scr_button in var_c4c19cd0e72fe598) {
    scr_button setscriptablepartstate("arcwire_transmitter", "disabled");
  }
}

function function_debb0daa6c74e94f(var_22754e38a04d6172) {
  if(var_22754e38a04d6172 == 0) {
    if(isDefined(level.var_75d876dd32afb03f)) {
      level.var_75d876dd32afb03f hide();
    }

    if(isDefined(level.var_89cd62d3122f7052)) {
      level.var_89cd62d3122f7052 show();
    }

    return;
  }

  if(var_22754e38a04d6172 == 1) {
    if(isDefined(level.var_75d876dd32afb03f)) {
      level.var_75d876dd32afb03f show();
    }

    if(isDefined(level.var_89cd62d3122f7052)) {
      level.var_89cd62d3122f7052 hide();
    }
  }
}

function function_3301daf0bb821038(var_f149be4c6d71abc7, e_mover) {
  level endon(#"game_ended");
  level waittill(#"hash_355172a818ac717c");

  foreach(var_c8b3f83421f9cf62 in var_f149be4c6d71abc7) {
    var_c8b3f83421f9cf62 scriptableclearparententity();
    var_c8b3f83421f9cf62 scriptablesetparententity(e_mover, var_c8b3f83421f9cf62.origin - e_mover.origin, var_c8b3f83421f9cf62.angles - e_mover.angles);
  }
}

function function_a940d04cf585ab4f(e_mover) {
  level endon(#"game_ended");
  level endon(#"hash_8b5baf20b0dcfa0b");
  wait 15;
  level notify(#"hash_8b5baf20b0dcfa0b", undefined);
}

function function_c854d9a790ddeb5e() {
  var_58634a888f03d961 = getEnt("moving_platform_obj", #targetname);
  var_9349e424962b8eb0 = game_utility::getgametype();

  if(var_9349e424962b8eb0 == "sd") {
    flags::function_2f3408423ccc9b2e("bombZones_ready");
    var_ca9acf9265e55d2e = [];
    var_db293dd2b8d10fce = level.objectives["_a"];
    var_b09dc3cda2327dca = var_db293dd2b8d10fce.trigger;
    var_60d096117d339efe = var_db293dd2b8d10fce.visuals[0];
    var_7f4db202932be1fe = getEnt("moving_bombzone_a_collision", #targetname);
    var_1b0b12f08730b69b = getEnt("damaged_bombzone_a", #script_noteworthy);
    var_ca9acf9265e55d2e[var_ca9acf9265e55d2e.size] = var_b09dc3cda2327dca;
    var_ca9acf9265e55d2e[var_ca9acf9265e55d2e.size] = var_60d096117d339efe;
    var_ca9acf9265e55d2e[var_ca9acf9265e55d2e.size] = var_7f4db202932be1fe;
    var_ca9acf9265e55d2e[var_ca9acf9265e55d2e.size] = var_1b0b12f08730b69b;

    foreach(var_becc84db71389190 in var_ca9acf9265e55d2e) {
      var_becc84db71389190 enablelinkTo();
      var_becc84db71389190 linkTo(var_58634a888f03d961);
    }

    var_db293dd2b8d10fce.objidnum = obj_bombzone::getreservedobjid(var_db293dd2b8d10fce.objectivekey);

    if(!isDefined(var_db293dd2b8d10fce.offset3d)) {
      var_db293dd2b8d10fce.offset3d = (0, 0, 64);
    }

    var_db293dd2b8d10fce.var_9795757cb4772679 = var_b09dc3cda2327dca.origin + var_db293dd2b8d10fce.offset3d - var_58634a888f03d961.origin;
    var_b09dc3cda2327dca.gameobject = var_db293dd2b8d10fce;
    var_58634a888f03d961.var_33280ff0477f0390 = var_b09dc3cda2327dca;
    var_58634a888f03d961 thread function_f3fd5eaa29a303c7();
  }

  var_f480d7448f241467 = function_84923af2e3155e47();

  foreach(var_a3d8175dffc8bef2 in var_f480d7448f241467) {
    var_e404d5921ae3bcc3 = [];
    var_e404d5921ae3bcc3[0] = [(1199, -4062, 448), (0, 0, 0)];
    var_e404d5921ae3bcc3[1] = [(1199, -4126.01, 448), (0, 0, 0)];
    var_e404d5921ae3bcc3[2] = [(1199, -4190.01, 448), (0, 0, 0)];
    var_e404d5921ae3bcc3[3] = [(1199, -4254.01, 448), (0, 0, 0)];
    var_e404d5921ae3bcc3[4] = [(1253.07, -4288.11, 448), (0, 90, 0)];
    var_e404d5921ae3bcc3[5] = [(1317.07, -4288.11, 448), (0, 90, 0)];
    var_e404d5921ae3bcc3[6] = [(1381.07, -4288.11, 448), (0, 90, 0)];
    var_e404d5921ae3bcc3[7] = [(1445.07, -4288.11, 448), (0, 90, 0)];
    var_e404d5921ae3bcc3[8] = [(1509.07, -4288.11, 448), (0, 90, 0)];
    var_e404d5921ae3bcc3[9] = [(1551, -4246, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[10] = [(1551, -4182, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[11] = [(1551, -4118, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[12] = [(1551, -4054, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[13] = [(1551, -3990, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[14] = [(1551, -3926, 447), (0, 180, 0)];
    var_e404d5921ae3bcc3[15] = [(1512.88, -3903.88, 447), (0, -90, 0)];
    var_e404d5921ae3bcc3[16] = [(1448.88, -3903.88, 447), (0, -90, 0)];
    var_fd0032a62ad85144 = [];
    var_d362324ee152cea4 = 0;

    foreach(var_c8b3f83421f9cf62 in level.objectives[var_a3d8175dffc8bef2.script_label].chevrons) {
      v_origin = var_e404d5921ae3bcc3[var_d362324ee152cea4 % var_e404d5921ae3bcc3.size][0];
      var_4703226852537734 = var_e404d5921ae3bcc3[var_d362324ee152cea4 % var_e404d5921ae3bcc3.size][1];
      var_3f5e8aa838e40ef3 = spawnscriptable("sat_gamemode_chevron_dynamic", v_origin, var_4703226852537734);
      var_3f5e8aa838e40ef3.numchevrons = var_c8b3f83421f9cf62.numchevrons;
      var_fd0032a62ad85144[var_fd0032a62ad85144.size] = var_3f5e8aa838e40ef3;
      var_1a5d8528edba5ab0 = "chevron_";

      for(i = 0; i < var_c8b3f83421f9cf62.numchevrons; i++) {
        var_c8b3f83421f9cf62 setscriptablepartstate(var_1a5d8528edba5ab0 + i, "off");
        var_3f5e8aa838e40ef3 setscriptablepartstate(var_1a5d8528edba5ab0 + i, "idle");
      }

      level thread function_3301daf0bb821038(var_fd0032a62ad85144, var_58634a888f03d961);
      var_d362324ee152cea4++;
    }

    level.objectives[var_a3d8175dffc8bef2.script_label].chevrons = [];
    level.objectives[var_a3d8175dffc8bef2.script_label].chevrons = var_fd0032a62ad85144;
    var_a3d8175dffc8bef2 enablelinkTo();
    var_a3d8175dffc8bef2 linkTo(var_58634a888f03d961);
    var_58634a888f03d961.var_33280ff0477f0390 = var_a3d8175dffc8bef2;
    var_a07bd3ae97b81f1c = var_58634a888f03d961.var_33280ff0477f0390.gameobject;
    var_a07bd3ae97b81f1c.var_9795757cb4772679 = var_a3d8175dffc8bef2.origin + var_a07bd3ae97b81f1c.offset3d - var_58634a888f03d961.origin;
  }

  if(isDefined(var_58634a888f03d961.var_33280ff0477f0390)) {
    var_a07bd3ae97b81f1c = var_58634a888f03d961.var_33280ff0477f0390.gameobject;
    objidpoolmanager::update_objective_position(var_a07bd3ae97b81f1c.objidnum, var_58634a888f03d961.origin + var_a07bd3ae97b81f1c.var_9795757cb4772679);
    var_58634a888f03d961 thread function_3172881eadc8af8d();
  }
}

function function_f3fd5eaa29a303c7() {
  level endon(#"game_ended");
  level waittill(#"bomb_planted", var_2b61a15bc7c446a7, planter);
  waitframe();

  if(var_2b61a15bc7c446a7.objectivekey != "_a") {
    return;
  }

  if(planter) {
    var_2b61a15bc7c446a7.bombdefusetrig.origin = planter.origin;
    level.sdbombmodel.origin = planter.origin;
  }

  var_2b61a15bc7c446a7.bombdefusetrig enablelinkTo();
  var_2b61a15bc7c446a7.bombdefusetrig linkTo(self);
  level.sdbombmodel enablelinkTo();
  level.sdbombmodel linkTo(self);
  var_2b61a15bc7c446a7.var_9795757cb4772679 = var_2b61a15bc7c446a7.offset3d;
  level.sdbombmodel thread function_d2de282fb72715be();
}

function function_d2de282fb72715be() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    objidpoolmanager::update_objective_position(level.defuseobject.objidnum, self.origin + level.defuseobject.offset3d);

    if(level.defuseobject.radialtimeobjid) {
      objidpoolmanager::update_objective_position(level.defuseobject.radialtimeobjid, self.origin + level.defuseobject.offset3d);
    }

    wait 0.25;
  }
}

function function_84923af2e3155e47() {
  var_9349e424962b8eb0 = game_utility::getgametype();

  if(!arraycontains(["dom", "koth"], var_9349e424962b8eb0)) {
    return;
  }

  switch (var_9349e424962b8eb0) {
    case #"hash_f4a9126c03d3385b":
      var_918858242a4918c0 = getEnt("b", #target);
      var_f480d7448f241467 = [var_918858242a4918c0];
      break;
    case #"hash_6efb0f59a62300fb":
      var_c8c2c40e19516bdd = getEnt("hardpoint_vis_01", #target);
      var_f480d7448f241467 = [var_c8c2c40e19516bdd];
      break;
  }

  return var_f480d7448f241467;
}

function function_3172881eadc8af8d() {
  level endon(#"game_ended");
  var_a07bd3ae97b81f1c = self.var_33280ff0477f0390.gameobject;

  while(true) {
    objidpoolmanager::update_objective_position(var_a07bd3ae97b81f1c.objidnum, self.origin + var_a07bd3ae97b81f1c.var_9795757cb4772679);
    waitframe();
  }
}

function private function_860d46fc950fc220() {
  var_29425392539aba5c = getnoentvolumearray("crush_zone_inclinator", #script_noteworthy);
  var_789eb79622e56fed = getnoentvolumearray("crush_zone_railing", #script_noteworthy);

  foreach(var_2a8e42ed430f1185 in var_29425392539aba5c) {
    utility::function_9fc28d50a2652cd7(var_2a8e42ed430f1185);
    var_2a8e42ed430f1185 thread function_1b89513d86c59df6(level.var_f2b0511935cc0037);
  }

  foreach(var_2a8e42ed430f1185 in var_789eb79622e56fed) {
    utility::function_9fc28d50a2652cd7(var_2a8e42ed430f1185);
    var_2a8e42ed430f1185 thread function_1b89513d86c59df6(level.var_e0f3dca43f9ac98);
    var_2a8e42ed430f1185 thread function_ae285bd55c01d377(level.var_e0f3dca43f9ac98);
  }
}

function private function_1b89513d86c59df6(var_d524bbdd7eeebf9e) {
  level endon(#"game_ended");

  while(true) {
    var_d524bbdd7eeebf9e waittill(#"move_started");
    thread utility::function_6949f16f10cfdbee(var_d524bbdd7eeebf9e.var_2a8e42ed430f1185);
    var_d524bbdd7eeebf9e.var_2a8e42ed430f1185 thread utility::function_6949f16f10cfdbee(self);
    var_d524bbdd7eeebf9e waittill(#"move_ended");
    thread utility::function_9074f7fdf422f8e5();
    var_d524bbdd7eeebf9e.var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
  }
}

function private function_ae285bd55c01d377(var_d524bbdd7eeebf9e) {
  level endon(#"game_ended");

  while(true) {
    var_d524bbdd7eeebf9e waittill(#"move_started");
    thread utility::function_5ca354a4734a1bd8();
    var_d524bbdd7eeebf9e waittill(#"move_ended");
    thread utility::function_9074f7fdf422f8e5();
  }
}