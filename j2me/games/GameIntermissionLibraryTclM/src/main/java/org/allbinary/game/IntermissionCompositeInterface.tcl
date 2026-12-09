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
# package org.allbinary.game

if {[info object isa class ::IntermissionCompositeInterface]} {
    oo::define ::IntermissionCompositeInterface superclass ::JObject
} else {
oo::class create ::IntermissionCompositeInterface {
    superclass ::JObject
}
}

oo::define ::IntermissionCompositeInterface {
    method initDefaults_IntermissionCompositeInterface {} {
    }
    method initFields_IntermissionCompositeInterface {} {
        return
    }
    

    method getStartIntermissionInterface {} {
        ::error [jexception AbstractMethodError getStartIntermissionInterface]
    }
    

    method getEndLevelIntermissionInterface {} {
        ::error [jexception AbstractMethodError getEndLevelIntermissionInterface]
    }
}
jregisterclass {org.allbinary.game.IntermissionCompositeInterface} ::IntermissionCompositeInterface

namespace eval ::IntermissionCompositeInterface {
}


