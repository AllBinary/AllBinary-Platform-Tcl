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
# package org.allbinary.logic.communication.log

#ActualPlatform
if {[info object isa class ::LogUtil]} {
    oo::define ::LogUtil superclass ::JObject
} else {
oo::class create ::LogUtil {
    superclass ::JObject
}
}

oo::define ::LogUtil {
    method initDefaults_LogUtil {} {
        my variable logFormatUtil LABEL LOG_SUCCESS
        set logFormatUtil {}
        set LABEL {}
        set LOG_SUCCESS {}
    }
    method initFields_LogUtil {} {
        my jset logFormatUtil [::LogFormatUtil::getInstance]
        my jset LABEL "org.allbinary"
        my jset LOG_SUCCESS "org.allbinary: "
        return
    }
    
    
    constructor {} {
        my initDefaults_LogUtil
        next
        my initFields_LogUtil
    }
    

    method putL {log} {
        set specialMessage [$log getSpecialMessage]
        set anyType [$log getObject]
        set functionName [$log getFunctionName]
        set exception [$log getThrowable]
        if {[expr {$log ne {}}]} {
            my put $specialMessage $anyType $functionName $exception
        }
    }
    

    method putF {specialMessage anyType functionName} {
    }
    

    method putFS {specialMessage className functionName} {
    }
    

    method put {specialMessage anyType functionName exception} {
        my variable LABEL
        set className $LABEL
        set className [jclassname $anyType]
        set message [[my jget logFormatUtil] get $className $functionName $specialMessage $exception]
        [[::android::staticGet_util] jget Log] i $LABEL [string cat [my jget LOG_SUCCESS] $message]
    }
}
jregisterclass {org.allbinary.logic.communication.log.LogUtil} ::LogUtil

namespace eval ::LogUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogUtil new]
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
        return [::LogUtil::staticGet_instance]
    }
}


