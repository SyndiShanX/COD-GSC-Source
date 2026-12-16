/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76125e8a73a1539c.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_3c73e783818a9a01;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_5efe37e054c73937;
#using scripts\mp\br\gametypes\br_headgear.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\execution;
#using scripts\mp\loot\common_item;
#using scripts\mp\operator;

#namespace item_gasmask;

function private autoexec __init__system__() {
  system::register(#"item_gasmask", #"common_item", &function_abc795fcfb16683c, undefined);
}

function function_abc795fcfb16683c() {
  if(!common_item::items_isenabled()) {
    return;
  }

  level.var_548004405d16dcf8 = &function_e85faee5881233be;
  level.var_7518fcc73a6d4676 = &function_1c7e4aca3fe152c0;
  level.var_54435197068ab340 = &breakgasmask;
  level.var_86b2744d03f868ae = getdvarint(@ "hash_41e94c252e1d9247", 1);
  level.var_4b60a7229234fbc6 = getdvarint(@ "hash_e04e2774c39ed0d1", 1);
  level.var_c623a0da9f4c58f4 = getdvarfloat(@ "hash_27f5f1d2bc0ef94c", 0.75);
  level.var_f429e096d2187a8 = common_item::items_getlootidfromref("gas_mask");
  level.var_3ac157c668b1a0e9 = common_item::items_getlootidfromref("gas_mask_durable");
  level.var_87429588d071cc8b = common_item::items_getlootidfromref("rex_gas_mask");
  level.var_dbcd91101e428c5c = common_item::items_getlootidfromref("rex_gas_mask_durable");
  level.var_f39f3f8046e219f6 = common_item::items_getlootidfromref("rex_loot_hazmat_suit");
  level.var_6a8b6f867f6e7ad4 = [level.var_f429e096d2187a8, level.var_3ac157c668b1a0e9, level.var_f39f3f8046e219f6, level.var_dbcd91101e428c5c, level.var_87429588d071cc8b];
  level.droppedgasmasks = [];
  utility::registersharedfunc(#"gasmask", #"breakgasmask", &breakgasmask);
  utility::registersharedfunc(#"gasmask", #"hash_59aa8233cd359656", &function_219547e563ff9527);
  utility::registersharedfunc(#"gasmask", #"hash_4750baa59df72a2a", &function_a22d30f46052d3b3);
  utility::registersharedfunc(#"gasmask", #"equipgasmask", &equipgasmask);
  utility::registersharedfunc(#"gasmask", #"removegasmask", &removegasmask);

  if(isbrgamemode()) {
    level.var_c7bf4af6240a235 = getdvarint(@ "hash_f221cc8f9519efe", 1);
    level.var_23f1c56f4e75eabc = 1;
    thread gasmask::function_a6b8d9d080e2e59a();

    if(!level.br_circle_disabled) {
      br_circle::registercirclecallbacks(20, &function_1d2aa4a8d0160b29, &function_c84a503f674003e0);
    }
  }

  common_item::function_4b30c091d3b04a25("gasmask");
  common_item::function_84174b793b5fe9a7("gasmask", #"use", &use_gasmask);
  common_item::function_84174b793b5fe9a7("gasmask", #"canautouse", &function_a8a9d2240e009d6b);
  common_item::function_84174b793b5fe9a7("gasmask", #"hash_3b20384273982dc8", &function_d81fd3fe2ec50302);
  common_item::function_84174b793b5fe9a7("gasmask", #"hash_3a8f206ff8490fd2", &remove_current_gasmask);
  common_item::function_84174b793b5fe9a7("gasmask", #"spawnscriptable", &function_b98d8380e9b23f43);
  common_item::function_84174b793b5fe9a7("gasmask", #"hash_bbbee9a6b48de857", &function_9adcdfccd5ef600);
}

function use_gasmask(itembundle, item, autouse, var_981c264073bf1154) {
  if(level.var_83525e0328004d3f) {
    br_headgear::initheadgear("gas_mask", self, item.count, itembundle.ref, itembundle.maxcount);

    if(br_headgear::function_f95a396894b1ddad("gas_mask")) {
      br_headgear::headgearon("gas_mask", "all");
    }
  } else {
    gasmask::init(item.count, itembundle.ref, itembundle.maxcount);
  }

  level.droppedgasmasks = arrayremove(level.droppedgasmasks, item);

  if(hasomnvar("ui_loadout_gear_index") && common_inventory_groups::function_406c484eeb9cca87()) {
    index = common_item::function_4af7d245e50939e7("LOADOUT_GEAR", itembundle);

    if(isDefined(index)) {
      self setclientomnvar("ui_loadout_gear_index", index + 1);
    }
  }

  return false;
}

function function_a8a9d2240e009d6b(itembundle, item, autouse, allowswap) {
  if(!itembundle.autopickupenabled) {
    return false;
  }

  if(isDefined(self.gasmaskhealth)) {
    return false;
  }

  return true;
}

function function_b98d8380e9b23f43(scriptable, count, positioningresults, spawnoptions) {
  item = spawnscriptable(scriptable, positioningresults.finalorigin, positioningresults.finalangles, undefined, positioningresults.payload, spawnoptions.payload);
  level.droppedgasmasks = arraycombineunique(level.droppedgasmasks, [item]);
  return item;
}

function function_9adcdfccd5ef600(params, var_8fb8e1fb220cca48) {
  return true;
}

function function_a07752441db6bdf8() {
  gasmask = self;
  level endon(#"game_ended");
  gasmask endon(#"death");
  gasmask setscriptablepartstate(gasmask.type, "death");
  wait 1;
  level.droppedgasmasks = arrayremove(level.droppedgasmasks, gasmask);
  thread common_item::function_869d7676e359a627(gasmask);
}

function function_d81fd3fe2ec50302(params) {
  if(gasmask::hasgasmask(self) && isDefined(self.gasmasktype)) {
    name = common_item_database::function_a4f0a21951180013(self.gasmasktype);

    if(isDefined(name)) {
      return {
        #dontdrop: self.gasmaskhealth <= 0, #durability: self.gasmaskhealth, #count: self.gasmaskhealth, #name: name
      };
    }
  }
}

function remove_current_gasmask(params) {
  var_8fb8e1fb220cca48 = function_d81fd3fe2ec50302(params);

  if(isDefined(var_8fb8e1fb220cca48)) {
    function_a22d30f46052d3b3();

    if(hasomnvar("ui_loadout_gear_index") && common_inventory_groups::function_406c484eeb9cca87()) {
      self setclientomnvar("ui_loadout_gear_index", 0);
    }
  }

  return var_8fb8e1fb220cca48;
}

function function_a22d30f46052d3b3() {
  gasmask::function_2c33204ef69a66f3();
  self.gasmaskequipped = 0;
  thread function_592389abf6573ea9();
}

function private function_592389abf6573ea9() {
  self[[level.var_7518fcc73a6d4676]]("all");
  gasmask::function_6f9e12e52b89a696();
}

function function_e85faee5881233be(request) {
  if(level.var_83525e0328004d3f) {
    br_headgear::headgearon("gas_mask", request);
    return;
  }

  if(!isDefined(self.var_5152028633daf0fd)) {
    self.var_5152028633daf0fd = [];
  }

  if(isDefined(self.var_5152028633daf0fd[request])) {
    return;
  }

  self.var_5152028633daf0fd[request] = 1;
  thread function_5f3e51e0c6e0318d();
}

function function_1c7e4aca3fe152c0(request) {
  if(level.var_83525e0328004d3f) {
    br_headgear::headgearoff("gas_mask", request);
    return;
  }

  if(!isDefined(self.var_5152028633daf0fd)) {
    self.var_5152028633daf0fd = [];
  }

  if(request == "all") {
    foreach(request, data in self.var_5152028633daf0fd) {
      self.var_5152028633daf0fd[request] = undefined;
    }

    thread function_5f3e51e0c6e0318d();
    return;
  }

  if(!isDefined(self.var_5152028633daf0fd[request])) {
    return;
  }

  self.var_5152028633daf0fd[request] = undefined;
  thread function_5f3e51e0c6e0318d();
}

function function_5f3e51e0c6e0318d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(function_c02d020b802afea4()) {
    wait 0.1;
  }

  if(self.gasmaskswapinprogress) {
    utility::waittill_notify_or_timeout("gas_mask_swap_complete", 2);
    waitframe();
  }

  self notify(#"hash_398604150509e77b");
  self endon(#"hash_398604150509e77b");
  waittillframeend();

  if(self.gasmaskequipped && (!isDefined(self.var_5152028633daf0fd) || !self.var_5152028633daf0fd.size)) {
    thread removegasmask();
    return;
  }

  if(!self.gasmaskequipped && isDefined(self.var_5152028633daf0fd) && self.var_5152028633daf0fd.size) {
    thread equipgasmask();
  }
}

function function_c02d020b802afea4() {
  player = self;
  delaygesture = 0;
  delaygesture |= player isreloading();
  delaygesture |= player isthrowinggrenade();
  delaygesture |= player isdiving();
  delaygesture |= player issprintsliding();
  delaygesture |= player player::isplayerads();
  return delaygesture;
}

function function_1f0e76271f226db2() {
  player = self;
  preventgesture = 0;
  preventgesture |= player isinfreefall();
  preventgesture |= player isparachuting();
  preventgesture |= player isbasejumpavailable();

  if(level.var_4b60a7229234fbc6 != 0) {
    preventgesture |= player isjumping();
  }

  return !preventgesture;
}

function equipgasmask() {
  self endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self playsoundtoplayer("br_gas_mask_on_plr", self);
  self.gasmaskswapinprogress = 1;
  thread delayedattach(0.2);
  var_6b4b79136446cdf5 = self getgestureanimlength("iw9_vm_ges_gasmask_on");
  assert(0.2 < var_6b4b79136446cdf5);

  if(function_1f0e76271f226db2()) {
    thread pickups::playerplaygestureweaponanim("iw8_ges_plyr_gasmask_on", var_6b4b79136446cdf5);
  }

  self setclientomnvar("ui_gas_mask", 2);

  if(self.var_1558bf241dbd3ce9 && !self.var_ef3e6839268b54f6) {
    function_13fef16cc0c2d109(self);
    var_5f4537d178f8a049 = getdvarfloat(@ "hash_62171a84e10129ab", 0.35);
    operator::function_44f7d464da13e4f6(%"hash_6606a44c6dc636a9", %"hash_e0e0787cbdf5110");
  }

  wait var_6b4b79136446cdf5;
  self.gasmaskswapinprogress = 0;
  self notify(#"gas_mask_swap_complete");
  self.gasmaskequipped = 1;
  white_phosphorus::enableloopingcoughaudiosupression();
  callbackparams = {
    #var_9e94275fc5a661ba: undefined, #player: self
  };
  callback::callback(#"hash_864fb572f88db25a", callbackparams);

  if(!self.var_2f8b6417bc00b4a0 && level.gametypebundle.var_bebdb9b3b6bca6c0) {
    self setsoundsubmix(level.gametypebundle.var_bebdb9b3b6bca6c0);
  }

  operator::function_89e5e91ee0fb0836();

  if(self.gasmaskhealth <= 0) {
    breakgasmask();
  }
}

function removegasmask() {
  self endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!self.gasmaskequipped) {
    return;
  }

  var_68db086cce640e68 = self.gasmaskhealth <= 0;

  if(var_68db086cce640e68) {
    function_2c33204ef69a66f3();
  }

  self playsoundtoplayer("br_gas_mask_off_plr", self);
  fadeouttime = self getgestureanimlength("iw9_vm_ges_gasmask_off");
  thread delayeddetach(1.3);

  if(self.var_1558bf241dbd3ce9 && self.var_ef3e6839268b54f6) {
    thread function_a06e306a6418cc7f(self);
  }

  if(function_1f0e76271f226db2()) {
    thread pickups::playerplaygestureweaponanim("iw8_ges_plyr_gasmask_off", fadeouttime);
  }

  self.gasmaskswapinprogress = 1;
  self setclientomnvar("ui_gas_mask", 1);
  wait fadeouttime;
  self.gasmaskswapinprogress = 0;
  self notify(#"gas_mask_swap_complete");

  if(level.gametypebundle.var_bebdb9b3b6bca6c0) {
    self clearsoundsubmix(level.gametypebundle.var_bebdb9b3b6bca6c0);
  }

  white_phosphorus::disableloopingcoughaudiosupression();
  operator::setgendersoundcontext();

  if(var_68db086cce640e68) {
    function_6f9e12e52b89a696();
  }
}

function breakgasmask() {
  if(!self.gasmaskequipped) {
    return;
  }

  self playsoundtoplayer("br_gas_mask_crack_plr", self);
  thread delayeddetachbreak(0.6);
  operator::setgendersoundcontext();
  self playsoundtoplayer(#"br_gas_mask_depleted_plr", self);
  function_2c33204ef69a66f3();
  function_6f9e12e52b89a696();
  fadeouttime = self getgestureanimlength("iw9_vm_ges_gasmask_break");
  thread pickups::playerplaygestureweaponanim("iw8_ges_plyr_gasmask_break", fadeouttime);
  self forceplaygestureviewmodel("ges_magma_gas_mask_on");
  self.gasmaskswapinprogress = 1;
  self setclientomnvar("ui_gas_mask", 3);
  wait fadeouttime;
  self.gasmaskswapinprogress = 0;
  self notify(#"gas_mask_swap_complete");
  function_219547e563ff9527();
}

function function_417db22e0343b00a() {
  if(!self.gasmaskequipped) {
    return;
  }

  self playsoundtoplayer("br_gas_mask_crack_plr", self);
  operator::setgendersoundcontext();

  if(level.gametypebundle.var_bebdb9b3b6bca6c0) {
    self clearsoundsubmix(level.gametypebundle.var_bebdb9b3b6bca6c0);
  }

  self playsoundtoplayer(#"br_gas_mask_depleted_plr", self);
}

function delayedattach(delaytime) {
  self endon(#"game_end");
  self endon(#"death_or_disconnect");

  if(delaytime > 0) {
    wait delaytime;
  }

  if(!self.var_1113ccf80463cf4f) {
    self attach("hat_child_hadir_gas_mask_wm_br", "j_head");
    self.var_1113ccf80463cf4f = 1;
  }

  wait 0.5;

  if(!level.var_23f1c56f4e75eabc) {
    gasmask::createoverlay();
  }
}

function delayeddetach(delaytime) {
  self endon(#"game_end");
  self endon(#"death_or_disconnect");
  wait 0.35;

  if(!level.var_23f1c56f4e75eabc) {
    gasmask::destroyoverlay();
  }

  self notify(#"hash_fe644f1f1c3a188");
  self endon(#"hash_fe644f1f1c3a188");

  if(delaytime > 0.35) {
    wait delaytime - 0.35;
  }

  if(!isDefined(self)) {
    return;
  }

  if(self.var_1113ccf80463cf4f) {
    self detach("hat_child_hadir_gas_mask_wm_br", "j_head");
    self.var_1113ccf80463cf4f = undefined;
  }

  self.gasmaskequipped = 0;
}

function delayeddetachbreak(delaytime) {
  self endon(#"game_end");
  self endon(#"death_or_disconnect");
  gasmask::destroyoverlay();

  if(delaytime > 0.1) {
    wait delaytime - 0.1;
  }

  self notify(#"hash_fe644f1f1c3a188");
  self endon(#"hash_fe644f1f1c3a188");
  wait 0.1;

  if(self.gasmaskequipped) {
    if(self.var_1113ccf80463cf4f) {
      self detach("hat_child_hadir_gas_mask_wm_br", "j_head");
      self.var_1113ccf80463cf4f = undefined;
    }

    self.gasmaskequipped = 0;
  }
}

function function_219547e563ff9527() {
  if(!common_inventory::inventory_isenabled()) {
    return;
  }

  if(!player::isreallyalive(self)) {
    return;
  }

  var_861c8bc960d52cf6 = function_b0b8992c3598bcba(level.var_3ac157c668b1a0e9);

  if(!var_861c8bc960d52cf6) {
    var_861c8bc960d52cf6 = function_b0b8992c3598bcba(level.var_f429e096d2187a8);
  }

  if(!var_861c8bc960d52cf6) {
    var_861c8bc960d52cf6 = function_b0b8992c3598bcba(level.var_dbcd91101e428c5c);
  }

  if(!var_861c8bc960d52cf6) {
    var_861c8bc960d52cf6 = function_b0b8992c3598bcba(level.var_87429588d071cc8b);
  }

  if(!var_861c8bc960d52cf6) {
    var_861c8bc960d52cf6 = function_b0b8992c3598bcba(level.var_f39f3f8046e219f6);
  }
}

function function_b0b8992c3598bcba(targetlootid) {
  backpacksize = common_inventory::function_9cd65c8312048802();

  for(i = 0; i < backpacksize; i++) {
    currentlootid = common_inventory::inventory_getlootidatbackpackindex(i);

    if(currentlootid == targetlootid) {
      common_inventory::inventory_equipbackpackitem(i);
      return true;
    }
  }

  return false;
}

function function_2c33204ef69a66f3() {
  gasmask::function_2c33204ef69a66f3();
  self.headgearrequests = undefined;
}

function function_6f9e12e52b89a696() {
  gasmask::function_6f9e12e52b89a696();

  if(level.var_83525e0328004d3f) {
    self setclientomnvar("ui_gas_mask_opacity_override", 0);
  }
}

function function_1d2aa4a8d0160b29(dangercircleorigin, dangercircleradius, thresholdradius) {
  circleradiussquared = dangercircleradius * dangercircleradius;
  circleindex = level.br_circle.circleindex;

  if(circleindex > level.br_circle.damagetick.size - 1) {
    circleindex = level.br_circle.damagetick.size - 1;
  }

  damagetick = level.br_circle.damagetick[circleindex];

  if(isDefined(level.circledamagemultiplier)) {
    damagetick *= level.circledamagemultiplier;
  }

  level.droppedgasmasks = function_5713d46873b29625(level.droppedgasmasks);

  foreach(gasmask in level.droppedgasmasks) {
    if(!isDefined(gasmask)) {
      continue;
    }

    if(gasmask.var_69c7f935014de621) {
      continue;
    }

    if(gasmask.inairpocket) {
      continue;
    }

    if(br_circle_util::function_4c6afbf2b757376a(gasmask.origin, 0)) {
      if(gasmask getscriptablepartstate("damage_fx") == "active") {
        gasmask setscriptablepartstate("damage_fx", "inactive");
      }

      continue;
    }

    if(distance2dsquared(gasmask.origin, dangercircleorigin) > circleradiussquared || br_circle_util::function_4c6afbf2b757376a(gasmask.origin, 1)) {
      curhealth = common_item::function_974a788b833e282b(gasmask);

      if(level.br_circle.circleindex <= level.var_8939aaad719c1058) {
        damagetick *= float(level.var_a497e1f1038f9d84);
        newhealth = int(curhealth - damagetick);
      } else {
        newhealth = int(curhealth - damagetick);
      }

      if(newhealth <= 0) {
        gasmask thread function_a07752441db6bdf8();
        continue;
      }

      if(gasmask gasmask::didgasmaskpipschange(curhealth, newhealth)) {
        gasmask setscriptablepartstate("damage_fx", "active");
      }

      common_item::items_setitemcount(gasmask, newhealth);
    }
  }
}

function function_c84a503f674003e0() {
  circleindex = level.br_circle.circleindex;

  if(circleindex > level.br_circle.damagetick.size - 1) {
    circleindex = level.br_circle.damagetick.size - 1;
  }

  damagetick = level.br_circle.damagetick[circleindex];

  if(isDefined(level.circledamagemultiplier)) {
    damagetick *= level.circledamagemultiplier;
  }

  level.droppedgasmasks = function_5713d46873b29625(level.droppedgasmasks);

  foreach(gasmask in level.droppedgasmasks) {
    if(!isDefined(gasmask)) {
      continue;
    }

    if(gasmask.var_69c7f935014de621) {
      continue;
    }

    if(gasmask.inairpocket) {
      continue;
    }

    if(br_circle_util::function_4c6afbf2b757376a(gasmask.origin, 0)) {
      if(gasmask getscriptablepartstate("damage_fx") == "active") {
        gasmask setscriptablepartstate("damage_fx", "inactive");
      }

      continue;
    }

    if(!br_circle_util::ispointinmulticircledanger(gasmask.origin) || br_circle_util::function_4c6afbf2b757376a(gasmask.origin, 1)) {
      curhealth = common_item::function_974a788b833e282b(gasmask);

      if(level.br_circle.circleindex <= level.var_8939aaad719c1058) {
        damagetick *= float(level.var_a497e1f1038f9d84);
        newhealth = int(curhealth - damagetick);
      } else {
        newhealth = int(curhealth - damagetick);
      }

      if(newhealth <= 0) {
        gasmask thread function_a07752441db6bdf8();
        continue;
      }

      if(gasmask gasmask::didgasmaskpipschange(curhealth, newhealth)) {
        gasmask setscriptablepartstate("damage_fx", "active");
      }

      common_item::items_setitemcount(gasmask, newhealth);
    }
  }
}

function function_13fef16cc0c2d109(player) {
  dstruct = spawnStruct();
  dstruct.executionref = execution::execution_getrefbyplayer(player);
  dstruct.operator = player.operatorcustomization.operatorref;
  dstruct.skin = player.operatorcustomization.skinref;
  player.var_ef3e6839268b54f6 = dstruct;
}

function function_a06e306a6418cc7f(player) {
  player operator::function_44f7d464da13e4f6(player.var_ef3e6839268b54f6.operator, player.var_ef3e6839268b54f6.skin);
  player.var_ef3e6839268b54f6 = undefined;
}