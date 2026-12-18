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
# package org.allbinary.logic.communication.log.config

if {[info object isa class ::LoggingInitInfo]} {
    oo::define ::LoggingInitInfo superclass ::JObject
} else {
oo::class create ::LoggingInitInfo {
    superclass ::JObject
}
}

oo::define ::LoggingInitInfo {
    method initDefaults_LoggingInitInfo {} {
    }
    method initFields_LoggingInitInfo {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
    

    method isValid {} {
        try {
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    
    
    
    
    

    method getNumberOfLogConfigs {} {
        return [[::LoggingInitInfo::staticGet_logConfigInfoList] size]
    }
    

    method toString {} {
        try {
            set document [::LoggingInitInfo::getDoc]
            return [::XmlDocumentHelper::toString1 $document]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return "Error"
        }
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.LoggingInitInfo} ::LoggingInitInfo

namespace eval ::LoggingInitInfo {
    variable INITFILENAMEValue {}
    variable INITFILENAMESet 0
    proc staticGet_INITFILENAME {} {
        variable INITFILENAMEValue
        variable INITFILENAMESet
        if {!$INITFILENAMESet} {
            set INITFILENAMESet 1
            set INITFILENAMEValue "logConfig.xml"
        }
        return $INITFILENAMEValue
    }
    proc staticSet_INITFILENAME {value} {
        variable INITFILENAMEValue
        variable INITFILENAMESet
        set INITFILENAMESet 1
        set INITFILENAMEValue $value
    }
    variable PACKAGEValue {}
    variable PACKAGESet 0
    proc staticGet_PACKAGE {} {
        variable PACKAGEValue
        variable PACKAGESet
        if {!$PACKAGESet} {
            set PACKAGESet 1
            set PACKAGEValue [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        }
        return $PACKAGEValue
    }
    proc staticSet_PACKAGE {value} {
        variable PACKAGEValue
        variable PACKAGESet
        set PACKAGESet 1
        set PACKAGEValue $value
    }
    variable logConfigInfoListValue {}
    variable logConfigInfoListSet 0
    proc staticGet_logConfigInfoList {} {
        variable logConfigInfoListValue
        variable logConfigInfoListSet
        if {!$logConfigInfoListSet} {
            set logConfigInfoListSet 1
            set logConfigInfoListValue {}
        }
        return $logConfigInfoListValue
    }
    proc staticSet_logConfigInfoList {value} {
        variable logConfigInfoListValue
        variable logConfigInfoListSet
        set logConfigInfoListSet 1
        set logConfigInfoListValue $value
    }
    variable hasReadValue {}
    variable hasReadSet 0
    proc staticGet_hasRead {} {
        variable hasReadValue
        variable hasReadSet
        if {!$hasReadSet} {
            set hasReadSet 1
            set hasReadValue false
        }
        return $hasReadValue
    }
    proc staticSet_hasRead {value} {
        variable hasReadValue
        variable hasReadSet
        set hasReadSet 1
        set hasReadValue $value
    }
    proc getDoc {} {
        set path [string cat [::URLGLOBALS::getWebappPath] [::LoggingInitInfo::staticGet_PACKAGE]]
        set FILEABPATH [::AbPath new $path [::LoggingInitInfo::staticGet_INITFILENAME]]
        set file [::AbFile::createAbFileFromAbPath $FILEABPATH]
        set document [::DomDocumentHelper::create [::AbFileLocalInputStream new $file]]
        return $document
    }
    proc write {} {
        try {
            ::LoggingInitInfo::staticSet_hasRead false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    proc read {} {
        try {
            set document [::LoggingInitInfo::getDoc]
            set logConfigsNodeList [$document getElementsByTagName [[::LogConfigsData::getInstance] jget NAME]]
            set logConfigsNode [$logConfigsNodeList item 0]
            set logConfigNodeVector [::DomSearchHelper::getAllNodes [[::LogConfigData::getInstance] jget NAME] [$logConfigsNode getChildNodes]]
            ::LoggingInitInfo::staticSet_logConfigInfoList [::BasicArrayListD new]
            set size [$logConfigNodeVector size]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set node [$logConfigNodeVector get $i]
                set logConfigInfo [::LogConfig new $node]
                [::LoggingInitInfo::staticGet_logConfigInfoList] add $logConfigInfo
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    proc setHasRead {value} {
        ::LoggingInitInfo::staticSet_hasRead $value
    }
    proc updateIfNeeded {} {
        if {[expr {![::LoggingInitInfo::staticGet_hasRead]}]} {
            ::LoggingInitInfo::read
            ::LoggingInitInfo::staticSet_hasRead true
            if {[expr {[::LoggingInitInfo::staticGet_logConfigInfoList] eq {}}]} {
                ::error [jexception Exception "Read Failed"]
            }
        }
    }
    proc set {logConfigInfoVector} {
        ::LoggingInitInfo::staticSet_logConfigInfoList $logConfigInfoVector
    }
    proc get {} {
        ::LoggingInitInfo::updateIfNeeded
        return [::LoggingInitInfo::staticGet_logConfigInfoList]
    }
    proc getTypeNameList {} {
        ::LoggingInitInfo::updateIfNeeded
        set allLogTypeVector [::BasicArrayListD new]
        set size [[::LoggingInitInfo::staticGet_logConfigInfoList] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set logConfigInfo [[[::LoggingInitInfo::staticGet_logConfigInfoList] jget objectArray] get $index]
            set logTypeVector [$logConfigInfo getTypeVector]
            if {[$logConfigInfo isEnabled]} {
                $allLogTypeVector addAllList $logTypeVector
            }
        }
        return $allLogTypeVector
    }
    proc getTypeList {} {
        ::LoggingInitInfo::updateIfNeeded
        set allLogTypeVector [::BasicArrayListD new]
        set size [[::LoggingInitInfo::staticGet_logConfigInfoList] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set logConfigInfo [[[::LoggingInitInfo::staticGet_logConfigInfoList] jget objectArray] get $index]
            set logTypeVector [$logConfigInfo getTypeVector]
            if {[$logConfigInfo isEnabled]} {
                $allLogTypeVector addAllList $logTypeVector
            }
        }
        return $allLogTypeVector
    }
}


