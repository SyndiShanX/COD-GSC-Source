/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c7a00602fb8e464.gsc
*********************************************/

#namespace namespace_fe8733f9388310fe;

function function_257e64c6b678cf0e(var_e10a15fe8b2b59de) {
  if(!isDefined(level.br_armory_kiosk)) {
    return;
  }

  var_37a43e3e209b44cc = undefined;

  foreach(item in level.br_armory_kiosk.items) {
    if(item.cost < var_37a43e3e209b44cc.cost || !isDefined(var_37a43e3e209b44cc)) {
      if(var_e10a15fe8b2b59de && item.cost == 0) {
        continue;
      }

      var_37a43e3e209b44cc = item;
    }
  }

  return var_37a43e3e209b44cc;
}

function function_6b9b839e78816bea(entryref) {
  if(!isDefined(self)) {
    return;
  }

  foreach(item in self.items) {
    if(item.entryref == entryref) {
      return item.cost;
    }
  }
}

function function_24ecaedc04ead4df(callback) {
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "buy_menu_option_selected" || channel == "buy_menu_open") {
      self[[callback]]();
      return;
    }
  }
}

function function_41412941194cd7c9(callback) {
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "br_cancel_purchase") {
      self[[callback]]();
      return;
    }

    if(channel == "br_item_purchase" || channel == "br_loadout_purchase") {
      if(getdvarint(@ "hash_ed6e4ffa933af621", 0) == 0) {
        self[[callback]]();
        return;
      }
    }
  }
}

function function_4c013e59d38a18ec(callback, var_69340207cbad6530) {
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "br_item_purchase" || channel == "br_loadout_purchase" || channel == "br_team_revive") {
      itemdata = level.br_armory_kiosk.items[class];

      if(isDefined(var_69340207cbad6530)) {
        if(isDefined(itemdata) && itemdata.ref == var_69340207cbad6530) {
          self[[callback]]();
          return;
        }

        continue;
      }

      self[[callback]]();
      return;
    }
  }
}

function function_c4b9676fb3dc21ff(callback, var_d7fdd4b679cae28) {
  self endon(#"death");
  self endon(#"disconnect");
  itemindex = 0;

  if(isDefined(var_d7fdd4b679cae28)) {
    itemindex = level.br_armory_kiosk function_aa45744700d3e689(var_d7fdd4b679cae28);
  }

  while(true) {
    self waittill(#"luinotifyserver", channel, id);

    if(channel == "buy_menu_option_selected") {
      if(isDefined(var_d7fdd4b679cae28)) {
        if(itemindex == id) {
          self[[callback]]();
          return;
        }
      } else {
        self[[callback]]();
        return;
      }
    }

    waitframe();
  }
}

function function_baf3585c71fae0de(callback, var_69340207cbad6530) {
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "br_team_revive") {
      self[[callback]]();
      return;
    }
  }
}

function function_aa45744700d3e689(itemref) {
  if(!isDefined(self)) {
    return;
  }

  for(index = 0; index < self.items.size; index++) {
    if(self.items[index].entryref == itemref) {
      return index;
    }
  }
}