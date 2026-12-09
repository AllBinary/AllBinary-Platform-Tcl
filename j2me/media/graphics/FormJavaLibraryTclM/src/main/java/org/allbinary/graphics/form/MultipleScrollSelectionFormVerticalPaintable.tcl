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

if {[info object isa class ::MultipleScrollSelectionFormVerticalPaintable]} {
    oo::define ::MultipleScrollSelectionFormVerticalPaintable superclass ::ItemIndexPaintable
} else {
oo::class create ::MultipleScrollSelectionFormVerticalPaintable {
    superclass ::ItemIndexPaintable
}
}

oo::define ::MultipleScrollSelectionFormVerticalPaintable {
    method initDefaults_MultipleScrollSelectionFormVerticalPaintable {} {
        my jset multipleScrollSelectionForm {}
    }
    method initFields_MultipleScrollSelectionFormVerticalPaintable {} {
        
        return
    }
    
    constructor {multipleScrollSelectionForm} {
        my initDefaults_MultipleScrollSelectionFormVerticalPaintable
        next
        my initFields_MultipleScrollSelectionFormVerticalPaintable
        my jset multipleScrollSelectionForm $multipleScrollSelectionForm
    }
    
    method paint {args} {
        if {[llength $args] == 5} {
            lassign $args graphics index item dx dy
        return [[my jget multipleScrollSelectionForm] paintVertical $graphics $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable} ::MultipleScrollSelectionFormVerticalPaintable

namespace eval ::MultipleScrollSelectionFormVerticalPaintable {
}


