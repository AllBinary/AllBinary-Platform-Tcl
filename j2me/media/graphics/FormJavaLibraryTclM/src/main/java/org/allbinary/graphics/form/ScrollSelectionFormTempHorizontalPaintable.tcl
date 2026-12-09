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

if {[info object isa class ::ScrollSelectionFormTempHorizontalPaintable]} {
    oo::define ::ScrollSelectionFormTempHorizontalPaintable superclass ::ItemIndexPaintable
} else {
oo::class create ::ScrollSelectionFormTempHorizontalPaintable {
    superclass ::ItemIndexPaintable
}
}

oo::define ::ScrollSelectionFormTempHorizontalPaintable {
    method initDefaults_ScrollSelectionFormTempHorizontalPaintable {} {
        my jset scrollSelectionForm {}
    }
    method initFields_ScrollSelectionFormTempHorizontalPaintable {} {
        
        return
    }
    
    constructor {scrollSelectionForm} {
        my initDefaults_ScrollSelectionFormTempHorizontalPaintable
        next
        my initFields_ScrollSelectionFormTempHorizontalPaintable
        my jset scrollSelectionForm $scrollSelectionForm
    }
    
    method paint {args} {
        if {[llength $args] == 5} {
            lassign $args graphics index item dx dy
        return [[my jget scrollSelectionForm] paintItemTempHorizontal $graphics $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable} ::ScrollSelectionFormTempHorizontalPaintable

namespace eval ::ScrollSelectionFormTempHorizontalPaintable {
}


