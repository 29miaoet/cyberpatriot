
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140003bb1 <getportpoop>:
   140003bb1:	55                   	push   rbp
   140003bb2:	48 89 e5             	mov    rbp,rsp
   140003bb5:	48 83 ec 40          	sub    rsp,0x40
   140003bb9:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003bbd:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
   140003bc0:	48 8d 05 7b 44 00 00 	lea    rax,[rip+0x447b]        # 140008042 <p_tcp>
   140003bc7:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003bcb:	0f b7 05 c2 b6 00 00 	movzx  eax,WORD PTR [rip+0xb6c2]        # 14000f294 <o_udpmode>
   140003bd2:	66 85 c0             	test   ax,ax
   140003bd5:	74 0b                	je     140003be2 <getportpoop+0x31>
   140003bd7:	48 8d 05 68 44 00 00 	lea    rax,[rip+0x4468]        # 140008046 <p_udp>
   140003bde:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003be2:	48 8b 05 7f b6 00 00 	mov    rax,QWORD PTR [rip+0xb67f]        # 14000f268 <portpoop>
   140003be9:	c6 00 3f             	mov    BYTE PTR [rax],0x3f
   140003bec:	48 8b 05 75 b6 00 00 	mov    rax,QWORD PTR [rip+0xb675]        # 14000f268 <portpoop>
   140003bf3:	c6 40 01 00          	mov    BYTE PTR [rax+0x1],0x0
   140003bf7:	83 7d 18 00          	cmp    DWORD PTR [rbp+0x18],0x0
   140003bfb:	0f 84 c1 00 00 00    	je     140003cc2 <getportpoop+0x111>
   140003c01:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140003c06:	74 0a                	je     140003c12 <getportpoop+0x61>
   140003c08:	b8 00 00 00 00       	mov    eax,0x0
   140003c0d:	e9 ad 01 00 00       	jmp    140003dbf <getportpoop+0x20e>
   140003c12:	8b 45 18             	mov    eax,DWORD PTR [rbp+0x18]
   140003c15:	66 89 45 fe          	mov    WORD PTR [rbp-0x2],ax
   140003c19:	0f b7 05 6e b6 00 00 	movzx  eax,WORD PTR [rip+0xb66e]        # 14000f28e <o_nflag>
   140003c20:	66 85 c0             	test   ax,ax
   140003c23:	0f 85 57 01 00 00    	jne    140003d80 <getportpoop+0x1cf>
   140003c29:	0f b7 45 fe          	movzx  eax,WORD PTR [rbp-0x2]
   140003c2d:	89 c1                	mov    ecx,eax
   140003c2f:	48 8b 05 c2 cb 00 00 	mov    rax,QWORD PTR [rip+0xcbc2]        # 1400107f8 <__imp_htons>
   140003c36:	ff d0                	call   rax
   140003c38:	66 89 45 e6          	mov    WORD PTR [rbp-0x1a],ax
   140003c3c:	0f b7 45 e6          	movzx  eax,WORD PTR [rbp-0x1a]
   140003c40:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140003c44:	89 c1                	mov    ecx,eax
   140003c46:	48 8b 05 9b cb 00 00 	mov    rax,QWORD PTR [rip+0xcb9b]        # 1400107e8 <__imp_getservbyport>
   140003c4d:	ff d0                	call   rax
   140003c4f:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140003c53:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
   140003c58:	0f 84 25 01 00 00    	je     140003d83 <getportpoop+0x1d2>
   140003c5e:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003c62:	0f b7 40 18          	movzx  eax,WORD PTR [rax+0x18]
   140003c66:	0f b7 c0             	movzx  eax,ax
   140003c69:	89 c1                	mov    ecx,eax
   140003c6b:	48 8b 05 a6 cb 00 00 	mov    rax,QWORD PTR [rip+0xcba6]        # 140010818 <__imp_ntohs>
   140003c72:	ff d0                	call   rax
   140003c74:	66 89 45 e6          	mov    WORD PTR [rbp-0x1a],ax
   140003c78:	0f b7 45 fe          	movzx  eax,WORD PTR [rbp-0x2]
   140003c7c:	66 3b 45 e6          	cmp    ax,WORD PTR [rbp-0x1a]
   140003c80:	74 1c                	je     140003c9e <getportpoop+0xed>
   140003c82:	0f b7 55 e6          	movzx  edx,WORD PTR [rbp-0x1a]
   140003c86:	0f b7 45 fe          	movzx  eax,WORD PTR [rbp-0x2]
   140003c8a:	41 89 d0             	mov    r8d,edx
   140003c8d:	89 c2                	mov    edx,eax
   140003c8f:	48 8d 05 6a 5c 00 00 	lea    rax,[rip+0x5c6a]        # 140009900 <.rdata+0x610>
   140003c96:	48 89 c1             	mov    rcx,rax
   140003c99:	e8 2e f8 ff ff       	call   1400034cc <holler>
   140003c9e:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003ca2:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003ca5:	48 8b 15 bc b5 00 00 	mov    rdx,QWORD PTR [rip+0xb5bc]        # 14000f268 <portpoop>
   140003cac:	48 89 d1             	mov    rcx,rdx
   140003caf:	41 b8 40 00 00 00    	mov    r8d,0x40
   140003cb5:	48 89 c2             	mov    rdx,rax
   140003cb8:	e8 b3 40 00 00       	call   140007d70 <strncpy>
   140003cbd:	e9 c1 00 00 00       	jmp    140003d83 <getportpoop+0x1d2>
   140003cc2:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140003cc7:	0f 84 ac 00 00 00    	je     140003d79 <getportpoop+0x1c8>
   140003ccd:	83 7d 18 00          	cmp    DWORD PTR [rbp+0x18],0x0
   140003cd1:	74 0a                	je     140003cdd <getportpoop+0x12c>
   140003cd3:	b8 00 00 00 00       	mov    eax,0x0
   140003cd8:	e9 e2 00 00 00       	jmp    140003dbf <getportpoop+0x20e>
   140003cdd:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003ce1:	48 89 c1             	mov    rcx,rax
   140003ce4:	e8 cf 3f 00 00       	call   140007cb8 <atoi>
   140003ce9:	66 89 45 fe          	mov    WORD PTR [rbp-0x2],ax
   140003ced:	66 83 7d fe 00       	cmp    WORD PTR [rbp-0x2],0x0
   140003cf2:	74 15                	je     140003d09 <getportpoop+0x158>
   140003cf4:	0f b7 45 fe          	movzx  eax,WORD PTR [rbp-0x2]
   140003cf8:	89 c2                	mov    edx,eax
   140003cfa:	b9 00 00 00 00       	mov    ecx,0x0
   140003cff:	e8 ad fe ff ff       	call   140003bb1 <getportpoop>
   140003d04:	e9 b6 00 00 00       	jmp    140003dbf <getportpoop+0x20e>
   140003d09:	0f b7 05 7e b5 00 00 	movzx  eax,WORD PTR [rip+0xb57e]        # 14000f28e <o_nflag>
   140003d10:	66 85 c0             	test   ax,ax
   140003d13:	74 0a                	je     140003d1f <getportpoop+0x16e>
   140003d15:	b8 00 00 00 00       	mov    eax,0x0
   140003d1a:	e9 a0 00 00 00       	jmp    140003dbf <getportpoop+0x20e>
   140003d1f:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140003d23:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003d27:	48 89 c1             	mov    rcx,rax
   140003d2a:	48 8b 05 af ca 00 00 	mov    rax,QWORD PTR [rip+0xcaaf]        # 1400107e0 <__imp_getservbyname>
   140003d31:	ff d0                	call   rax
   140003d33:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140003d37:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
   140003d3c:	74 3b                	je     140003d79 <getportpoop+0x1c8>
   140003d3e:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003d42:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003d45:	48 8b 15 1c b5 00 00 	mov    rdx,QWORD PTR [rip+0xb51c]        # 14000f268 <portpoop>
   140003d4c:	48 89 d1             	mov    rcx,rdx
   140003d4f:	41 b8 40 00 00 00    	mov    r8d,0x40
   140003d55:	48 89 c2             	mov    rdx,rax
   140003d58:	e8 13 40 00 00       	call   140007d70 <strncpy>
   140003d5d:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003d61:	0f b7 40 18          	movzx  eax,WORD PTR [rax+0x18]
   140003d65:	0f b7 c0             	movzx  eax,ax
   140003d68:	89 c1                	mov    ecx,eax
   140003d6a:	48 8b 05 a7 ca 00 00 	mov    rax,QWORD PTR [rip+0xcaa7]        # 140010818 <__imp_ntohs>
   140003d71:	ff d0                	call   rax
   140003d73:	66 89 45 fe          	mov    WORD PTR [rbp-0x2],ax
   140003d77:	eb 0b                	jmp    140003d84 <getportpoop+0x1d3>
   140003d79:	b8 00 00 00 00       	mov    eax,0x0
   140003d7e:	eb 3f                	jmp    140003dbf <getportpoop+0x20e>
   140003d80:	90                   	nop
   140003d81:	eb 01                	jmp    140003d84 <getportpoop+0x1d3>
   140003d83:	90                   	nop
   140003d84:	0f b7 55 fe          	movzx  edx,WORD PTR [rbp-0x2]
   140003d88:	48 8b 05 d9 b4 00 00 	mov    rax,QWORD PTR [rip+0xb4d9]        # 14000f268 <portpoop>
   140003d8f:	48 83 c0 40          	add    rax,0x40
   140003d93:	41 89 d0             	mov    r8d,edx
   140003d96:	48 8d 15 8a 5b 00 00 	lea    rdx,[rip+0x5b8a]        # 140009927 <.rdata+0x637>
   140003d9d:	48 89 c1             	mov    rcx,rax
   140003da0:	e8 ab 3a 00 00       	call   140007850 <sprintf>
   140003da5:	48 8b 05 bc b4 00 00 	mov    rax,QWORD PTR [rip+0xb4bc]        # 14000f268 <portpoop>
   140003dac:	0f b7 55 fe          	movzx  edx,WORD PTR [rbp-0x2]
   140003db0:	66 89 50 48          	mov    WORD PTR [rax+0x48],dx
   140003db4:	48 8b 05 ad b4 00 00 	mov    rax,QWORD PTR [rip+0xb4ad]        # 14000f268 <portpoop>
   140003dbb:	0f b7 40 48          	movzx  eax,WORD PTR [rax+0x48]
   140003dbf:	48 83 c4 40          	add    rsp,0x40
   140003dc3:	5d                   	pop    rbp
   140003dc4:	c3                   	ret
