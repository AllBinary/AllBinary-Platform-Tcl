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
# package org.allbinary.data.tables.user.quoterequest

if {[info object isa class ::QuoteRequestEntityInterface]} {
    oo::define ::QuoteRequestEntityInterface superclass ::JObject
} else {
oo::class create ::QuoteRequestEntityInterface {
    superclass ::JObject
}
}

oo::define ::QuoteRequestEntityInterface {
    method initDefaults_QuoteRequestEntityInterface {} {
    }
    method initFields_QuoteRequestEntityInterface {} {
        return
    }
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args userName id
        ::error [jexception AbstractMethodError get]
            return
        }
        return [next {*}$args]
    }
    

    method getIds {userName} {
        ::error [jexception AbstractMethodError getIds]
    }
    

    method deleteWhere {key value} {
        ::error [jexception AbstractMethodError deleteWhere]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {userName updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityInterface} ::QuoteRequestEntityInterface {::BasicDataTableInterface}

namespace eval ::QuoteRequestEntityInterface {
}


