/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31af9060592e982c.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_collision.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_head.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spit.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_roar.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c0f9e550c4119589;

function function_6730a542a916ec66() {}

function function_5daa33716317b8e0() {}

function function_1657a16864ba6355(asmname, statename, params) {
  self function_786bb6aa1b76c7ee("is_outside_arena", 1);
  self._blackboard.var_6391b373c0f57a6d = 1;
  namespace_b0c007e629005afd::function_ce05ecd4fb90717(self);
  thread function_b767b0ee44b93890();
  self settraversalattributes(self.origin, self.var_54bd127ccf605110, self.var_ba85105d4fb5fd83, (0, 0, 0));
  thread utility::thread_on_notify("roar_start", &function_5f8dc1ca7561fecb, self, self, ["jumpin_terminate"]);
  thread utility::thread_on_notify("jumpout_prep", &function_8b75520fc137317a, self, self, ["jumpin_terminate"]);
}

function jumpout_terminate(asmname, statename, params) {
  self function_786bb6aa1b76c7ee("is_outside_arena", 1);
  namespace_d1ff8db911414941::function_8341a72f3af22dd0();
  self notify(#"jumpout_terminate");
  self settraversalattributes(self.origin, self.var_3ba4d50a97760a5b, self.angles, (0, 0, 0));
}

function function_563d7ab2505ebc8c(asmname, statename, params) {
  utility::function_7c10ea82c1e305b8("out_of_arena", "off");
  self animmode("nogravity");
  thread utility::thread_on_notify("remove_immunity", &remove_immunity, self, self, ["jumpin_terminate"]);
  thread utility::thread_on_notify("hit_ground", &hit_ground, self, self, ["jumpin_terminate"]);
  self settraversalattributes(self.origin, self.var_3ba4d50a97760a5b, self.angles, (0, 0, 0));
}

function jumpin_terminate(asmname, statename, params) {
  self function_786bb6aa1b76c7ee("is_outside_arena", 0);
  val::reset_all("out_of_arena");
  self.var_cffd4250b352cef4 = 0;
  self notify(#"jumpin_terminate");
  self._blackboard.var_6391b373c0f57a6d = 0;
}

function function_27c10ecfd836f067(asmname, statename, params) {
  yaw = utility::getyawtospot(self.var_54bd127ccf605110);
  alias = "normal";

  if(abs(yaw) > 135) {
    alias = "180";
  }

  return asm::asm_chooseanim(asmname, statename, alias);
}

function function_7606688f5fd124c6() {
  asm::asm_setstate("jumpout_in");
}

function private remove_immunity() {
  self.var_cffd4250b352cef4 = 0;
}

function private hit_ground() {
  earthquake(0.4, 3, self.origin, 2000);
  players = getplayersinradius(self.origin, 2000);

  foreach(player in players) {
    player playRumbleOnEntity("heavy_1s");
  }
}

function private function_b767b0ee44b93890() {
  self endon(#"death");
  utility::ent_flag_set("pause_add_spawning");
  zombies = getaiarrayinradius(self.origin, 2000, self.team);

  foreach(zombie in zombies) {
    if(!isalive(zombie) || !zombie val::get("death") || self == zombie) {
      continue;
    }

    zombie kill();
    waitframe();
  }
}

function private function_5f8dc1ca7561fecb() {
  self endon(#"death");
  namespace_ca9978cebbb3215f::function_b45e6b0e9ee6a607();
  thread namespace_ca9978cebbb3215f::function_309faa2542e3e11e();
  namespace_fd2d2fbc48dff5d5::function_13c285f3a5c52573(self);
  level callback::callback("phobos_flood_arena_vo");
  utility::function_7c10ea82c1e305b8("out_of_arena", "on");
  self.var_cffd4250b352cef4 = 1;
  utility::delaythreadendon(100, "jumpin_terminate", &function_dd064e5dafc5ac3e);
  utility::waittill_any("roar_end", "jumpout_terminate");
  namespace_ca9978cebbb3215f::cleanup_roar();
  self notify(#"end_roar");
}

function private function_938b7263247c272e() {}

function private function_dd064e5dafc5ac3e() {
  val::reset_all("out_of_arena");
  self.var_cffd4250b352cef4 = 0;
  utility::function_7c10ea82c1e305b8("out_of_arena", "off");
}

function private function_8b75520fc137317a(yaw) {
  self endon(#"death");
  self endon(#"jumpout_terminate");
  end_time = gettime() + utility::function_4b74c15943231980(level.framedurationseconds) * 10;

  while(gettime() < end_time) {
    new_yaw = math::function_5cf1e88395e33eba(self.origin, self.var_54bd127ccf605110, getdvarfloat(@ "hash_ef074e57c2a355fa", 5), self.angles[1]);
    self.angles = (self.angles[0], new_yaw, self.angles[2]);
    self forceteleport(self.origin, self.angles);
    waitframe();
  }
}

function private function_a235a6c91a22d59e() {
  return getdvarint(@ "hash_339af1b3500c22f6", 0) > 0;
}

# /