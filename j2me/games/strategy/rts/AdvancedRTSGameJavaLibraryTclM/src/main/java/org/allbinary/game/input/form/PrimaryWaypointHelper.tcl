# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::PrimaryWaypointHelper]} {
    oo::define ::PrimaryWaypointHelper superclass ::JObject
} else {
oo::class create ::PrimaryWaypointHelper {
    superclass ::JObject
}
}

oo::define ::PrimaryWaypointHelper {
    method initDefaults_PrimaryWaypointHelper {} {
        my variable waypointLayer
        set waypointLayer {}
    }
    method initFields_PrimaryWaypointHelper {} {
        my jset waypointLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        return
    }
    
    
    constructor {} {
        my initDefaults_PrimaryWaypointHelper
        next
        my initFields_PrimaryWaypointHelper
    }
    

    method getWaypointLayer {} {
        return [my jget waypointLayer]
    }
    

    method setWaypointLayer {waypointLayer} {
        my jset waypointLayer $waypointLayer
    }
}
jregisterclass {org.allbinary.game.input.form.PrimaryWaypointHelper} ::PrimaryWaypointHelper

namespace eval ::PrimaryWaypointHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PrimaryWaypointHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::PrimaryWaypointHelper::staticGet_instance]
    }
}


