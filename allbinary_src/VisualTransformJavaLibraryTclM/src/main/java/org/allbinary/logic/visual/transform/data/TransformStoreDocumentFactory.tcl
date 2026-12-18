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

if {[info object isa class ::TransformStoreDocumentFactory]} {
    oo::define ::TransformStoreDocumentFactory superclass ::JObject
} else {
oo::class create ::TransformStoreDocumentFactory {
    superclass ::JObject
}
}

oo::define ::TransformStoreDocumentFactory {
    method initDefaults_TransformStoreDocumentFactory {} {
    }
    method initFields_TransformStoreDocumentFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory} ::TransformStoreDocumentFactory

namespace eval ::TransformStoreDocumentFactory {
    proc getInstance {args} {
        if {[llength $args] == 2} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {2 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {pageContext weblisketSession} {
        return [::TransformStoreDocument new $pageContext $weblisketSession]
    }
    proc getInstance_overload1 {searchRequest} {
        return [::TransformStoreDocument new $searchRequest]
    }
}


