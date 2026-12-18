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
# package org.allbinary.logic.io.file.directory

if {[info object isa class ::TrackedStrings]} {
    oo::define ::TrackedStrings superclass ::JObject
} else {
oo::class create ::TrackedStrings {
    superclass ::JObject
}
}

oo::define ::TrackedStrings {
    method initDefaults_TrackedStrings {} {
        my variable TARGET_PATH_WINDOWS TARGET_PATH_UNIX HTML_TEMP APPLICATION APP GIT_COMMAND CHANGE_DIRECTORY_OPTION LIST_FILES_COMMAND ERROR_UNMATCH_OPTION PATHSPEC_SEPARATOR SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE
        set TARGET_PATH_WINDOWS {}
        set TARGET_PATH_UNIX {}
        set HTML_TEMP {}
        set APPLICATION {}
        set APP {}
        set GIT_COMMAND {}
        set CHANGE_DIRECTORY_OPTION {}
        set LIST_FILES_COMMAND {}
        set ERROR_UNMATCH_OPTION {}
        set PATHSPEC_SEPARATOR {}
        set SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE {}
    }
    method initFields_TrackedStrings {} {
        my jset TARGET_PATH_WINDOWS "\\target\\"
        my jset TARGET_PATH_UNIX "/target/"
        my jset HTML_TEMP "HTMLTemp"
        my jset APPLICATION "Application"
        my jset APP "\\app"
        my jset GIT_COMMAND "git"
        my jset CHANGE_DIRECTORY_OPTION "-C"
        my jset LIST_FILES_COMMAND "ls-files"
        my jset ERROR_UNMATCH_OPTION "--error-unmatch"
        my jset PATHSPEC_SEPARATOR "--"
        my jset SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE "-z"
        return
    }

    constructor {} {
        my initDefaults_TrackedStrings
        next
        my initFields_TrackedStrings
    }
    
}
jregisterclass {org.allbinary.logic.io.file.directory.TrackedStrings} ::TrackedStrings

namespace eval ::TrackedStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TrackedStrings new]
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
        return [::TrackedStrings::staticGet_instance]
    }
}


