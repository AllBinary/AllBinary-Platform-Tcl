# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::SteeringVisitor]} {
    oo::define ::SteeringVisitor superclass ::Visitor
} else {
oo::class create ::SteeringVisitor {
    superclass ::Visitor
}
}

oo::define ::SteeringVisitor {
    method initFields_SteeringVisitor {} {
        my jset list {}
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        next
        my initFields_SteeringVisitor
    }
    

    method getList {} {
        return [my jget list]
    }
}

namespace eval ::SteeringVisitor {
}


