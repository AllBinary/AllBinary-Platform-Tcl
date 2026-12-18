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

if {[info object isa class ::DomNodeListHelper]} {
    oo::define ::DomNodeListHelper superclass ::JObject
} else {
oo::class create ::DomNodeListHelper {
    superclass ::JObject
}
}

oo::define ::DomNodeListHelper {
    method initDefaults_DomNodeListHelper {} {
    }
    method initFields_DomNodeListHelper {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tree.dom.DomNodeListHelper} ::DomNodeListHelper

namespace eval ::DomNodeListHelper {
    proc getVector {nodeList} {
        set vector [::BasicArrayListD new]
        set size [$nodeList getLength]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $vector add [::DomNodeHelper::getTextNodeValue [$nodeList item $index]]
        }
        return $vector
    }
}


