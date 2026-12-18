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

if {[info object isa class ::InitializeCloud]} {
    oo::define ::InitializeCloud superclass ::JObject
} else {
oo::class create ::InitializeCloud {
    superclass ::JObject
}
}

oo::define ::InitializeCloud {
    method initDefaults_InitializeCloud {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InitializeCloud {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InitializeCloud
        next
        my initFields_InitializeCloud
    }
    

    method initialize {cloud overwriteNewer overwriteAll current total} {
        my variable logUtil
        try {
            if {[[::AbIOSystem::getInstance] isType "com.vobject.appengine.java.io"]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                $stringBuffer append $cloud
                $stringBuffer append [[::PATH_GLOBALS::getInstance] jget DATA_PATH]
                set path [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                set realPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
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
                    if {[$nextFile isDirectory]} {
                    } else {
                        [::FileUtil::getInstance] copyToCloud $nextFile $path $realPath $cloud $overwriteNewer $overwriteAll
                    }
                }
                $logUtil putF "Copied Files To Cloud" [self] "initialize()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Unable to copy installer files into cloud" [self] "initialize()" $e
            return false
        }
    }
}
jregisterclass {org.allbinary.business.installer.InitializeCloud} ::InitializeCloud

namespace eval ::InitializeCloud {
    variable CLOUDValue {}
    variable CLOUDSet 0
    proc staticGet_CLOUD {} {
        variable CLOUDValue
        variable CLOUDSet
        if {!$CLOUDSet} {
            set CLOUDSet 1
            set CLOUDValue "cloud/"
        }
        return $CLOUDValue
    }
    proc staticSet_CLOUD {value} {
        variable CLOUDValue
        variable CLOUDSet
        set CLOUDSet 1
        set CLOUDValue $value
    }
    variable CLOUD_UPDATEValue {}
    variable CLOUD_UPDATESet 0
    proc staticGet_CLOUD_UPDATE {} {
        variable CLOUD_UPDATEValue
        variable CLOUD_UPDATESet
        if {!$CLOUD_UPDATESet} {
            set CLOUD_UPDATESet 1
            set CLOUD_UPDATEValue "cloudupdate/"
        }
        return $CLOUD_UPDATEValue
    }
    proc staticSet_CLOUD_UPDATE {value} {
        variable CLOUD_UPDATEValue
        variable CLOUD_UPDATESet
        set CLOUD_UPDATESet 1
        set CLOUD_UPDATEValue $value
    }
}


