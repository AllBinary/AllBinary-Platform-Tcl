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
# package org.allbinary.business.installer

if {[info object isa class ::InitializerData]} {
    oo::define ::InitializerData superclass ::JObject
} else {
oo::class create ::InitializerData {
    superclass ::JObject
}
}

oo::define ::InitializerData {
    method initDefaults_InitializerData {} {
        my variable DBUSER DBPASSWORD ADMINJDBCDRIVER ADMINSCHEMA ADMINSERVER ADMINPORT CUSTOMERJDBCDRIVER CUSTOMERNAME CUSTOMERUSERNAME CUSTOMERPASSWORD CUSTOMERSCHEMA CUSTOMERSERVER CUSTOMERPORT HISTORYJDBCDRIVER HISTORYNAME HISTORYUSERNAME HISTORYPASSWORD HISTORYSCHEMA HISTORYSERVER HISTORYPORT LOGJDBCDRIVER LOGNAME LOGUSERNAME LOGPASSWORD LOGSCHEMA LOGSERVER LOGPORT INVENTORYJDBCDRIVER INVENTORYNAME INVENTORYUSERNAME INVENTORYPASSWORD INVENTORYSCHEMA INVENTORYSERVER INVENTORYPORT STATICPAGESJDBCDRIVER STATICPAGESNAME STATICPAGESUSERNAME STATICPAGESPASSWORD STATICPAGESSCHEMA STATICPAGESSERVER STATICPAGESPORT
        set DBUSER {}
        set DBPASSWORD {}
        set ADMINJDBCDRIVER {}
        set ADMINSCHEMA {}
        set ADMINSERVER {}
        set ADMINPORT {}
        set CUSTOMERJDBCDRIVER {}
        set CUSTOMERNAME {}
        set CUSTOMERUSERNAME {}
        set CUSTOMERPASSWORD {}
        set CUSTOMERSCHEMA {}
        set CUSTOMERSERVER {}
        set CUSTOMERPORT {}
        set HISTORYJDBCDRIVER {}
        set HISTORYNAME {}
        set HISTORYUSERNAME {}
        set HISTORYPASSWORD {}
        set HISTORYSCHEMA {}
        set HISTORYSERVER {}
        set HISTORYPORT {}
        set LOGJDBCDRIVER {}
        set LOGNAME {}
        set LOGUSERNAME {}
        set LOGPASSWORD {}
        set LOGSCHEMA {}
        set LOGSERVER {}
        set LOGPORT {}
        set INVENTORYJDBCDRIVER {}
        set INVENTORYNAME {}
        set INVENTORYUSERNAME {}
        set INVENTORYPASSWORD {}
        set INVENTORYSCHEMA {}
        set INVENTORYSERVER {}
        set INVENTORYPORT {}
        set STATICPAGESJDBCDRIVER {}
        set STATICPAGESNAME {}
        set STATICPAGESUSERNAME {}
        set STATICPAGESPASSWORD {}
        set STATICPAGESSCHEMA {}
        set STATICPAGESSERVER {}
        set STATICPAGESPORT {}
    }
    method initFields_InitializerData {} {
        my jset DBUSER "DBUSER"
        my jset DBPASSWORD "DBPASSWORD"
        my jset ADMINJDBCDRIVER "ADMIN_JDBCDRIVER"
        my jset ADMINSCHEMA "ADMINSCHEMA"
        my jset ADMINSERVER "ADMINSERVER"
        my jset ADMINPORT "ADMINPORT"
        my jset CUSTOMERJDBCDRIVER "CUSTOMER_JDBCDRIVER"
        my jset CUSTOMERNAME "CUSTOMERNAME"
        my jset CUSTOMERUSERNAME "CUSTOMERUSERNAME"
        my jset CUSTOMERPASSWORD "CUSTOMERPASSWORD"
        my jset CUSTOMERSCHEMA "CUSTOMERSCHEMA"
        my jset CUSTOMERSERVER "CUSTOMERSERVER"
        my jset CUSTOMERPORT "CUSTOMERPORT"
        my jset HISTORYJDBCDRIVER "HISTORY_JDBCDRIVER"
        my jset HISTORYNAME "HISTORYNAME"
        my jset HISTORYUSERNAME "HISTORYUSERNAME"
        my jset HISTORYPASSWORD "HISTORYPASSWORD"
        my jset HISTORYSCHEMA "HISTORYSCHEMA"
        my jset HISTORYSERVER "HISTORYSERVER"
        my jset HISTORYPORT "HISTORYPORT"
        my jset LOGJDBCDRIVER "LOG_JDBCDRIVER"
        my jset LOGNAME "LOGNAME"
        my jset LOGUSERNAME "LOGUSERNAME"
        my jset LOGPASSWORD "LOGPASSWORD"
        my jset LOGSCHEMA "LOGSCHEMA"
        my jset LOGSERVER "LOGSERVER"
        my jset LOGPORT "LOGPORT"
        my jset INVENTORYJDBCDRIVER "INVENTORY_JDBCDRIVER"
        my jset INVENTORYNAME "INVENTORYNAME"
        my jset INVENTORYUSERNAME "INVENTORYUSERNAME"
        my jset INVENTORYPASSWORD "INVENTORYPASSWORD"
        my jset INVENTORYSCHEMA "INVENTORYSCHEMA"
        my jset INVENTORYSERVER "INVENTORYSERVER"
        my jset INVENTORYPORT "INVENTORYPORT"
        my jset STATICPAGESJDBCDRIVER "STATICPAGES_JDBCDRIVER"
        my jset STATICPAGESNAME "STATICPAGESNAME"
        my jset STATICPAGESUSERNAME "STATICPAGESUSERNAME"
        my jset STATICPAGESPASSWORD "STATICPAGESPASSWORD"
        my jset STATICPAGESSCHEMA "STATICPAGESSCHEMA"
        my jset STATICPAGESSERVER "STATICPAGESSERVER"
        my jset STATICPAGESPORT "STATICPAGESPORT"
        return
    }

    constructor {} {
        my initDefaults_InitializerData
        next
        my initFields_InitializerData
    }
    
    

    method getJdbcDriverSolutionInfo {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"
        $stringBuffer append "1. A JDBC driver you specified is not in your classpath.<br/>"
        $stringBuffer append "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"
        $stringBuffer append "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"
        $stringBuffer append "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"
        $stringBuffer append "2. The JDBC driver you specified does not exit.<br/>"
        $stringBuffer append "Solution: Get a JDBC driver. <br/>"
        $stringBuffer append "3. The JDBC driver you specified is not valid.<br/>"
        $stringBuffer append "Solution: Use a valid JDBC driver.<p/>"
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.business.installer.InitializerData} ::InitializerData

namespace eval ::InitializerData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InitializerData new]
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
        return [::InitializerData::staticGet_instance]
    }
}


