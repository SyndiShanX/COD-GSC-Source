/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d10c19a2fe783a4.gsc
**********************************************/

#using script_48554021bb847168;
#using scripts\common\devgui;
#using scripts\mp\utility\game_utility;

#namespace namespace_1fd4452aa332cfa1;

function function_8293db8aedeb9b3a(var_d36496ca8bd7eb0e) {
  if(level.var_94063039d65633b2) {
    return;
  }

  if(!isDefined(level.var_a8064c9ab36b1d80) || level.var_a8064c9ab36b1d80.size == 0) {
    assertmsg("<dev string:x24>" + "<dev string:x9a>");
    return;
  } else {
    level.var_94063039d65633b2 = 1;
  }

  level.var_a03d72ea900a0243 = "<dev string:xb9>" + game_utility::getmapname() + "<dev string:xce>";
  Files = function_73796ddfbc223146(level.var_a03d72ea900a0243, "<dev string:xe5>" + "<dev string:xe7>");

  if(Files.size > 0) {
    level.var_d3d07ca20d34a94 = Files[0];
  } else {
    level.var_d3d07ca20d34a94 = game_utility::getmapname() + "<dev string:xec>" + var_d36496ca8bd7eb0e + "<dev string:xe7>";
  }

  generatefile(level.var_d3d07ca20d34a94);
  function_9439acf0975f6414(level.var_d3d07ca20d34a94);
  generatefile(level.var_d3d07ca20d34a94, 1);
  devgui::function_9082edeb5db93280("<dev string:xee>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x106>", "<dev string:x110>", &function_c032afbc04156146);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x128>", "<dev string:x138>", &function_9439acf0975f6414);
  devgui::function_77df7fe7dd273e10();
  namespace_ea83ef75335221dd::function_52defaf90913e64f("<dev string:xee>" + "<dev string:x143>", "<dev string:x154>", var_d36496ca8bd7eb0e, "<dev string:xe7>", function_af8076a398f00983(), &function_51c52a494f7db380);
}

function function_61aca03884a23108(fieldkey, fieldname, default_value) {
  if(!level.var_94063039d65633b2) {
    return;
  }

  if(isDefined(level.var_a8064c9ab36b1d80[fieldkey])) {
    if(isDefined(level.var_a8064c9ab36b1d80[fieldkey][fieldname])) {
      return level.var_a8064c9ab36b1d80[fieldkey][fieldname][1];
    }
  }

  iprintlnbold("<dev string:x16a>" + fieldname + "<dev string:x184>" + fieldkey + "<dev string:x194>");
  return default_value;
}

function function_cf35ac7ba2861345(keyname, fieldname, default_value) {
  if(level.var_94063039d65633b2) {
    iprintln("<dev string:x197>");
    return;
  }

  if(!isDefined(level.var_a8064c9ab36b1d80)) {
    level.var_a8064c9ab36b1d80 = [];
  }

  if(!isDefined(level.var_a8064c9ab36b1d80[keyname])) {
    level.var_a8064c9ab36b1d80[keyname] = [];
  }

  field_type = undefined;

  if(isvector(default_value)) {
    field_type = "<dev string:x1d4>";
  } else if(isstring(default_value) && (default_value == "<dev string:x1db>" || default_value == "<dev string:x1e0>")) {
    default_value = default_value == "<dev string:x1db>" ? 1 : 0;
    field_type = "<dev string:x1e6>";
  } else if(isnumber(default_value)) {
    field_type = "<dev string:x1eb>";
  } else if(isstring(default_value)) {
    field_type = "<dev string:x1f2>";
  } else {
    assertmsg("<dev string:x1f9>" + fieldname);
    return;
  }

  level.var_a8064c9ab36b1d80[keyname][fieldname] = createfield(field_type, default_value);
}

function function_c032afbc04156146() {
  fileid = function_b70280649f0c0c0d(level.var_d3d07ca20d34a94, "<dev string:x238>", function_af8076a398f00983());
  filecontent = function_a865c969ccd16b89(fileid);
  function_9c33c17f1c093741(fileid);

  if(filecontent == "<dev string:x23d>") {
    generatefile(level.var_d3d07ca20d34a94);
  }

  function_de6ee02f9fb0e262(function_af8076a398f00983() + "<dev string:x23e>" + level.var_d3d07ca20d34a94);
}

function function_af8076a398f00983() {
  return level.var_a03d72ea900a0243;
}

function function_82df6c443205500d(callback) {
  if(!isDefined(level.var_2c66786a3e860cc5)) {
    level.var_2c66786a3e860cc5 = [];
  }

  level.var_2c66786a3e860cc5[level.var_2c66786a3e860cc5.size] = callback;
}

function private function_51c52a494f7db380(params) {
  file_name = params[0];
  var_e7b722ea507bc4c1 = params[1];
  level.var_d3d07ca20d34a94 = file_name;
  function_9439acf0975f6414(file_name, var_e7b722ea507bc4c1);
  iprintlnbold("<dev string:x240>" + file_name + "<dev string:x258>");
}

function function_b0ecf413fdb8413e(file_name, var_e7b722ea507bc4c1) {
  function_51c52a494f7db380([file_name, var_e7b722ea507bc4c1]);
}

function private function_a4ab247b2432ef85(fieldkey, fieldname, value) {
  if(isDefined(level.var_a8064c9ab36b1d80[fieldkey])) {
    if(isDefined(level.var_a8064c9ab36b1d80[fieldkey][fieldname])) {
      field_type = level.var_a8064c9ab36b1d80[fieldkey][fieldname][0];

      if(field_type == "<dev string:x1d4>") {
        vector_string = "<dev string:x23d>";

        for(i = 0; i < value.size; i++) {
          if(value[i] != "<dev string:x25a>" && value[i] != "<dev string:x25c>") {
            vector_string += value[i];
          }
        }

        vector_array = strtoksubstr(vector_string, "<dev string:x25e>");

        if(vector_array.size != 3) {
          iprintlnbold("<dev string:x260>" + fieldkey + "<dev string:x277>" + fieldname + "<dev string:x27c>");
          return;
        }

        vector = (float(vector_array[0]), float(vector_array[1]), float(vector_array[2]));
        value = vector;
      } else if(field_type == "<dev string:x1f2>") {
        if(!isstring(value)) {
          value = string(value);
        }
      } else if(field_type == "<dev string:x1e6>") {
        value = int(value);

        if(value != 0) {
          value = 1;
        }
      } else {
        value = float(value);
      }

      level.var_a8064c9ab36b1d80[fieldkey][fieldname][1] = value;
      return;
    }
  }

  iprintln("<dev string:x2cb>" + fieldkey + "<dev string:x2fa>" + fieldname);
}

function private createfield(type, default_value) {
  valid_value = 0;

  switch (type) {
    case #"hash_2dd1902ee3b54300":
      valid_value = isnumber(default_value);

      if(!valid_value) {
        default_value = 0;
      }

      break;
    case #"hash_7e95f72ed09f139d":
      valid_value = isnumber(default_value) && (default_value == 1 || default_value == 0);

      if(!valid_value) {
        default_value = 0;
      }

      break;
    case #"hash_a08ace5b3c23c762":
      valid_value = isvector(default_value);

      if(!valid_value) {
        default_value = (0, 0, 0);
      }

      break;
    case #"hash_2ac140ce3b5ea398":
      valid_value = isstring(default_value);

      if(!valid_value) {
        default_value = "<dev string:x23d>";
      }

      break;
  }

  if(!valid_value) {
    assertmsg("<dev string:x304>" + default_value + "<dev string:x30d>" + type + "<dev string:x194>");
  }

  return [type, default_value];
}

function private function_e4d37c4d807d6553(char) {
  return char == "<dev string:x23d>" || char == "<dev string:x330>" || char == "<dev string:x332>" || char == "<dev string:x334>";
}

function private generatefile(file_name, var_736d7592e5d30d02) {
  if(!isDefined(var_736d7592e5d30d02)) {
    var_736d7592e5d30d02 = 0;
  }

  file_id = function_b70280649f0c0c0d(file_name, "<dev string:x238>", function_af8076a398f00983());
  file_content = function_a865c969ccd16b89(file_id);
  function_9c33c17f1c093741(file_id);
  file_id = function_b70280649f0c0c0d(file_name, "<dev string:x336>", function_af8076a398f00983());
  var_655235713534028d = 0;

  for(i = 0; i < file_content.size; i++) {
    if(!function_e4d37c4d807d6553(file_content[i])) {
      var_655235713534028d = 1;
      break;
    }
  }

  var_29a3069c6fb7e274 = [];

  if(var_655235713534028d && !var_736d7592e5d30d02) {
    var_b800577835e0617 = function_702947ec4482d226(file_content);

    for(i = 0; i < var_b800577835e0617.size; i++) {
      word_found = function_ca79c567aef372c1(var_b800577835e0617[i]);
      var_29a3069c6fb7e274[word_found] = 1;
    }

    function_ca002d660d981cd(file_id, file_content);
  } else {
    var_a193dfe560a99000 = "<dev string:x23d>";

    for(i = 0; i < 2; i++) {
      var_a193dfe560a99000 += "<dev string:x33c>";
    }

    var_eb2031c228d5670a = var_a193dfe560a99000 + "<dev string:x33e>" + var_a193dfe560a99000 + "<dev string:x35e>" + var_a193dfe560a99000 + "<dev string:x38b>" + var_a193dfe560a99000 + "<dev string:x38f>" + var_a193dfe560a99000 + "<dev string:x3f4>" + var_a193dfe560a99000 + "<dev string:x458>" + "<dev string:xee>" + "<dev string:x128>" + "<dev string:x4a8>";

    if(issubstr(file_content, var_eb2031c228d5670a) || file_content.size == 0) {
      function_ca002d660d981cd(file_id, var_eb2031c228d5670a);
    }
  }

  foreach(fieldkey, fieldarrays in level.var_a8064c9ab36b1d80) {
    if(isDefined(var_29a3069c6fb7e274[fieldkey])) {
      continue;
    }

    function_ca002d660d981cd(file_id, "<dev string:x4ac>");
    function_ca002d660d981cd(file_id, "<dev string:x4ae>" + fieldkey + "<dev string:xe5>");
    function_ca002d660d981cd(file_id, "<dev string:x23d>");

    foreach(fieldname, var_770b777d9e54c875 in fieldarrays) {
      function_ca002d660d981cd(file_id, "<dev string:x4b1>" + var_770b777d9e54c875[0] + "<dev string:x4b4>" + fieldname + "<dev string:x4b7>" + var_770b777d9e54c875[1]);
    }

    function_ca002d660d981cd(file_id, "<dev string:x258>");
  }

  function_9c33c17f1c093741(file_id);
}

function function_9439acf0975f6414(file_name, var_e7b722ea507bc4c1) {
  if(!isDefined(file_name)) {
    file_name = undefined;
  }

  if(!isDefined(var_e7b722ea507bc4c1)) {
    var_e7b722ea507bc4c1 = undefined;
  }

  if(!level.var_94063039d65633b2) {
    iprintlnbold("<dev string:x4ba>");
    return;
  }

  if(!isDefined(file_name)) {
    file_name = level.var_d3d07ca20d34a94;
  }

  if(!isDefined(var_e7b722ea507bc4c1)) {
    var_e7b722ea507bc4c1 = function_af8076a398f00983();
  }

  file_id = function_b70280649f0c0c0d(file_name, "<dev string:x238>", function_af8076a398f00983());
  file_content = function_a865c969ccd16b89(file_id);
  function_9c33c17f1c093741(file_id);

  if(file_content == "<dev string:x23d>") {
    return;
  }

  var_bc3df8a78a04f4f4 = function_702947ec4482d226(file_content);

  for(i = 0; i < var_bc3df8a78a04f4f4.size; i++) {
    key = function_ca79c567aef372c1(var_bc3df8a78a04f4f4[i]);
    var_ca9b1aa2c0533531 = var_bc3df8a78a04f4f4[i];
    currentline = "<dev string:x23d>";
    var_7280ac4f5f28ea1b = [];

    for(j = 0; j < var_ca9b1aa2c0533531.size; j++) {
      if((var_ca9b1aa2c0533531[j] == "<dev string:x334>" || j == var_ca9b1aa2c0533531[j].size - 1) && currentline != "<dev string:x23d>") {
        var_7280ac4f5f28ea1b[var_7280ac4f5f28ea1b.size] = currentline;
        currentline = "<dev string:x23d>";
        continue;
      }

      currentline += var_ca9b1aa2c0533531[j];
    }

    foreach(line in var_7280ac4f5f28ea1b) {
      if(line == "<dev string:x23d>") {
        continue;
      }

      var_2f8b36bdfe337c4f = 0;
      var_fc46431ca6afdde0 = 0;

      for(j = 0; j < line.size; j++) {
        if(line[j] == "<dev string:x33c>") {
          var_2f8b36bdfe337c4f++;

          if(var_2f8b36bdfe337c4f == 2) {
            var_fc46431ca6afdde0 = 1;
            break;
          }

          continue;
        }

        if(!function_e4d37c4d807d6553(line[j])) {
          var_fc46431ca6afdde0 = 0;
          break;
        }

        var_2f8b36bdfe337c4f = 0;
      }

      if(var_fc46431ca6afdde0) {
        continue;
      }

      foundfieldname = "<dev string:x23d>";
      foundvalue = "<dev string:x23d>";
      foundcolon = 0;
      var_df41fb25c76dda76 = strtoksubstr(line, "<dev string:x4f3>");

      if(var_df41fb25c76dda76.size == 2) {
        foundcolon = 1;
        foundfieldname = var_df41fb25c76dda76[0];
        foundvalue = var_df41fb25c76dda76[1];
      }

      if(!foundcolon) {
        continue;
      }

      var_92425fd5af16a28a = "<dev string:x23d>";
      var_6fccc662769ba5b1 = 0;

      for(j = 0; j < foundfieldname.size; j++) {
        char = foundfieldname[j];

        if(char == "<dev string:x25c>" || char == "<dev string:x25a>") {
          var_6fccc662769ba5b1 = !var_6fccc662769ba5b1;
          continue;
        }

        if(var_6fccc662769ba5b1) {
          continue;
        }

        if(!function_e4d37c4d807d6553(char)) {
          var_92425fd5af16a28a += foundfieldname[j];
        }
      }

      function_a4ab247b2432ef85(key, var_92425fd5af16a28a, foundvalue);
    }
  }

  if(isDefined(level.var_2c66786a3e860cc5)) {
    foreach(callback in level.var_2c66786a3e860cc5) {
      [[callback]](level.player);
    }
  }

  iprintlnbold("<dev string:x4f5>");
}

function private function_702947ec4482d226(file_content) {
  var_7b1bffcf258a1e77 = [];
  contentfound = "<dev string:x23d>";
  var_9fe74b5728c3b7ab = 0;

  for(i = 0; i < file_content.size; i++) {
    if(file_content[i] == "<dev string:x4ac>" && !var_9fe74b5728c3b7ab) {
      var_9fe74b5728c3b7ab = 1;
      continue;
    }

    if(!var_9fe74b5728c3b7ab) {
      continue;
    }

    if(file_content[i] == "<dev string:x258>" && var_9fe74b5728c3b7ab) {
      var_9fe74b5728c3b7ab = 0;
      var_7b1bffcf258a1e77[var_7b1bffcf258a1e77.size] = contentfound;
      contentfound = "<dev string:x23d>";
      continue;
    }

    contentfound += file_content[i];
  }

  return var_7b1bffcf258a1e77;
}

function private function_ca79c567aef372c1(var_a651d2c1392b36cb) {
  word_found = "<dev string:x23d>";
  var_7dc5f847d1651226 = 0;

  for(i = 0; i < var_a651d2c1392b36cb.size; i++) {
    if(var_a651d2c1392b36cb[i] == "<dev string:xe5>" && !var_7dc5f847d1651226) {
      var_7dc5f847d1651226 = !var_7dc5f847d1651226;
      continue;
    }

    if(!var_7dc5f847d1651226) {
      continue;
    }

    if(var_a651d2c1392b36cb[i] == "<dev string:xe5>") {
      break;
    }

    word_found += var_a651d2c1392b36cb[i];
  }

  return word_found;
}

# /