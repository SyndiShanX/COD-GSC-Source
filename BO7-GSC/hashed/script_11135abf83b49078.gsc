/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11135abf83b49078.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5cda26b07ee216bf;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6de1b9fbdf8db6bb;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_443013a0112e4fb4;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(!isDefined(settings)) {
    return;
  }

  utility::add_fx("weyward_bomb_damaged_impact_fx", settings.var_c59d9e593755fc88);
  utility::add_fx("weyward_bomb_explode_fx", settings.var_bd4d13aeb2e9c059);
  utility::add_fx("weyward_bomb_explode_emp_fx", settings.var_3ae533014ba204f5);
}

function function_56ab258fe2a3cce3() {
  function_9e44ffa521fda945();
}

function function_e90732b4e9c03d3b() {
  self.var_250c83948ce0a85e = 0;
  self.var_bab8bb1c915fa3cc = 0;
  self.var_3bedf355eb24780 = undefined;
  self.var_ef0cd55f42143b69 = [];
  self.var_f1c0067ee9ed6065 = 0;
  self.var_1ada2a172a2ae255 = undefined;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_4d76aa6108c4d1d2 = settings.var_621d8f47bd29261a ?? 12;
  self.var_382480378334291e = settings.var_3eac14657eae3911 ?? 160;
  self.var_57337cb6095c351d = settings.var_e3f08b1a079cf30b ?? 240;
  self.var_174ca7feb8617c45 = settings.var_f609e31e2455b773 ?? 0.1;
  self.var_95fa92da38b854e4 = settings.var_cb9d37b40ffcca9d ?? 0.2;
  self.var_b5e9f872c083744e = settings.var_3ce65f5de508e70d ?? 1.5;
  self.var_d8943db542887cf5 = settings.var_b1e81140fcabe6ac ?? 5000;
  self.var_ea06d6275179d953 = settings.var_fdcbcd956cac5552 ?? 500;
  self.var_7f55630e4f757de8 = settings.var_7b44fbd1758763fc ?? 20;
  self.var_bb70f7400318a83e = settings.var_464672d7db957e31 ?? 45;
  self.var_36b553e34a8b16f2 = settings.var_578b57661a40d2b5 ?? 2.5;
  self.var_f9d7e3faad4ea401 = settings.var_be8ece6792e303e9 ?? 200;
  self.var_84d0db36839c456a = settings.var_8ec52cb5f5bf12b1 ?? 1.25;
  self.var_ef6ab62ba4f42d67 = settings.var_282255b7ab12f384 ?? 4;
  self.var_fc0bf852e19ab29a = settings.var_3620bec5823c77de ?? 5;
  self.var_7d15a46c000f1df0 = settings.var_51730ac850a39b34 ?? 200;
  self.var_34dae70a981d0ba3 = settings.var_b25314408b108617 ?? 250;
  self.var_dfe787d378520a8d = settings.var_cb90986d8c188058 ?? 2;
  self.var_9bf3b5807ec9d019 = settings.var_ab0280a494f7d3ad ?? 120;
  self.var_96d8f07fbf680e42 = settings.var_eb40f3a5801ba196 ?? 30;
  self.var_e63dd0310c59e5d1 = settings.var_aba17a351e1f92ab ?? 180;
  self.var_f9fbce9340100b7e = settings.var_346fd9a01ee833ac ?? 80;
  self.var_eeba27db1331930d = settings.bombexplosionradius ?? 200;
  self.var_94b9c4d4b97bee45 = settings.var_8969f2d4a748567c ?? 10;
  self.var_27361acf169d1dbc = settings.var_4ea11c1a68d8e398 ?? 5;
  self.var_cf37fe9c1e94f08d = settings.var_ea75c0222e865d7b ?? 10;
  self.var_6b8cd8519ad9ae2c = settings.var_b4526894dd58074c ?? 60;
  self.var_c52b88ee46294294 = settings.var_fab7e35e939695ec ?? 120;
  self.var_2dd37e6a67b02254 = settings.var_de90b24a57e32463 ?? 300;
  self.var_698bd458cb217313 = settings.var_9e907532f9ef4b5b ?? 8;
  self.var_9759bc8bf4a77945 = settings.var_c8f0946988620e0d ?? 0.35;
  self.var_defd4243f03167a7 = settings.var_4183ab1a4c4fb18d ?? 12;
  self.var_1aa6e3f2fc788d29 = settings.var_b4ea1671217e485b ?? 0.25;
  self.var_2a6a014464a8338 = settings.var_2c67c9b7caf3107 ?? 1;
  self.var_864f7da030e1538 = settings.var_a00a391554096090 ?? 0;
  thread function_1f8e3185d7016cab();
}

function function_6323a829b45cc5bb(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(!getdvarint(@ "hash_bbb1226e8969efdf", self.var_2a6a014464a8338)) {
    if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("bomb")) {
      namespace_c57c4bda2cd4484a::function_e150aff9299e8439();
    }

    return anim.failure;
  }

  if(namespace_77f0670c8a2e733c::function_37f4de727b08b964()) {
    return anim.running;
  }

  if(!namespace_16f48c3a2853bf83::function_56db8ae62fa6ec66(2)) {
    if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("bomb")) {
      namespace_c57c4bda2cd4484a::function_e150aff9299e8439();
    }

    return anim.failure;
  }

  if(self.var_250c83948ce0a85e) {
    if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("bomb")) {
      namespace_c57c4bda2cd4484a::function_e150aff9299e8439();
    }

    return anim.failure;
  }

  if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("bomb")) {
    var_54536d6f9c8a4837 = namespace_c57c4bda2cd4484a::function_3ff492a8c06c648e();

    if(!namespace_c57c4bda2cd4484a::function_3719f5ec7b5bd679()) {
      namespace_c57c4bda2cd4484a::function_f24771760c767129();
      return anim.failure;
    }

    if(!namespace_c57c4bda2cd4484a::function_8c043ec24462c79()) {
      return anim.failure;
    }

    forward_dir = anglesToForward((0, self.angles[1], 0));
    var_487dd6796c7dae4d = vectornormalize2(var_54536d6f9c8a4837.origin - self.origin);

    if(vectordot(forward_dir, var_487dd6796c7dae4d) <= 0.4) {
      namespace_c57c4bda2cd4484a::function_e70c18ec4d85221f();
      return anim.failure;
    }

    self.var_1ada2a172a2ae255 = var_54536d6f9c8a4837;
    namespace_77f0670c8a2e733c::function_d7144ac95cf9f789();
    return anim.running;
  }

  if(!function_4f2c6329204468cf()) {
    return anim.failure;
  }

  if(!isalive(self.enemy)) {
    return anim.failure;
  }

  if(!function_a6ac544aaddd509d(self.enemy)) {
    return anim.failure;
  }

  namespace_77f0670c8a2e733c::function_d7144ac95cf9f789();
  return anim.running;
}

function function_f6cc1af5b32c5302() {
  if(!self.var_250c83948ce0a85e && !namespace_77f0670c8a2e733c::function_37f4de727b08b964()) {
    return;
  }

  self notify(#"bBombEnded");
}

function private function_1f8e3185d7016cab() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_9fe5ac4981ea08c2");
    var_6d459758e3503c2e = self.var_1ada2a172a2ae255;
    var_7996fe583d490f7c = function_266be57f06ffbd11(var_6d459758e3503c2e);
    self.var_1ada2a172a2ae255 = undefined;
    self.var_bab8bb1c915fa3cc = gettime();

    if(var_6d459758e3503c2e) {
      namespace_c57c4bda2cd4484a::function_169e0fd0d1155118("bomb", var_7996fe583d490f7c);
      namespace_c57c4bda2cd4484a::function_f24771760c767129();
    } else {
      namespace_c57c4bda2cd4484a::function_5d712bb2b5876699(var_7996fe583d490f7c);
    }

    if(var_7996fe583d490f7c) {
      self orientmode("face angle", angleclamp180(vectortoyaw(var_7996fe583d490f7c.origin - self.origin)));
    }

    msg = utility::waittill_any_in_array_or_timeout(["spawn_bomb", "bBombEnded"], 1.1);

    if(msg == "spawn_bomb" || msg == "timeout") {
      thread function_6320ceb18d650ad9(var_6d459758e3503c2e);
      thread function_da882f7ea4ff2043(var_6d459758e3503c2e);
      self waittill(#"bBombEnded");
    }
  }
}

function private function_6320ceb18d650ad9(var_6d459758e3503c2e) {
  self endon(#"death");
  self endon(#"bBombEnded");
  self endon(#"throw_bomb");

  while(true) {
    if(var_6d459758e3503c2e || isalive(self.enemy)) {
      self orientmode("face angle", angleclamp180(vectortoyaw((var_6d459758e3503c2e ? var_6d459758e3503c2e.origin : self.enemy.origin) - self.origin)));
    }

    waitframe();
  }
}

function private function_266be57f06ffbd11(var_6d459758e3503c2e) {
  if(isalive(var_6d459758e3503c2e)) {
    return var_6d459758e3503c2e;
  }

  return self.enemy;
}

function private function_9ff8654d8daa6ae0(target) {
  if(!isalive(target)) {
    return 0;
  }

  if(self.enemy === target) {
    return 1;
  }

  var_107b1c9625393a81 = self.var_2407eeb13e7a18;

  if(!var_107b1c9625393a81) {
    return 1;
  }

  return arraycontains(var_107b1c9625393a81, target);
}

function private function_3b4642d3f0510a94(carrier) {
  var_107b1c9625393a81 = self.var_2407eeb13e7a18;

  if(!isDefined(var_107b1c9625393a81) || !var_107b1c9625393a81.size) {
    return;
  }

  return utility::function_4325398d215ecda5(carrier.origin, var_107b1c9625393a81);
}

function private function_c003023bcaad1b56(bomb, carrier, var_6d459758e3503c2e) {
  var_d78dad9884be1f90 = function_266be57f06ffbd11(var_6d459758e3503c2e);

  if(function_9ff8654d8daa6ae0(var_d78dad9884be1f90)) {
    bomb.var_5b55e8871882ed73 = undefined;
    return var_d78dad9884be1f90;
  }

  if(function_9ff8654d8daa6ae0(bomb.var_5b55e8871882ed73)) {
    return bomb.var_5b55e8871882ed73;
  }

  bomb.var_5b55e8871882ed73 = function_3b4642d3f0510a94(carrier);
  return bomb.var_5b55e8871882ed73;
}

function private function_a6ac544aaddd509d(target) {
  max_yaw = getdvarfloat(@ "hash_8edf34590f515d14", self.var_bb70f7400318a83e);
  return abs(angleclamp180(vectortoyaw(target.origin - self.origin) - self.angles[1])) <= max_yaw;
}

function private function_915e0e68dcc6a110() {
  var_74d415f9d917261a = [];

  foreach(player in level.players) {
    if(isalive(player) && !player.ignoreme) {
      var_74d415f9d917261a[var_74d415f9d917261a.size] = player;
    }
  }

  return var_74d415f9d917261a;
}

function private function_dd2945c0ba0e5311(var_6d459758e3503c2e) {
  var_74d415f9d917261a = function_915e0e68dcc6a110();
  var_d78dad9884be1f90 = function_266be57f06ffbd11(var_6d459758e3503c2e);
  var_8c1fb83601fb9c20 = undefined;

  foreach(player in var_74d415f9d917261a) {
    if(!(player === var_d78dad9884be1f90)) {
      var_8c1fb83601fb9c20 = player;
      break;
    }
  }

  if(!isDefined(var_8c1fb83601fb9c20)) {
    var_8c1fb83601fb9c20 = var_d78dad9884be1f90;
  }

  return {
    #var_2908c6e79e608698: var_d78dad9884be1f90 === var_8c1fb83601fb9c20, #secondarytarget: var_8c1fb83601fb9c20, #primarytarget: var_d78dad9884be1f90
  };
}

function private function_ee77fcb9f47bc55a(var_90a080630526ba72 = undefined) {
  var_e98319b4337fd4ea = self.origin + (0, 0, 300);

  if(var_90a080630526ba72) {
    tag_origin = self gettagorigin(var_90a080630526ba72, 0, 0, 0);

    if(isvector(tag_origin)) {
      return (tag_origin[0], tag_origin[1], var_e98319b4337fd4ea[2]);
    }
  }

  return var_e98319b4337fd4ea;
}

function private function_4f2c6329204468cf() {
  cooldown_ms = getdvarfloat(@ "hash_83c6e9c12db05b8e", self.var_7f55630e4f757de8) * 1000;
  return self.var_bab8bb1c915fa3cc == 0 || gettime() - self.var_bab8bb1c915fa3cc >= cooldown_ms;
}

function private function_bf0b904cd4219b5f() {
  return (self.var_bfec04d50947b318.size ?? 0) >= 1 ? 4 : 0;
}

function private function_fe3a94ccf53fdfb9() {
  emp = function_bf0b904cd4219b5f();
  var_db0f0c852f1cd4ae = getdvarfloat(@ "hash_9dfd5f50dcef54b7", self.var_94b9c4d4b97bee45);
  bonus = 0;

  if(emp >= 3) {
    bonus += var_db0f0c852f1cd4ae;
  }

  if(emp >= 4) {
    bonus += var_db0f0c852f1cd4ae;
  }

  return int(bonus);
}

function private function_705436ce4570c5a3(bomb) {
  self.var_ef0cd55f42143b69[self.var_ef0cd55f42143b69.size] = bomb;
  self.var_f1c0067ee9ed6065 = self.var_ef0cd55f42143b69.size;

  if(!isDefined(self.var_3bedf355eb24780)) {
    self.var_3bedf355eb24780 = bomb;
  }
}

function private function_1cad4d9ecec246dc(bomb) {
  remaining_bombs = [];

  foreach(var_984428e55ef0ded5 in self.var_ef0cd55f42143b69) {
    if(isalive(var_984428e55ef0ded5) && !(var_984428e55ef0ded5 === bomb)) {
      remaining_bombs[remaining_bombs.size] = var_984428e55ef0ded5;
    }
  }

  self.var_ef0cd55f42143b69 = remaining_bombs;
  self.var_f1c0067ee9ed6065 = remaining_bombs.size;
  self.var_3bedf355eb24780 = undefined;

  if(remaining_bombs.size) {
    self.var_3bedf355eb24780 = remaining_bombs[0];
  }
}

function private function_9edb90701033b444(spawn_pos) {
  bomb = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_bomb"), spawn_pos, (0, 0, 0), self.team);

  while(!bomb) {
    zombies = arrayrandomize(getaiarray("team_two_hundred"));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || issubstr(zombie.subclass, "zombie_weyward") || issubstr(zombie.subclass, "zombie_wither") || issubstr(zombie.subclass, "hvt")) {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    bomb = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_bomb"), spawn_pos, (0, 0, 0), self.team);

    if(bomb) {
      break;
    }

    waitframe();
  }

  max_health = getdvarfloat(@ "hash_745922987ce05ab3", self.var_d8943db542887cf5);
  var_d3764b234441f433 = getdvarfloat(@ "hash_9c9af98fa32d9c45", self.var_ea06d6275179d953);
  var_b8a0a5878108a36f = max(var_d3764b234441f433, max_health * level.players.size / 4);
  bomb.health = int(var_b8a0a5878108a36f);
  bomb.maxhealth = int(var_b8a0a5878108a36f);
  bomb utility::function_7c10ea82c1e305b8("spawn", "on");
  bomb val::set("bomb_spawn", "show_healthbar", 0);
  bomb callback::add("on_zombie_ai_damaged", &function_b420b2889cf91e0c);
  callback::callback("on_summoned_by_weyward", {
    #ent: bomb
  });
  carrier = utility::spawn_tag_origin(spawn_pos, self.angles);
  bomb.var_762f965a9c0e634b = gettime();
  bomb.var_473d8cadc871a394 = (0, 0, 0);
  bomb.var_95ddcce5372219d3 = 0;
  bomb.var_4505f320b5979ab8 = randomint(2) == 0;
  bomb.var_38fe5035432805a2 = 0;
  bomb.var_3b0de3b07d309162 = undefined;
  bomb.bomb_carrier = carrier;
  bomb.var_b5850e953dad7c3d = spawn_pos;
  bomb.var_5d1913cd72eb6315 = (0, 0, 0);
  bomb.var_f6a680bb6b2a59e4 = spawn_pos;
  bomb.var_bc2f36d2c05b2942 = spawn_pos;
  bomb.var_8c9a05522d20651b = gettime();
  bomb.var_b41482b47b412931 = 0;
  bomb.var_5226690a64aff34a = 0;
  bomb.var_645610e5a816e66f = 0;
  bomb.var_b740ca4c85393673 = 0;
  bomb.var_aa66654bc2e8345 = undefined;
  bomb.var_ca553453d5bdfb45 = 0;
  bomb.var_bcdca5c4020b23e7 = 0;
  bomb.var_1f19a019e5ca746b = 0;
  bomb.var_b52ba79fdffcb447 = undefined;
  bomb.var_5b55e8871882ed73 = undefined;
  bomb linkTo(carrier, "tag_origin");
  bomb thread utility::delete_on_death(carrier);
  function_705436ce4570c5a3(bomb);
  thread function_89e3ded9a6fe3643(bomb);

  if(function_f3d331d7af5f6506()) {
    println("<dev string:x24>" + spawn_pos + "<dev string:x40>" + bomb.health);
  }

  return {
    #carrier: carrier, #bomb: bomb
  };
}

function private function_61b64c05c8b7e1fa(var_7f4d225bf450b7ea) {
  self.var_250c83948ce0a85e = 0;
  self.var_3bedf355eb24780 = undefined;

  foreach(spawn_data in var_7f4d225bf450b7ea) {
    if(isalive(spawn_data.bomb)) {
      spawn_data.bomb.forceannihilate = 1;
      spawn_data.bomb kill(self.origin, self);
    }
  }
}

function private function_dcafad19f19db128(var_5895246fc9623941, var_92e0ebfa7fd4fa7, var_aae6ee69189cd1f7, var_ecb2a5eba79bf6e5) {
  var_136be7bfa5b142c4 = (var_92e0ebfa7fd4fa7.origin + var_ecb2a5eba79bf6e5.origin) * 0.5;
  var_c29b1759244ddb76 = gettime();
  var_911bdf442481cd7a = var_92e0ebfa7fd4fa7.origin - var_136be7bfa5b142c4;
  var_911bdf442481cd7a = (var_911bdf442481cd7a[0], var_911bdf442481cd7a[1], 0);

  if(length2dsquared(var_911bdf442481cd7a) <= 0.1) {
    var_218760862c56bbba = 0;
    var_7b4fa4fd155dd404 = 180;
  } else {
    var_218760862c56bbba = vectortoangles(var_911bdf442481cd7a)[1];
    var_7b4fa4fd155dd404 = var_218760862c56bbba + 180;
  }

  var_5895246fc9623941.var_b52ba79fdffcb447 = var_aae6ee69189cd1f7;
  var_aae6ee69189cd1f7.var_b52ba79fdffcb447 = var_5895246fc9623941;
  var_5895246fc9623941.var_b5850e953dad7c3d = var_136be7bfa5b142c4;
  var_aae6ee69189cd1f7.var_b5850e953dad7c3d = var_136be7bfa5b142c4;
  var_5895246fc9623941.var_5d1913cd72eb6315 = (0, 0, 0);
  var_aae6ee69189cd1f7.var_5d1913cd72eb6315 = (0, 0, 0);
  var_5895246fc9623941.var_8c9a05522d20651b = var_c29b1759244ddb76;
  var_aae6ee69189cd1f7.var_8c9a05522d20651b = var_c29b1759244ddb76;
  var_5895246fc9623941.var_bc2f36d2c05b2942 = var_92e0ebfa7fd4fa7.origin;
  var_aae6ee69189cd1f7.var_bc2f36d2c05b2942 = var_ecb2a5eba79bf6e5.origin;
  var_5895246fc9623941.var_f6a680bb6b2a59e4 = var_92e0ebfa7fd4fa7.origin;
  var_aae6ee69189cd1f7.var_f6a680bb6b2a59e4 = var_ecb2a5eba79bf6e5.origin;
  var_5895246fc9623941.var_b41482b47b412931 = 0;
  var_aae6ee69189cd1f7.var_b41482b47b412931 = 0;
  var_5895246fc9623941.var_1f19a019e5ca746b = 1;
  var_aae6ee69189cd1f7.var_1f19a019e5ca746b = 1;
  var_5895246fc9623941.var_ca553453d5bdfb45 = 1;
  var_aae6ee69189cd1f7.var_ca553453d5bdfb45 = 0;
  var_5895246fc9623941.var_bcdca5c4020b23e7 = var_218760862c56bbba;
  var_aae6ee69189cd1f7.var_bcdca5c4020b23e7 = var_7b4fa4fd155dd404;
}

function private function_da882f7ea4ff2043(var_6d459758e3503c2e) {
  self.var_250c83948ce0a85e = 1;
  self.var_3bedf355eb24780 = undefined;
  self.var_ef0cd55f42143b69 = [];
  self.var_f1c0067ee9ed6065 = 0;
  var_7f4d225bf450b7ea = [];
  var_4f0145794eb49c9a = getdvarint(@ "hash_305eb188dcc499b7", self.var_864f7da030e1538);

  if(var_4f0145794eb49c9a) {
    var_a4aafd6bc5bbb98f = [];
    var_a4aafd6bc5bbb98f[0] = "j_wrist_le";
    var_a4aafd6bc5bbb98f[1] = "j_wrist_ri";

    foreach(spawn_tag in var_a4aafd6bc5bbb98f) {
      spawn_data = function_9edb90701033b444(function_ee77fcb9f47bc55a(spawn_tag));

      if(isDefined(spawn_data)) {
        var_7f4d225bf450b7ea[var_7f4d225bf450b7ea.size] = spawn_data;
      }
    }
  } else {
    spawn_data = function_9edb90701033b444(function_ee77fcb9f47bc55a());

    if(isDefined(spawn_data)) {
      var_7f4d225bf450b7ea[var_7f4d225bf450b7ea.size] = spawn_data;
    }
  }

  if(!var_7f4d225bf450b7ea.size) {
    self.var_250c83948ce0a85e = 0;
    return;
  }

  msg = utility::waittill_any_in_array_or_timeout(["throw_bomb", "bBombEnded", "death"], 5);

  if(msg == "throw_bomb" || msg == "timeout") {
    if(!self.var_250c83948ce0a85e) {
      return;
    }

    target_info = function_dd2945c0ba0e5311(var_6d459758e3503c2e);
    target = target_info.primarytarget;

    if(!isalive(self) || !isalive(target) || msg != "timeout" && msg != "throw_bomb") {
      function_61b64c05c8b7e1fa(var_7f4d225bf450b7ea);
      return;
    }

    if(var_7f4d225bf450b7ea.size >= 2 && target_info.var_2908c6e79e608698 && isalive(var_7f4d225bf450b7ea[0].bomb) && isalive(var_7f4d225bf450b7ea[1].bomb)) {
      function_dcafad19f19db128(var_7f4d225bf450b7ea[0].bomb, var_7f4d225bf450b7ea[0].carrier, var_7f4d225bf450b7ea[1].bomb, var_7f4d225bf450b7ea[1].carrier);
    }

    for(i = 0; i < var_7f4d225bf450b7ea.size; i++) {
      bomb = var_7f4d225bf450b7ea[i].bomb;

      if(!isalive(bomb)) {
        continue;
      }

      carrier = var_7f4d225bf450b7ea[i].carrier;
      var_cc93ed7291d5ec26 = target_info.primarytarget;

      if(i == 1 && !target_info.var_2908c6e79e608698) {
        var_cc93ed7291d5ec26 = target_info.secondarytarget;
      }

      thread function_4f7a9c2f9bd317b0(bomb);
      thread function_8820eec5ccbe60ed(bomb, carrier, var_cc93ed7291d5ec26);
      thread function_ff4a1a2550ff1fa1(bomb, carrier, var_cc93ed7291d5ec26);
    }

    return;
  }

  function_61b64c05c8b7e1fa(var_7f4d225bf450b7ea);
}

function private function_b420b2889cf91e0c(params) {
  if(!isDefined(params.vpoint) || !isDefined(params.vdir)) {
    return;
  }

  playFX(utility::getfx("weyward_bomb_damaged_impact_fx"), params.vpoint, vectortoangles(params.vdir));
}

function private function_87e3d1d029000a8c(bomb, carrier, target) {
  var_9bcca5ebe8576b01 = carrier.origin - target.origin;
  var_9bcca5ebe8576b01 = (var_9bcca5ebe8576b01[0], var_9bcca5ebe8576b01[1], 0);

  if(length2dsquared(var_9bcca5ebe8576b01) <= 0.1) {
    var_9bcca5ebe8576b01 = (1, 0, 0);
  }

  var_44da4baad041b63a = vectorNormalize((var_9bcca5ebe8576b01[1], var_9bcca5ebe8576b01[0] * -1, 0));
  var_a49626ed1391e2d1 = vectorNormalize((var_9bcca5ebe8576b01[1] * -1, var_9bcca5ebe8576b01[0], 0));
  current_speed = length(bomb.var_473d8cadc871a394);

  if(current_speed > 0.1) {
    var_f9799ea0b30393bf = vectorNormalize(bomb.var_473d8cadc871a394);
    bomb.var_4505f320b5979ab8 = vectordot(var_f9799ea0b30393bf, var_44da4baad041b63a) >= vectordot(var_f9799ea0b30393bf, var_a49626ed1391e2d1);
    bomb.var_3b0de3b07d309162 = var_f9799ea0b30393bf;
  } else {
    bomb.var_3b0de3b07d309162 = var_44da4baad041b63a;
  }

  bomb.var_95ddcce5372219d3 = 1;
  bomb.var_38fe5035432805a2 = gettime();
}

function private function_3481beea2325efe(bomb, var_8554931a4297c901, current_time) {
  var_c29b1759244ddb76 = bomb.var_8c9a05522d20651b ?? bomb.var_762f965a9c0e634b;
  var_c1eb6adf4285e932 = bomb.var_bcdca5c4020b23e7 + (current_time - var_c29b1759244ddb76) / 1000 * 180;
  return (cos(var_c1eb6adf4285e932) * var_8554931a4297c901, sin(var_c1eb6adf4285e932) * var_8554931a4297c901, 0);
}

function private function_f1819b12165ab92b(var_bf6aa9ca836d4b3e, target) {
  var_9bcca5ebe8576b01 = var_bf6aa9ca836d4b3e.var_b5850e953dad7c3d - target.origin;
  var_9bcca5ebe8576b01 = (var_9bcca5ebe8576b01[0], var_9bcca5ebe8576b01[1], 0);

  if(length2dsquared(var_9bcca5ebe8576b01) <= 0.1) {
    var_9bcca5ebe8576b01 = (1, 0, 0);
  }

  var_44da4baad041b63a = vectorNormalize((var_9bcca5ebe8576b01[1], var_9bcca5ebe8576b01[0] * -1, 0));
  var_a49626ed1391e2d1 = vectorNormalize((var_9bcca5ebe8576b01[1] * -1, var_9bcca5ebe8576b01[0], 0));
  current_speed = length(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315);

  if(current_speed > 0.1) {
    var_f9799ea0b30393bf = vectorNormalize(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315);
    var_bf6aa9ca836d4b3e.var_645610e5a816e66f = vectordot(var_f9799ea0b30393bf, var_44da4baad041b63a) >= vectordot(var_f9799ea0b30393bf, var_a49626ed1391e2d1);
    var_bf6aa9ca836d4b3e.var_aa66654bc2e8345 = var_f9799ea0b30393bf;
  } else {
    var_bf6aa9ca836d4b3e.var_aa66654bc2e8345 = var_44da4baad041b63a;
  }

  var_bf6aa9ca836d4b3e.var_5226690a64aff34a = 1;
  var_bf6aa9ca836d4b3e.var_b740ca4c85393673 = gettime();
}

function private function_25dd1ab6d8f25ed(var_bf6aa9ca836d4b3e, target, speed, var_ddd43270c63c85c1, var_ab4d2d6667f449f9, dt, current_time) {
  var_cbac710733869476 = var_bf6aa9ca836d4b3e.var_b5850e953dad7c3d;
  var_ea40e0af76de736d = target.origin - var_cbac710733869476;
  var_ea40e0af76de736d = (var_ea40e0af76de736d[0], var_ea40e0af76de736d[1], 0);
  dist_to_target = length(var_ea40e0af76de736d);
  current_speed = length(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315);

  if(!var_bf6aa9ca836d4b3e.var_5226690a64aff34a) {
    var_c487ad114f507d13 = dist_to_target <= var_ddd43270c63c85c1 * 1.5 && current_speed > 0.1 && vectordot(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315, var_ea40e0af76de736d) <= 0;

    if(dist_to_target <= var_ddd43270c63c85c1 || var_c487ad114f507d13) {
      function_f1819b12165ab92b(var_bf6aa9ca836d4b3e, target);
    }
  }

  if(var_bf6aa9ca836d4b3e.var_5226690a64aff34a && dist_to_target > var_ab4d2d6667f449f9) {
    var_bf6aa9ca836d4b3e.var_5226690a64aff34a = 0;
    var_bf6aa9ca836d4b3e.var_b740ca4c85393673 = 0;
    var_bf6aa9ca836d4b3e.var_aa66654bc2e8345 = undefined;
  }

  if(var_bf6aa9ca836d4b3e.var_5226690a64aff34a) {
    var_9bcca5ebe8576b01 = var_cbac710733869476 - target.origin;
    var_9bcca5ebe8576b01 = (var_9bcca5ebe8576b01[0], var_9bcca5ebe8576b01[1], 0);
    var_8d170b44763ca50e = length(var_9bcca5ebe8576b01);
    var_c67d2c3a544c701 = var_8d170b44763ca50e > 0.1 ? vectorNormalize(var_9bcca5ebe8576b01) : (1, 0, 0);
    var_3957c910eb4e8bf = var_bf6aa9ca836d4b3e.var_645610e5a816e66f ? (var_c67d2c3a544c701[1], var_c67d2c3a544c701[0] * -1, 0) : (var_c67d2c3a544c701[1] * -1, var_c67d2c3a544c701[0], 0);
    var_d4d54c618869bb31 = (var_8d170b44763ca50e - var_ddd43270c63c85c1) / max(var_ddd43270c63c85c1, 1);
    var_f9d7e6820099a932 = vectorNormalize(var_3957c910eb4e8bf - var_c67d2c3a544c701 * clamp(var_d4d54c618869bb31, -0.75, 0.75));
    var_ca18facdcb2536a = clamp((current_time - var_bf6aa9ca836d4b3e.var_b740ca4c85393673) / 500, 0, 1);
    var_b0f66f2f829a2f9e = var_bf6aa9ca836d4b3e.var_aa66654bc2e8345 ?? var_f9d7e6820099a932;
    var_afb6f06fb7df4960 = vectorNormalize(lerp(var_b0f66f2f829a2f9e, var_f9d7e6820099a932, var_ca18facdcb2536a));
    var_f9799ea0b30393bf = current_speed > 0.1 ? vectorNormalize(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315) : var_afb6f06fb7df4960;
    var_64c2d4981b3c4030 = clamp(dt * 6, 0, 1);
    var_6cc8092f0f494598 = vectorNormalize(lerp(var_f9799ea0b30393bf, var_afb6f06fb7df4960, var_64c2d4981b3c4030));
    var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315 = var_6cc8092f0f494598 * speed;
  } else if(dist_to_target > 0.1) {
    var_afb6f06fb7df4960 = vectorNormalize(var_ea40e0af76de736d);
    var_f9799ea0b30393bf = current_speed > 0.1 ? vectorNormalize(var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315) : var_afb6f06fb7df4960;
    var_64c2d4981b3c4030 = clamp(dt * 2, 0, 1);
    var_6cc8092f0f494598 = vectorNormalize(lerp(var_f9799ea0b30393bf, var_afb6f06fb7df4960, var_64c2d4981b3c4030));
    var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315 = var_6cc8092f0f494598 * speed;
  } else {
    var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315 = (0, 0, 0);
  }

  var_bf6aa9ca836d4b3e.var_b5850e953dad7c3d = var_cbac710733869476 + var_bf6aa9ca836d4b3e.var_5d1913cd72eb6315 * dt;
}

function private function_a45b357a6a028240(bomb, var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time) {
  var_55690f64a1ecf1c0 = function_3481beea2325efe(bomb, var_8554931a4297c901, current_time);
  return var_bf6aa9ca836d4b3e.var_b5850e953dad7c3d + var_55690f64a1ecf1c0;
}

function private function_5b96c3914baa7a60(var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time) {
  var_bf6aa9ca836d4b3e.var_bc2f36d2c05b2942 = function_a45b357a6a028240(var_bf6aa9ca836d4b3e, var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time);

  if(isalive(var_bf6aa9ca836d4b3e.var_b52ba79fdffcb447)) {
    var_bf6aa9ca836d4b3e.var_b52ba79fdffcb447.var_bc2f36d2c05b2942 = function_a45b357a6a028240(var_bf6aa9ca836d4b3e.var_b52ba79fdffcb447, var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time);
  }
}

function private function_c12d038f1afdc666(bomb, carrier, var_633ddc8103eace6, dt) {
  var_a614e091712d2f64 = bomb.var_f6a680bb6b2a59e4 ?? var_633ddc8103eace6;
  move_delta = var_633ddc8103eace6 - var_a614e091712d2f64;
  move_delta = (move_delta[0], move_delta[1], 0);
  bomb.var_f6a680bb6b2a59e4 = var_633ddc8103eace6;

  if(length(move_delta) <= 0.1) {
    bomb.var_473d8cadc871a394 = (0, 0, 0);
    return var_633ddc8103eace6;
  }

  bomb.var_473d8cadc871a394 = move_delta / max(dt, 0.001);
  return var_633ddc8103eace6;
}

function private function_126881e74bcba163(bomb, carrier, var_633ddc8103eace6, current_time, dt) {
  new_pos = function_c12d038f1afdc666(bomb, carrier, var_633ddc8103eace6, dt);
  var_48aa9c0805e5977b = function_d152b8b6ab519faa(bomb, current_time);
  bob = function_fc5a8e7a49fde49e(bomb, current_time);
  carrier.origin = new_pos + var_48aa9c0805e5977b * dt + bob * dt;

  if(length(bomb.var_473d8cadc871a394) > 0.1) {
    carrier.angles = (0, vectortoangles(bomb.var_473d8cadc871a394)[1], 0);
  }
}

function private function_9c67258fcc4c1d0e(bomb) {
  bomb.var_1f19a019e5ca746b = 0;
  bomb.var_ca553453d5bdfb45 = 0;
  bomb.var_b52ba79fdffcb447 = undefined;
  bomb.var_b41482b47b412931 = 0;
  bomb.var_bc2f36d2c05b2942 = bomb.var_f6a680bb6b2a59e4 ?? bomb.origin;
}

function private function_8820eec5ccbe60ed(bomb, carrier, var_6d459758e3503c2e) {
  self endon(#"death");
  bomb endon(#"death");
  var_f3d5057849302bed = function_bf0b904cd4219b5f();
  var_d650347093de2a6 = getdvarfloat(@ "hash_fc2f2ea07b261e84", self.var_4d76aa6108c4d1d2) * 1000;
  speed = getdvarfloat(@ "hash_e80140732e10b8fc", var_f3d5057849302bed >= 1 ? self.var_57337cb6095c351d : self.var_382480378334291e);
  var_80f651347f0911c2 = getdvarfloat(@ "hash_651a0ebc8c7353f7", var_f3d5057849302bed >= 1 ? self.var_95fa92da38b854e4 : self.var_174ca7feb8617c45);
  var_ddd43270c63c85c1 = max(getdvarfloat(@ "hash_e4e8d8f75993d29a", self.var_c52b88ee46294294), 1);
  var_ab4d2d6667f449f9 = max(getdvarfloat(@ "hash_43e41f634ab5b52a", self.var_2dd37e6a67b02254), var_ddd43270c63c85c1 + 1);
  var_b6cd119d239a4d77 = 500;
  var_def04cc17812b267 = 6;
  start_time = gettime();
  var_48ee71281f56f926 = start_time;
  trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);

  while(isalive(bomb)) {
    current_time = gettime();
    dt = clamp((current_time - var_48ee71281f56f926) / 1000, 0, 0.1);
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    if(current_time - start_time >= var_d650347093de2a6) {
      function_4268ec65442d96f4(bomb, carrier);
      return;
    }

    if(bomb.var_1f19a019e5ca746b && !bomb.var_ca553453d5bdfb45) {
      if(!isalive(bomb.var_b52ba79fdffcb447)) {
        function_9c67258fcc4c1d0e(bomb);
      }

      waitframe();
      continue;
    }

    var_751d76a6a505a10c = 0;
    target = function_c003023bcaad1b56(bomb, carrier, var_6d459758e3503c2e);

    if(isDefined(target)) {
      var_751d76a6a505a10c = bomb.var_1f19a019e5ca746b && isalive(bomb.var_b52ba79fdffcb447);

      if(var_751d76a6a505a10c) {
        var_bf6aa9ca836d4b3e = bomb;
        var_4d2498bb0aae3371 = bomb.var_b52ba79fdffcb447;
        var_8554931a4297c901 = max(var_ddd43270c63c85c1 * 0.6, 120);

        if(!var_bf6aa9ca836d4b3e.var_b41482b47b412931) {
          function_dcafad19f19db128(var_bf6aa9ca836d4b3e, carrier, var_4d2498bb0aae3371, var_4d2498bb0aae3371.bomb_carrier);
          var_bf6aa9ca836d4b3e.var_8c9a05522d20651b = current_time;
          var_4d2498bb0aae3371.var_8c9a05522d20651b = current_time;
          var_bf6aa9ca836d4b3e.var_b41482b47b412931 = 1;
          var_4d2498bb0aae3371.var_b41482b47b412931 = 1;
          function_5b96c3914baa7a60(var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time);
        } else {
          function_25dd1ab6d8f25ed(var_bf6aa9ca836d4b3e, target, speed, var_ddd43270c63c85c1, var_ab4d2d6667f449f9, dt, current_time);
          function_5b96c3914baa7a60(var_bf6aa9ca836d4b3e, var_8554931a4297c901, current_time);
        }

        var_633ddc8103eace6 = var_bf6aa9ca836d4b3e.var_bc2f36d2c05b2942;
        var_f8db8d23611299a1 = var_4d2498bb0aae3371.var_bc2f36d2c05b2942;
        target_pos = target.origin;
        bomb.var_95ddcce5372219d3 = 0;
        bomb.var_38fe5035432805a2 = 0;
        bomb.var_3b0de3b07d309162 = undefined;
      } else {
        if(bomb.var_1f19a019e5ca746b) {
          function_9c67258fcc4c1d0e(bomb);
        }

        target_pos = target.origin;
      }
    } else {
      if(bomb.var_1f19a019e5ca746b) {
        if(isalive(bomb.var_b52ba79fdffcb447)) {
          function_9c67258fcc4c1d0e(bomb.var_b52ba79fdffcb447);
        }

        function_9c67258fcc4c1d0e(bomb);
      }

      current_speed = length(bomb.var_473d8cadc871a394);
      var_36d381799ba5c415 = current_speed > 0.1 ? vectorNormalize(bomb.var_473d8cadc871a394) : (1, 0, 0);
      target_pos = carrier.origin + var_36d381799ba5c415 * 500;
    }

    var_ea40e0af76de736d = target_pos - carrier.origin;
    var_ea40e0af76de736d = (var_ea40e0af76de736d[0], var_ea40e0af76de736d[1], 0);
    dist_to_target = length(var_ea40e0af76de736d);
    current_speed = length(bomb.var_473d8cadc871a394);

    if(isDefined(target) && !var_751d76a6a505a10c && !bomb.var_95ddcce5372219d3) {
      var_c487ad114f507d13 = dist_to_target <= var_ddd43270c63c85c1 * 1.5 && current_speed > 0.1 && vectordot(bomb.var_473d8cadc871a394, var_ea40e0af76de736d) <= 0;

      if(dist_to_target <= var_ddd43270c63c85c1 || var_c487ad114f507d13) {
        function_87e3d1d029000a8c(bomb, carrier, target);
      }
    }

    if(bomb.var_95ddcce5372219d3 && isDefined(target) && !var_751d76a6a505a10c) {
      if(dist_to_target > var_ab4d2d6667f449f9) {
        bomb.var_95ddcce5372219d3 = 0;
        bomb.var_38fe5035432805a2 = 0;
        bomb.var_3b0de3b07d309162 = undefined;
      }
    }

    new_pos = undefined;

    if(var_751d76a6a505a10c) {
      trace_result = trace::ray_trace(carrier.origin, var_633ddc8103eace6, undefined, trace_contents);

      if(trace_result["fraction"] < 1) {
        function_9c67258fcc4c1d0e(var_4d2498bb0aae3371);
        function_4268ec65442d96f4(bomb, carrier);
        return;
      }

      var_79d1834ef80ef2ae = trace::ray_trace(var_4d2498bb0aae3371.bomb_carrier.origin, var_f8db8d23611299a1, undefined, trace_contents);

      if(var_79d1834ef80ef2ae["fraction"] < 1) {
        function_9c67258fcc4c1d0e(bomb);
        function_4268ec65442d96f4(var_4d2498bb0aae3371, var_4d2498bb0aae3371.bomb_carrier);
        var_751d76a6a505a10c = 0;
        target_pos = target.origin;
      } else {
        function_126881e74bcba163(bomb, carrier, var_633ddc8103eace6, current_time, dt);
        function_126881e74bcba163(var_4d2498bb0aae3371, var_4d2498bb0aae3371.bomb_carrier, var_f8db8d23611299a1, current_time, dt);
        waitframe();
        continue;
      }
    } else if(bomb.var_95ddcce5372219d3 && isDefined(target) && !var_751d76a6a505a10c) {
      var_9bcca5ebe8576b01 = carrier.origin - target.origin;
      var_9bcca5ebe8576b01 = (var_9bcca5ebe8576b01[0], var_9bcca5ebe8576b01[1], 0);
      var_8d170b44763ca50e = length(var_9bcca5ebe8576b01);
      var_c67d2c3a544c701 = var_8d170b44763ca50e > 0.1 ? vectorNormalize(var_9bcca5ebe8576b01) : (1, 0, 0);
      var_3957c910eb4e8bf = bomb.var_4505f320b5979ab8 ? (var_c67d2c3a544c701[1], var_c67d2c3a544c701[0] * -1, 0) : (var_c67d2c3a544c701[1] * -1, var_c67d2c3a544c701[0], 0);
      var_d4d54c618869bb31 = (var_8d170b44763ca50e - var_ddd43270c63c85c1) / max(var_ddd43270c63c85c1, 1);
      var_f9d7e6820099a932 = vectorNormalize(var_3957c910eb4e8bf - var_c67d2c3a544c701 * clamp(var_d4d54c618869bb31, -0.75, 0.75));
      var_ca18facdcb2536a = clamp((current_time - bomb.var_38fe5035432805a2) / var_b6cd119d239a4d77, 0, 1);
      var_b0f66f2f829a2f9e = bomb.var_3b0de3b07d309162 ?? var_f9d7e6820099a932;
      var_afb6f06fb7df4960 = vectorNormalize(lerp(var_b0f66f2f829a2f9e, var_f9d7e6820099a932, var_ca18facdcb2536a));
      var_f9799ea0b30393bf = current_speed > 0.1 ? vectorNormalize(bomb.var_473d8cadc871a394) : var_afb6f06fb7df4960;
      var_64c2d4981b3c4030 = clamp(dt * var_def04cc17812b267, 0, 1);
      var_6cc8092f0f494598 = vectorNormalize(lerp(var_f9799ea0b30393bf, var_afb6f06fb7df4960, var_64c2d4981b3c4030));
      bomb.var_473d8cadc871a394 = var_6cc8092f0f494598 * speed;
    } else if(dist_to_target > 0.1) {
      var_afb6f06fb7df4960 = vectorNormalize(var_ea40e0af76de736d);
      var_f9799ea0b30393bf = current_speed > 0.1 ? vectorNormalize(bomb.var_473d8cadc871a394) : var_afb6f06fb7df4960;
      var_64c2d4981b3c4030 = clamp(var_80f651347f0911c2 * dt * 2, 0, 1);
      var_6cc8092f0f494598 = vectorNormalize(lerp(var_f9799ea0b30393bf, var_afb6f06fb7df4960, var_64c2d4981b3c4030));
      bomb.var_473d8cadc871a394 = var_6cc8092f0f494598 * speed;
    }

    if(!isDefined(new_pos)) {
      new_pos = carrier.origin + bomb.var_473d8cadc871a394 * dt;
    }

    trace_result = trace::ray_trace(carrier.origin, new_pos, undefined, trace_contents);

    if(trace_result["fraction"] < 1) {
      function_4268ec65442d96f4(bomb, carrier);
      return;
    }

    var_48aa9c0805e5977b = function_d152b8b6ab519faa(bomb, current_time);
    bob = function_fc5a8e7a49fde49e(bomb, current_time);
    var_1f1774fc870fb043 = var_48aa9c0805e5977b * dt + bob * dt;
    carrier.origin = new_pos + var_1f1774fc870fb043;

    if(length(bomb.var_473d8cadc871a394) > 0.1) {
      carrier.angles = (0, vectortoangles(bomb.var_473d8cadc871a394)[1], 0);
    }

    if(function_f3d331d7af5f6506()) {
      var_6885d64e3e5ffe94 = (var_d650347093de2a6 - current_time - start_time) / 1000;
      line(carrier.origin, target_pos, (1, 0.4, 0));
      sphere(carrier.origin, 25, (1, 0.4, 0));
      print3d(carrier.origin + (0, 0, 50), "<dev string:x46>" + int(var_6885d64e3e5ffe94) + "<dev string:x4c>" + bomb.health, (1, 0.5, 0), 1, 0.5);
    }

    waitframe();
  }
}

function private function_ff4a1a2550ff1fa1(bomb, carrier, var_6d459758e3503c2e) {
  self endon(#"death");
  bomb endon(#"death");
  var_38b29733a32771ab = getdvarfloat(@ "hash_d1cb0b6eeb267434", self.var_36b553e34a8b16f2);
  var_5a1b31e3007578c = getdvarfloat(@ "hash_dc4f33bd18609ed0", self.var_f9d7e3faad4ea401);
  var_208efdb0ab485efd = max(getdvarfloat(@ "hash_b98204ead3dc1c93", self.var_84d0db36839c456a), 0.01);
  var_76b1dfebd39c5f02 = getdvarint(@ "hash_513a8f4234f58691", function_bf0b904cd4219b5f() >= 2 ? self.var_fc0bf852e19ab29a : self.var_ef6ab62ba4f42d67);
  var_4ea84759f8d48c9c = getdvarfloat(@ "hash_7c880c518e1fc2d1", self.var_34dae70a981d0ba3);

  if(var_76b1dfebd39c5f02 <= 0) {
    return;
  }

  bomb.var_1f02b0c7c2ac0374 = undefined;

  while(true) {
    var_fff4cb9244f92112 = var_38b29733a32771ab;
    target = function_c003023bcaad1b56(bomb, carrier, var_6d459758e3503c2e);

    if(isalive(target) && carrier.origin && target.origin && var_5a1b31e3007578c > 0 && distance2dsquared(carrier.origin, target.origin) <= squared(var_5a1b31e3007578c)) {
      var_fff4cb9244f92112 = var_208efdb0ab485efd;
    }

    wait var_fff4cb9244f92112;

    if(!isalive(bomb)) {
      return;
    }

    start_yaw = randomfloat(360);
    var_ef601ec82bf9b2ed = 360 / var_76b1dfebd39c5f02;

    for(i = 0; i < var_76b1dfebd39c5f02; i++) {
      var_b982907def2a6e41 = start_yaw + var_ef601ec82bf9b2ed * i;
      landing_pos = carrier.origin + (cos(var_b982907def2a6e41) * var_4ea84759f8d48c9c, sin(var_b982907def2a6e41) * var_4ea84759f8d48c9c, -300);
      bomb function_bbe7558469dbd83e(self, carrier.origin, landing_pos);
    }

    bomb.var_1f02b0c7c2ac0374 = start_yaw + var_ef601ec82bf9b2ed / 2;

    if(function_f3d331d7af5f6506()) {
      println("<dev string:x53>" + var_76b1dfebd39c5f02 + "<dev string:x6b>");
    }
  }
}

function private function_bbe7558469dbd83e(owner, start_pos, target_pos) {
  var_5aefbf342dd3aebf = getdvarfloat(@ "hash_26b3b1384b252f9e", owner.var_7d15a46c000f1df0);
  var_ee6433c31961982d = target_pos - start_pos;

  if(length2dsquared(var_ee6433c31961982d) == 0) {
    iprintln("<dev string:x7b>");

    return;
  }

  gravity = 800;
  time = length((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0)) / var_5aefbf342dd3aebf;
  var_be49a8ae0ffbf0fc = (0.5 * gravity * squared(time) + var_ee6433c31961982d[2]) / time;
  var_ee6433c31961982d = vectorNormalize((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0));
  utility::function_7c10ea82c1e305b8("flash", "on");
  var_dcee11752ff222a4 = magicgrenademanual(self.grenadeweapon, start_pos, (var_ee6433c31961982d[0] * var_5aefbf342dd3aebf, var_ee6433c31961982d[1] * var_5aefbf342dd3aebf, var_be49a8ae0ffbf0fc), 10, owner);
  owner thread function_eb208e98aaf0744e(var_dcee11752ff222a4);
}

function private function_121878fa916990f6(center, radius, var_8f98d87abe348e13, var_58b4d458c76de4e5) {
  if(radius <= 0 || var_8f98d87abe348e13 <= 0) {
    return;
  }

  radiussq = squared(radius);

  foreach(target in getplayersinradius(center, radius)) {
    if(target === self || !isalive(target) || target.team === self.team) {
      continue;
    }

    if(!isPlayer(target)) {
      continue;
    }

    frac = clamp(distancesquared(center, target.origin) / radiussq, 0, 1);
    dmg = int(var_8f98d87abe348e13 - (var_8f98d87abe348e13 - var_58b4d458c76de4e5) * frac);
    dmg = min(dmg, target.health - 1);

    if(dmg >= target.health) {
      continue;
    }

    target dodamage(dmg, center, self, self);
  }
}

function private function_eb208e98aaf0744e(grenade) {
  self endon(#"death");
  grenade endon(#"hash_f9b16b9a03ce09cd");
  grenade childthread delay_endon("death");
  grenade waittill(#"explode", position, normal);
  normal = isvector(normal) ? normal : (0, 0, 1);
  var_f3d5057849302bed = function_bf0b904cd4219b5f();
  var_2eecc8f46c29c3c4 = getdvarfloat(@ "hash_7c64211416779537", var_f3d5057849302bed >= 1 ? self.var_e63dd0310c59e5d1 : self.var_9bf3b5807ec9d019);
  var_4932a27928090a49 = getdvarfloat(@ "hash_db1ac14810f60a0", self.var_96d8f07fbf680e42) + function_fe3a94ccf53fdfb9();

  if(var_4932a27928090a49 > 0) {
    function_121878fa916990f6(position, var_2eecc8f46c29c3c4, var_4932a27928090a49, var_4932a27928090a49);
  }

  var_47f4a6969af6faa4 = utility::getfx(var_f3d5057849302bed >= 1 ? "weyward_bomb_explode_emp_fx" : "weyward_bomb_explode_fx");

  if(var_47f4a6969af6faa4) {
    playFX(var_47f4a6969af6faa4, position, undefined, normal);
  }

  playworldsound(position, #"hash_99b9a0d15a4960e4");
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_ed40b3d7c3c5d128(var_9907a085db096515, var_5a3b4c984284561f) {
  self endon(#"death");
  var_982b0e08e3eef27c = getdvarfloat(@ "hash_e370b41a0773a10e", self.var_27361acf169d1dbc);
  var_cdb4b38b10e215cd = getdvarfloat(@ "hash_3fbebf7ad39eb09f", self.var_cf37fe9c1e94f08d);
  start_time = gettime();
  var_48c273281f269726 = gettime();
  var_284c40dd1fcc84a0 = 1000;

  while(gettime() - start_time < var_982b0e08e3eef27c * 1000) {
    if(gettime() - var_48c273281f269726 >= var_284c40dd1fcc84a0) {
      var_48c273281f269726 = gettime();
      function_121878fa916990f6(var_9907a085db096515, var_5a3b4c984284561f, int(var_cdb4b38b10e215cd), int(var_cdb4b38b10e215cd));
    }

    wait 0.1;
  }
}

function private function_4268ec65442d96f4(bomb, carrier) {
  if(!isalive(bomb)) {
    return;
  }

  var_ed8bab9657750de2 = carrier.origin;
  var_ec9ab0b29c0db98b = getdvarfloat(@ "hash_3baf984ef7203ee4", self.var_f9fbce9340100b7e) + function_fe3a94ccf53fdfb9();
  explosion_radius = getdvarfloat(@ "hash_588b2680714b9877", self.var_eeba27db1331930d);
  var_dda8c6da80633aab = getdvarint(@ "hash_5efca4605fce5b53", self.var_dfe787d378520a8d);
  function_121878fa916990f6(var_ed8bab9657750de2, explosion_radius, int(var_ec9ab0b29c0db98b), int(var_ec9ab0b29c0db98b * 0.5));
  playworldsound(var_ed8bab9657750de2, #"evt_ai_weyward_portal_despawn");
  start_yaw = bomb.var_1f02b0c7c2ac0374 ?? randomfloat(360);
  var_ef601ec82bf9b2ed = 360 / max(1, var_dda8c6da80633aab);

  for(i = 0; i < var_dda8c6da80633aab; i++) {
    var_b982907def2a6e41 = start_yaw + var_ef601ec82bf9b2ed * i;
    landing_pos = var_ed8bab9657750de2 + (cos(var_b982907def2a6e41) * explosion_radius, sin(var_b982907def2a6e41) * explosion_radius, -300);
    bomb function_bbe7558469dbd83e(self, var_ed8bab9657750de2, landing_pos);
  }

  if(function_f3d331d7af5f6506()) {
    println("<dev string:xb4>" + var_ed8bab9657750de2 + "<dev string:xd0>" + var_ec9ab0b29c0db98b);
  }

  bomb.forceannihilate = 1;
  bomb kill(var_ed8bab9657750de2, self);
}

function private function_89e3ded9a6fe3643(bomb) {
  self endon(#"death");
  bomb waittill(#"death");

  if(isalive(bomb.var_b52ba79fdffcb447)) {
    function_9c67258fcc4c1d0e(bomb.var_b52ba79fdffcb447);
  }

  function_1cad4d9ecec246dc(bomb);

  if(self.var_f1c0067ee9ed6065 <= 0) {
    self.var_250c83948ce0a85e = 0;
    self.var_3bedf355eb24780 = undefined;
    self.var_bab8bb1c915fa3cc = gettime();
  }

  if(function_f3d331d7af5f6506()) {
    println("<dev string:xd7>" + self.var_f1c0067ee9ed6065 + "<dev string:xf9>");
  }
}

function private function_4f7a9c2f9bd317b0(bomb) {
  bomb endon(#"death");
  self waittill(#"death");
  bomb.forceannihilate = 1;
  bomb kill(self.origin, self);
}

function private function_d152b8b6ab519faa(bomb, current_time) {
  var_c0aeb8a1d574589a = getdvarfloat(@ "hash_5c4fb5de92349dad", self.var_698bd458cb217313);
  var_ff43c7a4095b1666 = getdvarfloat(@ "hash_f72a4217fc359fb", self.var_9759bc8bf4a77945);
  time_s = (current_time - bomb.var_762f965a9c0e634b) / 1000;
  phase = time_s * var_ff43c7a4095b1666 * 360;
  return (sin(phase) * var_c0aeb8a1d574589a, cos(phase * 1.3) * var_c0aeb8a1d574589a * 0.7, 0);
}

function private function_fc5a8e7a49fde49e(bomb, current_time) {
  var_d01c4288a5cfc760 = getdvarfloat(@ "hash_2f175257401dc6e1", self.var_defd4243f03167a7);
  var_fc8a9fde36f240f0 = getdvarfloat(@ "hash_ccfaccc48136d39f", self.var_1aa6e3f2fc788d29);
  time_s = (current_time - bomb.var_762f965a9c0e634b) / 1000;
  phase = time_s * var_fc8a9fde36f240f0 * 360;
  return (0, 0, sin(phase) * var_d01c4288a5cfc760);
}

function private function_9e44ffa521fda945() {
  devgui::function_9082edeb5db93280("<dev string:x113>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x138>", "<dev string:x14a>", &function_69c17ba5bd52218a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x164>", "<dev string:x176>", &function_762597ff5ed3b421);
  devgui::function_77df7fe7dd273e10();
}

function private function_69c17ba5bd52218a(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x190>");

  if(!isDefined(var_e6691189e2b9db57) || !isalive(level.players[0])) {
    return;
  }

  var_e6691189e2b9db57.var_1ada2a172a2ae255 = level.players[0];
  var_e6691189e2b9db57 namespace_77f0670c8a2e733c::function_d7144ac95cf9f789();
}

function private function_762597ff5ed3b421(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x19f>", @ "hash_d167afc3500ce0f5");
}

function private function_f3d331d7af5f6506() {
  return getdvarint(@ "hash_d167afc3500ce0f5", 0) > 0;
}

# /