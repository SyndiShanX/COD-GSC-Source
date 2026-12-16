/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b3f8b011222f912.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_26449e17ccb5e71b;
#using script_318bf1750f5608d0;
#using script_35a342a0af11a9c1;
#using script_380ce71bf263d28b;
#using scripts\mp\agents\agent_utils.gsc;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using script_aa3bac81ad4fc8e;
#using script_cc7edad3d14d7bf;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace ztron_ai_zombie;

function private autoexec __init__system__() {
  system::register(#"ztron_ai_zombie", undefined, &pre_main, undefined);
}

function pre_main() {}

function init() {
  function_1c7f4b2c9869c244();
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base", "basic_zombie", &function_719fc9881a7b7e18, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, undefined, undefined, undefined, undefined, undefined, 0);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base_armored_light", "light_armored_zombie", &function_9d029599b8e986e8, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 6, 9, 0, 3, 8, 15);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base", "barreler_zombie", &function_61f506a80d58beb9, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 9, 5, 0, 1, 8, 20);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_shade", "ravager", &function_d304f51698597e03, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 13, 5, 0, 3, 8, 30);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base", "riser_zombie", &function_b5a5e290ccc1050b, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 17, 9, 0, 3, 8, 10);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_hellhound", "hellhound", &function_a6732c4a2e1eb721, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 21, 2, 0, 3, 8, 30);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_vermin", "vermin", &function_70fb9f7c269184c1, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 25, 3, 0, 7, 15, 10);
  def = namespace_652a29c8f9370278::function_6126d573e5775143("zombie_disciple", "disciple", &function_568540eec156b4c9, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 29, 2);
  def.var_6a1cedaf05dbaf69 = 5;
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_parasite", "parasite", &function_76148e3ec1fa3f4f, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 33, 3, 0, 4, 12);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_ghoul", "ghoul", &function_52a5c0ecad004327, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 37, 3, 0, 1, 3);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base_armored_heavy", "heavy_armored_zombie", &function_44f5ef46e7529089, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 41, 3, 0, 8, 15);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_amalgam", "amalgam", &function_75278ef669dc60a4, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 45, 1, 0, 1, 3);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_mangler", "mangler", &function_13c7e11f982c69fe, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 49, 1, 0, 1, 4);
  def = namespace_652a29c8f9370278::function_6126d573e5775143("zombie_mimic", "mimic", &function_44da85f13c2baf7b, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 53, 1, 0, 1, 4);
  def.maxaicount = 4;
  def.var_2a315804ad341a0d = 1;
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_mannequin", "mannequin", &function_b686fd366ef21a0e, &function_454eac4b00457e0c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 57, 1, 0, 4, 10);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base", "pole_zombie", &function_a2f230d3a9211d64, &function_27cf5d6bb45a1ece, &function_de98384230be1da7, 61, 1, 0, 3, 7, 300);
  def = namespace_652a29c8f9370278::function_6126d573e5775143("zombie_disciple_skoll", "elder_disciple", &function_1e29a102529eed3d, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 65, 1);
  def.var_6a1cedaf05dbaf69 = 5;
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base_toxic", "toxic", &function_a879c86daded2e1d, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 69, 3, 0, 4, 10);
  def = namespace_652a29c8f9370278::function_6126d573e5775143("zombie_abom", "abomination", &function_bc328031d27ead01, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, 73, 1, 1, undefined, undefined, 300);
  def.var_6a1cedaf05dbaf69 = 3;
  def.maxaicount = 3;
  def.var_2a315804ad341a0d = 0;
  def.var_9c9bebd72fa2dbe9 = 6;
  def = namespace_652a29c8f9370278::function_6126d573e5775143("zombie_mangler_hvt", "mangler_hvt", &function_80f7573034231728, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_c0e03abd31b91d3c, 77, 1, 1, undefined, undefined, 300);
  def.var_6a1cedaf05dbaf69 = 3;
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_base_abom_crawler", "abom_crawler", &function_34f9ccd15b0e5283, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, -1, -1);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_abom_mega", "mega_abom", &function_d123b38f04c5363, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d, -1, -1, 1);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_triton", "golem", &function_d95a9e71efacd0c4, &function_9fba4f0d70e9fb54, &namespace_716664f8e46a5c3f::function_c0e03abd31b91d3c, -1, -1, 1);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_phobos", "Z-Rex", &function_279d06bc2fe85be1, &function_b909b7abda9734c3, &namespace_716664f8e46a5c3f::function_c0e03abd31b91d3c, -1, -1, 1);
  namespace_652a29c8f9370278::function_6126d573e5775143("zombie_callisto", "zursa", &function_8f6de6178e8b2b67, &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c, &namespace_716664f8e46a5c3f::function_c0e03abd31b91d3c, -1, -1, 1);
  level thread function_ca2fd8a06fde081a();
}

function function_1c7f4b2c9869c244() {
  burnbundle = spawnStruct();
  burnbundle.var_c3f25b11c2247a29 = 40;
  burnbundle.var_78880e1476d45684 = 50;
  burnbundle.var_7ceb375188b38c13 = 30;
  burnbundle.var_29dd3c8b7a515774 = 0.2;
  burnbundle.var_17b6db336154419b = 3;
  burnbundle.flamemaxduration = 3.5;
  burnbundle.var_97012a1fe11397 = 1;
  burnbundle.var_8ff93b06c28b78e2 = 1;
  level.var_3e74032bbe4a375f = burnbundle;
  level.var_15ce4166f92c5163 = 1;
  level.var_7035193e00b67ef0 = 1;
  namespace_c6844df2197438db::function_4ac735395b173fe("heavyZombie_land", "zmb_ai_land_heavy");
  namespace_c6844df2197438db::function_4ac735395b173fe("device_banana_explo", "evt_ztron_hazard_redbarrel_explosion");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_boost_attack_OS", "zmb_ztron_ai_silverback_boost");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_jump_attack_OS", "zmb_ztron_ai_silverback_jump_takeoff");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_jump_attack_land_OS", "zmb_ztron_ai_silverback_jump_land");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_banana_attack_OS", "zmb_ztron_ai_silverback_banana_start");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_banana_explosion_OS", "zmb_ztron_ai_silverback_banana_explo");
  namespace_c6844df2197438db::function_4ac735395b173fe("papaback_pipe_attack_LP", "zmb_ztron_ai_silverback_pipe_thrown_lp", 1);
  level callback::add("on_zombie_phobos_spawn_empowered", &function_5164e6fac07fa9d);
  level callback::add("on_zombie_phobos_spawn_roared", &function_5164e6fac07fa9d);
  level callback::add("on_zombie_phobos_spawn_parasite", &function_5164e6fac07fa9d);
  level callback::add("on_disciple_summon_spawned", &function_5164e6fac07fa9d);
  level callback::add("setup_revealed_ai", &function_5164e6fac07fa9d);
  level callback::add("on_abom_crawler_spawned", &function_5164e6fac07fa9d);
  utility::registersharedfunc(#"zombie_phobos", #"hash_6d1221e0dbecfa82", &function_6cee3d514db310ab);
  utility::registersharedfunc(#"disciple", #"hash_ddbc0720466b1c3e", &function_7d204eebc1d38ce3);
  thread function_e59bb5afd20ecbc5();
}

function function_e59bb5afd20ecbc5() {
  wait 1;
  function_da5d03c98bdf2ecb();
  level callback::remove("disciple_check_passive_spawn_location", #"all");
  level callback::remove("on_entity_hidden_in_prop", #"all");
}

function function_da5d03c98bdf2ecb() {
  utility::add_fx("amalgam_death_ground_fx", "vfx_t10_gameplay_zm_ai_zai_amalgam_death_ch_ztron");
  level.var_b9bef0125ff74d0 = utility::getfx("ztron_hazard_electric_trap_active");
}

function function_8c6501764cf8eda3(pointvalue, var_596fca30c9dbe1d4, var_17fcfd5b3362c17d = 1, var_aaf0227465dcef9c = 1) {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();

  if(var_aaf0227465dcef9c) {
    namespace_716664f8e46a5c3f::function_4e106850bd9eef1a();
  }

  self.pointvalue = pointvalue;
  self.oldgrenadeweapon = self.grenadeweapon;
  self.grenadeweapon = level.weaponnone;
  agent_utils::function_e6724888010b2003();

  if(isDefined(var_596fca30c9dbe1d4)) {
    self.var_361a087ab08adc1c = level.ztron.var_a593aa94dc733518 ?? var_596fca30c9dbe1d4;
    self.var_596fca30c9dbe1d4 = 1;
  }

  if(self.ztron.Basic && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && var_17fcfd5b3362c17d) {
    thread function_70318318601711cb();
  }

  thread function_246e9a1e58dcf9c();
  self setperk("specialty_radarblip", 1);
}

function function_719fc9881a7b7e18() {
  self.ztron.Basic = 1;
  function_8c6501764cf8eda3(100);
  val::set("zombie_init", "allow_unreachable_attack", 0);
  self notify(#"hash_380b82d19d8f6233");
  thread function_9381bb283619f81f();
}

function function_c2855d9e890d2005(newhealth) {
  var_2ca5e6af223d12de = namespace_4f98d1d7dc3196d::function_de5c10056990b7da("diseaseInflictor");
  newhealth = int(newhealth * (1 - 0.04 * var_2ca5e6af223d12de));
  ai::function_38dbe69f03da5207(newhealth);
  self.health = self.maxhealth;
}

function function_b5a5e290ccc1050b() {
  function_8c6501764cf8eda3(100);
  self.spawnloc = undefined;
  val::set("zombie_init", "allow_unreachable_attack", 0);

  if(isDefined(level.ztron.var_cbfc78346d18c0a0)) {
    self.spawnloc = [[level.ztron.var_cbfc78346d18c0a0]]();
  }

  if(!isDefined(self.spawnloc) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && isDefined(level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0)) {
    var_e34770e6dd25f083 = namespace_5dacfe5e65973b06::function_55e798aacb02a82f(self.origin);
    targetloc = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)].origin;

    if(isDefined(var_e34770e6dd25f083) && isDefined(var_e34770e6dd25f083.origin)) {
      targetloc = namespace_52aba2f352ef9408::function_78a5b128a3e32460(var_e34770e6dd25f083.origin, 256, 128);
    }

    targetloc = namespace_52aba2f352ef9408::function_3fe38741460a4a49(targetloc, 80);
    var_3bb6cb11ec34f201 = (0, randomint(360), 0);
  }

  if(!isDefined(self.spawnloc)) {
    self.spawnloc = spawnStruct();
    self.spawnloc.origin = targetloc ?? self.origin;
    self.spawnloc.angles = var_3bb6cb11ec34f201 ?? self.angles;
    self.var_ad3261b44a7138d2 = 1;
  }

  if(!isDefined(self.spawnloc.script_animation)) {
    self.spawnloc.script_animation = "spawn";
  }

  thread agent_spawner::function_ce10e453e7f7bb8e(self.spawnloc);
}

function function_d304f51698597e03() {
  function_8c6501764cf8eda3(100, undefined, 0, 0);
  function_c2855d9e890d2005(65);
}

function function_34f9ccd15b0e5283() {
  function_8c6501764cf8eda3(100, undefined, 0);
}

function function_d123b38f04c5363() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(1000);
  function_c2855d9e890d2005(getdvarint(@ "hash_a7a093199b59d7ad", 50000) + (level.players.size - 1) * 6000 + level.ztron.var_34443329fc6f108f * getdvarint(@ "hash_a7a093199b59d7ad", 50000));
  self.var_cef5832c47f5e009 = 1;
  self.var_ef590d4074c114 = 5000;
}

function function_75278ef669dc60a4() {
  function_8c6501764cf8eda3(350, undefined, 0);
  namespace_716664f8e46a5c3f::function_4e106850bd9eef1a(level.ztron.var_2a2d12c87e88af98, level.ztron.var_3172b140ef7aaae3, level.ztron.var_3bb2add1378575fa, level.ztron.var_7026573ca277eb95);
  self.disallow_knockdown = 1;
  function_c2855d9e890d2005(self.maxhealth + 5000);
  thread function_c9a4cf2708e442b6();
  self.ztron.elite = 1;
  self.aicategory = "elite";
  self.var_8da6b6c99fa544f5 = 1;
  self.var_ec1bfc54caa257ab = 1;
  self.var_840153567385cc6b = 1;
}

function function_9d029599b8e986e8() {
  function_8c6501764cf8eda3(100);
  function_c2855d9e890d2005(self.maxhealth + 250);
}

function function_1a1b3e0a6c77355c() {
  self endon(#"death");
  self.var_361a087ab08adc1c = "walk";
  self.var_596fca30c9dbe1d4 = 1;
  utility::waittill_any_timeout(25, "damage");
  thread function_70318318601711cb(20);
  self.var_361a087ab08adc1c = "sprint";
  self.var_596fca30c9dbe1d4 = undefined;
  zombie_utils::function_a8ce00e0448cb6f0(self.var_361a087ab08adc1c, "ztron", 4);
  self notify(#"speed_change");
}

function function_21d7949c9c945c54() {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_4d64a5b861c8840 = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)];
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    var_4d64a5b861c8840 = level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)];
  }

  return var_4d64a5b861c8840;
}

function function_c9a4cf2708e442b6() {
  self endon(#"death");

  if(self.var_ec53a18db3e4e78c) {
    var_4d64a5b861c8840 = self.var_ec53a18db3e4e78c;
  } else {
    var_4d64a5b861c8840 = function_21d7949c9c945c54();

    if(!isDefined(var_4d64a5b861c8840)) {
      return;
    }

    var_4d64a5b861c8840 = var_4d64a5b861c8840.origin;
  }

  var_deedbf8131a38c1f = var_4d64a5b861c8840 + (0, 0, 1400);
  org = utility::spawn_model("tag_origin", var_deedbf8131a38c1f);
  self.origin = org.origin;
  org thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
  org2 = utility::spawn_model("tag_origin", var_4d64a5b861c8840);
  org2 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
  playFXOnTag(utility::getfx("heavyZombie_land_hintMarker"), org2, "tag_origin");
  self linkTo(org);
  playFXOnTag(utility::getfx("heavyZombie_trail"), org, "tag_origin");
  org moveTo(var_4d64a5b861c8840, 1);
  org waittill(#"movedone");
  namespace_c6844df2197438db::function_877f67a87f79e14d("heavyZombie_land");
  playFX(utility::getfx("heavyZombie_land"), self.origin);
  stopFXOnTag(utility::getfx("heavyZombie_land_hintMarker"), org2, "tag_origin");
  stopFXOnTag(utility::getfx("heavyZombie_trail"), org, "tag_origin");
  org2 delete();
  self unlink();
  waitframe();
  org delete();
  self.disallow_knockdown = 0;
}

function function_44f5ef46e7529089() {
  function_8c6501764cf8eda3(150, "walk", 0);
  namespace_716664f8e46a5c3f::function_4e106850bd9eef1a();
  function_c2855d9e890d2005(self.maxhealth + 700);
  self.disallow_knockdown = 1;
  thread function_1a1b3e0a6c77355c();
  thread function_c9a4cf2708e442b6();
}

function function_61f506a80d58beb9() {
  function_8c6501764cf8eda3(100);
  barrel = namespace_7c9376fb917a244d::function_e0487994b82811eb("decor_barrels_gameplay_flammable_ztron", undefined, self.origin, self.angles, 0);

  if(isDefined(barrel)) {
    barrel notsolid();
    barrel enablelinkTo();
    self enablelinkTo();
    barrel disableaimassist();
    barrel.carried = 1;
    barrel setCanDamage(1);
    barrel.health = 99999;
    barrel linkTo(self, "j_head", (4, 0, 0), (90, 0, 0));
    barrel thread function_1871b28f38c68b14(self);
    barrel thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(120);
  }
}

function function_52018cfc40c361aa() {
  self endon(#"death");
  self waittill(#"damage");
  self.ignoreall = 0;

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor);
  }

  self notify(#"hash_1b92f03ff0f312e0");
  killfxontag(level.var_b9bef0125ff74d0, self, "tag_origin");
  thread namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();
  self notify(#"killpole");
  waitframe();
  self setCanDamage(1);
}

function function_9aad68ea71bc2d83(var_7a06e59d2455af31 = 1) {
  self endon(#"death", #"killpole");
  org = utility::spawn_model("tag_origin", self.origin, self.angles);
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(self, "death");
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(self, "killpole");
  self motionwarpcancel();
  self linkTo(org);
  self setCanDamage(0);
  org moveTo(self.origin + (0, 0, -128), 2);
  org thread namespace_52aba2f352ef9408::function_4906e5def3339380();
  org utility::waittill_any_timeout(3.1, "movedone");

  if(var_7a06e59d2455af31) {
    var_713fcaf3f9dbb825 = spawnStruct();
    var_f9cd5cbcdb7bf574 = namespace_350e41717c58f4d1::function_5af93e037365b05e(var_713fcaf3f9dbb825, undefined, org.origin, org.angles);

    if(isDefined(var_f9cd5cbcdb7bf574)) {
      var_f9cd5cbcdb7bf574 moveTo(var_f9cd5cbcdb7bf574.origin + (0, 0, 128), 3);
    }
  }

  self.noragdoll = 1;
  self setCanDamage(1);
  killfxontag(level.var_b9bef0125ff74d0, self, "tag_origin");
  thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1, undefined, undefined);
}

function function_27cf5d6bb45a1ece() {
  self notify(#"hash_c43bf14dd0d09df1");
  self endon(#"hash_c43bf14dd0d09df1");
  self endon(#"death", #"killpole");
  thread function_52018cfc40c361aa();
  self.ignoreall = 1;
  wait 0.1;
  self.var_361a087ab08adc1c = "sprint";
  self.var_596fca30c9dbe1d4 = 1;
  zombie_utils::function_a8ce00e0448cb6f0(self.var_361a087ab08adc1c, "ztron", 4);
  self notify(#"speed_change");
  var_2ff9bebe06d34fed = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09[randomint(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09.size)];
  targetloc = namespace_52aba2f352ef9408::function_78a5b128a3e32460(var_2ff9bebe06d34fed.origin, 300, 48);
  namespace_716664f8e46a5c3f::function_83baeab9d0850baa(targetloc, 1, 1, -1);
  reachedgoal = 0;
  begintime = gettime();

  while(gettime() - begintime < 10000) {
    if(distancesquared(self.origin, targetloc) < self.goalradius * self.goalradius) {
      reachedgoal = 1;
      break;
    }

    wait 1;
  }

  if(!reachedgoal && !function_32d9d392d80b0a9c()) {
    begintime = gettime();

    while(gettime() - begintime < 10000) {
      if(distancesquared(self.origin, targetloc) < self.goalradius * self.goalradius) {
        break;
      }

      wait 1;
    }
  }

  thread function_9aad68ea71bc2d83(function_32d9d392d80b0a9c());
}

function private function_32d9d392d80b0a9c() {
  arena = level.ztron.var_9b6f9b0f3846ad94;

  if(!arena || !arena.var_cb14c23876606582.size) {
    return true;
  }

  foreach(var_aeee436e98151605 in arena.var_cb14c23876606582) {
    if(self istouching(var_aeee436e98151605)) {
      return true;
    }
  }

  return false;
}

function function_b9bef0125ff74d0() {
  self notify(#"hash_82365a388c69b4e2");
  self endon(#"hash_82365a388c69b4e2");
  self endon(#"death", #"killpole");
  wait 0.25;
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(level.var_b9bef0125ff74d0, self, "tag_origin");
}

function function_a2f230d3a9211d64() {
  profilestart();
  function_8c6501764cf8eda3(100, "sprint");
  self.goalradius = 20;
  self setModel("c_sat_zmb_cosmo_zombie_spacesuit_male_2");
  thread function_b9bef0125ff74d0();
  profilestop();
}

function function_de98384230be1da7(chance) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 1 || level.ztron.roundnumber < 5) {
    return 0;
  }

  if(namespace_350e41717c58f4d1::function_52058b3337155884() >= level.ztron.var_9b6f9b0f3846ad94.var_bbc024c10c8d4b9e) {
    return 0;
  }

  return namespace_716664f8e46a5c3f::function_6f58a8788ecd236d(chance);
}

function function_13c7e11f982c69fe() {
  function_8c6501764cf8eda3(350, "run", 0);
  namespace_716664f8e46a5c3f::function_4e106850bd9eef1a(level.ztron.var_2a2d12c87e88af98, level.ztron.var_3172b140ef7aaae3, level.ztron.var_3bb2add1378575fa, level.ztron.var_7026573ca277eb95);
  function_c2855d9e890d2005(self.maxhealth + 5000);
  self.ztron.elite = 1;
  self.aicategory = "elite";
  self.var_895476d327fa9e31 = 1;
  self.var_840153567385cc6b = 1;
}

function function_80f7573034231728() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(1000);
  function_c2855d9e890d2005(self.maxhealth + 15000 + (level.players.size - 1) * 5000 + level.ztron.var_34443329fc6f108f * 15000);
  thread function_c9a4cf2708e442b6();
  self.var_895476d327fa9e31 = 1;
}

function function_a6732c4a2e1eb721() {
  function_8c6501764cf8eda3(100, "sprint");
  function_c2855d9e890d2005(65);
  self.var_35a7aa7c8c26a89b = 1;
  val::set("zombie_init", "allow_unreachable_attack", 0);
}

function function_70fb9f7c269184c1() {
  self.var_2fcd685f7ad2dc63 = 1;
  function_8c6501764cf8eda3(100, "sprint", 0, 0);
  function_c2855d9e890d2005(65);
  self._blackboard.var_cedd501bdb70cc3f = 100;
  val::set("zombie_init", "allow_unreachable_attack", 0);
  self.var_35a7aa7c8c26a89b = 1;

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(level.ztron.var_9b6f9b0f3846ad94.var_13e779d5bde58881.size > 0) {
      self.spawnloc = level.ztron.var_9b6f9b0f3846ad94.var_13e779d5bde58881[randomint(level.ztron.var_9b6f9b0f3846ad94.var_13e779d5bde58881.size)];
    }
  }

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_568540eec156b4c9() {
  self.ztron.var_175c885f363a4015 = 16;
  function_8c6501764cf8eda3(350, "walk", 0);
  function_c2855d9e890d2005(self.maxhealth + 5000);
  self.ztron.elite = 1;
  self.var_2fcd685f7ad2dc63 = 1;
  self.aicategory = "elite";
  self.var_840153567385cc6b = 1;
  self.var_cef5832c47f5e009 = 1;
  utility::function_32b24db3127bff40("spawn_reveal_ztron", "spawn_reveal");
  self notify(#"hash_5840d907b9454cb");
  thread namespace_52aba2f352ef9408::function_c8250171b708089c(level, "ztron_round_spawning", 45);

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_62987af99257f76d = level.ztron.var_9b6f9b0f3846ad94.center.origin;
    thread function_98d0b158b44cada7(var_62987af99257f76d);
  }
}

function function_7d204eebc1d38ce3() {
  return false;
}

function function_1e29a102529eed3d() {
  self.ztron.var_175c885f363a4015 = 16;
  function_8c6501764cf8eda3(350, "walk", 0);
  function_c2855d9e890d2005(self.maxhealth + 5000);
  self.var_2fcd685f7ad2dc63 = 1;
  self.ztron.elite = 1;
  self.aicategory = "elite";
  self.var_840153567385cc6b = 1;
  self.var_cef5832c47f5e009 = 1;
  self notify(#"hash_5840d907b9454cb");
  thread namespace_52aba2f352ef9408::function_c8250171b708089c(level, "ztron_round_spawning", 45);

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_62987af99257f76d = level.ztron.var_9b6f9b0f3846ad94.center.origin;
    thread function_98d0b158b44cada7(var_62987af99257f76d);
  }
}

function function_98d0b158b44cada7(goalpos, radius = 32) {
  self endon(#"death");
  self setgoalpos(goalpos, radius);
  set_forcegoal();
  self waittill(#"goal");
  unset_forcegoal();
}

function set_forcegoal() {
  if(isDefined(self.set_forcedgoal)) {
    return;
  }

  self.oldfightdist = self.pathenemyfightdist;
  self.oldmaxdist = self.pathenemylookahead;
  self.oldmaxsight = self.maxsightdistsqrd;
  self.pathenemyfightdist = 8;
  self.pathenemylookahead = 8;
  self.maxsightdistsqrd = 1;
  self.set_forcedgoal = 1;
}

function unset_forcegoal() {
  if(!isDefined(self.set_forcedgoal)) {
    return;
  }

  self.pathenemyfightdist = self.oldfightdist;
  self.pathenemylookahead = self.oldmaxdist;
  self.maxsightdistsqrd = self.oldmaxsight;
  self.set_forcedgoal = undefined;
  self.oldfightdist = undefined;
  self.oldmaxdist = undefined;
  self.oldmaxsight = undefined;
}

function function_bc328031d27ead01() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(500);
  function_c2855d9e890d2005(self.maxhealth + 15000 + (level.players.size - 1) * 5000 + level.ztron.var_34443329fc6f108f * 15000);
  self.var_cef5832c47f5e009 = 1;
  thread namespace_52aba2f352ef9408::function_c8250171b708089c(level, "ztron_round_spawning", 45, undefined, undefined, undefined, 0);
  var_4d64a5b861c8840 = function_21d7949c9c945c54();

  if(isDefined(var_4d64a5b861c8840)) {
    org = utility::spawn_model("tag_origin", var_4d64a5b861c8840.origin - (0, 0, 256));
  }

  if(isDefined(org)) {
    org thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
    thread function_6623ec890b434622(org, var_4d64a5b861c8840.origin);
  }
}

function function_6623ec890b434622(org, targetorigin) {
  self endon(#"death");
  self.origin = org.origin;
  self linkTo(org);
  wait 1;
  playFX(utility::getfx("lightning_spawn"), targetorigin);
  org moveTo(targetorigin + (0, 0, 24), 3);
  wait 3;
  namespace_c6844df2197438db::function_877f67a87f79e14d("heavyZombie_land");
  wait 0.5;
  self unlink();
  waitframe();
  org delete();
}

function function_52a5c0ecad004327() {
  self.var_2fcd685f7ad2dc63 = 1;
  function_8c6501764cf8eda3(350, undefined, 0);
  namespace_716664f8e46a5c3f::function_4e106850bd9eef1a(level.ztron.var_2a2d12c87e88af98, level.ztron.var_3172b140ef7aaae3, level.ztron.var_3bb2add1378575fa, level.ztron.var_7026573ca277eb95);
  function_c2855d9e890d2005(self.maxhealth + 2000);

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_8f6de6178e8b2b67() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(1000);
  function_c2855d9e890d2005(25000 + level.players.size * 6000 + level.ztron.var_34443329fc6f108f * 25000);

  for(var_4d54160378fa19cf = 0; var_4d54160378fa19cf < 2; var_4d54160378fa19cf++) {
    if(isDefined(self.var_49d756f6c3af84e9[var_4d54160378fa19cf])) {
      self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_cef5832c47f5e009 = 1;
    }
  }

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_76148e3ec1fa3f4f() {
  self.var_2fcd685f7ad2dc63 = 1;
  self.var_6820d1249495110a = 1;
  self.ztron.var_175c885f363a4015 = 16;
  function_8c6501764cf8eda3(100, undefined, 0);
  self.var_35a7aa7c8c26a89b = 1;

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }

  val::set("ztron_ai_zombie", "dont_evolve", 1);
  self function_786bb6aa1b76c7ee("default_float_height", 40);
  self._blackboard.var_fc25cdb6c8f6b8bf = 200;
  self._blackboard.var_d075c035f7081d2a = 400;
  function_c2855d9e890d2005(30);
}

function function_44da85f13c2baf7b() {
  self.ztron.elite = 1;
  function_8c6501764cf8eda3(500, undefined, 0);
  namespace_716664f8e46a5c3f::function_4e106850bd9eef1a(level.ztron.var_2a2d12c87e88af98, level.ztron.var_3172b140ef7aaae3, level.ztron.var_3bb2add1378575fa, level.ztron.var_7026573ca277eb95);
  function_c2855d9e890d2005(self.maxhealth + 5000);

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_a879c86daded2e1d() {
  function_8c6501764cf8eda3(100, "sprint", 0);
  utility::function_32b24db3127bff40("phobos_empowered", "off_tube");
}

function function_d95a9e71efacd0c4() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(1000);
  function_c2855d9e890d2005(getdvarint(@ "hash_a8c056f08349c820", 35000) + (level.players.size - 1) * 6000 + level.ztron.var_34443329fc6f108f * getdvarint(@ "hash_a8c056f08349c820", 35000));
  self.var_818c06f9a89fb0ba = 1;

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_9fba4f0d70e9fb54() {
  self endon(#"death");
  thread namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();

  while(true) {
    if(self getaiblackboarddynamic("goingToSpawnPoint") == 1 && self.favoriteenemy) {
      self clearbtgoal(2);
      self function_786bb6aa1b76c7ee("goingToSpawnPoint", 0);
    }

    wait 0.5;
  }
}

function function_279d06bc2fe85be1() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(1000);
  function_c2855d9e890d2005(getdvarint(@ "hash_7a129a8de6271633", 50000) + (level.players.size - 1) * 6000 + level.ztron.var_34443329fc6f108f * getdvarint(@ "hash_7a129a8de6271633", 50000));
  self.var_361a087ab08adc1c = "walk";
  self.var_183395a55b9ebcf4 = &function_8de0e1e9a95f0421;
  self.var_f6540b6336f76a68 = 1;
  self.var_818c06f9a89fb0ba = 3;

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
  }
}

function function_b909b7abda9734c3() {
  self endon(#"death");
  thread namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();
  thread function_a014cec5c4b3f788();
}

function private function_a014cec5c4b3f788() {
  self notify(#"hash_f7ed49dbbe1b282");
  self endon(#"hash_f7ed49dbbe1b282");
  self endon(#"death");

  while(true) {
    var_da1faae412a5ef53 = -64;
    isstuck = undefined;

    if(isDefined(level.ztron.slayer.var_9b6f9b0f3846ad94.center)) {
      var_da1faae412a5ef53 = level.ztron.slayer.var_9b6f9b0f3846ad94.center.origin[2] - 16;
    }

    if(isDefined(self.var_4d74cede8cfcdb6) && distance(self.var_4d74cede8cfcdb6, self.origin) < 16) {
      if(!isDefined(self.var_81affa1cb78e9517)) {
        self.var_81affa1cb78e9517 = gettime();
      }

      if(gettime() - self.var_81affa1cb78e9517 > 8000) {
        isstuck = 1;
        self.var_81affa1cb78e9517 = undefined;
      }
    } else {
      self.var_4d74cede8cfcdb6 = self.origin;
      self.var_81affa1cb78e9517 = undefined;
    }

    if(self.origin[2] < var_da1faae412a5ef53 || isstuck) {
      self motionwarpcancel();
      org = utility::spawn_model("tag_origin", self.origin);
      self linkTo(org);
      org thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
      framecount = 30;
      framefrac = 1 / framecount;
      frac = 0;
      targetpos = level.ztron.slayer.var_9b6f9b0f3846ad94.var_d972772a87e9fa2f[randomint(level.ztron.slayer.var_9b6f9b0f3846ad94.var_d972772a87e9fa2f.size)].origin + (0, 0, 64);
      var_9273bee737c9de2a = utility::function_6f5d2e1f1ff70482(50);

      while(frac < 1) {
        neworigin = math::get_point_on_parabola(self.origin, targetpos, 500, frac);
        org moveTo(neworigin, var_9273bee737c9de2a);
        frac += framefrac;
        wait var_9273bee737c9de2a;
      }

      org moveTo(targetpos, var_9273bee737c9de2a);
      org waittill(#"movedone");
      wait 0.1;
      self unlink();
      waitframe();
      org delete();
    }

    wait 1;
  }
}

function function_8de0e1e9a95f0421() {
  return function_b3988325430ce242("zombie_base");
}

function function_6cee3d514db310ab() {
  var_e26d99d8ae55f248 = "j_ball_le";
  var_e27671d8ae5fb8fe = "j_ball_ri";
  var_f8eceb9cf09ff85f = self gettagorigin(var_e26d99d8ae55f248) - (0, 0, 10);
  var_4ba4cc6f00f750bd = self gettagorigin(var_e27671d8ae5fb8fe) - (0, 0, 10);
  self.legs[0].owner = self;
  self.legs[0] utility::scriptable_setparententity(self, var_f8eceb9cf09ff85f - self.origin);
  self.legs[1].owner = self;
  self.legs[1] utility::scriptable_setparententity(self, var_4ba4cc6f00f750bd - self.origin);
  thread function_fe95a577a479b09f();
}

function function_fe95a577a479b09f() {
  level endon(#"ztron_game_is_over");
  leg_le = self.legs[0];
  leg_ri = self.legs[1];
  self waittill(#"death");

  if(isDefined(leg_le) && leg_le getscriptableparthasstate("health", "no_damage")) {
    leg_le setscriptablepartstate("collision", "no_collision");
    leg_le setscriptablepartstate("health", "no_damage");
  }

  if(isDefined(leg_ri) && leg_ri getscriptableparthasstate("health", "no_damage")) {
    leg_ri setscriptablepartstate("collision", "no_collision");
    leg_ri setscriptablepartstate("health", "no_damage");
  }

  wait 0.1;

  if(isDefined(leg_le)) {
    leg_le freescriptable();
  }

  if(isDefined(leg_ri)) {
    leg_ri freescriptable();
  }
}

function function_5164e6fac07fa9d(params) {
  if(isDefined(params.zombie)) {
    zombie = params.zombie;
    zombie.ztron = spawnStruct();
    zombie function_8c6501764cf8eda3(100);
    zombie thread namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();
    zombie.var_e404556cbd0d36fd = &namespace_652a29c8f9370278::function_2d459ce49ce8b45e;

    if(zombie.subclass == "zombie_mimic") {
      function_c2855d9e890d2005(self.maxhealth + 2000);
    }

    zombie thread namespace_52aba2f352ef9408::function_c8250171b708089c(level, "ztron_round_spawning", 20);

    if(level.ztron.var_91517987ca332e2a) {
      level.ztron.var_91517987ca332e2a++;
    }
  }
}

function function_b686fd366ef21a0e() {
  function_8c6501764cf8eda3(undefined, "sprint", 0);
  self.nogib = 1;
  self.lifecount = 2;
  self.var_d8f82e76c2931622 = 1;
  val::function_fe5fe7cd67808fa1(0);
  val::set("mannequin", "allow_dismember", 0);
  thread function_fff4efe19eff4bee();
  function_c2855d9e890d2005(150);
  thread namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();
}

function function_fff4efe19eff4bee() {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  utility::waittill_any_ents(level, "round_over", self, "lifespan_approached");

  if(self.aifrozen) {
    asm::unfreeze_ai();
  }

  self setCanDamage(1);
  val::function_fe5fe7cd67808fa1(1);
  thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(1);
}

function function_454eac4b00457e0c() {
  level endon(#"ztron_game_is_over", #"round_over");
  self endon(#"death");

  if(level.ztron.var_49108b7aaeef7d7f) {
    self setCanDamage(0);
    wait 0.1;
    asm::freeze_ai();
    self function_e8726d980fa12944();

    while(!self getcandamage()) {
      wait 0.5;

      foreach(player in level.players) {
        var_bae30b509595858b = 62500;

        if(distance2dsquared(self.origin, player.origin) < var_bae30b509595858b || level.ztron.var_cd7b5b2d9403d4fe) {
          asm::unfreeze_ai();
          self visiblesolid();
          self setCanDamage(1);
          break;
        }
      }
    }
  }

  utility::ent_flag_set("mannequin_awake");
  thread function_636129cdbd4b12d7();

  while(true) {
    self waittill(#"damage", idamage, attacker);

    if(idamage > self.health) {
      if(self.lifecount <= 0) {
        self notify(#"lifespan_approached");
        return;
      }

      self setCanDamage(0);
      utility::ent_flag_clear("mannequin_awake");
      function_194810b88f672f29(1);
      asm::freeze_ai();
      self function_7f8988ce63c1623d(0);
      wait 3;
      asm::unfreeze_ai();
      self function_7f8988ce63c1623d(1);
      function_194810b88f672f29(1);
      self.health = self.maxhealth;
      utility::ent_flag_set("mannequin_awake");
      self setCanDamage(1);
      self.lifecount--;
      self.nogib = self.lifecount > 0;
    }
  }
}

function function_194810b88f672f29(time) {
  zombie_stun::stun_ai(time);
  self setscriptablepartstate("dark_aether_field_bubble", "dark_aether_field_bubble_on");
  wait time;
  self setscriptablepartstate("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function function_636129cdbd4b12d7() {
  level endon(#"ztron_game_is_over", #"round_over");
  self endon(#"death");
  fx = utility::getfx("nova_juice_me_aura_fx");
  waitframe();

  if(utility::ent_flag("mannequin_awake")) {
    namespace_b477ed59276103f8::function_a2884eba34f8ea6b(fx, self, "j_spine4");
  }

  while(true) {
    self waittill(#"mannequin_awake");

    if(utility::ent_flag("mannequin_awake")) {
      namespace_b477ed59276103f8::function_a2884eba34f8ea6b(fx, self, "j_spine4");
      continue;
    }

    namespace_b477ed59276103f8::function_e27a6bea74e7c33d(fx, self, "j_spine4");
  }
}

function function_246e9a1e58dcf9c() {
  if(self.ztron.boss) {
    return;
  }

  self endon(#"death", #"hash_5840d907b9454cb");
  var_ca15e7b0415acd42 = self.origin;
  maxtries = self.ztron.var_175c885f363a4015 ?? 8;
  tries = maxtries;
  var_ea18a0c17230293d = 576;

  while(true) {
    wait 1;

    if(self.team == "allies") {
      continue;
    }

    if(!isDefined(self.favoriteenemy)) {
      continue;
    }

    if(self.ignoreall) {
      continue;
    }

    if(!self getcandamage()) {
      continue;
    }

    if(!isalive(self.favoriteenemy) || player::isinlaststand(self.favoriteenemy)) {
      continue;
    }

    if(isPlayer(self.favoriteenemy) && self.favoriteenemy bgb::is_enabled("idle_eyes") || self.favoriteenemy.var_1136ead1ffb2b240) {
      continue;
    }

    if(distancesquared(var_ca15e7b0415acd42, self.origin) < var_ea18a0c17230293d) {
      tries--;

      if(tries <= 0) {
        namespace_9b1aa3bb57fcf203::debugmsg("---------------- KILLING STUCK ZOMBIE: " + self.origin);
        namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1);
      }

      continue;
    }

    var_ca15e7b0415acd42 = self.origin;
    tries = maxtries;
  }
}

function function_9381bb283619f81f() {
  self notify(#"hash_504016c6c6b7c007");
  self endon(#"hash_504016c6c6b7c007");
  level endon(#"ztron_game_is_over");
  self endon(#"death");

  while(true) {
    if(namespace_b76ff2659823e89d::is_crawling()) {
      thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(8);
      return;
    }

    wait 0.1;
  }
}

function function_ca2fd8a06fde081a(var_4b569e899631daad) {
  self notify(#"hash_1696b1f16fe9e788");
  self endon(#"hash_1696b1f16fe9e788");
  level endon(#"ztron_game_is_over");

  while(true) {
    if(isDefined(level.ztron.var_9b6f9b0f3846ad94) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      if(level.ztron.var_316dc0679575bf4d >= 15) {
        namespace_9b1aa3bb57fcf203::debugmsg("Issuing a KITE DETECTION notification");

        foreach(ai in level.ztron.zombies) {
          ai notify(#"kiting_detected");
        }

        wait 10;
      }
    }

    wait 0.5;
  }
}

function function_70318318601711cb(var_ee943c85cb2f67d = 45) {
  self notify(#"hash_4d5a8cb722d67f47");
  self endon(#"hash_4d5a8cb722d67f47");
  level endon(#"ztron_game_is_over", #"hash_4e5618a599538645");

  if(getdvarint(@ "hash_3875f4b763dc6224", 1) == 0) {
    return;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 1) {
    return;
  }

  self endon(#"death");
  msg = utility::waittill_any_timeout(var_ee943c85cb2f67d, "kiting_detected");

  if(isDefined(self.lastdamagedtime) && gettime() - self.lastdamagedtime <= 2000) {
    thread function_70318318601711cb(15);
  }

  if(!self.var_41a10996703cecb2) {
    self.var_41a10996703cecb2 = 1;
    level.ztron.var_316dc0679575bf4d++;
    thread function_91957a6751e630bf();
  }

  if(msg == "kiting_detected") {
    wait randomfloat(8);
  }

  self.var_596fca30c9dbe1d4 = undefined;
  var_2bb716838d09dcba = namespace_716664f8e46a5c3f::function_301ea1a231b88fb2(self.var_361a087ab08adc1c);

  if(level.ztron.var_371903e5801e0e08 && var_2bb716838d09dcba == "super_sprint") {
    return;
  }

  if(var_2bb716838d09dcba != self.var_361a087ab08adc1c && !self._blackboard.isunderwater) {
    namespace_716664f8e46a5c3f::function_dac12bb77573fab(var_2bb716838d09dcba);
  }

  if(self.var_361a087ab08adc1c != "super_sprint") {
    thread function_70318318601711cb(10);
  }

  if(!self.ztron.boss) {
    thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomintrange(25, 45));
  }

  val::set("antiKiteBoost", "collide_with_ai_allies", 0);
  val::set("antiKiteBoost", "script_pushable_by_ai", 0);
  val::set("antiKiteBoost", "script_pushable", 0);
  val::set("antiKiteBoost", "ignore_ai_collision", 1);
  targetloc = namespace_e8cf454f51a4286b::function_8c2aa5e7037af31c().origin;
  level thread namespace_9b1aa3bb57fcf203::draw_circle(targetloc, 24, (1, 0, 0), undefined, undefined, 4);

  if(isDefined(targetloc)) {
    thread namespace_716664f8e46a5c3f::function_83baeab9d0850baa(targetloc, 1, 1, 4);
  } else {
    thread namespace_716664f8e46a5c3f::function_83baeab9d0850baa(self.ztron.original_origin, 1, 1, 4);
  }

  utility::waittill_any_timeout(8, "goal");

  if(self.var_361a087ab08adc1c == "super_sprint") {
    var_2bb716838d09dcba = namespace_716664f8e46a5c3f::function_d1f9246886709b7f(self.var_361a087ab08adc1c);

    if(var_2bb716838d09dcba != self.var_361a087ab08adc1c && !self._blackboard.isunderwater) {
      namespace_716664f8e46a5c3f::function_dac12bb77573fab(self.var_361a087ab08adc1c);
    }
  }

  self clearenemy();
  self.favoriteenemy = undefined;
  namespace_716664f8e46a5c3f::function_29bbc6846013b71b();

  if(isDefined(self.favoriteenemy)) {
    self getenemyinfo(self.favoriteenemy);
  }

  val::reset_all("antiKiteBoost");
  thread function_70318318601711cb(20);
}

function function_91957a6751e630bf() {
  self notify(#"hash_34c9d8365d4527f");
  self endon(#"hash_34c9d8365d4527f");
  self waittill(#"death");
  level.ztron.var_316dc0679575bf4d = int(clamp(level.ztron.var_316dc0679575bf4d - 1, 0, level.ztron.var_316dc0679575bf4d));
}

function function_1871b28f38c68b14(carrier) {
  self endon(#"death");
  carrier waittill(#"death");
  self unlink();
  self solid();
  impulse = (anglesToForward(self.angles) + (0, 0, 5)) * 3;
  self physicslaunchserver(self.origin, impulse);
  self enableaimassist();
  thread namespace_7c9376fb917a244d::function_e589d3e643949b6(1, self);
}

function function_555a3760f7f13d53(ent) {
  if(!isagent(ent)) {
    return false;
  }

  return ent.subclass == "zombie_base" || ent.subclass == "zombie_base_armored_light" || ent.subclass == "zombie_base_armored_heavy";
}