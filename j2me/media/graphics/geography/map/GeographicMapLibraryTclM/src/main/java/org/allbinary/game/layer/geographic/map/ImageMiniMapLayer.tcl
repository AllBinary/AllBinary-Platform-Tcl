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
# package org.allbinary.game.layer.geographic.map
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MiniMapLayer}

if {[info object isa class ::ImageMiniMapLayer]} {
    oo::define ::ImageMiniMapLayer superclass ::MiniMapLayer
} else {
oo::class create ::ImageMiniMapLayer {
    superclass ::MiniMapLayer
}
}

oo::define ::ImageMiniMapLayer {
    method initDefaults_ImageMiniMapLayer {} {
        my variable image anchor
        set image {}
        set anchor 0
    }
    method initFields_ImageMiniMapLayer {} {
        my jset image [::NullImage::staticGet_NULL_IMAGE]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {geographicMapInterface viewPosition} {
        my initDefaults_ImageMiniMapLayer
        next $geographicMapInterface $viewPosition
        my initFields_ImageMiniMapLayer
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        set aWidth [[my jget allBinaryTiledLayer] getWidth]
        set aHeight [[my jget allBinaryTiledLayer] getHeight]
        my jset image [::PaintableToImageUtil::getImage [my jget allBinaryTiledLayer] $aWidth $aHeight]
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        $graphics drawImage [my jget image] [my jget x] [my jget y] [my jget anchor]
        my paintDots $graphics
    }
}
jregisterclass {org.allbinary.game.layer.geographic.map.ImageMiniMapLayer} ::ImageMiniMapLayer

namespace eval ::ImageMiniMapLayer {
}


