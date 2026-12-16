/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\scripted_widgets.gsc
***********************************************/

#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;

#namespace scripted_widgets;

function private function_1d678e943064d3c5() {
  assert(isPlayer(self), "<dev string:x24>");
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x10a>");
  return isPlayer(self);
}

function private function_5d1d1fed7e50d260(widget_name) {
  if(!isxhashasset(widget_name)) {
    return hashcat(%"scriptedwidget:", widget_name);
  }

  return widget_name;
}

function private function_b7c625ef0b569112(name) {
  if(!isxhash(name)) {
    return getxhash(name);
  }

  return name;
}

function private function_b2e49ff7cbc3fc1c(field) {
  if(!isDefined(field)) {
    return;
  }

  return function_b7c625ef0b569112(field);
}

function private function_2ae2122ff77c7780(group_name) {
  if(!isDefined(group_name)) {
    return;
  }

  return function_b7c625ef0b569112(group_name);
}

function private function_c49c05628e6f2d4d(value) {
  return "" + value;
}

function private function_f8c3ba20ce9d047c(collection) {
  keys = [];
  var_75d2064c2942a3ad = [];
  var_efe7da4e2e1ae8f9 = [];

  if(!isDefined(collection)) {
    return keys;
  }

  foreach(key, _ in collection) {
    if(key == "__ordered_keys") {
      continue;
    }

    var_32ba14ab5f6f450 = function_c49c05628e6f2d4d(key);
    var_75d2064c2942a3ad[var_32ba14ab5f6f450] = key;
    var_efe7da4e2e1ae8f9[var_efe7da4e2e1ae8f9.size] = var_32ba14ab5f6f450;
  }

  var_efe7da4e2e1ae8f9 = arraysort(var_efe7da4e2e1ae8f9);

  foreach(_, var_32ba14ab5f6f450 in var_efe7da4e2e1ae8f9) {
    keys[keys.size] = var_75d2064c2942a3ad[var_32ba14ab5f6f450];
  }

  return keys;
}

function private function_64834a051ef008e7(archetype_data) {
  mappings = [];

  if(!isDefined(archetype_data.var_963e84379d023af2)) {
    return mappings;
  }

  var_9725521b0af612d1 = function_f8c3ba20ce9d047c(archetype_data.var_963e84379d023af2);

  for(var_25fe1adc212eab67 = 0; var_25fe1adc212eab67 < var_9725521b0af612d1.size; var_25fe1adc212eab67++) {
    var_8d946c674439ba98 = var_9725521b0af612d1[var_25fe1adc212eab67];
    var_fc4307a62e362e81 = archetype_data.var_963e84379d023af2[var_8d946c674439ba98];
    var_724e4890191dd5ea = var_fc4307a62e362e81.var_724e4890191dd5ea ?? var_8d946c674439ba98;

    if(!isDefined(var_724e4890191dd5ea) || var_724e4890191dd5ea == "") {
      continue;
    }

    mapping = {
      #var_22ba2c5cf75665a7: 0, #var_3c682a09f8d3c70b: 0, #var_4f1f230e2dd97cb1: [], #variants: [], #name: var_724e4890191dd5ea
    };

    if(isDefined(var_fc4307a62e362e81.variants)) {
      var_6e3ed6bffccf1b00 = function_f8c3ba20ce9d047c(var_fc4307a62e362e81.variants);

      for(variant_index = 0; variant_index < var_6e3ed6bffccf1b00.size; variant_index++) {
        var_9fba5397c2277973 = var_6e3ed6bffccf1b00[variant_index];
        variant_data = var_fc4307a62e362e81.variants[var_9fba5397c2277973];
        var_ef75a235c14174bd = variant_data.var_ef75a235c14174bd ?? var_9fba5397c2277973;

        if(!isDefined(var_ef75a235c14174bd) || var_ef75a235c14174bd == "") {
          continue;
        }

        variant = {
          #var_c5ca371ec4753464: [], #type_index: variant_index + 1, #var_ef75a235c14174bd: var_ef75a235c14174bd
        };

        if(isDefined(variant_data.var_c5ca371ec4753464)) {
          var_cb015e54fc85ca24 = function_f8c3ba20ce9d047c(variant_data.var_c5ca371ec4753464);

          for(var_1ec942560f8bf9bc = 0; var_1ec942560f8bf9bc < var_cb015e54fc85ca24.size; var_1ec942560f8bf9bc++) {
            var_dd671395bfe1513f = var_cb015e54fc85ca24[var_1ec942560f8bf9bc];
            var_4caf328c8f207e7f = variant_data.var_c5ca371ec4753464[var_dd671395bfe1513f];
            var_c058535c34c1e29d = var_4caf328c8f207e7f.var_c058535c34c1e29d ?? var_dd671395bfe1513f;

            if(var_c058535c34c1e29d) {
              variant.var_c5ca371ec4753464[var_c058535c34c1e29d] = {
                #var_4ae9499cd63bfa68: var_4caf328c8f207e7f.var_4ae9499cd63bfa68
              };
            }
          }
        }

        mapping.variants[variant.type_index] = variant;
        mapping.var_4f1f230e2dd97cb1[var_ef75a235c14174bd] = variant;
        mapping.var_3c682a09f8d3c70b = variant.type_index;
      }
    }

    if(mapping.var_3c682a09f8d3c70b > 0) {
      mapping.var_22ba2c5cf75665a7 = 65535;
    }

    mappings[var_724e4890191dd5ea] = mapping;
  }

  return mappings;
}

function private function_3951b77e6bcd509c(var_ef75a235c14174bd) {
  var_dfd1a6ce0f779cf2 = level.scripted_widgets.var_dfd1a6ce0f779cf2;

  if(isDefined(var_dfd1a6ce0f779cf2[var_ef75a235c14174bd])) {
    var_9551551f3c50fe38 = var_dfd1a6ce0f779cf2[var_ef75a235c14174bd];

    if(var_9551551f3c50fe38 == #"") {
      return;
    }

    return var_9551551f3c50fe38;
  }

  var_1fcb2b9dc0a57d39 = getxhash("scriptbundle_" + var_ef75a235c14174bd);
  var_e07a1bad6142c11d = function_b1f871bbaa4a1bc0(var_1fcb2b9dc0a57d39);

  if(isDefined(var_e07a1bad6142c11d)) {
    var_dfd1a6ce0f779cf2[var_ef75a235c14174bd] = var_1fcb2b9dc0a57d39;
    return var_1fcb2b9dc0a57d39;
  }

  var_dfd1a6ce0f779cf2[var_ef75a235c14174bd] = #"";
}

function private function_d86cf49b58819f29(var_ef75a235c14174bd, value, field_name, var_ec8ce643b74e5e5f) {
  if(isstring(value)) {
    value = getxhashasset(var_ef75a235c14174bd + ":" + value);
  } else if(!isxhashasset(value)) {
    return value;
  }

  var_af7fb7a3a9c59bf = function_3951b77e6bcd509c(var_ef75a235c14174bd);
  var_af7fb7a3a9c59bf = var_af7fb7a3a9c59bf ?? #"hash_817f89efc1cd4c23";
  asset_index = function_43b5ed5a14a56573(var_af7fb7a3a9c59bf, value);
  assert(isDefined(asset_index), "<dev string:x148>" + function_886d6ce36915ff2c(field_name) + "<dev string:x178>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:x192>" + getxhashsourcename(value) + "<dev string:x1a2>");

  if(isDefined(asset_index)) {
    return (asset_index + 1);
  }

  return asset_index;
}

function private function_886d6ce36915ff2c(field) {
  field = function_b2e49ff7cbc3fc1c(field);

  if(isDefined(field)) {
    return getxhashsourcename(field);
  }

  return field ?? "";
}

function private function_1969bbce2ecdd7a6(value, field_data, field_name, var_ec8ce643b74e5e5f) {
  var_1a035bf61860db35 = field_data.var_1a035bf61860db35;

  if(isDefined(var_1a035bf61860db35)) {
    var_ef75a235c14174bd = undefined;
    var_8fde07b5d89e55fa = undefined;

    if(isstring(value) || isxhashasset(value)) {
      if(var_1a035bf61860db35.var_3c682a09f8d3c70b == 1 && isDefined(var_1a035bf61860db35.variants[1])) {
        var_ef75a235c14174bd = var_1a035bf61860db35.variants[1].var_ef75a235c14174bd;
        var_8fde07b5d89e55fa = value;
      } else if(isstring(value)) {
        for(variant_index = 1; variant_index <= var_1a035bf61860db35.var_3c682a09f8d3c70b; variant_index++) {
          variant = var_1a035bf61860db35.variants[variant_index];

          if(!isDefined(variant)) {
            continue;
          }

          asset_index = function_d86cf49b58819f29(variant.var_ef75a235c14174bd, value, field_name, var_ec8ce643b74e5e5f);

          if(isDefined(asset_index)) {
            return (variant.type_index * (var_1a035bf61860db35.var_22ba2c5cf75665a7 + 1) + asset_index);
          }
        }

        return value;
      } else {
        for(variant_index = 1; variant_index <= var_1a035bf61860db35.var_3c682a09f8d3c70b; variant_index++) {
          variant = var_1a035bf61860db35.variants[variant_index];

          if(!isDefined(variant)) {
            continue;
          }

          var_af7fb7a3a9c59bf = function_3951b77e6bcd509c(variant.var_ef75a235c14174bd);

          if(isDefined(var_af7fb7a3a9c59bf)) {
            asset_index = function_43b5ed5a14a56573(var_af7fb7a3a9c59bf, value);

            if(isDefined(asset_index)) {
              return (variant.type_index * (var_1a035bf61860db35.var_22ba2c5cf75665a7 + 1) + asset_index + 1);
            }
          }
        }

        asset_index = function_43b5ed5a14a56573(#"hash_817f89efc1cd4c23", value);

        if(isDefined(asset_index)) {
          return (asset_index + 1);
        }

        return value;
      }
    } else if(isDefined(value.var_bf633ad05ecfd2dc) || isDefined(value.var_b14be9c9b6c6ccbb) || isDefined(value.var_ef75a235c14174bd)) {
      var_ef75a235c14174bd = value.var_b14be9c9b6c6ccbb;

      if(!isDefined(var_ef75a235c14174bd)) {
        var_ef75a235c14174bd = value.var_ef75a235c14174bd;
      }

      var_8fde07b5d89e55fa = value.var_bf633ad05ecfd2dc;
    } else {
      return value;
    }

    if(!isDefined(var_ef75a235c14174bd) && var_1a035bf61860db35.var_3c682a09f8d3c70b == 1 && isDefined(var_1a035bf61860db35.variants[1])) {
      var_ef75a235c14174bd = var_1a035bf61860db35.variants[1].var_ef75a235c14174bd;
    }

    if(!isDefined(var_8fde07b5d89e55fa) || isstring(var_8fde07b5d89e55fa) && var_8fde07b5d89e55fa == "") {
      return 0;
    }

    variant = isDefined(var_ef75a235c14174bd) ? var_1a035bf61860db35.var_4f1f230e2dd97cb1[var_ef75a235c14174bd] : undefined;
    assert(isDefined(variant), "<dev string:x1a5>" + var_ef75a235c14174bd + "<dev string:x1ca>" + function_886d6ce36915ff2c(field_name) + "<dev string:x178>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:x1a2>");

    if(!isDefined(variant)) {
      return value;
    }

    asset_index = function_d86cf49b58819f29(var_ef75a235c14174bd, var_8fde07b5d89e55fa, field_name, var_ec8ce643b74e5e5f);

    if(isDefined(asset_index)) {
      if(var_1a035bf61860db35.var_3c682a09f8d3c70b == 1) {
        return asset_index;
      }

      return (variant.type_index * (var_1a035bf61860db35.var_22ba2c5cf75665a7 + 1) + asset_index);
    }

    return asset_index;
  }

  var_ef75a235c14174bd = field_data.var_ef75a235c14174bd;

  if(!isDefined(var_ef75a235c14174bd)) {
    return value;
  }

  return function_d86cf49b58819f29(var_ef75a235c14174bd, value, field_name, var_ec8ce643b74e5e5f);
}

function private function_8b80db6fb6963445(anchor_ent, widget_ref) {
  return tolower(widget_ref) + anchor_ent getentitynumber();
}

function private function_754d6b17e40ea727(widget_type) {
  data = level.scripted_widgets;
  return data.widget_types[widget_type].archetype ? data.archetypes[data.widget_types[widget_type].archetype] : undefined;
}

function private function_d440725a43894f87(widget_type) {
  data = level.scripted_widgets;
  return data.widget_types[widget_type].var_f889729a5d3ddcc9 ?? function_754d6b17e40ea727(widget_type);
}

function private function_3b09c895dc8c4774(field_data) {
  var_83fdc208b5d1daaf = {
    #mask: field_data.mask, #shift: field_data.shift, #step_increment: field_data.step_increment, #max_value: field_data.max_value, #min_value: field_data.min_value, #bits: field_data.bits
  };

  if(isDefined(field_data.var_983670dceb9f4466)) {
    var_83fdc208b5d1daaf.var_983670dceb9f4466 = field_data.var_983670dceb9f4466;
    var_83fdc208b5d1daaf.var_d1d990df30825593 = field_data.var_d1d990df30825593;
  }

  if(isDefined(field_data.var_ef75a235c14174bd)) {
    var_83fdc208b5d1daaf.var_ef75a235c14174bd = field_data.var_ef75a235c14174bd;
  }

  if(isDefined(field_data.var_ce2b404a6842803d)) {
    var_83fdc208b5d1daaf.var_ce2b404a6842803d = field_data.var_ce2b404a6842803d;
  }

  if(isDefined(field_data.var_1a035bf61860db35)) {
    var_83fdc208b5d1daaf.var_1a035bf61860db35 = field_data.var_1a035bf61860db35;
  }

  return var_83fdc208b5d1daaf;
}

function private function_c47a6d5ae657f524(var_df8abd9a5a073a33) {
  var_486e5845ce629e3e = [];

  if(!isDefined(var_df8abd9a5a073a33)) {
    return var_486e5845ce629e3e;
  }

  foreach(group_name, group_data in var_df8abd9a5a073a33) {
    var_486e5845ce629e3e[group_name] = {
      #fields: [], #count: group_data.count
    };

    for(group_index = 0; group_index < group_data.count; group_index++) {
      var_486e5845ce629e3e[group_name].fields[group_index] = [];

      foreach(field_name, field_data in group_data.fields[group_index]) {
        var_486e5845ce629e3e[group_name].fields[group_index][field_name] = function_3b09c895dc8c4774(field_data);
      }
    }
  }

  return var_486e5845ce629e3e;
}

function private function_7a925e75f8174403(var_f889729a5d3ddcc9) {
  var_ce2c3c2e107514d0 = var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 ?? 0;
  var_181fa8d67027a351 = -1;

  if(var_ce2c3c2e107514d0 > 0) {
    var_181fa8d67027a351 = var_f889729a5d3ddcc9.var_dcab5b5545e553c4;
  }

  var_7d1ec6999454fafd = {
    #var_bdfd8ec86136a614: 32, #var_181fa8d67027a351: var_181fa8d67027a351, #var_ce2c3c2e107514d0: var_ce2c3c2e107514d0, #shift: 0
  };

  if(var_7d1ec6999454fafd.var_ce2c3c2e107514d0 > 0) {
    var_7d1ec6999454fafd.var_bdfd8ec86136a614 = level.scripted_widgets.var_5efe4ada2f42ba2f[var_7d1ec6999454fafd.var_181fa8d67027a351].bits;
    var_6517af84804c0f7e = var_7d1ec6999454fafd.var_ce2c3c2e107514d0 - 1;
    var_d1aac5239674966a = level.scripted_widgets.var_5efe4ada2f42ba2f[var_7d1ec6999454fafd.var_181fa8d67027a351].name;
  } else {
    var_6517af84804c0f7e = undefined;
    var_d1aac5239674966a = undefined;
  }

  foreach(_, field_data in var_f889729a5d3ddcc9.fields) {
    if(!isDefined(var_6517af84804c0f7e)) {
      if(!isDefined(field_data.var_d1d990df30825593)) {
        var_7d1ec6999454fafd.shift = max(var_7d1ec6999454fafd.shift, field_data.shift + field_data.bits);
      }

      continue;
    }

    if(field_data.var_d1d990df30825593 == var_6517af84804c0f7e && field_data.var_983670dceb9f4466 == var_d1aac5239674966a) {
      var_7d1ec6999454fafd.shift = max(var_7d1ec6999454fafd.shift, field_data.shift + field_data.bits);
    }
  }

  foreach(_, group_data in var_f889729a5d3ddcc9.var_df8abd9a5a073a33) {
    for(group_index = 0; group_index < group_data.count; group_index++) {
      foreach(_, field_data in group_data.fields[group_index]) {
        if(!isDefined(var_6517af84804c0f7e)) {
          if(!isDefined(field_data.var_d1d990df30825593)) {
            var_7d1ec6999454fafd.shift = max(var_7d1ec6999454fafd.shift, field_data.shift + field_data.bits);
          }

          continue;
        }

        if(field_data.var_d1d990df30825593 == var_6517af84804c0f7e && field_data.var_983670dceb9f4466 == var_d1aac5239674966a) {
          var_7d1ec6999454fafd.shift = max(var_7d1ec6999454fafd.shift, field_data.shift + field_data.bits);
        }
      }
    }
  }

  return var_7d1ec6999454fafd;
}

function private function_3da86c67b8f46b84(reference) {
  return getxhash("interact_flags_" + getxhashhexname(function_b7c625ef0b569112(reference)));
}

function private function_440ebf83a736e17f(widget_type, widget_data) {
  data = level.scripted_widgets;
  widget_struct = data.widget_types[widget_type];
  var_f15d5a78f1d4ca2e = widget_struct.archetype ? data.archetypes[widget_struct.archetype] : undefined;
  var_4ee02ada7cd2e025 = 0;

  if(isDefined(widget_data.interactions)) {
    foreach(interaction in widget_data.interactions) {
      if(interaction.var_4077f60906440889) {
        var_4ee02ada7cd2e025 = 1;
        break;
      }
    }
  }

  if(!isDefined(var_f15d5a78f1d4ca2e) && !var_4ee02ada7cd2e025) {
    return;
  }

  if(!var_4ee02ada7cd2e025) {
    return var_f15d5a78f1d4ca2e;
  }

  var_f889729a5d3ddcc9 = {
    #var_df8abd9a5a073a33: [], #fields: []
  };

  if(isDefined(var_f15d5a78f1d4ca2e)) {
    if(isDefined(var_f15d5a78f1d4ca2e.var_963e84379d023af2)) {
      var_f889729a5d3ddcc9.var_963e84379d023af2 = var_f15d5a78f1d4ca2e.var_963e84379d023af2;
    }

    foreach(field_name, field_data in var_f15d5a78f1d4ca2e.fields) {
      var_f889729a5d3ddcc9.fields[field_name] = function_3b09c895dc8c4774(field_data);
    }

    var_f889729a5d3ddcc9.var_df8abd9a5a073a33 = function_c47a6d5ae657f524(var_f15d5a78f1d4ca2e.var_df8abd9a5a073a33);

    if(isDefined(var_f15d5a78f1d4ca2e.var_ce2c3c2e107514d0)) {
      var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 = var_f15d5a78f1d4ca2e.var_ce2c3c2e107514d0;
      var_f889729a5d3ddcc9.var_dcab5b5545e553c4 = var_f15d5a78f1d4ca2e.var_dcab5b5545e553c4;
    }
  }

  widget_struct.var_b2b22461873975c1 = [];
  var_7d1ec6999454fafd = function_7a925e75f8174403(var_f889729a5d3ddcc9);
  var_5efe4ada2f42ba2f = level.scripted_widgets.var_5efe4ada2f42ba2f;

  foreach(var_b78e1f35df59d715, interaction in widget_data.interactions) {
    if(!interaction.var_4077f60906440889) {
      continue;
    }

    assert(isDefined(interaction.reference) && interaction.reference != #"", "<dev string:x1d8>" + getxhashsourcename(widget_type) + "<dev string:x1a2>");

    if(!isDefined(interaction.reference) || interaction.reference == #"") {
      continue;
    }

    bits = 2;

    while(bits + var_7d1ec6999454fafd.shift > var_7d1ec6999454fafd.var_bdfd8ec86136a614) {
      var_7d1ec6999454fafd.shift = 0;
      var_7d1ec6999454fafd.var_181fa8d67027a351 = (var_7d1ec6999454fafd.var_181fa8d67027a351 + 1) % var_5efe4ada2f42ba2f.size;
      var_7d1ec6999454fafd.var_bdfd8ec86136a614 = var_5efe4ada2f42ba2f[var_7d1ec6999454fafd.var_181fa8d67027a351].bits;

      if(var_7d1ec6999454fafd.var_181fa8d67027a351 == 0) {
        var_7d1ec6999454fafd.var_ce2c3c2e107514d0++;
      }
    }

    reference = function_b7c625ef0b569112(interaction.reference);
    field_name = function_3da86c67b8f46b84(reference);
    field_data = {
      #mask: (1 << bits) - 1 << var_7d1ec6999454fafd.shift, #shift: var_7d1ec6999454fafd.shift, #step_increment: 1, #max_value: 3, #min_value: 0, #bits: bits
    };

    if(var_7d1ec6999454fafd.var_ce2c3c2e107514d0 > 0) {
      field_data.var_983670dceb9f4466 = var_5efe4ada2f42ba2f[var_7d1ec6999454fafd.var_181fa8d67027a351].name;
      field_data.var_d1d990df30825593 = var_7d1ec6999454fafd.var_ce2c3c2e107514d0 - 1;
      var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 = var_7d1ec6999454fafd.var_ce2c3c2e107514d0;
      var_f889729a5d3ddcc9.var_dcab5b5545e553c4 = var_7d1ec6999454fafd.var_181fa8d67027a351;
      data.var_85cc405a98ca4c14 = 1;
    }

    var_f889729a5d3ddcc9.fields[field_name] = field_data;
    widget_struct.var_b2b22461873975c1[reference] = {
      #index: var_b78e1f35df59d715, #field: field_name
    };
    var_7d1ec6999454fafd.shift += bits;
  }

  return var_f889729a5d3ddcc9;
}

function private function_8d8fc3f61711bc6d(widget_type) {
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  return 1 + (isDefined(var_f889729a5d3ddcc9) ? var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 ?? 0 : 0);
}

function private function_4bf59b69c1b1fd98(var_d5492cf806e54d04, var_30fc4bc91b4788e7) {
  test_index = var_d5492cf806e54d04;

  for(j = 0; j < var_30fc4bc91b4788e7; j++) {
    test_index = function_31acd2506afda85(test_index);

    if(self.var_be61ad67e9b09fb[test_index]) {
      return false;
    }
  }

  return true;
}

function private function_fe3e55d975ec3042(var_6fc961f720aab3b2, game_type_bundle, game_mode_bundle, project_bundle, field) {
  if(isDefined(var_6fc961f720aab3b2) && var_6fc961f720aab3b2.field > 0) {
    return var_6fc961f720aab3b2.field;
  } else if(isDefined(game_type_bundle) && game_type_bundle.field > 0) {
    return game_type_bundle.field;
  } else if(isDefined(game_mode_bundle) && game_mode_bundle.field > 0) {
    return game_mode_bundle.field;
  } else if(isDefined(project_bundle) && project_bundle.field > 0) {
    return project_bundle.field;
  }

  return 0;
}

function private event_handler[event_650fdcc533a883bd] function_acc2a4009ebbc33f() {
  if(!isDefined(level.scripted_widgets)) {
    level.scripted_widgets = {};
  }

  if(!isDefined(level.scripted_widgets.var_5efe4ada2f42ba2f)) {
    level.scripted_widgets.var_5efe4ada2f42ba2f = [{
      #bits: 32, #name: "data_"}, {
      #bits: 32, #name: "position_"}, {
      #bits: 32, #name: "hud_"}, {
      #bits: 32, #name: "time_"}];
  }

  level.scripted_widgets.var_85cc405a98ca4c14 = 0;
  function_713699c6179801a2();
  ui::lui_registercallback("scripted_widget_closed", &closed);
  ui::lui_registercallback("scripted_widget_interaction", &interaction);
  ui::lui_registercallback("scripted_widget_streamed", &streamed);
  ui::lui_registercallback("scripted_widget_message", &message);
  level utility::flag_set("scripted_widgets_initialized");

  if(getdvarint(@ "hash_e1b0d2c82cc27c11", 0)) {
    level thread devgui_setup();
  }
}

function private function_713699c6179801a2() {
  scripted_widgets = getscriptbundlenames("scriptedwidget");
  archetypes = getscriptbundlenames("scriptedwidgetarchetype");
  anchors = getscriptbundlenames("scriptedwidgetanchorsettings");
  data = level.scripted_widgets;
  data.widget_types = [];
  data.var_cb516fcc6c1301ed = [];
  data.anchor_types = [];
  data.archetypes = [];
  data.var_4aef978724a5b5f0 = {};
  data.var_f447447715fff484 = [];
  data.var_824c1173a02858bd = [];
  data.var_dfd1a6ce0f779cf2 = [];
  project_bundle = getprojectscriptbundle();
  game_mode_bundle = getgamemodescriptbundle();
  game_type_bundle = getgametypescriptbundle();
  var_6fc961f720aab3b2 = getactivemapinfobundle();

  if(!isDefined(var_6fc961f720aab3b2)) {
    var_6fc961f720aab3b2 = getmapinfobundle(getDvar(@ "ui_mapname"));
  }

  if(isDefined(var_6fc961f720aab3b2) && var_6fc961f720aab3b2.scriptedwidgetsmax > 0) {
    data.max_widgets = var_6fc961f720aab3b2.scriptedwidgetsmax;
  } else if(isDefined(game_type_bundle) && game_type_bundle.scriptedwidgetsmax > 0) {
    data.max_widgets = game_type_bundle.scriptedwidgetsmax;
  } else if(isDefined(game_mode_bundle) && game_mode_bundle.scriptedwidgetsmax > 0) {
    data.max_widgets = game_mode_bundle.scriptedwidgetsmax;
  } else if(isDefined(project_bundle) && project_bundle.scriptedwidgetsmax > 0) {
    data.max_widgets = project_bundle.scriptedwidgetsmax;
  }

  var_3c987bf0b168c33f = 0;

  if(isDefined(var_6fc961f720aab3b2) && var_6fc961f720aab3b2.var_53ba99430790c622 > 0) {
    var_3c987bf0b168c33f = var_6fc961f720aab3b2.var_53ba99430790c622;
  } else if(isDefined(game_type_bundle) && game_type_bundle.var_53ba99430790c622 > 0) {
    var_3c987bf0b168c33f = game_type_bundle.var_53ba99430790c622;
  } else if(isDefined(game_mode_bundle) && game_mode_bundle.var_53ba99430790c622 > 0) {
    var_3c987bf0b168c33f = game_mode_bundle.var_53ba99430790c622;
  } else if(isDefined(project_bundle) && project_bundle.var_53ba99430790c622 > 0) {
    var_3c987bf0b168c33f = project_bundle.var_53ba99430790c622;
  }

  if(isDefined(archetypes)) {
    var_2dc3906d7d3f59af = level.scripted_widgets.var_5efe4ada2f42ba2f;

    foreach(archetype in archetypes) {
      archetype_data = getscriptbundle(archetype);

      if(isDefined(archetype_data) && !isDefined(data.archetypes[archetype])) {
        var_963e84379d023af2 = function_64834a051ef008e7(archetype_data);
        data.archetypes[archetype] = {
          #var_963e84379d023af2: var_963e84379d023af2, #var_df8abd9a5a073a33: [], #fields: []
        };
        var_92a539adc9798e42 = [];

        foreach(field, field_data in archetype_data.fields) {
          field = function_b2e49ff7cbc3fc1c(field);

          if(field_data.datasource_only) {
            continue;
          }

          var_ef75a235c14174bd = field_data.var_ef75a235c14174bd;
          var_ce2b404a6842803d = field_data.var_1a035bf61860db35;
          var_1a035bf61860db35 = var_ce2b404a6842803d ? var_963e84379d023af2[var_ce2b404a6842803d] : undefined;

          if(isDefined(var_1a035bf61860db35)) {
            var_ef75a235c14174bd = undefined;
          }

          var_92a539adc9798e42[field] = {
            #var_1a035bf61860db35: var_1a035bf61860db35, #var_ce2b404a6842803d: var_ce2b404a6842803d, #var_ef75a235c14174bd: var_ef75a235c14174bd, #step_increment: field_data.step_increment ?? 0, #max_value: field_data.max_value ?? 0, #min_value: field_data.min_value ?? 0
          };
        }

        var_a3f64e3a27de8cae = [];

        if(isDefined(archetype_data.fieldgroups)) {
          foreach(group_name, group_data in archetype_data.fieldgroups) {
            group_name = function_2ae2122ff77c7780(group_name);
            var_28550e9b34272241 = group_data.count ?? 1;
            data.archetypes[archetype].var_df8abd9a5a073a33[group_name] = {
              #fields: [], #count: var_28550e9b34272241
            };

            for(group_index = 0; group_index < var_28550e9b34272241; group_index++) {
              data.archetypes[archetype].var_df8abd9a5a073a33[group_name].fields[group_index] = [];
            }

            var_a3f64e3a27de8cae[group_name] = [];

            foreach(var_9ceee985504004de, var_408d9e45dea61bfb in group_data.fields) {
              var_9ceee985504004de = function_b2e49ff7cbc3fc1c(var_9ceee985504004de);

              if(var_408d9e45dea61bfb.datasource_only) {
                continue;
              }

              var_f23d43340e5645ad = var_408d9e45dea61bfb.var_ef75a235c14174bd;
              var_3b0d4c0fc9cbaed = var_408d9e45dea61bfb.var_1a035bf61860db35;
              var_11c16f088d15c7a5 = var_3b0d4c0fc9cbaed ? var_963e84379d023af2[var_3b0d4c0fc9cbaed] : undefined;

              if(isDefined(var_11c16f088d15c7a5)) {
                var_f23d43340e5645ad = undefined;
              }

              var_a3f64e3a27de8cae[group_name][var_9ceee985504004de] = {
                #var_1a035bf61860db35: var_11c16f088d15c7a5, #var_ce2b404a6842803d: var_3b0d4c0fc9cbaed, #var_ef75a235c14174bd: var_f23d43340e5645ad, #step_increment: var_408d9e45dea61bfb.step_increment ?? 0, #max_value: var_408d9e45dea61bfb.max_value ?? 0, #min_value: var_408d9e45dea61bfb.min_value ?? 0
              };
            }
          }
        }

        var_a5db5e85e710b052 = function_c3219b74350b07ad(archetype);

        if(getdvarint(@ "hash_8c3631c954c9e749", 0) != 0) {
          println("<dev string:x231>" + getxhashsourcename(archetype));

          foreach(slot in var_a5db5e85e710b052) {
            if(isDefined(slot.group_name)) {
              println("<dev string:x260>" + getxhashsourcename(slot.group_name) + "<dev string:x269>" + slot.group_index + "<dev string:x26b>" + getxhashsourcename(slot.field) + "<dev string:x274>" + slot.bits);
              continue;
            }

            println("<dev string:x27b>" + getxhashsourcename(slot.field) + "<dev string:x274>" + slot.bits);
          }
        }

        shift = 0;
        var_181fa8d67027a351 = -1;
        var_ce2c3c2e107514d0 = 0;
        var_bdfd8ec86136a614 = 32;

        foreach(slot in var_a5db5e85e710b052) {
          bits = slot.bits;

          while(bits + shift > var_bdfd8ec86136a614) {
            shift = 0;
            var_181fa8d67027a351 = (var_181fa8d67027a351 + 1) % var_2dc3906d7d3f59af.size;
            var_bdfd8ec86136a614 = var_2dc3906d7d3f59af[var_181fa8d67027a351].bits;

            if(var_181fa8d67027a351 == 0) {
              var_ce2c3c2e107514d0++;
            }
          }

          if(isDefined(slot.group_name)) {
            var_65e2da2977d085ff = var_a3f64e3a27de8cae[slot.group_name][slot.field];
          } else {
            var_65e2da2977d085ff = var_92a539adc9798e42[slot.field];
          }

          var_341fdf0bc166c95e = {
            #mask: (1 << bits) - 1 << shift, #shift: shift, #step_increment: var_65e2da2977d085ff.step_increment, #max_value: var_65e2da2977d085ff.max_value, #min_value: var_65e2da2977d085ff.min_value, #bits: bits
          };

          if(isDefined(var_65e2da2977d085ff.var_ef75a235c14174bd)) {
            var_341fdf0bc166c95e.var_ef75a235c14174bd = var_65e2da2977d085ff.var_ef75a235c14174bd;
          }

          if(isDefined(var_65e2da2977d085ff.var_ce2b404a6842803d)) {
            var_341fdf0bc166c95e.var_ce2b404a6842803d = var_65e2da2977d085ff.var_ce2b404a6842803d;
          }

          if(isDefined(var_65e2da2977d085ff.var_1a035bf61860db35)) {
            var_341fdf0bc166c95e.var_1a035bf61860db35 = var_65e2da2977d085ff.var_1a035bf61860db35;
          }

          if(var_ce2c3c2e107514d0 > 0) {
            var_341fdf0bc166c95e.var_983670dceb9f4466 = var_2dc3906d7d3f59af[var_181fa8d67027a351].name;
            var_341fdf0bc166c95e.var_d1d990df30825593 = var_ce2c3c2e107514d0 - 1;
          }

          if(isDefined(slot.group_name)) {
            data.archetypes[archetype].var_df8abd9a5a073a33[slot.group_name].fields[slot.group_index][slot.field] = var_341fdf0bc166c95e;
          } else {
            data.archetypes[archetype].fields[slot.field] = var_341fdf0bc166c95e;
          }

          shift += bits;
        }

        if(var_ce2c3c2e107514d0 > 0) {
          data.archetypes[archetype].var_ce2c3c2e107514d0 = var_ce2c3c2e107514d0;
          data.archetypes[archetype].var_dcab5b5545e553c4 = var_181fa8d67027a351;
          data.var_85cc405a98ca4c14 = 1;
        }
      }
    }
  }

  if(isDefined(anchors)) {
    sorted_anchors = tablesort(anchors);

    foreach(index in sorted_anchors) {
      anchor = anchors[index];
      anchor_data = getscriptbundle(anchor);

      if(isDefined(anchor_data) && !isDefined(data.anchor_types[anchor])) {
        data.anchor_types[anchor] = data.anchor_types.size;
      }
    }
  }

  if(isDefined(scripted_widgets)) {
    sorted_widgets = tablesort(scripted_widgets);

    if(getdvarint(@ "hash_8c3631c954c9e749", 0) != 0) {
      println("<dev string:x284>");
    }

    foreach(index in sorted_widgets) {
      widget = scripted_widgets[index];
      function_f3389690c9a25255(widget);
    }
  }

  if(var_3c987bf0b168c33f > 0) {
    data.var_4aef978724a5b5f0.max_items = var_3c987bf0b168c33f;
    data.var_4aef978724a5b5f0.num_groups = ceil(data.var_4aef978724a5b5f0.max_items / 8);
    data.var_4aef978724a5b5f0.group_mask = 0;
    data.var_4aef978724a5b5f0.group_shift = 0;

    if(data.var_4aef978724a5b5f0.num_groups > 1) {
      data.var_4aef978724a5b5f0.group_mask = 8;
      data.var_4aef978724a5b5f0.group_shift = int(28);
    }
  }

  if(isDefined(data.max_widgets)) {
    data.var_7f12a3bfa6c803b2 = [];

    for(i = 0; i < data.max_widgets; i++) {
      data.var_7f12a3bfa6c803b2[i] = [];
      data.var_7f12a3bfa6c803b2[i]["type_"] = "ui_scripted_widget_" + "type_" + i;
      data.var_7f12a3bfa6c803b2[i]["param_"] = "ui_scripted_widget_" + "param_" + i;
      data.var_7f12a3bfa6c803b2[i]["data_"] = "ui_scripted_widget_" + "data_" + i;
      data.var_7f12a3bfa6c803b2[i]["state_"] = "ui_scripted_widget_" + "state_" + i;
      data.var_7f12a3bfa6c803b2[i]["time_"] = "ui_scripted_widget_" + "time_" + i;
      data.var_7f12a3bfa6c803b2[i]["position_"] = "ui_scripted_widget_" + "position_" + i;
      data.var_7f12a3bfa6c803b2[i]["ent_"] = "ui_scripted_widget_" + "ent_" + i;
      data.var_7f12a3bfa6c803b2[i]["hud_"] = "ui_scripted_widget_" + "hud_" + i;
    }
  }
}

function private function_ecf54dac38a8c1a4(misc_data_array) {
  array = [];

  if(isDefined(misc_data_array)) {
    var_81e3bc2dbb19be97 = arraysort(getarraykeys(misc_data_array));

    foreach(var_16f3d05065c22dd4, var_c3efe98f8366fb67 in var_81e3bc2dbb19be97) {
      value = function_a3fb6a4c9d54d830(misc_data_array[var_c3efe98f8366fb67]);

      if(isDefined(value)) {
        array[var_c3efe98f8366fb67] = {
          #index: var_16f3d05065c22dd4, #value: value, #key: var_c3efe98f8366fb67
        };
      }
    }
  }

  return array;
}

function private function_f3389690c9a25255(widget) {
  data = level.scripted_widgets;

  if(!isxhashasset(widget)) {
    widget = hashcat(%"scriptedwidget:", widget);
  }

  widget_data = getscriptbundle(widget);

  if(isDefined(widget_data) && !isDefined(data.widget_types[widget])) {
    widget_struct = {};
    data.widget_types[widget] = widget_struct;
    data.var_f447447715fff484[widget] = [];
    data.var_824c1173a02858bd[widget] = [];
    widget_struct.index = data.widget_types.size;
    data.var_cb516fcc6c1301ed[widget_struct.index] = widget;

    if(getdvarint(@ "hash_8c3631c954c9e749", 0) != 0) {
      println(getxhashsourcename(widget) + "<dev string:x2a2>" + getxhashhexname(widget) + "<dev string:x2a2>" + widget_struct.index);
    }

    if(isDefined(widget_data.archetype)) {
      widget_struct.archetype = widget_data.archetype;
    }

    widget_struct.parameters = [];

    if(isDefined(widget_data.parameters)) {
      var_40a68f96b790f634 = arraysort(getarraykeys(widget_data.parameters));

      if(arraycontains(var_40a68f96b790f634, #"default")) {
        var_40a68f96b790f634 = arrayremove(var_40a68f96b790f634, #"default");
        arrayinsert(var_40a68f96b790f634, #"default", 0);
      }

      foreach(param_index, var_7f49a4bd6bc371ef in var_40a68f96b790f634) {
        widget_struct.parameters[var_7f49a4bd6bc371ef] = param_index;
      }
    }

    widget_struct.states = [];

    if(isDefined(widget_data.states)) {
      var_f70a825d5709b772 = arraysort(getarraykeys(widget_data.states));

      if(arraycontains(var_f70a825d5709b772, #"default")) {
        var_f70a825d5709b772 = arrayremove(var_f70a825d5709b772, #"default");
        arrayinsert(var_f70a825d5709b772, #"default", 0);
      }

      foreach(state_index, var_c41deaef233523e3 in var_f70a825d5709b772) {
        widget_struct.states[var_c41deaef233523e3] = state_index;
      }
    }

    widget_struct.var_e560afef5df71786 = [];
    widget_struct.var_715da653a3f6c136 = [];
    widget_struct.var_512501ad78923896 = widget_data.datasets;

    foreach(var_58c1afaaf4156ca1, var_351eae94167eab61 in widget_struct.var_512501ad78923896) {
      if(isDefined(var_351eae94167eab61.template) && var_351eae94167eab61.template != #"none") {
        if(!isDefined(widget_struct.var_e560afef5df71786[var_351eae94167eab61.template])) {
          widget_struct.var_e560afef5df71786[var_351eae94167eab61.template] = [];
        }

        widget_struct.var_e560afef5df71786[var_351eae94167eab61.template][var_58c1afaaf4156ca1] = var_351eae94167eab61;
      }

      foreach(tag, _ in var_351eae94167eab61.tags) {
        if(!isDefined(widget_struct.var_715da653a3f6c136[tag])) {
          widget_struct.var_715da653a3f6c136[tag] = [];
        }

        widget_struct.var_715da653a3f6c136[tag][var_58c1afaaf4156ca1] = var_351eae94167eab61;
      }
    }

    widget_struct.children = [];

    if(isDefined(widget_data.children)) {
      var_41d22fcf3d50e2ff = arraysort(getarraykeys(widget_data.children));

      foreach(var_ad54d7d2e7195bff, var_204409e3c4238940 in var_41d22fcf3d50e2ff) {
        child = widget_data.children[var_204409e3c4238940];

        if(child) {
          child_struct = {
            #var_ad54d7d2e7195bff: var_ad54d7d2e7195bff, #widgets: [], #omnvar_sets: []
          };
          widget_struct.children[var_204409e3c4238940] = child_struct;

          foreach(var_1802848c255581fa, omnvar_set in child.omnvarsets) {
            if(var_1802848c255581fa) {
              var_6c1d34732ea336a = {
                #omnvars: [], #set_num: omnvar_set.setnum
              };
              child_struct.omnvar_sets[var_1802848c255581fa] = var_6c1d34732ea336a;

              foreach(omnvar_ref, omnvar_data in omnvar_set.omnvars) {
                omnvar_data = omnvar_data.variant_object;
                var_6c1d34732ea336a.omnvars[omnvar_ref] = {
                  #max_value: omnvar_data.maxvalue ?? 0, #min_value: omnvar_data.minvalue ?? 0, #default_value: omnvar_data.value ?? 0, #name: omnvar_data.name
                };
              }

              var_6c1d34732ea336a.misc_data = function_ecf54dac38a8c1a4(omnvar_set.miscdata);
            }
          }

          child_widget_index = 1;

          foreach(var_a1b45c837377deb1, child_widget in child.widgets) {
            if(isDefined(child_widget)) {
              child_struct.widgets[var_a1b45c837377deb1] = {
                #widget: child_widget.scriptedwidget, #index: child_widget_index
              };
              child_widget_index++;
            }
          }

          widget_struct.children[var_204409e3c4238940].misc_data = function_ecf54dac38a8c1a4(child.miscdata);
        }
      }
    }

    widget_struct.interactions = [];

    if(widget_data.interactions.size > 0) {
      foreach(index, interaction in widget_data.interactions) {
        if(interaction.script_notify) {
          widget_struct.interactions[getxhash("" + index)] = interaction.script_notify;
        }
      }
    }

    widget_struct.var_56a54706780ddcce = [];

    if(widget_data.servermessages.size > 0) {
      var_ee3709e53232be6c = arraysort(getarraykeys(widget_data.servermessages));

      foreach(index, key in var_ee3709e53232be6c) {
        widget_struct.var_56a54706780ddcce[index] = widget_data.servermessages[key].script_notify;
      }
    }

    widget_struct.var_f889729a5d3ddcc9 = function_440ebf83a736e17f(widget, widget_data);
    widget_struct.var_e53acc1cfc72fdf8 = [];

    if(widget_data.assets.size > 0) {
      foreach(asset in widget_data.assets) {
        if(asset.variant_object.type == "SoundBankTransientProperty" && asset.variant_object.value != "") {
          widget_struct.var_e53acc1cfc72fdf8[widget_struct.var_e53acc1cfc72fdf8.size] = strtok(asset.variant_object.value, ".")[0];
        }
      }
    }
  }
}

function function_5391ec4fe37ab5fb(widget_name, child_name, child_widget_name) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(child_name)) {
    child_name = getxhash(child_name);
  }

  if(!isxhash(child_widget_name)) {
    child_widget_name = getxhash(child_widget_name);
  }

  if(isDefined(level.scripted_widgets.widget_types[widget_name].children[child_name].widgets[child_widget_name])) {
    return level.scripted_widgets.widget_types[widget_name].children[child_name].widgets[child_widget_name].widget;
  }
}

function function_9645e4a362be7ddf(widget_name, child_name, child_widget_name) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(child_name)) {
    child_name = getxhash(child_name);
  }

  if(!isxhash(child_widget_name)) {
    child_widget_name = getxhash(child_widget_name);
  }

  if(isDefined(level.scripted_widgets.widget_types[widget_name].children[child_name].widgets[child_widget_name])) {
    return level.scripted_widgets.widget_types[widget_name].children[child_name].widgets[child_widget_name].index;
  }
}

function function_ff22f22466b7c225(widget_name, child_name, var_8ad0d3aad4ded5e8) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(child_name)) {
    child_name = getxhash(child_name);
  }

  if(isDefined(var_8ad0d3aad4ded5e8)) {
    if(!isxhash(var_8ad0d3aad4ded5e8)) {
      var_8ad0d3aad4ded5e8 = getxhash(var_8ad0d3aad4ded5e8);
    }
  }

  if(isDefined(level.scripted_widgets.widget_types[widget_name].children[child_name])) {
    if(isDefined(var_8ad0d3aad4ded5e8)) {
      return level.scripted_widgets.widget_types[widget_name].children[child_name].omnvar_sets[var_8ad0d3aad4ded5e8];
    }

    return level.scripted_widgets.widget_types[widget_name].children[child_name].omnvar_sets;
  }
}

function function_d0e2238a41650c33(widget_name, child_name, var_8ad0d3aad4ded5e8) {
  var_5f18eb167d8ddc0b = function_ff22f22466b7c225(widget_name, child_name, var_8ad0d3aad4ded5e8);

  if(isDefined(var_5f18eb167d8ddc0b)) {
    return (var_5f18eb167d8ddc0b.set_num ?? 1);
  }
}

function function_73c35dc22a35edd7(widget_name, child_name, var_8ad0d3aad4ded5e8, omnvar_name) {
  var_5f18eb167d8ddc0b = function_ff22f22466b7c225(widget_name, child_name, var_8ad0d3aad4ded5e8);

  if(isDefined(var_5f18eb167d8ddc0b) && (isarray(var_5f18eb167d8ddc0b) || isDefined(var_5f18eb167d8ddc0b.omnvars))) {
    if(isarray(var_5f18eb167d8ddc0b)) {
      return var_5f18eb167d8ddc0b;
    }

    if(omnvar_name) {
      return var_5f18eb167d8ddc0b.omnvars[omnvar_name];
    }

    return var_5f18eb167d8ddc0b.omnvars;
  }
}

function function_3d9325242830d8f2(widget_name, child_name, var_8ad0d3aad4ded5e8, misc_property) {
  var_5f18eb167d8ddc0b = function_ff22f22466b7c225(widget_name, child_name, var_8ad0d3aad4ded5e8);

  if(isDefined(var_5f18eb167d8ddc0b) && isDefined(var_5f18eb167d8ddc0b.misc_data)) {
    if(isDefined(misc_property)) {
      if(!isxhash(misc_property)) {
        misc_property = getxhash(misc_property);
      }

      return var_5f18eb167d8ddc0b.misc_data[misc_property];
    }

    return var_5f18eb167d8ddc0b.misc_data;
  }
}

function function_f42a0ee9bea70185(widget_name, child_name, misc_property) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(child_name)) {
    child_name = getxhash(child_name);
  }

  if(isDefined(level.scripted_widgets.widget_types[widget_name].children[child_name].misc_data)) {
    if(isDefined(misc_property)) {
      if(!isxhash(misc_property)) {
        misc_property = getxhash(misc_property);
      }

      return level.scripted_widgets.widget_types[widget_name].children[child_name].misc_data[misc_property].value;
    }

    return level.scripted_widgets.widget_types[widget_name].children[child_name].misc_data;
  }
}

function function_fbde71afb23fb3f8(widget_name, var_58c1afaaf4156ca1) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(var_58c1afaaf4156ca1)) {
    var_58c1afaaf4156ca1 = getxhash(var_58c1afaaf4156ca1);
  }

  widget_data = level.scripted_widgets.widget_types[widget_name];
  assert(isDefined(widget_data), "<dev string:x2a6>" + getxhashsourcename(widget_name) + "<dev string:x2b4>");

  if(!isDefined(widget_data)) {
    return;
  }

  return widget_data.var_512501ad78923896[var_58c1afaaf4156ca1];
}

function function_a7d795a528e6325(widget_name, var_58c1afaaf4156ca1, property_name) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(var_58c1afaaf4156ca1)) {
    var_58c1afaaf4156ca1 = getxhash(var_58c1afaaf4156ca1);
  }

  widget_data = level.scripted_widgets.widget_types[widget_name];
  assert(isDefined(widget_data), "<dev string:x2a6>" + getxhashsourcename(widget_name) + "<dev string:x2b4>");

  if(!isDefined(widget_data) || !isDefined(widget_data.var_512501ad78923896[var_58c1afaaf4156ca1])) {
    return;
  }

  data = widget_data.var_512501ad78923896[var_58c1afaaf4156ca1].data;

  if(isDefined(property_name)) {
    if(!isxhash(property_name)) {
      property_name = getxhash(property_name);
    }

    return function_a3fb6a4c9d54d830(data[property_name]);
  }

  return data;
}

function function_7ef04d0ba0d36248(widget_name, template) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(template)) {
    template = getxhash(template);
  }

  widget_data = level.scripted_widgets.widget_types[widget_name];
  assert(isDefined(widget_data), "<dev string:x2a6>" + getxhashsourcename(widget_name) + "<dev string:x2b4>");

  if(!isDefined(widget_data)) {
    return;
  }

  return widget_data.var_e560afef5df71786[template];
}

function function_95d2742614441f0c(widget_name, tag) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_name)) {
    widget_name = hashcat(%"scriptedwidget:", widget_name);
  }

  if(!isxhash(tag)) {
    tag = getxhash(tag);
  }

  widget_data = level.scripted_widgets.widget_types[widget_name];
  assert(isDefined(widget_data), "<dev string:x2a6>" + getxhashsourcename(widget_name) + "<dev string:x2b4>");

  if(!isDefined(widget_data)) {
    return;
  }

  return widget_data.var_715da653a3f6c136[tag];
}

function function_a3fb6a4c9d54d830(property) {
  if(!isDefined(property.variant_object)) {
    return;
  }

  value = undefined;
  flags = undefined;

  switch (property.variant_object.type) {
    case #"hash_120af2941803a2b":
      value = property.variant_object.value ?? 0;
      break;
    case #"hash_455ccc950900cae8":
      value = property.variant_object.value ?? 0;
      break;
    case #"hash_87ced1a3afbc3ba1":
      value = property.variant_object.value ?? #;
      break;
    case #"hash_8ef77f2da495e04f":
      value = property.variant_object.value ?? % "";
      break;
    case #"hash_25635f2a80ce6a01":
      value = property.variant_object.value ?? "0 0 0 0";
      break;
    case #"hash_9ce7ad58b9823a18":
      value = (property.variant_object.x ?? 0, property.variant_object.y ?? 0, 0);
      break;
    case #"hash_10697103af7d0577":
      value = (property.variant_object.x ?? 0, property.variant_object.y ?? 0, property.variant_object.z ?? 0);
      break;
    case #"hash_c276b9a9063829a2":
      value = property.variant_object.value ?? % "";
      break;
    case #"hash_5b9df8c05b775dc0":
      value = property.variant_object.value ?? 0;
      break;
    case #"hash_2c88da9ecd91c3e6":
    case #"hash_379c3f7bd8753e3d":
    case #"hash_53529861c93a2fb8":
    case #"hash_57f62dbc71f03b6d":
    case #"hash_87567a1d14026ad9":
    case #"hash_c5bf22aa3f203667":
    case #"hash_feddb7e37b672d56":
      value = property.variant_object.value ?? "";
      break;
    case #"hash_16b83b9ec085937d":
      value = property.variant_object.value ?? 0;
      flags = property.variant_object.flags ?? [];

      if(isDefined(flags) && flags.size > 0) {
        value = {
          #flags: flags, #value: value
        };
      }

      break;
    case #"hash_51e48c9620f065c0":
      value = property.variant_object.properties ?? {};
      break;
    case #"hash_a314b3e0559a00dd":
      value = {
        #key: property.variant_object.key ?? "", #enum: property.variant_object.enum ?? ""};
      break;
  }

  return value;
}

function private function_7f01d134d1bb56ee(widget_ref, widget_type, omnvar_name, var_a103833906fdd4f0) {
  data = level.scripted_widgets;
  var_fe16e9e8d0e25448 = data.widget_types[widget_type];
  widget_data = getscriptbundle(widget_type);

  if(!isDefined(widget_data) || !isDefined(widget_data.interactions) || !isDefined(var_fe16e9e8d0e25448.var_b2b22461873975c1)) {
    return;
  }

  var_c88c1b30f5986683 = [];
  var_e24340bed9a3a230 = 0;

  foreach(interaction in widget_data.interactions) {
    if(interaction.var_4077f60906440889 && interaction.disabled && isDefined(interaction.reference) && interaction.reference != #"") {
      reference = function_b7c625ef0b569112(interaction.reference);

      if(isDefined(var_fe16e9e8d0e25448.var_b2b22461873975c1[reference])) {
        var_c88c1b30f5986683[var_fe16e9e8d0e25448.var_b2b22461873975c1[reference].field] = 2;
        var_e24340bed9a3a230 = 1;
      }
    }
  }

  if(var_e24340bed9a3a230) {
    function_8cf5fd538d9951dd(widget_type, omnvar_name, var_c88c1b30f5986683, undefined, var_a103833906fdd4f0, 1);
  }
}

function create(widget_ref, widget_type, widget_struct, var_7ab87fa8949e1ddc, var_536711e101433266 = 10) {
  if(!function_1d678e943064d3c5()) {
    return false;
  }

  data = level.scripted_widgets;
  widget_ref = tolower(widget_ref);

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  if(!isDefined(data.widget_types[widget_type])) {
    assertmsg("<dev string:x2c6>" + getxhashsourcename(widget_type) + "<dev string:x2ee>");
    return false;
  }

  if(is_active(widget_ref)) {
    assertmsg("<dev string:x38f>" + widget_ref + "<dev string:x3af>");
    return false;
  }

  if(var_7ab87fa8949e1ddc && !is_streamed(widget_type)) {
    self notify("scripted_widget_streaming_started_" + widget_ref);
    self endon(#"death_or_disconnect");
    self endon("scripted_widget_destroyed_" + widget_ref);
    self endon("scripted_widget_cancelled_" + widget_ref);
    self endon("scripted_widget_streaming_started_" + widget_ref);
    thread function_6cb8b5584723528d(widget_ref, widget_type);
    function_9ce93e3d909b00fb(widget_ref, widget_type);

    start_time = gettime();

    if(var_536711e101433266 > 0) {
      utility::waittill_notify_or_timeout("scripted_widget_streamed_" + data.widget_types[widget_type].index, var_536711e101433266);
    } else {
      self waittill("scripted_widget_streamed_" + data.widget_types[widget_type].index);
    }

    println("<dev string:x3d4>" + widget_ref + "<dev string:x2a2>" + gettime() - start_time);
  }

  index = reserve(widget_ref, widget_type);

  if(isDefined(index)) {
    if(isDefined(widget_struct)) {
      if(isDefined(widget_struct.param)) {
        function_bfa6932336246cd5(widget_struct.param, data.var_7f12a3bfa6c803b2[index]["param_"], data.widget_types[widget_type].parameters);
      }

      if(isDefined(widget_struct.data)) {
        function_bfa6932336246cd5(widget_struct.data, data.var_7f12a3bfa6c803b2[index]["data_"]);
      }

      if(isDefined(widget_struct.state)) {
        function_bfa6932336246cd5(widget_struct.state, data.var_7f12a3bfa6c803b2[index]["state_"], data.widget_types[widget_type].states);
      }

      if(isent(widget_struct.ent)) {
        assert(isDefined(widget_struct.anchor_type), "<dev string:x3f9>");
        function_69f03965910f772b(widget_ref, widget_struct.ent, widget_struct.anchor_type);
      }

      if(isDefined(widget_struct.position)) {
        set_position(widget_ref, widget_struct.position.left, widget_struct.position.top, widget_struct.position.horizontal_anchor, widget_struct.position.vertical_anchor, widget_struct.position.var_d5a4f5f7b4e2145d);
      }

      if(isDefined(widget_struct.remove_on_death)) {
        function_924be5760e9be508(widget_ref, widget_struct.remove_on_death);
      }

      var_e432dd8e9134dfdc = widget_struct.priority ?? 0;
      var_63406f0821e98bc4 = widget_struct.under_hud ?? 0;
      var_47c4fe77ad698cdb = widget_struct.var_59e2ff60bf69c885 ?? 0;
      var_9cd38043ae62aede = !var_63406f0821e98bc4 && isDefined(widget_struct.var_75cd5d826f93b64c) ? widget_struct.var_75cd5d826f93b64c : 0;
      var_6fc96df1d4e73e80 = var_e432dd8e9134dfdc + (var_63406f0821e98bc4 << 3) + (var_47c4fe77ad698cdb << 4) + (var_9cd38043ae62aede << 5);
      function_bfa6932336246cd5(var_6fc96df1d4e73e80, data.var_7f12a3bfa6c803b2[index]["hud_"]);
    }

    var_a103833906fdd4f0 = self.var_b3fac61551332095[widget_ref].var_a103833906fdd4f0;
    function_7f01d134d1bb56ee(widget_ref, widget_type, data.var_7f12a3bfa6c803b2[index]["data_"], var_a103833906fdd4f0);
    self setclientomnvar(data.var_7f12a3bfa6c803b2[index]["type_"], data.widget_types[widget_type].index);

    if(var_7ab87fa8949e1ddc) {
      self notify("scripted_widget_created_" + widget_ref);
    }

    return true;
  } else {
    assertmsg("<dev string:x44a>");
  }

  return false;
}

function function_652736891a41e948(widget_prefix) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x483>");
  assert(isDefined(widget_prefix), "<dev string:x4de>");
  widget = function_8871b3ec93b79cd0(widget_prefix, getDvar(@ "g_mapname"));

  if(isDefined(widget)) {
    return widget;
  }

  widget = function_8871b3ec93b79cd0(widget_prefix, [getprojectname(), level.gametype]);

  if(isDefined(widget)) {
    return widget;
  }

  mode = "mp";

  if(utility::issp()) {
    mode = "sp";
  }

  widget = function_8871b3ec93b79cd0(widget_prefix, [getprojectname(), mode]);

  if(isDefined(widget)) {
    return widget;
  }

  widget = function_8871b3ec93b79cd0(widget_prefix, getprojectname());

  if(isDefined(widget)) {
    return widget;
  }

  if(isDefined(level.gametype)) {
    widget = function_8871b3ec93b79cd0(widget_prefix, level.gametype);

    if(isDefined(widget)) {
      return widget;
    }
  }

  widget = function_8871b3ec93b79cd0(widget_prefix, mode);

  if(isDefined(widget)) {
    return widget;
  }

  if(function_6e3fc5b0297a7c73(widget_prefix)) {
    return hashcat(%"scriptedwidget:", widget_prefix);
  }

  if(getdvarint(@ "hash_8c3631c954c9e749", 0) != 0) {
    println("<dev string:x526>" + widget_prefix + "<dev string:x1a2>");
    assertmsg("<dev string:x526>" + widget_prefix + "<dev string:x55b>");
  }
}

function function_8871b3ec93b79cd0(widget_prefix, params) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x483>");
  assert(isDefined(widget_prefix), "<dev string:x4de>");
  assert(isDefined(params) && (isstring(params) || isarray(params)), "<dev string:x5bd>");
  var_e6e1aca8ad914aa9 = "";

  if(isstring(params)) {
    var_e6e1aca8ad914aa9 = widget_prefix + "_" + params;
  } else if(isarray(params)) {
    for(i = 0; i < params.size; i++) {
      if(!isDefined(params[i])) {
        return;
      }

      var_e6e1aca8ad914aa9 += params[i];

      if(i + 1 < params.size) {
        var_e6e1aca8ad914aa9 += "_";
      }
    }

    var_e6e1aca8ad914aa9 = widget_prefix + "_" + var_e6e1aca8ad914aa9;
  } else {
    var_e6e1aca8ad914aa9 = widget_prefix;
  }

  if(function_6e3fc5b0297a7c73(var_e6e1aca8ad914aa9)) {
    return hashcat(%"scriptedwidget:", var_e6e1aca8ad914aa9);
  }
}

function function_6e3fc5b0297a7c73(widget_type) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  return isDefined(level.scripted_widgets) && isDefined(level.scripted_widgets.widget_types[widget_type]);
}

function function_4367fdab654090b4(widget_asset, param_name, property_name) {
  assert(isDefined(level.scripted_widgets), "<dev string:x63d>");

  if(!isxhashasset(widget_asset)) {
    widget_asset = hashcat(%"scriptedwidget:", widget_asset);
  }

  widget_data = getscriptbundle(widget_asset);

  if(!isxhash(param_name)) {
    param_name = getxhash(param_name);
  }

  if(isDefined(widget_data.parameters[param_name])) {
    if(!isxhash(property_name)) {
      property_name = getxhash(property_name);
    }

    foreach(property in widget_data.parameters[param_name].properties) {
      if(property.variant_object.property == property_name) {
        return function_a3fb6a4c9d54d830(property);
      }
    }
  }
}

function function_ddfaaede7a78e56f(widget_asset, param_name) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x483>");

  if(!isxhashasset(widget_asset)) {
    widget_asset = hashcat(%"scriptedwidget:", widget_asset);
  }

  if(!isxhash(param_name)) {
    param_name = getxhash(param_name);
  }

  return level.scripted_widgets.widget_types[widget_asset].parameters[param_name];
}

function function_734a525a9edf873d(widget_asset) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x483>");

  if(!isxhashasset(widget_asset)) {
    widget_asset = hashcat(%"scriptedwidget:", widget_asset);
  }

  return level.scripted_widgets.widget_types[widget_asset].parameters;
}

function private function_d9b22346e3419eac(widget_ref, omnvar_suffix, omnvar_override, var_7454c50dae6b1380) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  var_7c024f75324ab27d = {};
  data = level.scripted_widgets;

  if(isDefined(omnvar_override)) {
    if(!isxhashasset(widget_ref)) {
      widget_ref = hashcat(%"scriptedwidget:", widget_ref);
    }

    var_7c024f75324ab27d.omnvar = omnvar_override;
    var_7c024f75324ab27d.type = widget_ref;
    var_7c024f75324ab27d.time_omnvar = var_7454c50dae6b1380;
    assert(isDefined(data.widget_types[widget_ref]));
  } else {
    widget_ref = tolower(widget_ref);

    if(!is_active(widget_ref)) {
      return;
    }

    active_widget = self.var_b3fac61551332095[widget_ref];
    var_7c024f75324ab27d.omnvar = data.var_7f12a3bfa6c803b2[active_widget.index][omnvar_suffix];
    var_7c024f75324ab27d.type = active_widget.widget_type;
    var_7c024f75324ab27d.time_omnvar = data.var_7f12a3bfa6c803b2[active_widget.index]["time_"];
    var_7c024f75324ab27d.var_a103833906fdd4f0 = active_widget.var_a103833906fdd4f0;
  }

  return var_7c024f75324ab27d;
}

function function_93b2788e05115648(widget_ref, param_ref, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "param_", omnvar_override);

  if(isDefined(data)) {
    parameters = level.scripted_widgets.widget_types[data.type].parameters;
    function_bfa6932336246cd5(param_ref, data.omnvar, parameters);
  }
}

function set_data(widget_ref, data_val, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(isDefined(data)) {
    function_bfa6932336246cd5(data_val, data.omnvar);
  }
}

function function_81f1a3aea40627d3(widget_asset, state_name) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  assert(isDefined(level.scripted_widgets), "<dev string:x693>");

  if(!isxhashasset(widget_asset)) {
    widget_asset = hashcat(%"scriptedwidget:", widget_asset);
  }

  if(!isxhash(state_name)) {
    state_name = getxhash(state_name);
  }

  return level.scripted_widgets.widget_types[widget_asset].states[state_name];
}

function set_state(widget_ref, state, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "state_", omnvar_override);

  if(isDefined(data)) {
    states = level.scripted_widgets.widget_types[data.type].states;
    function_bfa6932336246cd5(state, data.omnvar, states);
  }
}

function function_69f03965910f772b(widget_ref, anchor_ent, anchor_type) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref);

  if(!is_active(widget_ref)) {
    return;
  }

  anchor_type = hashcat(%"scriptedwidgetanchorsettings:", anchor_type);
  data = level.scripted_widgets;
  assert(isDefined(data.anchor_types[anchor_type]), "<dev string:x6ee>" + getxhashsourcename(anchor_type) + "<dev string:x6fb>");

  if(!isDefined(self.var_ee7b3c5755530a30)) {
    self.var_ee7b3c5755530a30 = [];
  }

  ent_num = anchor_ent getentitynumber();

  if(!isDefined(self.var_ee7b3c5755530a30[ent_num])) {
    self.var_ee7b3c5755530a30[ent_num] = [];
  }

  active_widget = self.var_b3fac61551332095[widget_ref];

  if(isDefined(active_widget.ent_num)) {
    self.var_ee7b3c5755530a30[active_widget.ent_num][widget_ref] = undefined;

    if(self.var_ee7b3c5755530a30[active_widget.ent_num].size == 0) {
      self.var_ee7b3c5755530a30[active_widget.ent_num] = undefined;
      self notify("_automatic_remove_anchored_widget_" + active_widget.ent_num);
    }
  }

  active_widget.ent_num = ent_num;
  self.var_ee7b3c5755530a30[ent_num][widget_ref] = active_widget.index;
  ent_omnvar = data.var_7f12a3bfa6c803b2[active_widget.index]["ent_"];
  self setclientomnvar(ent_omnvar, anchor_ent);
  function_bfa6932336246cd5(data.anchor_types[anchor_type], data.var_7f12a3bfa6c803b2[active_widget.index]["position_"]);
  thread function_bbf3c75a748aaf3f(anchor_ent);
}

function function_924be5760e9be508(widget_ref, var_8e66758fc7065bc7 = 1) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref);

  if(!is_active(widget_ref)) {
    return;
  }

  self.var_b3fac61551332095[widget_ref].remove_on_death = var_8e66758fc7065bc7;
}

function set_position(widget_ref, x_pos, y_pos, horizontal_anchor, vertical_anchor, var_d5a4f5f7b4e2145d, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "position_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  if(!isDefined(var_d5a4f5f7b4e2145d)) {
    var_d5a4f5f7b4e2145d = 1;
  }

  x_pos = int(x_pos);
  y_pos = int(y_pos);

  switch (horizontal_anchor) {
    case 0:
      assert(x_pos >= -63 && x_pos <= 1984, "<dev string:x797>" + -63 + "<dev string:x7da>" + 1984 + "<dev string:x7e0>");
      x_pos -= -63;
      break;
    case 1:
    case 3:
      assert(x_pos >= -1023 && x_pos <= 1024, "<dev string:x797>" + -1023 + "<dev string:x7da>" + 1024 + "<dev string:x7f4>");
      x_pos -= -1023;
      break;
    case 2:
      assert(x_pos >= -1984 && x_pos <= 63, "<dev string:x797>" + -1984 + "<dev string:x7da>" + 63 + "<dev string:x80a>");
      x_pos += 1984;
      break;
  }

  switch (vertical_anchor) {
    case 0:
      assert(y_pos >= -483 && y_pos <= 1564, "<dev string:x81f>" + -483 + "<dev string:x7da>" + 1564 + "<dev string:x862>");
      y_pos -= -483;
      break;
    case 1:
    case 3:
      assert(y_pos >= -1023 && y_pos <= 1024, "<dev string:x81f>" + -1023 + "<dev string:x7da>" + 1024 + "<dev string:x875>");
      y_pos -= -1023;
      break;
    case 2:
      assert(y_pos >= -1564 && y_pos <= 483, "<dev string:x81f>" + -1564 + "<dev string:x7da>" + 483 + "<dev string:x88b>");
      y_pos += 1564;
      break;
  }

  y_bits = y_pos << 11;
  horizontal_anchor_bits = horizontal_anchor << 22;
  vertical_anchor_bits = vertical_anchor << 24;
  var_47e2e298af451186 = (var_d5a4f5f7b4e2145d ? 1 : 0) << 26;
  packed_position = x_pos + y_bits + horizontal_anchor_bits + vertical_anchor_bits + var_47e2e298af451186;
  self setclientomnvar(data.omnvar, packed_position);
}

function function_7a574ded475049b4(datatype) {
  if(!isDefined(datatype)) {
    return 0;
  }

  switch (datatype) {
    case #"hash_a653d8ebf51ebac4":
      return 1;
    case #"hash_5b6fb3c943bab625":
      return 2;
    case #"hash_175a301ae8d1236a":
      return 3;
    default:
      return 0;
  }
}

function function_6c8fe12ce87722d6(datatype) {
  if(!isDefined(datatype)) {
    return 0;
  }

  switch (datatype) {
    case #"hash_4fdc8686e8ea358":
      return 1;
    case #"hash_62df33229372c36a":
      return 2;
    case #"hash_175a301ae8d1236a":
      return 3;
    default:
      return 0;
  }
}

function function_5654e499f103e68c(widget_ref, var_9ef663aa73529ba0, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "position_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  position_data = self getclientomnvar(data.omnvar);
  x_pos = (position_data & 2047) >> 0;
  y_pos = (position_data & 2047) >> 11;
  horizontal_anchor = (position_data & 3) >> 22;
  vertical_anchor = (position_data & 3) >> 24;

  switch (horizontal_anchor) {
    case 0:
      x_pos += -63;
      break;
    case 1:
    case 3:
      x_pos += -1023;
      break;
    case 2:
      x_pos -= 1984;
      break;
  }

  switch (vertical_anchor) {
    case 0:
      y_pos += -483;
      break;
    case 1:
    case 3:
      y_pos += -1023;
      break;
    case 2:
      y_pos -= 1564;
      break;
  }

  if(var_9ef663aa73529ba0) {
    x_pos = (x_pos - -63) / 2047;
    y_pos = (y_pos - -483) / 2047;
  }

  return (x_pos, y_pos, 0);
}

function set_priority(widget_ref, priority, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  if(isDefined(omnvar_override)) {
    self setclientomnvar(omnvar_override, priority);
  }

  data = function_d9b22346e3419eac(widget_ref, "hud_");

  if(isDefined(data)) {
    var_16369e4d979257ba = self getclientomnvar(data.omnvar);
    var_16369e4d979257ba |= priority << 0;
    self setclientomnvar(data.omnvar, var_16369e4d979257ba);
  }
}

function function_dd7a63eea5bde0dc(widget_ref, field_values, no_timestamp, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override, var_7454c50dae6b1380);

  if(!isDefined(data)) {
    return;
  }

  function_8cf5fd538d9951dd(data.type, data.omnvar, field_values, data.time_omnvar, data.var_a103833906fdd4f0, no_timestamp);
}

function function_f15c5dfb6c0f57c7(widget_ref, field, value, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_fd763dfab121ebdc(data.type, data.omnvar, field, value, data.var_a103833906fdd4f0);
}

function function_a1e7466f6ab50dd7(widget_ref, field, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  value = function_36ff92d61c415b99(data.type, data.omnvar, [field], data.var_a103833906fdd4f0);
  function_fd763dfab121ebdc(data.type, data.omnvar, field, !value[field], data.var_a103833906fdd4f0);
}

function private function_7a9327e41ffb64b2(widget_type, omnvar, var_a103833906fdd4f0, var_994530d3b11193fc, mask, enabled) {
  var_fe16e9e8d0e25448 = level.scripted_widgets.widget_types[widget_type];
  var_994530d3b11193fc = function_b7c625ef0b569112(var_994530d3b11193fc);
  var_b2b22461873975c1 = var_fe16e9e8d0e25448.var_b2b22461873975c1;

  if(!isDefined(var_b2b22461873975c1) || !isDefined(var_b2b22461873975c1[var_994530d3b11193fc])) {
    return;
  }

  field_name = var_b2b22461873975c1[var_994530d3b11193fc].field;
  field_values = function_36ff92d61c415b99(widget_type, omnvar, [field_name], var_a103833906fdd4f0);
  current_value = field_values[field_name] ?? 0;

  if(enabled) {
    current_value |= mask;
  } else {
    current_value &= ~mask;
  }

  function_fd763dfab121ebdc(widget_type, omnvar, field_name, current_value, var_a103833906fdd4f0);
}

function private function_10d6aa584e0e6178(widget_ref, var_994530d3b11193fc, omnvar_override, mask, enabled) {
  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  var_fe16e9e8d0e25448 = level.scripted_widgets.widget_types[data.type];

  if(!isDefined(var_fe16e9e8d0e25448) || !isDefined(var_fe16e9e8d0e25448.var_b2b22461873975c1)) {
    return;
  }

  if(isDefined(var_994530d3b11193fc)) {
    function_7a9327e41ffb64b2(data.type, data.omnvar, data.var_a103833906fdd4f0, var_994530d3b11193fc, mask, enabled);
    return;
  }

  foreach(reference, _ in var_fe16e9e8d0e25448.var_b2b22461873975c1) {
    function_7a9327e41ffb64b2(data.type, data.omnvar, data.var_a103833906fdd4f0, reference, mask, enabled);
  }
}

function function_17cb4d316aab4821(widget_ref, var_994530d3b11193fc, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_10d6aa584e0e6178(widget_ref, var_994530d3b11193fc, omnvar_override, 1, 1);
}

function function_981da8ea23741d2c(widget_ref, var_994530d3b11193fc, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_10d6aa584e0e6178(widget_ref, var_994530d3b11193fc, omnvar_override, 1, 0);
}

function function_5d206a4709c0eb11(widget_ref, var_994530d3b11193fc, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_10d6aa584e0e6178(widget_ref, var_994530d3b11193fc, omnvar_override, 2, 1);
}

function function_6ed8ca78245957da(widget_ref, var_994530d3b11193fc, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_10d6aa584e0e6178(widget_ref, var_994530d3b11193fc, omnvar_override, 2, 0);
}

function function_2cdbc1f2631070dc(widget_ref, current_pct, target_pct, time, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_a5884eba814ff4a9(data.type, data.omnvar, current_pct, target_pct, time, data.time_omnvar);
}

function function_1f64ed5f88c8ce49(widget_ref, current_pct, bool, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_edbb7fcd923a5f0e(data.type, data.omnvar, current_pct, bool, data.time_omnvar);
}

function function_cd5be9aeaf7e4e4f(widget_ref, current_pct, current_alpha, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_8addc2ad9b69713a(data.type, data.omnvar, current_pct, current_alpha, data.time_omnvar);
}

function function_81e44c6e7ca93502(widget_ref, count, max_count, time, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_50729a8ba609355(data.type, data.omnvar, count, max_count, time, data.time_omnvar);
}

function function_f8f9d6824872c8e9(widget_ref, timestamp, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "time_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  self setclientomnvar(data.omnvar, timestamp);
}

function function_1cbc8727b7beb808(widget_ref, fields, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  return function_36ff92d61c415b99(data.type, data.omnvar, fields, data.var_a103833906fdd4f0);
}

function function_e7a2cd21db9131ee(widget_type, field) {
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  if(!data.widget_types[widget_type]) {
    return;
  }

  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  field = function_b2e49ff7cbc3fc1c(field);
  assert(isDefined(var_f889729a5d3ddcc9), "<dev string:x8a1>" + getxhashsourcename(widget_type) + "<dev string:x8ba>");
  assert(isDefined(var_f889729a5d3ddcc9.fields[field]), "<dev string:x911>" + function_886d6ce36915ff2c(field) + "<dev string:x925>" + getxhashsourcename(widget_type) + "<dev string:x948>");

  if(isDefined(var_f889729a5d3ddcc9) && isDefined(var_f889729a5d3ddcc9.fields[field])) {
    return var_f889729a5d3ddcc9.fields[field].max_value;
  }
}

function function_542bdf561be928a8(widget_type, field) {
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  if(!data.widget_types[widget_type]) {
    return;
  }

  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  field = function_b2e49ff7cbc3fc1c(field);
  assert(isDefined(var_f889729a5d3ddcc9), "<dev string:x8a1>" + getxhashsourcename(widget_type) + "<dev string:x8ba>");
  assert(isDefined(var_f889729a5d3ddcc9.fields[field]), "<dev string:x911>" + function_886d6ce36915ff2c(field) + "<dev string:x925>" + getxhashsourcename(widget_type) + "<dev string:x948>");

  if(isDefined(var_f889729a5d3ddcc9) && isDefined(var_f889729a5d3ddcc9.fields[field])) {
    return var_f889729a5d3ddcc9.fields[field].min_value;
  }
}

function function_912e21a45abeae9d(widget_type, group_name) {
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  if(!data.widget_types[widget_type]) {
    return;
  }

  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  group_name = function_2ae2122ff77c7780(group_name);

  if(isDefined(var_f889729a5d3ddcc9) && isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name])) {
    return var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].count;
  }
}

function function_3e6cbbc3bb6b0544(widget_ref, group_name, group_index, fields, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  return function_be250f1771083c75(data.type, data.omnvar, group_name, group_index, fields, data.var_a103833906fdd4f0);
}

function function_a35100072b1349df(widget_ref, group_name, group_index, field, omnvar_override) {
  values = function_3e6cbbc3bb6b0544(widget_ref, group_name, group_index, [field], omnvar_override);

  if(isDefined(values)) {
    return values[field];
  }
}

function function_decde18d77492c18(widget_ref, group_name, group_index, field_values, no_timestamp, omnvar_override, var_7454c50dae6b1380) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override, var_7454c50dae6b1380);

  if(!isDefined(data)) {
    return;
  }

  function_a546790e875abe29(data.type, data.omnvar, group_name, group_index, field_values, data.time_omnvar, data.var_a103833906fdd4f0, no_timestamp);
}

function function_c6ee2f72d660fbfb(widget_ref, group_name, group_index, field, value, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  function_a0966a869e7a7a40(data.type, data.omnvar, group_name, group_index, field, value, data.var_a103833906fdd4f0);
}

function destroy(widget_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref);

  if(!is_active(widget_ref)) {
    self notify("scripted_widget_cancelled_" + widget_ref);
    return;
  }

  index = release(widget_ref);

  if(isDefined(index)) {
    omnvarname = level.scripted_widgets.var_7f12a3bfa6c803b2[index]["type_"];
    self setclientomnvar(omnvarname, 0);
    self notify("scripted_widget_destroyed_" + widget_ref);
  }
}

function is_active(widget_ref) {
  if(!function_1d678e943064d3c5()) {
    return false;
  }

  widget_ref = tolower(widget_ref);

  if(!isDefined(self.var_b3fac61551332095[widget_ref])) {
    return false;
  }

  index = function_36a0076d9df356fe(widget_ref);

  if(isDefined(index)) {
    omnvarname = level.scripted_widgets.var_7f12a3bfa6c803b2[index]["type_"];

    if(!self function_5c766d1d0140b86(omnvarname)) {
      return false;
    }
  }

  return true;
}

function function_36a0076d9df356fe(widget_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref);

  if(isDefined(self.var_b3fac61551332095[widget_ref])) {
    return self.var_b3fac61551332095[widget_ref].index;
  }
}

function available(widget_type) {
  if(!function_1d678e943064d3c5()) {
    return false;
  }

  if(!isDefined(self.var_6dfd888d8d61534b)) {
    return true;
  }

  available_count = self.var_6dfd888d8d61534b.size;

  if(available_count == 0) {
    return false;
  }

  if(isDefined(widget_type)) {
    data = level.scripted_widgets;

    if(!isxhashasset(widget_type)) {
      widget_type = hashcat(%"scriptedwidget:", widget_type);
    }

    if(!isDefined(data.widget_types[widget_type])) {
      return false;
    }

    var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
    required = function_8d8fc3f61711bc6d(widget_type);

    if(available_count < required) {
      return false;
    }

    if(required > 1) {
      for(i = self.var_6dfd888d8d61534b.size - 1; i >= 0; i--) {
        if(function_4bf59b69c1b1fd98(self.var_6dfd888d8d61534b[i], var_f889729a5d3ddcc9.var_ce2c3c2e107514d0)) {
          return true;
        }
      }

      return false;
    }
  }

  return true;
}

function function_9ce93e3d909b00fb(widget_ref, widget_type) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  widget_index = data.widget_types[widget_type].index - 1;
  var_64ccd3c5bd2bd418 = "ui_scripted_widget_streamer_hint_" + int(widget_index / 32);
  var_22229554844b25c2 = widget_index % 32;

  if(utility::issharedfuncdefined(#"snd", #"transient_load")) {
    var_16d5df85947b5cb4 = self getclientomnvar(var_64ccd3c5bd2bd418);

    if(!(var_16d5df85947b5cb4 & 1 << var_22229554844b25c2)) {
      foreach(var_10deb288d14a41c0 in data.widget_types[widget_type].var_e53acc1cfc72fdf8) {
        utility::callsharedfunc(#"snd", #"transient_load", var_10deb288d14a41c0);
      }
    }
  }

  guid = utility::callsharedfunc(#"player", #"getplayerguid", self);

  if(!isDefined(data.var_f447447715fff484[widget_type][guid])) {
    data.var_f447447715fff484[widget_type][guid] = [];
  }

  data.var_f447447715fff484[widget_type][guid][widget_ref] = 1;
  thread function_2150cae686222406();
  self function_47457b9ec007482e(var_64ccd3c5bd2bd418, var_22229554844b25c2, 1, 1);
}

function function_b98f30e715fd13b8(widget_ref, widget_type) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  guid = utility::callsharedfunc(#"player", #"getplayerguid", self);

  if(!isDefined(data.var_f447447715fff484[widget_type][guid])) {
    return;
  }

  data.var_f447447715fff484[widget_type][guid][widget_ref] = undefined;

  if(data.var_f447447715fff484[widget_type][guid].size == 0) {
    widget_index = data.widget_types[widget_type].index - 1;
    var_64ccd3c5bd2bd418 = "ui_scripted_widget_streamer_hint_" + int(widget_index / 32);
    var_22229554844b25c2 = widget_index % 32;
    self function_47457b9ec007482e(var_64ccd3c5bd2bd418, var_22229554844b25c2, 1, 0);
    data.var_824c1173a02858bd[widget_type][guid] = undefined;

    if(data.var_824c1173a02858bd[widget_type].size == 0 && utility::issharedfuncdefined(#"snd", #"transient_unload")) {
      foreach(var_10deb288d14a41c0 in data.widget_types[widget_type].var_e53acc1cfc72fdf8) {
        utility::callsharedfunc(#"snd", #"transient_unload", var_10deb288d14a41c0);
      }
    }
  }
}

function function_6cb8b5584723528d(widget_ref, widget_type) {
  self endon(#"death_or_disconnect");
  utility::waittill_any("scripted_widget_destroyed_" + widget_ref, "scripted_widget_cancelled_" + widget_ref);
  function_b98f30e715fd13b8(widget_ref, widget_type);
}

function has_streamer_hint(widget_ref, widget_type) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  guid = utility::callsharedfunc(#"player", #"getplayerguid", self);
  return data.var_f447447715fff484[widget_type][guid][widget_ref];
}

function is_streamed(widget_type) {
  assert(level utility::flag("<dev string:x40>"), "<dev string:x5d>");
  data = level.scripted_widgets;

  if(!isxhashasset(widget_type)) {
    widget_type = hashcat(%"scriptedwidget:", widget_type);
  }

  guid = utility::callsharedfunc(#"player", #"getplayerguid", self);
  return data.var_824c1173a02858bd[widget_type][guid];
}

function function_57fea0bc7b3d53f7(list_ref, widget_type, list_items) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  create(list_ref, widget_type);
  self.var_b3fac61551332095[list_ref].list = [];

  if(isDefined(list_items)) {
    function_bb009aa99aadd9c1(list_ref, list_items);
  }
}

function function_66e5dda546037c3f(list_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  function_4fee8f875eb183d6(list_ref);
  destroy(list_ref);
}

function function_2ac0ab23c4b54848(list_ref, item_ref, item_type, var_bd01d0157eb4b067) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  items = [];
  items[item_ref] = item_type;
  function_bb009aa99aadd9c1(list_ref, items, var_bd01d0157eb4b067);
}

function function_bb009aa99aadd9c1(list_ref, list_items, var_bd01d0157eb4b067) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  items = [];
  omnvars = [];

  foreach(item_ref, item_type in list_items) {
    if(!isxhashasset(item_type)) {
      item_type = hashcat(%"scriptedwidget:", item_type);
    }

    omnvar_index = function_a458685a0fe51f5b(list_ref, tolower(item_ref), item_type);
    assert(isDefined(omnvar_index), "<dev string:x95b>");

    if(isDefined(omnvar_index)) {
      items[items.size] = item_type;
      omnvars[omnvars.size] = omnvar_index;
    }
  }

  function_d317df8268207da7(list_ref, items, omnvars, var_bd01d0157eb4b067);
}

function function_aaa5a6a57bedba5(list_ref, items) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  assert(self.var_b3fac61551332095[list_ref].list.size == items.size, "<dev string:x9c5>");
  self.var_b3fac61551332095[list_ref].list = [];

  foreach(index, item_ref in items) {
    item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);
    assert(isDefined(item_data), "<dev string:xa09>" + item_ref + "<dev string:xa53>");
    self.var_b3fac61551332095[list_ref].list[index] = item_data.omnvar_index;
  }

  function_e688a7a0cac3149e(list_ref);
}

function function_a8a42f8e8aa0dd3f(list_ref, var_dbecadc8e4358e6f, var_dbecaec8e43590a2) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  var_a7b87a258f57351a = function_2f27a9ff0f33aec2(list_ref, var_dbecadc8e4358e6f);
  var_a7b879258f5732e7 = function_2f27a9ff0f33aec2(list_ref, var_dbecaec8e43590a2);
  assert(isDefined(var_a7b87a258f57351a), "<dev string:xa55>" + var_dbecadc8e4358e6f + "<dev string:xa75>");
  assert(isDefined(var_a7b879258f5732e7), "<dev string:xa55>" + var_dbecaec8e43590a2 + "<dev string:xa75>");
  index_1 = undefined;
  index_2 = undefined;
  var_68b7a7e4dab2533e = var_a7b87a258f57351a.omnvar_index;
  var_68b7a6e4dab2510b = var_a7b879258f5732e7.omnvar_index;

  foreach(index, omnvar_index in self.var_b3fac61551332095[list_ref].list) {
    if(omnvar_index == var_68b7a7e4dab2533e) {
      index_1 = index;
    }

    if(omnvar_index == var_68b7a6e4dab2510b) {
      index_2 = index;
    }
  }

  self.var_b3fac61551332095[list_ref].list[index_1] = var_a7b879258f5732e7.omnvar_index;
  self.var_b3fac61551332095[list_ref].list[index_2] = var_a7b87a258f57351a.omnvar_index;
  function_e688a7a0cac3149e(list_ref);
}

function function_52d561531715279a(list_ref, shift_amount) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  list_size = self.var_b3fac61551332095[list_ref].list.size;
  assert(list_size >= abs(shift_amount), "<dev string:xa92>" + list_ref + "<dev string:xaad>" + shift_amount + "<dev string:xab3>" + list_size + "<dev string:xabe>");
  shift_index = shift_amount;

  if(shift_amount < 0) {
    shift_index += list_size;
  }

  var_fbf066eadb07a7b2 = utility::array_slice(self.var_b3fac61551332095[list_ref].list, 0, shift_index);
  var_fbf065eadb07a57f = utility::array_slice(self.var_b3fac61551332095[list_ref].list, shift_index, list_size);
  self.var_b3fac61551332095[list_ref].list = arraycombine(var_fbf065eadb07a57f, var_fbf066eadb07a7b2);
  function_e688a7a0cac3149e(list_ref);
}

function function_b282113fe68755d0(list_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  self.var_b3fac61551332095[list_ref].list = arrayreverse(self.var_b3fac61551332095[list_ref].list);
  function_e688a7a0cac3149e(list_ref);
}

function function_428b263004632f8(widget_ref, horizontal_alignment, vertical_alignment, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  data = function_d9b22346e3419eac(widget_ref, "data_", omnvar_override);

  if(!isDefined(data)) {
    return;
  }

  alignment = "";

  switch (vertical_alignment) {
    case 0:
      alignment = "Top";
      break;
    case 1:
      alignment = "Middle";
      break;
    case 2:
      alignment = "Bottom";
      break;
  }

  switch (horizontal_alignment) {
    case 0:
      alignment += "Left";
      break;
    case 1:
      alignment += "Center";
      break;
    case 2:
      alignment += "Right";
      break;
  }

  set_state(widget_ref, alignment, omnvar_override);
}

function function_c1fe9df9ef716658(list_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  assert(isDefined(self.var_719fa429bc4b04c9[list_ref]), "<dev string:xad7>" + list_ref + "<dev string:xb03>");
  return getarraykeys(self.var_719fa429bc4b04c9[list_ref]);
}

function function_4b04be614dc575bb(list_ref, item_ref, var_8c114fad49678203) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_c0e477fe094206d8(list_ref, [item_ref], var_8c114fad49678203);
}

function function_c0e477fe094206d8(list_ref, list_items, var_8c114fad49678203) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);

  if(!is_active(list_ref)) {
    return;
  }

  omnvars = [];

  foreach(item_ref in list_items) {
    item_ref = tolower(item_ref);
    omnvar_index = function_88d3c9d93e19c10e(list_ref, item_ref);

    if(isDefined(omnvar_index)) {
      omnvars[omnvars.size - 1] = omnvar_index;
    }
  }

  function_f3a75089f979a140(list_ref, omnvars);

  if(var_8c114fad49678203 && !function_38614c24de8c7b52(list_ref)) {
    function_66e5dda546037c3f(list_ref);
  }
}

function function_8ea01fb9860ffa54(list_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);

  if(!is_active(list_ref)) {
    return;
  }

  function_4fee8f875eb183d6(list_ref);
  self.var_b3fac61551332095[list_ref].list = [];
  set_data(list_ref, 0);
}

function function_ca1923c3c73e56c5(list_ref, item_ref, param) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    data = level.scripted_widgets;
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "param_");
    function_bfa6932336246cd5(param, omnvar, data.widget_types[item_data.widget_type].parameters);
  }
}

function function_12e7d25479e189f9(list_ref, item_ref, state) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    data = level.scripted_widgets;
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "state_");
    function_bfa6932336246cd5(state, omnvar, data.widget_types[item_data.widget_type].states);
  }
}

function function_9a104400ea8bd68c(list_ref, item_ref, data_val) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "data_");
    function_bfa6932336246cd5(data_val, omnvar);
  }
}

function function_7d1f65dbcfbe74ef(list_ref, item_ref, field_values, no_timestamp) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "data_");
    time_omnvar = undefined;

    if(!no_timestamp) {
      time_omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "time_");
    }

    function_8cf5fd538d9951dd(item_data.widget_type, omnvar, field_values, time_omnvar);
  }
}

function function_97f1566c9c555e26(list_ref, item_ref, field, value) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "data_");
    function_fd763dfab121ebdc(item_data.widget_type, omnvar, field, value);
  }
}

function function_e2c109f190bf2b53(list_ref, item_ref, current_pct, target_pct, time) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "data_");
    time_omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "time_");
    function_a5884eba814ff4a9(item_data.widget_type, omnvar, current_pct, target_pct, time, time_omnvar);
  }
}

function function_8ccaeb7568eb91ff(list_ref, item_ref, count, max_count, time) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "data_");
    time_omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "time_");
    function_50729a8ba609355(item_data.widget_type, omnvar, count, max_count, time, time_omnvar);
  }
}

function function_dca70380626a41a4(list_ref, item_ref, timestamp) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  item_data = function_2f27a9ff0f33aec2(list_ref, item_ref);

  if(isDefined(item_data)) {
    group = self.var_b3fac61551332095[list_ref].group;
    omnvar = function_7366ccbab2fde2f1(group, item_data.omnvar_index, "time_");
    function_bfa6932336246cd5(timestamp, omnvar);
  }
}

function function_be2e1c2559f8f915(list_ref, item_ref) {
  if(!function_1d678e943064d3c5()) {
    return false;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);
  return isDefined(self.var_719fa429bc4b04c9[list_ref][item_ref]);
}

function function_38614c24de8c7b52(list_ref) {
  if(!function_1d678e943064d3c5()) {
    return false;
  }

  list_ref = tolower(list_ref);
  return isDefined(self.var_719fa429bc4b04c9[list_ref]) && self.var_719fa429bc4b04c9[list_ref].size > 0;
}

function function_186afd5afa926606(list_ref, item_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  list_ref = tolower(list_ref);
  item_ref = tolower(item_ref);

  if(isDefined(self.var_719fa429bc4b04c9[list_ref][item_ref])) {
    return self.var_719fa429bc4b04c9[list_ref][item_ref].omnvar_index;
  }
}

function anchored_add(anchor_ent, widget_ref, widget_type, anchor_type, widget_struct) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();

  if(!isDefined(widget_struct)) {
    widget_struct = {};
  }

  widget_struct.ent = anchor_ent;
  widget_struct.anchor_type = anchor_type;
  create(widget_ref, widget_type, widget_struct);
}

function function_604b46a8c437c6ff(anchor_ent, widget_ref, param) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_93b2788e05115648(widget_ref, param);
}

function function_faa51eac470d317e(anchor_ent, widget_ref, data) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  set_data(widget_ref, data);
}

function anchored_set_state(anchor_ent, widget_ref, state) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  set_state(widget_ref, state);
}

function function_d90ce8e5dfc9ce81(anchor_ent, widget_ref, field_values, omnvar_override) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  return function_1cbc8727b7beb808(widget_ref, field_values, omnvar_override);
}

function function_f67a7797f3301a25(anchor_ent, widget_ref, field_values, no_timestamp) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_dd7a63eea5bde0dc(widget_ref, field_values, no_timestamp);
}

function function_4976cb462af2e961(anchor_ent, widget_ref, current_pct, target_pct, time) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_2cdbc1f2631070dc(widget_ref, current_pct, target_pct, time);
}

function function_74a4e8eebcc55bd6(anchor_ent, widget_ref, current_pct, bool) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_1f64ed5f88c8ce49(widget_ref, current_pct, bool);
}

function function_8fe0abaf9b6c7602(anchor_ent, widget_ref, current_pct, current_alpha) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_cd5be9aeaf7e4e4f(widget_ref, current_pct, current_alpha);
}

function function_f0c014afded8b6c6(anchor_ent, widget_ref, timestamp) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  widget_ref = tolower(widget_ref) + anchor_ent getentitynumber();
  function_f8f9d6824872c8e9(widget_ref, timestamp);
}

function anchored_remove(anchor_ent, widget_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  ent_num = anchor_ent getentitynumber();
  widget_ref = tolower(widget_ref) + ent_num;
  function_d63d0c4c46ba304(widget_ref, ent_num);
}

function function_cfce75b10119749f(anchor_ent) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  function_fc9b148df14cfcf8(anchor_ent getentitynumber());
}

function function_8e4f996b7b8fdf86(anchor_ent, widget_ref) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  ent_num = anchor_ent getentitynumber();
  widget_ref = tolower(widget_ref) + ent_num;
  return isDefined(self.var_ee7b3c5755530a30[ent_num][widget_ref]);
}

function private function_d63d0c4c46ba304(widget_ref, ent_num) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  if(isDefined(self.var_ee7b3c5755530a30[ent_num])) {
    if(isDefined(self.var_ee7b3c5755530a30[ent_num][widget_ref])) {
      destroy(widget_ref);
    }

    self.var_ee7b3c5755530a30[ent_num][widget_ref] = undefined;

    if(self.var_ee7b3c5755530a30[ent_num].size == 0) {
      self.var_ee7b3c5755530a30[ent_num] = undefined;
      self notify("_automatic_remove_anchored_widget_" + ent_num);
    }
  }
}

function private function_fc9b148df14cfcf8(ent_num, reason) {
  if(!function_1d678e943064d3c5()) {
    return;
  }

  if(isDefined(self.var_ee7b3c5755530a30[ent_num])) {
    reasonisdeath = reason == "death";

    foreach(widget_ref, index in self.var_ee7b3c5755530a30[ent_num]) {
      if(!is_active(widget_ref)) {
        continue;
      }

      active_widget = self.var_b3fac61551332095[widget_ref];
      var_de8e73fd262d9236 = active_widget.remove_on_death ?? 1;

      if(reasonisdeath && !var_de8e73fd262d9236) {
        active_widget.ent_num = undefined;
        continue;
      }

      destroy(widget_ref);
    }

    self.var_ee7b3c5755530a30[ent_num] = undefined;
    self notify("_automatic_remove_anchored_widget_" + ent_num);
  }
}

function private function_bbf3c75a748aaf3f(ent) {
  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  ent_num = ent getentitynumber();
  self notify("_automatic_remove_anchored_widget_" + ent_num);
  self endon("_automatic_remove_anchored_widget_" + ent_num);
  msg = ent utility::waittill_any_return("death", "disconnect", "deleted");
  thread function_fc9b148df14cfcf8(ent_num, msg);
}

function private function_d308b6632639bde9(value, archetype, field, packed_value, clear) {
  data = level.scripted_widgets.archetypes;
  field = function_b2e49ff7cbc3fc1c(field);
  assert(isDefined(data[archetype]), "<dev string:xb1e>" + getxhashsourcename(archetype) + "<dev string:xb63>");
  assert(isDefined(data[archetype].fields[field]), "<dev string:xb7b>" + getxhashsourcename(archetype) + "<dev string:xbc0>" + function_886d6ce36915ff2c(field) + "<dev string:x2b4>");

  if(!isDefined(data[archetype]) || !isDefined(data[archetype].fields[field])) {
    return packed_value;
  }

  return function_1b5b0f6775409812(value, data[archetype].fields[field], function_b2e49ff7cbc3fc1c(field), archetype, packed_value, clear);
}

function private function_a6ef1a5eb9da56b0(widget_type) {
  data = level.scripted_widgets;

  if(!isDefined(data.widget_types[widget_type]) || !isDefined(data.widget_types[widget_type].archetype)) {
    return widget_type;
  }

  return data.widget_types[widget_type].archetype;
}

function private function_1b5b0f6775409812(value, field_data, var_110903be4bb92373, var_ec8ce643b74e5e5f, packed_value, clear) {
  if(value > field_data.max_value) {
    assert("<dev string:xbcf>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:xbf2>" + var_110903be4bb92373 + "<dev string:xbfd>" + value + "<dev string:xc14>" + field_data.max_value + "<dev string:xc25>");
    value = field_data.max_value;
  }

  if(value < field_data.min_value) {
    assert("<dev string:xc3f>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:xbf2>" + var_110903be4bb92373 + "<dev string:xbfd>" + value + "<dev string:xc62>" + field_data.min_value + "<dev string:xc73>");
    value = field_data.min_value;
  }

  value = int((value - field_data.min_value) / field_data.step_increment + 0.5);

  if(clear) {
    packed_value &= ~field_data.mask;
  }

  packed_value |= value << field_data.shift;
  return packed_value;
}

function private function_55e6f33e16677046(value, archetype, field) {
  data = level.scripted_widgets.archetypes;
  field = function_b2e49ff7cbc3fc1c(field);
  assert(isDefined(data[archetype]), "<dev string:xb1e>" + getxhashsourcename(archetype) + "<dev string:xb63>");
  assert(isDefined(data[archetype].fields[field]), "<dev string:xb7b>" + getxhashsourcename(archetype) + "<dev string:xbc0>" + function_886d6ce36915ff2c(field) + "<dev string:x2b4>");

  if(!isDefined(data[archetype]) || !isDefined(data[archetype].fields[field])) {
    return 0;
  }

  return function_f9af076e19de7563(value, data[archetype].fields[field]);
}

function private function_f9af076e19de7563(value, field_data) {
  value = (value &field_data.mask) >> field_data.shift;
  value *= field_data.step_increment;
  value += field_data.min_value;
  return value;
}

function private function_8cf5fd538d9951dd(widget_type, omnvar, field_values, time_omnvar, var_a103833906fdd4f0, no_timestamp) {
  data = level.scripted_widgets;
  assert(isDefined(data.widget_types[widget_type]), "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:x2b4>");

  if(!isDefined(data.widget_types[widget_type])) {
    return;
  }

  var_ec8ce643b74e5e5f = function_a6ef1a5eb9da56b0(widget_type);
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);

  if(!isDefined(var_f889729a5d3ddcc9)) {
    return;
  }

  fields = var_f889729a5d3ddcc9.fields;
  var_df8abd9a5a073a33 = var_f889729a5d3ddcc9.var_df8abd9a5a073a33;
  var_a14e61d5b196dfc1 = [];
  var_a14e61d5b196dfc1[omnvar] = 0;

  if(var_a103833906fdd4f0) {
    foreach(var_c6292665ba100a98 in var_a103833906fdd4f0) {
      foreach(var_fbb491b3dc7d662f in var_c6292665ba100a98.omnvars) {
        var_a14e61d5b196dfc1[var_fbb491b3dc7d662f] = 0;
      }
    }
  }

  foreach(field, value in field_values) {
    var_21a59c6956bd82d4 = function_b2e49ff7cbc3fc1c(field);

    if(isDefined(fields[var_21a59c6956bd82d4])) {
      value = function_1969bbce2ecdd7a6(value, fields[var_21a59c6956bd82d4], var_21a59c6956bd82d4, var_ec8ce643b74e5e5f);

      if(!isDefined(value)) {
        continue;
      }

      value = clamp(value, 0, fields[var_21a59c6956bd82d4].max_value);
      omnvar_name = omnvar;

      if(isDefined(fields[var_21a59c6956bd82d4].var_d1d990df30825593)) {
        omnvar_name = var_a103833906fdd4f0[fields[var_21a59c6956bd82d4].var_d1d990df30825593].omnvars[fields[var_21a59c6956bd82d4].var_983670dceb9f4466];
      }

      var_a14e61d5b196dfc1[omnvar_name] = function_1b5b0f6775409812(value, fields[var_21a59c6956bd82d4], function_b2e49ff7cbc3fc1c(var_21a59c6956bd82d4), var_ec8ce643b74e5e5f, var_a14e61d5b196dfc1[omnvar_name]);
      continue;
    }

    var_99fa4f6e9252ae9b = function_2ae2122ff77c7780(field);

    if(!isDefined(var_df8abd9a5a073a33[var_99fa4f6e9252ae9b]) || !isarray(value)) {
      continue;
    }

    foreach(group_index, var_e2a6904fbe888cb9 in value) {
      if(!isDefined(var_df8abd9a5a073a33[var_99fa4f6e9252ae9b].fields[group_index])) {
        continue;
      }

      var_61703d2f7cca4877 = var_df8abd9a5a073a33[var_99fa4f6e9252ae9b].fields[group_index];

      foreach(var_9ceee985504004de, var_483d68144e07ff93 in var_e2a6904fbe888cb9) {
        var_99482c2d199a22d0 = function_b2e49ff7cbc3fc1c(var_9ceee985504004de);

        if(!isDefined(var_61703d2f7cca4877[var_99482c2d199a22d0])) {
          continue;
        }

        field_data = var_61703d2f7cca4877[var_99482c2d199a22d0];
        var_483d68144e07ff93 = function_1969bbce2ecdd7a6(var_483d68144e07ff93, field_data, var_99482c2d199a22d0, var_ec8ce643b74e5e5f);

        if(!isDefined(var_483d68144e07ff93)) {
          continue;
        }

        omnvar_name = omnvar;

        if(var_a103833906fdd4f0 && isDefined(field_data.var_d1d990df30825593)) {
          omnvar_name = var_a103833906fdd4f0[field_data.var_d1d990df30825593].omnvars[field_data.var_983670dceb9f4466];
        }

        var_a14e61d5b196dfc1[omnvar_name] = function_1b5b0f6775409812(var_483d68144e07ff93, field_data, function_b2e49ff7cbc3fc1c(var_99482c2d199a22d0), var_ec8ce643b74e5e5f, var_a14e61d5b196dfc1[omnvar_name]);
      }
    }
  }

  foreach(omnvar_name, packed_value in var_a14e61d5b196dfc1) {
    self setclientomnvar(omnvar_name, packed_value);
  }

  if(!no_timestamp && isDefined(time_omnvar)) {
    self setclientomnvar(time_omnvar, gettime());
  }
}

function private function_fd763dfab121ebdc(widget_type, omnvar, field, value, var_a103833906fdd4f0) {
  data = level.scripted_widgets;
  assert(isDefined(data.widget_types[widget_type]), "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:x2b4>");

  if(!isDefined(data.widget_types[widget_type])) {
    return;
  }

  var_ec8ce643b74e5e5f = function_a6ef1a5eb9da56b0(widget_type);
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);

  if(!isDefined(var_f889729a5d3ddcc9)) {
    return;
  }

  fields = var_f889729a5d3ddcc9.fields;
  field = function_b2e49ff7cbc3fc1c(field);
  assert(isDefined(fields[field]), "<dev string:xc8d>" + function_886d6ce36915ff2c(field) + "<dev string:xc95>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:x1a2>");

  if(!isDefined(fields[field])) {
    return;
  }

  if(var_a103833906fdd4f0 && isDefined(fields[field].var_d1d990df30825593)) {
    omnvar = var_a103833906fdd4f0[fields[field].var_d1d990df30825593].omnvars[fields[field].var_983670dceb9f4466];
  }

  packed_value = self getclientomnvar(omnvar);
  value = function_1969bbce2ecdd7a6(value, fields[field], field, var_ec8ce643b74e5e5f);

  if(!isDefined(value)) {
    return;
  }

  value = clamp(value, 0, fields[field].max_value);
  packed_value = function_1b5b0f6775409812(value, fields[field], function_b2e49ff7cbc3fc1c(field), var_ec8ce643b74e5e5f, packed_value, 1);
  self setclientomnvar(omnvar, packed_value);
}

function private function_36ff92d61c415b99(widget_type, omnvar, fields, var_a103833906fdd4f0) {
  data = level.scripted_widgets;
  assert(isDefined(data.widget_types[widget_type]), "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:x2b4>");

  if(!isDefined(data.widget_types[widget_type])) {
    return [];
  }

  var_ec8ce643b74e5e5f = function_a6ef1a5eb9da56b0(widget_type);
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);

  if(!isDefined(var_f889729a5d3ddcc9)) {
    return [];
  }

  archetype_fields = var_f889729a5d3ddcc9.fields;

  if(!isDefined(fields)) {
    fields = getarraykeys(archetype_fields);
  }

  values = [];
  values[omnvar] = self getclientomnvar(omnvar);

  if(var_a103833906fdd4f0) {
    foreach(var_c6292665ba100a98 in var_a103833906fdd4f0) {
      foreach(var_fbb491b3dc7d662f in var_c6292665ba100a98.omnvars) {
        values[var_fbb491b3dc7d662f] = self getclientomnvar(var_fbb491b3dc7d662f);
      }
    }
  }

  field_values = [];

  foreach(field in fields) {
    var_21a59c6956bd82d4 = function_b2e49ff7cbc3fc1c(field);
    assert(isDefined(archetype_fields[var_21a59c6956bd82d4]), "<dev string:xc8d>" + function_886d6ce36915ff2c(var_21a59c6956bd82d4) + "<dev string:xc95>" + getxhashsourcename(var_ec8ce643b74e5e5f) + "<dev string:x1a2>");

    if(!isDefined(archetype_fields[var_21a59c6956bd82d4])) {
      continue;
    }

    field_data = archetype_fields[var_21a59c6956bd82d4];

    if(isDefined(field_data.var_d1d990df30825593)) {
      omnvar_name = var_a103833906fdd4f0[field_data.var_d1d990df30825593].omnvars[field_data.var_983670dceb9f4466];
    } else {
      omnvar_name = omnvar;
    }

    field_values[field] = function_f9af076e19de7563(values[omnvar_name], field_data);
  }

  return field_values;
}

function private function_a546790e875abe29(widget_type, omnvar, group_name, group_index, field_values, time_omnvar, var_a103833906fdd4f0, no_timestamp) {
  data = level.scripted_widgets;

  if(!isDefined(data.widget_types[widget_type])) {
    return;
  }

  var_ec8ce643b74e5e5f = function_a6ef1a5eb9da56b0(widget_type);
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  group_name = function_2ae2122ff77c7780(group_name);

  if(!isDefined(var_f889729a5d3ddcc9) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name]) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index])) {
    return;
  }

  var_61703d2f7cca4877 = var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index];
  var_a14e61d5b196dfc1 = [];
  var_a14e61d5b196dfc1[omnvar] = self getclientomnvar(omnvar);

  if(var_a103833906fdd4f0) {
    foreach(var_c6292665ba100a98 in var_a103833906fdd4f0) {
      foreach(var_fbb491b3dc7d662f in var_c6292665ba100a98.omnvars) {
        var_a14e61d5b196dfc1[var_fbb491b3dc7d662f] = self getclientomnvar(var_fbb491b3dc7d662f);
      }
    }
  }

  foreach(field, value in field_values) {
    var_21a59c6956bd82d4 = function_b2e49ff7cbc3fc1c(field);

    if(!isDefined(var_61703d2f7cca4877[var_21a59c6956bd82d4])) {
      continue;
    }

    field_data = var_61703d2f7cca4877[var_21a59c6956bd82d4];
    value = function_1969bbce2ecdd7a6(value, field_data, var_21a59c6956bd82d4, var_ec8ce643b74e5e5f);

    if(!isDefined(value)) {
      continue;
    }

    omnvar_name = omnvar;

    if(var_a103833906fdd4f0 && isDefined(field_data.var_d1d990df30825593)) {
      omnvar_name = var_a103833906fdd4f0[field_data.var_d1d990df30825593].omnvars[field_data.var_983670dceb9f4466];
    }

    var_a14e61d5b196dfc1[omnvar_name] = function_1b5b0f6775409812(value, field_data, function_b2e49ff7cbc3fc1c(var_21a59c6956bd82d4), var_ec8ce643b74e5e5f, var_a14e61d5b196dfc1[omnvar_name], 1);
  }

  foreach(omnvar_name, packed_value in var_a14e61d5b196dfc1) {
    self setclientomnvar(omnvar_name, packed_value);
  }

  if(!no_timestamp && isDefined(time_omnvar)) {
    self setclientomnvar(time_omnvar, gettime());
  }
}

function private function_a0966a869e7a7a40(widget_type, omnvar, group_name, group_index, field, value, var_a103833906fdd4f0) {
  data = level.scripted_widgets;

  if(!isDefined(data.widget_types[widget_type])) {
    return;
  }

  var_ec8ce643b74e5e5f = function_a6ef1a5eb9da56b0(widget_type);
  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  group_name = function_2ae2122ff77c7780(group_name);
  field = function_b2e49ff7cbc3fc1c(field);

  if(!isDefined(var_f889729a5d3ddcc9) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name]) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index])) {
    return;
  }

  var_61703d2f7cca4877 = var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index];

  if(!isDefined(var_61703d2f7cca4877[field])) {
    return;
  }

  field_data = var_61703d2f7cca4877[field];

  if(var_a103833906fdd4f0 && isDefined(field_data.var_d1d990df30825593)) {
    omnvar = var_a103833906fdd4f0[field_data.var_d1d990df30825593].omnvars[field_data.var_983670dceb9f4466];
  }

  packed_value = self getclientomnvar(omnvar);
  value = function_1969bbce2ecdd7a6(value, field_data, field, var_ec8ce643b74e5e5f);

  if(!isDefined(value)) {
    return;
  }

  packed_value = function_1b5b0f6775409812(value, field_data, function_b2e49ff7cbc3fc1c(field), var_ec8ce643b74e5e5f, packed_value, 1);
  self setclientomnvar(omnvar, packed_value);
}

function private function_be250f1771083c75(widget_type, omnvar, group_name, group_index, fields, var_a103833906fdd4f0) {
  data = level.scripted_widgets;

  if(!isDefined(data.widget_types[widget_type])) {
    return [];
  }

  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);
  group_name = function_2ae2122ff77c7780(group_name);

  if(!isDefined(var_f889729a5d3ddcc9) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name]) || !isDefined(var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index])) {
    return [];
  }

  var_61703d2f7cca4877 = var_f889729a5d3ddcc9.var_df8abd9a5a073a33[group_name].fields[group_index];

  if(!isDefined(fields)) {
    fields = getarraykeys(var_61703d2f7cca4877);
  }

  values = [];
  values[omnvar] = self getclientomnvar(omnvar);

  if(var_a103833906fdd4f0) {
    foreach(var_c6292665ba100a98 in var_a103833906fdd4f0) {
      foreach(var_fbb491b3dc7d662f in var_c6292665ba100a98.omnvars) {
        values[var_fbb491b3dc7d662f] = self getclientomnvar(var_fbb491b3dc7d662f);
      }
    }
  }

  field_values = [];

  foreach(field in fields) {
    var_21a59c6956bd82d4 = function_b2e49ff7cbc3fc1c(field);

    if(!isDefined(var_61703d2f7cca4877[var_21a59c6956bd82d4])) {
      continue;
    }

    field_data = var_61703d2f7cca4877[var_21a59c6956bd82d4];

    if(isDefined(field_data.var_d1d990df30825593)) {
      omnvar_name = var_a103833906fdd4f0[field_data.var_d1d990df30825593].omnvars[field_data.var_983670dceb9f4466];
    } else {
      omnvar_name = omnvar;
    }

    field_values[field] = function_f9af076e19de7563(values[omnvar_name], field_data);
  }

  return field_values;
}

function private function_a5884eba814ff4a9(widget_type, omnvar, current_pct, target_pct, time, time_omnvar) {
  data = level.scripted_widgets;
  widget_archetypes = level.scripted_widgets.archetypes;
  archetype = % "hash_30fb60496773b970";
  assert(isDefined(data.widget_types[widget_type]) && data.widget_types[widget_type].archetype == archetype, "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:xcc5>" + getxhashsourcename(archetype) + "<dev string:xcd2>");

  if(!isDefined(data.widget_types[widget_type]) || data.widget_types[widget_type].archetype != archetype) {
    return;
  }

  var_a5bb9524c3d61cc = #"current_pct";
  var_b137dc9cf540f5c4 = #"target_pct";
  var_e8eeefe794939784 = #"time";
  current_pct = clamp(current_pct, 0, widget_archetypes[archetype].fields[var_a5bb9524c3d61cc].max_value);
  target_pct = clamp(target_pct, 0, widget_archetypes[archetype].fields[var_b137dc9cf540f5c4].max_value);
  packed_value = 0;
  packed_value = function_d308b6632639bde9(current_pct, archetype, var_a5bb9524c3d61cc, packed_value);
  packed_value = function_d308b6632639bde9(target_pct, archetype, var_b137dc9cf540f5c4, packed_value);
  packed_value = function_d308b6632639bde9(time, archetype, var_e8eeefe794939784, packed_value);
  self setclientomnvar(omnvar, packed_value);
  self setclientomnvar(time_omnvar, gettime());
}

function private function_edbb7fcd923a5f0e(widget_type, omnvar, current_pct, bool, time_omnvar) {
  data = level.scripted_widgets;
  widget_archetypes = level.scripted_widgets.archetypes;
  archetype = % "hash_5f97da188cc7b7e5";
  assert(isDefined(data.widget_types[widget_type]) && data.widget_types[widget_type].archetype == archetype, "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:xcc5>" + getxhashsourcename(archetype) + "<dev string:xcd2>");

  if(!isDefined(data.widget_types[widget_type]) || data.widget_types[widget_type].archetype != archetype) {
    return;
  }

  var_a5bb9524c3d61cc = #"current_pct";
  var_7a82544175d7e2d5 = #"bool";
  current_pct = clamp(current_pct, 0, widget_archetypes[archetype].fields[var_a5bb9524c3d61cc].max_value);
  packed_value = 0;
  packed_value = function_d308b6632639bde9(current_pct, archetype, var_a5bb9524c3d61cc, packed_value);
  packed_value = function_d308b6632639bde9(bool, archetype, var_7a82544175d7e2d5, packed_value);
  self setclientomnvar(omnvar, packed_value);
  self setclientomnvar(time_omnvar, gettime());
}

function private function_8addc2ad9b69713a(widget_type, omnvar, current_pct, current_alpha, time_omnvar) {
  data = level.scripted_widgets;
  widget_archetypes = level.scripted_widgets.archetypes;
  archetype = % "hash_11e4e971f1764713";
  assert(isDefined(data.widget_types[widget_type]) && data.widget_types[widget_type].archetype == archetype, "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:xcc5>" + getxhashsourcename(archetype) + "<dev string:xcd2>");

  if(!isDefined(data.widget_types[widget_type]) || data.widget_types[widget_type].archetype != archetype) {
    return;
  }

  var_a5bb9524c3d61cc = #"current_pct";
  var_fdc04cb75a840023 = #"current_alpha";
  current_pct = clamp(current_pct, 0, widget_archetypes[archetype].fields[var_a5bb9524c3d61cc].max_value);
  current_alpha = clamp(current_alpha, 0, widget_archetypes[archetype].fields[var_fdc04cb75a840023].max_value);
  packed_value = 0;
  packed_value = function_d308b6632639bde9(current_pct, archetype, var_a5bb9524c3d61cc, packed_value);
  packed_value = function_d308b6632639bde9(current_alpha, archetype, var_fdc04cb75a840023, packed_value);
  self setclientomnvar(omnvar, packed_value);
  self setclientomnvar(time_omnvar, gettime());
}

function private function_50729a8ba609355(widget_type, omnvar, count, max_count, time, time_omnvar) {
  data = level.scripted_widgets;
  widget_archetypes = level.scripted_widgets.archetypes;
  archetype = % "hash_4be23b86080cdcf6";
  assert(isDefined(data.widget_types[widget_type]) && data.widget_types[widget_type].archetype == archetype, "<dev string:x2a6>" + getxhashsourcename(widget_type) + "<dev string:xcc5>" + getxhashsourcename(archetype) + "<dev string:xcd2>");

  if(!isDefined(data.widget_types[widget_type]) || data.widget_types[widget_type].archetype != archetype) {
    return;
  }

  var_b32c9b6fc84b9392 = #"count";
  var_f0bf5547495a2c97 = #"max_count";
  count = clamp(count, 0, widget_archetypes[archetype].fields[var_b32c9b6fc84b9392].max_value);

  if(isDefined(max_count)) {
    max_count = clamp(max_count, 0, widget_archetypes[archetype].fields[var_f0bf5547495a2c97].max_value);
  } else {
    max_count = 0;
  }

  if(!isDefined(time)) {
    time = 0;
  }

  packed_value = 0;
  packed_value = function_d308b6632639bde9(count, archetype, "count", packed_value);
  packed_value = function_d308b6632639bde9(max_count, archetype, "max_count", packed_value);
  packed_value = function_d308b6632639bde9(time, archetype, "time", packed_value);
  self setclientomnvar(omnvar, packed_value);

  if(time > 0 && isDefined(time_omnvar)) {
    self setclientomnvar(time_omnvar, gettime());
  }
}

function private function_bfa6932336246cd5(value, omnvar, ref_table, mask, shift) {
  if(!isint(value) && isDefined(ref_table)) {
    if(!isxhash(value)) {
      value = getxhash(value);
    }

    value = ref_table[value];
  }

  if(isint(value)) {
    if(isDefined(shift)) {
      value <<= shift;
    }

    if(isDefined(mask)) {
      omnvar_value = self getclientomnvar(omnvar);
      omnvar_value &= ~mask;
      value |= omnvar_value;
    }

    self setclientomnvar(omnvar, value);
  }
}

function private function_31acd2506afda85(current_index) {
  return (current_index + 1) % level.scripted_widgets.max_widgets;
}

function private function_60aa03122dfc9861(widget_ref, widget_type, var_f889729a5d3ddcc9) {
  assert(isPlayer(self), "<dev string:xce5>");

  if(!isPlayer(self)) {
    return;
  }

  for(i = self.var_6dfd888d8d61534b.size - 1; i >= 0; i--) {
    index = self.var_6dfd888d8d61534b[i];

    if(function_4bf59b69c1b1fd98(index, var_f889729a5d3ddcc9.var_ce2c3c2e107514d0)) {
      self.var_be61ad67e9b09fb[index] = 1;
      self.var_6dfd888d8d61534b = arrayremove(self.var_6dfd888d8d61534b, index);
      function_d88c1e61b08a6d32(index);
      var_5f8dc394ce1bb548 = index;
      var_2dc3906d7d3f59af = level.scripted_widgets.var_5efe4ada2f42ba2f;
      var_7f12a3bfa6c803b2 = level.scripted_widgets.var_7f12a3bfa6c803b2;
      var_a103833906fdd4f0 = [];

      for(j = 0; j < var_f889729a5d3ddcc9.var_ce2c3c2e107514d0; j++) {
        var_5f8dc394ce1bb548 = function_31acd2506afda85(var_5f8dc394ce1bb548);
        self.var_be61ad67e9b09fb[var_5f8dc394ce1bb548] = 1;
        self.var_6dfd888d8d61534b = arrayremove(self.var_6dfd888d8d61534b, var_5f8dc394ce1bb548);
        function_d88c1e61b08a6d32(var_5f8dc394ce1bb548, 1);
        var_a103833906fdd4f0[j] = {
          #omnvars: [], #index: var_5f8dc394ce1bb548
        };

        if(j < var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 - 1) {
          foreach(var_fbb491b3dc7d662f in var_2dc3906d7d3f59af) {
            var_a103833906fdd4f0[j].omnvars[var_fbb491b3dc7d662f.name] = var_7f12a3bfa6c803b2[var_5f8dc394ce1bb548][var_fbb491b3dc7d662f.name];
          }

          continue;
        }

        foreach(var_96f0a212fdaff944, var_fbb491b3dc7d662f in var_2dc3906d7d3f59af) {
          if(var_96f0a212fdaff944 > var_f889729a5d3ddcc9.var_dcab5b5545e553c4) {
            break;
          }

          var_a103833906fdd4f0[j].omnvars[var_fbb491b3dc7d662f.name] = var_7f12a3bfa6c803b2[var_5f8dc394ce1bb548][var_fbb491b3dc7d662f.name];
        }
      }

      self.var_b3fac61551332095[widget_ref] = {
        #var_a103833906fdd4f0: var_a103833906fdd4f0, #widget_type: widget_type, #index: index
      };
      self.var_caf8874bd35dda24[index] = widget_ref;
      return index;
    }
  }

  assertmsg("<dev string:xd29>" + var_f889729a5d3ddcc9.var_ce2c3c2e107514d0 + "<dev string:xd3c>" + widget_ref + "<dev string:xd71>" + getxhashsourcename(widget_type) + "<dev string:xd7d>");
}

function private reserve(widget_ref, widget_type) {
  data = level.scripted_widgets;
  index = undefined;
  assert(isPlayer(self), "<dev string:xce5>");

  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.var_6dfd888d8d61534b)) {
    self.var_6dfd888d8d61534b = [];

    for(i = 0; i < data.max_widgets; i++) {
      self.var_6dfd888d8d61534b[i] = data.max_widgets - 1 - i;
    }
  }

  if(!isDefined(self.var_be61ad67e9b09fb)) {
    self.var_be61ad67e9b09fb = [];
  }

  if(!isDefined(self.var_b3fac61551332095)) {
    self.var_b3fac61551332095 = [];
  }

  if(!isDefined(self.var_caf8874bd35dda24)) {
    self.var_caf8874bd35dda24 = [];
  }

  var_f889729a5d3ddcc9 = function_d440725a43894f87(widget_type);

  if(self.var_6dfd888d8d61534b.size > 0) {
    if((istrue(var_f889729a5d3ddcc9.var_ce2c3c2e107514d0) ?? 0) > 0) {
      index = function_60aa03122dfc9861(widget_ref, widget_type, var_f889729a5d3ddcc9);
    } else {
      index = self.var_6dfd888d8d61534b[self.var_6dfd888d8d61534b.size - 1];
      self.var_6dfd888d8d61534b[self.var_6dfd888d8d61534b.size - 1] = undefined;
      self.var_be61ad67e9b09fb[index] = 1;
      self.var_b3fac61551332095[widget_ref] = {
        #widget_type: widget_type, #index: index
      };
      self.var_caf8874bd35dda24[index] = widget_ref;
      function_d88c1e61b08a6d32(index);
    }
  }

  return index;
}

function private function_71b9e7caeb76a9f0(index) {
  size = self.var_6dfd888d8d61534b.size;

  for(i = size - 1; i >= 0; i--) {
    if(self.var_6dfd888d8d61534b[i] > index) {
      arrayinsert(self.var_6dfd888d8d61534b, index, i + 1);
      return;
    }

    if(self.var_6dfd888d8d61534b[i] == index) {
      assertmsg("<dev string:xda6>" + index + "<dev string:xdb7>");
      return;
    }
  }

  arrayinsert(self.var_6dfd888d8d61534b, index, 0);
}

function private release(widget_ref) {
  data = level.scripted_widgets;
  indices = [];
  assert(isPlayer(self), "<dev string:xce5>");

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(self.var_b3fac61551332095[widget_ref])) {
    indices[0] = self.var_b3fac61551332095[widget_ref].index;

    foreach(var_a103833906fdd4f0 in self.var_b3fac61551332095[widget_ref].var_a103833906fdd4f0 ?? []) {
      indices[indices.size] = var_a103833906fdd4f0.index;
    }
  }

  foreach(index in indices) {
    self.var_be61ad67e9b09fb[index] = undefined;

    if(data.var_85cc405a98ca4c14) {
      function_71b9e7caeb76a9f0(index);
      continue;
    }

    self.var_6dfd888d8d61534b[self.var_6dfd888d8d61534b.size] = index;
  }

  self.var_b3fac61551332095[widget_ref] = undefined;

  if(isDefined(indices[0])) {
    self.var_caf8874bd35dda24[indices[0]] = undefined;
  }

  return indices[0];
}

function private closed(index) {
  if(isDefined(self.var_caf8874bd35dda24)) {
    widget_ref = self.var_caf8874bd35dda24[index];

    if(isDefined(widget_ref)) {
      thread destroy(widget_ref);
    }
  }
}

function private function_1eb6d41879e5a72e() {
  self notify(#"hash_27f5119a37b6ca48");
  self endon(#"hash_27f5119a37b6ca48");
  self endon(#"death_or_disconnect");
  waittillframeend();

  foreach(interaction, count in self.var_e76083bf6c07d5c3) {
    self notify(interaction, count);
  }

  self.var_e76083bf6c07d5c3 = undefined;
}

function private interaction(value) {
  data = level.scripted_widgets;
  widget_index = value >> 6;
  var_b78e1f35df59d715 = getxhash("" + (value & 63));
  widget_type = data.var_cb516fcc6c1301ed[widget_index];
  interaction = widget_type ? data.widget_types[widget_type].interactions[var_b78e1f35df59d715] : undefined;

  if(interaction) {
    if(!isDefined(self.var_e76083bf6c07d5c3)) {
      self.var_e76083bf6c07d5c3 = [];
      thread function_1eb6d41879e5a72e();
    }

    self.var_e76083bf6c07d5c3[interaction] = (self.var_e76083bf6c07d5c3[interaction] ?? 0) + 1;
  }
}

function private streamed(value) {
  data = level.scripted_widgets;
  widget = data.var_cb516fcc6c1301ed[value];

  if(widget) {
    guid = utility::callsharedfunc(#"player", #"getplayerguid", self);
    data.var_824c1173a02858bd[widget][guid] = 1;
  }

  self notify("scripted_widget_streamed_" + value);
}

function private function_2150cae686222406() {
  self notify(#"hash_e3ff88c3296af89f");
  self endon(#"hash_e3ff88c3296af89f");

  if(!function_1d678e943064d3c5()) {
    return;
  }

  guid = utility::callsharedfunc(#"player", #"getplayerguid", self);
  self waittill(#"disconnect");
  data = level.scripted_widgets;

  foreach(streamer_hint in data.var_f447447715fff484) {
    streamer_hint[guid] = undefined;
  }

  foreach(var_83e001413a7ca93c in data.var_824c1173a02858bd) {
    var_83e001413a7ca93c[guid] = undefined;
  }
}

function private function_b5649d1020610d2f() {
  self notify(#"hash_9bc72316672cdacd");
  self endon(#"hash_9bc72316672cdacd");
  self endon(#"death_or_disconnect");
  waittillframeend();

  foreach(message, payload in self.var_e6f659b5efbaf08e) {
    self notify(message, payload);
  }

  self.var_e6f659b5efbaf08e = undefined;
}

function private message(value) {
  data = level.scripted_widgets;
  widget_index = value & 127;
  var_e00c651b9bd1aba6 = value >> 7 & 31;
  payload = value >> 12;
  widget = data.var_cb516fcc6c1301ed[widget_index];

  if(!isDefined(widget) || !isDefined(data.widget_types[widget]) || !isDefined(data.widget_types[widget].var_56a54706780ddcce)) {
    return;
  }

  if(data.widget_types[widget].var_56a54706780ddcce[var_e00c651b9bd1aba6]) {
    if(!isDefined(self.var_e6f659b5efbaf08e)) {
      self.var_e6f659b5efbaf08e = [];
      thread function_b5649d1020610d2f();
    }

    message = data.widget_types[widget].var_56a54706780ddcce[var_e00c651b9bd1aba6];

    if(!isDefined(self.var_e6f659b5efbaf08e[message])) {
      self.var_e6f659b5efbaf08e[message] = [];
    }

    self.var_e6f659b5efbaf08e[message][self.var_e6f659b5efbaf08e[message].size] = payload;
  }
}

function private function_d88c1e61b08a6d32(index, var_4cb43a842e3c096f) {
  data = level.scripted_widgets;

  if(var_4cb43a842e3c096f) {
    foreach(var_fbb491b3dc7d662f in data.var_5efe4ada2f42ba2f) {
      self setclientomnvar(data.var_7f12a3bfa6c803b2[index][var_fbb491b3dc7d662f.name], 0);
    }

    return;
  }

  var_7f12a3bfa6c803b2 = data.var_7f12a3bfa6c803b2[index];
  type_omnvar = var_7f12a3bfa6c803b2["type_"];
  param_omnvar = var_7f12a3bfa6c803b2["param_"];
  data_omnvar = var_7f12a3bfa6c803b2["data_"];
  state_omnvar = var_7f12a3bfa6c803b2["state_"];
  time_omnvar = var_7f12a3bfa6c803b2["time_"];
  position_omnvar = var_7f12a3bfa6c803b2["position_"];
  ent_omnvar = var_7f12a3bfa6c803b2["ent_"];
  var_849b95a08b06168b = var_7f12a3bfa6c803b2["hud_"];
  self setclientomnvar(type_omnvar, 0);
  self setclientomnvar(param_omnvar, 0);
  self setclientomnvar(data_omnvar, 0);
  self setclientomnvar(state_omnvar, 0);
  self setclientomnvar(time_omnvar, 0);
  self setclientomnvar(position_omnvar, 0);
  self setclientomnvar(ent_omnvar, undefined);
  self setclientomnvar(var_849b95a08b06168b, 0);
}

function private function_a458685a0fe51f5b(list_ref, item_ref, widget_type) {
  data = level.scripted_widgets.var_4aef978724a5b5f0;
  omnvar_index = undefined;

  if(!isDefined(self.var_6346b0c87b140939)) {
    self.var_6346b0c87b140939 = [];
    var_9bbaa5db8eb4e926 = 8;

    if(data.num_groups > 1) {
      var_9bbaa5db8eb4e926 -= 1;
    }

    for(i = 0; i < data.max_items; i++) {
      group = int(floor(i / var_9bbaa5db8eb4e926));
      index = i % var_9bbaa5db8eb4e926;

      if(!isDefined(self.var_6346b0c87b140939[group])) {
        self.var_6346b0c87b140939[group] = [];
      }

      self.var_6346b0c87b140939[group][index] = index + 1;
    }
  }

  if(!isDefined(self.var_719fa429bc4b04c9)) {
    self.var_719fa429bc4b04c9 = [];
  }

  if(!isDefined(self.var_b3fac61551332095[list_ref].group)) {
    best_group = undefined;
    best_group_size = 0;

    for(i = 0; i < data.num_groups; i++) {
      group_size = self.var_6346b0c87b140939[i].size;

      if(group_size > best_group_size) {
        best_group = i;
        best_group_size = group_size;
      }
    }

    if(!isDefined(best_group)) {
      return;
    }

    function_1d476225d6bf06ad(list_ref, best_group);
  }

  group = self.var_b3fac61551332095[list_ref].group;
  array_index = self.var_6346b0c87b140939[group].size - 1;

  if(array_index >= 0) {
    omnvar_index = self.var_6346b0c87b140939[group][array_index];
    self.var_6346b0c87b140939[group][array_index] = undefined;

    if(!isDefined(self.var_719fa429bc4b04c9[list_ref])) {
      self.var_719fa429bc4b04c9[list_ref] = [];
    }

    self.var_719fa429bc4b04c9[list_ref][item_ref] = {};
    self.var_719fa429bc4b04c9[list_ref][item_ref].omnvar_index = omnvar_index;
    self.var_719fa429bc4b04c9[list_ref][item_ref].widget_type = widget_type;
    function_9e1b0866ab895c8f(group, omnvar_index);
  }

  return omnvar_index;
}

function private function_1d476225d6bf06ad(list_ref, group_index) {
  group_mask = level.scripted_widgets.var_4aef978724a5b5f0.group_mask;
  group_shift = level.scripted_widgets.var_4aef978724a5b5f0.group_shift;

  if(isDefined(group_mask) && isDefined(group_shift)) {
    omnvar = level.scripted_widgets.var_7f12a3bfa6c803b2[self.var_b3fac61551332095[list_ref].index]["data_"];
    function_bfa6932336246cd5(group_index, omnvar, undefined, group_mask, group_shift);
  }

  self.var_b3fac61551332095[list_ref].group = group_index;
}

function private function_88d3c9d93e19c10e(list_ref, item_ref) {
  omnvar_index = undefined;

  if(isDefined(self.var_719fa429bc4b04c9[list_ref][item_ref])) {
    omnvar_index = self.var_719fa429bc4b04c9[list_ref][item_ref].omnvar_index;

    if(isDefined(omnvar_index)) {
      group = self.var_b3fac61551332095[list_ref].group;
      self.var_6346b0c87b140939[group][self.var_6346b0c87b140939[group].size] = omnvar_index;
      self.var_719fa429bc4b04c9[list_ref][item_ref] = undefined;

      if(self.var_719fa429bc4b04c9[list_ref].size == 0) {
        self.var_719fa429bc4b04c9[list_ref] = undefined;
      }
    }
  }

  return omnvar_index;
}

function private function_4fee8f875eb183d6(list_ref) {
  if(isDefined(self.var_719fa429bc4b04c9[list_ref])) {
    if(self.var_719fa429bc4b04c9[list_ref].size > 0) {
      group = self.var_b3fac61551332095[list_ref].group;

      foreach(item_data in self.var_719fa429bc4b04c9[list_ref]) {
        self.var_6346b0c87b140939[group][self.var_6346b0c87b140939[group].size] = item_data.omnvar_index;
      }
    }

    self.var_719fa429bc4b04c9[list_ref] = undefined;
  }
}

function private function_d317df8268207da7(list_ref, items, omnvars, var_bd01d0157eb4b067) {
  if(var_bd01d0157eb4b067) {
    self.var_b3fac61551332095[list_ref].list = arraycombine(omnvars, self.var_b3fac61551332095[list_ref].list);
  } else {
    self.var_b3fac61551332095[list_ref].list = arraycombine(self.var_b3fac61551332095[list_ref].list, omnvars);
  }

  data = level.scripted_widgets;

  foreach(index, item in items) {
    type_omnvar = function_7366ccbab2fde2f1(self.var_b3fac61551332095[list_ref].group, omnvars[index], "type_");
    self setclientomnvar(type_omnvar, data.widget_types[item].index);
  }

  function_e688a7a0cac3149e(list_ref);
}

function private function_f3a75089f979a140(list_ref, items) {
  self.var_b3fac61551332095[list_ref].list = arrayremove(self.var_b3fac61551332095[list_ref].list, items);
  function_e688a7a0cac3149e(list_ref);
}

function private function_e688a7a0cac3149e(list_ref) {
  max_items = 8;
  value = 0;

  if(level.scripted_widgets.var_4aef978724a5b5f0.num_groups > 1) {
    max_items -= 1;
    value = self.var_b3fac61551332095[list_ref].group << level.scripted_widgets.var_4aef978724a5b5f0.group_shift;
  }

  list = self.var_b3fac61551332095[list_ref].list;

  for(i = 0; i < max_items; i++) {
    if(isDefined(list[i])) {
      value |= list[i] << 4 * i;
    }
  }

  set_data(list_ref, value);
}

function private function_9e1b0866ab895c8f(group, omnvar_index) {
  omnvar_index = function_c6644d96d2e4a47e(group, omnvar_index);
  type_omnvar = "ui_scripted_list_item_" + "type_" + omnvar_index;
  param_omnvar = "ui_scripted_list_item_" + "param_" + omnvar_index;
  data_omnvar = "ui_scripted_list_item_" + "data_" + omnvar_index;
  state_omnvar = "ui_scripted_list_item_" + "state_" + omnvar_index;
  time_omnvar = "ui_scripted_list_item_" + "time_" + omnvar_index;
  self setclientomnvar(type_omnvar, 0);
  self setclientomnvar(param_omnvar, 0);
  self setclientomnvar(data_omnvar, 0);
  self setclientomnvar(state_omnvar, 0);
  self setclientomnvar(time_omnvar, 0);
}

function private function_c6644d96d2e4a47e(group, index) {
  return index + group * 8;
}

function private function_7366ccbab2fde2f1(group, omnvar_index, omnvar_suffix) {
  omnvar_index = function_c6644d96d2e4a47e(group, omnvar_index);
  return "ui_scripted_list_item_" + omnvar_suffix + omnvar_index;
}

function private function_2f27a9ff0f33aec2(list_ref, item_ref) {
  if(isDefined(self.var_719fa429bc4b04c9[list_ref][item_ref])) {
    return self.var_719fa429bc4b04c9[list_ref][item_ref];
  }
}

function private devgui_setup() {
  if(isDefined(level.player)) {
    level.player thread function_40350164a464d052();
    return;
  }

  player_limit = 32;

  if(isDefined(level.players)) {
    foreach(index, player in level.players) {
      if(index > player_limit) {
        break;
      }

      player thread function_40350164a464d052();
    }
  }

  while(true) {
    level waittill(#"connected", player);

    if(level.players.size <= player_limit) {
      player thread function_40350164a464d052();
    }
  }
}

function private function_40350164a464d052() {
  if(isbot(self)) {
    return;
  }

  player_name = self.name ?? "<dev string:xe18>";
  var_bc890858392e127c = "<dev string:xe19>" + (player_name == "<dev string:xe18>" ? "<dev string:xe18>" : player_name + "<dev string:xe2e>");
  devgui::function_9082edeb5db93280(var_bc890858392e127c);
  devgui::function_cd4e263c1f3018ae("<dev string:xe30>", "<dev string:xe48>" + player_name, &function_bdaf95f84e4e966f, 0);
  devgui::function_77df7fe7dd273e10();

  foreach(widget_asset, widget_data in level.scripted_widgets.widget_types) {
    widget_name = strtok(getxhashsourcename(widget_asset), "<dev string:xe55>")[1];

    if(isDefined(widget_name)) {
      devgui::function_9082edeb5db93280("<dev string:xe19>" + (player_name == "<dev string:xe18>" ? player_name : player_name + "<dev string:xe2e>") + widget_name + "<dev string:xe2e>");
      devgui::function_cd4e263c1f3018ae("<dev string:xe57>", "<dev string:xe63>" + widget_name + "<dev string:xe70>" + player_name, &function_f704929adf0d219a, 0);
      devgui::function_cd4e263c1f3018ae("<dev string:xe72>", "<dev string:xe80>" + widget_name + "<dev string:xe70>" + player_name, &function_99c5ca7f698db79b, 0);
      devgui::function_cd4e263c1f3018ae("<dev string:xe8f>", "<dev string:xe96>" + widget_name + "<dev string:xe70>" + player_name, &function_4599ff37ce01a2f5, 0);

      foreach(param_name, param_index in widget_data.parameters) {
        param_name = getxhashsourcename(param_name);
        devgui::function_cd4e263c1f3018ae("<dev string:xe9e>" + param_name, param_name + "<dev string:xe70>" + widget_name + "<dev string:xe70>" + param_name + "<dev string:xe70>" + player_name, &function_ed06e34437df825d, 0);
      }

      foreach(state_name, state_index in widget_data.states) {
        state_name = getxhashsourcename(state_name);
        devgui::function_cd4e263c1f3018ae("<dev string:xeaa>" + state_name, state_name + "<dev string:xe70>" + widget_name + "<dev string:xe70>" + state_name + "<dev string:xe70>" + player_name, &function_a408a7b204fc6a81, 0);
      }

      devgui::function_cd4e263c1f3018ae("<dev string:xeb2>", "<dev string:xeba>" + widget_name + "<dev string:xe70>" + player_name, &function_5fc31f249928a5ed, 0);
      devgui::function_77df7fe7dd273e10();
    }
  }
}

function private function_f704929adf0d219a(params) {
  widget_name = params[0];
  player_name = params[1] ?? "<dev string:xe18>";

  if(!isDefined(level.scripted_widgets.var_33bf4c719cf7e75)) {
    level.scripted_widgets.var_33bf4c719cf7e75 = [];
  }

  var_6385b6f790f697eb = widget_name + (player_name == "<dev string:xe18>" ? "<dev string:xe18>" : "<dev string:xec3>" + player_name);

  if(isDefined(level.scripted_widgets.var_33bf4c719cf7e75[var_6385b6f790f697eb])) {
    return;
  }

  level.scripted_widgets.var_33bf4c719cf7e75[var_6385b6f790f697eb] = 1;
  widget_data = level.scripted_widgets.widget_types[hashcat(%"scriptedwidget:", widget_name)];
  suffix = player_name == "<dev string:xe18>" ? "<dev string:xe18>" : "<dev string:xec3>" + player_name;
  devgui::function_9082edeb5db93280("<dev string:xe19>" + (player_name == "<dev string:xe18>" ? player_name : player_name + "<dev string:xe2e>") + widget_name + "<dev string:xe2e>");

  if(isDefined(widget_data.archetype) && isDefined(level.scripted_widgets.archetypes[widget_data.archetype])) {
    foreach(field, field_data in level.scripted_widgets.archetypes[widget_data.archetype].fields) {
      dvar_name = widget_name + "<dev string:xec3>" + field + suffix;

      if(field_data.step_increment < 1) {
        setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0, 0, field_data.max_value);
      } else {
        setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0, 0, int(field_data.max_value));
      }

      devgui::function_581b7f2e243b8ae4("<dev string:xec5>" + field, "<dev string:xed0>" + dvar_name);
    }
  }

  dvar_name = widget_name + "<dev string:xed7>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0, -63, 1984);
  devgui::function_581b7f2e243b8ae4("<dev string:xee3>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xeee>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0, -483, 1564);
  devgui::function_581b7f2e243b8ae4("<dev string:xefa>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xf05>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 1, 0, 3);
  devgui::function_581b7f2e243b8ae4("<dev string:xf18>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xf33>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 1, 0, 3);
  devgui::function_581b7f2e243b8ae4("<dev string:xf46>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xf5f>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 1);
  devgui::function_581b7f2e243b8ae4("<dev string:xf72>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xf89>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0);
  devgui::function_581b7f2e243b8ae4("<dev string:xf94>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xfa4>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0);
  devgui::function_581b7f2e243b8ae4("<dev string:xfb5>", "<dev string:xed0>" + dvar_name);
  dvar_name = widget_name + "<dev string:xfcb>" + suffix;
  setdevdvarifuninitialized(hashcat(@ "debug_", dvar_name), 0);
  devgui::function_581b7f2e243b8ae4("<dev string:xfe6>", "<dev string:xed0>" + dvar_name);
  devgui::function_77df7fe7dd273e10();
}

function private function_99c5ca7f698db79b(params) {
  widget_name = params[0];
  player_name = params[1] ?? "<dev string:xe18>";
  suffix = player_name == "<dev string:xe18>" ? "<dev string:xe18>" : "<dev string:xec3>" + player_name;
  devgui::function_9082edeb5db93280("<dev string:xe19>" + (player_name == "<dev string:xe18>" ? player_name : player_name + "<dev string:xe2e>") + widget_name + "<dev string:xe2e>");
  widget_data = level.scripted_widgets.widget_types[hashcat(%"scriptedwidget:", widget_name)];

  if(isDefined(widget_data.archetype) && isDefined(level.scripted_widgets.archetypes[widget_data.archetype])) {
    foreach(field, field_data in level.scripted_widgets.archetypes[widget_data.archetype].fields) {
      dvar_name = widget_name + "<dev string:xec3>" + field + suffix;
      deregisterdvar(hashcat(@ "debug_", dvar_name));
    }
  }

  dvar_name = widget_name + "<dev string:xed7>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xeee>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xf05>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xf33>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xf5f>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xf89>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xfa4>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  dvar_name = widget_name + "<dev string:xfcb>" + suffix;
  deregisterdvar(hashcat(@ "debug_", dvar_name));
  devgui::function_d8125b61a464a741("<dev string:x1006>");
  devgui::function_d8125b61a464a741("<dev string:x1010>");
  devgui::function_d8125b61a464a741("<dev string:x1019>");

  if(isDefined(level.scripted_widgets.var_33bf4c719cf7e75)) {
    var_6385b6f790f697eb = widget_name + (player_name == "<dev string:xe18>" ? "<dev string:xe18>" : "<dev string:xec3>" + player_name);
    level.scripted_widgets.var_33bf4c719cf7e75[var_6385b6f790f697eb] = undefined;
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_bdaf95f84e4e966f(params) {
  player_name = params[0] ?? "<dev string:xe18>";

  foreach(widget_asset, widget_data in level.scripted_widgets.widget_types) {
    widget_name = strtok(getxhashsourcename(widget_asset), "<dev string:xe55>")[1];

    if(isDefined(widget_name)) {
      function_99c5ca7f698db79b([widget_name, player_name]);
    }
  }
}

function private function_10fae168f8d1dcd5(player_name) {
  if(player_name) {
    foreach(player in level.players) {
      if(player.name == player_name) {
        return player;
      }
    }

    return;
  }

  return level.player;
}

function private function_99e4c4d4cd77464c(widget_ref, widget_type) {
  self endon(#"death_or_disconnect");
  self endon("<dev string:x101f>" + widget_ref);
  player = self;
  widget_data = level.scripted_widgets.widget_types[hashcat(%"scriptedwidget:", widget_type)];
  dvar_x = widget_type + "<dev string:xed7>";
  dvar_y = widget_type + "<dev string:xeee>";
  var_42fc2c8998dc2578 = widget_type + "<dev string:xf05>";
  var_5fb45113787b182a = widget_type + "<dev string:xf33>";
  dvar_safearea = widget_type + "<dev string:xf5f>";

  if(isDefined(player.name)) {
    dvar_x = dvar_x + "<dev string:xec3>" + player.name;
    dvar_y = dvar_y + "<dev string:xec3>" + player.name;
    var_42fc2c8998dc2578 = var_42fc2c8998dc2578 + "<dev string:xec3>" + player.name;
    var_5fb45113787b182a = var_5fb45113787b182a + "<dev string:xec3>" + player.name;
    dvar_safearea = dvar_safearea + "<dev string:xec3>" + player.name;
  }

  dvar_x = hashcat(@ "debug_", dvar_x);
  dvar_y = hashcat(@ "debug_", dvar_y);
  var_42fc2c8998dc2578 = hashcat(@ "debug_", var_42fc2c8998dc2578);
  var_5fb45113787b182a = hashcat(@ "debug_", var_5fb45113787b182a);
  dvar_safearea = hashcat(@ "debug_", dvar_safearea);
  field_dvars = [];

  if(isDefined(widget_data.archetype) && isDefined(level.scripted_widgets.archetypes[widget_data.archetype])) {
    foreach(field, field_data in level.scripted_widgets.archetypes[widget_data.archetype].fields) {
      dvar_name = widget_type + "<dev string:xec3>" + field;

      if(isDefined(player.name)) {
        dvar_name = dvar_name + "<dev string:xec3>" + player.name;
      }

      field_dvars[field] = hashcat(@ "debug_", dvar_name);
    }
  }

  while(true) {
    x_pos = getdvarint(dvar_x, 0);
    y_pos = getdvarint(dvar_y, 0);
    h_anchor = getdvarint(var_42fc2c8998dc2578, 1);
    v_anchor = getdvarint(var_5fb45113787b182a, 1);
    safe_area = getdvarint(dvar_safearea, 1);
    player set_position(widget_ref, x_pos, y_pos, h_anchor, v_anchor, safe_area != 0);

    if(isDefined(widget_data.archetype) && isDefined(level.scripted_widgets.archetypes[widget_data.archetype])) {
      foreach(field, field_data in level.scripted_widgets.archetypes[widget_data.archetype].fields) {
        field_value = getdvarfloat(field_dvars[field], 0);
        player function_f15c5dfb6c0f57c7(widget_ref, field, field_value);
      }
    }

    waitframe();
  }
}

function private function_4599ff37ce01a2f5(params) {
  player = function_10fae168f8d1dcd5(params[1]);

  if(isDefined(player)) {
    widget_type = params[0];
    widget_ref = "<dev string:x103a>" + widget_type;
    var_4dbc9476d3f706ac = widget_type + "<dev string:xf89>";
    var_a9a6ff07743ec116 = widget_type + "<dev string:xfa4>";
    var_c45ca422c7d3afe3 = widget_type + "<dev string:xfcb>";
    dvar_x = widget_type + "<dev string:xed7>";
    dvar_y = widget_type + "<dev string:xeee>";
    var_42fc2c8998dc2578 = widget_type + "<dev string:xf05>";
    var_5fb45113787b182a = widget_type + "<dev string:xf33>";
    dvar_safearea = widget_type + "<dev string:xf5f>";
    dvar_param = widget_type + "<dev string:x1042>";
    dvar_state = widget_type + "<dev string:x1049>";

    if(isDefined(player.name)) {
      var_4dbc9476d3f706ac = var_4dbc9476d3f706ac + "<dev string:xec3>" + player.name;
      var_a9a6ff07743ec116 = var_a9a6ff07743ec116 + "<dev string:xec3>" + player.name;
      var_c45ca422c7d3afe3 = var_c45ca422c7d3afe3 + "<dev string:xec3>" + player.name;
      dvar_x = dvar_x + "<dev string:xec3>" + player.name;
      dvar_y = dvar_y + "<dev string:xec3>" + player.name;
      var_42fc2c8998dc2578 = var_42fc2c8998dc2578 + "<dev string:xec3>" + player.name;
      var_5fb45113787b182a = var_5fb45113787b182a + "<dev string:xec3>" + player.name;
      dvar_safearea = dvar_safearea + "<dev string:xec3>" + player.name;
      dvar_param = dvar_param + "<dev string:xec3>" + player.name;
      dvar_state = dvar_state + "<dev string:xec3>" + player.name;
    }

    under_hud = getdvarint(hashcat(@ "debug_", var_4dbc9476d3f706ac), 0);
    var_75cd5d826f93b64c = getdvarint(hashcat(@ "debug_", var_a9a6ff07743ec116), 0);
    var_59e2ff60bf69c885 = getdvarint(hashcat(@ "debug_", var_c45ca422c7d3afe3), 0);
    player create(widget_ref, widget_type, {
      #var_59e2ff60bf69c885: var_59e2ff60bf69c885, #var_75cd5d826f93b64c: var_75cd5d826f93b64c, #under_hud: under_hud
    });
    x_pos = getdvarint(hashcat(@ "debug_", dvar_x), 0);
    y_pos = getdvarint(hashcat(@ "debug_", dvar_y), 0);
    h_anchor = getdvarint(hashcat(@ "debug_", var_42fc2c8998dc2578), 1);
    v_anchor = getdvarint(hashcat(@ "debug_", var_5fb45113787b182a), 1);
    safe_area = getdvarint(hashcat(@ "debug_", dvar_safearea), 1);
    player set_position(widget_ref, x_pos, y_pos, h_anchor, v_anchor, safe_area != 0);
    parameter = getDvar(hashcat(@ "debug_", dvar_param), "<dev string:xe18>");

    if(parameter != "<dev string:xe18>") {
      player function_93b2788e05115648(widget_ref, parameter);
    }

    state = getDvar(hashcat(@ "debug_", dvar_state), "<dev string:xe18>");

    if(state != "<dev string:xe18>") {
      player set_state(widget_ref, state);
    }

    widget_data = level.scripted_widgets.widget_types[hashcat(%"scriptedwidget:", widget_type)];

    if(isDefined(widget_data.archetype) && isDefined(level.scripted_widgets.archetypes[widget_data.archetype])) {
      foreach(field, field_data in level.scripted_widgets.archetypes[widget_data.archetype].fields) {
        dvar_name = widget_type + "<dev string:xec3>" + field;

        if(isDefined(player.name)) {
          dvar_name = dvar_name + "<dev string:xec3>" + player.name;
        }

        field_value = getdvarfloat(hashcat(@ "debug_", dvar_name), 0);
        player function_f15c5dfb6c0f57c7(widget_ref, field, field_value);
      }
    }

    player function_f8f9d6824872c8e9(widget_ref, gettime());
    player thread function_99e4c4d4cd77464c(widget_ref, widget_type);
  }
}

function private function_ed06e34437df825d(params) {
  player = function_10fae168f8d1dcd5(params[2]);

  if(isDefined(player)) {
    widget_ref = "<dev string:x103a>" + params[0];

    if(player is_active(widget_ref)) {
      player function_93b2788e05115648(widget_ref, params[1]);
    }

    dvar_name = params[0] + "<dev string:x1042>";

    if(isDefined(player.name)) {
      dvar_name = dvar_name + "<dev string:xec3>" + player.name;
    }

    setdevdvar(hashcat(@ "debug_", dvar_name), params[1]);
  }
}

function private function_a408a7b204fc6a81(params) {
  player = function_10fae168f8d1dcd5(params[2]);

  if(isDefined(player)) {
    widget_ref = "<dev string:x103a>" + params[0];

    if(player is_active(widget_ref)) {
      player set_state(widget_ref, params[1]);
    }

    dvar_name = params[0] + "<dev string:x1049>";

    if(isDefined(player.name)) {
      dvar_name = dvar_name + "<dev string:xec3>" + player.name;
    }

    setdevdvar(hashcat(@ "debug_", dvar_name), params[1]);
  }
}

function private function_5fc31f249928a5ed(params) {
  player = function_10fae168f8d1dcd5(params[1]);

  if(isDefined(player)) {
    widget_ref = "<dev string:x103a>" + params[0];
    player destroy(widget_ref);
  }
}

# /