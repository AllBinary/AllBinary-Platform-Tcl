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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ItemIndexDx}

if {[info object isa class ::ScrollSelectionFormHorizontalDx]} {
    oo::define ::ScrollSelectionFormHorizontalDx superclass ::ItemIndexDx
} else {
oo::class create ::ScrollSelectionFormHorizontalDx {
    superclass ::ItemIndexDx
}
}

oo::define ::ScrollSelectionFormHorizontalDx {
    method initDefaults_ScrollSelectionFormHorizontalDx {} {
        my jset scrollSelectionForm {}
    }
    method initFields_ScrollSelectionFormHorizontalDx {} {
        
        return
    }
    
    constructor {scrollSelectionForm} {
        my initDefaults_ScrollSelectionFormHorizontalDx
        next
        my initFields_ScrollSelectionFormHorizontalDx
        my jset scrollSelectionForm $scrollSelectionForm
    }
    
    method getDx {args} {
        if {[llength $args] == 4} {
            lassign $args index item dx dy
        return [[my jget scrollSelectionForm] getSelectedIndexForPointHorizontalDx $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx} ::ScrollSelectionFormHorizontalDx

namespace eval ::ScrollSelectionFormHorizontalDx {
}


