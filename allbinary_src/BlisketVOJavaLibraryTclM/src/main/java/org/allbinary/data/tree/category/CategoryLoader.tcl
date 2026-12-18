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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CategoryModifierTree}

if {[info object isa class ::CategoryLoader]} {
    oo::define ::CategoryLoader superclass ::CategoryModifierTree
} else {
oo::class create ::CategoryLoader {
    superclass ::CategoryModifierTree
}
}

oo::define ::CategoryLoader {
    method initDefaults_CategoryLoader {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CategoryLoader {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {categoryFactoryInterface} {
        my initDefaults_CategoryLoader
        next $categoryFactoryInterface
        my initFields_CategoryLoader
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"
        }
    }
    

    method getDoc {categoryInterface} {
        my variable logUtil
        try {
            if {[expr {[[$categoryInterface getProperties] getPath [$categoryInterface getHierarchy]] ne {}}]} {
                if {[expr {[[$categoryInterface getHierarchy] getLevel] == 1}]} {
                    set rootAbFile [::AbFile::createAbFileFromAbPath [$categoryInterface getRootFilePath]]
                    if {[expr {![$rootAbFile isDirectory]}]} {
                        $rootAbFile mkdirs
                        if {[expr {![$rootAbFile isDirectory]}]} {
                            ::error [jexception Exception "Could Not Create Directory"]
                        }
                        my save $categoryInterface
                    }
                }
                set fileAbPath [$categoryInterface getFilePath]
                set cryptFileReader [::CryptFileReader new [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION] [[::CategoryData::getInstance] jget ENCRYPTED_EXTENSION]]
                set document [::DomDocumentHelper::create [$cryptFileReader get $fileAbPath]]
                return $document
            } else {
                ::error [jexception Exception "Null Category"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                try {
                    $categoryInterface log
                } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                    $logUtil put "Could Not Log Category" [self] "getDoc" $e
                }
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "getDoc" $e
            }
            return {}
        }
    }
    
    method get {args} {
        if {[llength $args] == 1 && [joverload $args {CategoryInterface}]} {
            lassign $args categoryInterface
        try {
            set document [my getDoc $categoryInterface]
            set categoryNode [::DomSearchHelper::getNode [[::CategoryData::getInstance] jget NAME] [$document getChildNodes]]
            return [my addProperties $categoryInterface [$categoryNode getChildNodes]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {Document}]} {
            lassign $args document
        try {
            set categoryNode [::DomSearchHelper::getNode [[::CategoryData::getInstance] jget NAME] [$document getChildNodes]]
            set loadedCategoryInterface [[my jget categoryFactoryInterface] getRootInstanceFromNode $categoryNode]
            return [my addProperties $loadedCategoryInterface [$categoryNode getChildNodes]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    
    method getAll {args} {
        if {[llength $args] == 1 && [joverload $args {CategoryInterface}]} {
            lassign $args categoryInterface
        try {
            set document [my getDoc $categoryInterface]
            return [my getAll $document]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {Document}]} {
            lassign $args document
        try {
            set categoryNode [::DomSearchHelper::getNode [[::CategoryData::getInstance] jget NAME] [$document getChildNodes]]
            set loadedCategoryInterface [[my jget categoryFactoryInterface] getRootInstanceFromNode $categoryNode]
            return [my addProperties $loadedCategoryInterface [$categoryNode getChildNodes]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args parentCategoryInterface categoryNodeList
        try {
            if {[expr {$categoryNodeList ne {}}]} {
                for {set index 0} {[expr {$index < [$categoryNodeList getLength]}]} {jpostincr index 1} {
                    set categoryNode [$categoryNodeList item $index]
                    if {[expr {[expr {$categoryNode ne {}}] && [expr {[[$categoryNode getNodeName] compareTo [[::CategoryData::getInstance] jget NAME]] == 0}]}]} {
                        set categoryInterface [[my jget categoryFactoryInterface] getInstance [[$parentCategoryInterface getHierarchy] getRoot] $parentCategoryInterface $categoryNode]
                        $parentCategoryInterface addChild $categoryInterface
                    }
                }
            }
            return $parentCategoryInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    
    

    method addProperties {loadedCategoryInterface categoryNodeList} {
        try {
            if {[expr {$categoryNodeList ne {}}]} {
                for {set index 0} {[expr {$index < [$categoryNodeList getLength]}]} {jpostincr index 1} {
                    set categoryNode [$categoryNodeList item $index]
                    if {[expr {[expr {$categoryNode ne {}}] && [expr {[[$categoryNode getNodeName] compareTo [[::CategoryData::getInstance] jget NAME]] == 0}]}]} {
                        set categoryPropertiesInterface [::CategoryProperties new $categoryNode]
                        $loadedCategoryInterface addChildProperty $categoryPropertiesInterface
                    }
                }
            }
            return $loadedCategoryInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tree.category.CategoryLoader} ::CategoryLoader {::CategoryLoaderInterface}

namespace eval ::CategoryLoader {
}


