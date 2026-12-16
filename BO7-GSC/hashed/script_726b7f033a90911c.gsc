/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_726b7f033a90911c.gsc
**********************************************/

#using script_4fb7a9021a570c8a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_a7c748ddbd44977e;

function function_eb57bf24aadaee1d() {
  level thread function_4070187e0a3e312a();
}

function function_d7b90113e2e8ccf6() {
  function_63f502026e69ed0c(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e48f85c73bff7252);
  function_9c7d278fe17b7c00(1);
  thread function_649c10fc016e7906();
}

function function_63f502026e69ed0c(cooldownseconds) {
  self.var_e48f85c73bff7252 = cooldownseconds;
}

function function_9c7d278fe17b7c00(var_71cb53db24d1a0d9) {
  self.var_8ef0695e15c92a76 = var_71cb53db24d1a0d9;
}

function function_b15050bc8a54fed1(var_83d788a6e69d663a) {
  self.var_c1583df14aa1c037 = var_83d788a6e69d663a;
}

function function_8b9e1d59323dcf9e(var_e2a2c78801af5e2) {
  self.var_8c2d83ce57ab7765 = var_e2a2c78801af5e2;
}

function private function_649c10fc016e7906() {
  self notify(#"hash_d4ec8952b3b58f0e");
  self endon(#"hash_d4ec8952b3b58f0e");
  self endon(#"death");
  var_d938ff4d7f6235da = 300;

  while(true) {
    self waittill(#"hash_d1981ddf2f1aab71");
    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 1);
    waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

    if(waitmsg == "idle_loop_end") {
      var_3fd0915daa4ef8fa = self.origin;
      var_e69f37b703879dec = self.angles;
      function_5775a284a23d38ff(var_3fd0915daa4ef8fa, var_e69f37b703879dec);
      self.var_fbd2b9707b5bd16f = 1;
      asm::function_7256f5ba459c840b("summon_agni_zombies_in");
      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
      thread function_c67c59f51a489cc1();
      self waittill(#"summon_agnis_end");
      self forceteleport(var_3fd0915daa4ef8fa, var_e69f37b703879dec, var_d938ff4d7f6235da);
      self.var_fbd2b9707b5bd16f = undefined;
      self.var_8ad388b7caa4eff9 = gettime();

      if(self.var_f9e48b7ff2c39654.size + 1 > 6) {
        self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
      }

      self.var_f9e48b7ff2c39654 = arraycombine(["summon_agni_zombies"], self.var_f9e48b7ff2c39654);
      continue;
    }

    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
  }
}

function private function_5775a284a23d38ff(var_3fd0915daa4ef8fa, var_e69f37b703879dec) {
  self settraversalattributes(var_3fd0915daa4ef8fa, var_3fd0915daa4ef8fa, var_e69f37b703879dec, var_3fd0915daa4ef8fa);
}

function private function_c67c59f51a489cc1() {
  self endon(#"death");
  self endon(#"summon_agnis_end");

  while(true) {
    self waittill(#"hash_a5efc48ebe85691");
    level callback::callback("on_hornet_boss_summon_scorched_zombies_vo", {
      #var_50ae732bcc047b35: self
    });
    function_b29b30e6870c3542();

    if(self.var_b14209598a0140ab) {
      self notify(#"hash_24f5ea93fa5d2833", 1, 1);
    }
  }
}

function private function_b29b30e6870c3542() {
  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0) {
    randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
    navpoint = getclosestpointonnavmesh(randompoint);

    if(!navpoint) {
      navpoint = utility::drop_to_ground(self.var_4827856486127f11.var_8b6823e8677d5878);
    }

    namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816({
      #origin: navpoint
    });
    return;
  }

  var_1444d9d7b2e519af = 30 + (self.var_8c2d83ce57ab7765 ?? 0);

  if(!self.var_17c11a8d91b45d && randomfloat(100) > var_1444d9d7b2e519af) {
    randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
    navpoint = getclosestpointonnavmesh(randompoint);

    if(!navpoint) {
      navpoint = utility::drop_to_ground(self.var_4827856486127f11.var_8b6823e8677d5878);
    }

    namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816({
      #origin: navpoint
    });
    return;
  }

  if(namespace_c88bf786cf91c1f0::function_4a4e274ca2ca4f97()) {
    self.var_5852d1bf7680339e = namespace_c88bf786cf91c1f0::function_4a4e274ca2ca4f97();
    namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(namespace_c88bf786cf91c1f0::function_4a4e274ca2ca4f97());
    return;
  }

  if(namespace_c88bf786cf91c1f0::function_fcacd4ea338a0533() && self.var_5852d1bf7680339e != namespace_c88bf786cf91c1f0::function_fcacd4ea338a0533()) {
    self.var_5852d1bf7680339e = namespace_c88bf786cf91c1f0::function_fcacd4ea338a0533();
    namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(namespace_c88bf786cf91c1f0::function_fcacd4ea338a0533());
    return;
  }

  foreach(var_ded1ff766358eaed in self.var_6e49f7b694f29bf1) {
    if(var_ded1ff766358eaed == namespace_c88bf786cf91c1f0::function_f84be701d1a07953() && self.var_5852d1bf7680339e != namespace_c88bf786cf91c1f0::function_f84be701d1a07953()) {
      self.var_5852d1bf7680339e = namespace_c88bf786cf91c1f0::function_f84be701d1a07953();
      namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(namespace_c88bf786cf91c1f0::function_f84be701d1a07953());
      return;
    }

    if(var_ded1ff766358eaed.var_f468cf5c9e75db1 && self.var_5852d1bf7680339e != var_ded1ff766358eaed) {
      self.var_5852d1bf7680339e = var_ded1ff766358eaed;
      namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(var_ded1ff766358eaed);
      return;
    }
  }

  targetplayer = utility::array_random(self.var_6e49f7b694f29bf1);
  self.var_5852d1bf7680339e = targetplayer;
  namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(targetplayer);
}

function function_53270f5108d8c335(taskid, params) {
  var_5a3ff4704ef9d45c = gettime() - (self.var_8ad388b7caa4eff9 ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_5a3ff4704ef9d45c, 0, utility::function_4b74c15943231980(self.var_e48f85c73bff7252), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_5ba912c8446fe909(taskid, params) {
  var_7d979e5b8205c3a7 = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "summon_agni_zombies") {
      var_7d979e5b8205c3a7++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_7d979e5b8205c3a7, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_4070187e0a3e312a() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b>", "<dev string:x52>", &function_546a920b8828a3e5);
  devgui::function_77df7fe7dd273e10();
}

function function_546a920b8828a3e5(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x69>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"hash_d1981ddf2f1aab71");
  }
}

# /