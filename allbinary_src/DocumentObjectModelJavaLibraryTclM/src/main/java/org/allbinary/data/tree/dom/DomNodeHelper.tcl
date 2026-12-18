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
# package org.allbinary.data.tree.dom

if {[info object isa class ::DomNodeHelper]} {
    oo::define ::DomNodeHelper superclass ::JObject
} else {
oo::class create ::DomNodeHelper {
    superclass ::JObject
}
}

oo::define ::DomNodeHelper {
    method initDefaults_DomNodeHelper {} {
    }
    method initFields_DomNodeHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
}
jregisterclass {org.allbinary.data.tree.dom.DomNodeHelper} ::DomNodeHelper

namespace eval ::DomNodeHelper {
    proc getFirstChildElement {parentNode} {
        set node [$parentNode getFirstChild]
        if {[expr {[expr {$node ne {}}] && [expr {[$node getNodeType] != [::Node::staticGet_ELEMENT_NODE]}]}]} {
            set nodeList [$parentNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set node [$nodeList item $index]
                if {[expr {[$node getNodeType] == 1}]} {
                    break
                }
            }
        }
        return $node
    }
    proc getTextNodeValue {args} {
        if {[llength $args] == 1} {return [getTextNodeValue_overload0 {*}$args]}
        if {[llength $args] == 2} {return [getTextNodeValue_overload1 {*}$args]}
        if {[llength $args] ni {1 2}} {::error [jexception NoSuchMethodError "getTextNodeValue with [llength $args] arguments"]}
        ::error "No matching overload for getTextNodeValue"
    }
    proc getTextNodeValue_overload0 {node} {
        set nodeTextNode [$node getFirstChild]
        if {[expr {$nodeTextNode ne {}}]} {
            return [$nodeTextNode getNodeValue]
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
    proc getTextNodeValue_overload1 {nodeName nodeList} {
        set node [::DomSearchHelper::getNode $nodeName $nodeList]
        return [::DomNodeHelper::getTextNodeValue $node]
    }
    proc getTextNodesValue {node} {
        set stringBuffer [::StringMaker new]
        set nodeList [$node getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set nodeTextNode [$nodeList item $index]
            if {[expr {[$nodeTextNode getNodeType] == [::Node::staticGet_TEXT_NODE]}]} {
                if {[expr {$nodeTextNode ne {}}]} {
                    $stringBuffer append [$nodeTextNode getNodeValue]
                }
            }
        }
        return [jstr $stringBuffer]
    }
}


