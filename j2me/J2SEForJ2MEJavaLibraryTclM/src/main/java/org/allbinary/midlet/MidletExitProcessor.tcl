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
# package org.allbinary.midlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Processor}

if {[info object isa class ::MidletExitProcessor]} {
    oo::define ::MidletExitProcessor superclass ::Processor
} else {
oo::class create ::MidletExitProcessor {
    superclass ::Processor
}
}

oo::define ::MidletExitProcessor {
    method initFields_MidletExitProcessor {} {
        my jset midlet {}
        
        return
    }
    

    constructor {midlet} {
        next
        my initFields_MidletExitProcessor
        my jset midlet $midlet
    }
    

    method process {} {
        ::System::exit 0
    }
}

namespace eval ::MidletExitProcessor {
}


