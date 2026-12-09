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
if {[info object isa class ::GameYouWinSound]} {
    oo::define ::GameYouWinSound superclass ::CompositeSound
} else {
oo::class create ::GameYouWinSound {
    superclass ::CompositeSound
}
}

oo::define ::GameYouWinSound {
    method initDefaults_GameYouWinSound {} {
    }
    method initFields_GameYouWinSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_GameYouWinSound
        next "resource:/wav/youwin.wav"
        my initFields_GameYouWinSound
    }
    
}
jregisterclass {org.allbinary.media.audio.GameYouWinSound} ::GameYouWinSound

namespace eval ::GameYouWinSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::GameYouWinSound new]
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
        return [::GameYouWinSound::staticGet_soundInterface]
    }
}


