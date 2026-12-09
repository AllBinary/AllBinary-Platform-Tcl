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
# package org.allbinary.media.audio
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompositeSound}

if {[info object isa class ::WorkSound]} {
    oo::define ::WorkSound superclass ::CompositeSound
} else {
oo::class create ::WorkSound {
    superclass ::CompositeSound
}
}

oo::define ::WorkSound {
    method initDefaults_WorkSound {} {
    }
    method initFields_WorkSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_WorkSound
        next "resource:/wav/work.wav"
        my initFields_WorkSound
    }
    
}
jregisterclass {org.allbinary.media.audio.WorkSound} ::WorkSound

namespace eval ::WorkSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::WorkSound new]
        }
        return $soundInterfaceValue
    }
    proc staticSet_soundInterface {value} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        set soundInterfaceSet 1
        set soundInterfaceValue $value
    }
    proc getInstance {} {
        return [::WorkSound::staticGet_soundInterface]
    }
}


