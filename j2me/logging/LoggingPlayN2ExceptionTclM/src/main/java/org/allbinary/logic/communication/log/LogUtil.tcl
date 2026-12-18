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
        my variable logFormatUtil LOG_SUCCESS
        set logFormatUtil {}
        set LOG_SUCCESS {}
    }
    method initFields_LogUtil {} {
        my jset logFormatUtil [::LogFormatUtil::getInstance]
        my jset LOG_SUCCESS "org.allbinary: "
        return
    }
    
    
    constructor {} {
        my initDefaults_LogUtil
        next
        my initFields_LogUtil
    }
    

    method putL {log} {
        if {[expr {$log eq {}}]} {
            return
        }
        set specialMessage [$log getSpecialMessage]
        set anyType [$log getObject]
        set functionName [$log getFunctionName]
        set exception [$log getThrowable]
        my put $specialMessage $anyType $functionName $exception
    }
    

    method putF {specialMessage anyType functionName} {
        set className [::PreLogUtil::getClassName $anyType]
        if {[expr {$className eq {}}]} {
            set className [[::CommonStrings::getInstance] jget EMPTY]
        }
        set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
        set playN [::PlayN::getInstance]
        [$playN log] debug [string cat [my jget LOG_SUCCESS] $message]
    }
    

    method putFS {specialMessage className functionName} {
        set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
        set playN [::PlayN::getInstance]
        [$playN log] debug [string cat [my jget LOG_SUCCESS] $message]
    }
    

    method put {specialMessage anyType functionName exception} {
        my variable LOG_SUCCESS
        set className [::PreLogUtil::getClassName $anyType]
        if {[expr {$className eq {}}]} {
            set className [[::CommonStrings::getInstance] jget EMPTY]
        }
        set message [[my jget logFormatUtil] get $className $functionName $specialMessage $exception]
        set playN [::PlayN::getInstance]
        if {[expr {$exception ne {}}]} {
            [$playN log] error [string cat $LOG_SUCCESS $message] $exception
        } else {
            [$playN log] debug [string cat $LOG_SUCCESS $message]
        }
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


