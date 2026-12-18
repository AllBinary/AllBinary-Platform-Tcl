# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator

if {[info object isa class ::IdGeneratorEntityFactory]} {
    oo::define ::IdGeneratorEntityFactory superclass ::JObject
} else {
oo::class create ::IdGeneratorEntityFactory {
    superclass ::JObject
}
}

oo::define ::IdGeneratorEntityFactory {
    method initDefaults_IdGeneratorEntityFactory {} {
    }
    method initFields_IdGeneratorEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.generator.IdGeneratorEntityFactory} ::IdGeneratorEntityFactory

namespace eval ::IdGeneratorEntityFactory {
    proc getInstance {} {
        try {
            return [::IdGeneratorEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] "ServerLicenseRequestEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            return {}
        }
    }
}


