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

if {[info object isa class ::SoundsFactoryInterface]} {
    oo::define ::SoundsFactoryInterface superclass ::JObject
} else {
oo::class create ::SoundsFactoryInterface {
    superclass ::JObject
}
}

oo::define ::SoundsFactoryInterface {
    method initDefaults_SoundsFactoryInterface {} {
    }
    method initFields_SoundsFactoryInterface {} {
        return
    }
    

    method init {} {
        ::error [jexception AbstractMethodError init]
    }
    

    method getSoundInterfaceArray {} {
        ::error [jexception AbstractMethodError getSoundInterfaceArray]
    }
    

    method setInitialized {initialized} {
        ::error [jexception AbstractMethodError setInitialized]
    }
    

    method isInitialized {} {
        ::error [jexception AbstractMethodError isInitialized]
    }
}
jregisterclass {org.allbinary.media.audio.SoundsFactoryInterface} ::SoundsFactoryInterface

namespace eval ::SoundsFactoryInterface {
}


