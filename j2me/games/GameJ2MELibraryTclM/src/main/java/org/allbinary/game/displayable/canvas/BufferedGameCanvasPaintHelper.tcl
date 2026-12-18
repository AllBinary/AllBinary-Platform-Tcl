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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProcessPaintable}

if {[info object isa class ::BufferedGameCanvasPaintHelper]} {
    oo::define ::BufferedGameCanvasPaintHelper superclass ::ProcessPaintable
} else {
oo::class create ::BufferedGameCanvasPaintHelper {
    superclass ::ProcessPaintable
}
}

oo::define ::BufferedGameCanvasPaintHelper {
    method initDefaults_BufferedGameCanvasPaintHelper {} {
        my variable gameCanvas offScreenImage previousImage circularIndexUtil drawCircularIndexUtil anchor
        set gameCanvas {}
        set offScreenImage {}
        set previousImage {}
        set circularIndexUtil {}
        set drawCircularIndexUtil {}
        set anchor 0
    }
    method initFields_BufferedGameCanvasPaintHelper {} {
        my jset gameCanvas [::NullCanvas::staticGet_NULL_CANVAS]
        my jset offScreenImage [jarray [::BufferedGameCanvasPaintHelper::staticGet_MAX_IMAGES] {} {ClassOrInterfaceType}]
        my jset previousImage [::NullImage::staticGet_NULL_IMAGE]
        my jset circularIndexUtil [::CircularIndexUtil::createInstance [::BufferedGameCanvasPaintHelper::staticGet_MAX_IMAGES]]
        my jset drawCircularIndexUtil [::CircularIndexUtil::createInstanceAt [jint [expr {[::BufferedGameCanvasPaintHelper::staticGet_MAX_IMAGES] - 1}]] [::BufferedGameCanvasPaintHelper::staticGet_MAX_IMAGES]]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        return
    }
    
    constructor {gameCanvas} {
        my initDefaults_BufferedGameCanvasPaintHelper
        next
        my initFields_BufferedGameCanvasPaintHelper
        ::error [jexception Exception "No Longer Used"]
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable circularIndexUtil
        set myCanvas [my jget gameCanvas]
        $myCanvas draw [[[my jget offScreenImage] get [$circularIndexUtil getIndex]] getGraphics]
        $circularIndexUtil next
        [my jget drawCircularIndexUtil] next
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable previousImage
        my jset previousImage [[my jget offScreenImage] get [[my jget drawCircularIndexUtil] getIndex]]
        $graphics drawImage $previousImage 0 0 [my jget anchor]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.BufferedGameCanvasPaintHelper} ::BufferedGameCanvasPaintHelper

namespace eval ::BufferedGameCanvasPaintHelper {
    variable MAX_IMAGESValue {}
    variable MAX_IMAGESSet 0
    proc staticGet_MAX_IMAGES {} {
        variable MAX_IMAGESValue
        variable MAX_IMAGESSet
        if {!$MAX_IMAGESSet} {
            set MAX_IMAGESSet 1
            set MAX_IMAGESValue 4
        }
        return $MAX_IMAGESValue
    }
    proc staticSet_MAX_IMAGES {value} {
        variable MAX_IMAGESValue
        variable MAX_IMAGESSet
        set MAX_IMAGESSet 1
        set MAX_IMAGESValue $value
    }
}


