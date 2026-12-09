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

if {[info object isa class ::SecondaryPlayerQueueFactory]} {
    oo::define ::SecondaryPlayerQueueFactory superclass ::JObject
} else {
oo::class create ::SecondaryPlayerQueueFactory {
    superclass ::JObject
}
}

oo::define ::SecondaryPlayerQueueFactory {
    method initDefaults_SecondaryPlayerQueueFactory {} {
    }
    method initFields_SecondaryPlayerQueueFactory {} {
        return
    }

    constructor {} {
        my initDefaults_SecondaryPlayerQueueFactory
        next
        my initFields_SecondaryPlayerQueueFactory
    }
    
}
jregisterclass {org.allbinary.media.audio.SecondaryPlayerQueueFactory} ::SecondaryPlayerQueueFactory

namespace eval ::SecondaryPlayerQueueFactory {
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
        return [::SecondaryPlayerQueueFactory::staticGet_SINGLETON]
    }
}


