rgs-prod = {
  rg1 = {
    name     = "rg-avi"
    location = "centralindia"
  }
}


vnets-prod = {

  vnet1 = {
    name                = "vnet-avi"
    location            = "centralindia"
    resource_group_name = "rg-avi"
    address_space       = ["10.0.0.0/16"]

  }
}

subnets = {
  sub1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-avi"
    virtual_network_name = "vnet-avi"
    address_prefixes     = ["10.0.1.0/24"]
  }

  sub2 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-avi"
    virtual_network_name = "vnet-avi"
    address_prefixes     = ["10.0.2.0/24"]
  }
}



nsgs-prod = {
  nsg1 = {

    name                = "frontend-nsg"
    location            = "centralindia"
    resource_group_name = "rg-avi"


  }


  nsg2 = {
    name                = "backend-nsg"
    location            = "centralindia"
    resource_group_name = "rg-avi"

  }
}



vms = {
  vm1 = {
    name                = "frontend-vm"
    location            = "centralindia"
    resource_group_name = "rg-avi"
    size                = "Standard_F2"
    admin_username      = "webvm1"
    admin_password      = "Password@1234"
    nic_name            = "frontend-nic" 
  }

  vm2 = {
    name                = "backend-vm"
    location            = "centralindia"
    resource_group_name = "rg-avi"
    size                = "Standard_F2"
    admin_username      = "webvm1"
    admin_password      = "Password@1234"
    nic_name            = "backend-nic" 
  }
}




public_ips = {
  "pip1" = {
    name                = "frontend-pip"
    location            = "centralindia"
    resource_group_name = "rg-avi"
  }
}



key-vaults = {
  k1 = {
    kv-name                     = "avinfra-kv"
    location                    = "centralindia"
    rg_name                     = "rg-avi"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = true
    sku_name                    = "standard"
  }
}

sql = {
  db1 = {
    server_name = "avinfra-sqlsrv00"
    db_name     = "avinfra-db"
    location    = "centralindia"
    rg_name     = "rg-avi"
    admin_login = "sqladminuser"
    admin_pass  = "P@ssword1234!"
    sku_name    = "Basic"
    max_size_gb = 2
  }
}






