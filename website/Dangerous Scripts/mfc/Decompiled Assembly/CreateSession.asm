
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

00000001400025b0 <CreateSession>:
   1400025b0:	55                   	push   rbp
   1400025b1:	48 89 e5             	mov    rbp,rsp
   1400025b4:	48 83 c4 80          	add    rsp,0xffffffffffffff80
   1400025b8:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   1400025bf:	00 
   1400025c0:	48 c7 45 c8 00 00 00 	mov    QWORD PTR [rbp-0x38],0x0
   1400025c7:	00 
   1400025c8:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   1400025cf:	00 
   1400025d0:	b9 30 00 00 00       	mov    ecx,0x30
   1400025d5:	e8 2e 57 00 00       	call   140007d08 <malloc>
   1400025da:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400025de:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   1400025e3:	75 0a                	jne    1400025ef <CreateSession+0x3f>
   1400025e5:	b8 00 00 00 00       	mov    eax,0x0
   1400025ea:	e9 5b 02 00 00       	jmp    14000284a <CreateSession+0x29a>
   1400025ef:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400025f3:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   1400025fa:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400025fe:	48 c7 40 08 00 00 00 	mov    QWORD PTR [rax+0x8],0x0
   140002605:	00 
   140002606:	c7 45 d0 18 00 00 00 	mov    DWORD PTR [rbp-0x30],0x18
   14000260d:	48 c7 45 d8 00 00 00 	mov    QWORD PTR [rbp-0x28],0x0
   140002614:	00 
   140002615:	c7 45 e0 01 00 00 00 	mov    DWORD PTR [rbp-0x20],0x1
   14000261c:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002620:	48 8d 4d d0          	lea    rcx,[rbp-0x30]
   140002624:	48 8d 55 c0          	lea    rdx,[rbp-0x40]
   140002628:	41 b9 00 00 00 00    	mov    r9d,0x0
   14000262e:	49 89 c8             	mov    r8,rcx
   140002631:	48 89 c1             	mov    rcx,rax
   140002634:	48 8b 05 25 de 00 00 	mov    rax,QWORD PTR [rip+0xde25]        # 140010460 <__imp_CreatePipe>
   14000263b:	ff d0                	call   rax
   14000263d:	89 45 f4             	mov    DWORD PTR [rbp-0xc],eax
   140002640:	83 7d f4 00          	cmp    DWORD PTR [rbp-0xc],0x0
   140002644:	75 5e                	jne    1400026a4 <CreateSession+0xf4>
   140002646:	48 8b 05 6b de 00 00 	mov    rax,QWORD PTR [rip+0xde6b]        # 1400104b8 <__imp_GetLastError>
   14000264d:	ff d0                	call   rax
   14000264f:	89 c1                	mov    ecx,eax
   140002651:	41 b8 0a 00 00 00    	mov    r8d,0xa
   140002657:	48 8d 05 72 ca 00 00 	lea    rax,[rip+0xca72]        # 14000f0d0 <smbuff>
   14000265e:	48 89 c2             	mov    rdx,rax
   140002661:	e8 e2 55 00 00       	call   140007c48 <itoa>
   140002666:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   14000266d:	00 00 
   14000266f:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002676:	00 00 
   140002678:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   14000267f:	00 00 
   140002681:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002687:	41 b8 00 00 00 00    	mov    r8d,0x0
   14000268d:	48 89 c2             	mov    rdx,rax
   140002690:	48 8d 05 19 6b 00 00 	lea    rax,[rip+0x6b19]        # 1400091b0 <.rdata>
   140002697:	48 89 c1             	mov    rcx,rax
   14000269a:	e8 2d 0e 00 00       	call   1400034cc <holler>
   14000269f:	e9 23 01 00 00       	jmp    1400027c7 <CreateSession+0x217>
   1400026a4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400026a8:	48 8d 50 08          	lea    rdx,[rax+0x8]
   1400026ac:	48 8d 4d d0          	lea    rcx,[rbp-0x30]
   1400026b0:	48 8d 45 c8          	lea    rax,[rbp-0x38]
   1400026b4:	41 b9 00 00 00 00    	mov    r9d,0x0
   1400026ba:	49 89 c8             	mov    r8,rcx
   1400026bd:	48 89 c1             	mov    rcx,rax
   1400026c0:	48 8b 05 99 dd 00 00 	mov    rax,QWORD PTR [rip+0xdd99]        # 140010460 <__imp_CreatePipe>
   1400026c7:	ff d0                	call   rax
   1400026c9:	89 45 f4             	mov    DWORD PTR [rbp-0xc],eax
   1400026cc:	83 7d f4 00          	cmp    DWORD PTR [rbp-0xc],0x0
   1400026d0:	75 5e                	jne    140002730 <CreateSession+0x180>
   1400026d2:	48 8b 05 df dd 00 00 	mov    rax,QWORD PTR [rip+0xdddf]        # 1400104b8 <__imp_GetLastError>
   1400026d9:	ff d0                	call   rax
   1400026db:	89 c1                	mov    ecx,eax
   1400026dd:	41 b8 0a 00 00 00    	mov    r8d,0xa
   1400026e3:	48 8d 05 e6 c9 00 00 	lea    rax,[rip+0xc9e6]        # 14000f0d0 <smbuff>
   1400026ea:	48 89 c2             	mov    rdx,rax
   1400026ed:	e8 56 55 00 00       	call   140007c48 <itoa>
   1400026f2:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   1400026f9:	00 00 
   1400026fb:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002702:	00 00 
   140002704:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   14000270b:	00 00 
   14000270d:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002713:	41 b8 00 00 00 00    	mov    r8d,0x0
   140002719:	48 89 c2             	mov    rdx,rax
   14000271c:	48 8d 05 bd 6a 00 00 	lea    rax,[rip+0x6abd]        # 1400091e0 <.rdata+0x30>
   140002723:	48 89 c1             	mov    rcx,rax
   140002726:	e8 a1 0d 00 00       	call   1400034cc <holler>
   14000272b:	e9 97 00 00 00       	jmp    1400027c7 <CreateSession+0x217>
   140002730:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
   140002734:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   140002738:	48 89 c1             	mov    rcx,rax
   14000273b:	e8 11 05 00 00       	call   140002c51 <StartShell>
   140002740:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
   140002744:	48 89 42 10          	mov    QWORD PTR [rdx+0x10],rax
   140002748:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   14000274c:	48 89 c1             	mov    rcx,rax
   14000274f:	48 8b 05 02 dd 00 00 	mov    rax,QWORD PTR [rip+0xdd02]        # 140010458 <__IAT_start__>
   140002756:	ff d0                	call   rax
   140002758:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   14000275c:	48 89 c1             	mov    rcx,rax
   14000275f:	48 8b 05 f2 dc 00 00 	mov    rax,QWORD PTR [rip+0xdcf2]        # 140010458 <__IAT_start__>
   140002766:	ff d0                	call   rax
   140002768:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000276c:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140002770:	48 85 c0             	test   rax,rax
   140002773:	75 3d                	jne    1400027b2 <CreateSession+0x202>
   140002775:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   14000277c:	00 00 
   14000277e:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140002785:	00 00 
   140002787:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   14000278e:	00 00 
   140002790:	41 b9 00 00 00 00    	mov    r9d,0x0
   140002796:	41 b8 00 00 00 00    	mov    r8d,0x0
   14000279c:	ba 00 00 00 00       	mov    edx,0x0
   1400027a1:	48 8d 05 66 6a 00 00 	lea    rax,[rip+0x6a66]        # 14000920e <.rdata+0x5e>
   1400027a8:	48 89 c1             	mov    rcx,rax
   1400027ab:	e8 1c 0d 00 00       	call   1400034cc <holler>
   1400027b0:	eb 15                	jmp    1400027c7 <CreateSession+0x217>
   1400027b2:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400027b6:	48 c7 40 18 ff ff ff 	mov    QWORD PTR [rax+0x18],0xffffffffffffffff
   1400027bd:	ff 
   1400027be:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400027c2:	e9 83 00 00 00       	jmp    14000284a <CreateSession+0x29a>
   1400027c7:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   1400027cb:	48 85 c0             	test   rax,rax
   1400027ce:	74 10                	je     1400027e0 <CreateSession+0x230>
   1400027d0:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   1400027d4:	48 89 c1             	mov    rcx,rax
   1400027d7:	48 8b 05 7a dc 00 00 	mov    rax,QWORD PTR [rip+0xdc7a]        # 140010458 <__IAT_start__>
   1400027de:	ff d0                	call   rax
   1400027e0:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   1400027e4:	48 85 c0             	test   rax,rax
   1400027e7:	74 10                	je     1400027f9 <CreateSession+0x249>
   1400027e9:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   1400027ed:	48 89 c1             	mov    rcx,rax
   1400027f0:	48 8b 05 61 dc 00 00 	mov    rax,QWORD PTR [rip+0xdc61]        # 140010458 <__IAT_start__>
   1400027f7:	ff d0                	call   rax
   1400027f9:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400027fd:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002800:	48 85 c0             	test   rax,rax
   140002803:	74 13                	je     140002818 <CreateSession+0x268>
   140002805:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002809:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000280c:	48 89 c1             	mov    rcx,rax
   14000280f:	48 8b 05 42 dc 00 00 	mov    rax,QWORD PTR [rip+0xdc42]        # 140010458 <__IAT_start__>
   140002816:	ff d0                	call   rax
   140002818:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000281c:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   140002820:	48 85 c0             	test   rax,rax
   140002823:	74 14                	je     140002839 <CreateSession+0x289>
   140002825:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002829:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   14000282d:	48 89 c1             	mov    rcx,rax
   140002830:	48 8b 05 21 dc 00 00 	mov    rax,QWORD PTR [rip+0xdc21]        # 140010458 <__IAT_start__>
   140002837:	ff d0                	call   rax
   140002839:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000283d:	48 89 c1             	mov    rcx,rax
   140002840:	e8 9b 54 00 00       	call   140007ce0 <free>
   140002845:	b8 00 00 00 00       	mov    eax,0x0
   14000284a:	48 83 ec 80          	sub    rsp,0xffffffffffffff80
   14000284e:	5d                   	pop    rbp
   14000284f:	c3                   	ret
