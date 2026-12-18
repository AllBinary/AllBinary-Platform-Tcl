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
# package org.allbinary.logic.util.event.handler

if {[info object isa class ::BasicEventHandler]} {
    oo::define ::BasicEventHandler superclass ::JObject
} else {
oo::class create ::BasicEventHandler {
    superclass ::JObject
}
}

oo::define ::BasicEventHandler {
    method initDefaults_BasicEventHandler {} {
        my variable logUtil eventListenerInterfaceList
        set logUtil {}
        set eventListenerInterfaceList {}
    }
    method initFields_BasicEventHandler {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicEventHandler
        next
        my initFields_BasicEventHandler
        my jset eventListenerInterfaceList [::BasicArrayListD new]
    }
    

    method toString {} {
        my variable eventListenerInterfaceList
        set stringBuffer [::StringMaker new]
        set LISTENER " Listener: "
        $stringBuffer append "Total Listeners: "
        $stringBuffer appendint [$eventListenerInterfaceList size]
        set eventListenerInterface {}
        set index 0
        while {[expr {$index < [$eventListenerInterfaceList size]}]} {
            try {
                set eventListenerInterface [[$eventListenerInterfaceList jget objectArray] get $index]
                $stringBuffer append $LISTENER
                $stringBuffer append [[::StringUtil::getInstance] toString1 $eventListenerInterface]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget TOSTRING] $e
            }
            jpostincr index 1
        }
        return [jstr $stringBuffer]
    }
    

    method removeAllListeners {} {
        my jset eventListenerInterfaceList [::BasicArrayListD new]
    }
    

    method addListenerSingleThreaded {eventListenerInterface} {
        my variable eventListenerInterfaceList
        if {[expr {![$eventListenerInterfaceList contains $eventListenerInterface]}]} {
            $eventListenerInterfaceList add $eventListenerInterface
        }
    }
    

    method addListenerInterface {eventListenerInterface} {
        my variable eventListenerInterfaceList
        if {[expr {![$eventListenerInterfaceList contains $eventListenerInterface]}]} {
            $eventListenerInterfaceList add $eventListenerInterface
        }
    }
    

    method removeListenerSingleThreaded {eventListenerInterface} {
        [my jget eventListenerInterfaceList] remove $eventListenerInterface
    }
    

    method removeListener {eventListenerInterface} {
        [my jget eventListenerInterfaceList] remove $eventListenerInterface
    }
    

    method fireEvent {eventObject} {
        my variable eventListenerInterfaceList
        set index 0
        set eventListenerInterface {}
        while {[expr {$index < [$eventListenerInterfaceList size]}]} {
            try {
                set eventListenerInterface [[$eventListenerInterfaceList jget objectArray] get $index]
                my process $eventObject $eventListenerInterface
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [[::EventStrings::getInstance] jget FIRE_EVENT] $e
            }
            jpostincr index 1
        }
    }
    

    method process {eventObject eventListenerInterface} {
        $eventListenerInterface onEvent $eventObject
    }
    

    method getEventListenerInterfaceListP {} {
        return [my jget eventListenerInterfaceList]
    }
}
jregisterclass {org.allbinary.logic.util.event.handler.BasicEventHandler} ::BasicEventHandler {::BasicEventHandlerInterface}

namespace eval ::BasicEventHandler {
    variable PERFORMANCE_MESSAGEValue {}
    variable PERFORMANCE_MESSAGESet 0
    proc staticGet_PERFORMANCE_MESSAGE {} {
        variable PERFORMANCE_MESSAGEValue
        variable PERFORMANCE_MESSAGESet
        if {!$PERFORMANCE_MESSAGESet} {
            set PERFORMANCE_MESSAGESet 1
            set PERFORMANCE_MESSAGEValue "Use Custom onEvent Methods for needed optimization"
        }
        return $PERFORMANCE_MESSAGEValue
    }
    proc staticSet_PERFORMANCE_MESSAGE {value} {
        variable PERFORMANCE_MESSAGEValue
        variable PERFORMANCE_MESSAGESet
        set PERFORMANCE_MESSAGESet 1
        set PERFORMANCE_MESSAGEValue $value
    }
}


