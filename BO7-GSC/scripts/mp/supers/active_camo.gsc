/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\active_camo.gsc
*********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\anim\battlechatter;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\emp_debuff;
#using scripts\mp\gamelogic;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\points;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\weapon;
#using scripts\mp\utility\weapon_utility;

#namespace Active_Camo;

function private autoexec main() {
  level callback::add(#"register_super", &register);
  utility::registersharedfunc(#"player", #"hash_104a5cd5cbb639b6", &function_32ebebc1e0f4707f);
  utility::registersharedfunc(#"player", #"hash_64b07f4926bae8f8", &function_f16b8461b9bade83);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_active_camo"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  level callback::add(#"hash_2709fd1dd4cef88d", &function_743d80be69a25bc7);
  level callback::add(#"hash_9a164c4229e3bc49", &function_b3ef44fd26e51c0d);
  level callback::add(#"hash_eb54ccc016130a88", &function_6d7acbafb1f4d32d);
  level callback::add(#"on_ai_killed", &function_8fbc04fe84d49b51);
  level callback::add(#"on_ai_damaged", &function_b3ef44fd26e51c0d);
  supers_mp::function_48aaa60b2ce7b8a1("super_active_camo", &function_c070f3bb99a0ede8, &function_e552219968010c19, &begin_use, &function_19f42d9dba97596b, undefined, undefined, undefined);
  supers_mp::function_19492daedcf2689a("super_active_camo", &function_2fce8aef8488612);
}

function function_c070f3bb99a0ede8() {
  bundle = level.superglobals.staticsuperdata["super_active_camo"].bundle;

  if(!isDefined(self.var_6a2d9548aeda69ae)) {
    self.var_6a2d9548aeda69ae = [];
  }

  if(bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_active_camo", bundle.var_c7709714d768097c)) {
    self.var_6a2d9548aeda69ae["super_active_camo"] = 1;
    multiplier = bundle.var_47af9aa74b6be883 ?? 1.2;
    perk::giveperk("specialty_faster_field_upgrade");
    val::set("super_active_camo", "field_upgrade_recharge_mult", multiplier);
    return;
  }

  self.var_6a2d9548aeda69ae["super_active_camo"] = 0;
}

function function_e552219968010c19() {
  if(self.var_6a2d9548aeda69ae["super_active_camo"]) {
    val::reset("super_active_camo", "field_upgrade_recharge_mult");
    perk::removeperk("specialty_faster_field_upgrade");
  }

  self.var_6a2d9548aeda69ae["super_active_camo"] = undefined;
}

function private function_6a5cd5a0fb010fce() {
  self endon(#"hash_604eb11f563c5bf2", #"death_or_disconnect");
  level waittill(#"game_ended");
  thread function_f5d52f2c3e0bf3db(1);
}

function function_2fce8aef8488612(superinfo) {
  bundle = level.superglobals.staticsuperdata["super_active_camo"].bundle;
  scale = 1;

  if(bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_active_camo", bundle.var_c7709714d768097c)) {
    scale = bundle.var_592aae594d6e1b5 ?? 1.2;
  }

  base_duration = supers_mp::function_b302d192481449e7(superinfo.staticdata);
  return base_duration * scale;
}

function begin_use() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  assert(isDefined(bundle), "<dev string:x24>");

  if(self isswimunderwater()) {
    return false;
  }

  var_a1f3e0b3ce53a221 = bundle.var_3d8262e6be67a7ab ?? 1;
  var_78c82ea8d2037230 = bundle.var_a2481b0e2896a117 ?? 1;
  var_fc30b08b867b255a = bundle.var_6f95717875953072 ?? 3;
  ai_interaction = bundle.var_a5bfeff3b38dc0ca ?? "DEFAULT";
  var_b3ae7e591a3b7d2d = bundle.var_9af6a5b4fe31acf3 ?? 0;
  var_25545bb817a1c59a = bundle.var_60b5a2fa042c3187;
  var_bfca32f96a3daa3b = bundle.var_5378a21c925164a8;
  var_8de908367f2fecd6 = bundle.var_1b78adb8dd9dea68;
  function_6862c8d92680e3ae();

  if(level.var_36218e71baa7e689) {
    self.var_c5ccf9dff3b5e393 = &function_b47d51259e60b8d3;
  }

  thread function_6a5cd5a0fb010fce();
  thread function_ad3bc63d853850df();
  thread function_eb2f31bf271ed564();
  thread function_2432194e1b447d68();

  if(getdvarint(@ "hash_cc8e8c275565e440", 0)) {
    superinfo = supers_mp::getcurrentsuper();
    self.var_8f921a7892e5cb69 = supers_mp::function_5edde74ac0c929eb(superinfo);
    thread function_d48827ed3a48eea0();
  }

  if(var_a1f3e0b3ce53a221) {
    thread function_8ce9d92657b64727();
  }

  if(function_bac15957de6d26a2()) {
    thread function_41177027c38191de(var_8de908367f2fecd6);
  }

  if(bundle.var_ed5f367cc994aae5) {
    thread function_165c31b0f507875d();
  }

  if(var_78c82ea8d2037230) {
    thread function_337b328286098985(var_fc30b08b867b255a);
  }

  if(ai_interaction != "DEFAULT") {
    function_ba4c630d6052f964(ai_interaction);
  }

  if(var_b3ae7e591a3b7d2d) {
    function_66ceeedaef99bfea(var_25545bb817a1c59a, var_bfca32f96a3daa3b);
  }

  self.var_aa721b8d968d2e13 = 1;

  if(bundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  self notify(#"hash_f1bd25189e98ed96");
  return true;
}

function private function_2432194e1b447d68() {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  superinfo = supers_mp::getcurrentsuper();
  usetime = supers_mp::function_5edde74ac0c929eb(superinfo);
  var_2d57d4db700af28b = bundle.var_e2e14e5cfd979f88 ?? 3;

  if(usetime > var_2d57d4db700af28b) {
    wait usetime - var_2d57d4db700af28b;
  }

  while(true) {
    if(!function_67f0dd3e49e8ae97()) {
      break;
    }

    var_c1b0780ae18afce2 = self getscriptablepartstate(#"active_camo_fx", 1, 1);

    if(var_c1b0780ae18afce2 == #"super_fx_on" || var_c1b0780ae18afce2 == #"hash_5e9a1b8839da3a02" || var_c1b0780ae18afce2 == #"hash_e40da302d03cdadb") {
      self playlocalsound("fup_active_camo_timer");
      wait 1;
      continue;
    }

    wait 0.1;
  }
}

function private function_d48827ed3a48eea0() {
  self notify("b37da16be8a5474a");
  self endon("b37da16be8a5474a");
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  lasttime = gettime();

  while(true) {
    now = gettime();
    delta = (now - lasttime) / 1000;
    lasttime = now;
    self.var_8f921a7892e5cb69 -= delta;

    if(self.var_8f921a7892e5cb69 <= 0) {
      break;
    }

    if(isbot(self)) {
      print3d(self.origin + (0, 0, 50), "<dev string:x7f>" + int(self.var_8f921a7892e5cb69 + 0.5) + "<dev string:x90>");
    } else {
      iprintln("<dev string:x92>" + int(self.var_8f921a7892e5cb69 + 0.5));
    }

    waitframe();
  }
}

function private cancel(params) {
  supers_mp::reducesuperusepercent(1);
}

function private function_bac15957de6d26a2() {
  return istrue(level.var_bb86f77304f193c4.var_446f982c7155c1d2);
}

function function_6862c8d92680e3ae() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  var_30633a8eb0d746d8 = bundle.var_3796bd866cc9f845 ?? 1;

  if(var_30633a8eb0d746d8) {
    self.var_6b6d5839aacb174f = 1;
  }

  function_32ebebc1e0f4707f();
  var_a717edd4e7230428 = utility::callsharedfunc(#"super_active_camo", #"hash_b2b55951020458be");

  if(var_a717edd4e7230428 > 0) {
    function_5283b0ef32b1db22(var_a717edd4e7230428);
  }

  battlechatter::broadcastnotify(self.origin, 1000, "react_player", "react_active_camo", {
    #var_282bf9970a98e27e: self.team, #otherent: self
  });
  superinfo = supers_mp::getcurrentsuper();
  var_d1bf0981f99cbe80 = superinfo.staticdata.objweapon;
  telemetry_mp::function_80a95f340a7c8f67(self, self, var_d1bf0981f99cbe80, 0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fa086db745e2c53e"][#"hash_29fb623c0b4dda71"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"super_active_camo", &function_bcfeb3fbb9188111);
  }
}

function private function_5283b0ef32b1db22(var_59e6ede4e32e730) {
  var_de0cb525019e8c6c = squad_utility::function_ed1cc36405244cd4(var_59e6ede4e32e730, 1);
  var_8cd00b37b3b44b4f = utility::callsharedfunc(#"super_active_camo", #"hash_5190df3c7627426b");
  var_39eae6f17e1b7c5f = utility::callsharedfunc(#"super_active_camo", #"hash_c3b7d7b4a25f05ea");

  if(getdvarint(@ "hash_743b598099215d82", 0)) {
    sphere(self.origin, var_59e6ede4e32e730, (1, 0, 0), 1, 150);
  }

  self setscriptablepartstate(#"hash_386f079457eb96fc", #"on", 0);

  foreach(target in var_de0cb525019e8c6c) {
    if(target.var_67802b153747d6a5) {
      target supers_mp::function_55f1ba3202014e0b(var_8cd00b37b3b44b4f);

      if(getdvarint(@ "hash_cc8e8c275565e440", 0)) {
        superinfo = target supers_mp::getcurrentsuper();
        usetime = target supers_mp::function_5edde74ac0c929eb(superinfo);
        target.var_8f921a7892e5cb69 = min(target.var_8f921a7892e5cb69 + var_8cd00b37b3b44b4f, usetime);
      }
    } else {
      target thread function_1b279b53b93dbf3e(var_8cd00b37b3b44b4f);
    }

    if(var_39eae6f17e1b7c5f) {
      thread points::doscoreevent(var_39eae6f17e1b7c5f);
    }
  }
}

function private function_1b279b53b93dbf3e(var_f0a96e725668d7fb) {
  assert(var_f0a96e725668d7fb, "<dev string:xaa>");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f1bd25189e98ed96");
  level endon(#"game_ended");
  function_32ebebc1e0f4707f();
  var_d62e4ed73c454b91 = function_e0e2a44af5b67161();

  if(var_d62e4ed73c454b91) {
    thread function_8ce9d92657b64727();
  }

  wait var_f0a96e725668d7fb;
  function_f16b8461b9bade83();
}

function function_32ebebc1e0f4707f() {
  self.var_6eeba5380f051b = 0;
  self.var_67802b153747d6a5 = 1;
  self function_8c4d092479c8d615(1);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"assisted_targeting"][#"applydisabled"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  function_ab8230d40e82bc8f(self);
  self function_16332a7775f10aa9();
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");

  if(!bundle.var_1dbc405142466e57) {
    perk::giveperk("specialty_no_target");
  }

  self sethidenameplate(1);
  self setperk("specialty_show_hidden_nameplate_to_allies", 1);
  function_c6af39470b9475ea(1);

  if(self.var_6b6d5839aacb174f) {
    perk::giveperk("specialty_coldblooded_and_hidden");
  }

  var_c1b0780ae18afce2 = self getscriptablepartstate(#"active_camo_fx", 1, 1);
  var_7a410fddc7930849 = !(var_c1b0780ae18afce2 == #"super_fx_on" || var_c1b0780ae18afce2 == #"hash_5e9a1b8839da3a02" || var_c1b0780ae18afce2 == #"hash_e40da302d03cdadb");

  if(var_7a410fddc7930849) {
    self setscriptablepartstate(#"active_camo_fx", #"super_fx_on", 0);
  }

  thread function_9900253908edb3c2();
}

function function_f16b8461b9bade83(immediate) {
  self function_8c4d092479c8d615(0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"assisted_targeting"][#"removedisabled"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  if(self.operatorcustomization.reactiveoperator) {
    self function_184d7ec010cfaa92(self.operatorcustomization.reactiveoperator);
  }

  self.var_67802b153747d6a5 = undefined;
  self.var_569f1dc25d9d7e03 = gettime();
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");

  if(!bundle.var_1dbc405142466e57) {
    perk::removeperk("specialty_no_target");
  }

  self sethidenameplate(0);
  self unsetperk("specialty_show_hidden_nameplate_to_allies", 1);
  function_c6af39470b9475ea(0);

  if(self.var_6b6d5839aacb174f) {
    perk::removeperk("specialty_coldblooded_and_hidden");
  }

  if(immediate) {
    self setscriptablepartstate(#"active_camo_fx", #"hash_e52313eafdd094b9", 0);
    return;
  }

  var_c1b0780ae18afce2 = self getscriptablepartstate(#"active_camo_fx", 1, 1);
  var_1aa82dbdaa4abbaa = var_c1b0780ae18afce2 == #"super_fx_on" || var_c1b0780ae18afce2 == #"hash_5e9a1b8839da3a02" || var_c1b0780ae18afce2 == #"hash_e40da302d03cdadb";

  if(var_1aa82dbdaa4abbaa) {
    self setscriptablepartstate(#"active_camo_fx", #"super_fx_deactivate", 0);
  }
}

function private function_9900253908edb3c2() {
  self notify("1f1c31d4d1d2b2be");
  self endon("1f1c31d4d1d2b2be");
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  var_56a00875ab14c9a7 = self playerads();

  while(true) {
    var_c1b0780ae18afce2 = self getscriptablepartstate(#"active_camo_fx", 1, 1);

    switch (var_c1b0780ae18afce2) {
      case #"super_fx_on":
        break;
      case #"hash_5e9a1b8839da3a02":
        var_66ccb1276b2142df = self playerads();

        if(!isDefined(var_56a00875ab14c9a7)) {
          var_56a00875ab14c9a7 = var_66ccb1276b2142df;
        }

        if(var_66ccb1276b2142df == 1 || var_66ccb1276b2142df > 0 && var_66ccb1276b2142df > var_56a00875ab14c9a7) {
          self setscriptablepartstate(#"active_camo_fx", #"hash_e40da302d03cdadb", 0);
        }

        var_56a00875ab14c9a7 = var_66ccb1276b2142df;
        break;
      case #"hash_e40da302d03cdadb":
        var_66ccb1276b2142df = self playerads();

        if(!isDefined(var_56a00875ab14c9a7)) {
          var_56a00875ab14c9a7 = var_66ccb1276b2142df;
        }

        if(var_66ccb1276b2142df == 0 || var_66ccb1276b2142df < 1 && var_66ccb1276b2142df < var_56a00875ab14c9a7) {
          self setscriptablepartstate(#"active_camo_fx", #"hash_5e9a1b8839da3a02", 0);
        }

        var_56a00875ab14c9a7 = var_66ccb1276b2142df;
        break;
      default:
        break;
    }

    waitframe();
  }
}

function function_19f42d9dba97596b(fromdeath, attacker) {
  thread function_f5d52f2c3e0bf3db(fromdeath);
}

function private function_b8b1a723e003da4c(var_8e9b9c1ab8815ab, duration) {
  self notify("67eadd670f94403b");
  self endon("67eadd670f94403b");
  assert(var_8e9b9c1ab8815ab >= 1);
  assert(duration > 0);
  self endon(#"death_or_disconnect");
  self endon(#"hash_604eb11f563c5bf2");
  var_3b5e5c7111df5291 = supers_mp::function_d46fc482bb0d0edd("super_active_camo");
  superinfo = supers_mp::getcurrentsuper(var_3b5e5c7111df5291);
  var_d7b80a5bef393fd5 = supers_mp::function_5edde74ac0c929eb(superinfo);
  decayfactor = var_8e9b9c1ab8815ab - 1;
  endtime = gettime() + duration * 1000;

  while(gettime() < endtime) {
    var_67b3c802f5e2e9e1 = decayfactor * level.framedurationseconds / var_d7b80a5bef393fd5;
    supers_mp::reducesuperusepercent(var_67b3c802f5e2e9e1, undefined, 1);
    waitframe();
  }
}

function function_8ce9d92657b64727() {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  var_d62e4ed73c454b91 = function_e0e2a44af5b67161();

  if(var_d62e4ed73c454b91) {
    var_8f880c5c4f1cb04b = utility::callsharedfunc(#"super_active_camo", #"hash_57df9ea72261e1db");

    if(var_8f880c5c4f1cb04b.duration) {
      while(true) {
        self waittill(#"weapon_fired");
        thread function_b8b1a723e003da4c(var_8f880c5c4f1cb04b.multiplier, var_8f880c5c4f1cb04b.duration);
      }
    } else {
      while(true) {
        self waittill(#"weapon_fired");
        thread function_f7731f9bdbb3bed(var_d62e4ed73c454b91);
      }
    }
  } else {
    self waittill(#"weapon_fired");
  }

  thread supers_mp::superusefinished();
}

function function_41177027c38191de(var_c0b5e908ee071aa5) {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  wait 3;

  while(true) {
    ais = getaiarrayinradius(self.origin, 36);

    if(ais.size) {
      var_35fef03117b93408 = 1;

      if(var_c0b5e908ee071aa5) {
        foreach(ai in ais) {
          if(!isDefined(ai)) {
            continue;
          }

          if(self isinexecutionattack() || damage_utility::function_7c59274be5208560(self.angles, ai.angles, var_c0b5e908ee071aa5)) {
            var_35fef03117b93408 = 0;
            break;
          }
        }
      }

      if(var_35fef03117b93408) {
        break;
      }
    }

    wait 1;
  }

  thread supers_mp::superusefinished();
}

function function_165c31b0f507875d() {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  self waittill(#"hash_b104d266cdc3b33b");
  thread supers_mp::superusefinished();
}

function private function_ad3bc63d853850df() {
  self notify("e9eab500caef27ef");
  self endon("e9eab500caef27ef");
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  var_745e9ef5bd66b713 = bundle.var_3d8262e6be67a7ab ?? 1;
  var_33524f17f0172039 = bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_active_camo", bundle.var_e36b84555e7df1d3);
  var_8fc474220520edf = bundle.var_4ac884e4c46aa88b;
  buffertime = 10000;

  if(var_8fc474220520edf) {
    var_3f512896256a2098 = bundle.var_eed8524846d57f4f;
  } else {
    var_3f512896256a2098 = function_e0e2a44af5b67161();
  }

  while(true) {
    msg = utility::waittill_any_ents_return(self, "meatshield_attacker_start", self, "meatshield_victim_start", self, "execution_begin", self, "execution_begin_victim");

    if(var_745e9ef5bd66b713 && !var_33524f17f0172039 && !var_8fc474220520edf) {
      thread supers_mp::superusefinished();
      break;
    }

    if(msg == "meatshield_attacker_start") {
      thread function_f7731f9bdbb3bed(buffertime);
      self waittill(#"hash_4697db5cc98768c4", endstate);

      if(self isinexecutionattack()) {
        wait var_3f512896256a2098 + 3;
      } else {
        wait var_3f512896256a2098;
      }

      self notify(#"active_camo_stop_temporary_break");
      continue;
    }

    if(msg == "execution_begin") {
      thread function_f7731f9bdbb3bed(buffertime);
      utility::waittill_notify_or_timeout("execution_stopped", 3);
      wait var_3f512896256a2098;
      self notify(#"active_camo_stop_temporary_break");
      continue;
    }

    thread supers_mp::superusefinished();
    break;
  }
}

function function_eb2f31bf271ed564() {
  self endon(#"hash_604eb11f563c5bf2", #"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"execution_begin");
    superinfo = supers_mp::getcurrentsuper();
    var_d1bf0981f99cbe80 = superinfo.staticdata.objweapon;
    thread gamelogic_mp::threadedsetweaponstatbyname(var_d1bf0981f99cbe80, 1, "special_hits");
  }
}

function function_337b328286098985(duration) {
  self endon(#"hash_604eb11f563c5bf2");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    utility::waittill_any("damage", "damage_armor");
    thread function_f7731f9bdbb3bed(duration);
  }
}

function function_f7731f9bdbb3bed(duration) {
  self notify("16b3b318c4e2c791");
  self endon("16b3b318c4e2c791");
  self endon(#"hash_604eb11f563c5bf2");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!self.var_6eeba5380f051b) {
    self.var_6eeba5380f051b = 1;
    function_f16b8461b9bade83();
  }

  utility::waittill_notify_or_timeout("active_camo_stop_temporary_break", duration);
  function_32ebebc1e0f4707f();
}

function function_f5d52f2c3e0bf3db(immediate) {
  self notify(#"hash_604eb11f563c5bf2");
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  thread function_5dab3c91717d9771(bundle);
  function_f16b8461b9bade83(immediate);
  superinfo = supers_mp::getcurrentsuper();
  var_d1bf0981f99cbe80 = superinfo.staticdata.objweapon;
  thread telemetry_mp::function_e097bffa2fd8f2a0(self, var_d1bf0981f99cbe80, 0, bundle.var_16907742cebc0315);
  function_c642554046607ca1();
  self.var_6b6d5839aacb174f = undefined;
  self.var_6eeba5380f051b = undefined;
  self.var_a0f61c58ecfd648b = undefined;
  self.empapplycallback = undefined;

  if(level.var_36218e71baa7e689) {
    self.var_c5ccf9dff3b5e393 = undefined;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fa086db745e2c53e"][#"hash_d428d7b9853a90d7"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"super_active_camo");
  }

  self.var_aa721b8d968d2e13 = undefined;
  self.activecamoendtime = gettime();

  if(bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_e0e2a44af5b67161() {
  var_d62e4ed73c454b91 = undefined;
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");

  if(bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_active_camo", bundle.var_e36b84555e7df1d3)) {
    var_d62e4ed73c454b91 = bundle.var_8ce6c6101063784 ?? 1;
  } else if(bundle.var_43aa91345a106558) {
    var_d62e4ed73c454b91 = bundle.var_43aa91345a106558;
  }

  return var_d62e4ed73c454b91;
}

function private function_ba4c630d6052f964(ai_interaction) {
  self.var_5564ebebb4cc0609 = ai_interaction;
  function_c6af39470b9475ea(1);
}

function private function_c642554046607ca1() {
  function_c6af39470b9475ea(0);
  self.var_5564ebebb4cc0609 = undefined;
}

function private function_c6af39470b9475ea(state) {
  if(!isDefined(self.var_5564ebebb4cc0609)) {
    return;
  }

  switch (self.var_5564ebebb4cc0609) {
    case #"hash_5bbf933722f00de3":
      ai::function_924749876ac28aae("super_active_camo", state);
      break;
    case #"hash_b0a1e0603517ece2":
      setstealthdisguised(self, state);
      break;
    default:
      break;
  }
}

function private function_66ceeedaef99bfea(var_836f808e45f21b3a, var_e464ac650648f13e) {
  emp_debuff::set_apply_emp_callback(&function_1de6986c69b59f9);
  emp_debuff::add_emp_ent(self);
  self.var_a0f61c58ecfd648b = var_836f808e45f21b3a;
  self.var_810d4d5a1c085fa5 = var_e464ac650648f13e;
}

function private function_b47d51259e60b8d3(data) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");

  if(bundle.var_50ca7b13add91330) {
    function_f5d52f2c3e0bf3db();
    return;
  }

  function_f16b8461b9bade83();
  thread function_99d0a1bf6dc47743();
}

function private function_1de6986c69b59f9(data) {
  function_f16b8461b9bade83();
  thread function_a4e2d155890ebc89();
}

function private function_99d0a1bf6dc47743() {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_810d4d5a1c085fa5)) {
    wait self.var_810d4d5a1c085fa5;
  } else {
    self waittill(#"emp_removed");
  }

  function_32ebebc1e0f4707f();
}

function private function_a4e2d155890ebc89() {
  self endon(#"hash_604eb11f563c5bf2");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_a0f61c58ecfd648b)) {
    wait self.var_a0f61c58ecfd648b;
  } else {
    self waittill(#"emp_removed");
  }

  function_32ebebc1e0f4707f();
}

function private function_bcfeb3fbb9188111() {
  thread equipment_utility::function_364a1a0e0c018518("super_active_camo", #"hash_bee0342dceb8fa9c");
  thread supers_mp::superusefinished();
}

function private function_5dab3c91717d9771(bundle) {
  self.var_59f5e3e01fdc2b1a = 1;
  graceperiod = bundle.var_16907742cebc0315;

  if(graceperiod) {
    utility::waittill_notify_or_timeout("death_or_disconnect", bundle.var_16907742cebc0315);
  } else {
    waitframe();
  }

  self.var_59f5e3e01fdc2b1a = undefined;
}

function private function_67f0dd3e49e8ae97() {
  return supers_mp::getcurrentsuperref() == "super_active_camo" && supers_mp::issuperinuse();
}

function private function_743d80be69a25bc7(params) {
  if(!self) {
    return;
  }

  if(!function_67f0dd3e49e8ae97() && !self.var_59f5e3e01fdc2b1a) {
    return;
  }

  objweapon = params.objweapon;

  if(!weapon_utility::isbulletweapon(objweapon) && !weapon::function_1344ad15d2d7bd21(objweapon)) {
    if(weapon::iskillstreakweapon(objweapon)) {
      return;
    }

    if(weapon_utility::function_c1972d0d01397a22(objweapon) || weapon_utility::function_186e07887b6bbeb1(objweapon)) {
      return;
    }

    isthrowingknife = weapon::function_e1a6c47f66c6de20(objweapon);

    if((weapon_utility::isgrenadeweapon(objweapon) || weapon_utility::isoffhandweapon(objweapon)) && !isthrowingknife) {
      return;
    }

    switch (params.meansofdeath) {
      case #"hash_19fbc34dda39832e":
      case #"hash_1b5395c651f95456":
      case #"hash_61e42661ac27b9f2":
      case #"hash_a5123f4d02745600":
        break;
      default:
        if(!isthrowingknife) {
          return;
        }

        break;
    }
  }

  self.modifiers["active_camo_kill"] = 1;
}

function private function_b3ef44fd26e51c0d(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_active_camo");

  if(isPlayer(self) && !bundle.var_4d9d21e37fd30386 || isagent(self) && !bundle.var_fe3b91d35abd7972) {
    return;
  }

  player = params.attacker ?? params.eattacker;
  meansofdeath = params.meansofdeath ?? params.smeansofdeath;
  var_4b6f186cb0736122 = meansofdeath == "MOD_MELEE" && (isPlayer(player) || isagent(player)) && player function_67f0dd3e49e8ae97();

  if(var_4b6f186cb0736122) {
    if(bundle.var_e36b84555e7df1d3 && player supers_mp::function_d45945781d29204a("super_active_camo", bundle.var_e36b84555e7df1d3)) {
      if(bundle.var_96d1af18d07fa8bd > 0) {
        player thread function_f7731f9bdbb3bed(bundle.var_96d1af18d07fa8bd);
      }

      return;
    }

    player thread supers_mp::superusefinished();
  }
}

function function_6d7acbafb1f4d32d(params) {
  if(!self.modifiers["active_camo_kill"]) {
    return;
  }

  function_b57c3fb941587ca5(params);
}

function function_8fbc04fe84d49b51(params) {
  player = params.einflictor;

  if(!isPlayer(player)) {
    return;
  }

  if(!player function_67f0dd3e49e8ae97() && !player.var_59f5e3e01fdc2b1a) {
    return;
  }

  player function_b57c3fb941587ca5(params);
}

function function_b57c3fb941587ca5(params) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_active_camo");
  eliminationscoreevent = bundle.eliminationscoreevent;

  if(eliminationscoreevent) {
    weapon = self getcurrentweapon();
    thread points::function_f8a0deb1a12da52e(eliminationscoreevent, weapon, bundle.lootid);
  }

  if(self.modifiers["backstab"] && params.smeansofdeath == "MOD_MELEE" || params.smeansofdeath == "MOD_EXECUTION" || params.smeansofdeath == "MOD_MEATSHIELD") {
    thread points::doscoreevent(#"camo_melee_kill");
  }
}