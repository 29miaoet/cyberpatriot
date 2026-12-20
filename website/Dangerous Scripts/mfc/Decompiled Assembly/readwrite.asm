
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140004ae1 <readwrite>:
   140004ae1:	55                   	push   rbp
   140004ae2:	41 55                	push   r13
   140004ae4:	41 54                	push   r12
   140004ae6:	57                   	push   rdi
   140004ae7:	56                   	push   rsi
   140004ae8:	53                   	push   rbx
   140004ae9:	48 83 ec 78          	sub    rsp,0x78
   140004aed:	48 8d 6c 24 70       	lea    rbp,[rsp+0x70]
   140004af2:	89 4d 40             	mov    DWORD PTR [rbp+0x40],ecx
   140004af5:	c7 45 d8 00 00 00 00 	mov    DWORD PTR [rbp-0x28],0x0
   140004afc:	c7 45 dc e8 03 00 00 	mov    DWORD PTR [rbp-0x24],0x3e8
   140004b03:	48 8d 45 d0          	lea    rax,[rbp-0x30]
   140004b07:	48 89 c1             	mov    rcx,rax
   140004b0a:	e8 41 e6 ff ff       	call   140003150 <time>
   140004b0f:	b9 01 00 00 00       	mov    ecx,0x1
   140004b14:	48 8b 05 25 bb 00 00 	mov    rax,QWORD PTR [rip+0xbb25]        # 140010640 <__imp__isatty>
   140004b1b:	ff d0                	call   rax
   140004b1d:	85 c0                	test   eax,eax
   140004b1f:	75 13                	jne    140004b34 <readwrite+0x53>
   140004b21:	ba 00 80 00 00       	mov    edx,0x8000
   140004b26:	b9 01 00 00 00       	mov    ecx,0x1
   140004b2b:	48 8b 05 4e bb 00 00 	mov    rax,QWORD PTR [rip+0xbb4e]        # 140010680 <__imp__setmode>
   140004b32:	ff d0                	call   rax
   140004b34:	b9 00 00 00 00       	mov    ecx,0x0
   140004b39:	48 8b 05 00 bb 00 00 	mov    rax,QWORD PTR [rip+0xbb00]        # 140010640 <__imp__isatty>
   140004b40:	ff d0                	call   rax
   140004b42:	89 45 e8             	mov    DWORD PTR [rbp-0x18],eax
   140004b45:	83 7d e8 00          	cmp    DWORD PTR [rbp-0x18],0x0
   140004b49:	75 13                	jne    140004b5e <readwrite+0x7d>
   140004b4b:	ba 00 80 00 00       	mov    edx,0x8000
   140004b50:	b9 00 00 00 00       	mov    ecx,0x0
   140004b55:	48 8b 05 24 bb 00 00 	mov    rax,QWORD PTR [rip+0xbb24]        # 140010680 <__imp__setmode>
   140004b5c:	ff d0                	call   rax
   140004b5e:	48 8b 05 f3 a6 00 00 	mov    rax,QWORD PTR [rip+0xa6f3]        # 14000f258 <ding1>
   140004b65:	8b 00                	mov    eax,DWORD PTR [rax]
   140004b67:	83 f8 3f             	cmp    eax,0x3f
   140004b6a:	77 21                	ja     140004b8d <readwrite+0xac>
   140004b6c:	48 8b 0d e5 a6 00 00 	mov    rcx,QWORD PTR [rip+0xa6e5]        # 14000f258 <ding1>
   140004b73:	48 8b 05 de a6 00 00 	mov    rax,QWORD PTR [rip+0xa6de]        # 14000f258 <ding1>
   140004b7a:	8b 10                	mov    edx,DWORD PTR [rax]
   140004b7c:	44 8d 42 01          	lea    r8d,[rdx+0x1]
   140004b80:	44 89 00             	mov    DWORD PTR [rax],r8d
   140004b83:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004b86:	89 d2                	mov    edx,edx
   140004b88:	48 89 44 d1 08       	mov    QWORD PTR [rcx+rdx*8+0x8],rax
   140004b8d:	66 c7 45 e6 02 00    	mov    WORD PTR [rbp-0x1a],0x2
   140004b93:	66 c7 45 f4 00 00    	mov    WORD PTR [rbp-0xc],0x0
   140004b99:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [rbp-0x8],0x0
   140004ba0:	8b 45 f8             	mov    eax,DWORD PTR [rbp-0x8]
   140004ba3:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140004ba6:	8b 05 60 a6 00 00    	mov    eax,DWORD PTR [rip+0xa660]        # 14000f20c <insaved>
   140004bac:	85 c0                	test   eax,eax
   140004bae:	0f 84 b4 00 00 00    	je     140004c68 <readwrite+0x187>
   140004bb4:	8b 05 52 a6 00 00    	mov    eax,DWORD PTR [rip+0xa652]        # 14000f20c <insaved>
   140004bba:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140004bbd:	4c 8b 25 84 a6 00 00 	mov    r12,QWORD PTR [rip+0xa684]        # 14000f248 <bigbuf_in>
   140004bc4:	66 c7 45 f4 01 00    	mov    WORD PTR [rbp-0xc],0x1
   140004bca:	0f b7 05 7f 34 00 00 	movzx  eax,WORD PTR [rip+0x347f]        # 140008050 <Single>
   140004bd1:	66 85 c0             	test   ax,ax
   140004bd4:	74 0f                	je     140004be5 <readwrite+0x104>
   140004bd6:	c7 05 2c a6 00 00 00 	mov    DWORD PTR [rip+0xa62c],0x0        # 14000f20c <insaved>
   140004bdd:	00 00 00 
   140004be0:	e9 83 00 00 00       	jmp    140004c68 <readwrite+0x187>
   140004be5:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [rbp-0x10],0x0
   140004bec:	eb 62                	jmp    140004c50 <readwrite+0x16f>
   140004bee:	48 8b 05 63 a6 00 00 	mov    rax,QWORD PTR [rip+0xa663]        # 14000f258 <ding1>
   140004bf5:	8b 55 f0             	mov    edx,DWORD PTR [rbp-0x10]
   140004bf8:	48 8b 44 d0 08       	mov    rax,QWORD PTR [rax+rdx*8+0x8]
   140004bfd:	48 85 c0             	test   rax,rax
   140004c00:	75 4a                	jne    140004c4c <readwrite+0x16b>
   140004c02:	eb 27                	jmp    140004c2b <readwrite+0x14a>
   140004c04:	48 8b 15 4d a6 00 00 	mov    rdx,QWORD PTR [rip+0xa64d]        # 14000f258 <ding1>
   140004c0b:	8b 45 f0             	mov    eax,DWORD PTR [rbp-0x10]
   140004c0e:	8d 48 01             	lea    ecx,[rax+0x1]
   140004c11:	48 8b 05 40 a6 00 00 	mov    rax,QWORD PTR [rip+0xa640]        # 14000f258 <ding1>
   140004c18:	89 c9                	mov    ecx,ecx
   140004c1a:	48 8b 4c ca 08       	mov    rcx,QWORD PTR [rdx+rcx*8+0x8]
   140004c1f:	8b 55 f0             	mov    edx,DWORD PTR [rbp-0x10]
   140004c22:	48 89 4c d0 08       	mov    QWORD PTR [rax+rdx*8+0x8],rcx
   140004c27:	83 45 f0 01          	add    DWORD PTR [rbp-0x10],0x1
   140004c2b:	48 8b 05 26 a6 00 00 	mov    rax,QWORD PTR [rip+0xa626]        # 14000f258 <ding1>
   140004c32:	8b 00                	mov    eax,DWORD PTR [rax]
   140004c34:	83 e8 01             	sub    eax,0x1
   140004c37:	39 45 f0             	cmp    DWORD PTR [rbp-0x10],eax
   140004c3a:	72 c8                	jb     140004c04 <readwrite+0x123>
   140004c3c:	48 8b 05 15 a6 00 00 	mov    rax,QWORD PTR [rip+0xa615]        # 14000f258 <ding1>
   140004c43:	8b 10                	mov    edx,DWORD PTR [rax]
   140004c45:	83 ea 01             	sub    edx,0x1
   140004c48:	89 10                	mov    DWORD PTR [rax],edx
   140004c4a:	eb 12                	jmp    140004c5e <readwrite+0x17d>
   140004c4c:	83 45 f0 01          	add    DWORD PTR [rbp-0x10],0x1
   140004c50:	48 8b 05 01 a6 00 00 	mov    rax,QWORD PTR [rip+0xa601]        # 14000f258 <ding1>
   140004c57:	8b 00                	mov    eax,DWORD PTR [rax]
   140004c59:	39 45 f0             	cmp    DWORD PTR [rbp-0x10],eax
   140004c5c:	72 90                	jb     140004bee <readwrite+0x10d>
   140004c5e:	b9 00 00 00 00       	mov    ecx,0x0
   140004c63:	e8 88 2f 00 00       	call   140007bf0 <close>
   140004c68:	8b 05 1a a6 00 00    	mov    eax,DWORD PTR [rip+0xa61a]        # 14000f288 <o_interval>
   140004c6e:	85 c0                	test   eax,eax
   140004c70:	74 11                	je     140004c83 <readwrite+0x1a2>
   140004c72:	8b 05 10 a6 00 00    	mov    eax,DWORD PTR [rip+0xa610]        # 14000f288 <o_interval>
   140004c78:	89 c1                	mov    ecx,eax
   140004c7a:	48 8b 05 07 ba 00 00 	mov    rax,QWORD PTR [rip+0xba07]        # 140010688 <__imp__sleep>
   140004c81:	ff d0                	call   rax
   140004c83:	48 8b 05 96 b9 00 00 	mov    rax,QWORD PTR [rip+0xb996]        # 140010620 <__imp__errno>
   140004c8a:	ff d0                	call   rax
   140004c8c:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140004c92:	b9 00 00 00 00       	mov    ecx,0x0
   140004c97:	48 8b 05 fa ba 00 00 	mov    rax,QWORD PTR [rip+0xbafa]        # 140010798 <__imp_WSASetLastError>
   140004c9e:	ff d0                	call   rax
   140004ca0:	e9 cf 04 00 00       	jmp    140005174 <readwrite+0x693>
   140004ca5:	66 c7 45 f6 08 20    	mov    WORD PTR [rbp-0xa],0x2008
   140004cab:	66 83 7d f4 00       	cmp    WORD PTR [rbp-0xc],0x0
   140004cb0:	74 0b                	je     140004cbd <readwrite+0x1dc>
   140004cb2:	66 c7 45 f4 00 00    	mov    WORD PTR [rbp-0xc],0x0
   140004cb8:	e9 4a 03 00 00       	jmp    140005007 <readwrite+0x526>
   140004cbd:	48 8b 05 94 a5 00 00 	mov    rax,QWORD PTR [rip+0xa594]        # 14000f258 <ding1>
   140004cc4:	48 8b 15 95 a5 00 00 	mov    rdx,QWORD PTR [rip+0xa595]        # 14000f260 <ding2>
   140004ccb:	49 89 c0             	mov    r8,rax
   140004cce:	b8 41 00 00 00       	mov    eax,0x41
   140004cd3:	48 89 d7             	mov    rdi,rdx
   140004cd6:	4c 89 c6             	mov    rsi,r8
   140004cd9:	48 89 c1             	mov    rcx,rax
   140004cdc:	f3 48 a5             	rep movs QWORD PTR es:[rdi],QWORD PTR ds:[rsi]
   140004cdf:	48 8b 05 32 a5 00 00 	mov    rax,QWORD PTR [rip+0xa532]        # 14000f218 <timer1>
   140004ce6:	48 85 c0             	test   rax,rax
   140004ce9:	74 14                	je     140004cff <readwrite+0x21e>
   140004ceb:	48 8b 15 26 a5 00 00 	mov    rdx,QWORD PTR [rip+0xa526]        # 14000f218 <timer1>
   140004cf2:	48 8b 05 27 a5 00 00 	mov    rax,QWORD PTR [rip+0xa527]        # 14000f220 <timer2>
   140004cf9:	48 8b 12             	mov    rdx,QWORD PTR [rdx]
   140004cfc:	48 89 10             	mov    QWORD PTR [rax],rdx
   140004cff:	48 8b 05 5a a5 00 00 	mov    rax,QWORD PTR [rip+0xa55a]        # 14000f260 <ding2>
   140004d06:	48 8d 55 d8          	lea    rdx,[rbp-0x28]
   140004d0a:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   140004d0f:	41 b9 00 00 00 00    	mov    r9d,0x0
   140004d15:	41 b8 00 00 00 00    	mov    r8d,0x0
   140004d1b:	48 89 c2             	mov    rdx,rax
   140004d1e:	b9 10 00 00 00       	mov    ecx,0x10
   140004d23:	48 8b 05 06 bb 00 00 	mov    rax,QWORD PTR [rip+0xbb06]        # 140010830 <__imp_select>
   140004d2a:	ff d0                	call   rax
   140004d2c:	89 c3                	mov    ebx,eax
   140004d2e:	85 db                	test   ebx,ebx
   140004d30:	79 58                	jns    140004d8a <readwrite+0x2a9>
   140004d32:	48 8b 05 57 ba 00 00 	mov    rax,QWORD PTR [rip+0xba57]        # 140010790 <__imp_WSAGetLastError>
   140004d39:	ff d0                	call   rax
   140004d3b:	3d 14 27 00 00       	cmp    eax,0x2714
   140004d40:	74 48                	je     140004d8a <readwrite+0x2a9>
   140004d42:	48 8b 05 47 ba 00 00 	mov    rax,QWORD PTR [rip+0xba47]        # 140010790 <__imp_WSAGetLastError>
   140004d49:	ff d0                	call   rax
   140004d4b:	89 45 e0             	mov    DWORD PTR [rbp-0x20],eax
   140004d4e:	48 8d 05 b0 4d 00 00 	lea    rax,[rip+0x4db0]        # 140009b05 <.rdata+0x815>
   140004d55:	48 89 c1             	mov    rcx,rax
   140004d58:	e8 6f e7 ff ff       	call   1400034cc <holler>
   140004d5d:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004d60:	ba 02 00 00 00       	mov    edx,0x2
   140004d65:	48 89 c1             	mov    rcx,rax
   140004d68:	48 8b 05 d9 ba 00 00 	mov    rax,QWORD PTR [rip+0xbad9]        # 140010848 <__imp_shutdown>
   140004d6f:	ff d0                	call   rax
   140004d71:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004d74:	48 89 c1             	mov    rcx,rax
   140004d77:	48 8b 05 42 ba 00 00 	mov    rax,QWORD PTR [rip+0xba42]        # 1400107c0 <__imp_closesocket>
   140004d7e:	ff d0                	call   rax
   140004d80:	b8 01 00 00 00       	mov    eax,0x1
   140004d85:	e9 2c 04 00 00       	jmp    1400051b6 <readwrite+0x6d5>
   140004d8a:	85 db                	test   ebx,ebx
   140004d8c:	0f 85 95 00 00 00    	jne    140004e27 <readwrite+0x346>
   140004d92:	48 8d 45 c8          	lea    rax,[rbp-0x38]
   140004d96:	48 89 c1             	mov    rcx,rax
   140004d99:	e8 b2 e3 ff ff       	call   140003150 <time>
   140004d9e:	8b 05 f4 a4 00 00    	mov    eax,DWORD PTR [rip+0xa4f4]        # 14000f298 <o_wait>
   140004da4:	85 c0                	test   eax,eax
   140004da6:	74 7f                	je     140004e27 <readwrite+0x346>
   140004da8:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
   140004dac:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
   140004db0:	48 29 c2             	sub    rdx,rax
   140004db3:	48 8b 05 5e a4 00 00 	mov    rax,QWORD PTR [rip+0xa45e]        # 14000f218 <timer1>
   140004dba:	8b 00                	mov    eax,DWORD PTR [rax]
   140004dbc:	48 98                	cdqe
   140004dbe:	48 39 c2             	cmp    rdx,rax
   140004dc1:	7e 64                	jle    140004e27 <readwrite+0x346>
   140004dc3:	0f b7 05 cc a4 00 00 	movzx  eax,WORD PTR [rip+0xa4cc]        # 14000f296 <o_verbose>
   140004dca:	66 83 f8 01          	cmp    ax,0x1
   140004dce:	76 0f                	jbe    140004ddf <readwrite+0x2fe>
   140004dd0:	48 8d 05 3d 4d 00 00 	lea    rax,[rip+0x4d3d]        # 140009b14 <.rdata+0x824>
   140004dd7:	48 89 c1             	mov    rcx,rax
   140004dda:	e8 ed e6 ff ff       	call   1400034cc <holler>
   140004ddf:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004de2:	ba 02 00 00 00       	mov    edx,0x2
   140004de7:	48 89 c1             	mov    rcx,rax
   140004dea:	48 8b 05 57 ba 00 00 	mov    rax,QWORD PTR [rip+0xba57]        # 140010848 <__imp_shutdown>
   140004df1:	ff d0                	call   rax
   140004df3:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004df6:	48 89 c1             	mov    rcx,rax
   140004df9:	48 8b 05 c0 b9 00 00 	mov    rax,QWORD PTR [rip+0xb9c0]        # 1400107c0 <__imp_closesocket>
   140004e00:	ff d0                	call   rax
   140004e02:	48 8b 05 4f a4 00 00 	mov    rax,QWORD PTR [rip+0xa44f]        # 14000f258 <ding1>
   140004e09:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140004e0f:	b9 00 00 00 00       	mov    ecx,0x0
   140004e14:	48 8b 05 7d b9 00 00 	mov    rax,QWORD PTR [rip+0xb97d]        # 140010798 <__imp_WSASetLastError>
   140004e1b:	ff d0                	call   rax
   140004e1d:	b8 00 00 00 00       	mov    eax,0x0
   140004e22:	e9 8f 03 00 00       	jmp    1400051b6 <readwrite+0x6d5>
   140004e27:	48 8b 15 32 a4 00 00 	mov    rdx,QWORD PTR [rip+0xa432]        # 14000f260 <ding2>
   140004e2e:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004e31:	48 89 c1             	mov    rcx,rax
   140004e34:	e8 0f 13 00 00       	call   140006148 <__WSAFDIsSet>
   140004e39:	85 c0                	test   eax,eax
   140004e3b:	0f 84 c7 00 00 00    	je     140004f08 <readwrite+0x427>
   140004e41:	48 8d 45 d0          	lea    rax,[rbp-0x30]
   140004e45:	48 89 c1             	mov    rcx,rax
   140004e48:	e8 03 e3 ff ff       	call   140003150 <time>
   140004e4d:	48 8b 15 fc a3 00 00 	mov    rdx,QWORD PTR [rip+0xa3fc]        # 14000f250 <bigbuf_net>
   140004e54:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004e57:	41 b9 00 00 00 00    	mov    r9d,0x0
   140004e5d:	41 b8 00 20 00 00    	mov    r8d,0x2000
   140004e63:	48 89 c1             	mov    rcx,rax
   140004e66:	48 8b 05 b3 b9 00 00 	mov    rax,QWORD PTR [rip+0xb9b3]        # 140010820 <__imp_recv>
   140004e6d:	ff d0                	call   rax
   140004e6f:	89 c3                	mov    ebx,eax
   140004e71:	85 db                	test   ebx,ebx
   140004e73:	0f 8f 85 00 00 00    	jg     140004efe <readwrite+0x41d>
   140004e79:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [rbp-0x14],0x0
   140004e80:	eb 65                	jmp    140004ee7 <readwrite+0x406>
   140004e82:	48 8b 05 cf a3 00 00 	mov    rax,QWORD PTR [rip+0xa3cf]        # 14000f258 <ding1>
   140004e89:	8b 55 ec             	mov    edx,DWORD PTR [rbp-0x14]
   140004e8c:	48 8b 54 d0 08       	mov    rdx,QWORD PTR [rax+rdx*8+0x8]
   140004e91:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140004e94:	48 39 c2             	cmp    rdx,rax
   140004e97:	75 4a                	jne    140004ee3 <readwrite+0x402>
   140004e99:	eb 27                	jmp    140004ec2 <readwrite+0x3e1>
   140004e9b:	48 8b 15 b6 a3 00 00 	mov    rdx,QWORD PTR [rip+0xa3b6]        # 14000f258 <ding1>
   140004ea2:	8b 45 ec             	mov    eax,DWORD PTR [rbp-0x14]
   140004ea5:	8d 48 01             	lea    ecx,[rax+0x1]
   140004ea8:	48 8b 05 a9 a3 00 00 	mov    rax,QWORD PTR [rip+0xa3a9]        # 14000f258 <ding1>
   140004eaf:	89 c9                	mov    ecx,ecx
   140004eb1:	48 8b 4c ca 08       	mov    rcx,QWORD PTR [rdx+rcx*8+0x8]
   140004eb6:	8b 55 ec             	mov    edx,DWORD PTR [rbp-0x14]
   140004eb9:	48 89 4c d0 08       	mov    QWORD PTR [rax+rdx*8+0x8],rcx
   140004ebe:	83 45 ec 01          	add    DWORD PTR [rbp-0x14],0x1
   140004ec2:	48 8b 05 8f a3 00 00 	mov    rax,QWORD PTR [rip+0xa38f]        # 14000f258 <ding1>
   140004ec9:	8b 00                	mov    eax,DWORD PTR [rax]
   140004ecb:	83 e8 01             	sub    eax,0x1
   140004ece:	39 45 ec             	cmp    DWORD PTR [rbp-0x14],eax
   140004ed1:	72 c8                	jb     140004e9b <readwrite+0x3ba>
   140004ed3:	48 8b 05 7e a3 00 00 	mov    rax,QWORD PTR [rip+0xa37e]        # 14000f258 <ding1>
   140004eda:	8b 10                	mov    edx,DWORD PTR [rax]
   140004edc:	83 ea 01             	sub    edx,0x1
   140004edf:	89 10                	mov    DWORD PTR [rax],edx
   140004ee1:	eb 12                	jmp    140004ef5 <readwrite+0x414>
   140004ee3:	83 45 ec 01          	add    DWORD PTR [rbp-0x14],0x1
   140004ee7:	48 8b 05 6a a3 00 00 	mov    rax,QWORD PTR [rip+0xa36a]        # 14000f258 <ding1>
   140004eee:	8b 00                	mov    eax,DWORD PTR [rax]
   140004ef0:	39 45 ec             	cmp    DWORD PTR [rbp-0x14],eax
   140004ef3:	72 8d                	jb     140004e82 <readwrite+0x3a1>
   140004ef5:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   140004efc:	eb 0a                	jmp    140004f08 <readwrite+0x427>
   140004efe:	89 5d f8             	mov    DWORD PTR [rbp-0x8],ebx
   140004f01:	4c 8b 2d 48 a3 00 00 	mov    r13,QWORD PTR [rip+0xa348]        # 14000f250 <bigbuf_net>
   140004f08:	83 7d fc 00          	cmp    DWORD PTR [rbp-0x4],0x0
   140004f0c:	0f 85 f1 00 00 00    	jne    140005003 <readwrite+0x522>
   140004f12:	83 7d e8 00          	cmp    DWORD PTR [rbp-0x18],0x0
   140004f16:	0f 84 91 00 00 00    	je     140004fad <readwrite+0x4cc>
   140004f1c:	e8 2f 2d 00 00       	call   140007c50 <kbhit>
   140004f21:	85 c0                	test   eax,eax
   140004f23:	0f 84 de 00 00 00    	je     140005007 <readwrite+0x526>
   140004f29:	48 8b 05 18 a3 00 00 	mov    rax,QWORD PTR [rip+0xa318]        # 14000f248 <bigbuf_in>
   140004f30:	48 89 c1             	mov    rcx,rax
   140004f33:	e8 c0 2d 00 00       	call   140007cf8 <gets>
   140004f38:	0f b7 05 5f a3 00 00 	movzx  eax,WORD PTR [rip+0xa35f]        # 14000f29e <o_crlf>
   140004f3f:	66 85 c0             	test   ax,ax
   140004f42:	74 17                	je     140004f5b <readwrite+0x47a>
   140004f44:	48 8b 1d fd a2 00 00 	mov    rbx,QWORD PTR [rip+0xa2fd]        # 14000f248 <bigbuf_in>
   140004f4b:	48 89 d9             	mov    rcx,rbx
   140004f4e:	e8 0d 2e 00 00       	call   140007d60 <strlen>
   140004f53:	48 01 d8             	add    rax,rbx
   140004f56:	66 c7 00 0d 00       	mov    WORD PTR [rax],0xd
   140004f5b:	48 8b 1d e6 a2 00 00 	mov    rbx,QWORD PTR [rip+0xa2e6]        # 14000f248 <bigbuf_in>
   140004f62:	48 89 d9             	mov    rcx,rbx
   140004f65:	e8 f6 2d 00 00       	call   140007d60 <strlen>
   140004f6a:	48 01 d8             	add    rax,rbx
   140004f6d:	66 c7 00 0a 00       	mov    WORD PTR [rax],0xa
   140004f72:	48 8b 05 cf a2 00 00 	mov    rax,QWORD PTR [rip+0xa2cf]        # 14000f248 <bigbuf_in>
   140004f79:	48 89 c1             	mov    rcx,rax
   140004f7c:	e8 df 2d 00 00       	call   140007d60 <strlen>
   140004f81:	89 c3                	mov    ebx,eax
   140004f83:	89 5d fc             	mov    DWORD PTR [rbp-0x4],ebx
   140004f86:	4c 8b 25 bb a2 00 00 	mov    r12,QWORD PTR [rip+0xa2bb]        # 14000f248 <bigbuf_in>
   140004f8d:	0f b7 05 bc 30 00 00 	movzx  eax,WORD PTR [rip+0x30bc]        # 140008050 <Single>
   140004f94:	66 85 c0             	test   ax,ax
   140004f97:	75 6e                	jne    140005007 <readwrite+0x526>
   140004f99:	89 d8                	mov    eax,ebx
   140004f9b:	89 05 6b a2 00 00    	mov    DWORD PTR [rip+0xa26b],eax        # 14000f20c <insaved>
   140004fa1:	b9 00 00 00 00       	mov    ecx,0x0
   140004fa6:	e8 45 2c 00 00       	call   140007bf0 <close>
   140004fab:	eb 5a                	jmp    140005007 <readwrite+0x526>
   140004fad:	48 8b 05 94 a2 00 00 	mov    rax,QWORD PTR [rip+0xa294]        # 14000f248 <bigbuf_in>
   140004fb4:	41 b8 00 20 00 00    	mov    r8d,0x2000
   140004fba:	48 89 c2             	mov    rdx,rax
   140004fbd:	b9 00 00 00 00       	mov    ecx,0x0
   140004fc2:	e8 99 2c 00 00       	call   140007c60 <read>
   140004fc7:	89 c3                	mov    ebx,eax
   140004fc9:	85 db                	test   ebx,ebx
   140004fcb:	7f 0c                	jg     140004fd9 <readwrite+0x4f8>
   140004fcd:	b9 00 00 00 00       	mov    ecx,0x0
   140004fd2:	e8 19 2c 00 00       	call   140007bf0 <close>
   140004fd7:	eb 2e                	jmp    140005007 <readwrite+0x526>
   140004fd9:	89 5d fc             	mov    DWORD PTR [rbp-0x4],ebx
   140004fdc:	4c 8b 25 65 a2 00 00 	mov    r12,QWORD PTR [rip+0xa265]        # 14000f248 <bigbuf_in>
   140004fe3:	0f b7 05 66 30 00 00 	movzx  eax,WORD PTR [rip+0x3066]        # 140008050 <Single>
   140004fea:	66 85 c0             	test   ax,ax
   140004fed:	75 17                	jne    140005006 <readwrite+0x525>
   140004fef:	89 d8                	mov    eax,ebx
   140004ff1:	89 05 15 a2 00 00    	mov    DWORD PTR [rip+0xa215],eax        # 14000f20c <insaved>
   140004ff7:	b9 00 00 00 00       	mov    ecx,0x0
   140004ffc:	e8 ef 2b 00 00       	call   140007bf0 <close>
   140005001:	eb 04                	jmp    140005007 <readwrite+0x526>
   140005003:	90                   	nop
   140005004:	eb 01                	jmp    140005007 <readwrite+0x526>
   140005006:	90                   	nop
   140005007:	81 7d fc 08 20 00 00 	cmp    DWORD PTR [rbp-0x4],0x2008
   14000500e:	77 09                	ja     140005019 <readwrite+0x538>
   140005010:	81 7d f8 08 20 00 00 	cmp    DWORD PTR [rbp-0x8],0x2008
   140005017:	76 27                	jbe    140005040 <readwrite+0x55f>
   140005019:	8b 55 f8             	mov    edx,DWORD PTR [rbp-0x8]
   14000501c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000501f:	41 89 d0             	mov    r8d,edx
   140005022:	89 c2                	mov    edx,eax
   140005024:	48 8d 05 f5 4a 00 00 	lea    rax,[rip+0x4af5]        # 140009b20 <.rdata+0x830>
   14000502b:	48 89 c1             	mov    rcx,rax
   14000502e:	e8 99 e4 ff ff       	call   1400034cc <holler>
   140005033:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [rbp-0x8],0x0
   14000503a:	8b 45 f8             	mov    eax,DWORD PTR [rbp-0x8]
   14000503d:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140005040:	66 83 7d f6 00       	cmp    WORD PTR [rbp-0xa],0x0
   140005045:	75 19                	jne    140005060 <readwrite+0x57f>
   140005047:	48 8d 05 f0 4a 00 00 	lea    rax,[rip+0x4af0]        # 140009b3e <.rdata+0x84e>
   14000504e:	48 89 c1             	mov    rcx,rax
   140005051:	e8 76 e4 ff ff       	call   1400034cc <holler>
   140005056:	b8 01 00 00 00       	mov    eax,0x1
   14000505b:	e9 56 01 00 00       	jmp    1400051b6 <readwrite+0x6d5>
   140005060:	83 7d f8 00          	cmp    DWORD PTR [rbp-0x8],0x0
   140005064:	74 66                	je     1400050cc <readwrite+0x5eb>
   140005066:	8b 45 f8             	mov    eax,DWORD PTR [rbp-0x8]
   140005069:	41 89 c0             	mov    r8d,eax
   14000506c:	4c 89 ea             	mov    rdx,r13
   14000506f:	b9 01 00 00 00       	mov    ecx,0x1
   140005074:	e8 2f 2c 00 00       	call   140007ca8 <write>
   140005079:	89 c3                	mov    ebx,eax
   14000507b:	b9 00 00 00 00       	mov    ecx,0x0
   140005080:	48 8b 05 d9 b4 00 00 	mov    rax,QWORD PTR [rip+0xb4d9]        # 140010560 <__imp___acrt_iob_func>
   140005087:	ff d0                	call   rax
   140005089:	48 89 c1             	mov    rcx,rax
   14000508c:	e8 3f 2c 00 00       	call   140007cd0 <fflush>
   140005091:	85 db                	test   ebx,ebx
   140005093:	7e 37                	jle    1400050cc <readwrite+0x5eb>
   140005095:	0f b7 05 f4 a1 00 00 	movzx  eax,WORD PTR [rip+0xa1f4]        # 14000f290 <o_wfile>
   14000509c:	66 85 c0             	test   ax,ax
   14000509f:	74 10                	je     1400050b1 <readwrite+0x5d0>
   1400050a1:	41 89 d8             	mov    r8d,ebx
   1400050a4:	4c 89 ea             	mov    rdx,r13
   1400050a7:	b9 01 00 00 00       	mov    ecx,0x1
   1400050ac:	e8 2f f8 ff ff       	call   1400048e0 <oprint>
   1400050b1:	48 63 c3             	movsxd rax,ebx
   1400050b4:	49 01 c5             	add    r13,rax
   1400050b7:	89 d8                	mov    eax,ebx
   1400050b9:	29 45 f8             	sub    DWORD PTR [rbp-0x8],eax
   1400050bc:	8b 05 4e a1 00 00    	mov    eax,DWORD PTR [rip+0xa14e]        # 14000f210 <wrote_out>
   1400050c2:	89 da                	mov    edx,ebx
   1400050c4:	01 d0                	add    eax,edx
   1400050c6:	89 05 44 a1 00 00    	mov    DWORD PTR [rip+0xa144],eax        # 14000f210 <wrote_out>
   1400050cc:	83 7d fc 00          	cmp    DWORD PTR [rbp-0x4],0x0
   1400050d0:	74 5a                	je     14000512c <readwrite+0x64b>
   1400050d2:	8b 05 b0 a1 00 00    	mov    eax,DWORD PTR [rip+0xa1b0]        # 14000f288 <o_interval>
   1400050d8:	85 c0                	test   eax,eax
   1400050da:	74 11                	je     1400050ed <readwrite+0x60c>
   1400050dc:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400050df:	89 c2                	mov    edx,eax
   1400050e1:	4c 89 e1             	mov    rcx,r12
   1400050e4:	e8 91 e6 ff ff       	call   14000377a <findline>
   1400050e9:	89 c3                	mov    ebx,eax
   1400050eb:	eb 03                	jmp    1400050f0 <readwrite+0x60f>
   1400050ed:	8b 5d fc             	mov    ebx,DWORD PTR [rbp-0x4]
   1400050f0:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   1400050f3:	41 b9 00 00 00 00    	mov    r9d,0x0
   1400050f9:	41 89 d8             	mov    r8d,ebx
   1400050fc:	4c 89 e2             	mov    rdx,r12
   1400050ff:	48 89 c1             	mov    rcx,rax
   140005102:	48 8b 05 2f b7 00 00 	mov    rax,QWORD PTR [rip+0xb72f]        # 140010838 <__imp_send>
   140005109:	ff d0                	call   rax
   14000510b:	89 c3                	mov    ebx,eax
   14000510d:	85 db                	test   ebx,ebx
   14000510f:	7e 1b                	jle    14000512c <readwrite+0x64b>
   140005111:	48 63 c3             	movsxd rax,ebx
   140005114:	49 01 c4             	add    r12,rax
   140005117:	89 d8                	mov    eax,ebx
   140005119:	29 45 fc             	sub    DWORD PTR [rbp-0x4],eax
   14000511c:	8b 05 f2 a0 00 00    	mov    eax,DWORD PTR [rip+0xa0f2]        # 14000f214 <wrote_net>
   140005122:	89 da                	mov    edx,ebx
   140005124:	01 d0                	add    eax,edx
   140005126:	89 05 e8 a0 00 00    	mov    DWORD PTR [rip+0xa0e8],eax        # 14000f214 <wrote_net>
   14000512c:	8b 05 56 a1 00 00    	mov    eax,DWORD PTR [rip+0xa156]        # 14000f288 <o_interval>
   140005132:	85 c0                	test   eax,eax
   140005134:	74 22                	je     140005158 <readwrite+0x677>
   140005136:	8b 05 4c a1 00 00    	mov    eax,DWORD PTR [rip+0xa14c]        # 14000f288 <o_interval>
   14000513c:	89 c1                	mov    ecx,eax
   14000513e:	48 8b 05 43 b5 00 00 	mov    rax,QWORD PTR [rip+0xb543]        # 140010688 <__imp__sleep>
   140005145:	ff d0                	call   rax
   140005147:	48 8b 05 d2 b4 00 00 	mov    rax,QWORD PTR [rip+0xb4d2]        # 140010620 <__imp__errno>
   14000514e:	ff d0                	call   rax
   140005150:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140005156:	eb 1c                	jmp    140005174 <readwrite+0x693>
   140005158:	83 7d fc 00          	cmp    DWORD PTR [rbp-0x4],0x0
   14000515c:	75 06                	jne    140005164 <readwrite+0x683>
   14000515e:	83 7d f8 00          	cmp    DWORD PTR [rbp-0x8],0x0
   140005162:	74 10                	je     140005174 <readwrite+0x693>
   140005164:	0f b7 45 f6          	movzx  eax,WORD PTR [rbp-0xa]
   140005168:	83 e8 01             	sub    eax,0x1
   14000516b:	66 89 45 f6          	mov    WORD PTR [rbp-0xa],ax
   14000516f:	e9 93 fe ff ff       	jmp    140005007 <readwrite+0x526>
   140005174:	48 8b 15 dd a0 00 00 	mov    rdx,QWORD PTR [rip+0xa0dd]        # 14000f258 <ding1>
   14000517b:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   14000517e:	48 89 c1             	mov    rcx,rax
   140005181:	e8 c2 0f 00 00       	call   140006148 <__WSAFDIsSet>
   140005186:	85 c0                	test   eax,eax
   140005188:	0f 85 17 fb ff ff    	jne    140004ca5 <readwrite+0x1c4>
   14000518e:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   140005191:	ba 02 00 00 00       	mov    edx,0x2
   140005196:	48 89 c1             	mov    rcx,rax
   140005199:	48 8b 05 a8 b6 00 00 	mov    rax,QWORD PTR [rip+0xb6a8]        # 140010848 <__imp_shutdown>
   1400051a0:	ff d0                	call   rax
   1400051a2:	8b 45 40             	mov    eax,DWORD PTR [rbp+0x40]
   1400051a5:	48 89 c1             	mov    rcx,rax
   1400051a8:	48 8b 05 11 b6 00 00 	mov    rax,QWORD PTR [rip+0xb611]        # 1400107c0 <__imp_closesocket>
   1400051af:	ff d0                	call   rax
   1400051b1:	b8 00 00 00 00       	mov    eax,0x0
   1400051b6:	48 83 c4 78          	add    rsp,0x78
   1400051ba:	5b                   	pop    rbx
   1400051bb:	5e                   	pop    rsi
   1400051bc:	5f                   	pop    rdi
   1400051bd:	41 5c                	pop    r12
   1400051bf:	41 5d                	pop    r13
   1400051c1:	5d                   	pop    rbp
   1400051c2:	c3                   	ret
