# Cisco IOS

## Switches & Routers

### Menu

- [General](#general)
- [Routers](#routers)
- [Switches](#switches)

#### General

- Enter privileged exec mode

  ```cisco
  enable
  ```
- Enter global configuration mode

  ```cisco
  configure terminal
  ```

- General Configuration

  ```cisco
  hostname <NAME>
  enable secret <SECRET>
  line console 0
    password <PASSWORD>
    logging synchronous
    login
  exit
  service password-encryption
  banner motd #HACK ME!!!#
  copy running-config startup-config

  ```
- Configure vty access

  ```cisco
  line vty 0 4
    password <PASSWORD>
    login
    transport input ssh
    # transport input telnet
  exit
  ```

- Configure and secure ssh

  ```cisco
  configure terminal
    ip domain-name cisco.com
    crypto key generate rsa
    # Enter 1024
    username <USERNAME> secret <PASSWORD>
    line vty 0 15
      transport input ssh
      login local
    exit
    ip ssh version 2
    exit
  show ip ssh
  ```

#### Switch

- Configure an interface

  ```cisco
  interface <PROTOCAL><PORT>
    mdix auto
    duplex auto
    speed auto
    no shutdown
  exit
  copy running-config startup-config
  ```

- Configure an IP address for a switch

  ```cisco
  interface vlan 10
    ip address 192.168.1.2 255.255.255.0
    no shutdown
  exit
  ``

  ```
- Configure a vlan interface

  ```cisco
  vlan <NUMBER>
    name <NAME>
  end
  show vlan brief
  configure terminal
  interface <INTERFACE>
    switchport mode access
    switchport access vlan <NUM>
    mls qos trust cos # Optional
    switchport voice vlan <NUM> # Optional
  end
  show vlan brief
  ```
- Delete or remove a vlan

  ```cisco
  interface <INTERFACE>
    no switchport access vlan
  exit
  no vlan <NUM>
  ```
- Configure trunk vlan

  ```cisco
  interface <INTERFACE>
    switchport mode trunk
    switchport trunk native vlan 99
    switchport trunk allowed vlan 10,20,30,99
  end
  show interfaces <INTERFACE> switchport
  show interfaces trunk
  ```
- Remove configured vlan

  ```cisco
  interface <INTERFACE>
    no switchport trunk native
    no switchport trunk allowed
  end
  ```
- Show specific vlan information

  ```cisco
  show vlan name <NAME>
  show vlan summary
  show interface <INTERFACE> switchport
  ```
- Show configured interfaces

  ```cisco
  show ip interface brief
  ```
- Configure a default gateway

  ```cisco
  ip default-gateway 192.168.10.1
  ```
- Configure Spanning Tree Protocal

  ```cisco
  spanning-tree mode pvst
  ```

#### Router

- Router Port Configuration

  ```cisco
  interface <PROTOCAL><PORT>
    ip address <ADDR> <MASK>
    ipv6 address <ADDR>/<MASK>
    description <DESCRIPTION>
    no shutdown
  exit
  ```

- Router loopback configuration

  ```cisco
  interface loopback 0
    ip address 10.0.0.1 255.255.255.0
  exit
  ```

- Configure Router on a stick

  ```cisco
  interface G0/0/1.10
    encapsulation dot1Q 10
    ip address 192.168.10.1 255.255.255.0
  exit
  interface G0/0/1.20
    encapsulation dot1Q 20
    ip address 192.168.20.1 255.255.255.0
  exit
  interface G0/0/1
    no shutdown
  end
  show ip interface brief
  ```

- Configure OSPF

  ```cisco
  router ospf 10
    network <IP><WILDCARD> area 0
    default information originate
  exit
  interface <INTERFACE>
    ip ospf 10 area 0
    ip ospf priority <0-255>
    ip ospf hello-interval <SECONDS>
    ip ospf dead-interval <SECONDS>
  exit
  show ip ospf
  ```

- Configure DHCP
```cisco
  # All IPs given below are placeholders
  ip dhcp pool LAN_POOL
    network 192.168.1.0 255.255.255.0
    default-router 192.168.1.1
    dns-server 8.8.8.8 8.8.4.4
    lease 7
  exit
  ip dhcp excluded-address 192.168.1.1 192.168.1.50
```

- Configure Multiarea OSPF

  ```cisco
  ip routing
  router ospf 123
    router-id 1.1.1.2
    auto-cost reference-bandwidth 1000
    # ABR Configuration, different areas
    network 10.0.12.0 0.0.0.3 area 1
    network 10.0.23.0 0.0.0.3 area 0
  end
  ```

  | Name              | Placement        | Direction |
  | ----------------- | ---------------- | --------- |
  | **Standard ACLs** | Near Destination | Outbound  |
  | **Extended ACLs** | Near Source      | Inbound   |

- Configure ACLs

  ```cisco
  ip access-list extended EXT
    permit tcp 192.168.0.0 0.0.0.255 any eq ftp
    permit tcp 192.168.0.0 0.0.0.255 any eq ftp-data
    # Append `established` to the end to target returning traffic
    # should be applied outbound
  exit
  ip access-list standard STD
    permit host 192.168.10.10
    permit 192.168.20.0 0.0.0.255
  exit
  interface G0/0/0
    ip access-group STD out
  exit
  interface G0/0/1
    ip access-group EXT in
  exit
  ```

- Edit ACL configuraion using sequence numbers

  ```cisco
  ip access-list standard STD
    no 10
    10 deny host 192.168.10.10
  exit
  ```

- Configure Port Forwarding

  ```cisco
  interface G0/0
    ip nat inside
  interface G0/1
    ip nat outside
  exit
  # HTTP, TCP only
  ip nat inside source static tcp 192.168.1.20 80 192.168.150.1 80
  ip nat inside source static tcp 192.168.1.20 80 192.168.100.1 80
  # DNS UDP and TCP
  ip nat inside source static tcp 192.168.1.10 53 192.168.150.1 53
  ip nat inside source static tcp 192.168.1.10 53 192.168.100.1 53
  ip nat inside source static udp 192.168.1.10 53 192.168.150.1 53
  ip nat inside source static udp 192.168.1.10 53 192.168.100.1 53
  # Same for HTTPS, port 443
  ```

- Wildcard Masks:

0.0.0.0 -- Must Match  
255.255.255.255 -- any

- Filter Commands:
  | Name      | Usage                                                                                                          |
  | --------- | -------------------------------------------------------------------------------------------------------------- |
  | `begin`   | Shows all the output lines from a certain point, starting with the line that matches the filtering expression, |
  | `section` | Shows the entire section that starts with the filtering expression                                             |
  | `include` | Includes all output lines that match the filtering expression                                                  |
  | `exclude` | Excludes all output lines that match the filtering expression,                                                 |

