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
# package org.allbinary

if {[info object isa class ::AvianUtil]} {
    oo::define ::AvianUtil superclass ::JObject
} else {
oo::class create ::AvianUtil {
    superclass ::JObject
}
}

oo::define ::AvianUtil {
    method initDefaults_AvianUtil {} {
    }
    method initFields_AvianUtil {} {
        return
    }

    constructor {} {
        my initDefaults_AvianUtil
        next
        my initFields_AvianUtil
    }
    
}
jregisterclass {org.allbinary.AvianUtil} ::AvianUtil

namespace eval ::AvianUtil {
    proc isAvian {} {
        return false
    }
}


