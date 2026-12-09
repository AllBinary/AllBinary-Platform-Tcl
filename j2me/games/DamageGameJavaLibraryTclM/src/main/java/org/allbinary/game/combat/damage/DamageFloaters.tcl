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
# package org.allbinary.game.combat.damage
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::DamageFloaters]} {
    oo::define ::DamageFloaters superclass ::Paintable
} else {
oo::class create ::DamageFloaters {
    superclass ::Paintable
}
}

oo::define ::DamageFloaters {
    method initDefaults_DamageFloaters {} {
    }
    method initFields_DamageFloaters {} {
        return
    }

    constructor {} {
        my initDefaults_DamageFloaters
        next
        my initFields_DamageFloaters
    }
    
    

    method add {damage} {
    }
}
jregisterclass {org.allbinary.game.combat.damage.DamageFloaters} ::DamageFloaters

namespace eval ::DamageFloaters {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::DamageFloaters new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::DamageFloaters::staticGet_SINGLETON]
    }
}


