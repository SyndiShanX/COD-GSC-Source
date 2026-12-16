/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_kiosk.gsc
********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_inventory.gsc;
#using script_1ade2fa7cae9593d;
#using script_2be847b34eb86a93;
#using scripts\mp\currency.gsc;
#using scripts\mp\structspawnconfig.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_kiosk_data.gsc;
#using scripts\mp\loot\common_gunbench.gsc;
#using script_6276e85e5a96fa38;
#using script_734dce84c468439b;
#using scripts\mp\loot\common_barter.gsc;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\loot\common_item;

#namespace common_kiosk;

function private autoexec __init__system__() {
  system::register(#"common_kiosk", #"common_item", &init_kiosk, undefined);
}

function init_kiosk() {
  thread init_kiosk_thread();
}

function init_kiosk_thread() {
  ui::lui_registercallback("br_cancel_purchase", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_item_purchase", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_loadout_purchase", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_team_revive", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_team_revive_all", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_biometric_scan_keycard_exchange", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("br_biometric_scan_consumable_exchange", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("sell_item", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("sell_all_item", &function_b3a53c6f76c87dda);
  ui::lui_registercallback("sell_all_valuables", &function_b3a53c6f76c87dda);
  level.var_4ace53e164079136 = spawnStruct();
  level.var_4ace53e164079136.instances = [];
  level.var_4ace53e164079136.var_fc040a52119313ae = 0;
  level.var_4ace53e164079136.var_971f20e392d7da1f = "active";
  var_b5e52d35e49078fd = 0;

  if(function_5274212108b240d3()) {
    if(level.gametypebundle.var_4065642a742c142d) {
      var_b5e52d35e49078fd = 1;
      thread function_34ba2d9a2e228917();
    }
  } else {
    return;
  }

  utility::flag_wait("scriptables_ready");

  if(isDefined(level.br_armory_kiosk_enabled)) {
    return;
  }

  while(!level.gametypestarted) {
    waitframe();
  }

  thread function_1c3ef35a806d7d18();
  level.br_armory_kiosk_enabled = 0;
  var_c34be33e996e31b7 = "";

  if(function_5274212108b240d3()) {
    level.br_armory_kiosk_enabled = istrue(level.gametypebundle.var_9eab91d8c6448383);
    var_c34be33e996e31b7 = level.gametypebundle.var_88e227745251a5d3 ?? "";
    setomnvar("ui_buy_mode", istrue(level.gametypebundle.var_ba3b46f2f6d72e6));
  }

  if(bots_util::function_deef484b5b3a3977()) {
    level.var_6a8e88d5a8429194.var_d52cfd7261c25075 = level.br_armory_kiosk_enabled;
  }

  if(getDvar(@ "br_buy_station", "") != "") {
    var_c34be33e996e31b7 = getDvar(@ "br_buy_station");
  }

  level.var_60d5b7c260e6353e = getdvarint(@ "hash_bbbc98d8b5fe5572", 1);
  level.var_57bd3795b7064dcd = getdvarint(@ "hash_c947122379b41b9f", 5000);

  if(level.br_armory_kiosk_enabled) {
    level.var_3908d01dc9541d94 = spawnStruct();
    level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::initialize();

    if(isDefined(var_c34be33e996e31b7) && var_c34be33e996e31b7 != "") {
      function_70af9883d65d43fb(var_c34be33e996e31b7);
    }

    scriptable::scriptable_addusedcallback(&armorykioskused);
    scriptable::scriptable_addautousecallback(&armorykioskused);
    level.var_85fce9bda77a32d0 = getdvarint(@ "br_kiosk_itemdrop_spawn_override", 1);
    level.var_6f7fce2d77242e55 = getdvarfloat(@ "hash_624b1f6964c696d", 180);
    level.randomanglemax = getdvarfloat(@ "hash_69c62cae4d7929c9", 10);
    level.var_dfb7dbe3ef594e3 = getdvarfloat(@ "hash_9c3612143e0ad401", 1);

    if(!var_b5e52d35e49078fd) {
      instances = function_21e181699df32d49();

      if(isDefined(level.var_190a8d6a5539850d)) {
        [[level.var_190a8d6a5539850d]](instances);
      } else if(level.gametypebundle.var_af8d1fd441909129) {
        function_4250aa4d244b7ff2(instances);
      } else {
        numspawned = 0;
        kiosks = [];

        foreach(instance in instances) {
          kiosk = function_2282260e9dc07a4b(instance, numspawned);
          kiosks[kiosks.size] = kiosk;
          numspawned++;
        }

        setspawninstances(kiosks);
      }
    }

    level.var_4ace53e164079136.var_fc040a52119313ae = numspawned;

    if(getdvarint(@ "hash_4ba96869b73bdc82", 0)) {
      var_c34be33e996e31b7 = "br_shopInventory_chocolate";
    }

    if(var_c34be33e996e31b7 != "") {
      function_2857f9d28864163a(var_c34be33e996e31b7);
    }

    if(isDefined(level.var_4318c8bea60cf625.var_a417fc940cd953b9)) {
      var_4c7c27b03a598105 = [[level.var_4318c8bea60cf625.var_a417fc940cd953b9]]();
    } else {
      var_4c7c27b03a598105 = getDvar(@ "scr_buy_station_pool");
    }

    if(var_4c7c27b03a598105) {
      var_ee1686ab6d57720c = strtok(var_4c7c27b03a598105, ",");
      var_ee1686ab6d57720c = arrayrandomize(var_ee1686ab6d57720c);

      for(var_e38807773a2e6fab = 0; var_e38807773a2e6fab < var_ee1686ab6d57720c.size; var_e38807773a2e6fab++) {
        var_c34be33e996e31b7 = var_ee1686ab6d57720c[var_e38807773a2e6fab];
        function_7b41071a148cdb79(var_c34be33e996e31b7);
      }
    }

    function_e86f80f00a71942();

    if(getDvar(@ "hash_22fcf0c2a5d714c2")) {
      function_f687bd211d712b96();
    }

    utility::flag_set("br_kiosk_initialized");
  }
}

function function_5274212108b240d3() {
  if(!common_item::items_isenabled()) {
    return false;
  }

  if(!level.gametypebundle.var_c4017808ddc790a2) {
    return false;
  }

  if(getdvarint(@ "hash_457eabd8b3d02590", 1) == 0) {
    return false;
  }

  return true;
}

function function_70af9883d65d43fb(var_c34be33e996e31b7) {
  level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_70af9883d65d43fb(var_c34be33e996e31b7);
}

function function_5cf3d883ddbd18c7(var_f6a02e3742d09c9a, player) {
  var_c34be33e996e31b7 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_bc4c6e4a3e7d611a(var_f6a02e3742d09c9a);

  if(isDefined(var_c34be33e996e31b7) && var_c34be33e996e31b7 != "") {
    function_70af9883d65d43fb(var_c34be33e996e31b7);
    player setclientomnvar("ui_buystation_override", var_f6a02e3742d09c9a);
  }
}

function function_7b41071a148cdb79(var_c34be33e996e31b7) {
  level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_7b41071a148cdb79(var_c34be33e996e31b7);
  function_e86f80f00a71942();
}

function function_c3950de54d46edf() {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_c3950de54d46edf();
}

function function_35ca093604c118e6() {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_f848553e07fc98a7();
}

function function_c6883cb97d900a3b(var_317f3ab12fa62d40) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_c6883cb97d900a3b(var_317f3ab12fa62d40);
}

function function_7d8fb6819851b1f2() {
  return level.gametypebundle.var_493473e493cdb185 ?? % "br_plunder_box";
}

function function_34ba2d9a2e228917() {
  level endon(#"game_ended");
  utility::flag_wait("ssc_initialized");
  structspawnconfig::function_7418a260adaec05("buy_station", &function_8fb217c80c784261);
  structspawnconfig::function_8c0a09968efe9138("buy_station", &function_170f3c6c5edd882c);
  structspawnconfig::function_36050499b5f48983("buy_station", &function_1a496a229e8cc6f7);
}

function function_8fb217c80c784261(structname) {
  scriptables = getentitylessscriptablearray(function_7d8fb6819851b1f2());
  structs = utility::getStructArray(level.gametypebundle.var_7438ed64f7a7ef1e, "targetname");

  if(isDefined(level.var_4ace53e164079136.var_fac8ead806250fe9)) {
    return (level.var_4ace53e164079136.var_fac8ead806250fe9 ? scriptables : structs);
  }

  if(scriptables.size > 0) {
    level.var_4ace53e164079136.var_fac8ead806250fe9 = 1;
    return scriptables;
  }

  level.var_4ace53e164079136.var_fac8ead806250fe9 = 0;
  return structs;
}

function function_170f3c6c5edd882c(structname, station) {
  if(isstruct(station)) {
    if(!isDefined(level.var_4ace53e164079136.var_940cbeb74e784467)) {
      level.var_4ace53e164079136.var_940cbeb74e784467 = [];
    }

    level.var_4ace53e164079136.var_940cbeb74e784467[level.var_4ace53e164079136.var_940cbeb74e784467.size] = station;
  } else {
    level.var_4ace53e164079136.instances[level.var_4ace53e164079136.instances.size] = station;
    function_c2aeca6951d7641e(station);
  }

  return station;
}

function function_1a496a229e8cc6f7(structname) {
  level endon(#"game_ended");

  if(isDefined(level.var_4ace53e164079136.var_940cbeb74e784467)) {
    foreach(location in level.var_4ace53e164079136.var_940cbeb74e784467) {
      kiosk = function_2282260e9dc07a4b(location, level.var_4ace53e164079136.instances.size);
      level.var_4ace53e164079136.instances[level.var_4ace53e164079136.instances.size] = kiosk;
    }
  }

  level.var_4ace53e164079136.var_eceabdea7f81639b = undefined;
  utility::flag_set("buy_stations_spawned");
  function_6429f67365dadd21();
}

function function_2857f9d28864163a(stationref) {
  setDvar(@ "br_buy_station", stationref);
  level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_70af9883d65d43fb(stationref);
}

function function_5c2447fa1580c330() {
  return level.var_4ace53e164079136.instances ?? [];
}

function function_21e181699df32d49() {
  if(!level.br_armory_kiosk_enabled) {
    return;
  }

  allspawninstances = [];

  if(level.gametypebundle.var_dd3b68148170b229 && isDefined(level.gametypebundle.var_7438ed64f7a7ef1e)) {
    allspawninstances = utility::getStructArray(level.gametypebundle.var_7438ed64f7a7ef1e, "targetname");
  } else {
    allspawninstances = getentitylessscriptablearray(function_7d8fb6819851b1f2());
  }

  return allspawninstances;
}

function function_ea4e5fb141e28d6e(onspawnfunc) {
  if(!isDefined(level.var_742e2e06c6c0aada)) {
    level.var_742e2e06c6c0aada = [];
  }

  level.var_742e2e06c6c0aada[level.var_742e2e06c6c0aada.size] = onspawnfunc;
}

function function_b08c98be8b26da9a(conditional) {
  if(!isDefined(level.var_2be7b673ec98968e)) {
    level.var_2be7b673ec98968e = [];
  }

  level.var_2be7b673ec98968e[level.var_2be7b673ec98968e.size] = conditional;
}

function shouldspawnkiosk(kiosk, area) {
  shouldspawn = 1;

  foreach(conditional in level.var_2be7b673ec98968e) {
    shouldspawn = shouldspawn && [[conditional]](kiosk, area);
  }

  return shouldspawn;
}

function function_34c8a2803f1f0cb4(overridefunc) {
  if(!isDefined(level.var_b526bd14542117a4)) {
    level.var_b526bd14542117a4 = [];
  }

  level.var_b526bd14542117a4[level.var_b526bd14542117a4.size] = overridefunc;
}

function function_d56f3ed300f99977(kiosk, area) {
  foreach(overridefunc in level.var_b526bd14542117a4) {
    overrideindex = [[overridefunc]](kiosk, area);

    if(isDefined(overrideindex)) {
      return overrideindex;
    }
  }
}

function setspawninstances(instances) {
  assert(isarray(instances));
  level.var_4ace53e164079136.instances = instances;
}

function function_27da31038bf50233(instance) {
  assert(isDefined(level.var_4ace53e164079136.instances));
  stationsspawned = level.var_4ace53e164079136.instances.size;
  scriptedkiosk = function_2282260e9dc07a4b(instance, stationsspawned);
  return scriptedkiosk;
}

function function_9d041619b6fccf18(var_c34be33e996e31b7) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_9d041619b6fccf18(var_c34be33e996e31b7);
}

function function_2282260e9dc07a4b(instance, stationsspawned) {
  if(isDefined(instance.var_553cc8efe969a2a8)) {
    var_f6a02e3742d09c9a = function_9d041619b6fccf18(instance.var_553cc8efe969a2a8);
  } else {
    var_cd084a943bd584cf = function_c3950de54d46edf();

    if(isDefined(var_cd084a943bd584cf) && var_cd084a943bd584cf.size > 0) {
      var_f6a02e3742d09c9a = function_9c81111e1ef4084b(stationsspawned, var_cd084a943bd584cf)["index"];
    }
  }

  var_7eb689fee8395e7e = spawnscriptable(function_7d8fb6819851b1f2(), instance.origin, instance.angles);

  if(gamelogic_mp::inprematch()) {
    hideobjective(var_7eb689fee8395e7e);
    var_7eb689fee8395e7e.visible = 0;
  } else {
    var_7eb689fee8395e7e setscriptablepartstate("br_plunder_box", "visible");
    showobjective(var_7eb689fee8395e7e);
    var_7eb689fee8395e7e.visible = 1;
  }

  if(isDefined(var_f6a02e3742d09c9a)) {
    var_7eb689fee8395e7e.overrideindex = var_f6a02e3742d09c9a;
  }

  if(isDefined(level.var_742e2e06c6c0aada)) {
    foreach(spawnfunc in level.var_742e2e06c6c0aada) {
      [[spawnfunc]](var_7eb689fee8395e7e, instance);
    }
  }

  instance.scriptable = var_7eb689fee8395e7e;
  function_9bd56003858f6090(instance);
  function_c2aeca6951d7641e(var_7eb689fee8395e7e);
  return var_7eb689fee8395e7e;
}

function function_95f13d141203a55b() {
  foreach(armorykiosk in level.var_4ace53e164079136.instances) {
    if(isDefined(armorykiosk.visible)) {
      function_cd2eb56f7058384a(armorykiosk);
    }
  }
}

function function_cd2eb56f7058384a(armorykiosk) {
  if(!isDefined(armorykiosk)) {
    return;
  }

  currentstate = armorykiosk getscriptablepartstate("br_plunder_box");
  var_b10e27e9329d8540 = ["open", "opening", "firesale_open", "firesale_opening"];
  newstate = arraycontains(var_b10e27e9329d8540, currentstate) ? "closing" : "disabled";
  armorykiosk setscriptablepartstate("br_plunder_box", newstate);
  hideobjective(armorykiosk);
  armorykiosk.visible = undefined;
  armorykiosk.disabled = 1;

  foreach(player in level.players) {
    if(player.common_kiosk == armorykiosk) {
      player _closepurchasemenuwithresponse(2);
    }
  }

  level notify("buystation_kill_callout_" + armorykiosk.origin);
  function_6429f67365dadd21();
  function_468713a0473770af(armorykiosk);
}

function function_50a87808f478947f(armorykiosk) {
  if(!isDefined(armorykiosk)) {
    return;
  }

  if(armorykiosk.var_96c948fbd84c94a6) {
    return;
  }

  armorykiosk setscriptablepartstate("br_plunder_box", "visible");
  showobjective(armorykiosk);
  armorykiosk.visible = 1;
  armorykiosk.disabled = undefined;
  function_6429f67365dadd21();
  function_c2aeca6951d7641e(armorykiosk);
}

function private function_6429f67365dadd21() {
  count = 0;

  foreach(armorykiosk in level.var_4ace53e164079136.instances) {
    if(armorykiosk.visible && !armorykiosk.disabled) {
      count++;
    }
  }

  level.var_4ace53e164079136.var_fc040a52119313ae = count;

  if(hasomnvar("ui_game_count_enabled_buy_station")) {
    setomnvar("ui_game_count_enabled_buy_station", count);
  }
}

function private function_9bd56003858f6090(var_9f9a6431d77d87a3) {
  if(!common_gunbench::function_2ab0b4dca8482b09()) {
    return;
  }

  if(!isDefined(var_9f9a6431d77d87a3.target)) {
    return;
  }

  var_37fc70a57540ccdc = utility::getStructArray(var_9f9a6431d77d87a3.target, "targetname");

  foreach(struct in var_37fc70a57540ccdc) {
    if(struct.script_noteworthy == "workbench") {
      if(!isDefined(struct.angles)) {
        struct.angles = (0, 0, 0);
      }

      workbench = spawnscriptable("br_workbench", struct.origin, struct.angles);
      workbench setscriptablepartstate("br_workbench", "visible");
      return;
    }
  }
}

function private function_9c81111e1ef4084b(var_f6a02e3742d09c9a, var_c56acbba838c649f) {
  if(var_c56acbba838c649f.size == 0) {
    return;
  }

  var_f6a02e3742d09c9a %= var_c56acbba838c649f.size;
  return var_c56acbba838c649f[var_f6a02e3742d09c9a];
}

function private function_e2aeb62ca13cd7ab(var_c56acbba838c649f, field, value) {
  for(var_401adea5abbefc49 = 0; var_401adea5abbefc49 < var_c56acbba838c649f.size; var_401adea5abbefc49++) {
    if(var_c56acbba838c649f[var_401adea5abbefc49][field] == value) {
      return var_c56acbba838c649f[var_401adea5abbefc49];
    }
  }
}

function function_57fdad70d0f27d87(itemref) {
  level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_57fdad70d0f27d87(itemref);
}

function function_4250aa4d244b7ff2(allinstances) {
  var_3362151420ccc05f = [];
  kioskareas = [];
  var_26cd51d484486c80 = [];
  var_a52ed5fd2fe6d954 = 1;

  if(isDefined(level.gametypebundle.var_6673598f153c1ebc)) {
    var_a52ed5fd2fe6d954 = level.gametypebundle.var_6673598f153c1ebc;
  }

  for(kioskindex = 0; kioskindex < allinstances.size; kioskindex++) {
    kiosk = allinstances[kioskindex];
    poi_definition = kiosk.script_poi ?? kiosk.poi;

    if(!isDefined(poi_definition)) {
      continue;
    }

    if(!isDefined(var_3362151420ccc05f[poi_definition])) {
      var_3362151420ccc05f[poi_definition] = [];
      kioskareas[kioskareas.size] = poi_definition;
    }

    var_3362151420ccc05f[poi_definition][var_3362151420ccc05f[poi_definition].size] = kiosk;
  }

  kioskareas = arrayrandomize(kioskareas);

  foreach(kioskarea in kioskareas) {
    if(!utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", kioskarea)) {
      continue;
    }

    var_4118ade3707e7df = var_3362151420ccc05f[kioskarea];

    if(var_a52ed5fd2fe6d954 > var_4118ade3707e7df.size) {
      var_a52ed5fd2fe6d954 = var_4118ade3707e7df.size;
    }

    var_4118ade3707e7df = utility::array_slice(arrayrandomize(var_4118ade3707e7df), 0, var_a52ed5fd2fe6d954);

    for(kioskindex = 0; kioskindex < var_4118ade3707e7df.size; kioskindex++) {
      if(!shouldspawnkiosk(var_4118ade3707e7df[kioskindex], kioskarea)) {
        continue;
      }

      var_7eb689fee8395e7e = function_2282260e9dc07a4b(var_4118ade3707e7df[kioskindex], kioskindex);
      var_7eb689fee8395e7e.overrideindex = function_d56f3ed300f99977(var_4118ade3707e7df[kioskindex], kioskarea);
      var_26cd51d484486c80[var_26cd51d484486c80.size] = var_7eb689fee8395e7e;
    }
  }

  setspawninstances(var_26cd51d484486c80);
}

function function_a40e2cd4940ade1b(instance, player) {
  if(level.gameended) {
    return false;
  }

  if(player utility::callsharedfunc(#"gametype", #"playerskipkioskuse", instance)) {
    return false;
  }

  if((!player player::isreallyalive() || player.inlaststand) && !game_utility::function_a43ada404e8c591f()) {
    return false;
  }

  if(player utility::isusingremote()) {
    return false;
  }

  if(player vehicle::is_in_vehicle()) {
    return false;
  }

  if(player.iscarrying) {
    player namespace_9d8e359c3b1041e5::showerrormessagesharedfunc("MP/FIELD_UPGRADE_CANNOT_USE");
    return false;
  }

  if(!instance.visible || instance.disabled) {
    return false;
  }

  return true;
}

function armorykioskused(instance, part, state, player, bautouse, usestring) {
  if(!common_item::function_f107d23d5275a951(instance.type, "kiosk")) {
    return;
  }

  if(bautouse && !function_d6a575a95d5f637b()) {
    return;
  }

  if(instance.var_5f1b9e1cf721519e.size > 0 && level.timedrun_quest.var_5503ee709e8dec0c != 1) {
    foreach(task in instance.var_5f1b9e1cf721519e) {
      if(isDefined(task.type.funcs["onBuyStationUsed"])) {
        var_e6f767217733738f = task[[task.type.funcs["onBuyStationUsed"]]](instance, part, state, player, bautouse, usestring);

        if(var_e6f767217733738f) {
          return;
        }
      }
    }
  }

  if(!isDefined(player)) {
    player = self;
  }

  if(bautouse && !isDefined(player.armorykioskpurchaseallowed)) {
    player.armorykioskpurchaseallowed = 0;
  }

  if(!function_a40e2cd4940ade1b(instance, player)) {
    if(bautouse) {
      player.armorykioskpurchaseallowed = 0;
    }

    return;
  }

  if(utility::issharedfuncdefined(#"biometricscan", #"reportkeycardcount")) {
    [[utility::getsharedfunc(#"biometricscan", #"reportkeycardcount")]](player);
  }

  if(bautouse) {
    if(!player.armorykioskpurchaseallowed) {
      function_2d1d175f54b0caf3(instance, player);
    }
  } else {
    if(player.insertingarmorplate) {
      player notify(#"try_armor_cancel");
    }

    if(!isDefined(state)) {
      player thread _runpurchasemenu(instance);
    } else if(state == "visible") {
      if(isDefined(instance)) {
        instance setscriptablepartstate("br_plunder_box", "opening");
        instance thread kioskfixupproneplayers();
      }

      player thread _runpurchasemenu(instance);
    } else if(state == "opening" || state == "open") {
      player thread _runpurchasemenu(instance);
    }
  }

  player notify("buystation_kill_callout_" + instance.origin);
}

function function_d6a575a95d5f637b() {
  return getdvarint(@ "br_kiosk_quick_purchase_enabled", 0);
}

function function_e86f80f00a71942() {
  if(!bots_util::function_deef484b5b3a3977()) {
    return;
  }

  var_cd084a943bd584cf = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_c3950de54d46edf();

  foreach(var_c34be33e996e31b7, var_8dab69edc4228476 in var_cd084a943bd584cf) {
    var_b86600902d408acb = [];

    foreach(itemref, itemdata in var_8dab69edc4228476["items"]) {
      cost = itemdata["cost"];

      if(isDefined(cost)) {
        var_b86600902d408acb[var_b86600902d408acb.size] = {
          #cost: cost, #itemref: itemref
        };
      }
    }

    function_f21571be914848ac(var_c34be33e996e31b7, var_b86600902d408acb);
  }
}

function kioskfixupproneplayers() {
  if(!getdvarint(@ "hash_636451c6314df097", 1)) {
    return;
  }

  radius = getdvarfloat(@ "hash_3990f3347374d18e", 300);
  closeplayers = function_6a293b884c444a20(level.players, self.origin, radius);

  foreach(player in closeplayers) {
    if(!isalive(player)) {
      continue;
    }

    if(player getstance() != "prone") {
      continue;
    }

    halfsize = player getboundshalfsize();
    radius = halfsize[0];
    height = 2 * halfsize[2];

    if(capsuletracepassed(player.origin, radius, height, undefined, 0, 0)) {
      continue;
    }

    player setstance("crouch", 1);
  }
}

function _runpurchasemenu(kiosk) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"death");

  if(!isDefined(kiosk.playersusing)) {
    kiosk.playersusing = [];
  }

  kiosk.playersusing[kiosk.playersusing.size] = player;
  player.common_kiosk = kiosk;
  player.var_d98abf47f4c28e28 = kiosk;
  player interact_utils::function_6b4911d1597d7dc6(#"hash_9c85906ed43b58af");

  if(isDefined(level.var_87a21a3e41dc2e5d)) {
    [[level.var_87a21a3e41dc2e5d]](kiosk, player);
  }

  if(isDefined(level.var_4318c8bea60cf625.var_92ac319b7cccf588)) {
    [[level.var_4318c8bea60cf625.var_92ac319b7cccf588]](kiosk, player);
  }

  var_2919a9eff82d3b38 = function_1c9b60b9dfaef240(kiosk);

  if(isDefined(var_2919a9eff82d3b38)) {
    player setclientomnvar("ui_buystation_limited_item_amount", var_2919a9eff82d3b38);
  }

  var_3885ffe7721e0058 = function_993fabb597004d08(kiosk);

  if(isDefined(var_3885ffe7721e0058)) {
    player setclientomnvar("ui_buystation_random_item_selections", var_3885ffe7721e0058);
  }

  if(!isint(kiosk) && isDefined(kiosk.overrideindex)) {
    function_5cf3d883ddbd18c7(kiosk.overrideindex, player);
  } else if(isDefined(level.var_b72044e6a28b0fee) && !player.var_c305bd7c24a54d39) {
    function_5cf3d883ddbd18c7(level.var_b72044e6a28b0fee, player);
  }

  player setclientomnvar("ui_buystation_purchase_response", 0);
  openvalue = 0;

  if(player.common_kiosk.isdeployablekiosk) {
    openvalue |= 16;
  } else {
    openvalue |= 2;
  }

  isfiresale = iskioskfiresaleactiveforplayer(player.common_kiosk, player);
  var_17ae2801091c4687 = function_c892a782bb09e4b8(player.common_kiosk, player);

  if(var_17ae2801091c4687) {
    openvalue |= 256;
    utility::function_704b6016a179b4ab(level.var_4318c8bea60cf625.var_8c37d124818e1233, player, "reward");
  }

  if(isfiresale) {
    openvalue |= 4;
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_7f47fbd312ba1bb5")) {
    openvalue |= utility::callsharedfunc(#"gametype", #"hash_7f47fbd312ba1bb5", player);
  }

  if(level.brgametype.respawnenable) {
    openvalue |= 64;
  }

  if(common_barter::isenabled()) {
    var_a05247d1fc32610e = common_barter::function_25c795dfd37affe4(player, kiosk);
    player setclientomnvar("ui_barter_list_index", var_a05247d1fc32610e);
  }

  player setclientomnvar("ui_buystation_open", openvalue);
  player.armorykioskpurchaseallowed = 1;
  player thread _watchtoautoclosemenu(kiosk);
}

function _watchtoautoclosemenu(kiosk) {
  player = self;
  player endon(#"disconnect");
  player notify(#"hash_af164706b76a3248");
  player endon(#"hash_af164706b76a3248");
  player childthread _proximitywatcher(kiosk);
  utility::waittill_any_ents(player, "death", player, "last_stand_enter", player, "meatshield_victim_start", player, "pushed_too_far", level, "game_ended", player, "player_isHaywire");
  player interact_utils::function_2589dc899a6731de(#"hash_9c85906ed43b58af");
  player _closepurchasemenuwithresponse(2);
}

function function_2d1d175f54b0caf3(kiosk, player) {
  player.common_kiosk = kiosk;
  player.var_d98abf47f4c28e28 = kiosk;
  player.armorykioskpurchaseallowed = 1;
  player thread function_fe79a9fdbf05ad55(kiosk);
}

function function_fe79a9fdbf05ad55(kiosk) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"death");
  player childthread function_ebc5b9cb20d7ef2(kiosk);
  utility::waittill_any_ents(player, "last_stand_enter", player, "meatshield_victim_start", player, "exit_quick_purchase_zone");

  if(isDefined(player)) {
    player.armorykioskpurchaseallowed = 0;
    player interact_utils::function_2589dc899a6731de(#"hash_9c85906ed43b58af");
  }
}

function function_ebc5b9cb20d7ef2(kiosk) {
  player = self;
  var_73df111cf32046f7 = getdvarint(@ "hash_c37f7e3bb9eca843", 0);
  maxdistsquared = var_73df111cf32046f7 * var_73df111cf32046f7;

  while(true) {
    if(!isDefined(kiosk) || distancesquared(player.origin, kiosk.origin) > maxdistsquared) {
      player notify(#"exit_quick_purchase_zone");
      break;
    }

    wait 0.1;
  }
}

function _proximitywatcher(kiosk) {
  player = self;
  var_b3e005a39a3a3821 = 64;
  var_73df111cf32046f7 = getdvarfloat(@ "hash_ecd52993b5dab130", 128) + var_b3e005a39a3a3821;
  maxdistsquared = var_73df111cf32046f7 * var_73df111cf32046f7;

  while(true) {
    wait 0.1;

    if(!kiosk || distancesquared(player.origin, kiosk.origin) > maxdistsquared) {
      player notify(#"pushed_too_far");
      break;
    }
  }
}

function _closepurchasemenuwithresponse(var_8ff852348df82557) {
  player = self;

  if(var_8ff852348df82557 == 1 && getdvarint(@ "hash_ed6e4ffa933af621", 0)) {
    return;
  }

  player setclientomnvar("ui_buystation_purchase_response", var_8ff852348df82557);
  player setclientomnvar("ui_buystation_open", 1);
  player setclientomnvar("ui_buystation_override", -1);
  vehicle_interact::function_f8ec5cbb44385eaa(player.var_d5168c882218a620, player);

  if(isDefined(player.common_kiosk)) {
    if(isDefined(player.common_kiosk) && isDefined(player.common_kiosk.playersusing) && arraycontains(player.common_kiosk.playersusing, player)) {
      player.common_kiosk.playersusing = arrayremove(player.common_kiosk.playersusing, player);
    }
  }

  player.common_kiosk = undefined;
  player.var_c305bd7c24a54d39 = undefined;
  player.var_d5168c882218a620 = undefined;
  player.armorykioskpurchaseallowed = undefined;
  player interact_utils::function_2589dc899a6731de(#"hash_9c85906ed43b58af");
}

function _purchasemenuclosedbyclient(player) {
  player _closepurchasemenuwithresponse(0);
  player notify(#"hash_af164706b76a3248");
  player interact_utils::function_2589dc899a6731de(#"hash_9c85906ed43b58af");
}

function function_89c427f6b73d6543(var_f6a02e3742d09c9a, itemref) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_a841bf1534cb9fa2(var_f6a02e3742d09c9a, itemref);
}

function function_a841bf1534cb9fa2(itemref) {
  return function_675027aaa5409ff5(level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_148539293b639735(), itemref);
}

function function_675027aaa5409ff5(itemref, player) {
  var_6f76a0e807bff063 = undefined;

  if(isPlayer(player) && isDefined(player.common_kiosk) && isDefined(player.common_kiosk.overrideindex)) {
    var_6f76a0e807bff063 = player.common_kiosk.overrideindex;
  }

  var_f6a02e3742d09c9a = var_6f76a0e807bff063 ?? level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_148539293b639735();
  itemcost = function_89c427f6b73d6543(var_f6a02e3742d09c9a, itemref);

  if(isDefined(level.var_4318c8bea60cf625.var_52f28106b1df1c8)) {
    var_e10c14bd6b986eb1 = [[level.var_4318c8bea60cf625.var_52f28106b1df1c8]](itemref, player);
    itemcost = var_e10c14bd6b986eb1 ?? itemcost;
  }

  return itemcost;
}

function function_4dadc09f274b2e0d(var_317f3ab12fa62d40, var_193f0696ae04f08) {
  if(level.var_15b5fff339fcb92.var_5657dbfb2cbc2972 && var_317f3ab12fa62d40 == "supplyDropBR") {
    reduction = level.var_15b5fff339fcb92.reductionamount * (getomnvar("ui_br_circle_num") - 1);
    var_e10c14bd6b986eb1 = var_193f0696ae04f08 - reduction;

    if(var_e10c14bd6b986eb1 < level.var_15b5fff339fcb92.var_1d16c2d6b0be5047) {
      var_e10c14bd6b986eb1 = level.var_15b5fff339fcb92.var_1d16c2d6b0be5047;
    }
  }

  return var_e10c14bd6b986eb1 ?? var_193f0696ae04f08;
}

function _getactualcost(player, itemdata) {
  if(player.var_403f571c4b488e5f > 0) {
    return 0;
  }

  isfiresale = iskioskfiresaleactiveforplayer(player.common_kiosk, player);
  var_b3e018e7ffb33b05 = isDefined(player.perks["specialty_br_cheaper_kiosk"]);
  finalcost = itemdata.cost;
  var_b17f7704436ed49b = {};
  callback::callback(#"hash_dc33f16e6a7b79cf", {
    #var_b17f7704436ed49b: var_b17f7704436ed49b, #itemdata: itemdata, #player: player
  });

  if(itemdata.var_50d7e70fb1e0a6c6.var_1a60d414d536634a) {
    foreach(cost in itemdata.var_50d7e70fb1e0a6c6.var_ab77dc84310ea00f) {
      if(cost.weaponrarity == var_b17f7704436ed49b.weaponrarity) {
        finalcost = cost.cost;
        break;
      }
    }
  }

  var_193f0696ae04f08 = function_675027aaa5409ff5(itemdata.entryref, player);
  var_193f0696ae04f08 = function_4dadc09f274b2e0d(itemdata.entryref, var_193f0696ae04f08);

  if(isDefined(var_193f0696ae04f08)) {
    finalcost = var_193f0696ae04f08;
  }

  var_fca64d021f97047c = getDvar(hashcat(@ "scr_", itemdata.ref, "_cost_override"), "");

  if(var_fca64d021f97047c != "") {
    var_38bf6aab791decfd = strtok(var_fca64d021f97047c, ",");
    var_cbcd7339cd8a89e7 = (level.teamdata[player.team]["players"].size ?? 1) - 1;

    if(var_38bf6aab791decfd.size > 0) {
      var_51765ce4c248f9f8 = var_38bf6aab791decfd.size <= var_cbcd7339cd8a89e7 ? var_38bf6aab791decfd.size - 1 : var_cbcd7339cd8a89e7;
      finalcost = int(var_38bf6aab791decfd[var_51765ce4c248f9f8]);
    } else {
      script::demoforcesre("Invalid \"scr_" + itemdata.ref + "_cost_override\" dvar value. Value: \"" + var_fca64d021f97047c + "\".");
    }
  }

  if(itemdata.ref == "teamrevive" && isbot(itemdata.var_2cb3e71a42e0d4fd)) {
    finalcost = int(finalcost * 0.5);
  }

  var_e8a0d650a414e449 = 0;

  if(isfiresale) {
    var_e8a0d650a414e449 += itemdata.firesalediscount;
  } else if(var_b3e018e7ffb33b05) {
    var_e8a0d650a414e449 += itemdata.perkdiscount;
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_8933f7ac72925c18")) {
    var_e8a0d650a414e449 += utility::callsharedfunc(#"gametype", #"hash_8933f7ac72925c18", player);
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_90c29aa67d10cd2b") && itemdata.ref == "teamrevive") {
    var_e8a0d650a414e449 += utility::callsharedfunc(#"gametype", #"hash_90c29aa67d10cd2b");
  }

  if(isfiresale && utility::function_704b6016a179b4ab(level.var_4318c8bea60cf625.var_508a9518dc74e748, player) && utility::function_704b6016a179b4ab(level.var_4318c8bea60cf625.var_8c5111eb81abe768, itemdata)) {
    var_e8a0d650a414e449 = 100;
  }

  if(var_e8a0d650a414e449 > 0) {
    finalcost = _applysalesdiscount(finalcost, var_e8a0d650a414e449);
  }

  return finalcost;
}

function _applysalesdiscount(originalprice, discount) {
  if(!isDefined(discount) || discount == 0) {
    return originalprice;
  } else if(discount == 100) {
    return 0;
  }

  fraction = (100 - discount) * 0.01;
  return int(floor(originalprice * fraction + 0.5));
}

function iskioskfiresaleactiveforplayer(kiosk, player) {
  if(isDefined(level.var_4318c8bea60cf625.var_e4f57e902fc46b3) && [[level.var_4318c8bea60cf625.var_e4f57e902fc46b3]](kiosk, player)) {
    return true;
  }

  return false;
}

function function_c892a782bb09e4b8(kiosk, player) {
  if(isDefined(level.var_4318c8bea60cf625.var_ecd93599094b26cd) && [[level.var_4318c8bea60cf625.var_ecd93599094b26cd]](kiosk, player)) {
    return true;
  }

  return false;
}

function function_74433c19fcc10b90(itemindex) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_74433c19fcc10b90(itemindex);
}

function function_b3a53c6f76c87dda(value) {
  onarmorykioskpurchase(self.var_b458a7ace288c777, value);
}

function onarmorykioskpurchase(channel, purchaseindex) {
  player = self;
  kiosk = player.common_kiosk;

  if(isDefined(level.var_4318c8bea60cf625.var_ea56078d44169b8)) {
    if(![[level.var_4318c8bea60cf625.var_ea56078d44169b8]](player, channel)) {
      return;
    }
  } else if(!player.armorykioskpurchaseallowed && !level.var_dbdd35c475d50ae3) {
    return;
  }

  if(isDefined(level.var_4318c8bea60cf625.onarmorykioskpurchase)) {
    player[[level.var_4318c8bea60cf625.onarmorykioskpurchase]](channel, purchaseindex);
  }

  if(channel == "br_cancel_purchase") {
    _purchasemenuclosedbyclient(player);
    return;
  }

  if(channel == "br_item_purchase") {
    itemdata = function_74433c19fcc10b90(purchaseindex);
    assert(isDefined(itemdata));
    cost = player _getactualcost(player, itemdata);
    currencytype = level.gametypebundle.currencytype ?? #"essence";
    var_93bc91de1b0947d9 = currency::function_2570aaa28fdae0ad(itemdata.entryref) ?? currencytype;
    var_72c02ccabe92c74c = undefined;
    itembundlename = undefined;

    if(player currency::function_a1686337d9f29f1f(var_93bc91de1b0947d9, cost)) {
      if(!function_a3a8490ca41b030(kiosk, itemdata.entryref)) {
        return;
      }

      params = spawnStruct();
      params.player = player;
      params.cost = cost;
      params.itemdata = itemdata;
      params.kiosk = kiosk;

      if(!callback::response(2, #"hash_440e335c78393d75", params)) {
        return;
      }

      player callback::callback(#"hash_8daeabb90e45c6bc", params);
      function_b402b2318d41f582(kiosk, itemdata.entryref);
      var_2919a9eff82d3b38 = function_1c9b60b9dfaef240(kiosk);

      if(isDefined(var_2919a9eff82d3b38)) {
        foreach(usingplayer in kiosk.playersusing) {
          if(isDefined(usingplayer)) {
            usingplayer setclientomnvar("ui_buystation_limited_item_amount", var_2919a9eff82d3b38);
          }
        }
      }

      itemtype = itemdata.type;

      if(callback::response(0, #"hash_8ba167d45892409f", {
          #player: player, #itemdata: itemdata
        })) {
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      }

      if(itemtype == "fieldupgrade") {
        itemtype = "super";
      } else if(itemdata.entryref == "armorBundle") {
        itemtype = "armor";
        fakeitem = {
          #fromcache: 1, #count: 5, #type: "brloot_armor_plate"};
        itemcallbacks = player common_item::function_9f00d6361edd38ce(itemtype);

        if([[itemcallbacks.funcs[#"canautouse"]]]()) {
          fakeitem.count = player[[itemcallbacks.funcs[#"use"]]](undefined, fakeitem, 0);
        }

        if(fakeitem.count > 0) {
          itembundlename = common_item_database::function_a4f0a21951180013(level.armorref ?? "equip_armorplate");
          itembundle = getscriptbundle(itembundlename);
          spawnoptions = common_item::function_b5f9898fe07a29f9(player);
          player common_item::function_61c2c0251e742ffd(itembundle, fakeitem.count, spawnoptions);
        }

        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      } else if(itemdata.entryref == "reviveToken") {
        var_72c02ccabe92c74c = "brloot_self_revive";
      } else if(itemtype == "persistent") {
        player utility::callsharedfunc(#"loot", #"hash_533a821691e2894a", itemdata.ref);
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      } else if(itemtype == "weapon") {
        if(level.var_e298f874f79103ed) {
          itembundlename = "itemspawnentry:" + itemdata.ref;
        }
      } else if(itemdata.entryref == "br_aether_upgrade_primary") {
        utility::callsharedfunc(#"super_br_aether_upgrade", #"hash_9e597231d2bdcac5", player, #"hash_95573b006ee1ee86");
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      } else if(itemdata.entryref == "br_aether_upgrade_secondary") {
        utility::callsharedfunc(#"super_br_aether_upgrade", #"hash_9e597231d2bdcac5", player, #"hash_95573c006ee1f039");
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      } else if(itemtype == "vehicle") {
        itemcallbacks = player common_item::function_9f00d6361edd38ce("vehicle_spawner");
        itembundle = getscriptbundle("itemspawnentry:" + itemdata.ref);
        assert(itembundle, "<dev string:x24>" + itemdata.ref);
        assert(isDefined(itemcallbacks.funcs[#"hash_d2edc28305c6e147"]), "<dev string:x53>");
        player[[itemcallbacks.funcs[#"hash_d2edc28305c6e147"]]](itembundle);
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        player _closepurchasemenuwithresponse(2);
        return;
      } else if(itemtype == "action") {
        params = {
          #player: player, #itemdata: itemdata
        };
        callback::callback(#"hash_2c631dc23e0ee99b", params);
        function_6844a81292fae38d(player, itemdata, itemtype, itemdata.entryref, undefined, cost, currencytype);
        return;
      }

      var_c22b19f17c46f523 = var_72c02ccabe92c74c ?? itemdata.ref;

      if(!isDefined(itembundlename)) {
        itembundlename = common_item_database::function_a4f0a21951180013(var_c22b19f17c46f523);
      }

      assert(isDefined(itembundlename), "<dev string:x92>" + var_c22b19f17c46f523 + "<dev string:xb5>");
      itembundle = getscriptbundle(itembundlename);
      scriptable_name = itembundle.scriptable;
      fakeitem = spawnStruct();
      fakeitem.type = scriptable_name;
      fakeitem.count = common_item::function_ea3b3088d82fd357(itembundle);
      fakeitem.fromcache = 1;
      fakeitem.kiosk = kiosk;
      var_272652150f2afb5a = player common_item::function_96119bed8ab4c5d9(fakeitem, 0, 1);

      if(!var_272652150f2afb5a) {
        spawnoptions = common_item::function_b5f9898fe07a29f9(player);
        player common_item::function_61c2c0251e742ffd(itembundle, fakeitem.count, spawnoptions);
      }

      lootid = common_item::function_779887309ec71dfe(itembundle);
      typestring = common_item::function_16e8c106491eeaca(itembundle);
      player common_item::function_bcf1c4a4473d9e79(undefined, undefined, undefined, lootid, undefined, typestring, undefined, undefined, fakeitem.type, player.origin, fakeitem.count, cost);
      function_6844a81292fae38d(player, itemdata, itemtype, var_c22b19f17c46f523, lootid, cost, currencytype);
    }

    return;
  }

  if(channel == "br_loadout_purchase") {
    if(isDefined(level.var_2efce60698127142)) {
      player thread[[level.var_2efce60698127142]](purchaseindex);
    }

    return;
  }

  if(channel == "br_team_revive") {
    if(isDefined(level.var_b4a0865dad65fa19)) {
      player thread[[level.var_b4a0865dad65fa19]](purchaseindex);
    }

    return;
  }

  if(channel == "br_team_revive_all") {
    if(isDefined(level.var_952b959a42f49b29)) {
      player thread[[level.var_952b959a42f49b29]](purchaseindex);
    }

    return;
  }

  if(channel == "br_biometric_scan_keycard_exchange") {
    if(utility::issharedfuncdefined(#"biometricscan", #"handlekeycardexchange")) {
      itemdata = [[utility::getsharedfunc(#"biometricscan", #"handlekeycardexchange")]](player, kiosk, purchaseindex);

      if(isDefined(itemdata)) {
        function_75dbb34857ca590b(player, itemdata, itemdata.type);
      }
    }

    return;
  }

  if(channel == "br_biometric_scan_consumable_exchange") {
    if(isDefined(level.var_b30d859af2609680)) {
      [[level.var_b30d859af2609680]](player, kiosk, purchaseindex);
      player setclientomnvar("ui_biometric_scan_consumable_loot_id", 0);
    }

    return;
  }

  if(channel == "sell_item") {
    itemindex = common_inventory::function_6cc5b271aaea14b1(purchaseindex);
    function_fbb00cd8ac4f2285(self, itemindex);
    return;
  }

  if(channel == "sell_all_item") {
    itemindex = common_inventory::function_6cc5b271aaea14b1(purchaseindex);
    function_fbb00cd8ac4f2285(self, itemindex, 1);
    return;
  }

  if(channel == "sell_all_valuables") {
    for(itemindex = 0; itemindex < common_inventory::function_9cd65c8312048802(); itemindex++) {
      function_fbb00cd8ac4f2285(self, itemindex, 1);
    }
  }
}

function function_ab8446ed6aa283a5(isfriendlyfire, eattacker, idamage, objweapon) {
  victim = self;
  var_888364eb6510ab1b = undefined;

  if(isDefined(eattacker)) {
    var_888364eb6510ab1b = eattacker vehicle::is_vehicle() || isPlayer(eattacker);
  }

  if(!isPlayer(victim) || !isDefined(eattacker) || !var_888364eb6510ab1b || !isDefined(objweapon) || !isDefined(idamage)) {
    return false;
  }

  var_f084464d62220a9 = victim.common_kiosk;
  var_80648ee7afdf5741 = level.var_60d5b7c260e6353e && !weapon::function_d991bdc544c7f2d0(objweapon) && idamage > 1;
  var_f88ee11ed9271c0a = victim function_6b7200de96879b6();
  var_5cd89e86e3663182 = isDefined(victim.var_db815c5786e51932) && gettime() - victim.var_db815c5786e51932 < level.var_57bd3795b7064dcd ? 1 : 0;

  if(var_f084464d62220a9 && var_80648ee7afdf5741 && var_f88ee11ed9271c0a && !isfriendlyfire && !var_5cd89e86e3663182) {
    victim.var_db815c5786e51932 = gettime();
    return true;
  }

  return false;
}

function function_6844a81292fae38d(player, itemdata, itemtype, itemref, lootid, cost, currencytype) {
  var_93bc91de1b0947d9 = currency::function_2570aaa28fdae0ad(itemdata.entryref) ?? currencytype;
  player currency::function_b5fe1e05c892a7f3(var_93bc91de1b0947d9, cost, #"buystation", itemref);

  if(!isDefined(self.pers["currency_spent"])) {
    self.pers["currency_spent"] = cost;
  } else {
    self.pers["currency_spent"] = self.pers["currency_spent"] + cost;
  }

  if(!isDefined(player.var_71d1107ca176b6e)) {
    player.var_71d1107ca176b6e = [];
  }

  var_209fdcce39fd01cf = 0;

  if(player.common_kiosk && !arraycontains(player.var_71d1107ca176b6e, player.common_kiosk)) {
    player.var_71d1107ca176b6e[player.var_71d1107ca176b6e.size] = player.common_kiosk;
    var_209fdcce39fd01cf = 1;
  }

  player challenges::onkioskpurchaseitem(itemtype, itemdata.ref, lootid, 1, cost, var_209fdcce39fd01cf);
}

function hideobjective(kiosk) {
  kiosk setscriptablepartstate("objective", "none");
}

function showobjective(kiosk) {
  assert(level.var_4ace53e164079136.var_971f20e392d7da1f);
  kiosk setscriptablepartstate("objective", level.var_4ace53e164079136.var_971f20e392d7da1f);
}

function function_b79826984f9eb5fd(itemref) {
  var_aa39aa89e16428af = currency::function_87fbe1244fd5eddd();

  if(isDefined(var_aa39aa89e16428af) && isDefined(var_aa39aa89e16428af.var_6d57fe60a29cffc6)) {
    foreach(var_ee9b2321287cf264 in var_aa39aa89e16428af.var_6d57fe60a29cffc6) {
      if(var_ee9b2321287cf264.var_1f8b0a4fc895be4a == itemref) {
        return var_ee9b2321287cf264;
      }
    }
  }
}

function function_fbb00cd8ac4f2285(player, itemslotindex, sellall) {
  lootid = common_inventory::inventory_getlootidatbackpackindex(itemslotindex);

  if(!isDefined(lootid) || lootid == 0) {
    return;
  }

  var_825718e0662d3fc6 = 1;
  quantity = common_inventory::inventory_getquantityatbackpackindex(itemslotindex);

  if(sellall) {
    var_825718e0662d3fc6 = quantity;
  }

  itembundle = common_item::function_b202b16941992cca(lootid);

  if(!isDefined(itembundle)) {
    return;
  }

  itemref = itembundle.ref;
  var_997b5ca9527079c9 = function_b79826984f9eb5fd(itemref);

  if(isDefined(itemref) && isDefined(var_997b5ca9527079c9) && isDefined(var_997b5ca9527079c9.var_a1973d13374bd69e)) {
    gametypebundle = getgametypescriptbundle();
    cashmultiplier = gametypebundle.var_a428f72f50986a04 ?? 1;
    cashvalue = var_825718e0662d3fc6 * var_997b5ca9527079c9.var_a1973d13374bd69e * cashmultiplier;
    var_4151769dbb2c435a = var_825718e0662d3fc6;
    lootid = common_item::function_779887309ec71dfe(itembundle);
    typestring = common_item::function_16e8c106491eeaca(itembundle);
    player common_item::function_bcf1c4a4473d9e79(undefined, undefined, undefined, undefined, lootid, typestring, undefined, undefined, itemref, player.origin, var_4151769dbb2c435a);
    currencybundle = currency::get_currency_bundle(var_997b5ca9527079c9.var_b60e4cb0347ea4a);

    if(isDefined(currencybundle)) {
      player currency::add_currency_amount(currencybundle.currencyname, cashvalue, #"sold");
    }

    player common_inventory::inventory_setbackpackitematindex(itemslotindex, lootid, quantity - var_4151769dbb2c435a);
    params = spawnStruct();
    params.bundle = common_item::function_b202b16941992cca(lootid);
    params.ref = itemref;
    params.value = cashvalue;
    params.var_72c930c336c8ae65 = var_825718e0662d3fc6;
    params.lootid = lootid;
    player callback::callback(#"kiosk_item_sold", params);
  }
}

function br_kiosk_init(callbacks) {
  level.var_4318c8bea60cf625 = callbacks;

  if(getmatchrulesdata("commonOption", "buyStationBuybackEnabled")) {
    assert(isDefined(level.var_4318c8bea60cf625.var_5a140345b0fdc9ad));
    level.var_b4a0865dad65fa19 = &function_1ded30f4e31d90ff;
    assert(isDefined(level.var_4318c8bea60cf625.var_31c4496a390b83dc));
    level.var_952b959a42f49b29 = &function_a648430554927833;
  }

  assert(isDefined(level.var_4318c8bea60cf625.var_7630af715a5bc6f3));
  level.var_2efce60698127142 = &function_a87d7e7776903a70;
}

function private function_1ded30f4e31d90ff(purchaseindex) {
  player = self;
  kiosk = player.common_kiosk;
  assert(isDefined(level.var_4318c8bea60cf625.var_5a140345b0fdc9ad));
  self[[level.var_4318c8bea60cf625.var_5a140345b0fdc9ad]](purchaseindex, kiosk, &_closepurchasemenuwithresponse, &function_a1c1cc5cf66f2de9, &_getactualcost, &function_75dbb34857ca590b);
}

function private function_a648430554927833(purchaseindex) {
  player = self;
  kiosk = player.common_kiosk;
  assert(isDefined(level.var_4318c8bea60cf625.var_31c4496a390b83dc));
  self[[level.var_4318c8bea60cf625.var_31c4496a390b83dc]](purchaseindex, kiosk, &_closepurchasemenuwithresponse, &function_a1c1cc5cf66f2de9, &_getactualcost, &function_75dbb34857ca590b);
}

function private function_a87d7e7776903a70(purchaseindex) {
  player = self;
  kiosk = player.common_kiosk;
  assert(isDefined(level.var_4318c8bea60cf625.var_7630af715a5bc6f3));
  self[[level.var_4318c8bea60cf625.var_7630af715a5bc6f3]](purchaseindex, kiosk, &_closepurchasemenuwithresponse, &function_a1c1cc5cf66f2de9, &_getactualcost, &function_75dbb34857ca590b);
}

function function_a1c1cc5cf66f2de9(itemref) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_a1c1cc5cf66f2de9(itemref);
}

function private function_75dbb34857ca590b(player, itemdata, itemtyperef, quantity) {
  cost = player _getactualcost(player, itemdata);
  currencytype = level.gametypebundle.currencytype ?? #"essence";
  var_93bc91de1b0947d9 = currency::function_2570aaa28fdae0ad(itemdata.entryref) ?? currencytype;
  player currency::function_b5fe1e05c892a7f3(var_93bc91de1b0947d9, cost, #"buystation", itemdata.entryref);
  lootid = itemdata.lootid;

  if(!isDefined(lootid) || lootid == 0) {
    lootid = loot::getlootidfromref(itemdata.ref);

    if(!isDefined(lootid) || lootid == 0) {
      lootid = loot::function_d3e3bcaea591a6a2(itemdata.ref);

      if(!isDefined(lootid)) {
        lootid = 0;
      }
    }
  }

  if(!isDefined(quantity)) {
    quantity = 1;
  }

  var_209fdcce39fd01cf = 0;

  if(!isDefined(player.var_71d1107ca176b6e)) {
    player.var_71d1107ca176b6e = [];
  }

  if(player.common_kiosk && !arraycontains(player.var_71d1107ca176b6e, player.common_kiosk)) {
    player.var_71d1107ca176b6e[player.var_71d1107ca176b6e.size] = player.common_kiosk;
    var_209fdcce39fd01cf = 1;
  }

  if(isDefined(itemtyperef)) {
    player challenges::onkioskpurchaseitem(itemtyperef, itemdata.ref, lootid, quantity, cost, var_209fdcce39fd01cf);
  }

  if(itemdata.type != "biometric_scan_keycard") {
    if(utility::issharedfuncdefined(#"biometricscan", #"updatefreeitemcount")) {
      [[utility::getsharedfunc(#"biometricscan", #"updatefreeitemcount")]](player, -1);
    }
  }
}

function private function_d2fc541046c37ab4(kiosk) {
  if(getdvarint(@ "hash_8bd31284e87b0865", 1) == 0) {
    return false;
  }

  if(!(isDefined(kiosk) && isDefined(kiosk.index))) {
    return false;
  }

  if(getdvarint(@ "hash_5f15a3e117466c52", 0) == 1) {
    kiosk.overrideindex = undefined;
    kiosk.var_15a1ac5dcc500532 = undefined;
  }

  var_3d4f914b2d061fef = getsystemtime();
  var_787f496728ddade7 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_51fc0412ca4334bf();

  if(!isDefined(kiosk.overrideindex) && var_787f496728ddade7 > 0) {
    var_28af1a6126e00278 = (kiosk.index + var_3d4f914b2d061fef) % var_787f496728ddade7;
    kiosk.overrideindex = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_5bc68da613540d2e(var_28af1a6126e00278);
  }

  if(!isDefined(kiosk.var_15a1ac5dcc500532) && isDefined(level.var_b60df4c8e09fbe23) && level.var_b60df4c8e09fbe23.size > 0) {
    var_d643c0be2e002913 = (kiosk.index + var_3d4f914b2d061fef) % level.var_b60df4c8e09fbe23.size;
    var_ee855171605e51cd = level.var_b60df4c8e09fbe23[var_d643c0be2e002913];
    kiosk.var_15a1ac5dcc500532 = var_ee855171605e51cd["index"];
  }

  return true;
}

function function_b1b75e4a51094d62(index) {
  level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_bf67e32fb61fec07(index);
}

function private function_102866f824ac6d9(kiosk) {
  if(!function_d2fc541046c37ab4(kiosk)) {
    return;
  }

  if(isDefined(kiosk.overrideindex) && !level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_6a04888539a8ebbd(kiosk.overrideindex)) {
    function_b1b75e4a51094d62(kiosk.overrideindex);
  }

  return kiosk.overrideindex;
}

function private function_7e70da22cf0dfa6a(var_ebed7c9092b8643c, var_f6a02e3742d09c9a) {
  foreach(var_8dab69edc4228476 in var_ebed7c9092b8643c) {
    if(var_8dab69edc4228476["index"] == var_f6a02e3742d09c9a) {
      return var_8dab69edc4228476;
    }
  }
}

function private function_852d84f3761bca70(var_ff9868b785ff9ce3, kioskindex) {
  var_8dab69edc4228476 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_e7774bf19f7a50f5(var_ff9868b785ff9ce3);

  if(isDefined(var_8dab69edc4228476)) {
    var_7fb7160d09d1ef50 = spawnStruct();
    var_7fb7160d09d1ef50.defindex = var_ff9868b785ff9ce3;
    var_7fb7160d09d1ef50.stock = [];

    foreach(var_5016f46d98f3477c, var_e485a4d261fe5c1a in var_8dab69edc4228476["items"]) {
      var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = var_e485a4d261fe5c1a["defaultStock"];

      if(callback::response(0, #"hash_a20e721cf931b9d0", {
          #itemkey: var_5016f46d98f3477c
        })) {
        var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = 0;
      }
    }

    level.var_7fb7160d09d1ef50[kioskindex] = var_7fb7160d09d1ef50;
    return true;
  }

  return false;
}

function function_b38c02465b74f76f(var_ff9868b785ff9ce3, kioskindex) {
  if(!level.var_7fb7160d09d1ef50[kioskindex]) {
    return false;
  }

  var_8dab69edc4228476 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_e7774bf19f7a50f5(var_ff9868b785ff9ce3);

  if(var_8dab69edc4228476) {
    foreach(var_5016f46d98f3477c, var_e485a4d261fe5c1a in var_8dab69edc4228476["items"]) {
      level.var_7fb7160d09d1ef50[kioskindex].stock[var_5016f46d98f3477c] = var_e485a4d261fe5c1a["defaultStock"];

      if(callback::response(0, #"hash_a20e721cf931b9d0", {
          #itemkey: var_5016f46d98f3477c
        })) {
        level.var_7fb7160d09d1ef50[kioskindex].stock[var_5016f46d98f3477c] = 0;
      }
    }
  }

  return true;
}

function private function_4563779f87eaade6(kiosk) {
  if(getdvarint(@ "hash_b0634929cd39973b", 1) == 0) {
    return false;
  }

  if(!(isDefined(kiosk) && isDefined(kiosk.index))) {
    return false;
  }

  if(!isDefined(function_c3950de54d46edf())) {
    return false;
  }

  var_ff9868b785ff9ce3 = function_102866f824ac6d9(kiosk);

  if(!isDefined(var_ff9868b785ff9ce3)) {
    return false;
  }

  if(!isDefined(level.var_7fb7160d09d1ef50)) {
    level.var_7fb7160d09d1ef50 = [];
  }

  if(isDefined(level.var_7fb7160d09d1ef50[kiosk.index]) && level.var_7fb7160d09d1ef50[kiosk.index].defindex == var_ff9868b785ff9ce3) {
    return true;
  }

  if(function_852d84f3761bca70(var_ff9868b785ff9ce3, kiosk.index)) {
    return true;
  }

  return false;
}

function private function_1c9b60b9dfaef240(kiosk) {
  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  itemspacked = 0;
  var_7f58eb0d2ef8b238 = 0;
  var_c7db5572b24fae99 = function_b37e534a00251768(kiosk);

  foreach(var_fa48d0db5f59b870 in var_c7db5572b24fae99) {
    if(isDefined(var_fa48d0db5f59b870)) {
      assert(0 <= var_fa48d0db5f59b870 && var_fa48d0db5f59b870 <= 3);
      assert(itemspacked < 16);
      var_7f58eb0d2ef8b238 |= var_fa48d0db5f59b870 << 2 * itemspacked;
      itemspacked++;
    }
  }

  return var_7f58eb0d2ef8b238;
}

function private function_b37e534a00251768(kiosk) {
  player = self;
  assert(isPlayer(player));

  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  var_6366af1ea39abf2d = level.var_7fb7160d09d1ef50[kiosk.index].defindex;
  var_8dab69edc4228476 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_e7774bf19f7a50f5(var_6366af1ea39abf2d);
  var_a5c448d707ffda75 = isDefined(var_8dab69edc4228476) ? var_8dab69edc4228476["items"] : undefined;
  assert(isDefined(var_a5c448d707ffda75));
  isfiresale = iskioskfiresaleactiveforplayer(kiosk, player);
  itemstocks = [];
  var_eb3c060658ee0b1f = 0;

  foreach(itemkey, itemstock in level.var_7fb7160d09d1ef50[kiosk.index].stock) {
    if(isDefined(itemstock)) {
      ishidden = !isfiresale && var_a5c448d707ffda75[itemkey]["hidden"];

      if(ishidden) {
        itemstocks[var_eb3c060658ee0b1f] = 0;
      } else {
        itemstocks[var_eb3c060658ee0b1f] = itemstock;
      }
    }

    var_eb3c060658ee0b1f++;
  }

  return itemstocks;
}

function private function_b402b2318d41f582(kiosk, var_317f3ab12fa62d40) {
  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  itemstock = level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40];

  if(isDefined(itemstock)) {
    level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40] = itemstock > 0 ? itemstock - 1 : 0;
  }
}

function function_8e75a0bbf4978d44(var_317f3ab12fa62d40) {
  foreach(kiosk in level.var_7fb7160d09d1ef50) {
    if(kiosk.stock && kiosk.stock[var_317f3ab12fa62d40]) {
      kiosk.stock[var_317f3ab12fa62d40] = 0;
    }
  }
}

function function_a3a8490ca41b030(kiosk, var_317f3ab12fa62d40) {
  if(function_4563779f87eaade6(kiosk)) {
    itemstock = level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40];

    if(isDefined(itemstock)) {
      return (itemstock > 0);
    }
  }

  return true;
}

function private function_a299a6bcc22b544e(var_ff9868b785ff9ce3, kioskindex) {
  var_8dab69edc4228476 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_e7774bf19f7a50f5(var_ff9868b785ff9ce3);

  if(isDefined(var_8dab69edc4228476)) {
    var_f4f7339936f9daae = spawnStruct();
    var_f4f7339936f9daae.defindex = var_ff9868b785ff9ce3;
    var_f4f7339936f9daae.var_be297ad366737322 = [];

    foreach(var_5016f46d98f3477c, var_e485a4d261fe5c1a in var_8dab69edc4228476["items"]) {
      var_f4f7339936f9daae.var_be297ad366737322[var_5016f46d98f3477c] = var_e485a4d261fe5c1a["isRandomlySelected"];

      if(callback::response(0, #"hash_72f5a6e1ba95ac81", {
          #itemkey: var_5016f46d98f3477c
        })) {
        var_f4f7339936f9daae.var_be297ad366737322[var_5016f46d98f3477c] = 0;
      }
    }

    level.var_f4f7339936f9daae[kioskindex] = var_f4f7339936f9daae;
    return true;
  }

  return false;
}

function private function_c0abf8027df7f1b8(kiosk) {
  if(getdvarint(@ "hash_2f0e4762f460592e", 0) == 1) {
    return false;
  }

  if(!(isDefined(kiosk) && isDefined(kiosk.index))) {
    return false;
  }

  if(!isDefined(function_c3950de54d46edf())) {
    return false;
  }

  var_ff9868b785ff9ce3 = function_102866f824ac6d9(kiosk);

  if(!isDefined(var_ff9868b785ff9ce3)) {
    return false;
  }

  if(!isDefined(level.var_f4f7339936f9daae)) {
    level.var_f4f7339936f9daae = [];
  }

  if(isDefined(level.var_f4f7339936f9daae[kiosk.index]) && level.var_f4f7339936f9daae[kiosk.index].defindex == var_ff9868b785ff9ce3) {
    return true;
  }

  if(function_a299a6bcc22b544e(var_ff9868b785ff9ce3, kiosk.index)) {
    return true;
  }

  return false;
}

function private function_993fabb597004d08(kiosk) {
  if(!function_c0abf8027df7f1b8(kiosk)) {
    return;
  }

  itemspacked = 0;
  var_323be4de0e66242e = 0;
  var_73e4a9938e76a621 = function_6b45f82f5c3ae97e(kiosk);

  foreach(var_d6d38ad33f00aa28 in var_73e4a9938e76a621) {
    if(isDefined(var_d6d38ad33f00aa28)) {
      assert(itemspacked < 32);
      var_323be4de0e66242e |= var_d6d38ad33f00aa28 << itemspacked;
      itemspacked++;
    }
  }

  return var_323be4de0e66242e;
}

function private function_6b45f82f5c3ae97e(kiosk) {
  player = self;
  assert(isPlayer(player));

  if(!function_c0abf8027df7f1b8(kiosk)) {
    return;
  }

  var_2c9779b496ba134c = level.var_f4f7339936f9daae[kiosk.index].defindex;
  var_8dab69edc4228476 = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_e7774bf19f7a50f5(var_2c9779b496ba134c);
  var_a5c448d707ffda75 = isDefined(var_8dab69edc4228476) ? var_8dab69edc4228476["items"] : undefined;
  assert(isDefined(var_a5c448d707ffda75));
  var_73e4a9938e76a621 = [];
  var_621aea5e6ff6b8d7 = 0;

  foreach(isRandomlySelected in level.var_f4f7339936f9daae[kiosk.index].var_be297ad366737322) {
    if(isDefined(isRandomlySelected)) {
      var_73e4a9938e76a621[var_621aea5e6ff6b8d7] = isRandomlySelected;
      var_621aea5e6ff6b8d7++;
    }
  }

  return var_73e4a9938e76a621;
}

function function_d3af9092c4c99795(var_317f3ab12fa62d40) {
  itemdata = level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_98010bc27337cc99(var_317f3ab12fa62d40);

  if(itemdata.type == "teamrevive") {
    return true;
  }

  if(isDefined(common_item::function_cf68ad18114498b2(itemdata.ref))) {
    return true;
  }

  return false;
}

function function_831cebfde57b193f(var_317f3ab12fa62d40) {
  return level.var_3908d01dc9541d94 namespace_3908d01dc9541d94::function_561b8e8b8ed4c18b(var_317f3ab12fa62d40);
}

function function_1c3ef35a806d7d18() {
  if(level.skipprematch) {
    utility::flag_wait("buy_stations_spawned");
  } else {
    flags::gameflagwait("prematch_done");
  }

  foreach(armorykiosk in level.var_4ace53e164079136.instances) {
    armorykiosk setscriptablepartstate("br_plunder_box", "visible");
    showobjective(armorykiosk);
    armorykiosk.visible = 1;
  }

  function_6429f67365dadd21();
}

function function_f687bd211d712b96() {
  level.var_dbdd35c475d50ae3 = 1;
}