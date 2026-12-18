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

if {[info object isa class ::CategoryPrivateTree]} {
    oo::define ::CategoryPrivateTree superclass ::JObject
} else {
oo::class create ::CategoryPrivateTree {
    superclass ::JObject
}
}

oo::define ::CategoryPrivateTree {
    method initDefaults_CategoryPrivateTree {} {
        my variable logUtil categoryFactoryInterface
        set logUtil {}
        set categoryFactoryInterface {}
    }
    method initFields_CategoryPrivateTree {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {categoryFactoryInterface} {
        my initDefaults_CategoryPrivateTree
        next
        my initFields_CategoryPrivateTree
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)"
        }
        my jset categoryFactoryInterface $categoryFactoryInterface
    }
    

    method save {categoryInterface} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            $logUtil putF [string cat "Saving Category File: " [jstr [$categoryInterface getFilePath]]] [self] "save()"
        }
        set document [[::CategoryComponent new $categoryInterface] toXmlDoc]
        set cryptFileWriter [::CryptFileWriter new [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION] [[::CategoryData::getInstance] jget ENCRYPTED_EXTENSION]]
        $cryptFileWriter write [$categoryInterface getFilePath] $document
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            $logUtil putF "end" [self] "save()"
        }
    }
    

    method delete {categoryInterface} {
        my variable logUtil
        if {[$categoryInterface isLeaf]} {
            set categoryFile [::AbFile::createAbFileFromAbPath [$categoryInterface getFilePath]]
            if {[$categoryFile delete]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat "Removed: " [jstr [$categoryInterface getFilePath]]] [self] "delete(CategoryInterface)"
                }
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF "Not a leaf unable to remove" [self] "delete(CategoryInterface)"
            }
        }
    }
}
jregisterclass {org.allbinary.data.tree.category.CategoryPrivateTree} ::CategoryPrivateTree

namespace eval ::CategoryPrivateTree {
}


