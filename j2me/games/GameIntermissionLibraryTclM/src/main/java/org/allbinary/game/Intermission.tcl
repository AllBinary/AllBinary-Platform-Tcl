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

if {[info object isa class ::Intermission]} {
    oo::define ::Intermission superclass ::JObject
} else {
oo::class create ::Intermission {
    superclass ::JObject
}
}

oo::define ::Intermission {
    method initDefaults_Intermission {} {
        my variable enabled timeElapsedHelper intermissionEnableListener
        set enabled false
        set timeElapsedHelper {}
        set intermissionEnableListener {}
    }
    method initFields_Intermission {} {
        
        my jset timeElapsedHelper [::TimeDelayHelper new 0]
        my jset intermissionEnableListener [::NullIntermissionEnableListener::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_Intermission
        next
        my initFields_Intermission
    }
    

    method setListener {enableListener} {
        my jset intermissionEnableListener $enableListener
    }
    

    method getTimeDelayHelper {} {
        return [my jget timeElapsedHelper]
    }
    

    method setEnabled {enabled} {
        my jset enabled $enabled
        if {[my isEnabled]} {
            [my getTimeDelayHelper] setStartTimeTNT
        }
        [my jget intermissionEnableListener] notifyIntermission $enabled
    }
    

    method isEnabled {} {
        return [my jget enabled]
    }
}
jregisterclass {org.allbinary.game.Intermission} ::Intermission {::IntermissionInterface}

namespace eval ::Intermission {
}


