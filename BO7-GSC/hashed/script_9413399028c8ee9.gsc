/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9413399028c8ee9.gsc
*********************************************/

#using script_686729055b66c6e4;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vortex;

#namespace namespace_10a0481b1db56804;

function autoexec init() {
  level.var_3f62ff7bb284d4cd = [];
  level.var_5126d8de95e3777b = [];
  level.var_b6784f7a5cfd99a3 = [];
  thread function_3e02dc6582f71413();

  thread function_13347f239e7237d6();
}

function function_2f885f1b3d8c9853(type, var_9fb367769dd37d9c, radius, height, var_25b572821213b3a9 = 3, var_94c8b5dd2c15fed8, var_b53642ccf10f9a68) {
  var_6c16b33c407d82ee = spawnStruct();
  var_6c16b33c407d82ee.type = type;
  var_6c16b33c407d82ee.radius = radius;
  var_6c16b33c407d82ee.height = height;
  var_6c16b33c407d82ee.var_9fb367769dd37d9c = var_9fb367769dd37d9c;
  var_6c16b33c407d82ee.var_25b572821213b3a9 = var_25b572821213b3a9;
  var_6c16b33c407d82ee.var_94c8b5dd2c15fed8 = var_94c8b5dd2c15fed8;
  var_6c16b33c407d82ee.var_b53642ccf10f9a68 = var_b53642ccf10f9a68;

  if(level.var_5126d8de95e3777b[type]) {
    assertmsg("<dev string:x24>" + (isstring(type) ? type : "<dev string:x48>"));
    return;
  }

  level.var_5126d8de95e3777b[type] = var_6c16b33c407d82ee;
  return var_6c16b33c407d82ee;
}

function function_314bb0964f030c97(ai, var_749345f344f55b77) {
  if(!level.var_5126d8de95e3777b[var_749345f344f55b77]) {
    assertmsg("<dev string:x49>" + (isstring(var_749345f344f55b77) ? var_749345f344f55b77 : "<dev string:x48>"));
    return;
  }

  ai.var_ce4d08748f6af2fa = var_749345f344f55b77;
  level.var_b6784f7a5cfd99a3[level.var_b6784f7a5cfd99a3.size] = ai;
  ai callback::add("on_zombie_ai_killed", &function_f8dc71eb5e2ec544);
}

function private function_3e02dc6582f71413() {
  level endon(#"game_ended");

  while(true) {
    clusters = [];

    foreach(ai in level.var_b6784f7a5cfd99a3) {
      if(ai val::get("disable_elemental_effect")) {
        continue;
      }

      var_7d2017cc29792db0 = function_26ecfc84dd696a(ai);

      if(!isnumber(var_7d2017cc29792db0)) {
        continue;
      }

      cluster = clusters[var_7d2017cc29792db0];

      if(!cluster) {
        var_b180c1ec7ce5a767 = function_8f2913f79703b8e3(var_7d2017cc29792db0);
        var_fbcea05a12a20590 = 0;
        team = undefined;
        var_cbc194220c15b3f = undefined;

        foreach(member in var_b180c1ec7ce5a767["clusterMembers"]) {
          if(!function_f9e4af90d656bfbf(member)) {
            continue;
          }

          if(level.var_5126d8de95e3777b[ai.var_ce4d08748f6af2fa].var_b53642ccf10f9a68) {
            if(![[level.var_5126d8de95e3777b[ai.var_ce4d08748f6af2fa].var_b53642ccf10f9a68]](member)) {
              continue;
            }
          }

          var_fbcea05a12a20590 += 1;

          if(!isDefined(team)) {
            team = member.team;
          }

          if(!isDefined(var_cbc194220c15b3f)) {
            var_cbc194220c15b3f = member;
          }
        }

        var_33ee690fa70f6a4d = var_fbcea05a12a20590 >= level.var_5126d8de95e3777b[ai.var_ce4d08748f6af2fa].var_25b572821213b3a9;
        cluster = {
          #var_cbc194220c15b3f: var_cbc194220c15b3f, #team: team, #var_33ee690fa70f6a4d: var_33ee690fa70f6a4d, #var_749345f344f55b77: ai.var_ce4d08748f6af2fa, #origin: var_b180c1ec7ce5a767["origin"], #id: var_7d2017cc29792db0
        };
        clusters[var_7d2017cc29792db0] = cluster;
      }
    }

    foreach(var_7d2017cc29792db0, cluster in clusters) {
      if(!cluster.var_33ee690fa70f6a4d) {
        continue;
      }

      var_feae45351013add7 = undefined;

      foreach(var_5d4e891b142b2081 in level.var_3f62ff7bb284d4cd) {
        if(var_5d4e891b142b2081.var_7d2017cc29792db0 == var_7d2017cc29792db0) {
          var_feae45351013add7 = var_5d4e891b142b2081;
          break;
        }
      }

      if(var_feae45351013add7) {
        function_638ec0b543951eb5(var_feae45351013add7, cluster);
        continue;
      }

      var_feae45351013add7 = function_6f89010de5250210(cluster.var_749345f344f55b77, cluster.origin);

      if(var_feae45351013add7) {
        function_638ec0b543951eb5(var_feae45351013add7, cluster);
      }
    }

    foreach(var_feae45351013add7 in level.var_3f62ff7bb284d4cd) {
      if(function_be1f8e40dbfe3a3d(var_feae45351013add7)) {
        function_638ec0b543951eb5(var_feae45351013add7, undefined);
      }
    }

    waitframe();
  }
}

function private function_638ec0b543951eb5(var_feae45351013add7, cluster) {
  var_feae45351013add7.var_393ecb60eb119a92 = gettime();

  if(cluster) {
    target_pos = cluster.origin;
    var_60ab41322253e19f = level.framedurationseconds * 2;
    var_60ab41322253e19f = clamp(math::remap(distance2d(var_feae45351013add7.source.origin, target_pos), 0, 50, 1, var_60ab41322253e19f), var_60ab41322253e19f, 1);
    new_pos = vectorlerp(var_feae45351013add7.source.origin, target_pos, var_60ab41322253e19f);
    var_feae45351013add7.source.origin = new_pos;
    var_feae45351013add7.team = cluster.team;
    var_feae45351013add7.var_ea351dc941b35135 = gettime();
    var_feae45351013add7.var_7d2017cc29792db0 = cluster.id;
  } else {
    var_1871a3ce68b0cc50 = 3;

    if(utility::time_has_passed(var_feae45351013add7.var_ea351dc941b35135, var_1871a3ce68b0cc50)) {
      function_6bc52e6165e4b6eb(var_feae45351013add7);
      return;
    }
  }

  var_fba8bb022b9e781b = level.var_5126d8de95e3777b[var_feae45351013add7.type];

  if(isfunction(var_fba8bb022b9e781b.var_94c8b5dd2c15fed8)) {
    [[var_fba8bb022b9e781b.var_94c8b5dd2c15fed8]]({
      #var_fba8bb022b9e781b: var_fba8bb022b9e781b, #cluster: cluster, #var_feae45351013add7: var_feae45351013add7
    });
  }
}

function private function_be1f8e40dbfe3a3d(var_feae45351013add7) {
  if(var_feae45351013add7.var_393ecb60eb119a92 == gettime()) {
    return false;
  }

  return true;
}

function private function_6f89010de5250210(var_749345f344f55b77, origin) {
  var_91c6d6f2de714fe3 = level.var_5126d8de95e3777b[var_749345f344f55b77];

  if(!var_91c6d6f2de714fe3) {
    assertmsg("<dev string:x68>");
    return;
  }

  var_feae45351013add7 = spawnStruct();
  var_feae45351013add7.type = var_749345f344f55b77;
  var_feae45351013add7.var_393ecb60eb119a92 = -1;
  var_feae45351013add7.var_ea351dc941b35135 = -1;
  var_feae45351013add7.team = undefined;
  var_feae45351013add7.var_7d2017cc29792db0 = undefined;

  if(var_91c6d6f2de714fe3.var_9fb367769dd37d9c) {
    var_feae45351013add7.source = utility::spawn_model(var_91c6d6f2de714fe3.var_9fb367769dd37d9c, origin);
  } else {
    var_feae45351013add7.source = {
      #origin: origin
    };
  }

  level.var_3f62ff7bb284d4cd[level.var_3f62ff7bb284d4cd.size] = var_feae45351013add7;
  return var_feae45351013add7;
}

function private function_6bc52e6165e4b6eb(var_feae45351013add7) {
  level.var_3f62ff7bb284d4cd = arrayremove(level.var_3f62ff7bb284d4cd, var_feae45351013add7);

  if(!isstruct(var_feae45351013add7.source) && isent(var_feae45351013add7.source)) {
    var_feae45351013add7.source delete();
  }
}

function private function_f8dc71eb5e2ec544(params) {
  level.var_b6784f7a5cfd99a3 = arrayremove(level.var_b6784f7a5cfd99a3, self);
}

function private function_f9e4af90d656bfbf(ai) {
  if(ai zombie_stun::is_stunned()) {
    return false;
  }

  if(ai vortex::is_pulled()) {
    return false;
  }

  return true;
}

function private function_13347f239e7237d6() {
  devgui::function_9082edeb5db93280("<dev string:x91>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb2>", "<dev string:xd7>", &function_5b4fb81457dd8fcb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x112>", &function_716ab79ec292a598);
  devgui::function_77df7fe7dd273e10();
  level thread function_78d4fa3e944b47fd();
}

function private function_5b4fb81457dd8fcb() {
  devgui::function_3f8a26ec96988e80("<dev string:x128>", @ "hash_4cc09bae4249fbe1");
}

function private function_78d4fa3e944b47fd() {
  level endon(#"game_ended");

  while(true) {
    waitframe();

    if(!isDefined(level.var_3f62ff7bb284d4cd)) {
      continue;
    }

    if(getdvarint(@ "hash_4cc09bae4249fbe1", 0) <= 0) {
      continue;
    }

    foreach(var_feae45351013add7 in level.var_3f62ff7bb284d4cd) {
      function_4181ac89e88cf916(var_feae45351013add7);
    }
  }
}

function private function_4181ac89e88cf916(var_feae45351013add7) {
  var_91c6d6f2de714fe3 = level.var_5126d8de95e3777b[var_feae45351013add7.type];
  color = (1, 0, 0);
  cylinder(var_feae45351013add7.source.origin - (0, 0, var_91c6d6f2de714fe3.height * 0.5), var_feae45351013add7.source.origin + (0, 0, var_91c6d6f2de714fe3.height * 0.5), var_91c6d6f2de714fe3.radius, color, 1);
  utility::draw_circle(var_feae45351013add7.source.origin, 15, color, 1, 1, 1);
  var_bac8e95621c689fe = var_91c6d6f2de714fe3.radius > 0 ? "<dev string:x13e>" + var_91c6d6f2de714fe3.radius : "<dev string:x48>";
  print3d(var_feae45351013add7.source.origin + (0, 0, 32), "<dev string:x14a>" + var_bac8e95621c689fe, color);
}

function private function_716ab79ec292a598(params) {
  var_1349f9048b9c5b1e = utility::random_key(level.var_5126d8de95e3777b);

  if(var_1349f9048b9c5b1e) {
    pos = devgui::function_97024c0a6d1256a6();
    function_6f89010de5250210(var_1349f9048b9c5b1e, pos);
  }
}

# /