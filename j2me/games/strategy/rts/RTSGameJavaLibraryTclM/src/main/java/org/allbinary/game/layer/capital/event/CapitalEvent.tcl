# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::CapitalEvent]} {
    oo::define ::CapitalEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::CapitalEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::CapitalEvent {
    method initDefaults_CapitalEvent {} {
        my jset value 0
    }
    method initFields_CapitalEvent {} {
        
        return
    }
    
    constructor {anyType} {
        my initDefaults_CapitalEvent
        next $anyType
        my initFields_CapitalEvent
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "CapitalEvent: Value: \n"
        $stringBuffer appendint [my getValue]
        return [jstr $stringBuffer]
    }
    

    method getValue {} {
        return [my jget value]
    }
    

    method setValue {value} {
        my jset value $value
    }
}
jregisterclass {org.allbinary.game.layer.capital.event.CapitalEvent} ::CapitalEvent

namespace eval ::CapitalEvent {
}


