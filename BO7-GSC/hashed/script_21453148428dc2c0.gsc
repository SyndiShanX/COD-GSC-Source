/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21453148428dc2c0.gsc
**********************************************/

#using script_2de83d6261680959;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_6e1c7271a6752420;

function function_cb5c579bde7f861() {
  level thread function_7538af7dce75742a();
}

function function_62de7c0a44c2e898() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  function_610c28a74c4ef2ce(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6932d5e78e1d3dbb);
  function_676c7ba89e8ccdef(self.origin + anglesToForward(self.angles) * 100);
  thread function_d27066d00847f206();
}

function function_ad53746de75bf86() {
  self notify(#"hash_5d49f7eae6380e21");
}

function function_610c28a74c4ef2ce(cooldownseconds) {
  self.var_6932d5e78e1d3dbb = cooldownseconds;
}

function function_676c7ba89e8ccdef(var_6ffdf2ceff7e2473) {
  self.var_ebc162ef0f971703 = var_6ffdf2ceff7e2473;
}

function private function_d27066d00847f206() {
  self notify(#"hash_90e1046e9fd37d83");
  self endon(#"hash_90e1046e9fd37d83");
  self endon(#"death");
  self endon(#"hash_5d49f7eae6380e21");

  while(true) {
    self waittill(#"hash_ba85921f8eab35e7");
    namespace_146a55a1d6991dbf::function_258cc64099d507fc(arrayrandomize(["wing_left", "wing_right"]));
    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 1);
    waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

    if(waitmsg == "idle_loop_end") {
      self.var_fbd2b9707b5bd16f = 1;
      asm::function_7256f5ba459c840b("necrotic_fan_in");
      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
      thread function_49e6210b9784bcc();
      utility::waittill_notify_or_timeout("necrotic_fan_fire_start", 6.5);
      utility::function_32b24db3127bff40("necrotic_fan", "fire");
      thread function_fee2b1a75f5301b2();
      level thread function_e2b4641d5645465e(self);
      thread function_ebf15bf54214617e();
      continue;
    }

    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
  }
}

function private function_49e6210b9784bcc() {
  self endon(#"death");
  self endon(#"necrotic_fan_fire_start");
  var_bc6db1444620f523 = 3.8;
  utility::waittill_notify_or_timeout("necrotic_fan_landing", var_bc6db1444620f523);
  function_83c63afddd94519f();
}

function private function_83c63afddd94519f() {
  playrumbleonposition("zombie_diana_impact_rumble", self.origin);
  earthquakeadvanced(0.7, 0.35, 0.175, 0.8, self.origin, 875, 1750, 3500);
}

function private function_fee2b1a75f5301b2() {
  self endon(#"death");
  utility::waittill_notify_or_timeout("necrotic_fan_fire_end", 7);
  self.var_fbd2b9707b5bd16f = undefined;
  utility::function_32b24db3127bff40("necrotic_fan", "off");
  namespace_146a55a1d6991dbf::function_7be0540f93d9f77f();
  self.var_51a3642a860acf96 = gettime();

  if(self.var_f9e48b7ff2c39654.size + 1 > 6) {
    self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
  }

  self.var_f9e48b7ff2c39654 = arraycombine(["necrotic_fan"], self.var_f9e48b7ff2c39654);
}

function private function_ebf15bf54214617e() {
  self endon(#"death");
  self endon(#"necrotic_fan_fire_end");
  var_e8ee0e4fdce4fba0 = 10000;
  var_5131afe9852748ee = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    wait var_5131afe9852748ee.var_e62564e6e06590b2;
    tagorigin = self gettagorigin("tag_mouth_fx");
    tagangles = self gettagangles("tag_mouth_fx");
    forwarddir = anglesToForward(tagangles);
    traceresult = trace::ray_trace(tagorigin, tagorigin + forwarddir * var_e8ee0e4fdce4fba0, [self], trace::create_default_contents(1), 0, 1);
    groundpos = traceresult["position"];
    playersinradius = getplayersinradius(groundpos, getdvarfloat(@ "hash_70a1c9f63a549393", var_5131afe9852748ee.var_eccd3b983faf8f39));

    foreach(player in playersinradius) {
      if(!isalive(player) || player.var_f468cf5c9e75db1) {
        continue;
      }

      player dodamage(var_5131afe9852748ee.var_658ab62e170e67f8, groundpos, self, self, "MOD_FIRE", undefined, "torso_upper");
    }
  }
}

function private function_9125d4e249b90d8f(player, var_510a3de5b4e44169, var_73e88b737908f8b1, var_50ae732bcc047b35) {
  if(var_510a3de5b4e44169.size == 0) {
    return false;
  }

  foreach(blocker in var_510a3de5b4e44169) {
    if(distance2d(player.origin, blocker.origin) > 225) {
      continue;
    }

    var_7799a9a5ff47d35f = vectornormalize2(blocker.origin - var_73e88b737908f8b1);
    var_24d788177ba3e8cf = vectornormalize2(player.origin - blocker.origin);

    if(vectordot(var_7799a9a5ff47d35f, var_24d788177ba3e8cf) >= 0.707) {
      return true;
    }
  }

  return false;
}

function private function_e2b4641d5645465e(var_50ae732bcc047b35) {
  level endon(#"death");
  var_50ae732bcc047b35 endon(#"death");
  var_51283d41fa0e955f = 1.5;
  level.var_d93860aec3ce5714 = 1;

  switch (var_50ae732bcc047b35.vantagepoint) {
    case #"hash_fbd39e4f5634905a":
      var_50ae732bcc047b35.var_c435bf1af09a0686 = "we_necrotic_fan_south";
      break;
    case #"hash_a1e9b77432f55b0e":
      var_50ae732bcc047b35.var_c435bf1af09a0686 = "we_necrotic_fan_west";
      break;
    case #"hash_b9ff0a9f617355e4":
      var_50ae732bcc047b35.var_c435bf1af09a0686 = "we_necrotic_fan_north";
      break;
    case #"hash_22ce3b03c1e51a9c":
      var_50ae732bcc047b35.var_c435bf1af09a0686 = "we_necrotic_fan_east";
      break;
  }

  activateworldevent(var_50ae732bcc047b35.var_c435bf1af09a0686);
  var_50ae732bcc047b35 thread function_6eec6fd755f9d83d();
  var_50ae732bcc047b35.var_7209b234b5b93b6f = [];

  foreach(TALISMAN in level.var_dd5901c8d0def54b.var_fc6581781f302d0e) {
    if(TALISMAN.state != "active") {
      event = function_f0d740add0c6ce06(TALISMAN.location);

      if(event) {
        event += var_50ae732bcc047b35.vantagepoint;
        activateworldevent(event);
        var_50ae732bcc047b35.var_7209b234b5b93b6f[var_50ae732bcc047b35.var_7209b234b5b93b6f.size] = event;
      }
    }
  }

  var_73e88b737908f8b1 = var_50ae732bcc047b35 gettagorigin("j_spine1");

  foreach(player in level.players) {
    player utility::delaycall(3.75, &playlocalsound, #"hash_143da01944f80fa2");
  }

  wait 4.5;
  var_510a3de5b4e44169 = utility::getStructArray("nf_blocker", "targetname");
  var_ae34f8103d7a2dd2 = var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_db5242bb093c758 = var_ae34f8103d7a2dd2.var_8a9ddeb10b486034 / 2;
  var_f78cf900a2975c9e = var_50ae732bcc047b35.origin;
  var_e5fb1d6ddf4247fe = anglesToForward((0, vectortoyaw(var_50ae732bcc047b35.var_ebc162ef0f971703 - var_f78cf900a2975c9e), 0));

  var_53f1b2889be31408 = rotatepointaroundvector(anglestoup(var_50ae732bcc047b35.angles), var_e5fb1d6ddf4247fe, getdvarfloat(@ "hash_3d67bab831e4acc5", var_db5242bb093c758));
  var_27c1af808b3be121 = rotatepointaroundvector(anglestoup(var_50ae732bcc047b35.angles), var_e5fb1d6ddf4247fe, -1 * getdvarfloat(@ "hash_3d67bab831e4acc5", var_db5242bb093c758));
  var_50ae732bcc047b35 notify(#"hash_60aa5c4444ea13b", var_e5fb1d6ddf4247fe, var_53f1b2889be31408, var_27c1af808b3be121);

  var_601a117a58005cbf = 0;

  while(var_601a117a58005cbf <= var_ae34f8103d7a2dd2.var_d4d9ac1d71b0f805) {
    wait var_ae34f8103d7a2dd2.var_f2f81c951c3ddcf6;
    var_9e9936e557158bbd = getplayersandaiarrayinradius(var_f78cf900a2975c9e, getdvarfloat(@ "hash_c3ef7658e8664077", var_ae34f8103d7a2dd2.var_65952bd5617f9e11));

    if(var_9e9936e557158bbd.size > 0) {
      foreach(var_191f5dc0a0e3c25e in var_9e9936e557158bbd) {
        if(var_191f5dc0a0e3c25e == var_50ae732bcc047b35 || !isalive(var_191f5dc0a0e3c25e)) {
          continue;
        }

        var_6aff71c0d612f760 = vectornormalize2(var_191f5dc0a0e3c25e.origin - var_f78cf900a2975c9e);
        var_b222458f074454e6 = vectortoyaw(var_e5fb1d6ddf4247fe);
        var_775169ed2b67dfde = vectortoyaw(var_6aff71c0d612f760);

        if(abs(angleclamp180(var_b222458f074454e6 - var_775169ed2b67dfde)) > var_db5242bb093c758) {
          continue;
        }

        if(isPlayer(var_191f5dc0a0e3c25e) && function_9125d4e249b90d8f(var_191f5dc0a0e3c25e, var_510a3de5b4e44169, var_73e88b737908f8b1, var_50ae732bcc047b35)) {
          continue;
        }

        if(isPlayer(var_191f5dc0a0e3c25e) && !var_191f5dc0a0e3c25e.var_f468cf5c9e75db1) {
          var_191f5dc0a0e3c25e thread damage_effects::enableburnfxfortime(var_51283d41fa0e955f);
          var_7c58356b77ac7472 = getdvarfloat(@ "hash_7109185b65698776", var_ae34f8103d7a2dd2.var_3f022991a7d560b5);

          if(!var_191f5dc0a0e3c25e effect_slow::function_c1be3c9f2d0b92d2("necrotic_fan_slow")) {
            var_191f5dc0a0e3c25e effect_slow::slow("necrotic_fan_slow", var_ae34f8103d7a2dd2.var_33d414de31953061, var_ae34f8103d7a2dd2.var_f2f81c951c3ddcf6 + 0.1, var_50ae732bcc047b35);
          }
        } else if(isai(var_191f5dc0a0e3c25e) && var_191f5dc0a0e3c25e.type == "zombie") {
          var_191f5dc0a0e3c25e callback::callback("burned");
          var_7c58356b77ac7472 = function_fadf8488fad97088(var_ae34f8103d7a2dd2, var_191f5dc0a0e3c25e.aicategory, var_191f5dc0a0e3c25e.maxhealth);
        }

        if(!var_191f5dc0a0e3c25e.var_f468cf5c9e75db1) {
          var_50ae732bcc047b35.var_2a10eeffc2e8566e = 1;
          var_191f5dc0a0e3c25e dodamage(var_7c58356b77ac7472, var_191f5dc0a0e3c25e.origin, var_50ae732bcc047b35, var_50ae732bcc047b35, "MOD_EXPLOSIVE", undefined, "torso_upper");
          level callback::callback("on_hornet_boss_fan_out_vo", {
            #player: var_191f5dc0a0e3c25e
          });
          var_50ae732bcc047b35.var_2a10eeffc2e8566e = 0;
        }
      }
    }

    var_601a117a58005cbf += var_ae34f8103d7a2dd2.var_f2f81c951c3ddcf6;
  }

  deactivateworldevent(var_50ae732bcc047b35.var_c435bf1af09a0686);

  foreach(event in var_50ae732bcc047b35.var_7209b234b5b93b6f) {
    if(event) {
      deactivateworldevent(event);
    }
  }

  var_50ae732bcc047b35.var_7209b234b5b93b6f = [];
  var_50ae732bcc047b35.var_c435bf1af09a0686 = undefined;

  if(isalive(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"hash_ba51d59e22333057");
  }

  level.var_d93860aec3ce5714 = undefined;
  level notify(#"hash_ba51d59e22333057");

  foreach(player in level.players) {
    if(player effect_slow::function_c1be3c9f2d0b92d2("necrotic_fan_slow")) {
      player effect_slow::function_80a4bd13b5ba303a("necrotic_fan_slow");
    }
  }
}

function private function_6eec6fd755f9d83d() {
  self notify(#"hash_4a423b0e71eaf3ea");
  self endon(#"hash_4a423b0e71eaf3ea");
  self endon(#"hash_ba51d59e22333057");

  while(true) {
    TALISMAN = undefined;
    level waittill(#"hash_7748191fb2849b3b", TALISMAN);
    var_de91f80b68525157 = function_f0d740add0c6ce06(TALISMAN.location);

    if(var_de91f80b68525157) {
      foreach(event in self.var_7209b234b5b93b6f) {
        if(issubstr(event, var_de91f80b68525157)) {
          deactivateworldevent(event, 1);
          self.var_7209b234b5b93b6f = arrayremove(self.var_7209b234b5b93b6f, event);
          break;
        }
      }
    }
  }
}

function private function_f0d740add0c6ce06(loc) {
  event = undefined;

  switch (loc ?? "") {
    case #"hash_bf1a695c21e57fe4":
      event = "we_necrotic_fan_talisman_center_";
      break;
    case #"hash_4251cc3493f32059":
      event = "we_necrotic_fan_talisman_upper_left_";
      break;
    case #"hash_871f7094693eaeb6":
      event = "we_necrotic_fan_talisman_lower_left_";
      break;
    case #"hash_792e69ff38fa22f2":
      event = "we_necrotic_fan_talisman_lower_center_";
      break;
    case #"hash_1817f5d3fbe18d3a":
      event = "we_necrotic_fan_talisman_upper_right_";
      break;
    default:
      break;
  }

  return event;
}

function private function_fadf8488fad97088(var_ae34f8103d7a2dd2, aicategory, var_27e3db4454b3fcc4) {
  switch (aicategory) {
    case #"hash_84fcf5e68d7230b2":
      var_3a5935d846b2c9d1 = var_ae34f8103d7a2dd2.var_97245944ff32d5de;
      break;
    case #"hash_8c089e813083e510":
      var_3a5935d846b2c9d1 = var_ae34f8103d7a2dd2.var_4e984270e54d0112;
      break;
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      var_3a5935d846b2c9d1 = var_ae34f8103d7a2dd2.var_b951c324fc575266;
      break;
    default:
      return 0;
  }

  return var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1;
}

function function_7d6b05af39c385d2(taskid, params) {
  var_312dc2619151955d = gettime() - (self.var_51a3642a860acf96 ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_312dc2619151955d, 0, utility::function_4b74c15943231980(self.var_6932d5e78e1d3dbb), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_4f6dc6642e3076e0(taskid, params) {
  var_5430c5d883edabaf = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "necrotic_fan") {
      var_5430c5d883edabaf++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_5430c5d883edabaf, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_7538af7dce75742a() {
  devgui::function_9082edeb5db93280("<dev string:x97>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xae>", "<dev string:xbe>", &function_9c9fa27864da1eb9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xce>", "<dev string:xec>", &function_a47d16fa4aad0177);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x127>", &function_7d4183daba199900);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x144>", "<dev string:x164>", &function_d8c4ae71de8e83de);
  devgui::function_77df7fe7dd273e10();
}

function function_9c9fa27864da1eb9(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x184>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"hash_ba85921f8eab35e7");
  }
}

function function_7d4183daba199900(params) {
  if(isDefined(level.var_574304c411327c6e) && level.var_574304c411327c6e) {
    level.var_574304c411327c6e = 0;
    level notify(#"hash_68f6df8d7e2e06ef");
    return;
  }

  level.var_574304c411327c6e = 1;
  level thread function_3d8b6ffc3cf9f47d();
}

function function_3d8b6ffc3cf9f47d() {
  level endon(#"hash_68f6df8d7e2e06ef");
  var_510a3de5b4e44169 = utility::getStructArray("<dev string:x191>", "<dev string:x19c>");

  while(true) {
    foreach(blocker in var_510a3de5b4e44169) {
      sphere(blocker.origin, 20, (0, 1, 1), 0, 1);
      circle(blocker.origin, 225, (0, 0, 1), (0, 1, 1), 0, 1);
      print3d(blocker.origin + (0, 0, 30), blocker.script_noteworthy, (0, 1, 1), 1, 1, 1);
    }

    waitframe();
  }
}

function function_d8c4ae71de8e83de(params) {
  if(isDefined(level.var_1d6c0207e2d4373b) && level.var_1d6c0207e2d4373b) {
    level.var_1d6c0207e2d4373b = 0;
    level notify(#"hash_a79bac5979e730bb");
    return;
  }

  level.var_1d6c0207e2d4373b = 1;
  level thread function_2ee1cf44c763adc9();
}

function function_2ee1cf44c763adc9() {
  level endon(#"hash_a79bac5979e730bb");
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x184>");

  if(!isDefined(var_50ae732bcc047b35)) {
    return;
  }

  var_602da605170591d4 = var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    tagorigin = var_50ae732bcc047b35 gettagorigin("<dev string:x1a7>");
    tagangles = var_50ae732bcc047b35 gettagangles("<dev string:x1a7>");
    forwarddir = anglesToForward(tagangles);
    traceresult = trace::ray_trace(tagorigin, tagorigin + forwarddir * 10000, [var_50ae732bcc047b35], trace::create_default_contents(), 0, 1);
    groundpos = traceresult["<dev string:x1b4>"];
    var_63f7d50a2c260dd4 = getdvarfloat(@ "hash_70a1c9f63a549393", var_602da605170591d4.var_eccd3b983faf8f39);

    if(groundpos) {
      sphere(groundpos, 20, (1, 0.5, 0), 0, 1);
      circle(groundpos, var_63f7d50a2c260dd4, (0, 0, 1), (1, 0.5, 0), 0, 1);
      line(tagorigin, groundpos, (1, 0.5, 0), 1, 0, 1);
    }

    waitframe();
  }
}

function function_a47d16fa4aad0177(params) {
  level.var_c2b04403174fae74 = 1;
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x184>");

  if(isDefined(var_50ae732bcc047b35)) {
    while(true) {
      var_50ae732bcc047b35 waittill(#"hash_60aa5c4444ea13b", var_e5fb1d6ddf4247fe, var_f7f3137eddc2179, var_1265a8ac1e7ea65e);
      var_602da605170591d4 = var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
      line(var_50ae732bcc047b35.origin, var_50ae732bcc047b35.origin + var_e5fb1d6ddf4247fe * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), (1, 0, 0), 1, 0, 1000);
      line(var_50ae732bcc047b35.origin, var_50ae732bcc047b35.origin + var_f7f3137eddc2179 * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), (1, 0, 0), 1, 0, 1000);
      line(var_50ae732bcc047b35.origin, var_50ae732bcc047b35.origin + var_1265a8ac1e7ea65e * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), (1, 0, 0), 1, 0, 1000);
      line(var_50ae732bcc047b35.origin + var_f7f3137eddc2179 * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), var_50ae732bcc047b35.origin + var_e5fb1d6ddf4247fe * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), (1, 0, 0), 1, 0, 1000);
      line(var_50ae732bcc047b35.origin + var_1265a8ac1e7ea65e * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), var_50ae732bcc047b35.origin + var_e5fb1d6ddf4247fe * getdvarfloat(@ "hash_c3ef7658e8664077", var_602da605170591d4.var_65952bd5617f9e11), (1, 0, 0), 1, 0, 1000);
      circle((-24704, 42048, 16626), getdvarfloat(@ "hash_c919c634dd3ae10b", 1200), (0, 0, 1), (0, 0, 1), 0, 1000);
      sphere((-24704, 42048, 16626), 20, (0, 1, 0), 0, 1000);
      waitframe();
    }
  }
}

# /