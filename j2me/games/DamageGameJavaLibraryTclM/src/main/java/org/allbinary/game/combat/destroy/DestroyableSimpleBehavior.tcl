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
# package org.allbinary.game.combat.destroy
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DestroyableBaseBehavior}

if {[info object isa class ::DestroyableSimpleBehavior]} {
    oo::define ::DestroyableSimpleBehavior superclass ::DestroyableBaseBehavior
} else {
oo::class create ::DestroyableSimpleBehavior {
    superclass ::DestroyableBaseBehavior
}
}

oo::define ::DestroyableSimpleBehavior {
    method initDefaults_DestroyableSimpleBehavior {} {
        my variable ownerLayer destroyed
        set ownerLayer {}
        set destroyed false
    }
    method initFields_DestroyableSimpleBehavior {} {
        
        my jset destroyed false
        return
    }
    
    constructor {ownerLayer} {
        my initDefaults_DestroyableSimpleBehavior
        next
        my initFields_DestroyableSimpleBehavior
        my jset ownerLayer $ownerLayer
    }
    

    method isDestroyed {} {
        return [my jget destroyed]
    }
    

    method setDestroyed {destroyed} {
        my jset destroyed $destroyed
        if {[my isDestroyed]} {
            [::DestroyedLayerProcessor::getInstance] add [my jget ownerLayer]
        }
    }
}
jregisterclass {org.allbinary.game.combat.destroy.DestroyableSimpleBehavior} ::DestroyableSimpleBehavior

namespace eval ::DestroyableSimpleBehavior {
}


