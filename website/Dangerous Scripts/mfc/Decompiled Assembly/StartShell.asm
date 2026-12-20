
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140002c51 <StartShell>:
   140002c51:	55                   	push   rbp
   140002c52:	53                   	push   rbx
   140002c53:	48 81 ec e8 00 00 00 	sub    rsp,0xe8
   140002c5a:	48 8d ac 24 e0 00 00 	lea    rbp,[rsp+0xe0]
   140002c61:	00 
   140002c62:	48 89 4d 20          	mov    QWORD PTR [rbp+0x20],rcx
   140002c66:	48 89 55 28          	mov    QWORD PTR [rbp+0x28],rdx
   140002c6a:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   140002c71:	00 
   140002c72:	c7 85 70 ff ff ff 68 	mov    DWORD PTR [rbp-0x90],0x68
   140002c79:	00 00 00 
   140002c7c:	48 c7 85 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],0x0
   140002c83:	00 00 00 00 
   140002c87:	48 c7 45 88 00 00 00 	mov    QWORD PTR [rbp-0x78],0x0
   140002c8e:	00 
   140002c8f:	48 c7 45 80 00 00 00 	mov    QWORD PTR [rbp-0x80],0x0
   140002c96:	00 
   140002c97:	c7 45 9c 00 00 00 00 	mov    DWORD PTR [rbp-0x64],0x0
   140002c9e:	8b 45 9c             	mov    eax,DWORD PTR [rbp-0x64]
   140002ca1:	89 45 98             	mov    DWORD PTR [rbp-0x68],eax
   140002ca4:	8b 45 98             	mov    eax,DWORD PTR [rbp-0x68]
   140002ca7:	89 45 94             	mov    DWORD PTR [rbp-0x6c],eax
   140002caa:	8b 45 94             	mov    eax,DWORD PTR [rbp-0x6c]
   140002cad:	89 45 90             	mov    DWORD PTR [rbp-0x70],eax
   140002cb0:	66 c7 45 b0 00 00    	mov    WORD PTR [rbp-0x50],0x0
   140002cb6:	48 c7 45 b8 00 00 00 	mov    QWORD PTR [rbp-0x48],0x0
   140002cbd:	00 
   140002cbe:	66 c7 45 b2 00 00    	mov    WORD PTR [rbp-0x4e],0x0
   140002cc4:	c7 45 ac 01 01 00 00 	mov    DWORD PTR [rbp-0x54],0x101
   140002ccb:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140002ccf:	48 89 45 c0          	mov    QWORD PTR [rbp-0x40],rax
   140002cd3:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140002cd7:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
   140002cdb:	48 8b 05 ce d7 00 00 	mov    rax,QWORD PTR [rip+0xd7ce]        # 1400104b0 <__imp_GetCurrentProcess>
   140002ce2:	ff d0                	call   rax
   140002ce4:	48 89 c3             	mov    rbx,rax
   140002ce7:	48 8b 05 c2 d7 00 00 	mov    rax,QWORD PTR [rip+0xd7c2]        # 1400104b0 <__imp_GetCurrentProcess>
   140002cee:	ff d0                	call   rax
   140002cf0:	48 89 c1             	mov    rcx,rax
   140002cf3:	48 8d 85 70 ff ff ff 	lea    rax,[rbp-0x90]
   140002cfa:	48 8d 50 60          	lea    rdx,[rax+0x60]
   140002cfe:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140002d02:	c7 44 24 30 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   140002d09:	00 
   140002d0a:	c7 44 24 28 01 00 00 	mov    DWORD PTR [rsp+0x28],0x1
   140002d11:	00 
   140002d12:	c7 44 24 20 02 00 00 	mov    DWORD PTR [rsp+0x20],0x2
   140002d19:	00 
   140002d1a:	49 89 d1             	mov    r9,rdx
   140002d1d:	49 89 d8             	mov    r8,rbx
   140002d20:	48 89 c2             	mov    rdx,rax
   140002d23:	48 8b 05 5e d7 00 00 	mov    rax,QWORD PTR [rip+0xd75e]        # 140010488 <__imp_DuplicateHandle>
   140002d2a:	ff d0                	call   rax
   140002d2c:	48 8b 05 3d 79 00 00 	mov    rax,QWORD PTR [rip+0x793d]        # 14000a670 <.refptr.pr00gie>
   140002d33:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002d36:	48 8d 55 e0          	lea    rdx,[rbp-0x20]
   140002d3a:	48 89 54 24 48       	mov    QWORD PTR [rsp+0x48],rdx
   140002d3f:	48 8d 95 70 ff ff ff 	lea    rdx,[rbp-0x90]
   140002d46:	48 89 54 24 40       	mov    QWORD PTR [rsp+0x40],rdx
   140002d4b:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   140002d52:	00 00 
   140002d54:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   140002d5b:	00 00 
   140002d5d:	c7 44 24 28 00 00 00 	mov    DWORD PTR [rsp+0x28],0x0
   140002d64:	00 
   140002d65:	c7 44 24 20 01 00 00 	mov    DWORD PTR [rsp+0x20],0x1
   140002d6c:	00 
   140002d6d:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002d73:	41 b8 00 00 00 00    	mov    r8d,0x0
   140002d79:	48 89 c2             	mov    rdx,rax
   140002d7c:	b9 00 00 00 00       	mov    ecx,0x0
   140002d81:	48 8b 05 e0 d6 00 00 	mov    rax,QWORD PTR [rip+0xd6e0]        # 140010468 <__imp_CreateProcessA>
   140002d88:	ff d0                	call   rax
   140002d8a:	85 c0                	test   eax,eax
   140002d8c:	74 1a                	je     140002da8 <StartShell+0x157>
   140002d8e:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140002d92:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002d96:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140002d9a:	48 89 c1             	mov    rcx,rax
   140002d9d:	48 8b 05 b4 d6 00 00 	mov    rax,QWORD PTR [rip+0xd6b4]        # 140010458 <__IAT_start__>
   140002da4:	ff d0                	call   rax
   140002da6:	eb 59                	jmp    140002e01 <StartShell+0x1b0>
   140002da8:	48 8b 05 09 d7 00 00 	mov    rax,QWORD PTR [rip+0xd709]        # 1400104b8 <__imp_GetLastError>
   140002daf:	ff d0                	call   rax
   140002db1:	89 c1                	mov    ecx,eax
   140002db3:	41 b8 0a 00 00 00    	mov    r8d,0xa
   140002db9:	48 8d 05 10 c3 00 00 	lea    rax,[rip+0xc310]        # 14000f0d0 <smbuff>
   140002dc0:	48 89 c2             	mov    rdx,rax
   140002dc3:	e8 80 4e 00 00       	call   140007c48 <itoa>
   140002dc8:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   140002dcf:	00 00 
   140002dd1:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002dd8:	00 00 
   140002dda:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   140002de1:	00 00 
   140002de3:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002de9:	41 b8 00 00 00 00    	mov    r8d,0x0
   140002def:	48 89 c2             	mov    rdx,rax
   140002df2:	48 8d 05 8f 64 00 00 	lea    rax,[rip+0x648f]        # 140009288 <.rdata+0xd8>
   140002df9:	48 89 c1             	mov    rcx,rax
   140002dfc:	e8 cb 06 00 00       	call   1400034cc <holler>
   140002e01:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002e05:	48 81 c4 e8 00 00 00 	add    rsp,0xe8
   140002e0c:	5b                   	pop    rbx
   140002e0d:	5d                   	pop    rbp
   140002e0e:	c3                   	ret
