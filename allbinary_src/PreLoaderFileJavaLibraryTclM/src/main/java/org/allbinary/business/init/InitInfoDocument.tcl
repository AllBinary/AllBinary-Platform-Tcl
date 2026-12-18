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
# package org.allbinary.business.init

if {[info object isa class ::InitInfoDocument]} {
    oo::define ::InitInfoDocument superclass ::JObject
} else {
oo::class create ::InitInfoDocument {
    superclass ::JObject
}
}

oo::define ::InitInfoDocument {
    method initDefaults_InitInfoDocument {} {
        my variable initInfoDocument
        set initInfoDocument {}
    }
    method initFields_InitInfoDocument {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_InitInfoDocument
        next
    }
}
jregisterclass {org.allbinary.business.init.InitInfoDocument} ::InitInfoDocument

namespace eval ::InitInfoDocument {
}


