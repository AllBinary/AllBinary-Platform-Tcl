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
# package org.allbinary.dom

if {[info object isa class ::DomHelper]} {
    oo::define ::DomHelper superclass ::JObject
} else {
oo::class create ::DomHelper {
    superclass ::JObject
}
}

oo::define ::DomHelper {
    method initDefaults_DomHelper {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_DomHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_DomHelper
        next
        my initFields_DomHelper
    }
    
    method createDocument {args} {
        if {[llength $args] == 0} {
        try {
            set factory [::DocumentBuilderFactory::newInstance]
            set builder [$factory newDocumentBuilder]
            set document [$builder newDocument]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return {}
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args xmlFile
        try {
            set factory [::DocumentBuilderFactory::newInstance]
            set builder [$factory newDocumentBuilder]
            set document [$builder parse $xmlFile]
            return $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method toString1 {document} {
        try {
            set domSource [::DOMSource new $document]
            set byteArrayOutputStream [::ByteArrayOutputStream new]
            set streamResult [::StreamResult new $byteArrayOutputStream]
            set copyTransformerFactory [::TransformerFactory::newInstance]
            set copyTransformer [$copyTransformerFactory newTransformer]
            $copyTransformer transform $domSource $streamResult
            return [jstr $byteArrayOutputStream]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method save {file document} {
        try {
            set copyTransformerFactory [::TransformerFactory::newInstance]
            set copyTransformer [$copyTransformerFactory newTransformer]
            set domSource [::DOMSource new $document]
            $file createNewFile
            set streamResult [::StreamResult new $file]
            $copyTransformer transform $domSource $streamResult
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method getChildNodeList {nodeName nodeList} {
        set numberOfNodes [$nodeList getLength]
        for {set index 0} {[expr {$index < $numberOfNodes}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            if {[expr {[[$node getNodeName] compareTo $nodeName] == 0}]} {
                return [$node getChildNodes]
            }
        }
        ::error [jexception Exception [string cat $nodeName " Node Not Found"]]
    }
    

    method getChildrenWithoutTextNodes {nodeName nodeList} {
        set list [::BasicArrayListD new]
        set childNodeList [my getChildNodeList $nodeName $nodeList]
        set numberOfChildren [$childNodeList getLength]
        for {set index 0} {[expr {$index < $numberOfChildren}]} {jpostincr index 1} {
            set node [$childNodeList item $index]
            if {[expr {[$node getNodeType] != [::Node::staticGet_TEXT_NODE]}]} {
                $list add $node
            }
        }
        return $list
    }
    

    method getWithoutTextNodes {nodeList} {
        set list [::BasicArrayListD new]
        set numberOfChildren [$nodeList getLength]
        for {set index 0} {[expr {$index < $numberOfChildren}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            if {[expr {[$node getNodeType] != [::Node::staticGet_TEXT_NODE]}]} {
                $list add $node
            }
        }
        return $list
    }
    
    method searchNodeList {args} {
        if {[llength $args] == 2 && [joverload $args {String NodeList}]} {
            lassign $args nodeName nodeList
        set numberOfNodes [$nodeList getLength]
        for {set index 0} {[expr {$index < $numberOfNodes}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            [my jget logUtil] putF [string cat "NodeName: " [jstr [$node getNodeName]]] [self] "searchNodeList"
            if {[expr {[[$node getNodeName] compareTo $nodeName] == 0}]} {
                return $node
            }
        }
        ::error [jexception Exception [string cat $nodeName " Node Not Found in search"]]
            return
        }
        if {[llength $args] == 2 && [joverload $args {String BasicArrayList}]} {
            lassign $args nodeName nodeList
        set numberOfNodes [$nodeList size]
        for {set index 0} {[expr {$index < $numberOfNodes}]} {jpostincr index 1} {
            set node [$nodeList get $index]
            [my jget logUtil] putF [string cat "NodeName: " [jstr [$node getNodeName]]] [self] "searchNodeList"
            if {[expr {[[$node getNodeName] compareTo $nodeName] == 0}]} {
                return $node
            }
        }
        ::error [jexception Exception [string cat $nodeName " Node Not Found in search"]]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.dom.DomHelper} ::DomHelper

namespace eval ::DomHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DomHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::DomHelper::staticGet_instance]
    }
}


