/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58acfc503626f3dd.gsc
**********************************************/

#using script_223a7dcb8f1c31b9;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using scripts\mp\gametypes\frun_free_run.gsc;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;

#namespace namespace_6e2494c918201afb;

function init() {
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!isDefined(var_cc391870082dcf41.var_aba14e927341097a)) {
    var_cc391870082dcf41.var_aba14e927341097a = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frun");
  }

  var_cc391870082dcf41.var_21a2ecc610b6e93d = getdvarint(@ "hash_40a67d2e00d106c3", var_cc391870082dcf41.var_aba14e927341097a.var_894a46c25bc31d8e ?? 5);

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc = {};
  }

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ff8a76bf4f768eee)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ff8a76bf4f768eee = [8: #"hash_c3a7fdb95fe6d76c", 7: #"hash_c3a804b95fe6e351", 6: #"hash_c3a803b95fe6e19e", 5: #"shootable_countdown_duration_seconds_5", #"hash_c3a801b95fe6de38", 3: #"hash_c3a808b95fe6ea1d", 2: #"hash_c3a807b95fe6e86a"];
  }

  var_53378f7d6dcc344b = getframeduration();
  var_ed2633763641f2ff = int(5000 / var_53378f7d6dcc344b);

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c = {
      #var_9e0c6372dbdc5aaa: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.1) * var_53378f7d6dcc344b), #var_e41a3260efdc2a4a: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.12) * var_53378f7d6dcc344b), #var_ac80d3f41d3c555e: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.16) * var_53378f7d6dcc344b), #var_eb224dad7a287f3a: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.2) * var_53378f7d6dcc344b)
    };
  }

  function_7b6dbd7fba638f38();

  if(getdvarint(@ "hash_860dbe5e68c21210", 1)) {
    function_63ca4d21d4429d06();
  }

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x51>", "<dev string:x68>", &function_63535c0b050d7bbb, var_579f0804528a0dd2, "<dev string:x6c>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x77>", "<dev string:x68>", &function_60465cee5aded23c, var_579f0804528a0dd2, "<dev string:x6c>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x8f>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xbb>", "<dev string:x68>", &function_6b1b71497b550a9b, var_579f0804528a0dd2, "<dev string:x6c>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:xd5>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x103>", "<dev string:x68>", &function_cf361abe13a84248, var_579f0804528a0dd2, "<dev string:x6c>", undefined);
  }
}

function private function_7b6dbd7fba638f38() {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_754cf444d4d09b79 = utility::array_combine_multiple([getscriptablearray("scriptable_mp_sat_freerun_dynamic_platform_128_01", #classname), getscriptablearray("scriptable_mp_sat_freerun_dynamic_platform_128_01_walljump", #classname), getscriptablearray("scriptable_mp_sat_freerun_dynamic_platform_256x128_01", #classname), getscriptablearray("scriptable_mp_sat_freerun_dynamic_platform_walljump_64_01", #classname)]);

  foreach(platform in var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_754cf444d4d09b79) {
    platform.var_45f78fafefe8c95 = platform.script_noteworthy != #"hash_39c669a423512544";
    platform.var_5df3a40f6dd794a2 = platform.var_45f78fafefe8c95 ? #"activation_hides_me" : #"activation_shows_me";
    platform.var_60806bfd9969f371 = platform.var_45f78fafefe8c95 ? #"hash_dfc094fa7e056e32" : #"hash_39c669a423512544";
    platform.var_86b01a3e3b36f1f8 = platform.var_45f78fafefe8c95 ? #"hash_39c669a423512544" : #"hash_dfc094fa7e056e32";
    platform.unresolved_collision_func = &function_24b22dc280841aee;
    function_77f9c86d7499ebdf(platform);
  }

  level scriptable::scriptable_addnotifycallback("target_damaged", &target_damaged);
}

function private target_damaged(var_cce31447a65d6340, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  var_cce31447a65d6340 thread function_3db52fbe0253a958(var_cce31447a65d6340, var_533710b0b76c405a);
}

function private function_3db52fbe0253a958(var_cce31447a65d6340, var_438211c87314a5d5) {
  self notify(#"hash_daee82fe461adafe");
  self endon(#"hash_daee82fe461adafe");

  if(!var_cce31447a65d6340.target) {
    assertmsg("<dev string:x11f>");
    return;
  }

  var_438211c87314a5d5 namespace_26d230c726563961::playlocalsoundfx(#"target_hit");
  namespace_26d230c726563961::function_760dbc73d1362ab9(#"hash_73e81466a6042cb0", var_438211c87314a5d5, var_cce31447a65d6340.entity);
  var_438211c87314a5d5 damagefeedback::updatehitmarker("standard", 0, 0, 1, undefined, 0, 0, undefined, 1);

  if(!isDefined(var_cce31447a65d6340.var_754cf444d4d09b79)) {
    var_cce31447a65d6340.var_754cf444d4d09b79 = getscriptablearray(var_cce31447a65d6340.target, "targetname");
  }

  foreach(platform in var_cce31447a65d6340.var_754cf444d4d09b79) {
    function_c45805e00be86704(platform);
  }

  currenttimems = gettime();
  var_cce31447a65d6340.var_24d8fe86ffbaa866 = currenttimems;
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_7ad0491d8fa29199 = var_cc391870082dcf41.var_21a2ecc610b6e93d;
  var_6f214e98467ad048 = utility::function_4b74c15943231980(var_7ad0491d8fa29199);
  endtimems = var_cce31447a65d6340.var_24d8fe86ffbaa866 + var_6f214e98467ad048;
  var_e70aea2af9e409c7 = function_92e9a93997b4c80(var_7ad0491d8fa29199);

  if(var_cce31447a65d6340.var_ef78fc544547b520) {
    var_cce31447a65d6340 setscriptablepartstate(var_e70aea2af9e409c7, #"active_countdown_disabled");
    waitframe();
    var_cce31447a65d6340.var_ef78fc544547b520 = 0;
  }

  var_cce31447a65d6340 utility::function_32b24db3127bff40(var_e70aea2af9e409c7, #"active_countdown_start");

  while(var_cce31447a65d6340 && currenttimems < endtimems) {
    var_68d5c64e3eb8bc82 = endtimems - currenttimems;

    if(var_68d5c64e3eb8bc82 <= 5000 && !var_cce31447a65d6340.var_ef78fc544547b520) {
      var_cce31447a65d6340.var_ef78fc544547b520 = 1;

      foreach(platform in var_cce31447a65d6340.var_754cf444d4d09b79) {
        platform thread function_1897d2d7b97628d4(platform);
      }
    }

    waitframe();
    currenttimems = gettime();
  }

  if(!var_cce31447a65d6340) {
    return;
  }

  var_cce31447a65d6340 setscriptablepartstate(var_e70aea2af9e409c7, #"active_countdown_disabled");

  foreach(platform in var_cce31447a65d6340.var_754cf444d4d09b79) {
    function_77f9c86d7499ebdf(platform);
  }
}

function private function_f96f427346322e54(platform) {
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"pulse_lowest");
}

function private function_f352c9eaf9f10aec(platform) {
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"pulse_low");
}

function private function_bd28bc7891f4c31d(platform) {
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"pulse_medium");
}

function private function_d5375e26cced1246(platform) {
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"pulse_high");
}

function private function_29da33dc9d3a3179(platform) {
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"base");
}

function private function_1897d2d7b97628d4(platform) {
  self notify(#"hash_8c4671b01e1a62f1");
  self endon(#"hash_8c4671b01e1a62f1");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_fa73a2738dc853c1 = var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c;
  function_f96f427346322e54(platform);
  wait var_fa73a2738dc853c1.var_eb224dad7a287f3a;
  function_f96f427346322e54(platform);
  wait var_fa73a2738dc853c1.var_eb224dad7a287f3a;
  function_f352c9eaf9f10aec(platform);
  wait var_fa73a2738dc853c1.var_ac80d3f41d3c555e;
  function_f352c9eaf9f10aec(platform);
  wait var_fa73a2738dc853c1.var_ac80d3f41d3c555e;
  function_bd28bc7891f4c31d(platform);
  wait var_fa73a2738dc853c1.var_e41a3260efdc2a4a;
  function_d5375e26cced1246(platform);
  wait var_fa73a2738dc853c1.var_9e0c6372dbdc5aaa;
  namespace_26d230c726563961::function_760dbc73d1362ab9(#"hash_db459da4a605d07f", undefined, platform);
}

function private function_24b22dc280841aee(player, penetration) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  namespace_1b96644b28500f05::function_aae76b5997fc6288(player);
}

function private function_77f9c86d7499ebdf(platform) {
  platform utility::function_32b24db3127bff40(#"base", platform.var_60806bfd9969f371);
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"base");
}

function private function_c45805e00be86704(platform) {
  platform utility::function_32b24db3127bff40(#"base", platform.var_86b01a3e3b36f1f8);
  platform utility::function_32b24db3127bff40(platform.var_5df3a40f6dd794a2, #"base");
}

function private function_92e9a93997b4c80(durationseconds) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  return var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ff8a76bf4f768eee[durationseconds];
}

function private function_63ca4d21d4429d06() {
  var_778549098842d4d = getEntArray("grapple_target", #script_noteworthy);

  foreach(grapple in var_778549098842d4d) {
    grapple enableaimassist();
  }

  var_f4c8cc92df612929 = getscriptablearray("scriptable_mp_sat_freerun_shootable_target_01", #classname);

  foreach(shootable in var_f4c8cc92df612929) {
    shootable enableaimassist();
  }
}

function private function_f335b9e816cb6f9b(platform) {
  iprintlnbold("<dev string:x163>");
  function_f96f427346322e54(platform);
  wait 1.2;
  function_f96f427346322e54(platform);
  wait 1.2;
  function_f96f427346322e54(platform);
  wait 2;
  iprintlnbold("<dev string:x16a>");
  function_f352c9eaf9f10aec(platform);
  wait 1.2;
  function_f352c9eaf9f10aec(platform);
  wait 1.2;
  function_f352c9eaf9f10aec(platform);
  wait 2;
  iprintlnbold("<dev string:x16e>");
  function_bd28bc7891f4c31d(platform);
  wait 1;
  function_bd28bc7891f4c31d(platform);
  wait 1;
  function_bd28bc7891f4c31d(platform);
  wait 2;
  iprintlnbold("<dev string:x175>");
  function_d5375e26cced1246(platform);
  wait 1;
  function_d5375e26cced1246(platform);
  wait 1;
  function_d5375e26cced1246(platform);
}

function private function_63535c0b050d7bbb(host, args) {
  foreach(platform in level.var_754cf444d4d09b79) {
    platform thread function_f335b9e816cb6f9b(platform);
  }
}

function private function_60465cee5aded23c(host, args) {
  foreach(platform in level.var_754cf444d4d09b79) {
    platform thread function_1897d2d7b97628d4(platform);
  }
}

function private function_6b1b71497b550a9b(host, args) {
  foreach(platform in level.var_754cf444d4d09b79) {
    function_c45805e00be86704(platform);
  }
}

function private function_cf361abe13a84248(host, args) {
  foreach(platform in level.var_754cf444d4d09b79) {
    function_77f9c86d7499ebdf(platform);
  }
}

# /