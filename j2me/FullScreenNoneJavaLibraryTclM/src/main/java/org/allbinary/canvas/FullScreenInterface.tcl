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
# package org.allbinary.canvas

if {[info object isa class ::FullScreenInterface]} {
    oo::define ::FullScreenInterface superclass ::JObject
} else {
oo::class create ::FullScreenInterface {
    superclass ::JObject
}
}

oo::define ::FullScreenInterface {
    method initDefaults_FullScreenInterface {} {
    }
    method initFields_FullScreenInterface {} {
        return
    }
}
jregisterclass {org.allbinary.canvas.FullScreenInterface} ::FullScreenInterface

namespace eval ::FullScreenInterface {
}


