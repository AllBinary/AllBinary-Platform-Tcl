# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::CollidableBaseBehaviorFactory]} {
    oo::define ::CollidableBaseBehaviorFactory superclass ::JObject
} else {
oo::class create ::CollidableBaseBehaviorFactory {
    superclass ::JObject
}
}

oo::define ::CollidableBaseBehaviorFactory {
    method initDefaults_CollidableBaseBehaviorFactory {} {
    }
    method initFields_CollidableBaseBehaviorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_CollidableBaseBehaviorFactory
        next
        my initFields_CollidableBaseBehaviorFactory
    }
    

    method createBehavior {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.game.collision.CollidableBaseBehaviorFactory} ::CollidableBaseBehaviorFactory {::CollidableBaseBehaviorFactoryInterface}

namespace eval ::CollidableBaseBehaviorFactory {
}


