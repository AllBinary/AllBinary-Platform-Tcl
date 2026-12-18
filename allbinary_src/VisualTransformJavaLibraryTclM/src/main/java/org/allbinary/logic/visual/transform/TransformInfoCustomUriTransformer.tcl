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

if {[info object isa class ::TransformInfoCustomUriTransformer]} {
    oo::define ::TransformInfoCustomUriTransformer superclass ::BasicTransformer
} else {
oo::class create ::TransformInfoCustomUriTransformer {
    superclass ::BasicTransformer
}
}

oo::define ::TransformInfoCustomUriTransformer {
    method initDefaults_TransformInfoCustomUriTransformer {} {
    }
    method initFields_TransformInfoCustomUriTransformer {} {
        return
    }
    
    constructor {abeClientInformation transformInfoInterface} {
        next $abeClientInformation $transformInfoInterface
        set transformInfoObjectConfigInterface [[::TransformInfoObjectConfigAndManipulatorFactory::getInstance] getInstance $abeClientInformation $transformInfoInterface]
        my setURIResolver [::CustomUriResolver new [$transformInfoObjectConfigInterface getImportUriPath] [my getURIResolver]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer} ::TransformInfoCustomUriTransformer

namespace eval ::TransformInfoCustomUriTransformer {
}


