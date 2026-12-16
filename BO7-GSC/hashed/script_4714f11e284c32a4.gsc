/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4714f11e284c32a4.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\damage;

#namespace namespace_dba99780c141b678;

function init() {
  if(isDefined(level.var_6b629607b76c0354)) {
    level.var_6b629607b76c0354.var_e919bed0c1d0ed1b = self;
    return;
  }

  var_a1cdafdd3e663768 = {
    #var_3e9991a985d1c362: 0, #var_cb8b825ba439ab64: undefined, #var_3857c5270d63c9f3: undefined, #var_92a40ac5f271567b: 1, #var_356de6feacad01a5: 0.25, #var_c6243ec0d08c3d06: 1, #var_fd259abce3ad9187: 1, #var_89a6b9f8f7eb226d: 0, #var_46fa04ee5128915c: 0, #var_2244b0b58f132d60: undefined, #var_2c636187351a0692: 0, #var_3569026c514f16e4: 0, #var_42b8877cd18925e2: getdvarint(@ "hash_98a42413c244d436", 50), #var_c5f3db68d5c004f5: getdvarint(@ "hash_93b0bd2683ecc949", 200), #var_18e2dd7ef7a7573a: getdvarfloat(@ "hash_20955b1d807aac52", 0.083), #var_94dbca106b44b354: getdvarfloat(@ "hash_4b292171210e51e8", 3), #var_786f877946506ca8: getdvarfloat(@ "hash_130baf900490578c", 1), #var_ce34a824babdb06f: getdvarfloat(@ "hash_b526fca5b1a06e73", 6), #var_f13930fcf48fafc4: getdvarfloat(@ "hash_f6e2e7b54dfe04db", 87.75), #var_1607b7a6b428ada: getdvarfloat(@ "hash_d6b839c295ee47ce", 2), #var_64bf2bd1792ae381: getdvarint(@ "hash_bf0df9a10fa6889d", 700), #var_b8e14f53324dd439: getdvarint(@ "hash_28d81f00132add4d", 1), #var_6fa394937ac3d679: getdvarfloat(@ "hash_9b4c8afc77c59405", 10), #var_e5ea8b10a2ff7c9b: getdvarint(@ "hash_aa03ae886fda891f", 50), #var_dea2bef07bc41277: getdvarfloat(@ "hash_36450455c0281299", 0.5), #var_e944fda6f8663bca: getdvarfloat(@ "hash_5f5033fe5084ff4c", 0.55), #var_6c0ed12be32db1d2: getdvarint(@ "hash_b5f72b4d95e7d6b0", 300), #var_39760dce39fe4565: getdvarfloat(@ "hash_d3c4c4e55211809", 0.2), #var_70bbf852ea79c4ba: getdvarfloat(@ "hash_17decbe3b3945c7e", 2), #var_dcb9a05d87784b54: getdvarfloat(@ "hash_675d85825b35f26b", 12), #var_27c6e69ad666a936: getdvarint(@ "hash_faa9907245c20da9", 500)
  };
  var_73d54cee936bca53 = structcopy(var_a1cdafdd3e663768);
  var_73d54cee936bca53.var_70bbf852ea79c4ba = 1;
  var_73d54cee936bca53.var_46fa04ee5128915c = 1;
  var_73d54cee936bca53.var_6fa394937ac3d679 = 0.25;
  var_73d54cee936bca53.var_e5ea8b10a2ff7c9b = 200;
  var_73d54cee936bca53.var_39760dce39fe4565 = 0.1;
  var_73d54cee936bca53.var_92a40ac5f271567b = 0;
  var_323ccf63e606e935 = structcopy(var_73d54cee936bca53);
  var_323ccf63e606e935.var_70bbf852ea79c4ba = 3;
  var_323ccf63e606e935.var_3569026c514f16e4 = 0.25;
  level.var_6b629607b76c0354 = {
    #var_d44d63a0f39f895b: 1, #var_f5045aacb14d2759: [], #var_14e941a1916ec460: [], #var_2d736a4ffcec10a5: 0, #var_53dfdf1ad5f2507b: [0, 180, 90, 270], #var_be4be925c9393153: 0, #var_e7bba9ac1cad0e49: ["sat_zm_virgil_ice_wall_01", "sat_zm_virgil_ice_wall_02", "sat_zm_virgil_ice_wall_03"], #var_d8eb406e5e729bb0: var_323ccf63e606e935, #var_75b30d1f7fcc45c0: var_73d54cee936bca53, #default_settings: var_a1cdafdd3e663768, #var_26de9e18e02981cc: getdvarfloat(@ "hash_9ee7699bab79ba07", 2.5), #var_ab36bebeec5276c8: getdvarint(@ "hash_61f332f9eedafc2c", 200), #var_a38ec8288702c551: getdvarint(@ "hash_b314dc4586ec1b39", 150), #var_a4bfb3046615ed0d: getdvarint(@ "hash_7ff9b84289649525", 50), #var_69396a4956869729: getdvarint(@ "hash_f3b603873978d8e1", 100), #var_b8967d8168f7e319: getdvarint(@ "hash_9397760462a524c1", 300), #var_b8736f8168d17c97: getdvarint(@ "hash_93ba880462cb940f", 100), #var_686301a6f7f9254: getdvarint(@ "hash_d84553c80013b0fc", 500), #var_67de785da681acb3: [], #var_dc454d2a3d827864: [], #var_d35fb13c741c6e08: [], #var_2e281a6a7fca038f: [], #var_e919bed0c1d0ed1b: self
  };
  utility::add_fx("block_shot_impact", "vfx_core_explo_shared_debris_impact_ice");
  utility::add_fx("block_fire_impact", "vfx_t10_gameplay_zm_weapons_perk_burnination_lvl1_fire_zmb_torso_burst_ch_1");
  level callback::add(#"player_death", &function_8bf5f2a33d9c8108);
  level callback::add(#"player_connect", &function_8bf5f2a33d9c8108);
  level callback::add(#"hash_8a9074faaf7b732f", &function_8bf5f2a33d9c8108);
  level callback::add(#"player_spawned", &function_8bf5f2a33d9c8108);

  level thread function_c274b627f00bf402();
}

function cleanup() {
  level callback::remove(#"player_death", &function_8bf5f2a33d9c8108);
  level callback::remove(#"player_connect", &function_8bf5f2a33d9c8108);
  level callback::remove(#"hash_8a9074faaf7b732f", &function_8bf5f2a33d9c8108);
  level callback::remove(#"player_spawned", &function_8bf5f2a33d9c8108);
}

function function_a0cc966f5ca655d9(var_f7be40f8876789b7 = [], var_b1599c2ce340f209 = [], var_4794612351bf0a27) {
  function_29bcee93790bc1e2();
  level.var_6b629607b76c0354.default_settings.var_3857c5270d63c9f3 = var_4794612351bf0a27;

  foreach(var_a2a23d56975c4221 in var_f7be40f8876789b7) {
    if(var_a2a23d56975c4221.var_19811f99ced2d20a == "0") {
      continue;
    }

    var_5a80a1ad6341fffd = function_91fd7afce74113fd(var_a2a23d56975c4221);

    if(var_5a80a1ad6341fffd.size > 0) {
      function_c6def4868737a7e8(var_5a80a1ad6341fffd);
    }
  }

  var_185621e530107f74 = [];

  foreach(var_edeaa23ba57656a0 in var_b1599c2ce340f209) {
    if(var_a2a23d56975c4221.var_19811f99ced2d20a == "0") {
      continue;
    }

    var_5a80a1ad6341fffd = function_91fd7afce74113fd(var_edeaa23ba57656a0, 1);
    var_9ccd0caf40573546 = function_9e6cbb9351c6ff95(var_5a80a1ad6341fffd);

    if(var_edeaa23ba57656a0.id) {
      var_9ccd0caf40573546.var_53e6b85630695f9f = int(var_edeaa23ba57656a0.id);
    }

    if(var_edeaa23ba57656a0.row) {
      var_9ccd0caf40573546.row = int(var_edeaa23ba57656a0.row);
    }

    if(var_185621e530107f74[var_edeaa23ba57656a0.script_noteworthy]) {
      var_185621e530107f74[var_edeaa23ba57656a0.script_noteworthy][var_185621e530107f74[var_edeaa23ba57656a0.script_noteworthy].size] = var_9ccd0caf40573546;
      continue;
    }

    var_185621e530107f74[var_edeaa23ba57656a0.script_noteworthy] = [var_9ccd0caf40573546];
  }

  foreach(var_6a445bd75214dff1 in var_185621e530107f74) {
    function_1e38b2becb0945c7(var_6a445bd75214dff1);
  }
}

function function_f5d5ec8b4b8a5e33() {
  return level.var_6b629607b76c0354.default_settings;
}

function function_60dcd9cbe1cf2d4a() {
  return level.var_6b629607b76c0354.var_75b30d1f7fcc45c0;
}

function function_c3c3e337d84f7dd6() {
  return level.var_6b629607b76c0354.var_d8eb406e5e729bb0;
}

function function_91fd7afce74113fd(var_a2a23d56975c4221, var_99a3a12bf1777527 = 0) {
  var_5a80a1ad6341fffd = [{
    #angles: var_a2a23d56975c4221.angles, #origin: var_a2a23d56975c4221.origin
  }];
  target = var_a2a23d56975c4221.target;
  var_edfc16f35671d27 = var_a2a23d56975c4221.origin;

  if(var_a2a23d56975c4221.script_noteworthy == "row") {
    var_1f92bfcadb068b72 = utility::getStruct(target, "targetname");
    return function_4b6775145d747b2b(var_a2a23d56975c4221.origin, var_1f92bfcadb068b72.origin, var_a2a23d56975c4221.angles);
  }

  while(isDefined(target)) {
    var_1f92bfcadb068b72 = utility::getStruct(target, "targetname");
    var_34022af2040f6ec3 = var_1f92bfcadb068b72.origin;

    if(var_1f92bfcadb068b72.script_noteworthy != "exact" && !var_99a3a12bf1777527) {
      var_4210be4b325a03a9 = vectorNormalize(var_1f92bfcadb068b72.origin - var_edfc16f35671d27);
      var_70fd8cefd51d9640 = var_edfc16f35671d27 + var_4210be4b325a03a9 * 97.5;
      var_34022af2040f6ec3 = var_70fd8cefd51d9640;
    }

    var_ce3b807ce5cda57c = {
      #half: var_1f92bfcadb068b72.half, #angles: var_1f92bfcadb068b72.angles, #origin: var_34022af2040f6ec3
    };
    var_5a80a1ad6341fffd[var_5a80a1ad6341fffd.size] = var_ce3b807ce5cda57c;
    target = var_1f92bfcadb068b72.target;
    var_edfc16f35671d27 = var_34022af2040f6ec3;
  }

  return var_5a80a1ad6341fffd;
}

function function_3d5e42923a9d0965(var_4bba1e3708bd91ae, var_4bba1d3708bd8f7b) {
  if(var_4bba1e3708bd91ae.row <= var_4bba1d3708bd8f7b.row) {
    return true;
  }

  return false;
}

function function_26253d69242f4e39(var_c966dfa59ee621ab, var_38b5591a0252281a = undefined) {
  if(!isDefined(var_38b5591a0252281a)) {
    var_38b5591a0252281a = level.var_6b629607b76c0354.var_75b30d1f7fcc45c0;
  }

  var_28749e2fd4d0feb7 = 1;
  var_22e034095f18f466 = 0;

  if(var_c966dfa59ee621ab) {
    var_ac5f632d63fc563d = arraysort(var_c966dfa59ee621ab.var_2e281a6a7fca038f, undefined, &function_3d5e42923a9d0965);
    var_c208d7a14518756c = 1;

    for(i = 0; i < var_ac5f632d63fc563d.size; i++) {
      var_e5273f3195ab15a4 = var_ac5f632d63fc563d[i];

      if(var_e5273f3195ab15a4.row != var_c208d7a14518756c) {
        var_c208d7a14518756c++;
        var_22e034095f18f466++;
      }

      if(var_22e034095f18f466 == var_28749e2fd4d0feb7) {
        wait 0.5;
        var_22e034095f18f466 = 0;
      }

      level thread function_bcab9254cb785902(var_e5273f3195ab15a4, var_38b5591a0252281a);
    }
  }
}

function function_efe887b9ff2ba515(var_c966dfa59ee621ab, var_38b5591a0252281a = undefined) {
  if(!isDefined(var_38b5591a0252281a)) {
    var_38b5591a0252281a = level.var_6b629607b76c0354.var_d8eb406e5e729bb0;
  }

  for(i = 0; i < var_c966dfa59ee621ab.var_2e281a6a7fca038f.size; i++) {
    var_e5273f3195ab15a4 = var_c966dfa59ee621ab.var_2e281a6a7fca038f[i];
    level thread function_bcab9254cb785902(var_e5273f3195ab15a4, var_38b5591a0252281a);
  }
}

function function_69abb74070b91d7d(start_position, end_position, var_a5b44574fcd91d8c = 0, var_56094c16ef8ed1d5 = 0.1, var_38b5591a0252281a = undefined, var_54413c5c8490fa93 = undefined) {
  if(!isDefined(var_38b5591a0252281a)) {
    var_38b5591a0252281a = level.var_6b629607b76c0354.var_75b30d1f7fcc45c0;
  }

  var_d722011cf54d3d5b = start_position;
  var_4210be4b325a03a9 = vectorNormalize(end_position - start_position);
  var_19fa6ba6284ab168 = distance2d(start_position, end_position);
  var_e42f0b17a95a6ac9 = int(var_19fa6ba6284ab168 / 97.5) + 1;
  var_d722011cf54d3d5b += var_a5b44574fcd91d8c * var_4210be4b325a03a9;

  if(var_54413c5c8490fa93) {
    var_e42f0b17a95a6ac9 = minint(var_54413c5c8490fa93, var_e42f0b17a95a6ac9);
  }

  while(var_e42f0b17a95a6ac9 > 0) {
    var_a3ed71111ddc1c45 = function_77d21320ab4c5981(var_d722011cf54d3d5b, 1, 1);

    if(var_a3ed71111ddc1c45) {
      var_1b9a27890d2ec342 = function_9e6cbb9351c6ff95([var_a3ed71111ddc1c45]);
      level thread function_bcab9254cb785902(var_1b9a27890d2ec342, var_38b5591a0252281a);
      var_d722011cf54d3d5b = (var_d722011cf54d3d5b[0], var_d722011cf54d3d5b[1], var_a3ed71111ddc1c45.origin[2]);
    }

    wait var_56094c16ef8ed1d5;
    var_e42f0b17a95a6ac9--;
    var_d722011cf54d3d5b += var_4210be4b325a03a9 * 97.5;
  }
}

function function_7d4b00914399a657(var_53e6b85630695f9f) {
  var_1fabe749a98b5213 = [];

  foreach(var_c966dfa59ee621ab in level.var_6b629607b76c0354.var_d35fb13c741c6e08) {
    if(var_53e6b85630695f9f == var_c966dfa59ee621ab.var_53e6b85630695f9f) {
      var_1fabe749a98b5213[var_1fabe749a98b5213.size] = var_c966dfa59ee621ab;
    }
  }

  return var_1fabe749a98b5213;
}

function function_52ec97b5c13f811() {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");

  if(level.var_6b629607b76c0354.var_67de785da681acb3.size == 0) {
    return;
  }

  var_7c1da25fd1368572 = undefined;
  var_1e55648c5615b4f4 = undefined;
  var_2916ca757530c7d1 = 0;

  foreach(var_240864092b915b8e in level.var_6b629607b76c0354.var_67de785da681acb3) {
    var_9ccd0caf40573546 = level.var_6b629607b76c0354.var_2e281a6a7fca038f[var_240864092b915b8e];

    foreach(player in utility::get_alive_players(0)) {
      if(isalive(player)) {
        distance = distance2d(player.origin, var_9ccd0caf40573546.var_94a00c357c1e5bf6);

        if(distance < level.var_6b629607b76c0354.var_b8736f8168d17c97 || distance > level.var_6b629607b76c0354.var_b8967d8168f7e319) {
          var_11b6924dbc20b559 = 0;
          continue;
        } else {
          var_daa955862ccdcf37 = abs(distance - level.var_6b629607b76c0354.var_686301a6f7f9254);
          var_9c08969390e9efd6 = level.var_6b629607b76c0354.var_b8967d8168f7e319 - level.var_6b629607b76c0354.var_686301a6f7f9254;
          var_1a1fa79634108ff6 = clamp(math::lerp_fraction(var_9c08969390e9efd6, 0, var_daa955862ccdcf37), 0, 1);
          var_11b6924dbc20b559 = math::lerp(0, level.var_6b629607b76c0354.var_69396a4956869729, var_1a1fa79634108ff6);
        }

        var_45b28e1331516967 = 0;
        var_4210be4b325a03a9 = vectorNormalize(var_9ccd0caf40573546.var_94a00c357c1e5bf6 - player.origin);
        dot_product = vectordot(anglesToForward(player.angles), var_4210be4b325a03a9);
        var_610ba7f255dea1ed = level.var_6b629607b76c0354.var_a4bfb3046615ed0d * dot_product;
        var_48029d7d9a7c0d7e = var_11b6924dbc20b559 + var_45b28e1331516967 + var_610ba7f255dea1ed;

        if((!isDefined(var_1e55648c5615b4f4) || var_1e55648c5615b4f4 < var_48029d7d9a7c0d7e) && var_48029d7d9a7c0d7e > 0) {
          var_7c1da25fd1368572 = var_240864092b915b8e;
          var_1e55648c5615b4f4 = var_48029d7d9a7c0d7e;
        }

        level.var_6b629607b76c0354.var_2e281a6a7fca038f[var_240864092b915b8e].var_23e6e147b7cc1983 = var_48029d7d9a7c0d7e;
      }
    }

    if(var_2916ca757530c7d1 >= 3) {
      waitframe();
      var_2916ca757530c7d1 = 0;
    }
  }

  if(!isDefined(var_7c1da25fd1368572)) {
    return;
  }

  sphere(level.var_6b629607b76c0354.var_2e281a6a7fca038f[var_7c1da25fd1368572].var_94a00c357c1e5bf6, 25, (1, 0, 1), 0, 150);

  return level.var_6b629607b76c0354.var_2e281a6a7fca038f[var_7c1da25fd1368572];
}

function function_f813e384d8ce67ae(var_38b5591a0252281a = undefined) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");
  level.var_6b629607b76c0354.var_14e941a1916ec460 = [];

  if(!isDefined(var_38b5591a0252281a)) {
    var_38b5591a0252281a = level.var_6b629607b76c0354.default_settings;
  }

  level thread function_d40bb9e26ebc7723(var_38b5591a0252281a);
  level thread function_20489ced0b98219b();

  while(true) {
    alive_players = utility::get_alive_players(0);

    if(level.var_6b629607b76c0354.var_dc454d2a3d827864.size < level.var_6b629607b76c0354.var_ab36bebeec5276c8 && alive_players.size > 0) {
      for(var_9ccd0caf40573546 = function_52ec97b5c13f811(); !isDefined(var_9ccd0caf40573546); var_9ccd0caf40573546 = function_52ec97b5c13f811()) {
        waitframe();
      }

      level thread function_bcab9254cb785902(var_9ccd0caf40573546, var_38b5591a0252281a);
    }

    wait var_38b5591a0252281a.var_ce34a824babdb06f;
  }
}

function function_38ba15b4cc9bb9de() {
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b notify(#"end_ice_wall_attack");
}

function private function_d40bb9e26ebc7723(var_38b5591a0252281a) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b utility::waittill_any("death", "end_ice_wall_attack", "end_ice_wall_attack");

  foreach(var_9ccd0caf40573546 in level.var_6b629607b76c0354.var_2e281a6a7fca038f) {
    level thread function_8042935f90748c9f(var_9ccd0caf40573546, var_38b5591a0252281a);
  }
}

function function_c6def4868737a7e8(var_5a80a1ad6341fffd) {
  var_e318d535d8ccb70a = level.var_6b629607b76c0354.var_2e281a6a7fca038f.size;
  var_9ccd0caf40573546 = function_9e6cbb9351c6ff95(var_5a80a1ad6341fffd);
  var_9ccd0caf40573546.id = var_e318d535d8ccb70a;
  level.var_6b629607b76c0354.var_2e281a6a7fca038f[level.var_6b629607b76c0354.var_2e281a6a7fca038f.size] = var_9ccd0caf40573546;
  level.var_6b629607b76c0354.var_67de785da681acb3[level.var_6b629607b76c0354.var_67de785da681acb3.size] = var_e318d535d8ccb70a;
}

function function_1e38b2becb0945c7(var_2e281a6a7fca038f) {
  var_c966dfa59ee621ab = function_bc3cfe0513b7f516(var_2e281a6a7fca038f);
  level.var_6b629607b76c0354.var_d35fb13c741c6e08[level.var_6b629607b76c0354.var_d35fb13c741c6e08.size] = var_c966dfa59ee621ab;
}

function function_4d9e873ca4786672(var_c966dfa59ee621ab) {
  return var_c966dfa59ee621ab.var_6349d0fc55296fc9 == 0;
}

function function_29bcee93790bc1e2() {
  level.var_6b629607b76c0354.var_2e281a6a7fca038f = [];
  level.var_6b629607b76c0354.var_d35fb13c741c6e08 = [];
  level.var_6b629607b76c0354.var_67de785da681acb3 = [];
}

function function_3c8ac0fff17b9042() {
  var_869b18bc78f41915 = level.var_6b629607b76c0354.var_67de785da681acb3.size;

  if(var_869b18bc78f41915 > 0) {
    var_d9150c7bb5a14ae4 = level.var_6b629607b76c0354.var_67de785da681acb3[randomint(var_869b18bc78f41915)];
    var_9ccd0caf40573546 = level.var_6b629607b76c0354.var_2e281a6a7fca038f[var_d9150c7bb5a14ae4];

    if(isDefined(var_9ccd0caf40573546)) {
      level thread function_bcab9254cb785902(var_9ccd0caf40573546);
    }
  }
}

function function_f015caca0d93c44e(point) {
  var_e72663924923ead6 = undefined;
  var_a702813f3980a07a = undefined;

  foreach(var_1b9a27890d2ec342 in level.var_6b629607b76c0354.var_2e281a6a7fca038f) {
    var_877f8bdc56fb017c = distancesquared(point, var_1b9a27890d2ec342.var_94a00c357c1e5bf6);

    if(!isDefined(var_a702813f3980a07a) || var_877f8bdc56fb017c < var_a702813f3980a07a) {
      var_a702813f3980a07a = var_877f8bdc56fb017c;
      var_e72663924923ead6 = var_1b9a27890d2ec342;
    }
  }

  if(isDefined(var_e72663924923ead6)) {
    level thread function_bcab9254cb785902(var_e72663924923ead6);
  }
}

function function_4b6775145d747b2b(start_position, end_position, angles, drop_to_ground = 0, var_dbe7b919477971fb = 0) {
  var_5f4bdea4ab120ac2 = [];
  var_d722011cf54d3d5b = start_position;
  var_4210be4b325a03a9 = vectorNormalize(end_position - start_position);
  var_19fa6ba6284ab168 = distance2d(start_position, end_position);
  var_e42f0b17a95a6ac9 = int(var_19fa6ba6284ab168 / 97.5);

  while(var_e42f0b17a95a6ac9 > 0) {
    var_a3ed71111ddc1c45 = function_77d21320ab4c5981(var_d722011cf54d3d5b, drop_to_ground, var_dbe7b919477971fb);
    var_5f4bdea4ab120ac2[var_5f4bdea4ab120ac2.size] = var_a3ed71111ddc1c45;
    var_e42f0b17a95a6ac9--;
    var_d722011cf54d3d5b += var_4210be4b325a03a9 * 97.5;
  }

  return var_5f4bdea4ab120ac2;
}

function function_ab1b989d5157960c(position, radius, angle_offset, var_eab2caa90b642339) {
  current_angle = 0;
  var_d3fb25b30951cc1e = radius;
  var_53c42a6814d6e228 = [];

  while(current_angle <= 360) {
    x = var_d3fb25b30951cc1e * cos(current_angle);
    y = var_d3fb25b30951cc1e * sin(current_angle);
    z = position[2];
    new_position = position + (x, y, z);
    var_5fcd8b52db66c6b9 = function_77d21320ab4c5981(new_position, 1, 1);

    if(var_5fcd8b52db66c6b9) {
      var_53c42a6814d6e228[var_53c42a6814d6e228.size] = var_5fcd8b52db66c6b9;
    }

    current_angle += angle_offset;
  }

  var_9ccd0caf40573546 = function_9e6cbb9351c6ff95(var_53c42a6814d6e228);
  var_9ccd0caf40573546.var_1af7fbf7a5c58a53 = {
    #radius: radius * 2, #origin: position
  };
  return var_9ccd0caf40573546;
}

function function_77d21320ab4c5981(position, drop_to_ground = 0, var_dbe7b919477971fb = 0) {
  if(drop_to_ground) {
    contents = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
    result = trace::ray_trace(position + (0, 0, 1500), position + (0, 0, -12000), undefined, contents);
    position = result["position"];
  }

  if(position) {
    angles = (0, 0, 0);

    if(result["normal"] && var_dbe7b919477971fb) {
      dot = vectordot((0, 0, 1), result["normal"]);

      if(dot <= 0.8) {
        return;
      }

      angles = generateaxisanglesfromupvector(result["normal"], level.var_6b629607b76c0354.var_e919bed0c1d0ed1b.angles);
    }

    return {
      #angles: angles, #origin: position
    };
  }
}

function function_bcab9254cb785902(var_9ccd0caf40573546, var_38b5591a0252281a = undefined) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");
  var_9ccd0caf40573546 endon(#"hash_118d78b8b149f572");

  if(!isDefined(var_38b5591a0252281a)) {
    var_38b5591a0252281a = level.var_6b629607b76c0354.default_settings;
  }

  if(isDefined(var_9ccd0caf40573546.id)) {
    level.var_6b629607b76c0354.var_67de785da681acb3 = arrayremove(level.var_6b629607b76c0354.var_67de785da681acb3, var_9ccd0caf40573546.id);
    level.var_6b629607b76c0354.var_dc454d2a3d827864[level.var_6b629607b76c0354.var_dc454d2a3d827864.size] = var_9ccd0caf40573546.id;
  }

  level thread function_f33f15f9dbbb7e09(var_9ccd0caf40573546, var_38b5591a0252281a);

  foreach(var_ce3b807ce5cda57c in var_9ccd0caf40573546.var_5a80a1ad6341fffd) {
    var_9ccd0caf40573546 thread function_870bc30ce8ac7758(var_ce3b807ce5cda57c.origin, var_ce3b807ce5cda57c.angles, var_ce3b807ce5cda57c.half, var_38b5591a0252281a);

    if(!var_38b5591a0252281a.var_46fa04ee5128915c) {
      wait 97.5 / var_38b5591a0252281a.var_27c6e69ad666a936;
    }
  }
}

function function_f33f15f9dbbb7e09(var_9ccd0caf40573546, var_38b5591a0252281a) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");

  for(var_59ae2c2a1819d2ae = 0; var_59ae2c2a1819d2ae < var_9ccd0caf40573546.var_50eeb492f91fca81; var_59ae2c2a1819d2ae++) {
    var_9ccd0caf40573546 waittill(#"hash_8a9908eca3c37940");
  }

  level thread function_8042935f90748c9f(var_9ccd0caf40573546, var_38b5591a0252281a);
}

function function_8042935f90748c9f(var_9ccd0caf40573546, var_38b5591a0252281a) {
  foreach(var_f5589f3325d43ad5 in var_9ccd0caf40573546.var_6620c37c31bcfb12) {
    if(isent(var_f5589f3325d43ad5)) {
      var_9ccd0caf40573546 thread function_ed4b85232b644631(var_f5589f3325d43ad5);
    }
  }

  var_9ccd0caf40573546 notify(#"hash_118d78b8b149f572");

  if(isDefined(var_9ccd0caf40573546.id) && var_38b5591a0252281a.var_b8e14f53324dd439) {
    level thread function_810fdf8848c06f2c(var_9ccd0caf40573546, var_38b5591a0252281a);
  }
}

function function_c03123422fb8e97d() {
  foreach(var_f5589f3325d43ad5 in level.var_6b629607b76c0354.var_f5045aacb14d2759) {
    level thread function_ed4b85232b644631(var_f5589f3325d43ad5);
  }
}

function function_870bc30ce8ac7758(position, angles, var_d3a0760a64f39034 = 0, var_38b5591a0252281a) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");
  var_f5589f3325d43ad5 = function_2a1c8caa724700e4(position, angles, var_d3a0760a64f39034, var_38b5591a0252281a);
  var_f5589f3325d43ad5 endon(#"death");
  function_8759490d070d7dc0(var_f5589f3325d43ad5);
  level.var_6b629607b76c0354.var_f5045aacb14d2759[level.var_6b629607b76c0354.var_f5045aacb14d2759.size] = var_f5589f3325d43ad5;
  var_f0e0ccd53f47ccaf = function_fd5bf6d78850776c(var_f5589f3325d43ad5.var_301996c711d94b73);

  if(!var_f0e0ccd53f47ccaf) {
    var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"warning");
    wait var_38b5591a0252281a.var_70bbf852ea79c4ba + randomfloat(var_38b5591a0252281a.var_3569026c514f16e4);
  }

  if(!isent(var_f5589f3325d43ad5) || var_f5589f3325d43ad5.var_efcde2142240af7) {
    return;
  }

  var_d0d6445589f9a81e = 0;

  if(!var_f0e0ccd53f47ccaf) {
    var_d0d6445589f9a81e = function_e977c92da49e5c27(var_f5589f3325d43ad5, var_38b5591a0252281a);
    var_f3df2999f06c70b2 = var_d0d6445589f9a81e == 0 || !var_38b5591a0252281a.var_c6243ec0d08c3d06;
  } else {
    var_f3df2999f06c70b2 = 0;
  }

  if(var_f3df2999f06c70b2 == 0 && var_d0d6445589f9a81e > 0) {
    var_f5589f3325d43ad5.was_destroyed = 1;
  }

  if(var_f3df2999f06c70b2 || var_38b5591a0252281a.var_d167fb0a108b9a45) {
    if(var_d0d6445589f9a81e > 0) {
      wait var_38b5591a0252281a.var_356de6feacad01a5;
    }

    var_f5589f3325d43ad5 setscriptablepartstate(#"model", #"show");
    var_f5589f3325d43ad5 setCanDamage(1);
    var_f5589f3325d43ad5 solid();
    var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"rise");
    var_f5589f3325d43ad5 thread damage::monitordamage(var_f5589f3325d43ad5.health, "hithealth", &function_994999e5a532a09d, &function_705fbb5f5c982265);
    var_f5589f3325d43ad5 moveTo(var_f5589f3325d43ad5.var_301996c711d94b73, var_38b5591a0252281a.var_39760dce39fe4565);
    wait var_38b5591a0252281a.var_39760dce39fe4565;
    var_f5589f3325d43ad5.var_5b0566b7a73a9d3f = 1;
    var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"stationary");
    thread function_33d73cc8c9cb8f48(var_f5589f3325d43ad5, var_38b5591a0252281a);
    return;
  }

  thread function_ed4b85232b644631(var_f5589f3325d43ad5);
}

function function_9e6cbb9351c6ff95(var_5a80a1ad6341fffd) {
  var_9ccd0caf40573546 = {
    #var_94a00c357c1e5bf6: utility::function_54fdde0a73217354(var_5a80a1ad6341fffd, 0, 1), #var_50eeb492f91fca81: var_5a80a1ad6341fffd.size, #var_6620c37c31bcfb12: [], #var_5a80a1ad6341fffd: var_5a80a1ad6341fffd
  };

  var_501a620e5e1a3e42 = (randomfloatrange(0, 1), randomfloatrange(0, 1), randomfloatrange(0, 1));
  var_9ccd0caf40573546.color = var_501a620e5e1a3e42;

  return var_9ccd0caf40573546;
}

function function_bc3cfe0513b7f516(var_2e281a6a7fca038f) {
  if(!isarray(var_2e281a6a7fca038f) || var_2e281a6a7fca038f.size == 0) {
    return;
  }

  var_c966dfa59ee621ab = {
    #var_53e6b85630695f9f: var_2e281a6a7fca038f[0].var_53e6b85630695f9f, #is_available: 1, #var_6349d0fc55296fc9: 0, #var_94a00c357c1e5bf6: (0, 0, 0), #var_2e281a6a7fca038f: var_2e281a6a7fca038f
  };

  foreach(var_9ccd0caf40573546 in var_2e281a6a7fca038f) {
    var_c966dfa59ee621ab.var_94a00c357c1e5bf6 += var_9ccd0caf40573546.var_94a00c357c1e5bf6;
  }

  var_c966dfa59ee621ab.var_94a00c357c1e5bf6 /= var_2e281a6a7fca038f.size;
  return var_c966dfa59ee621ab;
}

function function_83106865d7d82433(var_1af7fbf7a5c58a53) {
  level.var_6b629607b76c0354.var_14e941a1916ec460 = arraycombineunique(level.var_6b629607b76c0354.var_14e941a1916ec460, [var_1af7fbf7a5c58a53]);
}

function function_e4a55a8bbcdb46d2(var_1af7fbf7a5c58a53) {
  level.var_6b629607b76c0354.var_14e941a1916ec460 = arrayremove(level.var_6b629607b76c0354.var_14e941a1916ec460, var_1af7fbf7a5c58a53);
}

function function_fd5bf6d78850776c(position) {
  foreach(var_1af7fbf7a5c58a53 in level.var_6b629607b76c0354.var_14e941a1916ec460) {
    if(var_1af7fbf7a5c58a53 == self.var_1af7fbf7a5c58a53) {
      continue;
    }

    var_47a7fb3532de7766 = utility::ispointinsidecircle(position, var_1af7fbf7a5c58a53.origin, var_1af7fbf7a5c58a53.radius);

    if(var_47a7fb3532de7766) {
      return true;
    }
  }

  return false;
}

function function_7e5f3775a355e945(var_9ccd0caf40573546) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  function_83106865d7d82433(var_9ccd0caf40573546.var_1af7fbf7a5c58a53);
  var_9ccd0caf40573546 waittill(#"hash_118d78b8b149f572");
  function_e4a55a8bbcdb46d2(var_9ccd0caf40573546.var_1af7fbf7a5c58a53);
}

function function_3ead6ab23549d00b(var_1af7fbf7a5c58a53, var_38b5591a0252281a) {
  function_a049cf755cfbf450(var_1af7fbf7a5c58a53.origin, var_1af7fbf7a5c58a53.radius, var_38b5591a0252281a);
}

function function_a049cf755cfbf450(origin, radius, var_38b5591a0252281a) {
  foreach(var_c966dfa59ee621ab in level.var_6b629607b76c0354.var_d35fb13c741c6e08) {
    foreach(var_9ccd0caf40573546 in var_c966dfa59ee621ab.var_2e281a6a7fca038f) {
      function_1906353af5d90ebd(var_9ccd0caf40573546, origin, radius, var_38b5591a0252281a);
    }
  }

  foreach(var_9ccd0caf40573546 in level.var_6b629607b76c0354.var_2e281a6a7fca038f) {
    function_1906353af5d90ebd(var_9ccd0caf40573546, origin, radius, var_38b5591a0252281a);
  }
}

function function_1906353af5d90ebd(var_9ccd0caf40573546, origin, radius, var_38b5591a0252281a) {
  var_51a9b5ab9f1c2fbc = 0;

  foreach(var_f5589f3325d43ad5 in var_9ccd0caf40573546.var_6620c37c31bcfb12) {
    if(isent(var_f5589f3325d43ad5)) {
      var_47a7fb3532de7766 = utility::ispointinsidecircle(var_f5589f3325d43ad5.var_301996c711d94b73, origin, radius);

      if(var_47a7fb3532de7766) {
        var_51a9b5ab9f1c2fbc = 1;
        break;
      }
    }
  }

  if(var_51a9b5ab9f1c2fbc) {
    level thread function_8042935f90748c9f(var_9ccd0caf40573546, var_38b5591a0252281a);
  }
}

function function_1cb2768d13bba36c(var_1af7fbf7a5c58a53) {
  foreach(var_f5589f3325d43ad5 in level.var_6b629607b76c0354.var_f5045aacb14d2759) {
    if(isent(var_f5589f3325d43ad5)) {
      var_47a7fb3532de7766 = utility::ispointinsidecircle(var_f5589f3325d43ad5.var_301996c711d94b73, var_1af7fbf7a5c58a53.origin, var_1af7fbf7a5c58a53.radius);

      if(var_47a7fb3532de7766) {
        var_f5589f3325d43ad5.var_97dd30f3586c0e31 thread function_ed4b85232b644631(var_f5589f3325d43ad5);
      }
    }
  }
}

function function_a1e2c0af0698842b(origin, radius) {
  foreach(var_f5589f3325d43ad5 in level.var_6b629607b76c0354.var_f5045aacb14d2759) {
    if(isent(var_f5589f3325d43ad5)) {
      var_47a7fb3532de7766 = utility::ispointinsidecircle(var_f5589f3325d43ad5.var_301996c711d94b73, origin, radius);

      if(var_47a7fb3532de7766) {
        var_f5589f3325d43ad5.var_97dd30f3586c0e31 thread function_ed4b85232b644631(var_f5589f3325d43ad5);
      }
    }
  }
}

function private function_e977c92da49e5c27(var_f5589f3325d43ad5, var_38b5591a0252281a) {
  var_4ec03c59fe015016 = function_d63fe6a4c08ba6f5(var_f5589f3325d43ad5.var_301996c711d94b73, var_38b5591a0252281a.var_f13930fcf48fafc4, 250);

  foreach(player in var_4ec03c59fe015016) {
    if(var_38b5591a0252281a.var_d44d63a0f39f895b && player::isinlaststand(player)) {
      continue;
    }

    if(isDefined(player.var_a3cdd26776d9bf4a) && (gettime() - player.var_a3cdd26776d9bf4a) * 0.001 <= 3) {
      continue;
    }

    var_14ec6a3c9f84985 = player.var_14ec6a3c9f84985;
    var_c910bf3474005992 = gettime();

    if(!isDefined(var_14ec6a3c9f84985) || var_c910bf3474005992 - var_14ec6a3c9f84985 >= 500) {
      if(!isDefined(player.var_a5c6cf638905fd) || player.var_a5c6cf638905fd) {
        damage = var_38b5591a0252281a.var_e5ea8b10a2ff7c9b;
        var_b9473e43c05d2a07 = var_38b5591a0252281a.var_b9473e43c05d2a07 ?? level.var_6b629607b76c0354.var_1a4143e0162b910d;
        player dodamage(damage, var_f5589f3325d43ad5.var_301996c711d94b73, var_b9473e43c05d2a07, undefined, "MOD_IMPACT", undefined, "torso_upper", undefined);
        player thread function_1ff82677e973592c();
      }

      if(isfunction(var_38b5591a0252281a.var_cb8b825ba439ab64)) {
        var_f33f8b9259fbb7e9 = [[var_38b5591a0252281a.var_cb8b825ba439ab64]](var_f5589f3325d43ad5, var_38b5591a0252281a, player);
      }

      if(!var_f33f8b9259fbb7e9) {
        if(var_38b5591a0252281a.var_cdfa363b3f6cb01e) {
          var_f33f8b9259fbb7e9 = vectornormalize2(player.origin - var_38b5591a0252281a.var_cdfa363b3f6cb01e);
        } else {
          var_f33f8b9259fbb7e9 = anglesToForward(player.angles) * -1;

          if(isDefined(var_38b5591a0252281a.var_2244b0b58f132d60)) {
            var_f33f8b9259fbb7e9 = vectornormalize2(var_38b5591a0252281a.var_2244b0b58f132d60 - player.origin);
          }
        }
      }

      if(var_38b5591a0252281a.var_3857c5270d63c9f3) {
        var_f33f8b9259fbb7e9 -= var_38b5591a0252281a.var_3857c5270d63c9f3;
      }

      var_f33f8b9259fbb7e9 += (0, 0, var_38b5591a0252281a.var_1607b7a6b428ada);
      player knockback(var_f33f8b9259fbb7e9, var_38b5591a0252281a.var_64bf2bd1792ae381, 1);
      player.var_14ec6a3c9f84985 = var_c910bf3474005992;
      player thread function_77247564e3f19ec4();
    }
  }

  var_9c39bfc2688c4ae5 = getaiarrayinradius(var_f5589f3325d43ad5.var_301996c711d94b73, var_38b5591a0252281a.var_f13930fcf48fafc4, "team_two_hundred");
  var_e20dc77fbd2eab3c = 0;

  foreach(zombie in var_9c39bfc2688c4ae5) {
    if(zombie.aicategory == "normal") {
      if(var_38b5591a0252281a.var_3e9991a985d1c362) {
        namespace_b76ff2659823e89d::function_61b75f09c6601780();
        zombie kill(var_f5589f3325d43ad5.var_301996c711d94b73, undefined, undefined, "MOD_IMPACT", undefined);
      } else {
        zombie dodamage(zombie.health * 0.25, var_f5589f3325d43ad5.var_301996c711d94b73, undefined, undefined, "MOD_IMPACT", undefined, "torso_upper", undefined, 65536);
        zombie zombie_knockdown::function_6fc167d4a3590991(var_f5589f3325d43ad5.var_301996c711d94b73, var_38b5591a0252281a.var_64bf2bd1792ae381, 45);
      }

      continue;
    }

    var_e20dc77fbd2eab3c++;
  }

  return var_4ec03c59fe015016.size + var_e20dc77fbd2eab3c;
}

function private function_1ff82677e973592c() {
  self notify(#"hash_c170b85713aa508c");
  self endon(#"hash_c170b85713aa508c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_a5c6cf638905fd = 0;
  self.falldamageprotection = 1;
  timeout = gettime() + int(10000);
  wait 1;

  while(gettime() < timeout) {
    if(!isalive(self) || self isonground() && !self isinfreefall()) {
      break;
    }

    waitframe();
  }

  if(isDefined(self)) {
    self.var_a5c6cf638905fd = 1;
    self.falldamageprotection = undefined;
  }
}

function private function_33d73cc8c9cb8f48(var_f5589f3325d43ad5, var_38b5591a0252281a) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");
  var_f5589f3325d43ad5 endon(#"death");

  if(var_38b5591a0252281a.var_92a40ac5f271567b) {
    var_f5589f3325d43ad5.var_12aadf5d8bbfdafd = createnavobstaclebybounds(var_f5589f3325d43ad5.origin, (60, 60, 60), var_f5589f3325d43ad5.angles);
  }

  if(var_38b5591a0252281a.var_fd259abce3ad9187) {
    wait var_38b5591a0252281a.var_6fa394937ac3d679;
    thread function_ed4b85232b644631(var_f5589f3325d43ad5);
  }
}

function private function_810fdf8848c06f2c(var_9ccd0caf40573546, var_38b5591a0252281a) {
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");

  if(level.var_6b629607b76c0354.var_e919bed0c1d0ed1b && !isalive(level.var_6b629607b76c0354.var_e919bed0c1d0ed1b)) {
    return;
  }

  wait var_38b5591a0252281a.var_dcb9a05d87784b54;
  level.var_6b629607b76c0354.var_67de785da681acb3[level.var_6b629607b76c0354.var_67de785da681acb3.size] = var_9ccd0caf40573546.id;
  level.var_6b629607b76c0354.var_dc454d2a3d827864 = arrayremove(level.var_6b629607b76c0354.var_dc454d2a3d827864, var_9ccd0caf40573546.id);
}

function private function_994999e5a532a09d(damage_data) {
  self.var_97dd30f3586c0e31 thread function_ed4b85232b644631(self);
}

function private function_705fbb5f5c982265(damage_data) {
  damage_data.damage = namespace_d50fa30cd4ed0709::function_2020d8f8c3d295a8(damage_data.inflictor, damage_data.attacker, self, damage_data.damage, damage_data.idflags, damage_data.meansofdeath, damage_data.objweapon, damage_data.direction_vec, damage_data.point, undefined, damage_data.partname);
  total_damage = damage_data.damage;

  if(utility::issharedfuncdefined(#"zm_sat_locust", #"hash_927f03d84df4a730")) {
    fire_damage = utility::callsharedfunc(#"zm_sat_locust", #"hash_927f03d84df4a730", damage_data, {
      #var_6fe7823903365aa: 1
    });
  }

  if(fire_damage > 0) {
    playFX(utility::getfx("block_fire_impact"), damage_data.point);
    total_damage = fire_damage * self.var_38b5591a0252281a.var_94dbca106b44b354;
  } else {
    if(utility::isbulletdamage(damage_data.meansofdeath)) {
      playFX(utility::getfx("block_shot_impact"), damage_data.point);
    }

    if(weapon::iswonderweapon(damage_data.objweapon)) {
      total_damage *= self.var_38b5591a0252281a.var_18e2dd7ef7a7573a;
    } else {
      total_damage *= self.var_38b5591a0252281a.var_786f877946506ca8;
    }
  }

  if(self.var_38b5591a0252281a.var_89a6b9f8f7eb226d) {
    total_damage = 0;
  }

  if(total_damage + self.damagetaken >= self.maxhealth) {
    self.was_destroyed = 1;
    level thread function_d132903117e232e0(self.origin, damage_data.attacker, self.var_38b5591a0252281a.var_c5f3db68d5c004f5, self.var_38b5591a0252281a.var_42b8877cd18925e2);
  }

  return total_damage;
}

function private function_d132903117e232e0(var_e7650d738738aa42, attacker, var_2a067050f0760984, var_428138d326cfb7d) {
  var_9c39bfc2688c4ae5 = getaiarrayinradius(var_e7650d738738aa42, var_2a067050f0760984, "team_two_hundred");

  foreach(zombie in var_9c39bfc2688c4ae5) {
    zombie dodamage(var_428138d326cfb7d, var_e7650d738738aa42, attacker, undefined, "MOD_IMPACT", undefined, "torso_upper", undefined);
    playFX(utility::getfx("block_shot_impact"), zombie.origin + (0, 0, 50));
  }
}

function private function_2a1c8caa724700e4(position, angles, var_d3a0760a64f39034 = 0, var_38b5591a0252281a) {
  var_96bfaad7f6327098 = spawn("script_model", position - (0, 0, 150));
  var_96bfaad7f6327098.angles = angles;
  var_96bfaad7f6327098.spawn_position = position;
  var_96bfaad7f6327098.spawn_angles = angles;
  var_96bfaad7f6327098 setCanDamage(0);
  var_96bfaad7f6327098 notsolid();
  var_d11b9946c90809e0 = level.var_6b629607b76c0354.var_e7bba9ac1cad0e49[level.var_6b629607b76c0354.var_be4be925c9393153];
  var_96bfaad7f6327098 setModel(var_d11b9946c90809e0);
  round_number = level.var_6b629607b76c0354.var_e919bed0c1d0ed1b._blackboard.var_e9288b4c21f355a9 ? level.var_6b629607b76c0354.var_e919bed0c1d0ed1b zombie_utils::function_4bf8f8029470b1a() : zm_utility::get_round_number();
  var_b8a0a5878108a36f = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a("health_zombie_boss_virgil_ice_wall", round_number);
  var_96bfaad7f6327098.health = int(var_b8a0a5878108a36f);
  var_96bfaad7f6327098.maxhealth = var_96bfaad7f6327098.health;
  var_96bfaad7f6327098.fall_position = position - (0, 0, 150);

  if(var_d3a0760a64f39034) {
    var_96bfaad7f6327098.var_301996c711d94b73 = position - (0, 0, 150) / 2;
  } else {
    var_96bfaad7f6327098.var_301996c711d94b73 = position;
  }

  var_96bfaad7f6327098.var_5b0566b7a73a9d3f = 0;
  var_96bfaad7f6327098.var_38b5591a0252281a = var_38b5591a0252281a;
  var_96bfaad7f6327098.angles = var_96bfaad7f6327098.angles;
  var_96bfaad7f6327098.var_3814183d80a695cf = 1;
  var_96bfaad7f6327098.var_e37b62be2007064a = [];
  var_96bfaad7f6327098.var_97dd30f3586c0e31 = self;
  var_96bfaad7f6327098 thread math::function_ad1b3fbc486397da(var_96bfaad7f6327098.origin, anglestoup(var_96bfaad7f6327098.angles), level.var_6b629607b76c0354.var_53dfdf1ad5f2507b[level.var_6b629607b76c0354.var_2d736a4ffcec10a5], level.framedurationseconds);
  level.var_6b629607b76c0354.var_be4be925c9393153++;

  if(level.var_6b629607b76c0354.var_be4be925c9393153 >= level.var_6b629607b76c0354.var_e7bba9ac1cad0e49.size) {
    level.var_6b629607b76c0354.var_be4be925c9393153 = 0;
    level.var_6b629607b76c0354.var_2d736a4ffcec10a5++;
  }

  if(level.var_6b629607b76c0354.var_2d736a4ffcec10a5 >= level.var_6b629607b76c0354.var_53dfdf1ad5f2507b.size) {
    level.var_6b629607b76c0354.var_2d736a4ffcec10a5 = 0;
  }

  var_96bfaad7f6327098 setscriptablepartstate(#"fx", #"spawn");
  var_96bfaad7f6327098 setscriptablepartstate(#"model", #"hide");
  return var_96bfaad7f6327098;
}

function private function_ed4b85232b644631(var_f5589f3325d43ad5) {
  level endon(#"game_ended");
  var_f5589f3325d43ad5 endon(#"death");

  if(var_f5589f3325d43ad5.var_38b5591a0252281a.var_2c636187351a0692 > 0) {
    var_b72df3c1b06913d1 = randomfloat(var_f5589f3325d43ad5.var_38b5591a0252281a.var_2c636187351a0692);
    wait var_b72df3c1b06913d1;
  }

  if(!isent(var_f5589f3325d43ad5)) {
    return;
  }

  if(isarray(level.var_6b629607b76c0354.var_f5045aacb14d2759)) {
    level.var_6b629607b76c0354.var_f5045aacb14d2759 = arrayremove(level.var_6b629607b76c0354.var_f5045aacb14d2759, var_f5589f3325d43ad5);
  }

  if(var_f5589f3325d43ad5.was_destroyed) {
    var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"destroyed");
  } else {
    if(var_f5589f3325d43ad5.var_5b0566b7a73a9d3f) {
      var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"fall");
      var_f5589f3325d43ad5 moveTo(var_f5589f3325d43ad5.fall_position, var_f5589f3325d43ad5.var_38b5591a0252281a.var_39760dce39fe4565);
      wait var_f5589f3325d43ad5.var_38b5591a0252281a.var_39760dce39fe4565;
    }

    var_f5589f3325d43ad5 setscriptablepartstate(#"fx", #"deleted");
  }

  var_f5589f3325d43ad5 notsolid();
  var_f5589f3325d43ad5 setCanDamage(0);

  if(var_f5589f3325d43ad5.var_12aadf5d8bbfdafd) {
    destroynavobstacle(var_f5589f3325d43ad5.var_12aadf5d8bbfdafd);
  }

  if(var_f5589f3325d43ad5) {
    if(var_f5589f3325d43ad5.var_38b5591a0252281a.var_5af603e95a98d83e && var_f5589f3325d43ad5.was_destroyed) {
      var_1b9a27890d2ec342 = function_9e6cbb9351c6ff95([{
        #angles: var_f5589f3325d43ad5.spawn_angles, #origin: var_f5589f3325d43ad5.spawn_position
      }]);
      level thread function_bcab9254cb785902(var_1b9a27890d2ec342, var_f5589f3325d43ad5.var_38b5591a0252281a);
    }

    var_f5589f3325d43ad5.var_efcde2142240af7 = 1;
    wait 1.5;

    if(isarray(self.var_6620c37c31bcfb12)) {
      self.var_6620c37c31bcfb12 = arrayremove(self.var_6620c37c31bcfb12, var_f5589f3325d43ad5);
      self notify(#"hash_8a9908eca3c37940");
    }

    var_f5589f3325d43ad5 delete();
  }
}

function private function_8759490d070d7dc0(var_f5589f3325d43ad5) {
  var_f5589f3325d43ad5.var_97dd30f3586c0e31 = self;
  self.var_6620c37c31bcfb12[self.var_6620c37c31bcfb12.size] = var_f5589f3325d43ad5;
  self notify(#"hash_a6fffc2ea578ac0e");
}

function function_20489ced0b98219b() {
  self notify(#"hash_69478cc6f10375cc");
  self endon(#"hash_69478cc6f10375cc");
  level endon(#"game_ended");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"death");
  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b endon(#"end_ice_wall_attack");
  var_571f2251ee2a3618 = 3;
  var_df865079fe9e6b40 = 0.2;
  var_e08f4468011e3c78 = 1;
  cylinder_radius = level.var_6b629607b76c0354.default_settings.var_f13930fcf48fafc4 * 0.68;
  var_2916ca757530c7d1 = 0;

  while(true) {
    var_85a9d620e3844288 = level.var_6b629607b76c0354.var_f5045aacb14d2759;

    foreach(var_f5589f3325d43ad5 in var_85a9d620e3844288) {
      if(isent(var_f5589f3325d43ad5)) {
        var_4ec03c59fe015016 = function_d63fe6a4c08ba6f5(var_f5589f3325d43ad5.var_301996c711d94b73, cylinder_radius, 250);

        foreach(player in var_4ec03c59fe015016) {
          guid = player.guid;

          if(guid) {
            var_c910bf3474005992 = gettime();
            var_e310263a76963fdb = var_f5589f3325d43ad5.var_e37b62be2007064a[guid];

            if(isDefined(var_e310263a76963fdb)) {
              if(var_c910bf3474005992 - var_e310263a76963fdb >= var_e08f4468011e3c78 * 1000) {
                var_f5589f3325d43ad5.was_destroyed = 1;
                var_f5589f3325d43ad5.var_97dd30f3586c0e31 thread function_ed4b85232b644631(var_f5589f3325d43ad5);
                break;
              }

              continue;
            }

            var_f5589f3325d43ad5.var_e37b62be2007064a[guid] = var_c910bf3474005992;
          }
        }
      }

      var_2916ca757530c7d1++;

      if(var_2916ca757530c7d1 >= var_571f2251ee2a3618) {
        var_2916ca757530c7d1 = 0;
        wait var_df865079fe9e6b40;
      }
    }

    waitframe();
  }
}

function private function_77247564e3f19ec4() {
  self notify(#"hash_14cb31339f385c4a");
  self endon(#"hash_14cb31339f385c4a");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isPlayer(self) && isalive(self)) {
    val::set("virgil_ice_wall_val", "ignore_playable_area_check", 1);
  }

  wait level.var_6b629607b76c0354.var_26de9e18e02981cc;

  if(isPlayer(self) && isalive(self)) {
    val::reset("virgil_ice_wall_val", "ignore_playable_area_check");
  }
}

function private function_8bf5f2a33d9c8108(params) {
  if(isPlayer(self)) {
    val::reset("virgil_ice_wall_val", "ignore_playable_area_check");
  }
}

function private function_c274b627f00bf402() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e>", "<dev string:x79>", &function_f813e384d8ce67ae);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x96>", "<dev string:xaf>", &function_38ba15b4cc9bb9de);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xca>", "<dev string:xe6>", &function_89ad38effe3fcec9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x102>", "<dev string:x119>", &function_6e9c0eb963d6edcd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x138>", "<dev string:x14e>", &function_3c8ac0fff17b9042);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x164>", "<dev string:x17c>", &function_bd20d6cac773f5db);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x194>", "<dev string:x1ac>", &function_f2f7f2d692ddf9c);
  devgui::function_77df7fe7dd273e10();
  level thread function_7767a28b34c55fd1();
}

function private function_89ad38effe3fcec9() {
  var_1b9a27890d2ec342 = function_52ec97b5c13f811();

  if(isDefined(var_1b9a27890d2ec342)) {
    level thread function_bcab9254cb785902(var_1b9a27890d2ec342);
  }
}

function private function_6e9c0eb963d6edcd() {
  function_f015caca0d93c44e(level.players[0].origin);
}

function private function_bd20d6cac773f5db() {
  self notify(#"hash_f9d73f40f23a38fc");
  self endon(#"hash_f9d73f40f23a38fc");
  level endon(#"hash_cb7671d36379e267");
  player = level.players[0];

  while(true) {
    foreach(var_1b9a27890d2ec342 in level.var_6b629607b76c0354.var_2e281a6a7fca038f) {
      foreach(var_ce3b807ce5cda57c in var_1b9a27890d2ec342.var_5a80a1ad6341fffd) {
        sphere(var_ce3b807ce5cda57c.origin + (0, 0, 150) / 2, 48.75, var_1b9a27890d2ec342.color);
      }

      var_8be38704b5cf82c6 = var_1b9a27890d2ec342.var_94a00c357c1e5bf6 + (0, 0, 150) / 2;
      sphere(var_8be38704b5cf82c6, 16.25, var_1b9a27890d2ec342.color);
      var_82fc813f395da0e9 = distance(var_8be38704b5cf82c6, player.origin);
      print3d(var_8be38704b5cf82c6 + (0, 0, 75), "<dev string:x1c4>" + var_82fc813f395da0e9, var_1b9a27890d2ec342.color);
      var_4210be4b325a03a9 = vectorNormalize(var_1b9a27890d2ec342.var_94a00c357c1e5bf6 - player.origin);
      var_45b45f7bf216555e = vectordot(anglesToForward(player.angles), var_4210be4b325a03a9);
      print3d(var_8be38704b5cf82c6 + (0, 0, 50), "<dev string:x1d9>" + var_45b45f7bf216555e, var_1b9a27890d2ec342.color);

      if(var_1b9a27890d2ec342.var_23e6e147b7cc1983) {
        print3d(var_8be38704b5cf82c6 + (0, 0, 100), "<dev string:x1eb>" + var_1b9a27890d2ec342.var_23e6e147b7cc1983, var_1b9a27890d2ec342.color);
      }
    }

    waitframe();
  }
}

function private function_f2f7f2d692ddf9c() {
  self notify(#"hash_b603fb474405c37e");
  self endon(#"hash_b603fb474405c37e");
  level notify(#"hash_cb7671d36379e267");
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_a1bf48b926d492f6");
  self endon(#"hash_a1bf48b926d492f6");
  level endon(#"game_ended");

  while(true) {
    if(level.var_6b629607b76c0354) {
      level.var_6b629607b76c0354.var_b8736f8168d17c97 = getdvarint(@ "hash_93ba880462cb940f", 100);
      level.var_6b629607b76c0354.var_b8967d8168f7e319 = getdvarint(@ "hash_9397760462a524c1", 300);
      level.var_6b629607b76c0354.var_69396a4956869729 = getdvarint(@ "hash_f3b603873978d8e1", 100);
      level.var_6b629607b76c0354.var_a4bfb3046615ed0d = getdvarint(@ "hash_7ff9b84289649525", 50);
      level.var_6b629607b76c0354.var_a38ec8288702c551 = getdvarint(@ "hash_b314dc4586ec1b39", 150);
      level.var_6b629607b76c0354.var_ab36bebeec5276c8 = getdvarint(@ "hash_61f332f9eedafc2c", 200);
      level.var_6b629607b76c0354.var_ce34a824babdb06f = getdvarfloat(@ "hash_b526fca5b1a06e73", 6);
      level.var_6b629607b76c0354.default_settings.var_27c6e69ad666a936 = getdvarint(@ "hash_faa9907245c20da9", 500);
      level.var_6b629607b76c0354.default_settings.var_dcb9a05d87784b54 = getdvarfloat(@ "hash_675d85825b35f26b", 12);
      level.var_6b629607b76c0354.default_settings.var_70bbf852ea79c4ba = getdvarfloat(@ "hash_17decbe3b3945c7e", 2);
      level.var_6b629607b76c0354.default_settings.var_39760dce39fe4565 = getdvarfloat(@ "hash_d3c4c4e55211809", 0.2);
      level.var_6b629607b76c0354.default_settings.var_6c0ed12be32db1d2 = getdvarint(@ "hash_b5f72b4d95e7d6b0", 300);
      level.var_6b629607b76c0354.default_settings.var_e944fda6f8663bca = getdvarfloat(@ "hash_5f5033fe5084ff4c", 0.55);
      level.var_6b629607b76c0354.default_settings.var_dea2bef07bc41277 = getdvarfloat(@ "hash_36450455c0281299", 0.5);
      level.var_6b629607b76c0354.default_settings.var_e5ea8b10a2ff7c9b = getdvarint(@ "hash_aa03ae886fda891f", 50);
      level.var_6b629607b76c0354.default_settings.var_6fa394937ac3d679 = getdvarfloat(@ "hash_9b4c8afc77c59405", 10);
      level.var_6b629607b76c0354.default_settings.var_64bf2bd1792ae381 = getdvarint(@ "hash_bf0df9a10fa6889d", 700);
      level.var_6b629607b76c0354.default_settings.var_1607b7a6b428ada = getdvarfloat(@ "hash_d6b839c295ee47ce", 2);
      level.var_6b629607b76c0354.default_settings.var_f13930fcf48fafc4 = getdvarfloat(@ "hash_f6e2e7b54dfe04db", 87.75);
      level.var_6b629607b76c0354.default_settings.var_786f877946506ca8 = getdvarfloat(@ "hash_130baf900490578c", 1);
      level.var_6b629607b76c0354.default_settings.var_c5f3db68d5c004f5 = getdvarint(@ "hash_93b0bd2683ecc949", 200);
      level.var_6b629607b76c0354.default_settings.var_42b8877cd18925e2 = getdvarint(@ "hash_98a42413c244d436", 50);
    }

    wait 0.5;
  }
}

# /