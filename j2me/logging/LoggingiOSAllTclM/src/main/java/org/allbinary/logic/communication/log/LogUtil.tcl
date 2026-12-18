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
        my variable logFormatUtil
        set logFormatUtil {}
    }
    method initFields_LogUtil {} {
        my jset logFormatUtil [::LogFormatUtil::getInstance]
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
        my put $specialMessage $anyType $functionName $exception
    }
    

    method putF {specialMessage anyType functionName} {
        set className [[::CommonStrings::getInstance] jget EMPTY]
        if {[expr {[jclassname $anyType] ne {}}]} {
            set className [jstringfrom [jstr [[[[::StringMaker new] append [jclassname $anyType]] append [[::CommonSeps::getInstance] jget COLON]] append [::Integer::toHexString [[::TsUtil::getInstance] hashCode1 $anyType]]]]]
        }
        set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
        puts [jstr [::LogUtil::staticGet_LOG_SUCCESS]]
        puts [jstr $message]
    }
    

    method putFS {specialMessage className functionName} {
        set className [jstringfrom [jstr [[[[::StringMaker new] append $className] append [[::CommonSeps::getInstance] jget COLON]] append [::Integer::toHexString [[::TsUtil::getInstance] hashCode1 [my jget anyType]]]]]]
        set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
        puts [jstr [::LogUtil::staticGet_LOG_SUCCESS]]
        puts [jstr $message]
    }
    

    method put {specialMessage anyType functionName exception} {
        set className [[::CommonStrings::getInstance] jget EMPTY]
        if {[expr {[jclassname $anyType] ne {}}]} {
            set className [jstringfrom [jstr [[[[::StringMaker new] append [jclassname $anyType]] append [[::CommonSeps::getInstance] jget COLON]] append [::Integer::toHexString [[::TsUtil::getInstance] hashCode1 $anyType]]]]]
        }
        set message [[my jget logFormatUtil] get $className $functionName $specialMessage $exception]
        puts [jstr [::LogUtil::staticGet_LOG_SUCCESS]]
        puts [jstr $message]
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
    variable LOG_SUCCESSValue {}
    variable LOG_SUCCESSSet 0
    proc staticGet_LOG_SUCCESS {} {
        variable LOG_SUCCESSValue
        variable LOG_SUCCESSSet
        if {!$LOG_SUCCESSSet} {
            set LOG_SUCCESSSet 1
            set LOG_SUCCESSValue "org.allbinary: "
        }
        return $LOG_SUCCESSValue
    }
    proc staticSet_LOG_SUCCESS {value} {
        variable LOG_SUCCESSValue
        variable LOG_SUCCESSSet
        set LOG_SUCCESSSet 1
        set LOG_SUCCESSValue $value
    }
    proc getInstance {} {
        return [::LogUtil::staticGet_instance]
    }
}


