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

if {[info object isa class ::CategoryPropertiesInterface]} {
    oo::define ::CategoryPropertiesInterface superclass ::JObject
} else {
oo::class create ::CategoryPropertiesInterface {
    superclass ::JObject
}
}

oo::define ::CategoryPropertiesInterface {
    method initDefaults_CategoryPropertiesInterface {} {
    }
    method initFields_CategoryPropertiesInterface {} {
        return
    }
    

    method setValue {value} {
        ::error [jexception AbstractMethodError setValue]
    }
    

    method getValue {} {
        ::error [jexception AbstractMethodError getValue]
    }
    

    method getWebAppPath {} {
        ::error [jexception AbstractMethodError getWebAppPath]
    }
    
    method getPath {args} {
        if {[llength $args] == 1} {
            lassign $args categoryHierarchyInterface
        ::error [jexception AbstractMethodError getPath]
            return
        }
        return [next {*}$args]
    }
    

    method getFileName {} {
        ::error [jexception AbstractMethodError getFileName]
    }
    

    method isRoot {} {
        ::error [jexception AbstractMethodError isRoot]
    }
    

    method isRealRoot {} {
        ::error [jexception AbstractMethodError isRealRoot]
    }
}
jregisterclass {org.allbinary.business.category.properties.CategoryPropertiesInterface} ::CategoryPropertiesInterface {::TableMappingInterface ::ValidationInterface}

namespace eval ::CategoryPropertiesInterface {
}


