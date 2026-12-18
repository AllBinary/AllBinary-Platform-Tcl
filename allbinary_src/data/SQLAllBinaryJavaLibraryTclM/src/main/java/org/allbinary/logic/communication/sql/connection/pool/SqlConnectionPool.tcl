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
# package org.allbinary.logic.communication.sql.connection.pool

if {[info object isa class ::SqlConnectionPool]} {
    oo::define ::SqlConnectionPool superclass ::JObject
} else {
oo::class create ::SqlConnectionPool {
    superclass ::JObject
}
}

oo::define ::SqlConnectionPool {
    method initDefaults_SqlConnectionPool {} {
        my variable logUtil stdUtil connectionHashMap FIRST_NEW_CONNECTION_CREATED FIRST NEW_CONNECTION_FOR CREATED NUMBER_OF_SQL_CONNECTIONS_FOR NUMBER_OF_SQL_CONNECTION_VECTORS IS CONNECTION_ALLREADY_CLOSED METHOD_GET METHOD_ADD
        set logUtil {}
        set stdUtil {}
        set connectionHashMap {}
        set FIRST_NEW_CONNECTION_CREATED {}
        set FIRST {}
        set NEW_CONNECTION_FOR {}
        set CREATED {}
        set NUMBER_OF_SQL_CONNECTIONS_FOR {}
        set NUMBER_OF_SQL_CONNECTION_VECTORS {}
        set IS {}
        set CONNECTION_ALLREADY_CLOSED {}
        set METHOD_GET {}
        set METHOD_ADD {}
    }
    method initFields_SqlConnectionPool {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stdUtil [::StdUtil::getInstance]
        my jset connectionHashMap {}
        my jset FIRST_NEW_CONNECTION_CREATED "First New Connection Created: "
        my jset FIRST "First "
        my jset NEW_CONNECTION_FOR "New Connection For "
        my jset CREATED " Created"
        my jset NUMBER_OF_SQL_CONNECTIONS_FOR "Number Of Sql Connections for: "
        my jset NUMBER_OF_SQL_CONNECTION_VECTORS "Number Of Sql Connection Vectors: "
        my jset IS " is "
        my jset CONNECTION_ALLREADY_CLOSED "Connection AllReady Closed"
        my jset METHOD_GET "get()"
        my jset METHOD_ADD "add()"
        return
    }
    
    
    constructor {} {
        my initDefaults_SqlConnectionPool
        next
        my initFields_SqlConnectionPool
    }
    

    method get {url} {
        my variable logUtil connectionHashMap NEW_CONNECTION_FOR CREATED METHOD_GET
        if {[expr {$connectionHashMap eq {}}]} {
            my jset connectionHashMap [[my jget stdUtil] createHashMap]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
                $logUtil putF [string cat [my jget FIRST_NEW_CONNECTION_CREATED] $url] [self] $METHOD_GET
            }
            return [::DriverManager::getConnection $url]
        } else {
            set connectionVector [$connectionHashMap get $url]
            if {[expr {$connectionVector eq {}}]} {
                set connectionVector [::BasicArrayListD new]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append [my jget FIRST]
                    $stringBuffer append $NEW_CONNECTION_FOR
                    $stringBuffer append $url
                    $stringBuffer append $CREATED
                    $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET
                }
                return [::DriverManager::getConnection $url]
            } elseif {[expr {[$connectionVector size] == 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
                    $logUtil putF [jstr [[[[::StringMaker new] append $NEW_CONNECTION_FOR] append $url] append $CREATED]] [self] $METHOD_GET
                }
                return [::DriverManager::getConnection $url]
            } else {
                set stringBuffer [::StringMaker new]
                set size [$connectionVector size]
                for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                    set sqlConnection [$connectionVector get $i]
                    if {[expr {![$sqlConnection isClosed]}]} {
                        $connectionVector remove $sqlConnection
                        $connectionHashMap put $url $connectionVector
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
                            $stringBuffer delete 0 [$stringBuffer length]
                            $stringBuffer append [my jget NUMBER_OF_SQL_CONNECTIONS_FOR]
                            $stringBuffer append $url
                            $stringBuffer append [my jget IS]
                            $stringBuffer appendint [$connectionVector size]
                            $logUtil putF [string cat [my jget NUMBER_OF_SQL_CONNECTION_VECTORS] [jstr [$connectionHashMap size]]] [self] $METHOD_GET
                            $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET
                        }
                        return $sqlConnection
                    }
                }
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append $NEW_CONNECTION_FOR
            $stringBuffer append $url
            $stringBuffer append $CREATED
            $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET
        }
        return [::DriverManager::getConnection $url]
    }
    

    method add {url sqlConnection} {
        my variable logUtil connectionHashMap METHOD_ADD
        if {[expr {![$sqlConnection isClosed]}]} {
            set connectionVector {}
            if {[expr {$connectionHashMap eq {}}]} {
                my jset connectionHashMap [[my jget stdUtil] createHashMap]
                set connectionVector [::BasicArrayListD new]
                $connectionVector add $sqlConnection
            } else {
                set connectionVector [$connectionHashMap get $url]
                if {[expr {$connectionVector eq {}}]} {
                    set connectionVector [::BasicArrayListD new]
                }
                $connectionVector add $sqlConnection
                $connectionHashMap put $url $connectionVector
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append [my jget NUMBER_OF_SQL_CONNECTIONS_FOR]
                $stringBuffer append $url
                $stringBuffer append [my jget IS]
                $stringBuffer appendint [$connectionVector size]
                $logUtil putF [string cat [my jget NUMBER_OF_SQL_CONNECTION_VECTORS] [jstr [$connectionHashMap size]]] [self] $METHOD_ADD
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_ADD
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGPOOL]]} {
            $logUtil putF [my jget CONNECTION_ALLREADY_CLOSED] [self] $METHOD_ADD
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool} ::SqlConnectionPool

namespace eval ::SqlConnectionPool {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SqlConnectionPool new]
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
        return [::SqlConnectionPool::staticGet_instance]
    }
}


