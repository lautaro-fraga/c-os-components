
obj/user/badsegment:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 09 00 00 00       	call   80003a <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	66 b8 28 00          	mov    $0x28,%ax
  800037:	8e d8                	mov    %eax,%ds
  800039:	c3                   	ret

0080003a <libmain>:
  80003a:	55                   	push   %ebp
  80003b:	89 e5                	mov    %esp,%ebp
  80003d:	56                   	push   %esi
  80003e:	53                   	push   %ebx
  80003f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800042:	8b 75 0c             	mov    0xc(%ebp),%esi
  800045:	e8 01 01 00 00       	call   80014b <sys_getenvid>
  80004a:	85 c0                	test   %eax,%eax
  80004c:	78 12                	js     800060 <libmain+0x26>
  80004e:	25 ff 03 00 00       	and    $0x3ff,%eax
  800053:	c1 e0 07             	shl    $0x7,%eax
  800056:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80005b:	a3 04 20 80 00       	mov    %eax,0x802004
  800060:	85 db                	test   %ebx,%ebx
  800062:	7e 07                	jle    80006b <libmain+0x31>
  800064:	8b 06                	mov    (%esi),%eax
  800066:	a3 00 20 80 00       	mov    %eax,0x802000
  80006b:	83 ec 08             	sub    $0x8,%esp
  80006e:	56                   	push   %esi
  80006f:	53                   	push   %ebx
  800070:	e8 be ff ff ff       	call   800033 <umain>
  800075:	e8 0a 00 00 00       	call   800084 <exit>
  80007a:	83 c4 10             	add    $0x10,%esp
  80007d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800080:	5b                   	pop    %ebx
  800081:	5e                   	pop    %esi
  800082:	5d                   	pop    %ebp
  800083:	c3                   	ret

00800084 <exit>:
  800084:	55                   	push   %ebp
  800085:	89 e5                	mov    %esp,%ebp
  800087:	83 ec 14             	sub    $0x14,%esp
  80008a:	6a 00                	push   $0x0
  80008c:	e8 98 00 00 00       	call   800129 <sys_env_destroy>
  800091:	83 c4 10             	add    $0x10,%esp
  800094:	c9                   	leave
  800095:	c3                   	ret

00800096 <syscall>:
  800096:	55                   	push   %ebp
  800097:	89 e5                	mov    %esp,%ebp
  800099:	57                   	push   %edi
  80009a:	56                   	push   %esi
  80009b:	53                   	push   %ebx
  80009c:	83 ec 1c             	sub    $0x1c,%esp
  80009f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000a2:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000a5:	89 ca                	mov    %ecx,%edx
  8000a7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000aa:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000ad:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000b0:	8b 75 14             	mov    0x14(%ebp),%esi
  8000b3:	cd 30                	int    $0x30
  8000b5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000b9:	74 04                	je     8000bf <syscall+0x29>
  8000bb:	85 c0                	test   %eax,%eax
  8000bd:	7f 08                	jg     8000c7 <syscall+0x31>
  8000bf:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000c2:	5b                   	pop    %ebx
  8000c3:	5e                   	pop    %esi
  8000c4:	5f                   	pop    %edi
  8000c5:	5d                   	pop    %ebp
  8000c6:	c3                   	ret
  8000c7:	83 ec 0c             	sub    $0xc,%esp
  8000ca:	50                   	push   %eax
  8000cb:	ff 75 e0             	push   -0x20(%ebp)
  8000ce:	68 ca 0e 80 00       	push   $0x800eca
  8000d3:	6a 1e                	push   $0x1e
  8000d5:	68 e7 0e 80 00       	push   $0x800ee7
  8000da:	e8 f6 01 00 00       	call   8002d5 <_panic>

008000df <sys_cputs>:
  8000df:	55                   	push   %ebp
  8000e0:	89 e5                	mov    %esp,%ebp
  8000e2:	83 ec 08             	sub    $0x8,%esp
  8000e5:	6a 00                	push   $0x0
  8000e7:	6a 00                	push   $0x0
  8000e9:	6a 00                	push   $0x0
  8000eb:	ff 75 0c             	push   0xc(%ebp)
  8000ee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000f1:	ba 00 00 00 00       	mov    $0x0,%edx
  8000f6:	b8 00 00 00 00       	mov    $0x0,%eax
  8000fb:	e8 96 ff ff ff       	call   800096 <syscall>
  800100:	83 c4 10             	add    $0x10,%esp
  800103:	c9                   	leave
  800104:	c3                   	ret

00800105 <sys_cgetc>:
  800105:	55                   	push   %ebp
  800106:	89 e5                	mov    %esp,%ebp
  800108:	83 ec 08             	sub    $0x8,%esp
  80010b:	6a 00                	push   $0x0
  80010d:	6a 00                	push   $0x0
  80010f:	6a 00                	push   $0x0
  800111:	6a 00                	push   $0x0
  800113:	b9 00 00 00 00       	mov    $0x0,%ecx
  800118:	ba 00 00 00 00       	mov    $0x0,%edx
  80011d:	b8 01 00 00 00       	mov    $0x1,%eax
  800122:	e8 6f ff ff ff       	call   800096 <syscall>
  800127:	c9                   	leave
  800128:	c3                   	ret

00800129 <sys_env_destroy>:
  800129:	55                   	push   %ebp
  80012a:	89 e5                	mov    %esp,%ebp
  80012c:	83 ec 08             	sub    $0x8,%esp
  80012f:	6a 00                	push   $0x0
  800131:	6a 00                	push   $0x0
  800133:	6a 00                	push   $0x0
  800135:	6a 00                	push   $0x0
  800137:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80013a:	ba 01 00 00 00       	mov    $0x1,%edx
  80013f:	b8 03 00 00 00       	mov    $0x3,%eax
  800144:	e8 4d ff ff ff       	call   800096 <syscall>
  800149:	c9                   	leave
  80014a:	c3                   	ret

0080014b <sys_getenvid>:
  80014b:	55                   	push   %ebp
  80014c:	89 e5                	mov    %esp,%ebp
  80014e:	83 ec 08             	sub    $0x8,%esp
  800151:	6a 00                	push   $0x0
  800153:	6a 00                	push   $0x0
  800155:	6a 00                	push   $0x0
  800157:	6a 00                	push   $0x0
  800159:	b9 00 00 00 00       	mov    $0x0,%ecx
  80015e:	ba 00 00 00 00       	mov    $0x0,%edx
  800163:	b8 02 00 00 00       	mov    $0x2,%eax
  800168:	e8 29 ff ff ff       	call   800096 <syscall>
  80016d:	c9                   	leave
  80016e:	c3                   	ret

0080016f <sys_yield>:
  80016f:	55                   	push   %ebp
  800170:	89 e5                	mov    %esp,%ebp
  800172:	83 ec 08             	sub    $0x8,%esp
  800175:	6a 00                	push   $0x0
  800177:	6a 00                	push   $0x0
  800179:	6a 00                	push   $0x0
  80017b:	6a 00                	push   $0x0
  80017d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800182:	ba 00 00 00 00       	mov    $0x0,%edx
  800187:	b8 0a 00 00 00       	mov    $0xa,%eax
  80018c:	e8 05 ff ff ff       	call   800096 <syscall>
  800191:	83 c4 10             	add    $0x10,%esp
  800194:	c9                   	leave
  800195:	c3                   	ret

00800196 <sys_page_alloc>:
  800196:	55                   	push   %ebp
  800197:	89 e5                	mov    %esp,%ebp
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	6a 00                	push   $0x0
  80019e:	6a 00                	push   $0x0
  8001a0:	ff 75 10             	push   0x10(%ebp)
  8001a3:	ff 75 0c             	push   0xc(%ebp)
  8001a6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8001ae:	b8 04 00 00 00       	mov    $0x4,%eax
  8001b3:	e8 de fe ff ff       	call   800096 <syscall>
  8001b8:	c9                   	leave
  8001b9:	c3                   	ret

008001ba <sys_page_map>:
  8001ba:	55                   	push   %ebp
  8001bb:	89 e5                	mov    %esp,%ebp
  8001bd:	83 ec 08             	sub    $0x8,%esp
  8001c0:	ff 75 18             	push   0x18(%ebp)
  8001c3:	ff 75 14             	push   0x14(%ebp)
  8001c6:	ff 75 10             	push   0x10(%ebp)
  8001c9:	ff 75 0c             	push   0xc(%ebp)
  8001cc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001cf:	ba 01 00 00 00       	mov    $0x1,%edx
  8001d4:	b8 05 00 00 00       	mov    $0x5,%eax
  8001d9:	e8 b8 fe ff ff       	call   800096 <syscall>
  8001de:	c9                   	leave
  8001df:	c3                   	ret

008001e0 <sys_page_unmap>:
  8001e0:	55                   	push   %ebp
  8001e1:	89 e5                	mov    %esp,%ebp
  8001e3:	83 ec 08             	sub    $0x8,%esp
  8001e6:	6a 00                	push   $0x0
  8001e8:	6a 00                	push   $0x0
  8001ea:	6a 00                	push   $0x0
  8001ec:	ff 75 0c             	push   0xc(%ebp)
  8001ef:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001f2:	ba 01 00 00 00       	mov    $0x1,%edx
  8001f7:	b8 06 00 00 00       	mov    $0x6,%eax
  8001fc:	e8 95 fe ff ff       	call   800096 <syscall>
  800201:	c9                   	leave
  800202:	c3                   	ret

00800203 <sys_env_set_status>:
  800203:	55                   	push   %ebp
  800204:	89 e5                	mov    %esp,%ebp
  800206:	83 ec 08             	sub    $0x8,%esp
  800209:	6a 00                	push   $0x0
  80020b:	6a 00                	push   $0x0
  80020d:	6a 00                	push   $0x0
  80020f:	ff 75 0c             	push   0xc(%ebp)
  800212:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800215:	ba 01 00 00 00       	mov    $0x1,%edx
  80021a:	b8 08 00 00 00       	mov    $0x8,%eax
  80021f:	e8 72 fe ff ff       	call   800096 <syscall>
  800224:	c9                   	leave
  800225:	c3                   	ret

00800226 <sys_env_set_pgfault_upcall>:
  800226:	55                   	push   %ebp
  800227:	89 e5                	mov    %esp,%ebp
  800229:	83 ec 08             	sub    $0x8,%esp
  80022c:	6a 00                	push   $0x0
  80022e:	6a 00                	push   $0x0
  800230:	6a 00                	push   $0x0
  800232:	ff 75 0c             	push   0xc(%ebp)
  800235:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800238:	ba 01 00 00 00       	mov    $0x1,%edx
  80023d:	b8 09 00 00 00       	mov    $0x9,%eax
  800242:	e8 4f fe ff ff       	call   800096 <syscall>
  800247:	c9                   	leave
  800248:	c3                   	ret

00800249 <sys_ipc_try_send>:
  800249:	55                   	push   %ebp
  80024a:	89 e5                	mov    %esp,%ebp
  80024c:	83 ec 08             	sub    $0x8,%esp
  80024f:	6a 00                	push   $0x0
  800251:	ff 75 14             	push   0x14(%ebp)
  800254:	ff 75 10             	push   0x10(%ebp)
  800257:	ff 75 0c             	push   0xc(%ebp)
  80025a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80025d:	ba 00 00 00 00       	mov    $0x0,%edx
  800262:	b8 0b 00 00 00       	mov    $0xb,%eax
  800267:	e8 2a fe ff ff       	call   800096 <syscall>
  80026c:	c9                   	leave
  80026d:	c3                   	ret

0080026e <sys_ipc_recv>:
  80026e:	55                   	push   %ebp
  80026f:	89 e5                	mov    %esp,%ebp
  800271:	83 ec 08             	sub    $0x8,%esp
  800274:	6a 00                	push   $0x0
  800276:	6a 00                	push   $0x0
  800278:	6a 00                	push   $0x0
  80027a:	6a 00                	push   $0x0
  80027c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80027f:	ba 01 00 00 00       	mov    $0x1,%edx
  800284:	b8 0c 00 00 00       	mov    $0xc,%eax
  800289:	e8 08 fe ff ff       	call   800096 <syscall>
  80028e:	c9                   	leave
  80028f:	c3                   	ret

00800290 <sys_env_get_priority>:
  800290:	55                   	push   %ebp
  800291:	89 e5                	mov    %esp,%ebp
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	6a 00                	push   $0x0
  800298:	6a 00                	push   $0x0
  80029a:	6a 00                	push   $0x0
  80029c:	6a 00                	push   $0x0
  80029e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8002a6:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002ab:	e8 e6 fd ff ff       	call   800096 <syscall>
  8002b0:	c9                   	leave
  8002b1:	c3                   	ret

008002b2 <sys_env_set_priority>:
  8002b2:	55                   	push   %ebp
  8002b3:	89 e5                	mov    %esp,%ebp
  8002b5:	83 ec 08             	sub    $0x8,%esp
  8002b8:	6a 00                	push   $0x0
  8002ba:	6a 00                	push   $0x0
  8002bc:	6a 00                	push   $0x0
  8002be:	ff 75 0c             	push   0xc(%ebp)
  8002c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c9:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002ce:	e8 c3 fd ff ff       	call   800096 <syscall>
  8002d3:	c9                   	leave
  8002d4:	c3                   	ret

008002d5 <_panic>:
  8002d5:	55                   	push   %ebp
  8002d6:	89 e5                	mov    %esp,%ebp
  8002d8:	56                   	push   %esi
  8002d9:	53                   	push   %ebx
  8002da:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002dd:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002e3:	e8 63 fe ff ff       	call   80014b <sys_getenvid>
  8002e8:	83 ec 0c             	sub    $0xc,%esp
  8002eb:	ff 75 0c             	push   0xc(%ebp)
  8002ee:	ff 75 08             	push   0x8(%ebp)
  8002f1:	56                   	push   %esi
  8002f2:	50                   	push   %eax
  8002f3:	68 b0 0f 80 00       	push   $0x800fb0
  8002f8:	e8 b3 00 00 00       	call   8003b0 <cprintf>
  8002fd:	83 c4 18             	add    $0x18,%esp
  800300:	53                   	push   %ebx
  800301:	ff 75 10             	push   0x10(%ebp)
  800304:	e8 56 00 00 00       	call   80035f <vcprintf>
  800309:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  800310:	e8 9b 00 00 00       	call   8003b0 <cprintf>
  800315:	83 c4 10             	add    $0x10,%esp
  800318:	cc                   	int3
  800319:	eb fd                	jmp    800318 <_panic+0x43>

0080031b <putch>:
  80031b:	55                   	push   %ebp
  80031c:	89 e5                	mov    %esp,%ebp
  80031e:	53                   	push   %ebx
  80031f:	83 ec 04             	sub    $0x4,%esp
  800322:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800325:	8b 13                	mov    (%ebx),%edx
  800327:	8d 42 01             	lea    0x1(%edx),%eax
  80032a:	89 03                	mov    %eax,(%ebx)
  80032c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80032f:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800333:	3d ff 00 00 00       	cmp    $0xff,%eax
  800338:	74 09                	je     800343 <putch+0x28>
  80033a:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80033e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800341:	c9                   	leave
  800342:	c3                   	ret
  800343:	83 ec 08             	sub    $0x8,%esp
  800346:	68 ff 00 00 00       	push   $0xff
  80034b:	8d 43 08             	lea    0x8(%ebx),%eax
  80034e:	50                   	push   %eax
  80034f:	e8 8b fd ff ff       	call   8000df <sys_cputs>
  800354:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80035a:	83 c4 10             	add    $0x10,%esp
  80035d:	eb db                	jmp    80033a <putch+0x1f>

0080035f <vcprintf>:
  80035f:	55                   	push   %ebp
  800360:	89 e5                	mov    %esp,%ebp
  800362:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800368:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80036f:	00 00 00 
  800372:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800379:	00 00 00 
  80037c:	ff 75 0c             	push   0xc(%ebp)
  80037f:	ff 75 08             	push   0x8(%ebp)
  800382:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800388:	50                   	push   %eax
  800389:	68 1b 03 80 00       	push   $0x80031b
  80038e:	e8 74 01 00 00       	call   800507 <vprintfmt>
  800393:	83 c4 08             	add    $0x8,%esp
  800396:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80039c:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003a2:	50                   	push   %eax
  8003a3:	e8 37 fd ff ff       	call   8000df <sys_cputs>
  8003a8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003ae:	c9                   	leave
  8003af:	c3                   	ret

008003b0 <cprintf>:
  8003b0:	55                   	push   %ebp
  8003b1:	89 e5                	mov    %esp,%ebp
  8003b3:	83 ec 10             	sub    $0x10,%esp
  8003b6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003b9:	50                   	push   %eax
  8003ba:	ff 75 08             	push   0x8(%ebp)
  8003bd:	e8 9d ff ff ff       	call   80035f <vcprintf>
  8003c2:	c9                   	leave
  8003c3:	c3                   	ret

008003c4 <printnum>:
  8003c4:	55                   	push   %ebp
  8003c5:	89 e5                	mov    %esp,%ebp
  8003c7:	57                   	push   %edi
  8003c8:	56                   	push   %esi
  8003c9:	53                   	push   %ebx
  8003ca:	83 ec 1c             	sub    $0x1c,%esp
  8003cd:	89 c7                	mov    %eax,%edi
  8003cf:	89 d6                	mov    %edx,%esi
  8003d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d7:	89 d1                	mov    %edx,%ecx
  8003d9:	89 c2                	mov    %eax,%edx
  8003db:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003de:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003ea:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003f1:	39 c2                	cmp    %eax,%edx
  8003f3:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8003f6:	72 3e                	jb     800436 <printnum+0x72>
  8003f8:	83 ec 0c             	sub    $0xc,%esp
  8003fb:	ff 75 18             	push   0x18(%ebp)
  8003fe:	83 eb 01             	sub    $0x1,%ebx
  800401:	53                   	push   %ebx
  800402:	50                   	push   %eax
  800403:	83 ec 08             	sub    $0x8,%esp
  800406:	ff 75 e4             	push   -0x1c(%ebp)
  800409:	ff 75 e0             	push   -0x20(%ebp)
  80040c:	ff 75 dc             	push   -0x24(%ebp)
  80040f:	ff 75 d8             	push   -0x28(%ebp)
  800412:	e8 19 08 00 00       	call   800c30 <__udivdi3>
  800417:	83 c4 18             	add    $0x18,%esp
  80041a:	52                   	push   %edx
  80041b:	50                   	push   %eax
  80041c:	89 f2                	mov    %esi,%edx
  80041e:	89 f8                	mov    %edi,%eax
  800420:	e8 9f ff ff ff       	call   8003c4 <printnum>
  800425:	83 c4 20             	add    $0x20,%esp
  800428:	eb 13                	jmp    80043d <printnum+0x79>
  80042a:	83 ec 08             	sub    $0x8,%esp
  80042d:	56                   	push   %esi
  80042e:	ff 75 18             	push   0x18(%ebp)
  800431:	ff d7                	call   *%edi
  800433:	83 c4 10             	add    $0x10,%esp
  800436:	83 eb 01             	sub    $0x1,%ebx
  800439:	85 db                	test   %ebx,%ebx
  80043b:	7f ed                	jg     80042a <printnum+0x66>
  80043d:	83 ec 08             	sub    $0x8,%esp
  800440:	56                   	push   %esi
  800441:	83 ec 04             	sub    $0x4,%esp
  800444:	ff 75 e4             	push   -0x1c(%ebp)
  800447:	ff 75 e0             	push   -0x20(%ebp)
  80044a:	ff 75 dc             	push   -0x24(%ebp)
  80044d:	ff 75 d8             	push   -0x28(%ebp)
  800450:	e8 0b 09 00 00       	call   800d60 <__umoddi3>
  800455:	83 c4 14             	add    $0x14,%esp
  800458:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  80045f:	50                   	push   %eax
  800460:	ff d7                	call   *%edi
  800462:	83 c4 10             	add    $0x10,%esp
  800465:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800468:	5b                   	pop    %ebx
  800469:	5e                   	pop    %esi
  80046a:	5f                   	pop    %edi
  80046b:	5d                   	pop    %ebp
  80046c:	c3                   	ret

0080046d <getuint>:
  80046d:	83 fa 01             	cmp    $0x1,%edx
  800470:	7f 13                	jg     800485 <getuint+0x18>
  800472:	85 d2                	test   %edx,%edx
  800474:	74 1c                	je     800492 <getuint+0x25>
  800476:	8b 10                	mov    (%eax),%edx
  800478:	8d 4a 04             	lea    0x4(%edx),%ecx
  80047b:	89 08                	mov    %ecx,(%eax)
  80047d:	8b 02                	mov    (%edx),%eax
  80047f:	ba 00 00 00 00       	mov    $0x0,%edx
  800484:	c3                   	ret
  800485:	8b 10                	mov    (%eax),%edx
  800487:	8d 4a 08             	lea    0x8(%edx),%ecx
  80048a:	89 08                	mov    %ecx,(%eax)
  80048c:	8b 02                	mov    (%edx),%eax
  80048e:	8b 52 04             	mov    0x4(%edx),%edx
  800491:	c3                   	ret
  800492:	8b 10                	mov    (%eax),%edx
  800494:	8d 4a 04             	lea    0x4(%edx),%ecx
  800497:	89 08                	mov    %ecx,(%eax)
  800499:	8b 02                	mov    (%edx),%eax
  80049b:	ba 00 00 00 00       	mov    $0x0,%edx
  8004a0:	c3                   	ret

008004a1 <getint>:
  8004a1:	83 fa 01             	cmp    $0x1,%edx
  8004a4:	7f 0f                	jg     8004b5 <getint+0x14>
  8004a6:	85 d2                	test   %edx,%edx
  8004a8:	74 18                	je     8004c2 <getint+0x21>
  8004aa:	8b 10                	mov    (%eax),%edx
  8004ac:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004af:	89 08                	mov    %ecx,(%eax)
  8004b1:	8b 02                	mov    (%edx),%eax
  8004b3:	99                   	cltd
  8004b4:	c3                   	ret
  8004b5:	8b 10                	mov    (%eax),%edx
  8004b7:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004ba:	89 08                	mov    %ecx,(%eax)
  8004bc:	8b 02                	mov    (%edx),%eax
  8004be:	8b 52 04             	mov    0x4(%edx),%edx
  8004c1:	c3                   	ret
  8004c2:	8b 10                	mov    (%eax),%edx
  8004c4:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004c7:	89 08                	mov    %ecx,(%eax)
  8004c9:	8b 02                	mov    (%edx),%eax
  8004cb:	99                   	cltd
  8004cc:	c3                   	ret

008004cd <sprintputch>:
  8004cd:	55                   	push   %ebp
  8004ce:	89 e5                	mov    %esp,%ebp
  8004d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004d3:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004d7:	8b 10                	mov    (%eax),%edx
  8004d9:	3b 50 04             	cmp    0x4(%eax),%edx
  8004dc:	73 0a                	jae    8004e8 <sprintputch+0x1b>
  8004de:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004e1:	89 08                	mov    %ecx,(%eax)
  8004e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e6:	88 02                	mov    %al,(%edx)
  8004e8:	5d                   	pop    %ebp
  8004e9:	c3                   	ret

008004ea <printfmt>:
  8004ea:	55                   	push   %ebp
  8004eb:	89 e5                	mov    %esp,%ebp
  8004ed:	83 ec 08             	sub    $0x8,%esp
  8004f0:	8d 45 14             	lea    0x14(%ebp),%eax
  8004f3:	50                   	push   %eax
  8004f4:	ff 75 10             	push   0x10(%ebp)
  8004f7:	ff 75 0c             	push   0xc(%ebp)
  8004fa:	ff 75 08             	push   0x8(%ebp)
  8004fd:	e8 05 00 00 00       	call   800507 <vprintfmt>
  800502:	83 c4 10             	add    $0x10,%esp
  800505:	c9                   	leave
  800506:	c3                   	ret

00800507 <vprintfmt>:
  800507:	55                   	push   %ebp
  800508:	89 e5                	mov    %esp,%ebp
  80050a:	57                   	push   %edi
  80050b:	56                   	push   %esi
  80050c:	53                   	push   %ebx
  80050d:	83 ec 2c             	sub    $0x2c,%esp
  800510:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800513:	8b 75 0c             	mov    0xc(%ebp),%esi
  800516:	8b 7d 10             	mov    0x10(%ebp),%edi
  800519:	eb 0a                	jmp    800525 <vprintfmt+0x1e>
  80051b:	83 ec 08             	sub    $0x8,%esp
  80051e:	56                   	push   %esi
  80051f:	50                   	push   %eax
  800520:	ff d3                	call   *%ebx
  800522:	83 c4 10             	add    $0x10,%esp
  800525:	83 c7 01             	add    $0x1,%edi
  800528:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80052c:	83 f8 25             	cmp    $0x25,%eax
  80052f:	74 0c                	je     80053d <vprintfmt+0x36>
  800531:	85 c0                	test   %eax,%eax
  800533:	75 e6                	jne    80051b <vprintfmt+0x14>
  800535:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800538:	5b                   	pop    %ebx
  800539:	5e                   	pop    %esi
  80053a:	5f                   	pop    %edi
  80053b:	5d                   	pop    %ebp
  80053c:	c3                   	ret
  80053d:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800541:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800548:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80054f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800556:	b9 00 00 00 00       	mov    $0x0,%ecx
  80055b:	8d 47 01             	lea    0x1(%edi),%eax
  80055e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800561:	0f b6 17             	movzbl (%edi),%edx
  800564:	8d 42 dd             	lea    -0x23(%edx),%eax
  800567:	3c 55                	cmp    $0x55,%al
  800569:	0f 87 c3 02 00 00    	ja     800832 <vprintfmt+0x32b>
  80056f:	0f b6 c0             	movzbl %al,%eax
  800572:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  800579:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80057c:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800580:	eb d9                	jmp    80055b <vprintfmt+0x54>
  800582:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800585:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800589:	eb d0                	jmp    80055b <vprintfmt+0x54>
  80058b:	0f b6 d2             	movzbl %dl,%edx
  80058e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800591:	b8 00 00 00 00       	mov    $0x0,%eax
  800596:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800599:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80059c:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005a0:	0f be 17             	movsbl (%edi),%edx
  8005a3:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005a6:	83 f9 09             	cmp    $0x9,%ecx
  8005a9:	77 52                	ja     8005fd <vprintfmt+0xf6>
  8005ab:	83 c7 01             	add    $0x1,%edi
  8005ae:	eb e9                	jmp    800599 <vprintfmt+0x92>
  8005b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8005b3:	8d 50 04             	lea    0x4(%eax),%edx
  8005b6:	89 55 14             	mov    %edx,0x14(%ebp)
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005be:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005c5:	79 94                	jns    80055b <vprintfmt+0x54>
  8005c7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005ca:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005cd:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005d4:	eb 85                	jmp    80055b <vprintfmt+0x54>
  8005d6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005d9:	85 d2                	test   %edx,%edx
  8005db:	b8 00 00 00 00       	mov    $0x0,%eax
  8005e0:	0f 49 c2             	cmovns %edx,%eax
  8005e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005e6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005e9:	e9 6d ff ff ff       	jmp    80055b <vprintfmt+0x54>
  8005ee:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005f1:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8005f8:	e9 5e ff ff ff       	jmp    80055b <vprintfmt+0x54>
  8005fd:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800600:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800603:	eb bc                	jmp    8005c1 <vprintfmt+0xba>
  800605:	83 c1 01             	add    $0x1,%ecx
  800608:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80060b:	e9 4b ff ff ff       	jmp    80055b <vprintfmt+0x54>
  800610:	8b 45 14             	mov    0x14(%ebp),%eax
  800613:	8d 50 04             	lea    0x4(%eax),%edx
  800616:	89 55 14             	mov    %edx,0x14(%ebp)
  800619:	83 ec 08             	sub    $0x8,%esp
  80061c:	56                   	push   %esi
  80061d:	ff 30                	push   (%eax)
  80061f:	ff d3                	call   *%ebx
  800621:	83 c4 10             	add    $0x10,%esp
  800624:	e9 a0 01 00 00       	jmp    8007c9 <vprintfmt+0x2c2>
  800629:	8b 45 14             	mov    0x14(%ebp),%eax
  80062c:	8d 50 04             	lea    0x4(%eax),%edx
  80062f:	89 55 14             	mov    %edx,0x14(%ebp)
  800632:	8b 10                	mov    (%eax),%edx
  800634:	89 d0                	mov    %edx,%eax
  800636:	f7 d8                	neg    %eax
  800638:	0f 48 c2             	cmovs  %edx,%eax
  80063b:	83 f8 08             	cmp    $0x8,%eax
  80063e:	7f 20                	jg     800660 <vprintfmt+0x159>
  800640:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  800647:	85 d2                	test   %edx,%edx
  800649:	74 15                	je     800660 <vprintfmt+0x159>
  80064b:	52                   	push   %edx
  80064c:	68 18 0f 80 00       	push   $0x800f18
  800651:	56                   	push   %esi
  800652:	53                   	push   %ebx
  800653:	e8 92 fe ff ff       	call   8004ea <printfmt>
  800658:	83 c4 10             	add    $0x10,%esp
  80065b:	e9 69 01 00 00       	jmp    8007c9 <vprintfmt+0x2c2>
  800660:	50                   	push   %eax
  800661:	68 0f 0f 80 00       	push   $0x800f0f
  800666:	56                   	push   %esi
  800667:	53                   	push   %ebx
  800668:	e8 7d fe ff ff       	call   8004ea <printfmt>
  80066d:	83 c4 10             	add    $0x10,%esp
  800670:	e9 54 01 00 00       	jmp    8007c9 <vprintfmt+0x2c2>
  800675:	8b 45 14             	mov    0x14(%ebp),%eax
  800678:	8d 50 04             	lea    0x4(%eax),%edx
  80067b:	89 55 14             	mov    %edx,0x14(%ebp)
  80067e:	8b 08                	mov    (%eax),%ecx
  800680:	85 c9                	test   %ecx,%ecx
  800682:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  800687:	0f 45 c1             	cmovne %ecx,%eax
  80068a:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80068d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800691:	7e 06                	jle    800699 <vprintfmt+0x192>
  800693:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800697:	75 0b                	jne    8006a4 <vprintfmt+0x19d>
  800699:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80069c:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80069f:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006a2:	eb 5c                	jmp    800700 <vprintfmt+0x1f9>
  8006a4:	83 ec 08             	sub    $0x8,%esp
  8006a7:	ff 75 d0             	push   -0x30(%ebp)
  8006aa:	ff 75 cc             	push   -0x34(%ebp)
  8006ad:	e8 20 02 00 00       	call   8008d2 <strnlen>
  8006b2:	89 c2                	mov    %eax,%edx
  8006b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b7:	29 d0                	sub    %edx,%eax
  8006b9:	83 c4 10             	add    $0x10,%esp
  8006bc:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006c3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006c6:	89 c3                	mov    %eax,%ebx
  8006c8:	eb 0e                	jmp    8006d8 <vprintfmt+0x1d1>
  8006ca:	83 ec 08             	sub    $0x8,%esp
  8006cd:	56                   	push   %esi
  8006ce:	57                   	push   %edi
  8006cf:	ff 55 08             	call   *0x8(%ebp)
  8006d2:	83 eb 01             	sub    $0x1,%ebx
  8006d5:	83 c4 10             	add    $0x10,%esp
  8006d8:	85 db                	test   %ebx,%ebx
  8006da:	7f ee                	jg     8006ca <vprintfmt+0x1c3>
  8006dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006df:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006e2:	85 c0                	test   %eax,%eax
  8006e4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e9:	0f 49 d0             	cmovns %eax,%edx
  8006ec:	29 d0                	sub    %edx,%eax
  8006ee:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006f1:	eb a6                	jmp    800699 <vprintfmt+0x192>
  8006f3:	83 ec 08             	sub    $0x8,%esp
  8006f6:	56                   	push   %esi
  8006f7:	52                   	push   %edx
  8006f8:	ff 55 08             	call   *0x8(%ebp)
  8006fb:	83 c4 10             	add    $0x10,%esp
  8006fe:	89 d9                	mov    %ebx,%ecx
  800700:	8d 59 01             	lea    0x1(%ecx),%ebx
  800703:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800707:	0f be d0             	movsbl %al,%edx
  80070a:	85 d2                	test   %edx,%edx
  80070c:	74 28                	je     800736 <vprintfmt+0x22f>
  80070e:	85 ff                	test   %edi,%edi
  800710:	78 05                	js     800717 <vprintfmt+0x210>
  800712:	83 ef 01             	sub    $0x1,%edi
  800715:	78 2e                	js     800745 <vprintfmt+0x23e>
  800717:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80071b:	74 d6                	je     8006f3 <vprintfmt+0x1ec>
  80071d:	0f be c0             	movsbl %al,%eax
  800720:	83 e8 20             	sub    $0x20,%eax
  800723:	83 f8 5e             	cmp    $0x5e,%eax
  800726:	76 cb                	jbe    8006f3 <vprintfmt+0x1ec>
  800728:	83 ec 08             	sub    $0x8,%esp
  80072b:	56                   	push   %esi
  80072c:	6a 3f                	push   $0x3f
  80072e:	ff 55 08             	call   *0x8(%ebp)
  800731:	83 c4 10             	add    $0x10,%esp
  800734:	eb c8                	jmp    8006fe <vprintfmt+0x1f7>
  800736:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800739:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80073c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073f:	01 c7                	add    %eax,%edi
  800741:	29 cf                	sub    %ecx,%edi
  800743:	eb 13                	jmp    800758 <vprintfmt+0x251>
  800745:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800748:	eb ef                	jmp    800739 <vprintfmt+0x232>
  80074a:	83 ec 08             	sub    $0x8,%esp
  80074d:	56                   	push   %esi
  80074e:	6a 20                	push   $0x20
  800750:	ff d3                	call   *%ebx
  800752:	83 ef 01             	sub    $0x1,%edi
  800755:	83 c4 10             	add    $0x10,%esp
  800758:	85 ff                	test   %edi,%edi
  80075a:	7f ee                	jg     80074a <vprintfmt+0x243>
  80075c:	eb 6b                	jmp    8007c9 <vprintfmt+0x2c2>
  80075e:	89 ca                	mov    %ecx,%edx
  800760:	8d 45 14             	lea    0x14(%ebp),%eax
  800763:	e8 39 fd ff ff       	call   8004a1 <getint>
  800768:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80076b:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80076e:	85 d2                	test   %edx,%edx
  800770:	78 0b                	js     80077d <vprintfmt+0x276>
  800772:	89 d1                	mov    %edx,%ecx
  800774:	89 c2                	mov    %eax,%edx
  800776:	bf 0a 00 00 00       	mov    $0xa,%edi
  80077b:	eb 32                	jmp    8007af <vprintfmt+0x2a8>
  80077d:	83 ec 08             	sub    $0x8,%esp
  800780:	56                   	push   %esi
  800781:	6a 2d                	push   $0x2d
  800783:	ff d3                	call   *%ebx
  800785:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800788:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80078b:	f7 da                	neg    %edx
  80078d:	83 d1 00             	adc    $0x0,%ecx
  800790:	f7 d9                	neg    %ecx
  800792:	83 c4 10             	add    $0x10,%esp
  800795:	bf 0a 00 00 00       	mov    $0xa,%edi
  80079a:	eb 13                	jmp    8007af <vprintfmt+0x2a8>
  80079c:	89 ca                	mov    %ecx,%edx
  80079e:	8d 45 14             	lea    0x14(%ebp),%eax
  8007a1:	e8 c7 fc ff ff       	call   80046d <getuint>
  8007a6:	89 d1                	mov    %edx,%ecx
  8007a8:	89 c2                	mov    %eax,%edx
  8007aa:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007af:	83 ec 0c             	sub    $0xc,%esp
  8007b2:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007b6:	50                   	push   %eax
  8007b7:	ff 75 e0             	push   -0x20(%ebp)
  8007ba:	57                   	push   %edi
  8007bb:	51                   	push   %ecx
  8007bc:	52                   	push   %edx
  8007bd:	89 f2                	mov    %esi,%edx
  8007bf:	89 d8                	mov    %ebx,%eax
  8007c1:	e8 fe fb ff ff       	call   8003c4 <printnum>
  8007c6:	83 c4 20             	add    $0x20,%esp
  8007c9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007cc:	e9 54 fd ff ff       	jmp    800525 <vprintfmt+0x1e>
  8007d1:	89 ca                	mov    %ecx,%edx
  8007d3:	8d 45 14             	lea    0x14(%ebp),%eax
  8007d6:	e8 92 fc ff ff       	call   80046d <getuint>
  8007db:	89 d1                	mov    %edx,%ecx
  8007dd:	89 c2                	mov    %eax,%edx
  8007df:	bf 08 00 00 00       	mov    $0x8,%edi
  8007e4:	eb c9                	jmp    8007af <vprintfmt+0x2a8>
  8007e6:	83 ec 08             	sub    $0x8,%esp
  8007e9:	56                   	push   %esi
  8007ea:	6a 30                	push   $0x30
  8007ec:	ff d3                	call   *%ebx
  8007ee:	83 c4 08             	add    $0x8,%esp
  8007f1:	56                   	push   %esi
  8007f2:	6a 78                	push   $0x78
  8007f4:	ff d3                	call   *%ebx
  8007f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f9:	8d 50 04             	lea    0x4(%eax),%edx
  8007fc:	89 55 14             	mov    %edx,0x14(%ebp)
  8007ff:	8b 10                	mov    (%eax),%edx
  800801:	b9 00 00 00 00       	mov    $0x0,%ecx
  800806:	83 c4 10             	add    $0x10,%esp
  800809:	bf 10 00 00 00       	mov    $0x10,%edi
  80080e:	eb 9f                	jmp    8007af <vprintfmt+0x2a8>
  800810:	89 ca                	mov    %ecx,%edx
  800812:	8d 45 14             	lea    0x14(%ebp),%eax
  800815:	e8 53 fc ff ff       	call   80046d <getuint>
  80081a:	89 d1                	mov    %edx,%ecx
  80081c:	89 c2                	mov    %eax,%edx
  80081e:	bf 10 00 00 00       	mov    $0x10,%edi
  800823:	eb 8a                	jmp    8007af <vprintfmt+0x2a8>
  800825:	83 ec 08             	sub    $0x8,%esp
  800828:	56                   	push   %esi
  800829:	6a 25                	push   $0x25
  80082b:	ff d3                	call   *%ebx
  80082d:	83 c4 10             	add    $0x10,%esp
  800830:	eb 97                	jmp    8007c9 <vprintfmt+0x2c2>
  800832:	83 ec 08             	sub    $0x8,%esp
  800835:	56                   	push   %esi
  800836:	6a 25                	push   $0x25
  800838:	ff d3                	call   *%ebx
  80083a:	83 c4 10             	add    $0x10,%esp
  80083d:	89 f8                	mov    %edi,%eax
  80083f:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800843:	74 05                	je     80084a <vprintfmt+0x343>
  800845:	83 e8 01             	sub    $0x1,%eax
  800848:	eb f5                	jmp    80083f <vprintfmt+0x338>
  80084a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80084d:	e9 77 ff ff ff       	jmp    8007c9 <vprintfmt+0x2c2>

00800852 <vsnprintf>:
  800852:	55                   	push   %ebp
  800853:	89 e5                	mov    %esp,%ebp
  800855:	83 ec 18             	sub    $0x18,%esp
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80085e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800861:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800865:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800868:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80086f:	85 c0                	test   %eax,%eax
  800871:	74 26                	je     800899 <vsnprintf+0x47>
  800873:	85 d2                	test   %edx,%edx
  800875:	7e 22                	jle    800899 <vsnprintf+0x47>
  800877:	ff 75 14             	push   0x14(%ebp)
  80087a:	ff 75 10             	push   0x10(%ebp)
  80087d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800880:	50                   	push   %eax
  800881:	68 cd 04 80 00       	push   $0x8004cd
  800886:	e8 7c fc ff ff       	call   800507 <vprintfmt>
  80088b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80088e:	c6 00 00             	movb   $0x0,(%eax)
  800891:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800894:	83 c4 10             	add    $0x10,%esp
  800897:	c9                   	leave
  800898:	c3                   	ret
  800899:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80089e:	eb f7                	jmp    800897 <vsnprintf+0x45>

008008a0 <snprintf>:
  8008a0:	55                   	push   %ebp
  8008a1:	89 e5                	mov    %esp,%ebp
  8008a3:	83 ec 08             	sub    $0x8,%esp
  8008a6:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a9:	50                   	push   %eax
  8008aa:	ff 75 10             	push   0x10(%ebp)
  8008ad:	ff 75 0c             	push   0xc(%ebp)
  8008b0:	ff 75 08             	push   0x8(%ebp)
  8008b3:	e8 9a ff ff ff       	call   800852 <vsnprintf>
  8008b8:	c9                   	leave
  8008b9:	c3                   	ret

008008ba <strlen>:
  8008ba:	55                   	push   %ebp
  8008bb:	89 e5                	mov    %esp,%ebp
  8008bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8008c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c5:	eb 03                	jmp    8008ca <strlen+0x10>
  8008c7:	83 c0 01             	add    $0x1,%eax
  8008ca:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008ce:	75 f7                	jne    8008c7 <strlen+0xd>
  8008d0:	5d                   	pop    %ebp
  8008d1:	c3                   	ret

008008d2 <strnlen>:
  8008d2:	55                   	push   %ebp
  8008d3:	89 e5                	mov    %esp,%ebp
  8008d5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008db:	b8 00 00 00 00       	mov    $0x0,%eax
  8008e0:	eb 03                	jmp    8008e5 <strnlen+0x13>
  8008e2:	83 c0 01             	add    $0x1,%eax
  8008e5:	39 d0                	cmp    %edx,%eax
  8008e7:	74 08                	je     8008f1 <strnlen+0x1f>
  8008e9:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008ed:	75 f3                	jne    8008e2 <strnlen+0x10>
  8008ef:	89 c2                	mov    %eax,%edx
  8008f1:	89 d0                	mov    %edx,%eax
  8008f3:	5d                   	pop    %ebp
  8008f4:	c3                   	ret

008008f5 <strcpy>:
  8008f5:	55                   	push   %ebp
  8008f6:	89 e5                	mov    %esp,%ebp
  8008f8:	53                   	push   %ebx
  8008f9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008fc:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008ff:	b8 00 00 00 00       	mov    $0x0,%eax
  800904:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800908:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80090b:	83 c0 01             	add    $0x1,%eax
  80090e:	84 d2                	test   %dl,%dl
  800910:	75 f2                	jne    800904 <strcpy+0xf>
  800912:	89 c8                	mov    %ecx,%eax
  800914:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800917:	c9                   	leave
  800918:	c3                   	ret

00800919 <strcat>:
  800919:	55                   	push   %ebp
  80091a:	89 e5                	mov    %esp,%ebp
  80091c:	53                   	push   %ebx
  80091d:	83 ec 10             	sub    $0x10,%esp
  800920:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800923:	53                   	push   %ebx
  800924:	e8 91 ff ff ff       	call   8008ba <strlen>
  800929:	83 c4 08             	add    $0x8,%esp
  80092c:	ff 75 0c             	push   0xc(%ebp)
  80092f:	01 d8                	add    %ebx,%eax
  800931:	50                   	push   %eax
  800932:	e8 be ff ff ff       	call   8008f5 <strcpy>
  800937:	89 d8                	mov    %ebx,%eax
  800939:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80093c:	c9                   	leave
  80093d:	c3                   	ret

0080093e <strncpy>:
  80093e:	55                   	push   %ebp
  80093f:	89 e5                	mov    %esp,%ebp
  800941:	56                   	push   %esi
  800942:	53                   	push   %ebx
  800943:	8b 75 08             	mov    0x8(%ebp),%esi
  800946:	8b 55 0c             	mov    0xc(%ebp),%edx
  800949:	89 f3                	mov    %esi,%ebx
  80094b:	03 5d 10             	add    0x10(%ebp),%ebx
  80094e:	89 f0                	mov    %esi,%eax
  800950:	eb 0f                	jmp    800961 <strncpy+0x23>
  800952:	83 c0 01             	add    $0x1,%eax
  800955:	0f b6 0a             	movzbl (%edx),%ecx
  800958:	88 48 ff             	mov    %cl,-0x1(%eax)
  80095b:	80 f9 01             	cmp    $0x1,%cl
  80095e:	83 da ff             	sbb    $0xffffffff,%edx
  800961:	39 d8                	cmp    %ebx,%eax
  800963:	75 ed                	jne    800952 <strncpy+0x14>
  800965:	89 f0                	mov    %esi,%eax
  800967:	5b                   	pop    %ebx
  800968:	5e                   	pop    %esi
  800969:	5d                   	pop    %ebp
  80096a:	c3                   	ret

0080096b <strlcpy>:
  80096b:	55                   	push   %ebp
  80096c:	89 e5                	mov    %esp,%ebp
  80096e:	56                   	push   %esi
  80096f:	53                   	push   %ebx
  800970:	8b 75 08             	mov    0x8(%ebp),%esi
  800973:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800976:	8b 55 10             	mov    0x10(%ebp),%edx
  800979:	89 f0                	mov    %esi,%eax
  80097b:	85 d2                	test   %edx,%edx
  80097d:	74 21                	je     8009a0 <strlcpy+0x35>
  80097f:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800983:	89 f2                	mov    %esi,%edx
  800985:	eb 09                	jmp    800990 <strlcpy+0x25>
  800987:	83 c1 01             	add    $0x1,%ecx
  80098a:	83 c2 01             	add    $0x1,%edx
  80098d:	88 5a ff             	mov    %bl,-0x1(%edx)
  800990:	39 c2                	cmp    %eax,%edx
  800992:	74 09                	je     80099d <strlcpy+0x32>
  800994:	0f b6 19             	movzbl (%ecx),%ebx
  800997:	84 db                	test   %bl,%bl
  800999:	75 ec                	jne    800987 <strlcpy+0x1c>
  80099b:	89 d0                	mov    %edx,%eax
  80099d:	c6 00 00             	movb   $0x0,(%eax)
  8009a0:	29 f0                	sub    %esi,%eax
  8009a2:	5b                   	pop    %ebx
  8009a3:	5e                   	pop    %esi
  8009a4:	5d                   	pop    %ebp
  8009a5:	c3                   	ret

008009a6 <strcmp>:
  8009a6:	55                   	push   %ebp
  8009a7:	89 e5                	mov    %esp,%ebp
  8009a9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009af:	eb 06                	jmp    8009b7 <strcmp+0x11>
  8009b1:	83 c1 01             	add    $0x1,%ecx
  8009b4:	83 c2 01             	add    $0x1,%edx
  8009b7:	0f b6 01             	movzbl (%ecx),%eax
  8009ba:	84 c0                	test   %al,%al
  8009bc:	74 04                	je     8009c2 <strcmp+0x1c>
  8009be:	3a 02                	cmp    (%edx),%al
  8009c0:	74 ef                	je     8009b1 <strcmp+0xb>
  8009c2:	0f b6 c0             	movzbl %al,%eax
  8009c5:	0f b6 12             	movzbl (%edx),%edx
  8009c8:	29 d0                	sub    %edx,%eax
  8009ca:	5d                   	pop    %ebp
  8009cb:	c3                   	ret

008009cc <strncmp>:
  8009cc:	55                   	push   %ebp
  8009cd:	89 e5                	mov    %esp,%ebp
  8009cf:	53                   	push   %ebx
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009d6:	8b 55 10             	mov    0x10(%ebp),%edx
  8009d9:	eb 09                	jmp    8009e4 <strncmp+0x18>
  8009db:	83 ea 01             	sub    $0x1,%edx
  8009de:	83 c0 01             	add    $0x1,%eax
  8009e1:	83 c1 01             	add    $0x1,%ecx
  8009e4:	85 d2                	test   %edx,%edx
  8009e6:	74 18                	je     800a00 <strncmp+0x34>
  8009e8:	0f b6 18             	movzbl (%eax),%ebx
  8009eb:	84 db                	test   %bl,%bl
  8009ed:	74 04                	je     8009f3 <strncmp+0x27>
  8009ef:	3a 19                	cmp    (%ecx),%bl
  8009f1:	74 e8                	je     8009db <strncmp+0xf>
  8009f3:	0f b6 00             	movzbl (%eax),%eax
  8009f6:	0f b6 11             	movzbl (%ecx),%edx
  8009f9:	29 d0                	sub    %edx,%eax
  8009fb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8009fe:	c9                   	leave
  8009ff:	c3                   	ret
  800a00:	b8 00 00 00 00       	mov    $0x0,%eax
  800a05:	eb f4                	jmp    8009fb <strncmp+0x2f>

00800a07 <strchr>:
  800a07:	55                   	push   %ebp
  800a08:	89 e5                	mov    %esp,%ebp
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a11:	eb 03                	jmp    800a16 <strchr+0xf>
  800a13:	83 c0 01             	add    $0x1,%eax
  800a16:	0f b6 10             	movzbl (%eax),%edx
  800a19:	84 d2                	test   %dl,%dl
  800a1b:	74 06                	je     800a23 <strchr+0x1c>
  800a1d:	38 ca                	cmp    %cl,%dl
  800a1f:	75 f2                	jne    800a13 <strchr+0xc>
  800a21:	eb 05                	jmp    800a28 <strchr+0x21>
  800a23:	b8 00 00 00 00       	mov    $0x0,%eax
  800a28:	5d                   	pop    %ebp
  800a29:	c3                   	ret

00800a2a <strfind>:
  800a2a:	55                   	push   %ebp
  800a2b:	89 e5                	mov    %esp,%ebp
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a34:	0f b6 10             	movzbl (%eax),%edx
  800a37:	38 ca                	cmp    %cl,%dl
  800a39:	74 09                	je     800a44 <strfind+0x1a>
  800a3b:	84 d2                	test   %dl,%dl
  800a3d:	74 05                	je     800a44 <strfind+0x1a>
  800a3f:	83 c0 01             	add    $0x1,%eax
  800a42:	eb f0                	jmp    800a34 <strfind+0xa>
  800a44:	5d                   	pop    %ebp
  800a45:	c3                   	ret

00800a46 <memset>:
  800a46:	55                   	push   %ebp
  800a47:	89 e5                	mov    %esp,%ebp
  800a49:	57                   	push   %edi
  800a4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a4d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a50:	85 c9                	test   %ecx,%ecx
  800a52:	74 24                	je     800a78 <memset+0x32>
  800a54:	89 d0                	mov    %edx,%eax
  800a56:	09 c8                	or     %ecx,%eax
  800a58:	a8 03                	test   $0x3,%al
  800a5a:	75 14                	jne    800a70 <memset+0x2a>
  800a5c:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a60:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a66:	c1 e9 02             	shr    $0x2,%ecx
  800a69:	89 d7                	mov    %edx,%edi
  800a6b:	fc                   	cld
  800a6c:	f3 ab                	rep stos %eax,%es:(%edi)
  800a6e:	eb 08                	jmp    800a78 <memset+0x32>
  800a70:	89 d7                	mov    %edx,%edi
  800a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a75:	fc                   	cld
  800a76:	f3 aa                	rep stos %al,%es:(%edi)
  800a78:	89 d0                	mov    %edx,%eax
  800a7a:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a7d:	c9                   	leave
  800a7e:	c3                   	ret

00800a7f <memmove>:
  800a7f:	55                   	push   %ebp
  800a80:	89 e5                	mov    %esp,%ebp
  800a82:	57                   	push   %edi
  800a83:	56                   	push   %esi
  800a84:	8b 45 08             	mov    0x8(%ebp),%eax
  800a87:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a8a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a8d:	39 c6                	cmp    %eax,%esi
  800a8f:	73 32                	jae    800ac3 <memmove+0x44>
  800a91:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800a94:	39 d0                	cmp    %edx,%eax
  800a96:	73 2b                	jae    800ac3 <memmove+0x44>
  800a98:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800a9b:	89 fe                	mov    %edi,%esi
  800a9d:	09 ce                	or     %ecx,%esi
  800a9f:	09 d6                	or     %edx,%esi
  800aa1:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800aa7:	75 0e                	jne    800ab7 <memmove+0x38>
  800aa9:	83 ef 04             	sub    $0x4,%edi
  800aac:	8d 72 fc             	lea    -0x4(%edx),%esi
  800aaf:	c1 e9 02             	shr    $0x2,%ecx
  800ab2:	fd                   	std
  800ab3:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ab5:	eb 09                	jmp    800ac0 <memmove+0x41>
  800ab7:	83 ef 01             	sub    $0x1,%edi
  800aba:	8d 72 ff             	lea    -0x1(%edx),%esi
  800abd:	fd                   	std
  800abe:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ac0:	fc                   	cld
  800ac1:	eb 1a                	jmp    800add <memmove+0x5e>
  800ac3:	89 c2                	mov    %eax,%edx
  800ac5:	09 ca                	or     %ecx,%edx
  800ac7:	09 f2                	or     %esi,%edx
  800ac9:	f6 c2 03             	test   $0x3,%dl
  800acc:	75 0a                	jne    800ad8 <memmove+0x59>
  800ace:	c1 e9 02             	shr    $0x2,%ecx
  800ad1:	89 c7                	mov    %eax,%edi
  800ad3:	fc                   	cld
  800ad4:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ad6:	eb 05                	jmp    800add <memmove+0x5e>
  800ad8:	89 c7                	mov    %eax,%edi
  800ada:	fc                   	cld
  800adb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800add:	5e                   	pop    %esi
  800ade:	5f                   	pop    %edi
  800adf:	5d                   	pop    %ebp
  800ae0:	c3                   	ret

00800ae1 <memcpy>:
  800ae1:	55                   	push   %ebp
  800ae2:	89 e5                	mov    %esp,%ebp
  800ae4:	83 ec 0c             	sub    $0xc,%esp
  800ae7:	ff 75 10             	push   0x10(%ebp)
  800aea:	ff 75 0c             	push   0xc(%ebp)
  800aed:	ff 75 08             	push   0x8(%ebp)
  800af0:	e8 8a ff ff ff       	call   800a7f <memmove>
  800af5:	c9                   	leave
  800af6:	c3                   	ret

00800af7 <memcmp>:
  800af7:	55                   	push   %ebp
  800af8:	89 e5                	mov    %esp,%ebp
  800afa:	56                   	push   %esi
  800afb:	53                   	push   %ebx
  800afc:	8b 45 08             	mov    0x8(%ebp),%eax
  800aff:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b02:	89 c6                	mov    %eax,%esi
  800b04:	03 75 10             	add    0x10(%ebp),%esi
  800b07:	eb 06                	jmp    800b0f <memcmp+0x18>
  800b09:	83 c0 01             	add    $0x1,%eax
  800b0c:	83 c2 01             	add    $0x1,%edx
  800b0f:	39 f0                	cmp    %esi,%eax
  800b11:	74 14                	je     800b27 <memcmp+0x30>
  800b13:	0f b6 08             	movzbl (%eax),%ecx
  800b16:	0f b6 1a             	movzbl (%edx),%ebx
  800b19:	38 d9                	cmp    %bl,%cl
  800b1b:	74 ec                	je     800b09 <memcmp+0x12>
  800b1d:	0f b6 c1             	movzbl %cl,%eax
  800b20:	0f b6 db             	movzbl %bl,%ebx
  800b23:	29 d8                	sub    %ebx,%eax
  800b25:	eb 05                	jmp    800b2c <memcmp+0x35>
  800b27:	b8 00 00 00 00       	mov    $0x0,%eax
  800b2c:	5b                   	pop    %ebx
  800b2d:	5e                   	pop    %esi
  800b2e:	5d                   	pop    %ebp
  800b2f:	c3                   	ret

00800b30 <memfind>:
  800b30:	55                   	push   %ebp
  800b31:	89 e5                	mov    %esp,%ebp
  800b33:	8b 45 08             	mov    0x8(%ebp),%eax
  800b36:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b39:	89 c2                	mov    %eax,%edx
  800b3b:	03 55 10             	add    0x10(%ebp),%edx
  800b3e:	eb 03                	jmp    800b43 <memfind+0x13>
  800b40:	83 c0 01             	add    $0x1,%eax
  800b43:	39 d0                	cmp    %edx,%eax
  800b45:	73 04                	jae    800b4b <memfind+0x1b>
  800b47:	38 08                	cmp    %cl,(%eax)
  800b49:	75 f5                	jne    800b40 <memfind+0x10>
  800b4b:	5d                   	pop    %ebp
  800b4c:	c3                   	ret

00800b4d <strtol>:
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	57                   	push   %edi
  800b51:	56                   	push   %esi
  800b52:	53                   	push   %ebx
  800b53:	8b 55 08             	mov    0x8(%ebp),%edx
  800b56:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b59:	eb 03                	jmp    800b5e <strtol+0x11>
  800b5b:	83 c2 01             	add    $0x1,%edx
  800b5e:	0f b6 02             	movzbl (%edx),%eax
  800b61:	3c 20                	cmp    $0x20,%al
  800b63:	74 f6                	je     800b5b <strtol+0xe>
  800b65:	3c 09                	cmp    $0x9,%al
  800b67:	74 f2                	je     800b5b <strtol+0xe>
  800b69:	3c 2b                	cmp    $0x2b,%al
  800b6b:	74 2a                	je     800b97 <strtol+0x4a>
  800b6d:	bf 00 00 00 00       	mov    $0x0,%edi
  800b72:	3c 2d                	cmp    $0x2d,%al
  800b74:	74 2b                	je     800ba1 <strtol+0x54>
  800b76:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b7c:	75 0f                	jne    800b8d <strtol+0x40>
  800b7e:	80 3a 30             	cmpb   $0x30,(%edx)
  800b81:	74 28                	je     800bab <strtol+0x5e>
  800b83:	85 db                	test   %ebx,%ebx
  800b85:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b8a:	0f 44 d8             	cmove  %eax,%ebx
  800b8d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b92:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800b95:	eb 46                	jmp    800bdd <strtol+0x90>
  800b97:	83 c2 01             	add    $0x1,%edx
  800b9a:	bf 00 00 00 00       	mov    $0x0,%edi
  800b9f:	eb d5                	jmp    800b76 <strtol+0x29>
  800ba1:	83 c2 01             	add    $0x1,%edx
  800ba4:	bf 01 00 00 00       	mov    $0x1,%edi
  800ba9:	eb cb                	jmp    800b76 <strtol+0x29>
  800bab:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800baf:	74 0e                	je     800bbf <strtol+0x72>
  800bb1:	85 db                	test   %ebx,%ebx
  800bb3:	75 d8                	jne    800b8d <strtol+0x40>
  800bb5:	83 c2 01             	add    $0x1,%edx
  800bb8:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bbd:	eb ce                	jmp    800b8d <strtol+0x40>
  800bbf:	83 c2 02             	add    $0x2,%edx
  800bc2:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bc7:	eb c4                	jmp    800b8d <strtol+0x40>
  800bc9:	0f be c0             	movsbl %al,%eax
  800bcc:	83 e8 30             	sub    $0x30,%eax
  800bcf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bd2:	7d 3a                	jge    800c0e <strtol+0xc1>
  800bd4:	83 c2 01             	add    $0x1,%edx
  800bd7:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800bdb:	01 c1                	add    %eax,%ecx
  800bdd:	0f b6 02             	movzbl (%edx),%eax
  800be0:	8d 70 d0             	lea    -0x30(%eax),%esi
  800be3:	89 f3                	mov    %esi,%ebx
  800be5:	80 fb 09             	cmp    $0x9,%bl
  800be8:	76 df                	jbe    800bc9 <strtol+0x7c>
  800bea:	8d 70 9f             	lea    -0x61(%eax),%esi
  800bed:	89 f3                	mov    %esi,%ebx
  800bef:	80 fb 19             	cmp    $0x19,%bl
  800bf2:	77 08                	ja     800bfc <strtol+0xaf>
  800bf4:	0f be c0             	movsbl %al,%eax
  800bf7:	83 e8 57             	sub    $0x57,%eax
  800bfa:	eb d3                	jmp    800bcf <strtol+0x82>
  800bfc:	8d 70 bf             	lea    -0x41(%eax),%esi
  800bff:	89 f3                	mov    %esi,%ebx
  800c01:	80 fb 19             	cmp    $0x19,%bl
  800c04:	77 08                	ja     800c0e <strtol+0xc1>
  800c06:	0f be c0             	movsbl %al,%eax
  800c09:	83 e8 37             	sub    $0x37,%eax
  800c0c:	eb c1                	jmp    800bcf <strtol+0x82>
  800c0e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c12:	74 05                	je     800c19 <strtol+0xcc>
  800c14:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c17:	89 10                	mov    %edx,(%eax)
  800c19:	89 c8                	mov    %ecx,%eax
  800c1b:	f7 d8                	neg    %eax
  800c1d:	85 ff                	test   %edi,%edi
  800c1f:	0f 45 c8             	cmovne %eax,%ecx
  800c22:	89 c8                	mov    %ecx,%eax
  800c24:	5b                   	pop    %ebx
  800c25:	5e                   	pop    %esi
  800c26:	5f                   	pop    %edi
  800c27:	5d                   	pop    %ebp
  800c28:	c3                   	ret
  800c29:	66 90                	xchg   %ax,%ax
  800c2b:	66 90                	xchg   %ax,%ax
  800c2d:	66 90                	xchg   %ax,%ax
  800c2f:	90                   	nop

00800c30 <__udivdi3>:
  800c30:	f3 0f 1e fb          	endbr32
  800c34:	55                   	push   %ebp
  800c35:	89 e5                	mov    %esp,%ebp
  800c37:	57                   	push   %edi
  800c38:	56                   	push   %esi
  800c39:	53                   	push   %ebx
  800c3a:	83 ec 1c             	sub    $0x1c,%esp
  800c3d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c40:	8b 45 14             	mov    0x14(%ebp),%eax
  800c43:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c46:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c49:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c4c:	85 c0                	test   %eax,%eax
  800c4e:	75 20                	jne    800c70 <__udivdi3+0x40>
  800c50:	39 de                	cmp    %ebx,%esi
  800c52:	73 54                	jae    800ca8 <__udivdi3+0x78>
  800c54:	89 f8                	mov    %edi,%eax
  800c56:	31 ff                	xor    %edi,%edi
  800c58:	89 f2                	mov    %esi,%edx
  800c5a:	f7 f3                	div    %ebx
  800c5c:	89 fa                	mov    %edi,%edx
  800c5e:	83 c4 1c             	add    $0x1c,%esp
  800c61:	5b                   	pop    %ebx
  800c62:	5e                   	pop    %esi
  800c63:	5f                   	pop    %edi
  800c64:	5d                   	pop    %ebp
  800c65:	c3                   	ret
  800c66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c6d:	00 
  800c6e:	66 90                	xchg   %ax,%ax
  800c70:	39 c6                	cmp    %eax,%esi
  800c72:	73 14                	jae    800c88 <__udivdi3+0x58>
  800c74:	31 ff                	xor    %edi,%edi
  800c76:	31 c0                	xor    %eax,%eax
  800c78:	89 fa                	mov    %edi,%edx
  800c7a:	83 c4 1c             	add    $0x1c,%esp
  800c7d:	5b                   	pop    %ebx
  800c7e:	5e                   	pop    %esi
  800c7f:	5f                   	pop    %edi
  800c80:	5d                   	pop    %ebp
  800c81:	c3                   	ret
  800c82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800c88:	0f bd f8             	bsr    %eax,%edi
  800c8b:	83 f7 1f             	xor    $0x1f,%edi
  800c8e:	75 48                	jne    800cd8 <__udivdi3+0xa8>
  800c90:	39 f0                	cmp    %esi,%eax
  800c92:	72 07                	jb     800c9b <__udivdi3+0x6b>
  800c94:	31 c0                	xor    %eax,%eax
  800c96:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800c99:	72 dd                	jb     800c78 <__udivdi3+0x48>
  800c9b:	b8 01 00 00 00       	mov    $0x1,%eax
  800ca0:	eb d6                	jmp    800c78 <__udivdi3+0x48>
  800ca2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ca8:	89 d9                	mov    %ebx,%ecx
  800caa:	85 db                	test   %ebx,%ebx
  800cac:	75 0b                	jne    800cb9 <__udivdi3+0x89>
  800cae:	b8 01 00 00 00       	mov    $0x1,%eax
  800cb3:	31 d2                	xor    %edx,%edx
  800cb5:	f7 f3                	div    %ebx
  800cb7:	89 c1                	mov    %eax,%ecx
  800cb9:	31 d2                	xor    %edx,%edx
  800cbb:	89 f0                	mov    %esi,%eax
  800cbd:	f7 f1                	div    %ecx
  800cbf:	89 c6                	mov    %eax,%esi
  800cc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800cc4:	89 f7                	mov    %esi,%edi
  800cc6:	f7 f1                	div    %ecx
  800cc8:	89 fa                	mov    %edi,%edx
  800cca:	83 c4 1c             	add    $0x1c,%esp
  800ccd:	5b                   	pop    %ebx
  800cce:	5e                   	pop    %esi
  800ccf:	5f                   	pop    %edi
  800cd0:	5d                   	pop    %ebp
  800cd1:	c3                   	ret
  800cd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cd8:	89 f9                	mov    %edi,%ecx
  800cda:	ba 20 00 00 00       	mov    $0x20,%edx
  800cdf:	29 fa                	sub    %edi,%edx
  800ce1:	d3 e0                	shl    %cl,%eax
  800ce3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800ce6:	89 d1                	mov    %edx,%ecx
  800ce8:	89 d8                	mov    %ebx,%eax
  800cea:	d3 e8                	shr    %cl,%eax
  800cec:	89 c1                	mov    %eax,%ecx
  800cee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800cf1:	09 c1                	or     %eax,%ecx
  800cf3:	89 f0                	mov    %esi,%eax
  800cf5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800cf8:	89 f9                	mov    %edi,%ecx
  800cfa:	d3 e3                	shl    %cl,%ebx
  800cfc:	89 d1                	mov    %edx,%ecx
  800cfe:	d3 e8                	shr    %cl,%eax
  800d00:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d03:	89 f9                	mov    %edi,%ecx
  800d05:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d08:	d3 e6                	shl    %cl,%esi
  800d0a:	89 d1                	mov    %edx,%ecx
  800d0c:	d3 eb                	shr    %cl,%ebx
  800d0e:	09 f3                	or     %esi,%ebx
  800d10:	89 c6                	mov    %eax,%esi
  800d12:	89 f2                	mov    %esi,%edx
  800d14:	89 d8                	mov    %ebx,%eax
  800d16:	f7 75 e0             	divl   -0x20(%ebp)
  800d19:	89 d6                	mov    %edx,%esi
  800d1b:	89 c3                	mov    %eax,%ebx
  800d1d:	f7 65 dc             	mull   -0x24(%ebp)
  800d20:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d23:	39 d6                	cmp    %edx,%esi
  800d25:	72 21                	jb     800d48 <__udivdi3+0x118>
  800d27:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d2a:	89 f9                	mov    %edi,%ecx
  800d2c:	d3 e2                	shl    %cl,%edx
  800d2e:	39 c2                	cmp    %eax,%edx
  800d30:	73 07                	jae    800d39 <__udivdi3+0x109>
  800d32:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d35:	39 d6                	cmp    %edx,%esi
  800d37:	74 0f                	je     800d48 <__udivdi3+0x118>
  800d39:	89 d8                	mov    %ebx,%eax
  800d3b:	31 ff                	xor    %edi,%edi
  800d3d:	e9 36 ff ff ff       	jmp    800c78 <__udivdi3+0x48>
  800d42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d48:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d4b:	31 ff                	xor    %edi,%edi
  800d4d:	e9 26 ff ff ff       	jmp    800c78 <__udivdi3+0x48>
  800d52:	66 90                	xchg   %ax,%ax
  800d54:	66 90                	xchg   %ax,%ax
  800d56:	66 90                	xchg   %ax,%ax
  800d58:	66 90                	xchg   %ax,%ax
  800d5a:	66 90                	xchg   %ax,%ax
  800d5c:	66 90                	xchg   %ax,%ax
  800d5e:	66 90                	xchg   %ax,%ax

00800d60 <__umoddi3>:
  800d60:	f3 0f 1e fb          	endbr32
  800d64:	55                   	push   %ebp
  800d65:	89 e5                	mov    %esp,%ebp
  800d67:	57                   	push   %edi
  800d68:	56                   	push   %esi
  800d69:	53                   	push   %ebx
  800d6a:	83 ec 2c             	sub    $0x2c,%esp
  800d6d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800d70:	8b 45 14             	mov    0x14(%ebp),%eax
  800d73:	8b 75 08             	mov    0x8(%ebp),%esi
  800d76:	8b 7d 10             	mov    0x10(%ebp),%edi
  800d79:	89 da                	mov    %ebx,%edx
  800d7b:	85 c0                	test   %eax,%eax
  800d7d:	75 19                	jne    800d98 <__umoddi3+0x38>
  800d7f:	39 fb                	cmp    %edi,%ebx
  800d81:	73 5d                	jae    800de0 <__umoddi3+0x80>
  800d83:	89 f0                	mov    %esi,%eax
  800d85:	f7 f7                	div    %edi
  800d87:	89 d0                	mov    %edx,%eax
  800d89:	31 d2                	xor    %edx,%edx
  800d8b:	83 c4 2c             	add    $0x2c,%esp
  800d8e:	5b                   	pop    %ebx
  800d8f:	5e                   	pop    %esi
  800d90:	5f                   	pop    %edi
  800d91:	5d                   	pop    %ebp
  800d92:	c3                   	ret
  800d93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d98:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800d9b:	39 c3                	cmp    %eax,%ebx
  800d9d:	73 11                	jae    800db0 <__umoddi3+0x50>
  800d9f:	89 f0                	mov    %esi,%eax
  800da1:	83 c4 2c             	add    $0x2c,%esp
  800da4:	5b                   	pop    %ebx
  800da5:	5e                   	pop    %esi
  800da6:	5f                   	pop    %edi
  800da7:	5d                   	pop    %ebp
  800da8:	c3                   	ret
  800da9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800db0:	0f bd c8             	bsr    %eax,%ecx
  800db3:	83 f1 1f             	xor    $0x1f,%ecx
  800db6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800db9:	75 45                	jne    800e00 <__umoddi3+0xa0>
  800dbb:	39 d8                	cmp    %ebx,%eax
  800dbd:	0f 82 d5 00 00 00    	jb     800e98 <__umoddi3+0x138>
  800dc3:	39 fe                	cmp    %edi,%esi
  800dc5:	0f 83 cd 00 00 00    	jae    800e98 <__umoddi3+0x138>
  800dcb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dce:	83 c4 2c             	add    $0x2c,%esp
  800dd1:	5b                   	pop    %ebx
  800dd2:	5e                   	pop    %esi
  800dd3:	5f                   	pop    %edi
  800dd4:	5d                   	pop    %ebp
  800dd5:	c3                   	ret
  800dd6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ddd:	00 
  800dde:	66 90                	xchg   %ax,%ax
  800de0:	89 f9                	mov    %edi,%ecx
  800de2:	85 ff                	test   %edi,%edi
  800de4:	75 0b                	jne    800df1 <__umoddi3+0x91>
  800de6:	b8 01 00 00 00       	mov    $0x1,%eax
  800deb:	31 d2                	xor    %edx,%edx
  800ded:	f7 f7                	div    %edi
  800def:	89 c1                	mov    %eax,%ecx
  800df1:	89 d8                	mov    %ebx,%eax
  800df3:	31 d2                	xor    %edx,%edx
  800df5:	f7 f1                	div    %ecx
  800df7:	89 f0                	mov    %esi,%eax
  800df9:	f7 f1                	div    %ecx
  800dfb:	eb 8a                	jmp    800d87 <__umoddi3+0x27>
  800dfd:	8d 76 00             	lea    0x0(%esi),%esi
  800e00:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e03:	ba 20 00 00 00       	mov    $0x20,%edx
  800e08:	29 ca                	sub    %ecx,%edx
  800e0a:	d3 e0                	shl    %cl,%eax
  800e0c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e0f:	89 d1                	mov    %edx,%ecx
  800e11:	89 f8                	mov    %edi,%eax
  800e13:	d3 e8                	shr    %cl,%eax
  800e15:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e18:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e1c:	89 c2                	mov    %eax,%edx
  800e1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e21:	d3 e7                	shl    %cl,%edi
  800e23:	09 c2                	or     %eax,%edx
  800e25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e28:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e2b:	89 f7                	mov    %esi,%edi
  800e2d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e30:	89 da                	mov    %ebx,%edx
  800e32:	89 c1                	mov    %eax,%ecx
  800e34:	d3 ea                	shr    %cl,%edx
  800e36:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e3a:	d3 e3                	shl    %cl,%ebx
  800e3c:	89 c1                	mov    %eax,%ecx
  800e3e:	d3 ef                	shr    %cl,%edi
  800e40:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e44:	89 f8                	mov    %edi,%eax
  800e46:	d3 e6                	shl    %cl,%esi
  800e48:	09 d8                	or     %ebx,%eax
  800e4a:	f7 75 dc             	divl   -0x24(%ebp)
  800e4d:	89 d3                	mov    %edx,%ebx
  800e4f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e52:	89 f7                	mov    %esi,%edi
  800e54:	f7 65 d8             	mull   -0x28(%ebp)
  800e57:	89 c6                	mov    %eax,%esi
  800e59:	89 d1                	mov    %edx,%ecx
  800e5b:	39 d3                	cmp    %edx,%ebx
  800e5d:	72 06                	jb     800e65 <__umoddi3+0x105>
  800e5f:	75 0e                	jne    800e6f <__umoddi3+0x10f>
  800e61:	39 c7                	cmp    %eax,%edi
  800e63:	73 0a                	jae    800e6f <__umoddi3+0x10f>
  800e65:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e68:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e6b:	89 d1                	mov    %edx,%ecx
  800e6d:	89 c6                	mov    %eax,%esi
  800e6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800e72:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800e75:	29 f0                	sub    %esi,%eax
  800e77:	19 cb                	sbb    %ecx,%ebx
  800e79:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800e7d:	89 da                	mov    %ebx,%edx
  800e7f:	d3 e2                	shl    %cl,%edx
  800e81:	89 f9                	mov    %edi,%ecx
  800e83:	d3 e8                	shr    %cl,%eax
  800e85:	d3 eb                	shr    %cl,%ebx
  800e87:	09 d0                	or     %edx,%eax
  800e89:	89 da                	mov    %ebx,%edx
  800e8b:	83 c4 2c             	add    $0x2c,%esp
  800e8e:	5b                   	pop    %ebx
  800e8f:	5e                   	pop    %esi
  800e90:	5f                   	pop    %edi
  800e91:	5d                   	pop    %ebp
  800e92:	c3                   	ret
  800e93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e98:	89 da                	mov    %ebx,%edx
  800e9a:	29 fe                	sub    %edi,%esi
  800e9c:	19 c2                	sbb    %eax,%edx
  800e9e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800ea1:	e9 25 ff ff ff       	jmp    800dcb <__umoddi3+0x6b>
