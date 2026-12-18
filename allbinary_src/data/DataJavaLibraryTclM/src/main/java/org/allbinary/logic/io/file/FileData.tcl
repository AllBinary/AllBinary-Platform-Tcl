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
# package org.allbinary.logic.io.file

if {[info object isa class ::FileData]} {
    oo::define ::FileData superclass ::JObject
} else {
oo::class create ::FileData {
    superclass ::JObject
}
}

oo::define ::FileData {
    method initDefaults_FileData {} {
        my variable NAME ISFILE ISDIRECTORY ISHIDDEN ISABSOLUTE ROOT_NAME PATH ABSOLUTE_PATH CANONICAL_PATH PARENT MINLEN MAXLEN MAXIMAGEFILESIZE MINIMAGEFILESIZE MAXDOWNLOADABLEFILESIZE MINDOWNLOADABLEFILESIZE
        set NAME {}
        set ISFILE {}
        set ISDIRECTORY {}
        set ISHIDDEN {}
        set ISABSOLUTE {}
        set ROOT_NAME {}
        set PATH {}
        set ABSOLUTE_PATH {}
        set CANONICAL_PATH {}
        set PARENT {}
        set MINLEN 0
        set MAXLEN 0
        set MAXIMAGEFILESIZE 0
        set MINIMAGEFILESIZE 0
        set MAXDOWNLOADABLEFILESIZE 0
        set MINDOWNLOADABLEFILESIZE 0
    }
    method initFields_FileData {} {
        my jset NAME "FILE_NAME"
        my jset ISFILE "FILE_ISFILE"
        my jset ISDIRECTORY "FILE_ISDIRECTORY"
        my jset ISHIDDEN "FILE_ISHIDDEN"
        my jset ISABSOLUTE "FILE_ISABSOLUTE"
        my jset ROOT_NAME "FILE_ROOT_NAME"
        my jset PATH "FILE_PATH"
        my jset ABSOLUTE_PATH "FILE_ABSOLUTE_PATH"
        my jset CANONICAL_PATH "FILE_CANONICAL_PATH"
        my jset PARENT "FILE_PARENT"
        my jset MINLEN 1
        my jset MAXLEN 120
        my jset MAXIMAGEFILESIZE 1048576
        my jset MINIMAGEFILESIZE 32
        my jset MAXDOWNLOADABLEFILESIZE [jint [expr {1048576 * 20}]]
        my jset MINDOWNLOADABLEFILESIZE 1
        return
    }
    
    
    constructor {} {
        my initDefaults_FileData
        next
        my initFields_FileData
    }
}
jregisterclass {org.allbinary.logic.io.file.FileData} ::FileData

namespace eval ::FileData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileData new]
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
        return [::FileData::staticGet_instance]
    }
}


