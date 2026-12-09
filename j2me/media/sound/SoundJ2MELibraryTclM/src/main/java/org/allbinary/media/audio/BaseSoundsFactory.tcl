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

if {[info object isa class ::BaseSoundsFactory]} {
    oo::define ::BaseSoundsFactory superclass ::JObject
} else {
oo::class create ::BaseSoundsFactory {
    superclass ::JObject
}
}

oo::define ::BaseSoundsFactory {
    method initDefaults_BaseSoundsFactory {} {
        my jset initialized false
    }
    method initFields_BaseSoundsFactory {} {
        
        return
    }

    constructor {} {
        my initDefaults_BaseSoundsFactory
        next
        my initFields_BaseSoundsFactory
    }
    

    method init {} {
    }
    

    method getSoundInterfaceArray {} {
        return [jarray 0 {} {ClassOrInterfaceType}]
    }
    

    method setInitialized {initialized} {
        my jset initialized $initialized
    }
    

    method isInitialized {} {
        return [my jget initialized]
    }
}
jregisterclass {org.allbinary.media.audio.BaseSoundsFactory} ::BaseSoundsFactory {::SoundsFactoryInterface}

namespace eval ::BaseSoundsFactory {
}


