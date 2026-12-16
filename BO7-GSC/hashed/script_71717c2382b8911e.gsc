/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71717c2382b8911e.gsc
**********************************************/

#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_46a67238111daff0;
#using script_4cbc77054fb47f6c;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4ad55357f99ed963;

function private autoexec __init__system__() {
  system::register(#"hash_881fb16e521d84ca", undefined, undefined, &init);
}

function init() {
  thread function_9fea7e1262b3da0b();
}

function function_9fea7e1262b3da0b() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("side_scroller_player");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room.var_663f1e39277bee54 = &function_51431cbafeecf4fe;
      room.var_d822af3942fcbc3d = &function_275188d0796bb347;
      room.var_d4ea8a279b48a561 = 1;
      room.var_e1b2540e2c81f811 = 1;
    }
  }
}

function function_275188d0796bb347(room, var_4659d2db90ce8d11 = 0) {
  if(level utility::flag_exist("ztron_game_is_over")) {
    return;
  }

  foreach(player in level.players) {
    player namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(var_4659d2db90ce8d11 ? 0 : 3);

    if(!var_4659d2db90ce8d11 || !level.ztron.var_74a3707334cfe144) {
      player val::set("topdowncamera", "allow_jump", !var_4659d2db90ce8d11);
      player val::set("topdowncamera", "crouch", !var_4659d2db90ce8d11);
    }

    if(var_4659d2db90ce8d11) {
      if(player.inlaststand && isDefined(level.ztron.var_71e541b75fbd7ce5)) {
        player thread[[level.ztron.var_71e541b75fbd7ce5]]();
      }

      player setjumpheightscale(1);
    } else {
      player setjumpheightscale(4);
    }

    player namespace_a9612201fa22447e::function_787d89891b886acf("JUMP_AGAINST_WALL_HINT", 8, 1);
  }

  level namespace_50e888b3bf11cfc3::function_672265518094104d(!var_4659d2db90ce8d11);
}

function function_51431cbafeecf4fe(room) {
  level.ztron.var_41ed7b900e747c2a = 1;
  level.var_8972cc8b6869f399 = 1;
  level.var_5ac542875a6578d7 = 1;
  room.var_76a1c6d566d98aed = 1;
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  function_b29d40b654fb2e93(room);
  room function_9fb16ae2c245be92();
  setDvar(@ "hash_60e53c1534cc563c", 1);
  level.ztron.var_ffe07d19d8b6c7b = 2;
  level.ztron.var_71e541b75fbd7ce5 = &onplayerrespawn;
  level thread function_af25186d369bae7b(room);
}

function function_af25186d369bae7b(room) {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over");
  function_275188d0796bb347(room, 1);
  level.ztron.var_ffe07d19d8b6c7b = undefined;
  level.ztron.var_71e541b75fbd7ce5 = undefined;
  level.var_8972cc8b6869f399 = 0;
  level.ztron.var_41ed7b900e747c2a = 0;
  level.var_5ac542875a6578d7 = 0;
  namespace_a9612201fa22447e::function_d43781ee65f990d();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  thread function_c87414f55708c1d3(room);
}

function private function_c87414f55708c1d3(room) {
  self notify(#"hash_dc4c19f49cbee9f9");
  self endon(#"hash_dc4c19f49cbee9f9");
  level endon(#"ztron_game_is_over");
  level waittill(#"hash_5849d7983ad90165");
  wait 0.1;
  setDvar(@ "hash_60e53c1534cc563c", 0);
}

function onplayerrespawn(params) {
  self notify(#"hash_1024a1f5a5703513");
  self endon(#"hash_1024a1f5a5703513");

  if(self.ztron.checkpoint.valid) {
    spot = self.ztron.checkpoint.origin;
  } else {
    room = level.ztron.var_8a9067aa4cd65369;
    spot = room.var_b67846cbb36ed549[self.sessionuimemberindex].origin;
  }

  thread function_a6c97d841e5c9801();
  thread namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef(0, spot, 0);
}

function function_a6c97d841e5c9801() {
  self notify(#"hash_539ddced7d90137a");
  self endon(#"hash_539ddced7d90137a");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  self waittill(#"last_stand_exit");
  namespace_b477ed59276103f8::function_27d6a856062d1adf();
}

function function_b29d40b654fb2e93(room) {
  var_c729714f49d5788e = room.var_c729714f49d5788e;

  if(!isDefined(var_c729714f49d5788e)) {
    return;
  }

  foreach(point in var_c729714f49d5788e) {
    room thread namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(point);
  }
}

function function_4fd806686bdab01e() {
  return isDefined(level.ztron.var_8a9067aa4cd65369);
}

function function_b15de9c11e1c3e1c() {
  return isDefined(level.ztron.var_8a9067aa4cd65369) && level.ztron.var_8a9067aa4cd65369.type == "side_scroller_player";
}

function private function_9fb16ae2c245be92() {
  self.var_e5f9ec88d8c61c3f = utility::getStructArray("bonus_" + self.name + "_tutorial", "targetname");

  foreach(var_5574c44e65663b41 in self.var_e5f9ec88d8c61c3f) {
    var_5574c44e65663b41.var_1208d6e629e8fac8 = namespace_76c71286a169eb9e::function_b18e5953164335be(var_5574c44e65663b41);
    var_5574c44e65663b41.var_1208d6e629e8fac8 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_expired");
    var_5574c44e65663b41 thread function_55ebca0123740ee0();
  }
}

function private function_55ebca0123740ee0() {
  level endon(#"ztron_game_is_over", #"bonus_room_expired");

  while(true) {
    ent = namespace_52aba2f352ef9408::function_2f4d27d87e05d778();

    if(ent) {
      function_137ab1714847e305(ent);
      wait 15;
    }
  }
}

function private function_137ab1714847e305(ent) {
  switch (int(self.script_noteworthy)) {
    case 1:
      if(!isDefined(ent.ztron.var_a967d35fe4fb3bdb)) {
        ent.ztron.var_a967d35fe4fb3bdb = 0;
      }

      if(ent.ztron.var_a967d35fe4fb3bdb < 3) {
        self.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_side_hint_wall_jump", 1);
        ent.ztron.var_a967d35fe4fb3bdb++;
      }

      break;
    case 2:
      if(!isDefined(ent.ztron.var_1f6e31a0febbe716)) {
        ent.ztron.var_1f6e31a0febbe716 = 0;
      }

      if(ent.ztron.var_1f6e31a0febbe716 < 3) {
        self.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_side_hint_zip_line", 1);
        ent.ztron.var_1f6e31a0febbe716++;
      }

      break;
    case 3:
      if(!self.var_1208d6e629e8fac8.var_64bdade55f294e67) {
        self.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_side_hint_welcome", 1);
        self.var_1208d6e629e8fac8.var_64bdade55f294e67 = 1;
      }

      break;
    default:
      break;
  }
}