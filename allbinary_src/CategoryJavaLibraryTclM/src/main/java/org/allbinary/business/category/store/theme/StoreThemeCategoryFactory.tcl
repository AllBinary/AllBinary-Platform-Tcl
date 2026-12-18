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
# package org.allbinary.business.category.store.theme

if {[info object isa class ::StoreThemeCategoryFactory]} {
    oo::define ::StoreThemeCategoryFactory superclass ::JObject
} else {
oo::class create ::StoreThemeCategoryFactory {
    superclass ::JObject
}
}

oo::define ::StoreThemeCategoryFactory {
    method initDefaults_StoreThemeCategoryFactory {} {
        my variable logUtil commonStrings transformInfoInterface
        set logUtil {}
        set commonStrings {}
        set transformInfoInterface {}
    }
    method initFields_StoreThemeCategoryFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_StoreThemeCategoryFactory
        next
        my initFields_StoreThemeCategoryFactory
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"
        }
        my jset transformInfoInterface $transformInfoInterface
    }
    
    method getRootInstance {args} {
        if {[llength $args] == 0} {
        my variable transformInfoInterface
        try {
            set categoryPropertiesFactoryInterface [::RootStoreThemeCategoryPropertiesFactory new $transformInfoInterface]
            return [::StoreThemeCategory new $transformInfoInterface $categoryPropertiesFactoryInterface 0]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getRootInstance()" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args categoryAbPath
        my variable transformInfoInterface
        try {
            set level [::CategoryUtil::getPathLevel $categoryAbPath]
            set categoryPropertiesFactoryInterface [::RootStoreThemeCategoryPropertiesFactory new $transformInfoInterface $categoryAbPath]
            return [::StoreThemeCategory new $transformInfoInterface $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getRootInstance(String)" $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getRootInstanceFromNode {node} {
        my variable transformInfoInterface
        try {
            set categoryPropertiesFactoryInterface [::RootStoreThemeCategoryPropertiesFactory new $transformInfoInterface $node]
            set categoryPath [::AbPath new [::CategoryUtil::getNameFromNode $node] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            set level [::CategoryUtil::getPathLevel $categoryPath]
            return [::StoreThemeCategory new $transformInfoInterface $node $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getRootInstance(node)" $e
            }
            return {}
        }
    }
    
    method getInstance {args} {
        if {[llength $args] == 2 && [joverload $args {String INT}]} {
            lassign $args categoryPath level
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryPath]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(String, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface String}]} {
            lassign $args rootCategoryInterface parentCategoryInterface categoryPath
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryPath]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface , String, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {Node INT}]} {
            lassign $args node level
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $node]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(Node, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface Node}]} {
            lassign $args rootCategoryInterface parentCategoryInterface node
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $node]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface, Node, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {HashMap INT}]} {
            lassign $args categoryPropertiesHashMap level
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryPropertiesHashMap]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $categoryPropertiesFactoryInterface $level]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(HashMap)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface HashMap}]} {
            lassign $args rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap
        try {
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryPropertiesHashMap]
            return [::StoreThemeCategory new [my jget transformInfoInterface] $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface, HashMap)" $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategoryFactory} ::StoreThemeCategoryFactory {::CategoryFactoryInterface}

namespace eval ::StoreThemeCategoryFactory {
}


