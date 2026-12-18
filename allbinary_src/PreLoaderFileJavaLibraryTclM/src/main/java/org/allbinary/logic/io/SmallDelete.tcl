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

if {[info object isa class ::SmallDelete]} {
    oo::define ::SmallDelete superclass ::JObject
} else {
oo::class create ::SmallDelete {
    superclass ::JObject
}
}

oo::define ::SmallDelete {
    method initDefaults_SmallDelete {} {
        my variable logUtil commonStrings fileName string
        set logUtil {}
        set commonStrings {}
        set fileName {}
        set string {}
    }
    method initFields_SmallDelete {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {fileName} {
        my initDefaults_SmallDelete
        next
        my initFields_SmallDelete
        my jset fileName $fileName
        my jset string [[::AbFileSystem::getInstance] readAsString $fileName]
    }
    

    method deleteAtStart {start end} {
        my variable string
        try {
            set beginIndex 0
            set endIndex 0
            set beginIndex [jstringfind $string $start first]
            set endIndex [jstringfind $string $end first]
            if {[expr {[expr {[expr {[expr {[expr {$endIndex > $beginIndex}] && [expr {$beginIndex >= 0}]}] && [expr {$endIndex >= 0}]}] && [expr {$beginIndex < 10}]}] && [expr {$endIndex < 525}]}]} {
                set text [jsubstring $string $endIndex [string length $string]]
                set idFile [::FileOutputStream new [my jget fileName]]
                set idOutData [::DataOutputStream new $idFile]
                $idOutData writeBytes $text
                return true
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "deleteAtStart" $e
            }
            return false
        }
    }
    

    method deleteBetween {start end newText} {
        my variable string
        try {
            set beginIndex 0
            set endIndex 0
            set beginIndex [jstringfind $string $start first]
            set endIndex [jstringfind $string $end first]
            if {[expr {[expr {[expr {[expr {[expr {$endIndex > $beginIndex}] && [expr {$beginIndex >= 0}]}] && [expr {$endIndex >= 0}]}] && [expr {$beginIndex < 50}]}] && [expr {$endIndex < 425}]}]} {
                set newStart [jsubstring $string 0 $beginIndex]
                set text [jsubstring $string [jint [expr {$endIndex + [string length $end]}]] [string length $string]]
                set idFile [::FileOutputStream new [my jget fileName]]
                set idOutData [::DataOutputStream new $idFile]
                $idOutData writeBytes [string cat [string cat $newStart $newText] $text]
                return true
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "deleteAtStart" $e
            }
            return false
        }
    }
}
jregisterclass {org.allbinary.logic.io.SmallDelete} ::SmallDelete

namespace eval ::SmallDelete {
}


