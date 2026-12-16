/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c1d9686de24f3f9.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;

#namespace namespace_83b3fe93c7a4b9b4;

function function_f50a10314e72caa1(var_f1c90c56c55773c5) {
  if(isDefined(self.animsetname)) {
    template = callback::get_template(self.animsetname);
    func = var_f1c90c56c55773c5 ?? &function_34fa8d0cfe24d6aa;

    if(!template callback::exists(#"on_ai_damaged", func)) {
      template callback::add(#"on_ai_damaged", func);
    }
  }

  if(!level callback::exists("on_boss_progress_updated", &on_boss_progress_updated)) {
    level callback::add("on_boss_progress_updated", &on_boss_progress_updated);
  }
}

function function_d16104a6c7125d2d(var_f1c90c56c55773c5) {
  if(isDefined(self.animsetname)) {
    template = callback::get_template(self.animsetname);
    func = var_f1c90c56c55773c5 ?? &function_34fa8d0cfe24d6aa;

    if(template callback::exists(#"on_ai_damaged", func)) {
      template callback::remove(#"on_ai_damaged", func);
    }
  }

  if(level callback::exists("on_boss_progress_updated", &on_boss_progress_updated)) {
    level callback::remove("on_boss_progress_updated", &on_boss_progress_updated);
  }
}

function function_66e81c3fd801351d() {
  if(self.var_6f21c22a420f0038) {
    foreach(player in level.players) {
      player function_b0e23ac80da814d8(self.var_6f21c22a420f0038, self);
    }
  }
}

function function_57cec007b96540a4() {
  if(self.var_6f21c22a420f0038) {
    foreach(player in level.players) {
      player function_4aa93fe15c8cfb69();
    }
  }
}

function function_b0e23ac80da814d8(var_3c78c5f31278c74f, var_e616e8964b9d5819, widget_struct) {
  s_bundle = getscriptbundle("bosshealthbar:" + var_3c78c5f31278c74f);
  assert(isDefined(s_bundle), "<dev string:x24>" + var_3c78c5f31278c74f + "<dev string:x50>");

  if(isDefined(s_bundle)) {
    level.var_14719442b1c9d3ae = int(s_bundle.var_d163c5110958ca28);

    if(!function_44d523f97fcaa324()) {
      function_88114d9474978a1(widget_struct);
    }

    function_3cbd3855f84e7d31(1);
    var_dc0a06d5c804fe02 = function_43b5ed5a14a56573(#"hash_9c9913488ca22949", hashcat(%"bosshealthbar:", var_3c78c5f31278c74f));
    assert(isDefined(var_dc0a06d5c804fe02), "<dev string:x24>" + var_3c78c5f31278c74f + "<dev string:x67>");

    if(var_dc0a06d5c804fe02) {
      scripted_widgets::function_f15c5dfb6c0f57c7("zm_boss_health_bar", "asset_index", var_dc0a06d5c804fe02);
    }

    if(isalive(var_e616e8964b9d5819)) {
      function_d4d30f8437fafce1(var_e616e8964b9d5819.health, var_e616e8964b9d5819.maxhealth);
      return;
    }

    if(isstruct(var_e616e8964b9d5819)) {
      function_d4d30f8437fafce1(var_e616e8964b9d5819.health, var_e616e8964b9d5819.maxhealth);
    }
  }
}

function function_d4d30f8437fafce1(health = 0, maxhealth = 1) {
  if(function_44d523f97fcaa324()) {
    maxwidth = 500;

    if(isDefined(level.var_14719442b1c9d3ae)) {
      maxwidth = level.var_14719442b1c9d3ae;
    }

    var_3f2e530d6e2c76c0 = health / maxhealth;

    if(health <= 0 || maxhealth == 1) {
      var_3f2e530d6e2c76c0 = 0;
    }

    var_8c57f71e0781ce25 = int(max(maxwidth * var_3f2e530d6e2c76c0, 1));
    waitframe();
    scripted_widgets::function_f15c5dfb6c0f57c7("zm_boss_health_bar", "width", var_8c57f71e0781ce25);
  }
}

function function_db02000f515bd5c6(health) {}

function function_4aa93fe15c8cfb69() {
  if(scripted_widgets::is_active("zm_boss_health_bar")) {
    function_5eb7baa0860aed01();
  }
}

function function_e5a4de300c61a650() {
  function_3cbd3855f84e7d31(2);
}

function function_44d523f97fcaa324() {
  return scripted_widgets::is_active("zm_boss_health_bar");
}

function private function_34fa8d0cfe24d6aa(params) {
  foreach(player in level.players) {
    player function_d4d30f8437fafce1(self.health, self.maxhealth);
  }
}

function private on_boss_progress_updated(params) {
  foreach(player in level.players) {
    player function_d4d30f8437fafce1(params.health, params.maxhealth);
  }
}

function private function_88114d9474978a1(widget_struct = spawnStruct()) {
  if(!isDefined(widget_struct.position)) {
    widget_struct.position = spawnStruct();
    widget_struct.position.left = 0;
    widget_struct.position.top = 0;
    widget_struct.position.horizontal_anchor = 1;
    widget_struct.position.vertical_anchor = 0;
    widget_struct.position.var_d5a4f5f7b4e2145d = 1;
  }

  scripted_widgets::create("zm_boss_health_bar", "scripted_widget_boss_healthbar", widget_struct);
}

function private function_5eb7baa0860aed01() {
  scripted_widgets::destroy("zm_boss_health_bar");
}

function private function_3cbd3855f84e7d31(value) {
  scripted_widgets::function_f15c5dfb6c0f57c7("zm_boss_health_bar", "state", value);
}