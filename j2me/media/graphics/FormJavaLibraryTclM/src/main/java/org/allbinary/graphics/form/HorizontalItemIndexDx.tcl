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

if {[info object isa class ::HorizontalItemIndexDx]} {
    oo::define ::HorizontalItemIndexDx superclass ::ItemIndexDx
} else {
oo::class create ::HorizontalItemIndexDx {
    superclass ::ItemIndexDx
}
}

oo::define ::HorizontalItemIndexDx {
    method initDefaults_HorizontalItemIndexDx {} {
        my jset scrollCurrentSelectionForm {}
    }
    method initFields_HorizontalItemIndexDx {} {
        
        return
    }
    
    constructor {scrollCurrentSelectionForm} {
        my initDefaults_HorizontalItemIndexDx
        next
        my initFields_HorizontalItemIndexDx
        my jset scrollCurrentSelectionForm $scrollCurrentSelectionForm
    }
    
    method getDx {args} {
        if {[llength $args] == 4} {
            lassign $args index item dx dy
        return [[my jget scrollCurrentSelectionForm] getXHorizontalForm $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.HorizontalItemIndexDx} ::HorizontalItemIndexDx

namespace eval ::HorizontalItemIndexDx {
}


