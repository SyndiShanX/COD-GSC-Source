/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bc9158c8b87c0b1.gsc
*********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_5fcd2d34484df23e;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\system;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;

#namespace namespace_37392b592b910192;

function private autoexec __init__system__() {
  system::register(#"hash_bc82153531c7a1b7", #"common_item", &init, undefined);
}

function init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("resource");
  common_item::function_84174b793b5fe9a7("resource", #"use", &function_337dd1aaf65806ec);
  common_item::function_84174b793b5fe9a7("resource", #"canautouse", &function_e33017d8db152344);
  common_item::function_84174b793b5fe9a7("resource", #"hash_9e49dfaa7c147654", &function_1b81915944ff6ced);
  common_item::function_84174b793b5fe9a7("resource", #"caninteract", &function_e13142d99ea4a1d1);
  common_item::function_84174b793b5fe9a7("resource", #"hash_9886eb1395647ce1", &function_8535b3a6e6adef54);
  common_item::function_84174b793b5fe9a7("resource", #"getmaxcount", &function_83aefa41912c342e);
  common_item::function_84174b793b5fe9a7("resource", #"database_additem", &function_80a5bd4594d5c3d0);
  common_item::function_84174b793b5fe9a7("resource", #"hash_3b20384273982dc8", &function_d8a189c01230f90d);
  common_item::function_84174b793b5fe9a7("resource", #"hash_3a8f206ff8490fd2", &function_592447471708d649);
  common_item::function_84174b793b5fe9a7("resource", #"hash_2d3b76ff260f2d68", &function_7640a1ba4219ecc);
  thread function_d1d0e3f6a0b5656f();
  callback::add(#"hash_7eed6fdc2c6e022a", &function_a2301f04e2abee13);

  level thread dev::devcommandwatcher(@ "hash_86d83aac2669ba7a", &function_9bc01802f7b0023a);
}

function private function_d1d0e3f6a0b5656f() {
  level endon(#"game_ended");
  level.var_6278d6b729a8b5ba = [];

  if(common_inventory_groups::function_406c484eeb9cca87()) {
    while(!isDefined(level.var_4b5996a622d69d4)) {
      waitframe();
    }

    foreach(bundlename, _ in level.var_4b5996a622d69d4["RESOURCES"]) {
      var_6a08aa77d2c94c85 = getscriptbundle(bundlename);
      totalslots = common_inventory_groups::function_19a5a29f5cd0df45(var_6a08aa77d2c94c85);

      if(!isDefined(totalslots)) {
        continue;
      }

      for(i = 0; i < totalslots; i++) {
        [row, column] = common_inventory_groups::function_12ee5af12df204b4(var_6a08aa77d2c94c85, i);

        if(isDefined(row) && isDefined(column)) {
          typedata = common_inventory_groups::function_ec48255a23c8526f(common_inventory_groups::function_62e8f7d021e6a61e(var_6a08aa77d2c94c85, row, column));

          if(!isDefined(typedata)) {
            continue;
          }

          var_b14fe5b93bf0ccc9 = utility::array_get_first_item(typedata.alloweditems);

          if(!isDefined(var_b14fe5b93bf0ccc9)) {
            continue;
          }

          itembundle = getscriptbundlefieldvalues(var_b14fe5b93bf0ccc9.itemspawnentry, [#"Resources"]);

          if(!isDefined(itembundle.resources)) {
            continue;
          }

          resourcedata = utility::array_get_first_item(itembundle.resources);
          resourceref = getscriptbundlefieldvalue(resourcedata.printtype, #"resourceref");

          if(!isDefined(resourceref)) {
            continue;
          }

          if(!isDefined(level.var_6278d6b729a8b5ba[bundlename])) {
            level.var_6278d6b729a8b5ba[bundlename] = [];
          }

          level.var_6278d6b729a8b5ba[bundlename][resourceref] = i;
        }
      }
    }

    return;
  }

  level.var_6278d6b729a8b5ba["synthetics"] = 0;
  level.var_6278d6b729a8b5ba["electronics"] = 1;
  level.var_6278d6b729a8b5ba["chemicals"] = 2;
  level.var_6278d6b729a8b5ba["metals"] = 3;
}

function private function_80a5bd4594d5c3d0(itembundlename) {
  if(!isDefined(level.var_369bb2cf01ce7896)) {
    level.var_369bb2cf01ce7896 = [];
  }

  resourcebundle = getscriptbundle(itembundlename);

  if(resourcebundle.subtype == "crunched") {
    var_312a62dc8d63897a = utility::array_get_first_item(resourcebundle.resources);
    resourceref = getscriptbundlefieldvalue(var_312a62dc8d63897a.printtype, #"resourceref");

    if(isDefined(resourceref)) {
      level.var_369bb2cf01ce7896[resourceref] = resourcebundle;
    }
  }
}

function private function_337dd1aaf65806ec(itembundle, item, autouse, var_981c264073bf1154) {
  if(!isDefined(itembundle.subtype)) {
    return item.count;
  }

  switch (itembundle.subtype) {
    case #"hash_42384c01b5af5a60":
      if(!isDefined(itembundle.resources)) {
        return 0;
      }

      foreach(resource in itembundle.resources) {
        if(resource.printtype) {
          resourcebundle = getscriptbundlefieldvalues(resource.printtype, [#"hash_d73369e4833ca2f3"]);

          if(resourcebundle) {
            resourceref = getscriptbundlefieldvalue(resource.printtype, #"resourceref");
            var_8bb099a2716b00a8 = getscriptbundlefieldvalues(resourcebundle.var_c333dd09b1896b44, [#"ref", #"scriptable", #"rarity", #"lootitemtype"]);

            if(var_8bb099a2716b00a8.ref == itembundle.ref) {
              return;
            }

            resourceamount = resource.value * item.count;
            resourceamount = int(namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(5, resourceamount));
            var_847f9e4475c2a0c8 = common_inventory::function_98120ff3aa5f552e(resourceref);
            overflow = resourceamount + self.var_f9027633b61e4fb7[resourceref] - var_847f9e4475c2a0c8;

            if(overflow > 0 && isDefined(self.perks["specialty_trait_resource_management"])) {
              var_7f087aa92a0b7a80 = var_847f9e4475c2a0c8;

              foreach(key, resource in self.var_f9027633b61e4fb7) {
                if(resource < var_7f087aa92a0b7a80) {
                  var_7f087aa92a0b7a80 = resource;
                  var_6625932d9be1e1fd = key;
                }
              }

              function_d9226b137ba7c285(ceil(resourceamount * 0.2), var_6625932d9be1e1fd);
            }

            baseitem = common_item::function_77600f92048df72d(var_8bb099a2716b00a8, resourceamount);
            baseitem.fromground = item.fromground;
            common_item::function_96119bed8ab4c5d9(baseitem, undefined, 1, 1);
            resourcetype = resourceref ?? baseitem.type ?? #"unspecified";
            callbackparams = {
              #var_bf8257abee22926a: 0, #currencytype: getxhash(resourcetype), #amount: resourceamount, #var_97e0b36145d3f8c4: item
            };
            telemetry_utils::function_af2d366f9522f76f(#"hash_751cd4a063920b00", callbackparams);
            function_5d1cc48c5d6f1ef2(resourceamount, resourcetype);
          }
        }
      }

      return 0;
    case #"hash_1b09ca2458ea15a9":
      itembundle = common_item::function_6b8ff3d5f2688336(item);
      var_83379e9ab8ee1a6 = undefined;

      foreach(resourceref, var_126bdf247ed1c2c3 in level.var_369bb2cf01ce7896) {
        if(var_126bdf247ed1c2c3.ref == itembundle.ref) {
          var_83379e9ab8ee1a6 = resourceref;
          break;
        }
      }

      if(!isDefined(var_83379e9ab8ee1a6)) {
        return 0;
      }

      if(isDefined(self.perks["specialty_trait_higher_value_resources"])) {
        item.count = int(ceil(item.count * level.perkbundles["specialty_trait_higher_value_resources"].var_60df657311d2c0e6));
      }

      function_d9226b137ba7c285(item.count, var_83379e9ab8ee1a6);
      return 0;
    default:
      break;
  }

  return item.count;
}

function private function_e33017d8db152344(itembundle, item, autouse, allowswap) {
  if(isDefined(itembundle.subtype)) {
    switch (itembundle.subtype) {
      case #"hash_1b09ca2458ea15a9":
      case #"hash_42384c01b5af5a60":
        return istrue(itembundle.autopickupenabled);
      default:
        return false;
    }
  }

  return false;
}

function private function_1b81915944ff6ced(itembundle, item, autouse, allowswap) {
  return itembundle.subtype == "crunchable" || itembundle.subtype == "crunched";
}

function private function_e13142d99ea4a1d1(params) {
  itembundle = params.itembundle;

  if(isDefined(itembundle.subtype)) {
    switch (itembundle.subtype) {
      case #"hash_1b09ca2458ea15a9":
      case #"hash_42384c01b5af5a60":
        if(isDefined(params.togroup) && params.togroup == 0) {
          return true;
        }

        if(isDefined(self.perks["specialty_trait_resource_management"])) {
          return true;
        }

        foreach(resource in itembundle.resources) {
          resourcebundle = getscriptbundlefieldvalues(resource.printtype, [#"resourceref"]);

          if(!resourcebundle.resourceref) {
            continue;
          }

          currentcount = isDefined(self.var_f9027633b61e4fb7) ? self.var_f9027633b61e4fb7[resourcebundle.resourceref] : undefined;

          if(isDefined(currentcount) && currentcount >= common_inventory::function_98120ff3aa5f552e(resourcebundle.resourceref)) {
            return false;
          }
        }

        return true;
      default:
        return true;
    }
  }

  return true;
}

function private function_8535b3a6e6adef54(item, togroup) {
  itembundle = common_item::function_6b8ff3d5f2688336(item);

  if(!isDefined(itembundle)) {
    return [item, togroup];
  }

  if(isDefined(itembundle.subtype)) {
    switch (itembundle.subtype) {
      case #"hash_42384c01b5af5a60":
        items = [];

        if(!isDefined(itembundle.resources)) {
          return [undefined, togroup];
        }

        foreach(resource in itembundle.resources) {
          if(resource.printtype) {
            resourcebundle = getscriptbundlefieldvalues(resource.printtype, [#"hash_d73369e4833ca2f3"]);

            if(resourcebundle) {
              var_8bb099a2716b00a8 = getscriptbundlefieldvalues(resourcebundle.var_c333dd09b1896b44, [#"ref", #"scriptable", #"rarity", #"lootitemtype"]);

              if(var_8bb099a2716b00a8.ref == itembundle.ref) {
                return [undefined, togroup];
              }

              resourceamount = resource.value * item.count;
              items[items.size] = common_item::function_77600f92048df72d(var_8bb099a2716b00a8, resourceamount);
            }
          }
        }

        if(items.size <= 0) {
          return [item, togroup];
        }

        return [items, togroup];
      default:
        return [item, togroup];
    }
  }

  return [item, togroup];
}

function private function_83aefa41912c342e(itembundle) {
  if(isDefined(itembundle.subtype)) {
    switch (itembundle.subtype) {
      case #"hash_1b09ca2458ea15a9":
        if(!isDefined(itembundle.resources) || itembundle.resources.size == 0 || !itembundle.resources[0].printtype) {
          break;
        }

        resourcebundle = getscriptbundlefieldvalues(itembundle.resources[0].printtype, [#"resourceref"]);

        if(!isDefined(resourcebundle)) {
          break;
        }

        return common_inventory::function_98120ff3aa5f552e(resourcebundle.resourceref);
      default:
        break;
    }
  }
}

function private function_1ec71d288e6fb29(index, bundlename) {
  if(bundlename && level.var_6278d6b729a8b5ba[bundlename]) {
    var_7237854e3be197ca = function_f02c63b99c9614c9(level.var_6278d6b729a8b5ba[bundlename], index);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }

    return;
  }

  var_7237854e3be197ca = function_f02c63b99c9614c9(level.var_6278d6b729a8b5ba, index);

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function function_f117580b04feee18(resourceref) {
  return level.var_369bb2cf01ce7896[resourceref];
}

function private function_d8a189c01230f90d(params) {
  if(!isDefined(params.index)) {
    return;
  }

  resourceref = function_1ec71d288e6fb29(params.index, params.bundlename);

  if(!isDefined(resourceref)) {
    return;
  }

  if(!isDefined(self.var_f9027633b61e4fb7)) {
    self.var_f9027633b61e4fb7 = [];
  }

  if(!isDefined(self.var_f9027633b61e4fb7[resourceref])) {
    self.var_f9027633b61e4fb7[resourceref] = 0;
  }

  itembundle = function_f117580b04feee18(resourceref);
  name = common_item::function_e044c3e813daec3a(itembundle);

  if(isDefined(name)) {
    return {
      #count: self.var_f9027633b61e4fb7[resourceref], #name: name
    };
  }
}

function private function_592447471708d649(params) {
  if(!isDefined(params.index)) {
    return;
  }

  resourceref = function_1ec71d288e6fb29(params.index, params.bundlename);

  if(!isDefined(resourceref)) {
    return;
  }

  function_4a4da1a990be3889((params.count ?? 0) * -1, resourceref);
}

function private function_71274de14bf963bc(resourceref) {
  switch (resourceref) {
    case #"hash_66523394350edcdd":
      return "ui_resource_metal";
    case #"hash_e73bcaf52848ff6c":
      return "ui_resource_electronics";
    case #"hash_c5e1fd26c3d58ad6":
      return "ui_resource_chem";
    case #"hash_a397c9cd49586131":
      return "ui_resource_synthetics";
    default:
      break;
  }
}

function function_5d1cc48c5d6f1ef2(amount, resourceref) {
  resourcebundle = function_f117580b04feee18(resourceref);

  if(resourcebundle.resources && resourcebundle.resources.size == 1) {
    resourcetype = resourcebundle.resources[0].printtype;
    typebundle = getscriptbundle(resourcetype);

    if(typebundle && typebundle.challengebit) {
      challenges::function_ee942a83ee5ecf19(self, amount, typebundle.challengebit);
    }
  }
}

function function_d9226b137ba7c285(amount, resourceref) {
  function_4a4da1a990be3889(amount, resourceref);
  function_5d1cc48c5d6f1ef2(amount, resourceref);
}

function function_4a4da1a990be3889(amount, resourceref) {
  if(!isDefined(amount) || !isDefined(resourceref)) {
    assertmsg("<dev string:x24>" + (amount ?? "<dev string:x6a>") + "<dev string:x74>" + (resourceref ?? "<dev string:x6a>") + "<dev string:x8a>");
    return;
  }

  if(!isDefined(self.var_f9027633b61e4fb7)) {
    self.var_f9027633b61e4fb7 = [];
  }

  if(!isDefined(self.var_f9027633b61e4fb7[resourceref])) {
    self.var_f9027633b61e4fb7[resourceref] = 0;
  }

  newamount = self.var_f9027633b61e4fb7[resourceref] + amount;
  function_d8f2b4c7d4c07204(newamount, resourceref);
}

function private function_d8f2b4c7d4c07204(amount, resourceref) {
  if(!isDefined(amount) || !isDefined(resourceref)) {
    assertmsg("<dev string:x8d>" + (amount ?? "<dev string:x6a>") + "<dev string:x74>" + (resourceref ?? "<dev string:x6a>") + "<dev string:x8a>");
    return;
  }

  maxval = common_inventory::function_98120ff3aa5f552e(resourceref);

  if(!isDefined(self.var_f9027633b61e4fb7)) {
    self.var_f9027633b61e4fb7 = [];
  }

  self.var_f9027633b61e4fb7[resourceref] = int(max(0, min(amount, maxval)));
  omnvar = function_71274de14bf963bc(resourceref);
  self setclientomnvar(omnvar, self.var_f9027633b61e4fb7[resourceref]);
}

function private function_a797bfece7d2d097(ref) {
  return self.var_f9027633b61e4fb7[ref] ?? 0;
}

function private function_a2301f04e2abee13(params) {
  if(self.var_6b0d64da08c0a623) {
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);

  foreach(ref, var_1a0d0ffa3d7a3548 in level.var_369bb2cf01ce7896) {
    var_7a0d2800aca3a50a = common_inventory::function_98120ff3aa5f552e(ref);
    currentcount = function_a797bfece7d2d097(ref);
    var_9afaa0c09341a192 = currentcount - var_7a0d2800aca3a50a;

    if(var_9afaa0c09341a192 > 0) {
      newamount = int(min(var_7a0d2800aca3a50a, currentcount));
      function_d8f2b4c7d4c07204(newamount, ref);
      common_item::function_61c2c0251e742ffd(var_1a0d0ffa3d7a3548, var_9afaa0c09341a192, spawnoptions);
    }
  }

  common_inventory::function_12e0a32239019ac2();
}

function private function_7640a1ba4219ecc(index, itembundle, lootid, quantity, fromgroup) {
  if(itembundle.var_a4398f449de22222) {
    thread common_item::function_88fc33fa5edff36e(index, itembundle, lootid, quantity, fromgroup);
    return;
  }
}

function function_2a14aea639efc3de() {
  var_56f9c34588a47fab = 0;
  var_e3755401ef11cf8d = 0;

  for(i = 0; i < common_inventory::function_9cd65c8312048802(); i++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(i);
    quantity = common_inventory::inventory_getquantityatbackpackindex(i);

    if(lootid <= 0 || quantity <= 0) {
      continue;
    }

    bundle = common_item::function_b202b16941992cca(lootid, [#"cashvalue"]);

    if(bundle.cashvalue > 0) {
      var_56f9c34588a47fab += quantity;
      var_e3755401ef11cf8d += bundle.cashvalue * quantity;
    }
  }

  return [var_56f9c34588a47fab, var_e3755401ef11cf8d];
}

function private function_9bc01802f7b0023a(command, args) {
  switch (command) {
    case #"hash_ba72800f31a3607c":
      count = int(args[0] ?? 1);
      type = args[1];

      foreach(ref, resourcebundle in level.var_369bb2cf01ce7896) {
        if(!isDefined(type) || ref == type) {
          foreach(player in level.players) {
            baseitem = common_item::function_77600f92048df72d(resourcebundle, count);
            player common_item::function_96119bed8ab4c5d9(baseitem, undefined, 1, 1);
          }
        }
      }

      break;
    default:
      break;
  }
}

# /