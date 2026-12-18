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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter}

if {[info object isa class ::WorkAreaJTreeJPanel]} {
    oo::define ::WorkAreaJTreeJPanel superclass ::JPanel
} else {
oo::class create ::WorkAreaJTreeJPanel {
    superclass ::JPanel
}
}

oo::define ::WorkAreaJTreeJPanel {
    method initDefaults_WorkAreaJTreeJPanel {} {
        my variable logUtil commonStrings rootTreeNode workAreaJTree highlightedBasicArrayList copyJMenuItem deleteJMenuItem itemJPopupMenu itemJScrollPane1 rotateJMenuItem workAreaPropertiesJPanel
        set logUtil {}
        set commonStrings {}
        set rootTreeNode {}
        set workAreaJTree {}
        set highlightedBasicArrayList {}
        set copyJMenuItem {}
        set deleteJMenuItem {}
        set itemJPopupMenu {}
        set itemJScrollPane1 {}
        set rotateJMenuItem {}
        set workAreaPropertiesJPanel {}
    }
    method initFields_WorkAreaJTreeJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {workAreaName} {
        my initDefaults_WorkAreaJTreeJPanel
        next
        my initFields_WorkAreaJTreeJPanel
        my initComponents
        my jset rootTreeNode [::DefaultMutableTreeNode new $workAreaName]
        [my jget workAreaPropertiesJPanel] removeAll
        my updateTree
        my jset highlightedBasicArrayList [::BasicArrayListD new]
    }
    

    method add {treeNode} {
        [my jget rootTreeNode] add $treeNode
    }
    

    method updateTree {} {
        my variable workAreaJTree workAreaPropertiesJPanel
        my jset workAreaJTree [::JTree new [my jget rootTreeNode]]
        $workAreaJTree addMouseListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 new [self]]
        $workAreaPropertiesJPanel removeAll
        $workAreaPropertiesJPanel add $workAreaJTree
    }
    
    method getNode {args} {
        if {[llength $args] == 1 && [joverload $args {array_ClassOrInterfaceType}]} {
            lassign $args treePathArray
        set basicArrayList [::BasicArrayListD new]
        if {[expr {$treePathArray ne {}}]} {
            for {set index 0} {[expr {$index < [$treePathArray length]}]} {jpostincr index 1} {
                $basicArrayList add [my getNode [$treePathArray get $index]]
            }
        }
        return $basicArrayList
            return
        }
        if {[llength $args] == 1 && [joverload $args {TreePath}]} {
            lassign $args treePath
        if {[expr {$treePath ne {}}]} {
            set obj [$treePath getPath]
            if {[expr {$obj ne {}}]} {
                set node [$obj get [jint [expr {[$obj length] - 1}]]]
                return $node
            }
        }
        return {}
            return
        }
        return [next {*}$args]
    }
    
    

    method deselectAll {} {
        my variable highlightedBasicArrayList
        set size [$highlightedBasicArrayList size]
        [my jget logUtil] putF [string cat "size: " [jstr $size]] [self] "deselectAll"
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set node [$highlightedBasicArrayList get $index]
            ::MyGraphicItemEventService::fire [::MyGraphicItemEvent new [::MyGraphicItemEventSource new [::MyGraphicItemEventService::staticGet_DESELECT] $node]]
        }
        $highlightedBasicArrayList clear
    }
    

    method selectGraphicItem {node} {
        [my jget highlightedBasicArrayList] add $node
        ::MyGraphicItemEventService::fire [::MyGraphicItemEvent new [::MyGraphicItemEventSource new [::MyGraphicItemEventService::staticGet_SELECT] $node]]
    }
    

    method removeGraphicItem {node} {
        ::MyGraphicItemEventService::fire [::MyGraphicItemEvent new [::MyGraphicItemEventSource new [::MyGraphicItemEventService::staticGet_DELETE] $node]]
    }
    

    method removeCanvas {node} {
        ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_DELETE] $node]]
    }
    

    method remove {treePath} {
        set node [my getNode $treePath]
        if {[expr {$node ne {}}]} {
            if {[jinstanceof [$node getUserObject] ::CanvasTreeLabel]} {
                my removeCanvas $node
            } else {
                my removeGraphicItem $node
            }
        }
        set parent [$node getParent]
        $parent remove $node
    }
    
    method copy {args} {
        if {[llength $args] == 0} {
        set treePath [[my jget workAreaJTree] getSelectionPath]
        my copy $treePath
        my updateTree
        my expand
        my repaint
            return
        }
        if {[llength $args] == 1} {
            lassign $args treePath
        set node [my getNode $treePath]
        if {[expr {$node ne {}}]} {
            if {[jinstanceof [$node getUserObject] ::CanvasTreeLabel]} {
                ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_DUPLICATE] $node]]
            } else {
                ::MyGraphicItemEventService::fire [::MyGraphicItemEvent new [::MyGraphicItemEventSource new [::MyGraphicItemEventService::staticGet_DUPLICATE] $node]]
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method rotate {treePath angle} {
        set node [my getNode $treePath]
        if {[expr {$node ne {}}]} {
            if {[jinstanceof [$node getUserObject] ::CanvasTreeLabel]} {
                ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_ROTATE] $angle $node]]
            } else {
                ::MyGraphicItemEventService::fire [::MyGraphicItemEvent new [::MyGraphicItemEventSource new [::MyGraphicItemEventService::staticGet_ROTATE] $angle $node]]
            }
        }
    }
    

    method getRootTreeNode {} {
        return [my jget rootTreeNode]
    }
    
    method expand {args} {
        if {[llength $args] == 0} {
        my variable workAreaJTree
        $workAreaJTree expandRow 0
        $workAreaJTree expandRow 1
            return
        }
        if {[llength $args] == 1} {
            lassign $args treePath
        [my jget workAreaJTree] expandPath $treePath
            return
        }
        return [next {*}$args]
    }
    
    

    method initComponents {} {
        my variable copyJMenuItem deleteJMenuItem itemJPopupMenu itemJScrollPane1 rotateJMenuItem workAreaPropertiesJPanel
        my jset itemJPopupMenu [::JPopupMenu new]
        my jset deleteJMenuItem [::JMenuItem new]
        my jset copyJMenuItem [::JMenuItem new]
        my jset rotateJMenuItem [::JMenuItem new]
        my jset itemJScrollPane1 [::JScrollPane new]
        my jset workAreaPropertiesJPanel [::JPanel new]
        $itemJPopupMenu addPopupMenuListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 new [self]]
        $deleteJMenuItem setText "Delete"
        $deleteJMenuItem addMouseListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 new [self]]
        $itemJPopupMenu add $deleteJMenuItem
        $copyJMenuItem setText "Copy"
        $copyJMenuItem addMouseListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 new [self]]
        $itemJPopupMenu add $copyJMenuItem
        $rotateJMenuItem setText "Rotate 45*"
        $rotateJMenuItem addMouseListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 new [self]]
        $itemJPopupMenu add $rotateJMenuItem
        my setLayout [::GridLayout new 1 1]
        $workAreaPropertiesJPanel addMouseListener [::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 new [self]]
        $workAreaPropertiesJPanel setLayout [::GridLayout new 1 0]
        $itemJScrollPane1 setViewportView $workAreaPropertiesJPanel
        my add $itemJScrollPane1
    }
    

    method rotateJMenuItemMousePressed {evt} {
        try {
            set treePath [[my jget workAreaJTree] getSelectionPath]
            my rotate $treePath 45
            my updateTree
            my expand
            my repaint
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "rotateJMenuItemMousePressed" $e
        }
    }
    

    method workAreaJTreeMousePressed {evt} {
        my variable itemJPopupMenu
        try {
            set selectedTreePathArray [[my jget workAreaJTree] getSelectionPaths]
            set list [my getNode $selectedTreePathArray]
            if {[expr {[$list size] > 0}]} {
                if {[expr {[expr {[$evt getModifiers] & [$evt jget BUTTON3_MASK]}] == [$evt jget BUTTON3_MASK]}]} {
                    for {set index 0} {[expr {$index < [$selectedTreePathArray length]}]} {jpostincr index 1} {
                        set defaultMutableTreeNode [$list get $index]
                        if {[jinstanceof [$defaultMutableTreeNode getUserObject] ::CanvasTreeLabel]} {
                            $itemJPopupMenu show [self] [$evt getX] [$evt getY]
                        } else {
                            $itemJPopupMenu show [self] [$evt getX] [$evt getY]
                        }
                    }
                }
                if {[expr {[expr {[$evt getModifiers] & [$evt jget BUTTON1_MASK]}] == [$evt jget BUTTON1_MASK]}]} {
                    my deselectAll
                    for {set index 0} {[expr {$index < [$selectedTreePathArray length]}]} {jpostincr index 1} {
                        set defaultMutableTreeNode [$list get $index]
                        if {[jinstanceof [$defaultMutableTreeNode getUserObject] ::CanvasTreeLabel]} {
                            ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_SELECT] $defaultMutableTreeNode]]
                        } else {
                            my selectGraphicItem $defaultMutableTreeNode
                        }
                    }
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "workAreaJTreeMousePressed" $e
        }
    }
    

    method itemJPopupMenuPopupMenuWillBecomeInvisible {evt} {
    }
    

    method itemJPopupMenuPopupMenuWillBecomeVisible {evt} {
    }
    

    method copyJMenuItemMousePressed {evt} {
        try {
            my copy
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "copyJMenuItemMousePressed" $e
        }
    }
    

    method deleteJMenuItemMousePressed {evt} {
        try {
            set selectedTreePathArray [[my jget workAreaJTree] getSelectionPaths]
            for {set index 0} {[expr {$index < [$selectedTreePathArray length]}]} {jpostincr index 1} {
                set treePath [$selectedTreePathArray get $index]
                my remove $treePath
                my updateTree
                my expand
                my repaint
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "deleteJMenuItemMousePressed" $e
        }
    }
    

    method workAreaPropertiesJPanelMousePressed {evt} {
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel} ::WorkAreaJTreeJPanel

namespace eval ::WorkAreaJTreeJPanel {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 superclass ::MouseAdapter
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 {
    superclass ::MouseAdapter
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] workAreaJTreeMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method popupMenuCanceled {evt} {
        }
        

        method popupMenuWillBecomeInvisible {evt} {
            [my jget jouter] itemJPopupMenuPopupMenuWillBecomeInvisible $evt
        }
        

        method popupMenuWillBecomeVisible {evt} {
            [my jget jouter] itemJPopupMenuPopupMenuWillBecomeVisible $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {::PopupMenuListener}

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 superclass ::MouseAdapter
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 {
    superclass ::MouseAdapter
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] deleteJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 superclass ::MouseAdapter
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 {
    superclass ::MouseAdapter
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] copyJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 superclass ::MouseAdapter
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 {
    superclass ::MouseAdapter
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] rotateJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5]} {
    oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 superclass ::MouseAdapter
} else {
oo::class create ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 {
    superclass ::MouseAdapter
}
}

oo::define ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 {
    method initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] workAreaPropertiesJPanelMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5} ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5

namespace eval ::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 {
}


