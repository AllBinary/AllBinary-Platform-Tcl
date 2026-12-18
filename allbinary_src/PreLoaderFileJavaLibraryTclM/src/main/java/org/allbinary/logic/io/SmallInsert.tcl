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
# package org.allbinary.logic.io

if {[info object isa class ::SmallInsert]} {
    oo::define ::SmallInsert superclass ::JObject
} else {
oo::class create ::SmallInsert {
    superclass ::JObject
}
}

oo::define ::SmallInsert {
    method initDefaults_SmallInsert {} {
        my variable logUtil commonStrings fileName string
        set logUtil {}
        set commonStrings {}
        set fileName {}
        set string {}
    }
    method initFields_SmallInsert {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {fileName} {
        my initDefaults_SmallInsert
        next
        my initFields_SmallInsert
        my jset fileName $fileName
        my jset string [[::AbFileSystem::getInstance] readAsString $fileName]
    }
    

    method atBeginning {text} {
        try {
            set idFile [::FileOutputStream new [my jget fileName]]
            set idOutData [::DataOutputStream new $idFile]
            $idOutData writeBytes [string cat $text [my jget string]]
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "insertAtBeginning" $e
            }
            return false
        }
    }
    

    method after {text after} {
        my variable string
        try {
            set index [jstringfind $string $after first]
            if {[expr {$index < 0}]} {
                puts [jstr [string cat [string cat [string cat "No such start: " $after] " in: "] $string]]
                return false
            }
            set index [jint [expr {$index + [string length $after]}]]
            set start [jsubstring $string 0 $index]
            set end [jsubstring $string [jint [expr {$index + 1}]] [string length $string]]
            set idFile [::FileOutputStream new [my jget fileName]]
            set idOutData [::DataOutputStream new $idFile]
            $idOutData writeBytes [string cat [string cat $start $text] $end]
            $idOutData close
            $idFile close
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "after" $e
            }
            return false
        }
    }
    

    method atEnd {text} {
        try {
            set idFile [::FileOutputStream new [my jget fileName]]
            set idOutData [::DataOutputStream new $idFile]
            $idOutData writeBytes [string cat [my jget string] $text]
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "insertAtEnd" $e
            }
            return false
        }
    }
}
jregisterclass {org.allbinary.logic.io.SmallInsert} ::SmallInsert

namespace eval ::SmallInsert {
}


