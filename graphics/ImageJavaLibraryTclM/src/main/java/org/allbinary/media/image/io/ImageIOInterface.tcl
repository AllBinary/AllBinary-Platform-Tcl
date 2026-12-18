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
# package org.allbinary.media.image.io

if {[info object isa class ::ImageIOInterface]} {
    oo::define ::ImageIOInterface superclass ::JObject
} else {
oo::class create ::ImageIOInterface {
    superclass ::JObject
}
}

oo::define ::ImageIOInterface {
    method initDefaults_ImageIOInterface {} {
    }
    method initFields_ImageIOInterface {} {
        return
    }
    

    method save {frame} {
        ::error [jexception AbstractMethodError save]
    }
}
jregisterclass {org.allbinary.media.image.io.ImageIOInterface} ::ImageIOInterface

namespace eval ::ImageIOInterface {
}


