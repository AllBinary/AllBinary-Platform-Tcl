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

if {[info object isa class ::PrimaryPlayerQueueFactory]} {
    oo::define ::PrimaryPlayerQueueFactory superclass ::JObject
} else {
oo::class create ::PrimaryPlayerQueueFactory {
    superclass ::JObject
}
}

oo::define ::PrimaryPlayerQueueFactory {
    method initDefaults_PrimaryPlayerQueueFactory {} {
    }
    method initFields_PrimaryPlayerQueueFactory {} {
        return
    }

    constructor {} {
        my initDefaults_PrimaryPlayerQueueFactory
        next
        my initFields_PrimaryPlayerQueueFactory
    }
    
}
jregisterclass {org.allbinary.media.audio.PrimaryPlayerQueueFactory} ::PrimaryPlayerQueueFactory

namespace eval ::PrimaryPlayerQueueFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::PlayerQueue new 4]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::PrimaryPlayerQueueFactory::staticGet_SINGLETON]
    }
}


