/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a64520ec0df3518.gsc
*********************************************/

#using script_3a9d7a7cfee99885;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;

#namespace namespace_9910e39f8dc692d0;

function private autoexec main() {
  utility::registersharedfunc(#"loot", #"hash_38773b70c1236b0d", &function_2fd6b9d38d4f696c);
  utility::registersharedfunc(#"loot", #"hash_533a821691e2894a", &function_da2d5e65031c17bb);
  utility::registersharedfunc(#"loot", #"hash_c185c6807d510ac7", &function_fa7abe9e4f8b1a0c);
  callback::add(#"hash_8daeabb90e45c6bc", &function_ae2ea3477cc74feb);
  callback::add(#"hash_440e335c78393d75", &function_2822e92012255e51);
}

function private function_da2d5e65031c17bb(item) {
  player = self;

  if(!isDefined(player.persistentitems)) {
    player.persistentitems = [];
  }

  if(player.persistentitems[item]) {
    script::demoforcesre("Trying to give persistent item player already has. Item: \"" + item + "\"");
    return;
  }

  player.persistentitems[item] = 1;
  omnvarvalue = player getclientomnvar("ui_persistent_item_status");
  itembit = player function_598118d192d9034f(item);
  omnvarvalue += 1 << itembit;
  player setclientomnvar("ui_persistent_item_status", omnvarvalue);
}

function private function_fa7abe9e4f8b1a0c(item) {
  player = self;

  if(!isDefined(player.persistentitems) || !player.persistentitems[item]) {
    script::demoforcesre("Trying to take persistent item player doesn't have. Item: \"" + item + "\"");
    return;
  }

  player.persistentitems[item] = undefined;
  omnvarvalue = player getclientomnvar("ui_persistent_item_status");
  itembit = player function_598118d192d9034f(item);
  omnvarvalue -= 1 << itembit;
  player setclientomnvar("ui_persistent_item_status", omnvarvalue);
}

function private function_2fd6b9d38d4f696c(item) {
  player = self;

  if(!isDefined(player.persistentitems)) {
    return false;
  }

  return istrue(player.persistentitems[item]);
}

function private function_598118d192d9034f(itemname) {
  switch (itemname) {
    case #"hash_499bd626715353e3":
      return 0;
    case #"hash_4ce6dd1c9ebdc3ec":
      return 1;
  }

  script::demoforcesre("Persistent item \"" + itemname + "\" does not have a corresponding omnvar bit.");
}

function private function_ae2ea3477cc74feb(params) {
  player = self;
  amount = params.cost;

  if(player function_2fd6b9d38d4f696c("credit_card")) {
    var_6a49db2ea6c022a2 = amount * getdvarfloat(@ "hash_81e74d71f032f681", 0.1);
    player currency::add_currency_amount("cash", int(var_6a49db2ea6c022a2));
  }
}

function private function_2822e92012255e51(params) {
  player = params.player;
  itemdata = params.itemdata;

  if(itemdata.type == "persistent" && player function_2fd6b9d38d4f696c(itemdata.ref)) {
    return false;
  }

  return true;
}