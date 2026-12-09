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

if {[info object isa class ::AbFileNativeUtil]} {
    oo::define ::AbFileNativeUtil superclass ::JObject
} else {
oo::class create ::AbFileNativeUtil {
    superclass ::JObject
}
}

oo::define ::AbFileNativeUtil {
    method initDefaults_AbFileNativeUtil {} {
    }
    method initFields_AbFileNativeUtil {} {
        return
    }

    constructor {} {
        my initDefaults_AbFileNativeUtil
        next
        my initFields_AbFileNativeUtil
    }
    
}
jregisterclass {org.allbinary.logic.io.file.AbFileNativeUtil} ::AbFileNativeUtil

namespace eval ::AbFileNativeUtil {
    proc get {file} {
        return [$file getFile]
    }
}


