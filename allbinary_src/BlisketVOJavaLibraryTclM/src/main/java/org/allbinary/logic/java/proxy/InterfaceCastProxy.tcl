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
# package org.allbinary.logic.java.proxy

if {[info object isa class ::InterfaceCastProxy]} {
    oo::define ::InterfaceCastProxy superclass ::JObject
} else {
oo::class create ::InterfaceCastProxy {
    superclass ::JObject
}
}

oo::define ::InterfaceCastProxy {
    method initDefaults_InterfaceCastProxy {} {
        my variable anyType
        set anyType {}
    }
    method initFields_InterfaceCastProxy {} {
        
        return
    }
    
    constructor {anyType} {
        my initDefaults_InterfaceCastProxy
        next
        my jset anyType $anyType
    }
    
    

    method invoke {proxyObject proxyMethod proxyArgs} {
        my variable anyType
        set methodName [$proxyMethod getName]
        set realMethod [[jclassname $anyType] getMethod $methodName [$proxyMethod getParameterTypes]]
        if {[expr {![$realMethod isAccessible]}]} {
            $realMethod setAccessible true
        }
        return [$proxyMethod invoke $anyType $proxyArgs]
    }
}
jregisterclass {org.allbinary.logic.java.proxy.InterfaceCastProxy} ::InterfaceCastProxy {::InvocationHandler}

namespace eval ::InterfaceCastProxy {
    proc newInstance {anyType} {
        return [::Proxy::newProxyInstance [::ClassLoader::getSystemClassLoader] [[jclassname $anyType] getInterfaces] [::InterfaceCastProxy new $anyType]]
    }
}


