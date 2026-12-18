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

if {[info object isa class ::LineReader]} {
    oo::define ::LineReader superclass ::JObject
} else {
oo::class create ::LineReader {
    superclass ::JObject
}
}

oo::define ::LineReader {
    method initDefaults_LineReader {} {
        my variable logUtil commonStrings fileName string index idFile idData
        set logUtil {}
        set commonStrings {}
        set fileName {}
        set string {}
        set index 0
        set idFile {}
        set idData {}
    }
    method initFields_LineReader {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset index 0
        
        
        return
    }
    
    constructor {fileName} {
        my initDefaults_LineReader
        next
        my initFields_LineReader
        try {
            set bytes [jarray 100000 0 {BYTE}]
            my jset fileName $fileName
            my jset idFile [::AbFileInputStream new $fileName]
            [my jget idFile] read $bytes
            my jset string [jstringfrom $bytes]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [string cat "File: " $fileName] [self] "LineReader" $e
            if {1} {
            }
        }
    }
    

    method hasNext {} {
        try {
            set nextIndex [jstringfind [my jget string] [[::CommonSeps::getInstance] jget NEW_LINE] first [my jget index]]
            if {[expr {$nextIndex == [expr {-1}]}]} {
                return false
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "hasNext" $e
            if {1} {
            }
            return false
        }
    }
    

    method next {} {
        my variable string index
        try {
            set nextIndex [jstringfind $string [[::CommonSeps::getInstance] jget NEW_LINE] first $index]
            if {[expr {$nextIndex == [expr {-1}]}]} {
                ::error [jexception Exception "next() should have been called first"]
            }
            set temp [jsubstring $string $index $nextIndex]
            my jset index [jint [expr {$nextIndex + 1}]]
            return $temp
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "next" $e
            if {1} {
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.io.LineReader} ::LineReader

namespace eval ::LineReader {
}


