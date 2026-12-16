/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7efd4781fb8581bf.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_62b7f420ce3bac05;

function private autoexec function_8863d9abf1275e6f() {
  utility::registersharedfunc(#"hash_876a0899aab156d5", #"hash_75beb6489f29aa4e", &function_762ab969628bce83, 1);
  utility::registersharedfunc(#"hash_876a0899aab156d5", #"hash_a069f793edaa185b", &function_c0dd3dced737ded5, 1);
  utility::registersharedfunc(#"hash_876a0899aab156d5", #"hash_7d8a84e33916f544", &function_c0750097b3155a30, 1);
  utility::registersharedfunc(#"hash_876a0899aab156d5", #"hash_1de60ae651af6647", &function_49bb60ecabc12964, 1);
  level thread function_b7c293ccd527f62e();
}

function function_b7c293ccd527f62e() {
  if(utility::issp()) {
    while(!isDefined(level.player)) {
      waitframe();
    }

    level thread function_3090a16a95f12d04();
  }

  if(utility::ismp()) {
    level utility::flag_wait("onStartGameTypeFinished");
    level thread function_3090a16a95f12d04();
  }

  entries = function_c64ab000988193f4();

  if(entries.size > 0) {
    function_7d5ca2dcecba4c1f(entries);
  }
}

function function_3090a16a95f12d04() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x55>", &function_96cf7cadb6e8fce4, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6a>", "<dev string:x80>", &function_deeaed64de83e335, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_96cf7cadb6e8fce4() {
  function_b7c57f6baee6afa0(1);
}

function function_deeaed64de83e335() {
  function_b7c57f6baee6afa0(0);
}

function function_b7c57f6baee6afa0(toggle) {
  var_a311c3b771133106 = getaiarray("axis", "allies", "neutral");

  if(var_a311c3b771133106.size > 0) {
    squads = [];

    foreach(ai in var_a311c3b771133106) {
      squadid = function_8398629a6c526ce3(ai);

      if(isDefined(squadid)) {
        squads[squads.size] = squadid;
      }
    }
  }

  if(squads.size > 0) {
    if(toggle) {
      foreach(squad in squads) {
        function_16c1558e19baa945(squad, "show");
      }

      return;
    }

    foreach(squad in squads) {
      function_16c1558e19baa945(squad, "hide");
    }
  }
}

function function_c0dd3dced737ded5() {
  var_4ff3b087da7c9d3f = self.var_80c39a64c7a0542f ?? 0;
  return var_4ff3b087da7c9d3f;
}

function function_c0750097b3155a30() {
  plan = self.var_46bdb508bb396b63 ?? "no_plan_found";
  return plan;
}

function function_16c1558e19baa945(squadid, var_1f58d863b28e0922 = "show") {
  squadmembers = aigetsquadmembers(squadid);

  if(squadmembers.size > 0) {
    for(i = 0; i < squadmembers.size; i++) {
      m = squadmembers[i];

      if(isalive(m) && isai(m)) {
        if(var_1f58d863b28e0922 == "show") {
          if(!m.var_597c2ce6e8b71052 || m.var_597c2ce6e8b71052 == 0) {
            m thread function_116c1b7b64587f03("show");
          }

          continue;
        }

        if(var_1f58d863b28e0922 == "hide") {
          m thread function_116c1b7b64587f03("hide");
        }
      }
    }
  }
}

function function_116c1b7b64587f03(var_1f58d863b28e0922) {
  self endon(#"died");
  self endon(#"hash_95c389a4ac96e9b6");
  level endon(#"death_or_disconnect");

  if(var_1f58d863b28e0922 == "hide") {
    self.var_597c2ce6e8b71052 = 0;
    self notify(#"hash_95c389a4ac96e9b6");
    return;
  }

  if(var_1f58d863b28e0922 == "show") {
    self.var_597c2ce6e8b71052 = 1;

    while(true) {
      var_8bb25cabe74d6fba = [];

      if(self.var_80c39a64c7a0542f == 1) {
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "----- CURRENT PLAN INFO -----";
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Current Plan: " + self.var_46bdb508bb396b63;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Plan Started at : " + self.var_3ff22181f0a22c31;
        var_49fb1db9fc06af31 = gettime() - self.var_3ff22181f0a22c31;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Time since plan began: " + var_49fb1db9fc06af31;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "";
      }

      if(self.var_e3654728bbccc2e9) {
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "----- PREVIOUS PLAN INFO -----";
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Previous Plan: " + self.var_e3654728bbccc2e9;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Previous Plan Outcome: " + self.var_64420db31bd19536;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Previous Plan Completed at: " + self.var_d1f9ff4a404fc68c;
        var_71407aa4ee561516 = self.var_857ec3bef1784b5e / 1000;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Previous Plan Duration: " + self.var_857ec3bef1784b5e + " ms " + var_71407aa4ee561516 + "s";
        var_8912f8051fac9fbd = gettime() - self.var_d1f9ff4a404fc68c;
        var_a2b38b4ddc708a3e = var_8912f8051fac9fbd / 1000;
        var_8bb25cabe74d6fba[var_8bb25cabe74d6fba.size] = "Time since Previous Plan Completed: " + var_8912f8051fac9fbd + " ms " + var_a2b38b4ddc708a3e + "s";
      }

      if(var_8bb25cabe74d6fba.size > 0) {
        var_cfa93465fcdbc02 = 8;
        var_da4fd80087a5ad34 = 40;

        for(i = 0; i < var_8bb25cabe74d6fba.size; i++) {
          var_246f7150dba5b62f = var_da4fd80087a5ad34 + (i + 1) * var_cfa93465fcdbc02;

          print3d(self.origin - (0, 0, var_246f7150dba5b62f), var_8bb25cabe74d6fba[i], (255, 255, 255), 1, 0.45, 1, 1);
        }
      } else {
        print3d(self.origin - (0, 0, 48), "<dev string:x96>", (200, 255, 100), 1, 0.3, 1, 1);
      }

      waitframe();
    }
  }
}

function function_5dcf92b256737f3(var_f30d03cf6f10b0f6 = 0) {
  level endon(#"death_or_disconnect");
  self endon(#"death");
  self endon(#"hash_dff53cf548cc495f");
  resultarray = ["plan_complete", "plan_failed"];
  result = utility::waittill_any_in_array_return(resultarray);
  self notify(#"hash_2b0429b881955c22");
  self.var_64420db31bd19536 = result;
  self.var_506665ba6d5fab5b = self.var_3ff22181f0a22c31;
  self.var_d1f9ff4a404fc68c = gettime();
  self.var_857ec3bef1784b5e = self.var_d1f9ff4a404fc68c - self.var_506665ba6d5fab5b;
  self.var_de890ec6841b650c = self.var_e6f77a8052580740;
  self.var_e3654728bbccc2e9 = self.var_46bdb508bb396b63;
  self.var_46bdb508bb396b63 = undefined;
  self.var_e6f77a8052580740 = undefined;
  self.var_80c39a64c7a0542f = 0;
  var_e90b17fa13354008 = self.var_de890ec6841b650c;
  var_7bb11d8b08372b74 = [];

  if(self.skitvars) {
    for(i = 0; i < self.skitvars.size; i++) {
      var_6c1176d67596327b = self.skitvars[i].planid ?? undefined;

      if(var_6c1176d67596327b && var_6c1176d67596327b == var_e90b17fa13354008) {
        if(self.skitvars[i].var_89e39ca8d7769234.size > 0) {
          foreach(var in self.skitvars[i].var_89e39ca8d7769234) {
            var_7bb11d8b08372b74[var_7bb11d8b08372b74.size] =
              var;
          }
        }
      }
    }
  }

  if(var_7bb11d8b08372b74.size > 0) {
    self notify(#"hash_a03124cbb2068c1f", var_7bb11d8b08372b74);
    waitframe();
    self notify(result);
  } else {
    self notify(result);
  }

  if(var_f30d03cf6f10b0f6) {
    thread function_99f6a198cc949732(self.var_e3654728bbccc2e9, result);
  }
}

function function_99f6a198cc949732(plan, result) {
  duration = 1000 / getframeduration();
  var_9a39a99f9cb28bb3 = duration * 5;
  var_99d959f42adc0a2 = result == "plan_complete" ? (0, 255, 0) : (255, 0, 0);

  print3d(self.origin + (0, 0, 90), "<dev string:xa9>", var_99d959f42adc0a2, 1, 0.5, int(var_9a39a99f9cb28bb3), 1);

  print3d(self.origin + (0, 0, 80), "<dev string:xbb>" + result, var_99d959f42adc0a2, 1, 0.5, int(var_9a39a99f9cb28bb3), 1);
}

function function_49bb60ecabc12964(squadid) {
  squadmembers = aigetsquadmembers(squadid);

  foreach(guy in squadmembers) {
    if(!isDefined(self.var_64420db31bd19536)) {
      self.var_64420db31bd19536 = "cancelled";
    }

    self.var_506665ba6d5fab5b = self.var_3ff22181f0a22c31 ?? gettime();
    self.var_d1f9ff4a404fc68c = gettime();
    self.var_857ec3bef1784b5e = self.var_d1f9ff4a404fc68c - self.var_506665ba6d5fab5b;
    self.var_de890ec6841b650c = self.var_e6f77a8052580740 ?? undefined;
    self.var_e3654728bbccc2e9 = self.var_46bdb508bb396b63 ?? undefined;
    self.var_46bdb508bb396b63 = undefined;
    self.var_e6f77a8052580740 = undefined;
    self.var_80c39a64c7a0542f = 0;
  }

  function_abcedea98b0ac426(squadid);
}

function function_762ab969628bce83(planname, squadid, dictionary, showdebug = 0) {
  squadmembers = aigetsquadmembers(squadid);

  foreach(guy in squadmembers) {
    if(showdebug) {
      guy thread function_44c9f07d7d61e200(planname);
    }

    guy thread function_5dcf92b256737f3();
  }

  thread function_9c8748f5d099c17e(planname, squadid, dictionary);

  for(i = 0; i < squadmembers.size; i++) {
    member = squadmembers[i];

    if(member.var_46bdb508bb396b63) {
      member.var_e3654728bbccc2e9 = member.var_46bdb508bb396b63;
    }

    if(!isDefined(member.var_e3654728bbccc2e9)) {
      member.var_e3654728bbccc2e9 = planname;
    }

    member.var_46bdb508bb396b63 = planname;
    member.var_80c39a64c7a0542f = 1;
    member.var_3ff22181f0a22c31 = gettime();
    member.var_e6f77a8052580740 = function_12feb19c70cef19b(squadid);
  }
}

function function_9c8748f5d099c17e(planname, squadid, dictionary) {
  members = aigetsquadmembers(squadid);

  foreach(ai in members) {
    ai notify(#"hash_3fb6e3f4a3aeffa4");
  }

  if(isDefined(dictionary) && dictionary.size > 0) {
    if(isDefined(dictionary[0])) {
      dictionary = function_a563fc8c652c59ef(dictionary);
    }

    function_666d01878e98cc97("htn:" + planname, squadid, dictionary);
    return;
  }

  function_666d01878e98cc97("htn:" + planname, squadid, []);
}

function function_630434bccf308ae7(planname, dictionary) {
  var_4068e7310133e6a1 = [];
  function_1ac5ea83943c78a0(planname, var_4068e7310133e6a1);
  function_6ef2443a752d94fb(var_4068e7310133e6a1, dictionary);
}

function function_1ac5ea83943c78a0(planname, keys) {
  scriptbundle = getscriptbundle("htn:" + planname);

  foreach(method in scriptbundle.root.var_f7ce9b932634414) {
    if(isDefined(method.var_6e584c7151db85ee) && method.var_6e584c7151db85ee.size > 0) {
      foreach(var_886413fba77a4029 in method.var_6e584c7151db85ee) {
        if(isDefined(var_886413fba77a4029.variant_object) && isDefined(var_886413fba77a4029.variant_object.asset)) {
          function_1ac5ea83943c78a0(var_886413fba77a4029.variant_object.asset, keys);
        }

        if(var_886413fba77a4029.variant_type == "Types_QueryWorldObject") {
          keys[var_886413fba77a4029.variant_object.targetname] = var_886413fba77a4029.variant_object.targetname;
        }
      }
    }
  }
}

function function_6ef2443a752d94fb(var_42fbdd217d9d1a68, table = []) {
  foreach(var_b5548116cb7a238b in var_42fbdd217d9d1a68) {
    entries = level.struct_class_names["targetname"][var_b5548116cb7a238b];

    if(!entries.size) {
      continue;
    }

    index = 0;

    foreach(ent in entries) {
      table[table.size] = var_b5548116cb7a238b + "_" + index;
      table[table.size] = ent.origin;
      index++;
    }
  }

  return table;
}

function function_c64ab000988193f4(entries = []) {
  var_408daf5fbc4b95e0 = level.struct_class_names["script_noteworthy"]["ai_planner_script_struct"];

  if(!var_408daf5fbc4b95e0) {
    return entries;
  }

  foreach(ent in var_408daf5fbc4b95e0) {
    entry = [];
    entry["origin"] = ent.origin;
    entry["scriptStructSearchType"] = ent.scriptStructSearchType;
    conditions = strtok(ent.var_8333a37f339e230 ?? "", ",");
    var_83748ea5492bdff1 = 0;

    foreach(condition in conditions) {
      var_7a81d46807887c1f = strtok(condition, "|");

      if(var_7a81d46807887c1f.size == 4) {
        prefix = "_condition_" + var_83748ea5492bdff1 + "_";
        entry[prefix + "name"] = var_7a81d46807887c1f[0];
        entry[prefix + "type"] = var_7a81d46807887c1f[1];
        entry[prefix + "value"] = var_7a81d46807887c1f[2];
        entry[prefix + "comparisonType"] = var_7a81d46807887c1f[3];
        var_83748ea5492bdff1++;
        continue;
      }

      assertmsg("<dev string:xc4>" + ent.origin + "<dev string:xf0>" + condition + "<dev string:x13c>");
    }

    entry["conditionCount"] = var_83748ea5492bdff1;
    effects = strtok(ent.var_205db768fbfd7b98 ?? "", ",");
    var_1102da4c2d868e45 = 0;

    foreach(effect in effects) {
      var_79d0ed2a92abf693 = strtok(effect, "|");

      if(var_79d0ed2a92abf693.size == 4) {
        prefix = "_effect_" + var_1102da4c2d868e45 + "_";
        entry[prefix + "name"] = var_79d0ed2a92abf693[0];
        entry[prefix + "type"] = var_79d0ed2a92abf693[1];
        entry[prefix + "value"] = var_79d0ed2a92abf693[2];
        entry[prefix + "comparisonType"] = var_79d0ed2a92abf693[3];
        var_1102da4c2d868e45++;
        continue;
      }

      assertmsg("<dev string:x13e>" + ent.origin + "<dev string:xf0>" + effect + "<dev string:x13c>");
    }

    entry["effectCount"] = var_1102da4c2d868e45;
    entries[entries.size] = entry;
  }

  return entries;
}

function function_44c9f07d7d61e200(planname) {
  self endon(#"died");
  showtime = 5000;
  time = getframeduration();
  var_1981f4325a44e4c5 = showtime / time;
  var_1981f4325a44e4c5 = int(var_1981f4325a44e4c5);

  while(true) {
    self waittill(#"hash_3fb6e3f4a3aeffa4");

    print3d(self.origin + (0, 0, 100), "<dev string:x167>" + planname, (255, 255, 255), 1, 0.5, var_1981f4325a44e4c5, 1);

    utility::waittill_any("plan_complete", "plan_failed");

    print3d(self.origin + (0, 0, 70), "<dev string:x176>" + planname, (255, 255, 255), 1, 0.5, var_1981f4325a44e4c5, 1);
  }
}

function function_a563fc8c652c59ef(var_fd4487362afe0834) {
  var_b4dbb6a8e589523b = [];
  i = 0;

  while(i < var_fd4487362afe0834.size) {
    assert(isDefined(var_fd4487362afe0834[i + 1]));
    datatype = undefined;

    if(var_fd4487362afe0834[i + 1] === "boolTrue") {
      datatype = "boolTrue";
    } else if(var_fd4487362afe0834[i + 1] === "boolFalse") {
      datatype = "boolFalse";
    } else if(isstring(var_fd4487362afe0834[i + 1])) {
      datatype = "string";
    } else if(isint(var_fd4487362afe0834[i + 1])) {
      datatype = "int";
    } else if(isvector(var_fd4487362afe0834[i + 1])) {
      datatype = "vector";
    }

    if(datatype == "boolTrue") {
      var_b4dbb6a8e589523b[var_fd4487362afe0834[i]] = ["bool", 1];
    } else if(datatype == "boolFalse") {
      var_b4dbb6a8e589523b[var_fd4487362afe0834[i]] = ["bool", 0];
    } else {
      var_b4dbb6a8e589523b[var_fd4487362afe0834[i]] = [datatype, var_fd4487362afe0834[i + 1]];
    }

    i += 2;
  }

  return var_b4dbb6a8e589523b;
}