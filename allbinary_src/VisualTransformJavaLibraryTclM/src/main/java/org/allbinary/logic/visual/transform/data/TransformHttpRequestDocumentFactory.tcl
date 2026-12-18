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

if {[info object isa class ::TransformHttpRequestDocumentFactory]} {
    oo::define ::TransformHttpRequestDocumentFactory superclass ::JObject
} else {
oo::class create ::TransformHttpRequestDocumentFactory {
    superclass ::JObject
}
}

oo::define ::TransformHttpRequestDocumentFactory {
    method initDefaults_TransformHttpRequestDocumentFactory {} {
    }
    method initFields_TransformHttpRequestDocumentFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory} ::TransformHttpRequestDocumentFactory

namespace eval ::TransformHttpRequestDocumentFactory {
    proc getInstance {pageContext weblisketSession} {
        return [::TransformHttpRequestDocument new $pageContext $weblisketSession]
    }
}


