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
# package org.allbinary.business.installer

if {[info object isa class ::DeleteCloud]} {
    oo::define ::DeleteCloud superclass ::JObject
} else {
oo::class create ::DeleteCloud {
    superclass ::JObject
}
}

oo::define ::DeleteCloud {
    method initDefaults_DeleteCloud {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_DeleteCloud {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_DeleteCloud
        next
        my initFields_DeleteCloud
    }
    

    method delete {prePath current total} {
        my variable logUtil
        try {
            if {[[::AbIOSystem::getInstance] isType "com.vobject.appengine.java.io"]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                $stringBuffer append $prePath
                set path [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
                set file [::AbFile::createAbFileFromAbPath $path]
                set fileBasicArrayList [[::Directory::getInstance] search $file true]
                set size [$fileBasicArrayList size]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Searched: "
                $stringBuffer append [$path toFileSystemString]
                $stringBuffer append " BasicArrayList: "
                $stringBuffer appendint $size
                set portion [jint [expr {[jdiv $size $total] + 1}]]
                set start [jint [expr {$portion * $current}]]
                set end [jint [expr {$start + $portion}]]
                if {[expr {$end > $size}]} {
                    set end $size
                }
                $stringBuffer append " Section: "
                $stringBuffer appendint $start
                $stringBuffer append " - "
                $stringBuffer appendint $end
                $logUtil putF [jstr $stringBuffer] [self] "initialize()"
                set nextFile {}
                for {set index $start} {[expr {$index < $end}]} {jpostincr index 1} {
                    set nextFile [$fileBasicArrayList get $index]
                    try {
                        if {[expr {[[$nextFile getPath] indexOf [[::FileUploadData::getInstance] jget FILE]] < 0}]} {
                            $nextFile delete
                        }
                    } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    }
                }
                $logUtil putF "Deleted Files From Cloud" [self] "initialize()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Unable to copy installer files into cloud" [self] "initialize()" $e
            return false
        }
    }
}
jregisterclass {org.allbinary.business.installer.DeleteCloud} ::DeleteCloud

namespace eval ::DeleteCloud {
}


