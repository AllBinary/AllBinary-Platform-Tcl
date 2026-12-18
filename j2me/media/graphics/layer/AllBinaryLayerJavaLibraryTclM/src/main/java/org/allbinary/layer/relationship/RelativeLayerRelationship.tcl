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
# package org.allbinary.layer.relationship
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RelativeRelationship}

if {[info object isa class ::RelativeLayerRelationship]} {
    oo::define ::RelativeLayerRelationship superclass ::RelativeRelationship
} else {
oo::class create ::RelativeLayerRelationship {
    superclass ::RelativeRelationship
}
}

oo::define ::RelativeLayerRelationship {
    method initDefaults_RelativeLayerRelationship {} {
        my variable layer
        set layer {}
    }
    method initFields_RelativeLayerRelationship {} {
        my jset layer [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]
        return
    }
    
    constructor {layer point typesAllowedList} {
        my initDefaults_RelativeLayerRelationship
        next $point $typesAllowedList
        my initFields_RelativeLayerRelationship
        my jset layer $layer
    }
    

    method getX {} {
        return [expr {[[my jget layer] getXP] + [my [jsupermethod [self class] getX]]}]
    }
    

    method getY {} {
        return [expr {[[my jget layer] getYP] + [my [jsupermethod [self class] getY]]}]
    }
    

    method getZ {} {
        return [expr {[[my jget layer] getZP] + [my [jsupermethod [self class] getZ]]}]
    }
}
jregisterclass {org.allbinary.layer.relationship.RelativeLayerRelationship} ::RelativeLayerRelationship

namespace eval ::RelativeLayerRelationship {
}


