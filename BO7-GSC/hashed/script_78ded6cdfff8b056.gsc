/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78ded6cdfff8b056.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9d5bb15c1f6db1c5;

function function_e1e16075b196fce1() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &on_damaged);
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_2a23d316d2ad03d6);
}

function init_pain() {
  function_2a23d316d2ad03d6();
  self.var_1462b75e7584c1be = 0;
  self.var_f1357b72479bc3b9 = gettime();
  self.var_ded7983c59a5b813 = self.health * 0.15;
  self.var_e949360aff767b20 = self.health * 0.075;
  self.var_63a69a506d864a31 = gettime();
  callback::add("on_zombie_ai_spawned", &function_b7a4410d390e8334);

  if(!isDefined(level.var_b4336ca1c16c0f09)) {
    level.var_b4336ca1c16c0f09 = gettime();
  }
}

function private function_b7a4410d390e8334(params) {
  if(isDefined(self.hatmodel)) {
    callback::add("zombie_base_dismember_head_alive", &function_e431478233d5b72f);

    if(self.var_597d3d7b2f685c74) {
      callback::add("on_zombie_ai_killed", &function_e431478233d5b72f);
      return;
    }

    metabone::function_169ab69956ed127("hat", 1);
    callback::add("metabone_destroyed", &function_e431478233d5b72f);
  }
}

function private on_damaged(params) {
  if(!isalive(self)) {
    return;
  }

  if(metabone::function_30716bbed991d974(params.metabonename)) {
    self function_786bb6aa1b76c7ee("last_damage_hit_armor", 1);
  } else {
    self function_f2df0257c63f229("last_damage_hit_armor");
  }

  if(getdvarint(@ "zombie_stagger_enabled", 0) <= 0) {
    return;
  }

  if(isexplosivedamagemod(params.smeansofdeath)) {
    return;
  }

  if(params.smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(self._blackboard.zombieinstagger) {
    return;
  }

  if(gettime() > self.var_f1357b72479bc3b9) {
    self.var_1462b75e7584c1be = 0;
    self.var_f1357b72479bc3b9 = gettime() + 5000;
  }

  self.var_1462b75e7584c1be += params.idamage;

  if(function_48fec4c3728ccce9(params.shitloc)) {
    function_4f4938df55e68c89();
    return;
  }

  if(gettime() > self.var_63a69a506d864a31) {
    if(function_3afead93fb66761d(params.shitloc) && self.var_1462b75e7584c1be > self.var_e949360aff767b20) {
      function_4f4938df55e68c89();
      return;
    }

    if(self.var_1462b75e7584c1be > self.var_ded7983c59a5b813) {
      function_4f4938df55e68c89();
    }
  }
}

function private function_2a23d316d2ad03d6(params) {
  if(namespace_b76ff2659823e89d::is_crawling()) {
    val::set("pain", "pain", 0);
    return;
  }

  val::reset("pain", "pain");
}

function function_e431478233d5b72f(params) {
  if(params.metabone_name && params.metabone_name != "hat") {
    return;
  }

  if(!isDefined(level.var_e3ec707a9e0dff53)) {
    level.var_e3ec707a9e0dff53 = [];
  }

  level.var_e3ec707a9e0dff53 = function_5713d46873b29625(level.var_e3ec707a9e0dff53);

  if(!isDefined(level.var_f970e1782c73d8ef)) {
    level.var_f970e1782c73d8ef = [];
  }

  level.var_f970e1782c73d8ef = function_5713d46873b29625(level.var_f970e1782c73d8ef);

  if(isDefined(self.hatmodel)) {
    var_e55c642b8864ac9f = spawn("script_model", self.origin);

    if(isDefined(var_e55c642b8864ac9f)) {
      if(self.var_fc7856afbd49501a) {
        var_253757c2c9311ed9 = {
          #var_1bd3847073be837a: self.var_508e987d3198ea88, #var_38b4d07f17bc00a1: var_e55c642b8864ac9f
        };
        level.var_f970e1782c73d8ef[level.var_f970e1782c73d8ef.size] = var_253757c2c9311ed9;
        var_e55c642b8864ac9f utility::ent_flag_set("do_not_delete_hat");
      } else if(level.var_e3ec707a9e0dff53.size >= 3) {
        if(isDefined(level.var_e3ec707a9e0dff53[2])) {
          level.var_e3ec707a9e0dff53[2] delete();
        }

        level.var_e3ec707a9e0dff53[2] = var_e55c642b8864ac9f;
      } else {
        level.var_e3ec707a9e0dff53[level.var_e3ec707a9e0dff53.size] = var_e55c642b8864ac9f;
      }

      self detach(self.hatmodel);
      partname = getpartname(self.hatmodel, 0);
      var_e55c642b8864ac9f.origin = self gettagorigin(partname);
      var_e55c642b8864ac9f.angles = self gettagangles(partname);
      var_e55c642b8864ac9f setModel(self.hatmodel);
      self.hatmodel = undefined;
      waitframe();

      if(isDefined(var_e55c642b8864ac9f)) {
        var_a383ef7a3aaaa65b = (params.vdir ?? (0, 0, 0)) * getdvarfloat(@ "hash_9a4196fa2d6f3975", 150);
        var_2ff7e501926ed41d = anglesToForward((0, randomint(360), 0)) * getdvarfloat(@ "hash_8e4a7b83f7affa6b", 150);
        var_dad1e02f7fb6deef = (0, 0, getdvarfloat(@ "hash_f9fb7812f8a55321", 500));
        var_e55c642b8864ac9f physicslaunchserver(var_e55c642b8864ac9f.origin, var_a383ef7a3aaaa65b + var_2ff7e501926ed41d + var_dad1e02f7fb6deef);

        if(!var_e55c642b8864ac9f utility::ent_flag("do_not_delete_hat")) {
          var_e55c642b8864ac9f thread utility::function_439f7faeb95d2028(10);
        }
      }
    }
  }
}

function private function_4f4938df55e68c89() {
  self notify(#"hash_d3253e7f36c747bc");
  self endon(#"hash_d3253e7f36c747bc");
  self endon(#"death");
  self._blackboard.zombieinstagger = 1;
  self.var_63a69a506d864a31 = gettime() + 10000;
  self.var_1462b75e7584c1be = 0;
  self.var_f1357b72479bc3b9 = gettime() + 5000;
  self waittill(#"stagger_end");
  self.var_63a69a506d864a31 = gettime() + 10000;
  self.var_1462b75e7584c1be = 0;
  self.var_f1357b72479bc3b9 = gettime() + 5000;
  self._blackboard.zombieinstagger = 0;
}

function private function_3afead93fb66761d(location) {
  switch (location) {
    case #"hash_168c74e879f0ba11":
    case #"hash_1cbc508a2fe01b79":
    case #"hash_7b36142458a6c2d5":
    case #"hash_810a7426c8bac3ac":
    case #"hash_9536712388e65bce":
    case #"hash_a638fec9040cfcf4":
      return 1;
    default:
      return 0;
  }
}

function private function_48fec4c3728ccce9(location) {
  switch (location) {
    case #"hash_8a1772f5f912c880":
    case #"hash_92bbfe494d03d772":
    case #"hash_b107b5547c755d23":
      return 1;
    default:
      return 0;
  }
}