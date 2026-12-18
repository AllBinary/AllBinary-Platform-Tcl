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
# package org.allbinary.logic.communication.smtp

if {[info object isa class ::EmailInterface]} {
    oo::define ::EmailInterface superclass ::JObject
} else {
oo::class create ::EmailInterface {
    superclass ::JObject
}
}

oo::define ::EmailInterface {
    method initDefaults_EmailInterface {} {
    }
    method initFields_EmailInterface {} {
        return
    }
    

    method getDebugInfo {} {
        ::error [jexception AbstractMethodError getDebugInfo]
    }
    

    method getMimeMessage {} {
        ::error [jexception AbstractMethodError getMimeMessage]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.EmailInterface} ::EmailInterface {::DomNodeInterface ::DomDocumentMappingInterface}

namespace eval ::EmailInterface {
}


