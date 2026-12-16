/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49ac83f84e13d6e6.gsc
**********************************************/

#using scripts\common\ai;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\utility;

#namespace namespace_c7157c2cd884c5d5;

function function_e1cb87cfea109536() {
  level utility::flag_wait("subclass_to_aitype_map_initialized");
  var_b0dd18e3624806d7 = getscriptbundlenames("zmaispawnlist");

  if(!isDefined(level.var_fb12bc7de20aceb8)) {
    level.var_fb12bc7de20aceb8 = [];
  }

  if(!isDefined(level.var_2292921b310dff03)) {
    level.var_2292921b310dff03 = [];
  }

  foreach(bundlename in var_b0dd18e3624806d7) {
    function_3275bb656b75403f(bundlename);
  }

  level utility::flag_set("build_ai_spawn_list_completed");
}

function function_3275bb656b75403f(aispawnlist) {
  level.var_fb12bc7de20aceb8[aispawnlist] = [];
  var_2a6c55cfcbe644b7 = getscriptbundle(aispawnlist);

  if(isDefined(var_2a6c55cfcbe644b7)) {
    foreach(v in var_2a6c55cfcbe644b7.aispawnlist) {
      var_99cf9b3fde8243ce = spawnStruct();
      var_c72bc39c5e17db97 = v.ailist;
      ailist = getscriptbundle("zmaispawnlist:" + var_c72bc39c5e17db97);

      if(isDefined(ailist)) {
        var_203cfbd98d07634b = hashcat(%"zmaispawnlist:", var_c72bc39c5e17db97);
        function_3275bb656b75403f(var_203cfbd98d07634b);
      }

      new_index = level.var_fb12bc7de20aceb8[aispawnlist].size;
      level.var_fb12bc7de20aceb8[aispawnlist][new_index] = var_99cf9b3fde8243ce;
      level.var_fb12bc7de20aceb8[aispawnlist][new_index].weight = v.spawnweight ?? 0;
      level.var_fb12bc7de20aceb8[aispawnlist][new_index].var_c72bc39c5e17db97 = var_c72bc39c5e17db97;
    }
  }
}

function function_8506004ffbf27011(aispawnlist) {
  var_d3adea197e95f620 = function_e0abfec4a095a04b(aispawnlist);

  if(isDefined(var_d3adea197e95f620)) {
    foreach(var_f456081bfb0d1e37 in var_d3adea197e95f620) {
      subclass = ai::function_29ab862ec4f51541(var_f456081bfb0d1e37) ?? var_f456081bfb0d1e37;
      aitype = subclass_to_aitype_map::function_7f9ebc41207674e9(subclass);

      if(isDefined(aitype)) {
        var_4ab7a4138d88032a = getaitypescriptbundle(aitype);

        if(isDefined(var_4ab7a4138d88032a.zombieaisetting)) {
          category = getscriptbundlefieldvalue(getxhashasset("zombieaisettings:" + var_4ab7a4138d88032a.zombieaisetting), #"aicategory");

          if(isDefined(category)) {
            if(level.gametypebundle.disableelites && category == "elite") {
              return;
            }

            if(!isDefined(level.var_c6d6e983c300b6f0[category])) {
              level.var_c6d6e983c300b6f0[category] = [];
            }

            level.var_c6d6e983c300b6f0[category] = arraycombineunique(level.var_c6d6e983c300b6f0[category], [subclass]);
          }
        }
      }

      level.var_2292921b310dff03 = arraycombineunique(level.var_2292921b310dff03, [subclass]);
    }
  }
}

function function_d34f63bc9c24e432(aispawnlist) {
  ailist = aispawnlist;

  if(!isDefined(level.var_fb12bc7de20aceb8[aispawnlist])) {
    var_c72bc39c5e17db97 = aispawnlist;
    ailist = hashcat(%"zmaispawnlist:", aispawnlist);
  }

  if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
    total_weight = 0;

    foreach(var_99cf9b3fde8243ce in level.var_fb12bc7de20aceb8[ailist]) {
      total_weight += var_99cf9b3fde8243ce.weight;
    }

    total_weight = int(total_weight);

    if(total_weight < 1) {
      total_weight = 1;
    }

    var_164788a54921f155 = randomint(total_weight);
    var_1cbbff3b938a1a88 = 0;

    foreach(var_99cf9b3fde8243ce in level.var_fb12bc7de20aceb8[ailist]) {
      var_1cbbff3b938a1a88 += var_99cf9b3fde8243ce.weight;

      if(var_164788a54921f155 <= var_1cbbff3b938a1a88) {
        var_c72bc39c5e17db97 = var_99cf9b3fde8243ce.var_c72bc39c5e17db97;
        ailist = hashcat(%"zmaispawnlist:", var_c72bc39c5e17db97);

        if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
          var_c72bc39c5e17db97 = function_d34f63bc9c24e432(var_c72bc39c5e17db97);
        }

        var_c72bc39c5e17db97 = function_3fbdda7b775ce416(var_c72bc39c5e17db97);
        return var_c72bc39c5e17db97;
      }
    }

    return;
  }

  aispawnlist = function_3fbdda7b775ce416(aispawnlist);
  return aispawnlist;
}

function function_3925bfe0a9aed36d(aispawnlist, index) {
  ailist = aispawnlist;

  if(!isDefined(level.var_fb12bc7de20aceb8[aispawnlist])) {
    ailist = hashcat(%"zmaispawnlist:", aispawnlist);
  }

  if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
    if(level.var_fb12bc7de20aceb8[ailist][index].weight > 0) {
      return level.var_fb12bc7de20aceb8[ailist][index].var_c72bc39c5e17db97;
    }
  }
}

function function_cfe336af64fbc449(aispawnlist, aisubclass) {
  ailist = aispawnlist;

  if(!isDefined(level.var_fb12bc7de20aceb8[aispawnlist])) {
    var_c72bc39c5e17db97 = aispawnlist;
    ailist = hashcat(%"zmaispawnlist:", aispawnlist);
  }

  if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
    foreach(var_99cf9b3fde8243ce in level.var_fb12bc7de20aceb8[ailist]) {
      var_c72bc39c5e17db97 = var_99cf9b3fde8243ce.var_c72bc39c5e17db97;
      ailist = hashcat(%"zmaispawnlist:", var_c72bc39c5e17db97);

      if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
        return function_cfe336af64fbc449(var_c72bc39c5e17db97, aisubclass);
      }

      var_c72bc39c5e17db97 = function_3fbdda7b775ce416(var_c72bc39c5e17db97);
      return (var_c72bc39c5e17db97 == aisubclass);
    }

    return;
  }

  aispawnlist = function_3fbdda7b775ce416(var_c72bc39c5e17db97);
  return aispawnlist == aisubclass;
}

function function_f566149de5039773(aispawnlist) {
  if(!isDefined(level.var_fb12bc7de20aceb8[aispawnlist])) {
    var_c72bc39c5e17db97 = aispawnlist;
    ailist = hashcat(%"zmaispawnlist:", aispawnlist);
  }

  if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
    if(level.var_fb12bc7de20aceb8[ailist].size <= 0) {
      return false;
    }

    foreach(var_99cf9b3fde8243ce in level.var_fb12bc7de20aceb8[ailist]) {
      var_c72bc39c5e17db97 = var_99cf9b3fde8243ce.var_c72bc39c5e17db97;
      ailist = hashcat(%"zmaispawnlist:", var_c72bc39c5e17db97);

      if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
        if(!function_f566149de5039773(ailist)) {
          return false;
        }
      }

      return true;
    }
  }

  return true;
}

function function_e0abfec4a095a04b(aispawnlist) {
  var_73a56df61d877b3b = [];
  ailist = aispawnlist;

  if(!isDefined(level.var_fb12bc7de20aceb8[aispawnlist])) {
    var_c72bc39c5e17db97 = aispawnlist;
    ailist = hashcat(%"zmaispawnlist:", aispawnlist);
  }

  if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
    foreach(var_99cf9b3fde8243ce in level.var_fb12bc7de20aceb8[ailist]) {
      var_c72bc39c5e17db97 = var_99cf9b3fde8243ce.var_c72bc39c5e17db97;
      ailist = hashcat(%"zmaispawnlist:", var_c72bc39c5e17db97);

      if(isDefined(level.var_fb12bc7de20aceb8[ailist])) {
        foreach(ai_subclass in function_e0abfec4a095a04b(var_c72bc39c5e17db97)) {
          ai_subclass = function_3fbdda7b775ce416(ai_subclass);
          var_73a56df61d877b3b = arraycombineunique(var_73a56df61d877b3b, [ai_subclass]);
        }

        continue;
      }

      var_c72bc39c5e17db97 = function_3fbdda7b775ce416(var_c72bc39c5e17db97);
      var_73a56df61d877b3b = arraycombineunique(var_73a56df61d877b3b, [var_c72bc39c5e17db97]);
    }
  } else {
    aispawnlist = function_3fbdda7b775ce416(aispawnlist);
    var_73a56df61d877b3b = arraycombineunique(var_73a56df61d877b3b, [aispawnlist]);
  }

  return var_73a56df61d877b3b;
}

function function_e05919b47b9a0cda(aicategory) {
  if(isDefined(aicategory)) {
    if(isDefined(level.var_c6d6e983c300b6f0[aicategory])) {
      return level.var_c6d6e983c300b6f0[aicategory];
    }
  }

  if(isDefined(level.var_2292921b310dff03)) {
    return level.var_2292921b310dff03;
  }

  return [];
}

function private function_3fbdda7b775ce416(subclass) {
  if(isDefined(level.var_c35151c62aaf033d)) {
    return (level.var_c35151c62aaf033d[subclass] ?? subclass);
  }

  var_6aa2d0ca4bccbcce = getDvar(@ "hash_5b9f8512308d472a");

  if(var_6aa2d0ca4bccbcce.size > 0) {
    level.var_c35151c62aaf033d = [];
    var_858b41882e4314cb = strtok(var_6aa2d0ca4bccbcce, "|");

    foreach(var_6aa2d0ca4bccbcce in var_858b41882e4314cb) {
      var_7e805f0be2c3e677 = strtok(var_6aa2d0ca4bccbcce, "->");

      if(var_7e805f0be2c3e677.size == 2) {
        level.var_c35151c62aaf033d[var_7e805f0be2c3e677[0]] = var_7e805f0be2c3e677[1];
      }
    }

    return (level.var_c35151c62aaf033d[subclass] ?? subclass);
  }

  return subclass;
}