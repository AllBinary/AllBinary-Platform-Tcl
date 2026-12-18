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
# package org.allbinary.logic.communication.log.config.type

if {[info object isa class ::LogConfigTypes]} {
    oo::define ::LogConfigTypes superclass ::JObject
} else {
oo::class create ::LogConfigTypes {
    superclass ::JObject
}
}

oo::define ::LogConfigTypes {
    method initDefaults_LogConfigTypes {} {
    }
    method initFields_LogConfigTypes {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigTypes} ::LogConfigTypes

namespace eval ::LogConfigTypes {
    variable JSP_ERROR_NO_FUNCTIONValue {}
    variable JSP_ERROR_NO_FUNCTIONSet 0
    proc staticGet_JSP_ERROR_NO_FUNCTION {} {
        jclinit
        variable JSP_ERROR_NO_FUNCTIONValue
        variable JSP_ERROR_NO_FUNCTIONSet
        if {!$JSP_ERROR_NO_FUNCTIONSet} {
            set JSP_ERROR_NO_FUNCTIONSet 1
            set JSP_ERROR_NO_FUNCTIONValue "in JSP Not In Function"
        }
        return $JSP_ERROR_NO_FUNCTIONValue
    }
    proc staticSet_JSP_ERROR_NO_FUNCTION {value} {
        jclinit
        variable JSP_ERROR_NO_FUNCTIONValue
        variable JSP_ERROR_NO_FUNCTIONSet
        set JSP_ERROR_NO_FUNCTIONSet 1
        set JSP_ERROR_NO_FUNCTIONValue $value
    }
    variable LOGGINGValue {}
    variable LOGGINGSet 0
    proc staticGet_LOGGING {} {
        jclinit
        variable LOGGINGValue
        variable LOGGINGSet
        if {!$LOGGINGSet} {
            set LOGGINGSet 1
            set LOGGINGValue [::BasicArrayListD new]
        }
        return $LOGGINGValue
    }
    proc staticSet_LOGGING {value} {
        jclinit
        variable LOGGINGValue
        variable LOGGINGSet
        set LOGGINGSet 1
        set LOGGINGValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        ::LogConfigTypes::init
        return
    }
    proc init {} {
        try {
            ::PreLogUtil::put "Initialize LogconfigTypes" "LogConfigTypes" "init()"
            ::LogConfigTypeFactory::getInstance
            set loggingInitInfo [::LoggingInitInfo new]
            set logConfigTypeVector [$loggingInitInfo getTypeList]
            ::PreLogUtil::put [string cat "Number Of Log Configs: " [jstr [$loggingInitInfo getNumberOfLogConfigs]]] "LogConfigTypes" "init()"
            ::PreLogUtil::put [string cat "Number Of Log Config Type Names: " [jstr [$logConfigTypeVector size]]] "LogConfigTypes" "init()"
            [::LogConfigTypes::staticGet_LOGGING] addAllList $logConfigTypeVector
            [::LogConfigTypes::staticGet_LOGGING] add [[::LogConfigTypeFactory::getInstance] jget NETBEANS_MODULE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putSE "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" $e
        }
    }
    proc getInstance {node} {
        set nameValueNode [::DomSearchHelper::getNode [[::LogConfigTypeData::getInstance] jget NAME] [$node getChildNodes]]
        set name [::DomNodeHelper::getTextNodeValue $nameValueNode]
        set descriptionValueNode [::DomSearchHelper::getNodeNoThrow [[::LogConfigTypeData::getInstance] jget DESCRIPTION] [$node getChildNodes]]
        if {[expr {$descriptionValueNode ne {}}]} {
            set description [::DomNodeHelper::getTextNodeValue $descriptionValueNode]
        }
        set availableLogConfigTypes [::LogConfigType::staticGet_availableLogConfigTypes]
        set size [$availableLogConfigTypes size]
        set logConfigType {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set logConfigType [$availableLogConfigTypes get $index]
            if {[expr {[[$logConfigType getName] compareTo $name] == 0}]} {
                return $logConfigType
            }
        }
        ::error [jexception Exception [string cat "No Such LogConfigType: " $name]]
    }
}


