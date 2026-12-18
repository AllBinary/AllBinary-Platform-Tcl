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
# package org.allbinary.logic.visual.dhtml.style.css.property

if {[info object isa class ::CssPropertiesValidationFactory]} {
    oo::define ::CssPropertiesValidationFactory superclass ::JObject
} else {
oo::class create ::CssPropertiesValidationFactory {
    superclass ::JObject
}
}

oo::define ::CssPropertiesValidationFactory {
    method initDefaults_CssPropertiesValidationFactory {} {
    }
    method initFields_CssPropertiesValidationFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory} ::CssPropertiesValidationFactory

namespace eval ::CssPropertiesValidationFactory {
    proc getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {NodeList}]} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {HashMap}]} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {1 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {nodeList} {
        set propertiesVector [::BasicArrayListD new]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            if {[expr {[[$node getNodeName] compareTo [[::CssPropertyData::getInstance] jget NAME]] == 0}]} {
                set cssPropertyValidationInterface [::CssPropertyValidationFactory::getInstance $node]
                $propertiesVector add $cssPropertyValidationInterface
            }
        }
        return $propertiesVector
    }
    proc getInstance_overload1 {hashMap} {
        set styles [::BasicArrayListD new]
        return $styles
    }
}


