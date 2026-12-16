/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b87d768dd86e290.gsc
**********************************************/

#using scripts\common\active_env\portals.gsc;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_44280f644740bac;
#using script_791d33f366fa4602;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;

#namespace namespace_44b2c6ca51f10854;

function init() {
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_2fbbb592a4127a39)) {
    var_cc391870082dcf41.var_2fbbb592a4127a39 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frune");
  }

  var_cc391870082dcf41.var_21a2ecc610b6e93d = getdvarint(@ "hash_c75e94275bbec9cc", var_cc391870082dcf41.var_2fbbb592a4127a39.var_7e80ccd7e3e521af ?? 5);

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc = {};
  }

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ff8a76bf4f768eee)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ff8a76bf4f768eee = [8: #"hash_c3a7fdb95fe6d76c", 7: #"hash_c3a804b95fe6e351", 6: #"hash_c3a803b95fe6e19e", 5: #"shootable_countdown_duration_seconds_5", #"hash_c3a801b95fe6de38", 3: #"hash_c3a808b95fe6ea1d", 2: #"hash_c3a807b95fe6e86a"];
  }

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_d9fa10a4746200c2)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_d9fa10a4746200c2 = [38: #"switchable_on_38", 37: #"switchable_on_37", 36: #"switchable_on_36", 35: #"switchable_on_35", 34: #"switchable_on_34", 33: #"switchable_on_33", 32: #"switchable_on_32", 31: #"switchable_on_31", 30: #"switchable_on_30", 29: #"switchable_on_29", 28: #"switchable_on_28", 27: #"switchable_on_27", 26: #"switchable_on_26", 25: #"switchable_on_25", 24: #"switchable_on_24", 23: #"switchable_on_23", 22: #"switchable_on_22", 21: #"switchable_on_21", 20: #"switchable_on_20", #"switchable_on_19", 18: #"switchable_on_18", 17: #"switchable_on_17", 16: #"switchable_on_16", 15: #"switchable_on_15", 14: #"switchable_on_14", 13: #"switchable_on_13", 12: #"switchable_on_12", 11: #"switchable_on_11", 10: #"switchable_on_10", 9: #"switchable_on_09", 8: #"switchable_on_08", 7: #"switchable_on_07", 6: #"switchable_on_06", 5: #"switchable_on_05", 4: #"switchable_on_04", 3: #"switchable_on_03", 2: #"switchable_on_02", 1: #"switchable_on_01"];
  }

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_46680bfc4fc20a85)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_46680bfc4fc20a85 = [38: #"switchable_off_38", 37: #"switchable_off_37", 36: #"switchable_off_36", 35: #"switchable_off_35", 34: #"switchable_off_34", 33: #"switchable_off_33", 32: #"switchable_off_32", 31: #"switchable_off_31", 30: #"switchable_off_30", 29: #"switchable_off_29", 28: #"switchable_off_28", 27: #"switchable_off_27", 26: #"switchable_off_26", 25: #"switchable_off_25", 24: #"switchable_off_24", 23: #"switchable_off_23", 22: #"switchable_off_22", 21: #"switchable_off_21", 20: #"switchable_off_20", #"switchable_off_19", 18: #"switchable_off_18", 17: #"switchable_off_17", 16: #"switchable_off_16", 15: #"switchable_off_15", 14: #"switchable_off_14", 13: #"switchable_off_13", 12: #"switchable_off_12", 11: #"switchable_off_11", 10: #"switchable_off_10", 9: #"switchable_off_09", 8: #"switchable_off_08", 7: #"switchable_off_07", 6: #"switchable_off_06", 5: #"switchable_off_05", 4: #"switchable_off_04", 3: #"switchable_off_03", 2: #"switchable_off_02", 1: #"switchable_off_01"];
  }

  var_53378f7d6dcc344b = getframeduration();
  var_ed2633763641f2ff = int(5000 / var_53378f7d6dcc344b);

  if(!isDefined(var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c)) {
    var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c = {
      #var_9e0c6372dbdc5aaa: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.1) * var_53378f7d6dcc344b), #var_e41a3260efdc2a4a: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.12) * var_53378f7d6dcc344b), #var_ac80d3f41d3c555e: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.16) * var_53378f7d6dcc344b), #var_eb224dad7a287f3a: utility::function_6f5d2e1f1ff70482(int(var_ed2633763641f2ff * 0.2) * var_53378f7d6dcc344b)
    };
  }

  function_3b762fbb6fcf17d5();

  if(getdvarint(@ "hash_860dbe5e68c21210", 1)) {
    function_63ca4d21d4429d06();
  }

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x53>", "<dev string:x6c>", &function_a62924e6174e41b2, var_579f0804528a0dd2, "<dev string:x70>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x7b>", "<dev string:x6c>", &function_cb08ebe5746ea9cf, var_579f0804528a0dd2, "<dev string:x70>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x95>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xc3>", "<dev string:x6c>", &function_3a8a0dc23d62d364, var_579f0804528a0dd2, "<dev string:x70>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:xdf>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x10f>", "<dev string:x6c>", &function_ab4b66e887c5fd07, var_579f0804528a0dd2, "<dev string:x70>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x12d>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x153>", "<dev string:x6c>", &function_6d4831ac497ffca5, var_579f0804528a0dd2, "<dev string:x70>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x169>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x1a1>", "<dev string:x6c>", &function_2b777fb3d23eb424, var_579f0804528a0dd2, "<dev string:x70>", ["<dev string:x1bb>", "<dev string:x1c8>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x1d3>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x20b>", "<dev string:x6c>", &function_2b777fb3d23eb424, var_579f0804528a0dd2, "<dev string:x70>", ["<dev string:x1bb>", "<dev string:x225>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x230>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x269>", "<dev string:x6c>", &function_2b777fb3d23eb424, var_579f0804528a0dd2, "<dev string:x70>", ["<dev string:x1bb>", "<dev string:x284>"]);
  }
}

function private function_3b762fbb6fcf17d5() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ede031eed94ec85d = utility::array_combine_multiple([getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_platform_128_01", #classname), getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_platform_128_01_walljump", #classname), getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_platform_256x128_01", #classname), getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_platform_walljump_64_01", #classname), getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_portal", #classname)]);

  foreach(var_e71993bad4d6941a in var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    if(var_e71993bad4d6941a.script_linkname) {
      splitname = strtok(var_e71993bad4d6941a.script_linkname, "_");

      if(splitname.size == 3) {
        var_e71993bad4d6941a.script_parameters = splitname[1] + "_" + splitname[2];
      }
    }

    if(var_e71993bad4d6941a.script_linkto) {
      splitname = strtok(var_e71993bad4d6941a.script_linkto, "_");

      if(splitname.size > 0) {
        var_e71993bad4d6941a.var_3ebe893e6891314d = int(splitname[splitname.size - 1]);
      }
    }

    var_e71993bad4d6941a.var_45f78fafefe8c95 = var_e71993bad4d6941a.script_parameters != #"switchable_off";
    var_e71993bad4d6941a.var_5df3a40f6dd794a2 = var_e71993bad4d6941a.var_45f78fafefe8c95 ? #"activation_hides_me" : #"activation_shows_me";

    if(var_e71993bad4d6941a.classname == "scriptable_mp_sat_free_run_evo_dynamic_portal") {
      var_e71993bad4d6941a.var_56211def389f795a = 1;
      var_e71993bad4d6941a.activatefunc = var_e71993bad4d6941a.var_45f78fafefe8c95 ? &function_511126ab12bb08c : &function_340c16dfe49340f;
      var_e71993bad4d6941a.deactivatefunc = var_e71993bad4d6941a.var_45f78fafefe8c95 ? &function_340c16dfe49340f : &function_511126ab12bb08c;
      var_e71993bad4d6941a.var_f4647fe3f51dd65e = getEntArray(var_e71993bad4d6941a.targetname, #targetname);
      portalindex = var_e71993bad4d6941a.var_3ebe893e6891314d ?? 1;
      visiblestate = var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_d9fa10a4746200c2[portalindex];
      var_5c5034c52bf01dcb = var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_46680bfc4fc20a85[portalindex];
      var_e71993bad4d6941a.var_7de72cd6bed26644 = var_e71993bad4d6941a.var_45f78fafefe8c95 ? visiblestate : var_5c5034c52bf01dcb;
      var_e71993bad4d6941a.activestate = var_e71993bad4d6941a.var_45f78fafefe8c95 ? var_5c5034c52bf01dcb : visiblestate;

      foreach(part in var_e71993bad4d6941a.var_f4647fe3f51dd65e) {
        portals::function_c2784dc7bd1c4dba(part, #"frune_portal", #"on");
      }
    } else {
      var_e71993bad4d6941a.var_56211def389f795a = 0;
      var_e71993bad4d6941a.var_7de72cd6bed26644 = var_e71993bad4d6941a.var_45f78fafefe8c95 ? #"switchable_on" : #"switchable_off";
      var_e71993bad4d6941a.activestate = var_e71993bad4d6941a.var_45f78fafefe8c95 ? #"switchable_off" : #"switchable_on";
    }

    var_e71993bad4d6941a.unresolved_collision_func = &function_354789391e742e23;
    function_957a6918b4d92340(var_e71993bad4d6941a);
  }

  level scriptable::scriptable_addnotifycallback("target_damaged", &target_damaged);
}

function private target_damaged(var_cce31447a65d6340, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  var_cce31447a65d6340 thread function_3db52fbe0253a958(var_cce31447a65d6340, var_533710b0b76c405a);
}

function private function_3db52fbe0253a958(var_cce31447a65d6340, var_438211c87314a5d5) {
  self notify(#"hash_ff090bc820f29938");
  self endon(#"hash_ff090bc820f29938");

  if(!var_cce31447a65d6340.target) {
    assertmsg("<dev string:x290>");
    return;
  }

  var_438211c87314a5d5 namespace_26d230c726563961::playlocalsoundfx(#"target_hit");
  namespace_26d230c726563961::function_760dbc73d1362ab9(#"hash_73e81466a6042cb0", var_438211c87314a5d5, var_cce31447a65d6340.entity);
  var_438211c87314a5d5 damagefeedback::updatehitmarker("standard", 0, 0, 1, undefined, 0, 0, undefined, 1);

  if(!isDefined(var_cce31447a65d6340.var_ede031eed94ec85d)) {
    var_cce31447a65d6340.var_ede031eed94ec85d = getscriptablearray(var_cce31447a65d6340.target, "targetname");
  }

  foreach(var_e71993bad4d6941a in var_cce31447a65d6340.var_ede031eed94ec85d) {
    function_1e5e0f1459e05657(var_e71993bad4d6941a);
  }

  currenttimems = gettime();
  var_cce31447a65d6340.var_24d8fe86ffbaa866 = currenttimems;
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_7ad0491d8fa29199 = var_cc391870082dcf41.var_21a2ecc610b6e93d;
  var_6f214e98467ad048 = utility::function_4b74c15943231980(var_7ad0491d8fa29199);
  endtimems = var_cce31447a65d6340.var_24d8fe86ffbaa866 + var_6f214e98467ad048;
  var_e70aea2af9e409c7 = function_92e9a93997b4c80(var_7ad0491d8fa29199);

  if(var_cce31447a65d6340.var_7cc29191b416e8cf) {
    var_cce31447a65d6340 setscriptablepartstate(var_e70aea2af9e409c7, #"active_countdown_disabled");
    waitframe();
    var_cce31447a65d6340.var_7cc29191b416e8cf = 0;
  }

  var_cce31447a65d6340 utility::function_32b24db3127bff40(var_e70aea2af9e409c7, #"active_countdown_start");

  while(var_cce31447a65d6340 && currenttimems < endtimems) {
    var_68d5c64e3eb8bc82 = endtimems - currenttimems;

    if(var_68d5c64e3eb8bc82 <= 5000 && !var_cce31447a65d6340.var_7cc29191b416e8cf) {
      var_cce31447a65d6340.var_7cc29191b416e8cf = 1;

      foreach(var_e71993bad4d6941a in var_cce31447a65d6340.var_ede031eed94ec85d) {
        var_e71993bad4d6941a thread function_94eac324ef8bd1c7(var_e71993bad4d6941a);
      }
    }

    waitframe();
    currenttimems = gettime();
  }

  if(!var_cce31447a65d6340) {
    return;
  }

  var_cce31447a65d6340 setscriptablepartstate(var_e70aea2af9e409c7, #"active_countdown_disabled");

  foreach(var_e71993bad4d6941a in var_cce31447a65d6340.var_ede031eed94ec85d) {
    function_957a6918b4d92340(var_e71993bad4d6941a);
  }
}

function private function_340c16dfe49340f() {
  foreach(part in self.var_f4647fe3f51dd65e) {
    portals::function_ea493e045bd040a2(part);
  }
}

function private function_511126ab12bb08c() {
  foreach(part in self.var_f4647fe3f51dd65e) {
    portals::function_6aec72d73e6bfc47(part);
  }
}

function private function_c06e22ac1971702d(var_e71993bad4d6941a) {
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"pulse_lowest");
}

function private function_bce7367e3b7c6a9b(var_e71993bad4d6941a) {
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"pulse_low");
}

function private function_3195456db42423a4(var_e71993bad4d6941a) {
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"pulse_medium");
}

function private function_32149843fc27e8d7(var_e71993bad4d6941a) {
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"pulse_high");
}

function private function_e9b94dd72f4422f6(var_e71993bad4d6941a) {
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"base");
}

function private function_94eac324ef8bd1c7(var_e71993bad4d6941a) {
  self notify(#"hash_7b1506d7be4b81a1");
  self endon(#"hash_7b1506d7be4b81a1");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_fa73a2738dc853c1 = var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_3ea570ed347afd4c;
  function_c06e22ac1971702d(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_eb224dad7a287f3a;
  function_c06e22ac1971702d(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_eb224dad7a287f3a;
  function_bce7367e3b7c6a9b(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_ac80d3f41d3c555e;
  function_bce7367e3b7c6a9b(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_ac80d3f41d3c555e;
  function_3195456db42423a4(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_e41a3260efdc2a4a;
  function_32149843fc27e8d7(var_e71993bad4d6941a);
  wait var_fa73a2738dc853c1.var_9e0c6372dbdc5aaa;
  namespace_26d230c726563961::function_760dbc73d1362ab9(#"hash_db459da4a605d07f", undefined, var_e71993bad4d6941a);
}

function private function_354789391e742e23(player, penetration) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  namespace_ded8111a82138b68::function_aae76b5997fc6288(player);
}

function private function_957a6918b4d92340(var_e71993bad4d6941a) {
  var_e71993bad4d6941a.activated = 0;
  var_e71993bad4d6941a utility::function_32b24db3127bff40(#"base", var_e71993bad4d6941a.var_7de72cd6bed26644);
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"base");

  if(var_e71993bad4d6941a.deactivatefunc) {
    var_e71993bad4d6941a[[var_e71993bad4d6941a.deactivatefunc]]();
  }
}

function private function_1e5e0f1459e05657(var_e71993bad4d6941a) {
  var_e71993bad4d6941a.activated = 1;
  var_e71993bad4d6941a utility::function_32b24db3127bff40(#"base", var_e71993bad4d6941a.activestate);
  var_e71993bad4d6941a utility::function_32b24db3127bff40(var_e71993bad4d6941a.var_5df3a40f6dd794a2, #"base");

  if(var_e71993bad4d6941a.activatefunc) {
    var_e71993bad4d6941a[[var_e71993bad4d6941a.activatefunc]]();
  }
}

function private function_92e9a93997b4c80(durationseconds) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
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

function private function_f335b9e816cb6f9b(var_e71993bad4d6941a) {
  iprintlnbold("<dev string:x2dd>");
  function_c06e22ac1971702d(var_e71993bad4d6941a);
  wait 1.2;
  function_c06e22ac1971702d(var_e71993bad4d6941a);
  wait 1.2;
  function_c06e22ac1971702d(var_e71993bad4d6941a);
  wait 2;
  iprintlnbold("<dev string:x2e4>");
  function_bce7367e3b7c6a9b(var_e71993bad4d6941a);
  wait 1.2;
  function_bce7367e3b7c6a9b(var_e71993bad4d6941a);
  wait 1.2;
  function_bce7367e3b7c6a9b(var_e71993bad4d6941a);
  wait 2;
  iprintlnbold("<dev string:x2e8>");
  function_3195456db42423a4(var_e71993bad4d6941a);
  wait 1;
  function_3195456db42423a4(var_e71993bad4d6941a);
  wait 1;
  function_3195456db42423a4(var_e71993bad4d6941a);
  wait 2;
  iprintlnbold("<dev string:x2ef>");
  function_32149843fc27e8d7(var_e71993bad4d6941a);
  wait 1;
  function_32149843fc27e8d7(var_e71993bad4d6941a);
  wait 1;
  function_32149843fc27e8d7(var_e71993bad4d6941a);
}

function private function_a62924e6174e41b2(host, args) {
  foreach(var_e71993bad4d6941a in game[#"hash_afc5977efa9bd5cf"].var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    var_e71993bad4d6941a thread function_f335b9e816cb6f9b(var_e71993bad4d6941a);
  }
}

function private function_cb08ebe5746ea9cf(host, args) {
  foreach(var_e71993bad4d6941a in game[#"hash_afc5977efa9bd5cf"].var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    var_e71993bad4d6941a thread function_94eac324ef8bd1c7(var_e71993bad4d6941a);
  }
}

function private function_3a8a0dc23d62d364(host, args) {
  foreach(var_e71993bad4d6941a in game[#"hash_afc5977efa9bd5cf"].var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    function_1e5e0f1459e05657(var_e71993bad4d6941a);
  }
}

function private function_ab4b66e887c5fd07(host, args) {
  foreach(var_e71993bad4d6941a in game[#"hash_afc5977efa9bd5cf"].var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    function_957a6918b4d92340(var_e71993bad4d6941a);
  }
}

function private function_2b777fb3d23eb424(host, args) {
  foreach(var_e71993bad4d6941a in game[#"hash_afc5977efa9bd5cf"].var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
    if(var_e71993bad4d6941a.var_56211def389f795a == 1) {
      var_e71993bad4d6941a setscriptablepartstate(args[0], args[1]);
    }
  }
}

function private function_6d4831ac497ffca5(host, args) {
  var_8005b965951cc17 = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x6c>");
  var_8005b965951cc17.var_8fcf2b52f9758be6 = !var_8005b965951cc17.var_8fcf2b52f9758be6;
  level thread function_aaa3de1f1252b9c5(var_8005b965951cc17.var_8fcf2b52f9758be6);
}

function private function_aaa3de1f1252b9c5(enabled) {
  self notify(#"hash_4dfe4400d5e1c071");
  self endon(#"hash_4dfe4400d5e1c071");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    foreach(var_e71993bad4d6941a in var_cc391870082dcf41.var_ceab04bdf86e1fbc.var_ede031eed94ec85d) {
      distancesq = distancesquared(player.origin, var_e71993bad4d6941a.origin);

      if(distancesq < 5000000) {
        function_4ef14bce51cb46a0(var_e71993bad4d6941a);
      }
    }

    waitframe();
  }
}

function private function_4ef14bce51cb46a0(var_e71993bad4d6941a) {
  origin = var_e71993bad4d6941a.origin;

  if(!isDefined(var_e71993bad4d6941a.var_839601c38f7d03c3)) {
    var_e71993bad4d6941a.var_839601c38f7d03c3 = "<dev string:x2f4>" + var_e71993bad4d6941a.targetname;
  }

  if(!isDefined(var_e71993bad4d6941a.var_3ac74be058460aeb)) {
    var_e71993bad4d6941a.var_3ac74be058460aeb = "<dev string:x301>" + (var_e71993bad4d6941a.var_56211def389f795a == 1 ? "<dev string:x308>" : "<dev string:x30f>") + (var_e71993bad4d6941a.var_45f78fafefe8c95 ? "<dev string:x318>" : "<dev string:x32b>");
  }

  var_ba155a86876463f6 = "<dev string:x33e>" + (var_e71993bad4d6941a.activated ? "<dev string:x34a>" : "<dev string:x34f>");

  foreach(part in var_e71993bad4d6941a.var_f4647fe3f51dd65e) {
    debugcolor = var_e71993bad4d6941a.activated ? (0.5, 0.5, 1) : (1, 0, 0);
    drawtrigger(part, debugcolor, 1);
  }

  print3d(origin, var_e71993bad4d6941a.var_839601c38f7d03c3, (1, 1, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, -20), var_e71993bad4d6941a.var_3ac74be058460aeb, (1, 1, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, -40), var_ba155a86876463f6, (1, 1, 1), 1, 1, 1, 1);
  box(origin, 0, (0, 0, 1), 0, 1);
  drawtrigger(var_e71993bad4d6941a, (0, 0, 1), 1);
}

# /