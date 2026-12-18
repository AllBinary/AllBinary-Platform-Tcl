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

if {[info object isa class ::QuoteRequestEntityFactory]} {
    oo::define ::QuoteRequestEntityFactory superclass ::JObject
} else {
oo::class create ::QuoteRequestEntityFactory {
    superclass ::JObject
}
}

oo::define ::QuoteRequestEntityFactory {
    method initDefaults_QuoteRequestEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_QuoteRequestEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_QuoteRequestEntityFactory
        next
        my initFields_QuoteRequestEntityFactory
    }
    

    method getQuoteRequestEntityInstance {} {
        try {
            return [::QuoteRequestEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory} ::QuoteRequestEntityFactory

namespace eval ::QuoteRequestEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::QuoteRequestEntityFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::QuoteRequestEntityFactory::staticGet_instance]
    }
}


