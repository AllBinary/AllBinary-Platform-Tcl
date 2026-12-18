# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic.io.file

#J2SEForJ2ME
if {[info object isa class ::AbFileSystem]} {
    oo::define ::AbFileSystem superclass ::JObject
} else {
oo::class create ::AbFileSystem {
    superclass ::JObject
}
}

oo::define ::AbFileSystem {
    method initDefaults_AbFileSystem {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_AbFileSystem {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_AbFileSystem
        next
        my initFields_AbFileSystem
    }
    
    

    method isDirectoryOrFile {path} {
        set file [::File new $path]
        return [expr {[$file isDirectory] || [$file isFile]}]
    }
    

    method isDirectory {path} {
        return [[::File new $path] isDirectory]
    }
    

    method getFilesAsStringArrayForPath {currentDirPath} {
        set file [::File new $currentDirPath]
        if {[$file exists]} {
            return [$file list]
        } else {
            return [[::StringUtil::getInstance] getArrayInstance]
        }
    }
    
    method readAsString {args} {
        if {[llength $args] == 1} {
            lassign $args fileName
        set bytes [jarray 1000000 0 {BYTE}]
        return [my readAsString $fileName $bytes]
            return
        }
        if {[llength $args] == 2} {
            lassign $args fileName bytes
        set closeable [[::NullUtil::getInstance] jget NULL_OBJECT]
        try {
            set idFile [::FileInputStream new $fileName]
            set closeable $idFile
            set size [$idFile read $bytes]
            if {[expr {$size > 0}]} {
                return [jfromchars $bytes 0 $size]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "readAsString" $e
        } finally {
            my close $closeable
        }
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
            return
        }
        return [next {*}$args]
    }
    
    

    method close {closeable} {
        my variable commonStrings
        try {
            if {[expr {$closeable ne {}}]} {
                set inputStream $closeable
                $inputStream close
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CLOSE] $e
            return false
        }
    }
    
}
jregisterclass {org.allbinary.logic.io.file.AbFileSystem} ::AbFileSystem

namespace eval ::AbFileSystem {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbFileSystem new]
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
        return [::AbFileSystem::staticGet_instance]
    }
    proc main {args} {
        set isDirectory [[::AbFileSystem::getInstance] isDirectory "c:"]
        puts [jstr [string cat "isDirectory: " [jstr $isDirectory]]]
    }
}


