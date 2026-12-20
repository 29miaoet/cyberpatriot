
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140002e0f <SessionReadShellThreadFn>:
   140002e0f:	55                   	push   rbp
   140002e10:	48 81 ec e0 02 00 00 	sub    rsp,0x2e0
   140002e17:	48 8d ac 24 80 00 00 	lea    rbp,[rsp+0x80]
   140002e1e:	00 
   140002e1f:	48 89 8d 70 02 00 00 	mov    QWORD PTR [rbp+0x270],rcx
   140002e26:	48 8b 85 70 02 00 00 	mov    rax,QWORD PTR [rbp+0x270]
   140002e2d:	48 89 85 48 02 00 00 	mov    QWORD PTR [rbp+0x248],rax
   140002e34:	e9 0b 01 00 00       	jmp    140002f44 <SessionReadShellThreadFn+0x135>
   140002e39:	c6 85 57 02 00 00 00 	mov    BYTE PTR [rbp+0x257],0x0
   140002e40:	8b 45 cc             	mov    eax,DWORD PTR [rbp-0x34]
   140002e43:	85 c0                	test   eax,eax
   140002e45:	74 49                	je     140002e90 <SessionReadShellThreadFn+0x81>
   140002e47:	48 8b 85 48 02 00 00 	mov    rax,QWORD PTR [rbp+0x248]
   140002e4e:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002e51:	48 8d 4d cc          	lea    rcx,[rbp-0x34]
   140002e55:	48 8d 95 80 01 00 00 	lea    rdx,[rbp+0x180]
   140002e5c:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   140002e63:	00 00 
   140002e65:	49 89 c9             	mov    r9,rcx
   140002e68:	41 b8 c8 00 00 00    	mov    r8d,0xc8
   140002e6e:	48 89 c1             	mov    rcx,rax
   140002e71:	48 8b 05 88 d6 00 00 	mov    rax,QWORD PTR [rip+0xd688]        # 140010500 <__imp_ReadFile>
   140002e78:	ff d0                	call   rax
   140002e7a:	c7 85 5c 02 00 00 00 	mov    DWORD PTR [rbp+0x25c],0x0
   140002e81:	00 00 00 
   140002e84:	c7 85 58 02 00 00 00 	mov    DWORD PTR [rbp+0x258],0x0
   140002e8b:	00 00 00 
   140002e8e:	eb 7b                	jmp    140002f0b <SessionReadShellThreadFn+0xfc>
   140002e90:	b9 32 00 00 00       	mov    ecx,0x32
   140002e95:	48 8b 05 74 d6 00 00 	mov    rax,QWORD PTR [rip+0xd674]        # 140010510 <__imp_Sleep>
   140002e9c:	ff d0                	call   rax
   140002e9e:	e9 a1 00 00 00       	jmp    140002f44 <SessionReadShellThreadFn+0x135>
   140002ea3:	8b 85 5c 02 00 00    	mov    eax,DWORD PTR [rbp+0x25c]
   140002ea9:	0f b6 84 05 80 01 00 	movzx  eax,BYTE PTR [rbp+rax*1+0x180]
   140002eb0:	00 
   140002eb1:	3c 0a                	cmp    al,0xa
   140002eb3:	75 1f                	jne    140002ed4 <SessionReadShellThreadFn+0xc5>
   140002eb5:	80 bd 57 02 00 00 0d 	cmp    BYTE PTR [rbp+0x257],0xd
   140002ebc:	74 16                	je     140002ed4 <SessionReadShellThreadFn+0xc5>
   140002ebe:	8b 85 58 02 00 00    	mov    eax,DWORD PTR [rbp+0x258]
   140002ec4:	8d 50 01             	lea    edx,[rax+0x1]
   140002ec7:	89 95 58 02 00 00    	mov    DWORD PTR [rbp+0x258],edx
   140002ecd:	89 c0                	mov    eax,eax
   140002ecf:	c6 44 05 d0 0d       	mov    BYTE PTR [rbp+rax*1-0x30],0xd
   140002ed4:	8b 85 58 02 00 00    	mov    eax,DWORD PTR [rbp+0x258]
   140002eda:	8d 50 01             	lea    edx,[rax+0x1]
   140002edd:	89 95 58 02 00 00    	mov    DWORD PTR [rbp+0x258],edx
   140002ee3:	8b 95 5c 02 00 00    	mov    edx,DWORD PTR [rbp+0x25c]
   140002ee9:	0f b6 94 15 80 01 00 	movzx  edx,BYTE PTR [rbp+rdx*1+0x180]
   140002ef0:	00 
   140002ef1:	89 c1                	mov    ecx,eax
   140002ef3:	88 54 0d d0          	mov    BYTE PTR [rbp+rcx*1-0x30],dl
   140002ef7:	89 c0                	mov    eax,eax
   140002ef9:	0f b6 44 05 d0       	movzx  eax,BYTE PTR [rbp+rax*1-0x30]
   140002efe:	88 85 57 02 00 00    	mov    BYTE PTR [rbp+0x257],al
   140002f04:	83 85 5c 02 00 00 01 	add    DWORD PTR [rbp+0x25c],0x1
   140002f0b:	8b 45 cc             	mov    eax,DWORD PTR [rbp-0x34]
   140002f0e:	39 85 5c 02 00 00    	cmp    DWORD PTR [rbp+0x25c],eax
   140002f14:	72 8d                	jb     140002ea3 <SessionReadShellThreadFn+0x94>
   140002f16:	8b 8d 58 02 00 00    	mov    ecx,DWORD PTR [rbp+0x258]
   140002f1c:	48 8b 85 48 02 00 00 	mov    rax,QWORD PTR [rbp+0x248]
   140002f23:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
   140002f27:	48 8d 55 d0          	lea    rdx,[rbp-0x30]
   140002f2b:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002f31:	41 89 c8             	mov    r8d,ecx
   140002f34:	48 89 c1             	mov    rcx,rax
   140002f37:	48 8b 05 fa d8 00 00 	mov    rax,QWORD PTR [rip+0xd8fa]        # 140010838 <__imp_send>
   140002f3e:	ff d0                	call   rax
   140002f40:	85 c0                	test   eax,eax
   140002f42:	7e 46                	jle    140002f8a <SessionReadShellThreadFn+0x17b>
   140002f44:	48 8b 85 48 02 00 00 	mov    rax,QWORD PTR [rbp+0x248]
   140002f4b:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002f4e:	48 8d 4d cc          	lea    rcx,[rbp-0x34]
   140002f52:	48 8d 95 80 01 00 00 	lea    rdx,[rbp+0x180]
   140002f59:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002f60:	00 00 
   140002f62:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   140002f69:	00 00 
   140002f6b:	49 89 c9             	mov    r9,rcx
   140002f6e:	41 b8 c8 00 00 00    	mov    r8d,0xc8
   140002f74:	48 89 c1             	mov    rcx,rax
   140002f77:	48 8b 05 7a d5 00 00 	mov    rax,QWORD PTR [rip+0xd57a]        # 1400104f8 <__imp_PeekNamedPipe>
   140002f7e:	ff d0                	call   rax
   140002f80:	85 c0                	test   eax,eax
   140002f82:	0f 85 b1 fe ff ff    	jne    140002e39 <SessionReadShellThreadFn+0x2a>
   140002f88:	eb 01                	jmp    140002f8b <SessionReadShellThreadFn+0x17c>
   140002f8a:	90                   	nop
   140002f8b:	48 8b 05 26 d5 00 00 	mov    rax,QWORD PTR [rip+0xd526]        # 1400104b8 <__imp_GetLastError>
   140002f92:	ff d0                	call   rax
   140002f94:	83 f8 6d             	cmp    eax,0x6d
   140002f97:	74 59                	je     140002ff2 <SessionReadShellThreadFn+0x1e3>
   140002f99:	48 8b 05 18 d5 00 00 	mov    rax,QWORD PTR [rip+0xd518]        # 1400104b8 <__imp_GetLastError>
   140002fa0:	ff d0                	call   rax
   140002fa2:	89 c1                	mov    ecx,eax
   140002fa4:	41 b8 0a 00 00 00    	mov    r8d,0xa
   140002faa:	48 8d 05 1f c1 00 00 	lea    rax,[rip+0xc11f]        # 14000f0d0 <smbuff>
   140002fb1:	48 89 c2             	mov    rdx,rax
   140002fb4:	e8 8f 4c 00 00       	call   140007c48 <itoa>
   140002fb9:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   140002fc0:	00 00 
   140002fc2:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002fc9:	00 00 
   140002fcb:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   140002fd2:	00 00 
   140002fd4:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002fda:	41 b8 00 00 00 00    	mov    r8d,0x0
   140002fe0:	48 89 c2             	mov    rdx,rax
   140002fe3:	48 8d 05 c6 62 00 00 	lea    rax,[rip+0x62c6]        # 1400092b0 <.rdata+0x100>
   140002fea:	48 89 c1             	mov    rcx,rax
   140002fed:	e8 da 04 00 00       	call   1400034cc <holler>
   140002ff2:	b9 00 00 00 00       	mov    ecx,0x0
   140002ff7:	48 8b 05 9a d4 00 00 	mov    rax,QWORD PTR [rip+0xd49a]        # 140010498 <__imp_ExitThread>
   140002ffe:	ff d0                	call   rax
   140003000:	90                   	nop
