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
# package org.allbinary.logic.visual.transform
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicTransformer}

if {[info object isa class ::StoreTransformer]} {
    oo::define ::StoreTransformer superclass ::BasicTransformer
} else {
oo::class create ::StoreTransformer {
    superclass ::BasicTransformer
}
}

oo::define ::StoreTransformer {
    method initDefaults_StoreTransformer {} {
    }
    method initFields_StoreTransformer {} {
        return
    }
    
    constructor {abeClientInformation transformInfoInterface} {
        next $abeClientInformation $transformInfoInterface
        my setURIResolver [::StoreUriResolver new [my getTransformInfoInterface] [my getURIResolver]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.StoreTransformer} ::StoreTransformer

namespace eval ::StoreTransformer {
}


