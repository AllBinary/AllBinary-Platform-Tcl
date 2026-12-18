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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::PointsDomUtil]} {
    oo::define ::PointsDomUtil superclass ::JObject
} else {
oo::class create ::PointsDomUtil {
    superclass ::JObject
}
}

oo::define ::PointsDomUtil {
    method initDefaults_PointsDomUtil {} {
        my variable LINES POINTONE POINTTWO ROTATEDPOINTONE ROTATEDPOINTTWO LINE
        set LINES {}
        set POINTONE {}
        set POINTTWO {}
        set ROTATEDPOINTONE {}
        set ROTATEDPOINTTWO {}
        set LINE {}
    }
    method initFields_PointsDomUtil {} {
        my jset LINES "lines"
        my jset POINTONE "pointOne"
        my jset POINTTWO "pointTwo"
        my jset ROTATEDPOINTONE "rotatedPointOne"
        my jset ROTATEDPOINTTWO "rotatedPointTwo"
        my jset LINE "line"
        return
    }

    constructor {} {
        my initDefaults_PointsDomUtil
        next
        my initFields_PointsDomUtil
    }
    
    

    method toDom {canvasDom pointVector} {
        set tempPointVector [[::PointsUtil::getInstance] doTransforms $pointVector [$canvasDom getAngle] [[::PointFactory::getInstance] createXY [[$canvasDom getDimension] getWidth] [[$canvasDom getDimension] getHeight]]]
        set document [::WorkAreaJPanel::getDocument]
        set linesNode [$document createElement [my jget LINES]]
        set size2 [$tempPointVector size]
        set size [$pointVector size]
        set firstPoint {}
        set rotatedFirstPoint {}
        set index 0
        if {[expr {[expr {$index < $size}] && [expr {$index < $size2}]}]} {
            set rotatedFirstPoint [$tempPointVector get $index]
            set firstPoint [$pointVector get $index]
            jpostincr index 1
        }
        while {[expr {[expr {$index < $size}] && [expr {$index < $size2}]}]} {
            set lineNode [$document createElement [my jget LINE]]
            set rotatedSecondPoint [$tempPointVector get $index]
            set secondPoint [$pointVector get $index]
            set pointOneNode [my getPointNode $firstPoint [my jget POINTONE]]
            set pointTwoNode [my getPointNode $secondPoint [my jget POINTTWO]]
            set rotatedPointOneNode [my getPointNode $rotatedFirstPoint [my jget ROTATEDPOINTONE]]
            set rotatedPointTwoNode [my getPointNode $rotatedSecondPoint [my jget ROTATEDPOINTTWO]]
            $lineNode appendChild $pointOneNode
            $lineNode appendChild $pointTwoNode
            $lineNode appendChild $rotatedPointOneNode
            $lineNode appendChild $rotatedPointTwoNode
            set firstPoint $secondPoint
            set rotatedFirstPoint $rotatedSecondPoint
            $linesNode appendChild $lineNode
            jpostincr index 1
        }
        return $linesNode
    }
    

    method getPointNode {point pointName} {
        set document [::WorkAreaJPanel::getDocument]
        set pointNode [$document createElement $pointName]
        set xNode [$document createElement [[::PositionStrings::getInstance] jget X]]
        set xTextNode [$document createTextNode [jstr [$point getX]]]
        $xNode appendChild $xTextNode
        set yNode [$document createElement [[::PositionStrings::getInstance] jget Y]]
        set yTextNode [$document createTextNode [jstr [$point getY]]]
        $yNode appendChild $yTextNode
        $pointNode appendChild $xNode
        $pointNode appendChild $yNode
        return $pointNode
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil} ::PointsDomUtil

namespace eval ::PointsDomUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PointsDomUtil new]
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
        return [::PointsDomUtil::staticGet_instance]
    }
}


