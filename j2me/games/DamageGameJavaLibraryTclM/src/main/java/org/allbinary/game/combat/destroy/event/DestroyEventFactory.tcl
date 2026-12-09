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
# package org.allbinary.game.combat.destroy.event

if {[info object isa class ::DestroyEventFactory]} {
    oo::define ::DestroyEventFactory superclass ::JObject
} else {
oo::class create ::DestroyEventFactory {
    superclass ::JObject
}
}

oo::define ::DestroyEventFactory {
    method initDefaults_DestroyEventFactory {} {
        my jset combatGameCanvas {}
    }
    method initFields_DestroyEventFactory {} {
        
        return
    }
    
    constructor {combatGameCanvas} {
        my initDefaults_DestroyEventFactory
        next
        my initFields_DestroyEventFactory
        my jset combatGameCanvas $combatGameCanvas
    }
    

    method getInstance {} {
        return [::DestroyedEvent new [my jget combatGameCanvas]]
    }
}
jregisterclass {org.allbinary.game.combat.destroy.event.DestroyEventFactory} ::DestroyEventFactory {::AllBinaryEventObjectFactoryInterface}

namespace eval ::DestroyEventFactory {
}


