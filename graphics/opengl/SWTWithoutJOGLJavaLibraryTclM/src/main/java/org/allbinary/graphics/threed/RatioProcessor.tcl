# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.threed

if {[info object isa class ::RatioProcessor]} {
    oo::define ::RatioProcessor superclass ::JObject
} else {
oo::class create ::RatioProcessor {
    superclass ::JObject
}
}

oo::define ::RatioProcessor {
    method initDefaults_RatioProcessor {} {
    }
    method initFields_RatioProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_RatioProcessor
        next
        my initFields_RatioProcessor
    }
    

    method setCustom {width height ratio} {
    }
}
jregisterclass {org.allbinary.graphics.threed.RatioProcessor} ::RatioProcessor

namespace eval ::RatioProcessor {
}


