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

if {[info object isa class ::CategoryPropertiesFactory]} {
    oo::define ::CategoryPropertiesFactory superclass ::JObject
} else {
oo::class create ::CategoryPropertiesFactory {
    superclass ::JObject
}
}

oo::define ::CategoryPropertiesFactory {
    method initDefaults_CategoryPropertiesFactory {} {
        my variable logUtil categoryPropertiesInterface
        set logUtil {}
        set categoryPropertiesInterface {}
    }
    method initFields_CategoryPropertiesFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_CategoryPropertiesFactory
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_CategoryPropertiesFactory_1 {*}$jctorArgs]
                next 
                my initFields_CategoryPropertiesFactory
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CategoryPropertiesFactory_2 {*}$jctorArgs]
                next 
                my initFields_CategoryPropertiesFactory
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs categoryPropertiesHashMap
                lappend jctorCalls [list jctor_CategoryPropertiesFactory_3 {*}$jctorArgs]
                next 
                my initFields_CategoryPropertiesFactory
                break
            }
            ::error "No matching CategoryPropertiesFactory constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CategoryPropertiesFactory_1 {name} {
        my jset categoryPropertiesInterface [::CategoryProperties new $name]
    }
    
    method jctor_CategoryPropertiesFactory_2 {node} {
        my jset categoryPropertiesInterface [::CategoryProperties new $node]
    }
    
    method jctor_CategoryPropertiesFactory_3 {categoryPropertiesHashMap} {
        my jset categoryPropertiesInterface [::CategoryProperties new $categoryPropertiesHashMap]
    }
    

    method getInstance {} {
        try {
            return [my jget categoryPropertiesInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.business.category.properties.CategoryPropertiesFactory} ::CategoryPropertiesFactory {::CategoryPropertiesFactoryInterface}

namespace eval ::CategoryPropertiesFactory {
}


