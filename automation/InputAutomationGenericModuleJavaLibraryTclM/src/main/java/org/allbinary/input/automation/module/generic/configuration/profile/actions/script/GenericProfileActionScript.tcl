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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DefaultMutableTreeNode}

if {[info object isa class ::GenericProfileActionScript]} {
    oo::define ::GenericProfileActionScript superclass ::DefaultMutableTreeNode
} else {
oo::class create ::GenericProfileActionScript {
    superclass ::DefaultMutableTreeNode
}
}

oo::define ::GenericProfileActionScript {
    method initDefaults_GenericProfileActionScript {} {
        my variable logUtil commonStrings genericProfileActionJPanel profileActionConditionInterfaceVector
        set logUtil {}
        set commonStrings {}
        set genericProfileActionJPanel {}
        set profileActionConditionInterfaceVector {}
    }
    method initFields_GenericProfileActionScript {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericProfileActionScript
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs genericProfileActionJPanel node
                lappend jctorCalls [list jctor_GenericProfileActionScript_1 {*}$jctorArgs]
                next [::GenericProfileActionScript::staticGet_NAME]
                my initFields_GenericProfileActionScript
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs genericProfileActionJPanel
                lappend jctorCalls [list jctor_GenericProfileActionScript_2 {*}$jctorArgs]
                next 
                my initFields_GenericProfileActionScript
                break
            }
            ::error "No matching GenericProfileActionScript constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericProfileActionScript_1 {genericProfileActionJPanel node} {
        
        my jset genericProfileActionJPanel $genericProfileActionJPanel
        my setProfileActionConditionInterfaceVector [::BasicArrayListD new]
        set actionScriptNode [::DomSearchHelper::getNode [::GenericProfileActionData::staticGet_SCRIPT] [$node getChildNodes]]
        if {[expr {$actionScriptNode ne {}}]} {
            set nodeList [$actionScriptNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set actionConditionNode [$nodeList item $index]
                if {[expr {[$actionConditionNode getNodeType] == [::Node::staticGet_ELEMENT_NODE]}]} {
                    my addCondition [::ProfileActionScriptConditionFactory::getInstance $actionConditionNode]
                }
            }
        } else {
            ::error [jexception Exception "Profile Action Script Node Null"]
        }
    }
    
    method jctor_GenericProfileActionScript_2 {genericProfileActionJPanel} {
        my jset genericProfileActionJPanel $genericProfileActionJPanel
        my setProfileActionConditionInterfaceVector [::BasicArrayListD new]
    }
    

    method addCondition {profileActionScriptNodeInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "addCondition"
        [my getProfileActionConditionInterfaceVector] add $profileActionScriptNodeInterface
        my add $profileActionScriptNodeInterface
    }
    

    method removeCondition {profileActionScriptNodeInterface} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "removeCondition"
        [my getProfileActionConditionInterfaceVector] remove $profileActionScriptNodeInterface
        my remove $profileActionScriptNodeInterface
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method getProfileActionConditionInterfaceVector {} {
        return [my jget profileActionConditionInterfaceVector]
    }
    

    method setProfileActionConditionInterfaceVector {profileActionConditionInterfaceVector} {
        my jset profileActionConditionInterfaceVector $profileActionConditionInterfaceVector
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionData::staticGet_SCRIPT]]
        set vector [my getProfileActionConditionInterfaceVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set profileActionConditionInterface [$vector get $index]
            $node appendChild [$profileActionConditionInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript} ::GenericProfileActionScript {::ProfileActionScriptNodeInterface}

namespace eval ::GenericProfileActionScript {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Root"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


