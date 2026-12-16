/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b4fdf35b71fc158.gsc
**********************************************/

#using scripts\mp\currency.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using script_72d1ece3cbd0884a;
#using scripts\common\callbacks;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\points;

#namespace namespace_fe3c3990d2d8af7f;

function function_8f66f3d6c219c850() {
  common_item::function_4b30c091d3b04a25("currency");
  common_item::function_84174b793b5fe9a7("currency", #"use", &use_currency);
  common_item::function_84174b793b5fe9a7("currency", #"canautouse", &function_625d8e667af2580d);
  common_item::function_84174b793b5fe9a7("currency", #"hash_9e49dfaa7c147654", &function_625d8e667af2580d);
  common_item::function_84174b793b5fe9a7("currency", #"hash_3b20384273982dc8", &get_currency);
  common_item::function_84174b793b5fe9a7("currency", #"hash_3a8f206ff8490fd2", &remove_currency);
  common_item::function_84174b793b5fe9a7("currency", #"hash_f813bdc63d43bd77", &function_633a7ad37fd8f947);
  common_item::function_84174b793b5fe9a7("currency", #"hash_d2edc28305c6e147", &function_94f85f8eb39f420d);
  level.var_b5b62a762432e209 = min(4095, getdvarint(@ "hash_d6c1c3a63fffaa05", 4000));
  level.var_9eb9905443ff36ab = getdvarint(@ "hash_92f1f3fc3fa4338f", 499);

  if(getdvarint(@ "hash_ee227f9b528f4b62", 0)) {
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("essence");
  }

  if(getdvarint(@ "hash_1dfc2b7d76b2b42e", 1)) {
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("power_shard");
  }
}

function function_625d8e667af2580d(itembundle, item, auto_use, var_51e0c31d31f04b31) {
  return true;
}

function use_currency(itembundle, item, autouse, var_981c264073bf1154) {
  currencytype = itembundle.subtype;
  currencyamount = item.count;

  if(!isDefined(currencytype) || currencytype == "" || currencytype != #"essence" && currencytype != #"salvage" && currencytype != #"rare_salvage" && currencytype != #"power_shard") {
    itembundlename = common_item::function_33a2c00e46263d99(item);
    assertmsg("<dev string:x24>" + getxhashsourcename(itembundlename) + "<dev string:x5a>");
    return [currencyamount, 0];
  }

  if(isDefined(self.zombie_point_scalar) && !item.var_8a81ca6d73dc82f5) {
    currencyamount *= self.zombie_point_scalar;
  }

  reason = #"itemuse";

  if(isDefined(self.var_50f741a14f09a6)) {
    reason = #"cache";
  }

  if(currencytype == "power_shard") {
    points::doscoreevent(#"power_pickup", undefined, currencyamount, 0);
  }

  currency::add_currency_amount(currencytype, currencyamount, reason);
  return [0, currencyamount];
}

function get_currency(itemslotindex) {
  name = common_item_database::function_a4f0a21951180013("jup_currency_essence");

  if(isDefined(name)) {
    return {
      #count: currency::get_currency_amount(#"essence") ?? 0, #name: name
    };
  }
}

function remove_currency(params) {
  if(params.beingreplaced) {
    return;
  }

  var_8fb8e1fb220cca48 = get_currency(params);

  if(isDefined(var_8fb8e1fb220cca48) && var_8fb8e1fb220cca48.count > 0) {
    var_9eefcc4457251a8c = params.count ?? 50;
    var_9eefcc4457251a8c = min(var_9eefcc4457251a8c, var_8fb8e1fb220cca48.count);
    var_9eefcc4457251a8c = min(var_9eefcc4457251a8c, level.var_b5b62a762432e209);
    var_9eefcc4457251a8c = min(var_9eefcc4457251a8c, 2048);
    currency::function_b5fe1e05c892a7f3(#"essence", int(var_9eefcc4457251a8c));
    removedcount = var_8fb8e1fb220cca48.count - currency::get_currency_amount(#"essence");
    return {
      #count: removedcount, #name: var_8fb8e1fb220cca48.name
    };
  }
}

function function_633a7ad37fd8f947(itembundle, count, droporigin, dropangles) {
  count = int(min(count, level.var_b5b62a762432e209));
  var_442d743e49050040 = count > level.var_9eb9905443ff36ab ? "essence_container_large" : "essence_container";
  itembundlename = common_item_database::function_a4f0a21951180013(var_442d743e49050040);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:xbe>" + var_442d743e49050040 + "<dev string:x105>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x108>" + getxhashsourcename(itembundlename) + "<dev string:x146>");
    return;
  }

  payload = [#"teamselect", self getentitynumber()];
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  spawnoptions.payload = payload;
  item = common_item::function_61c2c0251e742ffd(itembundle, count, spawnoptions);
  item.var_8a81ca6d73dc82f5 = 1;
  common_item::items_additemautopickupcooldownforplayer(self, item, 300);
  params = spawnStruct();
  params.item = item;
  params.itembundlename = itembundlename;
  params.payload = payload;
  callback::callback(#"player_item_drop", params);
}

function function_94f85f8eb39f420d(itembundle, count = common_item::function_ea3b3088d82fd357(itembundle), spawnoptions) {
  var_442d743e49050040 = itembundle.ref;

  if(var_442d743e49050040 == "jup_currency_essence") {
    var_442d743e49050040 = count > level.var_9eb9905443ff36ab ? "essence_container_large" : "essence_container";
  }

  itembundlename = common_item_database::function_a4f0a21951180013(var_442d743e49050040);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:xbe>" + var_442d743e49050040 + "<dev string:x105>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x108>" + getxhashsourcename(itembundlename) + "<dev string:x146>");
    return;
  }

  positioningresults = common_item::function_d94b7cedcd3ae9d0(spawnoptions);
  item = common_item::function_2352d25db9e97696(itembundle, count, positioningresults, spawnoptions);
  item.var_8a81ca6d73dc82f5 = 1;
  spawningentity = spawnoptions.spawningentity;

  if(isent(spawningentity) && isPlayer(spawningentity)) {
    common_item::items_additemautopickupcooldownforplayer(self, item, 300);
    params = spawnStruct();
    params.item = item;
    params.itembundlename = itembundlename;
    spawningentity callback::callback(#"player_item_drop", params);
  }

  return item;
}