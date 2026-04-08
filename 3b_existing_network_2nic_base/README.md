# Deploys base network infrastructure and a single 2-NIC BIG-IP (no DO/AS3 configuration deployment)

Tasks:
   - Fetch Resource Group
   - Fetch Virtual Network with Subnets
   - Deploy a single BIG-IP VE that is connected to 'management' and 'external' subnets
   - Create NSG allowing access from remote host IP and associate to 'management' subnet

Outputs (example):
   - admin_password = "rPfhy4tz6Z7iJmlW"
   - bigip1_management_pip = "ssh azureuser@52.237.19.104 pass: rPfhy4tz6Z7iJmlW"
   - vnet = "my_demo_vnet"
   - remote_client_ip = "100.242.216.110"
   - resource_group = "my_rg"