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

if {[info object isa class ::ErrorSound]} {
    oo::define ::ErrorSound superclass ::CompositeSound
} else {
oo::class create ::ErrorSound {
    superclass ::CompositeSound
}
}

oo::define ::ErrorSound {
    method initDefaults_ErrorSound {} {
    }
    method initFields_ErrorSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_ErrorSound
        next "resource:/wav/error.wav"
        my initFields_ErrorSound
    }
    
}
jregisterclass {org.allbinary.media.audio.ErrorSound} ::ErrorSound

namespace eval ::ErrorSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::ErrorSound new]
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
        return [::ErrorSound::staticGet_soundInterface]
    }
}


