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
# package org.allbinary.business.context.modules.storefronts

if {[info object isa class ::BasicStoreFrontInterface]} {
    oo::define ::BasicStoreFrontInterface superclass ::JObject
} else {
oo::class create ::BasicStoreFrontInterface {
    superclass ::JObject
}
}

oo::define ::BasicStoreFrontInterface {
    method initDefaults_BasicStoreFrontInterface {} {
    }
    method initFields_BasicStoreFrontInterface {} {
        return
    }
    

    method getTestHtmlPath {} {
        ::error [jexception AbstractMethodError getTestHtmlPath]
    }
    

    method getCurrentHostName {} {
        ::error [jexception AbstractMethodError getCurrentHostName]
    }
    

    method getCurrentHostNamePath {} {
        ::error [jexception AbstractMethodError getCurrentHostNamePath]
    }
    

    method getCurrentHomeHostName {} {
        ::error [jexception AbstractMethodError getCurrentHomeHostName]
    }
    

    method getCurrentHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getCurrentHomeHostNamePath]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getBasketName {} {
        ::error [jexception AbstractMethodError getBasketName]
    }
    

    method getHomeHostName {} {
        ::error [jexception AbstractMethodError getHomeHostName]
    }
    

    method getHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getHomeHostNamePath]
    }
    

    method getHostName {} {
        ::error [jexception AbstractMethodError getHostName]
    }
    

    method getHostNamePath {} {
        ::error [jexception AbstractMethodError getHostNamePath]
    }
    

    method getTestHomeHostName {} {
        ::error [jexception AbstractMethodError getTestHomeHostName]
    }
    

    method getTestHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getTestHomeHostNamePath]
    }
    

    method getTestHostName {} {
        ::error [jexception AbstractMethodError getTestHostName]
    }
    

    method getTestHostNamePath {} {
        ::error [jexception AbstractMethodError getTestHostNamePath]
    }
    

    method getStaticPath {} {
        ::error [jexception AbstractMethodError getStaticPath]
    }
    

    method getCategoryPath {} {
        ::error [jexception AbstractMethodError getCategoryPath]
    }
    

    method getSubStores {} {
        ::error [jexception AbstractMethodError getSubStores]
    }
    

    method getTagLocation {} {
        ::error [jexception AbstractMethodError getTagLocation]
    }
    

    method getPackageLocation {} {
        ::error [jexception AbstractMethodError getPackageLocation]
    }
    

    method getInventoryControl {} {
        ::error [jexception AbstractMethodError getInventoryControl]
    }
    

    method getFtp {} {
        ::error [jexception AbstractMethodError getFtp]
    }
    

    method getFtpPath {} {
        ::error [jexception AbstractMethodError getFtpPath]
    }
    

    method getFtpUserName {} {
        ::error [jexception AbstractMethodError getFtpUserName]
    }
    

    method getFtpPassword {} {
        ::error [jexception AbstractMethodError getFtpPassword]
    }
    

    method getTestFtp {} {
        ::error [jexception AbstractMethodError getTestFtp]
    }
    

    method getTestFtpPath {} {
        ::error [jexception AbstractMethodError getTestFtpPath]
    }
    

    method getTestFtpUserName {} {
        ::error [jexception AbstractMethodError getTestFtpUserName]
    }
    

    method getTestFtpPassword {} {
        ::error [jexception AbstractMethodError getTestFtpPassword]
    }
    

    method getTimeCreated {} {
        ::error [jexception AbstractMethodError getTimeCreated]
    }
    

    method getLastModified {} {
        ::error [jexception AbstractMethodError getLastModified]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface} ::BasicStoreFrontInterface

namespace eval ::BasicStoreFrontInterface {
}


