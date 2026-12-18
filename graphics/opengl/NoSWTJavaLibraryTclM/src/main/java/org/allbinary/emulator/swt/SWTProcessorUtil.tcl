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
# package org.allbinary.emulator.swt

if {[info object isa class ::SWTProcessorUtil]} {
    oo::define ::SWTProcessorUtil superclass ::JObject
} else {
oo::class create ::SWTProcessorUtil {
    superclass ::JObject
}
}

oo::define ::SWTProcessorUtil {
    method initDefaults_SWTProcessorUtil {} {
        my variable swtProcessor
        set swtProcessor {}
    }
    method initFields_SWTProcessorUtil {} {
        my jset swtProcessor [::SWTProcessor::getInstance]
        return
    }

    constructor {} {
        my initDefaults_SWTProcessorUtil
        next
        my initFields_SWTProcessorUtil
    }
    
}
jregisterclass {org.allbinary.emulator.swt.SWTProcessorUtil} ::SWTProcessorUtil

namespace eval ::SWTProcessorUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SWTProcessorUtil new]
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
        return [::SWTProcessorUtil::staticGet_instance]
    }
}


