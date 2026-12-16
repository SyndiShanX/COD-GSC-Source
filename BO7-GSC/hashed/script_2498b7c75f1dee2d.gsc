/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2498b7c75f1dee2d.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_775af9b7afedb6d1;

function function_af704fa5835178c9(var_66cdf76ec93556a0) {
  level.var_bf1316595b384341 = [];
  level.var_b29bf68fec4ea398 = var_66cdf76ec93556a0;
  utility::registersharedfunc(#"zombie", #"health_scaling_get_starting_health", &function_28795222258b3cca);
  utility::registersharedfunc(#"zombie", #"health_scaling_get_subclass_health", &function_2752feb3174ac65c);
}

function function_28795222258b3cca(scriptbundle_name, current_round = 1, var_97ec033c18291ffa = 0) {
  if(!isDefined(scriptbundle_name) || !isDefined(level.var_bf1316595b384341)) {
    return 100;
  }

  scriptbundle_name = function_80df64beed5df7f9(scriptbundle_name);

  if(!isDefined(level.var_bf1316595b384341[scriptbundle_name])) {
    level.var_bf1316595b384341[scriptbundle_name] = [];
  }

  num_players = var_97ec033c18291ffa ? 1 : level.var_b29bf68fec4ea398 ?? level.players.size;

  if(!isDefined(level.var_bf1316595b384341[scriptbundle_name][current_round][num_players])) {
    var_abae9347abb107f1 = getscriptbundle("healthscalinground:" + scriptbundle_name);
    assert(isDefined(var_abae9347abb107f1));

    if(isDefined(var_abae9347abb107f1.overridebasehealth) && isDefined(self)) {
      self.basehealth = var_abae9347abb107f1.overridebasehealth;
    }

    var_2db019d7a6312047 = var_abae9347abb107f1.var_cc106eb8f18f06bb;
    base = var_abae9347abb107f1.overridebasehealth ?? self.basehealth ?? 100;
    max = var_abae9347abb107f1.maxhealth ?? base;
    var_c719ece9b2544f68 = var_abae9347abb107f1.var_674ca87a808f9ea1;
    var_5f2a5433a56efce2 = base;

    if(current_round > 1 && isDefined(var_2db019d7a6312047)) {
      for(i = 0; i < var_2db019d7a6312047.size; i++) {
        if(current_round >= var_2db019d7a6312047[i].startround) {
          var_2b909369651addeb = var_2db019d7a6312047[i].healthadded ?? 0;

          if(isDefined(var_2db019d7a6312047[i + 1]) && current_round >= var_2db019d7a6312047[i + 1].startround) {
            var_aa3966665bf7244c = var_2db019d7a6312047[i + 1].startround - var_2db019d7a6312047[i].startround;
          } else {
            var_aa3966665bf7244c = current_round - var_2db019d7a6312047[i].startround;
          }

          var_5f2a5433a56efce2 += var_2b909369651addeb * var_aa3966665bf7244c;
          continue;
        }

        break;
      }
    }

    if(var_5f2a5433a56efce2 > max) {
      var_5f2a5433a56efce2 = max;
    }

    if(isDefined(var_c719ece9b2544f68) && num_players > 1) {
      var_5f2a5433a56efce2 += var_5f2a5433a56efce2 * (num_players - 1) * var_c719ece9b2544f68;
    }

    var_171053d32b7e9699 = 10;

    if(level.var_bf1316595b384341[scriptbundle_name].size >= var_171053d32b7e9699) {
      level.var_bf1316595b384341[scriptbundle_name] = [];
    }

    if(!isDefined(level.var_bf1316595b384341[scriptbundle_name][current_round])) {
      level.var_bf1316595b384341[scriptbundle_name][current_round] = [];
    }

    level.var_bf1316595b384341[scriptbundle_name][current_round][num_players] = int(var_5f2a5433a56efce2);
  }

  result = level.var_bf1316595b384341[scriptbundle_name][current_round][num_players];
  var_b88c029c4de7ba35 = getdvarfloat(@ "hash_a296d84ecc8ab62a", level.gametypebundle.var_6cfc57a4b0d987d ?? 1);
  result *= var_b88c029c4de7ba35;
  return result;
}

function function_769574636e4bd504(scriptbundle_name, n_round, var_dee57567d3c9b844, var_7c0dc5f1e6622459) {
  scriptbundle_name = function_80df64beed5df7f9(scriptbundle_name);
  var_abae9347abb107f1 = getscriptbundle("healthscalinground:" + scriptbundle_name);
  assert(isDefined(var_abae9347abb107f1));
  var_2db019d7a6312047 = var_abae9347abb107f1.var_cc106eb8f18f06bb;
  base = var_dee57567d3c9b844 ?? var_abae9347abb107f1.overridebasehealth;
  base = base ?? self.basehealth;

  if(!isDefined(base)) {
    base = 100;
  }

  max = var_7c0dc5f1e6622459 ?? var_abae9347abb107f1.maxhealth;

  if(!isDefined(max)) {
    max = base;
  }

  var_c719ece9b2544f68 = var_abae9347abb107f1.var_674ca87a808f9ea1;
  var_5f2a5433a56efce2 = base;
  var_4dd5f23c88147a14 = 1;
  n_index = 0;

  while(var_4dd5f23c88147a14 < n_round) {
    if(isDefined(var_2db019d7a6312047[n_index + 1].startround) && var_4dd5f23c88147a14 >= var_2db019d7a6312047[n_index + 1].startround) {
      n_index++;
    }

    if(isDefined(var_2db019d7a6312047[n_index].healthadded)) {
      var_5f2a5433a56efce2 += var_2db019d7a6312047[n_index].healthadded;
    }

    var_4dd5f23c88147a14++;
  }

  if(var_5f2a5433a56efce2 > max) {
    var_5f2a5433a56efce2 = max;
  }

  num_players = level.var_b29bf68fec4ea398 ?? level.players.size;

  if(isDefined(level.var_b7f59f63041499ca)) {
    if([[level.var_b7f59f63041499ca]](self)) {
      num_players = level.players.size;
    } else {
      num_players = level.var_b29bf68fec4ea398 ?? 1;
    }
  }

  if(isDefined(var_c719ece9b2544f68) && num_players > 1) {
    var_5f2a5433a56efce2 += var_5f2a5433a56efce2 * (num_players - 1) * var_c719ece9b2544f68;
  }

  return int(var_5f2a5433a56efce2);
}

function function_2752feb3174ac65c(subclass, n_round, var_97ec033c18291ffa = 0) {
  if(!isDefined(level.var_e159810d1803d23b)) {
    level.var_e159810d1803d23b = [];
  }

  if(isDefined(level.var_e159810d1803d23b[subclass])) {
    var_760c413890feaea9 = function_28795222258b3cca(level.var_e159810d1803d23b[subclass], n_round, var_97ec033c18291ffa);
    return var_760c413890feaea9;
  }

  utility::flag_wait("subclass_to_aitype_map_initialized");
  aitype = function_b3988325430ce242(subclass);
  assert(isDefined(aitype), "<dev string:x24>" + subclass + "<dev string:x2f>");

  if(isaitypenamevalid(aitype)) {
    var_4ab7a4138d88032a = getaitypescriptbundle(aitype);

    if(isDefined(var_4ab7a4138d88032a.zombieaisetting) && var_4ab7a4138d88032a.zombieaisetting != "") {
      var_ae133919c95de6d6 = getscriptbundlefieldvalue(getxhashasset("zombieaisettings:" + var_4ab7a4138d88032a.zombieaisetting), #"healthscriptbundle");

      if(isDefined(var_ae133919c95de6d6)) {
        var_ae133919c95de6d6 = function_80df64beed5df7f9(var_ae133919c95de6d6);
        level.var_e159810d1803d23b[subclass] = var_ae133919c95de6d6;
        var_760c413890feaea9 = function_28795222258b3cca(var_ae133919c95de6d6, n_round, var_97ec033c18291ffa);
        return var_760c413890feaea9;
      }

      assertmsg("<dev string:x24>" + subclass + "<dev string:x5e>");
      return;
    }
  }
}

function function_663107aa40ef00d1() {
  level.var_b29bf68fec4ea398 = undefined;
}

function function_f7526f8a5e2c1b0d(func) {
  level.var_b7f59f63041499ca = func;
}

function private function_80df64beed5df7f9(scriptbundle) {
  var_8d983a6167fdc6d6 = scriptbundle;

  foreach(var_e532929f86acd0f3 in level.gametypebundle.var_b608dbcf2a9c24e6 ?? []) {
    if(var_e532929f86acd0f3.originalhealth === hashcat(%"healthscalinground:", scriptbundle)) {
      var_8d983a6167fdc6d6 = var_e532929f86acd0f3.newhealth;
    }
  }

  assert(var_8d983a6167fdc6d6, "<dev string:x82>" + scriptbundle);
  return var_8d983a6167fdc6d6;
}