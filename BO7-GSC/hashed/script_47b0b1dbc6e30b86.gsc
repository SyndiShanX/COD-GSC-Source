/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47b0b1dbc6e30b86.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\br\gametypes\br_scavenger_quest.gsc;
#using scripts\mp\br\gametypes\br_deployable_kiosk.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_util;
#using scripts\mp\locksandkeys;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;

#namespace namespace_94ab8385b2c28a99;

function private autoexec __init__system__() {
  system::register(#"hash_bac92a4afb3ab3aa", #"hash_36a29236314b7c74", undefined, &post_main);
}

function private post_main() {
  if(!getdvarint(@ "hash_d19e58197d298c7a", 0)) {
    return;
  }

  var_3db064fc8aa6bd43 = getdvarfloat(@ "hash_35b62ef1ab3a1ceb", 1);

  if(randomfloat(1) > var_3db064fc8aa6bd43) {
    logstring("[LOOTDRONE] Loot drones chance not met. Skipping initialization.");
    return;
  }

  utility::flag_wait("init_global_scriptbundles");
  level.var_94ab8385b2c28a99 = game_utility_mp::function_4b7180ed8c2e9742("lootdroneconfig");

  if(!isDefined(level.var_94ab8385b2c28a99)) {
    level.var_94ab8385b2c28a99 = game_utility_mp::function_cb7ed8e67866f9d0("lootdroneconfig");
  }

  if(!level.var_94ab8385b2c28a99) {
    return;
  }

  function_891c7709aa3ad6c6();
  level thread function_4aed1b1d15dbe231();
  level thread function_7b7c23feba1c6c0a();
  level thread function_731df381cfd669f9();
  level thread function_227f2bbab85cbeb3();
  level thread function_7d58620b260f7beb();
  level thread function_54195966887d048f();
  level callback::add("brGametypeInit", &initfeatures);

  debug_init();
}

function private function_891c7709aa3ad6c6() {
  level.var_94ab8385b2c28a99.var_8b7ac7e1495fbe5d = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  level.var_94ab8385b2c28a99.var_635b8fe50c2dca88 = utility::function_48f723fdc612ec65(@ "hash_daf9e43d16d8582e", 0, level.var_94ab8385b2c28a99.var_635b8fe50c2dca88);
  level.var_94ab8385b2c28a99.var_e876b64823b1a173 = utility::function_48f723fdc612ec65(@ "hash_4591ceae48308be4", 0, level.var_94ab8385b2c28a99.var_e876b64823b1a173);
  level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12 = utility::function_edc4cc03e9e60b3e(@ "hash_7580ce2769e6f733", 0, level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12);
  level.var_94ab8385b2c28a99.var_fddd47311bb3f564 = utility::function_edc4cc03e9e60b3e(@ "hash_d045004d875227b7", 0, level.var_94ab8385b2c28a99.var_fddd47311bb3f564);
  level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f = utility::function_edc4cc03e9e60b3e(@ "hash_bb0a2cf199a1742b", 0, level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_c6261f16effcb1d4 = utility::function_48f723fdc612ec65(@ "hash_9d22e418b42c2ea5", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_c6261f16effcb1d4);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_e5026fc1d8a56286 = utility::function_48f723fdc612ec65(@ "hash_e08e8077788d9283", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_e5026fc1d8a56286);
  level.var_94ab8385b2c28a99.var_4079be14911ebeeb = utility::function_48f723fdc612ec65(@ "hash_f7e58427b3aba08d", 0, level.var_94ab8385b2c28a99.var_4079be14911ebeeb);
  level.var_94ab8385b2c28a99.var_388052d3e139ed54 = utility::function_48f723fdc612ec65(@ "hash_d11e04279ef4cce1", 0, level.var_94ab8385b2c28a99.var_388052d3e139ed54);
  level.var_94ab8385b2c28a99.var_b24896085d43cca4 = utility::function_edc4cc03e9e60b3e(@ "hash_3f3241b62209386b", 0, level.var_94ab8385b2c28a99.var_b24896085d43cca4);
  level.var_94ab8385b2c28a99.var_4e91e5f74d569143 = utility::function_48f723fdc612ec65(@ "hash_c9b0d84a4534aab8", 0, level.var_94ab8385b2c28a99.var_4e91e5f74d569143);
  level.var_94ab8385b2c28a99.var_1a0b2eaf0ac587f9 = level.var_94ab8385b2c28a99.var_635b8fe50c2dca88 * level.var_94ab8385b2c28a99.var_635b8fe50c2dca88;
  function_fbbeeccfc4a0a7c4();
  level.var_94ab8385b2c28a99.var_a61eb77b5109dd26 = getdvarfloat(@ "hash_b5e5818325a11f31", 1);
  level.var_94ab8385b2c28a99.var_41b003a6d25074cb = [];

  foreach(poiname in strtok(getDvar(@ "hash_532f4b881526c256", ""), ",")) {
    level.var_94ab8385b2c28a99.var_41b003a6d25074cb[poiname] = 1;
  }

  level.var_94ab8385b2c28a99.var_b6a8e1c58b20979b = utility::function_edc4cc03e9e60b3e(@ "hash_324a40625da9abda", 0, level.var_94ab8385b2c28a99.var_b6a8e1c58b20979b);
  level.var_94ab8385b2c28a99.var_116a7891549bb55f = utility::function_edc4cc03e9e60b3e(@ "hash_131973e20d3b6db8", 0, level.var_94ab8385b2c28a99.var_116a7891549bb55f);
  level.var_94ab8385b2c28a99.var_9916edc752ef3a6e = utility::function_edc4cc03e9e60b3e(@ "hash_c1c46e94127dcadb", 0, level.var_94ab8385b2c28a99.var_9916edc752ef3a6e);
  level.var_94ab8385b2c28a99.var_12932a65bebc4852 = utility::function_edc4cc03e9e60b3e(@ "hash_6d26ec07e723e1d6", 0, level.var_94ab8385b2c28a99.var_12932a65bebc4852);
  level.var_94ab8385b2c28a99.var_c22e4119a84057e0 = utility::function_48f723fdc612ec65(@ "hash_bd195f59b4d23849", 0, level.var_94ab8385b2c28a99.var_c22e4119a84057e0);
  level.var_94ab8385b2c28a99.var_9916edc752ef3a6e = 0;
  level.var_94ab8385b2c28a99.var_12932a65bebc4852 = 0;
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_dc7f6abf2e8019d8 = utility::function_edc4cc03e9e60b3e(@ "hash_53a4f1808b69f2bf", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_dc7f6abf2e8019d8);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_a3f427622d11ba36 = utility::function_edc4cc03e9e60b3e(@ "hash_bd00dc510b1f9619", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_a3f427622d11ba36);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_38236c2f495de39b = utility::function_edc4cc03e9e60b3e(@ "hash_1940e869c3efae0a", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_38236c2f495de39b);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_a3fbec9b096364d4 = utility::function_edc4cc03e9e60b3e(@ "hash_a5beb48128fbd8db", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_a3fbec9b096364d4);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_ceda19e9baa0dab9 = utility::function_edc4cc03e9e60b3e(@ "hash_76a2d7342ef6c5f9", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_ceda19e9baa0dab9);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_328f74f22390f516 = utility::function_edc4cc03e9e60b3e(@ "hash_6ea19edee4366ba6", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_328f74f22390f516);
  level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_346b07d129d2d8f8 = utility::function_edc4cc03e9e60b3e(@ "hash_248caa91728f2ee6", 0, level.var_94ab8385b2c28a99.var_621b890d4a646c41.var_346b07d129d2d8f8);
  level.var_94ab8385b2c28a99.var_ae3587a8e8d911c8 = getdvarint(@ "hash_38a90c968cfd4303", 1);
  function_2c85cd98195b2486(level.var_94ab8385b2c28a99.var_e4093ff943672adf);
  function_7f9a455c6eb166ab();
  level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5 = [];
  level.var_94ab8385b2c28a99.var_5efb1aef7c349d19 = [];
  level.var_94ab8385b2c28a99.var_89efa08ae46e6eed = [];
  level.var_94ab8385b2c28a99.kiosks = [];

  if(!isDefined(level.package_airdrop.var_ef5d3eb1f3996c23)) {
    level.package_airdrop.var_ef5d3eb1f3996c23 = [];
  }

  level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b = [];
  level.var_94ab8385b2c28a99.var_765bc259fc4ff49f = [];
  level.var_94ab8385b2c28a99.var_d28b4351589a191d = 0;
  level.var_94ab8385b2c28a99.var_9afd91952aa20502 = utility::function_48f723fdc612ec65(@ "hash_ee0c69f396ccb987", 0, level.var_94ab8385b2c28a99.var_9afd91952aa20502);
  level.var_94ab8385b2c28a99.var_9ada7b952a7b8ce8 = utility::function_48f723fdc612ec65(@ "hash_ee2f57f396f2d9a9", 0, level.var_94ab8385b2c28a99.var_9ada7b952a7b8ce8);
  level.var_94ab8385b2c28a99.var_551666ea4ade92e3 = utility::function_48f723fdc612ec65(@ "hash_ca171a534752e4d7", 0, level.var_94ab8385b2c28a99.var_551666ea4ade92e3);
  level.var_94ab8385b2c28a99.var_e1c40909b51b3ce8 = utility::function_48f723fdc612ec65(@ "hash_60f012c9dcb7f3c4", 0, level.var_94ab8385b2c28a99.var_e1c40909b51b3ce8);
  level.var_94ab8385b2c28a99.var_d9a3e21b2f00c81c = utility::function_48f723fdc612ec65(@ "hash_998a292e3a2279d7", 0, level.var_94ab8385b2c28a99.var_d9a3e21b2f00c81c);
  level.var_94ab8385b2c28a99.var_bc85d1d49753d773 = utility::function_edc4cc03e9e60b3e(@ "hash_f841441bb4d64379", 0, level.var_94ab8385b2c28a99.var_bc85d1d49753d773);
  level.var_94ab8385b2c28a99.var_9faa4405618522ba = utility::function_edc4cc03e9e60b3e(@ "hash_1ca1411df06e5e56", 0, level.var_94ab8385b2c28a99.var_9faa4405618522ba);
  level.var_94ab8385b2c28a99.var_16a9bf46776cd068 = getdvarint(@ "hash_a6a8ed2f2e04aaed", 1);
  level.var_94ab8385b2c28a99.var_15dd4500ea25ad81 = getdvarint(@ "hash_430188e1fe0b765d", 1);
  level.var_94ab8385b2c28a99.var_d12f481a1e217674 = getdvarint(@ "hash_98a7ec4155422db5", 0);
  level.var_94ab8385b2c28a99.var_229c4d2940cc8413 = getdvarint(@ "hash_e4a6cf5917e83fb8", 1);
  level.var_94ab8385b2c28a99.telemetry = {
    #var_a088f263f19a6fb1: 0, #var_c321f05a95173c8: 0, #var_caec3e8e99052b75: 0, #var_88c020c31e7555f0: 0, #var_2a9d4b08cc231baa: 0, #var_548f43e4a4515465: 0, #var_39162a6e452b334b: 0, #var_a598f061d3b42889: 0, #var_80ec86b393056146: 0, #var_61c7f623ab3a1a70: 0, #var_c35878820e8392bc: 0, #var_3fd4fb097c510f93: 0, #var_64cf1ff93713217d: 0
  };
  level.var_94ab8385b2c28a99.var_4f08593951f223c3 = max(1, level.var_94ab8385b2c28a99.var_635b8fe50c2dca88);
  level.var_94ab8385b2c28a99.var_4342a8c408f9b538 = 1 / level.var_94ab8385b2c28a99.var_4f08593951f223c3;
  level.var_94ab8385b2c28a99.var_5ca2ba5e47c0a97f = level.var_94ab8385b2c28a99.var_c22e4119a84057e0 * level.var_94ab8385b2c28a99.var_c22e4119a84057e0;
  level.var_94ab8385b2c28a99.var_63e951522e470ce = undefined;
  level.var_94ab8385b2c28a99.var_ad3b5c2032eff2a2 = 1;
  level thread function_aec1a8fb1ea4a266();
}

function private function_2c85cd98195b2486(var_f306101e28a71fd9) {
  if(!var_f306101e28a71fd9) {
    return;
  }

  foreach(var_672add1fe20fc1b0 in var_f306101e28a71fd9) {
    if(var_672add1fe20fc1b0.radius <= 0) {
      var_672add1fe20fc1b0.radiussq = 0;
      continue;
    }

    var_672add1fe20fc1b0.radiussq = var_672add1fe20fc1b0.radius * var_672add1fe20fc1b0.radius;
    var_672add1fe20fc1b0.minx = var_672add1fe20fc1b0.x - var_672add1fe20fc1b0.radius;
    var_672add1fe20fc1b0.maxx = var_672add1fe20fc1b0.x + var_672add1fe20fc1b0.radius;
    var_672add1fe20fc1b0.miny = var_672add1fe20fc1b0.y - var_672add1fe20fc1b0.radius;
    var_672add1fe20fc1b0.maxy = var_672add1fe20fc1b0.y + var_672add1fe20fc1b0.radius;
  }
}

function private function_aec1a8fb1ea4a266() {
  level.var_94ab8385b2c28a99.var_41734b419eaa2d6e = [];
  level.var_94ab8385b2c28a99.var_5efb1aef7c349d19 = [];
  level.var_94ab8385b2c28a99.var_89efa08ae46e6eed = [];

  foreach(var_1820fde71e6fb0d4 in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    level.var_94ab8385b2c28a99.var_5efb1aef7c349d19[var_1820fde71e6fb0d4.var_b39fb7d7204b8935] = var_1820fde71e6fb0d4.var_3b8656737e816a30;
    level.var_94ab8385b2c28a99.var_89efa08ae46e6eed[var_1820fde71e6fb0d4.var_b39fb7d7204b8935] = {
      #var_4cb5d83a125fb4f4: var_1820fde71e6fb0d4.var_4cb5d83a125fb4f4, #var_43a08c048eb36af2: var_1820fde71e6fb0d4.var_43a08c048eb36af2, #var_3b8656737e816a30: var_1820fde71e6fb0d4.var_3b8656737e816a30
    };
    level.package_airdrop.var_ef5d3eb1f3996c23[var_1820fde71e6fb0d4.var_b39fb7d7204b8935] = level.var_94ab8385b2c28a99.var_e4093ff943672adf;

    if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(var_1820fde71e6fb0d4.var_b39fb7d7204b8935)) {
      namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_1820fde71e6fb0d4.var_b39fb7d7204b8935);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_cb68d69fe85eb56f", &function_3c7e87469c5b1c89);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_e9a6accd033eb4b9", &function_12e66e75a4671a5f);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_82fb75eefaf0a89a", &function_92ecce849ccd6b80);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_852023c9f529dca6", &function_62126435aa684b9c);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_ad000e5ba06523ee", &function_4da7827748327bbc);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_bf45f87bd7e526e0", &function_e3319882cb2cb1f8);
      namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, #"hash_bdb69033b1b13c60", &function_ef629207eca04484);
    }

    if(var_1820fde71e6fb0d4.var_f038d32f67f47aa9) {
      level.var_94ab8385b2c28a99.var_41734b419eaa2d6e[var_1820fde71e6fb0d4.var_b39fb7d7204b8935] = var_1820fde71e6fb0d4.var_f038d32f67f47aa9;
      level.var_94ab8385b2c28a99.var_89efa08ae46e6eed[var_1820fde71e6fb0d4.var_f038d32f67f47aa9] = level.var_94ab8385b2c28a99.var_89efa08ae46e6eed[var_1820fde71e6fb0d4.var_b39fb7d7204b8935];

      if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(var_1820fde71e6fb0d4.var_f038d32f67f47aa9)) {
        namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_1820fde71e6fb0d4.var_f038d32f67f47aa9);
        namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_f038d32f67f47aa9, #"hash_cb68d69fe85eb56f", &function_3c7e87469c5b1c89);
        namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_f038d32f67f47aa9, #"hash_e9a6accd033eb4b9", &function_12e66e75a4671a5f);
        namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_f038d32f67f47aa9, #"hash_852023c9f529dca6", &function_62126435aa684b9c);
        namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_f038d32f67f47aa9, #"hash_bf45f87bd7e526e0", &function_e3319882cb2cb1f8);
        namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_1820fde71e6fb0d4.var_f038d32f67f47aa9, #"hash_bdb69033b1b13c60", &function_ef629207eca04484);
      }
    }
  }

  if(level.var_94ab8385b2c28a99.var_9916edc752ef3a6e) {
    function_520831d2effe8fe3();
  }

  if(level.var_94ab8385b2c28a99.var_4ae010cf02bff2d8) {
    namespace_9f3964457e09acb7::function_d95b296cb7d6b294(level.var_94ab8385b2c28a99.var_4ae010cf02bff2d8);
  }
}

function private function_520831d2effe8fe3() {
  br_deployable_kiosk::function_1cc0e3b19bbe480c(level.var_94ab8385b2c28a99.var_b2b975eb295e67e);
  level.package_airdrop.var_ef5d3eb1f3996c23[level.var_94ab8385b2c28a99.var_b2b975eb295e67e] = level.var_94ab8385b2c28a99.var_e4093ff943672adf;
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(level.var_94ab8385b2c28a99.var_b2b975eb295e67e, #"hash_f35f0e2b6123474f", &function_5dce73d456f8ba69, 1);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(level.var_94ab8385b2c28a99.var_b2b975eb295e67e, #"hash_10aa0fcbbcad75fb", &function_286bbc9e096eacea, 1);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(level.var_94ab8385b2c28a99.var_b2b975eb295e67e, #"hash_cb68d69fe85eb56f", &function_6bdd625ec3faa448, 1);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(level.var_94ab8385b2c28a99.var_b2b975eb295e67e, #"hash_852023c9f529dca6", &function_f8dddaa9eea3f115);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(level.var_94ab8385b2c28a99.var_b2b975eb295e67e, #"hash_e9a6accd033eb4b9", &function_ce18f613abf8eeaf, 1);
}

function private function_e402fc89335d03f9(var_ce1e0888d3b0a6bc, var_1820fde71e6fb0d4) {
  lootcache = self;
  var_825584aaa4e821e7 = level.var_94ab8385b2c28a99.var_89efa08ae46e6eed[var_1820fde71e6fb0d4];

  if(!isDefined(var_825584aaa4e821e7.var_3b8656737e816a30)) {
    return;
  }

  level endon(#"game_ended");
  objid = objidpoolmanager::requestobjectiveid(99);

  if(objid == -1) {
    return;
  }

  var_dd351e3976e880dd = {
    #objid: objid
  };
  lootcache.var_dd351e3976e880dd = var_dd351e3976e880dd;
  objidpoolmanager::objective_add_objective(objid, "active", lootcache.origin, var_825584aaa4e821e7.var_3b8656737e816a30);
  objidpoolmanager::update_objective_onentity(objid, lootcache);
  objidpoolmanager::objective_set_play_intro(objid, 0);
  objidpoolmanager::objective_set_play_outro(objid, 0);
  objidpoolmanager::update_objective_setbackground(objid, 1);
  objidpoolmanager::objective_playermask_single(objid, var_ce1e0888d3b0a6bc);
  objidpoolmanager::function_586b631e7bbb592a(objid, 1);
  objective_disableping(objid, 1);
  rgbcolor = utility::function_c5d9978d36c9459e(var_825584aaa4e821e7.var_43a08c048eb36af2);
  objidpoolmanager::function_373aaf492aabde6f(objid, rgbcolor[0], rgbcolor[1], rgbcolor[2]);
  wait var_825584aaa4e821e7.var_4cb5d83a125fb4f4;

  if(!isDefined(var_dd351e3976e880dd.objid)) {
    return;
  }

  objidpoolmanager::returnobjectiveid(var_dd351e3976e880dd.objid);
  var_dd351e3976e880dd.objid = undefined;
}

function private function_5dce73d456f8ba69(var_43afd42204b001ce) {
  br_deployable_kiosk::function_f402ce4a8a176188();
  self.var_60de57e0dd65d20a = var_43afd42204b001ce.extradata.var_60de57e0dd65d20a;

  if(isDefined(self.var_60de57e0dd65d20a)) {
    br_deployable_kiosk::function_3b2eefd0e491e3cd(self.var_60de57e0dd65d20a, self);
  }

  if(br_publicevents::ispubliceventoftypeactive(%"firesale")) {
    self setscriptablepartstate(#"objective", #"firesale_active", 0);
  } else {
    self setscriptablepartstate(#"objective", #"active", 0);
  }

  calloutmarkerping::function_6052d1ed5729bcfc(self);
}

function private function_286bbc9e096eacea(isfirstactivation) {
  if(!isfirstactivation) {
    return;
  }

  origin = (round(self.origin[0]), round(self.origin[1]), round(self.origin[2]));
  angles = self.angles;
  var_663ab7a602e41047 = spawnscriptable(level.var_94ab8385b2c28a99.var_ba03c9558ad09288, origin, angles);
  var_663ab7a602e41047 setscriptablepartstate(#"objective", #"active");
  var_663ab7a602e41047 br_deployable_kiosk::function_f402ce4a8a176188();
  var_663ab7a602e41047.var_ea4a540642460712 = 1;
  var_663ab7a602e41047.var_60de57e0dd65d20a = self.var_60de57e0dd65d20a;
  level.deployablekiosks.buystations[level.deployablekiosks.buystations.size] = var_663ab7a602e41047;
  level.var_94ab8385b2c28a99.kiosks[level.var_94ab8385b2c28a99.kiosks.size] = var_663ab7a602e41047;
  airdrop::cratephysicsoff();
  calloutmarkerping::function_9bd4bf4f8fe74b16(self, var_663ab7a602e41047, 9);
  waitframe();

  if(isDefined(self)) {
    self delete();
  }

  var_663ab7a602e41047 br_deployable_kiosk::function_8118115a4f040ff3(1);

  if(isDefined(var_663ab7a602e41047.var_60de57e0dd65d20a)) {
    br_deployable_kiosk::function_89d9b01a8deaecf7(var_663ab7a602e41047.var_60de57e0dd65d20a, var_663ab7a602e41047);
  }
}

function private function_fbbeeccfc4a0a7c4() {
  var_6669caa05a4b44c1 = [];

  foreach(key, conversion in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    if(function_350e351986607b20(conversion)) {
      continue;
    }

    var_6669caa05a4b44c1[var_6669caa05a4b44c1.size] = key;
  }

  foreach(key in var_6669caa05a4b44c1) {
    level.var_94ab8385b2c28a99.var_803f0a47efa17f45[key] = undefined;
  }
}

function private function_350e351986607b20(conversion) {
  if(conversion.var_7e15420da21dba66 > 0) {
    return true;
  }

  foreach(var_559d9e761f8a334a in conversion.var_d3d6b6c75ceea65b) {
    if(var_559d9e761f8a334a.var_6ad4ef280b88485 > 0) {
      return true;
    }
  }

  if(conversion.var_df182d199a9a16b6 > 0) {
    return true;
  }

  return false;
}

function private initfeatures(params) {
  if(level.var_94ab8385b2c28a99.var_b6a8e1c58b20979b == 1) {
    br_gametypes::disablefeature(#"hash_bd1f8398e2f123b");
  }
}

function private function_7b7c23feba1c6c0a() {
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  var_94c77edfdb8bc55f = getlootscriptablearrayinradius(undefined, undefined, undefined, undefined, "body");
  level.var_94ab8385b2c28a99.var_d191a204f5ebdac8 = [];
  level.var_94ab8385b2c28a99.var_82171b46b24d6333 = [];

  level.var_94ab8385b2c28a99.var_340f733776d2662b = [];
  level.var_94ab8385b2c28a99.var_968b92a774d0bf64 = [];

  var_107a708b3569d2f9 = [];
  var_d68c81b03d8c8dfb = [];
  var_2776f4fc58fc4e76 = [];
  var_e3ae39b24a8141c1 = max(1, level.var_94ab8385b2c28a99.var_635b8fe50c2dca88);

  for(cacheindex = 0; cacheindex < var_94c77edfdb8bc55f.size; cacheindex++) {
    cache = var_94c77edfdb8bc55f[cacheindex];
    cachetype = getxhash(cache.type);
    var_1820fde71e6fb0d4 = level.var_94ab8385b2c28a99.var_803f0a47efa17f45[cachetype];

    if(!var_1820fde71e6fb0d4) {
      continue;
    }

    if(cache function_c8505c98da9172dd()) {
      level.var_94ab8385b2c28a99.var_968b92a774d0bf64[level.var_94ab8385b2c28a99.var_968b92a774d0bf64.size] = cache;

      continue;
    }

    function_9cd34f662e07096a(cache);
    poi = poi::poi_findpoioriginisin(cache.origin);
    poiname = poi::function_356e66e91a150a02(poi);

    if(!isDefined(var_107a708b3569d2f9[poiname])) {
      var_107a708b3569d2f9[poiname] = [];
    }

    if(!isDefined(var_107a708b3569d2f9[poiname][cachetype])) {
      var_107a708b3569d2f9[poiname][cachetype] = {
        #var_340f733776d2662b: [], #var_d191a204f5ebdac8: []
      };
    }

    if(!isDefined(var_d68c81b03d8c8dfb[poiname])) {
      var_d68c81b03d8c8dfb[poiname] = {
        #var_183ff7ba7a40a478: [], #var_2377e6b44abb7b9f: 0, #currentweight: 0, #weight: 0, #maxy: cache.origin[1], #miny: cache.origin[1], #maxx: cache.origin[0], #minx: cache.origin[0], #origin: poi::poi_getorigin(poiname) ?? cache.origin, #poiname: poiname
      };
    }

    var_d68c81b03d8c8dfb[poiname].minx = min(var_d68c81b03d8c8dfb[poiname].minx, cache.origin[0]);
    var_d68c81b03d8c8dfb[poiname].maxx = max(var_d68c81b03d8c8dfb[poiname].maxx, cache.origin[0]);
    var_d68c81b03d8c8dfb[poiname].miny = min(var_d68c81b03d8c8dfb[poiname].miny, cache.origin[1]);
    var_d68c81b03d8c8dfb[poiname].maxy = max(var_d68c81b03d8c8dfb[poiname].maxy, cache.origin[1]);

    if(cache function_94d6d44e45ece601(var_2776f4fc58fc4e76, var_e3ae39b24a8141c1, level.var_94ab8385b2c28a99.var_1a0b2eaf0ac587f9)) {
      if(!isDefined(var_107a708b3569d2f9[poiname][cachetype].var_d191a204f5ebdac8)) {
        var_107a708b3569d2f9[poiname][cachetype].var_d191a204f5ebdac8 = [];
      }

      var_107a708b3569d2f9[poiname][cachetype].var_d191a204f5ebdac8[var_107a708b3569d2f9[poiname][cachetype].var_d191a204f5ebdac8.size] = cache;
      level.var_94ab8385b2c28a99.var_d191a204f5ebdac8[level.var_94ab8385b2c28a99.var_d191a204f5ebdac8.size] = cache;
      function_c52cf5937159dfe7(var_2776f4fc58fc4e76, cache, var_e3ae39b24a8141c1);
    } else {
      if(!isDefined(var_107a708b3569d2f9[poiname][cachetype].var_340f733776d2662b)) {
        var_107a708b3569d2f9[poiname][cachetype].var_340f733776d2662b = [];
      }

      var_107a708b3569d2f9[poiname][cachetype].var_340f733776d2662b[var_107a708b3569d2f9[poiname][cachetype].var_340f733776d2662b.size] = cache;

      level.var_94ab8385b2c28a99.var_340f733776d2662b[level.var_94ab8385b2c28a99.var_340f733776d2662b.size] = cache;
    }

    if(cacheindex % 50 == 0) {
      waitframe();
    }
  }

  level.var_94ab8385b2c28a99.var_a0f20434e13b93ef = [];

  foreach(poiname, var_478f3a478c14b8b6 in var_107a708b3569d2f9) {
    if(level.var_94ab8385b2c28a99.var_41b003a6d25074cb[poiname]) {
      continue;
    }

    foreach(cachetype, caches in var_478f3a478c14b8b6) {
      conversion = level.var_94ab8385b2c28a99.var_803f0a47efa17f45[cachetype];
      var_6ad4ef280b88485 = conversion.var_d3d6b6c75ceea65b[poiname].var_6ad4ef280b88485 ?? conversion.var_7e15420da21dba66;

      if(var_6ad4ef280b88485 <= 0) {
        continue;
      }

      var_6ad4ef280b88485 *= level.var_94ab8385b2c28a99.var_a61eb77b5109dd26;
      var_b2fb47ae4a7dd73d = conversion.var_d3d6b6c75ceea65b[poiname].var_b2fb47ae4a7dd73d ?? conversion.var_b232394a0ade0964;
      var_b2fb47ae4a7dd73d *= level.var_94ab8385b2c28a99.var_a61eb77b5109dd26;
      var_8d7a03b3a69aecc = caches.var_d191a204f5ebdac8.size + caches.var_340f733776d2662b.size;
      var_399a8644de8c700 = var_8d7a03b3a69aecc * var_6ad4ef280b88485;
      var_e765b2165a811496 = var_8d7a03b3a69aecc * var_b2fb47ae4a7dd73d;

      if(conversion.var_df182d199a9a16b6 > 0 && var_399a8644de8c700 > 0) {
        var_b39fb7d7204b8935 = conversion.var_b39fb7d7204b8935;
        var_d68c81b03d8c8dfb[poiname].weight += var_399a8644de8c700;
        var_d68c81b03d8c8dfb[poiname].var_2377e6b44abb7b9f += var_399a8644de8c700;

        if(!isDefined(var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935])) {
          var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935] = structcopy(conversion);
        }

        if(!isDefined(var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935].weight)) {
          var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935].weight = 0;
        }

        if(!isDefined(var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935].currentweight)) {
          var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935].currentweight = 0;
        }

        var_d68c81b03d8c8dfb[poiname].var_183ff7ba7a40a478[var_b39fb7d7204b8935].weight += var_399a8644de8c700;
      }

      var_7690516b713df56e = min(var_399a8644de8c700, caches.var_d191a204f5ebdac8.size);
      var_96266d972a4704ce = arrayrandomize(caches.var_d191a204f5ebdac8);

      for(i = 0; i < var_7690516b713df56e; i++) {
        level.var_94ab8385b2c28a99.var_a0f20434e13b93ef[level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size] = var_96266d972a4704ce[i];
        var_96266d972a4704ce[i] setscriptablepartstate(#"body", #"hidden");
      }

      var_96266d972a4704ce = caches.var_340f733776d2662b;
      var_274e4bcca7734a35 = max(0, var_e765b2165a811496 - var_7690516b713df56e);

      if(conversion.var_df182d199a9a16b6 > 0 && var_8d7a03b3a69aecc > 0 && (var_7690516b713df56e > 0 || var_274e4bcca7734a35 > 0)) {
        airdrop = conversion.var_b39fb7d7204b8935;
        level.var_94ab8385b2c28a99.var_82171b46b24d6333[airdrop] = (level.var_94ab8385b2c28a99.var_82171b46b24d6333[airdrop] ?? 0) + conversion.var_df182d199a9a16b6;
      }

      for(i = 0; i < min(var_274e4bcca7734a35, var_96266d972a4704ce.size); i++) {
        level.var_94ab8385b2c28a99.var_a0f20434e13b93ef[level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size] = var_96266d972a4704ce[i];
        var_96266d972a4704ce[i] setscriptablepartstate(#"body", #"hidden");
      }
    }
  }

  var_dedda6e13abf3dde = max(level.var_94ab8385b2c28a99.var_e876b64823b1a173, level.var_94ab8385b2c28a99.var_635b8fe50c2dca88);
  level.var_94ab8385b2c28a99.var_765bc259fc4ff49f = [];
  level.var_94ab8385b2c28a99.var_d28b4351589a191d = 0;

  foreach(poiname, var_5cd758d5df51c0ba in var_d68c81b03d8c8dfb) {
    if(!isDefined(var_5cd758d5df51c0ba.origin) || var_5cd758d5df51c0ba.weight <= 0 || var_5cd758d5df51c0ba.var_2377e6b44abb7b9f <= 0) {
      continue;
    }

    var_d8543ee1044af22e = var_5cd758d5df51c0ba.maxx - var_5cd758d5df51c0ba.minx;
    var_d2b0768af21de301 = var_5cd758d5df51c0ba.maxy - var_5cd758d5df51c0ba.miny;
    var_5cd758d5df51c0ba.spawnradius = max(var_dedda6e13abf3dde, max(var_d8543ee1044af22e, var_d2b0768af21de301) * 0.5);
    var_5cd758d5df51c0ba.var_69e945338a5d3a51 = [];

    foreach(airdrop, var_39be53fb31006bbd in var_5cd758d5df51c0ba.var_183ff7ba7a40a478) {
      if(var_39be53fb31006bbd.weight <= 0) {
        continue;
      }

      var_5cd758d5df51c0ba.var_69e945338a5d3a51[var_5cd758d5df51c0ba.var_69e945338a5d3a51.size] = var_39be53fb31006bbd;
    }

    if(!var_5cd758d5df51c0ba.var_69e945338a5d3a51.size) {
      continue;
    }

    level.var_94ab8385b2c28a99.var_d28b4351589a191d += var_5cd758d5df51c0ba.weight;
    level.var_94ab8385b2c28a99.var_765bc259fc4ff49f[level.var_94ab8385b2c28a99.var_765bc259fc4ff49f.size] = var_5cd758d5df51c0ba;
  }

  var_107a708b3569d2f9 = undefined;
  level.var_94ab8385b2c28a99.var_f5dec3101007d7d3 = level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size;
  level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2 = arraycopy(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef);
  level.var_94ab8385b2c28a99.var_a0f20434e13b93ef = [];
  level.var_94ab8385b2c28a99.var_c34a04f3770c2345 = 0;
  function_7f9a455c6eb166ab();

  var_35a42d1f33ade6c6 = 1;

  if(!var_35a42d1f33ade6c6) {
    level.var_94ab8385b2c28a99.var_d191a204f5ebdac8 = undefined;
  }

  level flags::gameflaginit(#"hash_3a6a7fdfd9bd6269", 1);
}

function private function_bae9f8459ee88891() {
  function_1079439585d3332f();
  var_d2de7b546853c213 = {
    #var_1bdb0e1fd1eb5a1c: 0, #circleindex: isDefined(level.br_circle) ? level.br_circle.circleindex : 0, #var_b67a29fd754f5bbb: 0, #dangerradius: 0, #dangerorigin: undefined, #var_cc6780fc3aca6efc: level.var_94ab8385b2c28a99.var_5e179e8a8fc38942, #var_6de6665ee743ab43: level.var_94ab8385b2c28a99.var_bfbcf6b143ee6c9f, #var_ecc42706312d0d18: [], #var_a1ccae5b2e95b697: level.var_94ab8385b2c28a99.var_a0f20434e13b93ef
  };

  if(!level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f) {
    var_d2de7b546853c213.var_a1ccae5b2e95b697 = level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e;
    var_d2de7b546853c213.var_ecc42706312d0d18 = level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1;
    var_d2de7b546853c213.dangerorigin = level.var_94ab8385b2c28a99.var_109aac7f8126fa00;
    var_d2de7b546853c213.dangerradius = level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74;
    var_d2de7b546853c213.var_b67a29fd754f5bbb = level.var_94ab8385b2c28a99.var_1e35b227b30df6fc;
    var_d2de7b546853c213.circleindex = level.var_94ab8385b2c28a99.var_3590e99033f2c157;
    var_d2de7b546853c213.var_1bdb0e1fd1eb5a1c = isDefined(var_d2de7b546853c213.dangerorigin) && var_d2de7b546853c213.var_b67a29fd754f5bbb > 0;
  }

  return var_d2de7b546853c213;
}

function private function_7f9a455c6eb166ab() {
  level.var_94ab8385b2c28a99.var_5e179e8a8fc38942 = level.var_94ab8385b2c28a99.var_4079be14911ebeeb > 0 ? max(1, level.var_94ab8385b2c28a99.var_4079be14911ebeeb) : 0;
  level.var_94ab8385b2c28a99.var_bfbcf6b143ee6c9f = [];
  level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = [];
  level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = [];
  level.var_94ab8385b2c28a99.var_109aac7f8126fa00 = undefined;
  level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74 = 0;
  level.var_94ab8385b2c28a99.var_1e35b227b30df6fc = 0;
  level.var_94ab8385b2c28a99.var_3590e99033f2c157 = undefined;
}

function private function_1079439585d3332f() {
  currentcircleindex = isDefined(level.br_circle) ? level.br_circle.circleindex : 0;

  if(level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = level.var_94ab8385b2c28a99.var_a0f20434e13b93ef;
    level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = [];
    level.var_94ab8385b2c28a99.var_109aac7f8126fa00 = undefined;
    level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74 = 0;
    level.var_94ab8385b2c28a99.var_1e35b227b30df6fc = 0;
    level.var_94ab8385b2c28a99.var_3590e99033f2c157 = currentcircleindex;
    return;
  }

  if(level.var_94ab8385b2c28a99.var_3590e99033f2c157 == currentcircleindex && isDefined(level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e) && isDefined(level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1)) {
    return;
  }

  if(!isDefined(level.br_circle)) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = arraycopy(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef);
    level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = [];
    level.var_94ab8385b2c28a99.var_109aac7f8126fa00 = undefined;
    level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74 = 0;
    level.var_94ab8385b2c28a99.var_1e35b227b30df6fc = 0;
    level.var_94ab8385b2c28a99.var_3590e99033f2c157 = currentcircleindex;
    return;
  }

  dangerorigin = br_circle::getdangercircleorigin();
  dangerradius = br_circle::getdangercircleradius();

  if(!isDefined(dangerorigin) || dangerradius <= 0) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = arraycopy(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef);
    level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = [];
    level.var_94ab8385b2c28a99.var_109aac7f8126fa00 = undefined;
    level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74 = 0;
    level.var_94ab8385b2c28a99.var_1e35b227b30df6fc = 0;
    level.var_94ab8385b2c28a99.var_3590e99033f2c157 = undefined;
    return;
  }

  var_cbea70f7a341c08a = function_5e9d3bf49a06fc6(dangerorigin, dangerradius);
  level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = var_cbea70f7a341c08a.var_a1ccae5b2e95b697;
  level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = var_cbea70f7a341c08a.var_ecc42706312d0d18;
  level.var_94ab8385b2c28a99.var_109aac7f8126fa00 = dangerorigin;
  level.var_94ab8385b2c28a99.var_19ae45bbc5b41e74 = dangerradius;
  level.var_94ab8385b2c28a99.var_1e35b227b30df6fc = var_cbea70f7a341c08a.var_b67a29fd754f5bbb;
  level.var_94ab8385b2c28a99.var_3590e99033f2c157 = currentcircleindex;
}

function private function_5e9d3bf49a06fc6(dangerorigin, dangerradius) {
  var_cbea70f7a341c08a = {
    #var_b67a29fd754f5bbb: dangerradius * dangerradius, #var_ecc42706312d0d18: [], #var_a1ccae5b2e95b697: []
  };

  foreach(cache in level.var_94ab8385b2c28a99.var_a0f20434e13b93ef) {
    if(function_a8424d3233eb384f(cache.origin, dangerorigin, var_cbea70f7a341c08a.var_b67a29fd754f5bbb)) {
      var_cbea70f7a341c08a.var_a1ccae5b2e95b697[var_cbea70f7a341c08a.var_a1ccae5b2e95b697.size] = cache;
      continue;
    }

    var_cbea70f7a341c08a.var_ecc42706312d0d18[var_cbea70f7a341c08a.var_ecc42706312d0d18.size] = cache;
  }

  return var_cbea70f7a341c08a;
}

function private function_a8424d3233eb384f(point, dangerorigin, var_b67a29fd754f5bbb) {
  if(var_b67a29fd754f5bbb <= 0) {
    return true;
  }

  return distance2dsquared(point, dangerorigin) <= var_b67a29fd754f5bbb;
}

function private function_d4cff8a308be6438(cache) {
  var_e3ae39b24a8141c1 = level.var_94ab8385b2c28a99.var_5e179e8a8fc38942;

  if(var_e3ae39b24a8141c1 > 0) {
    function_c52cf5937159dfe7(level.var_94ab8385b2c28a99.var_bfbcf6b143ee6c9f, cache, var_e3ae39b24a8141c1);
  }

  if(level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f || !(isDefined(level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e) && isDefined(level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1))) {
    return;
  }

  currentcircleindex = isDefined(level.br_circle) ? level.br_circle.circleindex : 0;

  if(level.var_94ab8385b2c28a99.var_3590e99033f2c157 != currentcircleindex) {
    return;
  }

  if(function_a8424d3233eb384f(cache.origin, level.var_94ab8385b2c28a99.var_109aac7f8126fa00, level.var_94ab8385b2c28a99.var_1e35b227b30df6fc)) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e[level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e.size] = cache;
    return;
  }

  level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1[level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1.size] = cache;
}

function private function_c9529eef0294d3fa(cache) {
  var_e3ae39b24a8141c1 = level.var_94ab8385b2c28a99.var_5e179e8a8fc38942;

  if(var_e3ae39b24a8141c1 > 0) {
    function_b0d307a0d0990b1b(level.var_94ab8385b2c28a99.var_bfbcf6b143ee6c9f, cache, var_e3ae39b24a8141c1);
  }

  if(level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f || !(isDefined(level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e) && isDefined(level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1))) {
    return;
  }

  currentcircleindex = isDefined(level.br_circle) ? level.br_circle.circleindex : 0;

  if(level.var_94ab8385b2c28a99.var_3590e99033f2c157 != currentcircleindex) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = arrayremove(level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e, cache);
    level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = arrayremove(level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1, cache);
    return;
  }

  if(function_a8424d3233eb384f(cache.origin, level.var_94ab8385b2c28a99.var_109aac7f8126fa00, level.var_94ab8385b2c28a99.var_1e35b227b30df6fc)) {
    level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e = arrayremove(level.var_94ab8385b2c28a99.var_ffeb83b29ba43c8e, cache);
    return;
  }

  level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1 = arrayremove(level.var_94ab8385b2c28a99.var_a9a863a86f9b2a1, cache);
}

function private function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93 = undefined) {
  if(!isDefined(var_f5d567daa57e3e93) || !var_f5d567daa57e3e93.size) {
    return false;
  }

  foreach(var_fb939d7456b03252 in var_f5d567daa57e3e93) {
    if(var_fb939d7456b03252 == cache) {
      return true;
    }
  }

  return false;
}

function private function_b666d518f3bd15df(caches, var_fbf0f266b67de556, var_f5d567daa57e3e93 = undefined) {
  if(!caches.size) {
    return;
  }

  startindex = randomint(caches.size);

  for(offset = 0; offset < caches.size; offset++) {
    cache = caches[(startindex + offset) % caches.size];

    if(function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93) || function_e9cfe3bea512e412(cache, var_fbf0f266b67de556)) {
      continue;
    }

    return cache;
  }
}

function private function_8653ab42dabdd2e3(var_80bfe8b1a7e67c58, var_ef3b5bcd90b68b13, droporigin, dropheight, var_665ef687359d7f72, var_862f398e80cb8798, var_1e5f0b9c8603ca4d) {
  if(level.var_94ab8385b2c28a99.var_11cc17f5a555ff86.size == 0) {
    var_dbac95d0dff7e938 = level.var_94ab8385b2c28a99.var_621b890d4a646c41;
  } else {
    poi = poi::poi_findpoioriginisin(droporigin);
    poiname = poi::function_356e66e91a150a02(poi);
    var_dbac95d0dff7e938 = level.var_94ab8385b2c28a99.var_11cc17f5a555ff86[getxhash(poiname)].overrides ?? level.var_94ab8385b2c28a99.var_621b890d4a646c41;
  }

  overridestruct = {
    #droplocationtype: "map_center", #extradata: {
      #var_e3f3bcf1714cf46e: var_ef3b5bcd90b68b13.var_b39fb7d7204b8935, #var_862f398e80cb8798: var_862f398e80cb8798, #var_311353120c9ce395: var_dbac95d0dff7e938.var_346b07d129d2d8f8, #var_f7897b5ee9ec7ffb: var_dbac95d0dff7e938.var_328f74f22390f516, #var_cf54e5b423652c8e: var_dbac95d0dff7e938.var_ceda19e9baa0dab9, #var_fa16e498496647f9: var_dbac95d0dff7e938.var_a3fbec9b096364d4, #var_4db60f8220ae9e28: var_dbac95d0dff7e938.var_38236c2f495de39b, #var_85377ffd195d8d13: var_dbac95d0dff7e938.var_a3f427622d11ba36, #var_2cbebc93d68bfefd: var_dbac95d0dff7e938.var_dc7f6abf2e8019d8, #var_599c89611404fc2d: !var_1e5f0b9c8603ca4d && level.var_94ab8385b2c28a99.var_bc85d1d49753d773, #skipdrop: var_665ef687359d7f72 && !var_dbac95d0dff7e938.var_d12f481a1e217674, #var_665ef687359d7f72: var_665ef687359d7f72
    }, #dropheight: dropheight ?? randomfloatrange(var_dbac95d0dff7e938.var_c6261f16effcb1d4, var_dbac95d0dff7e938.var_e5026fc1d8a56286), #droporigin: droporigin
  };
  thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(var_80bfe8b1a7e67c58, undefined, undefined, overridestruct);
}

function private function_2c67fbd8bbe65582(player, var_d2de7b546853c213, var_fbf0f266b67de556 = undefined) {
  return function_b291647086b54f0d(player.origin, var_d2de7b546853c213, var_fbf0f266b67de556, undefined);
}

function private function_b291647086b54f0d(var_dacca04996fbcdf5, var_d2de7b546853c213, var_fbf0f266b67de556, var_fddc2a13c2004f8b, var_d4f67093a0381e16 = undefined, var_e8a264382f377112 = 0) {
  var_e1098f30a8a54307 = 0;
  var_a1ccae5b2e95b697 = var_d2de7b546853c213.var_a1ccae5b2e95b697;
  var_ecc42706312d0d18 = var_d2de7b546853c213.var_ecc42706312d0d18;
  var_6de6665ee743ab43 = var_d2de7b546853c213.var_6de6665ee743ab43;
  dangerorigin = var_d2de7b546853c213.dangerorigin;
  dangerradius = var_d2de7b546853c213.dangerradius;
  var_b67a29fd754f5bbb = var_d2de7b546853c213.var_b67a29fd754f5bbb;
  var_f5d567daa57e3e93 = [];
  maxdistance = var_fddc2a13c2004f8b ?? level.var_94ab8385b2c28a99.var_4079be14911ebeeb;
  var_362233aa0d0d2241 = isDefined(var_d4f67093a0381e16) && var_e8a264382f377112 > 0;
  var_4bbdd064db9947d7 = var_362233aa0d0d2241 ? max(1, var_e8a264382f377112 - 780) : 0;

  while(true) {
    if(!var_a1ccae5b2e95b697.size) {
      if(!level.var_94ab8385b2c28a99.var_116a7891549bb55f || !var_ecc42706312d0d18.size) {
        return;
      }

      cache = function_b666d518f3bd15df(var_ecc42706312d0d18, var_fbf0f266b67de556, var_f5d567daa57e3e93);
      var_e1098f30a8a54307 = 1;
    } else if(var_362233aa0d0d2241) {
      cache = function_bb95a306e9cbdfa8(var_a1ccae5b2e95b697, var_dacca04996fbcdf5, maxdistance, var_6de6665ee743ab43, var_d2de7b546853c213.var_cc6780fc3aca6efc, var_fbf0f266b67de556, var_d2de7b546853c213.var_1bdb0e1fd1eb5a1c, dangerorigin, var_b67a29fd754f5bbb, var_f5d567daa57e3e93);
    } else {
      cache = function_5400510d486e6d36(var_a1ccae5b2e95b697, var_dacca04996fbcdf5, maxdistance, var_6de6665ee743ab43, var_d2de7b546853c213.var_cc6780fc3aca6efc, var_fbf0f266b67de556, var_d2de7b546853c213.var_1bdb0e1fd1eb5a1c, dangerorigin, var_b67a29fd754f5bbb, var_f5d567daa57e3e93);

      if(!isDefined(cache) && level.var_94ab8385b2c28a99.var_388052d3e139ed54 > 0 && isDefined(level.var_94ab8385b2c28a99.var_4ea96ab988978b8) && gettime() - level.var_94ab8385b2c28a99.var_4ea96ab988978b8 >= level.var_94ab8385b2c28a99.var_388052d3e139ed54 * 1000 && var_ecc42706312d0d18.size) {
        cache = function_b666d518f3bd15df(var_ecc42706312d0d18, var_fbf0f266b67de556, var_f5d567daa57e3e93);

        if(isDefined(cache)) {
          var_e1098f30a8a54307 = 1;
        }
      }
    }

    if(!isDefined(cache)) {
      return;
    }

    if(var_e1098f30a8a54307) {
      droporigin = br_circle::getrandompointinboundscircle(dangerorigin, dangerradius, 0.25, 0.75, 1, 1, 1);
    } else if(var_362233aa0d0d2241) {
      droporigin = utility::function_7afe366c29a77c34(var_d4f67093a0381e16, var_4bbdd064db9947d7);
    } else {
      droporigin = utility::function_7afe366c29a77c34(cache.origin, level.var_94ab8385b2c28a99.var_e876b64823b1a173);
    }

    if(!function_a0b4734bc08cf51c(level.var_94ab8385b2c28a99.var_e79621abdda9125f, droporigin)) {
      break;
    }

    var_f5d567daa57e3e93[var_f5d567daa57e3e93.size] = cache;
    var_e1098f30a8a54307 = 0;
  }

  level.var_94ab8385b2c28a99.var_a0f20434e13b93ef = arrayremove(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef, cache);
  function_c9529eef0294d3fa(cache);
  var_1820fde71e6fb0d4 = level.var_94ab8385b2c28a99.var_803f0a47efa17f45[getxhash(cache.type)];
  level.var_94ab8385b2c28a99.var_4ea96ab988978b8 = gettime();
  function_d06224ddfe6dabbd(droporigin);
  function_8653ab42dabdd2e3(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, var_1820fde71e6fb0d4, droporigin);
  return cache;
}

function private function_5400510d486e6d36(caches, point, maxdistance, var_6de6665ee743ab43 = undefined, var_e3ae39b24a8141c1 = 0, var_fbf0f266b67de556 = undefined, var_1bdb0e1fd1eb5a1c = 0, dangerorigin = undefined, var_b67a29fd754f5bbb = 0, var_f5d567daa57e3e93 = undefined) {
  if(!caches.size) {
    return;
  }

  maxdistancesq = maxdistance * maxdistance;
  bestcache = undefined;
  bestdistsq = maxdistancesq;

  if(isDefined(var_6de6665ee743ab43) && var_e3ae39b24a8141c1 > 0 && maxdistance > 0) {
    var_35071a59f7022de2 = int(ceil(maxdistance / var_e3ae39b24a8141c1));
    var_510ad76f32e3fbac = int(floor(point[0] / var_e3ae39b24a8141c1));
    var_510ad86f32e3fddf = int(floor(point[1] / var_e3ae39b24a8141c1));

    for(x = var_510ad76f32e3fbac - var_35071a59f7022de2; x <= var_510ad76f32e3fbac + var_35071a59f7022de2; x++) {
      for(y = var_510ad86f32e3fddf - var_35071a59f7022de2; y <= var_510ad86f32e3fddf + var_35071a59f7022de2; y++) {
        var_656a18542bf13f83 = var_6de6665ee743ab43[x][y];

        if(!var_656a18542bf13f83) {
          continue;
        }

        foreach(cache in var_656a18542bf13f83) {
          if(function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93) || var_1bdb0e1fd1eb5a1c && !function_a8424d3233eb384f(cache.origin, dangerorigin, var_b67a29fd754f5bbb) || function_e9cfe3bea512e412(cache, var_fbf0f266b67de556)) {
            continue;
          }

          distsq = distance2dsquared(cache.origin, point);

          if(distsq <= bestdistsq) {
            bestdistsq = distsq;
            bestcache = cache;
          }
        }
      }
    }

    return bestcache;
  }

  foreach(cache in caches) {
    if(function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93) || function_e9cfe3bea512e412(cache, var_fbf0f266b67de556)) {
      continue;
    }

    distsq = distance2dsquared(cache.origin, point);

    if(distsq <= bestdistsq) {
      bestdistsq = distsq;
      bestcache = cache;
    }
  }

  return bestcache;
}

function private function_bb95a306e9cbdfa8(caches, point, maxdistance, var_6de6665ee743ab43 = undefined, var_e3ae39b24a8141c1 = 0, var_fbf0f266b67de556 = undefined, var_1bdb0e1fd1eb5a1c = 0, dangerorigin = undefined, var_b67a29fd754f5bbb = 0, var_f5d567daa57e3e93 = undefined) {
  if(!caches.size) {
    return;
  }

  maxdistancesq = maxdistance * maxdistance;
  var_d191a204f5ebdac8 = [];

  if(isDefined(var_6de6665ee743ab43) && var_e3ae39b24a8141c1 > 0 && maxdistance > 0) {
    var_35071a59f7022de2 = int(ceil(maxdistance / var_e3ae39b24a8141c1));
    var_510ad76f32e3fbac = int(floor(point[0] / var_e3ae39b24a8141c1));
    var_510ad86f32e3fddf = int(floor(point[1] / var_e3ae39b24a8141c1));

    for(x = var_510ad76f32e3fbac - var_35071a59f7022de2; x <= var_510ad76f32e3fbac + var_35071a59f7022de2; x++) {
      for(y = var_510ad86f32e3fddf - var_35071a59f7022de2; y <= var_510ad86f32e3fddf + var_35071a59f7022de2; y++) {
        var_656a18542bf13f83 = var_6de6665ee743ab43[x][y];

        if(!var_656a18542bf13f83) {
          continue;
        }

        foreach(cache in var_656a18542bf13f83) {
          if(function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93) || var_1bdb0e1fd1eb5a1c && !function_a8424d3233eb384f(cache.origin, dangerorigin, var_b67a29fd754f5bbb) || function_e9cfe3bea512e412(cache, var_fbf0f266b67de556)) {
            continue;
          }

          distsq = distance2dsquared(cache.origin, point);

          if(distsq <= maxdistancesq) {
            var_d191a204f5ebdac8[var_d191a204f5ebdac8.size] = cache;
          }
        }
      }
    }
  } else {
    foreach(cache in caches) {
      if(function_d7bc30eb6a574c1e(cache, var_f5d567daa57e3e93) || function_e9cfe3bea512e412(cache, var_fbf0f266b67de556)) {
        continue;
      }

      distsq = distance2dsquared(cache.origin, point);

      if(distsq <= maxdistancesq) {
        var_d191a204f5ebdac8[var_d191a204f5ebdac8.size] = cache;
      }
    }
  }

  if(!var_d191a204f5ebdac8.size) {
    return;
  }

  return var_d191a204f5ebdac8[randomint(var_d191a204f5ebdac8.size)];
}

function private function_c8505c98da9172dd() {
  if(locksandkeys::function_9894956c856a7904(self.origin)) {
    return true;
  }

  if(br_bunker_utility::function_5f3fda39a064e862(self.origin)) {
    return true;
  }

  if(br_scavenger_quest::function_9e34ff6f77321bef(self.origin)) {
    return true;
  }

  return false;
}

function private function_c52cf5937159dfe7(var_6de6665ee743ab43, cache, var_e3ae39b24a8141c1) {
  var_510ad76f32e3fbac = int(floor(cache.origin[0] / var_e3ae39b24a8141c1));
  var_510ad86f32e3fddf = int(floor(cache.origin[1] / var_e3ae39b24a8141c1));

  if(!isDefined(var_6de6665ee743ab43[var_510ad76f32e3fbac])) {
    var_6de6665ee743ab43[var_510ad76f32e3fbac] = [];
  }

  if(!isDefined(var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf])) {
    var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf] = [];
  }

  var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf][var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf].size] = cache;
}

function private function_b0d307a0d0990b1b(var_6de6665ee743ab43, cache, var_e3ae39b24a8141c1) {
  var_510ad76f32e3fbac = int(floor(cache.origin[0] / var_e3ae39b24a8141c1));
  var_510ad86f32e3fddf = int(floor(cache.origin[1] / var_e3ae39b24a8141c1));
  var_656a18542bf13f83 = var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf];

  if(!var_656a18542bf13f83) {
    return;
  }

  var_656a18542bf13f83 = arrayremove(var_656a18542bf13f83, cache);

  if(!var_656a18542bf13f83.size) {
    var_6de6665ee743ab43[var_510ad76f32e3fbac][var_510ad86f32e3fddf] = undefined;
  }
}

function private function_9cd34f662e07096a(cache) {
  cache.var_8759d09803cadaf3 = int(floor(cache.origin[0] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  cache.var_8759cf9803cad8c0 = int(floor(cache.origin[1] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
}

function private function_c34a742afe31c9aa(var_2776f4fc58fc4e76, origin, var_e3ae39b24a8141c1, mindistancesq) {
  var_510ad76f32e3fbac = int(floor(origin[0] / var_e3ae39b24a8141c1));
  var_510ad86f32e3fddf = int(floor(origin[1] / var_e3ae39b24a8141c1));

  for(x = var_510ad76f32e3fbac - 1; x <= var_510ad76f32e3fbac + 1; x++) {
    for(y = var_510ad86f32e3fddf - 1; y <= var_510ad86f32e3fddf + 1; y++) {
      var_656a18542bf13f83 = var_2776f4fc58fc4e76[x][y];

      if(!var_656a18542bf13f83) {
        continue;
      }

      foreach(var_36ae73b4ebcdf946 in var_656a18542bf13f83) {
        delta = origin - var_36ae73b4ebcdf946.origin;
        distsq = delta[0] * delta[0] + delta[1] * delta[1];

        if(distsq <= mindistancesq) {
          return true;
        }
      }
    }
  }

  return false;
}

function private function_94d6d44e45ece601(var_2776f4fc58fc4e76, var_e3ae39b24a8141c1, mindistancesq) {
  contents = level.var_94ab8385b2c28a99.var_8b7ac7e1495fbe5d;
  var_2d366af32606e4f7 = self.origin + (0, 0, 30);

  if(!trace::ray_trace_passed(var_2d366af32606e4f7, var_2d366af32606e4f7 + (0, 0, 3000), undefined, contents)) {
    return false;
  }

  if(mindistancesq > 0 && function_c34a742afe31c9aa(var_2776f4fc58fc4e76, self.origin, var_e3ae39b24a8141c1, mindistancesq)) {
    return false;
  }

  return true;
}

function private function_731df381cfd669f9() {
  level endon(#"game_ended");

  if(!level.var_94ab8385b2c28a99.var_9916edc752ef3a6e) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  level thread function_d94ed7ce5f29cda8();

  while(level.var_94ab8385b2c28a99.var_cb5827cae50e8644.size - 1 > level.br_circle.circleindex) {
    level waittill(#"br_circle_set");
    level thread function_646ee72eb8122dc1();
  }
}

function private function_d94ed7ce5f29cda8() {
  kiosks = common_kiosk::function_5c2447fa1580c330();

  foreach(kiosk in kiosks) {
    if(!isDefined(kiosk)) {
      continue;
    }

    if(!level.var_94ab8385b2c28a99.var_12932a65bebc4852 && kiosk getscriptableisreserved()) {
      continue;
    }

    kiosk.var_79d57f30d776cf31 = 1;
    common_kiosk::function_cd2eb56f7058384a(kiosk);
    kiosk setscriptablepartstate("br_plunder_box", "hidden");
  }
}

function private function_646ee72eb8122dc1() {
  level endon(#"game_ended");
  circleindex = level.br_circle.circleindex;
  Wave = level.var_94ab8385b2c28a99.var_cb5827cae50e8644[circleindex];
  function_6c0a1e2f046a8a96(level.var_94ab8385b2c28a99.var_63e951522e470ce);
  level.var_94ab8385b2c28a99.var_63e951522e470ce = undefined;

  if(!isDefined(Wave) || Wave.count <= 0) {
    return;
  }

  if(circleindex >= level.br_level.br_circlecenters.size) {
    return;
  }

  circlecenter = level.br_level.br_circlecenters[circleindex];
  circleradius = level.br_level.br_circleradii[circleindex];
  var_b93c3fd05771762d = function_420a4e06ba04f5f3(circlecenter, circleradius);
  var_1ca95b6c01b30b9b = min(var_b93c3fd05771762d.size, Wave.count);

  if(var_1ca95b6c01b30b9b <= 0) {
    return;
  }

  var_52a6784e72804e64 = [];
  var_3e688ee00a50a588 = {
    #var_e443d15d899d656b: [], #entries: [], #var_629345ddcae52860: Wave.var_629345ddcae52860, #circleindex: circleindex, #waveid: level.var_94ab8385b2c28a99.var_ad3b5c2032eff2a2
  };
  level.var_94ab8385b2c28a99.var_ad3b5c2032eff2a2++;

  for(i = 0; i < var_1ca95b6c01b30b9b; i++) {
    droporigin = undefined;

    for(j = 0; j < var_b93c3fd05771762d.size; j++) {
      candidate = var_b93c3fd05771762d[j];
      var_cc6e0601495a342c = function_c44b31a67523b336(var_52a6784e72804e64, candidate.origin, level.var_94ab8385b2c28a99.var_c22e4119a84057e0);

      if(var_cc6e0601495a342c.size == 0) {
        droporigin = candidate.origin;
        var_b93c3fd05771762d = arrayremove(var_b93c3fd05771762d, candidate);
        break;
      }
    }

    if(!isDefined(droporigin)) {
      droporigin = br_circle::getrandompointincurrentcircle(0, 0.9);
    }

    var_52a6784e72804e64[var_52a6784e72804e64.size] = candidate;
    targetid = br_deployable_kiosk::function_4ea13304e302cf2a(droporigin, (0, 0, 0), &function_e2e6e5f5c8fc64c1);
    entry = {
      #var_309258dbcc63b2b6: 0, #droporigin: droporigin, #targetid: targetid, #entryindex: var_3e688ee00a50a588.entries.size
    };
    var_3e688ee00a50a588.entries[var_3e688ee00a50a588.entries.size] = entry;
    var_3e688ee00a50a588.var_e443d15d899d656b[targetid] = entry;
  }

  if(!var_3e688ee00a50a588.entries.size) {
    return;
  }

  level.var_94ab8385b2c28a99.var_63e951522e470ce = var_3e688ee00a50a588;

  for(i = 0; i < var_3e688ee00a50a588.entries.size; i++) {
    if(!isDefined(level.var_94ab8385b2c28a99.var_63e951522e470ce) || level.var_94ab8385b2c28a99.var_63e951522e470ce.waveid != var_3e688ee00a50a588.waveid) {
      break;
    }

    entry = var_3e688ee00a50a588.entries[i];

    if(!entry.var_309258dbcc63b2b6) {
      function_12f02cb3f2d980d(var_3e688ee00a50a588, entry);
    }

    if(i < var_3e688ee00a50a588.entries.size - 1) {
      wait var_3e688ee00a50a588.var_629345ddcae52860;
    }
  }

  if(isDefined(level.var_94ab8385b2c28a99.var_63e951522e470ce) && level.var_94ab8385b2c28a99.var_63e951522e470ce.waveid == var_3e688ee00a50a588.waveid) {
    level.var_94ab8385b2c28a99.var_63e951522e470ce = undefined;
  }
}

function private function_420a4e06ba04f5f3(var_6238966a1e9b8e6, safecircleradius) {
  var_3f3258d15620f60f = common_kiosk::function_21e181699df32d49();

  if(!var_3f3258d15620f60f.size) {
    return [];
  }

  var_f6eb4078b92a9cb7 = function_c44b31a67523b336(var_3f3258d15620f60f, var_6238966a1e9b8e6, safecircleradius);
  available = [];

  foreach(pos in var_f6eb4078b92a9cb7) {
    var_cc6e0601495a342c = function_c44b31a67523b336(level.var_94ab8385b2c28a99.kiosks, pos.origin, level.var_94ab8385b2c28a99.var_c22e4119a84057e0);

    if(var_cc6e0601495a342c.size == 0) {
      available[available.size] = pos;
    }
  }

  return arrayrandomize(available);
}

function private function_6c0a1e2f046a8a96(var_3e688ee00a50a588) {
  if(!isDefined(var_3e688ee00a50a588)) {
    return;
  }

  foreach(entry in var_3e688ee00a50a588.entries) {
    if(entry.var_309258dbcc63b2b6) {
      continue;
    }

    br_deployable_kiosk::function_27d286fdbdd37401(entry.targetid);
  }
}

function private function_12f02cb3f2d980d(var_3e688ee00a50a588, entry) {
  if(!(isDefined(var_3e688ee00a50a588) && isDefined(entry)) || entry.var_309258dbcc63b2b6) {
    return false;
  }

  if(level.br_circle.circleindex != var_3e688ee00a50a588.circleindex) {
    return false;
  }

  target = br_deployable_kiosk::function_3cf3d8098e05c9d7(entry.targetid);

  if(!isDefined(target) || !target.var_9aaebddcbd952541) {
    var_3e688ee00a50a588.var_e443d15d899d656b[entry.targetid] = undefined;
    return false;
  }

  entry.var_309258dbcc63b2b6 = 1;
  var_3e688ee00a50a588.entries[entry.entryindex] = entry;
  var_3e688ee00a50a588.var_e443d15d899d656b[entry.targetid] = entry;
  br_deployable_kiosk::function_9e519e111860d00f(undefined, entry.droporigin, 1, level.var_94ab8385b2c28a99.var_b2b975eb295e67e, level.var_94ab8385b2c28a99.var_bc85d1d49753d773, entry.targetid);
  return true;
}

function private function_e2e6e5f5c8fc64c1(targetid) {
  var_3e688ee00a50a588 = level.var_94ab8385b2c28a99.var_63e951522e470ce;

  if(!(isDefined(targetid) && isDefined(var_3e688ee00a50a588))) {
    return false;
  }

  entry = var_3e688ee00a50a588.var_e443d15d899d656b[targetid];

  if(!isDefined(entry)) {
    return false;
  }

  return function_12f02cb3f2d980d(var_3e688ee00a50a588, entry);
}

function private function_227f2bbab85cbeb3() {
  level endon(#"game_ended");

  if(!level.var_94ab8385b2c28a99.var_d7e91e356bf9ca50.size) {
    return;
  }

  flags::function_2f3408423ccc9b2e(#"hash_3a6a7fdfd9bd6269");

  if(!function_ad19a9fbcd64192c()) {
    flags::function_2f3408423ccc9b2e("br_ready_to_jump");
  }

  while(true) {
    level thread function_9a31a826dbefbb46();
    level waittill(#"br_circle_set");
  }
}

function private function_9a31a826dbefbb46() {
  circleindex = level.br_circle.circleindex;
  var_9de34d4c762e5fa5 = level.var_94ab8385b2c28a99.var_d7e91e356bf9ca50[circleindex];

  if(!var_9de34d4c762e5fa5) {
    return;
  }

  var_e830706bc569b74a = int(level.var_94ab8385b2c28a99.var_f5dec3101007d7d3 * var_9de34d4c762e5fa5.var_69784703cedf97fb);

  if(!var_e830706bc569b74a) {
    return;
  }

  if(!isDefined(level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2)) {
    return;
  }

  startindex = level.var_94ab8385b2c28a99.var_c34a04f3770c2345 ?? 0;
  var_7aff947a3b48590c = 0;

  for(i = 0; i < var_e830706bc569b74a; i++) {
    cacheindex = startindex + i;

    if(cacheindex >= level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2.size) {
      break;
    }

    cache = level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2[cacheindex];
    level.var_94ab8385b2c28a99.var_a0f20434e13b93ef[level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size] = cache;
    function_d4cff8a308be6438(cache);
    var_7aff947a3b48590c++;
  }

  if(!var_7aff947a3b48590c) {
    return;
  }

  level.var_94ab8385b2c28a99.var_c34a04f3770c2345 = startindex + var_7aff947a3b48590c;

  if(level.var_94ab8385b2c28a99.var_c34a04f3770c2345 >= level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2.size) {
    level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2 = undefined;
  }

  level notify(#"hash_def605264cfe3d76");
}

function private function_4aed1b1d15dbe231() {
  level waittill(#"game_ended");
  telemetry = level.var_94ab8385b2c28a99.telemetry;
  var_d47ab55bfbb17c50 = function_10c6494784474a39();

  if(level.var_94ab8385b2c28a99.var_229c4d2940cc8413) {
    totalspawned = telemetry.var_64cf1ff93713217d + telemetry.var_3fd4fb097c510f93 + telemetry.var_c35878820e8392bc;
    var_caee5e04900a674b = telemetry.var_61c7f623ab3a1a70 + telemetry.var_80ec86b393056146 + telemetry.var_a598f061d3b42889;
    var_b9279ba3bea7d118 = telemetry.var_39162a6e452b334b + telemetry.var_548f43e4a4515465 + telemetry.var_2a9d4b08cc231baa;
    logstring("br_lootdrone telemetry :: spawned total=" + totalspawned + " regular =" + telemetry.var_64cf1ff93713217d + " filler =" + telemetry.var_3fd4fb097c510f93 + " kiosks =" + telemetry.var_c35878820e8392bc);
    logstring("br_lootdrone telemetry :: destroyed total=" + var_caee5e04900a674b + " regular =" + telemetry.var_61c7f623ab3a1a70 + " filler =" + telemetry.var_80ec86b393056146 + " kiosks =" + telemetry.var_a598f061d3b42889 + " delivered total=" + var_b9279ba3bea7d118 + " regular =" + telemetry.var_39162a6e452b334b + " filler =" + telemetry.var_548f43e4a4515465 + " kiosks =" + telemetry.var_2a9d4b08cc231baa);
    logstring("br_lootdrone telemetry :: left_without_delivery=" + telemetry.var_88c020c31e7555f0 + " caches_cleaned_for_slots=" + telemetry.var_caec3e8e99052b75 + " opened =" + telemetry.var_c321f05a95173c8 + " closed =" + telemetry.var_a088f263f19a6fb1 + " active_airborne_at_end=" + var_d47ab55bfbb17c50 + " tracked_filler_caches_at_end=" + level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b.size);
  }

  dlog_recordevent("dlog_event_br_lootdrone_match_end", ["regular_spawn", telemetry.var_64cf1ff93713217d, "filler_spawn", telemetry.var_3fd4fb097c510f93, "kiosk_spawn", telemetry.var_c35878820e8392bc, "regular_destroyed", telemetry.var_61c7f623ab3a1a70, "filler_destroyed", telemetry.var_80ec86b393056146, "kiosk_destroyed", telemetry.var_a598f061d3b42889, "opened_caches_cleaned", telemetry.var_c321f05a95173c8, "closed_caches_cleaned", telemetry.var_a088f263f19a6fb1, "active_drones_end", var_d47ab55bfbb17c50]);
}

function private function_3c7e87469c5b1c89(drone) {
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_48f7c811727686a2 = drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.var_48f7c811727686a2;

  if(!(behaviorsettings.type == #"hash_d03933715f9746cc" && var_48f7c811727686a2)) {
    extradata = drone.var_43afd42204b001ce.extradata;

    if(extradata.var_665ef687359d7f72) {
      level.var_94ab8385b2c28a99.telemetry.var_3fd4fb097c510f93++;
    } else {
      level.var_94ab8385b2c28a99.telemetry.var_64cf1ff93713217d++;
    }
  }

  if(behaviorsettings.type != #"hash_d03933715f9746cc") {
    return;
  }

  level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5 = function_5713d46873b29625(level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5);
  level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5[level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5.size] = drone;

  if(var_48f7c811727686a2) {
    drone.var_904083cc887feb96 = var_48f7c811727686a2.var_904083cc887feb96;
    calloutmarkerping::function_9bd4bf4f8fe74b16(var_48f7c811727686a2, drone.allyobjid, 6);
    var_48f7c811727686a2 freescriptable();
    drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.var_48f7c811727686a2 = undefined;
  }
}

function private function_12e66e75a4671a5f(drone, eattacker) {
  if(isDefined(eattacker)) {
    if(isPlayer(eattacker)) {
      drone.package thread function_e402fc89335d03f9(eattacker, drone.var_43afd42204b001ce.extradata.var_e3f3bcf1714cf46e);
    }

    return;
  }

  function_2f19d41cb9e10379(drone, #"dropped");

  extradata = drone.var_43afd42204b001ce.extradata;

  if(extradata.iskiosk) {
    level.var_94ab8385b2c28a99.telemetry.var_2a9d4b08cc231baa++;
    return;
  }

  if(extradata.var_665ef687359d7f72) {
    level.var_94ab8385b2c28a99.telemetry.var_548f43e4a4515465++;
    return;
  }

  level.var_94ab8385b2c28a99.telemetry.var_39162a6e452b334b++;
}

function private function_92ecce849ccd6b80(drone) {
  if(!drone.var_a1e594c2cae42e0b) {
    level.var_94ab8385b2c28a99.telemetry.var_88c020c31e7555f0++;
  }

  function_2f19d41cb9e10379(drone, #"hash_1763543050cd6745");
}

function private function_62126435aa684b9c(drone, eattacker) {
  function_2f19d41cb9e10379(drone, #"destroyed");

  if(drone.var_43afd42204b001ce.extradata.var_665ef687359d7f72) {
    level.var_94ab8385b2c28a99.telemetry.var_80ec86b393056146++;
  } else {
    level.var_94ab8385b2c28a99.telemetry.var_61c7f623ab3a1a70++;
  }

  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(behaviorsettings.type == #"hash_d03933715f9746cc") {
    level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5 = arrayremove(level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5, drone);
    level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5 = function_5713d46873b29625(level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5);
  }

  if(isPlayer(eattacker) && (!drone.var_a1e594c2cae42e0b || level.var_94ab8385b2c28a99.var_ae3587a8e8d911c8)) {
    challenges::function_37e945722d6497f3(eattacker, "lootdrone_destroyed", 1);
  }
}

function private function_6bdd625ec3faa448(drone) {
  level.var_94ab8385b2c28a99.telemetry.var_c35878820e8392bc++;
  br_deployable_kiosk::function_6e9d8ba6cb62d8d7(drone);
}

function private function_f8dddaa9eea3f115(drone, eattacker) {
  level.var_94ab8385b2c28a99.telemetry.var_a598f061d3b42889++;

  if(drone.var_a1e594c2cae42e0b) {
    return;
  }

  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(behaviorsettings.var_8d7e5a7b809e8661 || drone.var_43afd42204b001ce.extradata.skipdrop) {
    br_deployable_kiosk::function_8ae7bc4f3e1e982f(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a);
  }
}

function private function_ce18f613abf8eeaf(drone, eattacker) {
  function_12e66e75a4671a5f(drone, eattacker);
  br_deployable_kiosk::function_14371b8d475c62ca(drone, eattacker);
}

function private function_4da7827748327bbc(drone, eattacker) {
  if(!level.var_94ab8385b2c28a99.var_15dd4500ea25ad81 || drone.var_9d6e5d4deec14357 || drone.var_a1e594c2cae42e0b) {
    return;
  }

  level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5 = function_5713d46873b29625(level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5);

  if(level.var_94ab8385b2c28a99.var_c9d8bc150b3482b5.size >= level.var_94ab8385b2c28a99.var_fddd47311bb3f564) {
    return;
  }

  var_f038d32f67f47aa9 = level.var_94ab8385b2c28a99.var_41734b419eaa2d6e[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58];

  if(!var_f038d32f67f47aa9) {
    return;
  }

  drone.var_9d6e5d4deec14357 = 1;
  drone.var_21cf10766bd21be3 = 1;
  drone thread function_92f2c42bb30c10ac(eattacker, var_f038d32f67f47aa9);
}

function private function_92f2c42bb30c10ac(eattacker, var_f038d32f67f47aa9) {
  scriptable = self;
  owner = scriptable.owner;
  team = scriptable.team;
  droporigin = scriptable.var_43afd42204b001ce.var_838640e7c9cf34be.origin;
  var_4db10a04f1764f03 = scriptable.origin;
  spawnangles = scriptable.angles;
  var_c20b5afc668d6520 = gettime();
  waitframe();
  var_831c87188cefe7ee = gettime() - var_c20b5afc668d6520;
  spawnorigin = isDefined(scriptable) ? scriptable.origin : var_4db10a04f1764f03;
  initialvelocity = var_831c87188cefe7ee > 0 ? (spawnorigin - var_4db10a04f1764f03) * 1000 / var_831c87188cefe7ee : (0, 0, 0);

  if(isDefined(scriptable)) {
    function_a8ef5f61f916de7b(scriptable);
    level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, scriptable);
  } else {
    level.package_airdrop.var_ced97a3033b9b333 = function_5713d46873b29625(level.package_airdrop.var_ced97a3033b9b333);
  }

  level notify(#"hash_b725273b968f9756");
  overridestruct = {
    #extradata: scriptable.var_43afd42204b001ce.extradata, #var_48f7c811727686a2: scriptable, #var_5a1a4638f0b8eae1: initialvelocity, #var_d2feaf1e7079831d: eattacker, #var_b0cf0f4caf0b9499: spawnangles, #var_7084bdfcc2baa617: spawnorigin, #droplocationtype: "map_center", #droporigin: droporigin
  };
  thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(var_f038d32f67f47aa9, owner, team, overridestruct);
}

function private function_540640d9c028fe2e(var_e79621abdda9125f, origin) {
  var_510ad76f32e3fbac = int(floor(origin[0] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  var_510ad86f32e3fddf = int(floor(origin[1] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  return var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf];
}

function private function_9c4c2fd9ec891064(drone) {
  return drone.var_43afd42204b001ce.var_838640e7c9cf34be.origin ?? drone.droplocation ?? drone.origin;
}

function private function_8e98c5fdd396ca4a(origina, originb) {
  return origina[0] == originb[0] && origina[1] == originb[1] && origina[2] == originb[2];
}

function private function_91cee772bae87cb0(var_e79621abdda9125f, origin) {
  if(!isDefined(var_e79621abdda9125f)) {
    return false;
  }

  var_d177f7ddc9a97a6f = function_540640d9c028fe2e(var_e79621abdda9125f, origin);

  if(!var_d177f7ddc9a97a6f) {
    return false;
  }

  foreach(otherorigin in var_d177f7ddc9a97a6f) {
    if(function_8e98c5fdd396ca4a(otherorigin, origin)) {
      return true;
    }
  }

  return false;
}

function private function_760bb69085fa711e(drone, origin) {
  foreach(var_d439d18dd4007896 in level.package_airdrop.var_ced97a3033b9b333) {
    if(!var_d439d18dd4007896 || var_d439d18dd4007896 == drone) {
      continue;
    }

    otherorigin = function_9c4c2fd9ec891064(var_d439d18dd4007896);

    if(function_8e98c5fdd396ca4a(otherorigin, origin)) {
      return true;
    }
  }

  return false;
}

function private function_d06224ddfe6dabbd(origin) {
  var_510ad76f32e3fbac = int(floor(origin[0] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  var_510ad86f32e3fddf = int(floor(origin[1] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));

  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac])) {
    level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac] = [];
  }

  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf])) {
    level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf] = [];
  }

  level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf][level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf].size] = origin;
}

function private function_8d3d3095650657ff(origin) {
  var_510ad76f32e3fbac = int(floor(origin[0] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  var_510ad86f32e3fddf = int(floor(origin[1] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));

  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf])) {
    return;
  }

  level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf] = arrayremove(level.var_94ab8385b2c28a99.var_e79621abdda9125f[var_510ad76f32e3fbac][var_510ad86f32e3fddf], origin);
}

function function_9da02b45dccaa087(drone) {
  if(isDefined(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a) && !drone.var_a1e594c2cae42e0b) {
    br_deployable_kiosk::function_3b2eefd0e491e3cd(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a, drone);
  }

  function_78b989a66ff03a87(drone);

  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f)) {
    return;
  }

  origin = function_9c4c2fd9ec891064(drone);
  function_8d3d3095650657ff(origin);
  function_d06224ddfe6dabbd(origin);
}

function function_a8ef5f61f916de7b(drone) {
  function_1abf18bf223c796c(drone);

  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f)) {
    return;
  }

  origin = function_9c4c2fd9ec891064(drone);

  if(function_760bb69085fa711e(drone, origin)) {
    return;
  }

  function_8d3d3095650657ff(origin);
}

function function_85c603bfb1f7e9b3(cache) {
  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f)) {
    return;
  }

  cache.var_a673f7dc00de8f8c = cache.origin;
  function_d06224ddfe6dabbd(cache.var_a673f7dc00de8f8c);
}

function function_1112a2648f0074d7(cache) {
  if(!isDefined(level.var_94ab8385b2c28a99.var_e79621abdda9125f) || !isDefined(cache.var_a673f7dc00de8f8c)) {
    return;
  }

  function_8d3d3095650657ff(cache.var_a673f7dc00de8f8c);
}

function private function_76e38178f26c65b(var_e79621abdda9125f, origin) {
  if(level.var_94ab8385b2c28a99.var_1a0b2eaf0ac587f9 <= 0) {
    return false;
  }

  var_510ad76f32e3fbac = int(floor(origin[0] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));
  var_510ad86f32e3fddf = int(floor(origin[1] * level.var_94ab8385b2c28a99.var_4342a8c408f9b538));

  for(x = var_510ad76f32e3fbac - 1; x <= var_510ad76f32e3fbac + 1; x++) {
    for(y = var_510ad86f32e3fddf - 1; y <= var_510ad86f32e3fddf + 1; y++) {
      var_d177f7ddc9a97a6f = var_e79621abdda9125f[x][y];

      foreach(otherorigin in var_d177f7ddc9a97a6f) {
        delta = origin - otherorigin;
        distsq = delta[0] * delta[0] + delta[1] * delta[1];

        if(distsq <= level.var_94ab8385b2c28a99.var_1a0b2eaf0ac587f9) {
          return true;
        }
      }
    }
  }

  return false;
}

function private function_a0b4734bc08cf51c(var_e79621abdda9125f, origin) {
  if(function_91cee772bae87cb0(var_e79621abdda9125f, origin)) {
    return true;
  }

  if(function_a0157bc1c1d94311(var_e79621abdda9125f, origin)) {
    return true;
  }

  return function_76e38178f26c65b(var_e79621abdda9125f, origin);
}

function private function_502a93d4d9a2ec16(var_e79621abdda9125f) {
  cap = level.var_94ab8385b2c28a99.var_9faa4405618522ba;

  if(cap <= 0 || !isDefined(var_e79621abdda9125f)) {
    return;
  }

  var_fbf0f266b67de556 = [];

  foreach(var_510ad76f32e3fbac, var_b3d380cafea20c91 in var_e79621abdda9125f) {
    if(!var_b3d380cafea20c91) {
      continue;
    }

    foreach(var_510ad86f32e3fddf, var_d177f7ddc9a97a6f in var_b3d380cafea20c91) {
      if(!var_d177f7ddc9a97a6f || var_d177f7ddc9a97a6f.size < cap) {
        continue;
      }

      if(!isDefined(var_fbf0f266b67de556[var_510ad76f32e3fbac])) {
        var_fbf0f266b67de556[var_510ad76f32e3fbac] = [];
      }

      var_fbf0f266b67de556[var_510ad76f32e3fbac][var_510ad86f32e3fddf] = 1;
    }
  }

  return var_fbf0f266b67de556;
}

function private function_e9cfe3bea512e412(cache, var_fbf0f266b67de556) {
  if(!var_fbf0f266b67de556) {
    return false;
  }

  if(!(isDefined(cache.var_8759d09803cadaf3) && isDefined(cache.var_8759cf9803cad8c0))) {
    function_9cd34f662e07096a(cache);
  }

  if(!var_fbf0f266b67de556[cache.var_8759d09803cadaf3][cache.var_8759cf9803cad8c0]) {
    return false;
  }

  return true;
}

function private function_a0157bc1c1d94311(var_e79621abdda9125f, origin) {
  cap = level.var_94ab8385b2c28a99.var_9faa4405618522ba;

  if(cap <= 0 || !isDefined(var_e79621abdda9125f)) {
    return false;
  }

  var_d177f7ddc9a97a6f = function_540640d9c028fe2e(var_e79621abdda9125f, origin);

  if(!var_d177f7ddc9a97a6f) {
    return false;
  }

  return var_d177f7ddc9a97a6f.size >= cap;
}

function private function_4495facefc97c1f4() {
  if(!level.var_94ab8385b2c28a99.var_d7e91e356bf9ca50.size) {
    return;
  }

  circleindex = level.br_circle.circleindex ?? 0;

  if(circleindex < 0) {
    circleindex = 0;
  }

  return level.var_94ab8385b2c28a99.var_d7e91e356bf9ca50[circleindex];
}

function private function_a1b0523a56428e23() {
  var_9de34d4c762e5fa5 = function_4495facefc97c1f4();

  if(!var_9de34d4c762e5fa5) {
    return 0;
  }

  var_906a22be8f5e47b3 = level.var_94ab8385b2c28a99.var_f5dec3101007d7d3;

  if(!isDefined(var_906a22be8f5e47b3) || var_906a22be8f5e47b3 <= 0) {
    var_906a22be8f5e47b3 = level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12;
  }

  capacity = int(var_906a22be8f5e47b3 * var_9de34d4c762e5fa5.var_69784703cedf97fb);

  if(capacity > level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12) {
    capacity = level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12;
  }

  return capacity;
}

function private function_10c6494784474a39() {
  if(!isDefined(level.package_airdrop) || !isDefined(level.package_airdrop.var_ced97a3033b9b333)) {
    return 0;
  }

  return level.package_airdrop.var_ced97a3033b9b333.size;
}

function private function_6b9b658e96f68cef() {
  level.var_94ab8385b2c28a99.var_340abdec1ac395cf = [];
  level.var_94ab8385b2c28a99.var_fe51fd23308b87ed = 0;
  weights = level.var_94ab8385b2c28a99.var_82171b46b24d6333;

  if(!isDefined(weights)) {
    return;
  }

  totalweight = 0;

  foreach(var_b39fb7d7204b8935, weight in weights) {
    if(weight <= 0) {
      continue;
    }

    var_1820fde71e6fb0d4 = undefined;

    foreach(candidate in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
      if(candidate.var_b39fb7d7204b8935 == var_b39fb7d7204b8935) {
        var_1820fde71e6fb0d4 = candidate;
        break;
      }
    }

    if(!var_1820fde71e6fb0d4) {
      continue;
    }

    totalweight += weight;
    entry = structcopy(var_1820fde71e6fb0d4);
    entry.weight = weight;
    entry.var_93ce939c43a7a269 = totalweight;
    level.var_94ab8385b2c28a99.var_340abdec1ac395cf[level.var_94ab8385b2c28a99.var_340abdec1ac395cf.size] = entry;
  }

  level.var_94ab8385b2c28a99.var_fe51fd23308b87ed = totalweight;
}

function private function_e7d8b955ac9f90f3() {
  level.var_94ab8385b2c28a99.var_340abdec1ac395cf = [];
  level.var_94ab8385b2c28a99.var_fe51fd23308b87ed = 0;
  totalweight = 0;

  foreach(var_1820fde71e6fb0d4 in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    if(!(var_1820fde71e6fb0d4.var_df182d199a9a16b6 > 0)) {
      continue;
    }

    totalweight += var_1820fde71e6fb0d4.var_df182d199a9a16b6;
    entry = structcopy(var_1820fde71e6fb0d4);
    entry.weight = var_1820fde71e6fb0d4.var_df182d199a9a16b6;
    entry.var_93ce939c43a7a269 = totalweight;
    level.var_94ab8385b2c28a99.var_340abdec1ac395cf[level.var_94ab8385b2c28a99.var_340abdec1ac395cf.size] = entry;
  }

  level.var_94ab8385b2c28a99.var_fe51fd23308b87ed = totalweight;
}

function private function_1dee761b84dadda0() {
  entries = level.var_94ab8385b2c28a99.var_765bc259fc4ff49f;
  totalweight = level.var_94ab8385b2c28a99.var_d28b4351589a191d;

  if(!entries.size || totalweight <= 0) {
    return;
  }

  bestindex = undefined;
  var_7caab3c2b392b7c8 = undefined;

  for(i = 0; i < entries.size; i++) {
    weight = entries[i].weight;

    if(weight <= 0) {
      continue;
    }

    entries[i].currentweight += weight;

    if(!isDefined(bestindex) || entries[i].currentweight > var_7caab3c2b392b7c8) {
      bestindex = i;
      var_7caab3c2b392b7c8 = entries[i].currentweight;
    }
  }

  if(!isDefined(bestindex)) {
    return;
  }

  entries[bestindex].currentweight -= totalweight;
  return entries[bestindex];
}

function private function_8020d36317d0f0f5(var_5cd758d5df51c0ba) {
  entries = var_5cd758d5df51c0ba.var_69e945338a5d3a51;
  totalweight = var_5cd758d5df51c0ba.var_2377e6b44abb7b9f;

  if(!entries.size || totalweight <= 0) {
    return;
  }

  bestindex = undefined;
  var_7caab3c2b392b7c8 = undefined;

  for(i = 0; i < entries.size; i++) {
    weight = entries[i].weight;

    if(weight <= 0) {
      continue;
    }

    entries[i].currentweight += weight;

    if(!isDefined(bestindex) || entries[i].currentweight > var_7caab3c2b392b7c8) {
      bestindex = i;
      var_7caab3c2b392b7c8 = entries[i].currentweight;
    }
  }

  if(!isDefined(bestindex)) {
    return;
  }

  entries[bestindex].currentweight -= totalweight;
  return entries[bestindex];
}

function private function_d1701a08082be85b(var_e79621abdda9125f) {
  dangerorigin = br_circle::getdangercircleorigin();
  dangerradius = br_circle::getdangercircleradius();

  if(!isDefined(dangerorigin) || dangerradius <= 0) {
    return;
  }

  var_b67a29fd754f5bbb = dangerradius * dangerradius;
  var_f55e7b3575d4c76a = level.var_94ab8385b2c28a99.var_765bc259fc4ff49f;
  maxattempts = max(1, var_f55e7b3575d4c76a.size * 2);

  for(var_3911469fd778c12f = 0; var_3911469fd778c12f < maxattempts; var_3911469fd778c12f++) {
    var_5cd758d5df51c0ba = function_1dee761b84dadda0();

    if(!isDefined(var_5cd758d5df51c0ba)) {
      break;
    }

    var_1820fde71e6fb0d4 = function_8020d36317d0f0f5(var_5cd758d5df51c0ba);

    if(!(isDefined(var_1820fde71e6fb0d4) && isDefined(var_5cd758d5df51c0ba.origin))) {
      continue;
    }

    for(attempt = 0; attempt < 8; attempt++) {
      candidate = utility::function_7afe366c29a77c34(var_5cd758d5df51c0ba.origin, var_5cd758d5df51c0ba.spawnradius);

      if(!isDefined(candidate)) {
        candidate = var_5cd758d5df51c0ba.origin;
      }

      delta = candidate - dangerorigin;
      distsq = delta[0] * delta[0] + delta[1] * delta[1];

      if(distsq > var_b67a29fd754f5bbb || function_a0b4734bc08cf51c(var_e79621abdda9125f, candidate)) {
        continue;
      }

      return {
        #droporigin: candidate, #var_1820fde71e6fb0d4: var_1820fde71e6fb0d4
      };
    }

    delta = var_5cd758d5df51c0ba.origin - dangerorigin;
    distsq = delta[0] * delta[0] + delta[1] * delta[1];

    if(distsq <= var_b67a29fd754f5bbb && !function_a0b4734bc08cf51c(var_e79621abdda9125f, var_5cd758d5df51c0ba.origin)) {
      return {
        #droporigin: var_5cd758d5df51c0ba.origin, #var_1820fde71e6fb0d4: var_1820fde71e6fb0d4
      };
    }
  }

  var_1820fde71e6fb0d4 = function_3e3199bbd0985511();

  if(!var_1820fde71e6fb0d4) {
    return;
  }

  for(attempt = 0; attempt < 8; attempt++) {
    candidate = br_circle::getrandompointinboundscircle(dangerorigin, dangerradius, 0, 0.95, 1, 1, 1);

    if(isDefined(candidate) && !function_a0b4734bc08cf51c(var_e79621abdda9125f, candidate)) {
      return {
        #droporigin: candidate, #var_1820fde71e6fb0d4: var_1820fde71e6fb0d4
      };
    }
  }
}

function private function_3e3199bbd0985511() {
  entries = level.var_94ab8385b2c28a99.var_340abdec1ac395cf;
  totalweight = level.var_94ab8385b2c28a99.var_fe51fd23308b87ed;

  if(!entries.size || totalweight <= 0) {
    return;
  }

  roll = randomfloat(totalweight);

  foreach(entry in entries) {
    if(roll < entry.var_93ce939c43a7a269) {
      return entry;
    }
  }

  return entries[entries.size - 1];
}

function private function_5439b0412c92199(var_e79621abdda9125f, players) {
  if(!level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size) {
    return 0;
  }

  var_d2de7b546853c213 = function_bae9f8459ee88891();
  var_fbf0f266b67de556 = function_502a93d4d9a2ec16(var_e79621abdda9125f);

  if(!level.var_94ab8385b2c28a99.var_a0f20434e13b93ef.size) {
    return 0;
  }

  if(!var_d2de7b546853c213.var_a1ccae5b2e95b697.size && (!level.var_94ab8385b2c28a99.var_116a7891549bb55f || !var_d2de7b546853c213.var_ecc42706312d0d18.size)) {
    return 0;
  }

  if(function_ad19a9fbcd64192c()) {
    return function_497c07a4849f654f(var_d2de7b546853c213, var_fbf0f266b67de556);
  }

  return function_786f1babf41a6138(var_d2de7b546853c213, var_fbf0f266b67de556, players);
}

function private function_497c07a4849f654f(var_d2de7b546853c213, var_fbf0f266b67de556) {
  var_fdff6c885d97c1fb = function_243a6b4273ef2db2();

  if(!var_fdff6c885d97c1fb.size) {
    return false;
  }

  anchor = function_cfe41de25243345f(var_fdff6c885d97c1fb, level.var_94ab8385b2c28a99.var_b7190431ef7d0288.var_b9302ebea9043922);
  var_9d082406e9208956 = getdvarfloat(@ "hash_464a38937b47641e", 20000);
  var_2d3b32b98aa69fc5 = level.var_94ab8385b2c28a99.var_4e91e5f74d569143;
  var_d1599246832ee57e = function_b291647086b54f0d(anchor.origin, var_d2de7b546853c213, var_fbf0f266b67de556, var_9d082406e9208956, anchor.origin, var_2d3b32b98aa69fc5);
  return isDefined(var_d1599246832ee57e);
}

function private function_786f1babf41a6138(var_d2de7b546853c213, var_fbf0f266b67de556, players) {
  foreach(player in players) {
    if(!player || !player player::isreallyalive() || player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    if(!level.var_94ab8385b2c28a99.var_a06e5acbe3e22e4f && var_d2de7b546853c213.circleindex != level.br_circle.circleindex) {
      var_d2de7b546853c213 = function_bae9f8459ee88891();

      if(!var_d2de7b546853c213.var_a1ccae5b2e95b697.size && (!level.var_94ab8385b2c28a99.var_116a7891549bb55f || !var_d2de7b546853c213.var_ecc42706312d0d18.size)) {
        return false;
      }
    }

    var_d1599246832ee57e = function_2c67fbd8bbe65582(player, var_d2de7b546853c213, var_fbf0f266b67de556);

    if(isDefined(var_d1599246832ee57e)) {
      return true;
    }
  }

  return false;
}

function private function_ad19a9fbcd64192c() {
  return level.var_94ab8385b2c28a99.var_c441f7c1e627a7ec;
}

function private function_6dbba3c1b8395c3f() {
  level.var_94ab8385b2c28a99.var_c441f7c1e627a7ec = 0;

  if(level.var_94ab8385b2c28a99.var_b24896085d43cca4 == 0) {
    return;
  }

  if(!function_e2a061fcb85d84b5().size) {
    return;
  }

  level.var_94ab8385b2c28a99.var_c441f7c1e627a7ec = 1;
  level.var_94ab8385b2c28a99.var_b7190431ef7d0288 = {
    #var_b9302ebea9043922: 0, #var_be66b73e9386c732: -1, #circleindex: -1, #anchors: []
  };
}

function private function_243a6b4273ef2db2() {
  if(level.var_94ab8385b2c28a99.var_b24896085d43cca4 == 0) {
    return [];
  }

  cache = level.var_94ab8385b2c28a99.var_b7190431ef7d0288;

  if(!isDefined(cache)) {
    return [];
  }

  hotzones = function_e2a061fcb85d84b5();
  circleindex = (isDefined(level.br_circle) ? level.br_circle.circleindex : undefined) ?? -1;

  if(cache.anchors.size && cache.circleindex == circleindex && cache.var_be66b73e9386c732 == hotzones.size) {
    return cache.anchors;
  }

  cache.anchors = [];
  cache.circleindex = circleindex;
  cache.var_be66b73e9386c732 = hotzones.size;

  foreach(hotzone in hotzones) {
    var_744bec525373e5c7 = function_4e52a812b6d1d965(hotzone);

    if(!isDefined(var_744bec525373e5c7) || !isDefined(var_744bec525373e5c7.midpoint)) {
      continue;
    }

    if(isDefined(level.br_circle)) {
      indanger = level.br_multi_circle_enabled ? br_circle_util::ispointinmulticircledanger(var_744bec525373e5c7.midpoint, 0) : br_circle::function_52d62d96409e20b(var_744bec525373e5c7.midpoint, 0);

      if(!indanger) {
        continue;
      }
    }

    anchor = {
      #var_5b110820daa2b673: 0, #origin: var_744bec525373e5c7.midpoint
    };
    cache.anchors[cache.anchors.size] = anchor;
  }

  function_5eedaba71cc417ed(cache.anchors);
  return cache.anchors;
}

function private function_5eedaba71cc417ed(anchors) {
  if(!anchors.size || !isDefined(level.package_airdrop) || !isDefined(level.package_airdrop.var_ced97a3033b9b333)) {
    return;
  }

  foreach(drone in level.package_airdrop.var_ced97a3033b9b333) {
    if(!isDefined(drone)) {
      continue;
    }

    drone.var_3a1e55a21e2d496a = undefined;

    if(!function_6b61d90925d1b999(drone)) {
      continue;
    }

    origin = drone.droplocation ?? drone.origin;

    if(!isDefined(origin)) {
      continue;
    }

    nearest = function_b21056d585c710d(anchors, origin);

    if(!isDefined(nearest)) {
      continue;
    }

    nearest.var_5b110820daa2b673++;
    drone.var_3a1e55a21e2d496a = nearest;
  }
}

function private function_6b61d90925d1b999(drone) {
  if(!isDefined(drone.var_43afd42204b001ce)) {
    return false;
  }

  if(isDefined(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a)) {
    return false;
  }

  return true;
}

function private function_78b989a66ff03a87(drone) {
  if(!function_ad19a9fbcd64192c() || !function_6b61d90925d1b999(drone)) {
    return;
  }

  if(isDefined(drone.var_3a1e55a21e2d496a)) {
    return;
  }

  anchors = function_243a6b4273ef2db2();

  if(!anchors.size) {
    return;
  }

  origin = drone.droplocation ?? drone.origin;

  if(!isDefined(origin)) {
    return;
  }

  nearest = function_b21056d585c710d(anchors, origin);

  if(!isDefined(nearest)) {
    return;
  }

  nearest.var_5b110820daa2b673++;
  drone.var_3a1e55a21e2d496a = nearest;
}

function private function_1abf18bf223c796c(drone) {
  if(!isDefined(drone.var_3a1e55a21e2d496a)) {
    return;
  }

  drone.var_3a1e55a21e2d496a.var_5b110820daa2b673 = max(0, drone.var_3a1e55a21e2d496a.var_5b110820daa2b673 - 1);
  drone.var_3a1e55a21e2d496a = undefined;
}

function private function_cfe41de25243345f(anchors, var_b9302ebea9043922) {
  n = anchors.size;
  best = anchors[var_b9302ebea9043922 % n];

  for(i = 1; i < n; i++) {
    candidate = anchors[(var_b9302ebea9043922 + i) % n];

    if(candidate.var_5b110820daa2b673 < best.var_5b110820daa2b673) {
      best = candidate;
    }
  }

  return best;
}

function private function_e8027e7fecbe0826(player) {
  return function_9617956bdd239a7e(player.origin);
}

function private function_9617956bdd239a7e(var_dacca04996fbcdf5) {
  radius = level.var_94ab8385b2c28a99.var_4079be14911ebeeb;

  if(radius <= 0) {
    return var_dacca04996fbcdf5;
  }

  for(attempt = 0; attempt < 3; attempt++) {
    angle = randomfloat(360);
    dist = randomfloat(radius);
    forward = anglesToForward((0, angle, 0));
    origin = var_dacca04996fbcdf5 + forward * dist;

    if(isDefined(level.br_circle) && br_circle::function_6bf5d4e680297398(origin)) {
      continue;
    }

    return origin;
  }

  return var_dacca04996fbcdf5;
}

function private function_c28d06b199db2de6() {
  var_20b8c2102524ca77 = level.var_94ab8385b2c28a99.var_d191a204f5ebdac8;

  if(isDefined(var_20b8c2102524ca77) && var_20b8c2102524ca77.size > 0) {
    return var_20b8c2102524ca77[randomint(var_20b8c2102524ca77.size)].origin;
  }

  if(level.br_circle.dangercircleent) {
    origin = br_circle::getrandompointincurrentcircle(0, 0.9);

    if(isDefined(origin)) {
      return origin;
    }
  }
}

function private function_79304a112265bf5e(var_f195f9a22747a577 = 0, var_e79621abdda9125f, players) {
  if(!level.var_94ab8385b2c28a99.var_16a9bf46776cd068) {
    return false;
  }

  var_9de34d4c762e5fa5 = function_4495facefc97c1f4();

  if(!var_9de34d4c762e5fa5 || !var_9de34d4c762e5fa5.var_77b0055183dbee3c) {
    return false;
  }

  if(var_f195f9a22747a577) {
    var_ead591f2aece26fe = function_d1701a08082be85b(var_e79621abdda9125f);

    if(!isDefined(var_ead591f2aece26fe)) {
      return false;
    }

    var_1820fde71e6fb0d4 = var_ead591f2aece26fe.var_1820fde71e6fb0d4;
    droporigin = var_ead591f2aece26fe.droporigin;
  } else {
    if(!level.var_94ab8385b2c28a99.var_340abdec1ac395cf.size) {
      return false;
    }

    var_1820fde71e6fb0d4 = function_3e3199bbd0985511();

    if(!var_1820fde71e6fb0d4) {
      return false;
    }

    droporigin = function_1d4a700f3e00cf6a(0, var_e79621abdda9125f, players);

    if(!isDefined(droporigin)) {
      return false;
    }
  }

  function_8653ab42dabdd2e3(var_1820fde71e6fb0d4.var_b39fb7d7204b8935, var_1820fde71e6fb0d4, droporigin, undefined, 1);
  function_d06224ddfe6dabbd(droporigin);
  return true;
}

function private function_1d4a700f3e00cf6a(var_f195f9a22747a577, var_e79621abdda9125f, players) {
  if(var_f195f9a22747a577) {
    return;
  }

  if(function_ad19a9fbcd64192c()) {
    return function_1eae6ae8776abbe9(var_e79621abdda9125f);
  }

  return function_dfd8c8ac91f8971e(var_e79621abdda9125f, players);
}

function private function_1eae6ae8776abbe9(var_e79621abdda9125f) {
  var_fdff6c885d97c1fb = function_243a6b4273ef2db2();

  if(!var_fdff6c885d97c1fb.size) {
    return;
  }

  anchor = function_cfe41de25243345f(var_fdff6c885d97c1fb, level.var_94ab8385b2c28a99.var_b7190431ef7d0288.var_b9302ebea9043922);
  maxattempts = 8;

  for(attempt = 0; attempt < maxattempts; attempt++) {
    candidate = function_9617956bdd239a7e(anchor.origin);

    if(isDefined(candidate) && !function_a0b4734bc08cf51c(var_e79621abdda9125f, candidate)) {
      return candidate;
    }
  }

  if(!function_a0b4734bc08cf51c(var_e79621abdda9125f, anchor.origin)) {
    return anchor.origin;
  }
}

function private function_dfd8c8ac91f8971e(var_e79621abdda9125f, players) {
  maxattempts = 8;
  var_9ea26d90f77249b5 = min(players.size, 12);

  for(playerindex = 0; playerindex < var_9ea26d90f77249b5; playerindex++) {
    player = players[playerindex];

    if(!player || !player player::isreallyalive() || player br_public::isplayerinorgoingtogulag() || !player isonground()) {
      continue;
    }

    for(attempt = 0; attempt < maxattempts; attempt++) {
      candidate = function_e8027e7fecbe0826(player);

      if(isDefined(candidate) && !function_a0b4734bc08cf51c(var_e79621abdda9125f, candidate)) {
        return candidate;
      }
    }

    if(!function_a0b4734bc08cf51c(var_e79621abdda9125f, player.origin)) {
      return player.origin;
    }
  }
}

function private function_5ada0b62fd0365b9(var_f195f9a22747a577 = 0, var_621a514974696df7 = 0) {
  capacity = function_a1b0523a56428e23();

  if(capacity <= 0) {
    return false;
  }

  if(function_10c6494784474a39() >= capacity) {
    return false;
  }

  var_e6552baaf4789fdc = function_ad19a9fbcd64192c();
  var_86d184caecd0c07b = var_e6552baaf4789fdc ? level.players : arrayrandomize(level.players);

  if(var_e6552baaf4789fdc && isDefined(level.var_94ab8385b2c28a99.var_b7190431ef7d0288)) {
    level.var_94ab8385b2c28a99.var_b7190431ef7d0288.var_b9302ebea9043922++;
  }

  if(!var_621a514974696df7 && !var_f195f9a22747a577 && function_5439b0412c92199(level.var_94ab8385b2c28a99.var_e79621abdda9125f, var_86d184caecd0c07b)) {
    return true;
  }

  return function_79304a112265bf5e(var_f195f9a22747a577, level.var_94ab8385b2c28a99.var_e79621abdda9125f, var_86d184caecd0c07b);
}

function private function_81cf52adec746213() {
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  function_6dbba3c1b8395c3f();
  function_e7d8b955ac9f90f3();
  level.var_94ab8385b2c28a99.var_e79621abdda9125f = [];
  level.package_airdrop.var_3abdd882cee75b4f = &function_9da02b45dccaa087;
  level.package_airdrop.var_d3c29d521a5f9b9 = &function_a8ef5f61f916de7b;
  level.package_airdrop.var_ef017093c633eeef = &function_85c603bfb1f7e9b3;
  level.package_airdrop.var_9da990790d9b4759 = &function_1112a2648f0074d7;
  level thread function_f8aa1a8ffcfe2381();
  level thread function_47488d112bdd3c6c();
}

function private function_f8aa1a8ffcfe2381() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e(#"hash_3a6a7fdfd9bd6269");
  function_6b9b658e96f68cef();
}

function private function_b75ee3e0c2cf22b3() {
  flags::function_2f3408423ccc9b2e(#"hash_3a6a7fdfd9bd6269");
  var_a0fdf97ee07c38d6 = level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12 * 2;

  if(function_ad19a9fbcd64192c()) {
    var_50793458c5e0f77d = gettime() + 60000;

    while(gettime() < var_50793458c5e0f77d) {
      if(!level.players.size) {
        wait 0.1;
        continue;
      }

      capacity = function_a1b0523a56428e23();

      if(capacity > 0 && function_10c6494784474a39() >= capacity) {
        return;
      }

      function_5ada0b62fd0365b9();
      wait 0.1;
    }

    return;
  }

  for(attempt = 0; attempt < var_a0fdf97ee07c38d6; attempt++) {
    if(!function_5ada0b62fd0365b9(1, 1)) {
      break;
    }

    waitframe();
  }

  while(!flags::gameflag("br_ready_to_jump")) {
    wait randomfloatrange(level.var_94ab8385b2c28a99.var_9afd91952aa20502, level.var_94ab8385b2c28a99.var_9ada7b952a7b8ce8);
    function_5ada0b62fd0365b9(0, 1);
  }
}

function private function_fac66518f1a13154() {
  level endon(#"game_ended");

  while(true) {
    wait randomfloatrange(level.var_94ab8385b2c28a99.var_9afd91952aa20502, level.var_94ab8385b2c28a99.var_9ada7b952a7b8ce8);

    if(!level.players.size) {
      continue;
    }

    if(!function_5ada0b62fd0365b9()) {
      level utility::waittill_notify_or_timeout(#"hash_b725273b968f9756", 10);
    }
  }
}

function private function_7d58620b260f7beb() {
  level endon(#"game_ended");
  function_81cf52adec746213();
  function_b75ee3e0c2cf22b3();
  function_fac66518f1a13154();
}

function private function_e3319882cb2cb1f8(var_43afd42204b001ce) {
  if(var_43afd42204b001ce.extradata.var_665ef687359d7f72) {
    self.var_66d51ee8e331ef36 = gettime() + int(max(0, level.var_94ab8385b2c28a99.var_d9a3e21b2f00c81c) * 1000);
    level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b[level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b.size] = self;
  }

  self.var_dd351e3976e880dd = self.var_f88bf98e7606ea77.var_dd351e3976e880dd;
}

function private function_ef629207eca04484(var_43afd42204b001ce) {
  if(isDefined(self.var_dd351e3976e880dd.objid)) {
    objidpoolmanager::returnobjectiveid(self.var_dd351e3976e880dd.objid);
    self.var_dd351e3976e880dd.objid = undefined;
    self.var_dd351e3976e880dd = undefined;
  }
}

function private function_cd84abf494a6471(origin, radiussq) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    delta = player.origin - origin;
    distsq = delta[0] * delta[0] + delta[1] * delta[1];

    if(distsq <= radiussq) {
      return true;
    }
  }

  return false;
}

function private function_47488d112bdd3c6c() {
  level endon(#"game_ended");

  if(level.var_94ab8385b2c28a99.var_551666ea4ade92e3 <= 0) {
    return;
  }

  if(level.var_94ab8385b2c28a99.var_e1c40909b51b3ce8 <= 0) {
    return;
  }

  radiussq = level.var_94ab8385b2c28a99.var_551666ea4ade92e3 * level.var_94ab8385b2c28a99.var_551666ea4ade92e3;

  while(true) {
    wait level.var_94ab8385b2c28a99.var_e1c40909b51b3ce8;

    if(!level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b.size) {
      continue;
    }

    now = gettime();
    var_aaf3966bea1b162a = [];
    var_7ec89be65c9bfb37 = [];
    var_bd41d75543855041 = [];
    Protected = [];

    foreach(cache in level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b) {
      if(!isDefined(cache)) {
        continue;
      }

      if(now < (cache.var_66d51ee8e331ef36 ?? 0)) {
        Protected[Protected.size] = cache;
        continue;
      }

      if(function_cd84abf494a6471(cache.origin, radiussq)) {
        var_bd41d75543855041[var_bd41d75543855041.size] = cache;
        continue;
      }

      if(common_cache::function_c77eb1f48e42c615(cache)) {
        var_aaf3966bea1b162a[var_aaf3966bea1b162a.size] = cache;
        continue;
      }

      var_7ec89be65c9bfb37[var_7ec89be65c9bfb37.size] = cache;
    }

    foreach(cache in var_aaf3966bea1b162a) {
      function_1112a2648f0074d7(cache);
      cache freescriptable();
      level.var_94ab8385b2c28a99.telemetry.var_caec3e8e99052b75++;
      level.var_94ab8385b2c28a99.telemetry.var_c321f05a95173c8++;
    }

    var_51eca224ca492f91 = var_bd41d75543855041.size > 0 || Protected.size > 0;

    if(var_51eca224ca492f91) {
      foreach(cache in var_7ec89be65c9bfb37) {
        function_1112a2648f0074d7(cache);
        cache freescriptable();
        level.var_94ab8385b2c28a99.telemetry.var_caec3e8e99052b75++;
        level.var_94ab8385b2c28a99.telemetry.var_a088f263f19a6fb1++;
      }

      level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b = Protected;

      foreach(c in var_bd41d75543855041) {
        level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b[level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b.size] = c;
      }

      continue;
    }

    level.var_94ab8385b2c28a99.var_3750860b7dcf6c1b = var_7ec89be65c9bfb37;
  }
}

function private function_54195966887d048f() {
  level endon(#"game_ended");

  if(!level.var_94ab8385b2c28a99.var_4ae010cf02bff2d8) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  while(level.var_94ab8385b2c28a99.var_7ee834b89b35f6e7.size - 1 > level.br_circle.circleindex) {
    level waittill(#"br_circle_set");
    level thread function_73035b291dd66b31();
  }
}

function private function_73035b291dd66b31() {
  level endon(#"game_ended");
  level endon(#"br_circle_set");
  circleindex = level.br_circle.circleindex;
  Wave = level.var_94ab8385b2c28a99.var_7ee834b89b35f6e7[circleindex];

  if(!Wave || Wave.count <= 0) {
    return;
  }

  wait Wave.var_cf81b7f95c2f76b2;
  var_71f8ed38c203e2d5 = Wave.count;

  while(var_71f8ed38c203e2d5 > 0) {
    var_86d184caecd0c07b = arrayrandomize(level.players);
    droporigin = function_1d4a700f3e00cf6a(0, level.var_94ab8385b2c28a99.var_e79621abdda9125f, var_86d184caecd0c07b);

    if(droporigin) {
      function_8653ab42dabdd2e3(level.var_94ab8385b2c28a99.var_4ae010cf02bff2d8, undefined, droporigin);
      var_71f8ed38c203e2d5--;
      wait Wave.var_629345ddcae52860;
      continue;
    }

    wait 2;
  }
}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x33>", "<dev string:x53>", &function_ce7155b72bf176ab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x84>", "<dev string:xa3>", &function_269371993d9b001a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd3>", "<dev string:xf2>", &function_d856cd21431672b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x122>", "<dev string:x142>", &function_bd8ad894f5b1455e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x173>", "<dev string:x197>", &function_d79ba6f4ea6b589f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1be>", "<dev string:x1d1>", &function_cd636f0d89437516);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f5>", "<dev string:x20b>", &function_b68867196f62f56e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x227>", "<dev string:x240>", &function_221b4e1444bf9931);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26a>", "<dev string:x286>", &function_f3c426cb23f91f0b);
  devgui::function_77df7fe7dd273e10();
  level thread function_2285dab5ea47a6f2();
}

function private function_cd636f0d89437516() {
  if(!level.players.size) {
    return;
  }

  droporigin = level.players[0].origin;

  if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(level.var_94ab8385b2c28a99.var_b2b975eb295e67e)) {
    function_520831d2effe8fe3();
  }

  br_deployable_kiosk::function_9e519e111860d00f(undefined, droporigin, 1, level.var_94ab8385b2c28a99.var_b2b975eb295e67e, level.var_94ab8385b2c28a99.var_bc85d1d49753d773);
}

function private function_b68867196f62f56e() {}

function private function_221b4e1444bf9931() {
  level thread function_5ada0b62fd0365b9(0, 1);
}

function private function_66ba020644c925bf(caches, color) {
  while(true) {
    foreach(cache in caches) {
      line(cache.origin, cache.origin + (0, 0, 2000), color);
    }

    waitframe();
  }
}

function private function_ce7155b72bf176ab() {
  self notify(#"hash_d324b5397f2a2b8a");
  self endon(#"hash_d324b5397f2a2b8a");
  level endon(#"game_ended");

  if(level.var_94ab8385b2c28a99.var_75dc94e94a625af9) {
    level.var_94ab8385b2c28a99.var_75dc94e94a625af9 = 0;
    return;
  }

  level.var_94ab8385b2c28a99.var_75dc94e94a625af9 = 1;
  function_66ba020644c925bf(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef, (0, 1, 0));
}

function private function_269371993d9b001a() {
  self notify(#"hash_91865f0974ee01eb");
  self endon(#"hash_91865f0974ee01eb");
  level endon(#"game_ended");

  if(level.var_94ab8385b2c28a99.var_953e5b14fd1c8cec) {
    level.var_94ab8385b2c28a99.var_953e5b14fd1c8cec = 0;
    return;
  }

  level.var_94ab8385b2c28a99.var_953e5b14fd1c8cec = 1;
  function_66ba020644c925bf(level.var_94ab8385b2c28a99.var_d191a204f5ebdac8, (0, 0, 1));
}

function private function_d856cd21431672b() {
  self notify(#"hash_37204ada3faac0e3");
  self endon(#"hash_37204ada3faac0e3");
  level endon(#"game_ended");

  if(level.var_94ab8385b2c28a99.var_c09a273219de7e59) {
    level.var_94ab8385b2c28a99.var_c09a273219de7e59 = 0;
    return;
  }

  level.var_94ab8385b2c28a99.var_c09a273219de7e59 = 1;
  function_66ba020644c925bf(level.var_94ab8385b2c28a99.var_340f733776d2662b, (1, 1, 0));
}

function private function_bd8ad894f5b1455e() {
  self notify(#"hash_1e8f70da02e1f07e");
  self endon(#"hash_1e8f70da02e1f07e");
  level endon(#"game_ended");

  if(level.var_94ab8385b2c28a99.var_afc91950e362af90) {
    level.var_94ab8385b2c28a99.var_afc91950e362af90 = 0;
    return;
  }

  level.var_94ab8385b2c28a99.var_afc91950e362af90 = 1;
  function_66ba020644c925bf(level.var_94ab8385b2c28a99.var_968b92a774d0bf64, (1, 0, 0));
}

function private function_d79ba6f4ea6b589f() {
  self notify(#"hash_aa63e95ab0087b8e");
  self endon(#"hash_aa63e95ab0087b8e");
  level endon(#"game_ended");

  if(!level.var_94ab8385b2c28a99.var_e4093ff943672adf.size) {
    return;
  }

  if(level.var_94ab8385b2c28a99.var_154bf28aa758bece) {
    level.var_94ab8385b2c28a99.var_154bf28aa758bece = 0;
    return;
  }

  level.var_94ab8385b2c28a99.var_154bf28aa758bece = 1;

  while(true) {
    foreach(var_672add1fe20fc1b0 in level.var_94ab8385b2c28a99.var_e4093ff943672adf) {
      if(var_672add1fe20fc1b0.radius <= 0) {
        continue;
      }

      bottom = (var_672add1fe20fc1b0.x, var_672add1fe20fc1b0.y, -5000);
      top = (var_672add1fe20fc1b0.x, var_672add1fe20fc1b0.y, 5000);
      cylinder(bottom, top, var_672add1fe20fc1b0.radius, (1, 0, 0));
      line(bottom, top, (1, 0, 0));
    }

    waitframe();
  }
}

function function_f3c426cb23f91f0b() {
  player = level.players[0];

  if(!isDefined(player)) {
    return;
  }

  foreach(conversion in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    function_8653ab42dabdd2e3(conversion.var_b39fb7d7204b8935, conversion, player.origin, 1000, 0, 1);
    break;
  }
}

function private function_2ef0c661403b3e66() {
  if(isDefined(level.var_94ab8385b2c28a99.var_55fc4f81e721dc2c)) {
    return level.var_94ab8385b2c28a99.var_55fc4f81e721dc2c;
  }

  map = [];

  foreach(var_9fd3df857cee9123, conversion in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    if(isDefined(conversion.var_b39fb7d7204b8935)) {
      map[conversion.var_b39fb7d7204b8935] = var_9fd3df857cee9123;
    }

    if(isDefined(conversion.var_f038d32f67f47aa9)) {
      map[conversion.var_f038d32f67f47aa9] = var_9fd3df857cee9123;
    }
  }

  level.var_94ab8385b2c28a99.var_55fc4f81e721dc2c = map;
  return map;
}

function private function_2f19d41cb9e10379(drone, bucket) {
  if(!isDefined(drone)) {
    return;
  }

  if(!isDefined(drone.var_43afd42204b001ce)) {
    return;
  }

  var_65e46284e2b92a8e = function_2ef0c661403b3e66();
  typekey = var_65e46284e2b92a8e[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58];

  if(!isDefined(typekey)) {
    return;
  }

  if(!isDefined(level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa)) {
    level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa = [];
  }

  if(!isDefined(level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa[typekey])) {
    level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa[typekey] = [];
  }

  if(!isDefined(level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa[typekey][bucket])) {
    level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa[typekey][bucket] = 0;
  }

  level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa[typekey][bucket]++;
}

function private function_c97ddde8c1908a86() {
  var_65e46284e2b92a8e = function_2ef0c661403b3e66();
  stats = [];

  foreach(var_9fd3df857cee9123, conversion in level.var_94ab8385b2c28a99.var_803f0a47efa17f45) {
    stats[var_9fd3df857cee9123] = {
      #var_93037474313301ef: 0, #converted: 0, #remaining: 0, #var_db24370bea224432: 0, #destroyed: 0, #dropped: 0, #active: 0
    };
  }

  if(isDefined(level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2)) {
    foreach(cache in level.var_94ab8385b2c28a99.var_fe6cce5e2a4b0fe2) {
      typekey = getxhash(cache.type);

      if(isDefined(stats[typekey])) {
        stats[typekey].var_93037474313301ef++;
      }
    }
  }

  if(isDefined(level.var_94ab8385b2c28a99.var_a0f20434e13b93ef)) {
    foreach(cache in level.var_94ab8385b2c28a99.var_a0f20434e13b93ef) {
      typekey = getxhash(cache.type);

      if(isDefined(stats[typekey])) {
        stats[typekey].remaining++;
      }
    }
  }

  foreach(typekey, entry in stats) {
    entry.converted = entry.var_93037474313301ef - entry.remaining;
  }

  if(isDefined(level.package_airdrop) && isDefined(level.package_airdrop.var_ced97a3033b9b333)) {
    foreach(drone in level.package_airdrop.var_ced97a3033b9b333) {
      if(!isDefined(drone) || !isDefined(drone.var_43afd42204b001ce)) {
        continue;
      }

      typekey = var_65e46284e2b92a8e[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58];

      if(isDefined(typekey) && isDefined(stats[typekey])) {
        stats[typekey].active++;
      }
    }
  }

  var_2ac0c5f1817aa54b = level.var_94ab8385b2c28a99.var_4e1b06ce3e5a4daa;

  if(isDefined(var_2ac0c5f1817aa54b)) {
    foreach(typekey, buckets in var_2ac0c5f1817aa54b) {
      if(!isDefined(stats[typekey])) {
        continue;
      }

      stats[typekey].dropped = buckets[#"dropped"] ?? 0;
      stats[typekey].destroyed = buckets[#"destroyed"] ?? 0;
      stats[typekey].var_db24370bea224432 = buckets[#"hash_1763543050cd6745"] ?? 0;
    }
  }

  return stats;
}

function private function_e4ba689eb69e8c6c(stats) {
  text = "<dev string:x2b3>";

  foreach(typekey, entry in stats) {
    name = getxhashsourcename(typekey) ?? "<dev string:x30c>" + typekey;
    text += "<dev string:x30d>" + name + "<dev string:x311>" + entry.active + "<dev string:x316>" + entry.dropped + "<dev string:x31c>" + entry.destroyed + "<dev string:x322>" + entry.var_db24370bea224432 + "<dev string:x328>" + entry.remaining + "<dev string:x332>" + entry.converted;
  }

  var_ccfd1e02420d69da = isDefined(level.package_airdrop) && isDefined(level.package_airdrop.var_ced97a3033b9b333) ? level.package_airdrop.var_ced97a3033b9b333.size : 0;
  text += "<dev string:x338>" + var_ccfd1e02420d69da + "<dev string:x34e>" + (level.var_94ab8385b2c28a99.var_4fdb5d4e04369f12 ?? 0);
  text += function_d2f3991c7c2fce4d();
  return text;
}

function private function_d2f3991c7c2fce4d() {
  text = "<dev string:x30c>";
  var_cb5827cae50e8644 = level.var_94ab8385b2c28a99.var_d7e91e356bf9ca50;
  var_bc4876f82da063f1 = level.var_94ab8385b2c28a99.var_7ee834b89b35f6e7;
  var_f4e58eb6cf40d06b = level.var_94ab8385b2c28a99.var_f5dec3101007d7d3 ?? 0;
  var_1a014a2713d14ca4 = level.var_94ab8385b2c28a99.var_c34a04f3770c2345 ?? 0;
  var_43c95e7b40e2126b = max(0, var_f4e58eb6cf40d06b - var_1a014a2713d14ca4);
  currentcircle = isDefined(level.br_circle) ? level.br_circle.circleindex ?? 0 : 0;
  text += "<dev string:x35a>" + var_1a014a2713d14ca4 + "<dev string:x377>" + var_f4e58eb6cf40d06b + "<dev string:x37b>" + var_43c95e7b40e2126b + "<dev string:x38b>";

  if(isDefined(var_cb5827cae50e8644) && var_cb5827cae50e8644.size) {
    var_a939b2cca9eb639e = currentcircle >= 0 && currentcircle < var_cb5827cae50e8644.size ? var_cb5827cae50e8644[currentcircle] : undefined;

    if(isDefined(var_a939b2cca9eb639e)) {
      var_ca2d4ec97aa3cdbc = int(var_f4e58eb6cf40d06b * (var_a939b2cca9eb639e.var_69784703cedf97fb ?? 0));
      var_c8dae355ccc18e05 = function_a1b0523a56428e23();
      var_70487f636b83a28e = var_a939b2cca9eb639e.var_77b0055183dbee3c ? "<dev string:x38d>" : "<dev string:x397>";
      text += "<dev string:x3a2>" + currentcircle + "<dev string:x3ad>" + var_c8dae355ccc18e05 + "<dev string:x3bb>" + var_ca2d4ec97aa3cdbc + "<dev string:x3c6>" + int((var_a939b2cca9eb639e.var_69784703cedf97fb ?? 0) * 100) + "<dev string:x3ca>" + var_70487f636b83a28e;
    } else {
      text += "<dev string:x3a2>" + currentcircle + "<dev string:x3cf>";
    }

    text += "<dev string:x3e4>";
    var_c482ed8c4b089684 = min(var_cb5827cae50e8644.size, currentcircle + 4);
    var_ad5602c226faf968 = 0;

    for(idx = currentcircle + 1; idx < var_c482ed8c4b089684; idx++) {
      preview = var_cb5827cae50e8644[idx];

      if(!isDefined(preview)) {
        continue;
      }

      var_ad5602c226faf968 = 1;
      var_4c35a9068eaae4d6 = int(var_f4e58eb6cf40d06b * (preview.var_69784703cedf97fb ?? 0));
      text += "<dev string:x3f7>" + idx + "<dev string:x3fe>" + var_4c35a9068eaae4d6 + "<dev string:x3c6>" + int((preview.var_69784703cedf97fb ?? 0) * 100) + "<dev string:x409>" + (preview.var_77b0055183dbee3c ? "<dev string:x40c>" : "<dev string:x30c>");
    }

    if(!var_ad5602c226faf968) {
      text += "<dev string:x415>";
    }
  }

  if(isDefined(var_bc4876f82da063f1) && var_bc4876f82da063f1.size) {
    text += "<dev string:x421>";
    var_41a0428e9b36add5 = 0;
    var_c482ed8c4b089684 = min(var_bc4876f82da063f1.size, currentcircle + 4);

    for(idx = currentcircle; idx < var_c482ed8c4b089684; idx++) {
      Wave = var_bc4876f82da063f1[idx];

      if(!isDefined(Wave) || (Wave.var_3eab3f0f898543f1 ?? 0) <= 0) {
        continue;
      }

      var_41a0428e9b36add5 = 1;
      text += "<dev string:x3f7>" + idx + "<dev string:x43a>" + (Wave.var_3ece310f89ab6cdf ?? 0) + "<dev string:x43d>" + (Wave.var_3eab3f0f898543f1 ?? 0) + "<dev string:x43f>" + (Wave.var_cf81b7f95c2f76b2 ?? 0) + "<dev string:x447>" + "<dev string:x449>" + (Wave.var_629345ddcae52860 ?? 0) + "<dev string:x447>";
    }

    if(!var_41a0428e9b36add5) {
      text += "<dev string:x415>";
    }
  }

  return text;
}

function private function_6f0b4fa67e197a87(text, visible) {
  if(!isDefined(self.var_7b451602197db9ec)) {
    if(!visible) {
      return;
    }

    self.var_7b451602197db9ec = hud_util::createfontstring("<dev string:x452>", 1.2);
    self.var_7b451602197db9ec hud_util::setpoint("<dev string:x45a>", "<dev string:x45a>", 20, 140);
    self.var_7b451602197db9ec.hidewheninmenu = 0;
  }

  self.var_7b451602197db9ec.alpha = visible ? 1 : 0;
  self.var_7b451602197db9ec setdevtext(text);
}

function private function_2285dab5ea47a6f2() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e(#"hash_3a6a7fdfd9bd6269");

  while(true) {
    enabled = getdvarint(@ "hash_763b13be421f88d", 0) == 1;

    if(enabled) {
      stats = function_c97ddde8c1908a86();
      text = function_e4ba689eb69e8c6c(stats);

      foreach(player in level.players) {
        if(isDefined(player)) {
          player function_6f0b4fa67e197a87(text, 1);
        }
      }
    } else {
      foreach(player in level.players) {
        if(isDefined(player) && isDefined(player.var_7b451602197db9ec)) {
          player function_6f0b4fa67e197a87("<dev string:x30c>", 0);
        }
      }
    }

    wait 0.5;
  }
}

# /