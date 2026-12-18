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
# package org.allbinary.business.category.store
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryAbstractFactory}

if {[info object isa class ::StoreCategoryFactory]} {
    oo::define ::StoreCategoryFactory superclass ::CategoryAbstractFactory
} else {
oo::class create ::StoreCategoryFactory {
    superclass ::CategoryAbstractFactory
}
}

oo::define ::StoreCategoryFactory {
    method initDefaults_StoreCategoryFactory {} {
        my variable logUtil transformInfoInterface
        set logUtil {}
        set transformInfoInterface {}
    }
    method initFields_StoreCategoryFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_StoreCategoryFactory
        next
        my initFields_StoreCategoryFactory
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"
        }
        my jset transformInfoInterface $transformInfoInterface
    }
    
    method getRootInstance {args} {
        if {[llength $args] == 0} {
        try {
            set categoryPropertiesFactoryInterface [::RootStoreCategoryPropertiesFactory new [my jget transformInfoInterface]]
            return [::Category new $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(String, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args categoryPath
        try {
            set level [::CategoryUtil::getPathLevel $categoryPath]
            set categoryPropertiesFactoryInterface [::RootStoreCategoryPropertiesFactory new [my jget transformInfoInterface] $categoryPath]
            return [::Category new $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(String, int)" $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getRootInstanceFromNode {node} {
        try {
            set categoryPropertiesFactoryInterface [::RootStoreCategoryPropertiesFactory new [my jget transformInfoInterface] $node]
            set categoryPath [::AbPath new [::CategoryUtil::getNameFromNode $node] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            set level [::CategoryUtil::getPathLevel $categoryPath]
            return [::Category new $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(String, int)" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.business.category.store.StoreCategoryFactory} ::StoreCategoryFactory {::CategoryFactoryInterface}

namespace eval ::StoreCategoryFactory {
}


