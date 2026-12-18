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

if {[info object isa class ::SelectionTool]} {
    oo::define ::SelectionTool superclass ::JObject
} else {
oo::class create ::SelectionTool {
    superclass ::JObject
}
}

oo::define ::SelectionTool {
    method initDefaults_SelectionTool {} {
        my variable logUtil commonStrings canvasJPanel active controlIdDown rectColor startPoint endPoint
        set logUtil {}
        set commonStrings {}
        set canvasJPanel {}
        set active false
        set controlIdDown false
        set rectColor {}
        set startPoint {}
        set endPoint {}
    }
    method initFields_SelectionTool {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset active true
        
        my jset rectColor [::Color new [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]]
        my jset startPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
        my jset endPoint [my jget startPoint]
        return
    }
    
    constructor {canvasJPanel} {
        my initDefaults_SelectionTool
        next
        my initFields_SelectionTool
        my jset canvasJPanel $canvasJPanel
    }
    

    method setColor {color} {
    }
    

    method getTreeNode {} {
        return {}
    }
    

    method getPointsInterface {} {
        return {}
    }
    

    method setPointsInterface {points} {
    }
    

    method isValid {} {
        return true
    }
    

    method isActive {} {
        return [my jget active]
    }
    

    method deactivate {} {
    }
    

    method activate {} {
    }
    

    method setFulcrumPoint {point} {
    }
    

    method translate {x y} {
    }
    

    method setRotate {theta} {
    }
    

    method addRotate {theta} {
    }
    

    method setAngle {angle} {
    }
    

    method addAngle {angle} {
    }
    

    method getAngle {} {
        return 0.0
    }
    

    method makeSelection {} {
        my variable canvasJPanel startPoint endPoint
        set xRect [my getXRect]
        set xRect2 [expr {[expr {abs([jint [expr {[$endPoint getX] - [$startPoint getX]}]])}] + $xRect}]
        set yRect [my getYRect]
        set yRect2 [expr {[expr {abs([jint [expr {[$endPoint getY] - [$startPoint getY]}]])}] + $yRect}]
        set hashMap [$canvasJPanel getGraphicItemHashMap]
        set graphicItemArray [[$hashMap keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$hashMap get [$graphicItemArray get $index]]
            if {[expr {[$item getName] eq [::LinesGraphicItem::getStaticName]}]} {
                if {[::RectangleCollisionPointUtil::allPointsInsideCell $xRect $yRect $xRect2 $yRect2 [[$item getPointsInterface] getPoints] [$canvasJPanel getXPixelsPerWorkAreaPixel] [$canvasJPanel getYPixelsPerWorkAreaPixel]]} {
                    $item setColor [::Color::staticGet_YELLOW]
                    $item activate
                } elseif {[expr {![my jget controlIdDown]}]} {
                    $item setColor [::Color::staticGet_WHITE]
                    $item deactivate
                }
            }
        }
    }
    

    method getXRect {} {
        my variable startPoint endPoint
        set xDiff [jint [expr {[$endPoint getX] - [$startPoint getX]}]]
        set xRect [$startPoint getX]
        if {[expr {$xDiff < 0}]} {
            set xRect [$endPoint getX]
        }
        return $xRect
    }
    

    method getYRect {} {
        my variable startPoint endPoint
        set yDiff [jint [expr {[$endPoint getY] - [$startPoint getY]}]]
        set yRect [$startPoint getY]
        if {[expr {$yDiff < 0}]} {
            set yRect [$endPoint getY]
        }
        return $yRect
    }
    

    method paint {g canvasAngle dimension x y} {
        my variable startPoint endPoint
        $g setColor [my jget rectColor]
        set xRect [my getXRect]
        set width [expr {abs([jint [expr {[$endPoint getX] - [$startPoint getX]}]])}]
        set yRect [my getYRect]
        set height [expr {abs([jint [expr {[$endPoint getY] - [$startPoint getY]}]])}]
        $g drawRect $xRect $yRect $width $height
    }
    

    method toDom {canvasDom} {
        return {}
    }
    

    method removePoint {} {
        return {}
    }
    

    method addPoint {point} {
    }
    

    method getName {} {
        return [::SelectionTool::staticGet_NAME]
    }
    
    

    method mouseClicked {mouseEvent xPixelsPerCell yPixelsPerCell} {
    }
    

    method mouseMoved {mouseEvent xPixelsPerCell yPixelsPerCell} {
    }
    

    method mouseEntered {mouseEvent} {
    }
    

    method mouseExited {mouseEvent} {
    }
    

    method mousePressed {mouseEvent xPixelsPerCell yPixelsPerCell} {
        my variable startPoint
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[::MouseStrings::getInstance] jget MOUSE_PRESSED]
        my jset startPoint [[::PointFactory::getInstance] createXY [$mouseEvent getX] [$mouseEvent getY]]
        my jset endPoint $startPoint
    }
    

    method mouseReleased {mouseEvent xPixelsPerCell yPixelsPerCell} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[::MouseStrings::getInstance] jget MOUSE_RELEASED]
        my jset endPoint [[::PointFactory::getInstance] createXY [$mouseEvent getX] [$mouseEvent getY]]
        my jset active false
        my makeSelection
    }
    

    method mouseDragged {mouseEvent xPixelsPerCell yPixelsPerCell} {
        my jset endPoint [[::PointFactory::getInstance] createXY [$mouseEvent getX] [$mouseEvent getY]]
    }
    

    method keyPressed {keyEvent} {
        if {[expr {[$keyEvent getKeyCode] == [$keyEvent jget VK_CONTROL]}]} {
            my jset controlIdDown true
        }
    }
    

    method keyReleased {keyEvent} {
        if {[expr {[$keyEvent getKeyCode] == [$keyEvent jget VK_CONTROL]}]} {
            my jset controlIdDown false
        }
    }
    

    method keyTyped {keyEvent} {
    }
    

    method duplicate {} {
        return {}
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.SelectionTool} ::SelectionTool {::GraphicItemInterface}

namespace eval ::SelectionTool {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Selection Tool"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    proc getStaticName {} {
        return [::SelectionTool::staticGet_NAME]
    }
}


