# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.audio

if {[info object isa class ::Controllable2]} {
    oo::define ::Controllable2 superclass ::JObject
} else {
oo::class create ::Controllable2 {
    superclass ::JObject
}
}

oo::define ::Controllable2 {
    method initDefaults_Controllable2 {} {
    }
    method initFields_Controllable2 {} {
        return
    }
    

    method setVolume {leftVolume rightVolume} {
        ::error [jexception AbstractMethodError setVolume]
    }
}
jregisterclass {org.allbinary.media.audio.Controllable2} ::Controllable2

namespace eval ::Controllable2 {
}


