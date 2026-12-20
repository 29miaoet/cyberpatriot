
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140003001 <SessionWriteShellThreadFn>:
   140003001:	55                   	push   rbp
   140003002:	48 81 ec 20 01 00 00 	sub    rsp,0x120
   140003009:	48 8d ac 24 80 00 00 	lea    rbp,[rsp+0x80]
   140003010:	00 
   140003011:	48 89 8d b0 00 00 00 	mov    QWORD PTR [rbp+0xb0],rcx
   140003018:	48 8b 85 b0 00 00 00 	mov    rax,QWORD PTR [rbp+0xb0]
   14000301f:	48 89 85 90 00 00 00 	mov    QWORD PTR [rbp+0x90],rax
   140003026:	c7 85 9c 00 00 00 00 	mov    DWORD PTR [rbp+0x9c],0x0
   14000302d:	00 00 00 
   140003030:	e9 cc 00 00 00       	jmp    140003101 <SessionWriteShellThreadFn+0x100>
   140003035:	8b 85 9c 00 00 00    	mov    eax,DWORD PTR [rbp+0x9c]
   14000303b:	8d 50 01             	lea    edx,[rax+0x1]
   14000303e:	89 95 9c 00 00 00    	mov    DWORD PTR [rbp+0x9c],edx
   140003044:	0f b6 95 8f 00 00 00 	movzx  edx,BYTE PTR [rbp+0x8f]
   14000304b:	89 c0                	mov    eax,eax
   14000304d:	88 54 05 c0          	mov    BYTE PTR [rbp+rax*1-0x40],dl
   140003051:	0f b6 85 8f 00 00 00 	movzx  eax,BYTE PTR [rbp+0x8f]
   140003058:	3c 0d                	cmp    al,0xd
   14000305a:	75 16                	jne    140003072 <SessionWriteShellThreadFn+0x71>
   14000305c:	8b 85 9c 00 00 00    	mov    eax,DWORD PTR [rbp+0x9c]
   140003062:	8d 50 01             	lea    edx,[rax+0x1]
   140003065:	89 95 9c 00 00 00    	mov    DWORD PTR [rbp+0x9c],edx
   14000306b:	89 c0                	mov    eax,eax
   14000306d:	c6 44 05 c0 0a       	mov    BYTE PTR [rbp+rax*1-0x40],0xa
   140003072:	48 8d 45 c0          	lea    rax,[rbp-0x40]
   140003076:	41 b8 06 00 00 00    	mov    r8d,0x6
   14000307c:	48 8d 15 5a 62 00 00 	lea    rdx,[rip+0x625a]        # 1400092dd <.rdata+0x12d>
   140003083:	48 89 c1             	mov    rcx,rax
   140003086:	e8 05 4c 00 00       	call   140007c90 <strnicmp>
   14000308b:	85 c0                	test   eax,eax
   14000308d:	75 0e                	jne    14000309d <SessionWriteShellThreadFn+0x9c>
   14000308f:	b9 00 00 00 00       	mov    ecx,0x0
   140003094:	48 8b 05 fd d3 00 00 	mov    rax,QWORD PTR [rip+0xd3fd]        # 140010498 <__imp_ExitThread>
   14000309b:	ff d0                	call   rax
   14000309d:	0f b6 85 8f 00 00 00 	movzx  eax,BYTE PTR [rbp+0x8f]
   1400030a4:	3c 0a                	cmp    al,0xa
   1400030a6:	74 17                	je     1400030bf <SessionWriteShellThreadFn+0xbe>
   1400030a8:	0f b6 85 8f 00 00 00 	movzx  eax,BYTE PTR [rbp+0x8f]
   1400030af:	3c 0d                	cmp    al,0xd
   1400030b1:	74 0c                	je     1400030bf <SessionWriteShellThreadFn+0xbe>
   1400030b3:	81 bd 9c 00 00 00 c7 	cmp    DWORD PTR [rbp+0x9c],0xc7
   1400030ba:	00 00 00 
   1400030bd:	76 42                	jbe    140003101 <SessionWriteShellThreadFn+0x100>
   1400030bf:	48 8b 85 90 00 00 00 	mov    rax,QWORD PTR [rbp+0x90]
   1400030c6:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   1400030ca:	4c 8d 45 bc          	lea    r8,[rbp-0x44]
   1400030ce:	8b 8d 9c 00 00 00    	mov    ecx,DWORD PTR [rbp+0x9c]
   1400030d4:	48 8d 55 c0          	lea    rdx,[rbp-0x40]
   1400030d8:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   1400030df:	00 00 
   1400030e1:	4d 89 c1             	mov    r9,r8
   1400030e4:	41 89 c8             	mov    r8d,ecx
   1400030e7:	48 89 c1             	mov    rcx,rax
   1400030ea:	48 8b 05 57 d4 00 00 	mov    rax,QWORD PTR [rip+0xd457]        # 140010548 <__imp_WriteFile>
   1400030f1:	ff d0                	call   rax
   1400030f3:	85 c0                	test   eax,eax
   1400030f5:	74 3e                	je     140003135 <SessionWriteShellThreadFn+0x134>
   1400030f7:	c7 85 9c 00 00 00 00 	mov    DWORD PTR [rbp+0x9c],0x0
   1400030fe:	00 00 00 
   140003101:	48 8b 85 90 00 00 00 	mov    rax,QWORD PTR [rbp+0x90]
   140003108:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
   14000310c:	48 8d 95 8f 00 00 00 	lea    rdx,[rbp+0x8f]
   140003113:	41 b9 00 00 00 00    	mov    r9d,0x0
   140003119:	41 b8 01 00 00 00    	mov    r8d,0x1
   14000311f:	48 89 c1             	mov    rcx,rax
   140003122:	48 8b 05 f7 d6 00 00 	mov    rax,QWORD PTR [rip+0xd6f7]        # 140010820 <__imp_recv>
   140003129:	ff d0                	call   rax
   14000312b:	85 c0                	test   eax,eax
   14000312d:	0f 85 02 ff ff ff    	jne    140003035 <SessionWriteShellThreadFn+0x34>
   140003133:	eb 01                	jmp    140003136 <SessionWriteShellThreadFn+0x135>
   140003135:	90                   	nop
   140003136:	b9 00 00 00 00       	mov    ecx,0x0
   14000313b:	48 8b 05 56 d3 00 00 	mov    rax,QWORD PTR [rip+0xd356]        # 140010498 <__imp_ExitThread>
   140003142:	ff d0                	call   rax
   140003144:	90                   	nop
   140003145:	90                   	nop
   140003146:	90                   	nop
   140003147:	90                   	nop
   140003148:	90                   	nop
   140003149:	90                   	nop
   14000314a:	90                   	nop
   14000314b:	90                   	nop
   14000314c:	90                   	nop
   14000314d:	90                   	nop
   14000314e:	90                   	nop
   14000314f:	90                   	nop
