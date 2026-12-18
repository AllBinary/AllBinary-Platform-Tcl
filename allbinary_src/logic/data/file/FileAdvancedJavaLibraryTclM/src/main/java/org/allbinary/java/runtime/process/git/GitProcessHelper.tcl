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
# package org.allbinary.java.runtime.process.git

#Do not use this instead just skip target, build, Application paths.
if {[info object isa class ::GitProcessHelper]} {
    oo::define ::GitProcessHelper superclass ::JObject
} else {
oo::class create ::GitProcessHelper {
    superclass ::JObject
}
}

oo::define ::GitProcessHelper {
    method initDefaults_GitProcessHelper {} {
        my variable trackedStrings
        set trackedStrings {}
    }
    method initFields_GitProcessHelper {} {
        my jset trackedStrings [::TrackedStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_GitProcessHelper
        next
        my initFields_GitProcessHelper
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        set THIS_IS_SLOW "This is slow consider path exclusion instead"
        $logUtil putF $THIS_IS_SLOW [self] [$commonStrings jget CONSTRUCTOR]
    }
    
    method trackedFiles {args} {
        if {[llength $args] == 2} {
            lassign $args rootAsString pathspec
        return [my trackedFiles $rootAsString $pathspec ".java"]
            return
        }
        if {[llength $args] == 3} {
            lassign $args rootAsString pathspec suffix
        my variable trackedStrings
        set process [[[::ProcessBuilder new [$trackedStrings jget GIT_COMMAND] [$trackedStrings jget CHANGE_DIRECTORY_OPTION] $rootAsString [$trackedStrings jget LIST_FILES_COMMAND] [$trackedStrings jget SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE] [$trackedStrings jget PATHSPEC_SEPARATOR] $pathspec] redirectError [[::ProcessBuilder::staticGet_Redirect] jget INHERIT]] start]
        set output [[$process getInputStream] readAllBytes]
        set exitCode [$process waitFor]
        if {[expr {$exitCode != 0}]} {
            ::error [jexception IllegalStateException [jstr [[[[[::StringMaker new] append "git ls-files failed for "] append $rootAsString] append " with exit code "] appendint $exitCode]]]
        }
        set files [::ArrayList new]
        set start 0
        set relativePath {}
        for {set index 0} {[expr {$index < [$output length]}]} {jpostincr index 1} {
            if {[expr {[jint [$output get $index]] == 0}]} {
                set relativePath [jfromchars $output $start [jint [expr {$index - $start}]] [::StandardCharsets::staticGet_UTF_8]]
                if {[jendswith $relativePath $suffix]} {
                    $files add $relativePath
                }
                set start [jint [expr {$index + 1}]]
            }
        }
        return $files
            return
        }
        return [next {*}$args]
    }
    
    

    method isTracked {file} {
        my variable trackedStrings
        try {
            set nativeFile [::AbFileNativeUtil::get $file]
            set parentFile [$nativeFile getParentFile]
            set process [[[::ProcessBuilder new [$trackedStrings jget GIT_COMMAND] [$trackedStrings jget CHANGE_DIRECTORY_OPTION] [$parentFile getPath] [$trackedStrings jget LIST_FILES_COMMAND] [$trackedStrings jget ERROR_UNMATCH_OPTION] [$trackedStrings jget PATHSPEC_SEPARATOR] [$nativeFile getName]] redirectErrorStream true] start]
            [$process getInputStream] readAllBytes
            return [expr {[$process waitFor] == 0}]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
}
jregisterclass {org.allbinary.java.runtime.process.git.GitProcessHelper} ::GitProcessHelper

namespace eval ::GitProcessHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GitProcessHelper new]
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
        return [::GitProcessHelper::staticGet_instance]
    }
}


