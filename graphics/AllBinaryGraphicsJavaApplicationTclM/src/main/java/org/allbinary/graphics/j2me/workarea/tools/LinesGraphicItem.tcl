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

if {[info object isa class ::LinesGraphicItem]} {
    oo::define ::LinesGraphicItem superclass ::JObject
} else {
oo::class create ::LinesGraphicItem {
    superclass ::JObject
}
}

oo::define ::LinesGraphicItem {
    method initDefaults_LinesGraphicItem {} {
        my variable logUtil commonStrings gameInputStrings treeNode pointTreeNodeVector currentMousePoint fulcrumPoint active theta color points
        set logUtil {}
        set commonStrings {}
        set gameInputStrings {}
        set treeNode {}
        set pointTreeNodeVector {}
        set currentMousePoint {}
        set fulcrumPoint {}
        set active false
        set theta 0.0
        set color {}
        set points {}
    }
    method initFields_LinesGraphicItem {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset gameInputStrings [::GameInputStrings::getInstance]
        
        
        
        
        my jset active false
        my jset theta 0.0
        my jset color [::Color new [junbox [[::BasicColorFactory::getInstance] jget WHITE] intValue]]
        
        return
    }
    
    constructor {args} {
        my initDefaults_LinesGraphicItem
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_LinesGraphicItem_1 {*}$jctorArgs]
                next 
                my initFields_LinesGraphicItem
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs linesNode
                lappend jctorCalls [list jctor_LinesGraphicItem_2 {*}$jctorArgs]
                next 
                my initFields_LinesGraphicItem
                break
            }
            ::error "No matching LinesGraphicItem constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_LinesGraphicItem_1 {} {
        my jset points [::Points new]
        try {
            my init
            my jset active true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
    }
    
    method jctor_LinesGraphicItem_2 {linesNode} {
        my jset points [::Points new]
        my init
        my jset active false
        set lineNodes [[::DomHelper::getInstance] getWithoutTextNodes [$linesNode getChildNodes]]
        set numberOfLines [$lineNodes size]
        for {set index 0} {[expr {$index < $numberOfLines}]} {jpostincr index 1} {
            set lineNode [$lineNodes get $index]
            set pointNodes [[::DomHelper::getInstance] getWithoutTextNodes [$lineNode getChildNodes]]
            set pointOneNode [[::DomHelper::getInstance] searchNodeList [[::PointsDomUtil::getInstance] jget POINTONE] $pointNodes]
            my addPoint [$pointOneNode getChildNodes]
            if {[expr {$index == [jint [expr {$numberOfLines - 1}]]}]} {
                set pointTwoNode [[::DomHelper::getInstance] searchNodeList [[::PointsDomUtil::getInstance] jget POINTTWO] $pointNodes]
                my addPoint [$pointTwoNode getChildNodes]
            }
        }
        if {[expr {$numberOfLines == 0}]} {
            ::error [jexception Exception "Lines node does not contain a line"]
        }
    }
    

    method init {} {
        my jset treeNode [::DefaultMutableTreeNode new [string cat [[::PointsDomUtil::getInstance] jget LINES] [jstr [::LinesGraphicItem::staticGet_item]]]]
        jstaticinc ::LinesGraphicItem item 1 true
        [my jget points] init
        my jset pointTreeNodeVector [::BasicArrayListD new]
        my jset fulcrumPoint [[::PointFactory::getInstance] createXY 0 0]
    }
    

    method translate {x y} {
        my variable points
        [::StatusFactory::getInstance] setStatus [string cat "Translating: " [jstr [$points getPoints]]]
        set basicGraphicsPipeline [::BasicGraphicsPipeline new [$points getPoints]]
        $basicGraphicsPipeline translate $x $y
        my jset points [::Points new]
        $points addPoints [$basicGraphicsPipeline getMatrix]
    }
    

    method setRotate {theta} {
        while {[expr {$theta > [expr {2.0 * [::Math::staticGet_PI]}]}]} {
            set theta [expr {$theta - [expr {2.0 * [::Math::staticGet_PI]}]}]
        }
        while {[expr {$theta < 0.0}]} {
            set theta [expr {$theta + [expr {2.0 * [::Math::staticGet_PI]}]}]
        }
        my jset theta $theta
    }
    

    method addRotate {theta} {
        my setRotate [expr {[my jget theta] + $theta}]
    }
    

    method setAngle {angle} {
        my setRotate [expr {toRadians($angle)}]
    }
    

    method addAngle {angle} {
        my setRotate [expr {[my jget theta] + [expr {toRadians($angle)}]}]
    }
    

    method getTreeNode {} {
        return [my jget treeNode]
    }
    

    method getName {} {
        return [::LinesGraphicItem::staticGet_NAME]
    }
    
    
    method addPoint {args} {
        if {[llength $args] == 1 && [joverload $args {NodeList}]} {
            lassign $args pointNodes
        set list [[::DomHelper::getInstance] getWithoutTextNodes $pointNodes]
        set xNode [[::DomHelper::getInstance] searchNodeList [[::PositionStrings::getInstance] jget X] $list]
        set xTextNode [$xNode getFirstChild]
        set xInteger [$xTextNode getNodeValue]
        set yNode [[::DomHelper::getInstance] searchNodeList [[::PositionStrings::getInstance] jget Y] $list]
        set yTextNode [$yNode getFirstChild]
        set yInteger [$yTextNode getNodeValue]
        set point [[::PointFactory::getInstance] createXY [junbox $xInteger intValue] [junbox $yInteger intValue]]
        my addPoint $point
            return
        }
        if {[llength $args] == 1 && [joverload $args {GPoint}]} {
            lassign $args point
        my variable pointTreeNodeVector
        [[my jget points] getPoints] add $point
        [my jget logUtil] putF [jstr $point] [self] "addPoint"
        $pointTreeNodeVector add [::DefaultMutableTreeNode new [jstr $point]]
        [my jget treeNode] add [$pointTreeNodeVector get [jint [expr {[$pointTreeNodeVector size] - 1}]]]
            return
        }
        return [next {*}$args]
    }
    
    

    method removePoint {} {
        my variable pointTreeNodeVector points
        set point {}
        if {[expr {[$points getSize] > 0}]} {
            set lastPoint [jint [expr {[$points getSize] - 1}]]
            set point [[$points getPoints] removeAt $lastPoint]
            set index [jint [expr {[$pointTreeNodeVector size] - 1}]]
            if {[expr {$index > 0}]} {
                [my jget treeNode] remove [$pointTreeNodeVector get $index]
                $pointTreeNodeVector remove $index
            }
        }
        return $point
    }
    

    method isActive {} {
        return [my jget active]
    }
    

    method deactivate {} {
        my jset active false
    }
    

    method activate {} {
        my jset active true
    }
    

    method duplicatePoints {list} {
        my variable pointTreeNodeVector
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set point [$list get $index]
            if {[expr {$point ne {}}]} {
                [[my jget points] getPoints] add [[::PointFactory::getInstance] createXY [$point getX] [$point getY]]
                $pointTreeNodeVector add [::DefaultMutableTreeNode new [jstr $point]]
                [my jget treeNode] add [$pointTreeNodeVector get [jint [expr {[$pointTreeNodeVector size] - 1}]]]
            }
        }
    }
    

    method duplicate {} {
        set linesGraphicItem [::LinesGraphicItem new]
        $linesGraphicItem duplicatePoints [[my jget points] getPoints]
        $linesGraphicItem deactivate
        return $linesGraphicItem
    }
    

    method getAngle {} {
        return [expr {toDegrees([my jget theta])}]
    }
    

    method setFulcrumPoint {point} {
        my jset fulcrumPoint $point
    }
    

    method paint {g canvasAngle dimension x y} {
        my variable currentMousePoint points
        try {
            set graphics $g
            $graphics setColor [my getColor]
            $graphics setStroke [::BasicStroke new $x]
            if {[expr {[my isActive] && [expr {$currentMousePoint ne {}}]}]} {
                [$points getPoints] add $currentMousePoint
            }
            set tempPointVector [[::PointsUtil::getInstance] doTransforms [$points getPoints] $canvasAngle [[::PointFactory::getInstance] createXY [$dimension getWidth] [$dimension getHeight]]]
            if {[expr {[my isActive] && [expr {$currentMousePoint ne {}}]}]} {
                my jset currentMousePoint [[$points getPoints] removeAt [jint [expr {[$points getSize] - 1}]]]
            }
            set size [$tempPointVector size]
            set firstPoint {}
            if {[expr {$size > 0}]} {
                set firstPoint [$tempPointVector get 0]
            }
            for {set index 1} {[expr {$index < $size}]} {jpostincr index 1} {
                set secondPoint [$tempPointVector get $index]
                $graphics drawLine [jint [expr {[jint [expr {[$firstPoint getX] * $x}]] - [jdiv $x 4]}]] [jint [expr {[jint [expr {[$firstPoint getY] * $y}]] - [jdiv $y 4]}]] [jint [expr {[jint [expr {[$secondPoint getX] * $x}]] - [jdiv $x 4]}]] [jint [expr {[jint [expr {[$secondPoint getY] * $y}]] - [jdiv $y 4]}]]
                set firstPoint $secondPoint
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "mouseMoved" $e
        }
    }
    

    method toDom {canvasDom} {
        return [[::PointsDomUtil::getInstance] toDom $canvasDom [[my jget points] getPoints]]
    }
    

    method isValid {} {
        return [[my jget points] isValid]
    }
    

    method getPointsInterface {} {
        return [my jget points]
    }
    

    method setPointsInterface {points} {
        my jset points $points
    }
    

    method getColor {} {
        return [my jget color]
    }
    

    method setColor {color} {
        my jset color $color
    }
    

    method mouseClicked {mouseEvent x y} {
        try {
            set mousePoint [[::PointFactory::getInstance] createXY [[$mouseEvent getPoint] jget x] [[$mouseEvent getPoint] jget y]]
            if {[expr {[expr {[$mouseEvent getModifiers] & [$mouseEvent jget BUTTON1_MASK]}] == [$mouseEvent jget BUTTON1_MASK]}]} {
                set point [[::PointFactory::getInstance] createXY [jdiv [$mousePoint getX] $x] [jdiv [$mousePoint getY] $y]]
                [::StatusFactory::getInstance] setStatus [string cat "Line Point Added: " [jstr $point]]
                my addPoint $point
            } elseif {[expr {[expr {[$mouseEvent getModifiers] & [$mouseEvent jget BUTTON3_MASK]}] == [$mouseEvent jget BUTTON3_MASK]}]} {
                [::StatusFactory::getInstance] setStatus "Line Point Removed"
                my removePoint
            }
            my jset currentMousePoint $mousePoint
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "mouseMoved" $e
        }
    }
    

    method mouseEntered {mouseEvent} {
    }
    

    method mouseExited {mouseEvent} {
    }
    

    method mousePressed {mouseEvent xPixelsPerCell yPixelsPerCell} {
    }
    

    method mouseReleased {mouseEvent xPixelsPerCell yPixelsPerCell} {
    }
    

    method mouseDragged {mouseEvent xPixelsPerCell yPixelsPerCell} {
    }
    

    method mouseMoved {mouseEvent x y} {
        try {
            set mousePoint [[::PointFactory::getInstance] createXY [[$mouseEvent getPoint] jget x] [[$mouseEvent getPoint] jget y]]
            set point [[::PointFactory::getInstance] createXY [jdiv [$mousePoint getX] $x] [jdiv [$mousePoint getY] $y]]
            my jset currentMousePoint $point
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "mouseMoved" $e
        }
    }
    

    method keyPressed {keyEvent} {
        try {
            set keyCode [$keyEvent getKeyCode]
            if {[expr {$keyCode == [$keyEvent jget VK_ESCAPE]}]} {
                [::StatusFactory::getInstance] setStatus "Deactivated"
                my deactivate
            } elseif {[expr {$keyCode == [$keyEvent jget VK_UP]}]} {
                my translate 0 [expr {-1}]
            } elseif {[expr {$keyCode == [$keyEvent jget VK_DOWN]}]} {
                my translate 0 1
            } elseif {[expr {$keyCode == [$keyEvent jget VK_LEFT]}]} {
                my translate [expr {-1}] 0
            } elseif {[expr {$keyCode == [$keyEvent jget VK_RIGHT]}]} {
                my translate 1 0
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget KEY_PRESSED] $e
        }
    }
    

    method keyReleased {keyEvent} {
    }
    

    method keyTyped {keyEvent} {
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem} ::LinesGraphicItem {::GraphicItemInterface}

namespace eval ::LinesGraphicItem {
    variable RECTValue {}
    variable RECTSet 0
    proc staticGet_RECT {} {
        variable RECTValue
        variable RECTSet
        if {!$RECTSet} {
            set RECTSet 1
            set RECTValue "rect"
        }
        return $RECTValue
    }
    proc staticSet_RECT {value} {
        variable RECTValue
        variable RECTSet
        set RECTSet 1
        set RECTValue $value
    }
    variable ARCValue {}
    variable ARCSet 0
    proc staticGet_ARC {} {
        variable ARCValue
        variable ARCSet
        if {!$ARCSet} {
            set ARCSet 1
            set ARCValue "arc"
        }
        return $ARCValue
    }
    proc staticSet_ARC {value} {
        variable ARCValue
        variable ARCSet
        set ARCSet 1
        set ARCValue $value
    }
    variable STRINGValue {}
    variable STRINGSet 0
    proc staticGet_STRING {} {
        variable STRINGValue
        variable STRINGSet
        if {!$STRINGSet} {
            set STRINGSet 1
            set STRINGValue "string"
        }
        return $STRINGValue
    }
    proc staticSet_STRING {value} {
        variable STRINGValue
        variable STRINGSet
        set STRINGSet 1
        set STRINGValue $value
    }
    variable CHARValue {}
    variable CHARSet 0
    proc staticGet_CHAR {} {
        variable CHARValue
        variable CHARSet
        if {!$CHARSet} {
            set CHARSet 1
            set CHARValue "char"
        }
        return $CHARValue
    }
    proc staticSet_CHAR {value} {
        variable CHARValue
        variable CHARSet
        set CHARSet 1
        set CHARValue $value
    }
    variable IMAGEValue {}
    variable IMAGESet 0
    proc staticGet_IMAGE {} {
        variable IMAGEValue
        variable IMAGESet
        if {!$IMAGESet} {
            set IMAGESet 1
            set IMAGEValue "image"
        }
        return $IMAGEValue
    }
    proc staticSet_IMAGE {value} {
        variable IMAGEValue
        variable IMAGESet
        set IMAGESet 1
        set IMAGEValue $value
    }
    variable itemValue {}
    variable itemSet 0
    proc staticGet_item {} {
        variable itemValue
        variable itemSet
        if {!$itemSet} {
            set itemSet 1
            set itemValue 0
        }
        return $itemValue
    }
    proc staticSet_item {value} {
        variable itemValue
        variable itemSet
        set itemSet 1
        set itemValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Line Tool"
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
        return [::LinesGraphicItem::staticGet_NAME]
    }
}


