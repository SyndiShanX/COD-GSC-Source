/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\calloutmarkerping_mp.gsc
***********************************************/

#using script_194f8050b4a6d3a1;
#using script_44d041e3f6378fc4;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot;
#using scripts\mp\loot\common_item;

#namespace calloutmarkerping_mp;

function calloutmarkerping_init() {
  level.var_8281c57830f9a3e1 = spawnStruct();
  calloutmarkerping::function_a4cd27791f4eb219();
  disconnect_event_aggregator::registerondisconnecteventcallback(&calloutmarkerping::onplayerdisconnect);
  utility::registersharedfunc(#"ping", #"hash_eb55e33b8fdff10c", &calloutmarkerping_watchitemtakenfromcontainer);
  utility::registersharedfunc(#"ping", #"hash_93794a5055a44ce1", &function_a7fccce33a9049e5);
  utility::registersharedfunc(#"container", #"getindexforlootidincontainer", &loot_mp::getindexforlootidincontainer);
  utility::registersharedfunc(#"container", #"hash_d98ac69ff9f8d181", &loot_mp::getloadoutdoublebackpacklootid);
  utility::registersharedfunc(#"container", #"getlootidatcontainerindex", &loot_mp::getlootidatcontainerindex);

  if(common_item::items_isenabled()) {
    function_cde74eef5312bb55();
    callback::add(#"player_item_pickup", &function_5f8e3badae581f);
  }
}

function private function_a7fccce33a9049e5(b_allow) {
  self function_82b9ec717813e1f2(b_allow ? 1 : 0);
}

function calloutmarkerping_watchitemtakenfromcontainer(player, container, lootid) {
  if(!(isDefined(player) && isDefined(container) && isDefined(lootid))) {
    return;
  }

  player endon(#"death_or_disconnect");
  container endon(#"death");
  containerindex = undefined;
  loadoutcontents = undefined;

  while(true) {
    if(!(isDefined(container) && isDefined(container.contents))) {
      return;
    }

    if(utility::issharedfuncdefined(#"container", #"hash_eb795d8e4df5f329") && [[utility::getsharedfunc(#"container", #"hash_eb795d8e4df5f329")]](container)) {
      return;
    }

    if(!isDefined(container.opener)) {
      waitframe();
      continue;
    }

    if(!isDefined(containerindex) && utility::issharedfuncdefined(#"container", #"getindexforlootidincontainer")) {
      [containerindex, loadoutcontents] = [[utility::getsharedfunc(#"container", #"getindexforlootidincontainer")]](container, lootid);
    }

    if(!(isDefined(containerindex) && isDefined(loadoutcontents))) {
      return;
    }

    newlootid = undefined;

    if(loadoutcontents) {
      if(containerindex == 100) {
        newlootid = container.var_64df982caf48609c;
      } else if(utility::issharedfuncdefined(#"container", #"hash_d98ac69ff9f8d181")) {
        newlootid = [[utility::getsharedfunc(#"container", #"hash_d98ac69ff9f8d181")]](container, containerindex, 0);
      }

      if(!newlootid || newlootid != lootid) {
        return;
      }
    } else {
      if(containerindex == 100) {
        newlootid = container.weaponslotcontents;
      } else if(utility::issharedfuncdefined(#"container", #"getlootidatcontainerindex")) {
        newlootid = [[utility::getsharedfunc(#"container", #"getlootidatcontainerindex")]](container.opener, containerindex, container, 0);
      }

      if(!newlootid || newlootid != lootid) {
        return;
      }
    }

    waitframe();
  }
}

function function_fa511c27ff3cfada(scriptable, var_b6811878882a0b65) {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(scriptable)) {
    return false;
  }

  friendlyplayers = teams::getfriendlyplayers(player.team, 1);

  foreach(friendlyplayer in friendlyplayers) {
    if(friendlyplayer != player) {
      if(friendlyplayer function_333d9cb29c9abb4f(scriptable.index)) {
        if(isDefined(var_b6811878882a0b65)) {
          container = scriptable;
          pingindex = friendlyplayer calloutmarkerping::function_880706287a0f41fe();

          if(isDefined(pingindex)) {
            var_6675b0888e2dbc2 = friendlyplayer function_689a4266a29aac13(pingindex);

            if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(13)) {
              var_a2eae22e5e7ad112 = friendlyplayer calloutmarkerping_getEnt(pingindex);

              if(isDefined(var_a2eae22e5e7ad112) && var_a2eae22e5e7ad112.index == container.index) {
                var_21b056a7790c3d14 = friendlyplayer function_d3e0d9364e4846b8(pingindex);

                if(var_21b056a7790c3d14 == var_b6811878882a0b65) {
                  return true;
                }
              }
            }
          }

          continue;
        }

        return true;
      }
    }
  }

  return false;
}

function function_577661f056cb61e9(enemy) {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(enemy)) {
    return false;
  }

  friendlyplayers = teams::getfriendlyplayers(player.team, 1);

  foreach(friendlyplayer in friendlyplayers) {
    if(!isDefined(friendlyplayer)) {
      continue;
    }

    if(friendlyplayer == player) {
      continue;
    }

    enemyentnum = enemy getentitynumber();

    if(!(isDefined(player.var_c45b5553c36a0755) && isDefined(player.var_c45b5553c36a0755[enemyentnum]))) {
      continue;
    }

    var_85eb0bab6e5e3c26 = player.var_c45b5553c36a0755[enemyentnum];
    var_d9d46eca206bb2ad = 5000;
    var_2c4ae9d10c251733 = gettime() - var_85eb0bab6e5e3c26;
    var_27efa5d344ca5003 = var_2c4ae9d10c251733 <= var_d9d46eca206bb2ad;

    if(var_27efa5d344ca5003) {
      return true;
    }
  }

  return false;
}

function private function_36b6908e87f6c920(calloutmarkerpingitem, var_897de1cb86be2bae) {
  if(!isDefined(calloutmarkerpingitem)) {
    return;
  }

  var_a97b8d3e222e361c = getscriptbundle("calloutmarkerpingitem:" + calloutmarkerpingitem);

  if(!isDefined(var_a97b8d3e222e361c)) {
    return;
  }

  assert(isDefined(level.var_8281c57830f9a3e1.var_64ac9bfacfcb711a));
  level.var_8281c57830f9a3e1.var_64ac9bfacfcb711a[var_a97b8d3e222e361c.lootid] = var_897de1cb86be2bae;
}

function private function_cde74eef5312bb55() {
  assert(isDefined(level.var_8281c57830f9a3e1));
  level.var_8281c57830f9a3e1.var_64ac9bfacfcb711a = [];
  var_8debd17a9da7ae1 = calloutmarkerping::function_685616faafc106cd();

  if(!isDefined(var_8debd17a9da7ae1)) {
    return;
  }

  var_57910eb575beaaab = getscriptbundle("calloutmarkerpingitems:" + var_8debd17a9da7ae1.calloutmarkerpingitems);

  if(!isDefined(var_57910eb575beaaab)) {
    return;
  }

  function_36b6908e87f6c920(var_57910eb575beaaab.emptycash, 0);
  function_36b6908e87f6c920(var_57910eb575beaaab.emptygasmask, 1);
  function_36b6908e87f6c920(var_57910eb575beaaab.emptyarmor, 2);
  function_36b6908e87f6c920(var_57910eb575beaaab.emptykillstreak, 3);
  function_36b6908e87f6c920(var_57910eb575beaaab.emptyfieldupgrade, 4);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_64490dffa2c88d63, 5);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_d7031d78cc44d5a7, 5);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_2f432242e1514334, 6);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_9cc7c5e5f1f7adce, 6);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_d56e67dd45ffe1bc, 6);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_3ee503b04728444e, 6);
  function_36b6908e87f6c920(var_57910eb575beaaab.var_c51a675bb2f700ca, 6);
}

function private function_5f8e3badae581f(params) {
  player = self;
  pingindex = player calloutmarkerping::function_880706287a0f41fe();

  if(!isDefined(pingindex)) {
    return;
  }

  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(var_6675b0888e2dbc2 != function_1bf3a084cfe14025(10) && var_6675b0888e2dbc2 != function_1bf3a084cfe14025(11)) {
    return;
  }

  requestedlootid = player function_d3e0d9364e4846b8(pingindex);

  if(!isDefined(requestedlootid)) {
    return;
  }

  var_4d3d27134b272f5d = 0;
  var_37797b4f9eb89c0f = level.var_8281c57830f9a3e1.var_64ac9bfacfcb711a[requestedlootid] ?? "";

  switch (var_37797b4f9eb89c0f) {
    case 0:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_6754da5a318d7a1d" ? 1 : 0;
      break;
    case 1:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_2d7efac821edc1b" ? 1 : 0;
      break;
    case 2:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_5eca0c3c047abb55" ? 1 : 0;
      break;
    case 3:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_140b948763b4c980" ? 1 : 0;
      break;
    case 4:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_4e37a32ae2542f2d" ? 1 : 0;
      break;
    case 5:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_14c22a546ee33476" ? 1 : 0;
      break;
    case 6:
      var_4d3d27134b272f5d = params.itembundle.lootitemtype == % "hash_74fad6536b0590a0" ? 1 : 0;
      break;
    default:
      var_2534e359b97386f9 = common_item::function_6d301ac91c3cd13d(params.item);
      var_4d3d27134b272f5d = var_2534e359b97386f9 == requestedlootid ? 1 : 0;
      break;
  }

  if(var_4d3d27134b272f5d) {
    player calloutmarkerping::function_7c0ee9d4b604e6d6(pingindex);
  }
}