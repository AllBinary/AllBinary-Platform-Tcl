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
    method initDefaults_SteeringVisitor {} {
        my variable list
        set list {}
    }
    method initFields_SteeringVisitor {} {
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_SteeringVisitor
        next
        my initFields_SteeringVisitor
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.game.layer.SteeringVisitor} ::SteeringVisitor

namespace eval ::SteeringVisitor {
}


