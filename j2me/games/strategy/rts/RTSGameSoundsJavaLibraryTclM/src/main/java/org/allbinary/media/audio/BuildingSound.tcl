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

if {[info object isa class ::BuildingSound]} {
    oo::define ::BuildingSound superclass ::CompositeSound
} else {
oo::class create ::BuildingSound {
    superclass ::CompositeSound
}
}

oo::define ::BuildingSound {
    method initDefaults_BuildingSound {} {
    }
    method initFields_BuildingSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_BuildingSound
        next "resource:/wav/building.wav"
        my initFields_BuildingSound
    }
    
}
jregisterclass {org.allbinary.media.audio.BuildingSound} ::BuildingSound

namespace eval ::BuildingSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::BuildingSound new]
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
        return [::BuildingSound::staticGet_soundInterface]
    }
}


