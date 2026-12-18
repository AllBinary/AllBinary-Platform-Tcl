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
# package org.allbinary.data.tree.dom

if {[info object isa class ::BasicErrorNodeUtil]} {
    oo::define ::BasicErrorNodeUtil superclass ::JObject
} else {
oo::class create ::BasicErrorNodeUtil {
    superclass ::JObject
}
}

oo::define ::BasicErrorNodeUtil {
    method initDefaults_BasicErrorNodeUtil {} {
    }
    method initFields_BasicErrorNodeUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tree.dom.BasicErrorNodeUtil} ::BasicErrorNodeUtil

namespace eval ::BasicErrorNodeUtil {
    proc get {document errorText} {
        try {
            set node [$document createElement [[::ErrorData::getInstance] jget NAME]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document [[::ErrorData::getInstance] jget TEXT] $errorText]
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error [jexception Exception "Error Node Creation Failure"]
        }
    }
}


