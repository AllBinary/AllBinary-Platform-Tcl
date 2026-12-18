# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android.activity
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Activity}

if {[info object isa class ::MidletActivityBase]} {
    oo::define ::MidletActivityBase superclass ::Activity
} else {
oo::class create ::MidletActivityBase {
    superclass ::Activity
}
}

oo::define ::MidletActivityBase {
    method initDefaults_MidletActivityBase {} {
    }
    method initFields_MidletActivityBase {} {
        return
    }

    constructor {} {
        next
    }
    

    method onGameFeatureChange {gameFeatureEvent} {
    }
    

    method onEvent {eventObject} {
    }
    

    method onGameInitialized {gameInitializedEvent} {
    }
    

    method onSetProgress {value text} {
    }
    

    method onDismissProgress {animationSequence} {
    }
    

    method onShowProgress {indeterminate animationSequence} {
    }
    

    method getRootView {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getView {} {
        ::error [jexception RuntimeException {}]
    }
    

    method setKeyInputView {keyInputView} {
    }
    

    method onGenericMotionEvent {event} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.android.activity.MidletActivityBase} ::MidletActivityBase {::GameFeatureListenerInterface ::GameInitializedListenerInterface ::SimpleProgressActivityInterface ::KeyInputViewCompositeInterface ::GenericMotionEventVerifyInterface}

namespace eval ::MidletActivityBase {
}


