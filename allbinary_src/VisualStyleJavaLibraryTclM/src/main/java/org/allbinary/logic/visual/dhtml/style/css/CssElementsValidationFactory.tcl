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
# package org.allbinary.logic.visual.dhtml.style.css

if {[info object isa class ::CssElementsValidationFactory]} {
    oo::define ::CssElementsValidationFactory superclass ::JObject
} else {
oo::class create ::CssElementsValidationFactory {
    superclass ::JObject
}
}

oo::define ::CssElementsValidationFactory {
    method initDefaults_CssElementsValidationFactory {} {
    }
    method initFields_CssElementsValidationFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory} ::CssElementsValidationFactory

namespace eval ::CssElementsValidationFactory {
    proc getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {BasicArrayList}]} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {HashMap}]} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {1 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {cssElementStyleNodeList} {
        set styles [::BasicArrayListD new]
        set size [$cssElementStyleNodeList size]
        set cssElementStyleNode {}
        set cssValidationInterface {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set cssElementStyleNode [$cssElementStyleNodeList get $index]
            set cssValidationInterface [::CssElementValidationFactory::getInstance $cssElementStyleNode]
            $styles add $cssValidationInterface
        }
        return $styles
    }
    proc getInstance_overload1 {hashMap} {
        set styles [::BasicArrayListD new]
        return $styles
    }
}


