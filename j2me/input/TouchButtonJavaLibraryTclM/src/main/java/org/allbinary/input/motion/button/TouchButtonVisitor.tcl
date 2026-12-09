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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchButtonVisitor]} {
    oo::define ::TouchButtonVisitor superclass ::JObject
} else {
oo::class create ::TouchButtonVisitor {
    superclass ::JObject
}
}

oo::define ::TouchButtonVisitor {
    method initDefaults_TouchButtonVisitor {} {
    }
    method initFields_TouchButtonVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_TouchButtonVisitor
        next
        my initFields_TouchButtonVisitor
    }
    

    method process {touchButtonInput string} {
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonVisitor} ::TouchButtonVisitor

namespace eval ::TouchButtonVisitor {
}


