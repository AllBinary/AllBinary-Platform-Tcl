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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlayerGameInput}

if {[info object isa class ::GameInputProcessorComposite]} {
    oo::define ::GameInputProcessorComposite superclass ::PlayerGameInput
} else {
oo::class create ::GameInputProcessorComposite {
    superclass ::PlayerGameInput
}
}

oo::define ::GameInputProcessorComposite {
    method initDefaults_GameInputProcessorComposite {} {
        my variable name gameInputProcessorInterface NAME_LABEL
        set name {}
        set gameInputProcessorInterface {}
        set NAME_LABEL {}
    }
    method initFields_GameInputProcessorComposite {} {
        
        
        my jset NAME_LABEL " GameInputProcessorInterface: "
        return
    }
    
    constructor {name gameInputProcessorInterface} {
        my initDefaults_GameInputProcessorComposite
        next [::BasicArrayListD new] [::BasicArrayListD new] [expr {-1}]
        my initFields_GameInputProcessorComposite
        my jset name $name
        my jset gameInputProcessorInterface $gameInputProcessorInterface
    }
    

    method update {} {
        try {
            set list [my getGameKeyEventList]
            [my jget gameInputProcessorInterface] onInput $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget UPDATE] $e
        }
    }
    

    method toString {} {
        return [jstr [[[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append [my jget NAME_LABEL]] append [my jget name]]]
    }
}
jregisterclass {org.allbinary.game.input.GameInputProcessorComposite} ::GameInputProcessorComposite

namespace eval ::GameInputProcessorComposite {
}


