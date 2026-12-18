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
# package org.allbinary.input.automation.actions.script.condition
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProfileActionScriptItem}

if {[info object isa class ::BasicProfileActionScriptCondition]} {
    oo::define ::BasicProfileActionScriptCondition superclass ::ProfileActionScriptItem
} else {
oo::class create ::BasicProfileActionScriptCondition {
    superclass ::ProfileActionScriptItem
}
}

oo::define ::BasicProfileActionScriptCondition {
    method initDefaults_BasicProfileActionScriptCondition {} {
        my variable logUtil profileActionProcessorInterfaceVector profileActionConditionInterfaceVector
        set logUtil {}
        set profileActionProcessorInterfaceVector {}
        set profileActionConditionInterfaceVector {}
    }
    method initFields_BasicProfileActionScriptCondition {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicProfileActionScriptCondition
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs label node
                lappend jctorCalls [list jctor_BasicProfileActionScriptCondition_1 {*}$jctorArgs]
                next $label $node
                my initFields_BasicProfileActionScriptCondition
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs label
                lappend jctorCalls [list jctor_BasicProfileActionScriptCondition_2 {*}$jctorArgs]
                next $label
                my initFields_BasicProfileActionScriptCondition
                break
            }
            ::error "No matching BasicProfileActionScriptCondition constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptCondition_1 {label node} {
        
        my init
        set nodeList [$node getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set actionItemNode [$nodeList item $index]
            if {[expr {[$actionItemNode getNodeType] == [::Node::staticGet_ELEMENT_NODE]}]} {
                if {[expr {[[$actionItemNode getNodeName] compareTo [::GenericProfileActionScriptConditionData::staticGet_NAME]] == 0}]} {
                    my addCondition [::ProfileActionScriptConditionFactory::getInstance $actionItemNode]
                } elseif {[expr {[[$actionItemNode getNodeName] compareTo [::GenericProfileActionScriptInputData::staticGet_NAME]] == 0}]} {
                    my addProcessor [::ProfileActionScriptInputFactory::getInstance $actionItemNode]
                } elseif {[expr {[[$actionItemNode getNodeName] compareTo [::GenericProfileActionScriptOutputData::staticGet_NAME]] == 0}]} {
                    my addProcessor [::ProfileActionScriptOutputFactory::getInstance $actionItemNode]
                }
            }
        }
    }
    

    method addProcessorNodes {node} {
        set nodeList [$node getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set processorActionItemNode [$nodeList item $index]
            if {[expr {[[$processorActionItemNode getNodeName] compareTo [::GenericProfileActionScriptInputData::staticGet_NAME]] == 0}]} {
                my addProcessor [::ProfileActionScriptInputFactory::getInstance $processorActionItemNode]
            } elseif {[expr {[[$processorActionItemNode getNodeName] compareTo [::GenericProfileActionScriptOutputData::staticGet_NAME]] == 0}]} {
                my addProcessor [::ProfileActionScriptOutputFactory::getInstance $processorActionItemNode]
            }
        }
    }
    
    method jctor_BasicProfileActionScriptCondition_2 {label} {
        
        my init
    }
    

    method init {} {
        my setProfileActionProcessorInterfaceVector [::BasicArrayListD new]
        my setProfileActionConditionInterfaceVector [::BasicArrayListD new]
        [my getJPopupMenu] add [my getConditionJPopupMenu]
        [my getJPopupMenu] add [my getInputJPopupMenu]
        [my getJPopupMenu] add [my getOutputJPopupMenu]
    }
    

    method getConditionJPopupMenu {} {
        set jMenu [::JMenu new [::ProfileActionScriptItem::staticGet_NEW_CONDITION]]
        set jMenuItemColorAt [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_COLOR_AT]]
        set jMenuItemAlways [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_ALWAYS]]
        set jMenuItemTimeInterval [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_TIME_INTERVAL]]
        $jMenuItemColorAt addActionListener [self]
        $jMenuItemAlways addActionListener [self]
        $jMenuItemTimeInterval addActionListener [self]
        $jMenu add $jMenuItemColorAt
        $jMenu add $jMenuItemAlways
        $jMenu add $jMenuItemTimeInterval
        return $jMenu
    }
    

    method getInputJPopupMenu {} {
        set jMenu [::JMenu new [::ProfileActionScriptItem::staticGet_NEW_INPUT]]
        set jMenuItemKey [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_KEY_INPUT]]
        set jMenuItemMouse [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_MOUSE_INPUT]]
        set jMenuItemJoystick [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_JOYSTICK_INPUT]]
        $jMenuItemKey addActionListener [self]
        $jMenuItemMouse addActionListener [self]
        $jMenuItemJoystick addActionListener [self]
        $jMenu add $jMenuItemKey
        $jMenu add $jMenuItemMouse
        $jMenu add $jMenuItemJoystick
        return $jMenu
    }
    

    method getOutputJPopupMenu {} {
        set jMenu [::JMenu new [::ProfileActionScriptItem::staticGet_NEW_OUTPUT]]
        set jMenuItemImage [::JMenuItem new [::ProfileActionScriptItem::staticGet_NEW_IMAGE_OUTPUT]]
        $jMenuItemImage addActionListener [self]
        $jMenu add $jMenuItemImage
        return $jMenu
    }
    

    method addProcessor {profileActionProcessorInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "addInput"
        [my getProfileActionProcessorInterfaceVector] add $profileActionProcessorInterface
        my add $profileActionProcessorInterface
    }
    

    method removeProcessor {profileActionProcessorInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "removeInput"
        [my getProfileActionProcessorInterfaceVector] remove $profileActionProcessorInterface
        my remove $profileActionProcessorInterface
    }
    

    method removeCondition {profileActionScriptNodeInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "removeCondition"
        [my getProfileActionConditionInterfaceVector] remove $profileActionScriptNodeInterface
        my remove $profileActionScriptNodeInterface
    }
    

    method addCondition {profileActionScriptNodeInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "addCondition"
        [my getProfileActionConditionInterfaceVector] add $profileActionScriptNodeInterface
        my add $profileActionScriptNodeInterface
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptConditionData::staticGet_NAME]]
        set profileActionConditionInterfaceVector [my getProfileActionConditionInterfaceVector]
        set size [$profileActionConditionInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set profileActionConditionInterface [$profileActionConditionInterfaceVector get $index]
            $node appendChild [$profileActionConditionInterface toXmlNode $document]
        }
        set profileActionProcessorInterfaceVector [my getProfileActionProcessorInterfaceVector]
        set size2 [$profileActionProcessorInterfaceVector size]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            set profileActionProcessorInterface [$profileActionProcessorInterfaceVector get $index]
            $node appendChild [$profileActionProcessorInterface toXmlNode $document]
        }
        return $node
    }
    

    method getProfileActionConditionInterfaceVector {} {
        return [my jget profileActionConditionInterfaceVector]
    }
    

    method setProfileActionConditionInterfaceVector {profileActionConditionInterfaceVector} {
        my jset profileActionConditionInterfaceVector $profileActionConditionInterfaceVector
    }
    

    method actionPerformed {actionEvent} {
        try {
            my [jsupermethod [self class] actionPerformed] $actionEvent
            if {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_DELETE]] == 0}]} {
                if {[jinstanceof [my getParent] ::ProfileActionScriptNodeInterface]} {
                    set profileActionScriptNodeInterface [my getParent]
                    $profileActionScriptNodeInterface removeCondition [self]
                    [[::JTreeInterfaceFactory::getInstance] getJTreeInterface] updateJTree
                }
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_COLOR_AT]] == 0}]} {
                my addCondition [::ColorAtActionScriptCondition new]
                my updateTree
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_ALWAYS]] == 0}]} {
                my addCondition [::AlwaysActionScriptCondition new]
                my updateTree
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_TIME_INTERVAL]] == 0}]} {
                my addCondition [::TimeIntervalActionScriptCondition new]
                my updateTree
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_KEY_INPUT]] == 0}]} {
                my addProcessor [::KeyboardActionScriptInput new]
                my updateTree
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_MOUSE_INPUT]] == 0}]} {
                my addProcessor [::MouseActionScriptInput new]
                my updateTree
            } elseif {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_NEW_IMAGE_OUTPUT]] == 0}]} {
                my addProcessor [::ImageActionScriptOutput new]
                my updateTree
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Error" [self] "actionPerformed" $e
        }
    }
    

    method getProfileActionProcessorInterfaceVector {} {
        return [my jget profileActionProcessorInterfaceVector]
    }
    

    method setProfileActionProcessorInterfaceVector {profileActionProcessorInterfaceVector} {
        my jset profileActionProcessorInterfaceVector $profileActionProcessorInterfaceVector
    }
    

    method updateTree {} {
        [[::JTreeInterfaceFactory::getInstance] getJTreeInterface] updateJTree
        set treePath [::TreePath new [self]]
        [[[::JTreeInterfaceFactory::getInstance] getJTreeInterface] getActionScriptJTree] expandPath $treePath
    }
    

    method shouldProcess {frame} {
        set profileActionConditionInterfaceVector [my getProfileActionConditionInterfaceVector]
        set size [$profileActionConditionInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set profileActionScriptConditionInterface [$profileActionConditionInterfaceVector get $index]
            if {[expr {![$profileActionScriptConditionInterface shouldProcess $frame]}]} {
                return false
            }
        }
        return true
    }
    

    method process {frame} {
        [my jget logUtil] putF [jstr [[[[::StringMaker new] append "Start - Processing "] appendint [[my getProfileActionProcessorInterfaceVector] size]] append " inputs"]] [self] [[my jget commonStrings] jget PROCESS]
        set profileActionProcessorInterfaceVector [my getProfileActionProcessorInterfaceVector]
        set size [$profileActionProcessorInterfaceVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set profileActionScriptProcessorInterface [$profileActionProcessorInterfaceVector get $index]
            $profileActionScriptProcessorInterface process $frame
        }
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition} ::BasicProfileActionScriptCondition {::ProfileActionScriptConditionInterface}

namespace eval ::BasicProfileActionScriptCondition {
}


