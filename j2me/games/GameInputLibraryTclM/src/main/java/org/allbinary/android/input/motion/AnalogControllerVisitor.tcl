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
# package org.allbinary.android.input.motion

if {[info object isa class ::AnalogControllerVisitor]} {
    oo::define ::AnalogControllerVisitor superclass ::JObject
} else {
oo::class create ::AnalogControllerVisitor {
    superclass ::JObject
}
}

oo::define ::AnalogControllerVisitor {
    method initDefaults_AnalogControllerVisitor {} {
    }
    method initFields_AnalogControllerVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_AnalogControllerVisitor
        next
        my initFields_AnalogControllerVisitor
    }
    

    method process {allbinaryLayerManager analogLocationInputProcessor} {
    }
}
jregisterclass {org.allbinary.android.input.motion.AnalogControllerVisitor} ::AnalogControllerVisitor

namespace eval ::AnalogControllerVisitor {
}


