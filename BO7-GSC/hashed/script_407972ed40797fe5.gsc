/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_407972ed40797fe5.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_50e888b3bf11cfc3;

function init() {
  function_ac7ee3673d6e340d();

  function_22851a00dbb86993();
  level thread function_42ee07a243e9f10e();
}

function function_42ee07a243e9f10e() {
  while(true) {
    level utility::waittill_any("arena_initialized", "bonus_room_expired", "bonus_room_exit_taken");

    if(isDefined(level.ztron.var_9b6f9b0f3846ad94.center.origin)) {
      function_740408a841dcb4a5(level.ztron.var_9b6f9b0f3846ad94.center.origin);
    }
  }
}

function function_740408a841dcb4a5(var_5290e343e7cabade) {
  setomnvar("topdown_camera_center_pos_x", var_5290e343e7cabade[0]);
  setomnvar("topdown_camera_center_pos_y", var_5290e343e7cabade[1]);
}

function function_f1184b51b6e0083d() {
  function_4e5f392c157e6eeb();
}

function function_4e5f392c157e6eeb() {
  function_79d64be315aa51c9(1);
  function_55ff170984e4b286(1);
  function_e907a99451bc212c(1);
}

function function_55ff170984e4b286(mode) {
  self.ztron.var_dfee120ca3f71e9a = mode;
}

function function_e907a99451bc212c(mode) {
  self.ztron.var_f0702c81e06af50 = mode;
}

function function_9d2ce447580a6290(var_b5f285893d40283f = 1) {
  function_79d64be315aa51c9(function_3cc9282ac7d95b92(), 0, var_b5f285893d40283f);
}

function function_9d5a55b239f1315a(var_b5f285893d40283f = 1) {
  function_79d64be315aa51c9(function_87270944e0a059a8(), 0, var_b5f285893d40283f);
}

function function_3cc9282ac7d95b92() {
  return self.ztron.var_dfee120ca3f71e9a ?? 1;
}

function function_87270944e0a059a8() {
  return self.ztron.var_f0702c81e06af50 ?? 1;
}

function function_79d64be315aa51c9(mode = 1, force = 0, var_b5f285893d40283f = 1) {
  if(!namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
    return;
  }

  if(namespace_5dacfe5e65973b06::isplayerspectating()) {
    return;
  }

  if(!isDefined(self.ztron)) {
    return;
  }

  if(!force) {
    if(!level.ztron.var_e1b2540e2c81f811 && level.ztron.var_74a3707334cfe144 || self.ztron.var_74a3707334cfe144) {
      mode = 4;
    }
  }

  self.ztron.var_a46fa357ac82e4a = mode;
  var_4e63d1b535a5c79 = function_4963ef31446ec8d9(mode);
  self.ztron.var_a4c2f70bbc713f98 = !var_4e63d1b535a5c79;
  self.ignoredeathsdoor = var_4e63d1b535a5c79;

  if(self.ignoredeathsdoor) {
    damage_effects::onexitdeathsdoor(1);
  }

  function_809a93d6e1ad8a5c(var_4e63d1b535a5c79);
  self setclientomnvar("topdown_camera_mode", mode);

  if(var_4e63d1b535a5c79) {
    function_1873609edbd36982();
  } else {
    thread function_3f5f4767374bb6c7();
  }

  if(var_b5f285893d40283f) {
    function_957a029acd88992d(mode);
  }

  self notify(#"hash_5118918f96742b89", var_4e63d1b535a5c79);
}

function function_957a029acd88992d(mode) {
  if(!isDefined(mode)) {
    return;
  }

  messageref = "";

  switch (mode) {
    case 0:
      messageref = "CAM_MODE_LOW";
      break;
    case 1:
      messageref = "CAM_MODE_STANDARD";
      break;
    case 2:
      messageref = "CAM_MODE_HIGH";
      break;
    case 3:
      messageref = "CAM_MODE_EXTRA_HIGH";
      break;
    default:
      break;
  }

  if(messageref != "") {
    namespace_a9612201fa22447e::function_787d89891b886acf(messageref, 2, 1);
  }
}

function function_e53bf7020d2f155d(value) {
  if(!self isconnected()) {
    return;
  }

  pitch = 75;

  if(value != 0) {
    pitch = 5;

    if(value == 2) {
      function_79d64be315aa51c9(0);
    } else if(value == 3) {
      function_79d64be315aa51c9(1);
    } else if(value == 4) {
      pitch = getdvarfloat(@ "hash_5d510649e72a9c5a", 60);
      function_79d64be315aa51c9(6);
    }
  }

  function_493424525b419e28(pitch);
}

function function_493424525b419e28(value) {
  self setclientomnvar("topdown_camera_pitch", value);
  self.ztron.var_b4f1b01dccb970b4 = value;
}

function setCameraDown(value) {
  if(value) {
    maxval = 63;
    var_126caf91eef9e1f3 = value / maxval;
    var_a014b1de074d1b54 = math::lerp(75, 95, var_126caf91eef9e1f3);
    self setclientomnvar("topdown_camera_pitch", var_a014b1de074d1b54);
    self.ztron.var_b4f1b01dccb970b4 = var_a014b1de074d1b54;
    return;
  }

  self setclientomnvar("topdown_camera_pitch", 75);
  self.ztron.var_b4f1b01dccb970b4 = 75;
}

function function_90951f3fca05e46a(origin, angles) {
  if(!isDefined(level.ztron.var_3fde0581821de071)) {
    level.ztron.var_3fde0581821de071 = spawnStruct();
  }

  level.ztron.var_3fde0581821de071.origin = origin;
  level.ztron.var_3fde0581821de071.angles = angles;
}

function function_b75a71ef33e0e6cc() {
  if(!isDefined(level.ztron.var_3fde0581821de071)) {
    level.ztron.var_3fde0581821de071 = spawnStruct();
  }

  level.ztron.var_3fde0581821de071.origin = (0, 0, 0);
  level.ztron.var_3fde0581821de071.angles = (0, 0, 0);
  level.ztron.var_b25ff0c59f404fc9 = 0;
}

function private function_22851a00dbb86993() {
  function_b75a71ef33e0e6cc();
  level.ztron.var_a5e45f5a9ac421d7 = 1;

  if(level.ztron.var_74a3707334cfe144) {
    level.ztron.var_a5e45f5a9ac421d7 = 4;
  }
}

function function_1873609edbd36982() {
  var_a46fa357ac82e4a = self.ztron.var_a46fa357ac82e4a;
  height = function_903ad0895928478e(var_a46fa357ac82e4a);
  var_3262faaf98730055 = function_b8ca4a67e46eaaa6(var_a46fa357ac82e4a);
  self setclientomnvar("topdown_camera_range", height);
  self setclientomnvar("topdown_camera_range_lean_center_scale", var_3262faaf98730055);

  if(var_a46fa357ac82e4a == 5) {
    self setclientomnvar("topdown_camera_is_affected_by_center_pos", 0);
    assert(isDefined(level.ztron.var_3fde0581821de071));
    var_f8dad7f191e8f7cc = level.ztron.var_3fde0581821de071.origin;
    angles = level.ztron.var_3fde0581821de071.angles;

    if(!isDefined(self.ztron.var_a98fd395d6cb8233)) {
      self.ztron.var_a98fd395d6cb8233 = spawn("script_model", var_f8dad7f191e8f7cc);
      self.ztron.var_a98fd395d6cb8233 setModel("tag_origin");
      self cameralinkTo(self.ztron.var_a98fd395d6cb8233, "tag_origin", 1, 1);
    }

    self.ztron.var_a98fd395d6cb8233 moveTo(var_f8dad7f191e8f7cc, 0.1);
    self.ztron.var_a98fd395d6cb8233.angles = angles;
    self.var_3eb45a611de666a9 = var_f8dad7f191e8f7cc;
    self.var_1299be32da9f2831 = angles;
    return;
  }

  self setclientomnvar("topdown_camera_is_affected_by_center_pos", istrue(level.ztron.var_b25ff0c59f404fc9));

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 || namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 0) {
    self setclientomnvar("topdown_camera_is_affected_by_center_pos", 1);
  }

  thread function_3f5f4767374bb6c7();
}

function function_4963ef31446ec8d9(mode) {
  return mode != 4;
}

function function_809a93d6e1ad8a5c(enable) {
  if(self function_acbf60ca18b9864b() == enable) {
    return;
  }

  self function_1791326025cc0de6(enable);

  if(enable) {
    val::set("topdowncamera", "sprint", !enable);
    val::set("topdowncamera", "allow_jump", !enable || level.ztron.var_e65fc3d0de638a87);
    val::set("topdowncamera", "ads", !enable);
    val::set("topdowncamera", "prone", !enable);
    val::set("topdowncamera", "crouch", !enable || level.ztron.var_eada0e62460405c1);
    val::set("topdowncamera", "melee", !enable);
    val::set("topdowncamera", "offhand_primary_weapons", !enable);
    val::set("topdowncamera", "offhand_secondary_weapons", !enable);
    val::set("topdowncamera", "mantle", !enable);
    val::set("topdowncamera", "mount_side", !enable);
    val::set("topdowncamera", "mount_top", !enable);
    val::set("topdowncamera", "swimming_sprint", !enable);
    val::set("topdowncamera", "dtp", !enable);
    val::set("topdowncamera", "swimming_underwater", !enable);
    val::set("topdowncamera", "swimming_jump", !enable);
    return;
  }

  val::reset_all("topdowncamera");
  val::set("topdowncamera", "offhand_primary_weapons", enable);
  val::set("topdowncamera", "offhand_secondary_weapons", enable);
  val::set("topdowncamera", "ads", !enable);
}

function function_9d8dc9576769d96b(mode = 0, reset = 0) {
  if(reset) {
    self function_3f88f030cac9aa4b(0);
    self.ztron.var_13805a047e18bac9 = 0;
    return;
  }

  self.ztron.var_13805a047e18bac9 = mode;
  self function_3f88f030cac9aa4b(mode == 1);
}

function function_74296609ac79a40d(yaw) {
  self.ztron.var_88d96e9ff6bf3029 = yaw;
  self setclientomnvar("topdown_camera_yaw_ext", yaw);
}

function function_a13b43697fdb6f43(zoffset) {
  self.ztron.var_d2a201b916758aee = zoffset;
  self setclientomnvar("topdown_camera_z_offset", zoffset);
}

function private function_903ad0895928478e(mode) {
  if(!isDefined(mode)) {
    return 650;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    if(isDefined(level.ztron.var_c8e8ffbf87a3fba)) {
      height = [[level.ztron.var_c8e8ffbf87a3fba]](mode);

      if(isDefined(height)) {
        return height;
      }
    }
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(isDefined(level.ztron.var_845785fe1acb998a)) {
      height = [[level.ztron.var_845785fe1acb998a]](mode);

      if(isDefined(height)) {
        return height;
      }
    }
  }

  switch (mode) {
    case 0:
      return 400;
    case 1:
      return 650;
    case 2:
      return 850;
    case 3:
      return 1050;
    case 6:
      return getdvarfloat(@ "hash_5c9d709dcefa07e7", 1200);
    default:
      return 650;
  }
}

function private function_b8ca4a67e46eaaa6(mode) {
  if(!isDefined(mode)) {
    return 1;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    if(isDefined(level.ztron.var_465e06d2221e50da)) {
      scale = [[level.ztron.var_465e06d2221e50da]](mode);

      if(isDefined(scale)) {
        return scale;
      }
    }
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(isDefined(level.ztron.var_19104e5e9d7f256a)) {
      scale = [[level.ztron.var_19104e5e9d7f256a]](mode);

      if(isDefined(scale)) {
        return scale;
      }
    }
  }

  switch (mode) {
    case 0:
      return 0.4;
    case 1:
      return 1;
    case 2:
      return 1.6;
    case 3:
      return 2.2;
    case 6:
      return 1;
    default:
      return 1;
  }
}

function function_be3daddd800c42b3(var_c4813294a174479f = 1) {
  var_c4813294a174479f--;
  var_b5b2980de279dd94 = 3;

  if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
    var_b5b2980de279dd94 = 2;
  }

  if(var_c4813294a174479f < 0) {
    var_c4813294a174479f = var_b5b2980de279dd94;
  }

  return var_c4813294a174479f;
}

function function_9e0e667097229f7b(var_c4813294a174479f = 1) {
  var_c4813294a174479f++;
  var_b5b2980de279dd94 = 3;

  if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
    var_b5b2980de279dd94 = 2;
  }

  if(var_c4813294a174479f > var_b5b2980de279dd94) {
    var_c4813294a174479f = 0;
  }

  return var_c4813294a174479f;
}

function function_45b3c6e393d142a7() {
  if(self.ztron.var_a46fa357ac82e4a > 2) {
    function_79d64be315aa51c9(2);
  }
}

function function_d0ea3a7f3f025351() {
  var_21fd6c74cdb3bb84 = 0;

  if(self.ztron.score.lives <= 0) {
    var_21fd6c74cdb3bb84 = 3;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    if(level.ztron.var_8a9067aa4cd65369.type == "side_scroller_player" || level.ztron.var_8a9067aa4cd65369.type == "side_scroller_helo" || level.ztron.var_8a9067aa4cd65369.type == "fall_100") {
      var_21fd6c74cdb3bb84 = 0;
    }
  }

  return var_21fd6c74cdb3bb84;
}

function function_437577293a7cbb75(var_a46fa357ac82e4a) {
  return var_a46fa357ac82e4a <= 3;
}

function function_c84d3066c4f2d6fc(var_b7efc25b0b2e74c6) {
  var_7138dfafe39b0caf = var_b7efc25b0b2e74c6 ?? self.ztron.var_a46fa357ac82e4a;
  var_32bcb3111caf51fb = function_437577293a7cbb75(var_7138dfafe39b0caf);

  if(var_32bcb3111caf51fb) {
    self.ztron.var_8e5c9b20774ccee9 = var_7138dfafe39b0caf;
  }

  var_21fd6c74cdb3bb84 = function_d0ea3a7f3f025351();
  function_79d64be315aa51c9(var_21fd6c74cdb3bb84);
}

function function_28677b8eaecd3c2d() {
  function_79d64be315aa51c9(self.ztron.var_8e5c9b20774ccee9);
  self.ztron.var_8e5c9b20774ccee9 = undefined;
}

function function_a33f5a3220dee73e(enable) {
  setomnvar("topdown_camera_use_ground_normal_for_pitch", enable);
}

function function_517f03fc102b896d(var_b257b5475746ad08) {
  profilestart();

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_9fbc0b40b3c0f437(var_b257b5475746ad08);
    }
  }

  profilestop();
}

function function_9fbc0b40b3c0f437(var_b257b5475746ad08) {
  self setclientdvar(@ "hash_b2b0bb001922f393", var_b257b5475746ad08);
}

function function_d5969d200777318d(time) {
  self notify(#"hash_cf19953a099cf18");
  self endon(#"hash_cf19953a099cf18");
  self endon(#"disconnect");
  function_9fbc0b40b3c0f437(1);
  wait time;
  function_9fbc0b40b3c0f437(0);
}

function function_672265518094104d(var_6f39e8db6acdf274) {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_e4951d704daaa62f(var_6f39e8db6acdf274);
    }
  }
}

function function_c41bb4f128ee8d5b(timeout, forced) {
  self notify(#"hash_a1fd3983ca93ac7e");
  self endon(#"hash_a1fd3983ca93ac7e");
  self endon(#"disconnect");
  self endon(#"hash_463ac41b7bf90869");
  thread function_6c4bbd27a4a8dedb();
  result = undefined;

  if(timeout == -1) {
    result = utility::waittill_any_return_params("ztron_camera_changed", "ztron_playerDumpFPS");
  } else {
    timeout = namespace_5dacfe5e65973b06::function_10777122eee28fa8(timeout);
    result = utility::function_61754ffd8e0a4959(timeout, "ztron_camera_changed", "ztron_playerDumpFPS");
  }

  if(!isDefined(self)) {
    return;
  }

  if(forced) {
    if(!result[0].var_d38865d683cb596a || !level.ztron.var_e1b2540e2c81f811 && level.ztron.var_74a3707334cfe144) {
      thread function_c41bb4f128ee8d5b(timeout, forced);
    }
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_1p_outro_OS", self.origin);
  utility::function_7c10ea82c1e305b8("ztron_player_heads_up", "off");
  thread function_2dd89834006b4be5(0.2);

  if(self.inlaststand) {
    var_aedbd039179e5154 = namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5 ? function_87270944e0a059a8() : function_3cc9282ac7d95b92();
    function_c84d3066c4f2d6fc(var_aedbd039179e5154);
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    function_9d5a55b239f1315a();
  } else {
    function_9d2ce447580a6290();
  }

  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
  thread function_deddb681669a273b();
  var_73bde5857bcc8b53 = function_903ad0895928478e(self.ztron.var_a46fa357ac82e4a);
  var_3910ba256445821 = self.origin + (0, 0, 72);
  var_21b4f7bdff381ae9 = self.angles;
  var_cf378f81010c3b18 = (self.ztron.var_b4f1b01dccb970b4 ?? 75, self.ztron.var_13805a047e18bac9 == 1 ? 180 : 0, 0);
  var_78ed4fb947a91812 = self.origin - anglesToForward(var_cf378f81010c3b18) * var_73bde5857bcc8b53;
  function_7d04971d3595278(var_3910ba256445821, var_21b4f7bdff381ae9);
  waitframe();
  childthread function_8d844ce10ccd8a0(var_cf378f81010c3b18, var_78ed4fb947a91812);
  wait 0.2;
  namespace_bb872699c4855b6e::function_4ea454cb6435a318();
  namespace_5dacfe5e65973b06::function_1bb9b2e327c29632(self);
}

function private function_8d844ce10ccd8a0(var_cf378f81010c3b18, var_78ed4fb947a91812) {
  self endon(#"hash_2cb65a9e19437b27");
  thread function_c55643e3b7249305(var_cf378f81010c3b18, 0.1);
  wait 0.05;
  thread function_cf86d241b76bf777(var_78ed4fb947a91812, 0.15);
  wait 0.15;
  thread function_3f5f4767374bb6c7();
}

function private function_deddb681669a273b() {
  self notify(#"hash_dbb53ec6ee98c40");
  self endon(#"hash_dbb53ec6ee98c40");
  self endon(#"disconnect");
  namespace_5dacfe5e65973b06::freezeplayercontrols(1);
  wait level.framedurationseconds + 0.2;
  namespace_5dacfe5e65973b06::freezeplayercontrols(0);
}

function function_7d04971d3595278(pos, angle) {
  profilestart();
  self notify(#"hash_2cb65a9e19437b27");

  if(!isDefined(self.ztron.var_a98fd395d6cb8233)) {
    self.ztron.var_a98fd395d6cb8233 = spawn("script_model", pos);
    self.ztron.var_a98fd395d6cb8233 setModel("tag_origin");
    self cameralinkTo(self.ztron.var_a98fd395d6cb8233, "tag_origin", 1, 1);
    assert(isDefined(self.ztron.var_a98fd395d6cb8233), "<dev string:x24>");
    self.ztron.var_a98fd395d6cb8233 thread namespace_52aba2f352ef9408::function_1544885c712921f8(self);
  }

  self.ztron.var_a98fd395d6cb8233.nodelete = 0;
  self.ztron.var_a98fd395d6cb8233 moveTo(pos, 0.01);
  self.ztron.var_a98fd395d6cb8233.angles = angle;
  profilestop();
}

function private function_cf86d241b76bf777(var_50dad689fa4b51ec, movetime) {
  assert(isDefined(self.ztron.var_a98fd395d6cb8233), "<dev string:x24>");
  self endon(#"disconnect");
  self endon(#"hash_2cb65a9e19437b27");

  if(isDefined(self.ztron.var_a98fd395d6cb8233)) {
    self.ztron.var_a98fd395d6cb8233 endon(#"death");
    self.ztron.var_a98fd395d6cb8233.nodelete += 1;
    self.ztron.var_a98fd395d6cb8233 moveTo(var_50dad689fa4b51ec, movetime);
    self.ztron.var_a98fd395d6cb8233 waittill(#"movedone");
    self.ztron.var_a98fd395d6cb8233.nodelete -= 1;
  }
}

function private function_c55643e3b7249305(var_8c977e5e5fd3d71d, rotatetime) {
  assert(isDefined(self.ztron.var_a98fd395d6cb8233), "<dev string:x4f>");
  self endon(#"disconnect");
  self endon(#"hash_2cb65a9e19437b27");

  if(isDefined(self.ztron.var_a98fd395d6cb8233)) {
    self.ztron.var_a98fd395d6cb8233 endon(#"death");
    self.ztron.var_a98fd395d6cb8233.nodelete += 1;
    self.ztron.var_a98fd395d6cb8233 rotateTo(var_8c977e5e5fd3d71d, rotatetime);
    self.ztron.var_a98fd395d6cb8233 waittill(#"rotatedone");
    self.ztron.var_a98fd395d6cb8233.nodelete -= 1;
  }
}

function function_3f5f4767374bb6c7() {
  self notify(#"hash_fa2cd845eb2153dc");
  self endon(#"hash_fa2cd845eb2153dc");
  self endon(#"hash_2cb65a9e19437b27");
  self endon(#"disconnect");

  if(isDefined(self.ztron.var_a98fd395d6cb8233)) {
    namespace_9b1aa3bb57fcf203::debugmsg("---$ ScriptedCam deletion is requested");

    while(self.ztron.var_a98fd395d6cb8233.nodelete > 0) {
      namespace_9b1aa3bb57fcf203::debugmsg("---$ ScriptedCam deletion is blocked currently, waiting a frame!");
      waitframe();
    }

    self cameraunlink();
    self.ztron.var_a98fd395d6cb8233 delete();
    self.ztron.var_a98fd395d6cb8233 = undefined;
    self notify(#"hash_1599cd8faf59a8ce");
  }
}

function private function_6c4bbd27a4a8dedb() {
  self notify(#"hash_8e80c0f7ec62e1f9");
  self endon(#"hash_8e80c0f7ec62e1f9");
  self endon(#"disconnect");
  self endon(#"ztron_playerDumpFPS");
  utility::waittill_any("ztron_exit_taken", "ztron_teleporter_taken", "ztron_playerDumpFPS", "host_migration_begin", "last_stand_enter");
  self notify(#"ztron_playerDumpFPS");
}

function function_4cb0fb44c3e8f6ed(timeout = 10, force = 0, var_e9796aa4b9b54edd = 1) {
  self notify(#"hash_bab7d453cd559afc");
  self endon(#"hash_bab7d453cd559afc");
  self endon(#"disconnect");

  if(self.ztron.var_a4c2f70bbc713f98) {
    thread function_c41bb4f128ee8d5b(timeout, force);
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_1p_intro_OS", self.origin);
  var_1a5b9c05424c49c4 = self.ztron.var_a46fa357ac82e4a;
  function_79d64be315aa51c9(4);
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(0);
  self.ztron.var_8a46e28ad02229a8 = force;
  thread function_2dd89834006b4be5();
  namespace_bb872699c4855b6e::function_4ea454cb6435a318();

  if(var_e9796aa4b9b54edd) {
    thread function_e6efe0f15a6ec3f4(var_1a5b9c05424c49c4);
  }

  thread function_c41bb4f128ee8d5b(timeout, force);
}

function function_e6efe0f15a6ec3f4(var_1a5b9c05424c49c4) {
  self notify(#"hash_8c88354665f60758");
  self endon(#"hash_8c88354665f60758");
  self endon(#"disconnect");
  self endon(#"ztron_playerDumpFPS");
  self endon(#"hash_463ac41b7bf90869");
  self endon(#"hash_1599cd8faf59a8ce");
  namespace_5dacfe5e65973b06::freezeplayercontrols(1);
  var_73bde5857bcc8b53 = function_903ad0895928478e(var_1a5b9c05424c49c4);
  var_63de5f6fbe1ba580 = self.origin + (0, 0, 72);
  cam_angles = (self.ztron.var_b4f1b01dccb970b4 ?? 75, self.ztron.var_13805a047e18bac9 == 1 ? 180 : 0, 0);
  var_f8dad7f191e8f7cc = self.origin - anglesToForward(cam_angles) * var_73bde5857bcc8b53;
  function_7d04971d3595278(var_f8dad7f191e8f7cc, cam_angles);
  childthread function_a49b8d2080aaf5dd(var_63de5f6fbe1ba580);
  wait 0.25;
  playfxontagforclients(utility::getfx("ztron_exp_lg"), self, "tag_origin", self);
  wait 0.1;
  namespace_5dacfe5e65973b06::freezeplayercontrols(0);
}

function function_a49b8d2080aaf5dd(var_63de5f6fbe1ba580) {
  self notify(#"hash_2d22c567cc2e3832");
  self endon(#"hash_2d22c567cc2e3832");
  self endon(#"hash_2cb65a9e19437b27");
  thread function_cf86d241b76bf777(var_63de5f6fbe1ba580, 0.3);
  wait 0.25;
  function_c55643e3b7249305(self.angles, 0.1);
  thread function_3f5f4767374bb6c7();
}

function private function_2dd89834006b4be5(time = 1) {
  self endon(#"disconnect");
  Old = self.ztron.var_8a46e28ad02229a8;
  self.ztron.var_8a46e28ad02229a8 = 1;
  wait time;
  self.ztron.var_8a46e28ad02229a8 = Old;
}

function function_ac7ee3673d6e340d() {
  devgui::function_9082edeb5db93280("<dev string:x7c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8c>", "<dev string:x9c>", &function_43ec4655c8b4518e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xab>", "<dev string:xbc>", &function_e733fe8fb74f1c81);
  devgui::function_cd4e263c1f3018ae("<dev string:xd3>", "<dev string:xe7>", &function_895b890b23e89982);
  devgui::function_cd4e263c1f3018ae("<dev string:xfb>", "<dev string:x114>", &function_895b890b23e89982);
  devgui::function_cd4e263c1f3018ae("<dev string:x128>", "<dev string:x13d>", &function_895b890b23e89982);
  devgui::function_cd4e263c1f3018ae("<dev string:x151>", "<dev string:x16c>", &function_895b890b23e89982);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x180>", "<dev string:x196>", &function_6bc34b05e46b9463);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a9>", "<dev string:x1c4>", &function_f0acd92008140b48);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e2>", "<dev string:x1fa>", &function_f0acd92008140b48);
  devgui::function_cd4e263c1f3018ae("<dev string:x218>", "<dev string:x230>", &function_f0acd92008140b48);
  devgui::function_cd4e263c1f3018ae("<dev string:x24e>", "<dev string:x267>", &function_f0acd92008140b48);
  devgui::function_cd4e263c1f3018ae("<dev string:x285>", "<dev string:x29f>", &function_e70b130bf4bf7547);
  devgui::function_cd4e263c1f3018ae("<dev string:x2bf>", "<dev string:x2da>", &function_e70b130bf4bf7547);
  devgui::function_cd4e263c1f3018ae("<dev string:x2fb>", "<dev string:x316>", &function_e70b130bf4bf7547);
  devgui::function_cd4e263c1f3018ae("<dev string:x337>", "<dev string:x353>", &function_e70b130bf4bf7547);
  devgui::function_cd4e263c1f3018ae("<dev string:x375>", "<dev string:x391>", &function_e70b130bf4bf7547);
  devgui::function_cd4e263c1f3018ae("<dev string:x3b3>", "<dev string:x3ce>", &function_e91c6f6a69db89d8);
  devgui::function_cd4e263c1f3018ae("<dev string:x3ef>", "<dev string:x40c>", &function_e91c6f6a69db89d8);
  devgui::function_cd4e263c1f3018ae("<dev string:x42f>", "<dev string:x44c>", &function_e91c6f6a69db89d8);
  devgui::function_cd4e263c1f3018ae("<dev string:x46f>", "<dev string:x494>", &function_711a5944b72a1658);
  devgui::function_cd4e263c1f3018ae("<dev string:x4c7>", "<dev string:x4f0>", &function_711a5944b72a1658);
  devgui::function_77df7fe7dd273e10();
}

function private function_711a5944b72a1658(params) {
  enable = int(params[0]) == 1;
  function_a33f5a3220dee73e(enable);
}

function private function_43ec4655c8b4518e(params) {
  if(isDefined(level.player)) {
    enable = !level.player function_acbf60ca18b9864b();
    level.player function_79d64be315aa51c9(enable ? 1 : 4);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        enable = !player function_acbf60ca18b9864b();
        player function_79d64be315aa51c9(enable ? 1 : 4);
      }
    }
  }
}

function private function_e733fe8fb74f1c81() {
  if(isDefined(level.player)) {
    level.player function_9d8dc9576769d96b(1 - (level.player.ztron.var_13805a047e18bac9 ?? 0));
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_9d8dc9576769d96b(1 - (player.ztron.var_13805a047e18bac9 ?? 0));
      }
    }
  }
}

function private function_895b890b23e89982(params) {
  mode = isDefined(params[0]) ? int(params[0]) : undefined;

  if(isDefined(level.player)) {
    level.player function_79d64be315aa51c9(mode);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_79d64be315aa51c9(mode);
      }
    }
  }
}

function private function_6bc34b05e46b9463() {
  if(isDefined(level.player)) {
    origin = level.player.origin + (0, 0, 600);
    angles = vectortoangles((0, 0, -600));
    function_90951f3fca05e46a(origin, angles);
    level.player function_79d64be315aa51c9(5);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        origin = player.origin + (0, 0, 600);
        angles = vectortoangles((0, 0, -600));
        function_90951f3fca05e46a(origin, angles);
        player function_79d64be315aa51c9(5);
      }
    }
  }
}

function private function_f0acd92008140b48(params) {
  mode = isDefined(params[0]) ? int(params[0]) : undefined;

  if(isDefined(level.player)) {
    level.player function_e53bf7020d2f155d(mode);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_e53bf7020d2f155d(mode);
      }
    }
  }
}

function private function_e70b130bf4bf7547(params) {
  angle = int(params[0]);

  if(isDefined(level.player)) {
    level.player function_74296609ac79a40d(angle);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_74296609ac79a40d(angle);
      }
    }
  }
}

function private function_e91c6f6a69db89d8(params) {
  angle = int(params[0]);

  if(isDefined(level.player)) {
    level.player function_a13b43697fdb6f43(angle);
    return;
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_a13b43697fdb6f43(angle);
      }
    }
  }
}

# /