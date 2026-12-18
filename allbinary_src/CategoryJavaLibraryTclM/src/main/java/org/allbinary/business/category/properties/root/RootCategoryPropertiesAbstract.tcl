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

if {[info object isa class ::RootCategoryPropertiesAbstract]} {
    oo::define ::RootCategoryPropertiesAbstract superclass ::JObject
} else {
oo::class create ::RootCategoryPropertiesAbstract {
    superclass ::JObject
}
}

oo::define ::RootCategoryPropertiesAbstract {
    method initDefaults_RootCategoryPropertiesAbstract {} {
        my variable category fileName
        set category {}
        set fileName {}
    }
    method initFields_RootCategoryPropertiesAbstract {} {
        my jset category [[::CategoryData::getInstance] jget ROOTCATEGORY]
        my jset fileName [string cat [string cat [my jget category] [[::AbPathData::getInstance] jget EXTENSION_SEP]] [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION]]
        return
    }
    
    constructor {} {
        my initDefaults_RootCategoryPropertiesAbstract
        next
        my initFields_RootCategoryPropertiesAbstract
    }
    

    method getKey {} {
        return [my getValue]
    }
    

    method getValue {} {
        return [my jget category]
    }
    

    method setValue {value} {
        ::error [jexception Exception "No Value Allowed"]
    }
    
    method setRootFilePath {args} {
        if {[llength $args] == 1 && [joverload $args {AbPath}]} {
            lassign $args value
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args value
        ::error [jexception Exception "No Value Allowed"]
            return
        }
        return [next {*}$args]
    }
    
    

    method getRootFilePath {} {
        ::error [jexception Exception "No Value Allowed"]
    }
    

    method isRealRoot {} {
        ::error [jexception Exception "No A Real Root"]
    }
    

    method isRoot {} {
        ::error [jexception Exception "Root but not implemented"]
    }
    

    method getWebAppPath {categoryHierarchyInterface} {
        ::error [jexception Exception "Not Root"]
    }
    

    method getPath {categoryHierarchyInterface} {
        return [::AbPath::createAbPath]
    }
    

    method getFileName {} {
        return [my jget fileName]
    }
    

    method isValid {} {
        return true
    }
    

    method toHashMap {} {
        set categoryHashMap [[::StdUtil::getInstance] createHashMap]
        $categoryHashMap put [[::CategoryData::getInstance] jget NAME] [my jget category]
        return $categoryHashMap
    }
    

    method toVector {} {
        set categoryVector [::BasicArrayListD new]
        $categoryVector add [my jget category]
        return $categoryVector
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract} ::RootCategoryPropertiesAbstract {::RootCategoryPropertiesInterface}

namespace eval ::RootCategoryPropertiesAbstract {
}


