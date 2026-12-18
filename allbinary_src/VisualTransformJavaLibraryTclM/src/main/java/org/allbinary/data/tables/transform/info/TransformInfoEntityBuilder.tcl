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
# package org.allbinary.data.tables.transform.info

if {[info object isa class ::TransformInfoEntityBuilder]} {
    oo::define ::TransformInfoEntityBuilder superclass ::JObject
} else {
oo::class create ::TransformInfoEntityBuilder {
    superclass ::JObject
}
}

oo::define ::TransformInfoEntityBuilder {
    method initDefaults_TransformInfoEntityBuilder {} {
    }
    method initFields_TransformInfoEntityBuilder {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder} ::TransformInfoEntityBuilder

namespace eval ::TransformInfoEntityBuilder {
    proc getInstance {} {
        return [::TransformInfoEntityFactory::getInstance [::TransformInfoObjectConfigGeneratorFactory::getInstance] [::TransformInfoObjectConfigAndManipulatorFactory::getInstance] [::TransformInfoHttpStoreFactory::getInstance]]
    }
}


