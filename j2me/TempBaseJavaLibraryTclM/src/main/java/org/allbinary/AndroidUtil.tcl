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
# package org.allbinary

if {[info object isa class ::AndroidUtil]} {
    oo::define ::AndroidUtil superclass ::JObject
} else {
oo::class create ::AndroidUtil {
    superclass ::JObject
}
}

oo::define ::AndroidUtil {
    method initDefaults_AndroidUtil {} {
    }
    method initFields_AndroidUtil {} {
        return
    }
    
    constructor {} {
        my initDefaults_AndroidUtil
        next
        my initFields_AndroidUtil
    }
    
    
}
jregisterclass {org.allbinary.AndroidUtil} ::AndroidUtil

namespace eval ::AndroidUtil {
    proc isMemoryRestrictive {} {
        return false
    }
    proc isAndroid {} {
        return false
    }
}


