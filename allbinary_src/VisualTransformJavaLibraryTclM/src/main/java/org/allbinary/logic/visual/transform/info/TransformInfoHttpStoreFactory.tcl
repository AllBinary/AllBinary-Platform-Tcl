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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfoHttpStoreFactory]} {
    oo::define ::TransformInfoHttpStoreFactory superclass ::JObject
} else {
oo::class create ::TransformInfoHttpStoreFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoHttpStoreFactory {
    method initDefaults_TransformInfoHttpStoreFactory {} {
    }
    method initFields_TransformInfoHttpStoreFactory {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method getInstance {databaseHashMap propertiesHashMap pageContext} {
        return [::TransformInfoHttpStore new $databaseHashMap $propertiesHashMap $pageContext]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory} ::TransformInfoHttpStoreFactory {::TransformInfoFactoryInterface}

namespace eval ::TransformInfoHttpStoreFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoHttpStoreFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TransformInfoHttpStoreFactory::staticGet_instance]
    }
}


