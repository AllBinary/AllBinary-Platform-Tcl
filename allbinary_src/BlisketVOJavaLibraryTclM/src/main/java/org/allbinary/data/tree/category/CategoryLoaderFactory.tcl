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

if {[info object isa class ::CategoryLoaderFactory]} {
    oo::define ::CategoryLoaderFactory superclass ::JObject
} else {
oo::class create ::CategoryLoaderFactory {
    superclass ::JObject
}
}

oo::define ::CategoryLoaderFactory {
    method initDefaults_CategoryLoaderFactory {} {
    }
    method initFields_CategoryLoaderFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tree.category.CategoryLoaderFactory} ::CategoryLoaderFactory

namespace eval ::CategoryLoaderFactory {
    proc getInstance {categoryFactoryInterface} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::CategoryLoader new $categoryFactoryInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "CategoryNodeFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


