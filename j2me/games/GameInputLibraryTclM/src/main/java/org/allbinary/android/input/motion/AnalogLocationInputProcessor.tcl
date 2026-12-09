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

if {[info object isa class ::AnalogLocationInputProcessor]} {
    oo::define ::AnalogLocationInputProcessor superclass ::JObject
} else {
oo::class create ::AnalogLocationInputProcessor {
    superclass ::JObject
}
}

oo::define ::AnalogLocationInputProcessor {
    method initDefaults_AnalogLocationInputProcessor {} {
    }
    method initFields_AnalogLocationInputProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_AnalogLocationInputProcessor
        next
        my initFields_AnalogLocationInputProcessor
    }
    

    method process {allbinaryLayerManager analogLocationInput} {
    }
}
jregisterclass {org.allbinary.android.input.motion.AnalogLocationInputProcessor} ::AnalogLocationInputProcessor

namespace eval ::AnalogLocationInputProcessor {
}


