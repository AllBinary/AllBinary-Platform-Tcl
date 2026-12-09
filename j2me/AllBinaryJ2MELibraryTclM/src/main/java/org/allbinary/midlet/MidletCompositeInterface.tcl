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
# package org.allbinary.midlet

if {[info object isa class ::MidletCompositeInterface]} {
    oo::define ::MidletCompositeInterface superclass ::JObject
} else {
oo::class create ::MidletCompositeInterface {
    superclass ::JObject
}
}

oo::define ::MidletCompositeInterface {
    method initDefaults_MidletCompositeInterface {} {
    }
    method initFields_MidletCompositeInterface {} {
        return
    }
    

    method setMidlet {midlet} {
        ::error [jexception AbstractMethodError setMidlet]
    }
    

    method getMidlet {} {
        ::error [jexception AbstractMethodError getMidlet]
    }
    

    method getDisplayable {} {
        ::error [jexception AbstractMethodError getDisplayable]
    }
}
jregisterclass {org.allbinary.midlet.MidletCompositeInterface} ::MidletCompositeInterface

namespace eval ::MidletCompositeInterface {
}


