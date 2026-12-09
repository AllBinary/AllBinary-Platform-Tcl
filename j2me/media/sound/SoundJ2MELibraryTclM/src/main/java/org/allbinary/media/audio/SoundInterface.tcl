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
# package org.allbinary.media.audio

if {[info object isa class ::SoundInterface]} {
    oo::define ::SoundInterface superclass ::JObject
} else {
oo::class create ::SoundInterface {
    superclass ::JObject
}
}

oo::define ::SoundInterface {
    method initDefaults_SoundInterface {} {
    }
    method initFields_SoundInterface {} {
        return
    }
    

    method getResource {} {
        ::error [jexception AbstractMethodError getResource]
    }
    

    method getPlayerP {} {
        ::error [jexception AbstractMethodError getPlayerP]
    }
    

    method init {} {
        ::error [jexception AbstractMethodError init]
    }
}
jregisterclass {org.allbinary.media.audio.SoundInterface} ::SoundInterface

namespace eval ::SoundInterface {
}


