/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ca4034d0b68a7d4.gsc
**********************************************/

#using script_437ee0f94301721b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_bdb08507b3b7b94;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_4fea501e92e18bcd;

function function_2b091127547f62bc(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(settings) {
    utility::add_fx("zmb_uranus_toxic_screen_vfx", settings.var_4ceff682015dba3f);
  }

  devgui_init(settings);
}

function function_681b09f6be6ffaf5() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  zombie_uranus::function_f3455f197a2babfe(#"hash_3ba3d061e1acd462", settings.var_803418f96ddee261);
  thread function_7cf6c69936815c30();
  zombie_uranus::function_13fe58fc3447964("uranus_skill_toxic", &function_7b3837ca0b1a59a5);
  callback::add(#"on_ai_killed", &function_4c3c58b0ad321dd0);
}

function private function_7cf6c69936815c30() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  var_d3f7ff1bfcf8da87 = self gettagorigin("tag_mouth_fx", 1) ?? self.origin;
  self.var_1d582db848b551b2 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a45c2f4239faf628, var_d3f7ff1bfcf8da87);

  if(utility::hastag(self.model, "tag_mouth_fx")) {
    self.var_1d582db848b551b2 linkTo(self, "tag_mouth_fx", (0, 0, 0), (0, 0, 0));
  }

  thread utility::delete_on_death(self.var_1d582db848b551b2);
}

function function_4c3c58b0ad321dd0(params) {
  foreach(fog in self.var_cffd1bde314455c8) {
    thread function_350579b3abd11e15(fog);
  }

  self.var_cffd1bde314455c8 = [];
}

function function_8c6745c1b20befa3(target) {
  level endon(#"game_ended");
  self endon(#"death");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_d0f992708a5b0e59 = 1;

  if(!isDefined(self.var_cffd1bde314455c8)) {
    self.var_cffd1bde314455c8 = [];
  }

  zombie_uranus::function_e746cae7b301ec8f(#"hash_61ccd92bbf0ca313");
  zombie_uranus::function_e746cae7b301ec8f(#"hash_3ba3d061e1acd462");
  zombie_uranus::function_8b93ea0ccfb68fb6("uranus_toxic_mouth");
  thread function_3240f60597cc343b();

  if(randomint(100) < 20) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_eab78f27471b687f"]);
  }

  msg = utility::waittill_any_return("uranus_toxic_charge_end", "uranus_damaged");

  if(msg == "uranus_damaged") {
    function_767a0657a0a9788();
    return;
  }

  function_d47f39c122c791fb(self, self.var_1d582db848b551b2.origin);
  wait 5;
  asm::asm_fireevent(self.asmname, "exit_loop");
  function_767a0657a0a9788();
}

function function_d47f39c122c791fb(owner, start_pos, var_23744b53d4f176d8) {
  positions = utility::callsharedfunc(#"zombie_uranus", #"hash_5da8be93e88c8fb");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  for(i = 0; i < positions.size; i++) {
    fog = utility::spawn_model(settings.var_a45c2f4239faf628, start_pos);
    fog.radius = settings.var_a0fbdc2f075470d6;
    fog.height = settings.var_4ea52655f3dba4b;
    fog.owner = owner;

    if(owner.var_cffd1bde314455c8) {
      owner.var_cffd1bde314455c8[owner.var_cffd1bde314455c8.size] = fog;
    }

    fog thread function_4dc3c7d08f0ea3c7(positions[i], start_pos, var_23744b53d4f176d8);
  }

  utility::callsharedfunc(#"zombie_uranus", #"hash_60b929ba0ef8ba4e", settings.lightingtoxic);
}

function private function_3240f60597cc343b() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"uranus_damaged");
  self.var_1d582db848b551b2 utility::function_32b24db3127bff40("fog_source", "vfx_on");
  self asmsetstate(self.asmname, "toxic_attack_intro");
  var_2ea81f27645b2918 = namespace_9cd089cdedbfd3bd::function_cda57855e80cbb23("toxic_attack_intro");
  wait var_2ea81f27645b2918;
  self notify(#"uranus_toxic_charge_end");
}

function private function_767a0657a0a9788() {
  self.var_1d582db848b551b2 utility::function_32b24db3127bff40("fog_source", "vfx_off");
  self.var_d0f992708a5b0e59 = 0;
  zombie_uranus::function_e340ac80ef36145a("uranus_toxic_mouth");
}

function function_4dc3c7d08f0ea3c7(target, start_pos, var_23744b53d4f176d8) {
  self notify(#"hash_19948d9636670fb");
  self endon(#"hash_19948d9636670fb");
  level endon(#"game_ended");
  fog = self;
  owner = fog.owner;

  if(isalive(owner)) {
    owner endon(#"death");
  }

  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  fog utility::function_32b24db3127bff40("fog_around", "vfx_on");
  var_8008c0c095690471 = utility::drop_to_ground(target.origin, 50, -1000);
  fog.targetpos = var_8008c0c095690471;

  if(function_5d7a3af3f0feb18e()) {
    fog thread function_64814f064671b4b3();
  }

  mover = utility::spawn_model("tag_origin", start_pos);

  if(isalive(owner)) {
    owner thread utility::delete_on_death(mover);
  }

  fog.mover = mover;
  fog linkTo(mover, "tag_origin", (0, 0, 0), (0, 0, 0));
  mover moveTo(var_8008c0c095690471, settings.var_3ac2d335aedf9802);
  wait settings.var_3ac2d335aedf9802;
  fog.var_f69738c82f8dcd3b = 1;
  fog thread function_da39b764d6df0feb(var_8008c0c095690471, settings.var_abcb5b0c08553b50, var_23744b53d4f176d8);
  fog childthread function_e6ec77bfe3b6c666();

  if(var_23744b53d4f176d8) {
    level waittill(var_23744b53d4f176d8);
  } else {
    wait settings.var_abcb5b0c08553b50;
  }

  fog notify(#"hash_b57d8ccbd9bd829");
  fog.var_f69738c82f8dcd3b = 0;
  fog utility::function_32b24db3127bff40("fog_around", "vfx_off");
  wait 2;
  function_350579b3abd11e15(fog);
}

function function_350579b3abd11e15(fog) {
  if(!fog) {
    return;
  }

  owner = fog.owner;
  phase = owner.phase ?? 1;
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  utility::callsharedfunc(#"zombie_uranus", #"hash_60b929ba0ef8ba4e", settings.phase_list[phase - 1].lighting);
  fog utility::function_32b24db3127bff40("fog_around", "vfx_off");

  if(fog.mover) {
    fog unlink();
    fog.mover delete();
    fog.mover = undefined;
  }

  if(owner) {
    owner.var_cffd1bde314455c8 = arrayremove(owner.var_cffd1bde314455c8, fog);
  }

  fog delete();
}

function private function_da39b764d6df0feb(pos, duration, var_23744b53d4f176d8) {
  level endon(#"game_ended");
  self endon(#"death");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  mdl = utility::spawn_model(settings.var_a45c2f4239faf628, pos);
  mdl endon(#"death");

  if(isalive(self.owner)) {
    self.owner thread utility::delete_on_death(mdl);
  }

  mdl utility::function_32b24db3127bff40("fog_center", "vfx_on");

  if(var_23744b53d4f176d8) {
    level waittill(var_23744b53d4f176d8);
  } else {
    wait duration;
  }

  mdl utility::function_32b24db3127bff40("fog_center", "vfx_disappear");
  wait 2;
  mdl utility::function_32b24db3127bff40("fog_center", "vfx_off");
  wait 1;
  mdl delete();
}

function private function_e6ec77bfe3b6c666() {
  self notify(#"hash_49a3efe2384398d5");
  self endon(#"hash_49a3efe2384398d5");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_b57d8ccbd9bd829");
  wait 1;

  while(self.var_f69738c82f8dcd3b) {
    targets = self.owner function_f017e352a29a57a1(self.origin, self.radius, 1);

    foreach(target in targets) {
      if(target.origin[2] > self.origin[2] + self.height) {
        continue;
      }

      target thread function_804ce0dc3e919a40(self);
    }

    wait 0.5;
  }
}

function private function_804ce0dc3e919a40(fog) {
  self notify(#"hash_936ca0ecb500ede6");
  self endon(#"hash_936ca0ecb500ede6");
  level endon(#"game_ended");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(!self.var_4cc711f5f376523f) {
    thread utility::callsharedfunc(#"zombie_uranus", #"hash_97a8f5361cf37a44", fog);
    thread utility::callsharedfunc(#"zombie_uranus", #"hash_918c6230c5839b4d", fog);
    self.var_4cc711f5f376523f = 1;

    if(!isDefined(self.var_a14384aecdfda93c)) {
      self.var_a14384aecdfda93c = self.maxhealth;
    }

    ratio = 1 - settings.var_bcaea73055ae94db;
    self.maxhealth = int(self.var_a14384aecdfda93c * ratio);
    self.health = min(self.health, self.maxhealth);

    if(self.health > 1) {
      health = self.health;
      self dodamage(1, self.origin, self, undefined, "MOD_TRIGGER_HURT");
      self playlocalsound("evt_ai_uranus_toxic_fog_plr_hit");
      self.health = health;
    }

    fx = utility::getfx("zmb_uranus_toxic_screen_vfx");
    playfxontagforclients(fx, self, "tag_eye", self);

    if(settings.toxicpostfx) {
      pbgpostfxbundlestart(self, settings.toxicpostfx);
      self playlocalsound("evt_toxic_fog_hallucination_start_plr");
      self playLoopSound("evt_toxic_fog_hallucination_lp_plr");
    }
  }

  utility::waittill_any_timeout(3, "death_or_disconnect");

  if(self) {
    self notify(#"hash_5a198408c604399c");
    utility::callsharedfunc(#"zombie_uranus", #"hash_42c16ac0465085db");
    utility::callsharedfunc(#"zombie_uranus", #"hash_7f15bcf85cab1554");
    fx = utility::getfx("zmb_uranus_toxic_screen_vfx");
    stopfxontagforclients(fx, self, "tag_eye", self);

    if(settings.toxicpostfx) {
      pbgpostfxbundleend(self, settings.toxicpostfx);
      self stoploopsound("evt_toxic_fog_hallucination_lp_plr");
      self playlocalsound("evt_toxic_fog_hallucination_stop_plr");
    }

    self.maxhealth = self.var_a14384aecdfda93c;

    if(self.health < self.maxhealth) {
      self.health += 1;
      self dodamage(1, self.origin, self, undefined, "MOD_TRIGGER_HURT");
    }

    self.var_4cc711f5f376523f = 0;
  }
}

function function_7b3837ca0b1a59a5() {
  if(getdvarint(@ "hash_3cd98fdd1a0c1444")) {
    return false;
  }

  if(!zombie_uranus::function_420be0b5922e064b()) {
    return false;
  }

  if(zombie_uranus::function_56bba925f7e670ca() < 3) {
    return false;
  }

  if(self.var_d0f992708a5b0e59) {
    return false;
  }

  if(self.var_cffd1bde314455c8.size > 0) {
    return false;
  }

  if(zombie_uranus::function_77fe61b379db2fef(#"hash_3ba3d061e1acd462")) {
    return false;
  }

  return true;
}

function function_83f1269dbec675ef(taskid, params) {
  targets = zombie_uranus::function_976534a40ba39879(0, 1);

  if(targets.size == 0) {
    return anim.failure;
  }

  self.var_dba7c1367c0b2f24 = targets[0];
  return anim.success;
}

function function_ea528c7045c55d38(taskid, params) {
  thread function_8c6745c1b20befa3(self.var_dba7c1367c0b2f24);
  return anim.success;
}

function function_6dc7a9b5536d738b(taskid, params) {
  if(self.var_d0f992708a5b0e59) {
    return anim.running;
  }

  return anim.success;
}

function devgui_init(settings) {
  level.var_aee0efe9a0123a89 = settings;
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x48>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x61>", &function_e8638ebf8433596c, undefined, 40);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x74>", "<dev string:x86>", &function_402f18e5ff45a82, 1, 41);
  devgui::function_77df7fe7dd273e10();
}

function private function_e8638ebf8433596c() {
  URANUS = level.var_144986768358085e;
  URANUS thread function_8c6745c1b20befa3(level.players[0]);
}

function private function_5d7a3af3f0feb18e() {
  return getdvarint(@ "hash_f997cbd2e1865ce1");
}

function private function_402f18e5ff45a82() {
  devgui::function_3f8a26ec96988e80("<dev string:xa2>", @ "hash_f997cbd2e1865ce1");

  if(function_5d7a3af3f0feb18e() && level.var_144986768358085e) {
    level.var_144986768358085e thread debug_draw();
    return;
  }

  level endon(#"hash_f89e58f58f0e8471");
}

function private debug_draw() {
  level endon(#"game_ended");
  level endon(#"hash_f89e58f58f0e8471");
  self endon(#"death");

  while(true) {
    sphere(self.var_1d582db848b551b2.origin, 300, (1, 0, 0), 0, 1);
    waitframe();
  }
}

function private function_64814f064671b4b3() {
  self notify(#"hash_b604bf77dbaa1ac7");
  self endon(#"hash_b604bf77dbaa1ac7");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    color = self.var_f69738c82f8dcd3b ? (0, 1, 0) : (0.5, 0.5, 0.5);
    utility::draw_circle(self.origin, self.radius, color, 1, 0, 1);
    line(self.origin, self.targetpos, (0, 1, 0));
    waitframe();
  }
}

# /