/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54198e0a02e4a0cd.gsc
**********************************************/

#using script_27623f7ac600060c;
#using script_3a9d7a7cfee99885;
#using script_4f24ca7a470a5fa8;
#using script_7bef99a2b184bfd5;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace ammo_cache;

function function_f7857af99a3e702(scriptbundlename = "ammocache:base_ammo_cache") {
  ammocachebundle = getscriptbundle(scriptbundlename);
  currencytype = #"essence";
  cost = 100;
  modelname = "t10_zm_large_ammo_crate_01";
  hintstring = &"shared_hintstrings/ammo_cache_use_essence";
  useradius = 64;
  heightoffset = 64;
  var_b73cf47f78dc7922 = 100;
  var_b73cf37f78dc76ef = 100;
  var_b73cf27f78dc74bc = 100;
  var_b73cf17f78dc7289 = 100;
  var_cecc0a1d213a5866 = 100;
  var_89de21b8a22ba0e3 = 100;
  var_89de22b8a22ba316 = 100;
  var_89de23b8a22ba549 = 100;
  var_89de24b8a22ba77c = 100;
  icon = "none";
  var_5158d7704946ab06 = 0;

  if(isDefined(ammocachebundle)) {
    currencytype = ammocachebundle.currencytype;
    cost = ammocachebundle.cost;
    modelname = ammocachebundle.modelname;
    hintstring = ammocachebundle.hintstring;
    useradius = ammocachebundle.useradius;
    heightoffset = ammocachebundle.heightoffset;
    var_b73cf47f78dc7922 = ammocachebundle.var_b73cf47f78dc7922;
    var_b73cf37f78dc76ef = ammocachebundle.var_b73cf37f78dc76ef;
    var_b73cf27f78dc74bc = ammocachebundle.var_b73cf27f78dc74bc;
    var_b73cf17f78dc7289 = ammocachebundle.var_b73cf17f78dc7289;
    var_cecc0a1d213a5866 = ammocachebundle.var_cecc0a1d213a5866;
    var_89de21b8a22ba0e3 = ammocachebundle.var_89de21b8a22ba0e3;
    var_89de22b8a22ba316 = ammocachebundle.var_89de22b8a22ba316;
    var_89de23b8a22ba549 = ammocachebundle.var_89de23b8a22ba549;
    var_89de24b8a22ba77c = ammocachebundle.var_89de24b8a22ba77c;
    icon = ammocachebundle.icon;
    var_c5b05b48e97902b4 = ammocachebundle.scriptableuse;
    var_5158d7704946ab06 = ammocachebundle.noentscriptable;
    scriptablespawn = ammocachebundle.scriptablespawn;
  }

  level.var_6c83d1b7ba6fafa5 = spawnStruct();
  level.var_6c83d1b7ba6fafa5.currencytype = currencytype;
  level.var_6c83d1b7ba6fafa5.cost = cost;
  level.var_6c83d1b7ba6fafa5.modelname = modelname;
  level.var_6c83d1b7ba6fafa5.hintstring = hintstring;
  level.var_6c83d1b7ba6fafa5.useradius = useradius;
  level.var_6c83d1b7ba6fafa5.heightoffset = heightoffset;
  level.var_6c83d1b7ba6fafa5.var_b73cf47f78dc7922 = var_b73cf47f78dc7922;
  level.var_6c83d1b7ba6fafa5.var_b73cf37f78dc76ef = var_b73cf37f78dc76ef;
  level.var_6c83d1b7ba6fafa5.var_b73cf27f78dc74bc = var_b73cf27f78dc74bc;
  level.var_6c83d1b7ba6fafa5.var_b73cf17f78dc7289 = var_b73cf17f78dc7289;
  level.var_6c83d1b7ba6fafa5.var_cecc0a1d213a5866 = var_cecc0a1d213a5866;
  level.var_6c83d1b7ba6fafa5.var_89de21b8a22ba0e3 = var_89de21b8a22ba0e3;
  level.var_6c83d1b7ba6fafa5.var_89de22b8a22ba316 = var_89de22b8a22ba316;
  level.var_6c83d1b7ba6fafa5.var_89de23b8a22ba549 = var_89de23b8a22ba549;
  level.var_6c83d1b7ba6fafa5.var_89de24b8a22ba77c = var_89de24b8a22ba77c;
  level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578 = [];
  level.var_e1a38c4e5a18b794 = [];
  level.var_bb25f7425fe2cf0c = [];
  level.var_6c83d1b7ba6fafa5.icon = icon;
  level.var_6c83d1b7ba6fafa5.var_c5b05b48e97902b4 = var_c5b05b48e97902b4;
  level.var_6c83d1b7ba6fafa5.var_5158d7704946ab06 = var_5158d7704946ab06;
  level.var_6c83d1b7ba6fafa5.scriptablespawn = scriptablespawn;
  utility::registersharedfunc(#"ammo_cache", #"hash_2c8f07b47ebbf19d", &function_9d2388a89ebef5da);
  utility::registersharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", &function_d2bacb21bbeb9512);

  if(!(level.gametypebundle.disableammocaches ?? 0)) {
    content_manager::function_3209da123476142f("ammo_cache", &function_dff25fb2703fa09f);
    content_manager::function_b22ad8ec92b40d3d("ammo_cache", &content_manager::function_5d04e50a29a2142c, &function_4584de7145dbe3b8, &function_be00eab57cc29bd1);
    level thread function_10009b82de2e823c();
  }
}

function function_a3aebb9fda9f2bef(weapon_name, isalternate) {
  if(isalternate) {
    if(!isDefined(level.var_bb25f7425fe2cf0c)) {
      level.var_bb25f7425fe2cf0c = [];
    }

    level.var_bb25f7425fe2cf0c[level.var_bb25f7425fe2cf0c.size] = weapon_name;
    return;
  }

  if(!isDefined(level.var_e1a38c4e5a18b794)) {
    level.var_e1a38c4e5a18b794 = [];
  }

  level.var_e1a38c4e5a18b794[level.var_e1a38c4e5a18b794.size] = weapon_name;
}

function function_10009b82de2e823c() {
  level endon(#"game_ended");
  wait 1;
  var_959dbddcfff2592d = utility::getStructArray("content_destination", "variantname");

  if(isDefined(var_959dbddcfff2592d) && var_959dbddcfff2592d.size > 0) {
    foreach(destination in var_959dbddcfff2592d) {
      level thread function_2e00347f6d9e5aca(destination);
    }
  }

  waittillframeend();
  var_288c06f658da68dc = utility::getStructArray("content_struct", "variantname");

  foreach(var_acb6799292bf810d in var_288c06f658da68dc) {
    if(var_acb6799292bf810d.content_key == "ammo_cache_spawn" && !arraycontains(level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578, var_acb6799292bf810d)) {
      if(var_acb6799292bf810d content_manager::function_e0f0562adcd2c071()) {
        thread function_48881059553792e5(var_acb6799292bf810d);
      }
    }
  }
}

function function_2e00347f6d9e5aca(destination) {
  foreach(location in destination.locations) {
    ammo_cache = location.instances["ammo_cache"];

    if(isDefined(ammo_cache)) {
      foreach(instance in ammo_cache.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function function_dff25fb2703fa09f(instance) {
  assert(isstruct(instance), "<dev string:x24>");
  spawn_points = instance.var_1d6cddfc47031bff["ammo_cache_spawn"];

  foreach(point in spawn_points) {
    if(point content_manager::function_e0f0562adcd2c071()) {
      thread function_48881059553792e5(point);
    }
  }

  level utility::flag_set("ammo_caches_initialized");
}

function function_48881059553792e5(spawn_struct) {
  level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578 = arraycombineunique(level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578, [spawn_struct]);

  if(isDefined(spawn_struct.script_flag_wait)) {
    utility::flag_wait(spawn_struct.script_flag_wait);
  }

  if(isDefined(spawn_struct.var_c49e04563a0b7245)) {
    return;
  }

  if(level.var_6c83d1b7ba6fafa5.var_5158d7704946ab06) {
    scriptmodel = spawnscriptable(level.var_6c83d1b7ba6fafa5.scriptablespawn, spawn_struct.origin, spawn_struct.angles);
    var_38ab0335efaa5fa5 = interaction::function_2558ae94964fd952(scriptmodel, &function_a0ed846a4d4d08ac, undefined, undefined, &function_28ef526b03663f63, 0);
    var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 = scriptmodel;
    var_38ab0335efaa5fa5.cost = level.var_6c83d1b7ba6fafa5.cost;
    spawn_struct.var_38ab0335efaa5fa5 = var_38ab0335efaa5fa5;

    if(isDefined(level.var_b171481be469074a)) {
      level thread[[level.var_b171481be469074a]](spawn_struct, scriptmodel);
    } else {
      utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", scriptmodel, "icon");
    }
  } else {
    scriptmodel = content_manager::spawn_script_model(spawn_struct, level.var_6c83d1b7ba6fafa5.modelname, 1, 1, spawn_struct.origin);
    spawn_struct.var_c49e04563a0b7245 = scriptmodel;

    if(isDefined(level.var_b171481be469074a)) {
      level thread[[level.var_b171481be469074a]](spawn_struct, scriptmodel);
    } else {
      utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", scriptmodel, "icon");
    }

    fwd = anglesToForward(scriptmodel.angles);
    up = anglestoup(scriptmodel.angles);
    var_9353737e4ed79ff7 = scriptmodel.origin + fwd * 24;
    var_9353737e4ed79ff7 += up * level.var_6c83d1b7ba6fafa5.heightoffset;

    if(isDefined(level.var_6c83d1b7ba6fafa5.var_c5b05b48e97902b4)) {
      var_d744ddf30b5a0afd = spawnscriptable(level.var_6c83d1b7ba6fafa5.var_c5b05b48e97902b4, var_9353737e4ed79ff7, scriptmodel.angles);
      var_38ab0335efaa5fa5 = interaction::function_2558ae94964fd952(var_d744ddf30b5a0afd, &function_a0ed846a4d4d08ac, undefined, undefined, &function_28ef526b03663f63, 0);
    } else {
      assertmsg("<dev string:x42>");
    }

    var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 = scriptmodel;
    var_38ab0335efaa5fa5.cost = level.var_6c83d1b7ba6fafa5.cost;
    spawn_struct.var_38ab0335efaa5fa5 = var_38ab0335efaa5fa5;
  }

  spawn_struct callback::callback(#"hash_406f38242baa9b03");
  scriptmodel utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "ammocache");
}

function private function_b647553421761b4f(var_ab13966355ea575f) {
  var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
  var_544821a0af6853e9 = 99999;
  weapons = self getweaponslist("primary");

  foreach(weapon in weapons) {
    if(weapon != var_ab13966355ea575f && !weapon.ismelee) {
      max_clip_ammo = weaponclipsize(weapon);
      max_stock_ammo = utility::get_max_stock_ammo(weapon, var_482e9999b75ed3d8);
      currentstockammo = self getweaponammostock(weapon);
      currentclipammo = self getweaponammoclip(weapon);

      if(max_clip_ammo == currentclipammo && max_stock_ammo == currentstockammo) {
        continue;
      }

      totalammo = currentstockammo + currentclipammo;

      if(totalammo < var_544821a0af6853e9) {
        var_ab13966355ea575f = weapon;
        var_544821a0af6853e9 = totalammo;
      }

      var_ab13966355ea575f = weapon;
    }
  }

  return var_ab13966355ea575f;
}

function private function_28ef526b03663f63(usable, player) {
  if(isPlayer(player) && isDefined(usable)) {
    if(player.interactions_disabled || player.var_9ea907ee2ef3eaca || usable.var_94d1ab5da995e573) {
      return {
        #interactable: 0, #string: &"", #type: "HINT_NOICON"};
    }

    var_ab13966355ea575f = player getcurrentweapon();
    cost = level.var_6c83d1b7ba6fafa5.cost;

    if(var_ab13966355ea575f.ismelee) {
      var_ab13966355ea575f = player function_b647553421761b4f(var_ab13966355ea575f);
    }

    if(weapon::iskillstreakweapon(var_ab13966355ea575f)) {
      return {
        #string: &"shared_hintstrings/ammo_cache_weapon_disabled", #type: "HINT_NOBUTTON"};
    }

    if(!isDefined(level.var_e1a38c4e5a18b794)) {
      level.var_e1a38c4e5a18b794 = [];
    }

    if(!isDefined(level.var_bb25f7425fe2cf0c)) {
      level.var_bb25f7425fe2cf0c = [];
    }

    if(arraycontains(level.var_e1a38c4e5a18b794, var_ab13966355ea575f.basename)) {
      return {
        #string: &"shared_hintstrings/ammo_cache_weapon_disabled", #type: "HINT_NOBUTTON"};
    }

    if(var_ab13966355ea575f.isalternate && arraycontains(level.var_bb25f7425fe2cf0c, var_ab13966355ea575f.basename)) {
      return {
        #string: &"shared_hintstrings/ammo_cache_weapon_disabled", #type: "HINT_NOBUTTON"};
    }

    if(var_ab13966355ea575f.ismelee) {
      return {
        #string: &"shared_hintstrings/ammo_cache_weapon_disabled", #type: "HINT_NOBUTTON"};
    }

    cost = function_9d2388a89ebef5da(player, var_ab13966355ea575f);
    cost = usable function_60355d4a5847e024(player, cost);
    obj = {
      #icon: level.var_6c83d1b7ba6fafa5.icon, #var_d3e5c3e8160e26e1: cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: &"shared_hintstrings/ammo_cache_desc", #title: &"shared_hintstrings/ammo_cache_title", #buttoncallout: &"shared_hintstrings/ammo_cache_button_callout", #type: "HINT_BUTTON"};
    var_1b2c5433c92213f7 = 0;

    if(isDefined(var_ab13966355ea575f.underbarrel)) {
      var_6d03eea324f864e4 = getattachmentbasetype(var_ab13966355ea575f, var_ab13966355ea575f.underbarrel);

      if(var_6d03eea324f864e4 != "selectfire") {
        var_1b2c5433c92213f7 = 1;
      }
    }

    var_482e9999b75ed3d8 = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));

    if(var_ab13966355ea575f.isalternate && var_1b2c5433c92213f7) {
      var_96e495d8a64db3e7 = utility::get_max_stock_ammo(var_ab13966355ea575f, var_482e9999b75ed3d8);
      var_96e495d8a64db3e7++;
      currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
      currentstockammo = player getweaponammostock(var_ab13966355ea575f);
      var_a5827d02dd10b8c5 = currentclipammo + currentstockammo;
      var_ed2140c53e171a87 = var_a5827d02dd10b8c5 >= var_96e495d8a64db3e7;
    } else {
      max_clip_ammo = weaponclipsize(var_ab13966355ea575f);
      max_stock_ammo = utility::get_max_stock_ammo(var_ab13966355ea575f, var_482e9999b75ed3d8);
      currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
      currentstockammo = player getweaponammostock(var_ab13966355ea575f);
      var_ed2140c53e171a87 = currentclipammo >= max_clip_ammo && currentstockammo >= max_stock_ammo;
    }

    if(var_ed2140c53e171a87) {
      obj.aux_text = &"shared_hintstrings/ammo_full";
      obj.interactable = 0;
    } else {
      var_bacc0c211bfcfcac = player currency::get_currency_amount(#"essence");

      if(var_bacc0c211bfcfcac < cost) {
        obj.aux_text = &"shared_hintstrings/not_enough_essence";
        obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
        obj.interactable = 0;
      }
    }

    return obj;
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_a0ed846a4d4d08ac(player) {
  if(!isPlayer(player)) {
    return;
  }

  if(player.interactions_disabled || player.var_9ea907ee2ef3eaca || self.var_94d1ab5da995e573) {
    return;
  }

  if(player attackButtonPressed()) {
    return;
  }

  if(!utility::function_af749a6c1f8241f0(player, self.var_a3338cc37b82b7b3.origin, 140)) {
    return;
  }

  var_ab13966355ea575f = player getcurrentweapon();
  var_208d419b01461140 = 0;

  if(var_ab13966355ea575f.ismelee) {
    var_208d419b01461140 = 1;
    var_ab13966355ea575f = player function_b647553421761b4f(var_ab13966355ea575f);
  }

  if(var_ab13966355ea575f.ismelee) {
    return;
  }

  if(weapon::iskillstreakweapon(var_ab13966355ea575f)) {
    return;
  }

  if(!isDefined(level.var_e1a38c4e5a18b794)) {
    level.var_e1a38c4e5a18b794 = [];
  }

  if(!isDefined(level.var_bb25f7425fe2cf0c)) {
    level.var_bb25f7425fe2cf0c = [];
  }

  if(arraycontains(level.var_e1a38c4e5a18b794, var_ab13966355ea575f.basename)) {
    return;
  }

  if(var_ab13966355ea575f.isalternate && arraycontains(level.var_bb25f7425fe2cf0c, var_ab13966355ea575f.basename)) {
    return;
  }

  currencytype = level.var_6c83d1b7ba6fafa5.currencytype;
  var_50bac4dcea60a475 = self.cost;
  var_50bac4dcea60a475 = function_9d2388a89ebef5da(player, var_ab13966355ea575f);
  var_50bac4dcea60a475 = function_60355d4a5847e024(player, var_50bac4dcea60a475);
  var_1b2c5433c92213f7 = 0;

  if(isDefined(var_ab13966355ea575f.underbarrel)) {
    var_6d03eea324f864e4 = getattachmentbasetype(var_ab13966355ea575f, var_ab13966355ea575f.underbarrel);

    if(var_6d03eea324f864e4 != "selectfire") {
      var_1b2c5433c92213f7 = 1;
    }
  }

  var_482e9999b75ed3d8 = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));

  if(var_ab13966355ea575f.isalternate && var_1b2c5433c92213f7) {
    var_96e495d8a64db3e7 = utility::get_max_stock_ammo(var_ab13966355ea575f, var_482e9999b75ed3d8);
    var_96e495d8a64db3e7++;
    currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
    currentstockammo = player getweaponammostock(var_ab13966355ea575f);
    var_a5827d02dd10b8c5 = currentclipammo + currentstockammo;
    var_ed2140c53e171a87 = var_a5827d02dd10b8c5 >= var_96e495d8a64db3e7;
  } else {
    max_clip_ammo = weaponclipsize(var_ab13966355ea575f);
    max_stock_ammo = utility::get_max_stock_ammo(var_ab13966355ea575f, var_482e9999b75ed3d8);
    currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
    currentstockammo = player getweaponammostock(var_ab13966355ea575f);

    if(function_fbb6adbc1a89658a(var_ab13966355ea575f)) {
      var_ed2140c53e171a87 = currentclipammo >= max_clip_ammo;
    } else {
      var_ed2140c53e171a87 = currentclipammo >= max_clip_ammo && currentstockammo >= max_stock_ammo;
    }
  }

  if(var_ab13966355ea575f.isdualwield) {
    var_506693b2ebc6da6a = player getweaponammoclip(var_ab13966355ea575f, "left");

    if(var_506693b2ebc6da6a < max_clip_ammo) {
      var_ed2140c53e171a87 = 0;
    }
  }

  if(var_ed2140c53e171a87) {
    if(isDefined(level.currency[currencytype].denysound)) {
      player playsoundtoplayer(level.currency[currencytype].denysound, player);
    }

    return;
  }

  sparams = spawnStruct();
  sparams.var_1fb1d61ca8aec821 = 0;

  if(!isDefined(currencytype) || var_50bac4dcea60a475 == 0) {
    player function_d2bacb21bbeb9512(var_ab13966355ea575f);
    self.var_a3338cc37b82b7b3 setscriptablepartstate("base", "used");
    sparams.var_1fb1d61ca8aec821 = 1;
  } else if(player currency::attempt_purchase(currencytype, var_50bac4dcea60a475, 1, 0, #"ammo_cache", undefined, 1)) {
    player function_d2bacb21bbeb9512(var_ab13966355ea575f);
    sparams.var_1fb1d61ca8aec821 = 1;
    self.var_a3338cc37b82b7b3 setscriptablepartstate("base", "used");
  }

  if(sparams.var_1fb1d61ca8aec821) {
    if(isPlayer(player)) {
      player playRumbleOnEntity("use_interact");
    }
  }

  player callback::callback("ammo_cache_used", sparams);

  if(sparams.var_1fb1d61ca8aec821 && var_208d419b01461140 && !isDefined(player.var_e128bf4e7e72ad92)) {
    player switchtoweapon(var_ab13966355ea575f);
  }
}

function function_d2bacb21bbeb9512(weapon) {
  var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
  var_f40d3888c3a0cd44 = utility::get_max_stock_ammo(weapon, var_482e9999b75ed3d8);
  var_b11feea92c35d08e = weaponclipsize(weapon);

  if(weapon.isdualwield) {
    self setweaponammoclip(weapon, var_b11feea92c35d08e, "left");
    self setweaponammoclip(weapon, var_b11feea92c35d08e, "right");
  } else {
    self setweaponammoclip(weapon, var_b11feea92c35d08e);
  }

  self setweaponammostock(weapon, var_f40d3888c3a0cd44);

  if(!isDefined(level.var_bb25f7425fe2cf0c)) {
    level.var_bb25f7425fe2cf0c = [];
  }

  if(isDefined(weapon) && weapon.hasalternate && !arraycontains(level.var_bb25f7425fe2cf0c, weapon.basename)) {
    weaponaltobj = weapon getaltweapon();
    var_f40d3888c3a0cd44 = utility::get_max_stock_ammo(weaponaltobj, var_482e9999b75ed3d8);
    self setweaponammostock(weaponaltobj, var_f40d3888c3a0cd44);
    var_83e55048826dcd05 = self getweaponammoclip(weaponaltobj);
    var_b11feea92c35d08e = weaponclipsize(weaponaltobj);

    if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
      self setweaponammoclip(weaponaltobj, weaponclipsize(weaponaltobj));
    }
  }
}

function function_60355d4a5847e024(player, cost) {
  if(isPlayer(player) && isDefined(player.var_fdcbfd6a003e7629) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_family_discount")) {
    if(distance2d(player.var_fdcbfd6a003e7629.origin, self.origin) <= 62500) {
      var_a4038f7ff99928d9 = level.zombie_augments[#"mary_paris_family_discount"].var_fd44baa3fdbc070 ?? 0.5;
      cost = int(cost * var_a4038f7ff99928d9);
    }
  }

  return cost;
}

function function_9d2388a89ebef5da(player, weapon) {
  cost = level.var_6c83d1b7ba6fafa5.cost;

  if(isPlayer(player) && isDefined(weapon)) {
    paplevel = player pack_a_punch::get_pap_level(weapon);
    iswonderweapon = weapon::iswonderweapon(weapon);

    switch (paplevel) {
      case 0:
        if(iswonderweapon) {
          cost = level.var_6c83d1b7ba6fafa5.var_cecc0a1d213a5866;
        }

        break;
      case 1:
        if(iswonderweapon) {
          cost = level.var_6c83d1b7ba6fafa5.var_89de21b8a22ba0e3;
        } else {
          cost = level.var_6c83d1b7ba6fafa5.var_b73cf47f78dc7922;
        }

        break;
      case 2:
        if(iswonderweapon) {
          cost = level.var_6c83d1b7ba6fafa5.var_89de22b8a22ba316;
        } else {
          cost = level.var_6c83d1b7ba6fafa5.var_b73cf37f78dc76ef;
        }

        break;
      case 3:
        if(iswonderweapon) {
          cost = level.var_6c83d1b7ba6fafa5.var_89de23b8a22ba549;
        } else {
          cost = level.var_6c83d1b7ba6fafa5.var_b73cf27f78dc74bc;
        }

        break;
      case 4:
        if(iswonderweapon) {
          cost = level.var_6c83d1b7ba6fafa5.var_89de24b8a22ba77c;
        } else {
          cost = level.var_6c83d1b7ba6fafa5.var_b73cf17f78dc7289;
        }

        break;
      default:
        break;
    }
  }

  return cost;
}

function function_4584de7145dbe3b8(var_dbc63e0dd801ae66) {
  ammo_cache = var_dbc63e0dd801ae66.var_38ab0335efaa5fa5;
  ammo_cache setscriptablepartstate("light", "hidden");
  ammo_cache.var_94d1ab5da995e573 = 1;
}

function function_be00eab57cc29bd1(var_dbc63e0dd801ae66) {
  ammo_cache = var_dbc63e0dd801ae66.var_38ab0335efaa5fa5;
  ammo_cache setscriptablepartstate("light", "base");
  ammo_cache.var_94d1ab5da995e573 = undefined;
}