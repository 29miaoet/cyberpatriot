
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140003ee7 <doconnect>:
   140003ee7:	55                   	push   rbp
   140003ee8:	48 89 e5             	mov    rbp,rsp
   140003eeb:	56                   	push   rsi
   140003eec:	53                   	push   rbx
   140003eed:	48 83 ec 40          	sub    rsp,0x40
   140003ef1:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003ef5:	89 d0                	mov    eax,edx
   140003ef7:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003efb:	44 89 ca             	mov    edx,r9d
   140003efe:	66 89 45 18          	mov    WORD PTR [rbp+0x18],ax
   140003f02:	89 d0                	mov    eax,edx
   140003f04:	66 89 45 28          	mov    WORD PTR [rbp+0x28],ax
   140003f08:	48 8b 05 11 c7 00 00 	mov    rax,QWORD PTR [rip+0xc711]        # 140010620 <__imp__errno>
   140003f0f:	ff d0                	call   rax
   140003f11:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140003f17:	b9 00 00 00 00       	mov    ecx,0x0
   140003f1c:	48 8b 05 75 c8 00 00 	mov    rax,QWORD PTR [rip+0xc875]        # 140010798 <__imp_WSASetLastError>
   140003f23:	ff d0                	call   rax
   140003f25:	0f b7 05 68 b3 00 00 	movzx  eax,WORD PTR [rip+0xb368]        # 14000f294 <o_udpmode>
   140003f2c:	66 85 c0             	test   ax,ax
   140003f2f:	74 21                	je     140003f52 <doconnect+0x6b>
   140003f31:	41 b8 11 00 00 00    	mov    r8d,0x11
   140003f37:	ba 02 00 00 00       	mov    edx,0x2
   140003f3c:	b9 02 00 00 00       	mov    ecx,0x2
   140003f41:	48 8b 05 08 c9 00 00 	mov    rax,QWORD PTR [rip+0xc908]        # 140010850 <__imp_socket>
   140003f48:	ff d0                	call   rax
   140003f4a:	89 05 30 b3 00 00    	mov    DWORD PTR [rip+0xb330],eax        # 14000f280 <nnetfd>
   140003f50:	eb 1f                	jmp    140003f71 <doconnect+0x8a>
   140003f52:	41 b8 06 00 00 00    	mov    r8d,0x6
   140003f58:	ba 01 00 00 00       	mov    edx,0x1
   140003f5d:	b9 02 00 00 00       	mov    ecx,0x2
   140003f62:	48 8b 05 e7 c8 00 00 	mov    rax,QWORD PTR [rip+0xc8e7]        # 140010850 <__imp_socket>
   140003f69:	ff d0                	call   rax
   140003f6b:	89 05 0f b3 00 00    	mov    DWORD PTR [rip+0xb30f],eax        # 14000f280 <nnetfd>
   140003f71:	8b 05 09 b3 00 00    	mov    eax,DWORD PTR [rip+0xb309]        # 14000f280 <nnetfd>
   140003f77:	85 c0                	test   eax,eax
   140003f79:	79 0f                	jns    140003f8a <doconnect+0xa3>
   140003f7b:	48 8d 05 dd 59 00 00 	lea    rax,[rip+0x59dd]        # 14000995f <.rdata+0x66f>
   140003f82:	48 89 c1             	mov    rcx,rax
   140003f85:	e8 34 f6 ff ff       	call   1400035be <bail>
   140003f8a:	8b 05 f0 b2 00 00    	mov    eax,DWORD PTR [rip+0xb2f0]        # 14000f280 <nnetfd>
   140003f90:	85 c0                	test   eax,eax
   140003f92:	75 13                	jne    140003fa7 <doconnect+0xc0>
   140003f94:	8b 05 e6 b2 00 00    	mov    eax,DWORD PTR [rip+0xb2e6]        # 14000f280 <nnetfd>
   140003f9a:	89 c1                	mov    ecx,eax
   140003f9c:	e8 77 3c 00 00       	call   140007c18 <dup>
   140003fa1:	89 05 d9 b2 00 00    	mov    DWORD PTR [rip+0xb2d9],eax        # 14000f280 <nnetfd>
   140003fa7:	48 8b 15 ca b2 00 00 	mov    rdx,QWORD PTR [rip+0xb2ca]        # 14000f278 <setsockopt_c>
   140003fae:	8b 05 cc b2 00 00    	mov    eax,DWORD PTR [rip+0xb2cc]        # 14000f280 <nnetfd>
   140003fb4:	48 98                	cdqe
   140003fb6:	c7 44 24 20 08 00 00 	mov    DWORD PTR [rsp+0x20],0x8
   140003fbd:	00 
   140003fbe:	49 89 d1             	mov    r9,rdx
   140003fc1:	41 b8 04 00 00 00    	mov    r8d,0x4
   140003fc7:	ba ff ff 00 00       	mov    edx,0xffff
   140003fcc:	48 89 c1             	mov    rcx,rax
   140003fcf:	48 8b 05 6a c8 00 00 	mov    rax,QWORD PTR [rip+0xc86a]        # 140010840 <__imp_setsockopt>
   140003fd6:	ff d0                	call   rax
   140003fd8:	89 c3                	mov    ebx,eax
   140003fda:	83 fb ff             	cmp    ebx,0xffffffff
   140003fdd:	75 0f                	jne    140003fee <doconnect+0x107>
   140003fdf:	48 8d 05 8a 59 00 00 	lea    rax,[rip+0x598a]        # 140009970 <.rdata+0x680>
   140003fe6:	48 89 c1             	mov    rcx,rax
   140003fe9:	e8 de f4 ff ff       	call   1400034cc <holler>
   140003fee:	48 8b 05 33 b2 00 00 	mov    rax,QWORD PTR [rip+0xb233]        # 14000f228 <lclend>
   140003ff5:	66 c7 00 02 00       	mov    WORD PTR [rax],0x2
   140003ffa:	48 8b 05 2f b2 00 00 	mov    rax,QWORD PTR [rip+0xb22f]        # 14000f230 <remend>
   140004001:	66 c7 00 02 00       	mov    WORD PTR [rax],0x2
   140004006:	48 83 7d 20 00       	cmp    QWORD PTR [rbp+0x20],0x0
   14000400b:	74 13                	je     140004020 <doconnect+0x139>
   14000400d:	48 8b 05 14 b2 00 00 	mov    rax,QWORD PTR [rip+0xb214]        # 14000f228 <lclend>
   140004014:	48 8d 50 04          	lea    rdx,[rax+0x4]
   140004018:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   14000401c:	8b 00                	mov    eax,DWORD PTR [rax]
   14000401e:	89 02                	mov    DWORD PTR [rdx],eax
   140004020:	66 83 7d 28 00       	cmp    WORD PTR [rbp+0x28],0x0
   140004025:	74 1a                	je     140004041 <doconnect+0x15a>
   140004027:	0f b7 45 28          	movzx  eax,WORD PTR [rbp+0x28]
   14000402b:	48 8b 1d f6 b1 00 00 	mov    rbx,QWORD PTR [rip+0xb1f6]        # 14000f228 <lclend>
   140004032:	89 c1                	mov    ecx,eax
   140004034:	48 8b 05 bd c7 00 00 	mov    rax,QWORD PTR [rip+0xc7bd]        # 1400107f8 <__imp_htons>
   14000403b:	ff d0                	call   rax
   14000403d:	66 89 43 02          	mov    WORD PTR [rbx+0x2],ax
   140004041:	bb 00 00 00 00       	mov    ebx,0x0
   140004046:	48 83 7d 20 00       	cmp    QWORD PTR [rbp+0x20],0x0
   14000404b:	75 0b                	jne    140004058 <doconnect+0x171>
   14000404d:	66 83 7d 28 00       	cmp    WORD PTR [rbp+0x28],0x0
   140004052:	0f 84 ab 00 00 00    	je     140004103 <doconnect+0x21c>
   140004058:	0f b7 45 28          	movzx  eax,WORD PTR [rbp+0x28]
   14000405c:	89 45 e8             	mov    DWORD PTR [rbp-0x18],eax
   14000405f:	c7 45 ec 04 00 00 00 	mov    DWORD PTR [rbp-0x14],0x4
   140004066:	e9 88 00 00 00       	jmp    1400040f3 <doconnect+0x20c>
   14000406b:	48 8b 15 b6 b1 00 00 	mov    rdx,QWORD PTR [rip+0xb1b6]        # 14000f228 <lclend>
   140004072:	8b 05 08 b2 00 00    	mov    eax,DWORD PTR [rip+0xb208]        # 14000f280 <nnetfd>
   140004078:	48 98                	cdqe
   14000407a:	41 b8 10 00 00 00    	mov    r8d,0x10
   140004080:	48 89 c1             	mov    rcx,rax
   140004083:	48 8b 05 2e c7 00 00 	mov    rax,QWORD PTR [rip+0xc72e]        # 1400107b8 <__imp_bind>
   14000408a:	ff d0                	call   rax
   14000408c:	89 c3                	mov    ebx,eax
   14000408e:	85 db                	test   ebx,ebx
   140004090:	74 6d                	je     1400040ff <doconnect+0x218>
   140004092:	48 8b 05 87 c5 00 00 	mov    rax,QWORD PTR [rip+0xc587]        # 140010620 <__imp__errno>
   140004099:	ff d0                	call   rax
   14000409b:	8b 00                	mov    eax,DWORD PTR [rax]
   14000409d:	3d 40 27 00 00       	cmp    eax,0x2740
   1400040a2:	75 5e                	jne    140004102 <doconnect+0x21b>
   1400040a4:	0f b7 75 28          	movzx  esi,WORD PTR [rbp+0x28]
   1400040a8:	48 8b 05 79 b1 00 00 	mov    rax,QWORD PTR [rip+0xb179]        # 14000f228 <lclend>
   1400040af:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400040b2:	89 c1                	mov    ecx,eax
   1400040b4:	48 8b 05 4d c7 00 00 	mov    rax,QWORD PTR [rip+0xc74d]        # 140010808 <__imp_inet_ntoa>
   1400040bb:	ff d0                	call   rax
   1400040bd:	41 89 f0             	mov    r8d,esi
   1400040c0:	48 89 c2             	mov    rdx,rax
   1400040c3:	48 8d 05 be 58 00 00 	lea    rax,[rip+0x58be]        # 140009988 <.rdata+0x698>
   1400040ca:	48 89 c1             	mov    rcx,rax
   1400040cd:	e8 fa f3 ff ff       	call   1400034cc <holler>
   1400040d2:	b9 01 00 00 00       	mov    ecx,0x1
   1400040d7:	48 8b 05 aa c5 00 00 	mov    rax,QWORD PTR [rip+0xc5aa]        # 140010688 <__imp__sleep>
   1400040de:	ff d0                	call   rax
   1400040e0:	48 8b 05 39 c5 00 00 	mov    rax,QWORD PTR [rip+0xc539]        # 140010620 <__imp__errno>
   1400040e7:	ff d0                	call   rax
   1400040e9:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400040ef:	83 6d ec 01          	sub    DWORD PTR [rbp-0x14],0x1
   1400040f3:	83 7d ec 00          	cmp    DWORD PTR [rbp-0x14],0x0
   1400040f7:	0f 8f 6e ff ff ff    	jg     14000406b <doconnect+0x184>
   1400040fd:	eb 04                	jmp    140004103 <doconnect+0x21c>
   1400040ff:	90                   	nop
   140004100:	eb 01                	jmp    140004103 <doconnect+0x21c>
   140004102:	90                   	nop
   140004103:	85 db                	test   ebx,ebx
   140004105:	74 2e                	je     140004135 <doconnect+0x24e>
   140004107:	0f b7 5d 28          	movzx  ebx,WORD PTR [rbp+0x28]
   14000410b:	48 8b 05 16 b1 00 00 	mov    rax,QWORD PTR [rip+0xb116]        # 14000f228 <lclend>
   140004112:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140004115:	89 c1                	mov    ecx,eax
   140004117:	48 8b 05 ea c6 00 00 	mov    rax,QWORD PTR [rip+0xc6ea]        # 140010808 <__imp_inet_ntoa>
   14000411e:	ff d0                	call   rax
   140004120:	41 89 d8             	mov    r8d,ebx
   140004123:	48 89 c2             	mov    rdx,rax
   140004126:	48 8d 05 70 58 00 00 	lea    rax,[rip+0x5870]        # 14000999d <.rdata+0x6ad>
   14000412d:	48 89 c1             	mov    rcx,rax
   140004130:	e8 89 f4 ff ff       	call   1400035be <bail>
   140004135:	0f b7 05 50 b1 00 00 	movzx  eax,WORD PTR [rip+0xb150]        # 14000f28c <o_listen>
   14000413c:	66 85 c0             	test   ax,ax
   14000413f:	74 0b                	je     14000414c <doconnect+0x265>
   140004141:	8b 05 39 b1 00 00    	mov    eax,DWORD PTR [rip+0xb139]        # 14000f280 <nnetfd>
   140004147:	e9 23 01 00 00       	jmp    14000426f <doconnect+0x388>
   14000414c:	48 8b 05 dd b0 00 00 	mov    rax,QWORD PTR [rip+0xb0dd]        # 14000f230 <remend>
   140004153:	48 8d 50 04          	lea    rdx,[rax+0x4]
   140004157:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   14000415b:	8b 00                	mov    eax,DWORD PTR [rax]
   14000415d:	89 02                	mov    DWORD PTR [rdx],eax
   14000415f:	0f b7 45 18          	movzx  eax,WORD PTR [rbp+0x18]
   140004163:	48 8b 1d c6 b0 00 00 	mov    rbx,QWORD PTR [rip+0xb0c6]        # 14000f230 <remend>
   14000416a:	89 c1                	mov    ecx,eax
   14000416c:	48 8b 05 85 c6 00 00 	mov    rax,QWORD PTR [rip+0xc685]        # 1400107f8 <__imp_htons>
   140004173:	ff d0                	call   rax
   140004175:	66 89 43 02          	mov    WORD PTR [rbx+0x2],ax
   140004179:	8b 05 89 b0 00 00    	mov    eax,DWORD PTR [rip+0xb089]        # 14000f208 <gatesidx>
   14000417f:	85 c0                	test   eax,eax
   140004181:	74 0f                	je     140004192 <doconnect+0x2ab>
   140004183:	48 8d 05 2e 58 00 00 	lea    rax,[rip+0x582e]        # 1400099b8 <.rdata+0x6c8>
   14000418a:	48 89 c1             	mov    rcx,rax
   14000418d:	e8 3a f3 ff ff       	call   1400034cc <holler>
   140004192:	8b 05 00 b1 00 00    	mov    eax,DWORD PTR [rip+0xb100]        # 14000f298 <o_wait>
   140004198:	89 c2                	mov    edx,eax
   14000419a:	b9 01 00 00 00       	mov    ecx,0x1
   14000419f:	e8 4b f5 ff ff       	call   1400036ef <arm>
   1400041a4:	48 89 e8             	mov    rax,rbp
   1400041a7:	48 89 c2             	mov    rdx,rax
   1400041aa:	48 8d 05 4f af 00 00 	lea    rax,[rip+0xaf4f]        # 14000f100 <jbuf>
   1400041b1:	48 89 c1             	mov    rcx,rax
   1400041b4:	e8 b7 39 00 00       	call   140007b70 <__intrinsic_setjmpex>
   1400041b9:	85 c0                	test   eax,eax
   1400041bb:	75 25                	jne    1400041e2 <doconnect+0x2fb>
   1400041bd:	48 8b 15 6c b0 00 00 	mov    rdx,QWORD PTR [rip+0xb06c]        # 14000f230 <remend>
   1400041c4:	8b 05 b6 b0 00 00    	mov    eax,DWORD PTR [rip+0xb0b6]        # 14000f280 <nnetfd>
   1400041ca:	48 98                	cdqe
   1400041cc:	41 b8 10 00 00 00    	mov    r8d,0x10
   1400041d2:	48 89 c1             	mov    rcx,rax
   1400041d5:	48 8b 05 ec c5 00 00 	mov    rax,QWORD PTR [rip+0xc5ec]        # 1400107c8 <__imp_connect>
   1400041dc:	ff d0                	call   rax
   1400041de:	89 c3                	mov    ebx,eax
   1400041e0:	eb 13                	jmp    1400041f5 <doconnect+0x30e>
   1400041e2:	bb ff ff ff ff       	mov    ebx,0xffffffff
   1400041e7:	b9 4c 27 00 00       	mov    ecx,0x274c
   1400041ec:	48 8b 05 a5 c5 00 00 	mov    rax,QWORD PTR [rip+0xc5a5]        # 140010798 <__imp_WSASetLastError>
   1400041f3:	ff d0                	call   rax
   1400041f5:	ba 00 00 00 00       	mov    edx,0x0
   1400041fa:	b9 00 00 00 00       	mov    ecx,0x0
   1400041ff:	e8 eb f4 ff ff       	call   1400036ef <arm>
   140004204:	85 db                	test   ebx,ebx
   140004206:	75 08                	jne    140004210 <doconnect+0x329>
   140004208:	8b 05 72 b0 00 00    	mov    eax,DWORD PTR [rip+0xb072]        # 14000f280 <nnetfd>
   14000420e:	eb 5f                	jmp    14000426f <doconnect+0x388>
   140004210:	48 8b 05 09 c4 00 00 	mov    rax,QWORD PTR [rip+0xc409]        # 140010620 <__imp__errno>
   140004217:	ff d0                	call   rax
   140004219:	48 89 c3             	mov    rbx,rax
   14000421c:	48 8b 05 6d c5 00 00 	mov    rax,QWORD PTR [rip+0xc56d]        # 140010790 <__imp_WSAGetLastError>
   140004223:	ff d0                	call   rax
   140004225:	89 03                	mov    DWORD PTR [rbx],eax
   140004227:	8b 05 53 b0 00 00    	mov    eax,DWORD PTR [rip+0xb053]        # 14000f280 <nnetfd>
   14000422d:	48 98                	cdqe
   14000422f:	ba 02 00 00 00       	mov    edx,0x2
   140004234:	48 89 c1             	mov    rcx,rax
   140004237:	48 8b 05 0a c6 00 00 	mov    rax,QWORD PTR [rip+0xc60a]        # 140010848 <__imp_shutdown>
   14000423e:	ff d0                	call   rax
   140004240:	8b 05 3a b0 00 00    	mov    eax,DWORD PTR [rip+0xb03a]        # 14000f280 <nnetfd>
   140004246:	48 98                	cdqe
   140004248:	48 89 c1             	mov    rcx,rax
   14000424b:	48 8b 05 6e c5 00 00 	mov    rax,QWORD PTR [rip+0xc56e]        # 1400107c0 <__imp_closesocket>
   140004252:	ff d0                	call   rax
   140004254:	48 8b 05 c5 c3 00 00 	mov    rax,QWORD PTR [rip+0xc3c5]        # 140010620 <__imp__errno>
   14000425b:	ff d0                	call   rax
   14000425d:	8b 00                	mov    eax,DWORD PTR [rax]
   14000425f:	89 c1                	mov    ecx,eax
   140004261:	48 8b 05 30 c5 00 00 	mov    rax,QWORD PTR [rip+0xc530]        # 140010798 <__imp_WSASetLastError>
   140004268:	ff d0                	call   rax
   14000426a:	b8 ff ff ff ff       	mov    eax,0xffffffff
   14000426f:	48 83 c4 40          	add    rsp,0x40
   140004273:	5b                   	pop    rbx
   140004274:	5e                   	pop    rsi
   140004275:	5d                   	pop    rbp
   140004276:	c3                   	ret
