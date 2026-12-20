
/mnt/data/mfc.txt:     file format pei-x86-64


Disassembly of section .text:

00000001400051c3 <main>:
   1400051c3:	55                   	push   rbp
   1400051c4:	56                   	push   rsi
   1400051c5:	53                   	push   rbx
   1400051c6:	48 83 c4 80          	add    rsp,0xffffffffffffff80
   1400051ca:	48 8d ac 24 80 00 00 	lea    rbp,[rsp+0x80]
   1400051d1:	00 
   1400051d2:	89 4d 20             	mov    DWORD PTR [rbp+0x20],ecx
   1400051d5:	48 89 55 28          	mov    QWORD PTR [rbp+0x28],rdx
   1400051d9:	e8 49 10 00 00       	call   140006227 <__main>
   1400051de:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   1400051e5:	00 
   1400051e6:	48 c7 45 c8 00 00 00 	mov    QWORD PTR [rbp-0x38],0x0
   1400051ed:	00 
   1400051ee:	48 c7 45 f0 00 00 00 	mov    QWORD PTR [rbp-0x10],0x0
   1400051f5:	00 
   1400051f6:	48 c7 45 e8 00 00 00 	mov    QWORD PTR [rbp-0x18],0x0
   1400051fd:	00 
   1400051fe:	66 c7 45 e6 00 00    	mov    WORD PTR [rbp-0x1a],0x0
   140005204:	66 c7 45 e4 00 00    	mov    WORD PTR [rbp-0x1c],0x0
   14000520a:	66 c7 45 c6 00 00    	mov    WORD PTR [rbp-0x3a],0x0
   140005210:	66 c7 45 e2 00 00    	mov    WORD PTR [rbp-0x1e],0x0
   140005216:	66 c7 45 e0 00 00    	mov    WORD PTR [rbp-0x20],0x0
   14000521c:	48 c7 45 d8 00 00 00 	mov    QWORD PTR [rbp-0x28],0x0
   140005223:	00 
   140005224:	c7 45 d4 00 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x0
   14000522b:	e8 42 df ff ff       	call   140003172 <res_init>
   140005230:	b9 10 00 00 00       	mov    ecx,0x10
   140005235:	e8 dc e4 ff ff       	call   140003716 <Hmalloc>
   14000523a:	48 89 05 e7 9f 00 00 	mov    QWORD PTR [rip+0x9fe7],rax        # 14000f228 <lclend>
   140005241:	b9 10 00 00 00       	mov    ecx,0x10
   140005246:	e8 cb e4 ff ff       	call   140003716 <Hmalloc>
   14000524b:	48 89 05 de 9f 00 00 	mov    QWORD PTR [rip+0x9fde],rax        # 14000f230 <remend>
   140005252:	b9 00 20 00 00       	mov    ecx,0x2000
   140005257:	e8 ba e4 ff ff       	call   140003716 <Hmalloc>
   14000525c:	48 89 05 e5 9f 00 00 	mov    QWORD PTR [rip+0x9fe5],rax        # 14000f248 <bigbuf_in>
   140005263:	b9 00 20 00 00       	mov    ecx,0x2000
   140005268:	e8 a9 e4 ff ff       	call   140003716 <Hmalloc>
   14000526d:	48 89 05 dc 9f 00 00 	mov    QWORD PTR [rip+0x9fdc],rax        # 14000f250 <bigbuf_net>
   140005274:	b9 08 02 00 00       	mov    ecx,0x208
   140005279:	e8 98 e4 ff ff       	call   140003716 <Hmalloc>
   14000527e:	48 89 05 d3 9f 00 00 	mov    QWORD PTR [rip+0x9fd3],rax        # 14000f258 <ding1>
   140005285:	b9 08 02 00 00       	mov    ecx,0x208
   14000528a:	e8 87 e4 ff ff       	call   140003716 <Hmalloc>
   14000528f:	48 89 05 ca 9f 00 00 	mov    QWORD PTR [rip+0x9fca],rax        # 14000f260 <ding2>
   140005296:	b9 4a 00 00 00       	mov    ecx,0x4a
   14000529b:	e8 76 e4 ff ff       	call   140003716 <Hmalloc>
   1400052a0:	48 89 05 c1 9f 00 00 	mov    QWORD PTR [rip+0x9fc1],rax        # 14000f268 <portpoop>
   1400052a7:	b9 01 00 00 00       	mov    ecx,0x1
   1400052ac:	e8 57 2a 00 00       	call   140007d08 <malloc>
   1400052b1:	48 89 05 c0 9f 00 00 	mov    QWORD PTR [rip+0x9fc0],rax        # 14000f278 <setsockopt_c>
   1400052b8:	48 8b 05 b9 9f 00 00 	mov    rax,QWORD PTR [rip+0x9fb9]        # 14000f278 <setsockopt_c>
   1400052bf:	c6 00 01             	mov    BYTE PTR [rax],0x1
   1400052c2:	48 8b 05 57 b3 00 00 	mov    rax,QWORD PTR [rip+0xb357]        # 140010620 <__imp__errno>
   1400052c9:	ff d0                	call   rax
   1400052cb:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400052d1:	c7 05 71 2d 00 00 04 	mov    DWORD PTR [rip+0x2d71],0x4        # 14000804c <gatesptr>
   1400052d8:	00 00 00 
   1400052db:	83 7d 20 01          	cmp    DWORD PTR [rbp+0x20],0x1
   1400052df:	0f 85 2d 05 00 00    	jne    140005812 <main+0x64f>
   1400052e5:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400052e9:	48 8b 18             	mov    rbx,QWORD PTR [rax]
   1400052ec:	b9 00 04 00 00       	mov    ecx,0x400
   1400052f1:	e8 20 e4 ff ff       	call   140003716 <Hmalloc>
   1400052f6:	48 89 45 28          	mov    QWORD PTR [rbp+0x28],rax
   1400052fa:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400052fe:	48 89 18             	mov    QWORD PTR [rax],rbx
   140005301:	b9 00 20 00 00       	mov    ecx,0x2000
   140005306:	e8 0b e4 ff ff       	call   140003716 <Hmalloc>
   14000530b:	48 89 c3             	mov    rbx,rax
   14000530e:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005312:	48 83 c0 08          	add    rax,0x8
   140005316:	48 89 18             	mov    QWORD PTR [rax],rbx
   140005319:	b9 02 00 00 00       	mov    ecx,0x2
   14000531e:	48 8b 05 3b b2 00 00 	mov    rax,QWORD PTR [rip+0xb23b]        # 140010560 <__imp___acrt_iob_func>
   140005325:	ff d0                	call   rax
   140005327:	49 89 c1             	mov    r9,rax
   14000532a:	41 b8 0a 00 00 00    	mov    r8d,0xa
   140005330:	ba 01 00 00 00       	mov    edx,0x1
   140005335:	48 8d 05 1a 48 00 00 	lea    rax,[rip+0x481a]        # 140009b56 <.rdata+0x866>
   14000533c:	48 89 c1             	mov    rcx,rax
   14000533f:	e8 a4 29 00 00       	call   140007ce8 <fwrite>
   140005344:	b9 02 00 00 00       	mov    ecx,0x2
   140005349:	48 8b 05 10 b2 00 00 	mov    rax,QWORD PTR [rip+0xb210]        # 140010560 <__imp___acrt_iob_func>
   140005350:	ff d0                	call   rax
   140005352:	48 89 c1             	mov    rcx,rax
   140005355:	e8 76 29 00 00       	call   140007cd0 <fflush>
   14000535a:	41 b8 00 20 00 00    	mov    r8d,0x2000
   140005360:	48 89 da             	mov    rdx,rbx
   140005363:	b9 00 00 00 00       	mov    ecx,0x0
   140005368:	e8 f3 28 00 00       	call   140007c60 <read>
   14000536d:	89 05 99 9e 00 00    	mov    DWORD PTR [rip+0x9e99],eax        # 14000f20c <insaved>
   140005373:	8b 05 93 9e 00 00    	mov    eax,DWORD PTR [rip+0x9e93]        # 14000f20c <insaved>
   140005379:	85 c0                	test   eax,eax
   14000537b:	75 0f                	jne    14000538c <main+0x1c9>
   14000537d:	48 8d 05 dd 47 00 00 	lea    rax,[rip+0x47dd]        # 140009b61 <.rdata+0x871>
   140005384:	48 89 c1             	mov    rcx,rax
   140005387:	e8 32 e2 ff ff       	call   1400035be <bail>
   14000538c:	8b 05 7a 9e 00 00    	mov    eax,DWORD PTR [rip+0x9e7a]        # 14000f20c <insaved>
   140005392:	89 c2                	mov    edx,eax
   140005394:	48 89 d9             	mov    rcx,rbx
   140005397:	e8 de e3 ff ff       	call   14000377a <findline>
   14000539c:	89 c6                	mov    esi,eax
   14000539e:	85 f6                	test   esi,esi
   1400053a0:	74 10                	je     1400053b2 <main+0x1ef>
   1400053a2:	8b 05 64 9e 00 00    	mov    eax,DWORD PTR [rip+0x9e64]        # 14000f20c <insaved>
   1400053a8:	89 f2                	mov    edx,esi
   1400053aa:	29 d0                	sub    eax,edx
   1400053ac:	89 05 5a 9e 00 00    	mov    DWORD PTR [rip+0x9e5a],eax        # 14000f20c <insaved>
   1400053b2:	8b 05 54 9e 00 00    	mov    eax,DWORD PTR [rip+0x9e54]        # 14000f20c <insaved>
   1400053b8:	85 c0                	test   eax,eax
   1400053ba:	74 21                	je     1400053dd <main+0x21a>
   1400053bc:	8b 05 4a 9e 00 00    	mov    eax,DWORD PTR [rip+0x9e4a]        # 14000f20c <insaved>
   1400053c2:	89 c1                	mov    ecx,eax
   1400053c4:	48 63 c6             	movsxd rax,esi
   1400053c7:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
   1400053cb:	48 8b 05 76 9e 00 00 	mov    rax,QWORD PTR [rip+0x9e76]        # 14000f248 <bigbuf_in>
   1400053d2:	49 89 c8             	mov    r8,rcx
   1400053d5:	48 89 c1             	mov    rcx,rax
   1400053d8:	e8 3b 29 00 00       	call   140007d18 <memcpy>
   1400053dd:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400053e1:	48 83 c0 08          	add    rax,0x8
   1400053e5:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400053e8:	ba 0a 00 00 00       	mov    edx,0xa
   1400053ed:	48 89 c1             	mov    rcx,rax
   1400053f0:	e8 53 29 00 00       	call   140007d48 <strchr>
   1400053f5:	48 89 c3             	mov    rbx,rax
   1400053f8:	48 85 db             	test   rbx,rbx
   1400053fb:	74 03                	je     140005400 <main+0x23d>
   1400053fd:	c6 03 00             	mov    BYTE PTR [rbx],0x0
   140005400:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005404:	48 83 c0 08          	add    rax,0x8
   140005408:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000540b:	ba 0d 00 00 00       	mov    edx,0xd
   140005410:	48 89 c1             	mov    rcx,rax
   140005413:	e8 30 29 00 00       	call   140007d48 <strchr>
   140005418:	48 89 c3             	mov    rbx,rax
   14000541b:	48 85 db             	test   rbx,rbx
   14000541e:	74 03                	je     140005423 <main+0x260>
   140005420:	c6 03 00             	mov    BYTE PTR [rbx],0x0
   140005423:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005427:	48 8b 58 08          	mov    rbx,QWORD PTR [rax+0x8]
   14000542b:	48 83 c3 01          	add    rbx,0x1
   14000542f:	be 02 00 00 00       	mov    esi,0x2
   140005434:	eb 33                	jmp    140005469 <main+0x2a6>
   140005436:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   140005439:	3c 20                	cmp    al,0x20
   14000543b:	75 05                	jne    140005442 <main+0x27f>
   14000543d:	c6 03 00             	mov    BYTE PTR [rbx],0x0
   140005440:	eb 23                	jmp    140005465 <main+0x2a2>
   140005442:	48 8d 43 ff          	lea    rax,[rbx-0x1]
   140005446:	0f b6 00             	movzx  eax,BYTE PTR [rax]
   140005449:	84 c0                	test   al,al
   14000544b:	75 18                	jne    140005465 <main+0x2a2>
   14000544d:	48 63 c6             	movsxd rax,esi
   140005450:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005457:	00 
   140005458:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   14000545c:	48 01 d0             	add    rax,rdx
   14000545f:	48 89 18             	mov    QWORD PTR [rax],rbx
   140005462:	83 c6 01             	add    esi,0x1
   140005465:	48 83 c3 01          	add    rbx,0x1
   140005469:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   14000546c:	84 c0                	test   al,al
   14000546e:	75 c6                	jne    140005436 <main+0x273>
   140005470:	89 75 20             	mov    DWORD PTR [rbp+0x20],esi
   140005473:	e9 9a 03 00 00       	jmp    140005812 <main+0x64f>
   140005478:	8d 46 b9             	lea    eax,[rsi-0x47]
   14000547b:	83 f8 33             	cmp    eax,0x33
   14000547e:	0f 87 70 03 00 00    	ja     1400057f4 <main+0x631>
   140005484:	89 c0                	mov    eax,eax
   140005486:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   14000548d:	00 
   14000548e:	48 8d 05 2b 48 00 00 	lea    rax,[rip+0x482b]        # 140009cc0 <.rdata+0x9d0>
   140005495:	8b 04 02             	mov    eax,DWORD PTR [rdx+rax*1]
   140005498:	48 98                	cdqe
   14000549a:	48 8d 15 1f 48 00 00 	lea    rdx,[rip+0x481f]        # 140009cc0 <.rdata+0x9d0>
   1400054a1:	48 01 d0             	add    rax,rdx
   1400054a4:	ff e0                	jmp    rax
   1400054a6:	48 8d 05 ba 46 00 00 	lea    rax,[rip+0x46ba]        # 140009b67 <.rdata+0x877>
   1400054ad:	48 89 c1             	mov    rcx,rax
   1400054b0:	e8 09 e1 ff ff       	call   1400035be <bail>
   1400054b5:	0f b7 05 c8 9d 00 00 	movzx  eax,WORD PTR [rip+0x9dc8]        # 14000f284 <o_alla>
   1400054bc:	83 c0 01             	add    eax,0x1
   1400054bf:	66 89 05 be 9d 00 00 	mov    WORD PTR [rip+0x9dbe],ax        # 14000f284 <o_alla>
   1400054c6:	e9 47 03 00 00       	jmp    140005812 <main+0x64f>
   1400054cb:	48 8b 05 7e 51 00 00 	mov    rax,QWORD PTR [rip+0x517e]        # 14000a650 <.refptr.optarg>
   1400054d2:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400054d5:	48 89 05 cc 9d 00 00 	mov    QWORD PTR [rip+0x9dcc],rax        # 14000f2a8 <pr00gie>
   1400054dc:	e9 31 03 00 00       	jmp    140005812 <main+0x64f>
   1400054e1:	0f b7 05 a4 9d 00 00 	movzx  eax,WORD PTR [rip+0x9da4]        # 14000f28c <o_listen>
   1400054e8:	83 c0 01             	add    eax,0x1
   1400054eb:	66 89 05 9a 9d 00 00 	mov    WORD PTR [rip+0x9d9a],ax        # 14000f28c <o_listen>
   1400054f2:	c7 45 d4 01 00 00 00 	mov    DWORD PTR [rbp-0x2c],0x1
   1400054f9:	e9 14 03 00 00       	jmp    140005812 <main+0x64f>
   1400054fe:	48 8b 05 9b af 00 00 	mov    rax,QWORD PTR [rip+0xaf9b]        # 1400104a0 <__imp_FreeConsole>
   140005505:	ff d0                	call   rax
   140005507:	e9 06 03 00 00       	jmp    140005812 <main+0x64f>
   14000550c:	48 8b 05 3d 51 00 00 	mov    rax,QWORD PTR [rip+0x513d]        # 14000a650 <.refptr.optarg>
   140005513:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005516:	48 89 c1             	mov    rcx,rax
   140005519:	e8 9a 27 00 00       	call   140007cb8 <atoi>
   14000551e:	89 c6                	mov    esi,eax
   140005520:	85 f6                	test   esi,esi
   140005522:	74 11                	je     140005535 <main+0x372>
   140005524:	89 f0                	mov    eax,esi
   140005526:	83 e0 1c             	and    eax,0x1c
   140005529:	39 c6                	cmp    esi,eax
   14000552b:	75 08                	jne    140005535 <main+0x372>
   14000552d:	89 35 19 2b 00 00    	mov    DWORD PTR [rip+0x2b19],esi        # 14000804c <gatesptr>
   140005533:	eb 11                	jmp    140005546 <main+0x383>
   140005535:	89 f2                	mov    edx,esi
   140005537:	48 8d 05 42 46 00 00 	lea    rax,[rip+0x4642]        # 140009b80 <.rdata+0x890>
   14000553e:	48 89 c1             	mov    rcx,rax
   140005541:	e8 78 e0 ff ff       	call   1400035be <bail>
   140005546:	e9 c7 02 00 00       	jmp    140005812 <main+0x64f>
   14000554b:	8b 05 b7 9c 00 00    	mov    eax,DWORD PTR [rip+0x9cb7]        # 14000f208 <gatesidx>
   140005551:	83 f8 08             	cmp    eax,0x8
   140005554:	7e 0f                	jle    140005565 <main+0x3a2>
   140005556:	48 8d 05 57 46 00 00 	lea    rax,[rip+0x4657]        # 140009bb4 <.rdata+0x8c4>
   14000555d:	48 89 c1             	mov    rcx,rax
   140005560:	e8 59 e0 ff ff       	call   1400035be <bail>
   140005565:	48 8b 05 cc 9c 00 00 	mov    rax,QWORD PTR [rip+0x9ccc]        # 14000f238 <gates>
   14000556c:	48 85 c0             	test   rax,rax
   14000556f:	75 11                	jne    140005582 <main+0x3bf>
   140005571:	b9 50 00 00 00       	mov    ecx,0x50
   140005576:	e8 9b e1 ff ff       	call   140003716 <Hmalloc>
   14000557b:	48 89 05 b6 9c 00 00 	mov    QWORD PTR [rip+0x9cb6],rax        # 14000f238 <gates>
   140005582:	0f b7 05 05 9d 00 00 	movzx  eax,WORD PTR [rip+0x9d05]        # 14000f28e <o_nflag>
   140005589:	0f b7 d0             	movzx  edx,ax
   14000558c:	48 8b 05 bd 50 00 00 	mov    rax,QWORD PTR [rip+0x50bd]        # 14000a650 <.refptr.optarg>
   140005593:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005596:	48 89 c1             	mov    rcx,rax
   140005599:	e8 a2 e2 ff ff       	call   140003840 <gethostpoop>
   14000559e:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   1400055a2:	48 83 7d b8 00       	cmp    QWORD PTR [rbp-0x48],0x0
   1400055a7:	74 1e                	je     1400055c7 <main+0x404>
   1400055a9:	48 8b 05 88 9c 00 00 	mov    rax,QWORD PTR [rip+0x9c88]        # 14000f238 <gates>
   1400055b0:	8b 15 52 9c 00 00    	mov    edx,DWORD PTR [rip+0x9c52]        # 14000f208 <gatesidx>
   1400055b6:	48 63 d2             	movsxd rdx,edx
   1400055b9:	48 c1 e2 03          	shl    rdx,0x3
   1400055bd:	48 01 c2             	add    rdx,rax
   1400055c0:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400055c4:	48 89 02             	mov    QWORD PTR [rdx],rax
   1400055c7:	8b 05 3b 9c 00 00    	mov    eax,DWORD PTR [rip+0x9c3b]        # 14000f208 <gatesidx>
   1400055cd:	83 c0 01             	add    eax,0x1
   1400055d0:	89 05 32 9c 00 00    	mov    DWORD PTR [rip+0x9c32],eax        # 14000f208 <gatesidx>
   1400055d6:	e9 37 02 00 00       	jmp    140005812 <main+0x64f>
   1400055db:	48 8b 05 3e b0 00 00 	mov    rax,QWORD PTR [rip+0xb03e]        # 140010620 <__imp__errno>
   1400055e2:	ff d0                	call   rax
   1400055e4:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400055ea:	e8 69 09 00 00       	call   140005f58 <helpme>
   1400055ef:	48 8b 05 5a 50 00 00 	mov    rax,QWORD PTR [rip+0x505a]        # 14000a650 <.refptr.optarg>
   1400055f6:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400055f9:	48 89 c1             	mov    rcx,rax
   1400055fc:	e8 b7 26 00 00       	call   140007cb8 <atoi>
   140005601:	0f b7 c0             	movzx  eax,ax
   140005604:	89 05 7e 9c 00 00    	mov    DWORD PTR [rip+0x9c7e],eax        # 14000f288 <o_interval>
   14000560a:	8b 05 78 9c 00 00    	mov    eax,DWORD PTR [rip+0x9c78]        # 14000f288 <o_interval>
   140005610:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
   140005616:	89 05 6c 9c 00 00    	mov    DWORD PTR [rip+0x9c6c],eax        # 14000f288 <o_interval>
   14000561c:	8b 05 66 9c 00 00    	mov    eax,DWORD PTR [rip+0x9c66]        # 14000f288 <o_interval>
   140005622:	85 c0                	test   eax,eax
   140005624:	0f 85 e8 01 00 00    	jne    140005812 <main+0x64f>
   14000562a:	48 8b 05 1f 50 00 00 	mov    rax,QWORD PTR [rip+0x501f]        # 14000a650 <.refptr.optarg>
   140005631:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005634:	48 89 c2             	mov    rdx,rax
   140005637:	48 8d 05 87 45 00 00 	lea    rax,[rip+0x4587]        # 140009bc5 <.rdata+0x8d5>
   14000563e:	48 89 c1             	mov    rcx,rax
   140005641:	e8 78 df ff ff       	call   1400035be <bail>
   140005646:	e9 c7 01 00 00       	jmp    140005812 <main+0x64f>
   14000564b:	0f b7 05 3a 9c 00 00 	movzx  eax,WORD PTR [rip+0x9c3a]        # 14000f28c <o_listen>
   140005652:	83 c0 01             	add    eax,0x1
   140005655:	66 89 05 30 9c 00 00 	mov    WORD PTR [rip+0x9c30],ax        # 14000f28c <o_listen>
   14000565c:	e9 b1 01 00 00       	jmp    140005812 <main+0x64f>
   140005661:	0f b7 05 26 9c 00 00 	movzx  eax,WORD PTR [rip+0x9c26]        # 14000f28e <o_nflag>
   140005668:	83 c0 01             	add    eax,0x1
   14000566b:	66 89 05 1c 9c 00 00 	mov    WORD PTR [rip+0x9c1c],ax        # 14000f28e <o_nflag>
   140005672:	e9 9b 01 00 00       	jmp    140005812 <main+0x64f>
   140005677:	48 8b 05 d2 4f 00 00 	mov    rax,QWORD PTR [rip+0x4fd2]        # 14000a650 <.refptr.optarg>
   14000567e:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005681:	48 89 05 e8 9b 00 00 	mov    QWORD PTR [rip+0x9be8],rax        # 14000f270 <stage>
   140005688:	0f b7 05 01 9c 00 00 	movzx  eax,WORD PTR [rip+0x9c01]        # 14000f290 <o_wfile>
   14000568f:	83 c0 01             	add    eax,0x1
   140005692:	66 89 05 f7 9b 00 00 	mov    WORD PTR [rip+0x9bf7],ax        # 14000f290 <o_wfile>
   140005699:	e9 74 01 00 00       	jmp    140005812 <main+0x64f>
   14000569e:	48 8b 05 ab 4f 00 00 	mov    rax,QWORD PTR [rip+0x4fab]        # 14000a650 <.refptr.optarg>
   1400056a5:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400056a8:	ba 00 00 00 00       	mov    edx,0x0
   1400056ad:	48 89 c1             	mov    rcx,rax
   1400056b0:	e8 fc e4 ff ff       	call   140003bb1 <getportpoop>
   1400056b5:	66 89 45 e6          	mov    WORD PTR [rbp-0x1a],ax
   1400056b9:	66 83 7d e6 00       	cmp    WORD PTR [rbp-0x1a],0x0
   1400056be:	0f 85 4e 01 00 00    	jne    140005812 <main+0x64f>
   1400056c4:	48 8b 05 85 4f 00 00 	mov    rax,QWORD PTR [rip+0x4f85]        # 14000a650 <.refptr.optarg>
   1400056cb:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400056ce:	48 89 c2             	mov    rdx,rax
   1400056d1:	48 8d 05 06 45 00 00 	lea    rax,[rip+0x4506]        # 140009bde <.rdata+0x8ee>
   1400056d8:	48 89 c1             	mov    rcx,rax
   1400056db:	e8 de de ff ff       	call   1400035be <bail>
   1400056e0:	e9 2d 01 00 00       	jmp    140005812 <main+0x64f>
   1400056e5:	0f b7 05 a6 9b 00 00 	movzx  eax,WORD PTR [rip+0x9ba6]        # 14000f292 <o_random>
   1400056ec:	83 c0 01             	add    eax,0x1
   1400056ef:	66 89 05 9c 9b 00 00 	mov    WORD PTR [rip+0x9b9c],ax        # 14000f292 <o_random>
   1400056f6:	e9 17 01 00 00       	jmp    140005812 <main+0x64f>
   1400056fb:	0f b7 05 8c 9b 00 00 	movzx  eax,WORD PTR [rip+0x9b8c]        # 14000f28e <o_nflag>
   140005702:	0f b7 d0             	movzx  edx,ax
   140005705:	48 8b 05 44 4f 00 00 	mov    rax,QWORD PTR [rip+0x4f44]        # 14000a650 <.refptr.optarg>
   14000570c:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000570f:	48 89 c1             	mov    rcx,rax
   140005712:	e8 29 e1 ff ff       	call   140003840 <gethostpoop>
   140005717:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
   14000571b:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   14000571f:	48 05 c0 01 00 00    	add    rax,0x1c0
   140005725:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140005729:	e9 e4 00 00 00       	jmp    140005812 <main+0x64f>
   14000572e:	0f b7 05 69 9b 00 00 	movzx  eax,WORD PTR [rip+0x9b69]        # 14000f29e <o_crlf>
   140005735:	83 c0 01             	add    eax,0x1
   140005738:	66 89 05 5f 9b 00 00 	mov    WORD PTR [rip+0x9b5f],ax        # 14000f29e <o_crlf>
   14000573f:	e9 ce 00 00 00       	jmp    140005812 <main+0x64f>
   140005744:	0f b7 05 49 9b 00 00 	movzx  eax,WORD PTR [rip+0x9b49]        # 14000f294 <o_udpmode>
   14000574b:	83 c0 01             	add    eax,0x1
   14000574e:	66 89 05 3f 9b 00 00 	mov    WORD PTR [rip+0x9b3f],ax        # 14000f294 <o_udpmode>
   140005755:	e9 b8 00 00 00       	jmp    140005812 <main+0x64f>
   14000575a:	0f b7 05 35 9b 00 00 	movzx  eax,WORD PTR [rip+0x9b35]        # 14000f296 <o_verbose>
   140005761:	83 c0 01             	add    eax,0x1
   140005764:	66 89 05 2b 9b 00 00 	mov    WORD PTR [rip+0x9b2b],ax        # 14000f296 <o_verbose>
   14000576b:	e9 a2 00 00 00       	jmp    140005812 <main+0x64f>
   140005770:	48 8b 05 d9 4e 00 00 	mov    rax,QWORD PTR [rip+0x4ed9]        # 14000a650 <.refptr.optarg>
   140005777:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000577a:	48 89 c1             	mov    rcx,rax
   14000577d:	e8 36 25 00 00       	call   140007cb8 <atoi>
   140005782:	89 05 10 9b 00 00    	mov    DWORD PTR [rip+0x9b10],eax        # 14000f298 <o_wait>
   140005788:	8b 05 0a 9b 00 00    	mov    eax,DWORD PTR [rip+0x9b0a]        # 14000f298 <o_wait>
   14000578e:	85 c0                	test   eax,eax
   140005790:	75 1c                	jne    1400057ae <main+0x5eb>
   140005792:	48 8b 05 b7 4e 00 00 	mov    rax,QWORD PTR [rip+0x4eb7]        # 14000a650 <.refptr.optarg>
   140005799:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000579c:	48 89 c2             	mov    rdx,rax
   14000579f:	48 8d 05 4e 44 00 00 	lea    rax,[rip+0x444e]        # 140009bf4 <.rdata+0x904>
   1400057a6:	48 89 c1             	mov    rcx,rax
   1400057a9:	e8 10 de ff ff       	call   1400035be <bail>
   1400057ae:	b9 08 00 00 00       	mov    ecx,0x8
   1400057b3:	e8 5e df ff ff       	call   140003716 <Hmalloc>
   1400057b8:	48 89 05 59 9a 00 00 	mov    QWORD PTR [rip+0x9a59],rax        # 14000f218 <timer1>
   1400057bf:	b9 08 00 00 00       	mov    ecx,0x8
   1400057c4:	e8 4d df ff ff       	call   140003716 <Hmalloc>
   1400057c9:	48 89 05 50 9a 00 00 	mov    QWORD PTR [rip+0x9a50],rax        # 14000f220 <timer2>
   1400057d0:	8b 15 c2 9a 00 00    	mov    edx,DWORD PTR [rip+0x9ac2]        # 14000f298 <o_wait>
   1400057d6:	48 8b 05 3b 9a 00 00 	mov    rax,QWORD PTR [rip+0x9a3b]        # 14000f218 <timer1>
   1400057dd:	89 10                	mov    DWORD PTR [rax],edx
   1400057df:	eb 31                	jmp    140005812 <main+0x64f>
   1400057e1:	0f b7 05 b4 9a 00 00 	movzx  eax,WORD PTR [rip+0x9ab4]        # 14000f29c <o_zero>
   1400057e8:	83 c0 01             	add    eax,0x1
   1400057eb:	66 89 05 aa 9a 00 00 	mov    WORD PTR [rip+0x9aaa],ax        # 14000f29c <o_zero>
   1400057f2:	eb 1e                	jmp    140005812 <main+0x64f>
   1400057f4:	48 8b 05 25 ae 00 00 	mov    rax,QWORD PTR [rip+0xae25]        # 140010620 <__imp__errno>
   1400057fb:	ff d0                	call   rax
   1400057fd:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140005803:	48 8d 05 ff 43 00 00 	lea    rax,[rip+0x43ff]        # 140009c09 <.rdata+0x919>
   14000580a:	48 89 c1             	mov    rcx,rax
   14000580d:	e8 ac dd ff ff       	call   1400035be <bail>
   140005812:	48 8b 55 28          	mov    rdx,QWORD PTR [rbp+0x28]
   140005816:	8b 45 20             	mov    eax,DWORD PTR [rbp+0x20]
   140005819:	4c 8d 05 f8 43 00 00 	lea    r8,[rip+0x43f8]        # 140009c18 <.rdata+0x928>
   140005820:	89 c1                	mov    ecx,eax
   140005822:	e8 43 cd ff ff       	call   14000256a <getopt>
   140005827:	89 c6                	mov    esi,eax
   140005829:	83 fe ff             	cmp    esi,0xffffffff
   14000582c:	0f 85 46 fc ff ff    	jne    140005478 <main+0x2b5>
   140005832:	0f b7 05 59 9a 00 00 	movzx  eax,WORD PTR [rip+0x9a59]        # 14000f292 <o_random>
   140005839:	66 85 c0             	test   ax,ax
   14000583c:	74 1f                	je     14000585d <main+0x69a>
   14000583e:	b9 00 00 00 00       	mov    ecx,0x0
   140005843:	e8 08 d9 ff ff       	call   140003150 <time>
   140005848:	89 c1                	mov    ecx,eax
   14000584a:	e8 e9 24 00 00       	call   140007d38 <srand>
   14000584f:	b9 00 00 01 00       	mov    ecx,0x10000
   140005854:	e8 bd de ff ff       	call   140003716 <Hmalloc>
   140005859:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   14000585d:	48 8b 05 44 9a 00 00 	mov    rax,QWORD PTR [rip+0x9a44]        # 14000f2a8 <pr00gie>
   140005864:	48 85 c0             	test   rax,rax
   140005867:	74 1d                	je     140005886 <main+0x6c3>
   140005869:	b9 00 00 00 00       	mov    ecx,0x0
   14000586e:	e8 7d 23 00 00       	call   140007bf0 <close>
   140005873:	66 c7 05 14 9a 00 00 	mov    WORD PTR [rip+0x9a14],0x0        # 14000f290 <o_wfile>
   14000587a:	00 00 
   14000587c:	c7 05 7e 99 00 00 00 	mov    DWORD PTR [rip+0x997e],0x0        # 14000f204 <ofd>
   140005883:	00 00 00 
   140005886:	0f b7 05 03 9a 00 00 	movzx  eax,WORD PTR [rip+0x9a03]        # 14000f290 <o_wfile>
   14000588d:	66 85 c0             	test   ax,ax
   140005890:	74 54                	je     1400058e6 <main+0x723>
   140005892:	48 8b 05 d7 99 00 00 	mov    rax,QWORD PTR [rip+0x99d7]        # 14000f270 <stage>
   140005899:	41 b8 b4 01 00 00    	mov    r8d,0x1b4
   14000589f:	ba 01 03 00 00       	mov    edx,0x301
   1400058a4:	48 89 c1             	mov    rcx,rax
   1400058a7:	e8 ac 23 00 00       	call   140007c58 <open>
   1400058ac:	89 05 52 99 00 00    	mov    DWORD PTR [rip+0x9952],eax        # 14000f204 <ofd>
   1400058b2:	8b 05 4c 99 00 00    	mov    eax,DWORD PTR [rip+0x994c]        # 14000f204 <ofd>
   1400058b8:	85 c0                	test   eax,eax
   1400058ba:	7f 19                	jg     1400058d5 <main+0x712>
   1400058bc:	48 8b 05 ad 99 00 00 	mov    rax,QWORD PTR [rip+0x99ad]        # 14000f270 <stage>
   1400058c3:	48 89 c2             	mov    rdx,rax
   1400058c6:	48 8d 05 68 43 00 00 	lea    rax,[rip+0x4368]        # 140009c35 <.rdata+0x945>
   1400058cd:	48 89 c1             	mov    rcx,rax
   1400058d0:	e8 e9 dc ff ff       	call   1400035be <bail>
   1400058d5:	b9 64 00 00 00       	mov    ecx,0x64
   1400058da:	e8 37 de ff ff       	call   140003716 <Hmalloc>
   1400058df:	48 89 05 8a 99 00 00 	mov    QWORD PTR [rip+0x998a],rax        # 14000f270 <stage>
   1400058e6:	48 8b 05 73 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d73]        # 14000a660 <.refptr.optind>
   1400058ed:	8b 00                	mov    eax,DWORD PTR [rax]
   1400058ef:	48 98                	cdqe
   1400058f1:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   1400058f8:	00 
   1400058f9:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400058fd:	48 01 d0             	add    rax,rdx
   140005900:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005903:	48 85 c0             	test   rax,rax
   140005906:	74 33                	je     14000593b <main+0x778>
   140005908:	0f b7 05 7f 99 00 00 	movzx  eax,WORD PTR [rip+0x997f]        # 14000f28e <o_nflag>
   14000590f:	0f b7 d0             	movzx  edx,ax
   140005912:	48 8b 05 47 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d47]        # 14000a660 <.refptr.optind>
   140005919:	8b 00                	mov    eax,DWORD PTR [rax]
   14000591b:	48 98                	cdqe
   14000591d:	48 8d 0c c5 00 00 00 	lea    rcx,[rax*8+0x0]
   140005924:	00 
   140005925:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005929:	48 01 c8             	add    rax,rcx
   14000592c:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000592f:	48 89 c1             	mov    rcx,rax
   140005932:	e8 09 df ff ff       	call   140003840 <gethostpoop>
   140005937:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000593b:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   140005940:	74 1d                	je     14000595f <main+0x79c>
   140005942:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005946:	48 05 c0 01 00 00    	add    rax,0x1c0
   14000594c:	48 85 c0             	test   rax,rax
   14000594f:	74 0e                	je     14000595f <main+0x79c>
   140005951:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005955:	48 05 c0 01 00 00    	add    rax,0x1c0
   14000595b:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   14000595f:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
   140005964:	74 15                	je     14000597b <main+0x7b8>
   140005966:	48 8b 05 f3 4c 00 00 	mov    rax,QWORD PTR [rip+0x4cf3]        # 14000a660 <.refptr.optind>
   14000596d:	8b 00                	mov    eax,DWORD PTR [rax]
   14000596f:	8d 50 01             	lea    edx,[rax+0x1]
   140005972:	48 8b 05 e7 4c 00 00 	mov    rax,QWORD PTR [rip+0x4ce7]        # 14000a660 <.refptr.optind>
   140005979:	89 10                	mov    DWORD PTR [rax],edx
   14000597b:	48 8b 05 9e ac 00 00 	mov    rax,QWORD PTR [rip+0xac9e]        # 140010620 <__imp__errno>
   140005982:	ff d0                	call   rax
   140005984:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   14000598a:	0f b7 05 fb 98 00 00 	movzx  eax,WORD PTR [rip+0x98fb]        # 14000f28c <o_listen>
   140005991:	66 85 c0             	test   ax,ax
   140005994:	0f 84 40 01 00 00    	je     140005ada <main+0x917>
   14000599a:	66 c7 45 e0 00 00    	mov    WORD PTR [rbp-0x20],0x0
   1400059a0:	48 8b 05 b9 4c 00 00 	mov    rax,QWORD PTR [rip+0x4cb9]        # 14000a660 <.refptr.optind>
   1400059a7:	8b 00                	mov    eax,DWORD PTR [rax]
   1400059a9:	48 98                	cdqe
   1400059ab:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   1400059b2:	00 
   1400059b3:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400059b7:	48 01 d0             	add    rax,rdx
   1400059ba:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400059bd:	48 85 c0             	test   rax,rax
   1400059c0:	74 64                	je     140005a26 <main+0x863>
   1400059c2:	48 8b 05 97 4c 00 00 	mov    rax,QWORD PTR [rip+0x4c97]        # 14000a660 <.refptr.optind>
   1400059c9:	8b 00                	mov    eax,DWORD PTR [rax]
   1400059cb:	48 98                	cdqe
   1400059cd:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   1400059d4:	00 
   1400059d5:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400059d9:	48 01 d0             	add    rax,rdx
   1400059dc:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400059df:	ba 00 00 00 00       	mov    edx,0x0
   1400059e4:	48 89 c1             	mov    rcx,rax
   1400059e7:	e8 c5 e1 ff ff       	call   140003bb1 <getportpoop>
   1400059ec:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   1400059f0:	66 83 7d e0 00       	cmp    WORD PTR [rbp-0x20],0x0
   1400059f5:	75 2f                	jne    140005a26 <main+0x863>
   1400059f7:	48 8b 05 62 4c 00 00 	mov    rax,QWORD PTR [rip+0x4c62]        # 14000a660 <.refptr.optind>
   1400059fe:	8b 00                	mov    eax,DWORD PTR [rax]
   140005a00:	48 98                	cdqe
   140005a02:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005a09:	00 
   140005a0a:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005a0e:	48 01 d0             	add    rax,rdx
   140005a11:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005a14:	48 89 c2             	mov    rdx,rax
   140005a17:	48 8d 05 25 42 00 00 	lea    rax,[rip+0x4225]        # 140009c43 <.rdata+0x953>
   140005a1e:	48 89 c1             	mov    rcx,rax
   140005a21:	e8 98 db ff ff       	call   1400035be <bail>
   140005a26:	44 0f b7 45 e6       	movzx  r8d,WORD PTR [rbp-0x1a]
   140005a2b:	0f b7 55 e0          	movzx  edx,WORD PTR [rbp-0x20]
   140005a2f:	48 8b 4d f0          	mov    rcx,QWORD PTR [rbp-0x10]
   140005a33:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140005a37:	45 89 c1             	mov    r9d,r8d
   140005a3a:	49 89 c8             	mov    r8,rcx
   140005a3d:	48 89 c1             	mov    rcx,rax
   140005a40:	e8 32 e8 ff ff       	call   140004277 <dolisten>
   140005a45:	89 05 e5 25 00 00    	mov    DWORD PTR [rip+0x25e5],eax        # 140008030 <netfd>
   140005a4b:	8b 05 df 25 00 00    	mov    eax,DWORD PTR [rip+0x25df]        # 140008030 <netfd>
   140005a51:	85 c0                	test   eax,eax
   140005a53:	7e 76                	jle    140005acb <main+0x908>
   140005a55:	48 8b 05 4c 98 00 00 	mov    rax,QWORD PTR [rip+0x984c]        # 14000f2a8 <pr00gie>
   140005a5c:	48 85 c0             	test   rax,rax
   140005a5f:	74 10                	je     140005a71 <main+0x8ae>
   140005a61:	8b 05 c9 25 00 00    	mov    eax,DWORD PTR [rip+0x25c9]        # 140008030 <netfd>
   140005a67:	48 98                	cdqe
   140005a69:	48 89 c1             	mov    rcx,rax
   140005a6c:	e8 df cd ff ff       	call   140002850 <doexec>
   140005a71:	48 8b 05 30 98 00 00 	mov    rax,QWORD PTR [rip+0x9830]        # 14000f2a8 <pr00gie>
   140005a78:	48 85 c0             	test   rax,rax
   140005a7b:	75 0f                	jne    140005a8c <main+0x8c9>
   140005a7d:	8b 05 ad 25 00 00    	mov    eax,DWORD PTR [rip+0x25ad]        # 140008030 <netfd>
   140005a83:	89 c1                	mov    ecx,eax
   140005a85:	e8 57 f0 ff ff       	call   140004ae1 <readwrite>
   140005a8a:	89 c6                	mov    esi,eax
   140005a8c:	0f b7 05 03 98 00 00 	movzx  eax,WORD PTR [rip+0x9803]        # 14000f296 <o_verbose>
   140005a93:	66 83 f8 01          	cmp    ax,0x1
   140005a97:	76 20                	jbe    140005ab9 <main+0x8f6>
   140005a99:	8b 15 71 97 00 00    	mov    edx,DWORD PTR [rip+0x9771]        # 14000f210 <wrote_out>
   140005a9f:	8b 05 6f 97 00 00    	mov    eax,DWORD PTR [rip+0x976f]        # 14000f214 <wrote_net>
   140005aa5:	41 89 d0             	mov    r8d,edx
   140005aa8:	89 c2                	mov    edx,eax
   140005aaa:	48 8d 05 af 25 00 00 	lea    rax,[rip+0x25af]        # 140008060 <wrote_txt>
   140005ab1:	48 89 c1             	mov    rcx,rax
   140005ab4:	e8 13 da ff ff       	call   1400034cc <holler>
   140005ab9:	83 7d d4 01          	cmp    DWORD PTR [rbp-0x2c],0x1
   140005abd:	75 05                	jne    140005ac4 <main+0x901>
   140005abf:	e9 17 f8 ff ff       	jmp    1400052db <main+0x118>
   140005ac4:	89 f1                	mov    ecx,esi
   140005ac6:	e8 fd 21 00 00       	call   140007cc8 <exit>
   140005acb:	48 8d 05 81 41 00 00 	lea    rax,[rip+0x4181]        # 140009c53 <.rdata+0x963>
   140005ad2:	48 89 c1             	mov    rcx,rax
   140005ad5:	e8 e4 da ff ff       	call   1400035be <bail>
   140005ada:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
   140005adf:	75 0f                	jne    140005af0 <main+0x92d>
   140005ae1:	48 8d 05 79 41 00 00 	lea    rax,[rip+0x4179]        # 140009c61 <.rdata+0x971>
   140005ae8:	48 89 c1             	mov    rcx,rax
   140005aeb:	e8 ce da ff ff       	call   1400035be <bail>
   140005af0:	48 8b 05 69 4b 00 00 	mov    rax,QWORD PTR [rip+0x4b69]        # 14000a660 <.refptr.optind>
   140005af7:	8b 00                	mov    eax,DWORD PTR [rax]
   140005af9:	48 98                	cdqe
   140005afb:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005b02:	00 
   140005b03:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005b07:	48 01 d0             	add    rax,rdx
   140005b0a:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005b0d:	48 85 c0             	test   rax,rax
   140005b10:	75 0f                	jne    140005b21 <main+0x95e>
   140005b12:	48 8d 05 57 41 00 00 	lea    rax,[rip+0x4157]        # 140009c70 <.rdata+0x980>
   140005b19:	48 89 c1             	mov    rcx,rax
   140005b1c:	e8 9d da ff ff       	call   1400035be <bail>
   140005b21:	48 8b 05 38 4b 00 00 	mov    rax,QWORD PTR [rip+0x4b38]        # 14000a660 <.refptr.optind>
   140005b28:	8b 00                	mov    eax,DWORD PTR [rax]
   140005b2a:	48 98                	cdqe
   140005b2c:	48 83 c0 01          	add    rax,0x1
   140005b30:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005b37:	00 
   140005b38:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005b3c:	48 01 d0             	add    rax,rdx
   140005b3f:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005b42:	48 85 c0             	test   rax,rax
   140005b45:	74 09                	je     140005b50 <main+0x98d>
   140005b47:	66 c7 05 00 25 00 00 	mov    WORD PTR [rip+0x2500],0x0        # 140008050 <Single>
   140005b4e:	00 00 
   140005b50:	0f b7 45 e6          	movzx  eax,WORD PTR [rbp-0x1a]
   140005b54:	66 89 45 e4          	mov    WORD PTR [rbp-0x1c],ax
   140005b58:	e9 67 03 00 00       	jmp    140005ec4 <main+0xd01>
   140005b5d:	66 c7 45 c6 00 00    	mov    WORD PTR [rbp-0x3a],0x0
   140005b63:	0f b7 45 c6          	movzx  eax,WORD PTR [rbp-0x3a]
   140005b67:	66 89 45 e2          	mov    WORD PTR [rbp-0x1e],ax
   140005b6b:	48 8b 05 ee 4a 00 00 	mov    rax,QWORD PTR [rip+0x4aee]        # 14000a660 <.refptr.optind>
   140005b72:	8b 00                	mov    eax,DWORD PTR [rax]
   140005b74:	48 98                	cdqe
   140005b76:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005b7d:	00 
   140005b7e:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005b82:	48 01 d0             	add    rax,rdx
   140005b85:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005b88:	ba 2d 00 00 00       	mov    edx,0x2d
   140005b8d:	48 89 c1             	mov    rcx,rax
   140005b90:	e8 b3 21 00 00       	call   140007d48 <strchr>
   140005b95:	48 89 c3             	mov    rbx,rax
   140005b98:	48 85 db             	test   rbx,rbx
   140005b9b:	74 31                	je     140005bce <main+0xa0b>
   140005b9d:	c6 03 00             	mov    BYTE PTR [rbx],0x0
   140005ba0:	48 83 c3 01          	add    rbx,0x1
   140005ba4:	ba 00 00 00 00       	mov    edx,0x0
   140005ba9:	48 89 d9             	mov    rcx,rbx
   140005bac:	e8 00 e0 ff ff       	call   140003bb1 <getportpoop>
   140005bb1:	66 89 45 e2          	mov    WORD PTR [rbp-0x1e],ax
   140005bb5:	66 83 7d e2 00       	cmp    WORD PTR [rbp-0x1e],0x0
   140005bba:	75 12                	jne    140005bce <main+0xa0b>
   140005bbc:	48 89 da             	mov    rdx,rbx
   140005bbf:	48 8d 05 7d 40 00 00 	lea    rax,[rip+0x407d]        # 140009c43 <.rdata+0x953>
   140005bc6:	48 89 c1             	mov    rcx,rax
   140005bc9:	e8 f0 d9 ff ff       	call   1400035be <bail>
   140005bce:	48 8b 05 8b 4a 00 00 	mov    rax,QWORD PTR [rip+0x4a8b]        # 14000a660 <.refptr.optind>
   140005bd5:	8b 00                	mov    eax,DWORD PTR [rax]
   140005bd7:	48 98                	cdqe
   140005bd9:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005be0:	00 
   140005be1:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005be5:	48 01 d0             	add    rax,rdx
   140005be8:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005beb:	ba 00 00 00 00       	mov    edx,0x0
   140005bf0:	48 89 c1             	mov    rcx,rax
   140005bf3:	e8 b9 df ff ff       	call   140003bb1 <getportpoop>
   140005bf8:	66 89 45 c6          	mov    WORD PTR [rbp-0x3a],ax
   140005bfc:	66 83 7d c6 00       	cmp    WORD PTR [rbp-0x3a],0x0
   140005c01:	75 2f                	jne    140005c32 <main+0xa6f>
   140005c03:	48 8b 05 56 4a 00 00 	mov    rax,QWORD PTR [rip+0x4a56]        # 14000a660 <.refptr.optind>
   140005c0a:	8b 00                	mov    eax,DWORD PTR [rax]
   140005c0c:	48 98                	cdqe
   140005c0e:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005c15:	00 
   140005c16:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005c1a:	48 01 d0             	add    rax,rdx
   140005c1d:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005c20:	48 89 c2             	mov    rdx,rax
   140005c23:	48 8d 05 19 40 00 00 	lea    rax,[rip+0x4019]        # 140009c43 <.rdata+0x953>
   140005c2a:	48 89 c1             	mov    rcx,rax
   140005c2d:	e8 8c d9 ff ff       	call   1400035be <bail>
   140005c32:	0f b7 45 e2          	movzx  eax,WORD PTR [rbp-0x1e]
   140005c36:	66 39 45 c6          	cmp    WORD PTR [rbp-0x3a],ax
   140005c3a:	73 4d                	jae    140005c89 <main+0xac6>
   140005c3c:	66 c7 05 0b 24 00 00 	mov    WORD PTR [rip+0x240b],0x0        # 140008050 <Single>
   140005c43:	00 00 
   140005c45:	0f b7 45 e2          	movzx  eax,WORD PTR [rbp-0x1e]
   140005c49:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005c4d:	0f b7 05 3e 96 00 00 	movzx  eax,WORD PTR [rip+0x963e]        # 14000f292 <o_random>
   140005c54:	66 85 c0             	test   ax,ax
   140005c57:	0f 84 44 02 00 00    	je     140005ea1 <main+0xcde>
   140005c5d:	0f b7 4d e2          	movzx  ecx,WORD PTR [rbp-0x1e]
   140005c61:	0f b7 55 c6          	movzx  edx,WORD PTR [rbp-0x3a]
   140005c65:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140005c69:	41 89 c8             	mov    r8d,ecx
   140005c6c:	48 89 c1             	mov    rcx,rax
   140005c6f:	e8 e3 e1 ff ff       	call   140003e57 <loadports>
   140005c74:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140005c78:	48 89 c1             	mov    rcx,rax
   140005c7b:	e8 45 e1 ff ff       	call   140003dc5 <nextport>
   140005c80:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005c84:	e9 18 02 00 00       	jmp    140005ea1 <main+0xcde>
   140005c89:	0f b7 45 c6          	movzx  eax,WORD PTR [rbp-0x3a]
   140005c8d:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005c91:	e9 0b 02 00 00       	jmp    140005ea1 <main+0xcde>
   140005c96:	66 83 7d e6 00       	cmp    WORD PTR [rbp-0x1a],0x0
   140005c9b:	75 23                	jne    140005cc0 <main+0xafd>
   140005c9d:	0f b7 05 ee 95 00 00 	movzx  eax,WORD PTR [rip+0x95ee]        # 14000f292 <o_random>
   140005ca4:	66 85 c0             	test   ax,ax
   140005ca7:	74 17                	je     140005cc0 <main+0xafd>
   140005ca9:	e8 7a 20 00 00       	call   140007d28 <rand>
   140005cae:	66 89 45 e4          	mov    WORD PTR [rbp-0x1c],ax
   140005cb2:	66 81 7d e4 ff 1f    	cmp    WORD PTR [rbp-0x1c],0x1fff
   140005cb8:	77 06                	ja     140005cc0 <main+0xafd>
   140005cba:	66 81 45 e4 00 20    	add    WORD PTR [rbp-0x1c],0x2000
   140005cc0:	0f b7 45 e0          	movzx  eax,WORD PTR [rbp-0x20]
   140005cc4:	89 c2                	mov    edx,eax
   140005cc6:	b9 00 00 00 00       	mov    ecx,0x0
   140005ccb:	e8 e1 de ff ff       	call   140003bb1 <getportpoop>
   140005cd0:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005cd4:	44 0f b7 45 e4       	movzx  r8d,WORD PTR [rbp-0x1c]
   140005cd9:	0f b7 55 e0          	movzx  edx,WORD PTR [rbp-0x20]
   140005cdd:	48 8b 4d f0          	mov    rcx,QWORD PTR [rbp-0x10]
   140005ce1:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140005ce5:	45 89 c1             	mov    r9d,r8d
   140005ce8:	49 89 c8             	mov    r8,rcx
   140005ceb:	48 89 c1             	mov    rcx,rax
   140005cee:	e8 f4 e1 ff ff       	call   140003ee7 <doconnect>
   140005cf3:	89 05 37 23 00 00    	mov    DWORD PTR [rip+0x2337],eax        # 140008030 <netfd>
   140005cf9:	8b 05 31 23 00 00    	mov    eax,DWORD PTR [rip+0x2331]        # 140008030 <netfd>
   140005cff:	85 c0                	test   eax,eax
   140005d01:	7e 2f                	jle    140005d32 <main+0xb6f>
   140005d03:	0f b7 05 92 95 00 00 	movzx  eax,WORD PTR [rip+0x9592]        # 14000f29c <o_zero>
   140005d0a:	66 85 c0             	test   ax,ax
   140005d0d:	74 23                	je     140005d32 <main+0xb6f>
   140005d0f:	0f b7 05 7e 95 00 00 	movzx  eax,WORD PTR [rip+0x957e]        # 14000f294 <o_udpmode>
   140005d16:	66 85 c0             	test   ax,ax
   140005d19:	74 17                	je     140005d32 <main+0xb6f>
   140005d1b:	8b 05 0f 23 00 00    	mov    eax,DWORD PTR [rip+0x230f]        # 140008030 <netfd>
   140005d21:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
   140005d25:	89 c1                	mov    ecx,eax
   140005d27:	e8 56 ea ff ff       	call   140004782 <udptest>
   140005d2c:	89 05 fe 22 00 00    	mov    DWORD PTR [rip+0x22fe],eax        # 140008030 <netfd>
   140005d32:	8b 05 f8 22 00 00    	mov    eax,DWORD PTR [rip+0x22f8]        # 140008030 <netfd>
   140005d38:	85 c0                	test   eax,eax
   140005d3a:	0f 8e 88 00 00 00    	jle    140005dc8 <main+0xc05>
   140005d40:	be 00 00 00 00       	mov    esi,0x0
   140005d45:	48 8b 05 1c 95 00 00 	mov    rax,QWORD PTR [rip+0x951c]        # 14000f268 <portpoop>
   140005d4c:	49 89 c0             	mov    r8,rax
   140005d4f:	0f b7 55 e0          	movzx  edx,WORD PTR [rbp-0x20]
   140005d53:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005d57:	48 8d 88 00 01 00 00 	lea    rcx,[rax+0x100]
   140005d5e:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005d62:	4c 89 44 24 20       	mov    QWORD PTR [rsp+0x20],r8
   140005d67:	41 89 d1             	mov    r9d,edx
   140005d6a:	49 89 c8             	mov    r8,rcx
   140005d6d:	48 89 c2             	mov    rdx,rax
   140005d70:	48 8d 05 12 3f 00 00 	lea    rax,[rip+0x3f12]        # 140009c89 <.rdata+0x999>
   140005d77:	48 89 c1             	mov    rcx,rax
   140005d7a:	e8 4d d7 ff ff       	call   1400034cc <holler>
   140005d7f:	48 8b 05 22 95 00 00 	mov    rax,QWORD PTR [rip+0x9522]        # 14000f2a8 <pr00gie>
   140005d86:	48 85 c0             	test   rax,rax
   140005d89:	74 10                	je     140005d9b <main+0xbd8>
   140005d8b:	8b 05 9f 22 00 00    	mov    eax,DWORD PTR [rip+0x229f]        # 140008030 <netfd>
   140005d91:	48 98                	cdqe
   140005d93:	48 89 c1             	mov    rcx,rax
   140005d96:	e8 b5 ca ff ff       	call   140002850 <doexec>
   140005d9b:	0f b7 05 fa 94 00 00 	movzx  eax,WORD PTR [rip+0x94fa]        # 14000f29c <o_zero>
   140005da2:	66 85 c0             	test   ax,ax
   140005da5:	0f 85 85 00 00 00    	jne    140005e30 <main+0xc6d>
   140005dab:	48 8b 05 f6 94 00 00 	mov    rax,QWORD PTR [rip+0x94f6]        # 14000f2a8 <pr00gie>
   140005db2:	48 85 c0             	test   rax,rax
   140005db5:	75 79                	jne    140005e30 <main+0xc6d>
   140005db7:	8b 05 73 22 00 00    	mov    eax,DWORD PTR [rip+0x2273]        # 140008030 <netfd>
   140005dbd:	89 c1                	mov    ecx,eax
   140005dbf:	e8 1d ed ff ff       	call   140004ae1 <readwrite>
   140005dc4:	89 c6                	mov    esi,eax
   140005dc6:	eb 68                	jmp    140005e30 <main+0xc6d>
   140005dc8:	be 01 00 00 00       	mov    esi,0x1
   140005dcd:	0f b7 05 7c 22 00 00 	movzx  eax,WORD PTR [rip+0x227c]        # 140008050 <Single>
   140005dd4:	66 85 c0             	test   ax,ax
   140005dd7:	75 1d                	jne    140005df6 <main+0xc33>
   140005dd9:	0f b7 05 b6 94 00 00 	movzx  eax,WORD PTR [rip+0x94b6]        # 14000f296 <o_verbose>
   140005de0:	66 83 f8 01          	cmp    ax,0x1
   140005de4:	77 10                	ja     140005df6 <main+0xc33>
   140005de6:	48 8b 05 a3 a9 00 00 	mov    rax,QWORD PTR [rip+0xa9a3]        # 140010790 <__imp_WSAGetLastError>
   140005ded:	ff d0                	call   rax
   140005def:	3d 4d 27 00 00       	cmp    eax,0x274d
   140005df4:	74 3a                	je     140005e30 <main+0xc6d>
   140005df6:	48 8b 05 6b 94 00 00 	mov    rax,QWORD PTR [rip+0x946b]        # 14000f268 <portpoop>
   140005dfd:	49 89 c0             	mov    r8,rax
   140005e00:	0f b7 55 e0          	movzx  edx,WORD PTR [rbp-0x20]
   140005e04:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005e08:	48 8d 88 00 01 00 00 	lea    rcx,[rax+0x100]
   140005e0f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140005e13:	4c 89 44 24 20       	mov    QWORD PTR [rsp+0x20],r8
   140005e18:	41 89 d1             	mov    r9d,edx
   140005e1b:	49 89 c8             	mov    r8,rcx
   140005e1e:	48 89 c2             	mov    rdx,rax
   140005e21:	48 8d 05 76 3e 00 00 	lea    rax,[rip+0x3e76]        # 140009c9e <.rdata+0x9ae>
   140005e28:	48 89 c1             	mov    rcx,rax
   140005e2b:	e8 9c d6 ff ff       	call   1400034cc <holler>
   140005e30:	8b 05 fa 21 00 00    	mov    eax,DWORD PTR [rip+0x21fa]        # 140008030 <netfd>
   140005e36:	48 98                	cdqe
   140005e38:	ba 02 00 00 00       	mov    edx,0x2
   140005e3d:	48 89 c1             	mov    rcx,rax
   140005e40:	48 8b 05 01 aa 00 00 	mov    rax,QWORD PTR [rip+0xaa01]        # 140010848 <__imp_shutdown>
   140005e47:	ff d0                	call   rax
   140005e49:	8b 05 e1 21 00 00    	mov    eax,DWORD PTR [rip+0x21e1]        # 140008030 <netfd>
   140005e4f:	48 98                	cdqe
   140005e51:	48 89 c1             	mov    rcx,rax
   140005e54:	48 8b 05 65 a9 00 00 	mov    rax,QWORD PTR [rip+0xa965]        # 1400107c0 <__imp_closesocket>
   140005e5b:	ff d0                	call   rax
   140005e5d:	8b 05 25 94 00 00    	mov    eax,DWORD PTR [rip+0x9425]        # 14000f288 <o_interval>
   140005e63:	85 c0                	test   eax,eax
   140005e65:	74 11                	je     140005e78 <main+0xcb5>
   140005e67:	8b 05 1b 94 00 00    	mov    eax,DWORD PTR [rip+0x941b]        # 14000f288 <o_interval>
   140005e6d:	89 c1                	mov    ecx,eax
   140005e6f:	48 8b 05 12 a8 00 00 	mov    rax,QWORD PTR [rip+0xa812]        # 140010688 <__imp__sleep>
   140005e76:	ff d0                	call   rax
   140005e78:	0f b7 05 13 94 00 00 	movzx  eax,WORD PTR [rip+0x9413]        # 14000f292 <o_random>
   140005e7f:	66 85 c0             	test   ax,ax
   140005e82:	74 12                	je     140005e96 <main+0xcd3>
   140005e84:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140005e88:	48 89 c1             	mov    rcx,rax
   140005e8b:	e8 35 df ff ff       	call   140003dc5 <nextport>
   140005e90:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005e94:	eb 0b                	jmp    140005ea1 <main+0xcde>
   140005e96:	0f b7 45 e0          	movzx  eax,WORD PTR [rbp-0x20]
   140005e9a:	83 e8 01             	sub    eax,0x1
   140005e9d:	66 89 45 e0          	mov    WORD PTR [rbp-0x20],ax
   140005ea1:	0f b7 45 c6          	movzx  eax,WORD PTR [rbp-0x3a]
   140005ea5:	66 39 45 e0          	cmp    WORD PTR [rbp-0x20],ax
   140005ea9:	0f 83 e7 fd ff ff    	jae    140005c96 <main+0xad3>
   140005eaf:	48 8b 05 aa 47 00 00 	mov    rax,QWORD PTR [rip+0x47aa]        # 14000a660 <.refptr.optind>
   140005eb6:	8b 00                	mov    eax,DWORD PTR [rax]
   140005eb8:	8d 50 01             	lea    edx,[rax+0x1]
   140005ebb:	48 8b 05 9e 47 00 00 	mov    rax,QWORD PTR [rip+0x479e]        # 14000a660 <.refptr.optind>
   140005ec2:	89 10                	mov    DWORD PTR [rax],edx
   140005ec4:	48 8b 05 95 47 00 00 	mov    rax,QWORD PTR [rip+0x4795]        # 14000a660 <.refptr.optind>
   140005ecb:	8b 00                	mov    eax,DWORD PTR [rax]
   140005ecd:	48 98                	cdqe
   140005ecf:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140005ed6:	00 
   140005ed7:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140005edb:	48 01 d0             	add    rax,rdx
   140005ede:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140005ee1:	48 85 c0             	test   rax,rax
   140005ee4:	0f 85 73 fc ff ff    	jne    140005b5d <main+0x99a>
   140005eea:	48 8b 05 2f a7 00 00 	mov    rax,QWORD PTR [rip+0xa72f]        # 140010620 <__imp__errno>
   140005ef1:	ff d0                	call   rax
   140005ef3:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140005ef9:	0f b7 05 96 93 00 00 	movzx  eax,WORD PTR [rip+0x9396]        # 14000f296 <o_verbose>
   140005f00:	66 83 f8 01          	cmp    ax,0x1
   140005f04:	76 20                	jbe    140005f26 <main+0xd63>
   140005f06:	8b 15 04 93 00 00    	mov    edx,DWORD PTR [rip+0x9304]        # 14000f210 <wrote_out>
   140005f0c:	8b 05 02 93 00 00    	mov    eax,DWORD PTR [rip+0x9302]        # 14000f214 <wrote_net>
   140005f12:	41 89 d0             	mov    r8d,edx
   140005f15:	89 c2                	mov    edx,eax
   140005f17:	48 8d 05 90 3d 00 00 	lea    rax,[rip+0x3d90]        # 140009cae <.rdata+0x9be>
   140005f1e:	48 89 c1             	mov    rcx,rax
   140005f21:	e8 a6 d5 ff ff       	call   1400034cc <holler>
   140005f26:	48 8b 05 5b a8 00 00 	mov    rax,QWORD PTR [rip+0xa85b]        # 140010788 <__imp_WSACleanup>
   140005f2d:	ff d0                	call   rax
   140005f2f:	83 7d d4 01          	cmp    DWORD PTR [rbp-0x2c],0x1
   140005f33:	75 05                	jne    140005f3a <main+0xd77>
   140005f35:	e9 a1 f3 ff ff       	jmp    1400052db <main+0x118>
   140005f3a:	0f b7 05 0f 21 00 00 	movzx  eax,WORD PTR [rip+0x210f]        # 140008050 <Single>
   140005f41:	66 85 c0             	test   ax,ax
   140005f44:	74 07                	je     140005f4d <main+0xd8a>
   140005f46:	89 f1                	mov    ecx,esi
   140005f48:	e8 7b 1d 00 00       	call   140007cc8 <exit>
   140005f4d:	b9 00 00 00 00       	mov    ecx,0x0
   140005f52:	e8 71 1d 00 00       	call   140007cc8 <exit>
   140005f57:	90                   	nop
