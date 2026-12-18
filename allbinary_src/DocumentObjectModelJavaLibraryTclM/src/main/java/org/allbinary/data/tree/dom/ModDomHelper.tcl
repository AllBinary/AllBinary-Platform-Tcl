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

if {[info object isa class ::ModDomHelper]} {
    oo::define ::ModDomHelper superclass ::JObject
} else {
oo::class create ::ModDomHelper {
    superclass ::JObject
}
}

oo::define ::ModDomHelper {
    method initDefaults_ModDomHelper {} {
    }
    method initFields_ModDomHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
}
jregisterclass {org.allbinary.data.tree.dom.ModDomHelper} ::ModDomHelper

namespace eval ::ModDomHelper {
    proc createTextNode {document name text} {
        set newValueNode [$document createElement $name]
        set newValueTextNode [$document createTextNode $text]
        $newValueNode appendChild $newValueTextNode
        return $newValueNode
    }
    proc createValueNode {document text} {
        return [::ModDomHelper::createTextNode $document [::DomData::staticGet_VALUE] $text]
    }
    proc createNameNode {document text} {
        return [::ModDomHelper::createTextNode $document [::DomData::staticGet_NAME] $text]
    }
    proc createIndexNode {document index} {
        return [::ModDomHelper::createTextNode $document [::DomData::staticGet_INDEX] [jstr $index]]
    }
    proc createNameValueNodes {args} {
        if {[llength $args] == 4 && [joverload $args {Document String String String}]} {return [createNameValueNodes_overload0 {*}$args]}
        if {[llength $args] == 3 && [joverload $args {Document String String}]} {return [createNameValueNodes_overload1 {*}$args]}
        if {[llength $args] == 3 && [joverload $args {Document String HashMap}]} {return [createNameValueNodes_overload2 {*}$args]}
        if {[llength $args] == 3 && [joverload $args {Document Node HashMap}]} {return [createNameValueNodes_overload3 {*}$args]}
        if {[llength $args] == 4 && [joverload $args {Document String String BasicArrayList}]} {return [createNameValueNodes_overload4 {*}$args]}
        if {[llength $args] ni {4 3 3 3 4}} {::error [jexception NoSuchMethodError "createNameValueNodes with [llength $args] arguments"]}
        ::error "No matching overload for createNameValueNodes"
    }
    proc createNameValueNodes_overload0 {document elementName nameText valueText} {
        set newNode [$document createElement $elementName]
        $newNode appendChild [::ModDomHelper::createNameNode $document $nameText]
        $newNode appendChild [::ModDomHelper::createValueNode $document $valueText]
        return $newNode
    }
    proc createNameValueNodes_overload1 {document elementNameAndNameText valueText} {
        set newNode [::ModDomHelper::createNameValueNodes $document $elementNameAndNameText $elementNameAndNameText $valueText]
        return $newNode
    }
    proc createNameValueIndexNodes {args} {
        if {[llength $args] == 4 && [joverload $args {Document String INT String}]} {return [createNameValueIndexNodes_overload0 {*}$args]}
        if {[llength $args] == 4 && [joverload $args {Document String String BasicArrayList}]} {return [createNameValueIndexNodes_overload1 {*}$args]}
        if {[llength $args] ni {4 4}} {::error [jexception NoSuchMethodError "createNameValueIndexNodes with [llength $args] arguments"]}
        ::error "No matching overload for createNameValueIndexNodes"
    }
    proc createNameValueIndexNodes_overload0 {document elementNameAndNameText index valueText} {
        set newNode [::ModDomHelper::createNameValueNodes $document $elementNameAndNameText $valueText]
        $newNode appendChild [::ModDomHelper::createIndexNode $document $index]
        return $newNode
    }
    proc createNameValueNodes_overload2 {document rootNode hashMap} {
        set node [$document createElement $rootNode]
        return [::ModDomHelper::createNameValueNodes $document $node $hashMap]
    }
    proc createNameValueNodes_overload3 {document node hashMap} {
        set stringUtil [::StringUtil::getInstance]
        set keySet [$hashMap keySet]
        set keyArray [$keySet toArray]
        set size [$keyArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set objectKey [$keyArray get $i]
            set name $objectKey
            set anyType [$hashMap get $objectKey]
            if {[expr {$anyType eq {}}]} {
                set value [$stringUtil jget EMPTY_STRING]
                $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
            } elseif {[jinstanceof $anyType ::String]} {
                set value [$stringUtil getNonNull $anyType]
                $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
            } elseif {[jinstanceof $anyType ::HashMap]} {
                $node appendChild [::ModDomHelper::createNameValueNodes $document $name $hashMap]
            } else {
                ::error [jexception Exception [string cat "HashMap value is the wrong instance and is: " [::ClassUtil::viewAll $anyType [[::CommonSeps::getInstance] jget NEW_LINE]]]]
            }
        }
        return $node
    }
    proc createNameValueNodes_overload4 {document rootNodeName duplicateNodeName valueVector} {
        set stringUtil [::StringUtil::getInstance]
        set node [$document createElement $rootNodeName]
        set size [$valueVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set value [$stringUtil getNonNull [$valueVector get $i]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $duplicateNodeName $value]
        }
        return $node
    }
    proc createNameValueIndexNodes_overload1 {document rootNodeName duplicateNodeName valueVector} {
        set stringUtil [::StringUtil::getInstance]
        set node [$document createElement $rootNodeName]
        set size [$valueVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set value [$stringUtil getNonNull [$valueVector get $index]]
            $node appendChild [::ModDomHelper::createNameValueIndexNodes $document $duplicateNodeName $index $value]
        }
        return $node
    }
    proc createNodeWithValueNodes {args} {
        if {[llength $args] == 3 && [joverload $args {Document String HashMap}]} {return [createNodeWithValueNodes_overload0 {*}$args]}
        if {[llength $args] == 3 && [joverload $args {Document Node HashMap}]} {return [createNodeWithValueNodes_overload1 {*}$args]}
        if {[llength $args] ni {3 3}} {::error [jexception NoSuchMethodError "createNodeWithValueNodes with [llength $args] arguments"]}
        ::error "No matching overload for createNodeWithValueNodes"
    }
    proc createNodeWithValueNodes_overload0 {document rootNode hashMap} {
        set node [$document createElement $rootNode]
        return [::ModDomHelper::createNodeWithValueNodes $document $node $hashMap]
    }
    proc createNodeWithValueNodes_overload1 {document node hashMap} {
        set stringUtil [::StringUtil::getInstance]
        set keySet [$hashMap keySet]
        set keyArray [$keySet toArray]
        set size [$keyArray length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set name [$keyArray get $i]
            set anyType [$hashMap get $name]
            set value [$stringUtil getNonNull $anyType]
            $node appendChild [::ModDomHelper::createTextNode $document $name $value]
        }
        return $node
    }
}


