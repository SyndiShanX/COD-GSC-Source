/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_470e026708163cc1.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;

#namespace namespace_4ac629b285195f94;

function private function_34508268ba15bd61() {
  var_f3e1631308b945cb = [];
  var_2c047315f43f8575 = common_inventory_groups::function_896ed3217a875f7d()[0];
  var_4375d83555c8dd6f = common_inventory_groups::function_c27ac785b5373b73()[0];
  function_672844bdc4a12897(var_f3e1631308b945cb, var_2c047315f43f8575, 2);
  function_672844bdc4a12897(var_f3e1631308b945cb, var_4375d83555c8dd6f, 1);
  level.var_e953ca10fcae0350.var_f3e1631308b945cb = var_f3e1631308b945cb;
}

function private function_672844bdc4a12897(var_f3e1631308b945cb, inventorygroupbundle, var_2af20c725b6b8724) {
  for(i = 0; i < inventorygroupbundle.buttonrows.size; i++) {
    for(j = 0; j < inventorygroupbundle.buttonrows[i].buttoncolumns.size; j++) {
      var_54cea1576182a681 = getscriptbundle(inventorygroupbundle.buttonrows[i].buttoncolumns[j].buttondef);

      if(var_54cea1576182a681.var_fb3973fed48150fd) {
        var_f3e1631308b945cb[var_54cea1576182a681.var_fb3973fed48150fd] = {
          #groupid: var_2af20c725b6b8724, #column: j, #row: i
        };
      }
    }
  }
}

function function_6ed0777d84d35de2(notification, pingdata) {
  if(!level.var_e953ca10fcae0350.var_f3e1631308b945cb) {
    function_34508268ba15bd61();
  }

  if(!isDefined(self.var_a1f0c0ad7a52ca29)) {
    self.var_a1f0c0ad7a52ca29 = [];
  }

  time = gettime();

  if(self.var_a1f0c0ad7a52ca29[pingdata] && time - self.var_a1f0c0ad7a52ca29[pingdata] < 1000) {
    function_cca2c2aaf5ee93f8("<dev string:x24>" + pingdata);

    return;
  }

  self.var_a1f0c0ad7a52ca29[pingdata] = time;

  if(self.var_a1f0c0ad7a52ca29.size > 50) {
    self.var_a1f0c0ad7a52ca29 = [];
    self.var_a1f0c0ad7a52ca29[pingdata] = time;
    assertmsg("<dev string:x5c>");
  }

  var_8d38a8fab7d59bd1 = calloutmarkerping::function_b4611f55ab7cb258(pingdata);
  lootid = var_8d38a8fab7d59bd1.lootid;
  lootidtype = loot::function_52cf8374c44a4ff5(lootid);

  function_cca2c2aaf5ee93f8("<dev string:x99>" + lootid + "<dev string:xa9>" + lootidtype);

  if(lootidtype == #"calloutmarkerpingitem") {
    ref = loot::function_f54ecb89dfab8e8c(lootid);
    var_518e177c013651bf = level.var_e953ca10fcae0350.var_f3e1631308b945cb[hashcat(%"calloutmarkerpingitem:", ref)];
  } else {
    bundle = common_item::function_b202b16941992cca(lootid);
    typestring = common_item::function_16e8c106491eeaca(bundle);
    var_518e177c013651bf = function_221f160b9ad99a97(bundle, typestring == #"ammo");
  }

  if(!var_518e177c013651bf) {
    return;
  }

  funcs = common_inventory_groups::function_987405ff5ee23e99(var_518e177c013651bf.groupid);
  [inventorygroup] = self[[funcs.var_65a6f7922d118cdd]]();
  var_7984dc94e63993c1 = 0;

  if(lootidtype == #"calloutmarkerpingitem") {
    var_7984dc94e63993c1 = common_inventory_groups::function_1cc3abea66bf8801(inventorygroup, var_518e177c013651bf.row, var_518e177c013651bf.column);
  }

  slotindex = common_inventory_groups::function_7539b7a73a2ba0b2(inventorygroup, var_518e177c013651bf.row, var_518e177c013651bf.column);
  aliveteammembers = teams::getteamdata(self.team, "alivePlayers");

  foreach(player in aliveteammembers) {
    if(!isbot(player)) {
      continue;
    }

    item = player common_inventory_groups::function_b340fb55e3a33389(var_518e177c013651bf.groupid, slotindex);

    if(item) {
      player thread function_401e8fd47607f730(self, var_518e177c013651bf.row, var_518e177c013651bf.column, var_518e177c013651bf.groupid, slotindex, var_7984dc94e63993c1);
    }
  }
}

function private function_401e8fd47607f730(player, row, column, groupid, slotindex, var_7984dc94e63993c1) {
  self notify(#"hash_9fa6ad3b7466442a");
  self endon(#"hash_9fa6ad3b7466442a");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  player endon(#"death_or_disconnect");
  waittime = 0;

  while(waittime < level.var_d4909c0acc55763c.var_cd50d147e77bcf3a && distancesquared(self.origin, player.origin) > 4000000) {
    wait 1;
    waittime += 1;
  }

  if(waittime >= level.var_d4909c0acc55763c.var_cd50d147e77bcf3a) {
    return;
  }

  item = common_inventory_groups::function_b340fb55e3a33389(groupid, slotindex);

  if(!item) {
    return;
  }

  dropall = var_7984dc94e63993c1;
  common_inventory_groups::function_d1ad55b9507ab500(row, column, groupid, undefined, undefined, 0, dropall, undefined);

  function_cca2c2aaf5ee93f8("<dev string:xb2>" + groupid + "<dev string:xce>" + row + "<dev string:xd6>" + column + "<dev string:xd9>");

  thread function_de5b4ed8eb6d8e8c(item, var_7984dc94e63993c1);
}

function private function_221f160b9ad99a97(itembundle, isammo) {
  if(!level.inventorygroups) {
    return;
  }

  itembundlename = common_item::function_e044c3e813daec3a(itembundle);

  foreach(groupid, funcs in level.inventorygroups) {
    if(!funcs.getfunc || !funcs.var_65a6f7922d118cdd || !common_inventory_groups::function_bdd40ff62071d8a0(groupid)) {
      continue;
    }

    [groupbundle] = self[[funcs.var_65a6f7922d118cdd]]();

    if(!groupbundle.buttonrows) {
      continue;
    }

    for(i = 0; i < groupbundle.buttonrows.size; i++) {
      row = groupbundle.buttonrows[i];

      for(j = 0; j < row.buttoncolumns.size; j++) {
        if(isammo) {
          buttondefinition = common_inventory_groups::function_62e8f7d021e6a61e(groupbundle, i, j);

          if(buttondefinition.alloweditems.size == 0) {
            continue;
          }

          foreach(alloweditem in buttondefinition.alloweditems) {
            if(alloweditem.itemspawnentry == itembundlename) {
              return {
                #groupid: groupid, #column: j, #row: i
              };
            }
          }

          continue;
        }

        item = self[[funcs.getfunc]](i, j, 0, 0);

        if(item.type == itembundle.scriptable) {
          return {
            #groupid: groupid, #column: j, #row: i
          };
        }
      }
    }
  }
}

function private function_de5b4ed8eb6d8e8c(item, var_7984dc94e63993c1) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 0.1;
  assert(item, "<dev string:xdb>");
  scriptables = getentitylessscriptablearray(undefined, undefined, self.origin, 200);

  foreach(scriptable in scriptables) {
    if(!scriptable.var_856a1dbbb3cb703a[self.clientid] || scriptable.var_e482e9944664434f[self.clientid]) {
      continue;
    }

    var_abf1ad4a2574e27 = scriptable.weaponobj == item.weaponobj;
    var_fb5711759a255757 = getxhashasset(scriptable.type) == item.type;
    var_8a51758bebe995b7 = scriptable.additionaldata.scriptable == item.type;
    var_6b62c8977e68fce6 = var_7984dc94e63993c1 && common_item::function_9621774ab5ce6f82(getxhashasset(scriptable.type)) == #"currency";

    if(var_abf1ad4a2574e27 || var_fb5711759a255757 || var_8a51758bebe995b7 || var_6b62c8977e68fce6) {
      function_41d6d1410aaed76d(scriptable);
      function_1ba11faaf229be32(scriptable);
      break;
    }
  }
}

function private function_41d6d1410aaed76d(scriptable) {
  calloutmarkerping::function_920a63c06abdefe8(scriptable getscriptableindex());

  if(!isDefined(scriptable.var_e482e9944664434f)) {
    scriptable.var_e482e9944664434f = [];
  }

  scriptable.var_e482e9944664434f[self.clientid] = 1;
}

function private function_1ba11faaf229be32(scriptable) {
  aliveteammembers = teams::getteamdata(self.team, "alivePlayers");

  foreach(player in aliveteammembers) {
    if(!isbot(player)) {
      continue;
    }

    player function_411f848e28406810(scriptable);
  }
}

function private function_cca2c2aaf5ee93f8(msg) {
  if(getdvarint(@ "hash_293e4a465f6fa5ea", 0) == 1) {
    iprintln(msg);
  }
}

# /