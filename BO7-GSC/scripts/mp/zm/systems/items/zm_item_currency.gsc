/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\items\zm_item_currency.gsc
************************************************************/

#using scripts\mp\zm\points.gsc;
#using scripts\mp\currency.gsc;
#using script_72d1ece3cbd0884a;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_d6096a6db923f0c3;

function function_8f66f3d6c219c850() {
  common_item::function_4b30c091d3b04a25("currency");
  common_item::function_84174b793b5fe9a7("currency", #"use", &function_362e08096ba12c74);
  common_item::function_84174b793b5fe9a7("currency", #"canautouse", &function_ccd5a182b4945bd1);
  common_item::function_84174b793b5fe9a7("currency", #"hash_2d3b76ff260f2d68", &function_aecd3a675b0bc771);
  common_item::function_84174b793b5fe9a7("currency", #"database_additem", &function_563598851e75afab);

  if(getdvarint(@ "hash_1a0aac3eab65ce39", 1)) {
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("essence");
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("salvage");
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("rare_salvage");
  }
}

function function_ccd5a182b4945bd1(itembundle, item, auto_pickup, var_a0f59cb55797bb59) {
  return true;
}

function function_362e08096ba12c74(itembundle, item, autouse, var_981c264073bf1154) {
  currency_type = itembundle.subtype;
  var_9ae4a89795d931b2 = item.count;

  if(currency_type == #"essence") {
    var_9ae4a89795d931b2 = points::function_e0d2f2898ab66140(var_9ae4a89795d931b2, undefined, self);
    item.count = int(var_9ae4a89795d931b2);
  }

  if(!itembundle.var_b809e106e0052656) {
    currency::add_currency_amount(currency_type, var_9ae4a89795d931b2);
  }

  return false;
}

function function_aecd3a675b0bc771(index, itembundle, lootid, quantity, fromgroup) {
  currency_type = itembundle.subtype;
  currency::add_currency_amount(currency_type, quantity);
  return false;
}

function private function_563598851e75afab(itembundlename) {
  utility::callsharedfunc(#"hash_8a037cde6809e34c", #"hash_d0eb6ec4fdca3ecc", itembundlename);
}