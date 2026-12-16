/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_691d79163b791604.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_49ad4836e54c2e6b;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_762e73cd6088bff;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace namespace_cbd0b0bbeaeb9c83;

function function_fbb68e9710fe5fae() {
  if(level.var_b4f5d478cf93f9a3) {
    return;
  }

  level.var_b4f5d478cf93f9a3 = {
    #var_46a4974d63c4cbbc: [], #var_9add203e4823ba3c: [], #var_c9406560d0978b30: [], #var_b2b27d3277be016e: [], #var_cfe82ed90886df00: []
  };
  function_f6a0a643baecebd4();

  level thread function_5715ac416b1aab22();
}

function function_f6a0a643baecebd4() {
  var_a7b454cfc73e4480 = 1;

  if(level.var_4e147a96a4a5740d.var_5c1eb4a56c5bc5c3) {
    foreach(entry in level.var_4e147a96a4a5740d.var_5c1eb4a56c5bc5c3) {
      var_4453e9f2aad62753 = {
        #weight: entry.weight ?? 1, #var_c93f3e77d52281f8: entry.var_c93f3e77d52281f8, #type: entry.type, #id: var_a7b454cfc73e4480
      };
      var_a7b454cfc73e4480++;

      if(var_4453e9f2aad62753.type == #"perk") {
        level.var_b4f5d478cf93f9a3.var_cfe82ed90886df00[level.var_b4f5d478cf93f9a3.var_cfe82ed90886df00.size] = var_4453e9f2aad62753;
        continue;
      }

      if(var_4453e9f2aad62753.type == #"ammo_mod") {
        level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e[level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e.size] = var_4453e9f2aad62753;
        continue;
      }

      if(var_4453e9f2aad62753.type == #"double_points") {
        level.var_b4f5d478cf93f9a3.var_c29ec973052e014 = 1;
        level thread function_3b7241377ac0c9d1();
        continue;
      }

      assertmsg("<dev string:x24>" + entry.type);
    }
  }
}

function onplayerconnect(player) {
  player function_14ecf183432df3f8();
}

function onplayerspawn(player) {
  player setclientomnvar(o "ui_clash_ops_reward_index", 0);
  player thread function_6e8e8815d3e41a1f();

  if(player && level.var_b4f5d478cf93f9a3.var_c29ec973052e014) {
    player function_94a17933f583a943();
  }
}

function private function_6e8e8815d3e41a1f() {
  self notify(#"hash_7b57b4a431762e45");
  self endon(#"hash_7b57b4a431762e45");
  self endon(#"disconnect");
  level endon(#"game_ended");
  waitframe();
  function_fbb68e9710fe5fae();

  if(!self.team) {
    return;
  }

  var_545e371a62335624 = level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[self.team];

  if(!var_545e371a62335624) {
    return;
  }

  foreach(var_a7b454cfc73e4480 in var_545e371a62335624) {
    self setclientomnvar(o "ui_clash_ops_reward_index", var_a7b454cfc73e4480);
    wait 0.15;
  }
}

function function_1abc637181e4ab6c(team, task) {
  function_fbb68e9710fe5fae();

  if(level.var_b4f5d478cf93f9a3.var_cfe82ed90886df00.size > 0) {
    function_cbee1e44520a562f(team);
  }

  if(getdvarint(@ "hash_a4f4828097164912", 0) > 0) {
    function_2006ebe2a306405b(team);
    return;
  }

  if(randomint(2) == 0) {
    function_2006ebe2a306405b(team);
    return;
  }

  function_d325653b0f8e7a2e(team);
}

function private function_cbee1e44520a562f(team) {
  reward = function_489ff95d5e68e245(team);

  if(!reward) {
    return;
  }

  function_49783098c96734fd(team, reward.id);
  function_d35b78a2202fedad(team, reward);
  teamplayers = teams::getteamdata(team, "players");

  foreach(player in teamplayers) {
    player thread function_14ecf183432df3f8();
    player thread function_443a19ef1948d1af(reward);
    player setclientomnvar(o "ui_clash_ops_reward_index", reward.id);
  }
}

function private function_d35b78a2202fedad(team, reward) {
  if(!reward.var_c93f3e77d52281f8) {
    return;
  }

  if(!isDefined(level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[team])) {
    level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[team] = [];
  }

  foreach(perkref in reward.var_c93f3e77d52281f8) {
    if(!perkref.ref) {
      continue;
    }

    if(!arraycontains(level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[team], perkref.ref)) {
      level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[team][level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[team].size] = perkref.ref;
    }
  }
}

function private function_489ff95d5e68e245(team) {
  var_87d2dde3663bf140 = level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team] ?? [];
  candidates = [];
  weights = [];

  foreach(entry in level.var_b4f5d478cf93f9a3.var_cfe82ed90886df00) {
    if(arraycontains(var_87d2dde3663bf140, entry.id)) {
      continue;
    }

    candidates[candidates.size] = entry;
    weights[weights.size] = entry.weight;
  }

  if(candidates.size == 0) {
    return;
  }

  return utility::random_weighted(candidates, weights);
}

function private function_49783098c96734fd(team, var_a7b454cfc73e4480) {
  if(!isDefined(level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team])) {
    level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team] = [];
  }

  if(!arraycontains(level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team], var_a7b454cfc73e4480)) {
    level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team][level.var_b4f5d478cf93f9a3.var_c9406560d0978b30[team].size] = var_a7b454cfc73e4480;
  }
}

function private function_a296c4c6999d0daa(player, ammomodname) {
  if(!scripted_widgets::is_active("scripted_widget_clash_ops_ammo_mod")) {
    widget = scripted_widgets::function_652736891a41e948("scripted_widget_clash_ops_ammo_mod");
    player scripted_widgets::create("scripted_widget_clash_ops_ammo_mod", widget);
    scripted_widgets::function_93b2788e05115648("scripted_widget_clash_ops_ammo_mod", ammomodname);
  }
}

function private function_432c6050ea4ba506(player) {
  if(scripted_widgets::is_active("scripted_widget_clash_ops_ammo_mod")) {
    player scripted_widgets::destroy("scripted_widget_clash_ops_ammo_mod");
  }
}

function private function_2006ebe2a306405b(team) {
  if(level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e.size == 0) {
    return;
  }

  teamplayers = teams::getteamdata(team, "players");

  foreach(player in teamplayers) {
    reward = player function_309ca534e47f95e1();

    if(!reward) {
      continue;
    }

    player function_583d187c9ac992f5(reward.id);
    ammomodname = function_d0750be6ce095434(reward);

    if(!ammomodname) {
      continue;
    }

    player thread function_5b18137d800de0a8(ammomodname);
  }
}

function private function_309ca534e47f95e1() {
  if(level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e.size == 0) {
    return;
  }

  if(!isDefined(self.var_d817f736d2ec22d7)) {
    self.var_d817f736d2ec22d7 = [];
  }

  var_87d2dde3663bf140 = self.var_d817f736d2ec22d7;
  candidates = [];
  weights = [];

  foreach(entry in level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e) {
    if(arraycontains(var_87d2dde3663bf140, entry.id)) {
      continue;
    }

    candidates[candidates.size] = entry;
    weights[weights.size] = entry.weight;
  }

  if(candidates.size == 0) {
    return;
  }

  return utility::random_weighted(candidates, weights);
}

function private function_583d187c9ac992f5(var_a7b454cfc73e4480) {
  if(!isDefined(self.var_d817f736d2ec22d7)) {
    self.var_d817f736d2ec22d7 = [];
  }

  if(!arraycontains(self.var_d817f736d2ec22d7, var_a7b454cfc73e4480)) {
    self.var_d817f736d2ec22d7[self.var_d817f736d2ec22d7.size] = var_a7b454cfc73e4480;
  }
}

function private function_d0750be6ce095434(reward) {
  assert(reward.var_c93f3e77d52281f8.size > 0, "<dev string:x6e>");
  return reward.var_c93f3e77d52281f8[0].ref;
}

function private function_443a19ef1948d1af(reward) {
  assert(reward.var_c93f3e77d52281f8.size > 0, "<dev string:xa9>");

  foreach(perkref in reward.var_c93f3e77d52281f8) {
    if(!perkref.ref) {
      continue;
    }

    perk::giveperk(perkref.ref);
  }
}

function private function_14ecf183432df3f8() {
  self notify(#"hash_eb5c1644c76c3826");
  self endon(#"hash_eb5c1644c76c3826");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"giveloadout");
    function_8552236dc6f84fc6();
  }
}

function private function_8552236dc6f84fc6() {
  var_323eaba7a9c6e678 = level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[self.team];

  if(!var_323eaba7a9c6e678) {
    return;
  }

  foreach(perkref in var_323eaba7a9c6e678) {
    perk::giveperk(perkref);
  }
}

function private function_5b18137d800de0a8(ammomodname) {
  self.var_794a92e2ff5aad24 = ammomodname;

  var_109550c79f8165b4 = getDvar(@ "hash_409d8e418d6cfa1e", "<dev string:xdc>");

  if(var_109550c79f8165b4) {
    self.var_794a92e2ff5aad24 = var_109550c79f8165b4;
  }

  thread function_f94e3f696fb048c4();
  self.var_ba1165828e9b92df = self.class;

  if(self.primaryweaponobj) {
    function_a296c4c6999d0daa(self, self.var_794a92e2ff5aad24);
    ammo_mod::add_ammo_mod_to_weapon(self.primaryweaponobj, self.var_794a92e2ff5aad24);
  }
}

function private function_f94e3f696fb048c4() {
  self notify(#"hash_f0a2dd182279e192");
  self endon(#"hash_f0a2dd182279e192");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"giveloadout");

    if(!self.var_794a92e2ff5aad24) {
      continue;
    }

    if(self.class == self.var_ba1165828e9b92df) {
      if(self.primaryweaponobj) {
        function_a296c4c6999d0daa(self, self.var_794a92e2ff5aad24);
        ammo_mod::add_ammo_mod_to_weapon(self.primaryweaponobj, self.var_794a92e2ff5aad24);
      }

      continue;
    }

    if(self.primaryweaponobj) {
      ammo_mod::function_e6267ae500506234(self.primaryweaponobj);
    }

    function_432c6050ea4ba506(self);
    self.var_794a92e2ff5aad24 = undefined;
    self.var_ba1165828e9b92df = undefined;
  }
}

function private function_d325653b0f8e7a2e(team) {
  if(!level.var_b4f5d478cf93f9a3.var_c29ec973052e014) {
    return;
  }

  level.var_b4f5d478cf93f9a3.var_46a4974d63c4cbbc[team] = 1;
  function_6022bbbbadfdef2c(team);
}

function private function_3b7241377ac0c9d1() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_974fecacc94e1b75");
    function_7f347b9e3aef49f5();
  }
}

function private function_6022bbbbadfdef2c(team) {
  teamplayers = teams::getteamdata(team, "players");

  foreach(player in teamplayers) {
    player function_95229e1ae84b0321(2);
    player setclientomnvar(o "ui_clash_ops_double_points_visible", 1);
  }

  waitframe();
  dialog::leaderdialogonplayers(#"hash_4559aac786ac3a75", teamplayers);
}

function private function_7f347b9e3aef49f5() {
  foreach(player in level.players) {
    if(player.team && level.var_b4f5d478cf93f9a3.var_46a4974d63c4cbbc[player.team] == 1) {
      player function_95229e1ae84b0321(1);
      player setclientomnvar(o "ui_clash_ops_double_points_visible", 0);
    }
  }

  level.var_b4f5d478cf93f9a3.var_46a4974d63c4cbbc = [];
}

function function_94a17933f583a943() {
  if(self.team && level.var_b4f5d478cf93f9a3.var_46a4974d63c4cbbc[self.team] == 1) {
    function_95229e1ae84b0321(2);
  }
}

function private function_95229e1ae84b0321(scalar) {
  self.point_scalar = scalar;
}

function function_5715ac416b1aab22() {
  level endon(#"game_ended");

  while(!level.var_4e147a96a4a5740d) {
    waitframe();
  }

  function_fbb68e9710fe5fae();

  while(!level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e) {
    waitframe();
  }

  foreach(i, reward in level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e) {
    if(!reward.var_c93f3e77d52281f8.size) {
      continue;
    }

    ammomodname = function_d0750be6ce095434(reward);

    if(!ammomodname) {
      continue;
    }

    devgui::function_cd4e263c1f3018ae("<dev string:xdd>" + ammomodname, "<dev string:x102>" + i, &function_866bd978125f6b96, 0, i);
  }

  logstring("<dev string:x11d>");
}

function function_866bd978125f6b96(params) {
  index = int(params[0]);

  if(!level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e) {
    return;
  }

  if(index < 0 || index >= level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e.size) {
    return;
  }

  reward = level.var_b4f5d478cf93f9a3.var_b2b27d3277be016e[index];

  if(!reward.var_c93f3e77d52281f8.size) {
    return;
  }

  ammomodname = function_d0750be6ce095434(reward);

  if(!ammomodname) {
    return;
  }

  host = gamelogic_mp::gethostplayer();

  if(host) {
    host function_5b18137d800de0a8(ammomodname);
  }
}

# /