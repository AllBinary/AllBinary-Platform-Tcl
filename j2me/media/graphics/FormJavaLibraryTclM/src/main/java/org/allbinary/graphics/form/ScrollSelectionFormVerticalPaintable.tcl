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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ItemIndexPaintable}

if {[info object isa class ::ScrollSelectionFormVerticalPaintable]} {
    oo::define ::ScrollSelectionFormVerticalPaintable superclass ::ItemIndexPaintable
} else {
oo::class create ::ScrollSelectionFormVerticalPaintable {
    superclass ::ItemIndexPaintable
}
}

oo::define ::ScrollSelectionFormVerticalPaintable {
    method initDefaults_ScrollSelectionFormVerticalPaintable {} {
        my jset scrollSelectionForm {}
    }
    method initFields_ScrollSelectionFormVerticalPaintable {} {
        
        return
    }
    
    constructor {scrollSelectionForm} {
        my initDefaults_ScrollSelectionFormVerticalPaintable
        next
        my initFields_ScrollSelectionFormVerticalPaintable
        my jset scrollSelectionForm $scrollSelectionForm
    }
    
    method paint {args} {
        if {[llength $args] == 5} {
            lassign $args graphics index item dx dy
        return [[my jget scrollSelectionForm] paintItemVertical $graphics $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.ScrollSelectionFormVerticalPaintable} ::ScrollSelectionFormVerticalPaintable

namespace eval ::ScrollSelectionFormVerticalPaintable {
}


