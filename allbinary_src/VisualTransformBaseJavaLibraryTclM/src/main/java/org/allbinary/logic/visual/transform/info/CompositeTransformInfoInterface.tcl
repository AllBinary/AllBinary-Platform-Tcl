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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::CompositeTransformInfoInterface]} {
    oo::define ::CompositeTransformInfoInterface superclass ::JObject
} else {
oo::class create ::CompositeTransformInfoInterface {
    superclass ::JObject
}
}

oo::define ::CompositeTransformInfoInterface {
    method initDefaults_CompositeTransformInfoInterface {} {
    }
    method initFields_CompositeTransformInfoInterface {} {
        return
    }
    

    method getTransformInfoInterface {} {
        ::error [jexception AbstractMethodError getTransformInfoInterface]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface} ::CompositeTransformInfoInterface

namespace eval ::CompositeTransformInfoInterface {
}


