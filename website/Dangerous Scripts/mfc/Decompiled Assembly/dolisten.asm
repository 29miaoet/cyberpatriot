
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

0000000140004277 <dolisten>:
   140004277:	55                   	push   rbp
   140004278:	48 89 e5             	mov    rbp,rsp
   14000427b:	56                   	push   rsi
   14000427c:	53                   	push   rbx
   14000427d:	48 83 ec 60          	sub    rsp,0x60
   140004281:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140004285:	89 d0                	mov    eax,edx
   140004287:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   14000428b:	44 89 ca             	mov    edx,r9d
   14000428e:	66 89 45 18          	mov    WORD PTR [rbp+0x18],ax
   140004292:	89 d0                	mov    eax,edx
   140004294:	66 89 45 28          	mov    WORD PTR [rbp+0x28],ax
   140004298:	48 c7 45 e8 00 00 00 	mov    QWORD PTR [rbp-0x18],0x0
   14000429f:	00 
   1400042a0:	48 8b 05 79 c3 00 00 	mov    rax,QWORD PTR [rip+0xc379]        # 140010620 <__imp__errno>
   1400042a7:	ff d0                	call   rax
   1400042a9:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400042af:	44 0f b7 45 28       	movzx  r8d,WORD PTR [rbp+0x28]
   1400042b4:	0f b7 55 18          	movzx  edx,WORD PTR [rbp+0x18]
   1400042b8:	48 8b 4d 20          	mov    rcx,QWORD PTR [rbp+0x20]
   1400042bc:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400042c0:	45 89 c1             	mov    r9d,r8d
   1400042c3:	49 89 c8             	mov    r8,rcx
   1400042c6:	48 89 c1             	mov    rcx,rax
   1400042c9:	e8 19 fc ff ff       	call   140003ee7 <doconnect>
   1400042ce:	89 45 cc             	mov    DWORD PTR [rbp-0x34],eax
   1400042d1:	85 c0                	test   eax,eax
   1400042d3:	7f 0a                	jg     1400042df <dolisten+0x68>
   1400042d5:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400042da:	e9 9b 04 00 00       	jmp    14000477a <dolisten+0x503>
   1400042df:	0f b7 05 ae af 00 00 	movzx  eax,WORD PTR [rip+0xafae]        # 14000f294 <o_udpmode>
   1400042e6:	66 85 c0             	test   ax,ax
   1400042e9:	74 18                	je     140004303 <dolisten+0x8c>
   1400042eb:	66 83 7d 28 00       	cmp    WORD PTR [rbp+0x28],0x0
   1400042f0:	75 3b                	jne    14000432d <dolisten+0xb6>
   1400042f2:	48 8d 05 fd 56 00 00 	lea    rax,[rip+0x56fd]        # 1400099f6 <.rdata+0x706>
   1400042f9:	48 89 c1             	mov    rcx,rax
   1400042fc:	e8 bd f2 ff ff       	call   1400035be <bail>
   140004301:	eb 2a                	jmp    14000432d <dolisten+0xb6>
   140004303:	48 63 45 cc          	movsxd rax,DWORD PTR [rbp-0x34]
   140004307:	ba 01 00 00 00       	mov    edx,0x1
   14000430c:	48 89 c1             	mov    rcx,rax
   14000430f:	48 8b 05 fa c4 00 00 	mov    rax,QWORD PTR [rip+0xc4fa]        # 140010810 <__imp_listen>
   140004316:	ff d0                	call   rax
   140004318:	89 c3                	mov    ebx,eax
   14000431a:	85 db                	test   ebx,ebx
   14000431c:	79 0f                	jns    14000432d <dolisten+0xb6>
   14000431e:	48 8d 05 e9 56 00 00 	lea    rax,[rip+0x56e9]        # 140009a0e <.rdata+0x71e>
   140004325:	48 89 c1             	mov    rcx,rax
   140004328:	e8 91 f2 ff ff       	call   1400035be <bail>
   14000432d:	0f b7 05 62 af 00 00 	movzx  eax,WORD PTR [rip+0xaf62]        # 14000f296 <o_verbose>
   140004334:	66 85 c0             	test   ax,ax
   140004337:	0f 84 fe 00 00 00    	je     14000443b <dolisten+0x1c4>
   14000433d:	c7 45 d4 10 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x10
   140004344:	48 8b 15 dd ae 00 00 	mov    rdx,QWORD PTR [rip+0xaedd]        # 14000f228 <lclend>
   14000434b:	48 63 45 cc          	movsxd rax,DWORD PTR [rbp-0x34]
   14000434f:	48 8d 4d d4          	lea    rcx,[rbp-0x2c]
   140004353:	49 89 c8             	mov    r8,rcx
   140004356:	48 89 c1             	mov    rcx,rax
   140004359:	48 8b 05 90 c4 00 00 	mov    rax,QWORD PTR [rip+0xc490]        # 1400107f0 <__imp_getsockname>
   140004360:	ff d0                	call   rax
   140004362:	89 c3                	mov    ebx,eax
   140004364:	85 db                	test   ebx,ebx
   140004366:	79 0f                	jns    140004377 <dolisten+0x100>
   140004368:	48 8d 05 b4 56 00 00 	lea    rax,[rip+0x56b4]        # 140009a23 <.rdata+0x733>
   14000436f:	48 89 c1             	mov    rcx,rax
   140004372:	e8 55 f1 ff ff       	call   1400034cc <holler>
   140004377:	48 8b 05 d2 ae 00 00 	mov    rax,QWORD PTR [rip+0xaed2]        # 14000f250 <bigbuf_net>
   14000437e:	48 be 6c 69 73 74 65 	movabs rsi,0x6e696e657473696c
   140004385:	6e 69 6e 
   140004388:	48 89 30             	mov    QWORD PTR [rax],rsi
   14000438b:	48 be 6e 67 20 6f 6e 	movabs rsi,0x5b206e6f20676e
   140004392:	20 5b 00 
   140004395:	48 89 70 07          	mov    QWORD PTR [rax+0x7],rsi
   140004399:	48 8b 05 88 ae 00 00 	mov    rax,QWORD PTR [rip+0xae88]        # 14000f228 <lclend>
   1400043a0:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400043a3:	85 c0                	test   eax,eax
   1400043a5:	74 29                	je     1400043d0 <dolisten+0x159>
   1400043a7:	48 8b 05 7a ae 00 00 	mov    rax,QWORD PTR [rip+0xae7a]        # 14000f228 <lclend>
   1400043ae:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400043b1:	89 c1                	mov    ecx,eax
   1400043b3:	48 8b 05 4e c4 00 00 	mov    rax,QWORD PTR [rip+0xc44e]        # 140010808 <__imp_inet_ntoa>
   1400043ba:	ff d0                	call   rax
   1400043bc:	48 89 c2             	mov    rdx,rax
   1400043bf:	48 8b 05 8a ae 00 00 	mov    rax,QWORD PTR [rip+0xae8a]        # 14000f250 <bigbuf_net>
   1400043c6:	48 89 c1             	mov    rcx,rax
   1400043c9:	e8 72 39 00 00       	call   140007d40 <strcat>
   1400043ce:	eb 18                	jmp    1400043e8 <dolisten+0x171>
   1400043d0:	48 8b 1d 79 ae 00 00 	mov    rbx,QWORD PTR [rip+0xae79]        # 14000f250 <bigbuf_net>
   1400043d7:	48 89 d9             	mov    rcx,rbx
   1400043da:	e8 81 39 00 00       	call   140007d60 <strlen>
   1400043df:	48 01 d8             	add    rax,rbx
   1400043e2:	c7 00 61 6e 79 00    	mov    DWORD PTR [rax],0x796e61
   1400043e8:	48 8b 1d 61 ae 00 00 	mov    rbx,QWORD PTR [rip+0xae61]        # 14000f250 <bigbuf_net>
   1400043ef:	48 89 d9             	mov    rcx,rbx
   1400043f2:	e8 69 39 00 00       	call   140007d60 <strlen>
   1400043f7:	48 01 d8             	add    rax,rbx
   1400043fa:	48 bb 5d 20 25 64 20 	movabs rbx,0x2e2e2e206425205d
   140004401:	2e 2e 2e 
   140004404:	48 89 18             	mov    QWORD PTR [rax],rbx
   140004407:	c6 40 08 00          	mov    BYTE PTR [rax+0x8],0x0
   14000440b:	48 8b 05 16 ae 00 00 	mov    rax,QWORD PTR [rip+0xae16]        # 14000f228 <lclend>
   140004412:	0f b7 40 02          	movzx  eax,WORD PTR [rax+0x2]
   140004416:	0f b7 c0             	movzx  eax,ax
   140004419:	89 c1                	mov    ecx,eax
   14000441b:	48 8b 05 f6 c3 00 00 	mov    rax,QWORD PTR [rip+0xc3f6]        # 140010818 <__imp_ntohs>
   140004422:	ff d0                	call   rax
   140004424:	66 89 45 e6          	mov    WORD PTR [rbp-0x1a],ax
   140004428:	0f b7 55 e6          	movzx  edx,WORD PTR [rbp-0x1a]
   14000442c:	48 8b 05 1d ae 00 00 	mov    rax,QWORD PTR [rip+0xae1d]        # 14000f250 <bigbuf_net>
   140004433:	48 89 c1             	mov    rcx,rax
   140004436:	e8 91 f0 ff ff       	call   1400034cc <holler>
   14000443b:	0f b7 05 52 ae 00 00 	movzx  eax,WORD PTR [rip+0xae52]        # 14000f294 <o_udpmode>
   140004442:	66 85 c0             	test   ax,ax
   140004445:	0f 84 a2 00 00 00    	je     1400044ed <dolisten+0x276>
   14000444b:	c7 45 d4 10 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x10
   140004452:	8b 05 40 ae 00 00    	mov    eax,DWORD PTR [rip+0xae40]        # 14000f298 <o_wait>
   140004458:	89 c2                	mov    edx,eax
   14000445a:	b9 02 00 00 00       	mov    ecx,0x2
   14000445f:	e8 8b f2 ff ff       	call   1400036ef <arm>
   140004464:	48 89 e8             	mov    rax,rbp
   140004467:	48 89 c2             	mov    rdx,rax
   14000446a:	48 8d 05 8f ac 00 00 	lea    rax,[rip+0xac8f]        # 14000f100 <jbuf>
   140004471:	48 89 c1             	mov    rcx,rax
   140004474:	e8 f7 36 00 00       	call   140007b70 <__intrinsic_setjmpex>
   140004479:	85 c0                	test   eax,eax
   14000447b:	0f 85 b8 02 00 00    	jne    140004739 <dolisten+0x4c2>
   140004481:	48 8b 0d a8 ad 00 00 	mov    rcx,QWORD PTR [rip+0xada8]        # 14000f230 <remend>
   140004488:	48 8b 15 c1 ad 00 00 	mov    rdx,QWORD PTR [rip+0xadc1]        # 14000f250 <bigbuf_net>
   14000448f:	8b 75 cc             	mov    esi,DWORD PTR [rbp-0x34]
   140004492:	48 63 c6             	movsxd rax,esi
   140004495:	4c 8d 45 d4          	lea    r8,[rbp-0x2c]
   140004499:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   14000449e:	48 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],rcx
   1400044a3:	41 b9 02 00 00 00    	mov    r9d,0x2
   1400044a9:	41 b8 00 20 00 00    	mov    r8d,0x2000
   1400044af:	48 89 c1             	mov    rcx,rax
   1400044b2:	48 8b 05 6f c3 00 00 	mov    rax,QWORD PTR [rip+0xc36f]        # 140010828 <__imp_recvfrom>
   1400044b9:	ff d0                	call   rax
   1400044bb:	ba 00 00 00 00       	mov    edx,0x0
   1400044c0:	b9 00 00 00 00       	mov    ecx,0x0
   1400044c5:	e8 25 f2 ff ff       	call   1400036ef <arm>
   1400044ca:	48 8b 15 5f ad 00 00 	mov    rdx,QWORD PTR [rip+0xad5f]        # 14000f230 <remend>
   1400044d1:	48 63 c6             	movsxd rax,esi
   1400044d4:	41 b8 10 00 00 00    	mov    r8d,0x10
   1400044da:	48 89 c1             	mov    rcx,rax
   1400044dd:	48 8b 05 e4 c2 00 00 	mov    rax,QWORD PTR [rip+0xc2e4]        # 1400107c8 <__imp_connect>
   1400044e4:	ff d0                	call   rax
   1400044e6:	89 c3                	mov    ebx,eax
   1400044e8:	e9 8d 00 00 00       	jmp    14000457a <dolisten+0x303>
   1400044ed:	c7 45 d4 10 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x10
   1400044f4:	8b 05 9e ad 00 00    	mov    eax,DWORD PTR [rip+0xad9e]        # 14000f298 <o_wait>
   1400044fa:	89 c2                	mov    edx,eax
   1400044fc:	b9 02 00 00 00       	mov    ecx,0x2
   140004501:	e8 e9 f1 ff ff       	call   1400036ef <arm>
   140004506:	48 89 e8             	mov    rax,rbp
   140004509:	48 89 c2             	mov    rdx,rax
   14000450c:	48 8d 05 ed ab 00 00 	lea    rax,[rip+0xabed]        # 14000f100 <jbuf>
   140004513:	48 89 c1             	mov    rcx,rax
   140004516:	e8 55 36 00 00       	call   140007b70 <__intrinsic_setjmpex>
   14000451b:	85 c0                	test   eax,eax
   14000451d:	0f 85 19 02 00 00    	jne    14000473c <dolisten+0x4c5>
   140004523:	48 8b 15 06 ad 00 00 	mov    rdx,QWORD PTR [rip+0xad06]        # 14000f230 <remend>
   14000452a:	8b 75 cc             	mov    esi,DWORD PTR [rbp-0x34]
   14000452d:	48 63 c6             	movsxd rax,esi
   140004530:	48 8d 4d d4          	lea    rcx,[rbp-0x2c]
   140004534:	49 89 c8             	mov    r8,rcx
   140004537:	48 89 c1             	mov    rcx,rax
   14000453a:	48 8b 05 6f c2 00 00 	mov    rax,QWORD PTR [rip+0xc26f]        # 1400107b0 <__imp_accept>
   140004541:	ff d0                	call   rax
   140004543:	89 c3                	mov    ebx,eax
   140004545:	ba 00 00 00 00       	mov    edx,0x0
   14000454a:	b9 00 00 00 00       	mov    ecx,0x0
   14000454f:	e8 9b f1 ff ff       	call   1400036ef <arm>
   140004554:	48 63 c6             	movsxd rax,esi
   140004557:	ba 02 00 00 00       	mov    edx,0x2
   14000455c:	48 89 c1             	mov    rcx,rax
   14000455f:	48 8b 05 e2 c2 00 00 	mov    rax,QWORD PTR [rip+0xc2e2]        # 140010848 <__imp_shutdown>
   140004566:	ff d0                	call   rax
   140004568:	48 63 c6             	movsxd rax,esi
   14000456b:	48 89 c1             	mov    rcx,rax
   14000456e:	48 8b 05 4b c2 00 00 	mov    rax,QWORD PTR [rip+0xc24b]        # 1400107c0 <__imp_closesocket>
   140004575:	ff d0                	call   rax
   140004577:	89 5d cc             	mov    DWORD PTR [rbp-0x34],ebx
   14000457a:	85 db                	test   ebx,ebx
   14000457c:	0f 88 cc 01 00 00    	js     14000474e <dolisten+0x4d7>
   140004582:	48 8b 05 c7 ac 00 00 	mov    rax,QWORD PTR [rip+0xacc7]        # 14000f250 <bigbuf_net>
   140004589:	41 b8 40 00 00 00    	mov    r8d,0x40
   14000458f:	ba 00 00 00 00       	mov    edx,0x0
   140004594:	48 89 c1             	mov    rcx,rax
   140004597:	e8 84 37 00 00       	call   140007d20 <memset>
   14000459c:	48 8b 05 ad ac 00 00 	mov    rax,QWORD PTR [rip+0xacad]        # 14000f250 <bigbuf_net>
   1400045a3:	48 83 c0 20          	add    rax,0x20
   1400045a7:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   1400045ab:	c7 45 d4 10 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x10
   1400045b2:	48 8b 15 6f ac 00 00 	mov    rdx,QWORD PTR [rip+0xac6f]        # 14000f228 <lclend>
   1400045b9:	48 63 45 cc          	movsxd rax,DWORD PTR [rbp-0x34]
   1400045bd:	48 8d 4d d4          	lea    rcx,[rbp-0x2c]
   1400045c1:	49 89 c8             	mov    r8,rcx
   1400045c4:	48 89 c1             	mov    rcx,rax
   1400045c7:	48 8b 05 22 c2 00 00 	mov    rax,QWORD PTR [rip+0xc222]        # 1400107f0 <__imp_getsockname>
   1400045ce:	ff d0                	call   rax
   1400045d0:	89 c3                	mov    ebx,eax
   1400045d2:	85 db                	test   ebx,ebx
   1400045d4:	79 0f                	jns    1400045e5 <dolisten+0x36e>
   1400045d6:	48 8d 05 5f 54 00 00 	lea    rax,[rip+0x545f]        # 140009a3c <.rdata+0x74c>
   1400045dd:	48 89 c1             	mov    rcx,rax
   1400045e0:	e8 e7 ee ff ff       	call   1400034cc <holler>
   1400045e5:	48 8b 05 3c ac 00 00 	mov    rax,QWORD PTR [rip+0xac3c]        # 14000f228 <lclend>
   1400045ec:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400045ef:	89 c1                	mov    ecx,eax
   1400045f1:	48 8b 05 10 c2 00 00 	mov    rax,QWORD PTR [rip+0xc210]        # 140010808 <__imp_inet_ntoa>
   1400045f8:	ff d0                	call   rax
   1400045fa:	48 89 c2             	mov    rdx,rax
   1400045fd:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140004601:	48 89 c1             	mov    rcx,rax
   140004604:	e8 4f 37 00 00       	call   140007d58 <strcpy>
   140004609:	48 8b 05 20 ac 00 00 	mov    rax,QWORD PTR [rip+0xac20]        # 14000f230 <remend>
   140004610:	0f b7 40 02          	movzx  eax,WORD PTR [rax+0x2]
   140004614:	0f b7 c0             	movzx  eax,ax
   140004617:	89 c1                	mov    ecx,eax
   140004619:	48 8b 05 f8 c1 00 00 	mov    rax,QWORD PTR [rip+0xc1f8]        # 140010818 <__imp_ntohs>
   140004620:	ff d0                	call   rax
   140004622:	66 89 45 e6          	mov    WORD PTR [rbp-0x1a],ax
   140004626:	48 8b 05 03 ac 00 00 	mov    rax,QWORD PTR [rip+0xac03]        # 14000f230 <remend>
   14000462d:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140004630:	89 c1                	mov    ecx,eax
   140004632:	48 8b 05 cf c1 00 00 	mov    rax,QWORD PTR [rip+0xc1cf]        # 140010808 <__imp_inet_ntoa>
   140004639:	ff d0                	call   rax
   14000463b:	48 89 c2             	mov    rdx,rax
   14000463e:	48 8b 05 0b ac 00 00 	mov    rax,QWORD PTR [rip+0xac0b]        # 14000f250 <bigbuf_net>
   140004645:	48 89 c1             	mov    rcx,rax
   140004648:	e8 0b 37 00 00       	call   140007d58 <strcpy>
   14000464d:	0f b7 05 3a ac 00 00 	movzx  eax,WORD PTR [rip+0xac3a]        # 14000f28e <o_nflag>
   140004654:	0f b7 d0             	movzx  edx,ax
   140004657:	48 8b 05 f2 ab 00 00 	mov    rax,QWORD PTR [rip+0xabf2]        # 14000f250 <bigbuf_net>
   14000465e:	48 89 c1             	mov    rcx,rax
   140004661:	e8 da f1 ff ff       	call   140003840 <gethostpoop>
   140004666:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   14000466a:	48 8b 05 af bf 00 00 	mov    rax,QWORD PTR [rip+0xbfaf]        # 140010620 <__imp__errno>
   140004671:	ff d0                	call   rax
   140004673:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140004679:	c7 45 d4 00 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x0
   140004680:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140004685:	74 28                	je     1400046af <dolisten+0x438>
   140004687:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   14000468b:	48 8d 90 c0 01 00 00 	lea    rdx,[rax+0x1c0]
   140004692:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140004696:	41 b8 10 00 00 00    	mov    r8d,0x10
   14000469c:	48 89 c1             	mov    rcx,rax
   14000469f:	e8 6c 36 00 00       	call   140007d10 <memcmp>
   1400046a4:	85 c0                	test   eax,eax
   1400046a6:	74 07                	je     1400046af <dolisten+0x438>
   1400046a8:	c7 45 d4 01 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x1
   1400046af:	66 83 7d 18 00       	cmp    WORD PTR [rbp+0x18],0x0
   1400046b4:	74 11                	je     1400046c7 <dolisten+0x450>
   1400046b6:	0f b7 45 e6          	movzx  eax,WORD PTR [rbp-0x1a]
   1400046ba:	66 3b 45 18          	cmp    ax,WORD PTR [rbp+0x18]
   1400046be:	74 07                	je     1400046c7 <dolisten+0x450>
   1400046c0:	c7 45 d4 01 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x1
   1400046c7:	8b 45 d4             	mov    eax,DWORD PTR [rbp-0x2c]
   1400046ca:	85 c0                	test   eax,eax
   1400046cc:	74 33                	je     140004701 <dolisten+0x48a>
   1400046ce:	0f b7 55 e6          	movzx  edx,WORD PTR [rbp-0x1a]
   1400046d2:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400046d6:	4c 8d 80 00 01 00 00 	lea    r8,[rax+0x100]
   1400046dd:	48 8b 4d e8          	mov    rcx,QWORD PTR [rbp-0x18]
   1400046e1:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   1400046e5:	89 54 24 20          	mov    DWORD PTR [rsp+0x20],edx
   1400046e9:	4d 89 c1             	mov    r9,r8
   1400046ec:	49 89 c8             	mov    r8,rcx
   1400046ef:	48 89 c2             	mov    rdx,rax
   1400046f2:	48 8d 05 5f 53 00 00 	lea    rax,[rip+0x535f]        # 140009a58 <.rdata+0x768>
   1400046f9:	48 89 c1             	mov    rcx,rax
   1400046fc:	e8 bd ee ff ff       	call   1400035be <bail>
   140004701:	0f b7 55 e6          	movzx  edx,WORD PTR [rbp-0x1a]
   140004705:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140004709:	4c 8d 80 00 01 00 00 	lea    r8,[rax+0x100]
   140004710:	48 8b 4d e8          	mov    rcx,QWORD PTR [rbp-0x18]
   140004714:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140004718:	89 54 24 20          	mov    DWORD PTR [rsp+0x20],edx
   14000471c:	4d 89 c1             	mov    r9,r8
   14000471f:	49 89 c8             	mov    r8,rcx
   140004722:	48 89 c2             	mov    rdx,rax
   140004725:	48 8d 05 5c 53 00 00 	lea    rax,[rip+0x535c]        # 140009a88 <.rdata+0x798>
   14000472c:	48 89 c1             	mov    rcx,rax
   14000472f:	e8 98 ed ff ff       	call   1400034cc <holler>
   140004734:	8b 45 cc             	mov    eax,DWORD PTR [rbp-0x34]
   140004737:	eb 41                	jmp    14000477a <dolisten+0x503>
   140004739:	90                   	nop
   14000473a:	eb 01                	jmp    14000473d <dolisten+0x4c6>
   14000473c:	90                   	nop
   14000473d:	48 8b 05 dc be 00 00 	mov    rax,QWORD PTR [rip+0xbedc]        # 140010620 <__imp__errno>
   140004744:	ff d0                	call   rax
   140004746:	c7 00 4c 27 00 00    	mov    DWORD PTR [rax],0x274c
   14000474c:	eb 01                	jmp    14000474f <dolisten+0x4d8>
   14000474e:	90                   	nop
   14000474f:	8b 5d cc             	mov    ebx,DWORD PTR [rbp-0x34]
   140004752:	48 63 c3             	movsxd rax,ebx
   140004755:	ba 02 00 00 00       	mov    edx,0x2
   14000475a:	48 89 c1             	mov    rcx,rax
   14000475d:	48 8b 05 e4 c0 00 00 	mov    rax,QWORD PTR [rip+0xc0e4]        # 140010848 <__imp_shutdown>
   140004764:	ff d0                	call   rax
   140004766:	48 63 c3             	movsxd rax,ebx
   140004769:	48 89 c1             	mov    rcx,rax
   14000476c:	48 8b 05 4d c0 00 00 	mov    rax,QWORD PTR [rip+0xc04d]        # 1400107c0 <__imp_closesocket>
   140004773:	ff d0                	call   rax
   140004775:	b8 ff ff ff ff       	mov    eax,0xffffffff
   14000477a:	48 83 c4 60          	add    rsp,0x60
   14000477e:	5b                   	pop    rbx
   14000477f:	5e                   	pop    rsi
   140004780:	5d                   	pop    rbp
   140004781:	c3                   	ret
