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

if {[info object isa class ::DestroyedEventListenerInterface]} {
    oo::define ::DestroyedEventListenerInterface superclass ::JObject
} else {
oo::class create ::DestroyedEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::DestroyedEventListenerInterface {
    method initDefaults_DestroyedEventListenerInterface {} {
    }
    method initFields_DestroyedEventListenerInterface {} {
        return
    }
    

    method onDestroyed {destroyedEvent} {
        ::error [jexception AbstractMethodError onDestroyed]
    }
}
jregisterclass {org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface} ::DestroyedEventListenerInterface {::EventListenerInterface}

namespace eval ::DestroyedEventListenerInterface {
}


