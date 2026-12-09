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
# package org.allbinary.media.audio
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompositeSound}

#Use 8hz16bitmono for most J2ME
if {[info object isa class ::SelectSound]} {
    oo::define ::SelectSound superclass ::CompositeSound
} else {
oo::class create ::SelectSound {
    superclass ::CompositeSound
}
}

oo::define ::SelectSound {
    method initDefaults_SelectSound {} {
    }
    method initFields_SelectSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_SelectSound
        next "resource:/wav/select.wav"
        my initFields_SelectSound
    }
    
}
jregisterclass {org.allbinary.media.audio.SelectSound} ::SelectSound

namespace eval ::SelectSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::SelectSound new]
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
        return [::SelectSound::staticGet_soundInterface]
    }
}


