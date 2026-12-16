/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59059092829384ef.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_dev.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using script_6276e85e5a96fa38;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using script_df8c162c8d4de02;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_4c3243270b64c634;

function autoexec main() {
  if(getdvarint(@ "hash_baacc159f5efc3fe", 0) == 1) {
    return;
  }

  init();
}

function private init() {
  level.var_f74ff5de0ea00e25 = {
    #var_6167179e423161ce: []
  };
  utility::registersharedfunc(#"game", #"hash_83813268d7766e3d", &function_5b289e5a2156fd70);
  utility::registersharedfunc(#"game", #"hash_5a923eb4a3810b51", &function_e7e1ea6b0592647);
  utility::registersharedfunc(#"game", #"hash_84c33c8492bdaec4", &function_5186c3ae0b2287db);
  function_1fc136953f4c20f4();

  if(level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca.size > 0) {
    audio_utility::snd_transient_load("mp_gametype_gas_bomb_strikes");
  }

  debug_init();
}

function private function_1fc136953f4c20f4() {
  level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca = [];
  var_7390425f5437246e = getscriptbundlenames("gasbombstrike");

  foreach(bundlename in var_7390425f5437246e) {
    function_d74bcee5951f85e8(bundlename);
  }
}

function private function_d74bcee5951f85e8(bundlename) {
  bundle = getscriptbundle(bundlename);

  if(!isDefined(bundle)) {
    assert(isDefined(bundle));
    return;
  }

  level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca[bundlename] = bundle;

  if(bundle.var_43e7b2b66b23f989) {
    bundle.targetposition = undefined;
    level.var_f74ff5de0ea00e25.var_8fe0b7fd75012ab4 = 1;
  } else {
    assert(bundle.targetposition);
    var_b01bdf20834bca9a = utility::function_b73ecb08dfaa1bc5(bundle.targetposition);
    bundle.targetposition = var_b01bdf20834bca9a;
  }

  function_3124b9c169d202af(bundle.gassettings);
}

function private function_3124b9c169d202af(gassettings) {
  if(!isDefined(gassettings)) {
    return;
  }

  if(!isDefined(level.var_f74ff5de0ea00e25.gassettings)) {
    level.var_f74ff5de0ea00e25.gassettings = [];
  }

  var_7237854e3be197ca = level.var_f74ff5de0ea00e25.gassettings[gassettings];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_b86690372968e34a = getscriptbundle(gassettings);

  if(!isDefined(var_b86690372968e34a)) {
    return;
  }

  level.var_f74ff5de0ea00e25.gassettings[gassettings] = var_b86690372968e34a;
  utility::callsharedfunc(#"gas", #"hash_b1acc2201b601807", var_b86690372968e34a.gastype, var_b86690372968e34a, &function_7ff5c943a0cb7059, &function_1b5f6002ca7401f7, &function_f7ccdd5d10f4102a, &function_50b7421f885f5bf1);
}

function private function_5b289e5a2156fd70(var_b35aa375dee62cc2, startdelay = 0) {
  level endon(#"game_ended");

  if(startdelay > 0) {
    wait startdelay;
  }

  foreach(gasbombstrike in var_b35aa375dee62cc2) {
    wait gasbombstrike.var_e81a97730dd21e67;
    thread function_c56e1dec2729fca3(gasbombstrike);
  }

  if(!level.var_f74ff5de0ea00e25.var_8fe0b7fd75012ab4) {
    childthread function_d32e3aa7ece37237();
  }
}

function private function_d32e3aa7ece37237() {
  utility::waittill_notify_or_timeout("br_c130_left_bounds", 30);
  audio_utility::snd_transient_unload("mp_gametype_gas_bomb_strikes");
}

function private function_c56e1dec2729fca3(gasbombstrike) {
  level endon(#"game_ended");
  var_3a552db7a0f65d25 = level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca[gasbombstrike.var_a06740239ae5a7bb];

  if(!isDefined(var_3a552db7a0f65d25)) {
    assert(isDefined(var_3a552db7a0f65d25));
    return;
  }

  target = var_3a552db7a0f65d25.targetpoi != "" ? var_3a552db7a0f65d25.targetpoi : "generic_target";

  if(!function_63abd120838ffd79(target, var_3a552db7a0f65d25.var_ce11805354916987)) {
    function_5b040fda4752f753("Target " + target + " not valid.");
    return;
  }

  thread function_b57078e7050a3df8(var_3a552db7a0f65d25, var_3a552db7a0f65d25.targetposition);
  function_17901e42c60d4a5e(target);
}

function private function_5186c3ae0b2287db(var_a06740239ae5a7bb, targetposition) {
  assert(targetposition);
  var_3a552db7a0f65d25 = level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca[var_a06740239ae5a7bb];

  if(!isDefined(var_3a552db7a0f65d25)) {
    assert(isDefined(var_3a552db7a0f65d25));
    return;
  }

  thread function_b57078e7050a3df8(var_3a552db7a0f65d25, targetposition);
  function_17901e42c60d4a5e("generic_target");
}

function private function_63abd120838ffd79(target, var_ce11805354916987) {
  foreach(var_9e10e0a74ecc23ae in var_ce11805354916987) {
    switch (var_9e10e0a74ecc23ae.var_7079ec0e3e71ef2e) {
      case #"hash_e8be6a1a3cee7912":
        var_4cc39d3cd8cce4ff = br::function_71f55559ba3d9403();

        if(arraycontains(var_4cc39d3cd8cce4ff, target)) {
          return false;
        }

        break;
      default:
        function_5b040fda4752f753("ForbiddenTargetType not handled.");
        break;
    }
  }

  return true;
}

function private function_97110c46ac75c6f3(var_3a552db7a0f65d25, targetposition) {
  var_feb0c7b7d0af29d0 = spawnscriptable(var_3a552db7a0f65d25.var_edcf8a0f6ba8722f, targetposition);
  return var_feb0c7b7d0af29d0;
}

function private function_b57078e7050a3df8(var_3a552db7a0f65d25, targetposition) {
  level endon(#"game_ended");
  wait var_3a552db7a0f65d25.var_219a127a3fd56bae;
  var_feb0c7b7d0af29d0 = function_97110c46ac75c6f3(var_3a552db7a0f65d25, targetposition);
  var_feb0c7b7d0af29d0 setscriptablepartstate("Main", "Visible");
  wait var_3a552db7a0f65d25.explosiondelay;
  var_8c97ad4bc32fd489 = function_453bf2ad50310103(var_3a552db7a0f65d25, targetposition);
  var_8c97ad4bc32fd489.var_feb0c7b7d0af29d0 = var_feb0c7b7d0af29d0;
  level.var_f74ff5de0ea00e25.var_6167179e423161ce[level.var_f74ff5de0ea00e25.var_6167179e423161ce.size] = var_8c97ad4bc32fd489;
  var_8c97ad4bc32fd489 thread function_b27732c19987ff6d();
}

function private function_453bf2ad50310103(var_3a552db7a0f65d25, targetposition) {
  var_d82e98411c7d4fbe = (targetposition[0], targetposition[1], 0);
  vfxposition = targetposition;
  gassettings = level.var_f74ff5de0ea00e25.gassettings[var_3a552db7a0f65d25.gassettings];
  var_f7250d882605ca38 = gassettings.height + targetposition[2];
  params = {
    #var_67323b79f803c91b: vfxposition
  };
  trigger = utility::callsharedfunc(#"gas", #"hash_87b583f48f67914e", gassettings.gastype, var_d82e98411c7d4fbe, undefined, undefined, var_3a552db7a0f65d25.duration, 1, undefined, var_f7250d882605ca38, undefined, undefined, params);
  trigger.gastype = gassettings.gastype;
  return trigger;
}

function private function_7ff5c943a0cb7059(trigger) {}

function private function_1b5f6002ca7401f7(trigger) {}

function private function_f7ccdd5d10f4102a(trigger) {
  trigger function_bbb2fe6f43c64b57();

  if(bots_util::function_deef484b5b3a3977()) {
    function_c7fbe704c9b37cf7(trigger, trigger.origin, trigger.radius);
    trigger.navobstacle = function_8bf6c5fe849106c4(trigger.origin, (0, 0, 0), 10, trigger.radius, 10000);
  }
}

function private function_50b7421f885f5bf1(trigger) {
  trigger.var_feb0c7b7d0af29d0 freescriptable();
  trigger function_9a5b43c3e8b89ea7();
  level.var_f74ff5de0ea00e25.var_6167179e423161ce = arrayremove(level.var_f74ff5de0ea00e25.var_6167179e423161ce, trigger);

  if(bots_util::function_deef484b5b3a3977()) {
    function_966b709c4f1e30c4(trigger);
    destroynavobstacle(trigger.navobstacle);
  }
}

function private function_b27732c19987ff6d() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    wait 1;

    if(function_27b6b7a7be4c4b8e(self)) {
      function_a002154e873ad3ca(self);
      return;
    }
  }
}

function private function_27b6b7a7be4c4b8e(trigger) {
  if(level.br_circle_disabled) {
    return false;
  }

  var_6d5baab9981064b5 = trigger.radius;
  var_69e6105cdad13539 = trigger.origin;
  var_71101886dd605029 = br_circle_util::function_af7123cc5e0fb96c();
  circleradii = br_circle_util::function_1a92b7a87aa9aec6();

  foreach(circleorigin in var_71101886dd605029) {
    var_12c1c09b9bfc6d2e = vectorNormalize(var_69e6105cdad13539 - circleorigin);
    var_95b06468949c0589 = var_69e6105cdad13539 + var_12c1c09b9bfc6d2e * var_6d5baab9981064b5;
    var_9577befb0e6ce098 = br_circle_util::ispointinmulticircledanger(var_95b06468949c0589);

    if(var_9577befb0e6ce098) {
      return false;
    }
  }

  return true;
}

function private function_bbb2fe6f43c64b57() {
  self.var_baf50663916aa7ed = spawnquestcircle("bomb_gas_strike", self.origin[0], self.origin[1], self.radius, undefined);
  self.var_baf50663916aa7ed show();
}

function private function_9a5b43c3e8b89ea7() {
  self.var_baf50663916aa7ed hide();
}

function private function_17901e42c60d4a5e(target) {
  eventparams = ["target", target];
  dlog_recordevent("dlog_event_br_gas_bomb_strike", eventparams);
}

function private function_a002154e873ad3ca(trigger) {
  trigger utility::callsharedfunc(#"gas", #"hash_2feb1c5727d5d296");
}

function private function_e7e1ea6b0592647() {
  foreach(var_8c97ad4bc32fd489 in level.var_f74ff5de0ea00e25.var_6167179e423161ce) {
    function_a002154e873ad3ca(var_8c97ad4bc32fd489);
  }

  level.var_f74ff5de0ea00e25.var_6167179e423161ce = [];
}

function private function_5b040fda4752f753(message) {
  println("<dev string:x24>" + "<dev string:x26>" + "<dev string:x37>" + message);
}

function private debug_init() {
  function_d6bde015b923205f();
  br_dev::registerhandlecommand(&function_11d7b4eba66512a6);
}

function private function_d6bde015b923205f() {
  devgui::function_9082edeb5db93280("<dev string:x3a>" + "<dev string:x26>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3e>", "<dev string:x53>", &function_564f49e72e5abb53);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x3a>" + "<dev string:x26>" + "<dev string:x6d>");

  foreach(var_c0c5edb780be52c5, _ in level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca) {
    var_f98db4d039dd0194 = getxhashsourcename(var_c0c5edb780be52c5);
    var_54585f16599b440b = strtok(var_f98db4d039dd0194, "<dev string:x86>");
    assetname = var_54585f16599b440b.size > 1 ? var_54585f16599b440b[var_54585f16599b440b.size - 1] : var_f98db4d039dd0194;
    devgui::function_cd4e263c1f3018ae(assetname, "<dev string:x88>" + assetname, &function_4d81e2ef13de0498);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_564f49e72e5abb53(_) {
  function_e7e1ea6b0592647();
}

function private function_11d7b4eba66512a6(command, args) {
  if(command != "<dev string:xa0>") {
    return;
  }

  scriptbundlename = args[0];

  if(!scriptbundlename) {
    [scriptbundlename] = getscriptbundlenames("<dev string:xb7>");
  }

  function_8a364483adbaf3ff(scriptbundlename);
}

function private function_4d81e2ef13de0498(params) {
  function_8a364483adbaf3ff(params[0]);
}

function private function_8a364483adbaf3ff(scriptbundlename) {
  if(!isDefined(scriptbundlename)) {
    assert(isDefined(scriptbundlename));
    return;
  }

  var_61edb5d8bd9d1069 = isxhashasset(scriptbundlename) ? scriptbundlename : hashcat(%"hash_5c49ff7c65dae3c1", scriptbundlename);
  bundle = level.var_f74ff5de0ea00e25.var_3e3c6b0c245acaca[var_61edb5d8bd9d1069];

  if(!isDefined(bundle)) {
    assert(isDefined(bundle));
    return;
  }

  if(bundle.var_43e7b2b66b23f989) {
    var_7897675d55956f80 = player_utility::getplayerlookatpos(level.players[0]);

    if(!isDefined(var_7897675d55956f80)) {
      var_7897675d55956f80 = level.players[0].origin + anglesToForward(level.players[0] getplayerangles()) * 2500;
    }

    thread function_5186c3ae0b2287db(var_61edb5d8bd9d1069, var_7897675d55956f80);
    return;
  }

  var_3f0a7f6605f5a958 = {};
  var_3f0a7f6605f5a958.var_a06740239ae5a7bb = var_61edb5d8bd9d1069;
  thread function_c56e1dec2729fca3(var_3f0a7f6605f5a958);
}

# /