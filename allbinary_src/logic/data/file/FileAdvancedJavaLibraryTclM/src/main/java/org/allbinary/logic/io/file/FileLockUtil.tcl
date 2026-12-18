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

if {[info object isa class ::FileLockUtil]} {
    oo::define ::FileLockUtil superclass ::JObject
} else {
oo::class create ::FileLockUtil {
    superclass ::JObject
}
}

oo::define ::FileLockUtil {
    method initDefaults_FileLockUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_FileLockUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_FileLockUtil
        next
        my initFields_FileLockUtil
    }
    

    method getAll {vector isReturnOnFailure} {
        my variable logUtil
        set fileLockVector [::BasicArrayListD new]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set file [$vector get $index]
            set fileLock [my getLock $file]
            if {[expr {$fileLock ne {}}]} {
                $logUtil putF [string cat "File Lock Obtained: " [$file getAbsolutePath]] [self] "getAll"
                $fileLockVector add $fileLock
            } elseif {$isReturnOnFailure} {
                $logUtil putF [string cat "Total Locks Obtained: " [jstr [$fileLockVector size]]] [self] "getAll"
                return $fileLockVector
            }
        }
        $logUtil putF [string cat "Total Locks Obtained: " [jstr [$fileLockVector size]]] [self] "getAll"
        return $fileLockVector
    }
    

    method getAllPossible {vector} {
        return [my getAll $vector false]
    }
    

    method getAllOrNone {vector} {
        set fileLockVector [my getAll $vector true]
        if {[expr {[$vector size] != [$fileLockVector size]}]} {
            return [::BasicArrayListD new]
        } else {
            return $fileLockVector
        }
    }
    
    method getLock {args} {
        if {[llength $args] == 1 && [joverload $args {AbFile}]} {
            lassign $args file
        try {
            return [my getLock [::AbFileOutputStream::createFromAbFileAppend $file true]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Exception returns null" [self] "getLock" $e
            return {}
        } finally {
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbFileOutputStream}]} {
            lassign $args fileOutputStream
        my variable logUtil
        try {
            set fileLock [my getLock [$fileOutputStream getChannel]]
            return $fileLock
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Exception returns null" [self] "getLock" $e
            return {}
        } finally {
            $logUtil putF "Finally - Closing FileOutputStream" [self] "getLock"
            [::StreamUtil::getInstance] close $fileOutputStream
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {FileChannel}]} {
            lassign $args fileChannel
        my variable logUtil
        try {
            set fileLock [$fileChannel tryLock]
            return $fileLock
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Exception returns null" [self] "getLock" $e
            return {}
        } finally {
            $logUtil putF "Finally - Closing FileChannel" [self] "getLock"
            $fileChannel close
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.io.file.FileLockUtil} ::FileLockUtil

namespace eval ::FileLockUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileLockUtil new]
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
        return [::FileLockUtil::staticGet_instance]
    }
}


