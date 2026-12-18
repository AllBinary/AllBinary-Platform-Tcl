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
# package org.allbinary.game.collision
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableBaseBehaviorFactory}

if {[info object isa class ::CollidableNeverCollideBehaviorFactory]} {
    oo::define ::CollidableNeverCollideBehaviorFactory superclass ::CollidableBaseBehaviorFactory
} else {
oo::class create ::CollidableNeverCollideBehaviorFactory {
    superclass ::CollidableBaseBehaviorFactory
}
}

oo::define ::CollidableNeverCollideBehaviorFactory {
    method initDefaults_CollidableNeverCollideBehaviorFactory {} {
        my variable instance
        set instance {}
    }
    method initFields_CollidableNeverCollideBehaviorFactory {} {
        my jset instance [::CollidableNeverCollideBehavior new false]
        return
    }

    constructor {} {
        my initDefaults_CollidableNeverCollideBehaviorFactory
        next
        my initFields_CollidableNeverCollideBehaviorFactory
    }
    
    

    method createBehavior {} {
        return [my jget instance]
    }
}
jregisterclass {org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory} ::CollidableNeverCollideBehaviorFactory

namespace eval ::CollidableNeverCollideBehaviorFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::CollidableNeverCollideBehaviorFactory new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::CollidableNeverCollideBehaviorFactory::staticGet_instanceC]
    }
}


