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
# package org.allbinary.game.input

if {[info object isa class ::GameInputInterface]} {
    oo::define ::GameInputInterface superclass ::JObject
} else {
oo::class create ::GameInputInterface {
    superclass ::JObject
}
}

oo::define ::GameInputInterface {
    method initDefaults_GameInputInterface {} {
    }
    method initFields_GameInputInterface {} {
        return
    }
    

    method processInput {layerManager} {
        ::error [jexception AbstractMethodError processInput]
    }
    

    method initInputProcessors {} {
        ::error [jexception AbstractMethodError initInputProcessors]
    }
}
jregisterclass {org.allbinary.game.input.GameInputInterface} ::GameInputInterface {::NamedInterface}

namespace eval ::GameInputInterface {
}


