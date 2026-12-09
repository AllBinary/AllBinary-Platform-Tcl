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
# package org.allbinary.graphics.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::MultipleScrollSelectionFormRectPaintable]} {
    oo::define ::MultipleScrollSelectionFormRectPaintable superclass ::Paintable
} else {
oo::class create ::MultipleScrollSelectionFormRectPaintable {
    superclass ::Paintable
}
}

oo::define ::MultipleScrollSelectionFormRectPaintable {
    method initDefaults_MultipleScrollSelectionFormRectPaintable {} {
        my jset multipleScrollSelectionForm {}
    }
    method initFields_MultipleScrollSelectionFormRectPaintable {} {
        
        return
    }
    
    constructor {multipleScrollSelectionForm} {
        my initDefaults_MultipleScrollSelectionFormRectPaintable
        next
        my initFields_MultipleScrollSelectionFormRectPaintable
        my jset multipleScrollSelectionForm $multipleScrollSelectionForm
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget multipleScrollSelectionForm] fillRect $graphics
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable} ::MultipleScrollSelectionFormRectPaintable

namespace eval ::MultipleScrollSelectionFormRectPaintable {
}


