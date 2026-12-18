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
# package org.allbinary.business.category

if {[info object isa class ::CategoryInterface]} {
    oo::define ::CategoryInterface superclass ::JObject
} else {
oo::class create ::CategoryInterface {
    superclass ::JObject
}
}

oo::define ::CategoryInterface {
    method initDefaults_CategoryInterface {} {
    }
    method initFields_CategoryInterface {} {
        return
    }
    

    method getChildNodes {} {
        ::error [jexception AbstractMethodError getChildNodes]
    }
    

    method addChildProperty {categoryPropertiesInterface} {
        ::error [jexception AbstractMethodError addChildProperty]
    }
    
    method addChild {args} {
        if {[llength $args] == 1} {
            lassign $args categoryInterface
        ::error [jexception AbstractMethodError addChild]
            return
        }
        return [next {*}$args]
    }
    

    method removeChild {categoryInterface} {
        ::error [jexception AbstractMethodError removeChild]
    }
    

    method isLeaf {} {
        ::error [jexception AbstractMethodError isLeaf]
    }
    

    method getProperties {} {
        ::error [jexception AbstractMethodError getProperties]
    }
    

    method setProperties {categoryPropertiesInterface} {
        ::error [jexception AbstractMethodError setProperties]
    }
    

    method getHierarchy {} {
        ::error [jexception AbstractMethodError getHierarchy]
    }
    

    method setHierarchy {categoryHierarchyInterface} {
        ::error [jexception AbstractMethodError setHierarchy]
    }
    
    method getPath {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError getPath]
            return
        }
        return [next {*}$args]
    }
    

    method getFilePath {} {
        ::error [jexception AbstractMethodError getFilePath]
    }
    

    method getWebAppPath {} {
        ::error [jexception AbstractMethodError getWebAppPath]
    }
    

    method getRootFilePath {} {
        ::error [jexception AbstractMethodError getRootFilePath]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.business.category.CategoryInterface} ::CategoryInterface {::TableMappingInterface ::ValidationInterface}

namespace eval ::CategoryInterface {
}


