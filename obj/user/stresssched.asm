
obj/user/stresssched:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 b6 00 00 00       	call   8000e7 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	56                   	push   %esi
  800037:	53                   	push   %ebx
  800038:	e8 0f 0b 00 00       	call   800b4c <sys_getenvid>
  80003d:	89 c6                	mov    %eax,%esi
  80003f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800044:	e8 ac 0f 00 00       	call   800ff5 <fork>
  800049:	85 c0                	test   %eax,%eax
  80004b:	74 0f                	je     80005c <umain+0x29>
  80004d:	83 c3 01             	add    $0x1,%ebx
  800050:	83 fb 14             	cmp    $0x14,%ebx
  800053:	75 ef                	jne    800044 <umain+0x11>
  800055:	e8 16 0b 00 00       	call   800b70 <sys_yield>
  80005a:	eb 6d                	jmp    8000c9 <umain+0x96>
  80005c:	89 f0                	mov    %esi,%eax
  80005e:	25 ff 03 00 00       	and    $0x3ff,%eax
  800063:	c1 e0 07             	shl    $0x7,%eax
  800066:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80006b:	eb 02                	jmp    80006f <umain+0x3c>
  80006d:	f3 90                	pause
  80006f:	8b 50 54             	mov    0x54(%eax),%edx
  800072:	85 d2                	test   %edx,%edx
  800074:	75 f7                	jne    80006d <umain+0x3a>
  800076:	bb 0b 00 00 00       	mov    $0xb,%ebx
  80007b:	eb 12                	jmp    80008f <umain+0x5c>
  80007d:	a1 04 20 80 00       	mov    0x802004,%eax
  800082:	83 c0 01             	add    $0x1,%eax
  800085:	a3 04 20 80 00       	mov    %eax,0x802004
  80008a:	83 ea 01             	sub    $0x1,%edx
  80008d:	75 ee                	jne    80007d <umain+0x4a>
  80008f:	83 eb 01             	sub    $0x1,%ebx
  800092:	74 0c                	je     8000a0 <umain+0x6d>
  800094:	e8 d7 0a 00 00       	call   800b70 <sys_yield>
  800099:	ba 11 27 00 00       	mov    $0x2711,%edx
  80009e:	eb ea                	jmp    80008a <umain+0x57>
  8000a0:	a1 04 20 80 00       	mov    0x802004,%eax
  8000a5:	3d a0 86 01 00       	cmp    $0x186a0,%eax
  8000aa:	75 24                	jne    8000d0 <umain+0x9d>
  8000ac:	a1 08 20 80 00       	mov    0x802008,%eax
  8000b1:	8b 50 5c             	mov    0x5c(%eax),%edx
  8000b4:	8b 40 48             	mov    0x48(%eax),%eax
  8000b7:	83 ec 04             	sub    $0x4,%esp
  8000ba:	52                   	push   %edx
  8000bb:	50                   	push   %eax
  8000bc:	68 10 16 80 00       	push   $0x801610
  8000c1:	e8 58 01 00 00       	call   80021e <cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
  8000c9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000cc:	5b                   	pop    %ebx
  8000cd:	5e                   	pop    %esi
  8000ce:	5d                   	pop    %ebp
  8000cf:	c3                   	ret
  8000d0:	a1 04 20 80 00       	mov    0x802004,%eax
  8000d5:	50                   	push   %eax
  8000d6:	68 60 14 80 00       	push   $0x801460
  8000db:	6a 21                	push   $0x21
  8000dd:	68 fd 15 80 00       	push   $0x8015fd
  8000e2:	e8 5c 00 00 00       	call   800143 <_panic>

008000e7 <libmain>:
  8000e7:	55                   	push   %ebp
  8000e8:	89 e5                	mov    %esp,%ebp
  8000ea:	56                   	push   %esi
  8000eb:	53                   	push   %ebx
  8000ec:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000ef:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000f2:	e8 55 0a 00 00       	call   800b4c <sys_getenvid>
  8000f7:	85 c0                	test   %eax,%eax
  8000f9:	78 12                	js     80010d <libmain+0x26>
  8000fb:	25 ff 03 00 00       	and    $0x3ff,%eax
  800100:	c1 e0 07             	shl    $0x7,%eax
  800103:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800108:	a3 08 20 80 00       	mov    %eax,0x802008
  80010d:	85 db                	test   %ebx,%ebx
  80010f:	7e 07                	jle    800118 <libmain+0x31>
  800111:	8b 06                	mov    (%esi),%eax
  800113:	a3 00 20 80 00       	mov    %eax,0x802000
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	56                   	push   %esi
  80011c:	53                   	push   %ebx
  80011d:	e8 11 ff ff ff       	call   800033 <umain>
  800122:	e8 0a 00 00 00       	call   800131 <exit>
  800127:	83 c4 10             	add    $0x10,%esp
  80012a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80012d:	5b                   	pop    %ebx
  80012e:	5e                   	pop    %esi
  80012f:	5d                   	pop    %ebp
  800130:	c3                   	ret

00800131 <exit>:
  800131:	55                   	push   %ebp
  800132:	89 e5                	mov    %esp,%ebp
  800134:	83 ec 14             	sub    $0x14,%esp
  800137:	6a 00                	push   $0x0
  800139:	e8 ec 09 00 00       	call   800b2a <sys_env_destroy>
  80013e:	83 c4 10             	add    $0x10,%esp
  800141:	c9                   	leave
  800142:	c3                   	ret

00800143 <_panic>:
  800143:	55                   	push   %ebp
  800144:	89 e5                	mov    %esp,%ebp
  800146:	56                   	push   %esi
  800147:	53                   	push   %ebx
  800148:	8d 5d 14             	lea    0x14(%ebp),%ebx
  80014b:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800151:	e8 f6 09 00 00       	call   800b4c <sys_getenvid>
  800156:	83 ec 0c             	sub    $0xc,%esp
  800159:	ff 75 0c             	push   0xc(%ebp)
  80015c:	ff 75 08             	push   0x8(%ebp)
  80015f:	56                   	push   %esi
  800160:	50                   	push   %eax
  800161:	68 88 14 80 00       	push   $0x801488
  800166:	e8 b3 00 00 00       	call   80021e <cprintf>
  80016b:	83 c4 18             	add    $0x18,%esp
  80016e:	53                   	push   %ebx
  80016f:	ff 75 10             	push   0x10(%ebp)
  800172:	e8 56 00 00 00       	call   8001cd <vcprintf>
  800177:	c7 04 24 2c 16 80 00 	movl   $0x80162c,(%esp)
  80017e:	e8 9b 00 00 00       	call   80021e <cprintf>
  800183:	83 c4 10             	add    $0x10,%esp
  800186:	cc                   	int3
  800187:	eb fd                	jmp    800186 <_panic+0x43>

00800189 <putch>:
  800189:	55                   	push   %ebp
  80018a:	89 e5                	mov    %esp,%ebp
  80018c:	53                   	push   %ebx
  80018d:	83 ec 04             	sub    $0x4,%esp
  800190:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800193:	8b 13                	mov    (%ebx),%edx
  800195:	8d 42 01             	lea    0x1(%edx),%eax
  800198:	89 03                	mov    %eax,(%ebx)
  80019a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80019d:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8001a1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8001a6:	74 09                	je     8001b1 <putch+0x28>
  8001a8:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8001ac:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8001af:	c9                   	leave
  8001b0:	c3                   	ret
  8001b1:	83 ec 08             	sub    $0x8,%esp
  8001b4:	68 ff 00 00 00       	push   $0xff
  8001b9:	8d 43 08             	lea    0x8(%ebx),%eax
  8001bc:	50                   	push   %eax
  8001bd:	e8 1e 09 00 00       	call   800ae0 <sys_cputs>
  8001c2:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8001c8:	83 c4 10             	add    $0x10,%esp
  8001cb:	eb db                	jmp    8001a8 <putch+0x1f>

008001cd <vcprintf>:
  8001cd:	55                   	push   %ebp
  8001ce:	89 e5                	mov    %esp,%ebp
  8001d0:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001d6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001dd:	00 00 00 
  8001e0:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001e7:	00 00 00 
  8001ea:	ff 75 0c             	push   0xc(%ebp)
  8001ed:	ff 75 08             	push   0x8(%ebp)
  8001f0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001f6:	50                   	push   %eax
  8001f7:	68 89 01 80 00       	push   $0x800189
  8001fc:	e8 74 01 00 00       	call   800375 <vprintfmt>
  800201:	83 c4 08             	add    $0x8,%esp
  800204:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80020a:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800210:	50                   	push   %eax
  800211:	e8 ca 08 00 00       	call   800ae0 <sys_cputs>
  800216:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80021c:	c9                   	leave
  80021d:	c3                   	ret

0080021e <cprintf>:
  80021e:	55                   	push   %ebp
  80021f:	89 e5                	mov    %esp,%ebp
  800221:	83 ec 10             	sub    $0x10,%esp
  800224:	8d 45 0c             	lea    0xc(%ebp),%eax
  800227:	50                   	push   %eax
  800228:	ff 75 08             	push   0x8(%ebp)
  80022b:	e8 9d ff ff ff       	call   8001cd <vcprintf>
  800230:	c9                   	leave
  800231:	c3                   	ret

00800232 <printnum>:
  800232:	55                   	push   %ebp
  800233:	89 e5                	mov    %esp,%ebp
  800235:	57                   	push   %edi
  800236:	56                   	push   %esi
  800237:	53                   	push   %ebx
  800238:	83 ec 1c             	sub    $0x1c,%esp
  80023b:	89 c7                	mov    %eax,%edi
  80023d:	89 d6                	mov    %edx,%esi
  80023f:	8b 45 08             	mov    0x8(%ebp),%eax
  800242:	8b 55 0c             	mov    0xc(%ebp),%edx
  800245:	89 d1                	mov    %edx,%ecx
  800247:	89 c2                	mov    %eax,%edx
  800249:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80024c:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  80024f:	8b 45 10             	mov    0x10(%ebp),%eax
  800252:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800255:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800258:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80025f:	39 c2                	cmp    %eax,%edx
  800261:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800264:	72 3e                	jb     8002a4 <printnum+0x72>
  800266:	83 ec 0c             	sub    $0xc,%esp
  800269:	ff 75 18             	push   0x18(%ebp)
  80026c:	83 eb 01             	sub    $0x1,%ebx
  80026f:	53                   	push   %ebx
  800270:	50                   	push   %eax
  800271:	83 ec 08             	sub    $0x8,%esp
  800274:	ff 75 e4             	push   -0x1c(%ebp)
  800277:	ff 75 e0             	push   -0x20(%ebp)
  80027a:	ff 75 dc             	push   -0x24(%ebp)
  80027d:	ff 75 d8             	push   -0x28(%ebp)
  800280:	e8 4b 0f 00 00       	call   8011d0 <__udivdi3>
  800285:	83 c4 18             	add    $0x18,%esp
  800288:	52                   	push   %edx
  800289:	50                   	push   %eax
  80028a:	89 f2                	mov    %esi,%edx
  80028c:	89 f8                	mov    %edi,%eax
  80028e:	e8 9f ff ff ff       	call   800232 <printnum>
  800293:	83 c4 20             	add    $0x20,%esp
  800296:	eb 13                	jmp    8002ab <printnum+0x79>
  800298:	83 ec 08             	sub    $0x8,%esp
  80029b:	56                   	push   %esi
  80029c:	ff 75 18             	push   0x18(%ebp)
  80029f:	ff d7                	call   *%edi
  8002a1:	83 c4 10             	add    $0x10,%esp
  8002a4:	83 eb 01             	sub    $0x1,%ebx
  8002a7:	85 db                	test   %ebx,%ebx
  8002a9:	7f ed                	jg     800298 <printnum+0x66>
  8002ab:	83 ec 08             	sub    $0x8,%esp
  8002ae:	56                   	push   %esi
  8002af:	83 ec 04             	sub    $0x4,%esp
  8002b2:	ff 75 e4             	push   -0x1c(%ebp)
  8002b5:	ff 75 e0             	push   -0x20(%ebp)
  8002b8:	ff 75 dc             	push   -0x24(%ebp)
  8002bb:	ff 75 d8             	push   -0x28(%ebp)
  8002be:	e8 3d 10 00 00       	call   801300 <__umoddi3>
  8002c3:	83 c4 14             	add    $0x14,%esp
  8002c6:	0f be 80 38 16 80 00 	movsbl 0x801638(%eax),%eax
  8002cd:	50                   	push   %eax
  8002ce:	ff d7                	call   *%edi
  8002d0:	83 c4 10             	add    $0x10,%esp
  8002d3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002d6:	5b                   	pop    %ebx
  8002d7:	5e                   	pop    %esi
  8002d8:	5f                   	pop    %edi
  8002d9:	5d                   	pop    %ebp
  8002da:	c3                   	ret

008002db <getuint>:
  8002db:	83 fa 01             	cmp    $0x1,%edx
  8002de:	7f 13                	jg     8002f3 <getuint+0x18>
  8002e0:	85 d2                	test   %edx,%edx
  8002e2:	74 1c                	je     800300 <getuint+0x25>
  8002e4:	8b 10                	mov    (%eax),%edx
  8002e6:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002e9:	89 08                	mov    %ecx,(%eax)
  8002eb:	8b 02                	mov    (%edx),%eax
  8002ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8002f2:	c3                   	ret
  8002f3:	8b 10                	mov    (%eax),%edx
  8002f5:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002f8:	89 08                	mov    %ecx,(%eax)
  8002fa:	8b 02                	mov    (%edx),%eax
  8002fc:	8b 52 04             	mov    0x4(%edx),%edx
  8002ff:	c3                   	ret
  800300:	8b 10                	mov    (%eax),%edx
  800302:	8d 4a 04             	lea    0x4(%edx),%ecx
  800305:	89 08                	mov    %ecx,(%eax)
  800307:	8b 02                	mov    (%edx),%eax
  800309:	ba 00 00 00 00       	mov    $0x0,%edx
  80030e:	c3                   	ret

0080030f <getint>:
  80030f:	83 fa 01             	cmp    $0x1,%edx
  800312:	7f 0f                	jg     800323 <getint+0x14>
  800314:	85 d2                	test   %edx,%edx
  800316:	74 18                	je     800330 <getint+0x21>
  800318:	8b 10                	mov    (%eax),%edx
  80031a:	8d 4a 04             	lea    0x4(%edx),%ecx
  80031d:	89 08                	mov    %ecx,(%eax)
  80031f:	8b 02                	mov    (%edx),%eax
  800321:	99                   	cltd
  800322:	c3                   	ret
  800323:	8b 10                	mov    (%eax),%edx
  800325:	8d 4a 08             	lea    0x8(%edx),%ecx
  800328:	89 08                	mov    %ecx,(%eax)
  80032a:	8b 02                	mov    (%edx),%eax
  80032c:	8b 52 04             	mov    0x4(%edx),%edx
  80032f:	c3                   	ret
  800330:	8b 10                	mov    (%eax),%edx
  800332:	8d 4a 04             	lea    0x4(%edx),%ecx
  800335:	89 08                	mov    %ecx,(%eax)
  800337:	8b 02                	mov    (%edx),%eax
  800339:	99                   	cltd
  80033a:	c3                   	ret

0080033b <sprintputch>:
  80033b:	55                   	push   %ebp
  80033c:	89 e5                	mov    %esp,%ebp
  80033e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800341:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800345:	8b 10                	mov    (%eax),%edx
  800347:	3b 50 04             	cmp    0x4(%eax),%edx
  80034a:	73 0a                	jae    800356 <sprintputch+0x1b>
  80034c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80034f:	89 08                	mov    %ecx,(%eax)
  800351:	8b 45 08             	mov    0x8(%ebp),%eax
  800354:	88 02                	mov    %al,(%edx)
  800356:	5d                   	pop    %ebp
  800357:	c3                   	ret

00800358 <printfmt>:
  800358:	55                   	push   %ebp
  800359:	89 e5                	mov    %esp,%ebp
  80035b:	83 ec 08             	sub    $0x8,%esp
  80035e:	8d 45 14             	lea    0x14(%ebp),%eax
  800361:	50                   	push   %eax
  800362:	ff 75 10             	push   0x10(%ebp)
  800365:	ff 75 0c             	push   0xc(%ebp)
  800368:	ff 75 08             	push   0x8(%ebp)
  80036b:	e8 05 00 00 00       	call   800375 <vprintfmt>
  800370:	83 c4 10             	add    $0x10,%esp
  800373:	c9                   	leave
  800374:	c3                   	ret

00800375 <vprintfmt>:
  800375:	55                   	push   %ebp
  800376:	89 e5                	mov    %esp,%ebp
  800378:	57                   	push   %edi
  800379:	56                   	push   %esi
  80037a:	53                   	push   %ebx
  80037b:	83 ec 2c             	sub    $0x2c,%esp
  80037e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800381:	8b 75 0c             	mov    0xc(%ebp),%esi
  800384:	8b 7d 10             	mov    0x10(%ebp),%edi
  800387:	eb 0a                	jmp    800393 <vprintfmt+0x1e>
  800389:	83 ec 08             	sub    $0x8,%esp
  80038c:	56                   	push   %esi
  80038d:	50                   	push   %eax
  80038e:	ff d3                	call   *%ebx
  800390:	83 c4 10             	add    $0x10,%esp
  800393:	83 c7 01             	add    $0x1,%edi
  800396:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80039a:	83 f8 25             	cmp    $0x25,%eax
  80039d:	74 0c                	je     8003ab <vprintfmt+0x36>
  80039f:	85 c0                	test   %eax,%eax
  8003a1:	75 e6                	jne    800389 <vprintfmt+0x14>
  8003a3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003a6:	5b                   	pop    %ebx
  8003a7:	5e                   	pop    %esi
  8003a8:	5f                   	pop    %edi
  8003a9:	5d                   	pop    %ebp
  8003aa:	c3                   	ret
  8003ab:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8003af:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8003b6:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003bd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8003c4:	b9 00 00 00 00       	mov    $0x0,%ecx
  8003c9:	8d 47 01             	lea    0x1(%edi),%eax
  8003cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8003cf:	0f b6 17             	movzbl (%edi),%edx
  8003d2:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003d5:	3c 55                	cmp    $0x55,%al
  8003d7:	0f 87 c3 02 00 00    	ja     8006a0 <vprintfmt+0x32b>
  8003dd:	0f b6 c0             	movzbl %al,%eax
  8003e0:	ff 24 85 c0 17 80 00 	jmp    *0x8017c0(,%eax,4)
  8003e7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003ea:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003ee:	eb d9                	jmp    8003c9 <vprintfmt+0x54>
  8003f0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003f3:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003f7:	eb d0                	jmp    8003c9 <vprintfmt+0x54>
  8003f9:	0f b6 d2             	movzbl %dl,%edx
  8003fc:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003ff:	b8 00 00 00 00       	mov    $0x0,%eax
  800404:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800407:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80040a:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80040e:	0f be 17             	movsbl (%edi),%edx
  800411:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800414:	83 f9 09             	cmp    $0x9,%ecx
  800417:	77 52                	ja     80046b <vprintfmt+0xf6>
  800419:	83 c7 01             	add    $0x1,%edi
  80041c:	eb e9                	jmp    800407 <vprintfmt+0x92>
  80041e:	8b 45 14             	mov    0x14(%ebp),%eax
  800421:	8d 50 04             	lea    0x4(%eax),%edx
  800424:	89 55 14             	mov    %edx,0x14(%ebp)
  800427:	8b 00                	mov    (%eax),%eax
  800429:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80042c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80042f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800433:	79 94                	jns    8003c9 <vprintfmt+0x54>
  800435:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800438:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80043b:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800442:	eb 85                	jmp    8003c9 <vprintfmt+0x54>
  800444:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800447:	85 d2                	test   %edx,%edx
  800449:	b8 00 00 00 00       	mov    $0x0,%eax
  80044e:	0f 49 c2             	cmovns %edx,%eax
  800451:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800454:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800457:	e9 6d ff ff ff       	jmp    8003c9 <vprintfmt+0x54>
  80045c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80045f:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800466:	e9 5e ff ff ff       	jmp    8003c9 <vprintfmt+0x54>
  80046b:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80046e:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800471:	eb bc                	jmp    80042f <vprintfmt+0xba>
  800473:	83 c1 01             	add    $0x1,%ecx
  800476:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800479:	e9 4b ff ff ff       	jmp    8003c9 <vprintfmt+0x54>
  80047e:	8b 45 14             	mov    0x14(%ebp),%eax
  800481:	8d 50 04             	lea    0x4(%eax),%edx
  800484:	89 55 14             	mov    %edx,0x14(%ebp)
  800487:	83 ec 08             	sub    $0x8,%esp
  80048a:	56                   	push   %esi
  80048b:	ff 30                	push   (%eax)
  80048d:	ff d3                	call   *%ebx
  80048f:	83 c4 10             	add    $0x10,%esp
  800492:	e9 a0 01 00 00       	jmp    800637 <vprintfmt+0x2c2>
  800497:	8b 45 14             	mov    0x14(%ebp),%eax
  80049a:	8d 50 04             	lea    0x4(%eax),%edx
  80049d:	89 55 14             	mov    %edx,0x14(%ebp)
  8004a0:	8b 10                	mov    (%eax),%edx
  8004a2:	89 d0                	mov    %edx,%eax
  8004a4:	f7 d8                	neg    %eax
  8004a6:	0f 48 c2             	cmovs  %edx,%eax
  8004a9:	83 f8 08             	cmp    $0x8,%eax
  8004ac:	7f 20                	jg     8004ce <vprintfmt+0x159>
  8004ae:	8b 14 85 20 19 80 00 	mov    0x801920(,%eax,4),%edx
  8004b5:	85 d2                	test   %edx,%edx
  8004b7:	74 15                	je     8004ce <vprintfmt+0x159>
  8004b9:	52                   	push   %edx
  8004ba:	68 59 16 80 00       	push   $0x801659
  8004bf:	56                   	push   %esi
  8004c0:	53                   	push   %ebx
  8004c1:	e8 92 fe ff ff       	call   800358 <printfmt>
  8004c6:	83 c4 10             	add    $0x10,%esp
  8004c9:	e9 69 01 00 00       	jmp    800637 <vprintfmt+0x2c2>
  8004ce:	50                   	push   %eax
  8004cf:	68 50 16 80 00       	push   $0x801650
  8004d4:	56                   	push   %esi
  8004d5:	53                   	push   %ebx
  8004d6:	e8 7d fe ff ff       	call   800358 <printfmt>
  8004db:	83 c4 10             	add    $0x10,%esp
  8004de:	e9 54 01 00 00       	jmp    800637 <vprintfmt+0x2c2>
  8004e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8004e6:	8d 50 04             	lea    0x4(%eax),%edx
  8004e9:	89 55 14             	mov    %edx,0x14(%ebp)
  8004ec:	8b 08                	mov    (%eax),%ecx
  8004ee:	85 c9                	test   %ecx,%ecx
  8004f0:	b8 49 16 80 00       	mov    $0x801649,%eax
  8004f5:	0f 45 c1             	cmovne %ecx,%eax
  8004f8:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004fb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004ff:	7e 06                	jle    800507 <vprintfmt+0x192>
  800501:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800505:	75 0b                	jne    800512 <vprintfmt+0x19d>
  800507:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80050a:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80050d:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800510:	eb 5c                	jmp    80056e <vprintfmt+0x1f9>
  800512:	83 ec 08             	sub    $0x8,%esp
  800515:	ff 75 d0             	push   -0x30(%ebp)
  800518:	ff 75 cc             	push   -0x34(%ebp)
  80051b:	e8 20 02 00 00       	call   800740 <strnlen>
  800520:	89 c2                	mov    %eax,%edx
  800522:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800525:	29 d0                	sub    %edx,%eax
  800527:	83 c4 10             	add    $0x10,%esp
  80052a:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80052e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800531:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800534:	89 c3                	mov    %eax,%ebx
  800536:	eb 0e                	jmp    800546 <vprintfmt+0x1d1>
  800538:	83 ec 08             	sub    $0x8,%esp
  80053b:	56                   	push   %esi
  80053c:	57                   	push   %edi
  80053d:	ff 55 08             	call   *0x8(%ebp)
  800540:	83 eb 01             	sub    $0x1,%ebx
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	85 db                	test   %ebx,%ebx
  800548:	7f ee                	jg     800538 <vprintfmt+0x1c3>
  80054a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80054d:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800550:	85 c0                	test   %eax,%eax
  800552:	ba 00 00 00 00       	mov    $0x0,%edx
  800557:	0f 49 d0             	cmovns %eax,%edx
  80055a:	29 d0                	sub    %edx,%eax
  80055c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80055f:	eb a6                	jmp    800507 <vprintfmt+0x192>
  800561:	83 ec 08             	sub    $0x8,%esp
  800564:	56                   	push   %esi
  800565:	52                   	push   %edx
  800566:	ff 55 08             	call   *0x8(%ebp)
  800569:	83 c4 10             	add    $0x10,%esp
  80056c:	89 d9                	mov    %ebx,%ecx
  80056e:	8d 59 01             	lea    0x1(%ecx),%ebx
  800571:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800575:	0f be d0             	movsbl %al,%edx
  800578:	85 d2                	test   %edx,%edx
  80057a:	74 28                	je     8005a4 <vprintfmt+0x22f>
  80057c:	85 ff                	test   %edi,%edi
  80057e:	78 05                	js     800585 <vprintfmt+0x210>
  800580:	83 ef 01             	sub    $0x1,%edi
  800583:	78 2e                	js     8005b3 <vprintfmt+0x23e>
  800585:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800589:	74 d6                	je     800561 <vprintfmt+0x1ec>
  80058b:	0f be c0             	movsbl %al,%eax
  80058e:	83 e8 20             	sub    $0x20,%eax
  800591:	83 f8 5e             	cmp    $0x5e,%eax
  800594:	76 cb                	jbe    800561 <vprintfmt+0x1ec>
  800596:	83 ec 08             	sub    $0x8,%esp
  800599:	56                   	push   %esi
  80059a:	6a 3f                	push   $0x3f
  80059c:	ff 55 08             	call   *0x8(%ebp)
  80059f:	83 c4 10             	add    $0x10,%esp
  8005a2:	eb c8                	jmp    80056c <vprintfmt+0x1f7>
  8005a4:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005a7:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8005aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005ad:	01 c7                	add    %eax,%edi
  8005af:	29 cf                	sub    %ecx,%edi
  8005b1:	eb 13                	jmp    8005c6 <vprintfmt+0x251>
  8005b3:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005b6:	eb ef                	jmp    8005a7 <vprintfmt+0x232>
  8005b8:	83 ec 08             	sub    $0x8,%esp
  8005bb:	56                   	push   %esi
  8005bc:	6a 20                	push   $0x20
  8005be:	ff d3                	call   *%ebx
  8005c0:	83 ef 01             	sub    $0x1,%edi
  8005c3:	83 c4 10             	add    $0x10,%esp
  8005c6:	85 ff                	test   %edi,%edi
  8005c8:	7f ee                	jg     8005b8 <vprintfmt+0x243>
  8005ca:	eb 6b                	jmp    800637 <vprintfmt+0x2c2>
  8005cc:	89 ca                	mov    %ecx,%edx
  8005ce:	8d 45 14             	lea    0x14(%ebp),%eax
  8005d1:	e8 39 fd ff ff       	call   80030f <getint>
  8005d6:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005d9:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005dc:	85 d2                	test   %edx,%edx
  8005de:	78 0b                	js     8005eb <vprintfmt+0x276>
  8005e0:	89 d1                	mov    %edx,%ecx
  8005e2:	89 c2                	mov    %eax,%edx
  8005e4:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005e9:	eb 32                	jmp    80061d <vprintfmt+0x2a8>
  8005eb:	83 ec 08             	sub    $0x8,%esp
  8005ee:	56                   	push   %esi
  8005ef:	6a 2d                	push   $0x2d
  8005f1:	ff d3                	call   *%ebx
  8005f3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005f6:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005f9:	f7 da                	neg    %edx
  8005fb:	83 d1 00             	adc    $0x0,%ecx
  8005fe:	f7 d9                	neg    %ecx
  800600:	83 c4 10             	add    $0x10,%esp
  800603:	bf 0a 00 00 00       	mov    $0xa,%edi
  800608:	eb 13                	jmp    80061d <vprintfmt+0x2a8>
  80060a:	89 ca                	mov    %ecx,%edx
  80060c:	8d 45 14             	lea    0x14(%ebp),%eax
  80060f:	e8 c7 fc ff ff       	call   8002db <getuint>
  800614:	89 d1                	mov    %edx,%ecx
  800616:	89 c2                	mov    %eax,%edx
  800618:	bf 0a 00 00 00       	mov    $0xa,%edi
  80061d:	83 ec 0c             	sub    $0xc,%esp
  800620:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800624:	50                   	push   %eax
  800625:	ff 75 e0             	push   -0x20(%ebp)
  800628:	57                   	push   %edi
  800629:	51                   	push   %ecx
  80062a:	52                   	push   %edx
  80062b:	89 f2                	mov    %esi,%edx
  80062d:	89 d8                	mov    %ebx,%eax
  80062f:	e8 fe fb ff ff       	call   800232 <printnum>
  800634:	83 c4 20             	add    $0x20,%esp
  800637:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80063a:	e9 54 fd ff ff       	jmp    800393 <vprintfmt+0x1e>
  80063f:	89 ca                	mov    %ecx,%edx
  800641:	8d 45 14             	lea    0x14(%ebp),%eax
  800644:	e8 92 fc ff ff       	call   8002db <getuint>
  800649:	89 d1                	mov    %edx,%ecx
  80064b:	89 c2                	mov    %eax,%edx
  80064d:	bf 08 00 00 00       	mov    $0x8,%edi
  800652:	eb c9                	jmp    80061d <vprintfmt+0x2a8>
  800654:	83 ec 08             	sub    $0x8,%esp
  800657:	56                   	push   %esi
  800658:	6a 30                	push   $0x30
  80065a:	ff d3                	call   *%ebx
  80065c:	83 c4 08             	add    $0x8,%esp
  80065f:	56                   	push   %esi
  800660:	6a 78                	push   $0x78
  800662:	ff d3                	call   *%ebx
  800664:	8b 45 14             	mov    0x14(%ebp),%eax
  800667:	8d 50 04             	lea    0x4(%eax),%edx
  80066a:	89 55 14             	mov    %edx,0x14(%ebp)
  80066d:	8b 10                	mov    (%eax),%edx
  80066f:	b9 00 00 00 00       	mov    $0x0,%ecx
  800674:	83 c4 10             	add    $0x10,%esp
  800677:	bf 10 00 00 00       	mov    $0x10,%edi
  80067c:	eb 9f                	jmp    80061d <vprintfmt+0x2a8>
  80067e:	89 ca                	mov    %ecx,%edx
  800680:	8d 45 14             	lea    0x14(%ebp),%eax
  800683:	e8 53 fc ff ff       	call   8002db <getuint>
  800688:	89 d1                	mov    %edx,%ecx
  80068a:	89 c2                	mov    %eax,%edx
  80068c:	bf 10 00 00 00       	mov    $0x10,%edi
  800691:	eb 8a                	jmp    80061d <vprintfmt+0x2a8>
  800693:	83 ec 08             	sub    $0x8,%esp
  800696:	56                   	push   %esi
  800697:	6a 25                	push   $0x25
  800699:	ff d3                	call   *%ebx
  80069b:	83 c4 10             	add    $0x10,%esp
  80069e:	eb 97                	jmp    800637 <vprintfmt+0x2c2>
  8006a0:	83 ec 08             	sub    $0x8,%esp
  8006a3:	56                   	push   %esi
  8006a4:	6a 25                	push   $0x25
  8006a6:	ff d3                	call   *%ebx
  8006a8:	83 c4 10             	add    $0x10,%esp
  8006ab:	89 f8                	mov    %edi,%eax
  8006ad:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8006b1:	74 05                	je     8006b8 <vprintfmt+0x343>
  8006b3:	83 e8 01             	sub    $0x1,%eax
  8006b6:	eb f5                	jmp    8006ad <vprintfmt+0x338>
  8006b8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006bb:	e9 77 ff ff ff       	jmp    800637 <vprintfmt+0x2c2>

008006c0 <vsnprintf>:
  8006c0:	55                   	push   %ebp
  8006c1:	89 e5                	mov    %esp,%ebp
  8006c3:	83 ec 18             	sub    $0x18,%esp
  8006c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8006cf:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006d3:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006d6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006dd:	85 c0                	test   %eax,%eax
  8006df:	74 26                	je     800707 <vsnprintf+0x47>
  8006e1:	85 d2                	test   %edx,%edx
  8006e3:	7e 22                	jle    800707 <vsnprintf+0x47>
  8006e5:	ff 75 14             	push   0x14(%ebp)
  8006e8:	ff 75 10             	push   0x10(%ebp)
  8006eb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006ee:	50                   	push   %eax
  8006ef:	68 3b 03 80 00       	push   $0x80033b
  8006f4:	e8 7c fc ff ff       	call   800375 <vprintfmt>
  8006f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006fc:	c6 00 00             	movb   $0x0,(%eax)
  8006ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800702:	83 c4 10             	add    $0x10,%esp
  800705:	c9                   	leave
  800706:	c3                   	ret
  800707:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80070c:	eb f7                	jmp    800705 <vsnprintf+0x45>

0080070e <snprintf>:
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	83 ec 08             	sub    $0x8,%esp
  800714:	8d 45 14             	lea    0x14(%ebp),%eax
  800717:	50                   	push   %eax
  800718:	ff 75 10             	push   0x10(%ebp)
  80071b:	ff 75 0c             	push   0xc(%ebp)
  80071e:	ff 75 08             	push   0x8(%ebp)
  800721:	e8 9a ff ff ff       	call   8006c0 <vsnprintf>
  800726:	c9                   	leave
  800727:	c3                   	ret

00800728 <strlen>:
  800728:	55                   	push   %ebp
  800729:	89 e5                	mov    %esp,%ebp
  80072b:	8b 55 08             	mov    0x8(%ebp),%edx
  80072e:	b8 00 00 00 00       	mov    $0x0,%eax
  800733:	eb 03                	jmp    800738 <strlen+0x10>
  800735:	83 c0 01             	add    $0x1,%eax
  800738:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80073c:	75 f7                	jne    800735 <strlen+0xd>
  80073e:	5d                   	pop    %ebp
  80073f:	c3                   	ret

00800740 <strnlen>:
  800740:	55                   	push   %ebp
  800741:	89 e5                	mov    %esp,%ebp
  800743:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800746:	8b 55 0c             	mov    0xc(%ebp),%edx
  800749:	b8 00 00 00 00       	mov    $0x0,%eax
  80074e:	eb 03                	jmp    800753 <strnlen+0x13>
  800750:	83 c0 01             	add    $0x1,%eax
  800753:	39 d0                	cmp    %edx,%eax
  800755:	74 08                	je     80075f <strnlen+0x1f>
  800757:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80075b:	75 f3                	jne    800750 <strnlen+0x10>
  80075d:	89 c2                	mov    %eax,%edx
  80075f:	89 d0                	mov    %edx,%eax
  800761:	5d                   	pop    %ebp
  800762:	c3                   	ret

00800763 <strcpy>:
  800763:	55                   	push   %ebp
  800764:	89 e5                	mov    %esp,%ebp
  800766:	53                   	push   %ebx
  800767:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80076a:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80076d:	b8 00 00 00 00       	mov    $0x0,%eax
  800772:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800776:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800779:	83 c0 01             	add    $0x1,%eax
  80077c:	84 d2                	test   %dl,%dl
  80077e:	75 f2                	jne    800772 <strcpy+0xf>
  800780:	89 c8                	mov    %ecx,%eax
  800782:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800785:	c9                   	leave
  800786:	c3                   	ret

00800787 <strcat>:
  800787:	55                   	push   %ebp
  800788:	89 e5                	mov    %esp,%ebp
  80078a:	53                   	push   %ebx
  80078b:	83 ec 10             	sub    $0x10,%esp
  80078e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800791:	53                   	push   %ebx
  800792:	e8 91 ff ff ff       	call   800728 <strlen>
  800797:	83 c4 08             	add    $0x8,%esp
  80079a:	ff 75 0c             	push   0xc(%ebp)
  80079d:	01 d8                	add    %ebx,%eax
  80079f:	50                   	push   %eax
  8007a0:	e8 be ff ff ff       	call   800763 <strcpy>
  8007a5:	89 d8                	mov    %ebx,%eax
  8007a7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007aa:	c9                   	leave
  8007ab:	c3                   	ret

008007ac <strncpy>:
  8007ac:	55                   	push   %ebp
  8007ad:	89 e5                	mov    %esp,%ebp
  8007af:	56                   	push   %esi
  8007b0:	53                   	push   %ebx
  8007b1:	8b 75 08             	mov    0x8(%ebp),%esi
  8007b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007b7:	89 f3                	mov    %esi,%ebx
  8007b9:	03 5d 10             	add    0x10(%ebp),%ebx
  8007bc:	89 f0                	mov    %esi,%eax
  8007be:	eb 0f                	jmp    8007cf <strncpy+0x23>
  8007c0:	83 c0 01             	add    $0x1,%eax
  8007c3:	0f b6 0a             	movzbl (%edx),%ecx
  8007c6:	88 48 ff             	mov    %cl,-0x1(%eax)
  8007c9:	80 f9 01             	cmp    $0x1,%cl
  8007cc:	83 da ff             	sbb    $0xffffffff,%edx
  8007cf:	39 d8                	cmp    %ebx,%eax
  8007d1:	75 ed                	jne    8007c0 <strncpy+0x14>
  8007d3:	89 f0                	mov    %esi,%eax
  8007d5:	5b                   	pop    %ebx
  8007d6:	5e                   	pop    %esi
  8007d7:	5d                   	pop    %ebp
  8007d8:	c3                   	ret

008007d9 <strlcpy>:
  8007d9:	55                   	push   %ebp
  8007da:	89 e5                	mov    %esp,%ebp
  8007dc:	56                   	push   %esi
  8007dd:	53                   	push   %ebx
  8007de:	8b 75 08             	mov    0x8(%ebp),%esi
  8007e1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007e4:	8b 55 10             	mov    0x10(%ebp),%edx
  8007e7:	89 f0                	mov    %esi,%eax
  8007e9:	85 d2                	test   %edx,%edx
  8007eb:	74 21                	je     80080e <strlcpy+0x35>
  8007ed:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007f1:	89 f2                	mov    %esi,%edx
  8007f3:	eb 09                	jmp    8007fe <strlcpy+0x25>
  8007f5:	83 c1 01             	add    $0x1,%ecx
  8007f8:	83 c2 01             	add    $0x1,%edx
  8007fb:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007fe:	39 c2                	cmp    %eax,%edx
  800800:	74 09                	je     80080b <strlcpy+0x32>
  800802:	0f b6 19             	movzbl (%ecx),%ebx
  800805:	84 db                	test   %bl,%bl
  800807:	75 ec                	jne    8007f5 <strlcpy+0x1c>
  800809:	89 d0                	mov    %edx,%eax
  80080b:	c6 00 00             	movb   $0x0,(%eax)
  80080e:	29 f0                	sub    %esi,%eax
  800810:	5b                   	pop    %ebx
  800811:	5e                   	pop    %esi
  800812:	5d                   	pop    %ebp
  800813:	c3                   	ret

00800814 <strcmp>:
  800814:	55                   	push   %ebp
  800815:	89 e5                	mov    %esp,%ebp
  800817:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80081a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80081d:	eb 06                	jmp    800825 <strcmp+0x11>
  80081f:	83 c1 01             	add    $0x1,%ecx
  800822:	83 c2 01             	add    $0x1,%edx
  800825:	0f b6 01             	movzbl (%ecx),%eax
  800828:	84 c0                	test   %al,%al
  80082a:	74 04                	je     800830 <strcmp+0x1c>
  80082c:	3a 02                	cmp    (%edx),%al
  80082e:	74 ef                	je     80081f <strcmp+0xb>
  800830:	0f b6 c0             	movzbl %al,%eax
  800833:	0f b6 12             	movzbl (%edx),%edx
  800836:	29 d0                	sub    %edx,%eax
  800838:	5d                   	pop    %ebp
  800839:	c3                   	ret

0080083a <strncmp>:
  80083a:	55                   	push   %ebp
  80083b:	89 e5                	mov    %esp,%ebp
  80083d:	53                   	push   %ebx
  80083e:	8b 45 08             	mov    0x8(%ebp),%eax
  800841:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800844:	8b 55 10             	mov    0x10(%ebp),%edx
  800847:	eb 09                	jmp    800852 <strncmp+0x18>
  800849:	83 ea 01             	sub    $0x1,%edx
  80084c:	83 c0 01             	add    $0x1,%eax
  80084f:	83 c1 01             	add    $0x1,%ecx
  800852:	85 d2                	test   %edx,%edx
  800854:	74 18                	je     80086e <strncmp+0x34>
  800856:	0f b6 18             	movzbl (%eax),%ebx
  800859:	84 db                	test   %bl,%bl
  80085b:	74 04                	je     800861 <strncmp+0x27>
  80085d:	3a 19                	cmp    (%ecx),%bl
  80085f:	74 e8                	je     800849 <strncmp+0xf>
  800861:	0f b6 00             	movzbl (%eax),%eax
  800864:	0f b6 11             	movzbl (%ecx),%edx
  800867:	29 d0                	sub    %edx,%eax
  800869:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80086c:	c9                   	leave
  80086d:	c3                   	ret
  80086e:	b8 00 00 00 00       	mov    $0x0,%eax
  800873:	eb f4                	jmp    800869 <strncmp+0x2f>

00800875 <strchr>:
  800875:	55                   	push   %ebp
  800876:	89 e5                	mov    %esp,%ebp
  800878:	8b 45 08             	mov    0x8(%ebp),%eax
  80087b:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80087f:	eb 03                	jmp    800884 <strchr+0xf>
  800881:	83 c0 01             	add    $0x1,%eax
  800884:	0f b6 10             	movzbl (%eax),%edx
  800887:	84 d2                	test   %dl,%dl
  800889:	74 06                	je     800891 <strchr+0x1c>
  80088b:	38 ca                	cmp    %cl,%dl
  80088d:	75 f2                	jne    800881 <strchr+0xc>
  80088f:	eb 05                	jmp    800896 <strchr+0x21>
  800891:	b8 00 00 00 00       	mov    $0x0,%eax
  800896:	5d                   	pop    %ebp
  800897:	c3                   	ret

00800898 <strfind>:
  800898:	55                   	push   %ebp
  800899:	89 e5                	mov    %esp,%ebp
  80089b:	8b 45 08             	mov    0x8(%ebp),%eax
  80089e:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8008a2:	0f b6 10             	movzbl (%eax),%edx
  8008a5:	38 ca                	cmp    %cl,%dl
  8008a7:	74 09                	je     8008b2 <strfind+0x1a>
  8008a9:	84 d2                	test   %dl,%dl
  8008ab:	74 05                	je     8008b2 <strfind+0x1a>
  8008ad:	83 c0 01             	add    $0x1,%eax
  8008b0:	eb f0                	jmp    8008a2 <strfind+0xa>
  8008b2:	5d                   	pop    %ebp
  8008b3:	c3                   	ret

008008b4 <memset>:
  8008b4:	55                   	push   %ebp
  8008b5:	89 e5                	mov    %esp,%ebp
  8008b7:	57                   	push   %edi
  8008b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8008bb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008be:	85 c9                	test   %ecx,%ecx
  8008c0:	74 24                	je     8008e6 <memset+0x32>
  8008c2:	89 d0                	mov    %edx,%eax
  8008c4:	09 c8                	or     %ecx,%eax
  8008c6:	a8 03                	test   $0x3,%al
  8008c8:	75 14                	jne    8008de <memset+0x2a>
  8008ca:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8008ce:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008d4:	c1 e9 02             	shr    $0x2,%ecx
  8008d7:	89 d7                	mov    %edx,%edi
  8008d9:	fc                   	cld
  8008da:	f3 ab                	rep stos %eax,%es:(%edi)
  8008dc:	eb 08                	jmp    8008e6 <memset+0x32>
  8008de:	89 d7                	mov    %edx,%edi
  8008e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008e3:	fc                   	cld
  8008e4:	f3 aa                	rep stos %al,%es:(%edi)
  8008e6:	89 d0                	mov    %edx,%eax
  8008e8:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008eb:	c9                   	leave
  8008ec:	c3                   	ret

008008ed <memmove>:
  8008ed:	55                   	push   %ebp
  8008ee:	89 e5                	mov    %esp,%ebp
  8008f0:	57                   	push   %edi
  8008f1:	56                   	push   %esi
  8008f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f5:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008f8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008fb:	39 c6                	cmp    %eax,%esi
  8008fd:	73 32                	jae    800931 <memmove+0x44>
  8008ff:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800902:	39 d0                	cmp    %edx,%eax
  800904:	73 2b                	jae    800931 <memmove+0x44>
  800906:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800909:	89 fe                	mov    %edi,%esi
  80090b:	09 ce                	or     %ecx,%esi
  80090d:	09 d6                	or     %edx,%esi
  80090f:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800915:	75 0e                	jne    800925 <memmove+0x38>
  800917:	83 ef 04             	sub    $0x4,%edi
  80091a:	8d 72 fc             	lea    -0x4(%edx),%esi
  80091d:	c1 e9 02             	shr    $0x2,%ecx
  800920:	fd                   	std
  800921:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800923:	eb 09                	jmp    80092e <memmove+0x41>
  800925:	83 ef 01             	sub    $0x1,%edi
  800928:	8d 72 ff             	lea    -0x1(%edx),%esi
  80092b:	fd                   	std
  80092c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80092e:	fc                   	cld
  80092f:	eb 1a                	jmp    80094b <memmove+0x5e>
  800931:	89 c2                	mov    %eax,%edx
  800933:	09 ca                	or     %ecx,%edx
  800935:	09 f2                	or     %esi,%edx
  800937:	f6 c2 03             	test   $0x3,%dl
  80093a:	75 0a                	jne    800946 <memmove+0x59>
  80093c:	c1 e9 02             	shr    $0x2,%ecx
  80093f:	89 c7                	mov    %eax,%edi
  800941:	fc                   	cld
  800942:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800944:	eb 05                	jmp    80094b <memmove+0x5e>
  800946:	89 c7                	mov    %eax,%edi
  800948:	fc                   	cld
  800949:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80094b:	5e                   	pop    %esi
  80094c:	5f                   	pop    %edi
  80094d:	5d                   	pop    %ebp
  80094e:	c3                   	ret

0080094f <memcpy>:
  80094f:	55                   	push   %ebp
  800950:	89 e5                	mov    %esp,%ebp
  800952:	83 ec 0c             	sub    $0xc,%esp
  800955:	ff 75 10             	push   0x10(%ebp)
  800958:	ff 75 0c             	push   0xc(%ebp)
  80095b:	ff 75 08             	push   0x8(%ebp)
  80095e:	e8 8a ff ff ff       	call   8008ed <memmove>
  800963:	c9                   	leave
  800964:	c3                   	ret

00800965 <memcmp>:
  800965:	55                   	push   %ebp
  800966:	89 e5                	mov    %esp,%ebp
  800968:	56                   	push   %esi
  800969:	53                   	push   %ebx
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800970:	89 c6                	mov    %eax,%esi
  800972:	03 75 10             	add    0x10(%ebp),%esi
  800975:	eb 06                	jmp    80097d <memcmp+0x18>
  800977:	83 c0 01             	add    $0x1,%eax
  80097a:	83 c2 01             	add    $0x1,%edx
  80097d:	39 f0                	cmp    %esi,%eax
  80097f:	74 14                	je     800995 <memcmp+0x30>
  800981:	0f b6 08             	movzbl (%eax),%ecx
  800984:	0f b6 1a             	movzbl (%edx),%ebx
  800987:	38 d9                	cmp    %bl,%cl
  800989:	74 ec                	je     800977 <memcmp+0x12>
  80098b:	0f b6 c1             	movzbl %cl,%eax
  80098e:	0f b6 db             	movzbl %bl,%ebx
  800991:	29 d8                	sub    %ebx,%eax
  800993:	eb 05                	jmp    80099a <memcmp+0x35>
  800995:	b8 00 00 00 00       	mov    $0x0,%eax
  80099a:	5b                   	pop    %ebx
  80099b:	5e                   	pop    %esi
  80099c:	5d                   	pop    %ebp
  80099d:	c3                   	ret

0080099e <memfind>:
  80099e:	55                   	push   %ebp
  80099f:	89 e5                	mov    %esp,%ebp
  8009a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009a7:	89 c2                	mov    %eax,%edx
  8009a9:	03 55 10             	add    0x10(%ebp),%edx
  8009ac:	eb 03                	jmp    8009b1 <memfind+0x13>
  8009ae:	83 c0 01             	add    $0x1,%eax
  8009b1:	39 d0                	cmp    %edx,%eax
  8009b3:	73 04                	jae    8009b9 <memfind+0x1b>
  8009b5:	38 08                	cmp    %cl,(%eax)
  8009b7:	75 f5                	jne    8009ae <memfind+0x10>
  8009b9:	5d                   	pop    %ebp
  8009ba:	c3                   	ret

008009bb <strtol>:
  8009bb:	55                   	push   %ebp
  8009bc:	89 e5                	mov    %esp,%ebp
  8009be:	57                   	push   %edi
  8009bf:	56                   	push   %esi
  8009c0:	53                   	push   %ebx
  8009c1:	8b 55 08             	mov    0x8(%ebp),%edx
  8009c4:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8009c7:	eb 03                	jmp    8009cc <strtol+0x11>
  8009c9:	83 c2 01             	add    $0x1,%edx
  8009cc:	0f b6 02             	movzbl (%edx),%eax
  8009cf:	3c 20                	cmp    $0x20,%al
  8009d1:	74 f6                	je     8009c9 <strtol+0xe>
  8009d3:	3c 09                	cmp    $0x9,%al
  8009d5:	74 f2                	je     8009c9 <strtol+0xe>
  8009d7:	3c 2b                	cmp    $0x2b,%al
  8009d9:	74 2a                	je     800a05 <strtol+0x4a>
  8009db:	bf 00 00 00 00       	mov    $0x0,%edi
  8009e0:	3c 2d                	cmp    $0x2d,%al
  8009e2:	74 2b                	je     800a0f <strtol+0x54>
  8009e4:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009ea:	75 0f                	jne    8009fb <strtol+0x40>
  8009ec:	80 3a 30             	cmpb   $0x30,(%edx)
  8009ef:	74 28                	je     800a19 <strtol+0x5e>
  8009f1:	85 db                	test   %ebx,%ebx
  8009f3:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009f8:	0f 44 d8             	cmove  %eax,%ebx
  8009fb:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a00:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800a03:	eb 46                	jmp    800a4b <strtol+0x90>
  800a05:	83 c2 01             	add    $0x1,%edx
  800a08:	bf 00 00 00 00       	mov    $0x0,%edi
  800a0d:	eb d5                	jmp    8009e4 <strtol+0x29>
  800a0f:	83 c2 01             	add    $0x1,%edx
  800a12:	bf 01 00 00 00       	mov    $0x1,%edi
  800a17:	eb cb                	jmp    8009e4 <strtol+0x29>
  800a19:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800a1d:	74 0e                	je     800a2d <strtol+0x72>
  800a1f:	85 db                	test   %ebx,%ebx
  800a21:	75 d8                	jne    8009fb <strtol+0x40>
  800a23:	83 c2 01             	add    $0x1,%edx
  800a26:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a2b:	eb ce                	jmp    8009fb <strtol+0x40>
  800a2d:	83 c2 02             	add    $0x2,%edx
  800a30:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a35:	eb c4                	jmp    8009fb <strtol+0x40>
  800a37:	0f be c0             	movsbl %al,%eax
  800a3a:	83 e8 30             	sub    $0x30,%eax
  800a3d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a40:	7d 3a                	jge    800a7c <strtol+0xc1>
  800a42:	83 c2 01             	add    $0x1,%edx
  800a45:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a49:	01 c1                	add    %eax,%ecx
  800a4b:	0f b6 02             	movzbl (%edx),%eax
  800a4e:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a51:	89 f3                	mov    %esi,%ebx
  800a53:	80 fb 09             	cmp    $0x9,%bl
  800a56:	76 df                	jbe    800a37 <strtol+0x7c>
  800a58:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a5b:	89 f3                	mov    %esi,%ebx
  800a5d:	80 fb 19             	cmp    $0x19,%bl
  800a60:	77 08                	ja     800a6a <strtol+0xaf>
  800a62:	0f be c0             	movsbl %al,%eax
  800a65:	83 e8 57             	sub    $0x57,%eax
  800a68:	eb d3                	jmp    800a3d <strtol+0x82>
  800a6a:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a6d:	89 f3                	mov    %esi,%ebx
  800a6f:	80 fb 19             	cmp    $0x19,%bl
  800a72:	77 08                	ja     800a7c <strtol+0xc1>
  800a74:	0f be c0             	movsbl %al,%eax
  800a77:	83 e8 37             	sub    $0x37,%eax
  800a7a:	eb c1                	jmp    800a3d <strtol+0x82>
  800a7c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a80:	74 05                	je     800a87 <strtol+0xcc>
  800a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a85:	89 10                	mov    %edx,(%eax)
  800a87:	89 c8                	mov    %ecx,%eax
  800a89:	f7 d8                	neg    %eax
  800a8b:	85 ff                	test   %edi,%edi
  800a8d:	0f 45 c8             	cmovne %eax,%ecx
  800a90:	89 c8                	mov    %ecx,%eax
  800a92:	5b                   	pop    %ebx
  800a93:	5e                   	pop    %esi
  800a94:	5f                   	pop    %edi
  800a95:	5d                   	pop    %ebp
  800a96:	c3                   	ret

00800a97 <syscall>:
  800a97:	55                   	push   %ebp
  800a98:	89 e5                	mov    %esp,%ebp
  800a9a:	57                   	push   %edi
  800a9b:	56                   	push   %esi
  800a9c:	53                   	push   %ebx
  800a9d:	83 ec 1c             	sub    $0x1c,%esp
  800aa0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800aa3:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800aa6:	89 ca                	mov    %ecx,%edx
  800aa8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800aab:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800aae:	8b 7d 10             	mov    0x10(%ebp),%edi
  800ab1:	8b 75 14             	mov    0x14(%ebp),%esi
  800ab4:	cd 30                	int    $0x30
  800ab6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aba:	74 04                	je     800ac0 <syscall+0x29>
  800abc:	85 c0                	test   %eax,%eax
  800abe:	7f 08                	jg     800ac8 <syscall+0x31>
  800ac0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800ac3:	5b                   	pop    %ebx
  800ac4:	5e                   	pop    %esi
  800ac5:	5f                   	pop    %edi
  800ac6:	5d                   	pop    %ebp
  800ac7:	c3                   	ret
  800ac8:	83 ec 0c             	sub    $0xc,%esp
  800acb:	50                   	push   %eax
  800acc:	ff 75 e0             	push   -0x20(%ebp)
  800acf:	68 ef 16 80 00       	push   $0x8016ef
  800ad4:	6a 1e                	push   $0x1e
  800ad6:	68 0c 17 80 00       	push   $0x80170c
  800adb:	e8 63 f6 ff ff       	call   800143 <_panic>

00800ae0 <sys_cputs>:
  800ae0:	55                   	push   %ebp
  800ae1:	89 e5                	mov    %esp,%ebp
  800ae3:	83 ec 08             	sub    $0x8,%esp
  800ae6:	6a 00                	push   $0x0
  800ae8:	6a 00                	push   $0x0
  800aea:	6a 00                	push   $0x0
  800aec:	ff 75 0c             	push   0xc(%ebp)
  800aef:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800af2:	ba 00 00 00 00       	mov    $0x0,%edx
  800af7:	b8 00 00 00 00       	mov    $0x0,%eax
  800afc:	e8 96 ff ff ff       	call   800a97 <syscall>
  800b01:	83 c4 10             	add    $0x10,%esp
  800b04:	c9                   	leave
  800b05:	c3                   	ret

00800b06 <sys_cgetc>:
  800b06:	55                   	push   %ebp
  800b07:	89 e5                	mov    %esp,%ebp
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	6a 00                	push   $0x0
  800b0e:	6a 00                	push   $0x0
  800b10:	6a 00                	push   $0x0
  800b12:	6a 00                	push   $0x0
  800b14:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b19:	ba 00 00 00 00       	mov    $0x0,%edx
  800b1e:	b8 01 00 00 00       	mov    $0x1,%eax
  800b23:	e8 6f ff ff ff       	call   800a97 <syscall>
  800b28:	c9                   	leave
  800b29:	c3                   	ret

00800b2a <sys_env_destroy>:
  800b2a:	55                   	push   %ebp
  800b2b:	89 e5                	mov    %esp,%ebp
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	6a 00                	push   $0x0
  800b32:	6a 00                	push   $0x0
  800b34:	6a 00                	push   $0x0
  800b36:	6a 00                	push   $0x0
  800b38:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b3b:	ba 01 00 00 00       	mov    $0x1,%edx
  800b40:	b8 03 00 00 00       	mov    $0x3,%eax
  800b45:	e8 4d ff ff ff       	call   800a97 <syscall>
  800b4a:	c9                   	leave
  800b4b:	c3                   	ret

00800b4c <sys_getenvid>:
  800b4c:	55                   	push   %ebp
  800b4d:	89 e5                	mov    %esp,%ebp
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	6a 00                	push   $0x0
  800b54:	6a 00                	push   $0x0
  800b56:	6a 00                	push   $0x0
  800b58:	6a 00                	push   $0x0
  800b5a:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b5f:	ba 00 00 00 00       	mov    $0x0,%edx
  800b64:	b8 02 00 00 00       	mov    $0x2,%eax
  800b69:	e8 29 ff ff ff       	call   800a97 <syscall>
  800b6e:	c9                   	leave
  800b6f:	c3                   	ret

00800b70 <sys_yield>:
  800b70:	55                   	push   %ebp
  800b71:	89 e5                	mov    %esp,%ebp
  800b73:	83 ec 08             	sub    $0x8,%esp
  800b76:	6a 00                	push   $0x0
  800b78:	6a 00                	push   $0x0
  800b7a:	6a 00                	push   $0x0
  800b7c:	6a 00                	push   $0x0
  800b7e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b83:	ba 00 00 00 00       	mov    $0x0,%edx
  800b88:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b8d:	e8 05 ff ff ff       	call   800a97 <syscall>
  800b92:	83 c4 10             	add    $0x10,%esp
  800b95:	c9                   	leave
  800b96:	c3                   	ret

00800b97 <sys_page_alloc>:
  800b97:	55                   	push   %ebp
  800b98:	89 e5                	mov    %esp,%ebp
  800b9a:	83 ec 08             	sub    $0x8,%esp
  800b9d:	6a 00                	push   $0x0
  800b9f:	6a 00                	push   $0x0
  800ba1:	ff 75 10             	push   0x10(%ebp)
  800ba4:	ff 75 0c             	push   0xc(%ebp)
  800ba7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800baa:	ba 01 00 00 00       	mov    $0x1,%edx
  800baf:	b8 04 00 00 00       	mov    $0x4,%eax
  800bb4:	e8 de fe ff ff       	call   800a97 <syscall>
  800bb9:	c9                   	leave
  800bba:	c3                   	ret

00800bbb <sys_page_map>:
  800bbb:	55                   	push   %ebp
  800bbc:	89 e5                	mov    %esp,%ebp
  800bbe:	83 ec 08             	sub    $0x8,%esp
  800bc1:	ff 75 18             	push   0x18(%ebp)
  800bc4:	ff 75 14             	push   0x14(%ebp)
  800bc7:	ff 75 10             	push   0x10(%ebp)
  800bca:	ff 75 0c             	push   0xc(%ebp)
  800bcd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd0:	ba 01 00 00 00       	mov    $0x1,%edx
  800bd5:	b8 05 00 00 00       	mov    $0x5,%eax
  800bda:	e8 b8 fe ff ff       	call   800a97 <syscall>
  800bdf:	c9                   	leave
  800be0:	c3                   	ret

00800be1 <sys_page_unmap>:
  800be1:	55                   	push   %ebp
  800be2:	89 e5                	mov    %esp,%ebp
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	6a 00                	push   $0x0
  800be9:	6a 00                	push   $0x0
  800beb:	6a 00                	push   $0x0
  800bed:	ff 75 0c             	push   0xc(%ebp)
  800bf0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf3:	ba 01 00 00 00       	mov    $0x1,%edx
  800bf8:	b8 06 00 00 00       	mov    $0x6,%eax
  800bfd:	e8 95 fe ff ff       	call   800a97 <syscall>
  800c02:	c9                   	leave
  800c03:	c3                   	ret

00800c04 <sys_env_set_status>:
  800c04:	55                   	push   %ebp
  800c05:	89 e5                	mov    %esp,%ebp
  800c07:	83 ec 08             	sub    $0x8,%esp
  800c0a:	6a 00                	push   $0x0
  800c0c:	6a 00                	push   $0x0
  800c0e:	6a 00                	push   $0x0
  800c10:	ff 75 0c             	push   0xc(%ebp)
  800c13:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c16:	ba 01 00 00 00       	mov    $0x1,%edx
  800c1b:	b8 08 00 00 00       	mov    $0x8,%eax
  800c20:	e8 72 fe ff ff       	call   800a97 <syscall>
  800c25:	c9                   	leave
  800c26:	c3                   	ret

00800c27 <sys_env_set_pgfault_upcall>:
  800c27:	55                   	push   %ebp
  800c28:	89 e5                	mov    %esp,%ebp
  800c2a:	83 ec 08             	sub    $0x8,%esp
  800c2d:	6a 00                	push   $0x0
  800c2f:	6a 00                	push   $0x0
  800c31:	6a 00                	push   $0x0
  800c33:	ff 75 0c             	push   0xc(%ebp)
  800c36:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c39:	ba 01 00 00 00       	mov    $0x1,%edx
  800c3e:	b8 09 00 00 00       	mov    $0x9,%eax
  800c43:	e8 4f fe ff ff       	call   800a97 <syscall>
  800c48:	c9                   	leave
  800c49:	c3                   	ret

00800c4a <sys_ipc_try_send>:
  800c4a:	55                   	push   %ebp
  800c4b:	89 e5                	mov    %esp,%ebp
  800c4d:	83 ec 08             	sub    $0x8,%esp
  800c50:	6a 00                	push   $0x0
  800c52:	ff 75 14             	push   0x14(%ebp)
  800c55:	ff 75 10             	push   0x10(%ebp)
  800c58:	ff 75 0c             	push   0xc(%ebp)
  800c5b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c5e:	ba 00 00 00 00       	mov    $0x0,%edx
  800c63:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c68:	e8 2a fe ff ff       	call   800a97 <syscall>
  800c6d:	c9                   	leave
  800c6e:	c3                   	ret

00800c6f <sys_ipc_recv>:
  800c6f:	55                   	push   %ebp
  800c70:	89 e5                	mov    %esp,%ebp
  800c72:	83 ec 08             	sub    $0x8,%esp
  800c75:	6a 00                	push   $0x0
  800c77:	6a 00                	push   $0x0
  800c79:	6a 00                	push   $0x0
  800c7b:	6a 00                	push   $0x0
  800c7d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c80:	ba 01 00 00 00       	mov    $0x1,%edx
  800c85:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c8a:	e8 08 fe ff ff       	call   800a97 <syscall>
  800c8f:	c9                   	leave
  800c90:	c3                   	ret

00800c91 <sys_env_get_priority>:
  800c91:	55                   	push   %ebp
  800c92:	89 e5                	mov    %esp,%ebp
  800c94:	83 ec 08             	sub    $0x8,%esp
  800c97:	6a 00                	push   $0x0
  800c99:	6a 00                	push   $0x0
  800c9b:	6a 00                	push   $0x0
  800c9d:	6a 00                	push   $0x0
  800c9f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ca2:	ba 00 00 00 00       	mov    $0x0,%edx
  800ca7:	b8 0d 00 00 00       	mov    $0xd,%eax
  800cac:	e8 e6 fd ff ff       	call   800a97 <syscall>
  800cb1:	c9                   	leave
  800cb2:	c3                   	ret

00800cb3 <sys_env_set_priority>:
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 08             	sub    $0x8,%esp
  800cb9:	6a 00                	push   $0x0
  800cbb:	6a 00                	push   $0x0
  800cbd:	6a 00                	push   $0x0
  800cbf:	ff 75 0c             	push   0xc(%ebp)
  800cc2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cc5:	ba 00 00 00 00       	mov    $0x0,%edx
  800cca:	b8 0e 00 00 00       	mov    $0xe,%eax
  800ccf:	e8 c3 fd ff ff       	call   800a97 <syscall>
  800cd4:	c9                   	leave
  800cd5:	c3                   	ret

00800cd6 <duppage>:
  800cd6:	55                   	push   %ebp
  800cd7:	89 e5                	mov    %esp,%ebp
  800cd9:	56                   	push   %esi
  800cda:	53                   	push   %ebx
  800cdb:	89 c1                	mov    %eax,%ecx
  800cdd:	89 d6                	mov    %edx,%esi
  800cdf:	c1 e6 0c             	shl    $0xc,%esi
  800ce2:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800ce9:	89 d0                	mov    %edx,%eax
  800ceb:	f7 d0                	not    %eax
  800ced:	a8 05                	test   $0x5,%al
  800cef:	75 5a                	jne    800d4b <duppage+0x75>
  800cf1:	89 d0                	mov    %edx,%eax
  800cf3:	83 e0 18             	and    $0x18,%eax
  800cf6:	83 f8 01             	cmp    $0x1,%eax
  800cf9:	19 c0                	sbb    %eax,%eax
  800cfb:	83 e0 e8             	and    $0xffffffe8,%eax
  800cfe:	83 c0 1d             	add    $0x1d,%eax
  800d01:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800d07:	74 68                	je     800d71 <duppage+0x9b>
  800d09:	80 cc 08             	or     $0x8,%ah
  800d0c:	89 c3                	mov    %eax,%ebx
  800d0e:	83 ec 0c             	sub    $0xc,%esp
  800d11:	53                   	push   %ebx
  800d12:	56                   	push   %esi
  800d13:	51                   	push   %ecx
  800d14:	56                   	push   %esi
  800d15:	6a 00                	push   $0x0
  800d17:	e8 9f fe ff ff       	call   800bbb <sys_page_map>
  800d1c:	83 c4 20             	add    $0x20,%esp
  800d1f:	85 c0                	test   %eax,%eax
  800d21:	78 3c                	js     800d5f <duppage+0x89>
  800d23:	83 ec 0c             	sub    $0xc,%esp
  800d26:	53                   	push   %ebx
  800d27:	56                   	push   %esi
  800d28:	6a 00                	push   $0x0
  800d2a:	56                   	push   %esi
  800d2b:	6a 00                	push   $0x0
  800d2d:	e8 89 fe ff ff       	call   800bbb <sys_page_map>
  800d32:	83 c4 20             	add    $0x20,%esp
  800d35:	85 c0                	test   %eax,%eax
  800d37:	79 4d                	jns    800d86 <duppage+0xb0>
  800d39:	50                   	push   %eax
  800d3a:	68 08 15 80 00       	push   $0x801508
  800d3f:	6a 57                	push   $0x57
  800d41:	68 1a 17 80 00       	push   $0x80171a
  800d46:	e8 f8 f3 ff ff       	call   800143 <_panic>
  800d4b:	83 ec 04             	sub    $0x4,%esp
  800d4e:	68 ac 14 80 00       	push   $0x8014ac
  800d53:	6a 47                	push   $0x47
  800d55:	68 1a 17 80 00       	push   $0x80171a
  800d5a:	e8 e4 f3 ff ff       	call   800143 <_panic>
  800d5f:	50                   	push   %eax
  800d60:	68 dc 14 80 00       	push   $0x8014dc
  800d65:	6a 53                	push   $0x53
  800d67:	68 1a 17 80 00       	push   $0x80171a
  800d6c:	e8 d2 f3 ff ff       	call   800143 <_panic>
  800d71:	83 ec 0c             	sub    $0xc,%esp
  800d74:	50                   	push   %eax
  800d75:	56                   	push   %esi
  800d76:	51                   	push   %ecx
  800d77:	56                   	push   %esi
  800d78:	6a 00                	push   $0x0
  800d7a:	e8 3c fe ff ff       	call   800bbb <sys_page_map>
  800d7f:	83 c4 20             	add    $0x20,%esp
  800d82:	85 c0                	test   %eax,%eax
  800d84:	78 0c                	js     800d92 <duppage+0xbc>
  800d86:	b8 00 00 00 00       	mov    $0x0,%eax
  800d8b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d8e:	5b                   	pop    %ebx
  800d8f:	5e                   	pop    %esi
  800d90:	5d                   	pop    %ebp
  800d91:	c3                   	ret
  800d92:	50                   	push   %eax
  800d93:	68 30 15 80 00       	push   $0x801530
  800d98:	6a 5b                	push   $0x5b
  800d9a:	68 1a 17 80 00       	push   $0x80171a
  800d9f:	e8 9f f3 ff ff       	call   800143 <_panic>

00800da4 <dup_or_share>:
  800da4:	55                   	push   %ebp
  800da5:	89 e5                	mov    %esp,%ebp
  800da7:	57                   	push   %edi
  800da8:	56                   	push   %esi
  800da9:	53                   	push   %ebx
  800daa:	83 ec 0c             	sub    $0xc,%esp
  800dad:	89 c7                	mov    %eax,%edi
  800daf:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800db6:	a8 01                	test   $0x1,%al
  800db8:	74 33                	je     800ded <dup_or_share+0x49>
  800dba:	89 d6                	mov    %edx,%esi
  800dbc:	21 c1                	and    %eax,%ecx
  800dbe:	89 cb                	mov    %ecx,%ebx
  800dc0:	83 e3 02             	and    $0x2,%ebx
  800dc3:	89 da                	mov    %ebx,%edx
  800dc5:	83 ca 18             	or     $0x18,%edx
  800dc8:	a8 18                	test   $0x18,%al
  800dca:	0f 45 da             	cmovne %edx,%ebx
  800dcd:	c1 e6 0c             	shl    $0xc,%esi
  800dd0:	83 e0 1a             	and    $0x1a,%eax
  800dd3:	83 f8 02             	cmp    $0x2,%eax
  800dd6:	74 32                	je     800e0a <dup_or_share+0x66>
  800dd8:	83 ec 0c             	sub    $0xc,%esp
  800ddb:	53                   	push   %ebx
  800ddc:	56                   	push   %esi
  800ddd:	57                   	push   %edi
  800dde:	56                   	push   %esi
  800ddf:	6a 00                	push   $0x0
  800de1:	e8 d5 fd ff ff       	call   800bbb <sys_page_map>
  800de6:	83 c4 20             	add    $0x20,%esp
  800de9:	85 c0                	test   %eax,%eax
  800deb:	78 08                	js     800df5 <dup_or_share+0x51>
  800ded:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800df0:	5b                   	pop    %ebx
  800df1:	5e                   	pop    %esi
  800df2:	5f                   	pop    %edi
  800df3:	5d                   	pop    %ebp
  800df4:	c3                   	ret
  800df5:	50                   	push   %eax
  800df6:	68 5c 15 80 00       	push   $0x80155c
  800dfb:	68 84 00 00 00       	push   $0x84
  800e00:	68 1a 17 80 00       	push   $0x80171a
  800e05:	e8 39 f3 ff ff       	call   800143 <_panic>
  800e0a:	83 ec 04             	sub    $0x4,%esp
  800e0d:	53                   	push   %ebx
  800e0e:	56                   	push   %esi
  800e0f:	57                   	push   %edi
  800e10:	e8 82 fd ff ff       	call   800b97 <sys_page_alloc>
  800e15:	83 c4 10             	add    $0x10,%esp
  800e18:	85 c0                	test   %eax,%eax
  800e1a:	78 57                	js     800e73 <dup_or_share+0xcf>
  800e1c:	83 ec 0c             	sub    $0xc,%esp
  800e1f:	53                   	push   %ebx
  800e20:	68 00 00 40 00       	push   $0x400000
  800e25:	6a 00                	push   $0x0
  800e27:	56                   	push   %esi
  800e28:	57                   	push   %edi
  800e29:	e8 8d fd ff ff       	call   800bbb <sys_page_map>
  800e2e:	83 c4 20             	add    $0x20,%esp
  800e31:	85 c0                	test   %eax,%eax
  800e33:	78 53                	js     800e88 <dup_or_share+0xe4>
  800e35:	83 ec 04             	sub    $0x4,%esp
  800e38:	68 00 10 00 00       	push   $0x1000
  800e3d:	56                   	push   %esi
  800e3e:	68 00 00 40 00       	push   $0x400000
  800e43:	e8 a5 fa ff ff       	call   8008ed <memmove>
  800e48:	83 c4 08             	add    $0x8,%esp
  800e4b:	68 00 00 40 00       	push   $0x400000
  800e50:	6a 00                	push   $0x0
  800e52:	e8 8a fd ff ff       	call   800be1 <sys_page_unmap>
  800e57:	83 c4 10             	add    $0x10,%esp
  800e5a:	85 c0                	test   %eax,%eax
  800e5c:	79 8f                	jns    800ded <dup_or_share+0x49>
  800e5e:	50                   	push   %eax
  800e5f:	68 64 17 80 00       	push   $0x801764
  800e64:	68 8d 00 00 00       	push   $0x8d
  800e69:	68 1a 17 80 00       	push   $0x80171a
  800e6e:	e8 d0 f2 ff ff       	call   800143 <_panic>
  800e73:	50                   	push   %eax
  800e74:	68 7c 15 80 00       	push   $0x80157c
  800e79:	68 88 00 00 00       	push   $0x88
  800e7e:	68 1a 17 80 00       	push   $0x80171a
  800e83:	e8 bb f2 ff ff       	call   800143 <_panic>
  800e88:	50                   	push   %eax
  800e89:	68 5c 15 80 00       	push   $0x80155c
  800e8e:	68 8a 00 00 00       	push   $0x8a
  800e93:	68 1a 17 80 00       	push   $0x80171a
  800e98:	e8 a6 f2 ff ff       	call   800143 <_panic>

00800e9d <pgfault>:
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
  800ea0:	53                   	push   %ebx
  800ea1:	83 ec 08             	sub    $0x8,%esp
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8b 18                	mov    (%eax),%ebx
  800ea9:	89 d8                	mov    %ebx,%eax
  800eab:	c1 e8 0c             	shr    $0xc,%eax
  800eae:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800eb5:	6a 07                	push   $0x7
  800eb7:	68 00 f0 7f 00       	push   $0x7ff000
  800ebc:	6a 00                	push   $0x0
  800ebe:	e8 d4 fc ff ff       	call   800b97 <sys_page_alloc>
  800ec3:	83 c4 10             	add    $0x10,%esp
  800ec6:	85 c0                	test   %eax,%eax
  800ec8:	78 51                	js     800f1b <pgfault+0x7e>
  800eca:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800ed0:	83 ec 04             	sub    $0x4,%esp
  800ed3:	68 00 10 00 00       	push   $0x1000
  800ed8:	53                   	push   %ebx
  800ed9:	68 00 f0 7f 00       	push   $0x7ff000
  800ede:	e8 0a fa ff ff       	call   8008ed <memmove>
  800ee3:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800eea:	53                   	push   %ebx
  800eeb:	6a 00                	push   $0x0
  800eed:	68 00 f0 7f 00       	push   $0x7ff000
  800ef2:	6a 00                	push   $0x0
  800ef4:	e8 c2 fc ff ff       	call   800bbb <sys_page_map>
  800ef9:	83 c4 20             	add    $0x20,%esp
  800efc:	85 c0                	test   %eax,%eax
  800efe:	78 2d                	js     800f2d <pgfault+0x90>
  800f00:	83 ec 08             	sub    $0x8,%esp
  800f03:	68 00 f0 7f 00       	push   $0x7ff000
  800f08:	6a 00                	push   $0x0
  800f0a:	e8 d2 fc ff ff       	call   800be1 <sys_page_unmap>
  800f0f:	83 c4 10             	add    $0x10,%esp
  800f12:	85 c0                	test   %eax,%eax
  800f14:	78 29                	js     800f3f <pgfault+0xa2>
  800f16:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f19:	c9                   	leave
  800f1a:	c3                   	ret
  800f1b:	50                   	push   %eax
  800f1c:	68 25 17 80 00       	push   $0x801725
  800f21:	6a 27                	push   $0x27
  800f23:	68 1a 17 80 00       	push   $0x80171a
  800f28:	e8 16 f2 ff ff       	call   800143 <_panic>
  800f2d:	50                   	push   %eax
  800f2e:	68 41 17 80 00       	push   $0x801741
  800f33:	6a 2c                	push   $0x2c
  800f35:	68 1a 17 80 00       	push   $0x80171a
  800f3a:	e8 04 f2 ff ff       	call   800143 <_panic>
  800f3f:	50                   	push   %eax
  800f40:	68 5b 17 80 00       	push   $0x80175b
  800f45:	6a 2f                	push   $0x2f
  800f47:	68 1a 17 80 00       	push   $0x80171a
  800f4c:	e8 f2 f1 ff ff       	call   800143 <_panic>

00800f51 <fork_v0>:
  800f51:	55                   	push   %ebp
  800f52:	89 e5                	mov    %esp,%ebp
  800f54:	56                   	push   %esi
  800f55:	53                   	push   %ebx
  800f56:	b8 07 00 00 00       	mov    $0x7,%eax
  800f5b:	cd 30                	int    $0x30
  800f5d:	89 c6                	mov    %eax,%esi
  800f5f:	85 c0                	test   %eax,%eax
  800f61:	78 20                	js     800f83 <fork_v0+0x32>
  800f63:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f68:	75 39                	jne    800fa3 <fork_v0+0x52>
  800f6a:	e8 dd fb ff ff       	call   800b4c <sys_getenvid>
  800f6f:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f74:	c1 e0 07             	shl    $0x7,%eax
  800f77:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f7c:	a3 08 20 80 00       	mov    %eax,0x802008
  800f81:	eb 54                	jmp    800fd7 <fork_v0+0x86>
  800f83:	50                   	push   %eax
  800f84:	68 77 17 80 00       	push   $0x801777
  800f89:	68 a2 00 00 00       	push   $0xa2
  800f8e:	68 1a 17 80 00       	push   $0x80171a
  800f93:	e8 ab f1 ff ff       	call   800143 <_panic>
  800f98:	83 c3 01             	add    $0x1,%ebx
  800f9b:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800fa1:	74 22                	je     800fc5 <fork_v0+0x74>
  800fa3:	89 d8                	mov    %ebx,%eax
  800fa5:	c1 e8 0a             	shr    $0xa,%eax
  800fa8:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800faf:	f7 d0                	not    %eax
  800fb1:	a8 05                	test   $0x5,%al
  800fb3:	75 e3                	jne    800f98 <fork_v0+0x47>
  800fb5:	b9 07 00 00 00       	mov    $0x7,%ecx
  800fba:	89 da                	mov    %ebx,%edx
  800fbc:	89 f0                	mov    %esi,%eax
  800fbe:	e8 e1 fd ff ff       	call   800da4 <dup_or_share>
  800fc3:	eb d3                	jmp    800f98 <fork_v0+0x47>
  800fc5:	83 ec 08             	sub    $0x8,%esp
  800fc8:	6a 02                	push   $0x2
  800fca:	56                   	push   %esi
  800fcb:	e8 34 fc ff ff       	call   800c04 <sys_env_set_status>
  800fd0:	83 c4 10             	add    $0x10,%esp
  800fd3:	85 c0                	test   %eax,%eax
  800fd5:	78 09                	js     800fe0 <fork_v0+0x8f>
  800fd7:	89 f0                	mov    %esi,%eax
  800fd9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800fdc:	5b                   	pop    %ebx
  800fdd:	5e                   	pop    %esi
  800fde:	5d                   	pop    %ebp
  800fdf:	c3                   	ret
  800fe0:	50                   	push   %eax
  800fe1:	68 87 17 80 00       	push   $0x801787
  800fe6:	68 b8 00 00 00       	push   $0xb8
  800feb:	68 1a 17 80 00       	push   $0x80171a
  800ff0:	e8 4e f1 ff ff       	call   800143 <_panic>

00800ff5 <fork>:
  800ff5:	55                   	push   %ebp
  800ff6:	89 e5                	mov    %esp,%ebp
  800ff8:	57                   	push   %edi
  800ff9:	56                   	push   %esi
  800ffa:	53                   	push   %ebx
  800ffb:	83 ec 18             	sub    $0x18,%esp
  800ffe:	68 9d 0e 80 00       	push   $0x800e9d
  801003:	e8 4b 01 00 00       	call   801153 <set_pgfault_handler>
  801008:	e8 3f fb ff ff       	call   800b4c <sys_getenvid>
  80100d:	89 04 24             	mov    %eax,(%esp)
  801010:	e8 7c fc ff ff       	call   800c91 <sys_env_get_priority>
  801015:	89 c7                	mov    %eax,%edi
  801017:	b8 07 00 00 00       	mov    $0x7,%eax
  80101c:	cd 30                	int    $0x30
  80101e:	89 c6                	mov    %eax,%esi
  801020:	83 c4 10             	add    $0x10,%esp
  801023:	85 c0                	test   %eax,%eax
  801025:	78 35                	js     80105c <fork+0x67>
  801027:	bb 00 00 00 00       	mov    $0x0,%ebx
  80102c:	75 56                	jne    801084 <fork+0x8f>
  80102e:	e8 19 fb ff ff       	call   800b4c <sys_getenvid>
  801033:	25 ff 03 00 00       	and    $0x3ff,%eax
  801038:	c1 e0 07             	shl    $0x7,%eax
  80103b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801040:	a3 08 20 80 00       	mov    %eax,0x802008
  801045:	e8 02 fb ff ff       	call   800b4c <sys_getenvid>
  80104a:	83 ec 08             	sub    $0x8,%esp
  80104d:	57                   	push   %edi
  80104e:	50                   	push   %eax
  80104f:	e8 5f fc ff ff       	call   800cb3 <sys_env_set_priority>
  801054:	83 c4 10             	add    $0x10,%esp
  801057:	e9 94 00 00 00       	jmp    8010f0 <fork+0xfb>
  80105c:	50                   	push   %eax
  80105d:	68 77 17 80 00       	push   $0x801777
  801062:	68 d5 00 00 00       	push   $0xd5
  801067:	68 1a 17 80 00       	push   $0x80171a
  80106c:	e8 d2 f0 ff ff       	call   800143 <_panic>
  801071:	83 c3 01             	add    $0x1,%ebx
  801074:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  80107a:	74 32                	je     8010ae <fork+0xb9>
  80107c:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801082:	74 ed                	je     801071 <fork+0x7c>
  801084:	89 d8                	mov    %ebx,%eax
  801086:	c1 e8 0a             	shr    $0xa,%eax
  801089:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801090:	f7 d0                	not    %eax
  801092:	a8 05                	test   $0x5,%al
  801094:	75 db                	jne    801071 <fork+0x7c>
  801096:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  80109d:	f7 d0                	not    %eax
  80109f:	a8 05                	test   $0x5,%al
  8010a1:	75 ce                	jne    801071 <fork+0x7c>
  8010a3:	89 da                	mov    %ebx,%edx
  8010a5:	89 f0                	mov    %esi,%eax
  8010a7:	e8 2a fc ff ff       	call   800cd6 <duppage>
  8010ac:	eb c3                	jmp    801071 <fork+0x7c>
  8010ae:	83 ec 04             	sub    $0x4,%esp
  8010b1:	6a 07                	push   $0x7
  8010b3:	68 00 f0 bf ee       	push   $0xeebff000
  8010b8:	56                   	push   %esi
  8010b9:	e8 d9 fa ff ff       	call   800b97 <sys_page_alloc>
  8010be:	83 c4 10             	add    $0x10,%esp
  8010c1:	85 c0                	test   %eax,%eax
  8010c3:	78 35                	js     8010fa <fork+0x105>
  8010c5:	a1 08 20 80 00       	mov    0x802008,%eax
  8010ca:	8b 40 64             	mov    0x64(%eax),%eax
  8010cd:	83 ec 08             	sub    $0x8,%esp
  8010d0:	50                   	push   %eax
  8010d1:	56                   	push   %esi
  8010d2:	e8 50 fb ff ff       	call   800c27 <sys_env_set_pgfault_upcall>
  8010d7:	83 c4 10             	add    $0x10,%esp
  8010da:	85 c0                	test   %eax,%eax
  8010dc:	78 31                	js     80110f <fork+0x11a>
  8010de:	83 ec 08             	sub    $0x8,%esp
  8010e1:	6a 02                	push   $0x2
  8010e3:	56                   	push   %esi
  8010e4:	e8 1b fb ff ff       	call   800c04 <sys_env_set_status>
  8010e9:	83 c4 10             	add    $0x10,%esp
  8010ec:	85 c0                	test   %eax,%eax
  8010ee:	78 34                	js     801124 <fork+0x12f>
  8010f0:	89 f0                	mov    %esi,%eax
  8010f2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8010f5:	5b                   	pop    %ebx
  8010f6:	5e                   	pop    %esi
  8010f7:	5f                   	pop    %edi
  8010f8:	5d                   	pop    %ebp
  8010f9:	c3                   	ret
  8010fa:	50                   	push   %eax
  8010fb:	68 a0 15 80 00       	push   $0x8015a0
  801100:	68 f3 00 00 00       	push   $0xf3
  801105:	68 1a 17 80 00       	push   $0x80171a
  80110a:	e8 34 f0 ff ff       	call   800143 <_panic>
  80110f:	50                   	push   %eax
  801110:	68 cc 15 80 00       	push   $0x8015cc
  801115:	68 f6 00 00 00       	push   $0xf6
  80111a:	68 1a 17 80 00       	push   $0x80171a
  80111f:	e8 1f f0 ff ff       	call   800143 <_panic>
  801124:	50                   	push   %eax
  801125:	68 87 17 80 00       	push   $0x801787
  80112a:	68 f9 00 00 00       	push   $0xf9
  80112f:	68 1a 17 80 00       	push   $0x80171a
  801134:	e8 0a f0 ff ff       	call   800143 <_panic>

00801139 <sfork>:
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 0c             	sub    $0xc,%esp
  80113f:	68 9e 17 80 00       	push   $0x80179e
  801144:	68 02 01 00 00       	push   $0x102
  801149:	68 1a 17 80 00       	push   $0x80171a
  80114e:	e8 f0 ef ff ff       	call   800143 <_panic>

00801153 <set_pgfault_handler>:
  801153:	55                   	push   %ebp
  801154:	89 e5                	mov    %esp,%ebp
  801156:	83 ec 08             	sub    $0x8,%esp
  801159:	83 3d 0c 20 80 00 00 	cmpl   $0x0,0x80200c
  801160:	74 0a                	je     80116c <set_pgfault_handler+0x19>
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	a3 0c 20 80 00       	mov    %eax,0x80200c
  80116a:	c9                   	leave
  80116b:	c3                   	ret
  80116c:	83 ec 04             	sub    $0x4,%esp
  80116f:	6a 07                	push   $0x7
  801171:	68 00 f0 bf ee       	push   $0xeebff000
  801176:	6a 00                	push   $0x0
  801178:	e8 1a fa ff ff       	call   800b97 <sys_page_alloc>
  80117d:	83 c4 10             	add    $0x10,%esp
  801180:	85 c0                	test   %eax,%eax
  801182:	78 e6                	js     80116a <set_pgfault_handler+0x17>
  801184:	83 ec 08             	sub    $0x8,%esp
  801187:	68 9c 11 80 00       	push   $0x80119c
  80118c:	6a 00                	push   $0x0
  80118e:	e8 94 fa ff ff       	call   800c27 <sys_env_set_pgfault_upcall>
  801193:	83 c4 10             	add    $0x10,%esp
  801196:	85 c0                	test   %eax,%eax
  801198:	79 c8                	jns    801162 <set_pgfault_handler+0xf>
  80119a:	eb ce                	jmp    80116a <set_pgfault_handler+0x17>

0080119c <_pgfault_upcall>:
  80119c:	54                   	push   %esp
  80119d:	a1 0c 20 80 00       	mov    0x80200c,%eax
  8011a2:	ff d0                	call   *%eax
  8011a4:	83 c4 04             	add    $0x4,%esp
  8011a7:	8b 44 24 28          	mov    0x28(%esp),%eax
  8011ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8011af:	83 eb 04             	sub    $0x4,%ebx
  8011b2:	89 03                	mov    %eax,(%ebx)
  8011b4:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  8011b8:	58                   	pop    %eax
  8011b9:	58                   	pop    %eax
  8011ba:	61                   	popa
  8011bb:	83 c4 04             	add    $0x4,%esp
  8011be:	9d                   	popf
  8011bf:	5c                   	pop    %esp
  8011c0:	c3                   	ret
  8011c1:	66 90                	xchg   %ax,%ax
  8011c3:	66 90                	xchg   %ax,%ax
  8011c5:	66 90                	xchg   %ax,%ax
  8011c7:	66 90                	xchg   %ax,%ax
  8011c9:	66 90                	xchg   %ax,%ax
  8011cb:	66 90                	xchg   %ax,%ax
  8011cd:	66 90                	xchg   %ax,%ax
  8011cf:	90                   	nop

008011d0 <__udivdi3>:
  8011d0:	f3 0f 1e fb          	endbr32
  8011d4:	55                   	push   %ebp
  8011d5:	89 e5                	mov    %esp,%ebp
  8011d7:	57                   	push   %edi
  8011d8:	56                   	push   %esi
  8011d9:	53                   	push   %ebx
  8011da:	83 ec 1c             	sub    $0x1c,%esp
  8011dd:	8b 7d 08             	mov    0x8(%ebp),%edi
  8011e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8011e6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011e9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8011ec:	85 c0                	test   %eax,%eax
  8011ee:	75 20                	jne    801210 <__udivdi3+0x40>
  8011f0:	39 de                	cmp    %ebx,%esi
  8011f2:	73 54                	jae    801248 <__udivdi3+0x78>
  8011f4:	89 f8                	mov    %edi,%eax
  8011f6:	31 ff                	xor    %edi,%edi
  8011f8:	89 f2                	mov    %esi,%edx
  8011fa:	f7 f3                	div    %ebx
  8011fc:	89 fa                	mov    %edi,%edx
  8011fe:	83 c4 1c             	add    $0x1c,%esp
  801201:	5b                   	pop    %ebx
  801202:	5e                   	pop    %esi
  801203:	5f                   	pop    %edi
  801204:	5d                   	pop    %ebp
  801205:	c3                   	ret
  801206:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80120d:	00 
  80120e:	66 90                	xchg   %ax,%ax
  801210:	39 c6                	cmp    %eax,%esi
  801212:	73 14                	jae    801228 <__udivdi3+0x58>
  801214:	31 ff                	xor    %edi,%edi
  801216:	31 c0                	xor    %eax,%eax
  801218:	89 fa                	mov    %edi,%edx
  80121a:	83 c4 1c             	add    $0x1c,%esp
  80121d:	5b                   	pop    %ebx
  80121e:	5e                   	pop    %esi
  80121f:	5f                   	pop    %edi
  801220:	5d                   	pop    %ebp
  801221:	c3                   	ret
  801222:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801228:	0f bd f8             	bsr    %eax,%edi
  80122b:	83 f7 1f             	xor    $0x1f,%edi
  80122e:	75 48                	jne    801278 <__udivdi3+0xa8>
  801230:	39 f0                	cmp    %esi,%eax
  801232:	72 07                	jb     80123b <__udivdi3+0x6b>
  801234:	31 c0                	xor    %eax,%eax
  801236:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801239:	72 dd                	jb     801218 <__udivdi3+0x48>
  80123b:	b8 01 00 00 00       	mov    $0x1,%eax
  801240:	eb d6                	jmp    801218 <__udivdi3+0x48>
  801242:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801248:	89 d9                	mov    %ebx,%ecx
  80124a:	85 db                	test   %ebx,%ebx
  80124c:	75 0b                	jne    801259 <__udivdi3+0x89>
  80124e:	b8 01 00 00 00       	mov    $0x1,%eax
  801253:	31 d2                	xor    %edx,%edx
  801255:	f7 f3                	div    %ebx
  801257:	89 c1                	mov    %eax,%ecx
  801259:	31 d2                	xor    %edx,%edx
  80125b:	89 f0                	mov    %esi,%eax
  80125d:	f7 f1                	div    %ecx
  80125f:	89 c6                	mov    %eax,%esi
  801261:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801264:	89 f7                	mov    %esi,%edi
  801266:	f7 f1                	div    %ecx
  801268:	89 fa                	mov    %edi,%edx
  80126a:	83 c4 1c             	add    $0x1c,%esp
  80126d:	5b                   	pop    %ebx
  80126e:	5e                   	pop    %esi
  80126f:	5f                   	pop    %edi
  801270:	5d                   	pop    %ebp
  801271:	c3                   	ret
  801272:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801278:	89 f9                	mov    %edi,%ecx
  80127a:	ba 20 00 00 00       	mov    $0x20,%edx
  80127f:	29 fa                	sub    %edi,%edx
  801281:	d3 e0                	shl    %cl,%eax
  801283:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801286:	89 d1                	mov    %edx,%ecx
  801288:	89 d8                	mov    %ebx,%eax
  80128a:	d3 e8                	shr    %cl,%eax
  80128c:	89 c1                	mov    %eax,%ecx
  80128e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801291:	09 c1                	or     %eax,%ecx
  801293:	89 f0                	mov    %esi,%eax
  801295:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801298:	89 f9                	mov    %edi,%ecx
  80129a:	d3 e3                	shl    %cl,%ebx
  80129c:	89 d1                	mov    %edx,%ecx
  80129e:	d3 e8                	shr    %cl,%eax
  8012a0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  8012a3:	89 f9                	mov    %edi,%ecx
  8012a5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8012a8:	d3 e6                	shl    %cl,%esi
  8012aa:	89 d1                	mov    %edx,%ecx
  8012ac:	d3 eb                	shr    %cl,%ebx
  8012ae:	09 f3                	or     %esi,%ebx
  8012b0:	89 c6                	mov    %eax,%esi
  8012b2:	89 f2                	mov    %esi,%edx
  8012b4:	89 d8                	mov    %ebx,%eax
  8012b6:	f7 75 e0             	divl   -0x20(%ebp)
  8012b9:	89 d6                	mov    %edx,%esi
  8012bb:	89 c3                	mov    %eax,%ebx
  8012bd:	f7 65 dc             	mull   -0x24(%ebp)
  8012c0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8012c3:	39 d6                	cmp    %edx,%esi
  8012c5:	72 21                	jb     8012e8 <__udivdi3+0x118>
  8012c7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8012ca:	89 f9                	mov    %edi,%ecx
  8012cc:	d3 e2                	shl    %cl,%edx
  8012ce:	39 c2                	cmp    %eax,%edx
  8012d0:	73 07                	jae    8012d9 <__udivdi3+0x109>
  8012d2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8012d5:	39 d6                	cmp    %edx,%esi
  8012d7:	74 0f                	je     8012e8 <__udivdi3+0x118>
  8012d9:	89 d8                	mov    %ebx,%eax
  8012db:	31 ff                	xor    %edi,%edi
  8012dd:	e9 36 ff ff ff       	jmp    801218 <__udivdi3+0x48>
  8012e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012e8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8012eb:	31 ff                	xor    %edi,%edi
  8012ed:	e9 26 ff ff ff       	jmp    801218 <__udivdi3+0x48>
  8012f2:	66 90                	xchg   %ax,%ax
  8012f4:	66 90                	xchg   %ax,%ax
  8012f6:	66 90                	xchg   %ax,%ax
  8012f8:	66 90                	xchg   %ax,%ax
  8012fa:	66 90                	xchg   %ax,%ax
  8012fc:	66 90                	xchg   %ax,%ax
  8012fe:	66 90                	xchg   %ax,%ax

00801300 <__umoddi3>:
  801300:	f3 0f 1e fb          	endbr32
  801304:	55                   	push   %ebp
  801305:	89 e5                	mov    %esp,%ebp
  801307:	57                   	push   %edi
  801308:	56                   	push   %esi
  801309:	53                   	push   %ebx
  80130a:	83 ec 2c             	sub    $0x2c,%esp
  80130d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  801310:	8b 45 14             	mov    0x14(%ebp),%eax
  801313:	8b 75 08             	mov    0x8(%ebp),%esi
  801316:	8b 7d 10             	mov    0x10(%ebp),%edi
  801319:	89 da                	mov    %ebx,%edx
  80131b:	85 c0                	test   %eax,%eax
  80131d:	75 19                	jne    801338 <__umoddi3+0x38>
  80131f:	39 fb                	cmp    %edi,%ebx
  801321:	73 5d                	jae    801380 <__umoddi3+0x80>
  801323:	89 f0                	mov    %esi,%eax
  801325:	f7 f7                	div    %edi
  801327:	89 d0                	mov    %edx,%eax
  801329:	31 d2                	xor    %edx,%edx
  80132b:	83 c4 2c             	add    $0x2c,%esp
  80132e:	5b                   	pop    %ebx
  80132f:	5e                   	pop    %esi
  801330:	5f                   	pop    %edi
  801331:	5d                   	pop    %ebp
  801332:	c3                   	ret
  801333:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801338:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80133b:	39 c3                	cmp    %eax,%ebx
  80133d:	73 11                	jae    801350 <__umoddi3+0x50>
  80133f:	89 f0                	mov    %esi,%eax
  801341:	83 c4 2c             	add    $0x2c,%esp
  801344:	5b                   	pop    %ebx
  801345:	5e                   	pop    %esi
  801346:	5f                   	pop    %edi
  801347:	5d                   	pop    %ebp
  801348:	c3                   	ret
  801349:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801350:	0f bd c8             	bsr    %eax,%ecx
  801353:	83 f1 1f             	xor    $0x1f,%ecx
  801356:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801359:	75 45                	jne    8013a0 <__umoddi3+0xa0>
  80135b:	39 d8                	cmp    %ebx,%eax
  80135d:	0f 82 d5 00 00 00    	jb     801438 <__umoddi3+0x138>
  801363:	39 fe                	cmp    %edi,%esi
  801365:	0f 83 cd 00 00 00    	jae    801438 <__umoddi3+0x138>
  80136b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80136e:	83 c4 2c             	add    $0x2c,%esp
  801371:	5b                   	pop    %ebx
  801372:	5e                   	pop    %esi
  801373:	5f                   	pop    %edi
  801374:	5d                   	pop    %ebp
  801375:	c3                   	ret
  801376:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80137d:	00 
  80137e:	66 90                	xchg   %ax,%ax
  801380:	89 f9                	mov    %edi,%ecx
  801382:	85 ff                	test   %edi,%edi
  801384:	75 0b                	jne    801391 <__umoddi3+0x91>
  801386:	b8 01 00 00 00       	mov    $0x1,%eax
  80138b:	31 d2                	xor    %edx,%edx
  80138d:	f7 f7                	div    %edi
  80138f:	89 c1                	mov    %eax,%ecx
  801391:	89 d8                	mov    %ebx,%eax
  801393:	31 d2                	xor    %edx,%edx
  801395:	f7 f1                	div    %ecx
  801397:	89 f0                	mov    %esi,%eax
  801399:	f7 f1                	div    %ecx
  80139b:	eb 8a                	jmp    801327 <__umoddi3+0x27>
  80139d:	8d 76 00             	lea    0x0(%esi),%esi
  8013a0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8013a3:	ba 20 00 00 00       	mov    $0x20,%edx
  8013a8:	29 ca                	sub    %ecx,%edx
  8013aa:	d3 e0                	shl    %cl,%eax
  8013ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8013af:	89 d1                	mov    %edx,%ecx
  8013b1:	89 f8                	mov    %edi,%eax
  8013b3:	d3 e8                	shr    %cl,%eax
  8013b5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8013b8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013bc:	89 c2                	mov    %eax,%edx
  8013be:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8013c1:	d3 e7                	shl    %cl,%edi
  8013c3:	09 c2                	or     %eax,%edx
  8013c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013c8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  8013cb:	89 f7                	mov    %esi,%edi
  8013cd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8013d0:	89 da                	mov    %ebx,%edx
  8013d2:	89 c1                	mov    %eax,%ecx
  8013d4:	d3 ea                	shr    %cl,%edx
  8013d6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013da:	d3 e3                	shl    %cl,%ebx
  8013dc:	89 c1                	mov    %eax,%ecx
  8013de:	d3 ef                	shr    %cl,%edi
  8013e0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013e4:	89 f8                	mov    %edi,%eax
  8013e6:	d3 e6                	shl    %cl,%esi
  8013e8:	09 d8                	or     %ebx,%eax
  8013ea:	f7 75 dc             	divl   -0x24(%ebp)
  8013ed:	89 d3                	mov    %edx,%ebx
  8013ef:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8013f2:	89 f7                	mov    %esi,%edi
  8013f4:	f7 65 d8             	mull   -0x28(%ebp)
  8013f7:	89 c6                	mov    %eax,%esi
  8013f9:	89 d1                	mov    %edx,%ecx
  8013fb:	39 d3                	cmp    %edx,%ebx
  8013fd:	72 06                	jb     801405 <__umoddi3+0x105>
  8013ff:	75 0e                	jne    80140f <__umoddi3+0x10f>
  801401:	39 c7                	cmp    %eax,%edi
  801403:	73 0a                	jae    80140f <__umoddi3+0x10f>
  801405:	2b 45 d8             	sub    -0x28(%ebp),%eax
  801408:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  80140b:	89 d1                	mov    %edx,%ecx
  80140d:	89 c6                	mov    %eax,%esi
  80140f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801412:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801415:	29 f0                	sub    %esi,%eax
  801417:	19 cb                	sbb    %ecx,%ebx
  801419:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80141d:	89 da                	mov    %ebx,%edx
  80141f:	d3 e2                	shl    %cl,%edx
  801421:	89 f9                	mov    %edi,%ecx
  801423:	d3 e8                	shr    %cl,%eax
  801425:	d3 eb                	shr    %cl,%ebx
  801427:	09 d0                	or     %edx,%eax
  801429:	89 da                	mov    %ebx,%edx
  80142b:	83 c4 2c             	add    $0x2c,%esp
  80142e:	5b                   	pop    %ebx
  80142f:	5e                   	pop    %esi
  801430:	5f                   	pop    %edi
  801431:	5d                   	pop    %ebp
  801432:	c3                   	ret
  801433:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801438:	89 da                	mov    %ebx,%edx
  80143a:	29 fe                	sub    %edi,%esi
  80143c:	19 c2                	sbb    %eax,%edx
  80143e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801441:	e9 25 ff ff ff       	jmp    80136b <__umoddi3+0x6b>
