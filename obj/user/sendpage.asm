
obj/user/sendpage:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 7f 01 00 00       	call   8001b0 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 18             	sub    $0x18,%esp
  800039:	e8 3a 10 00 00       	call   801078 <fork>
  80003e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800041:	85 c0                	test   %eax,%eax
  800043:	0f 84 ab 00 00 00    	je     8000f4 <umain+0xc1>
  800049:	a1 0c 20 80 00       	mov    0x80200c,%eax
  80004e:	8b 40 48             	mov    0x48(%eax),%eax
  800051:	83 ec 04             	sub    $0x4,%esp
  800054:	6a 07                	push   $0x7
  800056:	68 00 00 a0 00       	push   $0xa00000
  80005b:	50                   	push   %eax
  80005c:	e8 b9 0b 00 00       	call   800c1a <sys_page_alloc>
  800061:	83 c4 04             	add    $0x4,%esp
  800064:	ff 35 04 20 80 00    	push   0x802004
  80006a:	e8 3c 07 00 00       	call   8007ab <strlen>
  80006f:	83 c4 0c             	add    $0xc,%esp
  800072:	83 c0 01             	add    $0x1,%eax
  800075:	50                   	push   %eax
  800076:	ff 35 04 20 80 00    	push   0x802004
  80007c:	68 00 00 a0 00       	push   $0xa00000
  800081:	e8 4c 09 00 00       	call   8009d2 <memcpy>
  800086:	6a 07                	push   $0x7
  800088:	68 00 00 a0 00       	push   $0xa00000
  80008d:	6a 00                	push   $0x0
  80008f:	ff 75 f4             	push   -0xc(%ebp)
  800092:	e8 9f 11 00 00       	call   801236 <ipc_send>
  800097:	83 c4 1c             	add    $0x1c,%esp
  80009a:	6a 00                	push   $0x0
  80009c:	68 00 00 a0 00       	push   $0xa00000
  8000a1:	8d 45 f4             	lea    -0xc(%ebp),%eax
  8000a4:	50                   	push   %eax
  8000a5:	e8 2c 11 00 00       	call   8011d6 <ipc_recv>
  8000aa:	a1 0c 20 80 00       	mov    0x80200c,%eax
  8000af:	8b 40 48             	mov    0x48(%eax),%eax
  8000b2:	68 00 00 a0 00       	push   $0xa00000
  8000b7:	ff 75 f4             	push   -0xc(%ebp)
  8000ba:	50                   	push   %eax
  8000bb:	68 20 16 80 00       	push   $0x801620
  8000c0:	e8 dc 01 00 00       	call   8002a1 <cprintf>
  8000c5:	83 c4 14             	add    $0x14,%esp
  8000c8:	ff 35 00 20 80 00    	push   0x802000
  8000ce:	e8 d8 06 00 00       	call   8007ab <strlen>
  8000d3:	83 c4 0c             	add    $0xc,%esp
  8000d6:	50                   	push   %eax
  8000d7:	ff 35 00 20 80 00    	push   0x802000
  8000dd:	68 00 00 a0 00       	push   $0xa00000
  8000e2:	e8 d6 07 00 00       	call   8008bd <strncmp>
  8000e7:	83 c4 10             	add    $0x10,%esp
  8000ea:	85 c0                	test   %eax,%eax
  8000ec:	0f 84 a9 00 00 00    	je     80019b <umain+0x168>
  8000f2:	c9                   	leave
  8000f3:	c3                   	ret
  8000f4:	83 ec 04             	sub    $0x4,%esp
  8000f7:	6a 00                	push   $0x0
  8000f9:	68 00 00 b0 00       	push   $0xb00000
  8000fe:	8d 45 f4             	lea    -0xc(%ebp),%eax
  800101:	50                   	push   %eax
  800102:	e8 cf 10 00 00       	call   8011d6 <ipc_recv>
  800107:	a1 0c 20 80 00       	mov    0x80200c,%eax
  80010c:	8b 40 48             	mov    0x48(%eax),%eax
  80010f:	68 00 00 b0 00       	push   $0xb00000
  800114:	ff 75 f4             	push   -0xc(%ebp)
  800117:	50                   	push   %eax
  800118:	68 20 16 80 00       	push   $0x801620
  80011d:	e8 7f 01 00 00       	call   8002a1 <cprintf>
  800122:	83 c4 14             	add    $0x14,%esp
  800125:	ff 35 04 20 80 00    	push   0x802004
  80012b:	e8 7b 06 00 00       	call   8007ab <strlen>
  800130:	83 c4 0c             	add    $0xc,%esp
  800133:	50                   	push   %eax
  800134:	ff 35 04 20 80 00    	push   0x802004
  80013a:	68 00 00 b0 00       	push   $0xb00000
  80013f:	e8 79 07 00 00       	call   8008bd <strncmp>
  800144:	83 c4 10             	add    $0x10,%esp
  800147:	85 c0                	test   %eax,%eax
  800149:	74 3e                	je     800189 <umain+0x156>
  80014b:	83 ec 0c             	sub    $0xc,%esp
  80014e:	ff 35 00 20 80 00    	push   0x802000
  800154:	e8 52 06 00 00       	call   8007ab <strlen>
  800159:	83 c4 0c             	add    $0xc,%esp
  80015c:	83 c0 01             	add    $0x1,%eax
  80015f:	50                   	push   %eax
  800160:	ff 35 00 20 80 00    	push   0x802000
  800166:	68 00 00 b0 00       	push   $0xb00000
  80016b:	e8 62 08 00 00       	call   8009d2 <memcpy>
  800170:	6a 07                	push   $0x7
  800172:	68 00 00 b0 00       	push   $0xb00000
  800177:	6a 00                	push   $0x0
  800179:	ff 75 f4             	push   -0xc(%ebp)
  80017c:	e8 b5 10 00 00       	call   801236 <ipc_send>
  800181:	83 c4 20             	add    $0x20,%esp
  800184:	e9 69 ff ff ff       	jmp    8000f2 <umain+0xbf>
  800189:	83 ec 0c             	sub    $0xc,%esp
  80018c:	68 dc 17 80 00       	push   $0x8017dc
  800191:	e8 0b 01 00 00       	call   8002a1 <cprintf>
  800196:	83 c4 10             	add    $0x10,%esp
  800199:	eb b0                	jmp    80014b <umain+0x118>
  80019b:	83 ec 0c             	sub    $0xc,%esp
  80019e:	68 fc 17 80 00       	push   $0x8017fc
  8001a3:	e8 f9 00 00 00       	call   8002a1 <cprintf>
  8001a8:	83 c4 10             	add    $0x10,%esp
  8001ab:	e9 42 ff ff ff       	jmp    8000f2 <umain+0xbf>

008001b0 <libmain>:
  8001b0:	55                   	push   %ebp
  8001b1:	89 e5                	mov    %esp,%ebp
  8001b3:	56                   	push   %esi
  8001b4:	53                   	push   %ebx
  8001b5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8001b8:	8b 75 0c             	mov    0xc(%ebp),%esi
  8001bb:	e8 0f 0a 00 00       	call   800bcf <sys_getenvid>
  8001c0:	85 c0                	test   %eax,%eax
  8001c2:	78 12                	js     8001d6 <libmain+0x26>
  8001c4:	25 ff 03 00 00       	and    $0x3ff,%eax
  8001c9:	c1 e0 07             	shl    $0x7,%eax
  8001cc:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001d1:	a3 0c 20 80 00       	mov    %eax,0x80200c
  8001d6:	85 db                	test   %ebx,%ebx
  8001d8:	7e 07                	jle    8001e1 <libmain+0x31>
  8001da:	8b 06                	mov    (%esi),%eax
  8001dc:	a3 08 20 80 00       	mov    %eax,0x802008
  8001e1:	83 ec 08             	sub    $0x8,%esp
  8001e4:	56                   	push   %esi
  8001e5:	53                   	push   %ebx
  8001e6:	e8 48 fe ff ff       	call   800033 <umain>
  8001eb:	e8 0a 00 00 00       	call   8001fa <exit>
  8001f0:	83 c4 10             	add    $0x10,%esp
  8001f3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8001f6:	5b                   	pop    %ebx
  8001f7:	5e                   	pop    %esi
  8001f8:	5d                   	pop    %ebp
  8001f9:	c3                   	ret

008001fa <exit>:
  8001fa:	55                   	push   %ebp
  8001fb:	89 e5                	mov    %esp,%ebp
  8001fd:	83 ec 14             	sub    $0x14,%esp
  800200:	6a 00                	push   $0x0
  800202:	e8 a6 09 00 00       	call   800bad <sys_env_destroy>
  800207:	83 c4 10             	add    $0x10,%esp
  80020a:	c9                   	leave
  80020b:	c3                   	ret

0080020c <putch>:
  80020c:	55                   	push   %ebp
  80020d:	89 e5                	mov    %esp,%ebp
  80020f:	53                   	push   %ebx
  800210:	83 ec 04             	sub    $0x4,%esp
  800213:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800216:	8b 13                	mov    (%ebx),%edx
  800218:	8d 42 01             	lea    0x1(%edx),%eax
  80021b:	89 03                	mov    %eax,(%ebx)
  80021d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800220:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800224:	3d ff 00 00 00       	cmp    $0xff,%eax
  800229:	74 09                	je     800234 <putch+0x28>
  80022b:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80022f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800232:	c9                   	leave
  800233:	c3                   	ret
  800234:	83 ec 08             	sub    $0x8,%esp
  800237:	68 ff 00 00 00       	push   $0xff
  80023c:	8d 43 08             	lea    0x8(%ebx),%eax
  80023f:	50                   	push   %eax
  800240:	e8 1e 09 00 00       	call   800b63 <sys_cputs>
  800245:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80024b:	83 c4 10             	add    $0x10,%esp
  80024e:	eb db                	jmp    80022b <putch+0x1f>

00800250 <vcprintf>:
  800250:	55                   	push   %ebp
  800251:	89 e5                	mov    %esp,%ebp
  800253:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800259:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800260:	00 00 00 
  800263:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80026a:	00 00 00 
  80026d:	ff 75 0c             	push   0xc(%ebp)
  800270:	ff 75 08             	push   0x8(%ebp)
  800273:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800279:	50                   	push   %eax
  80027a:	68 0c 02 80 00       	push   $0x80020c
  80027f:	e8 74 01 00 00       	call   8003f8 <vprintfmt>
  800284:	83 c4 08             	add    $0x8,%esp
  800287:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80028d:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 ca 08 00 00       	call   800b63 <sys_cputs>
  800299:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80029f:	c9                   	leave
  8002a0:	c3                   	ret

008002a1 <cprintf>:
  8002a1:	55                   	push   %ebp
  8002a2:	89 e5                	mov    %esp,%ebp
  8002a4:	83 ec 10             	sub    $0x10,%esp
  8002a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8002aa:	50                   	push   %eax
  8002ab:	ff 75 08             	push   0x8(%ebp)
  8002ae:	e8 9d ff ff ff       	call   800250 <vcprintf>
  8002b3:	c9                   	leave
  8002b4:	c3                   	ret

008002b5 <printnum>:
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	57                   	push   %edi
  8002b9:	56                   	push   %esi
  8002ba:	53                   	push   %ebx
  8002bb:	83 ec 1c             	sub    $0x1c,%esp
  8002be:	89 c7                	mov    %eax,%edi
  8002c0:	89 d6                	mov    %edx,%esi
  8002c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002c8:	89 d1                	mov    %edx,%ecx
  8002ca:	89 c2                	mov    %eax,%edx
  8002cc:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8002cf:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8002d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002d5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8002d8:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8002db:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002e2:	39 c2                	cmp    %eax,%edx
  8002e4:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8002e7:	72 3e                	jb     800327 <printnum+0x72>
  8002e9:	83 ec 0c             	sub    $0xc,%esp
  8002ec:	ff 75 18             	push   0x18(%ebp)
  8002ef:	83 eb 01             	sub    $0x1,%ebx
  8002f2:	53                   	push   %ebx
  8002f3:	50                   	push   %eax
  8002f4:	83 ec 08             	sub    $0x8,%esp
  8002f7:	ff 75 e4             	push   -0x1c(%ebp)
  8002fa:	ff 75 e0             	push   -0x20(%ebp)
  8002fd:	ff 75 dc             	push   -0x24(%ebp)
  800300:	ff 75 d8             	push   -0x28(%ebp)
  800303:	e8 88 10 00 00       	call   801390 <__udivdi3>
  800308:	83 c4 18             	add    $0x18,%esp
  80030b:	52                   	push   %edx
  80030c:	50                   	push   %eax
  80030d:	89 f2                	mov    %esi,%edx
  80030f:	89 f8                	mov    %edi,%eax
  800311:	e8 9f ff ff ff       	call   8002b5 <printnum>
  800316:	83 c4 20             	add    $0x20,%esp
  800319:	eb 13                	jmp    80032e <printnum+0x79>
  80031b:	83 ec 08             	sub    $0x8,%esp
  80031e:	56                   	push   %esi
  80031f:	ff 75 18             	push   0x18(%ebp)
  800322:	ff d7                	call   *%edi
  800324:	83 c4 10             	add    $0x10,%esp
  800327:	83 eb 01             	sub    $0x1,%ebx
  80032a:	85 db                	test   %ebx,%ebx
  80032c:	7f ed                	jg     80031b <printnum+0x66>
  80032e:	83 ec 08             	sub    $0x8,%esp
  800331:	56                   	push   %esi
  800332:	83 ec 04             	sub    $0x4,%esp
  800335:	ff 75 e4             	push   -0x1c(%ebp)
  800338:	ff 75 e0             	push   -0x20(%ebp)
  80033b:	ff 75 dc             	push   -0x24(%ebp)
  80033e:	ff 75 d8             	push   -0x28(%ebp)
  800341:	e8 7a 11 00 00       	call   8014c0 <__umoddi3>
  800346:	83 c4 14             	add    $0x14,%esp
  800349:	0f be 80 46 16 80 00 	movsbl 0x801646(%eax),%eax
  800350:	50                   	push   %eax
  800351:	ff d7                	call   *%edi
  800353:	83 c4 10             	add    $0x10,%esp
  800356:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800359:	5b                   	pop    %ebx
  80035a:	5e                   	pop    %esi
  80035b:	5f                   	pop    %edi
  80035c:	5d                   	pop    %ebp
  80035d:	c3                   	ret

0080035e <getuint>:
  80035e:	83 fa 01             	cmp    $0x1,%edx
  800361:	7f 13                	jg     800376 <getuint+0x18>
  800363:	85 d2                	test   %edx,%edx
  800365:	74 1c                	je     800383 <getuint+0x25>
  800367:	8b 10                	mov    (%eax),%edx
  800369:	8d 4a 04             	lea    0x4(%edx),%ecx
  80036c:	89 08                	mov    %ecx,(%eax)
  80036e:	8b 02                	mov    (%edx),%eax
  800370:	ba 00 00 00 00       	mov    $0x0,%edx
  800375:	c3                   	ret
  800376:	8b 10                	mov    (%eax),%edx
  800378:	8d 4a 08             	lea    0x8(%edx),%ecx
  80037b:	89 08                	mov    %ecx,(%eax)
  80037d:	8b 02                	mov    (%edx),%eax
  80037f:	8b 52 04             	mov    0x4(%edx),%edx
  800382:	c3                   	ret
  800383:	8b 10                	mov    (%eax),%edx
  800385:	8d 4a 04             	lea    0x4(%edx),%ecx
  800388:	89 08                	mov    %ecx,(%eax)
  80038a:	8b 02                	mov    (%edx),%eax
  80038c:	ba 00 00 00 00       	mov    $0x0,%edx
  800391:	c3                   	ret

00800392 <getint>:
  800392:	83 fa 01             	cmp    $0x1,%edx
  800395:	7f 0f                	jg     8003a6 <getint+0x14>
  800397:	85 d2                	test   %edx,%edx
  800399:	74 18                	je     8003b3 <getint+0x21>
  80039b:	8b 10                	mov    (%eax),%edx
  80039d:	8d 4a 04             	lea    0x4(%edx),%ecx
  8003a0:	89 08                	mov    %ecx,(%eax)
  8003a2:	8b 02                	mov    (%edx),%eax
  8003a4:	99                   	cltd
  8003a5:	c3                   	ret
  8003a6:	8b 10                	mov    (%eax),%edx
  8003a8:	8d 4a 08             	lea    0x8(%edx),%ecx
  8003ab:	89 08                	mov    %ecx,(%eax)
  8003ad:	8b 02                	mov    (%edx),%eax
  8003af:	8b 52 04             	mov    0x4(%edx),%edx
  8003b2:	c3                   	ret
  8003b3:	8b 10                	mov    (%eax),%edx
  8003b5:	8d 4a 04             	lea    0x4(%edx),%ecx
  8003b8:	89 08                	mov    %ecx,(%eax)
  8003ba:	8b 02                	mov    (%edx),%eax
  8003bc:	99                   	cltd
  8003bd:	c3                   	ret

008003be <sprintputch>:
  8003be:	55                   	push   %ebp
  8003bf:	89 e5                	mov    %esp,%ebp
  8003c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c4:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8003c8:	8b 10                	mov    (%eax),%edx
  8003ca:	3b 50 04             	cmp    0x4(%eax),%edx
  8003cd:	73 0a                	jae    8003d9 <sprintputch+0x1b>
  8003cf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8003d2:	89 08                	mov    %ecx,(%eax)
  8003d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d7:	88 02                	mov    %al,(%edx)
  8003d9:	5d                   	pop    %ebp
  8003da:	c3                   	ret

008003db <printfmt>:
  8003db:	55                   	push   %ebp
  8003dc:	89 e5                	mov    %esp,%ebp
  8003de:	83 ec 08             	sub    $0x8,%esp
  8003e1:	8d 45 14             	lea    0x14(%ebp),%eax
  8003e4:	50                   	push   %eax
  8003e5:	ff 75 10             	push   0x10(%ebp)
  8003e8:	ff 75 0c             	push   0xc(%ebp)
  8003eb:	ff 75 08             	push   0x8(%ebp)
  8003ee:	e8 05 00 00 00       	call   8003f8 <vprintfmt>
  8003f3:	83 c4 10             	add    $0x10,%esp
  8003f6:	c9                   	leave
  8003f7:	c3                   	ret

008003f8 <vprintfmt>:
  8003f8:	55                   	push   %ebp
  8003f9:	89 e5                	mov    %esp,%ebp
  8003fb:	57                   	push   %edi
  8003fc:	56                   	push   %esi
  8003fd:	53                   	push   %ebx
  8003fe:	83 ec 2c             	sub    $0x2c,%esp
  800401:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800404:	8b 75 0c             	mov    0xc(%ebp),%esi
  800407:	8b 7d 10             	mov    0x10(%ebp),%edi
  80040a:	eb 0a                	jmp    800416 <vprintfmt+0x1e>
  80040c:	83 ec 08             	sub    $0x8,%esp
  80040f:	56                   	push   %esi
  800410:	50                   	push   %eax
  800411:	ff d3                	call   *%ebx
  800413:	83 c4 10             	add    $0x10,%esp
  800416:	83 c7 01             	add    $0x1,%edi
  800419:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80041d:	83 f8 25             	cmp    $0x25,%eax
  800420:	74 0c                	je     80042e <vprintfmt+0x36>
  800422:	85 c0                	test   %eax,%eax
  800424:	75 e6                	jne    80040c <vprintfmt+0x14>
  800426:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800429:	5b                   	pop    %ebx
  80042a:	5e                   	pop    %esi
  80042b:	5f                   	pop    %edi
  80042c:	5d                   	pop    %ebp
  80042d:	c3                   	ret
  80042e:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800432:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800439:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800440:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800447:	b9 00 00 00 00       	mov    $0x0,%ecx
  80044c:	8d 47 01             	lea    0x1(%edi),%eax
  80044f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800452:	0f b6 17             	movzbl (%edi),%edx
  800455:	8d 42 dd             	lea    -0x23(%edx),%eax
  800458:	3c 55                	cmp    $0x55,%al
  80045a:	0f 87 c3 02 00 00    	ja     800723 <vprintfmt+0x32b>
  800460:	0f b6 c0             	movzbl %al,%eax
  800463:	ff 24 85 00 1a 80 00 	jmp    *0x801a00(,%eax,4)
  80046a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80046d:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800471:	eb d9                	jmp    80044c <vprintfmt+0x54>
  800473:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800476:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80047a:	eb d0                	jmp    80044c <vprintfmt+0x54>
  80047c:	0f b6 d2             	movzbl %dl,%edx
  80047f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800482:	b8 00 00 00 00       	mov    $0x0,%eax
  800487:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80048a:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80048d:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800491:	0f be 17             	movsbl (%edi),%edx
  800494:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800497:	83 f9 09             	cmp    $0x9,%ecx
  80049a:	77 52                	ja     8004ee <vprintfmt+0xf6>
  80049c:	83 c7 01             	add    $0x1,%edi
  80049f:	eb e9                	jmp    80048a <vprintfmt+0x92>
  8004a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8004a4:	8d 50 04             	lea    0x4(%eax),%edx
  8004a7:	89 55 14             	mov    %edx,0x14(%ebp)
  8004aa:	8b 00                	mov    (%eax),%eax
  8004ac:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8004af:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004b2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004b6:	79 94                	jns    80044c <vprintfmt+0x54>
  8004b8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8004bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004be:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8004c5:	eb 85                	jmp    80044c <vprintfmt+0x54>
  8004c7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004ca:	85 d2                	test   %edx,%edx
  8004cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8004d1:	0f 49 c2             	cmovns %edx,%eax
  8004d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004d7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004da:	e9 6d ff ff ff       	jmp    80044c <vprintfmt+0x54>
  8004df:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004e2:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8004e9:	e9 5e ff ff ff       	jmp    80044c <vprintfmt+0x54>
  8004ee:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8004f1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8004f4:	eb bc                	jmp    8004b2 <vprintfmt+0xba>
  8004f6:	83 c1 01             	add    $0x1,%ecx
  8004f9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004fc:	e9 4b ff ff ff       	jmp    80044c <vprintfmt+0x54>
  800501:	8b 45 14             	mov    0x14(%ebp),%eax
  800504:	8d 50 04             	lea    0x4(%eax),%edx
  800507:	89 55 14             	mov    %edx,0x14(%ebp)
  80050a:	83 ec 08             	sub    $0x8,%esp
  80050d:	56                   	push   %esi
  80050e:	ff 30                	push   (%eax)
  800510:	ff d3                	call   *%ebx
  800512:	83 c4 10             	add    $0x10,%esp
  800515:	e9 a0 01 00 00       	jmp    8006ba <vprintfmt+0x2c2>
  80051a:	8b 45 14             	mov    0x14(%ebp),%eax
  80051d:	8d 50 04             	lea    0x4(%eax),%edx
  800520:	89 55 14             	mov    %edx,0x14(%ebp)
  800523:	8b 10                	mov    (%eax),%edx
  800525:	89 d0                	mov    %edx,%eax
  800527:	f7 d8                	neg    %eax
  800529:	0f 48 c2             	cmovs  %edx,%eax
  80052c:	83 f8 08             	cmp    $0x8,%eax
  80052f:	7f 20                	jg     800551 <vprintfmt+0x159>
  800531:	8b 14 85 60 1b 80 00 	mov    0x801b60(,%eax,4),%edx
  800538:	85 d2                	test   %edx,%edx
  80053a:	74 15                	je     800551 <vprintfmt+0x159>
  80053c:	52                   	push   %edx
  80053d:	68 67 16 80 00       	push   $0x801667
  800542:	56                   	push   %esi
  800543:	53                   	push   %ebx
  800544:	e8 92 fe ff ff       	call   8003db <printfmt>
  800549:	83 c4 10             	add    $0x10,%esp
  80054c:	e9 69 01 00 00       	jmp    8006ba <vprintfmt+0x2c2>
  800551:	50                   	push   %eax
  800552:	68 5e 16 80 00       	push   $0x80165e
  800557:	56                   	push   %esi
  800558:	53                   	push   %ebx
  800559:	e8 7d fe ff ff       	call   8003db <printfmt>
  80055e:	83 c4 10             	add    $0x10,%esp
  800561:	e9 54 01 00 00       	jmp    8006ba <vprintfmt+0x2c2>
  800566:	8b 45 14             	mov    0x14(%ebp),%eax
  800569:	8d 50 04             	lea    0x4(%eax),%edx
  80056c:	89 55 14             	mov    %edx,0x14(%ebp)
  80056f:	8b 08                	mov    (%eax),%ecx
  800571:	85 c9                	test   %ecx,%ecx
  800573:	b8 57 16 80 00       	mov    $0x801657,%eax
  800578:	0f 45 c1             	cmovne %ecx,%eax
  80057b:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80057e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800582:	7e 06                	jle    80058a <vprintfmt+0x192>
  800584:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800588:	75 0b                	jne    800595 <vprintfmt+0x19d>
  80058a:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80058d:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800590:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800593:	eb 5c                	jmp    8005f1 <vprintfmt+0x1f9>
  800595:	83 ec 08             	sub    $0x8,%esp
  800598:	ff 75 d0             	push   -0x30(%ebp)
  80059b:	ff 75 cc             	push   -0x34(%ebp)
  80059e:	e8 20 02 00 00       	call   8007c3 <strnlen>
  8005a3:	89 c2                	mov    %eax,%edx
  8005a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005a8:	29 d0                	sub    %edx,%eax
  8005aa:	83 c4 10             	add    $0x10,%esp
  8005ad:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8005b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005b4:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8005b7:	89 c3                	mov    %eax,%ebx
  8005b9:	eb 0e                	jmp    8005c9 <vprintfmt+0x1d1>
  8005bb:	83 ec 08             	sub    $0x8,%esp
  8005be:	56                   	push   %esi
  8005bf:	57                   	push   %edi
  8005c0:	ff 55 08             	call   *0x8(%ebp)
  8005c3:	83 eb 01             	sub    $0x1,%ebx
  8005c6:	83 c4 10             	add    $0x10,%esp
  8005c9:	85 db                	test   %ebx,%ebx
  8005cb:	7f ee                	jg     8005bb <vprintfmt+0x1c3>
  8005cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005d0:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005d3:	85 c0                	test   %eax,%eax
  8005d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8005da:	0f 49 d0             	cmovns %eax,%edx
  8005dd:	29 d0                	sub    %edx,%eax
  8005df:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005e2:	eb a6                	jmp    80058a <vprintfmt+0x192>
  8005e4:	83 ec 08             	sub    $0x8,%esp
  8005e7:	56                   	push   %esi
  8005e8:	52                   	push   %edx
  8005e9:	ff 55 08             	call   *0x8(%ebp)
  8005ec:	83 c4 10             	add    $0x10,%esp
  8005ef:	89 d9                	mov    %ebx,%ecx
  8005f1:	8d 59 01             	lea    0x1(%ecx),%ebx
  8005f4:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8005f8:	0f be d0             	movsbl %al,%edx
  8005fb:	85 d2                	test   %edx,%edx
  8005fd:	74 28                	je     800627 <vprintfmt+0x22f>
  8005ff:	85 ff                	test   %edi,%edi
  800601:	78 05                	js     800608 <vprintfmt+0x210>
  800603:	83 ef 01             	sub    $0x1,%edi
  800606:	78 2e                	js     800636 <vprintfmt+0x23e>
  800608:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80060c:	74 d6                	je     8005e4 <vprintfmt+0x1ec>
  80060e:	0f be c0             	movsbl %al,%eax
  800611:	83 e8 20             	sub    $0x20,%eax
  800614:	83 f8 5e             	cmp    $0x5e,%eax
  800617:	76 cb                	jbe    8005e4 <vprintfmt+0x1ec>
  800619:	83 ec 08             	sub    $0x8,%esp
  80061c:	56                   	push   %esi
  80061d:	6a 3f                	push   $0x3f
  80061f:	ff 55 08             	call   *0x8(%ebp)
  800622:	83 c4 10             	add    $0x10,%esp
  800625:	eb c8                	jmp    8005ef <vprintfmt+0x1f7>
  800627:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80062a:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80062d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800630:	01 c7                	add    %eax,%edi
  800632:	29 cf                	sub    %ecx,%edi
  800634:	eb 13                	jmp    800649 <vprintfmt+0x251>
  800636:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800639:	eb ef                	jmp    80062a <vprintfmt+0x232>
  80063b:	83 ec 08             	sub    $0x8,%esp
  80063e:	56                   	push   %esi
  80063f:	6a 20                	push   $0x20
  800641:	ff d3                	call   *%ebx
  800643:	83 ef 01             	sub    $0x1,%edi
  800646:	83 c4 10             	add    $0x10,%esp
  800649:	85 ff                	test   %edi,%edi
  80064b:	7f ee                	jg     80063b <vprintfmt+0x243>
  80064d:	eb 6b                	jmp    8006ba <vprintfmt+0x2c2>
  80064f:	89 ca                	mov    %ecx,%edx
  800651:	8d 45 14             	lea    0x14(%ebp),%eax
  800654:	e8 39 fd ff ff       	call   800392 <getint>
  800659:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80065c:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80065f:	85 d2                	test   %edx,%edx
  800661:	78 0b                	js     80066e <vprintfmt+0x276>
  800663:	89 d1                	mov    %edx,%ecx
  800665:	89 c2                	mov    %eax,%edx
  800667:	bf 0a 00 00 00       	mov    $0xa,%edi
  80066c:	eb 32                	jmp    8006a0 <vprintfmt+0x2a8>
  80066e:	83 ec 08             	sub    $0x8,%esp
  800671:	56                   	push   %esi
  800672:	6a 2d                	push   $0x2d
  800674:	ff d3                	call   *%ebx
  800676:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800679:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80067c:	f7 da                	neg    %edx
  80067e:	83 d1 00             	adc    $0x0,%ecx
  800681:	f7 d9                	neg    %ecx
  800683:	83 c4 10             	add    $0x10,%esp
  800686:	bf 0a 00 00 00       	mov    $0xa,%edi
  80068b:	eb 13                	jmp    8006a0 <vprintfmt+0x2a8>
  80068d:	89 ca                	mov    %ecx,%edx
  80068f:	8d 45 14             	lea    0x14(%ebp),%eax
  800692:	e8 c7 fc ff ff       	call   80035e <getuint>
  800697:	89 d1                	mov    %edx,%ecx
  800699:	89 c2                	mov    %eax,%edx
  80069b:	bf 0a 00 00 00       	mov    $0xa,%edi
  8006a0:	83 ec 0c             	sub    $0xc,%esp
  8006a3:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8006a7:	50                   	push   %eax
  8006a8:	ff 75 e0             	push   -0x20(%ebp)
  8006ab:	57                   	push   %edi
  8006ac:	51                   	push   %ecx
  8006ad:	52                   	push   %edx
  8006ae:	89 f2                	mov    %esi,%edx
  8006b0:	89 d8                	mov    %ebx,%eax
  8006b2:	e8 fe fb ff ff       	call   8002b5 <printnum>
  8006b7:	83 c4 20             	add    $0x20,%esp
  8006ba:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8006bd:	e9 54 fd ff ff       	jmp    800416 <vprintfmt+0x1e>
  8006c2:	89 ca                	mov    %ecx,%edx
  8006c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8006c7:	e8 92 fc ff ff       	call   80035e <getuint>
  8006cc:	89 d1                	mov    %edx,%ecx
  8006ce:	89 c2                	mov    %eax,%edx
  8006d0:	bf 08 00 00 00       	mov    $0x8,%edi
  8006d5:	eb c9                	jmp    8006a0 <vprintfmt+0x2a8>
  8006d7:	83 ec 08             	sub    $0x8,%esp
  8006da:	56                   	push   %esi
  8006db:	6a 30                	push   $0x30
  8006dd:	ff d3                	call   *%ebx
  8006df:	83 c4 08             	add    $0x8,%esp
  8006e2:	56                   	push   %esi
  8006e3:	6a 78                	push   $0x78
  8006e5:	ff d3                	call   *%ebx
  8006e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ea:	8d 50 04             	lea    0x4(%eax),%edx
  8006ed:	89 55 14             	mov    %edx,0x14(%ebp)
  8006f0:	8b 10                	mov    (%eax),%edx
  8006f2:	b9 00 00 00 00       	mov    $0x0,%ecx
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	bf 10 00 00 00       	mov    $0x10,%edi
  8006ff:	eb 9f                	jmp    8006a0 <vprintfmt+0x2a8>
  800701:	89 ca                	mov    %ecx,%edx
  800703:	8d 45 14             	lea    0x14(%ebp),%eax
  800706:	e8 53 fc ff ff       	call   80035e <getuint>
  80070b:	89 d1                	mov    %edx,%ecx
  80070d:	89 c2                	mov    %eax,%edx
  80070f:	bf 10 00 00 00       	mov    $0x10,%edi
  800714:	eb 8a                	jmp    8006a0 <vprintfmt+0x2a8>
  800716:	83 ec 08             	sub    $0x8,%esp
  800719:	56                   	push   %esi
  80071a:	6a 25                	push   $0x25
  80071c:	ff d3                	call   *%ebx
  80071e:	83 c4 10             	add    $0x10,%esp
  800721:	eb 97                	jmp    8006ba <vprintfmt+0x2c2>
  800723:	83 ec 08             	sub    $0x8,%esp
  800726:	56                   	push   %esi
  800727:	6a 25                	push   $0x25
  800729:	ff d3                	call   *%ebx
  80072b:	83 c4 10             	add    $0x10,%esp
  80072e:	89 f8                	mov    %edi,%eax
  800730:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800734:	74 05                	je     80073b <vprintfmt+0x343>
  800736:	83 e8 01             	sub    $0x1,%eax
  800739:	eb f5                	jmp    800730 <vprintfmt+0x338>
  80073b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80073e:	e9 77 ff ff ff       	jmp    8006ba <vprintfmt+0x2c2>

00800743 <vsnprintf>:
  800743:	55                   	push   %ebp
  800744:	89 e5                	mov    %esp,%ebp
  800746:	83 ec 18             	sub    $0x18,%esp
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800752:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800756:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800759:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800760:	85 c0                	test   %eax,%eax
  800762:	74 26                	je     80078a <vsnprintf+0x47>
  800764:	85 d2                	test   %edx,%edx
  800766:	7e 22                	jle    80078a <vsnprintf+0x47>
  800768:	ff 75 14             	push   0x14(%ebp)
  80076b:	ff 75 10             	push   0x10(%ebp)
  80076e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800771:	50                   	push   %eax
  800772:	68 be 03 80 00       	push   $0x8003be
  800777:	e8 7c fc ff ff       	call   8003f8 <vprintfmt>
  80077c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80077f:	c6 00 00             	movb   $0x0,(%eax)
  800782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800785:	83 c4 10             	add    $0x10,%esp
  800788:	c9                   	leave
  800789:	c3                   	ret
  80078a:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80078f:	eb f7                	jmp    800788 <vsnprintf+0x45>

00800791 <snprintf>:
  800791:	55                   	push   %ebp
  800792:	89 e5                	mov    %esp,%ebp
  800794:	83 ec 08             	sub    $0x8,%esp
  800797:	8d 45 14             	lea    0x14(%ebp),%eax
  80079a:	50                   	push   %eax
  80079b:	ff 75 10             	push   0x10(%ebp)
  80079e:	ff 75 0c             	push   0xc(%ebp)
  8007a1:	ff 75 08             	push   0x8(%ebp)
  8007a4:	e8 9a ff ff ff       	call   800743 <vsnprintf>
  8007a9:	c9                   	leave
  8007aa:	c3                   	ret

008007ab <strlen>:
  8007ab:	55                   	push   %ebp
  8007ac:	89 e5                	mov    %esp,%ebp
  8007ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8007b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8007b6:	eb 03                	jmp    8007bb <strlen+0x10>
  8007b8:	83 c0 01             	add    $0x1,%eax
  8007bb:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8007bf:	75 f7                	jne    8007b8 <strlen+0xd>
  8007c1:	5d                   	pop    %ebp
  8007c2:	c3                   	ret

008007c3 <strnlen>:
  8007c3:	55                   	push   %ebp
  8007c4:	89 e5                	mov    %esp,%ebp
  8007c6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8007d1:	eb 03                	jmp    8007d6 <strnlen+0x13>
  8007d3:	83 c0 01             	add    $0x1,%eax
  8007d6:	39 d0                	cmp    %edx,%eax
  8007d8:	74 08                	je     8007e2 <strnlen+0x1f>
  8007da:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8007de:	75 f3                	jne    8007d3 <strnlen+0x10>
  8007e0:	89 c2                	mov    %eax,%edx
  8007e2:	89 d0                	mov    %edx,%eax
  8007e4:	5d                   	pop    %ebp
  8007e5:	c3                   	ret

008007e6 <strcpy>:
  8007e6:	55                   	push   %ebp
  8007e7:	89 e5                	mov    %esp,%ebp
  8007e9:	53                   	push   %ebx
  8007ea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007ed:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8007f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8007f5:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8007f9:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8007fc:	83 c0 01             	add    $0x1,%eax
  8007ff:	84 d2                	test   %dl,%dl
  800801:	75 f2                	jne    8007f5 <strcpy+0xf>
  800803:	89 c8                	mov    %ecx,%eax
  800805:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800808:	c9                   	leave
  800809:	c3                   	ret

0080080a <strcat>:
  80080a:	55                   	push   %ebp
  80080b:	89 e5                	mov    %esp,%ebp
  80080d:	53                   	push   %ebx
  80080e:	83 ec 10             	sub    $0x10,%esp
  800811:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800814:	53                   	push   %ebx
  800815:	e8 91 ff ff ff       	call   8007ab <strlen>
  80081a:	83 c4 08             	add    $0x8,%esp
  80081d:	ff 75 0c             	push   0xc(%ebp)
  800820:	01 d8                	add    %ebx,%eax
  800822:	50                   	push   %eax
  800823:	e8 be ff ff ff       	call   8007e6 <strcpy>
  800828:	89 d8                	mov    %ebx,%eax
  80082a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80082d:	c9                   	leave
  80082e:	c3                   	ret

0080082f <strncpy>:
  80082f:	55                   	push   %ebp
  800830:	89 e5                	mov    %esp,%ebp
  800832:	56                   	push   %esi
  800833:	53                   	push   %ebx
  800834:	8b 75 08             	mov    0x8(%ebp),%esi
  800837:	8b 55 0c             	mov    0xc(%ebp),%edx
  80083a:	89 f3                	mov    %esi,%ebx
  80083c:	03 5d 10             	add    0x10(%ebp),%ebx
  80083f:	89 f0                	mov    %esi,%eax
  800841:	eb 0f                	jmp    800852 <strncpy+0x23>
  800843:	83 c0 01             	add    $0x1,%eax
  800846:	0f b6 0a             	movzbl (%edx),%ecx
  800849:	88 48 ff             	mov    %cl,-0x1(%eax)
  80084c:	80 f9 01             	cmp    $0x1,%cl
  80084f:	83 da ff             	sbb    $0xffffffff,%edx
  800852:	39 d8                	cmp    %ebx,%eax
  800854:	75 ed                	jne    800843 <strncpy+0x14>
  800856:	89 f0                	mov    %esi,%eax
  800858:	5b                   	pop    %ebx
  800859:	5e                   	pop    %esi
  80085a:	5d                   	pop    %ebp
  80085b:	c3                   	ret

0080085c <strlcpy>:
  80085c:	55                   	push   %ebp
  80085d:	89 e5                	mov    %esp,%ebp
  80085f:	56                   	push   %esi
  800860:	53                   	push   %ebx
  800861:	8b 75 08             	mov    0x8(%ebp),%esi
  800864:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800867:	8b 55 10             	mov    0x10(%ebp),%edx
  80086a:	89 f0                	mov    %esi,%eax
  80086c:	85 d2                	test   %edx,%edx
  80086e:	74 21                	je     800891 <strlcpy+0x35>
  800870:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800874:	89 f2                	mov    %esi,%edx
  800876:	eb 09                	jmp    800881 <strlcpy+0x25>
  800878:	83 c1 01             	add    $0x1,%ecx
  80087b:	83 c2 01             	add    $0x1,%edx
  80087e:	88 5a ff             	mov    %bl,-0x1(%edx)
  800881:	39 c2                	cmp    %eax,%edx
  800883:	74 09                	je     80088e <strlcpy+0x32>
  800885:	0f b6 19             	movzbl (%ecx),%ebx
  800888:	84 db                	test   %bl,%bl
  80088a:	75 ec                	jne    800878 <strlcpy+0x1c>
  80088c:	89 d0                	mov    %edx,%eax
  80088e:	c6 00 00             	movb   $0x0,(%eax)
  800891:	29 f0                	sub    %esi,%eax
  800893:	5b                   	pop    %ebx
  800894:	5e                   	pop    %esi
  800895:	5d                   	pop    %ebp
  800896:	c3                   	ret

00800897 <strcmp>:
  800897:	55                   	push   %ebp
  800898:	89 e5                	mov    %esp,%ebp
  80089a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80089d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008a0:	eb 06                	jmp    8008a8 <strcmp+0x11>
  8008a2:	83 c1 01             	add    $0x1,%ecx
  8008a5:	83 c2 01             	add    $0x1,%edx
  8008a8:	0f b6 01             	movzbl (%ecx),%eax
  8008ab:	84 c0                	test   %al,%al
  8008ad:	74 04                	je     8008b3 <strcmp+0x1c>
  8008af:	3a 02                	cmp    (%edx),%al
  8008b1:	74 ef                	je     8008a2 <strcmp+0xb>
  8008b3:	0f b6 c0             	movzbl %al,%eax
  8008b6:	0f b6 12             	movzbl (%edx),%edx
  8008b9:	29 d0                	sub    %edx,%eax
  8008bb:	5d                   	pop    %ebp
  8008bc:	c3                   	ret

008008bd <strncmp>:
  8008bd:	55                   	push   %ebp
  8008be:	89 e5                	mov    %esp,%ebp
  8008c0:	53                   	push   %ebx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008c7:	8b 55 10             	mov    0x10(%ebp),%edx
  8008ca:	eb 09                	jmp    8008d5 <strncmp+0x18>
  8008cc:	83 ea 01             	sub    $0x1,%edx
  8008cf:	83 c0 01             	add    $0x1,%eax
  8008d2:	83 c1 01             	add    $0x1,%ecx
  8008d5:	85 d2                	test   %edx,%edx
  8008d7:	74 18                	je     8008f1 <strncmp+0x34>
  8008d9:	0f b6 18             	movzbl (%eax),%ebx
  8008dc:	84 db                	test   %bl,%bl
  8008de:	74 04                	je     8008e4 <strncmp+0x27>
  8008e0:	3a 19                	cmp    (%ecx),%bl
  8008e2:	74 e8                	je     8008cc <strncmp+0xf>
  8008e4:	0f b6 00             	movzbl (%eax),%eax
  8008e7:	0f b6 11             	movzbl (%ecx),%edx
  8008ea:	29 d0                	sub    %edx,%eax
  8008ec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008ef:	c9                   	leave
  8008f0:	c3                   	ret
  8008f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8008f6:	eb f4                	jmp    8008ec <strncmp+0x2f>

008008f8 <strchr>:
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800902:	eb 03                	jmp    800907 <strchr+0xf>
  800904:	83 c0 01             	add    $0x1,%eax
  800907:	0f b6 10             	movzbl (%eax),%edx
  80090a:	84 d2                	test   %dl,%dl
  80090c:	74 06                	je     800914 <strchr+0x1c>
  80090e:	38 ca                	cmp    %cl,%dl
  800910:	75 f2                	jne    800904 <strchr+0xc>
  800912:	eb 05                	jmp    800919 <strchr+0x21>
  800914:	b8 00 00 00 00       	mov    $0x0,%eax
  800919:	5d                   	pop    %ebp
  80091a:	c3                   	ret

0080091b <strfind>:
  80091b:	55                   	push   %ebp
  80091c:	89 e5                	mov    %esp,%ebp
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800925:	0f b6 10             	movzbl (%eax),%edx
  800928:	38 ca                	cmp    %cl,%dl
  80092a:	74 09                	je     800935 <strfind+0x1a>
  80092c:	84 d2                	test   %dl,%dl
  80092e:	74 05                	je     800935 <strfind+0x1a>
  800930:	83 c0 01             	add    $0x1,%eax
  800933:	eb f0                	jmp    800925 <strfind+0xa>
  800935:	5d                   	pop    %ebp
  800936:	c3                   	ret

00800937 <memset>:
  800937:	55                   	push   %ebp
  800938:	89 e5                	mov    %esp,%ebp
  80093a:	57                   	push   %edi
  80093b:	8b 55 08             	mov    0x8(%ebp),%edx
  80093e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800941:	85 c9                	test   %ecx,%ecx
  800943:	74 24                	je     800969 <memset+0x32>
  800945:	89 d0                	mov    %edx,%eax
  800947:	09 c8                	or     %ecx,%eax
  800949:	a8 03                	test   $0x3,%al
  80094b:	75 14                	jne    800961 <memset+0x2a>
  80094d:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800951:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800957:	c1 e9 02             	shr    $0x2,%ecx
  80095a:	89 d7                	mov    %edx,%edi
  80095c:	fc                   	cld
  80095d:	f3 ab                	rep stos %eax,%es:(%edi)
  80095f:	eb 08                	jmp    800969 <memset+0x32>
  800961:	89 d7                	mov    %edx,%edi
  800963:	8b 45 0c             	mov    0xc(%ebp),%eax
  800966:	fc                   	cld
  800967:	f3 aa                	rep stos %al,%es:(%edi)
  800969:	89 d0                	mov    %edx,%eax
  80096b:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80096e:	c9                   	leave
  80096f:	c3                   	ret

00800970 <memmove>:
  800970:	55                   	push   %ebp
  800971:	89 e5                	mov    %esp,%ebp
  800973:	57                   	push   %edi
  800974:	56                   	push   %esi
  800975:	8b 45 08             	mov    0x8(%ebp),%eax
  800978:	8b 75 0c             	mov    0xc(%ebp),%esi
  80097b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80097e:	39 c6                	cmp    %eax,%esi
  800980:	73 32                	jae    8009b4 <memmove+0x44>
  800982:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800985:	39 d0                	cmp    %edx,%eax
  800987:	73 2b                	jae    8009b4 <memmove+0x44>
  800989:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80098c:	89 fe                	mov    %edi,%esi
  80098e:	09 ce                	or     %ecx,%esi
  800990:	09 d6                	or     %edx,%esi
  800992:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800998:	75 0e                	jne    8009a8 <memmove+0x38>
  80099a:	83 ef 04             	sub    $0x4,%edi
  80099d:	8d 72 fc             	lea    -0x4(%edx),%esi
  8009a0:	c1 e9 02             	shr    $0x2,%ecx
  8009a3:	fd                   	std
  8009a4:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8009a6:	eb 09                	jmp    8009b1 <memmove+0x41>
  8009a8:	83 ef 01             	sub    $0x1,%edi
  8009ab:	8d 72 ff             	lea    -0x1(%edx),%esi
  8009ae:	fd                   	std
  8009af:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8009b1:	fc                   	cld
  8009b2:	eb 1a                	jmp    8009ce <memmove+0x5e>
  8009b4:	89 c2                	mov    %eax,%edx
  8009b6:	09 ca                	or     %ecx,%edx
  8009b8:	09 f2                	or     %esi,%edx
  8009ba:	f6 c2 03             	test   $0x3,%dl
  8009bd:	75 0a                	jne    8009c9 <memmove+0x59>
  8009bf:	c1 e9 02             	shr    $0x2,%ecx
  8009c2:	89 c7                	mov    %eax,%edi
  8009c4:	fc                   	cld
  8009c5:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8009c7:	eb 05                	jmp    8009ce <memmove+0x5e>
  8009c9:	89 c7                	mov    %eax,%edi
  8009cb:	fc                   	cld
  8009cc:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8009ce:	5e                   	pop    %esi
  8009cf:	5f                   	pop    %edi
  8009d0:	5d                   	pop    %ebp
  8009d1:	c3                   	ret

008009d2 <memcpy>:
  8009d2:	55                   	push   %ebp
  8009d3:	89 e5                	mov    %esp,%ebp
  8009d5:	83 ec 0c             	sub    $0xc,%esp
  8009d8:	ff 75 10             	push   0x10(%ebp)
  8009db:	ff 75 0c             	push   0xc(%ebp)
  8009de:	ff 75 08             	push   0x8(%ebp)
  8009e1:	e8 8a ff ff ff       	call   800970 <memmove>
  8009e6:	c9                   	leave
  8009e7:	c3                   	ret

008009e8 <memcmp>:
  8009e8:	55                   	push   %ebp
  8009e9:	89 e5                	mov    %esp,%ebp
  8009eb:	56                   	push   %esi
  8009ec:	53                   	push   %ebx
  8009ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009f3:	89 c6                	mov    %eax,%esi
  8009f5:	03 75 10             	add    0x10(%ebp),%esi
  8009f8:	eb 06                	jmp    800a00 <memcmp+0x18>
  8009fa:	83 c0 01             	add    $0x1,%eax
  8009fd:	83 c2 01             	add    $0x1,%edx
  800a00:	39 f0                	cmp    %esi,%eax
  800a02:	74 14                	je     800a18 <memcmp+0x30>
  800a04:	0f b6 08             	movzbl (%eax),%ecx
  800a07:	0f b6 1a             	movzbl (%edx),%ebx
  800a0a:	38 d9                	cmp    %bl,%cl
  800a0c:	74 ec                	je     8009fa <memcmp+0x12>
  800a0e:	0f b6 c1             	movzbl %cl,%eax
  800a11:	0f b6 db             	movzbl %bl,%ebx
  800a14:	29 d8                	sub    %ebx,%eax
  800a16:	eb 05                	jmp    800a1d <memcmp+0x35>
  800a18:	b8 00 00 00 00       	mov    $0x0,%eax
  800a1d:	5b                   	pop    %ebx
  800a1e:	5e                   	pop    %esi
  800a1f:	5d                   	pop    %ebp
  800a20:	c3                   	ret

00800a21 <memfind>:
  800a21:	55                   	push   %ebp
  800a22:	89 e5                	mov    %esp,%ebp
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a2a:	89 c2                	mov    %eax,%edx
  800a2c:	03 55 10             	add    0x10(%ebp),%edx
  800a2f:	eb 03                	jmp    800a34 <memfind+0x13>
  800a31:	83 c0 01             	add    $0x1,%eax
  800a34:	39 d0                	cmp    %edx,%eax
  800a36:	73 04                	jae    800a3c <memfind+0x1b>
  800a38:	38 08                	cmp    %cl,(%eax)
  800a3a:	75 f5                	jne    800a31 <memfind+0x10>
  800a3c:	5d                   	pop    %ebp
  800a3d:	c3                   	ret

00800a3e <strtol>:
  800a3e:	55                   	push   %ebp
  800a3f:	89 e5                	mov    %esp,%ebp
  800a41:	57                   	push   %edi
  800a42:	56                   	push   %esi
  800a43:	53                   	push   %ebx
  800a44:	8b 55 08             	mov    0x8(%ebp),%edx
  800a47:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800a4a:	eb 03                	jmp    800a4f <strtol+0x11>
  800a4c:	83 c2 01             	add    $0x1,%edx
  800a4f:	0f b6 02             	movzbl (%edx),%eax
  800a52:	3c 20                	cmp    $0x20,%al
  800a54:	74 f6                	je     800a4c <strtol+0xe>
  800a56:	3c 09                	cmp    $0x9,%al
  800a58:	74 f2                	je     800a4c <strtol+0xe>
  800a5a:	3c 2b                	cmp    $0x2b,%al
  800a5c:	74 2a                	je     800a88 <strtol+0x4a>
  800a5e:	bf 00 00 00 00       	mov    $0x0,%edi
  800a63:	3c 2d                	cmp    $0x2d,%al
  800a65:	74 2b                	je     800a92 <strtol+0x54>
  800a67:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800a6d:	75 0f                	jne    800a7e <strtol+0x40>
  800a6f:	80 3a 30             	cmpb   $0x30,(%edx)
  800a72:	74 28                	je     800a9c <strtol+0x5e>
  800a74:	85 db                	test   %ebx,%ebx
  800a76:	b8 0a 00 00 00       	mov    $0xa,%eax
  800a7b:	0f 44 d8             	cmove  %eax,%ebx
  800a7e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a83:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800a86:	eb 46                	jmp    800ace <strtol+0x90>
  800a88:	83 c2 01             	add    $0x1,%edx
  800a8b:	bf 00 00 00 00       	mov    $0x0,%edi
  800a90:	eb d5                	jmp    800a67 <strtol+0x29>
  800a92:	83 c2 01             	add    $0x1,%edx
  800a95:	bf 01 00 00 00       	mov    $0x1,%edi
  800a9a:	eb cb                	jmp    800a67 <strtol+0x29>
  800a9c:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800aa0:	74 0e                	je     800ab0 <strtol+0x72>
  800aa2:	85 db                	test   %ebx,%ebx
  800aa4:	75 d8                	jne    800a7e <strtol+0x40>
  800aa6:	83 c2 01             	add    $0x1,%edx
  800aa9:	bb 08 00 00 00       	mov    $0x8,%ebx
  800aae:	eb ce                	jmp    800a7e <strtol+0x40>
  800ab0:	83 c2 02             	add    $0x2,%edx
  800ab3:	bb 10 00 00 00       	mov    $0x10,%ebx
  800ab8:	eb c4                	jmp    800a7e <strtol+0x40>
  800aba:	0f be c0             	movsbl %al,%eax
  800abd:	83 e8 30             	sub    $0x30,%eax
  800ac0:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ac3:	7d 3a                	jge    800aff <strtol+0xc1>
  800ac5:	83 c2 01             	add    $0x1,%edx
  800ac8:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800acc:	01 c1                	add    %eax,%ecx
  800ace:	0f b6 02             	movzbl (%edx),%eax
  800ad1:	8d 70 d0             	lea    -0x30(%eax),%esi
  800ad4:	89 f3                	mov    %esi,%ebx
  800ad6:	80 fb 09             	cmp    $0x9,%bl
  800ad9:	76 df                	jbe    800aba <strtol+0x7c>
  800adb:	8d 70 9f             	lea    -0x61(%eax),%esi
  800ade:	89 f3                	mov    %esi,%ebx
  800ae0:	80 fb 19             	cmp    $0x19,%bl
  800ae3:	77 08                	ja     800aed <strtol+0xaf>
  800ae5:	0f be c0             	movsbl %al,%eax
  800ae8:	83 e8 57             	sub    $0x57,%eax
  800aeb:	eb d3                	jmp    800ac0 <strtol+0x82>
  800aed:	8d 70 bf             	lea    -0x41(%eax),%esi
  800af0:	89 f3                	mov    %esi,%ebx
  800af2:	80 fb 19             	cmp    $0x19,%bl
  800af5:	77 08                	ja     800aff <strtol+0xc1>
  800af7:	0f be c0             	movsbl %al,%eax
  800afa:	83 e8 37             	sub    $0x37,%eax
  800afd:	eb c1                	jmp    800ac0 <strtol+0x82>
  800aff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b03:	74 05                	je     800b0a <strtol+0xcc>
  800b05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b08:	89 10                	mov    %edx,(%eax)
  800b0a:	89 c8                	mov    %ecx,%eax
  800b0c:	f7 d8                	neg    %eax
  800b0e:	85 ff                	test   %edi,%edi
  800b10:	0f 45 c8             	cmovne %eax,%ecx
  800b13:	89 c8                	mov    %ecx,%eax
  800b15:	5b                   	pop    %ebx
  800b16:	5e                   	pop    %esi
  800b17:	5f                   	pop    %edi
  800b18:	5d                   	pop    %ebp
  800b19:	c3                   	ret

00800b1a <syscall>:
  800b1a:	55                   	push   %ebp
  800b1b:	89 e5                	mov    %esp,%ebp
  800b1d:	57                   	push   %edi
  800b1e:	56                   	push   %esi
  800b1f:	53                   	push   %ebx
  800b20:	83 ec 1c             	sub    $0x1c,%esp
  800b23:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800b26:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800b29:	89 ca                	mov    %ecx,%edx
  800b2b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b2e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800b31:	8b 7d 10             	mov    0x10(%ebp),%edi
  800b34:	8b 75 14             	mov    0x14(%ebp),%esi
  800b37:	cd 30                	int    $0x30
  800b39:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b3d:	74 04                	je     800b43 <syscall+0x29>
  800b3f:	85 c0                	test   %eax,%eax
  800b41:	7f 08                	jg     800b4b <syscall+0x31>
  800b43:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800b46:	5b                   	pop    %ebx
  800b47:	5e                   	pop    %esi
  800b48:	5f                   	pop    %edi
  800b49:	5d                   	pop    %ebp
  800b4a:	c3                   	ret
  800b4b:	83 ec 0c             	sub    $0xc,%esp
  800b4e:	50                   	push   %eax
  800b4f:	ff 75 e0             	push   -0x20(%ebp)
  800b52:	68 fd 16 80 00       	push   $0x8016fd
  800b57:	6a 1e                	push   $0x1e
  800b59:	68 1a 17 80 00       	push   $0x80171a
  800b5e:	e8 70 07 00 00       	call   8012d3 <_panic>

00800b63 <sys_cputs>:
  800b63:	55                   	push   %ebp
  800b64:	89 e5                	mov    %esp,%ebp
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	6a 00                	push   $0x0
  800b6b:	6a 00                	push   $0x0
  800b6d:	6a 00                	push   $0x0
  800b6f:	ff 75 0c             	push   0xc(%ebp)
  800b72:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b75:	ba 00 00 00 00       	mov    $0x0,%edx
  800b7a:	b8 00 00 00 00       	mov    $0x0,%eax
  800b7f:	e8 96 ff ff ff       	call   800b1a <syscall>
  800b84:	83 c4 10             	add    $0x10,%esp
  800b87:	c9                   	leave
  800b88:	c3                   	ret

00800b89 <sys_cgetc>:
  800b89:	55                   	push   %ebp
  800b8a:	89 e5                	mov    %esp,%ebp
  800b8c:	83 ec 08             	sub    $0x8,%esp
  800b8f:	6a 00                	push   $0x0
  800b91:	6a 00                	push   $0x0
  800b93:	6a 00                	push   $0x0
  800b95:	6a 00                	push   $0x0
  800b97:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b9c:	ba 00 00 00 00       	mov    $0x0,%edx
  800ba1:	b8 01 00 00 00       	mov    $0x1,%eax
  800ba6:	e8 6f ff ff ff       	call   800b1a <syscall>
  800bab:	c9                   	leave
  800bac:	c3                   	ret

00800bad <sys_env_destroy>:
  800bad:	55                   	push   %ebp
  800bae:	89 e5                	mov    %esp,%ebp
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	6a 00                	push   $0x0
  800bb5:	6a 00                	push   $0x0
  800bb7:	6a 00                	push   $0x0
  800bb9:	6a 00                	push   $0x0
  800bbb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bbe:	ba 01 00 00 00       	mov    $0x1,%edx
  800bc3:	b8 03 00 00 00       	mov    $0x3,%eax
  800bc8:	e8 4d ff ff ff       	call   800b1a <syscall>
  800bcd:	c9                   	leave
  800bce:	c3                   	ret

00800bcf <sys_getenvid>:
  800bcf:	55                   	push   %ebp
  800bd0:	89 e5                	mov    %esp,%ebp
  800bd2:	83 ec 08             	sub    $0x8,%esp
  800bd5:	6a 00                	push   $0x0
  800bd7:	6a 00                	push   $0x0
  800bd9:	6a 00                	push   $0x0
  800bdb:	6a 00                	push   $0x0
  800bdd:	b9 00 00 00 00       	mov    $0x0,%ecx
  800be2:	ba 00 00 00 00       	mov    $0x0,%edx
  800be7:	b8 02 00 00 00       	mov    $0x2,%eax
  800bec:	e8 29 ff ff ff       	call   800b1a <syscall>
  800bf1:	c9                   	leave
  800bf2:	c3                   	ret

00800bf3 <sys_yield>:
  800bf3:	55                   	push   %ebp
  800bf4:	89 e5                	mov    %esp,%ebp
  800bf6:	83 ec 08             	sub    $0x8,%esp
  800bf9:	6a 00                	push   $0x0
  800bfb:	6a 00                	push   $0x0
  800bfd:	6a 00                	push   $0x0
  800bff:	6a 00                	push   $0x0
  800c01:	b9 00 00 00 00       	mov    $0x0,%ecx
  800c06:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0b:	b8 0a 00 00 00       	mov    $0xa,%eax
  800c10:	e8 05 ff ff ff       	call   800b1a <syscall>
  800c15:	83 c4 10             	add    $0x10,%esp
  800c18:	c9                   	leave
  800c19:	c3                   	ret

00800c1a <sys_page_alloc>:
  800c1a:	55                   	push   %ebp
  800c1b:	89 e5                	mov    %esp,%ebp
  800c1d:	83 ec 08             	sub    $0x8,%esp
  800c20:	6a 00                	push   $0x0
  800c22:	6a 00                	push   $0x0
  800c24:	ff 75 10             	push   0x10(%ebp)
  800c27:	ff 75 0c             	push   0xc(%ebp)
  800c2a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c2d:	ba 01 00 00 00       	mov    $0x1,%edx
  800c32:	b8 04 00 00 00       	mov    $0x4,%eax
  800c37:	e8 de fe ff ff       	call   800b1a <syscall>
  800c3c:	c9                   	leave
  800c3d:	c3                   	ret

00800c3e <sys_page_map>:
  800c3e:	55                   	push   %ebp
  800c3f:	89 e5                	mov    %esp,%ebp
  800c41:	83 ec 08             	sub    $0x8,%esp
  800c44:	ff 75 18             	push   0x18(%ebp)
  800c47:	ff 75 14             	push   0x14(%ebp)
  800c4a:	ff 75 10             	push   0x10(%ebp)
  800c4d:	ff 75 0c             	push   0xc(%ebp)
  800c50:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c53:	ba 01 00 00 00       	mov    $0x1,%edx
  800c58:	b8 05 00 00 00       	mov    $0x5,%eax
  800c5d:	e8 b8 fe ff ff       	call   800b1a <syscall>
  800c62:	c9                   	leave
  800c63:	c3                   	ret

00800c64 <sys_page_unmap>:
  800c64:	55                   	push   %ebp
  800c65:	89 e5                	mov    %esp,%ebp
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	6a 00                	push   $0x0
  800c6c:	6a 00                	push   $0x0
  800c6e:	6a 00                	push   $0x0
  800c70:	ff 75 0c             	push   0xc(%ebp)
  800c73:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c76:	ba 01 00 00 00       	mov    $0x1,%edx
  800c7b:	b8 06 00 00 00       	mov    $0x6,%eax
  800c80:	e8 95 fe ff ff       	call   800b1a <syscall>
  800c85:	c9                   	leave
  800c86:	c3                   	ret

00800c87 <sys_env_set_status>:
  800c87:	55                   	push   %ebp
  800c88:	89 e5                	mov    %esp,%ebp
  800c8a:	83 ec 08             	sub    $0x8,%esp
  800c8d:	6a 00                	push   $0x0
  800c8f:	6a 00                	push   $0x0
  800c91:	6a 00                	push   $0x0
  800c93:	ff 75 0c             	push   0xc(%ebp)
  800c96:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c99:	ba 01 00 00 00       	mov    $0x1,%edx
  800c9e:	b8 08 00 00 00       	mov    $0x8,%eax
  800ca3:	e8 72 fe ff ff       	call   800b1a <syscall>
  800ca8:	c9                   	leave
  800ca9:	c3                   	ret

00800caa <sys_env_set_pgfault_upcall>:
  800caa:	55                   	push   %ebp
  800cab:	89 e5                	mov    %esp,%ebp
  800cad:	83 ec 08             	sub    $0x8,%esp
  800cb0:	6a 00                	push   $0x0
  800cb2:	6a 00                	push   $0x0
  800cb4:	6a 00                	push   $0x0
  800cb6:	ff 75 0c             	push   0xc(%ebp)
  800cb9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cbc:	ba 01 00 00 00       	mov    $0x1,%edx
  800cc1:	b8 09 00 00 00       	mov    $0x9,%eax
  800cc6:	e8 4f fe ff ff       	call   800b1a <syscall>
  800ccb:	c9                   	leave
  800ccc:	c3                   	ret

00800ccd <sys_ipc_try_send>:
  800ccd:	55                   	push   %ebp
  800cce:	89 e5                	mov    %esp,%ebp
  800cd0:	83 ec 08             	sub    $0x8,%esp
  800cd3:	6a 00                	push   $0x0
  800cd5:	ff 75 14             	push   0x14(%ebp)
  800cd8:	ff 75 10             	push   0x10(%ebp)
  800cdb:	ff 75 0c             	push   0xc(%ebp)
  800cde:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ce1:	ba 00 00 00 00       	mov    $0x0,%edx
  800ce6:	b8 0b 00 00 00       	mov    $0xb,%eax
  800ceb:	e8 2a fe ff ff       	call   800b1a <syscall>
  800cf0:	c9                   	leave
  800cf1:	c3                   	ret

00800cf2 <sys_ipc_recv>:
  800cf2:	55                   	push   %ebp
  800cf3:	89 e5                	mov    %esp,%ebp
  800cf5:	83 ec 08             	sub    $0x8,%esp
  800cf8:	6a 00                	push   $0x0
  800cfa:	6a 00                	push   $0x0
  800cfc:	6a 00                	push   $0x0
  800cfe:	6a 00                	push   $0x0
  800d00:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d03:	ba 01 00 00 00       	mov    $0x1,%edx
  800d08:	b8 0c 00 00 00       	mov    $0xc,%eax
  800d0d:	e8 08 fe ff ff       	call   800b1a <syscall>
  800d12:	c9                   	leave
  800d13:	c3                   	ret

00800d14 <sys_env_get_priority>:
  800d14:	55                   	push   %ebp
  800d15:	89 e5                	mov    %esp,%ebp
  800d17:	83 ec 08             	sub    $0x8,%esp
  800d1a:	6a 00                	push   $0x0
  800d1c:	6a 00                	push   $0x0
  800d1e:	6a 00                	push   $0x0
  800d20:	6a 00                	push   $0x0
  800d22:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d25:	ba 00 00 00 00       	mov    $0x0,%edx
  800d2a:	b8 0d 00 00 00       	mov    $0xd,%eax
  800d2f:	e8 e6 fd ff ff       	call   800b1a <syscall>
  800d34:	c9                   	leave
  800d35:	c3                   	ret

00800d36 <sys_env_set_priority>:
  800d36:	55                   	push   %ebp
  800d37:	89 e5                	mov    %esp,%ebp
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	6a 00                	push   $0x0
  800d3e:	6a 00                	push   $0x0
  800d40:	6a 00                	push   $0x0
  800d42:	ff 75 0c             	push   0xc(%ebp)
  800d45:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d48:	ba 00 00 00 00       	mov    $0x0,%edx
  800d4d:	b8 0e 00 00 00       	mov    $0xe,%eax
  800d52:	e8 c3 fd ff ff       	call   800b1a <syscall>
  800d57:	c9                   	leave
  800d58:	c3                   	ret

00800d59 <duppage>:
  800d59:	55                   	push   %ebp
  800d5a:	89 e5                	mov    %esp,%ebp
  800d5c:	56                   	push   %esi
  800d5d:	53                   	push   %ebx
  800d5e:	89 c1                	mov    %eax,%ecx
  800d60:	89 d6                	mov    %edx,%esi
  800d62:	c1 e6 0c             	shl    $0xc,%esi
  800d65:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800d6c:	89 d0                	mov    %edx,%eax
  800d6e:	f7 d0                	not    %eax
  800d70:	a8 05                	test   $0x5,%al
  800d72:	75 5a                	jne    800dce <duppage+0x75>
  800d74:	89 d0                	mov    %edx,%eax
  800d76:	83 e0 18             	and    $0x18,%eax
  800d79:	83 f8 01             	cmp    $0x1,%eax
  800d7c:	19 c0                	sbb    %eax,%eax
  800d7e:	83 e0 e8             	and    $0xffffffe8,%eax
  800d81:	83 c0 1d             	add    $0x1d,%eax
  800d84:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800d8a:	74 68                	je     800df4 <duppage+0x9b>
  800d8c:	80 cc 08             	or     $0x8,%ah
  800d8f:	89 c3                	mov    %eax,%ebx
  800d91:	83 ec 0c             	sub    $0xc,%esp
  800d94:	53                   	push   %ebx
  800d95:	56                   	push   %esi
  800d96:	51                   	push   %ecx
  800d97:	56                   	push   %esi
  800d98:	6a 00                	push   $0x0
  800d9a:	e8 9f fe ff ff       	call   800c3e <sys_page_map>
  800d9f:	83 c4 20             	add    $0x20,%esp
  800da2:	85 c0                	test   %eax,%eax
  800da4:	78 3c                	js     800de2 <duppage+0x89>
  800da6:	83 ec 0c             	sub    $0xc,%esp
  800da9:	53                   	push   %ebx
  800daa:	56                   	push   %esi
  800dab:	6a 00                	push   $0x0
  800dad:	56                   	push   %esi
  800dae:	6a 00                	push   $0x0
  800db0:	e8 89 fe ff ff       	call   800c3e <sys_page_map>
  800db5:	83 c4 20             	add    $0x20,%esp
  800db8:	85 c0                	test   %eax,%eax
  800dba:	79 4d                	jns    800e09 <duppage+0xb0>
  800dbc:	50                   	push   %eax
  800dbd:	68 c8 18 80 00       	push   $0x8018c8
  800dc2:	6a 57                	push   $0x57
  800dc4:	68 28 17 80 00       	push   $0x801728
  800dc9:	e8 05 05 00 00       	call   8012d3 <_panic>
  800dce:	83 ec 04             	sub    $0x4,%esp
  800dd1:	68 6c 18 80 00       	push   $0x80186c
  800dd6:	6a 47                	push   $0x47
  800dd8:	68 28 17 80 00       	push   $0x801728
  800ddd:	e8 f1 04 00 00       	call   8012d3 <_panic>
  800de2:	50                   	push   %eax
  800de3:	68 9c 18 80 00       	push   $0x80189c
  800de8:	6a 53                	push   $0x53
  800dea:	68 28 17 80 00       	push   $0x801728
  800def:	e8 df 04 00 00       	call   8012d3 <_panic>
  800df4:	83 ec 0c             	sub    $0xc,%esp
  800df7:	50                   	push   %eax
  800df8:	56                   	push   %esi
  800df9:	51                   	push   %ecx
  800dfa:	56                   	push   %esi
  800dfb:	6a 00                	push   $0x0
  800dfd:	e8 3c fe ff ff       	call   800c3e <sys_page_map>
  800e02:	83 c4 20             	add    $0x20,%esp
  800e05:	85 c0                	test   %eax,%eax
  800e07:	78 0c                	js     800e15 <duppage+0xbc>
  800e09:	b8 00 00 00 00       	mov    $0x0,%eax
  800e0e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e11:	5b                   	pop    %ebx
  800e12:	5e                   	pop    %esi
  800e13:	5d                   	pop    %ebp
  800e14:	c3                   	ret
  800e15:	50                   	push   %eax
  800e16:	68 f0 18 80 00       	push   $0x8018f0
  800e1b:	6a 5b                	push   $0x5b
  800e1d:	68 28 17 80 00       	push   $0x801728
  800e22:	e8 ac 04 00 00       	call   8012d3 <_panic>

00800e27 <dup_or_share>:
  800e27:	55                   	push   %ebp
  800e28:	89 e5                	mov    %esp,%ebp
  800e2a:	57                   	push   %edi
  800e2b:	56                   	push   %esi
  800e2c:	53                   	push   %ebx
  800e2d:	83 ec 0c             	sub    $0xc,%esp
  800e30:	89 c7                	mov    %eax,%edi
  800e32:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800e39:	a8 01                	test   $0x1,%al
  800e3b:	74 33                	je     800e70 <dup_or_share+0x49>
  800e3d:	89 d6                	mov    %edx,%esi
  800e3f:	21 c1                	and    %eax,%ecx
  800e41:	89 cb                	mov    %ecx,%ebx
  800e43:	83 e3 02             	and    $0x2,%ebx
  800e46:	89 da                	mov    %ebx,%edx
  800e48:	83 ca 18             	or     $0x18,%edx
  800e4b:	a8 18                	test   $0x18,%al
  800e4d:	0f 45 da             	cmovne %edx,%ebx
  800e50:	c1 e6 0c             	shl    $0xc,%esi
  800e53:	83 e0 1a             	and    $0x1a,%eax
  800e56:	83 f8 02             	cmp    $0x2,%eax
  800e59:	74 32                	je     800e8d <dup_or_share+0x66>
  800e5b:	83 ec 0c             	sub    $0xc,%esp
  800e5e:	53                   	push   %ebx
  800e5f:	56                   	push   %esi
  800e60:	57                   	push   %edi
  800e61:	56                   	push   %esi
  800e62:	6a 00                	push   $0x0
  800e64:	e8 d5 fd ff ff       	call   800c3e <sys_page_map>
  800e69:	83 c4 20             	add    $0x20,%esp
  800e6c:	85 c0                	test   %eax,%eax
  800e6e:	78 08                	js     800e78 <dup_or_share+0x51>
  800e70:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800e73:	5b                   	pop    %ebx
  800e74:	5e                   	pop    %esi
  800e75:	5f                   	pop    %edi
  800e76:	5d                   	pop    %ebp
  800e77:	c3                   	ret
  800e78:	50                   	push   %eax
  800e79:	68 1c 19 80 00       	push   $0x80191c
  800e7e:	68 84 00 00 00       	push   $0x84
  800e83:	68 28 17 80 00       	push   $0x801728
  800e88:	e8 46 04 00 00       	call   8012d3 <_panic>
  800e8d:	83 ec 04             	sub    $0x4,%esp
  800e90:	53                   	push   %ebx
  800e91:	56                   	push   %esi
  800e92:	57                   	push   %edi
  800e93:	e8 82 fd ff ff       	call   800c1a <sys_page_alloc>
  800e98:	83 c4 10             	add    $0x10,%esp
  800e9b:	85 c0                	test   %eax,%eax
  800e9d:	78 57                	js     800ef6 <dup_or_share+0xcf>
  800e9f:	83 ec 0c             	sub    $0xc,%esp
  800ea2:	53                   	push   %ebx
  800ea3:	68 00 00 40 00       	push   $0x400000
  800ea8:	6a 00                	push   $0x0
  800eaa:	56                   	push   %esi
  800eab:	57                   	push   %edi
  800eac:	e8 8d fd ff ff       	call   800c3e <sys_page_map>
  800eb1:	83 c4 20             	add    $0x20,%esp
  800eb4:	85 c0                	test   %eax,%eax
  800eb6:	78 53                	js     800f0b <dup_or_share+0xe4>
  800eb8:	83 ec 04             	sub    $0x4,%esp
  800ebb:	68 00 10 00 00       	push   $0x1000
  800ec0:	56                   	push   %esi
  800ec1:	68 00 00 40 00       	push   $0x400000
  800ec6:	e8 a5 fa ff ff       	call   800970 <memmove>
  800ecb:	83 c4 08             	add    $0x8,%esp
  800ece:	68 00 00 40 00       	push   $0x400000
  800ed3:	6a 00                	push   $0x0
  800ed5:	e8 8a fd ff ff       	call   800c64 <sys_page_unmap>
  800eda:	83 c4 10             	add    $0x10,%esp
  800edd:	85 c0                	test   %eax,%eax
  800edf:	79 8f                	jns    800e70 <dup_or_share+0x49>
  800ee1:	50                   	push   %eax
  800ee2:	68 72 17 80 00       	push   $0x801772
  800ee7:	68 8d 00 00 00       	push   $0x8d
  800eec:	68 28 17 80 00       	push   $0x801728
  800ef1:	e8 dd 03 00 00       	call   8012d3 <_panic>
  800ef6:	50                   	push   %eax
  800ef7:	68 3c 19 80 00       	push   $0x80193c
  800efc:	68 88 00 00 00       	push   $0x88
  800f01:	68 28 17 80 00       	push   $0x801728
  800f06:	e8 c8 03 00 00       	call   8012d3 <_panic>
  800f0b:	50                   	push   %eax
  800f0c:	68 1c 19 80 00       	push   $0x80191c
  800f11:	68 8a 00 00 00       	push   $0x8a
  800f16:	68 28 17 80 00       	push   $0x801728
  800f1b:	e8 b3 03 00 00       	call   8012d3 <_panic>

00800f20 <pgfault>:
  800f20:	55                   	push   %ebp
  800f21:	89 e5                	mov    %esp,%ebp
  800f23:	53                   	push   %ebx
  800f24:	83 ec 08             	sub    $0x8,%esp
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8b 18                	mov    (%eax),%ebx
  800f2c:	89 d8                	mov    %ebx,%eax
  800f2e:	c1 e8 0c             	shr    $0xc,%eax
  800f31:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800f38:	6a 07                	push   $0x7
  800f3a:	68 00 f0 7f 00       	push   $0x7ff000
  800f3f:	6a 00                	push   $0x0
  800f41:	e8 d4 fc ff ff       	call   800c1a <sys_page_alloc>
  800f46:	83 c4 10             	add    $0x10,%esp
  800f49:	85 c0                	test   %eax,%eax
  800f4b:	78 51                	js     800f9e <pgfault+0x7e>
  800f4d:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800f53:	83 ec 04             	sub    $0x4,%esp
  800f56:	68 00 10 00 00       	push   $0x1000
  800f5b:	53                   	push   %ebx
  800f5c:	68 00 f0 7f 00       	push   $0x7ff000
  800f61:	e8 0a fa ff ff       	call   800970 <memmove>
  800f66:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800f6d:	53                   	push   %ebx
  800f6e:	6a 00                	push   $0x0
  800f70:	68 00 f0 7f 00       	push   $0x7ff000
  800f75:	6a 00                	push   $0x0
  800f77:	e8 c2 fc ff ff       	call   800c3e <sys_page_map>
  800f7c:	83 c4 20             	add    $0x20,%esp
  800f7f:	85 c0                	test   %eax,%eax
  800f81:	78 2d                	js     800fb0 <pgfault+0x90>
  800f83:	83 ec 08             	sub    $0x8,%esp
  800f86:	68 00 f0 7f 00       	push   $0x7ff000
  800f8b:	6a 00                	push   $0x0
  800f8d:	e8 d2 fc ff ff       	call   800c64 <sys_page_unmap>
  800f92:	83 c4 10             	add    $0x10,%esp
  800f95:	85 c0                	test   %eax,%eax
  800f97:	78 29                	js     800fc2 <pgfault+0xa2>
  800f99:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f9c:	c9                   	leave
  800f9d:	c3                   	ret
  800f9e:	50                   	push   %eax
  800f9f:	68 33 17 80 00       	push   $0x801733
  800fa4:	6a 27                	push   $0x27
  800fa6:	68 28 17 80 00       	push   $0x801728
  800fab:	e8 23 03 00 00       	call   8012d3 <_panic>
  800fb0:	50                   	push   %eax
  800fb1:	68 4f 17 80 00       	push   $0x80174f
  800fb6:	6a 2c                	push   $0x2c
  800fb8:	68 28 17 80 00       	push   $0x801728
  800fbd:	e8 11 03 00 00       	call   8012d3 <_panic>
  800fc2:	50                   	push   %eax
  800fc3:	68 69 17 80 00       	push   $0x801769
  800fc8:	6a 2f                	push   $0x2f
  800fca:	68 28 17 80 00       	push   $0x801728
  800fcf:	e8 ff 02 00 00       	call   8012d3 <_panic>

00800fd4 <fork_v0>:
  800fd4:	55                   	push   %ebp
  800fd5:	89 e5                	mov    %esp,%ebp
  800fd7:	56                   	push   %esi
  800fd8:	53                   	push   %ebx
  800fd9:	b8 07 00 00 00       	mov    $0x7,%eax
  800fde:	cd 30                	int    $0x30
  800fe0:	89 c6                	mov    %eax,%esi
  800fe2:	85 c0                	test   %eax,%eax
  800fe4:	78 20                	js     801006 <fork_v0+0x32>
  800fe6:	bb 00 00 00 00       	mov    $0x0,%ebx
  800feb:	75 39                	jne    801026 <fork_v0+0x52>
  800fed:	e8 dd fb ff ff       	call   800bcf <sys_getenvid>
  800ff2:	25 ff 03 00 00       	and    $0x3ff,%eax
  800ff7:	c1 e0 07             	shl    $0x7,%eax
  800ffa:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800fff:	a3 0c 20 80 00       	mov    %eax,0x80200c
  801004:	eb 54                	jmp    80105a <fork_v0+0x86>
  801006:	50                   	push   %eax
  801007:	68 85 17 80 00       	push   $0x801785
  80100c:	68 a2 00 00 00       	push   $0xa2
  801011:	68 28 17 80 00       	push   $0x801728
  801016:	e8 b8 02 00 00       	call   8012d3 <_panic>
  80101b:	83 c3 01             	add    $0x1,%ebx
  80101e:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801024:	74 22                	je     801048 <fork_v0+0x74>
  801026:	89 d8                	mov    %ebx,%eax
  801028:	c1 e8 0a             	shr    $0xa,%eax
  80102b:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801032:	f7 d0                	not    %eax
  801034:	a8 05                	test   $0x5,%al
  801036:	75 e3                	jne    80101b <fork_v0+0x47>
  801038:	b9 07 00 00 00       	mov    $0x7,%ecx
  80103d:	89 da                	mov    %ebx,%edx
  80103f:	89 f0                	mov    %esi,%eax
  801041:	e8 e1 fd ff ff       	call   800e27 <dup_or_share>
  801046:	eb d3                	jmp    80101b <fork_v0+0x47>
  801048:	83 ec 08             	sub    $0x8,%esp
  80104b:	6a 02                	push   $0x2
  80104d:	56                   	push   %esi
  80104e:	e8 34 fc ff ff       	call   800c87 <sys_env_set_status>
  801053:	83 c4 10             	add    $0x10,%esp
  801056:	85 c0                	test   %eax,%eax
  801058:	78 09                	js     801063 <fork_v0+0x8f>
  80105a:	89 f0                	mov    %esi,%eax
  80105c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80105f:	5b                   	pop    %ebx
  801060:	5e                   	pop    %esi
  801061:	5d                   	pop    %ebp
  801062:	c3                   	ret
  801063:	50                   	push   %eax
  801064:	68 95 17 80 00       	push   $0x801795
  801069:	68 b8 00 00 00       	push   $0xb8
  80106e:	68 28 17 80 00       	push   $0x801728
  801073:	e8 5b 02 00 00       	call   8012d3 <_panic>

00801078 <fork>:
  801078:	55                   	push   %ebp
  801079:	89 e5                	mov    %esp,%ebp
  80107b:	57                   	push   %edi
  80107c:	56                   	push   %esi
  80107d:	53                   	push   %ebx
  80107e:	83 ec 18             	sub    $0x18,%esp
  801081:	68 20 0f 80 00       	push   $0x800f20
  801086:	e8 8e 02 00 00       	call   801319 <set_pgfault_handler>
  80108b:	e8 3f fb ff ff       	call   800bcf <sys_getenvid>
  801090:	89 04 24             	mov    %eax,(%esp)
  801093:	e8 7c fc ff ff       	call   800d14 <sys_env_get_priority>
  801098:	89 c7                	mov    %eax,%edi
  80109a:	b8 07 00 00 00       	mov    $0x7,%eax
  80109f:	cd 30                	int    $0x30
  8010a1:	89 c6                	mov    %eax,%esi
  8010a3:	83 c4 10             	add    $0x10,%esp
  8010a6:	85 c0                	test   %eax,%eax
  8010a8:	78 35                	js     8010df <fork+0x67>
  8010aa:	bb 00 00 00 00       	mov    $0x0,%ebx
  8010af:	75 56                	jne    801107 <fork+0x8f>
  8010b1:	e8 19 fb ff ff       	call   800bcf <sys_getenvid>
  8010b6:	25 ff 03 00 00       	and    $0x3ff,%eax
  8010bb:	c1 e0 07             	shl    $0x7,%eax
  8010be:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8010c3:	a3 0c 20 80 00       	mov    %eax,0x80200c
  8010c8:	e8 02 fb ff ff       	call   800bcf <sys_getenvid>
  8010cd:	83 ec 08             	sub    $0x8,%esp
  8010d0:	57                   	push   %edi
  8010d1:	50                   	push   %eax
  8010d2:	e8 5f fc ff ff       	call   800d36 <sys_env_set_priority>
  8010d7:	83 c4 10             	add    $0x10,%esp
  8010da:	e9 94 00 00 00       	jmp    801173 <fork+0xfb>
  8010df:	50                   	push   %eax
  8010e0:	68 85 17 80 00       	push   $0x801785
  8010e5:	68 d5 00 00 00       	push   $0xd5
  8010ea:	68 28 17 80 00       	push   $0x801728
  8010ef:	e8 df 01 00 00       	call   8012d3 <_panic>
  8010f4:	83 c3 01             	add    $0x1,%ebx
  8010f7:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  8010fd:	74 32                	je     801131 <fork+0xb9>
  8010ff:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801105:	74 ed                	je     8010f4 <fork+0x7c>
  801107:	89 d8                	mov    %ebx,%eax
  801109:	c1 e8 0a             	shr    $0xa,%eax
  80110c:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801113:	f7 d0                	not    %eax
  801115:	a8 05                	test   $0x5,%al
  801117:	75 db                	jne    8010f4 <fork+0x7c>
  801119:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801120:	f7 d0                	not    %eax
  801122:	a8 05                	test   $0x5,%al
  801124:	75 ce                	jne    8010f4 <fork+0x7c>
  801126:	89 da                	mov    %ebx,%edx
  801128:	89 f0                	mov    %esi,%eax
  80112a:	e8 2a fc ff ff       	call   800d59 <duppage>
  80112f:	eb c3                	jmp    8010f4 <fork+0x7c>
  801131:	83 ec 04             	sub    $0x4,%esp
  801134:	6a 07                	push   $0x7
  801136:	68 00 f0 bf ee       	push   $0xeebff000
  80113b:	56                   	push   %esi
  80113c:	e8 d9 fa ff ff       	call   800c1a <sys_page_alloc>
  801141:	83 c4 10             	add    $0x10,%esp
  801144:	85 c0                	test   %eax,%eax
  801146:	78 35                	js     80117d <fork+0x105>
  801148:	a1 0c 20 80 00       	mov    0x80200c,%eax
  80114d:	8b 40 64             	mov    0x64(%eax),%eax
  801150:	83 ec 08             	sub    $0x8,%esp
  801153:	50                   	push   %eax
  801154:	56                   	push   %esi
  801155:	e8 50 fb ff ff       	call   800caa <sys_env_set_pgfault_upcall>
  80115a:	83 c4 10             	add    $0x10,%esp
  80115d:	85 c0                	test   %eax,%eax
  80115f:	78 31                	js     801192 <fork+0x11a>
  801161:	83 ec 08             	sub    $0x8,%esp
  801164:	6a 02                	push   $0x2
  801166:	56                   	push   %esi
  801167:	e8 1b fb ff ff       	call   800c87 <sys_env_set_status>
  80116c:	83 c4 10             	add    $0x10,%esp
  80116f:	85 c0                	test   %eax,%eax
  801171:	78 34                	js     8011a7 <fork+0x12f>
  801173:	89 f0                	mov    %esi,%eax
  801175:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801178:	5b                   	pop    %ebx
  801179:	5e                   	pop    %esi
  80117a:	5f                   	pop    %edi
  80117b:	5d                   	pop    %ebp
  80117c:	c3                   	ret
  80117d:	50                   	push   %eax
  80117e:	68 60 19 80 00       	push   $0x801960
  801183:	68 f3 00 00 00       	push   $0xf3
  801188:	68 28 17 80 00       	push   $0x801728
  80118d:	e8 41 01 00 00       	call   8012d3 <_panic>
  801192:	50                   	push   %eax
  801193:	68 8c 19 80 00       	push   $0x80198c
  801198:	68 f6 00 00 00       	push   $0xf6
  80119d:	68 28 17 80 00       	push   $0x801728
  8011a2:	e8 2c 01 00 00       	call   8012d3 <_panic>
  8011a7:	50                   	push   %eax
  8011a8:	68 95 17 80 00       	push   $0x801795
  8011ad:	68 f9 00 00 00       	push   $0xf9
  8011b2:	68 28 17 80 00       	push   $0x801728
  8011b7:	e8 17 01 00 00       	call   8012d3 <_panic>

008011bc <sfork>:
  8011bc:	55                   	push   %ebp
  8011bd:	89 e5                	mov    %esp,%ebp
  8011bf:	83 ec 0c             	sub    $0xc,%esp
  8011c2:	68 ac 17 80 00       	push   $0x8017ac
  8011c7:	68 02 01 00 00       	push   $0x102
  8011cc:	68 28 17 80 00       	push   $0x801728
  8011d1:	e8 fd 00 00 00       	call   8012d3 <_panic>

008011d6 <ipc_recv>:
  8011d6:	55                   	push   %ebp
  8011d7:	89 e5                	mov    %esp,%ebp
  8011d9:	56                   	push   %esi
  8011da:	53                   	push   %ebx
  8011db:	8b 75 08             	mov    0x8(%ebp),%esi
  8011de:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011e1:	83 ec 0c             	sub    $0xc,%esp
  8011e4:	ff 75 0c             	push   0xc(%ebp)
  8011e7:	e8 06 fb ff ff       	call   800cf2 <sys_ipc_recv>
  8011ec:	83 c4 10             	add    $0x10,%esp
  8011ef:	85 f6                	test   %esi,%esi
  8011f1:	74 14                	je     801207 <ipc_recv+0x31>
  8011f3:	ba 00 00 00 00       	mov    $0x0,%edx
  8011f8:	85 c0                	test   %eax,%eax
  8011fa:	75 09                	jne    801205 <ipc_recv+0x2f>
  8011fc:	8b 15 0c 20 80 00    	mov    0x80200c,%edx
  801202:	8b 52 74             	mov    0x74(%edx),%edx
  801205:	89 16                	mov    %edx,(%esi)
  801207:	85 db                	test   %ebx,%ebx
  801209:	74 25                	je     801230 <ipc_recv+0x5a>
  80120b:	85 c0                	test   %eax,%eax
  80120d:	74 0d                	je     80121c <ipc_recv+0x46>
  80120f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  801215:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801218:	5b                   	pop    %ebx
  801219:	5e                   	pop    %esi
  80121a:	5d                   	pop    %ebp
  80121b:	c3                   	ret
  80121c:	a1 0c 20 80 00       	mov    0x80200c,%eax
  801221:	8b 40 78             	mov    0x78(%eax),%eax
  801224:	89 03                	mov    %eax,(%ebx)
  801226:	a1 0c 20 80 00       	mov    0x80200c,%eax
  80122b:	8b 40 70             	mov    0x70(%eax),%eax
  80122e:	eb e5                	jmp    801215 <ipc_recv+0x3f>
  801230:	85 c0                	test   %eax,%eax
  801232:	75 e1                	jne    801215 <ipc_recv+0x3f>
  801234:	eb f0                	jmp    801226 <ipc_recv+0x50>

00801236 <ipc_send>:
  801236:	55                   	push   %ebp
  801237:	89 e5                	mov    %esp,%ebp
  801239:	57                   	push   %edi
  80123a:	56                   	push   %esi
  80123b:	53                   	push   %ebx
  80123c:	83 ec 0c             	sub    $0xc,%esp
  80123f:	8b 75 0c             	mov    0xc(%ebp),%esi
  801242:	8b 5d 10             	mov    0x10(%ebp),%ebx
  801245:	8b 7d 14             	mov    0x14(%ebp),%edi
  801248:	85 db                	test   %ebx,%ebx
  80124a:	b8 00 00 c0 ee       	mov    $0xeec00000,%eax
  80124f:	0f 44 d8             	cmove  %eax,%ebx
  801252:	57                   	push   %edi
  801253:	53                   	push   %ebx
  801254:	56                   	push   %esi
  801255:	ff 75 08             	push   0x8(%ebp)
  801258:	e8 70 fa ff ff       	call   800ccd <sys_ipc_try_send>
  80125d:	83 c4 10             	add    $0x10,%esp
  801260:	eb 13                	jmp    801275 <ipc_send+0x3f>
  801262:	e8 8c f9 ff ff       	call   800bf3 <sys_yield>
  801267:	57                   	push   %edi
  801268:	53                   	push   %ebx
  801269:	56                   	push   %esi
  80126a:	ff 75 08             	push   0x8(%ebp)
  80126d:	e8 5b fa ff ff       	call   800ccd <sys_ipc_try_send>
  801272:	83 c4 10             	add    $0x10,%esp
  801275:	83 f8 f9             	cmp    $0xfffffff9,%eax
  801278:	74 e8                	je     801262 <ipc_send+0x2c>
  80127a:	85 c0                	test   %eax,%eax
  80127c:	78 08                	js     801286 <ipc_send+0x50>
  80127e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801281:	5b                   	pop    %ebx
  801282:	5e                   	pop    %esi
  801283:	5f                   	pop    %edi
  801284:	5d                   	pop    %ebp
  801285:	c3                   	ret
  801286:	50                   	push   %eax
  801287:	68 c2 17 80 00       	push   $0x8017c2
  80128c:	6a 3b                	push   $0x3b
  80128e:	68 cf 17 80 00       	push   $0x8017cf
  801293:	e8 3b 00 00 00       	call   8012d3 <_panic>

00801298 <ipc_find_env>:
  801298:	55                   	push   %ebp
  801299:	89 e5                	mov    %esp,%ebp
  80129b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80129e:	b8 00 00 00 00       	mov    $0x0,%eax
  8012a3:	89 c2                	mov    %eax,%edx
  8012a5:	c1 e2 07             	shl    $0x7,%edx
  8012a8:	81 c2 00 00 c0 ee    	add    $0xeec00000,%edx
  8012ae:	8b 52 50             	mov    0x50(%edx),%edx
  8012b1:	39 ca                	cmp    %ecx,%edx
  8012b3:	74 11                	je     8012c6 <ipc_find_env+0x2e>
  8012b5:	83 c0 01             	add    $0x1,%eax
  8012b8:	3d 00 04 00 00       	cmp    $0x400,%eax
  8012bd:	75 e4                	jne    8012a3 <ipc_find_env+0xb>
  8012bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8012c4:	eb 0b                	jmp    8012d1 <ipc_find_env+0x39>
  8012c6:	c1 e0 07             	shl    $0x7,%eax
  8012c9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8012ce:	8b 40 48             	mov    0x48(%eax),%eax
  8012d1:	5d                   	pop    %ebp
  8012d2:	c3                   	ret

008012d3 <_panic>:
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
  8012d6:	56                   	push   %esi
  8012d7:	53                   	push   %ebx
  8012d8:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8012db:	8b 35 08 20 80 00    	mov    0x802008,%esi
  8012e1:	e8 e9 f8 ff ff       	call   800bcf <sys_getenvid>
  8012e6:	83 ec 0c             	sub    $0xc,%esp
  8012e9:	ff 75 0c             	push   0xc(%ebp)
  8012ec:	ff 75 08             	push   0x8(%ebp)
  8012ef:	56                   	push   %esi
  8012f0:	50                   	push   %eax
  8012f1:	68 c0 19 80 00       	push   $0x8019c0
  8012f6:	e8 a6 ef ff ff       	call   8002a1 <cprintf>
  8012fb:	83 c4 18             	add    $0x18,%esp
  8012fe:	53                   	push   %ebx
  8012ff:	ff 75 10             	push   0x10(%ebp)
  801302:	e8 49 ef ff ff       	call   800250 <vcprintf>
  801307:	c7 04 24 3a 16 80 00 	movl   $0x80163a,(%esp)
  80130e:	e8 8e ef ff ff       	call   8002a1 <cprintf>
  801313:	83 c4 10             	add    $0x10,%esp
  801316:	cc                   	int3
  801317:	eb fd                	jmp    801316 <_panic+0x43>

00801319 <set_pgfault_handler>:
  801319:	55                   	push   %ebp
  80131a:	89 e5                	mov    %esp,%ebp
  80131c:	83 ec 08             	sub    $0x8,%esp
  80131f:	83 3d 10 20 80 00 00 	cmpl   $0x0,0x802010
  801326:	74 0a                	je     801332 <set_pgfault_handler+0x19>
  801328:	8b 45 08             	mov    0x8(%ebp),%eax
  80132b:	a3 10 20 80 00       	mov    %eax,0x802010
  801330:	c9                   	leave
  801331:	c3                   	ret
  801332:	83 ec 04             	sub    $0x4,%esp
  801335:	6a 07                	push   $0x7
  801337:	68 00 f0 bf ee       	push   $0xeebff000
  80133c:	6a 00                	push   $0x0
  80133e:	e8 d7 f8 ff ff       	call   800c1a <sys_page_alloc>
  801343:	83 c4 10             	add    $0x10,%esp
  801346:	85 c0                	test   %eax,%eax
  801348:	78 e6                	js     801330 <set_pgfault_handler+0x17>
  80134a:	83 ec 08             	sub    $0x8,%esp
  80134d:	68 62 13 80 00       	push   $0x801362
  801352:	6a 00                	push   $0x0
  801354:	e8 51 f9 ff ff       	call   800caa <sys_env_set_pgfault_upcall>
  801359:	83 c4 10             	add    $0x10,%esp
  80135c:	85 c0                	test   %eax,%eax
  80135e:	79 c8                	jns    801328 <set_pgfault_handler+0xf>
  801360:	eb ce                	jmp    801330 <set_pgfault_handler+0x17>

00801362 <_pgfault_upcall>:
  801362:	54                   	push   %esp
  801363:	a1 10 20 80 00       	mov    0x802010,%eax
  801368:	ff d0                	call   *%eax
  80136a:	83 c4 04             	add    $0x4,%esp
  80136d:	8b 44 24 28          	mov    0x28(%esp),%eax
  801371:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801375:	83 eb 04             	sub    $0x4,%ebx
  801378:	89 03                	mov    %eax,(%ebx)
  80137a:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  80137e:	58                   	pop    %eax
  80137f:	58                   	pop    %eax
  801380:	61                   	popa
  801381:	83 c4 04             	add    $0x4,%esp
  801384:	9d                   	popf
  801385:	5c                   	pop    %esp
  801386:	c3                   	ret
  801387:	66 90                	xchg   %ax,%ax
  801389:	66 90                	xchg   %ax,%ax
  80138b:	66 90                	xchg   %ax,%ax
  80138d:	66 90                	xchg   %ax,%ax
  80138f:	90                   	nop

00801390 <__udivdi3>:
  801390:	f3 0f 1e fb          	endbr32
  801394:	55                   	push   %ebp
  801395:	89 e5                	mov    %esp,%ebp
  801397:	57                   	push   %edi
  801398:	56                   	push   %esi
  801399:	53                   	push   %ebx
  80139a:	83 ec 1c             	sub    $0x1c,%esp
  80139d:	8b 7d 08             	mov    0x8(%ebp),%edi
  8013a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8013a6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8013a9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8013ac:	85 c0                	test   %eax,%eax
  8013ae:	75 20                	jne    8013d0 <__udivdi3+0x40>
  8013b0:	39 de                	cmp    %ebx,%esi
  8013b2:	73 54                	jae    801408 <__udivdi3+0x78>
  8013b4:	89 f8                	mov    %edi,%eax
  8013b6:	31 ff                	xor    %edi,%edi
  8013b8:	89 f2                	mov    %esi,%edx
  8013ba:	f7 f3                	div    %ebx
  8013bc:	89 fa                	mov    %edi,%edx
  8013be:	83 c4 1c             	add    $0x1c,%esp
  8013c1:	5b                   	pop    %ebx
  8013c2:	5e                   	pop    %esi
  8013c3:	5f                   	pop    %edi
  8013c4:	5d                   	pop    %ebp
  8013c5:	c3                   	ret
  8013c6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8013cd:	00 
  8013ce:	66 90                	xchg   %ax,%ax
  8013d0:	39 c6                	cmp    %eax,%esi
  8013d2:	73 14                	jae    8013e8 <__udivdi3+0x58>
  8013d4:	31 ff                	xor    %edi,%edi
  8013d6:	31 c0                	xor    %eax,%eax
  8013d8:	89 fa                	mov    %edi,%edx
  8013da:	83 c4 1c             	add    $0x1c,%esp
  8013dd:	5b                   	pop    %ebx
  8013de:	5e                   	pop    %esi
  8013df:	5f                   	pop    %edi
  8013e0:	5d                   	pop    %ebp
  8013e1:	c3                   	ret
  8013e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8013e8:	0f bd f8             	bsr    %eax,%edi
  8013eb:	83 f7 1f             	xor    $0x1f,%edi
  8013ee:	75 48                	jne    801438 <__udivdi3+0xa8>
  8013f0:	39 f0                	cmp    %esi,%eax
  8013f2:	72 07                	jb     8013fb <__udivdi3+0x6b>
  8013f4:	31 c0                	xor    %eax,%eax
  8013f6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  8013f9:	72 dd                	jb     8013d8 <__udivdi3+0x48>
  8013fb:	b8 01 00 00 00       	mov    $0x1,%eax
  801400:	eb d6                	jmp    8013d8 <__udivdi3+0x48>
  801402:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801408:	89 d9                	mov    %ebx,%ecx
  80140a:	85 db                	test   %ebx,%ebx
  80140c:	75 0b                	jne    801419 <__udivdi3+0x89>
  80140e:	b8 01 00 00 00       	mov    $0x1,%eax
  801413:	31 d2                	xor    %edx,%edx
  801415:	f7 f3                	div    %ebx
  801417:	89 c1                	mov    %eax,%ecx
  801419:	31 d2                	xor    %edx,%edx
  80141b:	89 f0                	mov    %esi,%eax
  80141d:	f7 f1                	div    %ecx
  80141f:	89 c6                	mov    %eax,%esi
  801421:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801424:	89 f7                	mov    %esi,%edi
  801426:	f7 f1                	div    %ecx
  801428:	89 fa                	mov    %edi,%edx
  80142a:	83 c4 1c             	add    $0x1c,%esp
  80142d:	5b                   	pop    %ebx
  80142e:	5e                   	pop    %esi
  80142f:	5f                   	pop    %edi
  801430:	5d                   	pop    %ebp
  801431:	c3                   	ret
  801432:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801438:	89 f9                	mov    %edi,%ecx
  80143a:	ba 20 00 00 00       	mov    $0x20,%edx
  80143f:	29 fa                	sub    %edi,%edx
  801441:	d3 e0                	shl    %cl,%eax
  801443:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801446:	89 d1                	mov    %edx,%ecx
  801448:	89 d8                	mov    %ebx,%eax
  80144a:	d3 e8                	shr    %cl,%eax
  80144c:	89 c1                	mov    %eax,%ecx
  80144e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801451:	09 c1                	or     %eax,%ecx
  801453:	89 f0                	mov    %esi,%eax
  801455:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801458:	89 f9                	mov    %edi,%ecx
  80145a:	d3 e3                	shl    %cl,%ebx
  80145c:	89 d1                	mov    %edx,%ecx
  80145e:	d3 e8                	shr    %cl,%eax
  801460:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801463:	89 f9                	mov    %edi,%ecx
  801465:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801468:	d3 e6                	shl    %cl,%esi
  80146a:	89 d1                	mov    %edx,%ecx
  80146c:	d3 eb                	shr    %cl,%ebx
  80146e:	09 f3                	or     %esi,%ebx
  801470:	89 c6                	mov    %eax,%esi
  801472:	89 f2                	mov    %esi,%edx
  801474:	89 d8                	mov    %ebx,%eax
  801476:	f7 75 e0             	divl   -0x20(%ebp)
  801479:	89 d6                	mov    %edx,%esi
  80147b:	89 c3                	mov    %eax,%ebx
  80147d:	f7 65 dc             	mull   -0x24(%ebp)
  801480:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801483:	39 d6                	cmp    %edx,%esi
  801485:	72 21                	jb     8014a8 <__udivdi3+0x118>
  801487:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80148a:	89 f9                	mov    %edi,%ecx
  80148c:	d3 e2                	shl    %cl,%edx
  80148e:	39 c2                	cmp    %eax,%edx
  801490:	73 07                	jae    801499 <__udivdi3+0x109>
  801492:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801495:	39 d6                	cmp    %edx,%esi
  801497:	74 0f                	je     8014a8 <__udivdi3+0x118>
  801499:	89 d8                	mov    %ebx,%eax
  80149b:	31 ff                	xor    %edi,%edi
  80149d:	e9 36 ff ff ff       	jmp    8013d8 <__udivdi3+0x48>
  8014a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8014a8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8014ab:	31 ff                	xor    %edi,%edi
  8014ad:	e9 26 ff ff ff       	jmp    8013d8 <__udivdi3+0x48>
  8014b2:	66 90                	xchg   %ax,%ax
  8014b4:	66 90                	xchg   %ax,%ax
  8014b6:	66 90                	xchg   %ax,%ax
  8014b8:	66 90                	xchg   %ax,%ax
  8014ba:	66 90                	xchg   %ax,%ax
  8014bc:	66 90                	xchg   %ax,%ax
  8014be:	66 90                	xchg   %ax,%ax

008014c0 <__umoddi3>:
  8014c0:	f3 0f 1e fb          	endbr32
  8014c4:	55                   	push   %ebp
  8014c5:	89 e5                	mov    %esp,%ebp
  8014c7:	57                   	push   %edi
  8014c8:	56                   	push   %esi
  8014c9:	53                   	push   %ebx
  8014ca:	83 ec 2c             	sub    $0x2c,%esp
  8014cd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8014d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d3:	8b 75 08             	mov    0x8(%ebp),%esi
  8014d6:	8b 7d 10             	mov    0x10(%ebp),%edi
  8014d9:	89 da                	mov    %ebx,%edx
  8014db:	85 c0                	test   %eax,%eax
  8014dd:	75 19                	jne    8014f8 <__umoddi3+0x38>
  8014df:	39 fb                	cmp    %edi,%ebx
  8014e1:	73 5d                	jae    801540 <__umoddi3+0x80>
  8014e3:	89 f0                	mov    %esi,%eax
  8014e5:	f7 f7                	div    %edi
  8014e7:	89 d0                	mov    %edx,%eax
  8014e9:	31 d2                	xor    %edx,%edx
  8014eb:	83 c4 2c             	add    $0x2c,%esp
  8014ee:	5b                   	pop    %ebx
  8014ef:	5e                   	pop    %esi
  8014f0:	5f                   	pop    %edi
  8014f1:	5d                   	pop    %ebp
  8014f2:	c3                   	ret
  8014f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8014f8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  8014fb:	39 c3                	cmp    %eax,%ebx
  8014fd:	73 11                	jae    801510 <__umoddi3+0x50>
  8014ff:	89 f0                	mov    %esi,%eax
  801501:	83 c4 2c             	add    $0x2c,%esp
  801504:	5b                   	pop    %ebx
  801505:	5e                   	pop    %esi
  801506:	5f                   	pop    %edi
  801507:	5d                   	pop    %ebp
  801508:	c3                   	ret
  801509:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801510:	0f bd c8             	bsr    %eax,%ecx
  801513:	83 f1 1f             	xor    $0x1f,%ecx
  801516:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801519:	75 45                	jne    801560 <__umoddi3+0xa0>
  80151b:	39 d8                	cmp    %ebx,%eax
  80151d:	0f 82 d5 00 00 00    	jb     8015f8 <__umoddi3+0x138>
  801523:	39 fe                	cmp    %edi,%esi
  801525:	0f 83 cd 00 00 00    	jae    8015f8 <__umoddi3+0x138>
  80152b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80152e:	83 c4 2c             	add    $0x2c,%esp
  801531:	5b                   	pop    %ebx
  801532:	5e                   	pop    %esi
  801533:	5f                   	pop    %edi
  801534:	5d                   	pop    %ebp
  801535:	c3                   	ret
  801536:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80153d:	00 
  80153e:	66 90                	xchg   %ax,%ax
  801540:	89 f9                	mov    %edi,%ecx
  801542:	85 ff                	test   %edi,%edi
  801544:	75 0b                	jne    801551 <__umoddi3+0x91>
  801546:	b8 01 00 00 00       	mov    $0x1,%eax
  80154b:	31 d2                	xor    %edx,%edx
  80154d:	f7 f7                	div    %edi
  80154f:	89 c1                	mov    %eax,%ecx
  801551:	89 d8                	mov    %ebx,%eax
  801553:	31 d2                	xor    %edx,%edx
  801555:	f7 f1                	div    %ecx
  801557:	89 f0                	mov    %esi,%eax
  801559:	f7 f1                	div    %ecx
  80155b:	eb 8a                	jmp    8014e7 <__umoddi3+0x27>
  80155d:	8d 76 00             	lea    0x0(%esi),%esi
  801560:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801563:	ba 20 00 00 00       	mov    $0x20,%edx
  801568:	29 ca                	sub    %ecx,%edx
  80156a:	d3 e0                	shl    %cl,%eax
  80156c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80156f:	89 d1                	mov    %edx,%ecx
  801571:	89 f8                	mov    %edi,%eax
  801573:	d3 e8                	shr    %cl,%eax
  801575:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801578:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80157c:	89 c2                	mov    %eax,%edx
  80157e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801581:	d3 e7                	shl    %cl,%edi
  801583:	09 c2                	or     %eax,%edx
  801585:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801588:	89 7d d8             	mov    %edi,-0x28(%ebp)
  80158b:	89 f7                	mov    %esi,%edi
  80158d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  801590:	89 da                	mov    %ebx,%edx
  801592:	89 c1                	mov    %eax,%ecx
  801594:	d3 ea                	shr    %cl,%edx
  801596:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80159a:	d3 e3                	shl    %cl,%ebx
  80159c:	89 c1                	mov    %eax,%ecx
  80159e:	d3 ef                	shr    %cl,%edi
  8015a0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8015a4:	89 f8                	mov    %edi,%eax
  8015a6:	d3 e6                	shl    %cl,%esi
  8015a8:	09 d8                	or     %ebx,%eax
  8015aa:	f7 75 dc             	divl   -0x24(%ebp)
  8015ad:	89 d3                	mov    %edx,%ebx
  8015af:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8015b2:	89 f7                	mov    %esi,%edi
  8015b4:	f7 65 d8             	mull   -0x28(%ebp)
  8015b7:	89 c6                	mov    %eax,%esi
  8015b9:	89 d1                	mov    %edx,%ecx
  8015bb:	39 d3                	cmp    %edx,%ebx
  8015bd:	72 06                	jb     8015c5 <__umoddi3+0x105>
  8015bf:	75 0e                	jne    8015cf <__umoddi3+0x10f>
  8015c1:	39 c7                	cmp    %eax,%edi
  8015c3:	73 0a                	jae    8015cf <__umoddi3+0x10f>
  8015c5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  8015c8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  8015cb:	89 d1                	mov    %edx,%ecx
  8015cd:	89 c6                	mov    %eax,%esi
  8015cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8015d2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8015d5:	29 f0                	sub    %esi,%eax
  8015d7:	19 cb                	sbb    %ecx,%ebx
  8015d9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  8015dd:	89 da                	mov    %ebx,%edx
  8015df:	d3 e2                	shl    %cl,%edx
  8015e1:	89 f9                	mov    %edi,%ecx
  8015e3:	d3 e8                	shr    %cl,%eax
  8015e5:	d3 eb                	shr    %cl,%ebx
  8015e7:	09 d0                	or     %edx,%eax
  8015e9:	89 da                	mov    %ebx,%edx
  8015eb:	83 c4 2c             	add    $0x2c,%esp
  8015ee:	5b                   	pop    %ebx
  8015ef:	5e                   	pop    %esi
  8015f0:	5f                   	pop    %edi
  8015f1:	5d                   	pop    %ebp
  8015f2:	c3                   	ret
  8015f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8015f8:	89 da                	mov    %ebx,%edx
  8015fa:	29 fe                	sub    %edi,%esi
  8015fc:	19 c2                	sbb    %eax,%edx
  8015fe:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801601:	e9 25 ff ff ff       	jmp    80152b <__umoddi3+0x6b>
