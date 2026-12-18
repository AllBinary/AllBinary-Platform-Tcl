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
        my variable logger logFormatUtil
        set logger {}
        set logFormatUtil {}
    }
    method initFields_LogUtil {} {
        my jset logger [::Logger::getLogger [{::LogUtil} getName]]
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
        my put $specialMessage $anyType $functionName [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    

    method putFS {specialMessage className functionName} {
        my putS $specialMessage $className $functionName [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    

    method put {specialMessage anyType functionName exception} {
        my variable logger
        try {
            set className [[::CommonStrings::getInstance] jget EMPTY]
            set clazz [jclassname $anyType]
            if {[expr {[$clazz getName] ne {}}]} {
                set className [$clazz getName]
            }
            set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
            if {[expr {$exception ne {}}]} {
                $logger log [::Level::staticGet_SEVERE] $message $exception
            } else {
                $logger log [::Level::staticGet_INFO] $message
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
    

    method putS {specialMessage className functionName exception} {
        my variable logger
        try {
            set message [[my jget logFormatUtil] getS $className $functionName $specialMessage]
            if {[expr {$exception ne {}}]} {
                $logger log [::Level::staticGet_SEVERE] $message $exception
            } else {
                $logger log [::Level::staticGet_INFO] $message
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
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


