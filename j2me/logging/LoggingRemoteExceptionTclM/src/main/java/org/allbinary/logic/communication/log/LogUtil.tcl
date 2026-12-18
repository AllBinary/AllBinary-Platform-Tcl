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
        my variable MESSAGE isFirstException timeDelayHelper abeClientInformation stringBuffer
        set MESSAGE {}
        set isFirstException false
        set timeDelayHelper {}
        set abeClientInformation {}
        set stringBuffer {}
    }
    method initFields_LogUtil {} {
        my jset MESSAGE "message"
        my jset isFirstException true
        my jset timeDelayHelper [::TimeDelayHelper new 200000]
        
        my jset stringBuffer [::StringMaker new]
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
    }
    

    method putFS {specialMessage className functionName} {
    }
    

    method put {specialMessage anyType functionName exception} {
        my variable isFirstException abeClientInformation stringBuffer
        if {[expr {$exception ne {}}]} {
            if {[expr {[[jclassname $exception] compareTo [{::XmlRpcException} getName]] == 0}]} {
                return
            }
            if {[expr {[[jclassname $exception] compareTo [{::IOException} getName]] == 0}]} {
                return
            }
            if {[expr {$isFirstException || [[my jget timeDelayHelper] isTimeTNT]}]} {
                set className [[::CommonStrings::getInstance] jget EMPTY]
                my jset isFirstException false
                if {[expr {[expr {$anyType ne {}}] && [expr {[jclassname $anyType] ne {}}]}]} {
                    set className [jstringfrom [jclassname $anyType]]
                }
                set message [[::LogFormatUtil::getInstance] get $className $functionName $specialMessage $exception]
                try {
                    puts [jstr "Eeeek"]
                    if {[expr {$abeClientInformation eq {}}]} {
                        ::error [jexception RuntimeException {}]
                    }
                    set hashtable [$abeClientInformation toHashtable]
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append $message
                    $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
                    $stringBuffer append [[::SpecialMessageUtil::getInstance] get]
                    $hashtable put [my jget MESSAGE] [jstr $stringBuffer]
                    [::XmlRpcRemoteLogClient new $abeClientInformation] get $hashtable
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    puts [jstr "Exception"]
                    $e printStackTrace
                }
            }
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


