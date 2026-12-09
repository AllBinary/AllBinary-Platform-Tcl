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

if {[info object isa class ::TouchButtonsPaintableFactory]} {
    oo::define ::TouchButtonsPaintableFactory superclass ::JObject
} else {
oo::class create ::TouchButtonsPaintableFactory {
    superclass ::JObject
}
}

oo::define ::TouchButtonsPaintableFactory {
    method initDefaults_TouchButtonsPaintableFactory {} {
    }
    method initFields_TouchButtonsPaintableFactory {} {
        return
    }

    constructor {} {
        my initDefaults_TouchButtonsPaintableFactory
        next
        my initFields_TouchButtonsPaintableFactory
    }
    
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonsPaintableFactory} ::TouchButtonsPaintableFactory

namespace eval ::TouchButtonsPaintableFactory {
    proc getInstance {basicColor} {
        return [::TouchButtonsPaintable new $basicColor]
    }
}


