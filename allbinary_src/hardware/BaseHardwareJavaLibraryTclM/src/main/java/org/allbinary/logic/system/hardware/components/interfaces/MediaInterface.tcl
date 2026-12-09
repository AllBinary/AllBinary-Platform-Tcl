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
# package org.allbinary.logic.system.hardware.components.interfaces

if {[info object isa class ::MediaInterface]} {
    oo::define ::MediaInterface superclass ::JObject
} else {
oo::class create ::MediaInterface {
    superclass ::JObject
}
}

oo::define ::MediaInterface {
    method initDefaults_MediaInterface {} {
    }
    method initFields_MediaInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.interfaces.MediaInterface} ::MediaInterface

namespace eval ::MediaInterface {
}


