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
# package org.allbinary.logic.visual.dhtml.style.css.property.font
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CssPropertyView}

if {[info object isa class ::FontFamilyView]} {
    oo::define ::FontFamilyView superclass ::CssPropertyView
} else {
oo::class create ::FontFamilyView {
    superclass ::CssPropertyView
}
}

oo::define ::FontFamilyView {
    method initDefaults_FontFamilyView {} {
    }
    method initFields_FontFamilyView {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_FontFamilyView_1 {*}$jctorArgs]
                next [::CssProperty new [[::FontFamilyData::getInstance] jget VALUE]]
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_FontFamilyView_2 {*}$jctorArgs]
                next [::CssProperty new $node]
                break
            }
            ::error "No matching FontFamilyView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_FontFamilyView_1 {} {
        
    }
    
    method jctor_FontFamilyView_2 {node} {
        
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView} ::FontFamilyView

namespace eval ::FontFamilyView {
}


