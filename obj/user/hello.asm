
obj/user/hello:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 2d 00 00 00       	call   80005e <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 14             	sub    $0x14,%esp
  800039:	68 e0 0e 80 00       	push   $0x800ee0
  80003e:	e8 0c 01 00 00       	call   80014f <cprintf>
  800043:	a1 04 20 80 00       	mov    0x802004,%eax
  800048:	8b 40 48             	mov    0x48(%eax),%eax
  80004b:	83 c4 08             	add    $0x8,%esp
  80004e:	50                   	push   %eax
  80004f:	68 ee 0e 80 00       	push   $0x800eee
  800054:	e8 f6 00 00 00       	call   80014f <cprintf>
  800059:	83 c4 10             	add    $0x10,%esp
  80005c:	c9                   	leave
  80005d:	c3                   	ret

0080005e <libmain>:
  80005e:	55                   	push   %ebp
  80005f:	89 e5                	mov    %esp,%ebp
  800061:	56                   	push   %esi
  800062:	53                   	push   %ebx
  800063:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800066:	8b 75 0c             	mov    0xc(%ebp),%esi
  800069:	e8 0f 0a 00 00       	call   800a7d <sys_getenvid>
  80006e:	85 c0                	test   %eax,%eax
  800070:	78 12                	js     800084 <libmain+0x26>
  800072:	25 ff 03 00 00       	and    $0x3ff,%eax
  800077:	c1 e0 07             	shl    $0x7,%eax
  80007a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007f:	a3 04 20 80 00       	mov    %eax,0x802004
  800084:	85 db                	test   %ebx,%ebx
  800086:	7e 07                	jle    80008f <libmain+0x31>
  800088:	8b 06                	mov    (%esi),%eax
  80008a:	a3 00 20 80 00       	mov    %eax,0x802000
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	56                   	push   %esi
  800093:	53                   	push   %ebx
  800094:	e8 9a ff ff ff       	call   800033 <umain>
  800099:	e8 0a 00 00 00       	call   8000a8 <exit>
  80009e:	83 c4 10             	add    $0x10,%esp
  8000a1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000a4:	5b                   	pop    %ebx
  8000a5:	5e                   	pop    %esi
  8000a6:	5d                   	pop    %ebp
  8000a7:	c3                   	ret

008000a8 <exit>:
  8000a8:	55                   	push   %ebp
  8000a9:	89 e5                	mov    %esp,%ebp
  8000ab:	83 ec 14             	sub    $0x14,%esp
  8000ae:	6a 00                	push   $0x0
  8000b0:	e8 a6 09 00 00       	call   800a5b <sys_env_destroy>
  8000b5:	83 c4 10             	add    $0x10,%esp
  8000b8:	c9                   	leave
  8000b9:	c3                   	ret

008000ba <putch>:
  8000ba:	55                   	push   %ebp
  8000bb:	89 e5                	mov    %esp,%ebp
  8000bd:	53                   	push   %ebx
  8000be:	83 ec 04             	sub    $0x4,%esp
  8000c1:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000c4:	8b 13                	mov    (%ebx),%edx
  8000c6:	8d 42 01             	lea    0x1(%edx),%eax
  8000c9:	89 03                	mov    %eax,(%ebx)
  8000cb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000ce:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8000d2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8000d7:	74 09                	je     8000e2 <putch+0x28>
  8000d9:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8000dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000e0:	c9                   	leave
  8000e1:	c3                   	ret
  8000e2:	83 ec 08             	sub    $0x8,%esp
  8000e5:	68 ff 00 00 00       	push   $0xff
  8000ea:	8d 43 08             	lea    0x8(%ebx),%eax
  8000ed:	50                   	push   %eax
  8000ee:	e8 1e 09 00 00       	call   800a11 <sys_cputs>
  8000f3:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8000f9:	83 c4 10             	add    $0x10,%esp
  8000fc:	eb db                	jmp    8000d9 <putch+0x1f>

008000fe <vcprintf>:
  8000fe:	55                   	push   %ebp
  8000ff:	89 e5                	mov    %esp,%ebp
  800101:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800107:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80010e:	00 00 00 
  800111:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800118:	00 00 00 
  80011b:	ff 75 0c             	push   0xc(%ebp)
  80011e:	ff 75 08             	push   0x8(%ebp)
  800121:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800127:	50                   	push   %eax
  800128:	68 ba 00 80 00       	push   $0x8000ba
  80012d:	e8 74 01 00 00       	call   8002a6 <vprintfmt>
  800132:	83 c4 08             	add    $0x8,%esp
  800135:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80013b:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800141:	50                   	push   %eax
  800142:	e8 ca 08 00 00       	call   800a11 <sys_cputs>
  800147:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80014d:	c9                   	leave
  80014e:	c3                   	ret

0080014f <cprintf>:
  80014f:	55                   	push   %ebp
  800150:	89 e5                	mov    %esp,%ebp
  800152:	83 ec 10             	sub    $0x10,%esp
  800155:	8d 45 0c             	lea    0xc(%ebp),%eax
  800158:	50                   	push   %eax
  800159:	ff 75 08             	push   0x8(%ebp)
  80015c:	e8 9d ff ff ff       	call   8000fe <vcprintf>
  800161:	c9                   	leave
  800162:	c3                   	ret

00800163 <printnum>:
  800163:	55                   	push   %ebp
  800164:	89 e5                	mov    %esp,%ebp
  800166:	57                   	push   %edi
  800167:	56                   	push   %esi
  800168:	53                   	push   %ebx
  800169:	83 ec 1c             	sub    $0x1c,%esp
  80016c:	89 c7                	mov    %eax,%edi
  80016e:	89 d6                	mov    %edx,%esi
  800170:	8b 45 08             	mov    0x8(%ebp),%eax
  800173:	8b 55 0c             	mov    0xc(%ebp),%edx
  800176:	89 d1                	mov    %edx,%ecx
  800178:	89 c2                	mov    %eax,%edx
  80017a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80017d:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800180:	8b 45 10             	mov    0x10(%ebp),%eax
  800183:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800186:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800189:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800190:	39 c2                	cmp    %eax,%edx
  800192:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800195:	72 3e                	jb     8001d5 <printnum+0x72>
  800197:	83 ec 0c             	sub    $0xc,%esp
  80019a:	ff 75 18             	push   0x18(%ebp)
  80019d:	83 eb 01             	sub    $0x1,%ebx
  8001a0:	53                   	push   %ebx
  8001a1:	50                   	push   %eax
  8001a2:	83 ec 08             	sub    $0x8,%esp
  8001a5:	ff 75 e4             	push   -0x1c(%ebp)
  8001a8:	ff 75 e0             	push   -0x20(%ebp)
  8001ab:	ff 75 dc             	push   -0x24(%ebp)
  8001ae:	ff 75 d8             	push   -0x28(%ebp)
  8001b1:	e8 9a 0a 00 00       	call   800c50 <__udivdi3>
  8001b6:	83 c4 18             	add    $0x18,%esp
  8001b9:	52                   	push   %edx
  8001ba:	50                   	push   %eax
  8001bb:	89 f2                	mov    %esi,%edx
  8001bd:	89 f8                	mov    %edi,%eax
  8001bf:	e8 9f ff ff ff       	call   800163 <printnum>
  8001c4:	83 c4 20             	add    $0x20,%esp
  8001c7:	eb 13                	jmp    8001dc <printnum+0x79>
  8001c9:	83 ec 08             	sub    $0x8,%esp
  8001cc:	56                   	push   %esi
  8001cd:	ff 75 18             	push   0x18(%ebp)
  8001d0:	ff d7                	call   *%edi
  8001d2:	83 c4 10             	add    $0x10,%esp
  8001d5:	83 eb 01             	sub    $0x1,%ebx
  8001d8:	85 db                	test   %ebx,%ebx
  8001da:	7f ed                	jg     8001c9 <printnum+0x66>
  8001dc:	83 ec 08             	sub    $0x8,%esp
  8001df:	56                   	push   %esi
  8001e0:	83 ec 04             	sub    $0x4,%esp
  8001e3:	ff 75 e4             	push   -0x1c(%ebp)
  8001e6:	ff 75 e0             	push   -0x20(%ebp)
  8001e9:	ff 75 dc             	push   -0x24(%ebp)
  8001ec:	ff 75 d8             	push   -0x28(%ebp)
  8001ef:	e8 8c 0b 00 00       	call   800d80 <__umoddi3>
  8001f4:	83 c4 14             	add    $0x14,%esp
  8001f7:	0f be 80 0f 0f 80 00 	movsbl 0x800f0f(%eax),%eax
  8001fe:	50                   	push   %eax
  8001ff:	ff d7                	call   *%edi
  800201:	83 c4 10             	add    $0x10,%esp
  800204:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800207:	5b                   	pop    %ebx
  800208:	5e                   	pop    %esi
  800209:	5f                   	pop    %edi
  80020a:	5d                   	pop    %ebp
  80020b:	c3                   	ret

0080020c <getuint>:
  80020c:	83 fa 01             	cmp    $0x1,%edx
  80020f:	7f 13                	jg     800224 <getuint+0x18>
  800211:	85 d2                	test   %edx,%edx
  800213:	74 1c                	je     800231 <getuint+0x25>
  800215:	8b 10                	mov    (%eax),%edx
  800217:	8d 4a 04             	lea    0x4(%edx),%ecx
  80021a:	89 08                	mov    %ecx,(%eax)
  80021c:	8b 02                	mov    (%edx),%eax
  80021e:	ba 00 00 00 00       	mov    $0x0,%edx
  800223:	c3                   	ret
  800224:	8b 10                	mov    (%eax),%edx
  800226:	8d 4a 08             	lea    0x8(%edx),%ecx
  800229:	89 08                	mov    %ecx,(%eax)
  80022b:	8b 02                	mov    (%edx),%eax
  80022d:	8b 52 04             	mov    0x4(%edx),%edx
  800230:	c3                   	ret
  800231:	8b 10                	mov    (%eax),%edx
  800233:	8d 4a 04             	lea    0x4(%edx),%ecx
  800236:	89 08                	mov    %ecx,(%eax)
  800238:	8b 02                	mov    (%edx),%eax
  80023a:	ba 00 00 00 00       	mov    $0x0,%edx
  80023f:	c3                   	ret

00800240 <getint>:
  800240:	83 fa 01             	cmp    $0x1,%edx
  800243:	7f 0f                	jg     800254 <getint+0x14>
  800245:	85 d2                	test   %edx,%edx
  800247:	74 18                	je     800261 <getint+0x21>
  800249:	8b 10                	mov    (%eax),%edx
  80024b:	8d 4a 04             	lea    0x4(%edx),%ecx
  80024e:	89 08                	mov    %ecx,(%eax)
  800250:	8b 02                	mov    (%edx),%eax
  800252:	99                   	cltd
  800253:	c3                   	ret
  800254:	8b 10                	mov    (%eax),%edx
  800256:	8d 4a 08             	lea    0x8(%edx),%ecx
  800259:	89 08                	mov    %ecx,(%eax)
  80025b:	8b 02                	mov    (%edx),%eax
  80025d:	8b 52 04             	mov    0x4(%edx),%edx
  800260:	c3                   	ret
  800261:	8b 10                	mov    (%eax),%edx
  800263:	8d 4a 04             	lea    0x4(%edx),%ecx
  800266:	89 08                	mov    %ecx,(%eax)
  800268:	8b 02                	mov    (%edx),%eax
  80026a:	99                   	cltd
  80026b:	c3                   	ret

0080026c <sprintputch>:
  80026c:	55                   	push   %ebp
  80026d:	89 e5                	mov    %esp,%ebp
  80026f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800272:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800276:	8b 10                	mov    (%eax),%edx
  800278:	3b 50 04             	cmp    0x4(%eax),%edx
  80027b:	73 0a                	jae    800287 <sprintputch+0x1b>
  80027d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800280:	89 08                	mov    %ecx,(%eax)
  800282:	8b 45 08             	mov    0x8(%ebp),%eax
  800285:	88 02                	mov    %al,(%edx)
  800287:	5d                   	pop    %ebp
  800288:	c3                   	ret

00800289 <printfmt>:
  800289:	55                   	push   %ebp
  80028a:	89 e5                	mov    %esp,%ebp
  80028c:	83 ec 08             	sub    $0x8,%esp
  80028f:	8d 45 14             	lea    0x14(%ebp),%eax
  800292:	50                   	push   %eax
  800293:	ff 75 10             	push   0x10(%ebp)
  800296:	ff 75 0c             	push   0xc(%ebp)
  800299:	ff 75 08             	push   0x8(%ebp)
  80029c:	e8 05 00 00 00       	call   8002a6 <vprintfmt>
  8002a1:	83 c4 10             	add    $0x10,%esp
  8002a4:	c9                   	leave
  8002a5:	c3                   	ret

008002a6 <vprintfmt>:
  8002a6:	55                   	push   %ebp
  8002a7:	89 e5                	mov    %esp,%ebp
  8002a9:	57                   	push   %edi
  8002aa:	56                   	push   %esi
  8002ab:	53                   	push   %ebx
  8002ac:	83 ec 2c             	sub    $0x2c,%esp
  8002af:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002b2:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002b5:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002b8:	eb 0a                	jmp    8002c4 <vprintfmt+0x1e>
  8002ba:	83 ec 08             	sub    $0x8,%esp
  8002bd:	56                   	push   %esi
  8002be:	50                   	push   %eax
  8002bf:	ff d3                	call   *%ebx
  8002c1:	83 c4 10             	add    $0x10,%esp
  8002c4:	83 c7 01             	add    $0x1,%edi
  8002c7:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8002cb:	83 f8 25             	cmp    $0x25,%eax
  8002ce:	74 0c                	je     8002dc <vprintfmt+0x36>
  8002d0:	85 c0                	test   %eax,%eax
  8002d2:	75 e6                	jne    8002ba <vprintfmt+0x14>
  8002d4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002d7:	5b                   	pop    %ebx
  8002d8:	5e                   	pop    %esi
  8002d9:	5f                   	pop    %edi
  8002da:	5d                   	pop    %ebp
  8002db:	c3                   	ret
  8002dc:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8002e0:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8002e7:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8002ee:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8002f5:	b9 00 00 00 00       	mov    $0x0,%ecx
  8002fa:	8d 47 01             	lea    0x1(%edi),%eax
  8002fd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800300:	0f b6 17             	movzbl (%edi),%edx
  800303:	8d 42 dd             	lea    -0x23(%edx),%eax
  800306:	3c 55                	cmp    $0x55,%al
  800308:	0f 87 c3 02 00 00    	ja     8005d1 <vprintfmt+0x32b>
  80030e:	0f b6 c0             	movzbl %al,%eax
  800311:	ff 24 85 00 10 80 00 	jmp    *0x801000(,%eax,4)
  800318:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80031b:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80031f:	eb d9                	jmp    8002fa <vprintfmt+0x54>
  800321:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800324:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800328:	eb d0                	jmp    8002fa <vprintfmt+0x54>
  80032a:	0f b6 d2             	movzbl %dl,%edx
  80032d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800330:	b8 00 00 00 00       	mov    $0x0,%eax
  800335:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800338:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80033b:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80033f:	0f be 17             	movsbl (%edi),%edx
  800342:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800345:	83 f9 09             	cmp    $0x9,%ecx
  800348:	77 52                	ja     80039c <vprintfmt+0xf6>
  80034a:	83 c7 01             	add    $0x1,%edi
  80034d:	eb e9                	jmp    800338 <vprintfmt+0x92>
  80034f:	8b 45 14             	mov    0x14(%ebp),%eax
  800352:	8d 50 04             	lea    0x4(%eax),%edx
  800355:	89 55 14             	mov    %edx,0x14(%ebp)
  800358:	8b 00                	mov    (%eax),%eax
  80035a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80035d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800360:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800364:	79 94                	jns    8002fa <vprintfmt+0x54>
  800366:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800369:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80036c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800373:	eb 85                	jmp    8002fa <vprintfmt+0x54>
  800375:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800378:	85 d2                	test   %edx,%edx
  80037a:	b8 00 00 00 00       	mov    $0x0,%eax
  80037f:	0f 49 c2             	cmovns %edx,%eax
  800382:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800385:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800388:	e9 6d ff ff ff       	jmp    8002fa <vprintfmt+0x54>
  80038d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800390:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800397:	e9 5e ff ff ff       	jmp    8002fa <vprintfmt+0x54>
  80039c:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80039f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003a2:	eb bc                	jmp    800360 <vprintfmt+0xba>
  8003a4:	83 c1 01             	add    $0x1,%ecx
  8003a7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003aa:	e9 4b ff ff ff       	jmp    8002fa <vprintfmt+0x54>
  8003af:	8b 45 14             	mov    0x14(%ebp),%eax
  8003b2:	8d 50 04             	lea    0x4(%eax),%edx
  8003b5:	89 55 14             	mov    %edx,0x14(%ebp)
  8003b8:	83 ec 08             	sub    $0x8,%esp
  8003bb:	56                   	push   %esi
  8003bc:	ff 30                	push   (%eax)
  8003be:	ff d3                	call   *%ebx
  8003c0:	83 c4 10             	add    $0x10,%esp
  8003c3:	e9 a0 01 00 00       	jmp    800568 <vprintfmt+0x2c2>
  8003c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8003cb:	8d 50 04             	lea    0x4(%eax),%edx
  8003ce:	89 55 14             	mov    %edx,0x14(%ebp)
  8003d1:	8b 10                	mov    (%eax),%edx
  8003d3:	89 d0                	mov    %edx,%eax
  8003d5:	f7 d8                	neg    %eax
  8003d7:	0f 48 c2             	cmovs  %edx,%eax
  8003da:	83 f8 08             	cmp    $0x8,%eax
  8003dd:	7f 20                	jg     8003ff <vprintfmt+0x159>
  8003df:	8b 14 85 60 11 80 00 	mov    0x801160(,%eax,4),%edx
  8003e6:	85 d2                	test   %edx,%edx
  8003e8:	74 15                	je     8003ff <vprintfmt+0x159>
  8003ea:	52                   	push   %edx
  8003eb:	68 30 0f 80 00       	push   $0x800f30
  8003f0:	56                   	push   %esi
  8003f1:	53                   	push   %ebx
  8003f2:	e8 92 fe ff ff       	call   800289 <printfmt>
  8003f7:	83 c4 10             	add    $0x10,%esp
  8003fa:	e9 69 01 00 00       	jmp    800568 <vprintfmt+0x2c2>
  8003ff:	50                   	push   %eax
  800400:	68 27 0f 80 00       	push   $0x800f27
  800405:	56                   	push   %esi
  800406:	53                   	push   %ebx
  800407:	e8 7d fe ff ff       	call   800289 <printfmt>
  80040c:	83 c4 10             	add    $0x10,%esp
  80040f:	e9 54 01 00 00       	jmp    800568 <vprintfmt+0x2c2>
  800414:	8b 45 14             	mov    0x14(%ebp),%eax
  800417:	8d 50 04             	lea    0x4(%eax),%edx
  80041a:	89 55 14             	mov    %edx,0x14(%ebp)
  80041d:	8b 08                	mov    (%eax),%ecx
  80041f:	85 c9                	test   %ecx,%ecx
  800421:	b8 20 0f 80 00       	mov    $0x800f20,%eax
  800426:	0f 45 c1             	cmovne %ecx,%eax
  800429:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80042c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800430:	7e 06                	jle    800438 <vprintfmt+0x192>
  800432:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800436:	75 0b                	jne    800443 <vprintfmt+0x19d>
  800438:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80043b:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80043e:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800441:	eb 5c                	jmp    80049f <vprintfmt+0x1f9>
  800443:	83 ec 08             	sub    $0x8,%esp
  800446:	ff 75 d0             	push   -0x30(%ebp)
  800449:	ff 75 cc             	push   -0x34(%ebp)
  80044c:	e8 20 02 00 00       	call   800671 <strnlen>
  800451:	89 c2                	mov    %eax,%edx
  800453:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800456:	29 d0                	sub    %edx,%eax
  800458:	83 c4 10             	add    $0x10,%esp
  80045b:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80045f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800462:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800465:	89 c3                	mov    %eax,%ebx
  800467:	eb 0e                	jmp    800477 <vprintfmt+0x1d1>
  800469:	83 ec 08             	sub    $0x8,%esp
  80046c:	56                   	push   %esi
  80046d:	57                   	push   %edi
  80046e:	ff 55 08             	call   *0x8(%ebp)
  800471:	83 eb 01             	sub    $0x1,%ebx
  800474:	83 c4 10             	add    $0x10,%esp
  800477:	85 db                	test   %ebx,%ebx
  800479:	7f ee                	jg     800469 <vprintfmt+0x1c3>
  80047b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80047e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800481:	85 c0                	test   %eax,%eax
  800483:	ba 00 00 00 00       	mov    $0x0,%edx
  800488:	0f 49 d0             	cmovns %eax,%edx
  80048b:	29 d0                	sub    %edx,%eax
  80048d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800490:	eb a6                	jmp    800438 <vprintfmt+0x192>
  800492:	83 ec 08             	sub    $0x8,%esp
  800495:	56                   	push   %esi
  800496:	52                   	push   %edx
  800497:	ff 55 08             	call   *0x8(%ebp)
  80049a:	83 c4 10             	add    $0x10,%esp
  80049d:	89 d9                	mov    %ebx,%ecx
  80049f:	8d 59 01             	lea    0x1(%ecx),%ebx
  8004a2:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8004a6:	0f be d0             	movsbl %al,%edx
  8004a9:	85 d2                	test   %edx,%edx
  8004ab:	74 28                	je     8004d5 <vprintfmt+0x22f>
  8004ad:	85 ff                	test   %edi,%edi
  8004af:	78 05                	js     8004b6 <vprintfmt+0x210>
  8004b1:	83 ef 01             	sub    $0x1,%edi
  8004b4:	78 2e                	js     8004e4 <vprintfmt+0x23e>
  8004b6:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004ba:	74 d6                	je     800492 <vprintfmt+0x1ec>
  8004bc:	0f be c0             	movsbl %al,%eax
  8004bf:	83 e8 20             	sub    $0x20,%eax
  8004c2:	83 f8 5e             	cmp    $0x5e,%eax
  8004c5:	76 cb                	jbe    800492 <vprintfmt+0x1ec>
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	56                   	push   %esi
  8004cb:	6a 3f                	push   $0x3f
  8004cd:	ff 55 08             	call   *0x8(%ebp)
  8004d0:	83 c4 10             	add    $0x10,%esp
  8004d3:	eb c8                	jmp    80049d <vprintfmt+0x1f7>
  8004d5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004d8:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8004db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004de:	01 c7                	add    %eax,%edi
  8004e0:	29 cf                	sub    %ecx,%edi
  8004e2:	eb 13                	jmp    8004f7 <vprintfmt+0x251>
  8004e4:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004e7:	eb ef                	jmp    8004d8 <vprintfmt+0x232>
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	56                   	push   %esi
  8004ed:	6a 20                	push   $0x20
  8004ef:	ff d3                	call   *%ebx
  8004f1:	83 ef 01             	sub    $0x1,%edi
  8004f4:	83 c4 10             	add    $0x10,%esp
  8004f7:	85 ff                	test   %edi,%edi
  8004f9:	7f ee                	jg     8004e9 <vprintfmt+0x243>
  8004fb:	eb 6b                	jmp    800568 <vprintfmt+0x2c2>
  8004fd:	89 ca                	mov    %ecx,%edx
  8004ff:	8d 45 14             	lea    0x14(%ebp),%eax
  800502:	e8 39 fd ff ff       	call   800240 <getint>
  800507:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80050a:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80050d:	85 d2                	test   %edx,%edx
  80050f:	78 0b                	js     80051c <vprintfmt+0x276>
  800511:	89 d1                	mov    %edx,%ecx
  800513:	89 c2                	mov    %eax,%edx
  800515:	bf 0a 00 00 00       	mov    $0xa,%edi
  80051a:	eb 32                	jmp    80054e <vprintfmt+0x2a8>
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	56                   	push   %esi
  800520:	6a 2d                	push   $0x2d
  800522:	ff d3                	call   *%ebx
  800524:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800527:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80052a:	f7 da                	neg    %edx
  80052c:	83 d1 00             	adc    $0x0,%ecx
  80052f:	f7 d9                	neg    %ecx
  800531:	83 c4 10             	add    $0x10,%esp
  800534:	bf 0a 00 00 00       	mov    $0xa,%edi
  800539:	eb 13                	jmp    80054e <vprintfmt+0x2a8>
  80053b:	89 ca                	mov    %ecx,%edx
  80053d:	8d 45 14             	lea    0x14(%ebp),%eax
  800540:	e8 c7 fc ff ff       	call   80020c <getuint>
  800545:	89 d1                	mov    %edx,%ecx
  800547:	89 c2                	mov    %eax,%edx
  800549:	bf 0a 00 00 00       	mov    $0xa,%edi
  80054e:	83 ec 0c             	sub    $0xc,%esp
  800551:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800555:	50                   	push   %eax
  800556:	ff 75 e0             	push   -0x20(%ebp)
  800559:	57                   	push   %edi
  80055a:	51                   	push   %ecx
  80055b:	52                   	push   %edx
  80055c:	89 f2                	mov    %esi,%edx
  80055e:	89 d8                	mov    %ebx,%eax
  800560:	e8 fe fb ff ff       	call   800163 <printnum>
  800565:	83 c4 20             	add    $0x20,%esp
  800568:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80056b:	e9 54 fd ff ff       	jmp    8002c4 <vprintfmt+0x1e>
  800570:	89 ca                	mov    %ecx,%edx
  800572:	8d 45 14             	lea    0x14(%ebp),%eax
  800575:	e8 92 fc ff ff       	call   80020c <getuint>
  80057a:	89 d1                	mov    %edx,%ecx
  80057c:	89 c2                	mov    %eax,%edx
  80057e:	bf 08 00 00 00       	mov    $0x8,%edi
  800583:	eb c9                	jmp    80054e <vprintfmt+0x2a8>
  800585:	83 ec 08             	sub    $0x8,%esp
  800588:	56                   	push   %esi
  800589:	6a 30                	push   $0x30
  80058b:	ff d3                	call   *%ebx
  80058d:	83 c4 08             	add    $0x8,%esp
  800590:	56                   	push   %esi
  800591:	6a 78                	push   $0x78
  800593:	ff d3                	call   *%ebx
  800595:	8b 45 14             	mov    0x14(%ebp),%eax
  800598:	8d 50 04             	lea    0x4(%eax),%edx
  80059b:	89 55 14             	mov    %edx,0x14(%ebp)
  80059e:	8b 10                	mov    (%eax),%edx
  8005a0:	b9 00 00 00 00       	mov    $0x0,%ecx
  8005a5:	83 c4 10             	add    $0x10,%esp
  8005a8:	bf 10 00 00 00       	mov    $0x10,%edi
  8005ad:	eb 9f                	jmp    80054e <vprintfmt+0x2a8>
  8005af:	89 ca                	mov    %ecx,%edx
  8005b1:	8d 45 14             	lea    0x14(%ebp),%eax
  8005b4:	e8 53 fc ff ff       	call   80020c <getuint>
  8005b9:	89 d1                	mov    %edx,%ecx
  8005bb:	89 c2                	mov    %eax,%edx
  8005bd:	bf 10 00 00 00       	mov    $0x10,%edi
  8005c2:	eb 8a                	jmp    80054e <vprintfmt+0x2a8>
  8005c4:	83 ec 08             	sub    $0x8,%esp
  8005c7:	56                   	push   %esi
  8005c8:	6a 25                	push   $0x25
  8005ca:	ff d3                	call   *%ebx
  8005cc:	83 c4 10             	add    $0x10,%esp
  8005cf:	eb 97                	jmp    800568 <vprintfmt+0x2c2>
  8005d1:	83 ec 08             	sub    $0x8,%esp
  8005d4:	56                   	push   %esi
  8005d5:	6a 25                	push   $0x25
  8005d7:	ff d3                	call   *%ebx
  8005d9:	83 c4 10             	add    $0x10,%esp
  8005dc:	89 f8                	mov    %edi,%eax
  8005de:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8005e2:	74 05                	je     8005e9 <vprintfmt+0x343>
  8005e4:	83 e8 01             	sub    $0x1,%eax
  8005e7:	eb f5                	jmp    8005de <vprintfmt+0x338>
  8005e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005ec:	e9 77 ff ff ff       	jmp    800568 <vprintfmt+0x2c2>

008005f1 <vsnprintf>:
  8005f1:	55                   	push   %ebp
  8005f2:	89 e5                	mov    %esp,%ebp
  8005f4:	83 ec 18             	sub    $0x18,%esp
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005fd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800600:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800604:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800607:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80060e:	85 c0                	test   %eax,%eax
  800610:	74 26                	je     800638 <vsnprintf+0x47>
  800612:	85 d2                	test   %edx,%edx
  800614:	7e 22                	jle    800638 <vsnprintf+0x47>
  800616:	ff 75 14             	push   0x14(%ebp)
  800619:	ff 75 10             	push   0x10(%ebp)
  80061c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80061f:	50                   	push   %eax
  800620:	68 6c 02 80 00       	push   $0x80026c
  800625:	e8 7c fc ff ff       	call   8002a6 <vprintfmt>
  80062a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80062d:	c6 00 00             	movb   $0x0,(%eax)
  800630:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800633:	83 c4 10             	add    $0x10,%esp
  800636:	c9                   	leave
  800637:	c3                   	ret
  800638:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80063d:	eb f7                	jmp    800636 <vsnprintf+0x45>

0080063f <snprintf>:
  80063f:	55                   	push   %ebp
  800640:	89 e5                	mov    %esp,%ebp
  800642:	83 ec 08             	sub    $0x8,%esp
  800645:	8d 45 14             	lea    0x14(%ebp),%eax
  800648:	50                   	push   %eax
  800649:	ff 75 10             	push   0x10(%ebp)
  80064c:	ff 75 0c             	push   0xc(%ebp)
  80064f:	ff 75 08             	push   0x8(%ebp)
  800652:	e8 9a ff ff ff       	call   8005f1 <vsnprintf>
  800657:	c9                   	leave
  800658:	c3                   	ret

00800659 <strlen>:
  800659:	55                   	push   %ebp
  80065a:	89 e5                	mov    %esp,%ebp
  80065c:	8b 55 08             	mov    0x8(%ebp),%edx
  80065f:	b8 00 00 00 00       	mov    $0x0,%eax
  800664:	eb 03                	jmp    800669 <strlen+0x10>
  800666:	83 c0 01             	add    $0x1,%eax
  800669:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80066d:	75 f7                	jne    800666 <strlen+0xd>
  80066f:	5d                   	pop    %ebp
  800670:	c3                   	ret

00800671 <strnlen>:
  800671:	55                   	push   %ebp
  800672:	89 e5                	mov    %esp,%ebp
  800674:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800677:	8b 55 0c             	mov    0xc(%ebp),%edx
  80067a:	b8 00 00 00 00       	mov    $0x0,%eax
  80067f:	eb 03                	jmp    800684 <strnlen+0x13>
  800681:	83 c0 01             	add    $0x1,%eax
  800684:	39 d0                	cmp    %edx,%eax
  800686:	74 08                	je     800690 <strnlen+0x1f>
  800688:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80068c:	75 f3                	jne    800681 <strnlen+0x10>
  80068e:	89 c2                	mov    %eax,%edx
  800690:	89 d0                	mov    %edx,%eax
  800692:	5d                   	pop    %ebp
  800693:	c3                   	ret

00800694 <strcpy>:
  800694:	55                   	push   %ebp
  800695:	89 e5                	mov    %esp,%ebp
  800697:	53                   	push   %ebx
  800698:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80069b:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80069e:	b8 00 00 00 00       	mov    $0x0,%eax
  8006a3:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8006a7:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8006aa:	83 c0 01             	add    $0x1,%eax
  8006ad:	84 d2                	test   %dl,%dl
  8006af:	75 f2                	jne    8006a3 <strcpy+0xf>
  8006b1:	89 c8                	mov    %ecx,%eax
  8006b3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006b6:	c9                   	leave
  8006b7:	c3                   	ret

008006b8 <strcat>:
  8006b8:	55                   	push   %ebp
  8006b9:	89 e5                	mov    %esp,%ebp
  8006bb:	53                   	push   %ebx
  8006bc:	83 ec 10             	sub    $0x10,%esp
  8006bf:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006c2:	53                   	push   %ebx
  8006c3:	e8 91 ff ff ff       	call   800659 <strlen>
  8006c8:	83 c4 08             	add    $0x8,%esp
  8006cb:	ff 75 0c             	push   0xc(%ebp)
  8006ce:	01 d8                	add    %ebx,%eax
  8006d0:	50                   	push   %eax
  8006d1:	e8 be ff ff ff       	call   800694 <strcpy>
  8006d6:	89 d8                	mov    %ebx,%eax
  8006d8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006db:	c9                   	leave
  8006dc:	c3                   	ret

008006dd <strncpy>:
  8006dd:	55                   	push   %ebp
  8006de:	89 e5                	mov    %esp,%ebp
  8006e0:	56                   	push   %esi
  8006e1:	53                   	push   %ebx
  8006e2:	8b 75 08             	mov    0x8(%ebp),%esi
  8006e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006e8:	89 f3                	mov    %esi,%ebx
  8006ea:	03 5d 10             	add    0x10(%ebp),%ebx
  8006ed:	89 f0                	mov    %esi,%eax
  8006ef:	eb 0f                	jmp    800700 <strncpy+0x23>
  8006f1:	83 c0 01             	add    $0x1,%eax
  8006f4:	0f b6 0a             	movzbl (%edx),%ecx
  8006f7:	88 48 ff             	mov    %cl,-0x1(%eax)
  8006fa:	80 f9 01             	cmp    $0x1,%cl
  8006fd:	83 da ff             	sbb    $0xffffffff,%edx
  800700:	39 d8                	cmp    %ebx,%eax
  800702:	75 ed                	jne    8006f1 <strncpy+0x14>
  800704:	89 f0                	mov    %esi,%eax
  800706:	5b                   	pop    %ebx
  800707:	5e                   	pop    %esi
  800708:	5d                   	pop    %ebp
  800709:	c3                   	ret

0080070a <strlcpy>:
  80070a:	55                   	push   %ebp
  80070b:	89 e5                	mov    %esp,%ebp
  80070d:	56                   	push   %esi
  80070e:	53                   	push   %ebx
  80070f:	8b 75 08             	mov    0x8(%ebp),%esi
  800712:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800715:	8b 55 10             	mov    0x10(%ebp),%edx
  800718:	89 f0                	mov    %esi,%eax
  80071a:	85 d2                	test   %edx,%edx
  80071c:	74 21                	je     80073f <strlcpy+0x35>
  80071e:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800722:	89 f2                	mov    %esi,%edx
  800724:	eb 09                	jmp    80072f <strlcpy+0x25>
  800726:	83 c1 01             	add    $0x1,%ecx
  800729:	83 c2 01             	add    $0x1,%edx
  80072c:	88 5a ff             	mov    %bl,-0x1(%edx)
  80072f:	39 c2                	cmp    %eax,%edx
  800731:	74 09                	je     80073c <strlcpy+0x32>
  800733:	0f b6 19             	movzbl (%ecx),%ebx
  800736:	84 db                	test   %bl,%bl
  800738:	75 ec                	jne    800726 <strlcpy+0x1c>
  80073a:	89 d0                	mov    %edx,%eax
  80073c:	c6 00 00             	movb   $0x0,(%eax)
  80073f:	29 f0                	sub    %esi,%eax
  800741:	5b                   	pop    %ebx
  800742:	5e                   	pop    %esi
  800743:	5d                   	pop    %ebp
  800744:	c3                   	ret

00800745 <strcmp>:
  800745:	55                   	push   %ebp
  800746:	89 e5                	mov    %esp,%ebp
  800748:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80074b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074e:	eb 06                	jmp    800756 <strcmp+0x11>
  800750:	83 c1 01             	add    $0x1,%ecx
  800753:	83 c2 01             	add    $0x1,%edx
  800756:	0f b6 01             	movzbl (%ecx),%eax
  800759:	84 c0                	test   %al,%al
  80075b:	74 04                	je     800761 <strcmp+0x1c>
  80075d:	3a 02                	cmp    (%edx),%al
  80075f:	74 ef                	je     800750 <strcmp+0xb>
  800761:	0f b6 c0             	movzbl %al,%eax
  800764:	0f b6 12             	movzbl (%edx),%edx
  800767:	29 d0                	sub    %edx,%eax
  800769:	5d                   	pop    %ebp
  80076a:	c3                   	ret

0080076b <strncmp>:
  80076b:	55                   	push   %ebp
  80076c:	89 e5                	mov    %esp,%ebp
  80076e:	53                   	push   %ebx
  80076f:	8b 45 08             	mov    0x8(%ebp),%eax
  800772:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800775:	8b 55 10             	mov    0x10(%ebp),%edx
  800778:	eb 09                	jmp    800783 <strncmp+0x18>
  80077a:	83 ea 01             	sub    $0x1,%edx
  80077d:	83 c0 01             	add    $0x1,%eax
  800780:	83 c1 01             	add    $0x1,%ecx
  800783:	85 d2                	test   %edx,%edx
  800785:	74 18                	je     80079f <strncmp+0x34>
  800787:	0f b6 18             	movzbl (%eax),%ebx
  80078a:	84 db                	test   %bl,%bl
  80078c:	74 04                	je     800792 <strncmp+0x27>
  80078e:	3a 19                	cmp    (%ecx),%bl
  800790:	74 e8                	je     80077a <strncmp+0xf>
  800792:	0f b6 00             	movzbl (%eax),%eax
  800795:	0f b6 11             	movzbl (%ecx),%edx
  800798:	29 d0                	sub    %edx,%eax
  80079a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80079d:	c9                   	leave
  80079e:	c3                   	ret
  80079f:	b8 00 00 00 00       	mov    $0x0,%eax
  8007a4:	eb f4                	jmp    80079a <strncmp+0x2f>

008007a6 <strchr>:
  8007a6:	55                   	push   %ebp
  8007a7:	89 e5                	mov    %esp,%ebp
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007b0:	eb 03                	jmp    8007b5 <strchr+0xf>
  8007b2:	83 c0 01             	add    $0x1,%eax
  8007b5:	0f b6 10             	movzbl (%eax),%edx
  8007b8:	84 d2                	test   %dl,%dl
  8007ba:	74 06                	je     8007c2 <strchr+0x1c>
  8007bc:	38 ca                	cmp    %cl,%dl
  8007be:	75 f2                	jne    8007b2 <strchr+0xc>
  8007c0:	eb 05                	jmp    8007c7 <strchr+0x21>
  8007c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8007c7:	5d                   	pop    %ebp
  8007c8:	c3                   	ret

008007c9 <strfind>:
  8007c9:	55                   	push   %ebp
  8007ca:	89 e5                	mov    %esp,%ebp
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007d3:	0f b6 10             	movzbl (%eax),%edx
  8007d6:	38 ca                	cmp    %cl,%dl
  8007d8:	74 09                	je     8007e3 <strfind+0x1a>
  8007da:	84 d2                	test   %dl,%dl
  8007dc:	74 05                	je     8007e3 <strfind+0x1a>
  8007de:	83 c0 01             	add    $0x1,%eax
  8007e1:	eb f0                	jmp    8007d3 <strfind+0xa>
  8007e3:	5d                   	pop    %ebp
  8007e4:	c3                   	ret

008007e5 <memset>:
  8007e5:	55                   	push   %ebp
  8007e6:	89 e5                	mov    %esp,%ebp
  8007e8:	57                   	push   %edi
  8007e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8007ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8007ef:	85 c9                	test   %ecx,%ecx
  8007f1:	74 24                	je     800817 <memset+0x32>
  8007f3:	89 d0                	mov    %edx,%eax
  8007f5:	09 c8                	or     %ecx,%eax
  8007f7:	a8 03                	test   $0x3,%al
  8007f9:	75 14                	jne    80080f <memset+0x2a>
  8007fb:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8007ff:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800805:	c1 e9 02             	shr    $0x2,%ecx
  800808:	89 d7                	mov    %edx,%edi
  80080a:	fc                   	cld
  80080b:	f3 ab                	rep stos %eax,%es:(%edi)
  80080d:	eb 08                	jmp    800817 <memset+0x32>
  80080f:	89 d7                	mov    %edx,%edi
  800811:	8b 45 0c             	mov    0xc(%ebp),%eax
  800814:	fc                   	cld
  800815:	f3 aa                	rep stos %al,%es:(%edi)
  800817:	89 d0                	mov    %edx,%eax
  800819:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80081c:	c9                   	leave
  80081d:	c3                   	ret

0080081e <memmove>:
  80081e:	55                   	push   %ebp
  80081f:	89 e5                	mov    %esp,%ebp
  800821:	57                   	push   %edi
  800822:	56                   	push   %esi
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	8b 75 0c             	mov    0xc(%ebp),%esi
  800829:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80082c:	39 c6                	cmp    %eax,%esi
  80082e:	73 32                	jae    800862 <memmove+0x44>
  800830:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800833:	39 d0                	cmp    %edx,%eax
  800835:	73 2b                	jae    800862 <memmove+0x44>
  800837:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80083a:	89 fe                	mov    %edi,%esi
  80083c:	09 ce                	or     %ecx,%esi
  80083e:	09 d6                	or     %edx,%esi
  800840:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800846:	75 0e                	jne    800856 <memmove+0x38>
  800848:	83 ef 04             	sub    $0x4,%edi
  80084b:	8d 72 fc             	lea    -0x4(%edx),%esi
  80084e:	c1 e9 02             	shr    $0x2,%ecx
  800851:	fd                   	std
  800852:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800854:	eb 09                	jmp    80085f <memmove+0x41>
  800856:	83 ef 01             	sub    $0x1,%edi
  800859:	8d 72 ff             	lea    -0x1(%edx),%esi
  80085c:	fd                   	std
  80085d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80085f:	fc                   	cld
  800860:	eb 1a                	jmp    80087c <memmove+0x5e>
  800862:	89 c2                	mov    %eax,%edx
  800864:	09 ca                	or     %ecx,%edx
  800866:	09 f2                	or     %esi,%edx
  800868:	f6 c2 03             	test   $0x3,%dl
  80086b:	75 0a                	jne    800877 <memmove+0x59>
  80086d:	c1 e9 02             	shr    $0x2,%ecx
  800870:	89 c7                	mov    %eax,%edi
  800872:	fc                   	cld
  800873:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800875:	eb 05                	jmp    80087c <memmove+0x5e>
  800877:	89 c7                	mov    %eax,%edi
  800879:	fc                   	cld
  80087a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80087c:	5e                   	pop    %esi
  80087d:	5f                   	pop    %edi
  80087e:	5d                   	pop    %ebp
  80087f:	c3                   	ret

00800880 <memcpy>:
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	83 ec 0c             	sub    $0xc,%esp
  800886:	ff 75 10             	push   0x10(%ebp)
  800889:	ff 75 0c             	push   0xc(%ebp)
  80088c:	ff 75 08             	push   0x8(%ebp)
  80088f:	e8 8a ff ff ff       	call   80081e <memmove>
  800894:	c9                   	leave
  800895:	c3                   	ret

00800896 <memcmp>:
  800896:	55                   	push   %ebp
  800897:	89 e5                	mov    %esp,%ebp
  800899:	56                   	push   %esi
  80089a:	53                   	push   %ebx
  80089b:	8b 45 08             	mov    0x8(%ebp),%eax
  80089e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008a1:	89 c6                	mov    %eax,%esi
  8008a3:	03 75 10             	add    0x10(%ebp),%esi
  8008a6:	eb 06                	jmp    8008ae <memcmp+0x18>
  8008a8:	83 c0 01             	add    $0x1,%eax
  8008ab:	83 c2 01             	add    $0x1,%edx
  8008ae:	39 f0                	cmp    %esi,%eax
  8008b0:	74 14                	je     8008c6 <memcmp+0x30>
  8008b2:	0f b6 08             	movzbl (%eax),%ecx
  8008b5:	0f b6 1a             	movzbl (%edx),%ebx
  8008b8:	38 d9                	cmp    %bl,%cl
  8008ba:	74 ec                	je     8008a8 <memcmp+0x12>
  8008bc:	0f b6 c1             	movzbl %cl,%eax
  8008bf:	0f b6 db             	movzbl %bl,%ebx
  8008c2:	29 d8                	sub    %ebx,%eax
  8008c4:	eb 05                	jmp    8008cb <memcmp+0x35>
  8008c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8008cb:	5b                   	pop    %ebx
  8008cc:	5e                   	pop    %esi
  8008cd:	5d                   	pop    %ebp
  8008ce:	c3                   	ret

008008cf <memfind>:
  8008cf:	55                   	push   %ebp
  8008d0:	89 e5                	mov    %esp,%ebp
  8008d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008d8:	89 c2                	mov    %eax,%edx
  8008da:	03 55 10             	add    0x10(%ebp),%edx
  8008dd:	eb 03                	jmp    8008e2 <memfind+0x13>
  8008df:	83 c0 01             	add    $0x1,%eax
  8008e2:	39 d0                	cmp    %edx,%eax
  8008e4:	73 04                	jae    8008ea <memfind+0x1b>
  8008e6:	38 08                	cmp    %cl,(%eax)
  8008e8:	75 f5                	jne    8008df <memfind+0x10>
  8008ea:	5d                   	pop    %ebp
  8008eb:	c3                   	ret

008008ec <strtol>:
  8008ec:	55                   	push   %ebp
  8008ed:	89 e5                	mov    %esp,%ebp
  8008ef:	57                   	push   %edi
  8008f0:	56                   	push   %esi
  8008f1:	53                   	push   %ebx
  8008f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8008f5:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8008f8:	eb 03                	jmp    8008fd <strtol+0x11>
  8008fa:	83 c2 01             	add    $0x1,%edx
  8008fd:	0f b6 02             	movzbl (%edx),%eax
  800900:	3c 20                	cmp    $0x20,%al
  800902:	74 f6                	je     8008fa <strtol+0xe>
  800904:	3c 09                	cmp    $0x9,%al
  800906:	74 f2                	je     8008fa <strtol+0xe>
  800908:	3c 2b                	cmp    $0x2b,%al
  80090a:	74 2a                	je     800936 <strtol+0x4a>
  80090c:	bf 00 00 00 00       	mov    $0x0,%edi
  800911:	3c 2d                	cmp    $0x2d,%al
  800913:	74 2b                	je     800940 <strtol+0x54>
  800915:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80091b:	75 0f                	jne    80092c <strtol+0x40>
  80091d:	80 3a 30             	cmpb   $0x30,(%edx)
  800920:	74 28                	je     80094a <strtol+0x5e>
  800922:	85 db                	test   %ebx,%ebx
  800924:	b8 0a 00 00 00       	mov    $0xa,%eax
  800929:	0f 44 d8             	cmove  %eax,%ebx
  80092c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800931:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800934:	eb 46                	jmp    80097c <strtol+0x90>
  800936:	83 c2 01             	add    $0x1,%edx
  800939:	bf 00 00 00 00       	mov    $0x0,%edi
  80093e:	eb d5                	jmp    800915 <strtol+0x29>
  800940:	83 c2 01             	add    $0x1,%edx
  800943:	bf 01 00 00 00       	mov    $0x1,%edi
  800948:	eb cb                	jmp    800915 <strtol+0x29>
  80094a:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  80094e:	74 0e                	je     80095e <strtol+0x72>
  800950:	85 db                	test   %ebx,%ebx
  800952:	75 d8                	jne    80092c <strtol+0x40>
  800954:	83 c2 01             	add    $0x1,%edx
  800957:	bb 08 00 00 00       	mov    $0x8,%ebx
  80095c:	eb ce                	jmp    80092c <strtol+0x40>
  80095e:	83 c2 02             	add    $0x2,%edx
  800961:	bb 10 00 00 00       	mov    $0x10,%ebx
  800966:	eb c4                	jmp    80092c <strtol+0x40>
  800968:	0f be c0             	movsbl %al,%eax
  80096b:	83 e8 30             	sub    $0x30,%eax
  80096e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800971:	7d 3a                	jge    8009ad <strtol+0xc1>
  800973:	83 c2 01             	add    $0x1,%edx
  800976:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  80097a:	01 c1                	add    %eax,%ecx
  80097c:	0f b6 02             	movzbl (%edx),%eax
  80097f:	8d 70 d0             	lea    -0x30(%eax),%esi
  800982:	89 f3                	mov    %esi,%ebx
  800984:	80 fb 09             	cmp    $0x9,%bl
  800987:	76 df                	jbe    800968 <strtol+0x7c>
  800989:	8d 70 9f             	lea    -0x61(%eax),%esi
  80098c:	89 f3                	mov    %esi,%ebx
  80098e:	80 fb 19             	cmp    $0x19,%bl
  800991:	77 08                	ja     80099b <strtol+0xaf>
  800993:	0f be c0             	movsbl %al,%eax
  800996:	83 e8 57             	sub    $0x57,%eax
  800999:	eb d3                	jmp    80096e <strtol+0x82>
  80099b:	8d 70 bf             	lea    -0x41(%eax),%esi
  80099e:	89 f3                	mov    %esi,%ebx
  8009a0:	80 fb 19             	cmp    $0x19,%bl
  8009a3:	77 08                	ja     8009ad <strtol+0xc1>
  8009a5:	0f be c0             	movsbl %al,%eax
  8009a8:	83 e8 37             	sub    $0x37,%eax
  8009ab:	eb c1                	jmp    80096e <strtol+0x82>
  8009ad:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009b1:	74 05                	je     8009b8 <strtol+0xcc>
  8009b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009b6:	89 10                	mov    %edx,(%eax)
  8009b8:	89 c8                	mov    %ecx,%eax
  8009ba:	f7 d8                	neg    %eax
  8009bc:	85 ff                	test   %edi,%edi
  8009be:	0f 45 c8             	cmovne %eax,%ecx
  8009c1:	89 c8                	mov    %ecx,%eax
  8009c3:	5b                   	pop    %ebx
  8009c4:	5e                   	pop    %esi
  8009c5:	5f                   	pop    %edi
  8009c6:	5d                   	pop    %ebp
  8009c7:	c3                   	ret

008009c8 <syscall>:
  8009c8:	55                   	push   %ebp
  8009c9:	89 e5                	mov    %esp,%ebp
  8009cb:	57                   	push   %edi
  8009cc:	56                   	push   %esi
  8009cd:	53                   	push   %ebx
  8009ce:	83 ec 1c             	sub    $0x1c,%esp
  8009d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8009d4:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8009d7:	89 ca                	mov    %ecx,%edx
  8009d9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009dc:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8009df:	8b 7d 10             	mov    0x10(%ebp),%edi
  8009e2:	8b 75 14             	mov    0x14(%ebp),%esi
  8009e5:	cd 30                	int    $0x30
  8009e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009eb:	74 04                	je     8009f1 <syscall+0x29>
  8009ed:	85 c0                	test   %eax,%eax
  8009ef:	7f 08                	jg     8009f9 <syscall+0x31>
  8009f1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009f4:	5b                   	pop    %ebx
  8009f5:	5e                   	pop    %esi
  8009f6:	5f                   	pop    %edi
  8009f7:	5d                   	pop    %ebp
  8009f8:	c3                   	ret
  8009f9:	83 ec 0c             	sub    $0xc,%esp
  8009fc:	50                   	push   %eax
  8009fd:	ff 75 e0             	push   -0x20(%ebp)
  800a00:	68 c6 0f 80 00       	push   $0x800fc6
  800a05:	6a 1e                	push   $0x1e
  800a07:	68 e3 0f 80 00       	push   $0x800fe3
  800a0c:	e8 f6 01 00 00       	call   800c07 <_panic>

00800a11 <sys_cputs>:
  800a11:	55                   	push   %ebp
  800a12:	89 e5                	mov    %esp,%ebp
  800a14:	83 ec 08             	sub    $0x8,%esp
  800a17:	6a 00                	push   $0x0
  800a19:	6a 00                	push   $0x0
  800a1b:	6a 00                	push   $0x0
  800a1d:	ff 75 0c             	push   0xc(%ebp)
  800a20:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a23:	ba 00 00 00 00       	mov    $0x0,%edx
  800a28:	b8 00 00 00 00       	mov    $0x0,%eax
  800a2d:	e8 96 ff ff ff       	call   8009c8 <syscall>
  800a32:	83 c4 10             	add    $0x10,%esp
  800a35:	c9                   	leave
  800a36:	c3                   	ret

00800a37 <sys_cgetc>:
  800a37:	55                   	push   %ebp
  800a38:	89 e5                	mov    %esp,%ebp
  800a3a:	83 ec 08             	sub    $0x8,%esp
  800a3d:	6a 00                	push   $0x0
  800a3f:	6a 00                	push   $0x0
  800a41:	6a 00                	push   $0x0
  800a43:	6a 00                	push   $0x0
  800a45:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a4a:	ba 00 00 00 00       	mov    $0x0,%edx
  800a4f:	b8 01 00 00 00       	mov    $0x1,%eax
  800a54:	e8 6f ff ff ff       	call   8009c8 <syscall>
  800a59:	c9                   	leave
  800a5a:	c3                   	ret

00800a5b <sys_env_destroy>:
  800a5b:	55                   	push   %ebp
  800a5c:	89 e5                	mov    %esp,%ebp
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	6a 00                	push   $0x0
  800a63:	6a 00                	push   $0x0
  800a65:	6a 00                	push   $0x0
  800a67:	6a 00                	push   $0x0
  800a69:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a6c:	ba 01 00 00 00       	mov    $0x1,%edx
  800a71:	b8 03 00 00 00       	mov    $0x3,%eax
  800a76:	e8 4d ff ff ff       	call   8009c8 <syscall>
  800a7b:	c9                   	leave
  800a7c:	c3                   	ret

00800a7d <sys_getenvid>:
  800a7d:	55                   	push   %ebp
  800a7e:	89 e5                	mov    %esp,%ebp
  800a80:	83 ec 08             	sub    $0x8,%esp
  800a83:	6a 00                	push   $0x0
  800a85:	6a 00                	push   $0x0
  800a87:	6a 00                	push   $0x0
  800a89:	6a 00                	push   $0x0
  800a8b:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a90:	ba 00 00 00 00       	mov    $0x0,%edx
  800a95:	b8 02 00 00 00       	mov    $0x2,%eax
  800a9a:	e8 29 ff ff ff       	call   8009c8 <syscall>
  800a9f:	c9                   	leave
  800aa0:	c3                   	ret

00800aa1 <sys_yield>:
  800aa1:	55                   	push   %ebp
  800aa2:	89 e5                	mov    %esp,%ebp
  800aa4:	83 ec 08             	sub    $0x8,%esp
  800aa7:	6a 00                	push   $0x0
  800aa9:	6a 00                	push   $0x0
  800aab:	6a 00                	push   $0x0
  800aad:	6a 00                	push   $0x0
  800aaf:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ab4:	ba 00 00 00 00       	mov    $0x0,%edx
  800ab9:	b8 0a 00 00 00       	mov    $0xa,%eax
  800abe:	e8 05 ff ff ff       	call   8009c8 <syscall>
  800ac3:	83 c4 10             	add    $0x10,%esp
  800ac6:	c9                   	leave
  800ac7:	c3                   	ret

00800ac8 <sys_page_alloc>:
  800ac8:	55                   	push   %ebp
  800ac9:	89 e5                	mov    %esp,%ebp
  800acb:	83 ec 08             	sub    $0x8,%esp
  800ace:	6a 00                	push   $0x0
  800ad0:	6a 00                	push   $0x0
  800ad2:	ff 75 10             	push   0x10(%ebp)
  800ad5:	ff 75 0c             	push   0xc(%ebp)
  800ad8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800adb:	ba 01 00 00 00       	mov    $0x1,%edx
  800ae0:	b8 04 00 00 00       	mov    $0x4,%eax
  800ae5:	e8 de fe ff ff       	call   8009c8 <syscall>
  800aea:	c9                   	leave
  800aeb:	c3                   	ret

00800aec <sys_page_map>:
  800aec:	55                   	push   %ebp
  800aed:	89 e5                	mov    %esp,%ebp
  800aef:	83 ec 08             	sub    $0x8,%esp
  800af2:	ff 75 18             	push   0x18(%ebp)
  800af5:	ff 75 14             	push   0x14(%ebp)
  800af8:	ff 75 10             	push   0x10(%ebp)
  800afb:	ff 75 0c             	push   0xc(%ebp)
  800afe:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b01:	ba 01 00 00 00       	mov    $0x1,%edx
  800b06:	b8 05 00 00 00       	mov    $0x5,%eax
  800b0b:	e8 b8 fe ff ff       	call   8009c8 <syscall>
  800b10:	c9                   	leave
  800b11:	c3                   	ret

00800b12 <sys_page_unmap>:
  800b12:	55                   	push   %ebp
  800b13:	89 e5                	mov    %esp,%ebp
  800b15:	83 ec 08             	sub    $0x8,%esp
  800b18:	6a 00                	push   $0x0
  800b1a:	6a 00                	push   $0x0
  800b1c:	6a 00                	push   $0x0
  800b1e:	ff 75 0c             	push   0xc(%ebp)
  800b21:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b24:	ba 01 00 00 00       	mov    $0x1,%edx
  800b29:	b8 06 00 00 00       	mov    $0x6,%eax
  800b2e:	e8 95 fe ff ff       	call   8009c8 <syscall>
  800b33:	c9                   	leave
  800b34:	c3                   	ret

00800b35 <sys_env_set_status>:
  800b35:	55                   	push   %ebp
  800b36:	89 e5                	mov    %esp,%ebp
  800b38:	83 ec 08             	sub    $0x8,%esp
  800b3b:	6a 00                	push   $0x0
  800b3d:	6a 00                	push   $0x0
  800b3f:	6a 00                	push   $0x0
  800b41:	ff 75 0c             	push   0xc(%ebp)
  800b44:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b47:	ba 01 00 00 00       	mov    $0x1,%edx
  800b4c:	b8 08 00 00 00       	mov    $0x8,%eax
  800b51:	e8 72 fe ff ff       	call   8009c8 <syscall>
  800b56:	c9                   	leave
  800b57:	c3                   	ret

00800b58 <sys_env_set_pgfault_upcall>:
  800b58:	55                   	push   %ebp
  800b59:	89 e5                	mov    %esp,%ebp
  800b5b:	83 ec 08             	sub    $0x8,%esp
  800b5e:	6a 00                	push   $0x0
  800b60:	6a 00                	push   $0x0
  800b62:	6a 00                	push   $0x0
  800b64:	ff 75 0c             	push   0xc(%ebp)
  800b67:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b6a:	ba 01 00 00 00       	mov    $0x1,%edx
  800b6f:	b8 09 00 00 00       	mov    $0x9,%eax
  800b74:	e8 4f fe ff ff       	call   8009c8 <syscall>
  800b79:	c9                   	leave
  800b7a:	c3                   	ret

00800b7b <sys_ipc_try_send>:
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	83 ec 08             	sub    $0x8,%esp
  800b81:	6a 00                	push   $0x0
  800b83:	ff 75 14             	push   0x14(%ebp)
  800b86:	ff 75 10             	push   0x10(%ebp)
  800b89:	ff 75 0c             	push   0xc(%ebp)
  800b8c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8f:	ba 00 00 00 00       	mov    $0x0,%edx
  800b94:	b8 0b 00 00 00       	mov    $0xb,%eax
  800b99:	e8 2a fe ff ff       	call   8009c8 <syscall>
  800b9e:	c9                   	leave
  800b9f:	c3                   	ret

00800ba0 <sys_ipc_recv>:
  800ba0:	55                   	push   %ebp
  800ba1:	89 e5                	mov    %esp,%ebp
  800ba3:	83 ec 08             	sub    $0x8,%esp
  800ba6:	6a 00                	push   $0x0
  800ba8:	6a 00                	push   $0x0
  800baa:	6a 00                	push   $0x0
  800bac:	6a 00                	push   $0x0
  800bae:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bb1:	ba 01 00 00 00       	mov    $0x1,%edx
  800bb6:	b8 0c 00 00 00       	mov    $0xc,%eax
  800bbb:	e8 08 fe ff ff       	call   8009c8 <syscall>
  800bc0:	c9                   	leave
  800bc1:	c3                   	ret

00800bc2 <sys_env_get_priority>:
  800bc2:	55                   	push   %ebp
  800bc3:	89 e5                	mov    %esp,%ebp
  800bc5:	83 ec 08             	sub    $0x8,%esp
  800bc8:	6a 00                	push   $0x0
  800bca:	6a 00                	push   $0x0
  800bcc:	6a 00                	push   $0x0
  800bce:	6a 00                	push   $0x0
  800bd0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd3:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd8:	b8 0d 00 00 00       	mov    $0xd,%eax
  800bdd:	e8 e6 fd ff ff       	call   8009c8 <syscall>
  800be2:	c9                   	leave
  800be3:	c3                   	ret

00800be4 <sys_env_set_priority>:
  800be4:	55                   	push   %ebp
  800be5:	89 e5                	mov    %esp,%ebp
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	6a 00                	push   $0x0
  800bec:	6a 00                	push   $0x0
  800bee:	6a 00                	push   $0x0
  800bf0:	ff 75 0c             	push   0xc(%ebp)
  800bf3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf6:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfb:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c00:	e8 c3 fd ff ff       	call   8009c8 <syscall>
  800c05:	c9                   	leave
  800c06:	c3                   	ret

00800c07 <_panic>:
  800c07:	55                   	push   %ebp
  800c08:	89 e5                	mov    %esp,%ebp
  800c0a:	56                   	push   %esi
  800c0b:	53                   	push   %ebx
  800c0c:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800c0f:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800c15:	e8 63 fe ff ff       	call   800a7d <sys_getenvid>
  800c1a:	83 ec 0c             	sub    $0xc,%esp
  800c1d:	ff 75 0c             	push   0xc(%ebp)
  800c20:	ff 75 08             	push   0x8(%ebp)
  800c23:	56                   	push   %esi
  800c24:	50                   	push   %eax
  800c25:	68 84 11 80 00       	push   $0x801184
  800c2a:	e8 20 f5 ff ff       	call   80014f <cprintf>
  800c2f:	83 c4 18             	add    $0x18,%esp
  800c32:	53                   	push   %ebx
  800c33:	ff 75 10             	push   0x10(%ebp)
  800c36:	e8 c3 f4 ff ff       	call   8000fe <vcprintf>
  800c3b:	c7 04 24 ec 0e 80 00 	movl   $0x800eec,(%esp)
  800c42:	e8 08 f5 ff ff       	call   80014f <cprintf>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	cc                   	int3
  800c4b:	eb fd                	jmp    800c4a <_panic+0x43>
  800c4d:	66 90                	xchg   %ax,%ax
  800c4f:	90                   	nop

00800c50 <__udivdi3>:
  800c50:	f3 0f 1e fb          	endbr32
  800c54:	55                   	push   %ebp
  800c55:	89 e5                	mov    %esp,%ebp
  800c57:	57                   	push   %edi
  800c58:	56                   	push   %esi
  800c59:	53                   	push   %ebx
  800c5a:	83 ec 1c             	sub    $0x1c,%esp
  800c5d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c60:	8b 45 14             	mov    0x14(%ebp),%eax
  800c63:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c66:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c69:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c6c:	85 c0                	test   %eax,%eax
  800c6e:	75 20                	jne    800c90 <__udivdi3+0x40>
  800c70:	39 de                	cmp    %ebx,%esi
  800c72:	73 54                	jae    800cc8 <__udivdi3+0x78>
  800c74:	89 f8                	mov    %edi,%eax
  800c76:	31 ff                	xor    %edi,%edi
  800c78:	89 f2                	mov    %esi,%edx
  800c7a:	f7 f3                	div    %ebx
  800c7c:	89 fa                	mov    %edi,%edx
  800c7e:	83 c4 1c             	add    $0x1c,%esp
  800c81:	5b                   	pop    %ebx
  800c82:	5e                   	pop    %esi
  800c83:	5f                   	pop    %edi
  800c84:	5d                   	pop    %ebp
  800c85:	c3                   	ret
  800c86:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c8d:	00 
  800c8e:	66 90                	xchg   %ax,%ax
  800c90:	39 c6                	cmp    %eax,%esi
  800c92:	73 14                	jae    800ca8 <__udivdi3+0x58>
  800c94:	31 ff                	xor    %edi,%edi
  800c96:	31 c0                	xor    %eax,%eax
  800c98:	89 fa                	mov    %edi,%edx
  800c9a:	83 c4 1c             	add    $0x1c,%esp
  800c9d:	5b                   	pop    %ebx
  800c9e:	5e                   	pop    %esi
  800c9f:	5f                   	pop    %edi
  800ca0:	5d                   	pop    %ebp
  800ca1:	c3                   	ret
  800ca2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ca8:	0f bd f8             	bsr    %eax,%edi
  800cab:	83 f7 1f             	xor    $0x1f,%edi
  800cae:	75 48                	jne    800cf8 <__udivdi3+0xa8>
  800cb0:	39 f0                	cmp    %esi,%eax
  800cb2:	72 07                	jb     800cbb <__udivdi3+0x6b>
  800cb4:	31 c0                	xor    %eax,%eax
  800cb6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800cb9:	72 dd                	jb     800c98 <__udivdi3+0x48>
  800cbb:	b8 01 00 00 00       	mov    $0x1,%eax
  800cc0:	eb d6                	jmp    800c98 <__udivdi3+0x48>
  800cc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cc8:	89 d9                	mov    %ebx,%ecx
  800cca:	85 db                	test   %ebx,%ebx
  800ccc:	75 0b                	jne    800cd9 <__udivdi3+0x89>
  800cce:	b8 01 00 00 00       	mov    $0x1,%eax
  800cd3:	31 d2                	xor    %edx,%edx
  800cd5:	f7 f3                	div    %ebx
  800cd7:	89 c1                	mov    %eax,%ecx
  800cd9:	31 d2                	xor    %edx,%edx
  800cdb:	89 f0                	mov    %esi,%eax
  800cdd:	f7 f1                	div    %ecx
  800cdf:	89 c6                	mov    %eax,%esi
  800ce1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800ce4:	89 f7                	mov    %esi,%edi
  800ce6:	f7 f1                	div    %ecx
  800ce8:	89 fa                	mov    %edi,%edx
  800cea:	83 c4 1c             	add    $0x1c,%esp
  800ced:	5b                   	pop    %ebx
  800cee:	5e                   	pop    %esi
  800cef:	5f                   	pop    %edi
  800cf0:	5d                   	pop    %ebp
  800cf1:	c3                   	ret
  800cf2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cf8:	89 f9                	mov    %edi,%ecx
  800cfa:	ba 20 00 00 00       	mov    $0x20,%edx
  800cff:	29 fa                	sub    %edi,%edx
  800d01:	d3 e0                	shl    %cl,%eax
  800d03:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d06:	89 d1                	mov    %edx,%ecx
  800d08:	89 d8                	mov    %ebx,%eax
  800d0a:	d3 e8                	shr    %cl,%eax
  800d0c:	89 c1                	mov    %eax,%ecx
  800d0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d11:	09 c1                	or     %eax,%ecx
  800d13:	89 f0                	mov    %esi,%eax
  800d15:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d18:	89 f9                	mov    %edi,%ecx
  800d1a:	d3 e3                	shl    %cl,%ebx
  800d1c:	89 d1                	mov    %edx,%ecx
  800d1e:	d3 e8                	shr    %cl,%eax
  800d20:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d23:	89 f9                	mov    %edi,%ecx
  800d25:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d28:	d3 e6                	shl    %cl,%esi
  800d2a:	89 d1                	mov    %edx,%ecx
  800d2c:	d3 eb                	shr    %cl,%ebx
  800d2e:	09 f3                	or     %esi,%ebx
  800d30:	89 c6                	mov    %eax,%esi
  800d32:	89 f2                	mov    %esi,%edx
  800d34:	89 d8                	mov    %ebx,%eax
  800d36:	f7 75 e0             	divl   -0x20(%ebp)
  800d39:	89 d6                	mov    %edx,%esi
  800d3b:	89 c3                	mov    %eax,%ebx
  800d3d:	f7 65 dc             	mull   -0x24(%ebp)
  800d40:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d43:	39 d6                	cmp    %edx,%esi
  800d45:	72 21                	jb     800d68 <__udivdi3+0x118>
  800d47:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d4a:	89 f9                	mov    %edi,%ecx
  800d4c:	d3 e2                	shl    %cl,%edx
  800d4e:	39 c2                	cmp    %eax,%edx
  800d50:	73 07                	jae    800d59 <__udivdi3+0x109>
  800d52:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d55:	39 d6                	cmp    %edx,%esi
  800d57:	74 0f                	je     800d68 <__udivdi3+0x118>
  800d59:	89 d8                	mov    %ebx,%eax
  800d5b:	31 ff                	xor    %edi,%edi
  800d5d:	e9 36 ff ff ff       	jmp    800c98 <__udivdi3+0x48>
  800d62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d6b:	31 ff                	xor    %edi,%edi
  800d6d:	e9 26 ff ff ff       	jmp    800c98 <__udivdi3+0x48>
  800d72:	66 90                	xchg   %ax,%ax
  800d74:	66 90                	xchg   %ax,%ax
  800d76:	66 90                	xchg   %ax,%ax
  800d78:	66 90                	xchg   %ax,%ax
  800d7a:	66 90                	xchg   %ax,%ax
  800d7c:	66 90                	xchg   %ax,%ax
  800d7e:	66 90                	xchg   %ax,%ax

00800d80 <__umoddi3>:
  800d80:	f3 0f 1e fb          	endbr32
  800d84:	55                   	push   %ebp
  800d85:	89 e5                	mov    %esp,%ebp
  800d87:	57                   	push   %edi
  800d88:	56                   	push   %esi
  800d89:	53                   	push   %ebx
  800d8a:	83 ec 2c             	sub    $0x2c,%esp
  800d8d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800d90:	8b 45 14             	mov    0x14(%ebp),%eax
  800d93:	8b 75 08             	mov    0x8(%ebp),%esi
  800d96:	8b 7d 10             	mov    0x10(%ebp),%edi
  800d99:	89 da                	mov    %ebx,%edx
  800d9b:	85 c0                	test   %eax,%eax
  800d9d:	75 19                	jne    800db8 <__umoddi3+0x38>
  800d9f:	39 fb                	cmp    %edi,%ebx
  800da1:	73 5d                	jae    800e00 <__umoddi3+0x80>
  800da3:	89 f0                	mov    %esi,%eax
  800da5:	f7 f7                	div    %edi
  800da7:	89 d0                	mov    %edx,%eax
  800da9:	31 d2                	xor    %edx,%edx
  800dab:	83 c4 2c             	add    $0x2c,%esp
  800dae:	5b                   	pop    %ebx
  800daf:	5e                   	pop    %esi
  800db0:	5f                   	pop    %edi
  800db1:	5d                   	pop    %ebp
  800db2:	c3                   	ret
  800db3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800db8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800dbb:	39 c3                	cmp    %eax,%ebx
  800dbd:	73 11                	jae    800dd0 <__umoddi3+0x50>
  800dbf:	89 f0                	mov    %esi,%eax
  800dc1:	83 c4 2c             	add    $0x2c,%esp
  800dc4:	5b                   	pop    %ebx
  800dc5:	5e                   	pop    %esi
  800dc6:	5f                   	pop    %edi
  800dc7:	5d                   	pop    %ebp
  800dc8:	c3                   	ret
  800dc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800dd0:	0f bd c8             	bsr    %eax,%ecx
  800dd3:	83 f1 1f             	xor    $0x1f,%ecx
  800dd6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800dd9:	75 45                	jne    800e20 <__umoddi3+0xa0>
  800ddb:	39 d8                	cmp    %ebx,%eax
  800ddd:	0f 82 d5 00 00 00    	jb     800eb8 <__umoddi3+0x138>
  800de3:	39 fe                	cmp    %edi,%esi
  800de5:	0f 83 cd 00 00 00    	jae    800eb8 <__umoddi3+0x138>
  800deb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dee:	83 c4 2c             	add    $0x2c,%esp
  800df1:	5b                   	pop    %ebx
  800df2:	5e                   	pop    %esi
  800df3:	5f                   	pop    %edi
  800df4:	5d                   	pop    %ebp
  800df5:	c3                   	ret
  800df6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800dfd:	00 
  800dfe:	66 90                	xchg   %ax,%ax
  800e00:	89 f9                	mov    %edi,%ecx
  800e02:	85 ff                	test   %edi,%edi
  800e04:	75 0b                	jne    800e11 <__umoddi3+0x91>
  800e06:	b8 01 00 00 00       	mov    $0x1,%eax
  800e0b:	31 d2                	xor    %edx,%edx
  800e0d:	f7 f7                	div    %edi
  800e0f:	89 c1                	mov    %eax,%ecx
  800e11:	89 d8                	mov    %ebx,%eax
  800e13:	31 d2                	xor    %edx,%edx
  800e15:	f7 f1                	div    %ecx
  800e17:	89 f0                	mov    %esi,%eax
  800e19:	f7 f1                	div    %ecx
  800e1b:	eb 8a                	jmp    800da7 <__umoddi3+0x27>
  800e1d:	8d 76 00             	lea    0x0(%esi),%esi
  800e20:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e23:	ba 20 00 00 00       	mov    $0x20,%edx
  800e28:	29 ca                	sub    %ecx,%edx
  800e2a:	d3 e0                	shl    %cl,%eax
  800e2c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e2f:	89 d1                	mov    %edx,%ecx
  800e31:	89 f8                	mov    %edi,%eax
  800e33:	d3 e8                	shr    %cl,%eax
  800e35:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e38:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e3c:	89 c2                	mov    %eax,%edx
  800e3e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e41:	d3 e7                	shl    %cl,%edi
  800e43:	09 c2                	or     %eax,%edx
  800e45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e48:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e4b:	89 f7                	mov    %esi,%edi
  800e4d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e50:	89 da                	mov    %ebx,%edx
  800e52:	89 c1                	mov    %eax,%ecx
  800e54:	d3 ea                	shr    %cl,%edx
  800e56:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e5a:	d3 e3                	shl    %cl,%ebx
  800e5c:	89 c1                	mov    %eax,%ecx
  800e5e:	d3 ef                	shr    %cl,%edi
  800e60:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e64:	89 f8                	mov    %edi,%eax
  800e66:	d3 e6                	shl    %cl,%esi
  800e68:	09 d8                	or     %ebx,%eax
  800e6a:	f7 75 dc             	divl   -0x24(%ebp)
  800e6d:	89 d3                	mov    %edx,%ebx
  800e6f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e72:	89 f7                	mov    %esi,%edi
  800e74:	f7 65 d8             	mull   -0x28(%ebp)
  800e77:	89 c6                	mov    %eax,%esi
  800e79:	89 d1                	mov    %edx,%ecx
  800e7b:	39 d3                	cmp    %edx,%ebx
  800e7d:	72 06                	jb     800e85 <__umoddi3+0x105>
  800e7f:	75 0e                	jne    800e8f <__umoddi3+0x10f>
  800e81:	39 c7                	cmp    %eax,%edi
  800e83:	73 0a                	jae    800e8f <__umoddi3+0x10f>
  800e85:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e88:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e8b:	89 d1                	mov    %edx,%ecx
  800e8d:	89 c6                	mov    %eax,%esi
  800e8f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800e92:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800e95:	29 f0                	sub    %esi,%eax
  800e97:	19 cb                	sbb    %ecx,%ebx
  800e99:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800e9d:	89 da                	mov    %ebx,%edx
  800e9f:	d3 e2                	shl    %cl,%edx
  800ea1:	89 f9                	mov    %edi,%ecx
  800ea3:	d3 e8                	shr    %cl,%eax
  800ea5:	d3 eb                	shr    %cl,%ebx
  800ea7:	09 d0                	or     %edx,%eax
  800ea9:	89 da                	mov    %ebx,%edx
  800eab:	83 c4 2c             	add    $0x2c,%esp
  800eae:	5b                   	pop    %ebx
  800eaf:	5e                   	pop    %esi
  800eb0:	5f                   	pop    %edi
  800eb1:	5d                   	pop    %ebp
  800eb2:	c3                   	ret
  800eb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800eb8:	89 da                	mov    %ebx,%edx
  800eba:	29 fe                	sub    %edi,%esi
  800ebc:	19 c2                	sbb    %eax,%edx
  800ebe:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800ec1:	e9 25 ff ff ff       	jmp    800deb <__umoddi3+0x6b>
