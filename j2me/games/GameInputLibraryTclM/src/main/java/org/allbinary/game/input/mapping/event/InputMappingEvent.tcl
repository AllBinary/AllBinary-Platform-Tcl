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
# package org.allbinary.game.input.mapping.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::InputMappingEvent]} {
    oo::define ::InputMappingEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::InputMappingEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::InputMappingEvent {
    method initDefaults_InputMappingEvent {} {
        my variable inputToGameKeyMapping
        set inputToGameKeyMapping {}
    }
    method initFields_InputMappingEvent {} {
        my jset inputToGameKeyMapping [::InputToGameKeyMapping::getNullInstance]
        return
    }
    
    constructor {anyType} {
        my initDefaults_InputMappingEvent
        next $anyType
        my initFields_InputMappingEvent
    }
    

    method setInputToGameKeyMapping {inputToGameKeyMapping} {
        my jset inputToGameKeyMapping $inputToGameKeyMapping
    }
    

    method getInputToGameKeyMapping {} {
        return [my jget inputToGameKeyMapping]
    }
}
jregisterclass {org.allbinary.game.input.mapping.event.InputMappingEvent} ::InputMappingEvent

namespace eval ::InputMappingEvent {
}


