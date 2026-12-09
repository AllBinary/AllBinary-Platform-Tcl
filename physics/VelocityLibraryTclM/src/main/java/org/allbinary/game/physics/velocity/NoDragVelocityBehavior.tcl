# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.physics.velocity
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VelocityBehaviorBase}

if {[info object isa class ::NoDragVelocityBehavior]} {
    oo::define ::NoDragVelocityBehavior superclass ::VelocityBehaviorBase
} else {
oo::class create ::NoDragVelocityBehavior {
    superclass ::VelocityBehaviorBase
}
}

oo::define ::NoDragVelocityBehavior {
    method initDefaults_NoDragVelocityBehavior {} {
    }
    method initFields_NoDragVelocityBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_NoDragVelocityBehavior
        next
        my initFields_NoDragVelocityBehavior
    }
}
jregisterclass {org.allbinary.game.physics.velocity.NoDragVelocityBehavior} ::NoDragVelocityBehavior

namespace eval ::NoDragVelocityBehavior {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NoDragVelocityBehavior new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
}


