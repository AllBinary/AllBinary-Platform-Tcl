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
# package org.allbinary.logic.visual.transform.data

if {[info object isa class ::TransformDocumentFactory]} {
    oo::define ::TransformDocumentFactory superclass ::JObject
} else {
oo::class create ::TransformDocumentFactory {
    superclass ::JObject
}
}

oo::define ::TransformDocumentFactory {
    method initDefaults_TransformDocumentFactory {} {
    }
    method initFields_TransformDocumentFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformDocumentFactory} ::TransformDocumentFactory

namespace eval ::TransformDocumentFactory {
    proc getInstance {} {
        return [::TransformDocument new]
    }
}


