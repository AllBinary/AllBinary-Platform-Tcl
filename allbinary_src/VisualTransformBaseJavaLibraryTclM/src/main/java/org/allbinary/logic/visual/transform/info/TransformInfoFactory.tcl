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

if {[info object isa class ::TransformInfoFactory]} {
    oo::define ::TransformInfoFactory superclass ::JObject
} else {
oo::class create ::TransformInfoFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoFactory {
    method initDefaults_TransformInfoFactory {} {
    }
    method initFields_TransformInfoFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoFactory} ::TransformInfoFactory

namespace eval ::TransformInfoFactory {
}


