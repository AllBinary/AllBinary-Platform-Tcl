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
# package org.allbinary.business.category.properties.root.store.theme

if {[info object isa class ::RootStoreThemeCategoryPropertiesFactory]} {
    oo::define ::RootStoreThemeCategoryPropertiesFactory superclass ::JObject
} else {
oo::class create ::RootStoreThemeCategoryPropertiesFactory {
    superclass ::JObject
}
}

oo::define ::RootStoreThemeCategoryPropertiesFactory {
    method initDefaults_RootStoreThemeCategoryPropertiesFactory {} {
        my variable logUtil categoryPropertiesInterface
        set logUtil {}
        set categoryPropertiesInterface {}
    }
    method initFields_RootStoreThemeCategoryPropertiesFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_RootStoreThemeCategoryPropertiesFactory
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_RootStoreThemeCategoryPropertiesFactory_1 {*}$jctorArgs]
                next 
                my initFields_RootStoreThemeCategoryPropertiesFactory
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface AbPath}]} {
                lassign $jctorArgs transformInfoInterface abPath
                lappend jctorCalls [list jctor_RootStoreThemeCategoryPropertiesFactory_2 {*}$jctorArgs]
                next 
                my initFields_RootStoreThemeCategoryPropertiesFactory
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface Node}]} {
                lassign $jctorArgs transformInfoInterface node
                lappend jctorCalls [list jctor_RootStoreThemeCategoryPropertiesFactory_3 {*}$jctorArgs]
                next 
                my initFields_RootStoreThemeCategoryPropertiesFactory
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface HashMap}]} {
                lassign $jctorArgs transformInfoInterface categoryPropertiesHashMap
                lappend jctorCalls [list jctor_RootStoreThemeCategoryPropertiesFactory_4 {*}$jctorArgs]
                next 
                my initFields_RootStoreThemeCategoryPropertiesFactory
                break
            }
            ::error "No matching RootStoreThemeCategoryPropertiesFactory constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_RootStoreThemeCategoryPropertiesFactory_1 {transformInfoInterface} {
        my jset categoryPropertiesInterface [::RootStoreThemeCategoryProperties new $transformInfoInterface]
    }
    
    method jctor_RootStoreThemeCategoryPropertiesFactory_2 {transformInfoInterface abPath} {
        my jset categoryPropertiesInterface [::RootStoreThemeCategoryProperties new $transformInfoInterface $abPath]
    }
    
    method jctor_RootStoreThemeCategoryPropertiesFactory_3 {transformInfoInterface node} {
        my jset categoryPropertiesInterface [::RootStoreThemeCategoryProperties new $transformInfoInterface $node]
    }
    
    method jctor_RootStoreThemeCategoryPropertiesFactory_4 {transformInfoInterface categoryPropertiesHashMap} {
        my jset categoryPropertiesInterface [::RootStoreThemeCategoryProperties new $transformInfoInterface $categoryPropertiesHashMap]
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
jregisterclass {org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory} ::RootStoreThemeCategoryPropertiesFactory {::CategoryPropertiesFactoryInterface}

namespace eval ::RootStoreThemeCategoryPropertiesFactory {
}


