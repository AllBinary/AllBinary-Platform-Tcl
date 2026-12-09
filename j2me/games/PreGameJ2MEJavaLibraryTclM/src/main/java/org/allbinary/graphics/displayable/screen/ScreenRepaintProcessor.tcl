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
# package org.allbinary.graphics.displayable.screen
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::ScreenRepaintProcessor]} {
    oo::define ::ScreenRepaintProcessor superclass ::Processor
} else {
oo::class create ::ScreenRepaintProcessor {
    superclass ::Processor
}
}

oo::define ::ScreenRepaintProcessor {
    method initDefaults_ScreenRepaintProcessor {} {
        my jset displayable {}
    }
    method initFields_ScreenRepaintProcessor {} {
        
        return
    }
    
    constructor {displayable} {
        my initDefaults_ScreenRepaintProcessor
        next
        my initFields_ScreenRepaintProcessor
        my jset displayable $displayable
    }
    

    method process {} {
        ::ScreenRepaintUtil::repaint [my jget displayable]
    }
}
jregisterclass {org.allbinary.graphics.displayable.screen.ScreenRepaintProcessor} ::ScreenRepaintProcessor

namespace eval ::ScreenRepaintProcessor {
}


