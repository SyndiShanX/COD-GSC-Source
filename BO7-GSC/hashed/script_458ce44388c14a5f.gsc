/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_458ce44388c14a5f.gsc
**********************************************/

#using scripts\mp\br\gametypes\br.gsc;

#namespace ftue_inventory;

function function_3fe39e89019f53d1(callback) {
  function_65640c4fcadb01b7(callback, 0);
}

function function_5686a343a63d751b(callback) {
  function_65640c4fcadb01b7(callback, 1);
}

function function_c73aae2dec3c0746(itemindex, callback) {
  function_8a33d8e2935f2ab(itemindex, callback);
}

function function_28f17fc1944afdb(callback, itemtype) {
  function_419e7b9e14ada9c2(callback, itemtype);
}

function private function_65640c4fcadb01b7(callback, typeaction) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, action);

    if(channel == "inventory_action") {
      if(action == typeaction) {
        self[[callback]]();
        return;
      }
    }

    waitframe();
  }
}

function private function_8a33d8e2935f2ab(item, callback) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  assert(isDefined(item));

  while(true) {
    self waittill(#"luinotifyserver", channel, itemindex);

    if(channel == "inventory_select_option") {
      if(item == itemindex) {
        self[[callback]](itemindex);
        return;
      }
    }

    waitframe();
  }
}

function private function_419e7b9e14ada9c2(callback, itemtype) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, id);

    if(channel != "drop_all_items" && channel != "drop_item") {
      continue;
    }

    dropall = channel == "drop_all_items";
    itemtypedropped = br::function_3de28729170831f5(id);
    itemindexdropped = br::function_7c2313dee0222a3(id);

    if(isDefined(itemtype)) {
      if(itemtypedropped == itemtype) {
        self[[callback]](id, itemtypedropped, itemindexdropped, dropall);
      }

      return;
    }

    self[[callback]](id, itemtypedropped, itemindexdropped, dropall);
    return;
  }
}