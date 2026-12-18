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
# package org.allbinary.business.time

if {[info object isa class ::TimeData]} {
    oo::define ::TimeData superclass ::JObject
} else {
oo::class create ::TimeData {
    superclass ::JObject
}
}

oo::define ::TimeData {
    method initDefaults_TimeData {} {
        my variable NAME START END
        set NAME {}
        set START {}
        set END {}
    }
    method initFields_TimeData {} {
        my jset NAME "TIME_NAME"
        my jset START "TIME_START"
        my jset END "TIME_END"
        return
    }
    
    
    constructor {} {
        my initDefaults_TimeData
        next
        my initFields_TimeData
    }
}
jregisterclass {org.allbinary.business.time.TimeData} ::TimeData

namespace eval ::TimeData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TimeData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TimeData::staticGet_instance]
    }
}


