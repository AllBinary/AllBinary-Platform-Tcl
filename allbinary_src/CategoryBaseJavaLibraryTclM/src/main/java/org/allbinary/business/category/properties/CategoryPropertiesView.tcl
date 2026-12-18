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
# package org.allbinary.business.category.properties

if {[info object isa class ::CategoryPropertiesView]} {
    oo::define ::CategoryPropertiesView superclass ::JObject
} else {
oo::class create ::CategoryPropertiesView {
    superclass ::JObject
}
}

oo::define ::CategoryPropertiesView {
    method initDefaults_CategoryPropertiesView {} {
        my variable categoryPropertiesInterface
        set categoryPropertiesInterface {}
    }
    method initFields_CategoryPropertiesView {} {
        
        return
    }
    
    constructor {categoryPropertiesInterface} {
        my initDefaults_CategoryPropertiesView
        next
        my jset categoryPropertiesInterface $categoryPropertiesInterface
    }
    

    method toXmlNode {document} {
        set categoryNode [$document createElement [[::CategoryData::getInstance] jget NAME]]
        set newCategoryNode $categoryNode
        $newCategoryNode setAttribute [[::CategoryData::getInstance] jget LABEL] [[my jget categoryPropertiesInterface] getValue]
        return $categoryNode
    }
}
jregisterclass {org.allbinary.business.category.properties.CategoryPropertiesView} ::CategoryPropertiesView {::DomNodeInterface}

namespace eval ::CategoryPropertiesView {
}


