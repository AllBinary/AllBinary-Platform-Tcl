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
# package org.allbinary.game.ag.ai.scroller

if {[info object isa class ::TimeFiredInterface]} {
    oo::define ::TimeFiredInterface superclass ::JObject
} else {
oo::class create ::TimeFiredInterface {
    superclass ::JObject
}
}

oo::define ::TimeFiredInterface {
    method initDefaults_TimeFiredInterface {} {
    }
    method initFields_TimeFiredInterface {} {
        return
    }
    

    method getLastFireTime {} {
        ::error [jexception AbstractMethodError getLastFireTime]
    }
}
jregisterclass {org.allbinary.game.ag.ai.scroller.TimeFiredInterface} ::TimeFiredInterface

namespace eval ::TimeFiredInterface {
}


