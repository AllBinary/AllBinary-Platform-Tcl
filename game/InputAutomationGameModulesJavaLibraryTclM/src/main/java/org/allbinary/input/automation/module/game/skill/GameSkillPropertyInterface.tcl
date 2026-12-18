#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill

if {[info object isa class ::GameSkillPropertyInterface]} {
    oo::define ::GameSkillPropertyInterface superclass ::JObject
} else {
oo::class create ::GameSkillPropertyInterface {
    superclass ::JObject
}
}

oo::define ::GameSkillPropertyInterface {
    method initDefaults_GameSkillPropertyInterface {} {
    }
    method initFields_GameSkillPropertyInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getValue {} {
        ::error [jexception AbstractMethodError getValue]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface} ::GameSkillPropertyInterface

namespace eval ::GameSkillPropertyInterface {
}


