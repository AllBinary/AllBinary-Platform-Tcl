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
# package org.allbinary.persistance

if {[info object isa class ::PlatformRecordIdUtil]} {
    oo::define ::PlatformRecordIdUtil superclass ::JObject
} else {
oo::class create ::PlatformRecordIdUtil {
    superclass ::JObject
}
}

oo::define ::PlatformRecordIdUtil {
    method initDefaults_PlatformRecordIdUtil {} {
        my variable PLATFORM_SHORT_NAME
        set PLATFORM_SHORT_NAME {}
    }
    method initFields_PlatformRecordIdUtil {} {
        my jset PLATFORM_SHORT_NAME "HTML"
        return
    }

    constructor {} {
        my initDefaults_PlatformRecordIdUtil
        next
        my initFields_PlatformRecordIdUtil
    }
    
    

    method getRecordId {abeClientInformation baseRecordId} {
        return [jstr [[[[[::StringMaker new] append [$abeClientInformation toShortString]] append [[::CommonSeps::getInstance] jget UNDERSCORE]] append [my jget PLATFORM_SHORT_NAME]] append $baseRecordId]]
    }
}
jregisterclass {org.allbinary.persistance.PlatformRecordIdUtil} ::PlatformRecordIdUtil

namespace eval ::PlatformRecordIdUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PlatformRecordIdUtil new]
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
        return [::PlatformRecordIdUtil::staticGet_instance]
    }
}


