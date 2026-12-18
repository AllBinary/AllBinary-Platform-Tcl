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
        my variable logUtil commonStrings eventStrings eventListenerInterfaceList
        set logUtil {}
        set commonStrings {}
        set eventStrings {}
        set eventListenerInterfaceList {}
    }
    method initFields_BasicEventHandler {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset eventStrings [::EventStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicEventHandler
        next
        my initFields_BasicEventHandler
        my jset eventListenerInterfaceList [::BasicArrayListD new]
    }
    

    method removeAllListeners {} {
        my jset eventListenerInterfaceList [::BasicArrayListD new]
    }
    

    method addListeners {vector} {
        set eventListenerInterface {}
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set eventListenerInterface [$vector get $index]
            my addListenerInterface $eventListenerInterface
        }
    }
    

    method removeListeners {vector} {
        set eventListenerInterface {}
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set eventListenerInterface [$vector get $index]
            my removeListener $eventListenerInterface
        }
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
        set eventListenerInterface {}
        set index 0
        while {[expr {$index < [$eventListenerInterfaceList size]}]} {
            try {
                set eventListenerInterface [$eventListenerInterfaceList get $index]
                my process $eventObject $eventListenerInterface
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget eventStrings] jget FIRE_EVENT] $e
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
    

    method toString {} {
        my variable commonStrings eventStrings eventListenerInterfaceList
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$eventStrings jget TOTAL_LISTENERS]
        $stringBuffer appendint [$eventListenerInterfaceList size]
        set eventListenerInterface {}
        set index 0
        while {[expr {$index < [$eventListenerInterfaceList size]}]} {
            try {
                set eventListenerInterface [$eventListenerInterfaceList get $index]
                $stringBuffer append [$eventStrings jget LISTENER_LABEL]
                $stringBuffer append [jstr $eventListenerInterface]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget TOSTRING] $e
            }
            jpostincr index 1
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.logic.util.event.handler.BasicEventHandler} ::BasicEventHandler {::BasicEventHandlerInterface}

namespace eval ::BasicEventHandler {
}


