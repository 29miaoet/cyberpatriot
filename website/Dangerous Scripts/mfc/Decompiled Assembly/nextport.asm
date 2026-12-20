
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140003dc5 <nextport>:
   140003dc5:	55                   	push   rbp
   140003dc6:	56                   	push   rsi
   140003dc7:	53                   	push   rbx
   140003dc8:	48 83 ec 20          	sub    rsp,0x20
   140003dcc:	48 8d 6c 24 20       	lea    rbp,[rsp+0x20]
   140003dd1:	48 89 4d 20          	mov    QWORD PTR [rbp+0x20],rcx
   140003dd5:	bb 70 11 01 00       	mov    ebx,0x11170
   140003dda:	eb 2e                	jmp    140003e0a <nextport+0x45>
   140003ddc:	e8 47 3f 00 00       	call   140007d28 <rand>
   140003de1:	0f b7 f0             	movzx  esi,ax
   140003de4:	89 f2                	mov    edx,esi
   140003de6:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003dea:	48 01 d0             	add    rax,rdx
   140003ded:	0f b6 00             	movzx  eax,BYTE PTR [rax]
   140003df0:	3c 01                	cmp    al,0x1
   140003df2:	75 0e                	jne    140003e02 <nextport+0x3d>
   140003df4:	89 f2                	mov    edx,esi
   140003df6:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003dfa:	48 01 d0             	add    rax,rdx
   140003dfd:	c6 00 02             	mov    BYTE PTR [rax],0x2
   140003e00:	eb 0c                	jmp    140003e0e <nextport+0x49>
   140003e02:	be 00 00 00 00       	mov    esi,0x0
   140003e07:	83 eb 01             	sub    ebx,0x1
   140003e0a:	85 db                	test   ebx,ebx
   140003e0c:	75 ce                	jne    140003ddc <nextport+0x17>
   140003e0e:	85 f6                	test   esi,esi
   140003e10:	74 04                	je     140003e16 <nextport+0x51>
   140003e12:	89 f0                	mov    eax,esi
   140003e14:	eb 39                	jmp    140003e4f <nextport+0x8a>
   140003e16:	bb ff ff 00 00       	mov    ebx,0xffff
   140003e1b:	eb 21                	jmp    140003e3e <nextport+0x79>
   140003e1d:	89 da                	mov    edx,ebx
   140003e1f:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003e23:	48 01 d0             	add    rax,rdx
   140003e26:	0f b6 00             	movzx  eax,BYTE PTR [rax]
   140003e29:	3c 01                	cmp    al,0x1
   140003e2b:	75 0e                	jne    140003e3b <nextport+0x76>
   140003e2d:	89 da                	mov    edx,ebx
   140003e2f:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003e33:	48 01 d0             	add    rax,rdx
   140003e36:	c6 00 02             	mov    BYTE PTR [rax],0x2
   140003e39:	eb 07                	jmp    140003e42 <nextport+0x7d>
   140003e3b:	83 eb 01             	sub    ebx,0x1
   140003e3e:	85 db                	test   ebx,ebx
   140003e40:	75 db                	jne    140003e1d <nextport+0x58>
   140003e42:	85 db                	test   ebx,ebx
   140003e44:	74 04                	je     140003e4a <nextport+0x85>
   140003e46:	89 d8                	mov    eax,ebx
   140003e48:	eb 05                	jmp    140003e4f <nextport+0x8a>
   140003e4a:	b8 00 00 00 00       	mov    eax,0x0
   140003e4f:	48 83 c4 20          	add    rsp,0x20
   140003e53:	5b                   	pop    rbx
   140003e54:	5e                   	pop    rsi
   140003e55:	5d                   	pop    rbp
   140003e56:	c3                   	ret
