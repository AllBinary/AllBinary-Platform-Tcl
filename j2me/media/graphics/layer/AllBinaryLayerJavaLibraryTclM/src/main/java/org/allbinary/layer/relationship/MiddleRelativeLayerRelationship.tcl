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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RelativeLayerRelationship}

if {[info object isa class ::MiddleRelativeLayerRelationship]} {
    oo::define ::MiddleRelativeLayerRelationship superclass ::RelativeLayerRelationship
} else {
oo::class create ::MiddleRelativeLayerRelationship {
    superclass ::RelativeLayerRelationship
}
}

oo::define ::MiddleRelativeLayerRelationship {
    method initDefaults_MiddleRelativeLayerRelationship {} {
    }
    method initFields_MiddleRelativeLayerRelationship {} {
        return
    }
    
    constructor {layer} {
        my initDefaults_MiddleRelativeLayerRelationship
        next $layer [[::PointFactory::getInstance] createXY [$layer getHalfWidth] [$layer getHalfHeight]] [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        my initFields_MiddleRelativeLayerRelationship
    }
}
jregisterclass {org.allbinary.layer.relationship.MiddleRelativeLayerRelationship} ::MiddleRelativeLayerRelationship

namespace eval ::MiddleRelativeLayerRelationship {
}


