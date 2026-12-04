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

if {[info object isa class ::HorizontalFormProcessor]} {
    oo::define ::HorizontalFormProcessor superclass ::Processor
} else {
oo::class create ::HorizontalFormProcessor {
    superclass ::Processor
}
}

oo::define ::HorizontalFormProcessor {
    method initFields_HorizontalFormProcessor {} {
        my jset scrollCurrentSelectionForm {}
        
        return
    }
    

    constructor {scrollCurrentSelectionForm} {
        next
        my initFields_HorizontalFormProcessor
        my jset scrollCurrentSelectionForm $scrollCurrentSelectionForm
    }
    

    method process {} {
        [my jget scrollCurrentSelectionForm] processHorizontalForm
        [my jget scrollCurrentSelectionForm] jset processor [::Processor::getInstance]
    }
}

namespace eval ::HorizontalFormProcessor {
}


