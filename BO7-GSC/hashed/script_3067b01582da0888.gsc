/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3067b01582da0888.gsc
**********************************************/

#using script_596b87215f1ff115;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_8f31f8198faa9918;

function initialize() {
  var_6ca4f52ea9bc7c0e = spawnStruct();
  var_6ca4f52ea9bc7c0e function_2d7828803062073d();
  var_6ca4f52ea9bc7c0e thread function_666323fe609311b1();
  return var_6ca4f52ea9bc7c0e;
}

function activate() {
  var_6ca4f52ea9bc7c0e = self;

  if(var_6ca4f52ea9bc7c0e.var_a2409d4fa9f2d9f.size == 0) {
    return;
  }

  var_db073fc10ed10021 = function_9d5929151323bb1();

  if(var_db073fc10ed10021) {
    [[var_6ca4f52ea9bc7c0e.var_a2409d4fa9f2d9f[var_db073fc10ed10021]]]();
  }
}

function private function_2d7828803062073d() {
  var_6ca4f52ea9bc7c0e = self;
  var_6ca4f52ea9bc7c0e.var_a2409d4fa9f2d9f = [];
  var_6ca4f52ea9bc7c0e.var_fd1007914674580a = [];
  var_6ca4f52ea9bc7c0e function_a2452084f4561d82();
  var_6ca4f52ea9bc7c0e.var_2794610eccbfc583 = spawnStruct();
  var_6ca4f52ea9bc7c0e.var_2794610eccbfc583.dvars = [];
  var_6ca4f52ea9bc7c0e function_ff924673209679a3();
}

function private function_ff924673209679a3() {
  var_6ca4f52ea9bc7c0e = self;

  if(var_6ca4f52ea9bc7c0e.var_fd1007914674580a.size == 0) {
    return;
  }

  var_6ca4f52ea9bc7c0e function_ece79bae95c4fe3("low_gravity", &function_2e46f50cd7ecd3df);
  var_6ca4f52ea9bc7c0e function_ece79bae95c4fe3("xray_vision", &function_7649a4c60991dcb3);
  var_6ca4f52ea9bc7c0e function_ece79bae95c4fe3("rain_supply", &function_9cae8243a0ce6d06);
}

function private function_a2452084f4561d82() {
  var_6ca4f52ea9bc7c0e = self;
  var_c62c798165a78e0a = getDvar(@ "hash_e04bd1a5b246364c", "");

  if(var_c62c798165a78e0a == "") {
    return;
  }

  var_aae127861890298b = strtok(var_c62c798165a78e0a, " ");
  assert(!int(var_aae127861890298b[0]), "<dev string:x24>");

  for(i = 0; i < var_aae127861890298b.size; i++) {
    Anomaly = spawnStruct();

    if(!int(var_aae127861890298b[i])) {
      Anomaly.ref = var_aae127861890298b[i];

      for(j = i + 1; j < var_aae127861890298b.size && int(var_aae127861890298b[j]); j++) {}

      if(j == i + 1) {
        Anomaly.weight = 1;
      } else {
        Anomaly.weight = int(var_aae127861890298b[j - 1]);
      }
    }

    if(!isDefined(var_6ca4f52ea9bc7c0e.var_fd1007914674580a)) {
      var_6ca4f52ea9bc7c0e.var_fd1007914674580a = [];
    }

    var_6ca4f52ea9bc7c0e.var_fd1007914674580a[var_6ca4f52ea9bc7c0e.var_fd1007914674580a.size] = Anomaly;
    i = j;
  }
}

function private function_ece79bae95c4fe3(var_fd4e82df8b49d548, callbackfunc) {
  var_6ca4f52ea9bc7c0e = self;

  if(!var_6ca4f52ea9bc7c0e function_1a891bc59ab3c58a(var_fd4e82df8b49d548)) {
    return;
  }

  var_6ca4f52ea9bc7c0e.var_a2409d4fa9f2d9f[var_fd4e82df8b49d548] = callbackfunc;
}

function private function_1a891bc59ab3c58a(var_fd4e82df8b49d548) {
  var_6ca4f52ea9bc7c0e = self;
  var_ca96ab6bd77f4236 = var_6ca4f52ea9bc7c0e.var_fd1007914674580a;

  foreach(Anomaly in var_ca96ab6bd77f4236) {
    if(var_fd4e82df8b49d548 == Anomaly.ref) {
      return true;
    }
  }

  return false;
}

function private function_9d5929151323bb1() {
  var_6ca4f52ea9bc7c0e = self;
  var_ca96ab6bd77f4236 = var_6ca4f52ea9bc7c0e.var_fd1007914674580a;
  totalweight = 0;

  foreach(Anomaly in var_ca96ab6bd77f4236) {
    totalweight += Anomaly.weight;
  }

  DRAW = randomintrange(1, totalweight + 1);
  var_997c5473c239c6e4 = 0;

  foreach(var_146d868b1030df5a in var_ca96ab6bd77f4236) {
    var_997c5473c239c6e4 += var_146d868b1030df5a.weight;

    if(DRAW <= var_997c5473c239c6e4) {
      return var_146d868b1030df5a.ref;
    }
  }
}

function private function_401d9a43dae6df16(dvar, value) {
  var_6ca4f52ea9bc7c0e = self;
  var_6ca4f52ea9bc7c0e.var_2794610eccbfc583.dvars[dvar] = getDvar(dvar);
  setDvar(dvar, value);
}

function private function_666323fe609311b1() {
  var_6ca4f52ea9bc7c0e = self;
  level utility::waittill_any("game_ended");
  var_6ca4f52ea9bc7c0e function_bea826599b979f21();
}

function private function_bea826599b979f21() {
  var_6ca4f52ea9bc7c0e = self;
  var_13e5df43c6e2d965 = getarraykeys(var_6ca4f52ea9bc7c0e.var_2794610eccbfc583.dvars);

  foreach(var_4b703dc5022c0e74 in var_13e5df43c6e2d965) {
    setDvar(var_4b703dc5022c0e74, var_6ca4f52ea9bc7c0e.var_2794610eccbfc583.dvars[var_4b703dc5022c0e74]);
  }
}

function private function_2e46f50cd7ecd3df() {
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "bg_bristotallynormal", 1);
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_2f4cf62df1af9a6", 300);
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_622ac697efdc8f3c", 80);
}

function private function_7649a4c60991dcb3() {
  level callback::add(#"player_spawned", &function_c75f72bd7616911f);
}

function private function_c75f72bd7616911f(_) {
  var_b95dda7c418eb569 = self;
  var_b95dda7c418eb569.var_e82835bccfbadc6d = outline::outlineenableforteam(var_b95dda7c418eb569, team_utility::getotherteam(var_b95dda7c418eb569.team), "outlinefill_enemy_hvt", "level_script", undefined, 1);
}

function private function_9cae8243a0ce6d06() {
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_99ab5e32f1bac075", 10);
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_99ce4832f1e0d7cb", 15);
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_5da4779f362067b4", 10);
  level.var_3d7090888426b83a function_401d9a43dae6df16(@ "hash_5dc7659f364687d6", 11);
}