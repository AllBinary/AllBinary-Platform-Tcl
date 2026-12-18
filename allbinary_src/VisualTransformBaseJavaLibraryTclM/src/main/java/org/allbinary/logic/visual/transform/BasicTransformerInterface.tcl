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

if {[info object isa class ::BasicTransformerInterface]} {
    oo::define ::BasicTransformerInterface superclass ::JObject
} else {
oo::class create ::BasicTransformerInterface {
    superclass ::JObject
}
}

oo::define ::BasicTransformerInterface {
    method initDefaults_BasicTransformerInterface {} {
    }
    method initFields_BasicTransformerInterface {} {
        return
    }
    

    method setInputStream {inputStream} {
        ::error [jexception AbstractMethodError setInputStream]
    }
    

    method setURIResolver {uriResolver} {
        ::error [jexception AbstractMethodError setURIResolver]
    }
    

    method getStreamSource {} {
        ::error [jexception AbstractMethodError getStreamSource]
    }
    

    method getInputStream {} {
        ::error [jexception AbstractMethodError getInputStream]
    }
    

    method getURIResolver {} {
        ::error [jexception AbstractMethodError getURIResolver]
    }
    

    method translate {xmlDocumentStr} {
        ::error [jexception AbstractMethodError translate]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.BasicTransformerInterface} ::BasicTransformerInterface {::CompositeTransformInfoInterface}

namespace eval ::BasicTransformerInterface {
}


