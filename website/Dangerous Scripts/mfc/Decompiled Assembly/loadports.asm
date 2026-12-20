
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140003e57 <loadports>:
   140003e57:	55                   	push   rbp
   140003e58:	48 89 e5             	mov    rbp,rsp
   140003e5b:	48 83 ec 30          	sub    rsp,0x30
   140003e5f:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003e63:	89 d0                	mov    eax,edx
   140003e65:	44 89 c2             	mov    edx,r8d
   140003e68:	66 89 45 18          	mov    WORD PTR [rbp+0x18],ax
   140003e6c:	89 d0                	mov    eax,edx
   140003e6e:	66 89 45 20          	mov    WORD PTR [rbp+0x20],ax
   140003e72:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140003e77:	75 0f                	jne    140003e88 <loadports+0x31>
   140003e79:	48 8d 05 aa 5a 00 00 	lea    rax,[rip+0x5aaa]        # 14000992a <.rdata+0x63a>
   140003e80:	48 89 c1             	mov    rcx,rax
   140003e83:	e8 36 f7 ff ff       	call   1400035be <bail>
   140003e88:	66 83 7d 18 00       	cmp    WORD PTR [rbp+0x18],0x0
   140003e8d:	74 07                	je     140003e96 <loadports+0x3f>
   140003e8f:	66 83 7d 20 00       	cmp    WORD PTR [rbp+0x20],0x0
   140003e94:	75 1c                	jne    140003eb2 <loadports+0x5b>
   140003e96:	0f b7 55 20          	movzx  edx,WORD PTR [rbp+0x20]
   140003e9a:	0f b7 45 18          	movzx  eax,WORD PTR [rbp+0x18]
   140003e9e:	41 89 d0             	mov    r8d,edx
   140003ea1:	89 c2                	mov    edx,eax
   140003ea3:	48 8d 05 96 5a 00 00 	lea    rax,[rip+0x5a96]        # 140009940 <.rdata+0x650>
   140003eaa:	48 89 c1             	mov    rcx,rax
   140003ead:	e8 0c f7 ff ff       	call   1400035be <bail>
   140003eb2:	0f b7 45 20          	movzx  eax,WORD PTR [rbp+0x20]
   140003eb6:	66 89 45 fe          	mov    WORD PTR [rbp-0x2],ax
   140003eba:	eb 19                	jmp    140003ed5 <loadports+0x7e>
   140003ebc:	0f b7 55 fe          	movzx  edx,WORD PTR [rbp-0x2]
   140003ec0:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003ec4:	48 01 d0             	add    rax,rdx
   140003ec7:	c6 00 01             	mov    BYTE PTR [rax],0x1
   140003eca:	0f b7 45 fe          	movzx  eax,WORD PTR [rbp-0x2]
   140003ece:	83 e8 01             	sub    eax,0x1
   140003ed1:	66 89 45 fe          	mov    WORD PTR [rbp-0x2],ax
   140003ed5:	0f b7 45 18          	movzx  eax,WORD PTR [rbp+0x18]
   140003ed9:	66 39 45 fe          	cmp    WORD PTR [rbp-0x2],ax
   140003edd:	73 dd                	jae    140003ebc <loadports+0x65>
   140003edf:	90                   	nop
   140003ee0:	90                   	nop
   140003ee1:	48 83 c4 30          	add    rsp,0x30
   140003ee5:	5d                   	pop    rbp
   140003ee6:	c3                   	ret
