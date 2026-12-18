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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::CanvasJPanel]} {
    oo::define ::CanvasJPanel superclass ::JPanel
} else {
oo::class create ::CanvasJPanel {
    superclass ::JPanel
}
}

oo::define ::CanvasJPanel {
    method initDefaults_CanvasJPanel {} {
        my variable logUtil guiLog gameInputStrings selectedTool graphicItemHashMap canvasDimension angle canvasTreeNode frameLabel workAreaJTreeJPanel grid
        set logUtil {}
        set guiLog {}
        set gameInputStrings {}
        set selectedTool {}
        set graphicItemHashMap {}
        set canvasDimension {}
        set angle 0.0
        set canvasTreeNode {}
        set frameLabel {}
        set workAreaJTreeJPanel {}
        set grid {}
    }
    method initFields_CanvasJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset guiLog [::GuiLog::getInstance]
        my jset gameInputStrings [::GameInputStrings::getInstance]
        my jset selectedTool {}
        
        
        my jset angle 0.0
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_CanvasJPanel
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs workAreaJTreeJPanel dimension x y
                lappend jctorCalls [list jctor_CanvasJPanel_1 {*}$jctorArgs]
                next 
                my initFields_CanvasJPanel
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs workAreaJTreeJPanel dimension canvasDom
                lappend jctorCalls [list jctor_CanvasJPanel_2 {*}$jctorArgs]
                next 
                my initFields_CanvasJPanel
                break
            }
            ::error "No matching CanvasJPanel constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CanvasJPanel_1 {workAreaJTreeJPanel dimension x y} {
        my jset grid [::Grid new]
        try {
            my jset workAreaJTreeJPanel $workAreaJTreeJPanel
            my initComponents
            my initMyComponents
            my setSize $dimension
            my setCanvasSize $x $y
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_GRAPHICSCREATION]]} {
                [my jget guiLog] put "Constructor Error" [self] "contructor" $e
            }
        }
    }
    
    method jctor_CanvasJPanel_2 {workAreaJTreeJPanel dimension canvasDom} {
        my jset grid [::Grid new [$canvasDom getGrid]]
        try {
            my jset workAreaJTreeJPanel $workAreaJTreeJPanel
            my initComponents
            my initMyComponents
            my setSize $dimension
            my setCanvasSize [[$canvasDom getDimension] getWidth] [[$canvasDom getDimension] getHeight]
            my jset graphicItemHashMap [$canvasDom getGraphicItemHashMap]
            set graphicItemArray [[[my jget graphicItemHashMap] keySet] toArray]
            set size [$graphicItemArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set graphicItemTreeNode [$graphicItemArray get $index]
                [my jget canvasTreeNode] add $graphicItemTreeNode
            }
            my repaint
            my setAngle [$canvasDom getAngle]
            [my jget workAreaJTreeJPanel] updateTree
            [my jget workAreaJTreeJPanel] expand
            [my jget workAreaJTreeJPanel] repaint
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_GRAPHICSCREATION]]} {
                [my jget guiLog] put "Constructor Error" [self] "contructor" $e
            }
        }
    }
    

    method initMyComponents {} {
        my variable frameLabel
        my jset frameLabel [::CanvasTreeLabel new [string cat "FrameLabel" [jstr [::CanvasJPanel::staticGet_frame]]]]
        my jset canvasTreeNode [::DefaultMutableTreeNode new $frameLabel]
        jstaticinc ::CanvasJPanel frame 1 true
        [my jget workAreaJTreeJPanel] add [my getTreeNode]
        my jset graphicItemHashMap [[::StdUtil::getInstance] createHashMap]
        [my jget grid] jset grid [[::PointFactory::getInstance] createXY 0 0]
        my setCanvasDimension [::IntegerDimension new 0 0]
        my jset selectedTool {}
        my addKeyListener [self]
        my addMouseListener [self]
        my addMouseMotionListener [self]
        ::MyGraphicItemEventService::addListener [self]
    }
    

    method getTreeNode {} {
        return [my jget canvasTreeNode]
    }
    

    method initComponents {} {
        my setLayout [::GridLayout new 1 1]
    }
    

    method setCanvasSize {x y} {
        my variable grid
        $grid jset isGridPossible true
        if {[expr {$x <= 0}]} {
            $grid jset isGridPossible false
            ::error [::GraphicsException new [string cat "X Size Error: " [jstr $x]] [self] "setWorkAreaSize"]
        }
        if {[expr {$y <= 0}]} {
            $grid jset isGridPossible false
            ::error [::GraphicsException new [string cat "Y Size Error: " [jstr $y]] [self] "setWorkAreaSize"]
        }
        if {[expr {$x > [my getWidth]}]} {
            $grid jset isGridPossible false
        }
        if {[expr {$y > [my getHeight]}]} {
            $grid jset isGridPossible false
        }
        my setCanvasDimension [::IntegerDimension new $x $y]
        $grid jset isChanged true
    }
    
    method setGrid {args} {
        if {[llength $args] == 1} {
            lassign $args point
        my setGrid [$point getX] [$point getY]
            return
        }
        if {[llength $args] == 2} {
            lassign $args xSize ySize
        my variable grid
        try {
            if {[expr {[expr {$xSize >= [jdiv [[my getCanvasDimension] getWidth] 2]}] || [expr {$xSize < 1}]}]} {
                ::error [::GraphicsException new [string cat [string cat [string cat "X Size Error: " [jstr $xSize]] " WorkArea X: "] [jstr [[my getCanvasDimension] getWidth]]] [self] "setGrid"]
            }
            if {[expr {[expr {$ySize >= [jdiv [[my getCanvasDimension] getHeight] 2]}] || [expr {$ySize < 1}]}]} {
                ::error [::GraphicsException new [string cat [string cat [string cat "Y Size Error" [jstr $ySize]] " WorkArea Y: "] [jstr [[my getCanvasDimension] getHeight]]] [self] "setGrid"]
            }
            $grid jset grid [[::PointFactory::getInstance] createXY $xSize $ySize]
            $grid jset isChanged true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method setDefaultGrid {} {
        set xPixelsPerWorkAreaPixel [expr {[my getWidth] / [[my getCanvasDimension] getWidth]}]
        set yPixelsPerWorkAreaPixel [expr {[my getHeight] / [[my getCanvasDimension] getHeight]}]
        my setGrid 1 1
        [my jget grid] jset isChanged true
    }
    

    method getAngle {} {
        return [my jget angle]
    }
    

    method setAngle {angle} {
        my jset angle $angle
    }
    

    method addAngle {angle} {
        my setAngle [expr {[my jget angle] + $angle}]
    }
    

    method explodeAll {} {
        my variable workAreaJTreeJPanel
        set newPoints [::BasicArrayListD new]
        set graphicItemArray [[[my getGraphicItemHashMap] keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set graphicItemNode [$graphicItemArray get $index]
            set graphicItem [[my getGraphicItemHashMap] get $graphicItemNode]
            if {[expr {[$graphicItem getName] eq [::LinesGraphicItem::getStaticName]}]} {
                while {[expr {[[$graphicItem getPointsInterface] getSize] > 2}]} {
                    set newGraphicItem [[[::GraphicItemFactory::getInstance] getInstance [$graphicItem getName]] getInstance [self]]
                    set pointOne [::GPoint::getInstance [$graphicItem removePoint]]
                    set pointTwo [::GPoint::getInstance [$graphicItem removePoint]]
                    if {[expr {[expr {$pointOne ne {}}] && [expr {$pointTwo ne {}}]}]} {
                        $newGraphicItem addPoint $pointOne
                        $newGraphicItem addPoint $pointTwo
                    }
                    $newPoints add $newGraphicItem
                }
            }
        }
        set size2 [$newPoints size]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            set newGraphicItem [$newPoints get $index]
            [my jget canvasTreeNode] add [$newGraphicItem getTreeNode]
            [my getGraphicItemHashMap] put [$newGraphicItem getTreeNode] $newGraphicItem
        }
        $workAreaJTreeJPanel updateTree
        $workAreaJTreeJPanel expand
        $workAreaJTreeJPanel repaint
    }
    

    method explode {howMuch explosionType} {
        set graphicItemArray [[[my getGraphicItemHashMap] keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [[my getGraphicItemHashMap] get [$graphicItemArray get $index]]
            set basicArrayList [[::VectorExplosionGenerator::getInstance] createList [[$item getPointsInterface] getPoints] $howMuch [[::VectorExplosionGenerator::getInstance] jget RANDOM]]
            set newPoints [::Points new]
            $newPoints addPoints $basicArrayList
            $item setPointsInterface $newPoints
            set angleDelta [[::RandomRotationFactory::getInstance] getNextRandomAngle $howMuch]
            $item setAngle $angleDelta
        }
        my repaint
    }
    

    method mirror {} {
        set width [[my getCanvasDimension] getWidth]
        set graphicItemArray [[[my getGraphicItemHashMap] keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [[my getGraphicItemHashMap] get [$graphicItemArray get $index]]
            set basicArrayList [[::VectorMirrorGenerator::getInstance] getInstance [[$item getPointsInterface] getPoints] $width]
            set newPoints [::Points new]
            $newPoints addPoints $basicArrayList
            $item setPointsInterface $newPoints
        }
        my repaint
    }
    

    method center {} {
        [::VectorCenterGenerator new] transform [my getGraphicItemHashMap]
        my repaint
    }
    

    method setNewTool {} {
        my variable selectedTool
        try {
            [::StatusFactory::getInstance] setStatus "Tool Selected"
            my jset selectedTool [[[::ToolFactory::getInstance] getSelectedToolFactory] getInstance [self]]
            set newNode [$selectedTool getTreeNode]
            [my getGraphicItemHashMap] put $newNode $selectedTool
            [my jget canvasTreeNode] add $newNode
            if {[expr {[my getSelectedTool] eq {}}]} {
                ::error [::GraphicsException new "No Tool Selected" [self] "setSelectedTool"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
    

    method duplicateGraphicItem {graphicItem} {
        set graphicItemClone [$graphicItem duplicate]
        [my getGraphicItemHashMap] put [$graphicItemClone getTreeNode] $graphicItemClone
        [my jget canvasTreeNode] add [$graphicItemClone getTreeNode]
    }
    

    method duplicateGraphicItemHashMap {hashMap} {
        set mutableTreeNodeArray [[$hashMap keySet] toArray]
        set size [$mutableTreeNodeArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set treeNode [$mutableTreeNodeArray get $index]
            set graphicItem [$hashMap get $treeNode]
            my duplicateGraphicItem $graphicItem
        }
    }
    

    method getGraphicItemHashMap {} {
        return [my jget graphicItemHashMap]
    }
    

    method getXPixelsPerWorkAreaPixel {} {
        set x [expr {[expr {[[[my getGrid] jget grid] getX] * [expr {[my getWidth] - 10}]}] / [[my getCanvasDimension] getWidth]}]
        if {[expr {[[my getGrid] getZoom] == 1}]} {
            return 1
        } else {
            return $x
        }
    }
    

    method getYPixelsPerWorkAreaPixel {} {
        set y [expr {[expr {[[[my getGrid] jget grid] getY] * [expr {[my getHeight] - 10}]}] / [[my getCanvasDimension] getHeight]}]
        if {[expr {[[my getGrid] getZoom] == 1}]} {
            return 1
        } else {
            return $y
        }
    }
    

    method getSelectedTool {} {
        return [my jget selectedTool]
    }
    

    method drawItems {graphics} {
        set angleDouble [my jget angle]
        set graphicItemArray [[[my getGraphicItemHashMap] keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [[my getGraphicItemHashMap] get [$graphicItemArray get $index]]
            $item paint $graphics $angleDouble [my getCanvasDimension] [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        }
    }
    

    method drawGrid {graphics} {
        set xAdjust [expr {[expr {[my getWidth] % [my getXPixelsPerWorkAreaPixel]}] / 2}]
        set yAdjust [expr {[expr {[my getHeight] % [my getYPixelsPerWorkAreaPixel]}] / 2}]
        set xLeft $xAdjust
        set yUpper $yAdjust
        set xRight [expr {[my getWidth] - $xAdjust}]
        set yLower [expr {[my getHeight] - $yAdjust}]
        $graphics setColor [::CanvasJPanel::staticGet_gridColor]
        for {set value $yAdjust} {[expr {$value <= [expr {[my getHeight] - $yAdjust}]}]} {set value [jint [expr {$value + [my getYPixelsPerWorkAreaPixel]}]]} {
            $graphics drawLine $xLeft $value $xRight $value
        }
        for {set value $xAdjust} {[expr {$value <= [expr {[my getWidth] - $xAdjust}]}]} {set value [jint [expr {$value + [my getYPixelsPerWorkAreaPixel]}]]} {
            $graphics drawLine $value $yUpper $value $yLower
        }
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        try {
            if {[[my getGrid] jget isChanged]} {
                $graphics setColor [::CanvasJPanel::staticGet_backgroundColor]
                $graphics fillRect 0 0 [my getWidth] [my getHeight]
                if {[expr {[expr {[expr {[[my getGrid] getZoom] > 2}] && [[my getGrid] jget isGridOn]}] && [[my getGrid] jget isGridPossible]}]} {
                    my setDefaultGrid
                    my drawGrid $graphics
                }
                my drawItems $graphics
                $graphics drawString [jstr [my getAngle]] [expr {[my getWidth] - 75}] [expr {[my getHeight] - 15}]
                [my jget grid] jset isChanged false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
            return
        }
        return [next {*}$args]
    }
    
    method repaint {args} {
        if {[llength $args] == 0} {
        my variable grid
        if {[expr {$grid ne {}}]} {
            $grid jset isChanged true
        }
        my [jsupermethod [self class] repaint]
            return
        }
        return [next {*}$args]
    }
    
    method toDom {args} {
        if {[llength $args] == 0} {
        return [[::CanvasDom new [self]] toDom]
            return
        }
        return [next {*}$args]
    }
    

    method changed {} {
        [my jget grid] jset isChanged true
    }
    
    method mouseClicked {args} {
        if {[llength $args] == 1} {
            lassign $args mouseEvent
        my variable workAreaJTreeJPanel
        [::StatusFactory::getInstance] setStatusNoLog [string cat [[::MouseStrings::getInstance] jget MOUSE_CLICKED_LABEL] [jstr [my logMouseEvent $mouseEvent]]]
        if {[expr {[expr {[my getSelectedTool] ne {}}] && [[my getSelectedTool] isActive]}]} {
            set graphicItem [my getSelectedTool]
            $graphicItem mouseClicked $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        } else {
            my setNewTool
            set graphicItem [my getSelectedTool]
            if {[expr {$graphicItem ne {}}]} {
                $graphicItem mouseClicked $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
            }
        }
        [my jget grid] jset isChanged true
        my repaint
        $workAreaJTreeJPanel updateTree
        $workAreaJTreeJPanel expand
        $workAreaJTreeJPanel repaint
            return
        }
        return [next {*}$args]
    }
    

    method mouseEntered {mouseEvent} {
        [::StatusFactory::getInstance] setStatusNoLog [my logMouseEvent $mouseEvent]
    }
    

    method mouseExited {mouseEvent} {
        [::StatusFactory::getInstance] setStatusNoLog [my logMouseEvent $mouseEvent]
    }
    
    method mousePressed {args} {
        if {[llength $args] == 1} {
            lassign $args mouseEvent
        [::StatusFactory::getInstance] setStatusNoLog [string cat [[::MouseStrings::getInstance] jget MOUSE_PRESSED_LABEL] [jstr [my logMouseEvent $mouseEvent]]]
        if {[expr {[my getSelectedTool] ne {}}]} {
            set graphicItem [my getSelectedTool]
            $graphicItem mousePressed $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        }
        my requestFocus
        [my jget grid] jset isChanged true
        my repaint
            return
        }
        return [next {*}$args]
    }
    
    method mouseReleased {args} {
        if {[llength $args] == 1} {
            lassign $args mouseEvent
        [::StatusFactory::getInstance] setStatusNoLog [string cat [[::MouseStrings::getInstance] jget MOUSE_RELEASED_LABEL] [jstr [my logMouseEvent $mouseEvent]]]
        set graphicItem [my getSelectedTool]
        if {[expr {$graphicItem ne {}}]} {
            $graphicItem mouseReleased $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        }
        my requestFocus
        [my jget grid] jset isChanged true
        my repaint
            return
        }
        return [next {*}$args]
    }
    
    method mouseDragged {args} {
        if {[llength $args] == 1} {
            lassign $args mouseEvent
        [::StatusFactory::getInstance] setStatusNoLog [string cat [[::MouseStrings::getInstance] jget MOUSE_DRAGGED_LABEL] [jstr [my logMouseEvent $mouseEvent]]]
        set graphicItem [my getSelectedTool]
        if {[expr {$graphicItem ne {}}]} {
            $graphicItem mouseDragged $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        }
        my requestFocus
        [my jget grid] jset isChanged true
        my repaint
            return
        }
        return [next {*}$args]
    }
    
    method mouseMoved {args} {
        if {[llength $args] == 1} {
            lassign $args mouseEvent
        [::StatusFactory::getInstance] setStatusNoLog [string cat [[::MouseStrings::getInstance] jget MOUSE_MOVED_LABEL] [jstr [my logMouseEvent $mouseEvent]]]
        if {[expr {[expr {[my getSelectedTool] ne {}}] && [[my getSelectedTool] isActive]}]} {
            set graphicItem [my getSelectedTool]
            $graphicItem mouseMoved $mouseEvent [my getXPixelsPerWorkAreaPixel] [my getYPixelsPerWorkAreaPixel]
        }
        my requestFocus
        [my jget grid] jset isChanged true
        my repaint
            return
        }
        return [next {*}$args]
    }
    

    method logMouseEvent {mouseEvent} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[::PositionStrings::getInstance] jget X_LABEL]
        $stringBuffer appendint [jdiv [$mouseEvent getX] [my getXPixelsPerWorkAreaPixel]]
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append [[::PositionStrings::getInstance] jget Y_LABEL]
        $stringBuffer appendint [jdiv [$mouseEvent getY] [my getYPixelsPerWorkAreaPixel]]
        return [jstr $stringBuffer]
    }
    

    method keyPressed {keyEvent} {
        my variable graphicItemHashMap
        [::StatusFactory::getInstance] setStatus "Key Pressed"
        try {
            set graphicItemArray [[$graphicItemHashMap keySet] toArray]
            set size [$graphicItemArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set graphicItemInterface [$graphicItemHashMap get [$graphicItemArray get $index]]
                set keyCode [$keyEvent getKeyCode]
                if {[$graphicItemInterface isActive]} {
                    if {[expr {$keyCode == [$keyEvent jget VK_UP]}]} {
                        $graphicItemInterface translate 0 [expr {-1}]
                    } elseif {[expr {$keyCode == [$keyEvent jget VK_DOWN]}]} {
                        $graphicItemInterface translate 0 1
                    } elseif {[expr {$keyCode == [$keyEvent jget VK_LEFT]}]} {
                        $graphicItemInterface translate [expr {-1}] 0
                    } elseif {[expr {$keyCode == [$keyEvent jget VK_RIGHT]}]} {
                        $graphicItemInterface translate 1 0
                    }
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [[my jget gameInputStrings] jget KEY_PRESSED] $e
        }
        if {[expr {[expr {[my getSelectedTool] ne {}}] && [[my getSelectedTool] isActive]}]} {
            [::StatusFactory::getInstance] setStatus "Key Pressed for Tool"
            set graphicItem [my getSelectedTool]
            $graphicItem keyPressed $keyEvent
        } else {
            my setNewTool
        }
        [my jget grid] jset isChanged true
        my repaint
    }
    

    method keyReleased {keyEvent} {
    }
    

    method keyTyped {keyEvent} {
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args evt
        my variable workAreaJTreeJPanel
        [my getGraphicItemHashMap] remove [$evt getTreeNode]
        $workAreaJTreeJPanel updateTree
        $workAreaJTreeJPanel expand
        $workAreaJTreeJPanel repaint
            return
        }
        return [next {*}$args]
    }
    
    method deselect {args} {
        if {[llength $args] == 1} {
            lassign $args evt
        set graphicItemInterface [[my getGraphicItemHashMap] get [$evt getTreeNode]]
        if {[expr {$graphicItemInterface ne {}}]} {
            $graphicItemInterface setColor [::Color::staticGet_WHITE]
            $graphicItemInterface deactivate
            [my jget workAreaJTreeJPanel] repaint
        }
            return
        }
        return [next {*}$args]
    }
    

    method highlight {evt} {
        set graphicItemInterface [[my getGraphicItemHashMap] get [$evt getTreeNode]]
        if {[expr {$graphicItemInterface ne {}}]} {
            $graphicItemInterface setColor [::Color::staticGet_YELLOW]
            $graphicItemInterface activate
            [my jget workAreaJTreeJPanel] repaint
        }
    }
    
    method duplicate {args} {
        if {[llength $args] == 0} {
        my variable workAreaJTreeJPanel
        set newCanvasJPanel [::CanvasJPanel new $workAreaJTreeJPanel [my getSize] [[my getCanvasDimension] getWidth] [[my getCanvasDimension] getHeight]]
        $newCanvasJPanel setGrid [[my getGrid] getGrid]
        $newCanvasJPanel setAngle [my getAngle]
        $newCanvasJPanel duplicateGraphicItemHashMap [my getGraphicItemHashMap]
        $workAreaJTreeJPanel updateTree
        $workAreaJTreeJPanel expand
        $workAreaJTreeJPanel repaint
        return $newCanvasJPanel
            return
        }
        if {[llength $args] == 1} {
            lassign $args event
        my variable workAreaJTreeJPanel
        set treeNode [$event getTreeNode]
        set graphicItem [[my getGraphicItemHashMap] get $treeNode]
        if {[expr {$graphicItem ne {}}]} {
            my duplicateGraphicItem $graphicItem
            $workAreaJTreeJPanel updateTree
            $workAreaJTreeJPanel expand
            $workAreaJTreeJPanel repaint
        }
            return
        }
        return [next {*}$args]
    }
    
    
    method rotate {args} {
        if {[llength $args] == 1} {
            lassign $args event
        set treeNode [$event getTreeNode]
        set graphicItem [[my getGraphicItemHashMap] get $treeNode]
        if {[expr {$graphicItem ne {}}]} {
            $graphicItem addAngle [$event getAngle]
        }
            return
        }
        return [next {*}$args]
    }
    

    method getCanvasDimension {} {
        return [my jget canvasDimension]
    }
    

    method setCanvasDimension {canvasDimension} {
        my jset canvasDimension $canvasDimension
    }
    

    method getGrid {} {
        return [my jget grid]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel} ::CanvasJPanel {::MouseListener ::MouseMotionListener ::KeyListener ::MyGraphicItemEventListener}

namespace eval ::CanvasJPanel {
    variable frameValue {}
    variable frameSet 0
    proc staticGet_frame {} {
        variable frameValue
        variable frameSet
        if {!$frameSet} {
            set frameSet 1
            set frameValue 0
        }
        return $frameValue
    }
    proc staticSet_frame {value} {
        variable frameValue
        variable frameSet
        set frameSet 1
        set frameValue $value
    }
    variable gridColorValue {}
    variable gridColorSet 0
    proc staticGet_gridColor {} {
        variable gridColorValue
        variable gridColorSet
        if {!$gridColorSet} {
            set gridColorSet 1
            set gridColorValue [::Color new [junbox [[::BasicColorFactory::getInstance] jget WHITE] intValue]]
        }
        return $gridColorValue
    }
    proc staticSet_gridColor {value} {
        variable gridColorValue
        variable gridColorSet
        set gridColorSet 1
        set gridColorValue $value
    }
    variable backgroundColorValue {}
    variable backgroundColorSet 0
    proc staticGet_backgroundColor {} {
        variable backgroundColorValue
        variable backgroundColorSet
        if {!$backgroundColorSet} {
            set backgroundColorSet 1
            set backgroundColorValue [::Color new [junbox [[::BasicColorFactory::getInstance] jget CLEAR_COLOR] intValue]]
        }
        return $backgroundColorValue
    }
    proc staticSet_backgroundColor {value} {
        variable backgroundColorValue
        variable backgroundColorSet
        set backgroundColorSet 1
        set backgroundColorValue $value
    }
}


