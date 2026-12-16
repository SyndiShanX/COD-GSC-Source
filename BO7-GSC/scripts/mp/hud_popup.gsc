/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\hud_popup.gsc
**************************************/

#namespace hud_popup;

function init() {
  level.var_60eee62ec28fb5f2 = [];
}

function function_38e88485d81d7d7(ref) {
  assert(isPlayer(self));
  popupid = function_87babd196b8f69(ref);

  if(!isDefined(popupid) || popupid < 0) {
    assertmsg("<dev string:x24>" + ref + "<dev string:x46>" + getxhashsourcename(function_6a48f158c17a3dfb()));
    return;
  }

  self setclientomnvar("ui_player_popup_id", popupid);
  self.lastpopuptime = gettime();
  self.var_19f4eef76dc6a979 = ref;

  debugpopup(popupid);
}

function function_7a2062cf8e49c4b8(ref) {
  assert(isPlayer(self));

  if(isDefined(ref)) {
    popupid = function_87babd196b8f69(ref);

    if(self getclientomnvar("ui_player_popup_id") != popupid) {
      return;
    }
  }

  self setclientomnvar("ui_player_popup_id", -1);

  if(getdvarint(@ "hash_e2743b22a86111f", 1) == 1) {
    level notify(#"hash_5773bb02fcc1cf7e");
  }
}

function function_87babd196b8f69(popupref) {
  id = level.var_60eee62ec28fb5f2[popupref];

  if(!isDefined(id)) {
    var_e9b77090b1e0e14 = getscriptbundle(function_6a48f158c17a3dfb());
    var_71e8437714e884f5 = hashcat(%"hash_52d02d21c2da3502", popupref);
    id = undefined;

    for(index = 0; index < var_e9b77090b1e0e14.entries.size; index++) {
      entrystruct = var_e9b77090b1e0e14.entries[index];

      if(entrystruct.entry == var_71e8437714e884f5) {
        id = index;
        break;
      }
    }

    level.var_60eee62ec28fb5f2[popupref] = id;
  }

  return id;
}

function function_372e68a1d0e98eec(rownum) {
  var_e9b77090b1e0e14 = getscriptbundle(function_6a48f158c17a3dfb());
  var_fceeda4d076fd857 = var_e9b77090b1e0e14.entries[rownum].entry;

  if(!isDefined(var_fceeda4d076fd857)) {
    return;
  }

  var_bdbbe1d9105a8b9c = getscriptbundle(var_fceeda4d076fd857);
  return var_bdbbe1d9105a8b9c;
}

function function_6a48f158c17a3dfb() {
  name = getDvar(@ "hash_db7ab5886366dcda");

  if(!isDefined(name) || name == "") {
    name = level.projectbundle.var_5d0facd5662c7cf8;
  } else {
    name = getxhashasset(name);
  }

  return name;
}

function function_5d44b1d5d0f75c3f(popuptitle, popupdesc, popuptier, popupindex) {
  level endon(#"game_ended");
  level notify(#"hash_5773bb02fcc1cf7e");
  level endon(#"hash_5773bb02fcc1cf7e");
  var_1b9e17510e14c3f6 = 6;
  starttime = gettime();

  while(gettime() - starttime < var_1b9e17510e14c3f6 * 1000) {
    printtoscreen2d(750, 400, popuptitle, (1, 0, 0), 3);
    printtoscreen2d(750, 475, popupdesc, (1, 0, 0), 3);
    printtoscreen2d(750, 550, popuptier, (1, 0, 0), 3);
    printtoscreen2d(850, 550, popupindex, (1, 0, 0), 3);
    waitframe();
  }
}

function debugpopup(id) {
  if(getdvarint(@ "hash_e2743b22a86111f", 0) == 0) {
    return;
  }

  if(isbot(self)) {
    return;
  }

  var_b96eb4fed655dbe8 = function_372e68a1d0e98eec(id);

  if(!isDefined(var_b96eb4fed655dbe8)) {
    return;
  }

  popuptitle = var_b96eb4fed655dbe8.name;
  popupdesc = var_b96eb4fed655dbe8.description;
  popuptier = var_b96eb4fed655dbe8.tier;
  popupindex = var_b96eb4fed655dbe8.bitindex;
  level thread function_5d44b1d5d0f75c3f(popuptitle, popupdesc, popuptier, popupindex);
}

# /