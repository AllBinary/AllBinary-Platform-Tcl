# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::FileUtil2]} {
    oo::define ::FileUtil2 superclass ::JObject
} else {
oo::class create ::FileUtil2 {
    superclass ::JObject
}
}

oo::define ::FileUtil2 {
    method initDefaults_FileUtil2 {} {
        my variable logUtil commonStrings streamUtil
        set logUtil {}
        set commonStrings {}
        set streamUtil {}
    }
    method initFields_FileUtil2 {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset streamUtil [::StreamUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_FileUtil2
        next
        my initFields_FileUtil2
    }
    

    method loadFileAsList {file max byteArray1} {
        my variable commonStrings
        set inputStream {}
        try {
            set inputStream [::AbFileInputStream::createFromAbFile $file]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget ADD] $e
        }
        return [[::SimpleFileUtil::getInstance] loadFileAsList $inputStream $max $byteArray1]
    }
}
jregisterclass {org.allbinary.logic.io.file.FileUtil2} ::FileUtil2

namespace eval ::FileUtil2 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileUtil2 new]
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
        return [::FileUtil2::staticGet_instance]
    }
}


