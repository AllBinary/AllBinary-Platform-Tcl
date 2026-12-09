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

if {[info object isa class ::SelectBuildingSound]} {
    oo::define ::SelectBuildingSound superclass ::CompositeSound
} else {
oo::class create ::SelectBuildingSound {
    superclass ::CompositeSound
}
}

oo::define ::SelectBuildingSound {
    method initDefaults_SelectBuildingSound {} {
    }
    method initFields_SelectBuildingSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_SelectBuildingSound
        next "resource:/wav/select_building.wav"
        my initFields_SelectBuildingSound
    }
    
}
jregisterclass {org.allbinary.media.audio.SelectBuildingSound} ::SelectBuildingSound

namespace eval ::SelectBuildingSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::SelectBuildingSound new]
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
        return [::SelectBuildingSound::staticGet_soundInterface]
    }
}


