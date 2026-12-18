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

if {[info object isa class ::DomSearchHelper]} {
    oo::define ::DomSearchHelper superclass ::JObject
} else {
oo::class create ::DomSearchHelper {
    superclass ::JObject
}
}

oo::define ::DomSearchHelper {
    method initDefaults_DomSearchHelper {} {
    }
    method initFields_DomSearchHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.data.tree.dom.DomSearchHelper} ::DomSearchHelper

namespace eval ::DomSearchHelper {
    proc getNodeNoThrow {nodeName nodeList} {
        set numberOfNodes [$nodeList getLength]
        for {set index 0} {[expr {$index < $numberOfNodes}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            if {[expr {[[$node getNodeName] compareTo $nodeName] == 0}]} {
                return $node
            }
        }
        return {}
    }
    proc getNode {nodeName nodeList} {
        set node [::DomSearchHelper::getNodeNoThrow $nodeName $nodeList]
        if {[expr {$node ne {}}]} {
            return $node
        } else {
            ::error [jexception Exception [string cat $nodeName " Node Not Found in search"]]
        }
    }
    proc getChildNodeList {nodeName nodeList} {
        set node [::DomSearchHelper::getNode $nodeName $nodeList]
        return [$node getChildNodes]
    }
    proc getAllNodes {nodeName nodeList} {
        set vector [::DomSearchHelper::getAllNodesNoThrow $nodeName $nodeList]
        if {[expr {$vector eq {}}]} {
            ::error [jexception Exception [string cat $nodeName " Node Not Found in search"]]
        } else {
            return $vector
        }
    }
    proc getAllNodesNoThrow {nodeName nodeList} {
        set nodeVector [::BasicArrayListD new]
        set numberOfNodes [$nodeList getLength]
        for {set index 0} {[expr {$index < $numberOfNodes}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            if {[expr {[[$node getNodeName] compareTo $nodeName] == 0}]} {
                $nodeVector add $node
            }
        }
        return $nodeVector
    }
}


