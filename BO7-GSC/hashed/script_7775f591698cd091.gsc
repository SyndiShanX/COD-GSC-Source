/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7775f591698cd091.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_7775f591698cd091;
#using script_96d3ed6f46e10f4;
#using scripts\common\utility;

#namespace namespace_d6b7e33ec877018f;

function function_934ca6cc64ad906d(var_f4e58cbc33d81889, var_93df4aee5edf0c1a) {
  if(function_bcd31a0efebb3381()) {
    if(isDefined(var_f4e58cbc33d81889)) {
      self[[var_f4e58cbc33d81889]]();
    }

    msg = utility::waittill_any_return("child_activity_begin", "child_activity_destroy");

    if(msg == "child_activity_destroy") {
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }

    if(isDefined(var_93df4aee5edf0c1a)) {
      self[[var_93df4aee5edf0c1a]]();
    }
  }
}

function function_bcd31a0efebb3381() {
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);
  return istrue(var_386bb960de9c1578.var_d9274cd4b9b9a361);
}

function function_e767fe286987a0fd() {
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_386bb960de9c1578.var_d9274cd4b9b9a361) {
    return var_386bb960de9c1578.var_71b6ce0e281f4b60;
  }
}

function function_36bad4a225ab3edb() {
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_386bb960de9c1578.var_d9274cd4b9b9a361 && isDefined(var_386bb960de9c1578.var_71b6ce0e281f4b60)) {
    var_386bb960de9c1578.var_71b6ce0e281f4b60 notify(#"hash_b170d0aeabba3ea3", self);
    return 1;
  }

  return 0;
}

function function_8785c42f910562e(variant_type, variant_tag) {
  var_386bb960de9c1578 = {};
  var_386bb960de9c1578.var_d9274cd4b9b9a361 = 1;
  var_386bb960de9c1578.var_71b6ce0e281f4b60 = self;
  var_74ef0a5536c0683a = namespace_20068dc888f24d36::function_fe0fd74238abb635(variant_type, variant_tag, "Activity", var_386bb960de9c1578);
  return var_74ef0a5536c0683a;
}

function function_5aa58a2e3850ff16(var_e1ab0566e9474723, var_2d7b15030571af13) {
  self.var_7db5dfc0d5050e0c = [];
  self.var_427437dcc8859c2c = [];

  foreach(activity_type in var_e1ab0566e9474723) {
    var_a117a8b81b792af1 = function_666f5b886278ebe5("Activity", activity_type, self.location, var_2d7b15030571af13, function_ae358577b00b433c(activity_type));

    if(isDefined(var_a117a8b81b792af1)) {
      self.var_7db5dfc0d5050e0c[self.var_7db5dfc0d5050e0c.size] = var_a117a8b81b792af1;
      continue;
    }

    break;
  }

  if(var_e1ab0566e9474723.size == self.var_7db5dfc0d5050e0c.size) {
    foreach(var_2de910df9a8625b7 in self.var_7db5dfc0d5050e0c) {
      var_386bb960de9c1578 = {};
      var_386bb960de9c1578.var_d9274cd4b9b9a361 = 1;
      var_386bb960de9c1578.var_71b6ce0e281f4b60 = self;
      var_74ef0a5536c0683a = namespace_f072bc6489450c19::function_d65108bd52726c7c(var_2de910df9a8625b7, var_386bb960de9c1578);
      self.var_427437dcc8859c2c[self.var_427437dcc8859c2c.size] = var_74ef0a5536c0683a;
    }

    var_bdec03daa0a56efb = 1;
  } else {
    var_bdec03daa0a56efb = 0;
  }

  return var_bdec03daa0a56efb;
}

function function_666f5b886278ebe5(activity_class, activity_type, origin, radius, var_9667c51a9f2bb91c, var_d7e8f77e3135ce72) {
  var_cfcf79c2d630c6ca = undefined;
  var_b552e9e1a2e35af = radius * radius;

  if(!(isDefined(activity_class) && isDefined(activity_type))) {
    iprintlnbold("<dev string:x24>");

    return var_cfcf79c2d630c6ca;
  }

  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

  foreach(region in regions) {
    if(isDefined(level.var_e607236b193eb0c1.activityinstances[activity_class][region.index][activity_type])) {
      foreach(activity_instance in level.var_e607236b193eb0c1.activityinstances[activity_class][region.index][activity_type]) {
        if(self.var_7db5dfc0d5050e0c && arraycontains(self.var_7db5dfc0d5050e0c, activity_instance)) {
          continue;
        }

        if(!namespace_f072bc6489450c19::function_b5bdbf846da577f(activity_instance, [])) {
          continue;
        }

        if(!namespace_f072bc6489450c19::function_10db83bfddb33fbf(activity_instance, [])) {
          continue;
        }

        if(!var_d7e8f77e3135ce72 && !namespace_f072bc6489450c19::function_714537ed7c463c8c(activity_instance, [])) {
          continue;
        }

        if(!var_9667c51a9f2bb91c && !namespace_f072bc6489450c19::function_7a5d6f5dbb63bffd(activity_instance, [])) {
          continue;
        }

        var_ea54c0ab42a167ca = activity_instance.centerpoint ?? activity_instance_common::function_776ee11e7acc64a5(activity_instance);
        dist_sqr = distancesquared(origin, var_ea54c0ab42a167ca);

        if(dist_sqr < var_b552e9e1a2e35af || var_b552e9e1a2e35af == 0) {
          var_b552e9e1a2e35af = dist_sqr;
          var_cfcf79c2d630c6ca = activity_instance;
        }
      }
    }
  }

  return var_cfcf79c2d630c6ca;
}

function private function_ae358577b00b433c(activity_type) {
  if(activity_type == "REV_OB_DESTROY_SUPPLIES" || activity_type == "REV_OB_HELI_TAKEDOWN" || activity_type == "REV_OB_MERC_STRONGHOLD") {
    return 1;
  }

  return 0;
}