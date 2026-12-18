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
# package org.allbinary.logic.java

#import org.omg.CosNaming.NamingContext;
if {[info object isa class ::JNDIUtil]} {
    oo::define ::JNDIUtil superclass ::JObject
} else {
oo::class create ::JNDIUtil {
    superclass ::JObject
}
}

oo::define ::JNDIUtil {
    method initDefaults_JNDIUtil {} {
    }
    method initFields_JNDIUtil {} {
        return
    }

    constructor {} {
        my initDefaults_JNDIUtil
        next
        my initFields_JNDIUtil
    }
}
jregisterclass {org.allbinary.logic.java.JNDIUtil} ::JNDIUtil

namespace eval ::JNDIUtil {
}


