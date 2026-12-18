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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::VerticalFormProcessor]} {
    oo::define ::VerticalFormProcessor superclass ::Processor
} else {
oo::class create ::VerticalFormProcessor {
    superclass ::Processor
}
}

oo::define ::VerticalFormProcessor {
    method initDefaults_VerticalFormProcessor {} {
        my variable scrollCurrentSelectionForm
        set scrollCurrentSelectionForm {}
    }
    method initFields_VerticalFormProcessor {} {
        
        return
    }
    
    constructor {scrollCurrentSelectionForm} {
        my initDefaults_VerticalFormProcessor
        next
        my jset scrollCurrentSelectionForm $scrollCurrentSelectionForm
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable scrollCurrentSelectionForm
        $scrollCurrentSelectionForm processVerticalForm
        $scrollCurrentSelectionForm jset processor [::Processor::getInstance]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.VerticalFormProcessor} ::VerticalFormProcessor

namespace eval ::VerticalFormProcessor {
}


