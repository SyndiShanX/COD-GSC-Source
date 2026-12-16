/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d7afcaab397c334.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using script_5c71abbf7c9f54bc;
#using script_6995a3eb7d571a9f;
#using script_7b1e082b2533e255;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;

#namespace equipment_utility;

function function_2d044a0367c41bbf(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val) {
  function_609d935437fe085(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val, #"int");
}

function function_19ac700f043604(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val) {
  function_609d935437fe085(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val, #"float");
}

function function_8489870ea971d85f(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val) {
  function_609d935437fe085(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val, #"string");
}

function function_609d935437fe085(weapon_ref, var_65246a83e689f027, dvar_str, bundle_val, default_val, value_type) {
  if(!isDefined(weapon_ref) || weapon_ref == "") {
    return;
  }

  level.var_7e63dff3edafed9d[weapon_ref][var_65246a83e689f027] = function_4ebb4dd5ed3659a1(dvar_str, bundle_val, default_val);

  if(isDefined(value_type)) {
    level.var_7e63dff3edafed9d[weapon_ref][var_65246a83e689f027].type = value_type;
  }
}

function function_4ebb4dd5ed3659a1(dvar_str, bundle_val, default_val) {
  var_38dca6af9a1f0358 = spawnStruct();

  if(isDefined(dvar_str)) {
    var_38dca6af9a1f0358.dvarstr = dvar_str;
  }

  if(isDefined(bundle_val)) {
    var_38dca6af9a1f0358.bundle_val = bundle_val;
  }

  if(isDefined(default_val)) {
    var_38dca6af9a1f0358.default_val = default_val;
  } else {
    var_38dca6af9a1f0358.default_val = 0;
  }

  return var_38dca6af9a1f0358;
}

function function_ba332b3b54d2a9c4(weapon_ref, var_65246a83e689f027) {
  if(!isDefined(level.var_7e63dff3edafed9d[weapon_ref])) {
    return 0;
  }

  var_38dca6af9a1f0358 = level.var_7e63dff3edafed9d[weapon_ref][var_65246a83e689f027];

  if(!isDefined(var_38dca6af9a1f0358)) {
    return 0;
  }

  if(isDefined(var_38dca6af9a1f0358.bundle_val)) {
    return var_38dca6af9a1f0358.bundle_val;
  }

  if(!(isDefined(var_38dca6af9a1f0358.dvarstr) && isDefined(var_38dca6af9a1f0358.type))) {
    return var_38dca6af9a1f0358.default_val;
  }

  if(var_38dca6af9a1f0358.type == #"float") {
    return getdvarfloat(var_38dca6af9a1f0358.dvarstr, var_38dca6af9a1f0358.default_val);
  } else if(var_38dca6af9a1f0358.type == #"int") {
    return getdvarint(var_38dca6af9a1f0358.dvarstr, var_38dca6af9a1f0358.default_val);
  } else if(var_38dca6af9a1f0358.type == #"string") {
    return getDvar(var_38dca6af9a1f0358.dvarstr, var_38dca6af9a1f0358.default_val);
  }

  return var_38dca6af9a1f0358.default_val;
}

function function_43352e2ff32f9a9c(equipmentname) {
  bundle = level.equipment.table[equipmentname].bundle;

  if(!isDefined(bundle)) {
    return;
  }

  return bundle.minimapicon;
}

function private function_c931d3c740999c0d(delaytime) {
  self endon(#"disconnect");
  self notify(#"clear_stored_dialog");
  self endon(#"clear_stored_dialog");
  wait delaytime;

  if(isDefined(self.var_f32d7f1379cb21bf)) {
    self.var_f32d7f1379cb21bf = undefined;
  }
}

function function_364a1a0e0c018518(equipmentname, dialog) {
  var_54ee4b7fae6d3690 = game["dialog"][self.team][getxhash(equipmentname)][dialog];
  dialog_utility::function_78b949128eb252eb(dialog, var_54ee4b7fae6d3690);
}

function function_72a91d0610eb601c(equipmentname, var_853e7579f7b753d6, var_bb62561253c2d47a) {
  if(!isDefined(self.var_ce27f3b1a1cd47e1)) {
    self.var_ce27f3b1a1cd47e1 = [];
  }

  if(self.var_ce27f3b1a1cd47e1[equipmentname] > gettime()) {
    function_364a1a0e0c018518(equipmentname, var_bb62561253c2d47a);
  } else {
    function_364a1a0e0c018518(equipmentname, var_853e7579f7b753d6);
  }

  self.var_ce27f3b1a1cd47e1[equipmentname] = gettime() + 7000;
}

function function_9b8126f6415066aa(attacker) {
  if(!isPlayer(self.owner)) {
    return;
  }

  if(!player_utility::playersareenemies(attacker, self.owner)) {
    return;
  }

  if(!(isDefined(self.superref) && isDefined(supers_mp::issuper(self.superref)))) {
    return;
  }

  dialog = #"destroyed";

  if(isDefined(self.owner.plantedsuperequip.size)) {
    count = 0;

    foreach(plantedsuper in self.owner.plantedsuperequip) {
      if(plantedsuper.superref === self.superref) {
        count++;

        if(count > 1) {
          dialog = #"destroyed_multiple";
          break;
        }
      }
    }
  }

  self.owner thread function_364a1a0e0c018518(self.superref, dialog);
}

function function_53b772686abfc378(equipmentref) {
  if(!level.gamemodebundle.var_d0dc838595bfc1e3) {
    return;
  }

  variantid = undefined;

  if(isenumvaluevalid(level.loadoutsgroup, "Equipment", equipmentref)) {
    variantid = self getplayerdata(level.loadoutsgroup, "customizationSetup", "equipmentCustomization", equipmentref, "variantID");
  }

  return variantid;
}

function function_9b440a99b2f01ec9(killstreakref) {
  if(!game_utility::function_6131f69cfe56ed90()) {
    return;
  }

  lootid = common_item::items_getlootidfromref(killstreakref);
  variantid = undefined;

  if(class::function_4d362babbfd5b4b1()) {
    for(index = 0; index < 20; index++) {
      killstreaklootid = self getplayerdata(level.loadoutsgroup, "killstreakSetups", index, "killstreakLootID");

      if(killstreaklootid == lootid) {
        variantid = self getplayerdata(level.loadoutsgroup, "killstreakSetups", index, "blueprintLootID");
        break;
      }
    }
  }

  if(isDefined(variantid)) {
    return killstreaks::function_a9203223832db05d(killstreakref, variantid);
  }

  return 0;
}