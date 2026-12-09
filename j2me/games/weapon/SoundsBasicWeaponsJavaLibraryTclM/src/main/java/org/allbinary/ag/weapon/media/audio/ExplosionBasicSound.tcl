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
# package org.allbinary.ag.weapon.media.audio
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CompositeSound}

if {[info object isa class ::ExplosionBasicSound]} {
    oo::define ::ExplosionBasicSound superclass ::CompositeSound
} else {
oo::class create ::ExplosionBasicSound {
    superclass ::CompositeSound
}
}

oo::define ::ExplosionBasicSound {
    method initDefaults_ExplosionBasicSound {} {
    }
    method initFields_ExplosionBasicSound {} {
        return
    }
    
    constructor {} {
        my initDefaults_ExplosionBasicSound
        next "resource:/wav/explosion.wav"
        my initFields_ExplosionBasicSound
    }
    
}
jregisterclass {org.allbinary.ag.weapon.media.audio.ExplosionBasicSound} ::ExplosionBasicSound

namespace eval ::ExplosionBasicSound {
    variable soundInterfaceValue {}
    variable soundInterfaceSet 0
    proc staticGet_soundInterface {} {
        variable soundInterfaceValue
        variable soundInterfaceSet
        if {!$soundInterfaceSet} {
            set soundInterfaceSet 1
            set soundInterfaceValue [::ExplosionBasicSound new]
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
        return [::ExplosionBasicSound::staticGet_soundInterface]
    }
}


