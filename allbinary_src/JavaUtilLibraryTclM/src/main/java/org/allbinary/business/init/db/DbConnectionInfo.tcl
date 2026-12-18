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
# package org.allbinary.business.init.db

if {[info object isa class ::DbConnectionInfo]} {
    oo::define ::DbConnectionInfo superclass ::JObject
} else {
oo::class create ::DbConnectionInfo {
    superclass ::JObject
}
}

oo::define ::DbConnectionInfo {
    method initDefaults_DbConnectionInfo {} {
        my variable jdbcDriver name userName password schema server port url host SCHEMA_SEP USER_NAME_KEY PASSWORD_KEY
        set jdbcDriver {}
        set name {}
        set userName {}
        set password {}
        set schema {}
        set server {}
        set port {}
        set url {}
        set host {}
        set SCHEMA_SEP {}
        set USER_NAME_KEY {}
        set PASSWORD_KEY {}
    }
    method initFields_DbConnectionInfo {} {
        
        
        
        
        
        
        
        
        
        my jset SCHEMA_SEP "://"
        my jset USER_NAME_KEY "?user="
        my jset PASSWORD_KEY "&password="
        return
    }
    
    constructor {} {
        my initDefaults_DbConnectionInfo
        next
        my initFields_DbConnectionInfo
    }
    

    method updateUrl {} {
        my updateHost
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my getHost]
        $stringBuffer append [my getName]
        $stringBuffer append [my getUserNameKey]
        $stringBuffer append [my getUserName]
        $stringBuffer append [my getPasswordKey]
        $stringBuffer append [my getPassword]
        my jset url [jstr $stringBuffer]
    }
    

    method getUrl {} {
        return [my jget url]
    }
    

    method getJdbcDriver {} {
        return [my jget jdbcDriver]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getPassword {} {
        return [my jget password]
    }
    

    method updateHost {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my getSchema]
        $stringBuffer append [my jget SCHEMA_SEP]
        $stringBuffer append [my getServer]
        if {[expr {[expr {[my getPort] ne {}}] && [expr {[string length [my getPort]] > 1}]}]} {
            $stringBuffer append [[::CommonSeps::getInstance] jget COLON]
            $stringBuffer append [my getPort]
        }
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset host [jstr $stringBuffer]
    }
    

    method getHost {} {
        return [my jget host]
    }
    

    method getSchema {} {
        return [my jget schema]
    }
    

    method getServer {} {
        return [my jget server]
    }
    

    method getPort {} {
        return [my jget port]
    }
    

    method setJdbcDriver {value} {
        my jset jdbcDriver $value
    }
    

    method setName {value} {
        my jset name $value
        my updateUrl
    }
    

    method setUserName {value} {
        my jset userName $value
        my updateUrl
    }
    

    method setPassword {value} {
        my jset password $value
        my updateUrl
    }
    

    method setSchema {value} {
        my jset schema $value
        my updateUrl
    }
    

    method setServer {value} {
        my jset server $value
        my updateUrl
    }
    

    method setPort {value} {
        my jset port $value
        my updateUrl
    }
    

    method getUserNameKey {} {
        return [my jget USER_NAME_KEY]
    }
    

    method getPasswordKey {} {
        return [my jget PASSWORD_KEY]
    }
}
jregisterclass {org.allbinary.business.init.db.DbConnectionInfo} ::DbConnectionInfo {::DatabaseConnectionInfoInterface}

namespace eval ::DbConnectionInfo {
}


