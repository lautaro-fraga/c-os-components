
obj/user/faultdie:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 4f 00 00 00       	call   800080 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <handler>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 0c             	sub    $0xc,%esp
  800039:	8b 55 08             	mov    0x8(%ebp),%edx
  80003c:	8b 42 04             	mov    0x4(%edx),%eax
  80003f:	83 e0 07             	and    $0x7,%eax
  800042:	50                   	push   %eax
  800043:	ff 32                	push   (%edx)
  800045:	68 60 0f 80 00       	push   $0x800f60
  80004a:	e8 22 01 00 00       	call   800171 <cprintf>
  80004f:	e8 4b 0a 00 00       	call   800a9f <sys_getenvid>
  800054:	89 04 24             	mov    %eax,(%esp)
  800057:	e8 21 0a 00 00       	call   800a7d <sys_env_destroy>
  80005c:	83 c4 10             	add    $0x10,%esp
  80005f:	c9                   	leave
  800060:	c3                   	ret

00800061 <umain>:
  800061:	55                   	push   %ebp
  800062:	89 e5                	mov    %esp,%ebp
  800064:	83 ec 14             	sub    $0x14,%esp
  800067:	68 33 00 80 00       	push   $0x800033
  80006c:	e8 b8 0b 00 00       	call   800c29 <set_pgfault_handler>
  800071:	c7 05 ef be ad de 00 	movl   $0x0,0xdeadbeef
  800078:	00 00 00 
  80007b:	83 c4 10             	add    $0x10,%esp
  80007e:	c9                   	leave
  80007f:	c3                   	ret

00800080 <libmain>:
  800080:	55                   	push   %ebp
  800081:	89 e5                	mov    %esp,%ebp
  800083:	56                   	push   %esi
  800084:	53                   	push   %ebx
  800085:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800088:	8b 75 0c             	mov    0xc(%ebp),%esi
  80008b:	e8 0f 0a 00 00       	call   800a9f <sys_getenvid>
  800090:	85 c0                	test   %eax,%eax
  800092:	78 12                	js     8000a6 <libmain+0x26>
  800094:	25 ff 03 00 00       	and    $0x3ff,%eax
  800099:	c1 e0 07             	shl    $0x7,%eax
  80009c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000a1:	a3 04 20 80 00       	mov    %eax,0x802004
  8000a6:	85 db                	test   %ebx,%ebx
  8000a8:	7e 07                	jle    8000b1 <libmain+0x31>
  8000aa:	8b 06                	mov    (%esi),%eax
  8000ac:	a3 00 20 80 00       	mov    %eax,0x802000
  8000b1:	83 ec 08             	sub    $0x8,%esp
  8000b4:	56                   	push   %esi
  8000b5:	53                   	push   %ebx
  8000b6:	e8 a6 ff ff ff       	call   800061 <umain>
  8000bb:	e8 0a 00 00 00       	call   8000ca <exit>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000c6:	5b                   	pop    %ebx
  8000c7:	5e                   	pop    %esi
  8000c8:	5d                   	pop    %ebp
  8000c9:	c3                   	ret

008000ca <exit>:
  8000ca:	55                   	push   %ebp
  8000cb:	89 e5                	mov    %esp,%ebp
  8000cd:	83 ec 14             	sub    $0x14,%esp
  8000d0:	6a 00                	push   $0x0
  8000d2:	e8 a6 09 00 00       	call   800a7d <sys_env_destroy>
  8000d7:	83 c4 10             	add    $0x10,%esp
  8000da:	c9                   	leave
  8000db:	c3                   	ret

008000dc <putch>:
  8000dc:	55                   	push   %ebp
  8000dd:	89 e5                	mov    %esp,%ebp
  8000df:	53                   	push   %ebx
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000e6:	8b 13                	mov    (%ebx),%edx
  8000e8:	8d 42 01             	lea    0x1(%edx),%eax
  8000eb:	89 03                	mov    %eax,(%ebx)
  8000ed:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000f0:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8000f4:	3d ff 00 00 00       	cmp    $0xff,%eax
  8000f9:	74 09                	je     800104 <putch+0x28>
  8000fb:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8000ff:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800102:	c9                   	leave
  800103:	c3                   	ret
  800104:	83 ec 08             	sub    $0x8,%esp
  800107:	68 ff 00 00 00       	push   $0xff
  80010c:	8d 43 08             	lea    0x8(%ebx),%eax
  80010f:	50                   	push   %eax
  800110:	e8 1e 09 00 00       	call   800a33 <sys_cputs>
  800115:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80011b:	83 c4 10             	add    $0x10,%esp
  80011e:	eb db                	jmp    8000fb <putch+0x1f>

00800120 <vcprintf>:
  800120:	55                   	push   %ebp
  800121:	89 e5                	mov    %esp,%ebp
  800123:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800129:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800130:	00 00 00 
  800133:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80013a:	00 00 00 
  80013d:	ff 75 0c             	push   0xc(%ebp)
  800140:	ff 75 08             	push   0x8(%ebp)
  800143:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800149:	50                   	push   %eax
  80014a:	68 dc 00 80 00       	push   $0x8000dc
  80014f:	e8 74 01 00 00       	call   8002c8 <vprintfmt>
  800154:	83 c4 08             	add    $0x8,%esp
  800157:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80015d:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800163:	50                   	push   %eax
  800164:	e8 ca 08 00 00       	call   800a33 <sys_cputs>
  800169:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80016f:	c9                   	leave
  800170:	c3                   	ret

00800171 <cprintf>:
  800171:	55                   	push   %ebp
  800172:	89 e5                	mov    %esp,%ebp
  800174:	83 ec 10             	sub    $0x10,%esp
  800177:	8d 45 0c             	lea    0xc(%ebp),%eax
  80017a:	50                   	push   %eax
  80017b:	ff 75 08             	push   0x8(%ebp)
  80017e:	e8 9d ff ff ff       	call   800120 <vcprintf>
  800183:	c9                   	leave
  800184:	c3                   	ret

00800185 <printnum>:
  800185:	55                   	push   %ebp
  800186:	89 e5                	mov    %esp,%ebp
  800188:	57                   	push   %edi
  800189:	56                   	push   %esi
  80018a:	53                   	push   %ebx
  80018b:	83 ec 1c             	sub    $0x1c,%esp
  80018e:	89 c7                	mov    %eax,%edi
  800190:	89 d6                	mov    %edx,%esi
  800192:	8b 45 08             	mov    0x8(%ebp),%eax
  800195:	8b 55 0c             	mov    0xc(%ebp),%edx
  800198:	89 d1                	mov    %edx,%ecx
  80019a:	89 c2                	mov    %eax,%edx
  80019c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80019f:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8001a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001a8:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001ab:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b2:	39 c2                	cmp    %eax,%edx
  8001b4:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8001b7:	72 3e                	jb     8001f7 <printnum+0x72>
  8001b9:	83 ec 0c             	sub    $0xc,%esp
  8001bc:	ff 75 18             	push   0x18(%ebp)
  8001bf:	83 eb 01             	sub    $0x1,%ebx
  8001c2:	53                   	push   %ebx
  8001c3:	50                   	push   %eax
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 e4             	push   -0x1c(%ebp)
  8001ca:	ff 75 e0             	push   -0x20(%ebp)
  8001cd:	ff 75 dc             	push   -0x24(%ebp)
  8001d0:	ff 75 d8             	push   -0x28(%ebp)
  8001d3:	e8 08 0b 00 00       	call   800ce0 <__udivdi3>
  8001d8:	83 c4 18             	add    $0x18,%esp
  8001db:	52                   	push   %edx
  8001dc:	50                   	push   %eax
  8001dd:	89 f2                	mov    %esi,%edx
  8001df:	89 f8                	mov    %edi,%eax
  8001e1:	e8 9f ff ff ff       	call   800185 <printnum>
  8001e6:	83 c4 20             	add    $0x20,%esp
  8001e9:	eb 13                	jmp    8001fe <printnum+0x79>
  8001eb:	83 ec 08             	sub    $0x8,%esp
  8001ee:	56                   	push   %esi
  8001ef:	ff 75 18             	push   0x18(%ebp)
  8001f2:	ff d7                	call   *%edi
  8001f4:	83 c4 10             	add    $0x10,%esp
  8001f7:	83 eb 01             	sub    $0x1,%ebx
  8001fa:	85 db                	test   %ebx,%ebx
  8001fc:	7f ed                	jg     8001eb <printnum+0x66>
  8001fe:	83 ec 08             	sub    $0x8,%esp
  800201:	56                   	push   %esi
  800202:	83 ec 04             	sub    $0x4,%esp
  800205:	ff 75 e4             	push   -0x1c(%ebp)
  800208:	ff 75 e0             	push   -0x20(%ebp)
  80020b:	ff 75 dc             	push   -0x24(%ebp)
  80020e:	ff 75 d8             	push   -0x28(%ebp)
  800211:	e8 fa 0b 00 00       	call   800e10 <__umoddi3>
  800216:	83 c4 14             	add    $0x14,%esp
  800219:	0f be 80 86 0f 80 00 	movsbl 0x800f86(%eax),%eax
  800220:	50                   	push   %eax
  800221:	ff d7                	call   *%edi
  800223:	83 c4 10             	add    $0x10,%esp
  800226:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800229:	5b                   	pop    %ebx
  80022a:	5e                   	pop    %esi
  80022b:	5f                   	pop    %edi
  80022c:	5d                   	pop    %ebp
  80022d:	c3                   	ret

0080022e <getuint>:
  80022e:	83 fa 01             	cmp    $0x1,%edx
  800231:	7f 13                	jg     800246 <getuint+0x18>
  800233:	85 d2                	test   %edx,%edx
  800235:	74 1c                	je     800253 <getuint+0x25>
  800237:	8b 10                	mov    (%eax),%edx
  800239:	8d 4a 04             	lea    0x4(%edx),%ecx
  80023c:	89 08                	mov    %ecx,(%eax)
  80023e:	8b 02                	mov    (%edx),%eax
  800240:	ba 00 00 00 00       	mov    $0x0,%edx
  800245:	c3                   	ret
  800246:	8b 10                	mov    (%eax),%edx
  800248:	8d 4a 08             	lea    0x8(%edx),%ecx
  80024b:	89 08                	mov    %ecx,(%eax)
  80024d:	8b 02                	mov    (%edx),%eax
  80024f:	8b 52 04             	mov    0x4(%edx),%edx
  800252:	c3                   	ret
  800253:	8b 10                	mov    (%eax),%edx
  800255:	8d 4a 04             	lea    0x4(%edx),%ecx
  800258:	89 08                	mov    %ecx,(%eax)
  80025a:	8b 02                	mov    (%edx),%eax
  80025c:	ba 00 00 00 00       	mov    $0x0,%edx
  800261:	c3                   	ret

00800262 <getint>:
  800262:	83 fa 01             	cmp    $0x1,%edx
  800265:	7f 0f                	jg     800276 <getint+0x14>
  800267:	85 d2                	test   %edx,%edx
  800269:	74 18                	je     800283 <getint+0x21>
  80026b:	8b 10                	mov    (%eax),%edx
  80026d:	8d 4a 04             	lea    0x4(%edx),%ecx
  800270:	89 08                	mov    %ecx,(%eax)
  800272:	8b 02                	mov    (%edx),%eax
  800274:	99                   	cltd
  800275:	c3                   	ret
  800276:	8b 10                	mov    (%eax),%edx
  800278:	8d 4a 08             	lea    0x8(%edx),%ecx
  80027b:	89 08                	mov    %ecx,(%eax)
  80027d:	8b 02                	mov    (%edx),%eax
  80027f:	8b 52 04             	mov    0x4(%edx),%edx
  800282:	c3                   	ret
  800283:	8b 10                	mov    (%eax),%edx
  800285:	8d 4a 04             	lea    0x4(%edx),%ecx
  800288:	89 08                	mov    %ecx,(%eax)
  80028a:	8b 02                	mov    (%edx),%eax
  80028c:	99                   	cltd
  80028d:	c3                   	ret

0080028e <sprintputch>:
  80028e:	55                   	push   %ebp
  80028f:	89 e5                	mov    %esp,%ebp
  800291:	8b 45 0c             	mov    0xc(%ebp),%eax
  800294:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800298:	8b 10                	mov    (%eax),%edx
  80029a:	3b 50 04             	cmp    0x4(%eax),%edx
  80029d:	73 0a                	jae    8002a9 <sprintputch+0x1b>
  80029f:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002a2:	89 08                	mov    %ecx,(%eax)
  8002a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8002a7:	88 02                	mov    %al,(%edx)
  8002a9:	5d                   	pop    %ebp
  8002aa:	c3                   	ret

008002ab <printfmt>:
  8002ab:	55                   	push   %ebp
  8002ac:	89 e5                	mov    %esp,%ebp
  8002ae:	83 ec 08             	sub    $0x8,%esp
  8002b1:	8d 45 14             	lea    0x14(%ebp),%eax
  8002b4:	50                   	push   %eax
  8002b5:	ff 75 10             	push   0x10(%ebp)
  8002b8:	ff 75 0c             	push   0xc(%ebp)
  8002bb:	ff 75 08             	push   0x8(%ebp)
  8002be:	e8 05 00 00 00       	call   8002c8 <vprintfmt>
  8002c3:	83 c4 10             	add    $0x10,%esp
  8002c6:	c9                   	leave
  8002c7:	c3                   	ret

008002c8 <vprintfmt>:
  8002c8:	55                   	push   %ebp
  8002c9:	89 e5                	mov    %esp,%ebp
  8002cb:	57                   	push   %edi
  8002cc:	56                   	push   %esi
  8002cd:	53                   	push   %ebx
  8002ce:	83 ec 2c             	sub    $0x2c,%esp
  8002d1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002d4:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002d7:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002da:	eb 0a                	jmp    8002e6 <vprintfmt+0x1e>
  8002dc:	83 ec 08             	sub    $0x8,%esp
  8002df:	56                   	push   %esi
  8002e0:	50                   	push   %eax
  8002e1:	ff d3                	call   *%ebx
  8002e3:	83 c4 10             	add    $0x10,%esp
  8002e6:	83 c7 01             	add    $0x1,%edi
  8002e9:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8002ed:	83 f8 25             	cmp    $0x25,%eax
  8002f0:	74 0c                	je     8002fe <vprintfmt+0x36>
  8002f2:	85 c0                	test   %eax,%eax
  8002f4:	75 e6                	jne    8002dc <vprintfmt+0x14>
  8002f6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002f9:	5b                   	pop    %ebx
  8002fa:	5e                   	pop    %esi
  8002fb:	5f                   	pop    %edi
  8002fc:	5d                   	pop    %ebp
  8002fd:	c3                   	ret
  8002fe:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800302:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800309:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800310:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800317:	b9 00 00 00 00       	mov    $0x0,%ecx
  80031c:	8d 47 01             	lea    0x1(%edi),%eax
  80031f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800322:	0f b6 17             	movzbl (%edi),%edx
  800325:	8d 42 dd             	lea    -0x23(%edx),%eax
  800328:	3c 55                	cmp    $0x55,%al
  80032a:	0f 87 c3 02 00 00    	ja     8005f3 <vprintfmt+0x32b>
  800330:	0f b6 c0             	movzbl %al,%eax
  800333:	ff 24 85 80 10 80 00 	jmp    *0x801080(,%eax,4)
  80033a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80033d:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800341:	eb d9                	jmp    80031c <vprintfmt+0x54>
  800343:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800346:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80034a:	eb d0                	jmp    80031c <vprintfmt+0x54>
  80034c:	0f b6 d2             	movzbl %dl,%edx
  80034f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800352:	b8 00 00 00 00       	mov    $0x0,%eax
  800357:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80035a:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80035d:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800361:	0f be 17             	movsbl (%edi),%edx
  800364:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800367:	83 f9 09             	cmp    $0x9,%ecx
  80036a:	77 52                	ja     8003be <vprintfmt+0xf6>
  80036c:	83 c7 01             	add    $0x1,%edi
  80036f:	eb e9                	jmp    80035a <vprintfmt+0x92>
  800371:	8b 45 14             	mov    0x14(%ebp),%eax
  800374:	8d 50 04             	lea    0x4(%eax),%edx
  800377:	89 55 14             	mov    %edx,0x14(%ebp)
  80037a:	8b 00                	mov    (%eax),%eax
  80037c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80037f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800382:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800386:	79 94                	jns    80031c <vprintfmt+0x54>
  800388:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80038b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80038e:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800395:	eb 85                	jmp    80031c <vprintfmt+0x54>
  800397:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80039a:	85 d2                	test   %edx,%edx
  80039c:	b8 00 00 00 00       	mov    $0x0,%eax
  8003a1:	0f 49 c2             	cmovns %edx,%eax
  8003a4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003a7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003aa:	e9 6d ff ff ff       	jmp    80031c <vprintfmt+0x54>
  8003af:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003b2:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8003b9:	e9 5e ff ff ff       	jmp    80031c <vprintfmt+0x54>
  8003be:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8003c1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003c4:	eb bc                	jmp    800382 <vprintfmt+0xba>
  8003c6:	83 c1 01             	add    $0x1,%ecx
  8003c9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003cc:	e9 4b ff ff ff       	jmp    80031c <vprintfmt+0x54>
  8003d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8003d4:	8d 50 04             	lea    0x4(%eax),%edx
  8003d7:	89 55 14             	mov    %edx,0x14(%ebp)
  8003da:	83 ec 08             	sub    $0x8,%esp
  8003dd:	56                   	push   %esi
  8003de:	ff 30                	push   (%eax)
  8003e0:	ff d3                	call   *%ebx
  8003e2:	83 c4 10             	add    $0x10,%esp
  8003e5:	e9 a0 01 00 00       	jmp    80058a <vprintfmt+0x2c2>
  8003ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8003ed:	8d 50 04             	lea    0x4(%eax),%edx
  8003f0:	89 55 14             	mov    %edx,0x14(%ebp)
  8003f3:	8b 10                	mov    (%eax),%edx
  8003f5:	89 d0                	mov    %edx,%eax
  8003f7:	f7 d8                	neg    %eax
  8003f9:	0f 48 c2             	cmovs  %edx,%eax
  8003fc:	83 f8 08             	cmp    $0x8,%eax
  8003ff:	7f 20                	jg     800421 <vprintfmt+0x159>
  800401:	8b 14 85 e0 11 80 00 	mov    0x8011e0(,%eax,4),%edx
  800408:	85 d2                	test   %edx,%edx
  80040a:	74 15                	je     800421 <vprintfmt+0x159>
  80040c:	52                   	push   %edx
  80040d:	68 a7 0f 80 00       	push   $0x800fa7
  800412:	56                   	push   %esi
  800413:	53                   	push   %ebx
  800414:	e8 92 fe ff ff       	call   8002ab <printfmt>
  800419:	83 c4 10             	add    $0x10,%esp
  80041c:	e9 69 01 00 00       	jmp    80058a <vprintfmt+0x2c2>
  800421:	50                   	push   %eax
  800422:	68 9e 0f 80 00       	push   $0x800f9e
  800427:	56                   	push   %esi
  800428:	53                   	push   %ebx
  800429:	e8 7d fe ff ff       	call   8002ab <printfmt>
  80042e:	83 c4 10             	add    $0x10,%esp
  800431:	e9 54 01 00 00       	jmp    80058a <vprintfmt+0x2c2>
  800436:	8b 45 14             	mov    0x14(%ebp),%eax
  800439:	8d 50 04             	lea    0x4(%eax),%edx
  80043c:	89 55 14             	mov    %edx,0x14(%ebp)
  80043f:	8b 08                	mov    (%eax),%ecx
  800441:	85 c9                	test   %ecx,%ecx
  800443:	b8 97 0f 80 00       	mov    $0x800f97,%eax
  800448:	0f 45 c1             	cmovne %ecx,%eax
  80044b:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80044e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800452:	7e 06                	jle    80045a <vprintfmt+0x192>
  800454:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800458:	75 0b                	jne    800465 <vprintfmt+0x19d>
  80045a:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80045d:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800460:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800463:	eb 5c                	jmp    8004c1 <vprintfmt+0x1f9>
  800465:	83 ec 08             	sub    $0x8,%esp
  800468:	ff 75 d0             	push   -0x30(%ebp)
  80046b:	ff 75 cc             	push   -0x34(%ebp)
  80046e:	e8 20 02 00 00       	call   800693 <strnlen>
  800473:	89 c2                	mov    %eax,%edx
  800475:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800478:	29 d0                	sub    %edx,%eax
  80047a:	83 c4 10             	add    $0x10,%esp
  80047d:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800481:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800484:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800487:	89 c3                	mov    %eax,%ebx
  800489:	eb 0e                	jmp    800499 <vprintfmt+0x1d1>
  80048b:	83 ec 08             	sub    $0x8,%esp
  80048e:	56                   	push   %esi
  80048f:	57                   	push   %edi
  800490:	ff 55 08             	call   *0x8(%ebp)
  800493:	83 eb 01             	sub    $0x1,%ebx
  800496:	83 c4 10             	add    $0x10,%esp
  800499:	85 db                	test   %ebx,%ebx
  80049b:	7f ee                	jg     80048b <vprintfmt+0x1c3>
  80049d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004a0:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004a3:	85 c0                	test   %eax,%eax
  8004a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8004aa:	0f 49 d0             	cmovns %eax,%edx
  8004ad:	29 d0                	sub    %edx,%eax
  8004af:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004b2:	eb a6                	jmp    80045a <vprintfmt+0x192>
  8004b4:	83 ec 08             	sub    $0x8,%esp
  8004b7:	56                   	push   %esi
  8004b8:	52                   	push   %edx
  8004b9:	ff 55 08             	call   *0x8(%ebp)
  8004bc:	83 c4 10             	add    $0x10,%esp
  8004bf:	89 d9                	mov    %ebx,%ecx
  8004c1:	8d 59 01             	lea    0x1(%ecx),%ebx
  8004c4:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8004c8:	0f be d0             	movsbl %al,%edx
  8004cb:	85 d2                	test   %edx,%edx
  8004cd:	74 28                	je     8004f7 <vprintfmt+0x22f>
  8004cf:	85 ff                	test   %edi,%edi
  8004d1:	78 05                	js     8004d8 <vprintfmt+0x210>
  8004d3:	83 ef 01             	sub    $0x1,%edi
  8004d6:	78 2e                	js     800506 <vprintfmt+0x23e>
  8004d8:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004dc:	74 d6                	je     8004b4 <vprintfmt+0x1ec>
  8004de:	0f be c0             	movsbl %al,%eax
  8004e1:	83 e8 20             	sub    $0x20,%eax
  8004e4:	83 f8 5e             	cmp    $0x5e,%eax
  8004e7:	76 cb                	jbe    8004b4 <vprintfmt+0x1ec>
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	56                   	push   %esi
  8004ed:	6a 3f                	push   $0x3f
  8004ef:	ff 55 08             	call   *0x8(%ebp)
  8004f2:	83 c4 10             	add    $0x10,%esp
  8004f5:	eb c8                	jmp    8004bf <vprintfmt+0x1f7>
  8004f7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004fa:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8004fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800500:	01 c7                	add    %eax,%edi
  800502:	29 cf                	sub    %ecx,%edi
  800504:	eb 13                	jmp    800519 <vprintfmt+0x251>
  800506:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800509:	eb ef                	jmp    8004fa <vprintfmt+0x232>
  80050b:	83 ec 08             	sub    $0x8,%esp
  80050e:	56                   	push   %esi
  80050f:	6a 20                	push   $0x20
  800511:	ff d3                	call   *%ebx
  800513:	83 ef 01             	sub    $0x1,%edi
  800516:	83 c4 10             	add    $0x10,%esp
  800519:	85 ff                	test   %edi,%edi
  80051b:	7f ee                	jg     80050b <vprintfmt+0x243>
  80051d:	eb 6b                	jmp    80058a <vprintfmt+0x2c2>
  80051f:	89 ca                	mov    %ecx,%edx
  800521:	8d 45 14             	lea    0x14(%ebp),%eax
  800524:	e8 39 fd ff ff       	call   800262 <getint>
  800529:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80052c:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80052f:	85 d2                	test   %edx,%edx
  800531:	78 0b                	js     80053e <vprintfmt+0x276>
  800533:	89 d1                	mov    %edx,%ecx
  800535:	89 c2                	mov    %eax,%edx
  800537:	bf 0a 00 00 00       	mov    $0xa,%edi
  80053c:	eb 32                	jmp    800570 <vprintfmt+0x2a8>
  80053e:	83 ec 08             	sub    $0x8,%esp
  800541:	56                   	push   %esi
  800542:	6a 2d                	push   $0x2d
  800544:	ff d3                	call   *%ebx
  800546:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800549:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80054c:	f7 da                	neg    %edx
  80054e:	83 d1 00             	adc    $0x0,%ecx
  800551:	f7 d9                	neg    %ecx
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	bf 0a 00 00 00       	mov    $0xa,%edi
  80055b:	eb 13                	jmp    800570 <vprintfmt+0x2a8>
  80055d:	89 ca                	mov    %ecx,%edx
  80055f:	8d 45 14             	lea    0x14(%ebp),%eax
  800562:	e8 c7 fc ff ff       	call   80022e <getuint>
  800567:	89 d1                	mov    %edx,%ecx
  800569:	89 c2                	mov    %eax,%edx
  80056b:	bf 0a 00 00 00       	mov    $0xa,%edi
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800577:	50                   	push   %eax
  800578:	ff 75 e0             	push   -0x20(%ebp)
  80057b:	57                   	push   %edi
  80057c:	51                   	push   %ecx
  80057d:	52                   	push   %edx
  80057e:	89 f2                	mov    %esi,%edx
  800580:	89 d8                	mov    %ebx,%eax
  800582:	e8 fe fb ff ff       	call   800185 <printnum>
  800587:	83 c4 20             	add    $0x20,%esp
  80058a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80058d:	e9 54 fd ff ff       	jmp    8002e6 <vprintfmt+0x1e>
  800592:	89 ca                	mov    %ecx,%edx
  800594:	8d 45 14             	lea    0x14(%ebp),%eax
  800597:	e8 92 fc ff ff       	call   80022e <getuint>
  80059c:	89 d1                	mov    %edx,%ecx
  80059e:	89 c2                	mov    %eax,%edx
  8005a0:	bf 08 00 00 00       	mov    $0x8,%edi
  8005a5:	eb c9                	jmp    800570 <vprintfmt+0x2a8>
  8005a7:	83 ec 08             	sub    $0x8,%esp
  8005aa:	56                   	push   %esi
  8005ab:	6a 30                	push   $0x30
  8005ad:	ff d3                	call   *%ebx
  8005af:	83 c4 08             	add    $0x8,%esp
  8005b2:	56                   	push   %esi
  8005b3:	6a 78                	push   $0x78
  8005b5:	ff d3                	call   *%ebx
  8005b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8005ba:	8d 50 04             	lea    0x4(%eax),%edx
  8005bd:	89 55 14             	mov    %edx,0x14(%ebp)
  8005c0:	8b 10                	mov    (%eax),%edx
  8005c2:	b9 00 00 00 00       	mov    $0x0,%ecx
  8005c7:	83 c4 10             	add    $0x10,%esp
  8005ca:	bf 10 00 00 00       	mov    $0x10,%edi
  8005cf:	eb 9f                	jmp    800570 <vprintfmt+0x2a8>
  8005d1:	89 ca                	mov    %ecx,%edx
  8005d3:	8d 45 14             	lea    0x14(%ebp),%eax
  8005d6:	e8 53 fc ff ff       	call   80022e <getuint>
  8005db:	89 d1                	mov    %edx,%ecx
  8005dd:	89 c2                	mov    %eax,%edx
  8005df:	bf 10 00 00 00       	mov    $0x10,%edi
  8005e4:	eb 8a                	jmp    800570 <vprintfmt+0x2a8>
  8005e6:	83 ec 08             	sub    $0x8,%esp
  8005e9:	56                   	push   %esi
  8005ea:	6a 25                	push   $0x25
  8005ec:	ff d3                	call   *%ebx
  8005ee:	83 c4 10             	add    $0x10,%esp
  8005f1:	eb 97                	jmp    80058a <vprintfmt+0x2c2>
  8005f3:	83 ec 08             	sub    $0x8,%esp
  8005f6:	56                   	push   %esi
  8005f7:	6a 25                	push   $0x25
  8005f9:	ff d3                	call   *%ebx
  8005fb:	83 c4 10             	add    $0x10,%esp
  8005fe:	89 f8                	mov    %edi,%eax
  800600:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800604:	74 05                	je     80060b <vprintfmt+0x343>
  800606:	83 e8 01             	sub    $0x1,%eax
  800609:	eb f5                	jmp    800600 <vprintfmt+0x338>
  80060b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80060e:	e9 77 ff ff ff       	jmp    80058a <vprintfmt+0x2c2>

00800613 <vsnprintf>:
  800613:	55                   	push   %ebp
  800614:	89 e5                	mov    %esp,%ebp
  800616:	83 ec 18             	sub    $0x18,%esp
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80061f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800622:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800626:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800629:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800630:	85 c0                	test   %eax,%eax
  800632:	74 26                	je     80065a <vsnprintf+0x47>
  800634:	85 d2                	test   %edx,%edx
  800636:	7e 22                	jle    80065a <vsnprintf+0x47>
  800638:	ff 75 14             	push   0x14(%ebp)
  80063b:	ff 75 10             	push   0x10(%ebp)
  80063e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800641:	50                   	push   %eax
  800642:	68 8e 02 80 00       	push   $0x80028e
  800647:	e8 7c fc ff ff       	call   8002c8 <vprintfmt>
  80064c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80064f:	c6 00 00             	movb   $0x0,(%eax)
  800652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800655:	83 c4 10             	add    $0x10,%esp
  800658:	c9                   	leave
  800659:	c3                   	ret
  80065a:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80065f:	eb f7                	jmp    800658 <vsnprintf+0x45>

00800661 <snprintf>:
  800661:	55                   	push   %ebp
  800662:	89 e5                	mov    %esp,%ebp
  800664:	83 ec 08             	sub    $0x8,%esp
  800667:	8d 45 14             	lea    0x14(%ebp),%eax
  80066a:	50                   	push   %eax
  80066b:	ff 75 10             	push   0x10(%ebp)
  80066e:	ff 75 0c             	push   0xc(%ebp)
  800671:	ff 75 08             	push   0x8(%ebp)
  800674:	e8 9a ff ff ff       	call   800613 <vsnprintf>
  800679:	c9                   	leave
  80067a:	c3                   	ret

0080067b <strlen>:
  80067b:	55                   	push   %ebp
  80067c:	89 e5                	mov    %esp,%ebp
  80067e:	8b 55 08             	mov    0x8(%ebp),%edx
  800681:	b8 00 00 00 00       	mov    $0x0,%eax
  800686:	eb 03                	jmp    80068b <strlen+0x10>
  800688:	83 c0 01             	add    $0x1,%eax
  80068b:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80068f:	75 f7                	jne    800688 <strlen+0xd>
  800691:	5d                   	pop    %ebp
  800692:	c3                   	ret

00800693 <strnlen>:
  800693:	55                   	push   %ebp
  800694:	89 e5                	mov    %esp,%ebp
  800696:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800699:	8b 55 0c             	mov    0xc(%ebp),%edx
  80069c:	b8 00 00 00 00       	mov    $0x0,%eax
  8006a1:	eb 03                	jmp    8006a6 <strnlen+0x13>
  8006a3:	83 c0 01             	add    $0x1,%eax
  8006a6:	39 d0                	cmp    %edx,%eax
  8006a8:	74 08                	je     8006b2 <strnlen+0x1f>
  8006aa:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006ae:	75 f3                	jne    8006a3 <strnlen+0x10>
  8006b0:	89 c2                	mov    %eax,%edx
  8006b2:	89 d0                	mov    %edx,%eax
  8006b4:	5d                   	pop    %ebp
  8006b5:	c3                   	ret

008006b6 <strcpy>:
  8006b6:	55                   	push   %ebp
  8006b7:	89 e5                	mov    %esp,%ebp
  8006b9:	53                   	push   %ebx
  8006ba:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006bd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8006c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8006c5:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8006c9:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8006cc:	83 c0 01             	add    $0x1,%eax
  8006cf:	84 d2                	test   %dl,%dl
  8006d1:	75 f2                	jne    8006c5 <strcpy+0xf>
  8006d3:	89 c8                	mov    %ecx,%eax
  8006d5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006d8:	c9                   	leave
  8006d9:	c3                   	ret

008006da <strcat>:
  8006da:	55                   	push   %ebp
  8006db:	89 e5                	mov    %esp,%ebp
  8006dd:	53                   	push   %ebx
  8006de:	83 ec 10             	sub    $0x10,%esp
  8006e1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006e4:	53                   	push   %ebx
  8006e5:	e8 91 ff ff ff       	call   80067b <strlen>
  8006ea:	83 c4 08             	add    $0x8,%esp
  8006ed:	ff 75 0c             	push   0xc(%ebp)
  8006f0:	01 d8                	add    %ebx,%eax
  8006f2:	50                   	push   %eax
  8006f3:	e8 be ff ff ff       	call   8006b6 <strcpy>
  8006f8:	89 d8                	mov    %ebx,%eax
  8006fa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006fd:	c9                   	leave
  8006fe:	c3                   	ret

008006ff <strncpy>:
  8006ff:	55                   	push   %ebp
  800700:	89 e5                	mov    %esp,%ebp
  800702:	56                   	push   %esi
  800703:	53                   	push   %ebx
  800704:	8b 75 08             	mov    0x8(%ebp),%esi
  800707:	8b 55 0c             	mov    0xc(%ebp),%edx
  80070a:	89 f3                	mov    %esi,%ebx
  80070c:	03 5d 10             	add    0x10(%ebp),%ebx
  80070f:	89 f0                	mov    %esi,%eax
  800711:	eb 0f                	jmp    800722 <strncpy+0x23>
  800713:	83 c0 01             	add    $0x1,%eax
  800716:	0f b6 0a             	movzbl (%edx),%ecx
  800719:	88 48 ff             	mov    %cl,-0x1(%eax)
  80071c:	80 f9 01             	cmp    $0x1,%cl
  80071f:	83 da ff             	sbb    $0xffffffff,%edx
  800722:	39 d8                	cmp    %ebx,%eax
  800724:	75 ed                	jne    800713 <strncpy+0x14>
  800726:	89 f0                	mov    %esi,%eax
  800728:	5b                   	pop    %ebx
  800729:	5e                   	pop    %esi
  80072a:	5d                   	pop    %ebp
  80072b:	c3                   	ret

0080072c <strlcpy>:
  80072c:	55                   	push   %ebp
  80072d:	89 e5                	mov    %esp,%ebp
  80072f:	56                   	push   %esi
  800730:	53                   	push   %ebx
  800731:	8b 75 08             	mov    0x8(%ebp),%esi
  800734:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800737:	8b 55 10             	mov    0x10(%ebp),%edx
  80073a:	89 f0                	mov    %esi,%eax
  80073c:	85 d2                	test   %edx,%edx
  80073e:	74 21                	je     800761 <strlcpy+0x35>
  800740:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800744:	89 f2                	mov    %esi,%edx
  800746:	eb 09                	jmp    800751 <strlcpy+0x25>
  800748:	83 c1 01             	add    $0x1,%ecx
  80074b:	83 c2 01             	add    $0x1,%edx
  80074e:	88 5a ff             	mov    %bl,-0x1(%edx)
  800751:	39 c2                	cmp    %eax,%edx
  800753:	74 09                	je     80075e <strlcpy+0x32>
  800755:	0f b6 19             	movzbl (%ecx),%ebx
  800758:	84 db                	test   %bl,%bl
  80075a:	75 ec                	jne    800748 <strlcpy+0x1c>
  80075c:	89 d0                	mov    %edx,%eax
  80075e:	c6 00 00             	movb   $0x0,(%eax)
  800761:	29 f0                	sub    %esi,%eax
  800763:	5b                   	pop    %ebx
  800764:	5e                   	pop    %esi
  800765:	5d                   	pop    %ebp
  800766:	c3                   	ret

00800767 <strcmp>:
  800767:	55                   	push   %ebp
  800768:	89 e5                	mov    %esp,%ebp
  80076a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80076d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800770:	eb 06                	jmp    800778 <strcmp+0x11>
  800772:	83 c1 01             	add    $0x1,%ecx
  800775:	83 c2 01             	add    $0x1,%edx
  800778:	0f b6 01             	movzbl (%ecx),%eax
  80077b:	84 c0                	test   %al,%al
  80077d:	74 04                	je     800783 <strcmp+0x1c>
  80077f:	3a 02                	cmp    (%edx),%al
  800781:	74 ef                	je     800772 <strcmp+0xb>
  800783:	0f b6 c0             	movzbl %al,%eax
  800786:	0f b6 12             	movzbl (%edx),%edx
  800789:	29 d0                	sub    %edx,%eax
  80078b:	5d                   	pop    %ebp
  80078c:	c3                   	ret

0080078d <strncmp>:
  80078d:	55                   	push   %ebp
  80078e:	89 e5                	mov    %esp,%ebp
  800790:	53                   	push   %ebx
  800791:	8b 45 08             	mov    0x8(%ebp),%eax
  800794:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800797:	8b 55 10             	mov    0x10(%ebp),%edx
  80079a:	eb 09                	jmp    8007a5 <strncmp+0x18>
  80079c:	83 ea 01             	sub    $0x1,%edx
  80079f:	83 c0 01             	add    $0x1,%eax
  8007a2:	83 c1 01             	add    $0x1,%ecx
  8007a5:	85 d2                	test   %edx,%edx
  8007a7:	74 18                	je     8007c1 <strncmp+0x34>
  8007a9:	0f b6 18             	movzbl (%eax),%ebx
  8007ac:	84 db                	test   %bl,%bl
  8007ae:	74 04                	je     8007b4 <strncmp+0x27>
  8007b0:	3a 19                	cmp    (%ecx),%bl
  8007b2:	74 e8                	je     80079c <strncmp+0xf>
  8007b4:	0f b6 00             	movzbl (%eax),%eax
  8007b7:	0f b6 11             	movzbl (%ecx),%edx
  8007ba:	29 d0                	sub    %edx,%eax
  8007bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007bf:	c9                   	leave
  8007c0:	c3                   	ret
  8007c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8007c6:	eb f4                	jmp    8007bc <strncmp+0x2f>

008007c8 <strchr>:
  8007c8:	55                   	push   %ebp
  8007c9:	89 e5                	mov    %esp,%ebp
  8007cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ce:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007d2:	eb 03                	jmp    8007d7 <strchr+0xf>
  8007d4:	83 c0 01             	add    $0x1,%eax
  8007d7:	0f b6 10             	movzbl (%eax),%edx
  8007da:	84 d2                	test   %dl,%dl
  8007dc:	74 06                	je     8007e4 <strchr+0x1c>
  8007de:	38 ca                	cmp    %cl,%dl
  8007e0:	75 f2                	jne    8007d4 <strchr+0xc>
  8007e2:	eb 05                	jmp    8007e9 <strchr+0x21>
  8007e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8007e9:	5d                   	pop    %ebp
  8007ea:	c3                   	ret

008007eb <strfind>:
  8007eb:	55                   	push   %ebp
  8007ec:	89 e5                	mov    %esp,%ebp
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007f5:	0f b6 10             	movzbl (%eax),%edx
  8007f8:	38 ca                	cmp    %cl,%dl
  8007fa:	74 09                	je     800805 <strfind+0x1a>
  8007fc:	84 d2                	test   %dl,%dl
  8007fe:	74 05                	je     800805 <strfind+0x1a>
  800800:	83 c0 01             	add    $0x1,%eax
  800803:	eb f0                	jmp    8007f5 <strfind+0xa>
  800805:	5d                   	pop    %ebp
  800806:	c3                   	ret

00800807 <memset>:
  800807:	55                   	push   %ebp
  800808:	89 e5                	mov    %esp,%ebp
  80080a:	57                   	push   %edi
  80080b:	8b 55 08             	mov    0x8(%ebp),%edx
  80080e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800811:	85 c9                	test   %ecx,%ecx
  800813:	74 24                	je     800839 <memset+0x32>
  800815:	89 d0                	mov    %edx,%eax
  800817:	09 c8                	or     %ecx,%eax
  800819:	a8 03                	test   $0x3,%al
  80081b:	75 14                	jne    800831 <memset+0x2a>
  80081d:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800821:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800827:	c1 e9 02             	shr    $0x2,%ecx
  80082a:	89 d7                	mov    %edx,%edi
  80082c:	fc                   	cld
  80082d:	f3 ab                	rep stos %eax,%es:(%edi)
  80082f:	eb 08                	jmp    800839 <memset+0x32>
  800831:	89 d7                	mov    %edx,%edi
  800833:	8b 45 0c             	mov    0xc(%ebp),%eax
  800836:	fc                   	cld
  800837:	f3 aa                	rep stos %al,%es:(%edi)
  800839:	89 d0                	mov    %edx,%eax
  80083b:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80083e:	c9                   	leave
  80083f:	c3                   	ret

00800840 <memmove>:
  800840:	55                   	push   %ebp
  800841:	89 e5                	mov    %esp,%ebp
  800843:	57                   	push   %edi
  800844:	56                   	push   %esi
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	8b 75 0c             	mov    0xc(%ebp),%esi
  80084b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80084e:	39 c6                	cmp    %eax,%esi
  800850:	73 32                	jae    800884 <memmove+0x44>
  800852:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800855:	39 d0                	cmp    %edx,%eax
  800857:	73 2b                	jae    800884 <memmove+0x44>
  800859:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80085c:	89 fe                	mov    %edi,%esi
  80085e:	09 ce                	or     %ecx,%esi
  800860:	09 d6                	or     %edx,%esi
  800862:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800868:	75 0e                	jne    800878 <memmove+0x38>
  80086a:	83 ef 04             	sub    $0x4,%edi
  80086d:	8d 72 fc             	lea    -0x4(%edx),%esi
  800870:	c1 e9 02             	shr    $0x2,%ecx
  800873:	fd                   	std
  800874:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800876:	eb 09                	jmp    800881 <memmove+0x41>
  800878:	83 ef 01             	sub    $0x1,%edi
  80087b:	8d 72 ff             	lea    -0x1(%edx),%esi
  80087e:	fd                   	std
  80087f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800881:	fc                   	cld
  800882:	eb 1a                	jmp    80089e <memmove+0x5e>
  800884:	89 c2                	mov    %eax,%edx
  800886:	09 ca                	or     %ecx,%edx
  800888:	09 f2                	or     %esi,%edx
  80088a:	f6 c2 03             	test   $0x3,%dl
  80088d:	75 0a                	jne    800899 <memmove+0x59>
  80088f:	c1 e9 02             	shr    $0x2,%ecx
  800892:	89 c7                	mov    %eax,%edi
  800894:	fc                   	cld
  800895:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800897:	eb 05                	jmp    80089e <memmove+0x5e>
  800899:	89 c7                	mov    %eax,%edi
  80089b:	fc                   	cld
  80089c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80089e:	5e                   	pop    %esi
  80089f:	5f                   	pop    %edi
  8008a0:	5d                   	pop    %ebp
  8008a1:	c3                   	ret

008008a2 <memcpy>:
  8008a2:	55                   	push   %ebp
  8008a3:	89 e5                	mov    %esp,%ebp
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	ff 75 10             	push   0x10(%ebp)
  8008ab:	ff 75 0c             	push   0xc(%ebp)
  8008ae:	ff 75 08             	push   0x8(%ebp)
  8008b1:	e8 8a ff ff ff       	call   800840 <memmove>
  8008b6:	c9                   	leave
  8008b7:	c3                   	ret

008008b8 <memcmp>:
  8008b8:	55                   	push   %ebp
  8008b9:	89 e5                	mov    %esp,%ebp
  8008bb:	56                   	push   %esi
  8008bc:	53                   	push   %ebx
  8008bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008c3:	89 c6                	mov    %eax,%esi
  8008c5:	03 75 10             	add    0x10(%ebp),%esi
  8008c8:	eb 06                	jmp    8008d0 <memcmp+0x18>
  8008ca:	83 c0 01             	add    $0x1,%eax
  8008cd:	83 c2 01             	add    $0x1,%edx
  8008d0:	39 f0                	cmp    %esi,%eax
  8008d2:	74 14                	je     8008e8 <memcmp+0x30>
  8008d4:	0f b6 08             	movzbl (%eax),%ecx
  8008d7:	0f b6 1a             	movzbl (%edx),%ebx
  8008da:	38 d9                	cmp    %bl,%cl
  8008dc:	74 ec                	je     8008ca <memcmp+0x12>
  8008de:	0f b6 c1             	movzbl %cl,%eax
  8008e1:	0f b6 db             	movzbl %bl,%ebx
  8008e4:	29 d8                	sub    %ebx,%eax
  8008e6:	eb 05                	jmp    8008ed <memcmp+0x35>
  8008e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8008ed:	5b                   	pop    %ebx
  8008ee:	5e                   	pop    %esi
  8008ef:	5d                   	pop    %ebp
  8008f0:	c3                   	ret

008008f1 <memfind>:
  8008f1:	55                   	push   %ebp
  8008f2:	89 e5                	mov    %esp,%ebp
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008fa:	89 c2                	mov    %eax,%edx
  8008fc:	03 55 10             	add    0x10(%ebp),%edx
  8008ff:	eb 03                	jmp    800904 <memfind+0x13>
  800901:	83 c0 01             	add    $0x1,%eax
  800904:	39 d0                	cmp    %edx,%eax
  800906:	73 04                	jae    80090c <memfind+0x1b>
  800908:	38 08                	cmp    %cl,(%eax)
  80090a:	75 f5                	jne    800901 <memfind+0x10>
  80090c:	5d                   	pop    %ebp
  80090d:	c3                   	ret

0080090e <strtol>:
  80090e:	55                   	push   %ebp
  80090f:	89 e5                	mov    %esp,%ebp
  800911:	57                   	push   %edi
  800912:	56                   	push   %esi
  800913:	53                   	push   %ebx
  800914:	8b 55 08             	mov    0x8(%ebp),%edx
  800917:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80091a:	eb 03                	jmp    80091f <strtol+0x11>
  80091c:	83 c2 01             	add    $0x1,%edx
  80091f:	0f b6 02             	movzbl (%edx),%eax
  800922:	3c 20                	cmp    $0x20,%al
  800924:	74 f6                	je     80091c <strtol+0xe>
  800926:	3c 09                	cmp    $0x9,%al
  800928:	74 f2                	je     80091c <strtol+0xe>
  80092a:	3c 2b                	cmp    $0x2b,%al
  80092c:	74 2a                	je     800958 <strtol+0x4a>
  80092e:	bf 00 00 00 00       	mov    $0x0,%edi
  800933:	3c 2d                	cmp    $0x2d,%al
  800935:	74 2b                	je     800962 <strtol+0x54>
  800937:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80093d:	75 0f                	jne    80094e <strtol+0x40>
  80093f:	80 3a 30             	cmpb   $0x30,(%edx)
  800942:	74 28                	je     80096c <strtol+0x5e>
  800944:	85 db                	test   %ebx,%ebx
  800946:	b8 0a 00 00 00       	mov    $0xa,%eax
  80094b:	0f 44 d8             	cmove  %eax,%ebx
  80094e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800953:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800956:	eb 46                	jmp    80099e <strtol+0x90>
  800958:	83 c2 01             	add    $0x1,%edx
  80095b:	bf 00 00 00 00       	mov    $0x0,%edi
  800960:	eb d5                	jmp    800937 <strtol+0x29>
  800962:	83 c2 01             	add    $0x1,%edx
  800965:	bf 01 00 00 00       	mov    $0x1,%edi
  80096a:	eb cb                	jmp    800937 <strtol+0x29>
  80096c:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800970:	74 0e                	je     800980 <strtol+0x72>
  800972:	85 db                	test   %ebx,%ebx
  800974:	75 d8                	jne    80094e <strtol+0x40>
  800976:	83 c2 01             	add    $0x1,%edx
  800979:	bb 08 00 00 00       	mov    $0x8,%ebx
  80097e:	eb ce                	jmp    80094e <strtol+0x40>
  800980:	83 c2 02             	add    $0x2,%edx
  800983:	bb 10 00 00 00       	mov    $0x10,%ebx
  800988:	eb c4                	jmp    80094e <strtol+0x40>
  80098a:	0f be c0             	movsbl %al,%eax
  80098d:	83 e8 30             	sub    $0x30,%eax
  800990:	3b 45 10             	cmp    0x10(%ebp),%eax
  800993:	7d 3a                	jge    8009cf <strtol+0xc1>
  800995:	83 c2 01             	add    $0x1,%edx
  800998:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  80099c:	01 c1                	add    %eax,%ecx
  80099e:	0f b6 02             	movzbl (%edx),%eax
  8009a1:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009a4:	89 f3                	mov    %esi,%ebx
  8009a6:	80 fb 09             	cmp    $0x9,%bl
  8009a9:	76 df                	jbe    80098a <strtol+0x7c>
  8009ab:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009ae:	89 f3                	mov    %esi,%ebx
  8009b0:	80 fb 19             	cmp    $0x19,%bl
  8009b3:	77 08                	ja     8009bd <strtol+0xaf>
  8009b5:	0f be c0             	movsbl %al,%eax
  8009b8:	83 e8 57             	sub    $0x57,%eax
  8009bb:	eb d3                	jmp    800990 <strtol+0x82>
  8009bd:	8d 70 bf             	lea    -0x41(%eax),%esi
  8009c0:	89 f3                	mov    %esi,%ebx
  8009c2:	80 fb 19             	cmp    $0x19,%bl
  8009c5:	77 08                	ja     8009cf <strtol+0xc1>
  8009c7:	0f be c0             	movsbl %al,%eax
  8009ca:	83 e8 37             	sub    $0x37,%eax
  8009cd:	eb c1                	jmp    800990 <strtol+0x82>
  8009cf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009d3:	74 05                	je     8009da <strtol+0xcc>
  8009d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d8:	89 10                	mov    %edx,(%eax)
  8009da:	89 c8                	mov    %ecx,%eax
  8009dc:	f7 d8                	neg    %eax
  8009de:	85 ff                	test   %edi,%edi
  8009e0:	0f 45 c8             	cmovne %eax,%ecx
  8009e3:	89 c8                	mov    %ecx,%eax
  8009e5:	5b                   	pop    %ebx
  8009e6:	5e                   	pop    %esi
  8009e7:	5f                   	pop    %edi
  8009e8:	5d                   	pop    %ebp
  8009e9:	c3                   	ret

008009ea <syscall>:
  8009ea:	55                   	push   %ebp
  8009eb:	89 e5                	mov    %esp,%ebp
  8009ed:	57                   	push   %edi
  8009ee:	56                   	push   %esi
  8009ef:	53                   	push   %ebx
  8009f0:	83 ec 1c             	sub    $0x1c,%esp
  8009f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8009f6:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8009f9:	89 ca                	mov    %ecx,%edx
  8009fb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009fe:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a01:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a04:	8b 75 14             	mov    0x14(%ebp),%esi
  800a07:	cd 30                	int    $0x30
  800a09:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a0d:	74 04                	je     800a13 <syscall+0x29>
  800a0f:	85 c0                	test   %eax,%eax
  800a11:	7f 08                	jg     800a1b <syscall+0x31>
  800a13:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a16:	5b                   	pop    %ebx
  800a17:	5e                   	pop    %esi
  800a18:	5f                   	pop    %edi
  800a19:	5d                   	pop    %ebp
  800a1a:	c3                   	ret
  800a1b:	83 ec 0c             	sub    $0xc,%esp
  800a1e:	50                   	push   %eax
  800a1f:	ff 75 e0             	push   -0x20(%ebp)
  800a22:	68 3d 10 80 00       	push   $0x80103d
  800a27:	6a 1e                	push   $0x1e
  800a29:	68 5a 10 80 00       	push   $0x80105a
  800a2e:	e8 64 02 00 00       	call   800c97 <_panic>

00800a33 <sys_cputs>:
  800a33:	55                   	push   %ebp
  800a34:	89 e5                	mov    %esp,%ebp
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	6a 00                	push   $0x0
  800a3b:	6a 00                	push   $0x0
  800a3d:	6a 00                	push   $0x0
  800a3f:	ff 75 0c             	push   0xc(%ebp)
  800a42:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a45:	ba 00 00 00 00       	mov    $0x0,%edx
  800a4a:	b8 00 00 00 00       	mov    $0x0,%eax
  800a4f:	e8 96 ff ff ff       	call   8009ea <syscall>
  800a54:	83 c4 10             	add    $0x10,%esp
  800a57:	c9                   	leave
  800a58:	c3                   	ret

00800a59 <sys_cgetc>:
  800a59:	55                   	push   %ebp
  800a5a:	89 e5                	mov    %esp,%ebp
  800a5c:	83 ec 08             	sub    $0x8,%esp
  800a5f:	6a 00                	push   $0x0
  800a61:	6a 00                	push   $0x0
  800a63:	6a 00                	push   $0x0
  800a65:	6a 00                	push   $0x0
  800a67:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a6c:	ba 00 00 00 00       	mov    $0x0,%edx
  800a71:	b8 01 00 00 00       	mov    $0x1,%eax
  800a76:	e8 6f ff ff ff       	call   8009ea <syscall>
  800a7b:	c9                   	leave
  800a7c:	c3                   	ret

00800a7d <sys_env_destroy>:
  800a7d:	55                   	push   %ebp
  800a7e:	89 e5                	mov    %esp,%ebp
  800a80:	83 ec 08             	sub    $0x8,%esp
  800a83:	6a 00                	push   $0x0
  800a85:	6a 00                	push   $0x0
  800a87:	6a 00                	push   $0x0
  800a89:	6a 00                	push   $0x0
  800a8b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a8e:	ba 01 00 00 00       	mov    $0x1,%edx
  800a93:	b8 03 00 00 00       	mov    $0x3,%eax
  800a98:	e8 4d ff ff ff       	call   8009ea <syscall>
  800a9d:	c9                   	leave
  800a9e:	c3                   	ret

00800a9f <sys_getenvid>:
  800a9f:	55                   	push   %ebp
  800aa0:	89 e5                	mov    %esp,%ebp
  800aa2:	83 ec 08             	sub    $0x8,%esp
  800aa5:	6a 00                	push   $0x0
  800aa7:	6a 00                	push   $0x0
  800aa9:	6a 00                	push   $0x0
  800aab:	6a 00                	push   $0x0
  800aad:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ab2:	ba 00 00 00 00       	mov    $0x0,%edx
  800ab7:	b8 02 00 00 00       	mov    $0x2,%eax
  800abc:	e8 29 ff ff ff       	call   8009ea <syscall>
  800ac1:	c9                   	leave
  800ac2:	c3                   	ret

00800ac3 <sys_yield>:
  800ac3:	55                   	push   %ebp
  800ac4:	89 e5                	mov    %esp,%ebp
  800ac6:	83 ec 08             	sub    $0x8,%esp
  800ac9:	6a 00                	push   $0x0
  800acb:	6a 00                	push   $0x0
  800acd:	6a 00                	push   $0x0
  800acf:	6a 00                	push   $0x0
  800ad1:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ad6:	ba 00 00 00 00       	mov    $0x0,%edx
  800adb:	b8 0a 00 00 00       	mov    $0xa,%eax
  800ae0:	e8 05 ff ff ff       	call   8009ea <syscall>
  800ae5:	83 c4 10             	add    $0x10,%esp
  800ae8:	c9                   	leave
  800ae9:	c3                   	ret

00800aea <sys_page_alloc>:
  800aea:	55                   	push   %ebp
  800aeb:	89 e5                	mov    %esp,%ebp
  800aed:	83 ec 08             	sub    $0x8,%esp
  800af0:	6a 00                	push   $0x0
  800af2:	6a 00                	push   $0x0
  800af4:	ff 75 10             	push   0x10(%ebp)
  800af7:	ff 75 0c             	push   0xc(%ebp)
  800afa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800afd:	ba 01 00 00 00       	mov    $0x1,%edx
  800b02:	b8 04 00 00 00       	mov    $0x4,%eax
  800b07:	e8 de fe ff ff       	call   8009ea <syscall>
  800b0c:	c9                   	leave
  800b0d:	c3                   	ret

00800b0e <sys_page_map>:
  800b0e:	55                   	push   %ebp
  800b0f:	89 e5                	mov    %esp,%ebp
  800b11:	83 ec 08             	sub    $0x8,%esp
  800b14:	ff 75 18             	push   0x18(%ebp)
  800b17:	ff 75 14             	push   0x14(%ebp)
  800b1a:	ff 75 10             	push   0x10(%ebp)
  800b1d:	ff 75 0c             	push   0xc(%ebp)
  800b20:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b23:	ba 01 00 00 00       	mov    $0x1,%edx
  800b28:	b8 05 00 00 00       	mov    $0x5,%eax
  800b2d:	e8 b8 fe ff ff       	call   8009ea <syscall>
  800b32:	c9                   	leave
  800b33:	c3                   	ret

00800b34 <sys_page_unmap>:
  800b34:	55                   	push   %ebp
  800b35:	89 e5                	mov    %esp,%ebp
  800b37:	83 ec 08             	sub    $0x8,%esp
  800b3a:	6a 00                	push   $0x0
  800b3c:	6a 00                	push   $0x0
  800b3e:	6a 00                	push   $0x0
  800b40:	ff 75 0c             	push   0xc(%ebp)
  800b43:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b46:	ba 01 00 00 00       	mov    $0x1,%edx
  800b4b:	b8 06 00 00 00       	mov    $0x6,%eax
  800b50:	e8 95 fe ff ff       	call   8009ea <syscall>
  800b55:	c9                   	leave
  800b56:	c3                   	ret

00800b57 <sys_env_set_status>:
  800b57:	55                   	push   %ebp
  800b58:	89 e5                	mov    %esp,%ebp
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	6a 00                	push   $0x0
  800b5f:	6a 00                	push   $0x0
  800b61:	6a 00                	push   $0x0
  800b63:	ff 75 0c             	push   0xc(%ebp)
  800b66:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b69:	ba 01 00 00 00       	mov    $0x1,%edx
  800b6e:	b8 08 00 00 00       	mov    $0x8,%eax
  800b73:	e8 72 fe ff ff       	call   8009ea <syscall>
  800b78:	c9                   	leave
  800b79:	c3                   	ret

00800b7a <sys_env_set_pgfault_upcall>:
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
  800b7d:	83 ec 08             	sub    $0x8,%esp
  800b80:	6a 00                	push   $0x0
  800b82:	6a 00                	push   $0x0
  800b84:	6a 00                	push   $0x0
  800b86:	ff 75 0c             	push   0xc(%ebp)
  800b89:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8c:	ba 01 00 00 00       	mov    $0x1,%edx
  800b91:	b8 09 00 00 00       	mov    $0x9,%eax
  800b96:	e8 4f fe ff ff       	call   8009ea <syscall>
  800b9b:	c9                   	leave
  800b9c:	c3                   	ret

00800b9d <sys_ipc_try_send>:
  800b9d:	55                   	push   %ebp
  800b9e:	89 e5                	mov    %esp,%ebp
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	6a 00                	push   $0x0
  800ba5:	ff 75 14             	push   0x14(%ebp)
  800ba8:	ff 75 10             	push   0x10(%ebp)
  800bab:	ff 75 0c             	push   0xc(%ebp)
  800bae:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bb1:	ba 00 00 00 00       	mov    $0x0,%edx
  800bb6:	b8 0b 00 00 00       	mov    $0xb,%eax
  800bbb:	e8 2a fe ff ff       	call   8009ea <syscall>
  800bc0:	c9                   	leave
  800bc1:	c3                   	ret

00800bc2 <sys_ipc_recv>:
  800bc2:	55                   	push   %ebp
  800bc3:	89 e5                	mov    %esp,%ebp
  800bc5:	83 ec 08             	sub    $0x8,%esp
  800bc8:	6a 00                	push   $0x0
  800bca:	6a 00                	push   $0x0
  800bcc:	6a 00                	push   $0x0
  800bce:	6a 00                	push   $0x0
  800bd0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd3:	ba 01 00 00 00       	mov    $0x1,%edx
  800bd8:	b8 0c 00 00 00       	mov    $0xc,%eax
  800bdd:	e8 08 fe ff ff       	call   8009ea <syscall>
  800be2:	c9                   	leave
  800be3:	c3                   	ret

00800be4 <sys_env_get_priority>:
  800be4:	55                   	push   %ebp
  800be5:	89 e5                	mov    %esp,%ebp
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	6a 00                	push   $0x0
  800bec:	6a 00                	push   $0x0
  800bee:	6a 00                	push   $0x0
  800bf0:	6a 00                	push   $0x0
  800bf2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf5:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfa:	b8 0d 00 00 00       	mov    $0xd,%eax
  800bff:	e8 e6 fd ff ff       	call   8009ea <syscall>
  800c04:	c9                   	leave
  800c05:	c3                   	ret

00800c06 <sys_env_set_priority>:
  800c06:	55                   	push   %ebp
  800c07:	89 e5                	mov    %esp,%ebp
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	6a 00                	push   $0x0
  800c0e:	6a 00                	push   $0x0
  800c10:	6a 00                	push   $0x0
  800c12:	ff 75 0c             	push   0xc(%ebp)
  800c15:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c18:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1d:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c22:	e8 c3 fd ff ff       	call   8009ea <syscall>
  800c27:	c9                   	leave
  800c28:	c3                   	ret

00800c29 <set_pgfault_handler>:
  800c29:	55                   	push   %ebp
  800c2a:	89 e5                	mov    %esp,%ebp
  800c2c:	83 ec 08             	sub    $0x8,%esp
  800c2f:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  800c36:	74 0a                	je     800c42 <set_pgfault_handler+0x19>
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	a3 08 20 80 00       	mov    %eax,0x802008
  800c40:	c9                   	leave
  800c41:	c3                   	ret
  800c42:	83 ec 04             	sub    $0x4,%esp
  800c45:	6a 07                	push   $0x7
  800c47:	68 00 f0 bf ee       	push   $0xeebff000
  800c4c:	6a 00                	push   $0x0
  800c4e:	e8 97 fe ff ff       	call   800aea <sys_page_alloc>
  800c53:	83 c4 10             	add    $0x10,%esp
  800c56:	85 c0                	test   %eax,%eax
  800c58:	78 e6                	js     800c40 <set_pgfault_handler+0x17>
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	68 72 0c 80 00       	push   $0x800c72
  800c62:	6a 00                	push   $0x0
  800c64:	e8 11 ff ff ff       	call   800b7a <sys_env_set_pgfault_upcall>
  800c69:	83 c4 10             	add    $0x10,%esp
  800c6c:	85 c0                	test   %eax,%eax
  800c6e:	79 c8                	jns    800c38 <set_pgfault_handler+0xf>
  800c70:	eb ce                	jmp    800c40 <set_pgfault_handler+0x17>

00800c72 <_pgfault_upcall>:
  800c72:	54                   	push   %esp
  800c73:	a1 08 20 80 00       	mov    0x802008,%eax
  800c78:	ff d0                	call   *%eax
  800c7a:	83 c4 04             	add    $0x4,%esp
  800c7d:	8b 44 24 28          	mov    0x28(%esp),%eax
  800c81:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  800c85:	83 eb 04             	sub    $0x4,%ebx
  800c88:	89 03                	mov    %eax,(%ebx)
  800c8a:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  800c8e:	58                   	pop    %eax
  800c8f:	58                   	pop    %eax
  800c90:	61                   	popa
  800c91:	83 c4 04             	add    $0x4,%esp
  800c94:	9d                   	popf
  800c95:	5c                   	pop    %esp
  800c96:	c3                   	ret

00800c97 <_panic>:
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
  800c9a:	56                   	push   %esi
  800c9b:	53                   	push   %ebx
  800c9c:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800c9f:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800ca5:	e8 f5 fd ff ff       	call   800a9f <sys_getenvid>
  800caa:	83 ec 0c             	sub    $0xc,%esp
  800cad:	ff 75 0c             	push   0xc(%ebp)
  800cb0:	ff 75 08             	push   0x8(%ebp)
  800cb3:	56                   	push   %esi
  800cb4:	50                   	push   %eax
  800cb5:	68 04 12 80 00       	push   $0x801204
  800cba:	e8 b2 f4 ff ff       	call   800171 <cprintf>
  800cbf:	83 c4 18             	add    $0x18,%esp
  800cc2:	53                   	push   %ebx
  800cc3:	ff 75 10             	push   0x10(%ebp)
  800cc6:	e8 55 f4 ff ff       	call   800120 <vcprintf>
  800ccb:	c7 04 24 7a 0f 80 00 	movl   $0x800f7a,(%esp)
  800cd2:	e8 9a f4 ff ff       	call   800171 <cprintf>
  800cd7:	83 c4 10             	add    $0x10,%esp
  800cda:	cc                   	int3
  800cdb:	eb fd                	jmp    800cda <_panic+0x43>
  800cdd:	66 90                	xchg   %ax,%ax
  800cdf:	90                   	nop

00800ce0 <__udivdi3>:
  800ce0:	f3 0f 1e fb          	endbr32
  800ce4:	55                   	push   %ebp
  800ce5:	89 e5                	mov    %esp,%ebp
  800ce7:	57                   	push   %edi
  800ce8:	56                   	push   %esi
  800ce9:	53                   	push   %ebx
  800cea:	83 ec 1c             	sub    $0x1c,%esp
  800ced:	8b 7d 08             	mov    0x8(%ebp),%edi
  800cf0:	8b 45 14             	mov    0x14(%ebp),%eax
  800cf3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800cf6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800cf9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800cfc:	85 c0                	test   %eax,%eax
  800cfe:	75 20                	jne    800d20 <__udivdi3+0x40>
  800d00:	39 de                	cmp    %ebx,%esi
  800d02:	73 54                	jae    800d58 <__udivdi3+0x78>
  800d04:	89 f8                	mov    %edi,%eax
  800d06:	31 ff                	xor    %edi,%edi
  800d08:	89 f2                	mov    %esi,%edx
  800d0a:	f7 f3                	div    %ebx
  800d0c:	89 fa                	mov    %edi,%edx
  800d0e:	83 c4 1c             	add    $0x1c,%esp
  800d11:	5b                   	pop    %ebx
  800d12:	5e                   	pop    %esi
  800d13:	5f                   	pop    %edi
  800d14:	5d                   	pop    %ebp
  800d15:	c3                   	ret
  800d16:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d1d:	00 
  800d1e:	66 90                	xchg   %ax,%ax
  800d20:	39 c6                	cmp    %eax,%esi
  800d22:	73 14                	jae    800d38 <__udivdi3+0x58>
  800d24:	31 ff                	xor    %edi,%edi
  800d26:	31 c0                	xor    %eax,%eax
  800d28:	89 fa                	mov    %edi,%edx
  800d2a:	83 c4 1c             	add    $0x1c,%esp
  800d2d:	5b                   	pop    %ebx
  800d2e:	5e                   	pop    %esi
  800d2f:	5f                   	pop    %edi
  800d30:	5d                   	pop    %ebp
  800d31:	c3                   	ret
  800d32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d38:	0f bd f8             	bsr    %eax,%edi
  800d3b:	83 f7 1f             	xor    $0x1f,%edi
  800d3e:	75 48                	jne    800d88 <__udivdi3+0xa8>
  800d40:	39 f0                	cmp    %esi,%eax
  800d42:	72 07                	jb     800d4b <__udivdi3+0x6b>
  800d44:	31 c0                	xor    %eax,%eax
  800d46:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d49:	72 dd                	jb     800d28 <__udivdi3+0x48>
  800d4b:	b8 01 00 00 00       	mov    $0x1,%eax
  800d50:	eb d6                	jmp    800d28 <__udivdi3+0x48>
  800d52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d58:	89 d9                	mov    %ebx,%ecx
  800d5a:	85 db                	test   %ebx,%ebx
  800d5c:	75 0b                	jne    800d69 <__udivdi3+0x89>
  800d5e:	b8 01 00 00 00       	mov    $0x1,%eax
  800d63:	31 d2                	xor    %edx,%edx
  800d65:	f7 f3                	div    %ebx
  800d67:	89 c1                	mov    %eax,%ecx
  800d69:	31 d2                	xor    %edx,%edx
  800d6b:	89 f0                	mov    %esi,%eax
  800d6d:	f7 f1                	div    %ecx
  800d6f:	89 c6                	mov    %eax,%esi
  800d71:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800d74:	89 f7                	mov    %esi,%edi
  800d76:	f7 f1                	div    %ecx
  800d78:	89 fa                	mov    %edi,%edx
  800d7a:	83 c4 1c             	add    $0x1c,%esp
  800d7d:	5b                   	pop    %ebx
  800d7e:	5e                   	pop    %esi
  800d7f:	5f                   	pop    %edi
  800d80:	5d                   	pop    %ebp
  800d81:	c3                   	ret
  800d82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d88:	89 f9                	mov    %edi,%ecx
  800d8a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d8f:	29 fa                	sub    %edi,%edx
  800d91:	d3 e0                	shl    %cl,%eax
  800d93:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d96:	89 d1                	mov    %edx,%ecx
  800d98:	89 d8                	mov    %ebx,%eax
  800d9a:	d3 e8                	shr    %cl,%eax
  800d9c:	89 c1                	mov    %eax,%ecx
  800d9e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800da1:	09 c1                	or     %eax,%ecx
  800da3:	89 f0                	mov    %esi,%eax
  800da5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800da8:	89 f9                	mov    %edi,%ecx
  800daa:	d3 e3                	shl    %cl,%ebx
  800dac:	89 d1                	mov    %edx,%ecx
  800dae:	d3 e8                	shr    %cl,%eax
  800db0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800db3:	89 f9                	mov    %edi,%ecx
  800db5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800db8:	d3 e6                	shl    %cl,%esi
  800dba:	89 d1                	mov    %edx,%ecx
  800dbc:	d3 eb                	shr    %cl,%ebx
  800dbe:	09 f3                	or     %esi,%ebx
  800dc0:	89 c6                	mov    %eax,%esi
  800dc2:	89 f2                	mov    %esi,%edx
  800dc4:	89 d8                	mov    %ebx,%eax
  800dc6:	f7 75 e0             	divl   -0x20(%ebp)
  800dc9:	89 d6                	mov    %edx,%esi
  800dcb:	89 c3                	mov    %eax,%ebx
  800dcd:	f7 65 dc             	mull   -0x24(%ebp)
  800dd0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800dd3:	39 d6                	cmp    %edx,%esi
  800dd5:	72 21                	jb     800df8 <__udivdi3+0x118>
  800dd7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800dda:	89 f9                	mov    %edi,%ecx
  800ddc:	d3 e2                	shl    %cl,%edx
  800dde:	39 c2                	cmp    %eax,%edx
  800de0:	73 07                	jae    800de9 <__udivdi3+0x109>
  800de2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800de5:	39 d6                	cmp    %edx,%esi
  800de7:	74 0f                	je     800df8 <__udivdi3+0x118>
  800de9:	89 d8                	mov    %ebx,%eax
  800deb:	31 ff                	xor    %edi,%edi
  800ded:	e9 36 ff ff ff       	jmp    800d28 <__udivdi3+0x48>
  800df2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800df8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800dfb:	31 ff                	xor    %edi,%edi
  800dfd:	e9 26 ff ff ff       	jmp    800d28 <__udivdi3+0x48>
  800e02:	66 90                	xchg   %ax,%ax
  800e04:	66 90                	xchg   %ax,%ax
  800e06:	66 90                	xchg   %ax,%ax
  800e08:	66 90                	xchg   %ax,%ax
  800e0a:	66 90                	xchg   %ax,%ax
  800e0c:	66 90                	xchg   %ax,%ax
  800e0e:	66 90                	xchg   %ax,%ax

00800e10 <__umoddi3>:
  800e10:	f3 0f 1e fb          	endbr32
  800e14:	55                   	push   %ebp
  800e15:	89 e5                	mov    %esp,%ebp
  800e17:	57                   	push   %edi
  800e18:	56                   	push   %esi
  800e19:	53                   	push   %ebx
  800e1a:	83 ec 2c             	sub    $0x2c,%esp
  800e1d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800e20:	8b 45 14             	mov    0x14(%ebp),%eax
  800e23:	8b 75 08             	mov    0x8(%ebp),%esi
  800e26:	8b 7d 10             	mov    0x10(%ebp),%edi
  800e29:	89 da                	mov    %ebx,%edx
  800e2b:	85 c0                	test   %eax,%eax
  800e2d:	75 19                	jne    800e48 <__umoddi3+0x38>
  800e2f:	39 fb                	cmp    %edi,%ebx
  800e31:	73 5d                	jae    800e90 <__umoddi3+0x80>
  800e33:	89 f0                	mov    %esi,%eax
  800e35:	f7 f7                	div    %edi
  800e37:	89 d0                	mov    %edx,%eax
  800e39:	31 d2                	xor    %edx,%edx
  800e3b:	83 c4 2c             	add    $0x2c,%esp
  800e3e:	5b                   	pop    %ebx
  800e3f:	5e                   	pop    %esi
  800e40:	5f                   	pop    %edi
  800e41:	5d                   	pop    %ebp
  800e42:	c3                   	ret
  800e43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e48:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e4b:	39 c3                	cmp    %eax,%ebx
  800e4d:	73 11                	jae    800e60 <__umoddi3+0x50>
  800e4f:	89 f0                	mov    %esi,%eax
  800e51:	83 c4 2c             	add    $0x2c,%esp
  800e54:	5b                   	pop    %ebx
  800e55:	5e                   	pop    %esi
  800e56:	5f                   	pop    %edi
  800e57:	5d                   	pop    %ebp
  800e58:	c3                   	ret
  800e59:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800e60:	0f bd c8             	bsr    %eax,%ecx
  800e63:	83 f1 1f             	xor    $0x1f,%ecx
  800e66:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800e69:	75 45                	jne    800eb0 <__umoddi3+0xa0>
  800e6b:	39 d8                	cmp    %ebx,%eax
  800e6d:	0f 82 d5 00 00 00    	jb     800f48 <__umoddi3+0x138>
  800e73:	39 fe                	cmp    %edi,%esi
  800e75:	0f 83 cd 00 00 00    	jae    800f48 <__umoddi3+0x138>
  800e7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e7e:	83 c4 2c             	add    $0x2c,%esp
  800e81:	5b                   	pop    %ebx
  800e82:	5e                   	pop    %esi
  800e83:	5f                   	pop    %edi
  800e84:	5d                   	pop    %ebp
  800e85:	c3                   	ret
  800e86:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e8d:	00 
  800e8e:	66 90                	xchg   %ax,%ax
  800e90:	89 f9                	mov    %edi,%ecx
  800e92:	85 ff                	test   %edi,%edi
  800e94:	75 0b                	jne    800ea1 <__umoddi3+0x91>
  800e96:	b8 01 00 00 00       	mov    $0x1,%eax
  800e9b:	31 d2                	xor    %edx,%edx
  800e9d:	f7 f7                	div    %edi
  800e9f:	89 c1                	mov    %eax,%ecx
  800ea1:	89 d8                	mov    %ebx,%eax
  800ea3:	31 d2                	xor    %edx,%edx
  800ea5:	f7 f1                	div    %ecx
  800ea7:	89 f0                	mov    %esi,%eax
  800ea9:	f7 f1                	div    %ecx
  800eab:	eb 8a                	jmp    800e37 <__umoddi3+0x27>
  800ead:	8d 76 00             	lea    0x0(%esi),%esi
  800eb0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800eb3:	ba 20 00 00 00       	mov    $0x20,%edx
  800eb8:	29 ca                	sub    %ecx,%edx
  800eba:	d3 e0                	shl    %cl,%eax
  800ebc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ebf:	89 d1                	mov    %edx,%ecx
  800ec1:	89 f8                	mov    %edi,%eax
  800ec3:	d3 e8                	shr    %cl,%eax
  800ec5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800ec8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ecc:	89 c2                	mov    %eax,%edx
  800ece:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ed1:	d3 e7                	shl    %cl,%edi
  800ed3:	09 c2                	or     %eax,%edx
  800ed5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ed8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800edb:	89 f7                	mov    %esi,%edi
  800edd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800ee0:	89 da                	mov    %ebx,%edx
  800ee2:	89 c1                	mov    %eax,%ecx
  800ee4:	d3 ea                	shr    %cl,%edx
  800ee6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eea:	d3 e3                	shl    %cl,%ebx
  800eec:	89 c1                	mov    %eax,%ecx
  800eee:	d3 ef                	shr    %cl,%edi
  800ef0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ef4:	89 f8                	mov    %edi,%eax
  800ef6:	d3 e6                	shl    %cl,%esi
  800ef8:	09 d8                	or     %ebx,%eax
  800efa:	f7 75 dc             	divl   -0x24(%ebp)
  800efd:	89 d3                	mov    %edx,%ebx
  800eff:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800f02:	89 f7                	mov    %esi,%edi
  800f04:	f7 65 d8             	mull   -0x28(%ebp)
  800f07:	89 c6                	mov    %eax,%esi
  800f09:	89 d1                	mov    %edx,%ecx
  800f0b:	39 d3                	cmp    %edx,%ebx
  800f0d:	72 06                	jb     800f15 <__umoddi3+0x105>
  800f0f:	75 0e                	jne    800f1f <__umoddi3+0x10f>
  800f11:	39 c7                	cmp    %eax,%edi
  800f13:	73 0a                	jae    800f1f <__umoddi3+0x10f>
  800f15:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800f18:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800f1b:	89 d1                	mov    %edx,%ecx
  800f1d:	89 c6                	mov    %eax,%esi
  800f1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800f22:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800f25:	29 f0                	sub    %esi,%eax
  800f27:	19 cb                	sbb    %ecx,%ebx
  800f29:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800f2d:	89 da                	mov    %ebx,%edx
  800f2f:	d3 e2                	shl    %cl,%edx
  800f31:	89 f9                	mov    %edi,%ecx
  800f33:	d3 e8                	shr    %cl,%eax
  800f35:	d3 eb                	shr    %cl,%ebx
  800f37:	09 d0                	or     %edx,%eax
  800f39:	89 da                	mov    %ebx,%edx
  800f3b:	83 c4 2c             	add    $0x2c,%esp
  800f3e:	5b                   	pop    %ebx
  800f3f:	5e                   	pop    %esi
  800f40:	5f                   	pop    %edi
  800f41:	5d                   	pop    %ebp
  800f42:	c3                   	ret
  800f43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f48:	89 da                	mov    %ebx,%edx
  800f4a:	29 fe                	sub    %edi,%esi
  800f4c:	19 c2                	sbb    %eax,%edx
  800f4e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f51:	e9 25 ff ff ff       	jmp    800e7b <__umoddi3+0x6b>
