/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4478f81b31480314.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\content_manager.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_adb04aeb7ba103ef;

function private autoexec __init__system__() {
  system::register(#"hash_ce62f84363d95682", undefined, &__init__, &__main__);
}

function private __init__() {
  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  callback::add(#"player_spawned", &on_player_spawned);

  callback::add(#"player_spawned", &function_8f46949ce5d1fdc0);

  scriptable::scriptable_addnotifycallback("gumball_available", &scriptable_notify);
  scriptable::scriptable_addnotifycallback("ready_for_present", &scriptable_notify);
  scriptable::scriptable_addnotifycallback("gumball_closed_to_initial", &function_f44f6d2718717e85);
  content_manager::function_3209da123476142f("bgb", &function_16a85870b9a09a8b);
  content_manager::function_b22ad8ec92b40d3d("bgb", &content_manager::function_5d04e50a29a2142c, &function_d176889eb61b7c94, &function_95b01af0a0c71fd);
  level thread function_46f88a89aa314442();
}

function private __main__() {
  level.var_e0910c7bd4aab6fc = [];

  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  var_71d3d4fbec2146fa = level.gametypebundle.var_43039613a0bed209 ?? level.gamemodebundle.var_43039613a0bed209;
  level.var_acc09d0960bca0cc = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_5c5ba525d09831d4");
  level.var_e8ab6fe908f0124d = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_7b938b34a83d758a");
  level.var_c5ba997d23c10a7f = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_548a8dc5691beeb4");
  level.var_7d97f961e8f522d8 = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_1526eca7ef444d1f");
  level.var_d02bb732d5e022a1 = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_e8bce26f13bc228b");
  level.var_8fa1adc73c6dd067 = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_2fbb85fe6224020a");
  level.var_4947e9c773e6417d = getscriptbundlefieldvalue(var_71d3d4fbec2146fa, #"hash_44a7be166df4eb15");

  if(!isDefined(level.var_ce60e7e0143b25c8)) {
    level.var_ce60e7e0143b25c8 = &function_125a6162339940bb;
  }
}

function function_5805a592897cb161() {
  callback::remove(#"player_spawned", &function_8f46949ce5d1fdc0);
}

function private on_player_spawned(params) {
  if(!isDefined(self.var_de4b33922240637f)) {
    self.var_de4b33922240637f = -1;
  }
}

function private function_8f46949ce5d1fdc0(params) {
  thread setup_devgui();
}

function private function_16a85870b9a09a8b(instance) {
  spawn_points = instance.var_1d6cddfc47031bff["bgb_spawn"];

  foreach(point in spawn_points) {
    if(point content_manager::function_e0f0562adcd2c071()) {
      point function_9a3e81eb8357ad32(instance);
    }
  }

  level notify(#"hash_6c2e32696f03feea");
}

function scriptable_notify(param, param1, param2, param3) {
  param notify(param1);
}

function function_f44f6d2718717e85(param, param1, param2, param3) {
  param notify(param1);
  param.var_539dee4c827eb058 = 0;
  param.var_63b51af02d83e713 = undefined;
}

function function_46f88a89aa314442() {
  level endon(#"game_ended");
  waittillframeend();
  wait 1;
  var_62638af37653ded7 = utility::getStructArray("content_destination", "variantname");

  foreach(destination in var_62638af37653ded7) {
    level thread function_87db80cae32e52f6(destination);
  }
}

function function_87db80cae32e52f6(destination, str_currency) {
  foreach(location in destination.locations) {
    var_69703824883f69f1 = location.instances["bgb"];

    if(isDefined(var_69703824883f69f1)) {
      foreach(instance in var_69703824883f69f1.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function private setup_devgui() {
  self endon(#"disconnect");
  wait 2;
  var_85cc4ceee30acd7f = self.name;
  keys = getarraykeys(level.bgb);

  foreach(key in keys) {
    devgui::function_9082edeb5db93280("<dev string:x24>" + var_85cc4ceee30acd7f + "<dev string:x2c>");
    devgui::function_cd4e263c1f3018ae("<dev string:x36>" + key, "<dev string:x4e>" + key + "<dev string:x67>" + var_85cc4ceee30acd7f, &function_68434093887d0923);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_fececb89b4284d71() {
  for(;;) {
    var_e8148bd7dec4093b = getDvar("<dev string:x69>");

    if(getdvarint("<dev string:x87>") || "<dev string:xa7>" != var_e8148bd7dec4093b) {
      for(i = 0; i < level.players.size; i++) {
        level.players[i].var_71280c614e54bce2 = 0;
      }

      setDvar("<dev string:x87>", 0);
    }

    if("<dev string:xa7>" != var_e8148bd7dec4093b) {
      level.var_d979bbf830bdd905 = var_e8148bd7dec4093b;
      setDvar("<dev string:x69>", "<dev string:xa7>");
    }

    wait 0.5;
  }
}

function function_68434093887d0923(a_params) {
  var_66cc4d3d21a0ce0d = a_params[0];
  level.var_b188c2928a9d17e7 = var_66cc4d3d21a0ce0d;
}

function function_9a3e81eb8357ad32(instance, var_8594bb17a36c4d6f = "t10_zm_gobblegum_machine") {
  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  if(!arraycontains(level.var_e0910c7bd4aab6fc, self)) {
    level.var_e0910c7bd4aab6fc[level.var_e0910c7bd4aab6fc.size] = self;
  }

  self.str_scriptable = var_8594bb17a36c4d6f;
  self.var_31b963920e4331f3 = spawnscriptable(self.str_scriptable, self.origin, self.angles);
  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.var_31b963920e4331f3, "icon");
  self.script_currency = #"essence";
  self.script_cost = 100;
  self.var_31b963920e4331f3.interact = interaction::function_2558ae94964fd952(self.var_31b963920e4331f3, &function_56ba8b0281c28bd5);
  self.var_31b963920e4331f3.interact interaction::function_316e9b54139e4683(&function_9c5101ff52fa4cef);
  self.var_31b963920e4331f3 setscriptablepartstate("base", "initial");
  self.var_31b963920e4331f3.interact.var_f0002655f63dc881 = self;
  self.var_31b963920e4331f3 utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "bgb");
}

function function_56ba8b0281c28bd5(player) {
  if(player.interactions_disabled || player.var_e123173161bc9e58) {
    return;
  }

  if(player.var_cde87e02d2e3970f.size == 0) {
    return;
  }

  if(player isswitchingweapon() || player ismantling() || player isthrowinggrenade() || player israisingweapon() || player ismeleeing() || player isgestureplaying()) {
    return;
  }

  if(player.var_fd68d41f12eb9022) {
    return;
  }

  if(!isDefined(player bgb::function_c0286238eba807())) {
    return;
  }

  var_f0002655f63dc881 = self.var_f0002655f63dc881;

  if(isDefined(self.var_63b51af02d83e713) && player != self.var_63b51af02d83e713 || self.var_19556db4e22e4efa) {
    return;
  }

  var_26d93423a6e37631 = self getscriptablepartstate("base");

  switch (var_26d93423a6e37631) {
    case #"hash_b14f86766516d0c3":
      if(player.var_71280c614e54bce2 >= level.var_acc09d0960bca0cc || level.var_10c8ad612d031d9 && player.var_de4b33922240637f > 0) {
        self setscriptablepartstate("negative_audio", "on");
        return;
      }

      function_714b45076a2319e(player);
      break;
    case #"hash_3123f5a774aade9":
    case #"hash_1cb1e2c607f60618":
    case #"hash_2c277b088a153dec":
    case #"hash_4a67267e2cab032a":
    case #"hash_62b3109944be5630":
    case #"hash_7754b375c159604f":
    case #"hash_977761f42424beeb":
    case #"hash_9d5aa1842bca8131":
    case #"hash_a9a609492901edac":
    case #"hash_c767ca05cc91d57f":
    case #"hash_d415588a0add6a44":
    case #"hash_d747fa3ff1b78b29":
    case #"hash_f99e07b8cbd667d7":
    case #"hash_fc7191c2a71973cb":
      if(player bgb::function_494d09a33a97fefb(self.var_af4220017118ec4b)) {
        self setscriptablepartstate("negative_audio", "on");
        return;
      }

      function_55dd890484239b(player);
      break;
    case #"hash_1863e327e9ec881a":
      function_55dd890484239b(player);
      break;
  }
}

function private function_714b45076a2319e(player) {
  utility::callsharedfunc(#"hash_ce62f84363d95682", #"hash_aafc637a8f249873", player);
}

function private function_6f595807679236a(player) {
  var_f14f3d4ce5bae7cb = 0;
  var_4fb7ce6091228633 = 0;
  var_8cf5ff9f29be37c4 = 0;

  if(self.var_8c58cdcaa8138341) {
    if(isDefined(level.bgb[self.var_af4220017118ec4b])) {
      var_4fb7ce6091228633 = level.bgb[self.var_af4220017118ec4b].item_index;
    }

    self notify(#"user_grabbed_bgb");
    player notify(#"user_grabbed_bgb");
    player bgb::function_4818e19472b65502(self.var_af4220017118ec4b);
    var_f14f3d4ce5bae7cb = 1;
    player thread bgb::function_a5d37b16547199e4(self.var_af4220017118ec4b, 0);

    if(isDefined(level.var_965e84f77f31a256)) {
      player thread[[level.var_965e84f77f31a256]](self);
    } else {
      player thread function_3822cb875c743205(self);
    }

    function_71d78524ff5f16e2("close");
  } else {
    self notify(#"user_grabbed_bgb");
    player notify(#"user_grabbed_bgb");
    var_f14f3d4ce5bae7cb = 1;
    player thread bgb::function_a5d37b16547199e4("mr_peeks", 0);
    var_8cf5ff9f29be37c4 = 1;
    function_71d78524ff5f16e2("close");
  }

  self.var_871b76b970146df8 = 0;
  wait 3;
  function_71d78524ff5f16e2("initial");
  self.var_539dee4c827eb058 = 0;
  self.var_63b51af02d83e713 = undefined;
  self notify(#"hash_f5ce30e783dc7adc");
}

function private function_55dd890484239b(player) {
  var_f14f3d4ce5bae7cb = 0;
  var_4fb7ce6091228633 = 0;
  var_8cf5ff9f29be37c4 = 0;

  if(self.var_8c58cdcaa8138341) {
    if(isDefined(level.bgb[self.var_af4220017118ec4b])) {
      var_4fb7ce6091228633 = level.bgb[self.var_af4220017118ec4b].item_index;
    }

    self notify(#"user_grabbed_bgb");
    player notify(#"user_grabbed_bgb");
    player.var_94750b503029583c = 0;
    player notify(#"hash_3dad25c07d2f05d4");
    var_f14f3d4ce5bae7cb = 1;
    player thread bgb::function_a5d37b16547199e4(self.var_af4220017118ec4b, 0);
    function_71d78524ff5f16e2("close");
  } else {
    self notify(#"user_grabbed_bgb");
    player notify(#"user_grabbed_bgb");
    var_f14f3d4ce5bae7cb = 1;
    player thread bgb::function_a5d37b16547199e4("mr_peeks", 1);
    var_8cf5ff9f29be37c4 = 1;
    function_71d78524ff5f16e2("close");
  }

  if(isDefined(self)) {
    self.var_871b76b970146df8 = 0;
  }

  wait 3;

  if(isDefined(self)) {
    function_71d78524ff5f16e2("initial");
    self.var_539dee4c827eb058 = 0;
    self.var_63b51af02d83e713 = undefined;
    self notify(#"hash_f5ce30e783dc7adc");
  }
}

function private function_9c5101ff52fa4cef(usable, player) {
  bgb = usable.var_af4220017118ec4b;

  if(player.interactions_disabled || usable.var_19556db4e22e4efa || player.var_e123173161bc9e58 || player.var_fd68d41f12eb9022) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(player.var_cde87e02d2e3970f.size == 0) {
    obj = {
      #interactable: 0, #icon: level.var_4947e9c773e6417d, #aux_text: &"cp_zmb/bgb_machine_empty", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #type: "HINT_BUTTON"};
    return obj;
  }

  if(player ismantling() || player isthrowinggrenade() || player ismeleeing() || player isgestureplaying()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(usable.var_63b51af02d83e713) && player != usable.var_63b51af02d83e713) {
    obj = {
      #interactable: 0, #icon: level.var_4947e9c773e6417d, #aux_text: &"cp_zmb/bgb_machine_in_use", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #type: "HINT_BUTTON"};
    return obj;
  }

  if(usable.var_871b76b970146df8) {
    if(!usable.var_8c58cdcaa8138341) {
      bgb = level.gobblegums[getxhash("mr_peeks")];
      obj = {
        #icon: bgb.icon, #description: bgb.machineprompt, #title: bgb.name, #buttoncallout: &"cp_zmb/bgb_machine_take", #params: bgb.machineprompt, #string: bgb.machineprompt, #type: "HINT_BUTTON"};
      return obj;
    } else if(player bgb::function_494d09a33a97fefb(bgb)) {
      if(isDefined(player.var_48081f882523254d[bgb])) {
        var_1a5ca312de3c35df = player.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08;
        var_8746e07bf52b6830 = player.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b;
        var_a69066f372ada233 = var_1a5ca312de3c35df - var_8746e07bf52b6830;
      } else {
        var_a69066f372ada233 = 99;
      }

      bgb = level.gobblegums[getxhash(bgb)];

      if(isDefined(bgb)) {
        obj = {
          #var_8ecfcc016840d7d6: var_a69066f372ada233, #var_4773f066f6db60a8: 1, #interactable: 0, #icon: bgb.icon, #aux_text: &"cp_zmb/bgb_machine_dupe", #description: bgb.machineprompt, #title: bgb.name, #type: "HINT_BUTTON"};
      } else {
        obj = {
          #interactable: 0, #icon: level.var_4947e9c773e6417d, #aux_text: &"cp_zmb/bgb_machine_dupe", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #type: "HINT_BUTTON"};
      }

      return obj;
    } else {
      if(isDefined(player.var_48081f882523254d[bgb])) {
        var_1a5ca312de3c35df = player.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08;
        var_8746e07bf52b6830 = player.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b;
        var_a69066f372ada233 = var_1a5ca312de3c35df - var_8746e07bf52b6830;
      } else {
        var_a69066f372ada233 = 99;
      }

      bgb = level.gobblegums[getxhash(bgb)];
      obj = {
        #var_8ecfcc016840d7d6: var_a69066f372ada233, #var_4773f066f6db60a8: 1, #icon: bgb.icon, #description: bgb.machineprompt, #title: bgb.name, #buttoncallout: &"cp_zmb/bgb_machine_take", #params: bgb.machineprompt, #string: bgb.machineprompt, #type: "HINT_BUTTON"};
      return obj;
    }

    return;
  }

  if(player.var_71280c614e54bce2 < level.var_acc09d0960bca0cc && (!level.var_10c8ad612d031d9 || player.var_de4b33922240637f <= 0)) {
    if(isDefined(player bgb::function_c0286238eba807())) {
      obj = {
        #icon: level.var_4947e9c773e6417d, #buttoncallout: &"shared_hintstrings/use", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #params: [function_390979b4e3f992d5(player)], #string: &"cp_zmb/bgb_machine_available_free", #type: "HINT_BUTTON"};
      return obj;
    } else {
      obj = {
        #interactable: 0, #icon: level.var_4947e9c773e6417d, #aux_text: &"cp_zmb/bgb_machine_full", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #type: "HINT_BUTTON"};
      return obj;
    }

    return;
  }

  if(player.var_de4b33922240637f == -1) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  time_left = player.var_de4b33922240637f;
  obj = {
    #interactable: 0, #var_d3e5c3e8160e26e1: time_left, #var_776a268784e089af: &"cp_zmb/bgb_machine_cooldown_time", #icon: level.var_4947e9c773e6417d, #aux_text: &"cp_zmb/bgb_machine_cooldown", #description: &"cp_zmb/bgb_machine_available_free", #title: &"cp_zmb/bgb_machine_main_title", #type: "HINT_BUTTON"};
  return obj;
}

function function_390979b4e3f992d5(player, var_6cef968c18cb97fd) {
  utility::callsharedfunc(#"hash_ce62f84363d95682", #"hash_de9e76cf8acd3fb6", player, var_6cef968c18cb97fd);
}

function function_7a24f6084a281eac(player) {
  if(!player.var_3435b1427f82ce41.size) {
    player.var_3435b1427f82ce41 = arrayrandomize(player.var_cde87e02d2e3970f);

    foreach(bgb in player.var_b02f6e7abbbc8a84) {
      player.var_3435b1427f82ce41 = arrayremove(player.var_3435b1427f82ce41, bgb);
    }

    if(getdvarint(@ "hash_a7dd6191064a0709", 1) && !isDefined(player.var_7cf09ee6d08a8b07)) {
      player.var_7cf09ee6d08a8b07 = 1;

      if(player.var_cde87e02d2e3970f.size > 3) {
        for(x = 0; x < 3; x++) {
          if(player.var_3435b1427f82ce41.size > 1) {
            player.var_3435b1427f82ce41 = arrayremove(player.var_3435b1427f82ce41, player.var_cde87e02d2e3970f[x]);
          }
        }
      }
    }
  }

  if(!player.var_3435b1427f82ce41.size) {
    self.var_af4220017118ec4b = undefined;
    return 0;
  }

  self.var_af4220017118ec4b = player.var_3435b1427f82ce41[0];

  if(isDefined(level.var_b188c2928a9d17e7)) {
    self.var_af4220017118ec4b = level.var_b188c2928a9d17e7;
    level.var_b188c2928a9d17e7 = undefined;
  } else {
    player.var_3435b1427f82ce41[0] = undefined;
    function_cdc669dbc8ea2101(player.var_3435b1427f82ce41);
  }

  return player bgb::function_e2d5ed5687ea5bc2(self.var_af4220017118ec4b);
}

function function_64152131be4eef88() {
  self endon(#"zbarrier_state_change");
}

function function_b32048942327c664() {
  self setscriptablepartstate("base", "initial");
}

function function_63033d42fc9d6e91() {
  self endon(#"zbarrier_state_change", #"death");
  self.var_19556db4e22e4efa = 1;
  bgb = self.var_af4220017118ec4b;

  if(!isDefined(level.bgb[bgb])) {
    self.var_8c58cdcaa8138341 = 0;
  }

  state = "opening";

  if(!self.var_8c58cdcaa8138341) {
    self setscriptablepartstate("base", "present_white");
  } else {
    switch (level.bgb[bgb].rarity) {
      case #"hash_c81e81c97be2c6a8":
        switch (level.bgb[bgb].var_882452eafdaa1626) {
          case #"hash_d9a7b65f9477385c":
            self setscriptablepartstate("base", "present_purple_swirl");
            break;
          case #"hash_a77aa76e7d308f7f":
            self setscriptablepartstate("base", "present_purple_speck");
            break;
          case #"hash_4f89286e3448ad44":
          case #"hash_d80a36cf43c842b8":
            self setscriptablepartstate("base", "present_purple");
            break;
          default:
            self setscriptablepartstate("base", "present_purple");
            break;
        }

        break;
      case #"hash_9f79c9fc1aa660aa":
        switch (level.bgb[bgb].var_882452eafdaa1626) {
          case #"hash_d9a7b65f9477385c":
            self setscriptablepartstate("base", "present_orange_swirl");
            break;
          case #"hash_a77aa76e7d308f7f":
            self setscriptablepartstate("base", "present_orange_speck");
            break;
          case #"hash_4f89286e3448ad44":
          case #"hash_d80a36cf43c842b8":
            self setscriptablepartstate("base", "present_orange");
            break;
          default:
            self setscriptablepartstate("base", "present_orange");
            break;
        }

        break;
      case #"hash_ca3e413b1500d035":
        switch (level.bgb[bgb].var_882452eafdaa1626) {
          case #"hash_d9a7b65f9477385c":
            self setscriptablepartstate("base", "present_red_swirl");
            break;
          case #"hash_a77aa76e7d308f7f":
            self setscriptablepartstate("base", "present_red_speck");
            break;
          case #"hash_4f89286e3448ad44":
          case #"hash_d80a36cf43c842b8":
            self setscriptablepartstate("base", "present_red");
            break;
          default:
            self setscriptablepartstate("base", "present_red");
            break;
        }

        break;
      case #"hash_b8ce55e0f7e8f868":
        self setscriptablepartstate("base", "present_whimsical");
        break;
      default:
        switch (level.bgb[bgb].var_882452eafdaa1626) {
          case #"hash_d9a7b65f9477385c":
            self setscriptablepartstate("base", "present_blue_swirl");
            break;
          case #"hash_a77aa76e7d308f7f":
            self setscriptablepartstate("base", "present_blue_speck");
            break;
          case #"hash_4f89286e3448ad44":
          case #"hash_d80a36cf43c842b8":
            self setscriptablepartstate("base", "present_blue");
            break;
          default:
            self setscriptablepartstate("base", "present_blue");
            break;
        }

        break;
    }
  }

  self waittill(#"gumball_available");
  self.var_19556db4e22e4efa = undefined;
  wait 5.5;
  self.var_871b76b970146df8 = 0;

  if(!self.var_8c58cdcaa8138341) {
    self setscriptablepartstate("base", "close_to_initial_white");
    return;
  }

  switch (level.bgb[bgb].rarity) {
    case #"hash_c81e81c97be2c6a8":
      switch (level.bgb[bgb].var_882452eafdaa1626) {
        case #"hash_d9a7b65f9477385c":
          self setscriptablepartstate("base", "close_to_initial_purple_swirl");
          break;
        case #"hash_a77aa76e7d308f7f":
          self setscriptablepartstate("base", "close_to_initial_purple_speck");
          break;
        case #"hash_4f89286e3448ad44":
        case #"hash_d80a36cf43c842b8":
          self setscriptablepartstate("base", "close_to_initial_purple");
          break;
        default:
          self setscriptablepartstate("base", "close_to_initial_purple");
          break;
      }

      break;
    case #"hash_9f79c9fc1aa660aa":
      switch (level.bgb[bgb].var_882452eafdaa1626) {
        case #"hash_d9a7b65f9477385c":
          self setscriptablepartstate("base", "close_to_initial_orange_swirl");
          break;
        case #"hash_a77aa76e7d308f7f":
          self setscriptablepartstate("base", "close_to_initial_orange_speck");
          break;
        case #"hash_4f89286e3448ad44":
        case #"hash_d80a36cf43c842b8":
          self setscriptablepartstate("base", "close_to_initial_orange");
          break;
        default:
          self setscriptablepartstate("base", "close_to_initial_orange");
          break;
      }

      break;
    case #"hash_ca3e413b1500d035":
      switch (level.bgb[bgb].var_882452eafdaa1626) {
        case #"hash_d9a7b65f9477385c":
          self setscriptablepartstate("base", "close_to_initial_red_swirl");
          break;
        case #"hash_a77aa76e7d308f7f":
          self setscriptablepartstate("base", "close_to_initial_red_speck");
          break;
        case #"hash_4f89286e3448ad44":
        case #"hash_d80a36cf43c842b8":
          self setscriptablepartstate("base", "close_to_initial_red");
          break;
        default:
          self setscriptablepartstate("base", "close_to_initial_red");
          break;
      }

      break;
    case #"hash_b8ce55e0f7e8f868":
      self setscriptablepartstate("base", "close_to_initial_whimsical");
      break;
    default:
      switch (level.bgb[bgb].var_882452eafdaa1626) {
        case #"hash_d9a7b65f9477385c":
          self setscriptablepartstate("base", "close_to_initial_blue_swirl");
          break;
        case #"hash_a77aa76e7d308f7f":
          self setscriptablepartstate("base", "close_to_initial_blue_speck");
          break;
        case #"hash_4f89286e3448ad44":
        case #"hash_d80a36cf43c842b8":
          self setscriptablepartstate("base", "close_to_initial_blue");
          break;
        default:
          self setscriptablepartstate("base", "close_to_initial_blue");
          break;
      }

      break;
  }
}

function function_36bdfdbc5c7ec1e5() {
  self endon(#"zbarrier_state_change");
  self setscriptablepartstate("base", "close");
  self notify(#"closed");
}

function function_977da7c1f984abe8() {
  self endon(#"zbarrier_state_change");
  self setscriptablepartstate("base", "close_to_initial");
  self notify(#"closed");
}

function function_3824d5732f51569b() {
  curr_state = function_bbee93192f299296();

  if(curr_state == "open" || curr_state == "close") {
    return true;
  }

  return false;
}

function function_bbee93192f299296() {
  return self.state;
}

function function_71d78524ff5f16e2(state) {
  self notify(#"zbarrier_state_change");
  self[[level.var_ce60e7e0143b25c8]](state);
}

function function_125a6162339940bb(state) {
  switch (state) {
    case #"hash_af80d61e7df698bb":
      thread function_64152131be4eef88();
      self.state = "away";
      break;
    case #"hash_b14f86766516d0c3":
      thread function_b32048942327c664();
      self.var_19556db4e22e4efa = undefined;
      self.state = "initial";
      break;
    case #"hash_d747fa3ff1b78b29":
      thread function_63033d42fc9d6e91();
      self.state = "open";
      break;
    case #"hash_a140edb8b517af03":
      thread function_36bdfdbc5c7ec1e5();
      self.state = "close";
      break;
    case #"hash_dba20d385d8cc1f2":
      thread function_977da7c1f984abe8();
      self.state = "close_to_initial";
      break;
    default:
      if(isDefined(level.var_c4208348ddc14c9a)) {
        self[[level.var_c4208348ddc14c9a]](state);
      }

      break;
  }
}

function function_3822cb875c743205(machine) {}

function private function_ea63e627d34ee32e() {
  return level.var_df8540d653dfeb87 ?? 10;
}

function function_d678573c9dccd089() {
  self endon(#"disconnect");
  self endon(#"hash_ebc09e8558d2c7d7");
  var_f3f58290156b52c = function_ea63e627d34ee32e();
  self.var_de4b33922240637f = var_f3f58290156b52c;

  while(self.var_de4b33922240637f >= 0) {
    wait 1;
    self.var_de4b33922240637f--;
  }

  self.var_de4b33922240637f = -1;
  waitframe();
  self.var_71280c614e54bce2 = 0;
}

function function_d176889eb61b7c94(var_dbc63e0dd801ae66) {
  var_adb04aeb7ba103ef = var_dbc63e0dd801ae66.var_31b963920e4331f3;
  var_adb04aeb7ba103ef setscriptablepartstate("audio_jingle", "off");
  var_adb04aeb7ba103ef.var_19556db4e22e4efa = 1;
}

function function_95b01af0a0c71fd(var_dbc63e0dd801ae66) {
  var_adb04aeb7ba103ef = var_dbc63e0dd801ae66.var_31b963920e4331f3;
  var_adb04aeb7ba103ef setscriptablepartstate("audio_jingle", "wait");
  var_adb04aeb7ba103ef.var_19556db4e22e4efa = undefined;
}