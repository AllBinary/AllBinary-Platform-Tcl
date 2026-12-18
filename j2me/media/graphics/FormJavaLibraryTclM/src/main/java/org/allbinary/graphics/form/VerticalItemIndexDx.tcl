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

if {[info object isa class ::VerticalItemIndexDx]} {
    oo::define ::VerticalItemIndexDx superclass ::ItemIndexDx
} else {
oo::class create ::VerticalItemIndexDx {
    superclass ::ItemIndexDx
}
}

oo::define ::VerticalItemIndexDx {
    method initDefaults_VerticalItemIndexDx {} {
        my variable scrollCurrentSelectionForm
        set scrollCurrentSelectionForm {}
    }
    method initFields_VerticalItemIndexDx {} {
        
        return
    }
    
    constructor {scrollCurrentSelectionForm} {
        my initDefaults_VerticalItemIndexDx
        next
        my jset scrollCurrentSelectionForm $scrollCurrentSelectionForm
    }
    
    method getDx {args} {
        if {[llength $args] == 4} {
            lassign $args index item dx dy
        return [[my jget scrollCurrentSelectionForm] getXVerticalForm $index $item $dx $dy]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.VerticalItemIndexDx} ::VerticalItemIndexDx

namespace eval ::VerticalItemIndexDx {
}


