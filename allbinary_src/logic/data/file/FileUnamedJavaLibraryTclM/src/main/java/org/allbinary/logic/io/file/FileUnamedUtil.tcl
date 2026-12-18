# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::FileUnamedUtil]} {
    oo::define ::FileUnamedUtil superclass ::JObject
} else {
oo::class create ::FileUnamedUtil {
    superclass ::JObject
}
}

oo::define ::FileUnamedUtil {
    method initDefaults_FileUnamedUtil {} {
        my variable commonSeps
        set commonSeps {}
    }
    method initFields_FileUnamedUtil {} {
        my jset commonSeps [::CommonSeps::getInstance]
        return
    }

    constructor {} {
        my initDefaults_FileUnamedUtil
        next
        my initFields_FileUnamedUtil
    }
    
    

    method process {string} {
        my variable commonSeps
        set simplifiedString [string tolower $string]
        set simplifiedString [jreplace $simplifiedString [$commonSeps jget SPACE] [$commonSeps jget UNDERSCORE]]
        set simplifiedString [jreplace $simplifiedString [$commonSeps jget DASH] [$commonSeps jget UNDERSCORE]]
        return $simplifiedString
    }
}
jregisterclass {org.allbinary.logic.io.file.FileUnamedUtil} ::FileUnamedUtil

namespace eval ::FileUnamedUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileUnamedUtil new]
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
        return [::FileUnamedUtil::staticGet_instance]
    }
}


