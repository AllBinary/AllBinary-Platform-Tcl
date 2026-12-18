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
# package org.allbinary.graphics.j2me.workarea
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::KeyAdapter}

if {[info object isa class ::WorkAreaJPanel]} {
    oo::define ::WorkAreaJPanel superclass ::JPanel
} else {
oo::class create ::WorkAreaJPanel {
    superclass ::JPanel
}
}

oo::define ::WorkAreaJPanel {
    method initDefaults_WorkAreaJPanel {} {
        my variable logUtil canvasJPanelList canvasHolderJPanel name selectedFrame propertiesJPanel workAreaJTreeJPanel isPlaying innerJPanel
        set logUtil {}
        set canvasJPanelList {}
        set canvasHolderJPanel {}
        set name {}
        set selectedFrame 0
        set propertiesJPanel {}
        set workAreaJTreeJPanel {}
        set isPlaying false
        set innerJPanel {}
    }
    method initFields_WorkAreaJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        my jset isPlaying false
        
        return
    }
    
    constructor {args} {
        my initDefaults_WorkAreaJPanel
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs name dimension x y
                lappend jctorCalls [list jctor_WorkAreaJPanel_1 {*}$jctorArgs]
                next 
                my initFields_WorkAreaJPanel
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs workAreaDom dimension
                lappend jctorCalls [list jctor_WorkAreaJPanel_2 {*}$jctorArgs]
                next 
                my initFields_WorkAreaJPanel
                break
            }
            ::error "No matching WorkAreaJPanel constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_WorkAreaJPanel_1 {name dimension x y} {
        try {
            my initComponents
            my jset name $name
            my initMyComponents $dimension
            my jset workAreaJTreeJPanel [::WorkAreaJTreeJPanel new [my jget name]]
            set canvasJPanel [::CanvasJPanel new [my jget workAreaJTreeJPanel] [my getSize] $x $y]
            [my jget canvasJPanelList] add $canvasJPanel
            my jset selectedFrame 0
            [my jget propertiesJPanel] set [my jget workAreaJTreeJPanel]
            [my jget canvasHolderJPanel] add $canvasJPanel
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    
    method jctor_WorkAreaJPanel_2 {workAreaDom dimension} {
        try {
            my initComponents
            my jset name [$workAreaDom getName]
            my initMyComponents $dimension
            set canvasNodeList [$workAreaDom getCanvasNodes]
            set numberOfFrames [$canvasNodeList size]
            for {set index 0} {[expr {$index < $numberOfFrames}]} {jpostincr index 1} {
                set node [$canvasNodeList get $index]
                set canvasJPanel [::CanvasJPanel new [my jget workAreaJTreeJPanel] [my getSize] [::CanvasDom new $node]]
                [my jget canvasJPanelList] add $canvasJPanel
            }
            my jset selectedFrame 0
            [my jget canvasHolderJPanel] add [my getCurrentFrame]
            [my jget propertiesJPanel] set [my jget workAreaJTreeJPanel]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_LOADINGERROR]]} {
                [my jget logUtil] put "Constructor Error" [self] "WorkAreaJPanel" $e
            }
            ::error $e
        }
    }
    
    method initMyComponents {args} {
        if {[llength $args] == 1} {
            lassign $args dimension
        my variable canvasHolderJPanel propertiesJPanel innerJPanel
        my jset workAreaJTreeJPanel [::WorkAreaJTreeJPanel new [my jget name]]
        my jset canvasHolderJPanel [::JPanel new]
        $canvasHolderJPanel setSize $dimension
        $canvasHolderJPanel setLayout [::GridLayout new 1 1]
        my setSize $dimension
        my jset canvasJPanelList [::LinkedList new]
        set gridBagLayout [::GridBagLayout new]
        set gridBagConstraints [::GridBagConstraints new]
        $innerJPanel setLayout $gridBagLayout
        $gridBagConstraints jset gridx 0
        $gridBagConstraints jset gridy 0
        $gridBagConstraints jset gridwidth 1
        $gridBagConstraints jset fill [::GridBagConstraints::staticGet_BOTH]
        $gridBagConstraints jset weightx .05
        $gridBagConstraints jset weighty .05
        set toolJPanel [::ToolJPanel new]
        $gridBagLayout setConstraints $toolJPanel $gridBagConstraints
        $innerJPanel add $toolJPanel
        set gridBagConstraints [::GridBagConstraints new]
        $gridBagConstraints jset gridx 1
        $gridBagConstraints jset gridy 0
        $gridBagConstraints jset gridwidth 6
        $gridBagConstraints jset fill [::GridBagConstraints::staticGet_BOTH]
        $gridBagConstraints jset weightx 1
        $gridBagConstraints jset weighty 1
        $gridBagLayout setConstraints $canvasHolderJPanel $gridBagConstraints
        $innerJPanel add $canvasHolderJPanel
        set gridBagConstraints [::GridBagConstraints new]
        $gridBagConstraints jset gridx 8
        $gridBagConstraints jset gridy 0
        $gridBagConstraints jset gridwidth [::GridBagConstraints::staticGet_REMAINDER]
        $gridBagConstraints jset fill [::GridBagConstraints::staticGet_BOTH]
        $gridBagConstraints jset weightx .1
        $gridBagConstraints jset weighty .1
        my jset propertiesJPanel [::PropertiesJPanel new]
        $gridBagLayout setConstraints $propertiesJPanel $gridBagConstraints
        $innerJPanel add $propertiesJPanel
        ::MyCanvasEventService::addListener [self]
            return
        }
        return [next {*}$args]
    }
    

    method getCanvasHashMap {} {
        my variable canvasJPanelList
        set canvasJPanelHashMap [[::StdUtil::getInstance] createHashMap]
        set size [$canvasJPanelList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set canvasJPanel [$canvasJPanelList get $index]
            $canvasJPanelHashMap put [$canvasJPanel getTreeNode] $index
        }
        return $canvasJPanelHashMap
    }
    

    method play {} {
        my jset isPlaying true
    }
    
    method stop {args} {
        if {[llength $args] == 0} {
        my jset isPlaying false
            return
        }
        return [next {*}$args]
    }
    

    method isPlaying {} {
        return [my jget isPlaying]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method disableCanvas {} {
        [my jget canvasHolderJPanel] removeAll
    }
    

    method enableCanvas {} {
        [my jget canvasHolderJPanel] add [my getCurrentFrame]
    }
    
    method deselect {args} {
        if {[llength $args] == 0} {
        my [jsupermethod [self class] setVisible] false
            return
        }
        return [next {*}$args]
    }
    
    method select {args} {
        if {[llength $args] == 0} {
        my variable canvasHolderJPanel
        my [jsupermethod [self class] setVisible] true
        if {[expr {[$canvasHolderJPanel getComponentCount] == 1}]} {
            set component [$canvasHolderJPanel getComponent 0]
            if {[expr {$component ne {}}]} {
                $component repaint
            }
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {INT}]} {
            lassign $args index
        my variable canvasJPanelList canvasHolderJPanel
        if {[expr {$index < [$canvasJPanelList size]}]} {
            set canvasJPanel [$canvasJPanelList get $index]
            if {[expr {$canvasJPanel ne {}}]} {
                $canvasHolderJPanel removeAll
                $canvasHolderJPanel add $canvasJPanel
                my jset selectedFrame $index
                $canvasJPanel changed
                $canvasHolderJPanel repaint
                $canvasJPanel repaint
            }
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {MutableTreeNode}]} {
            lassign $args treeNode
        set canvasJPanelHashMap [my getCanvasHashMap]
        set frameInteger [$canvasJPanelHashMap get $treeNode]
        if {[expr {$frameInteger ne {}}]} {
            my select [junbox $frameInteger intValue]
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {MyCanvasEvent}]} {
            lassign $args evt
        my select [$evt getTreeNode]
        [::StatusFactory::getInstance] setStatus "Frame Selected"
            return
        }
        return [next {*}$args]
    }
    

    method changeZoom {factor} {
        my variable canvasJPanelList
        set size [$canvasJPanelList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set canvasJPanel [$canvasJPanelList get $index]
            [$canvasJPanel getGrid] setZoom [jint [expr {[[$canvasJPanel getGrid] getZoom] + $factor}]]
        }
    }
    

    method getCurrentFrame {} {
        return [[my jget canvasJPanelList] get [my jget selectedFrame]]
    }
    

    method initDuplicate {newCanvasJPanel} {
        my variable canvasJPanelList
        if {[expr {$newCanvasJPanel ne {}}]} {
            $canvasJPanelList add $newCanvasJPanel
            my select [jint [expr {[$canvasJPanelList size] - 1}]]
        }
    }
    
    method duplicate {args} {
        if {[llength $args] == 1 && [joverload $args {MutableTreeNode}]} {
            lassign $args treeNode
        set canvasJPanelHashMap [my getCanvasHashMap]
        if {[$canvasJPanelHashMap containsKey $treeNode]} {
            set frameInteger [$canvasJPanelHashMap get $treeNode]
            set canvasJPanel [[my jget canvasJPanelList] get [junbox $frameInteger intValue]]
            my initDuplicate [$canvasJPanel duplicate]
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {MyCanvasEvent}]} {
            lassign $args evt
        my duplicate [$evt getTreeNode]
            return
        }
        return [next {*}$args]
    }
    

    method autoRotate {increments totalAngle} {
        set incrementAngle [jdiv $totalAngle $increments]
        for {set index 1} {[expr {$index < $increments}]} {jpostincr index 1} {
            set canvasJPanel [my getCurrentFrame]
            set newCanvasJPanel [$canvasJPanel duplicate]
            $newCanvasJPanel setAngle [jint [expr {$incrementAngle * $index}]]
            my initDuplicate $newCanvasJPanel
        }
    }
    

    method explodeAll {} {
        set canvasJPanel [my getCurrentFrame]
        $canvasJPanel explodeAll
    }
    
    method autoExplode {args} {
        if {[llength $args] == 2} {
            lassign $args numberOfFrames explodeType
        for {set index 1} {[expr {$index < $numberOfFrames}]} {jpostincr index 1} {
            set canvasJPanel [my getCurrentFrame]
            set newCanvasJPanel [$canvasJPanel duplicate]
            $newCanvasJPanel explode [jint [expr {$index + 1}]] $explodeType
            my initDuplicate $newCanvasJPanel
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args evt
        my autoExplode 10 0
            return
        }
        return [next {*}$args]
    }
    

    method autoMirror {} {
        set canvasJPanel [my getCurrentFrame]
        set newCanvasJPanel [$canvasJPanel duplicate]
        $newCanvasJPanel mirror
        my initDuplicate $newCanvasJPanel
    }
    
    
    
    

    method toDocument {} {
        my variable canvasJPanelList
        ::WorkAreaJPanel::staticSet_document [[::DomHelper::getInstance] createDocument]
        set workAreaNode [[::WorkAreaJPanel::staticGet_document] createElement [::WorkAreaDom::staticGet_WORKAREA]]
        set nameNode [[::WorkAreaJPanel::staticGet_document] createElement [::WorkAreaDom::staticGet_NAME]]
        set nameTextNode [[::WorkAreaJPanel::staticGet_document] createTextNode [my jget name]]
        $nameNode appendChild $nameTextNode
        set framesNode [[::WorkAreaJPanel::staticGet_document] createElement [::WorkAreaDom::staticGet_FRAMES]]
        set size [$canvasJPanelList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set canvasJPanel [$canvasJPanelList get $index]
            $framesNode appendChild [$canvasJPanel toDom]
        }
        $workAreaNode appendChild $nameNode
        $workAreaNode appendChild $framesNode
        [::WorkAreaJPanel::staticGet_document] appendChild $workAreaNode
        return [::WorkAreaJPanel::staticGet_document]
    }
    

    method initComponents {} {
        my variable innerJPanel
        my jset innerJPanel [::JPanel new]
        my setLayout [::GridLayout new 1 1]
        $innerJPanel addKeyListener [::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 new [self]]
        my add $innerJPanel
    }
    

    method innerJPanelKeyReleased {evt} {
        [::StatusFactory::getInstance] setStatus "Key Pressed1"
    }
    

    method innerJPanelKeyPressed {evt} {
        [::StatusFactory::getInstance] setStatus "Key Pressed2"
    }
    

    method innerJPanelKeyTyped {evt} {
        [::StatusFactory::getInstance] setStatus "Key Pressed3"
    }
    

    method keyPressed {keyEvent} {
        [my getCurrentFrame] keyPressed $keyEvent
    }
    

    method keyReleased {keyEvent} {
    }
    

    method keyTyped {keyEvent} {
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args evt
        set canvasJPanelHashMap [my getCanvasHashMap]
        if {[$canvasJPanelHashMap containsKey [$evt getTreeNode]]} {
            [my jget canvasHolderJPanel] removeAll
            set frameInt [$canvasJPanelHashMap get [$evt getTreeNode]]
            [my jget canvasJPanelList] remove [junbox $frameInt intValue]
            my select [junbox $frameInt intValue]
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    method rotate {args} {
        if {[llength $args] == 1} {
            lassign $args evt
        set canvasJPanelHashMap [my getCanvasHashMap]
        set treeNode [$evt getTreeNode]
        set frameInt [$canvasJPanelHashMap get [$evt getTreeNode]]
        set canvasJPanel [[my jget canvasJPanelList] get [junbox $frameInt intValue]]
        if {[expr {$canvasJPanel ne {}}]} {
            $canvasJPanel addAngle [$evt getAngle]
            my select [junbox $frameInt intValue]
        }
        [::StatusFactory::getInstance] setStatus "Canvas Rotated"
            return
        }
        return [next {*}$args]
    }
    
    method explode {args} {
        if {[llength $args] == 1} {
            lassign $args evt
        my explodeAll
            return
        }
        return [next {*}$args]
    }
    
    
    method center {args} {
        if {[llength $args] == 0} {
        set canvasJPanel [my getCurrentFrame]
        $canvasJPanel center
            return
        }
        if {[llength $args] == 1} {
            lassign $args evt
        my center
            return
        }
        return [next {*}$args]
    }
    
    

    method run {} {
        try {
            while {true} {
                if {[my isPlaying]} {
                    set size [[my jget canvasJPanelList] size]
                    for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                        if {[expr {![my isPlaying]}]} {
                            break
                        }
                        my select $index
                        ::Thread::sleep 100
                    }
                } else {
                    ::Thread::sleep 500
                }
                ::Thread::sleep 250
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJPanel} ::WorkAreaJPanel {::WorkAreaJPanelInterface ::MyCanvasEventListener ::EventListener ::Runnable}

namespace eval ::WorkAreaJPanel {
    variable documentValue {}
    variable documentSet 0
    proc staticGet_document {} {
        variable documentValue
        variable documentSet
        if {!$documentSet} {
            set documentSet 1
            set documentValue {}
        }
        return $documentValue
    }
    proc staticSet_document {value} {
        variable documentValue
        variable documentSet
        set documentSet 1
        set documentValue $value
    }
    proc getDocument {} {
        return [::WorkAreaJPanel::staticGet_document]
    }
}

if {[info object isa class ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1]} {
    oo::define ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 superclass ::KeyAdapter
} else {
oo::class create ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 {
    superclass ::KeyAdapter
}
}

oo::define ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 {
    method initDefaults_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        

        method keyTyped {evt} {
            [my jget jouter] innerJPanelKeyTyped $evt
        }
        

        method keyPressed {evt} {
            [my jget jouter] innerJPanelKeyPressed $evt
        }
        

        method keyReleased {evt} {
            [my jget jouter] innerJPanelKeyReleased $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1} ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1

namespace eval ::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 {
}


