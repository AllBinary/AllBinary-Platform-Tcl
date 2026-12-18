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
# package org.allbinary.graphics.j2me.workarea.canvas

if {[info object isa class ::CanvasDom]} {
    oo::define ::CanvasDom superclass ::JObject
} else {
oo::class create ::CanvasDom {
    superclass ::JObject
}
}

oo::define ::CanvasDom {
    method initDefaults_CanvasDom {} {
        my variable graphicsStrings graphicItemHashMap angle dimension grid
        set graphicsStrings {}
        set graphicItemHashMap {}
        set angle 0.0
        set dimension {}
        set grid {}
    }
    method initFields_CanvasDom {} {
        my jset graphicsStrings [::GraphicsStrings::getInstance]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_CanvasDom
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs canvasNode
                lappend jctorCalls [list jctor_CanvasDom_1 {*}$jctorArgs]
                next 
                my initFields_CanvasDom
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {CanvasJPanel}]} {
                lassign $jctorArgs canvasJPanel
                lappend jctorCalls [list jctor_CanvasDom_2 {*}$jctorArgs]
                next 
                my initFields_CanvasDom
                break
            }
            ::error "No matching CanvasDom constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CanvasDom_1 {canvasNode} {
        my jset grid [::Grid new]
        [my jget grid] jset grid [[::PointFactory::getInstance] createXY 0 0]
        my jset dimension [::IntegerDimension new 0 0]
        set name [$canvasNode getNodeName]
        if {[expr {[jcompareto $name [::CanvasDom::staticGet_FRAME]] == 0}]} {
            my jset graphicItemHashMap [[::StdUtil::getInstance] createHashMap]
            set angleNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_ROTATE] [$canvasNode getChildNodes]]
            set angleTextNode [$angleNode getFirstChild]
            set angle [junbox [$angleTextNode getNodeValue] doubleValue]
            my setAngle $angle
            set sizeNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_SIZE] [$canvasNode getChildNodes]]
            set xNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_X] [$sizeNode getChildNodes]]
            set xTextNode [$xNode getFirstChild]
            set x [junbox [$xTextNode getNodeValue] intValue]
            set yNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_Y] [$sizeNode getChildNodes]]
            set yTextNode [$yNode getFirstChild]
            set y [junbox [$yTextNode getNodeValue] intValue]
            my setWorkArea $x $y
            set zoomNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_ZOOM] [$canvasNode getChildNodes]]
            set zoomTextNode [$zoomNode getFirstChild]
            [my jget grid] setZoom [junbox [$zoomTextNode getNodeValue] intValue]
            set gridNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_GRID] [$canvasNode getChildNodes]]
            set gridSizeNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_SIZE] [$gridNode getChildNodes]]
            set gridXNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_X] [$gridSizeNode getChildNodes]]
            set gridXTextNode [$gridXNode getFirstChild]
            set gridX [junbox [$gridXTextNode getNodeValue] intValue]
            set gridYNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_Y] [$gridSizeNode getChildNodes]]
            set gridYTextNode [$gridYNode getFirstChild]
            set gridY [junbox [$gridYTextNode getNodeValue] intValue]
            my setGrid $gridX $gridY
            set enableNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_ENABLED] [$gridNode getChildNodes]]
            set enableTextNode [$enableNode getFirstChild]
            [my jget grid] showGrid [junbox [$enableTextNode getNodeValue] booleanValue]
            set possibleNode [[::DomHelper::getInstance] searchNodeList [::CanvasDom::staticGet_POSSIBLE] [$gridNode getChildNodes]]
            set possibleTextNode [$possibleNode getFirstChild]
            [my jget grid] jset isGridPossible [junbox [$possibleTextNode getNodeValue] booleanValue]
            set graphicItemNodeList [[::DomHelper::getInstance] getChildrenWithoutTextNodes [::CanvasDom::staticGet_GRAPHICITEMS] [$canvasNode getChildNodes]]
            if {[expr {$graphicItemNodeList ne {}}]} {
                my jset graphicItemHashMap [[::GraphicItemFactory::getInstance] getInstance $graphicItemNodeList]
            }
        } else {
            ::error [jexception Exception [string cat "Frame Element Not Found but Found: " $name]]
        }
    }
    
    method jctor_CanvasDom_2 {canvasJPanel} {
        my jset angle [$canvasJPanel getAngle]
        my jset graphicItemHashMap [$canvasJPanel getGraphicItemHashMap]
        my jset dimension [$canvasJPanel getCanvasDimension]
        my jset grid [::Grid new [$canvasJPanel getGrid]]
        my jset angle [$canvasJPanel getAngle]
    }
    

    method getAngle {} {
        return [my jget angle]
    }
    

    method getGraphicItemHashMap {} {
        return [my jget graphicItemHashMap]
    }
    

    method setAngle {angle} {
        my jset angle $angle
    }
    

    method setWorkArea {x y} {
        my setDimension [::IntegerDimension new $x $y]
    }
    

    method setGrid {gridX gridY} {
        [my jget grid] jset grid [[::PointFactory::getInstance] createXY $gridX $gridY]
    }
    

    method getPointNode {point pointName} {
        set document [::WorkAreaJPanel::getDocument]
        set pointNode [$document createElement $pointName]
        set xNode [$document createElement [::CanvasDom::staticGet_X]]
        set xTextNode [$document createTextNode [jstr [$point getX]]]
        $xNode appendChild $xTextNode
        set yNode [$document createElement [::CanvasDom::staticGet_Y]]
        set yTextNode [$document createTextNode [jstr [$point getY]]]
        $yNode appendChild $yTextNode
        $pointNode appendChild $xNode
        $pointNode appendChild $yNode
        return $pointNode
    }
    

    method toDom {} {
        my variable graphicsStrings
        set document [::WorkAreaJPanel::getDocument]
        set frameNode [$document createElement [::CanvasDom::staticGet_FRAME]]
        set angleNode [$document createElement [::CanvasDom::staticGet_ROTATE]]
        set angleTextNode [$document createTextNode [jstr [my getAngle]]]
        $angleNode appendChild $angleTextNode
        set sizeNode [my getPointNode [[::PointFactory::getInstance] createXY [[my getDimension] getWidth] [[my getDimension] getHeight]] [::CanvasDom::staticGet_SIZE]]
        set zoomNode [$document createElement [::CanvasDom::staticGet_ZOOM]]
        set zoomTextNode [$document createTextNode [jstr [[my getGrid] getZoom]]]
        $zoomNode appendChild $zoomTextNode
        set gridNode [$document createElement [::CanvasDom::staticGet_GRID]]
        set gridSizeNode [my getPointNode [[my getGrid] jget grid] [::CanvasDom::staticGet_SIZE]]
        $gridNode appendChild $gridSizeNode
        set enableNode [$document createElement [::CanvasDom::staticGet_ENABLED]]
        set enableTextNode [$document createTextNode [jstr [[my getGrid] isGridOn]]]
        $enableNode appendChild $enableTextNode
        $gridNode appendChild $enableNode
        set possibleNode [$document createElement [::CanvasDom::staticGet_POSSIBLE]]
        set possibleTextNode [$document createTextNode [jstr [[my getGrid] isGridPossible]]]
        $possibleNode appendChild $possibleTextNode
        $gridNode appendChild $possibleNode
        set realSizeNode [$document createElement [::CanvasDom::staticGet_REAL_SIZE]]
        set vectorCenterGenerator [::VectorCenterGenerator new]
        $vectorCenterGenerator calculate [my getGraphicItemHashMap]
        set widthNode [$document createElement [$graphicsStrings jget WIDTH]]
        set widthTextNode [$document createTextNode [jstr [$vectorCenterGenerator getWidth]]]
        $widthNode appendChild $widthTextNode
        $realSizeNode appendChild $widthNode
        set heightNode [$document createElement [$graphicsStrings jget HEIGHT]]
        set heightTextNode [$document createTextNode [jstr [$vectorCenterGenerator getHeight]]]
        $heightNode appendChild $heightTextNode
        $realSizeNode appendChild $heightNode
        $frameNode appendChild $angleNode
        $frameNode appendChild $sizeNode
        $frameNode appendChild $zoomNode
        $frameNode appendChild $gridNode
        $frameNode appendChild $realSizeNode
        set graphicItemNode [$document createElement [::CanvasDom::staticGet_GRAPHICITEMS]]
        set graphicItemArray [[[my getGraphicItemHashMap] keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [[my jget graphicItemHashMap] get [$graphicItemArray get $index]]
            if {[expr {[$item getName] eq [::LinesGraphicItem::getStaticName]}]} {
                if {[$item isValid]} {
                    $graphicItemNode appendChild [$item toDom [self]]
                }
            }
        }
        $frameNode appendChild $graphicItemNode
        return $frameNode
    }
    

    method getDimension {} {
        return [my jget dimension]
    }
    

    method setDimension {dimension} {
        my jset dimension $dimension
    }
    

    method getGrid {} {
        return [my jget grid]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.CanvasDom} ::CanvasDom

namespace eval ::CanvasDom {
    variable FRAMEValue {}
    variable FRAMESet 0
    proc staticGet_FRAME {} {
        variable FRAMEValue
        variable FRAMESet
        if {!$FRAMESet} {
            set FRAMESet 1
            set FRAMEValue "frame"
        }
        return $FRAMEValue
    }
    proc staticSet_FRAME {value} {
        variable FRAMEValue
        variable FRAMESet
        set FRAMESet 1
        set FRAMEValue $value
    }
    variable ROTATEValue {}
    variable ROTATESet 0
    proc staticGet_ROTATE {} {
        variable ROTATEValue
        variable ROTATESet
        if {!$ROTATESet} {
            set ROTATESet 1
            set ROTATEValue "rotate"
        }
        return $ROTATEValue
    }
    proc staticSet_ROTATE {value} {
        variable ROTATEValue
        variable ROTATESet
        set ROTATESet 1
        set ROTATEValue $value
    }
    variable SIZEValue {}
    variable SIZESet 0
    proc staticGet_SIZE {} {
        variable SIZEValue
        variable SIZESet
        if {!$SIZESet} {
            set SIZESet 1
            set SIZEValue "size"
        }
        return $SIZEValue
    }
    proc staticSet_SIZE {value} {
        variable SIZEValue
        variable SIZESet
        set SIZESet 1
        set SIZEValue $value
    }
    variable XValue {}
    variable XSet 0
    proc staticGet_X {} {
        variable XValue
        variable XSet
        if {!$XSet} {
            set XSet 1
            set XValue "X"
        }
        return $XValue
    }
    proc staticSet_X {value} {
        variable XValue
        variable XSet
        set XSet 1
        set XValue $value
    }
    variable YValue {}
    variable YSet 0
    proc staticGet_Y {} {
        variable YValue
        variable YSet
        if {!$YSet} {
            set YSet 1
            set YValue "Y"
        }
        return $YValue
    }
    proc staticSet_Y {value} {
        variable YValue
        variable YSet
        set YSet 1
        set YValue $value
    }
    variable ZOOMValue {}
    variable ZOOMSet 0
    proc staticGet_ZOOM {} {
        variable ZOOMValue
        variable ZOOMSet
        if {!$ZOOMSet} {
            set ZOOMSet 1
            set ZOOMValue "zoom"
        }
        return $ZOOMValue
    }
    proc staticSet_ZOOM {value} {
        variable ZOOMValue
        variable ZOOMSet
        set ZOOMSet 1
        set ZOOMValue $value
    }
    variable GRIDValue {}
    variable GRIDSet 0
    proc staticGet_GRID {} {
        variable GRIDValue
        variable GRIDSet
        if {!$GRIDSet} {
            set GRIDSet 1
            set GRIDValue "grid"
        }
        return $GRIDValue
    }
    proc staticSet_GRID {value} {
        variable GRIDValue
        variable GRIDSet
        set GRIDSet 1
        set GRIDValue $value
    }
    variable ENABLEDValue {}
    variable ENABLEDSet 0
    proc staticGet_ENABLED {} {
        variable ENABLEDValue
        variable ENABLEDSet
        if {!$ENABLEDSet} {
            set ENABLEDSet 1
            set ENABLEDValue "enabled"
        }
        return $ENABLEDValue
    }
    proc staticSet_ENABLED {value} {
        variable ENABLEDValue
        variable ENABLEDSet
        set ENABLEDSet 1
        set ENABLEDValue $value
    }
    variable POSSIBLEValue {}
    variable POSSIBLESet 0
    proc staticGet_POSSIBLE {} {
        variable POSSIBLEValue
        variable POSSIBLESet
        if {!$POSSIBLESet} {
            set POSSIBLESet 1
            set POSSIBLEValue "possible"
        }
        return $POSSIBLEValue
    }
    proc staticSet_POSSIBLE {value} {
        variable POSSIBLEValue
        variable POSSIBLESet
        set POSSIBLESet 1
        set POSSIBLEValue $value
    }
    variable GRAPHICITEMSValue {}
    variable GRAPHICITEMSSet 0
    proc staticGet_GRAPHICITEMS {} {
        variable GRAPHICITEMSValue
        variable GRAPHICITEMSSet
        if {!$GRAPHICITEMSSet} {
            set GRAPHICITEMSSet 1
            set GRAPHICITEMSValue "graphicItems"
        }
        return $GRAPHICITEMSValue
    }
    proc staticSet_GRAPHICITEMS {value} {
        variable GRAPHICITEMSValue
        variable GRAPHICITEMSSet
        set GRAPHICITEMSSet 1
        set GRAPHICITEMSValue $value
    }
    variable REAL_SIZEValue {}
    variable REAL_SIZESet 0
    proc staticGet_REAL_SIZE {} {
        variable REAL_SIZEValue
        variable REAL_SIZESet
        if {!$REAL_SIZESet} {
            set REAL_SIZESet 1
            set REAL_SIZEValue "realSize"
        }
        return $REAL_SIZEValue
    }
    proc staticSet_REAL_SIZE {value} {
        variable REAL_SIZEValue
        variable REAL_SIZESet
        set REAL_SIZESet 1
        set REAL_SIZEValue $value
    }
}


