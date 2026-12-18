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
# package org.allbinary.business.category.properties.root

if {[info object isa class ::RootCategoryPropertiesInterface]} {
    oo::define ::RootCategoryPropertiesInterface superclass ::JObject
} else {
oo::class create ::RootCategoryPropertiesInterface {
    superclass ::JObject
}
}

oo::define ::RootCategoryPropertiesInterface {
    method initDefaults_RootCategoryPropertiesInterface {} {
    }
    method initFields_RootCategoryPropertiesInterface {} {
        return
    }
    

    method setRootFilePath {value} {
        ::error [jexception AbstractMethodError setRootFilePath]
    }
    

    method getRootFilePath {} {
        ::error [jexception AbstractMethodError getRootFilePath]
    }
}
jregisterclass {org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface} ::RootCategoryPropertiesInterface

namespace eval ::RootCategoryPropertiesInterface {
}


