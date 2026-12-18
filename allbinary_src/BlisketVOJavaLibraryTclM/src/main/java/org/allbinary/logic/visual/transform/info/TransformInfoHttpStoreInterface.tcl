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

if {[info object isa class ::TransformInfoHttpStoreInterface]} {
    oo::define ::TransformInfoHttpStoreInterface superclass ::JObject
} else {
oo::class create ::TransformInfoHttpStoreInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoHttpStoreInterface {
    method initDefaults_TransformInfoHttpStoreInterface {} {
    }
    method initFields_TransformInfoHttpStoreInterface {} {
        return
    }
    

    method setStoreName {value} {
        ::error [jexception AbstractMethodError setStoreName]
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface} ::TransformInfoHttpStoreInterface {::TransformInfoHttpInterface}

namespace eval ::TransformInfoHttpStoreInterface {
}


