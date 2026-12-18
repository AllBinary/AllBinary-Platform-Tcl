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
if {[info object isa class ::PreLogUtil]} {
    oo::define ::PreLogUtil superclass ::JObject
} else {
oo::class create ::PreLogUtil {
    superclass ::JObject
}
}

oo::define ::PreLogUtil {
    method initDefaults_PreLogUtil {} {
    }
    method initFields_PreLogUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.logic.communication.log.PreLogUtil} ::PreLogUtil

namespace eval ::PreLogUtil {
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
    proc put {specialMessage anyType functionName} {
        set className [::PreLogUtil::getClassName $anyType]
        if {[expr {$className eq {}}]} {
            set className [[::CommonStrings::getInstance] jget EMPTY]
        }
        set className [jstr [[[[::StringMaker new] append $className] append [[::CommonSeps::getInstance] jget FORWARD_SLASH]] append [[::StringUtil::getInstance] toString1 $anyType]]]
        set message [[::LogFormatUtil::getInstance] getS $className $functionName $specialMessage]
        [[::PlayN::getInstance] log] debug [string cat [::PreLogUtil::staticGet_LOG_SUCCESS] $message]
    }
    proc putOE {specialMessage anyType functionName exception} {
        set className [::PreLogUtil::getClassName $anyType]
        if {[expr {$className eq {}}]} {
            set className [[::CommonStrings::getInstance] jget EMPTY]
        }
        set className [jstr [[[[::StringMaker new] append $className] append [[::CommonSeps::getInstance] jget FORWARD_SLASH]] append [[::StringUtil::getInstance] toString1 $anyType]]]
        set message [[::LogFormatUtil::getInstance] get $className $functionName $specialMessage $exception]
        [[::PlayN::getInstance] log] error [string cat [::PreLogUtil::staticGet_LOG_SUCCESS] $message] $exception
    }
    proc putS {specialMessage className functionName} {
        set message [[::LogFormatUtil::getInstance] getS $className $functionName $specialMessage]
        [[::PlayN::getInstance] log] debug [string cat [::PreLogUtil::staticGet_LOG_SUCCESS] $message]
    }
    proc putSE {specialMessage className functionName exception} {
        set message [[::LogFormatUtil::getInstance] get $className $functionName $specialMessage $exception]
        [[::PlayN::getInstance] log] error [string cat [::PreLogUtil::staticGet_LOG_SUCCESS] $message] $exception
    }
    proc getClassName {anyType} {
        ::error [jexception UnsupportedOperationException "native method getClassName"]
    }
}


