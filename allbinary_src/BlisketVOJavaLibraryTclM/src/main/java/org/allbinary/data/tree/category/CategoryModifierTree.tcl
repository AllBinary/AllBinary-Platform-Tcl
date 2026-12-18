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
# package org.allbinary.data.tree.category
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryPrivateTree}

if {[info object isa class ::CategoryModifierTree]} {
    oo::define ::CategoryModifierTree superclass ::CategoryPrivateTree
} else {
oo::class create ::CategoryModifierTree {
    superclass ::CategoryPrivateTree
}
}

oo::define ::CategoryModifierTree {
    method initDefaults_CategoryModifierTree {} {
        my variable logUtil commonStrings directory
        set logUtil {}
        set commonStrings {}
        set directory {}
    }
    method initFields_CategoryModifierTree {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset directory [::Directory::getInstance]
        return
    }
    
    constructor {categoryFactoryInterface} {
        my initDefaults_CategoryModifierTree
        next $categoryFactoryInterface
        my initFields_CategoryModifierTree
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"
        }
    }
    

    method insert {parentCategoryInterface newChildCategoryInterface} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $logUtil putF "Inserting" [self] "insert()"
            }
            if {[junbox [$parentCategoryInterface isValid] booleanValue]} {
                $parentCategoryInterface addChild $newChildCategoryInterface
                set directoryToBeCreatedAbPath [::AbPath new [string cat [jstr [$newChildCategoryInterface getRootFilePath]] [jstr [$newChildCategoryInterface getPath]]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
                [my jget directory] create $directoryToBeCreatedAbPath
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                    $logUtil putF "Saving" [self] "insert()"
                }
                my save $parentCategoryInterface
                my save $newChildCategoryInterface
            } else {
                ::error [jexception Exception "Will Not Add Null Category"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "insert" $e
            }
        }
    }
    
    method delete {args} {
        if {[llength $args] == 2} {
            lassign $args parentCategoryInterface existingChildCategoryInterface
        my variable commonStrings
        try {
            if {[junbox [$parentCategoryInterface isValid] booleanValue]} {
                $parentCategoryInterface addChild $existingChildCategoryInterface
                set directoryToBeDeletedAbPath [::AbPath new [string cat [jstr [$existingChildCategoryInterface getRootFilePath]] [jstr [$existingChildCategoryInterface getPath]]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
                my delete $existingChildCategoryInterface
                $parentCategoryInterface removeChild $existingChildCategoryInterface
                my save $parentCategoryInterface
                [my jget directory] remove $directoryToBeDeletedAbPath
            } else {
                ::error [jexception Exception "Will Not Add Null Category"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [$commonStrings jget FAILURE] [self] [$commonStrings jget delete] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tree.category.CategoryModifierTree} ::CategoryModifierTree {::CategoryModifierTreeInterface}

namespace eval ::CategoryModifierTree {
}


