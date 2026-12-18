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
# package org.allbinary.business.init

if {[info object isa class ::InitInfoInterface]} {
    oo::define ::InitInfoInterface superclass ::JObject
} else {
oo::class create ::InitInfoInterface {
    superclass ::JObject
}
}

oo::define ::InitInfoInterface {
    method initDefaults_InitInfoInterface {} {
    }
    method initFields_InitInfoInterface {} {
        return
    }
    

    method isTesting {} {
        ::error [jexception AbstractMethodError isTesting]
    }
    

    method getTesting {} {
        ::error [jexception AbstractMethodError getTesting]
    }
    

    method getTestHtmlPath {} {
        ::error [jexception AbstractMethodError getTestHtmlPath]
    }
    

    method getMainPath {} {
        ::error [jexception AbstractMethodError getMainPath]
    }
    

    method setTesting {value} {
        ::error [jexception AbstractMethodError setTesting]
    }
    

    method setTestHtmlPath {value} {
        ::error [jexception AbstractMethodError setTestHtmlPath]
    }
    

    method setMainPath {value} {
        ::error [jexception AbstractMethodError setMainPath]
    }
    

    method isTestingValid {testing} {
        ::error [jexception AbstractMethodError isTestingValid]
    }
    

    method isTestHtmlPathValid {value} {
        ::error [jexception AbstractMethodError isTestHtmlPathValid]
    }
    

    method isMainPathValid {value} {
        ::error [jexception AbstractMethodError isMainPathValid]
    }
}
jregisterclass {org.allbinary.business.init.InitInfoInterface} ::InitInfoInterface

namespace eval ::InitInfoInterface {
}


