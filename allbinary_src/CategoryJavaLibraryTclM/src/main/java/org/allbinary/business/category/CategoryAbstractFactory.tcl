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

if {[info object isa class ::CategoryAbstractFactory]} {
    oo::define ::CategoryAbstractFactory superclass ::JObject
} else {
oo::class create ::CategoryAbstractFactory {
    superclass ::JObject
}
}

oo::define ::CategoryAbstractFactory {
    method initDefaults_CategoryAbstractFactory {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_CategoryAbstractFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_CategoryAbstractFactory
        next
        my initFields_CategoryAbstractFactory
    }
    
    method getRootInstance {args} {
        if {[llength $args] == 0} {
        ::error [jexception RuntimeException {}]
            return
        }
        if {[llength $args] == 1} {
            lassign $args categoryAbPath
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
    

    method getRootInstanceFromNode {node} {
        ::error [jexception RuntimeException {}]
    }
    
    method getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args categoryName
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF [$commonStrings jget START] [self] "getInstance(String)"
            }
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryName]
            return [::Category new $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(String, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface String}]} {
            lassign $args rootCategoryInterface parentCategoryInterface categoryName
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF [$commonStrings jget START] [self] "getInstance(CategoryInterface, CategoryInterface, String)"
            }
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryName]
            return [::Category new $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface , String, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {Node}]} {
            lassign $args node
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF [$commonStrings jget START] [self] "getInstance(Node)"
            }
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $node]
            return [::Category new $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(Node, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface Node}]} {
            lassign $args rootCategoryInterface parentCategoryInterface node
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF [$commonStrings jget START] [self] "getInstance(CategoryInterface, CategoryInterface, Node)"
            }
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $node]
            return [::Category new $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface, Node, int)" $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {CategoryInterface CategoryInterface HashMap}]} {
            lassign $args rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap
        my variable logUtil commonStrings
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF [$commonStrings jget START] [self] "getInstance(CategoryInterface, CategoryInterface, HashMap)"
            }
            set categoryPropertiesFactoryInterface [::CategoryPropertiesFactory new $categoryPropertiesHashMap]
            return [::Category new $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(CategoryInterface, CategoryInterface, HashMap)" $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    
}
jregisterclass {org.allbinary.business.category.CategoryAbstractFactory} ::CategoryAbstractFactory {::CategoryFactoryInterface}

namespace eval ::CategoryAbstractFactory {
}


