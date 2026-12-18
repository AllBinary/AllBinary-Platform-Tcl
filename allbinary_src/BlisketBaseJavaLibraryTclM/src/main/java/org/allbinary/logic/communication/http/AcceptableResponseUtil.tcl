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
# package org.allbinary.logic.communication.http

if {[info object isa class ::AcceptableResponseUtil]} {
    oo::define ::AcceptableResponseUtil superclass ::JObject
} else {
oo::class create ::AcceptableResponseUtil {
    superclass ::JObject
}
}

oo::define ::AcceptableResponseUtil {
    method initDefaults_AcceptableResponseUtil {} {
        my variable candidateVector tagNameVector
        set candidateVector {}
        set tagNameVector {}
    }
    method initFields_AcceptableResponseUtil {} {
        my jset candidateVector [::BasicArrayListD new]
        my jset tagNameVector [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_AcceptableResponseUtil
        next
        my initFields_AcceptableResponseUtil
    }
    
    
    

    method get {index} {
        return [[my jget candidateVector] get $index]
    }
    

    method getTagName {index} {
        return [[my jget tagNameVector] get $index]
    }
    

    method size {} {
        return [[my jget candidateVector] size]
    }
}
jregisterclass {org.allbinary.logic.communication.http.AcceptableResponseUtil} ::AcceptableResponseUtil

namespace eval ::AcceptableResponseUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        jclinit
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AcceptableResponseUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        jclinit
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        [::TsUtil::getInstance] hashCode1 [[::AcceptableResponseFactory::getInstance] jget HTML]
        return
    }
    proc getInstance {} {
        return [::AcceptableResponseUtil::staticGet_instance]
    }
}


