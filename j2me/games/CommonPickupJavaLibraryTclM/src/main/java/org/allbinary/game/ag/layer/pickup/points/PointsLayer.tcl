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
# package org.allbinary.game.ag.layer.pickup.points
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryLayer}

if {[info object isa class ::PointsLayer]} {
    oo::define ::PointsLayer superclass ::AllBinaryLayer
} else {
oo::class create ::PointsLayer {
    superclass ::AllBinaryLayer
}
}

oo::define ::PointsLayer {
    method initDefaults_PointsLayer {} {
        my jset points 0
    }
    method initFields_PointsLayer {} {
        
        return
    }
    
    constructor {points} {
        my initDefaults_PointsLayer
        next [[::StringUtil::getInstance] jget EMPTY_STRING] [::Rectangle new [[::PointFactory::getInstance] jget ZERO_ZERO] 0 0] [::ViewPosition::getInstanceD]
        my initFields_PointsLayer
        my jset points $points
    }
    

    method paint {graphics} {
    }
    

    method visit {scoreableInterface} {
        $scoreableInterface addPoints [my jget points]
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.points.PointsLayer} ::PointsLayer

namespace eval ::PointsLayer {
}


