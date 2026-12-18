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

if {[info object isa class ::CssPropertyView]} {
    oo::define ::CssPropertyView superclass ::JObject
} else {
oo::class create ::CssPropertyView {
    superclass ::JObject
}
}

oo::define ::CssPropertyView {
    method initDefaults_CssPropertyView {} {
        my variable commonStrings cssProperty
        set commonStrings {}
        set cssProperty {}
    }
    method initFields_CssPropertyView {} {
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_CssPropertyView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_CssPropertyView_1 {*}$jctorArgs]
                next 
                my initFields_CssPropertyView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CssPropertyView_2 {*}$jctorArgs]
                next 
                my initFields_CssPropertyView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {CssProperty}]} {
                lassign $jctorArgs cssProperty
                lappend jctorCalls [list jctor_CssPropertyView_3 {*}$jctorArgs]
                next 
                my initFields_CssPropertyView
                break
            }
            ::error "No matching CssPropertyView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssPropertyView_1 {name} {
        my jset cssProperty [::CssProperty new $name]
    }
    
    method jctor_CssPropertyView_2 {node} {
        my jset cssProperty [::CssProperty new $node]
    }
    
    method jctor_CssPropertyView_3 {cssProperty} {
        my jset cssProperty $cssProperty
    }
    

    method getProperty {} {
        return [my jget cssProperty]
    }
    

    method toXmlNode {document} {
        return [[my jget cssProperty] toXmlNode $document]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView} ::CssPropertyView {::DomNodeInterface}

namespace eval ::CssPropertyView {
}


