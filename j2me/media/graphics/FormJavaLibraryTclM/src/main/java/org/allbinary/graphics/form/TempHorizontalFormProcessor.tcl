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

if {[info object isa class ::TempHorizontalFormProcessor]} {
    oo::define ::TempHorizontalFormProcessor superclass ::Processor
} else {
oo::class create ::TempHorizontalFormProcessor {
    superclass ::Processor
}
}

oo::define ::TempHorizontalFormProcessor {
    method initDefaults_TempHorizontalFormProcessor {} {
        my variable scrollCurrentSelectionForm
        set scrollCurrentSelectionForm {}
    }
    method initFields_TempHorizontalFormProcessor {} {
        
        return
    }
    
    constructor {scrollCurrentSelectionForm} {
        my initDefaults_TempHorizontalFormProcessor
        next
        my jset scrollCurrentSelectionForm $scrollCurrentSelectionForm
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable scrollCurrentSelectionForm
        $scrollCurrentSelectionForm processTempHorizontalForm
        $scrollCurrentSelectionForm jset processor [::Processor::getInstance]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.TempHorizontalFormProcessor} ::TempHorizontalFormProcessor

namespace eval ::TempHorizontalFormProcessor {
}


