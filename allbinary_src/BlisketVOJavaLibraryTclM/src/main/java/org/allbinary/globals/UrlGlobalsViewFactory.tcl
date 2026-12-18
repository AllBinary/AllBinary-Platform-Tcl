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
# package org.allbinary.globals

if {[info object isa class ::UrlGlobalsViewFactory]} {
    oo::define ::UrlGlobalsViewFactory superclass ::JObject
} else {
oo::class create ::UrlGlobalsViewFactory {
    superclass ::JObject
}
}

oo::define ::UrlGlobalsViewFactory {
    method initDefaults_UrlGlobalsViewFactory {} {
    }
    method initFields_UrlGlobalsViewFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.globals.UrlGlobalsViewFactory} ::UrlGlobalsViewFactory

namespace eval ::UrlGlobalsViewFactory {
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::UrlGlobalsView new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "GlobalsViewFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


