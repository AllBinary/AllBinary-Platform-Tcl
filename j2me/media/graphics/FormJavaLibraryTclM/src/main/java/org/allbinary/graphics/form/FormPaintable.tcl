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

if {[info object isa class ::FormPaintable]} {
    oo::define ::FormPaintable superclass ::Paintable
} else {
oo::class create ::FormPaintable {
    superclass ::Paintable
}
}

oo::define ::FormPaintable {
    method initDefaults_FormPaintable {} {
        my jset form {}
    }
    method initFields_FormPaintable {} {
        
        return
    }
    
    constructor {form} {
        my initDefaults_FormPaintable
        next
        my initFields_FormPaintable
        my jset form $form
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget form] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method getForm {} {
        return [my jget form]
    }
}
jregisterclass {org.allbinary.graphics.form.FormPaintable} ::FormPaintable

namespace eval ::FormPaintable {
}


