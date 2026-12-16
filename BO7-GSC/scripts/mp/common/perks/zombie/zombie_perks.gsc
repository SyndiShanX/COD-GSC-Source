/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\perks\zombie\zombie_perks.gsc
***********************************************************/

#using script_4f9ce8d249a99f4a;
#using script_762e73cd6088bff;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\hud_message;

#namespace zombie_perks;

function private autoexec __init__system__() {
  system::register(#"hash_e7a7d049d5f06935", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_a7f55ef03fd9e872();
}

function function_a7f55ef03fd9e872() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_wait("StartGameTypeCallbackFinished");
  level._custom_perks = [];
  level.var_f72357c3d3ad7cfe = [];
  level.var_c56bbb377ee1e7fc = [];
  var_21c674d734b113dd = 1;

  foreach(ref, bundle in level.perkbundles) {
    if(bundle.zombiesperk) {
      level.var_c56bbb377ee1e7fc[ref] = var_21c674d734b113dd;
      var_21c674d734b113dd++;
    }
  }

  level.var_38584fb485054e4a = 1;
  utility::registersharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", &has_perk);
  utility::registersharedfunc(#"hash_e7a7d049d5f06935", #"hash_899320e73bb1d103", &take_perk);
  utility::registersharedfunc(#"loot_perks", #"hash_ab5f9559e80fdb52", &grab_and_use_perk);
  utility::registersharedfunc(#"loot_perks", #"has_perk", &has_perk);
  utility::registersharedfunc(#"loot_perks", #"hash_d60bebeaed508539", &give_perk);
  callback::add(#"player_connect", &function_18c5267a1f451516);
  callback::add(#"player_spawned", &function_aed42007a478142e);
  callback::add(#"hash_8a9074faaf7b732f", &function_5441ece98cde9e43);
  callback::add(#"player_laststand", &function_cd88cb7d378be8d8);
  level function_a08d7c9af61a2dcc();
  level utility::flag_set("zombie_perks_init_complete");
}

function function_c1932de316c8f0be(var_e9ec61afae8854cc) {
  if(!isDefined(var_e9ec61afae8854cc)) {
    return;
  }

  assert(isDefined(var_e9ec61afae8854cc.str_perk), "<dev string:x24>");
  assert(isDefined(var_e9ec61afae8854cc.var_7c0c0569bf2695fb), "<dev string:x62>");
  assert(isDefined(var_e9ec61afae8854cc.str_name), "<dev string:xa3>");
  assert(isDefined(var_e9ec61afae8854cc.var_ed466fad37317edc), "<dev string:xe1>");
  assert(isDefined(var_e9ec61afae8854cc.var_1009baca629198b2), "<dev string:x126>");
  assert(isDefined(var_e9ec61afae8854cc.str_scriptable), "<dev string:x170>");
  assert(isDefined(var_e9ec61afae8854cc.var_b9ec0088c51d2977), "<dev string:x1b4>");
  str_perk = var_e9ec61afae8854cc.str_perk;
  function_e9e75691f2e27376(str_perk);

  if(!isDefined(level.var_d942db4d2fbe72cd)) {
    level.var_d942db4d2fbe72cd = [];
  }

  level._custom_perks[str_perk].cost = var_e9ec61afae8854cc.var_7c0c0569bf2695fb;
  level._custom_perks[str_perk].icon = var_e9ec61afae8854cc.var_361a58ca25894b56;
  level._custom_perks[str_perk].var_40c006971b30de7 = var_e9ec61afae8854cc.str_name;
  level._custom_perks[str_perk].var_3c6d488efb62f346 = var_e9ec61afae8854cc.var_ed466fad37317edc;
  level._custom_perks[str_perk].perk_bottle_weapon = var_e9ec61afae8854cc.var_1009baca629198b2;
  level._custom_perks[str_perk].str_scriptable = var_e9ec61afae8854cc.str_scriptable;
  level._custom_perks[str_perk].var_b9ec0088c51d2977 = var_e9ec61afae8854cc.var_b9ec0088c51d2977;
  level._custom_perks[str_perk].var_f0be533e42313bb4 = var_e9ec61afae8854cc.var_f0be533e42313bb4;
  level._custom_perks[str_perk].var_e3df6d7fa3297958 = var_e9ec61afae8854cc.var_e3df6d7fa3297958;
  level._custom_perks[str_perk].var_f318fc61c4702480 = var_e9ec61afae8854cc.var_f318fc61c4702480;
  level._custom_perks[str_perk].var_cccc48e069c50291 = var_e9ec61afae8854cc.var_83b32a19907da0e2;
  level._custom_perks[str_perk].var_efc845ce71126753 = var_e9ec61afae8854cc.var_efc845ce71126753;
  level._custom_perks[str_perk].var_1d1a3ad5cd2c2ea2 = var_e9ec61afae8854cc.var_1d1a3ad5cd2c2ea2;
  level._custom_perks[str_perk].var_86c9ab7f8a945b12 = var_e9ec61afae8854cc.var_86c9ab7f8a945b12;
  level.var_d942db4d2fbe72cd[level.var_d942db4d2fbe72cd.size] = str_perk;

  if(!isDefined(level.var_5a33ebad6fe41239)) {
    level.var_5a33ebad6fe41239 = [];
  }

  level.var_5a33ebad6fe41239 = arraycombineunique(level.var_5a33ebad6fe41239, [str_perk]);

  if(!isDefined(level.var_a9f48d085f4e545e)) {
    level.var_a9f48d085f4e545e = [];
  }
}

function function_4d7b4235bcf3f0de(str_perk, var_95541001c4600ddd, var_3edddfa4fd90f1f3) {
  assert(isDefined(str_perk), "<dev string:x1f7>");
  assert(isDefined(var_95541001c4600ddd), "<dev string:x232>");
  function_e9e75691f2e27376(str_perk);
  level._custom_perks[str_perk].var_4814a425403617fc = var_95541001c4600ddd;
  level._custom_perks[str_perk].var_ea841983b8ea39f6 = var_3edddfa4fd90f1f3;
}

function function_a01321e09bcca843(var_3896916a8df91e7, str_currency, var_fcb7626c79b3c98f, var_95541001c4600ddd, var_3edddfa4fd90f1f3, var_e3df6d7fa3297958, var_f318fc61c4702480) {
  utility::flag_wait("StartGameTypeCallbackFinished");
  assert(isarray(level.perkbundles), "<dev string:x27a>");
  perkbundle = level.perkbundles[var_3896916a8df91e7];
  var_cc3b8b2986475e0b = var_3896916a8df91e7;

  if(str_currency == #"essence") {
    str_name = perkbundle.name;
    var_ed466fad37317edc = perkbundle.description;
  } else {
    str_name = perkbundle.var_4f05ecd6a02ee78c;
    var_ed466fad37317edc = perkbundle.var_4f05ecd6a02ee78c;
  }

  var_105ea7ecea7528fb = perkbundle.var_ccd5d2ff97067631 ?? undefined;
  var_50421cf2ff40617a = var_fcb7626c79b3c98f ?? perkbundle.var_1562b134ce48852e;
  var_5624a876249a6137 = var_e3df6d7fa3297958 ?? 1;
  var_16105cfc620b99b9 = perkbundle.var_8cded1959bcc76fd ?? undefined;
  var_e9ec61afae8854cc = {
    #var_86c9ab7f8a945b12: perkbundle.var_667beab25a3a0de2, #var_1d1a3ad5cd2c2ea2: var_16105cfc620b99b9, #var_efc845ce71126753: perkbundle.var_e77b4be2fc4d857f, #var_83b32a19907da0e2: perkbundle.var_4f05ecd6a02ee78c, #var_f318fc61c4702480: var_f318fc61c4702480, #var_e3df6d7fa3297958: var_5624a876249a6137, #var_f0be533e42313bb4: var_105ea7ecea7528fb, #var_b9ec0088c51d2977: var_cc3b8b2986475e0b, #str_scriptable: perkbundle.var_1677a2204cef6d98, #var_1009baca629198b2: perkbundle.var_1a348a17b394fca6, #var_ed466fad37317edc: var_ed466fad37317edc, #str_name: str_name, #var_7c0c0569bf2695fb: var_50421cf2ff40617a, #var_361a58ca25894b56: perkbundle.var_69153ceadb17e6a3, #var_a21f9b61147c35b6: perkbundle.var_cc0131d8a5bbd88e, #str_perk: var_cc3b8b2986475e0b
  };
  function_c1932de316c8f0be(var_e9ec61afae8854cc);
  function_4d7b4235bcf3f0de(var_cc3b8b2986475e0b, var_95541001c4600ddd, var_3edddfa4fd90f1f3);
}

function function_e9e75691f2e27376(str_perk) {
  if(!isDefined(level._custom_perks)) {
    level._custom_perks = [];
  }

  if(!isDefined(level._custom_perks[str_perk])) {
    level._custom_perks[str_perk] = spawnStruct();
  }
}

function function_18c5267a1f451516(params) {
  self.perks_active = [];
  self.var_a0c63f8db21c605b = [];
  self.var_f1650ed763b03141 = [];
  self.var_95fc78a1af2f14a7 = 0;

  if(!level.var_c86b662f976464a8) {
    return;
  }

  j = 0;
}

function function_aed42007a478142e(params) {
  if(level._custom_perks.size && !level.var_8b23fc741f60f3bd) {
    self endon(#"death");
    var_85cc4ceee30acd7f = self.name;
    keys = getarraykeys(level._custom_perks);

    foreach(key in keys) {
      devgui::function_9082edeb5db93280("<dev string:x2b4>" + var_85cc4ceee30acd7f + "<dev string:x2c1>");
      devgui::function_cd4e263c1f3018ae("<dev string:x2c3>" + key, "<dev string:x2ce>" + key + "<dev string:x2df>" + var_85cc4ceee30acd7f, &function_c9ff6c3f481972e8);
      devgui::function_cd4e263c1f3018ae("<dev string:x2e1>" + key, "<dev string:x2f2>" + key + "<dev string:x2df>" + var_85cc4ceee30acd7f, &function_ae286557a70cd886);
      devgui::function_cd4e263c1f3018ae("<dev string:x309>" + key, "<dev string:x314>" + key + "<dev string:x2df>" + var_85cc4ceee30acd7f, &function_e512b612c0e6ee6e);
      devgui::function_77df7fe7dd273e10();
    }

    devgui::function_9082edeb5db93280("<dev string:x2b4>" + var_85cc4ceee30acd7f + "<dev string:x2c1>");
    devgui::function_cd4e263c1f3018ae("<dev string:x325>", "<dev string:x33e>" + var_85cc4ceee30acd7f + "<dev string:x2df>", &function_5388c0b3dbbbc79d);
    devgui::function_cd4e263c1f3018ae("<dev string:x354>", "<dev string:x36d>" + var_85cc4ceee30acd7f + "<dev string:x2df>", &function_37e0f84be7459e57);
    devgui::function_77df7fe7dd273e10();
  }

  if(isDefined(self.var_435e0d69c85c6949)) {
    foreach(perk in self.var_435e0d69c85c6949) {
      give_perk(perk, 0, 0, undefined);
    }
  }
}

function give_perk(perk, bought, var_b12dc3d14c271171, var_27055d4be790cd0, var_29fe363039e606b6, var_5c8570ddc560d981 = 0, var_ad7aa2ec7be31bb4 = 0) {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  if(!val::get("allow_zm_perks")) {
    return;
  }

  if(perk == "specialty_random") {
    self playlocalsound(#"hash_24f1f16447d642b2");
    function_ab9b4123275d6153(undefined, 1, var_5c8570ddc560d981);
    return;
  }

  if(!isDefined(self.var_468836e5e67e15b4)) {
    self.var_468836e5e67e15b4 = 0;
  }

  self.var_468836e5e67e15b4++;
  self.var_298fe7dcdb17fe4f[perk] = 1;

  if(bought) {
    if(!isDefined(self.var_9617244d7b4c2ae0)) {
      self.var_9617244d7b4c2ae0 = [];
    }

    self.var_9617244d7b4c2ae0[perk] = 1;
    self notify(#"perk_bought", perk);

    if(!isDefined(level.var_caafd14b9b13924)) {
      level.var_caafd14b9b13924 = 0;
    }

    level.var_caafd14b9b13924 += 1;
    level.var_caafd14b9b13924 = clamp(level.var_caafd14b9b13924, 0, 75);
  }

  var_f318fc61c4702480 = isDefined(level._custom_perks[perk]) && level._custom_perks[perk].var_f318fc61c4702480;
  self setperk(perk, var_f318fc61c4702480);

  if(isDefined(level._custom_perks[perk]) && isDefined(level._custom_perks[perk].var_4814a425403617fc)) {
    self thread[[level._custom_perks[perk].var_4814a425403617fc]]();
  }

  if(!isDefined(self.perks_active)) {
    self.perks_active = [];
  }

  if(perk == "specialty_quickrevive") {
    arrayinsert(self.perks_active, perk, 0);
  } else if(perk == "specialty_w_mod") {
    if(self.perks_active.size > 0 && self.perks_active[0] == "specialty_quickrevive") {
      arrayinsert(self.perks_active, perk, 1);
    } else {
      arrayinsert(self.perks_active, perk, 0);
    }
  } else if(var_27055d4be790cd0) {
    arrayinsert(self.perks_active, perk, var_27055d4be790cd0);
  } else {
    self.perks_active[self.perks_active.size] = perk;
  }

  if(var_29fe363039e606b6) {
    if(!isDefined(self.var_435e0d69c85c6949)) {
      self.var_435e0d69c85c6949 = [];
    }

    self.var_435e0d69c85c6949[self.var_435e0d69c85c6949.size] = perk;
  }

  if(level.var_d387a7914df3c24a.var_89fa68db4cdb1044) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_6843c64da905f4f8", perk, bought, var_5c8570ddc560d981, var_ad7aa2ec7be31bb4);
  }

  function_c11ba4bb3d0a676b();
  self notify(#"perk_acquired");
  params = spawnStruct();
  params.var_ffc1674def575bfa = perk;
  params.bought = bought;
  params.var_b12dc3d14c271171 = var_b12dc3d14c271171;
  callback::callback("zm_perk_obtained", params);

  if(level.var_38584fb485054e4a && self.var_468836e5e67e15b4 <= 3) {
    thread function_92b3c546a3829338(perk);
    return;
  }

  thread perk_think(perk);
}

function perk_think(perk) {
  self endon(#"disconnect");
  var_127234c5fdc9f8ae = perk + "_stop";
  result = utility::waittill_any_return("fake_death", "death", var_127234c5fdc9f8ae);
  var_f318fc61c4702480 = isDefined(level._custom_perks[perk]) && level._custom_perks[perk].var_f318fc61c4702480;
  self unsetperk(perk, var_f318fc61c4702480);
  self.var_468836e5e67e15b4--;
  self.var_298fe7dcdb17fe4f[perk] = undefined;
  var_9e9e9082573c40e = [];

  for(i = 0; i < self.perks_active.size; i++) {
    if(perk == self.perks_active[i]) {
      continue;
    }

    var_9e9e9082573c40e[var_9e9e9082573c40e.size] = self.perks_active[i];
  }

  self.perks_active = var_9e9e9082573c40e;

  if(isDefined(level._custom_perks[perk]) && isDefined(level._custom_perks[perk].var_ea841983b8ea39f6)) {
    self thread[[level._custom_perks[perk].var_ea841983b8ea39f6]](0, var_127234c5fdc9f8ae, result, -1);
  }

  if(isDefined(level.var_aeb53133cc76c390)) {
    self[[level.var_aeb53133cc76c390]](perk);
  }

  self notify(#"extra_perk_lost");
  params = spawnStruct();
  params.var_ffc1674def575bfa = perk;
  callback::callback("zm_perk_lost", params);
  function_c11ba4bb3d0a676b(1);
}

function function_92b3c546a3829338(perk) {
  self endon(#"disconnect");
  var_127234c5fdc9f8ae = perk + "_stop";
  utility::waittill_any_return("fake_death", "death", var_127234c5fdc9f8ae);

  for(i = 0; function_e4c9e826f4da942(perk); i++) {
    self waittill(var_127234c5fdc9f8ae);
  }

  waitframe();
  var_f318fc61c4702480 = isDefined(level._custom_perks[perk]) && level._custom_perks[perk].var_f318fc61c4702480;
  self unsetperk(perk, var_f318fc61c4702480);
  self.var_468836e5e67e15b4--;
  self.var_298fe7dcdb17fe4f[perk] = undefined;
  var_9e9e9082573c40e = [];

  for(i = 0; i < self.perks_active.size; i++) {
    if(perk == self.perks_active[i]) {
      continue;
    }

    var_9e9e9082573c40e[var_9e9e9082573c40e.size] = self.perks_active[i];
  }

  self.perks_active = var_9e9e9082573c40e;
  function_c11ba4bb3d0a676b();

  if(isDefined(level._custom_perks[perk]) && isDefined(level._custom_perks[perk].var_ea841983b8ea39f6)) {
    self thread[[level._custom_perks[perk].var_ea841983b8ea39f6]](0, var_127234c5fdc9f8ae, -1);
  }

  if(isDefined(level.var_aeb53133cc76c390)) {
    self[[level.var_aeb53133cc76c390]](perk);
  }

  self notify(#"extra_perk_lost");
  params = spawnStruct();
  params.var_ffc1674def575bfa = perk;
  callback::callback("zm_perk_lost", params);
}

function has_perk(perkname) {
  if(!level.var_c86b662f976464a8) {
    return false;
  }

  perks = self.var_298fe7dcdb17fe4f;

  if(!isDefined(perks)) {
    return false;
  }

  if(isDefined(perks[perkname])) {
    return true;
  }

  return false;
}

function function_b8960d650787a048(perkname) {
  if(!isDefined(self.var_435e0d69c85c6949)) {
    return false;
  }

  if(arraycontains(self.var_435e0d69c85c6949, perkname)) {
    return true;
  }

  return false;
}

function function_ab9b4123275d6153(var_7ece0a0b1e5c66c0, var_7948bd2a3d3b3d6a = 0, var_5c8570ddc560d981 = 0, var_b50926e705af4828) {
  if(!val::get("allow_zm_perks")) {
    return;
  }

  valid_perks = function_9cd609120f472112();
  var_9e9e9082573c40e = function_dd0c371138c3ae0d();

  if(isarray(var_9e9e9082573c40e)) {
    valid_perks = arrayremove(valid_perks, var_9e9e9082573c40e);
  }

  if(isarray(var_7ece0a0b1e5c66c0)) {
    valid_perks = arrayremove(valid_perks, var_7ece0a0b1e5c66c0);
  }

  if(self.var_6443c12e658cfe2c.size > 0) {
    valid_perks = arrayremove(valid_perks, self.var_6443c12e658cfe2c);
  }

  var_b6154af149900248 = function_cda78d45986a51a0();

  if(level.var_d387a7914df3c24a.var_89fa68db4cdb1044) {
    var_b6154af149900248 = function_cda78d45986a51a0() || utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7ee66a2bab8c8efc");
  }

  if(var_b6154af149900248 && var_7948bd2a3d3b3d6a) {
    if(isarray(var_9e9e9082573c40e)) {
      var_abc75d0c8e6ac671 = function_dd0c371138c3ae0d();

      if(isDefined(self.var_435e0d69c85c6949)) {
        var_abc75d0c8e6ac671 = arrayremove(var_abc75d0c8e6ac671, self.var_435e0d69c85c6949);

        if(var_abc75d0c8e6ac671.size <= 0 || level.var_6891dd100da9df37 && level.var_6891dd100da9df37 != 1) {
          return;
        }
      }

      var_461e83a0b30e42e0 = function_383f9d29291d4771(var_abc75d0c8e6ac671);
      var_ecc3e21502b45e05 = level.var_c56bbb377ee1e7fc[var_461e83a0b30e42e0];

      if(isDefined(var_ecc3e21502b45e05)) {
        setomnvar("ui_last_drank_perk", var_ecc3e21502b45e05);
      }

      if(!isDefined(self.var_435e0d69c85c6949)) {
        self.var_435e0d69c85c6949 = [];
      }

      self.var_435e0d69c85c6949[self.var_435e0d69c85c6949.size] = var_461e83a0b30e42e0;

      if(isDefined(var_461e83a0b30e42e0)) {
        var_f152d0d5a4e86fc9 = [];

        if(has_perk("specialty_quickrevive") && var_461e83a0b30e42e0 != "specialty_quickrevive") {
          var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = "specialty_quickrevive";
        }

        var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = var_461e83a0b30e42e0;

        foreach(perk in self.perks_active) {
          if(perk != "specialty_quickrevive" && perk != var_461e83a0b30e42e0) {
            var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = perk;
          }
        }

        self.perks_active = var_f152d0d5a4e86fc9;
        function_c11ba4bb3d0a676b();

        if(!self.var_b81f9863e6afcd00) {
          self.var_b81f9863e6afcd00 = 1;
          thread hud_message::showsplash("sat_zm_permanent_perk", 0);
          gesture = level._custom_perks[var_461e83a0b30e42e0].perk_bottle_weapon ?? "cer_zm_vm_ges_001";
          thread function_13cc8b1c31dda8c4(gesture);
        } else {
          thread function_d0e24785e021e9ce(5);
        }

        callback::callback(#"hash_7432621eb6a7f04", {
          #perk: var_461e83a0b30e42e0
        });
      }
    }
  }

  if(level.var_d387a7914df3c24a.var_89fa68db4cdb1044) {
    var_b6154af149900248 = utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7ee66a2bab8c8efc");

    if(var_b6154af149900248) {
      return;
    }
  }

  var_7a862765f0952522 = function_383f9d29291d4771(valid_perks);

  if(isDefined(var_7a862765f0952522)) {
    gesture = level._custom_perks[var_7a862765f0952522].perk_bottle_weapon ?? "cer_zm_vm_ges_001";
    thread function_13cc8b1c31dda8c4(gesture);
    give_perk(var_7a862765f0952522, var_b50926e705af4828, 1, undefined, undefined, var_5c8570ddc560d981);

    if(level.var_6891dd100da9df37 && var_7948bd2a3d3b3d6a && var_b50926e705af4828) {
      var_ecc3e21502b45e05 = level.var_c56bbb377ee1e7fc[var_7a862765f0952522];

      if(isDefined(var_ecc3e21502b45e05)) {
        setomnvar("ui_last_drank_perk", var_ecc3e21502b45e05);
      }

      if(!isDefined(self.var_435e0d69c85c6949)) {
        self.var_435e0d69c85c6949 = [];
      }

      self.var_435e0d69c85c6949[self.var_435e0d69c85c6949.size] = var_7a862765f0952522;

      if(isDefined(var_7a862765f0952522)) {
        var_f152d0d5a4e86fc9 = [];

        if(has_perk("specialty_quickrevive") && var_7a862765f0952522 != "specialty_quickrevive") {
          var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = "specialty_quickrevive";
        }

        var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = var_7a862765f0952522;

        foreach(perk in self.perks_active) {
          if(perk != "specialty_quickrevive" && perk != var_7a862765f0952522) {
            var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = perk;
          }
        }

        self.perks_active = var_f152d0d5a4e86fc9;
        function_c11ba4bb3d0a676b();
        callback::callback(#"hash_7432621eb6a7f04", {
          #perk: var_7a862765f0952522
        });
      }
    }

    return var_7a862765f0952522;
  }
}

function function_d0e24785e021e9ce(delay) {
  wait delay;
  self.var_b81f9863e6afcd00 = undefined;
}

function function_3c5c75cec72d90aa(var_461e83a0b30e42e0) {
  var_9e9e9082573c40e = function_dd0c371138c3ae0d();

  if(isarray(var_9e9e9082573c40e)) {
    var_abc75d0c8e6ac671 = function_dd0c371138c3ae0d();

    if(isDefined(self.var_435e0d69c85c6949)) {
      var_abc75d0c8e6ac671 = arrayremove(var_abc75d0c8e6ac671, self.var_435e0d69c85c6949);

      if(var_abc75d0c8e6ac671.size <= 0) {
        return;
      }
    }

    var_ecc3e21502b45e05 = level.var_c56bbb377ee1e7fc[var_461e83a0b30e42e0];

    if(isDefined(var_ecc3e21502b45e05)) {
      setomnvar("ui_last_drank_perk", var_ecc3e21502b45e05);
    }

    if(!isDefined(self.var_435e0d69c85c6949)) {
      self.var_435e0d69c85c6949 = [];
    }

    self.var_435e0d69c85c6949[self.var_435e0d69c85c6949.size] = var_461e83a0b30e42e0;

    if(isDefined(var_461e83a0b30e42e0)) {
      var_f152d0d5a4e86fc9 = [];

      if(has_perk("specialty_quickrevive") && var_461e83a0b30e42e0 != "specialty_quickrevive") {
        var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = "specialty_quickrevive";
      }

      var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = var_461e83a0b30e42e0;

      foreach(perk in self.perks_active) {
        if(perk != "specialty_quickrevive" && perk != var_461e83a0b30e42e0) {
          var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = perk;
        }
      }

      self.perks_active = var_f152d0d5a4e86fc9;
      function_c11ba4bb3d0a676b();
      callback::callback(#"hash_7432621eb6a7f04", {
        #perk: var_461e83a0b30e42e0
      });
    }
  }
}

function function_13cc8b1c31dda8c4(gesture) {
  self endon(#"death_or_disconnect");

  while(self isswitchingweapon()) {
    waitframe();
  }

  if(weapon::iskillstreakweapon(self getcurrentweapon())) {
    self enableoffhandweapons();
    waitframe();
    thread utility::function_72b6372d2d8c997(gesture, 1, 1);
    waitframe();
    self disableoffhandweapons();
    return;
  }

  utility::function_72b6372d2d8c997(gesture, 1, 1);
}

function function_9cd609120f472112() {
  var_3ec1a5770ddd3b99 = [];

  foreach(key, perk in level._custom_perks) {
    if(key != "specialty_choice") {
      var_3ec1a5770ddd3b99[var_3ec1a5770ddd3b99.size] = perk.var_b9ec0088c51d2977;
    }
  }

  return var_3ec1a5770ddd3b99;
}

function function_383f9d29291d4771(var_3ec1a5770ddd3b99) {
  assert(isarray(var_3ec1a5770ddd3b99), "<dev string:x383>");

  if(var_3ec1a5770ddd3b99.size == 0) {
    return;
  }

  perk = utility::array_random(var_3ec1a5770ddd3b99);
  return perk;
}

function function_dd0c371138c3ae0d() {
  var_3ec1a5770ddd3b99 = [];

  for(i = 0; i < self.perks_active.size; i++) {
    if(self.perks_active[i] != "specialty_choice") {
      var_3ec1a5770ddd3b99[var_3ec1a5770ddd3b99.size] = self.perks_active[i];
    }
  }

  return var_3ec1a5770ddd3b99;
}

function function_5d65c3d58cc084ec(var_10c0b9ebd79b584b) {
  bundle = level.perkbundles[var_10c0b9ebd79b584b];
  var_5f1434e27ebffc62 = bundle.zombiesextraperks;

  foreach(perk in var_5f1434e27ebffc62) {
    perk::giveperk(perk.extraperk);
  }
}

function function_25539251d02082(var_10c0b9ebd79b584b) {
  bundle = level.perkbundles[var_10c0b9ebd79b584b];
  var_5f1434e27ebffc62 = bundle.zombiesextraperks;

  foreach(perk in var_5f1434e27ebffc62) {
    perk::removeperk(perk.extraperk);
  }
}

function function_77331fd62580dd0a() {
  cost = level.gametypebundle.var_f5273c76b4c7b437;

  if(level.var_6891dd100da9df37 && level.var_ea5fb2ecb092a34e) {
    cost = 5000;
  }

  if(level.var_d387a7914df3c24a.var_3bacdb0dd3796c03) {
    var_8f68a9361af56566 = level.var_caafd14b9b13924;

    if(!isDefined(var_8f68a9361af56566)) {
      var_8f68a9361af56566 = 0;
    }

    if(var_8f68a9361af56566 >= 1) {
      cost += var_8f68a9361af56566 * level.gametypebundle.var_2137b6b66219eb66;
    }
  } else {
    var_51b05e76c40dfca4 = level.gamemodebundle.var_3b240d29a248ead1 ? self.var_9617244d7b4c2ae0 : self.perks_active;

    if(!isDefined(var_51b05e76c40dfca4)) {
      var_51b05e76c40dfca4 = [];
    }

    if(var_51b05e76c40dfca4.size >= 1) {
      cost += var_51b05e76c40dfca4.size * level.gametypebundle.var_2137b6b66219eb66;
    }
  }

  if(isDefined(self.perks["specialty_exfil_perk_percent_reward"])) {
    cost = int(cost * level.perkbundles["specialty_exfil_perk_percent_reward"].var_39741b35981bd148);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_kick_back")) {
    perkdiscount = level.zombie_augments[#"z_mod_kick_back"].var_106ebee3bbbdc702 ?? 1000;
    cost -= perkdiscount;

    if(cost < 0) {
      cost = 1;
    }
  }

  return cost;
}

function function_c9046bccce2a4ac8(var_a89b5e340fffb0d1) {
  level.var_f72357c3d3ad7cfe[level.var_f72357c3d3ad7cfe.size] = var_a89b5e340fffb0d1;
}

function function_e4c9e826f4da942(perk) {
  if(!player::isinlaststand(self)) {
    return false;
  }

  foreach(var_2265e02354dedca1 in level.var_f72357c3d3ad7cfe) {
    if(self[[var_2265e02354dedca1]](perk)) {
      return true;
    }
  }

  return false;
}

function function_c11ba4bb3d0a676b(force) {
  self endon(#"death_or_disconnect");

  if(isDefined(self.perks_active)) {
    packeddata = [];
    var_28fb669dbf1121f1 = [];

    for(index = 0; index < 4; index++) {
      packeddata[index] = 0;
      var_28fb669dbf1121f1[index] = 0;
    }

    if(force == 1) {
      for(index = 0; index < 4; index++) {
        self setclientomnvar("ui_active_perks_" + index + 1, packeddata[index]);
      }

      waitframe();
    }

    var_4fa92a817739db97 = 31;
    var_dc4d48b351cb4d62 = 1;
    var_82784bdb36789995 = 1;
    var_f004aa9ddf7b1444 = 7;
    var_1eb96d3466aabd66 = [];

    if(self.var_b53aadc110a7fc71 > 0) {
      for(i = self.perks_active.size; i > 0; i--) {
        var_762c623db3e7ddd6 = i - 1;
        perk = self.perks_active[var_762c623db3e7ddd6];
        var_2c2cac9576f685a1 = 0;

        if(var_1eb96d3466aabd66.size < 3) {
          var_2c2cac9576f685a1 = 1;

          for(var_117770d0c4cdbb3 = 0; var_117770d0c4cdbb3 < self.var_435e0d69c85c6949.size; var_117770d0c4cdbb3++) {
            if(perk == self.var_435e0d69c85c6949[var_117770d0c4cdbb3]) {
              var_2c2cac9576f685a1 = 0;
              break;
            }
          }

          if(var_2c2cac9576f685a1) {
            arrayinsert(var_1eb96d3466aabd66, var_762c623db3e7ddd6, 0);
          }
        }

        if(var_1eb96d3466aabd66.size >= 3) {
          break;
        }
      }
    }

    for(i = 0; i < self.perks_active.size; i++) {
      perk = self.perks_active[i];
      var_ecc3e21502b45e05 = level.var_c56bbb377ee1e7fc[perk];

      if(!isDefined(var_ecc3e21502b45e05) || !isDefined(var_4fa92a817739db97) || !isDefined(var_28fb669dbf1121f1) || !isDefined(packeddata)) {
        continue;
      }

      omnvarindex = int(i / floor(32 / var_f004aa9ddf7b1444));

      if(!isDefined(omnvarindex) || !isDefined(var_28fb669dbf1121f1[omnvarindex]) || !isDefined(packeddata[omnvarindex])) {
        continue;
      }

      var_8aa7798f602d27cd = 0;

      for(var_117770d0c4cdbb3 = 0; var_117770d0c4cdbb3 < self.var_435e0d69c85c6949.size; var_117770d0c4cdbb3++) {
        if(perk == self.var_435e0d69c85c6949[var_117770d0c4cdbb3]) {
          var_8aa7798f602d27cd = 1;
          break;
        }
      }

      var_33130f7d796a8d72 = 0;

      if(self.var_b53aadc110a7fc71 > 0) {
        if(var_1eb96d3466aabd66.size > 0 && !var_8aa7798f602d27cd && arraycontains(var_1eb96d3466aabd66, i)) {
          var_9e1b5071471ea29d = 0;

          for(var_a485b57cf4b75487 = 3; var_a485b57cf4b75487 > 0; var_a485b57cf4b75487--) {
            var_9f054b0d70039201 = self.perks_active[var_1eb96d3466aabd66[var_9e1b5071471ea29d]];

            if(perk == var_9f054b0d70039201) {
              var_33130f7d796a8d72 = var_a485b57cf4b75487 <= self.var_b53aadc110a7fc71;
              break;
            }

            var_9e1b5071471ea29d++;
          }
        }
      }

      packeddata[omnvarindex] += (var_ecc3e21502b45e05 &var_4fa92a817739db97) << var_28fb669dbf1121f1[omnvarindex];
      var_28fb669dbf1121f1[omnvarindex] += 5;
      packeddata[omnvarindex] += (int(var_8aa7798f602d27cd) &var_dc4d48b351cb4d62) << var_28fb669dbf1121f1[omnvarindex];
      var_28fb669dbf1121f1[omnvarindex] += 1;
      packeddata[omnvarindex] += (int(var_33130f7d796a8d72) &var_82784bdb36789995) << var_28fb669dbf1121f1[omnvarindex];
      var_28fb669dbf1121f1[omnvarindex] += 1;
    }

    if(isPlayer(self) && isDefined(packeddata)) {
      for(index = 0; index < 4; index++) {
        self setclientomnvar("ui_active_perks_" + index + 1, packeddata[index]);
      }
    }
  }

  if(isDefined(self.var_9617244d7b4c2ae0)) {
    self setclientomnvar("ui_purchased_perks_count", self.var_9617244d7b4c2ae0.size);
  }

  if(!isDefined(level.var_caafd14b9b13924)) {
    level.var_caafd14b9b13924 = 0;
  }

  self setclientomnvar("ui_total_purchased_perks_count", level.var_caafd14b9b13924);
}

function function_c19849e6dea8f3() {
  packeddata = [];
  var_28fb669dbf1121f1 = [];

  for(index = 0; index < 1; index++) {
    packeddata[index] = 0;
    var_28fb669dbf1121f1[index] = 0;
  }

  if(self.perks_active.size > 0) {
    var_4fa92a817739db97 = 31;
    var_dc4d48b351cb4d62 = 1;
    var_82784bdb36789995 = 1;
    var_f004aa9ddf7b1444 = 7;
    var_1eb96d3466aabd66 = [];

    for(i = self.perks_active.size; i > 0; i--) {
      var_762c623db3e7ddd6 = i - 1;
      perk = self.perks_active[var_762c623db3e7ddd6];
      var_85f0aa0cbd9472b6 = 0;

      if(var_1eb96d3466aabd66.size < 3) {
        var_85f0aa0cbd9472b6 = 1;

        for(var_117770d0c4cdbb3 = 0; var_117770d0c4cdbb3 < self.var_435e0d69c85c6949.size; var_117770d0c4cdbb3++) {
          if(perk == self.var_435e0d69c85c6949[var_117770d0c4cdbb3]) {
            var_85f0aa0cbd9472b6 = 0;
            break;
          }
        }

        if(var_85f0aa0cbd9472b6) {
          arrayinsert(var_1eb96d3466aabd66, var_762c623db3e7ddd6, 0);
        }
      }

      if(var_1eb96d3466aabd66.size >= 3) {
        break;
      }
    }

    var_9e1b5071471ea29d = 0;

    if(var_1eb96d3466aabd66.size > 0) {
      for(var_a485b57cf4b75487 = 3; var_a485b57cf4b75487 > 0; var_a485b57cf4b75487--) {
        perk = self.perks_active[var_1eb96d3466aabd66[var_9e1b5071471ea29d]];
        var_8aa7798f602d27cd = 0;
        var_33130f7d796a8d72 = 0;
        var_ecc3e21502b45e05 = 0;

        if(isDefined(perk)) {
          var_ecc3e21502b45e05 = level.var_c56bbb377ee1e7fc[perk] ?? 0;

          if(self.var_b53aadc110a7fc71 > 0) {
            var_33130f7d796a8d72 = !var_8aa7798f602d27cd && var_a485b57cf4b75487 <= self.var_b53aadc110a7fc71;
          }
        }

        omnvarindex = int(var_9e1b5071471ea29d / floor(32 / var_f004aa9ddf7b1444));
        packeddata[omnvarindex] += (var_ecc3e21502b45e05 &var_4fa92a817739db97) << var_28fb669dbf1121f1[omnvarindex];
        var_28fb669dbf1121f1[omnvarindex] += 5;
        packeddata[omnvarindex] += (int(var_8aa7798f602d27cd) &var_dc4d48b351cb4d62) << var_28fb669dbf1121f1[omnvarindex];
        var_28fb669dbf1121f1[omnvarindex] += 1;
        packeddata[omnvarindex] += (int(var_33130f7d796a8d72) &var_82784bdb36789995) << var_28fb669dbf1121f1[omnvarindex];
        var_28fb669dbf1121f1[omnvarindex] += 1;
        var_9e1b5071471ea29d += 1;
      }
    }
  }

  if(isPlayer(self) && isDefined(packeddata)) {
    for(index = 0; index < 1; index++) {
      self setclientomnvar("ui_decaying_perks_" + index + 1, packeddata[index]);
    }
  }
}

function function_a8a355e526c9a906() {
  for(index = 0; index < 4; index++) {
    self setclientomnvar("ui_active_perks_" + index + 1, 0);
  }

  self setclientomnvar("ui_purchased_perks_count", 0);

  for(index = 0; index < 1; index++) {
    self setclientomnvar("ui_decaying_perks_" + index + 1, 0);
  }
}

function function_7b00ed093e6457ca(params) {
  if(isDefined(params.progress)) {
    self setclientomnvar("ui_bleedout_progress", params.progress);

    if(level.gametypebundle.var_8a9e094f5cfd9af5) {
      if(params.progress < 0.25) {
        if(self.var_b53aadc110a7fc71 != 3) {
          self.var_b53aadc110a7fc71 = 3;
          function_34dce6aaf9a54c85(1);
          function_c11ba4bb3d0a676b();
          function_c19849e6dea8f3();
        }

        return;
      }

      if(params.progress < 0.5) {
        if(self.var_b53aadc110a7fc71 != 2) {
          self.var_b53aadc110a7fc71 = 2;
          function_34dce6aaf9a54c85(2);
          function_c11ba4bb3d0a676b();
          function_c19849e6dea8f3();
        }

        return;
      }

      if(params.progress < 0.75) {
        if(self.var_b53aadc110a7fc71 != 1) {
          self.var_b53aadc110a7fc71 = 1;
          function_34dce6aaf9a54c85(3);
          function_c11ba4bb3d0a676b();
          function_c19849e6dea8f3();
        }
      }
    }
  }
}

function function_34dce6aaf9a54c85(var_656c20102c45b8dd) {
  perks = function_dd0c371138c3ae0d();
  var_468836e5e67e15b4 = perks.size;

  if(perks.size >= var_656c20102c45b8dd) {
    self playlocalsound("uin_zmb_perk_decay_" + var_656c20102c45b8dd);
  }
}

function function_b8f9a54f659050e5(params) {
  self endon(#"disconnect");

  if(level.gametypebundle.var_8a9e094f5cfd9af5 && !isDefined(self.var_8d1d0d504c72cca3["aftertaste"])) {
    perks = function_dd0c371138c3ae0d();

    if(isDefined(self.var_435e0d69c85c6949)) {
      perks = arrayremove(perks, self.var_435e0d69c85c6949);
    }

    if(perks.size > 0 && perks.size <= 3) {
      n_index = perks.size - 1;
      take_perk(perks[n_index]);
    }

    if(perks.size > 0 && perks.size > 3) {
      for(i = perks.size; i > 3; i--) {
        take_perk(perks[i - 1]);
      }
    }

    self.var_b53aadc110a7fc71 = 0;
  }

  waitframe();
  function_c11ba4bb3d0a676b();
  function_c19849e6dea8f3();
  self setclientomnvar("ui_laststand_visibility", 1);
}

function function_330055386ab626b9(params) {
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_laststand_visibility", 0);

  if(level.gametypebundle.var_8a9e094f5cfd9af5) {
    var_6cd43eb13421a90e = self.var_b53aadc110a7fc71;
    self.var_b53aadc110a7fc71 = 0;
    function_c11ba4bb3d0a676b();

    if(isPlayer(params.reviver) && isDefined(params.reason) && params.reason == "last_stand_revived_healing_aura") {
      if(params.reviver utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"healingaura_keep_perks")) {
        return;
      }
    }

    if(isPlayer(params.reviver) && params.reviver utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_precision_surgery") || isPlayer(self) && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_precision_surgery")) {
      var_d04837d249486fb8 = function_dd0c371138c3ae0d();
      var_e59bc61ce71e69e6 = self.var_a0c63f8db21c605b;
      var_d1731559744e5598 = self.var_f1650ed763b03141;
      var_e3077a702a449f55 = [];

      if(var_e59bc61ce71e69e6.size > 2) {
        for(i = 0; i < 2; i++) {
          var_e3077a702a449f55[i] = var_e59bc61ce71e69e6[i];
        }
      }

      var_bff1bfa5f260a2af = arraycombine(var_d04837d249486fb8, var_e3077a702a449f55);
      function_89001bef9994a3cb();
      waitframe();

      foreach(perk in var_bff1bfa5f260a2af) {
        if(!has_perk(perk)) {
          var_f5b73cb40aba92fc = arraycontains(var_d1731559744e5598, perk);
          give_perk(perk, var_f5b73cb40aba92fc);
          waitframe();
        }
      }

      return;
    }

    if(params.reason === "last_stand_bgb") {
      return;
    }

    if(params.reviver == self && params.reason == "last_stand_revived_quick_revive_augment" && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_last_chance") || params.reason == "last_stand_revived_w_mod_savior" && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_w_mod", #"w_mod_savior") || self.var_287f29fa987acd1c) {
      n_wait_time = 1000;
      var_59f69280b7029d82 = gettime();

      while(isDefined(self.laststandweaponobj)) {
        if(gettime() - var_59f69280b7029d82 > n_wait_time) {
          break;
        }

        waitframe();
      }

      var_d04837d249486fb8 = function_dd0c371138c3ae0d();
      var_e59bc61ce71e69e6 = self.var_a0c63f8db21c605b;
      var_d1731559744e5598 = self.var_f1650ed763b03141;
      var_bff1bfa5f260a2af = arraycombine(var_d04837d249486fb8, var_e59bc61ce71e69e6);

      foreach(perk in var_bff1bfa5f260a2af) {
        if(!has_perk(perk)) {
          var_f5b73cb40aba92fc = arraycontains(var_d1731559744e5598, perk);
          give_perk(perk, var_f5b73cb40aba92fc, undefined, undefined, undefined, undefined, 1);
          waitframe();
        }
      }

      if(params.reason == "last_stand_revived_w_mod_savior" && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_w_mod", #"w_mod_savior")) {
        take_perk("specialty_w_mod");
      }

      return;
    }

    if(var_6cd43eb13421a90e > 0) {
      perks = function_dd0c371138c3ae0d();
      var_468836e5e67e15b4 = perks.size;
      var_7fc0c0c6159c3771 = 3 - var_6cd43eb13421a90e;

      for(i = var_468836e5e67e15b4; i > var_7fc0c0c6159c3771; i--) {
        take_perk(perks[i - 1]);
      }
    }
  }
}

function function_b5e65ebcfb34d0ce(params) {
  function_a8a355e526c9a906();
  self setclientomnvar("ui_laststand_visibility", 0);
}

function function_a08d7c9af61a2dcc() {
  callback::add(#"player_laststand", &function_b8f9a54f659050e5);
  callback::add(#"hash_8a9074faaf7b732f", &function_330055386ab626b9);
  callback::add(#"player_death", &function_b5e65ebcfb34d0ce);
  callback::add(#"hash_34d8a133c38aed30", &function_7b00ed093e6457ca);
}

function take_perk(str_perk, var_6911b75937ecbaaa = undefined) {
  if(!level.var_c86b662f976464a8) {
    return false;
  }

  if(isDefined(self.var_435e0d69c85c6949) && arraycontains(self.var_435e0d69c85c6949, str_perk) && !var_6911b75937ecbaaa) {
    return false;
  }

  var_332f8b58377eacb4 = 0;

  if(self.var_9617244d7b4c2ae0[str_perk]) {
    var_332f8b58377eacb4 = 1;
    var_de34ca4aa55df58e = [];

    foreach(index, perk in self.var_9617244d7b4c2ae0) {
      if(index != str_perk) {
        var_de34ca4aa55df58e[index] = 1;
      }
    }

    self.var_9617244d7b4c2ae0 = var_de34ca4aa55df58e;
  }

  str_notify = str_perk + "_stop";
  self notify(str_notify);
  self.var_a0c63f8db21c605b[self.var_a0c63f8db21c605b.size] = str_perk;

  if(var_332f8b58377eacb4) {
    self.var_f1650ed763b03141[self.var_f1650ed763b03141.size] = str_perk;
  }

  return true;
}

function grab_and_use_perk(str_perk, var_4eade8b4558610e = 0, var_5c8570ddc560d981 = 0, var_29fe363039e606b6 = 0) {
  self endon(#"death_or_disconnect");

  if(!level.var_c86b662f976464a8) {
    return false;
  }

  if(!val::get("allow_zm_perks")) {
    return false;
  }

  if(!var_29fe363039e606b6 && has_perk(str_perk) || var_29fe363039e606b6 && function_b8960d650787a048(str_perk)) {
    return false;
  }

  if(var_29fe363039e606b6 && has_perk(str_perk)) {
    take_perk(str_perk);
    waitframe();
  }

  gesture = level._custom_perks[str_perk].perk_bottle_weapon ?? "cer_zm_vm_ges_001";
  thread function_13cc8b1c31dda8c4(gesture);
  give_perk(str_perk, var_4eade8b4558610e, 1, undefined, var_29fe363039e606b6, var_5c8570ddc560d981);
  return true;
}

function function_a0329bb1c47eda09(var_faeafe2f616ce83b) {
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    if(!val::get("allow_zm_perks")) {
      continue;
    }

    if(has_perk(key) || key == "specialty_choice") {
      continue;
    }

    give_perk(key, 0);
    waitframe();
  }
}

function function_89001bef9994a3cb(var_6911b75937ecbaaa = undefined) {
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    if(key == "specialty_choice") {
      continue;
    }

    if(has_perk(key)) {
      take_perk(key, var_6911b75937ecbaaa);
    }

    waitframe();
  }
}

function function_cda78d45986a51a0() {
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    if(!has_perk(key) && key != "specialty_choice") {
      return false;
    }
  }

  return true;
}

function function_a040bb411a7c8142(var_ca774c418c611860 = "end_speed_line_watcher", var_838e653ed79b1258 = 0, var_2a8c57a9b2ee46cb = 0, postfxbundlename) {
  self endon(#"death_or_disconnect");
  self endon(var_ca774c418c611860);

  while(isalive(self)) {
    if(self issupersprinting() && var_838e653ed79b1258 || self issprinting() && !var_838e653ed79b1258) {
      if(var_2a8c57a9b2ee46cb) {
        pbgpostfxbundlestart(self, postfxbundlename);
      } else if(self getscriptablehaspart(#"speed_line_camera")) {
        state = self getscriptablepartstate(#"speed_line_camera");

        if(state != #"speed_line_on") {
          self setscriptablepartstate("speed_line_camera", #"speed_line_on", 0);
        }
      }
    } else if(var_2a8c57a9b2ee46cb) {
      pbgpostfxbundleend(self, postfxbundlename);
    } else if(self getscriptablehaspart(#"speed_line_camera")) {
      self setscriptablepartstate("speed_line_camera", #"speed_line_off", 0);
    }

    waitframe();
  }
}

function function_5441ece98cde9e43(params) {
  if(!isarray(level.var_d04e159afb002fa1)) {
    return;
  }

  var_f5adac564e2924b4 = 0;

  foreach(func in level.var_d04e159afb002fa1) {
    if(self[[func]](params)) {
      var_f5adac564e2924b4 = 1;
      break;
    }
  }

  if(var_f5adac564e2924b4) {
    foreach(perk in self.var_a0c63f8db21c605b) {
      var_f5b73cb40aba92fc = arraycontains(self.var_f1650ed763b03141, perk);

      if(!has_perk(perk)) {
        give_perk(perk, var_f5b73cb40aba92fc);
      }
    }
  }
}

function function_cd88cb7d378be8d8(params) {
  self.var_a0c63f8db21c605b = [];
  self.var_f1650ed763b03141 = [];
  waitframe();

  if(isPlayer(self) && isalive(self)) {
    self.var_d04837d249486fb8 = function_dd0c371138c3ae0d();
  }
}

function function_ae286557a70cd886(a_params, var_fd4c6387bd05a92c) {
  if(!isDefined(var_fd4c6387bd05a92c)) {
    var_fd4c6387bd05a92c = 1;
  }

  str_perk = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);

  if(player has_perk(str_perk)) {
    var_9e9e9082573c40e = player function_dd0c371138c3ae0d();

    if(isarray(var_9e9e9082573c40e)) {
      var_abc75d0c8e6ac671 = player function_dd0c371138c3ae0d();

      if(isDefined(player.var_435e0d69c85c6949)) {
        var_abc75d0c8e6ac671 = arrayremove(var_abc75d0c8e6ac671, player.var_435e0d69c85c6949);

        if(var_abc75d0c8e6ac671.size <= 0) {
          return;
        }
      }

      var_461e83a0b30e42e0 = str_perk;

      if(!isDefined(player.var_435e0d69c85c6949)) {
        player.var_435e0d69c85c6949 = [];
      }

      player.var_435e0d69c85c6949[player.var_435e0d69c85c6949.size] = var_461e83a0b30e42e0;

      if(isDefined(var_461e83a0b30e42e0)) {
        var_f152d0d5a4e86fc9 = [];

        if(player has_perk("<dev string:x3a0>") && var_461e83a0b30e42e0 != "<dev string:x3a0>") {
          var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = "<dev string:x3a0>";
        }

        var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = var_461e83a0b30e42e0;

        foreach(perk in player.perks_active) {
          if(perk != "<dev string:x3a0>" && perk != var_461e83a0b30e42e0) {
            var_f152d0d5a4e86fc9[var_f152d0d5a4e86fc9.size] = perk;
          }
        }

        player.perks_active = var_f152d0d5a4e86fc9;
        player function_c11ba4bb3d0a676b();
      }
    }

    return;
  }

  if(var_fd4c6387bd05a92c) {
    player thread function_13cc8b1c31dda8c4(level._custom_perks[str_perk].perk_bottle_weapon);
  }

  if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && player utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "<dev string:x3a0>")) {
    player give_perk(str_perk, 0, var_fd4c6387bd05a92c, 1, 1);
    return;
  }

  player give_perk(str_perk, 0, var_fd4c6387bd05a92c, 0, 1);
}

function function_c9ff6c3f481972e8(a_params, var_fd4c6387bd05a92c) {
  if(!isDefined(var_fd4c6387bd05a92c)) {
    var_fd4c6387bd05a92c = 1;
  }

  str_perk = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);

  if(player has_perk(str_perk)) {
    return;
  }

  if(var_fd4c6387bd05a92c) {
    player thread function_13cc8b1c31dda8c4(level._custom_perks[str_perk].perk_bottle_weapon);
  }

  player give_perk(str_perk, 0, var_fd4c6387bd05a92c);
}

function function_e512b612c0e6ee6e(a_params) {
  str_perk = a_params[0];
  str_notify = str_perk + "<dev string:x3b6>";
  player = function_fdfae7e5048bf698(a_params[1]);
  player notify(str_notify);

  if(player.var_9617244d7b4c2ae0[str_perk]) {
    var_de34ca4aa55df58e = [];

    foreach(index, perk in player.var_9617244d7b4c2ae0) {
      if(index != str_perk) {
        var_de34ca4aa55df58e[index] = 1;
      }
    }

    player.var_9617244d7b4c2ae0 = var_de34ca4aa55df58e;
  }
}

function function_5388c0b3dbbbc79d(a_params) {
  player = function_fdfae7e5048bf698(a_params[0]);
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    if(player has_perk(key) || key == "<dev string:x3bc>") {
      continue;
    }

    player give_perk(key, 0);
    waitframe();
  }
}

function function_37e0f84be7459e57(a_params) {
  player = function_fdfae7e5048bf698(a_params[0]);
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    str_notify = key + "<dev string:x3b6>";
    player notify(str_notify);

    if(player.var_9617244d7b4c2ae0[key]) {
      var_de34ca4aa55df58e = [];

      foreach(index, perk in player.var_9617244d7b4c2ae0) {
        if(index != key) {
          var_de34ca4aa55df58e[index] = 1;
        }
      }

      player.var_9617244d7b4c2ae0 = var_de34ca4aa55df58e;
    }
  }
}

function function_73ce2ab4650f41ef(a_params) {}

function function_fdfae7e5048bf698(str_name) {
  foreach(player in level.players) {
    if(player.name == str_name) {
      return player;
    }

    if(isbot(player)) {
      if(issubstr(player.name, str_name)) {
        return player;
      }
    }
  }
}

# /