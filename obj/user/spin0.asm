
obj/user/spin0:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 6d 00 00 00       	call   80009e <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	57                   	push   %edi
  800037:	56                   	push   %esi
  800038:	53                   	push   %ebx
  800039:	83 ec 0c             	sub    $0xc,%esp
  80003c:	e8 7c 0a 00 00       	call   800abd <sys_getenvid>
  800041:	89 c7                	mov    %eax,%edi
  800043:	89 c6                	mov    %eax,%esi
  800045:	83 e6 01             	and    $0x1,%esi
  800048:	b8 00 00 00 00       	mov    $0x0,%eax
  80004d:	eb 27                	jmp    800076 <umain+0x43>
  80004f:	b8 01 80 00 00       	mov    $0x8001,%eax
  800054:	83 e8 01             	sub    $0x1,%eax
  800057:	75 fb                	jne    800054 <umain+0x21>
  800059:	85 f6                	test   %esi,%esi
  80005b:	74 2d                	je     80008a <umain+0x57>
  80005d:	83 ec 04             	sub    $0x4,%esp
  800060:	53                   	push   %ebx
  800061:	57                   	push   %edi
  800062:	68 20 0f 80 00       	push   $0x800f20
  800067:	e8 23 01 00 00       	call   80018f <cprintf>
  80006c:	e8 70 0a 00 00       	call   800ae1 <sys_yield>
  800071:	83 c4 10             	add    $0x10,%esp
  800074:	89 d8                	mov    %ebx,%eax
  800076:	8d 58 01             	lea    0x1(%eax),%ebx
  800079:	83 f8 04             	cmp    $0x4,%eax
  80007c:	76 d1                	jbe    80004f <umain+0x1c>
  80007e:	85 f6                	test   %esi,%esi
  800080:	74 cd                	je     80004f <umain+0x1c>
  800082:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800085:	5b                   	pop    %ebx
  800086:	5e                   	pop    %esi
  800087:	5f                   	pop    %edi
  800088:	5d                   	pop    %ebp
  800089:	c3                   	ret
  80008a:	83 ec 04             	sub    $0x4,%esp
  80008d:	53                   	push   %ebx
  80008e:	57                   	push   %edi
  80008f:	68 48 0f 80 00       	push   $0x800f48
  800094:	e8 f6 00 00 00       	call   80018f <cprintf>
  800099:	83 c4 10             	add    $0x10,%esp
  80009c:	eb d6                	jmp    800074 <umain+0x41>

0080009e <libmain>:
  80009e:	55                   	push   %ebp
  80009f:	89 e5                	mov    %esp,%ebp
  8000a1:	56                   	push   %esi
  8000a2:	53                   	push   %ebx
  8000a3:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000a6:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000a9:	e8 0f 0a 00 00       	call   800abd <sys_getenvid>
  8000ae:	85 c0                	test   %eax,%eax
  8000b0:	78 12                	js     8000c4 <libmain+0x26>
  8000b2:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000b7:	c1 e0 07             	shl    $0x7,%eax
  8000ba:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000bf:	a3 04 20 80 00       	mov    %eax,0x802004
  8000c4:	85 db                	test   %ebx,%ebx
  8000c6:	7e 07                	jle    8000cf <libmain+0x31>
  8000c8:	8b 06                	mov    (%esi),%eax
  8000ca:	a3 00 20 80 00       	mov    %eax,0x802000
  8000cf:	83 ec 08             	sub    $0x8,%esp
  8000d2:	56                   	push   %esi
  8000d3:	53                   	push   %ebx
  8000d4:	e8 5a ff ff ff       	call   800033 <umain>
  8000d9:	e8 0a 00 00 00       	call   8000e8 <exit>
  8000de:	83 c4 10             	add    $0x10,%esp
  8000e1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000e4:	5b                   	pop    %ebx
  8000e5:	5e                   	pop    %esi
  8000e6:	5d                   	pop    %ebp
  8000e7:	c3                   	ret

008000e8 <exit>:
  8000e8:	55                   	push   %ebp
  8000e9:	89 e5                	mov    %esp,%ebp
  8000eb:	83 ec 14             	sub    $0x14,%esp
  8000ee:	6a 00                	push   $0x0
  8000f0:	e8 a6 09 00 00       	call   800a9b <sys_env_destroy>
  8000f5:	83 c4 10             	add    $0x10,%esp
  8000f8:	c9                   	leave
  8000f9:	c3                   	ret

008000fa <putch>:
  8000fa:	55                   	push   %ebp
  8000fb:	89 e5                	mov    %esp,%ebp
  8000fd:	53                   	push   %ebx
  8000fe:	83 ec 04             	sub    $0x4,%esp
  800101:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800104:	8b 13                	mov    (%ebx),%edx
  800106:	8d 42 01             	lea    0x1(%edx),%eax
  800109:	89 03                	mov    %eax,(%ebx)
  80010b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80010e:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800112:	3d ff 00 00 00       	cmp    $0xff,%eax
  800117:	74 09                	je     800122 <putch+0x28>
  800119:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80011d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800120:	c9                   	leave
  800121:	c3                   	ret
  800122:	83 ec 08             	sub    $0x8,%esp
  800125:	68 ff 00 00 00       	push   $0xff
  80012a:	8d 43 08             	lea    0x8(%ebx),%eax
  80012d:	50                   	push   %eax
  80012e:	e8 1e 09 00 00       	call   800a51 <sys_cputs>
  800133:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800139:	83 c4 10             	add    $0x10,%esp
  80013c:	eb db                	jmp    800119 <putch+0x1f>

0080013e <vcprintf>:
  80013e:	55                   	push   %ebp
  80013f:	89 e5                	mov    %esp,%ebp
  800141:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800147:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80014e:	00 00 00 
  800151:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800158:	00 00 00 
  80015b:	ff 75 0c             	push   0xc(%ebp)
  80015e:	ff 75 08             	push   0x8(%ebp)
  800161:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800167:	50                   	push   %eax
  800168:	68 fa 00 80 00       	push   $0x8000fa
  80016d:	e8 74 01 00 00       	call   8002e6 <vprintfmt>
  800172:	83 c4 08             	add    $0x8,%esp
  800175:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80017b:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800181:	50                   	push   %eax
  800182:	e8 ca 08 00 00       	call   800a51 <sys_cputs>
  800187:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80018d:	c9                   	leave
  80018e:	c3                   	ret

0080018f <cprintf>:
  80018f:	55                   	push   %ebp
  800190:	89 e5                	mov    %esp,%ebp
  800192:	83 ec 10             	sub    $0x10,%esp
  800195:	8d 45 0c             	lea    0xc(%ebp),%eax
  800198:	50                   	push   %eax
  800199:	ff 75 08             	push   0x8(%ebp)
  80019c:	e8 9d ff ff ff       	call   80013e <vcprintf>
  8001a1:	c9                   	leave
  8001a2:	c3                   	ret

008001a3 <printnum>:
  8001a3:	55                   	push   %ebp
  8001a4:	89 e5                	mov    %esp,%ebp
  8001a6:	57                   	push   %edi
  8001a7:	56                   	push   %esi
  8001a8:	53                   	push   %ebx
  8001a9:	83 ec 1c             	sub    $0x1c,%esp
  8001ac:	89 c7                	mov    %eax,%edi
  8001ae:	89 d6                	mov    %edx,%esi
  8001b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8001b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001b6:	89 d1                	mov    %edx,%ecx
  8001b8:	89 c2                	mov    %eax,%edx
  8001ba:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001bd:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8001c3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001c6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001c9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001d0:	39 c2                	cmp    %eax,%edx
  8001d2:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8001d5:	72 3e                	jb     800215 <printnum+0x72>
  8001d7:	83 ec 0c             	sub    $0xc,%esp
  8001da:	ff 75 18             	push   0x18(%ebp)
  8001dd:	83 eb 01             	sub    $0x1,%ebx
  8001e0:	53                   	push   %ebx
  8001e1:	50                   	push   %eax
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	ff 75 e4             	push   -0x1c(%ebp)
  8001e8:	ff 75 e0             	push   -0x20(%ebp)
  8001eb:	ff 75 dc             	push   -0x24(%ebp)
  8001ee:	ff 75 d8             	push   -0x28(%ebp)
  8001f1:	e8 9a 0a 00 00       	call   800c90 <__udivdi3>
  8001f6:	83 c4 18             	add    $0x18,%esp
  8001f9:	52                   	push   %edx
  8001fa:	50                   	push   %eax
  8001fb:	89 f2                	mov    %esi,%edx
  8001fd:	89 f8                	mov    %edi,%eax
  8001ff:	e8 9f ff ff ff       	call   8001a3 <printnum>
  800204:	83 c4 20             	add    $0x20,%esp
  800207:	eb 13                	jmp    80021c <printnum+0x79>
  800209:	83 ec 08             	sub    $0x8,%esp
  80020c:	56                   	push   %esi
  80020d:	ff 75 18             	push   0x18(%ebp)
  800210:	ff d7                	call   *%edi
  800212:	83 c4 10             	add    $0x10,%esp
  800215:	83 eb 01             	sub    $0x1,%ebx
  800218:	85 db                	test   %ebx,%ebx
  80021a:	7f ed                	jg     800209 <printnum+0x66>
  80021c:	83 ec 08             	sub    $0x8,%esp
  80021f:	56                   	push   %esi
  800220:	83 ec 04             	sub    $0x4,%esp
  800223:	ff 75 e4             	push   -0x1c(%ebp)
  800226:	ff 75 e0             	push   -0x20(%ebp)
  800229:	ff 75 dc             	push   -0x24(%ebp)
  80022c:	ff 75 d8             	push   -0x28(%ebp)
  80022f:	e8 8c 0b 00 00       	call   800dc0 <__umoddi3>
  800234:	83 c4 14             	add    $0x14,%esp
  800237:	0f be 80 9d 0f 80 00 	movsbl 0x800f9d(%eax),%eax
  80023e:	50                   	push   %eax
  80023f:	ff d7                	call   *%edi
  800241:	83 c4 10             	add    $0x10,%esp
  800244:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800247:	5b                   	pop    %ebx
  800248:	5e                   	pop    %esi
  800249:	5f                   	pop    %edi
  80024a:	5d                   	pop    %ebp
  80024b:	c3                   	ret

0080024c <getuint>:
  80024c:	83 fa 01             	cmp    $0x1,%edx
  80024f:	7f 13                	jg     800264 <getuint+0x18>
  800251:	85 d2                	test   %edx,%edx
  800253:	74 1c                	je     800271 <getuint+0x25>
  800255:	8b 10                	mov    (%eax),%edx
  800257:	8d 4a 04             	lea    0x4(%edx),%ecx
  80025a:	89 08                	mov    %ecx,(%eax)
  80025c:	8b 02                	mov    (%edx),%eax
  80025e:	ba 00 00 00 00       	mov    $0x0,%edx
  800263:	c3                   	ret
  800264:	8b 10                	mov    (%eax),%edx
  800266:	8d 4a 08             	lea    0x8(%edx),%ecx
  800269:	89 08                	mov    %ecx,(%eax)
  80026b:	8b 02                	mov    (%edx),%eax
  80026d:	8b 52 04             	mov    0x4(%edx),%edx
  800270:	c3                   	ret
  800271:	8b 10                	mov    (%eax),%edx
  800273:	8d 4a 04             	lea    0x4(%edx),%ecx
  800276:	89 08                	mov    %ecx,(%eax)
  800278:	8b 02                	mov    (%edx),%eax
  80027a:	ba 00 00 00 00       	mov    $0x0,%edx
  80027f:	c3                   	ret

00800280 <getint>:
  800280:	83 fa 01             	cmp    $0x1,%edx
  800283:	7f 0f                	jg     800294 <getint+0x14>
  800285:	85 d2                	test   %edx,%edx
  800287:	74 18                	je     8002a1 <getint+0x21>
  800289:	8b 10                	mov    (%eax),%edx
  80028b:	8d 4a 04             	lea    0x4(%edx),%ecx
  80028e:	89 08                	mov    %ecx,(%eax)
  800290:	8b 02                	mov    (%edx),%eax
  800292:	99                   	cltd
  800293:	c3                   	ret
  800294:	8b 10                	mov    (%eax),%edx
  800296:	8d 4a 08             	lea    0x8(%edx),%ecx
  800299:	89 08                	mov    %ecx,(%eax)
  80029b:	8b 02                	mov    (%edx),%eax
  80029d:	8b 52 04             	mov    0x4(%edx),%edx
  8002a0:	c3                   	ret
  8002a1:	8b 10                	mov    (%eax),%edx
  8002a3:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002a6:	89 08                	mov    %ecx,(%eax)
  8002a8:	8b 02                	mov    (%edx),%eax
  8002aa:	99                   	cltd
  8002ab:	c3                   	ret

008002ac <sprintputch>:
  8002ac:	55                   	push   %ebp
  8002ad:	89 e5                	mov    %esp,%ebp
  8002af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002b2:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002b6:	8b 10                	mov    (%eax),%edx
  8002b8:	3b 50 04             	cmp    0x4(%eax),%edx
  8002bb:	73 0a                	jae    8002c7 <sprintputch+0x1b>
  8002bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002c0:	89 08                	mov    %ecx,(%eax)
  8002c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c5:	88 02                	mov    %al,(%edx)
  8002c7:	5d                   	pop    %ebp
  8002c8:	c3                   	ret

008002c9 <printfmt>:
  8002c9:	55                   	push   %ebp
  8002ca:	89 e5                	mov    %esp,%ebp
  8002cc:	83 ec 08             	sub    $0x8,%esp
  8002cf:	8d 45 14             	lea    0x14(%ebp),%eax
  8002d2:	50                   	push   %eax
  8002d3:	ff 75 10             	push   0x10(%ebp)
  8002d6:	ff 75 0c             	push   0xc(%ebp)
  8002d9:	ff 75 08             	push   0x8(%ebp)
  8002dc:	e8 05 00 00 00       	call   8002e6 <vprintfmt>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	c9                   	leave
  8002e5:	c3                   	ret

008002e6 <vprintfmt>:
  8002e6:	55                   	push   %ebp
  8002e7:	89 e5                	mov    %esp,%ebp
  8002e9:	57                   	push   %edi
  8002ea:	56                   	push   %esi
  8002eb:	53                   	push   %ebx
  8002ec:	83 ec 2c             	sub    $0x2c,%esp
  8002ef:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002f2:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002f5:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002f8:	eb 0a                	jmp    800304 <vprintfmt+0x1e>
  8002fa:	83 ec 08             	sub    $0x8,%esp
  8002fd:	56                   	push   %esi
  8002fe:	50                   	push   %eax
  8002ff:	ff d3                	call   *%ebx
  800301:	83 c4 10             	add    $0x10,%esp
  800304:	83 c7 01             	add    $0x1,%edi
  800307:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80030b:	83 f8 25             	cmp    $0x25,%eax
  80030e:	74 0c                	je     80031c <vprintfmt+0x36>
  800310:	85 c0                	test   %eax,%eax
  800312:	75 e6                	jne    8002fa <vprintfmt+0x14>
  800314:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800317:	5b                   	pop    %ebx
  800318:	5e                   	pop    %esi
  800319:	5f                   	pop    %edi
  80031a:	5d                   	pop    %ebp
  80031b:	c3                   	ret
  80031c:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800320:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800327:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80032e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800335:	b9 00 00 00 00       	mov    $0x0,%ecx
  80033a:	8d 47 01             	lea    0x1(%edi),%eax
  80033d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800340:	0f b6 17             	movzbl (%edi),%edx
  800343:	8d 42 dd             	lea    -0x23(%edx),%eax
  800346:	3c 55                	cmp    $0x55,%al
  800348:	0f 87 c3 02 00 00    	ja     800611 <vprintfmt+0x32b>
  80034e:	0f b6 c0             	movzbl %al,%eax
  800351:	ff 24 85 a0 10 80 00 	jmp    *0x8010a0(,%eax,4)
  800358:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80035b:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80035f:	eb d9                	jmp    80033a <vprintfmt+0x54>
  800361:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800364:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800368:	eb d0                	jmp    80033a <vprintfmt+0x54>
  80036a:	0f b6 d2             	movzbl %dl,%edx
  80036d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800370:	b8 00 00 00 00       	mov    $0x0,%eax
  800375:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800378:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80037b:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80037f:	0f be 17             	movsbl (%edi),%edx
  800382:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800385:	83 f9 09             	cmp    $0x9,%ecx
  800388:	77 52                	ja     8003dc <vprintfmt+0xf6>
  80038a:	83 c7 01             	add    $0x1,%edi
  80038d:	eb e9                	jmp    800378 <vprintfmt+0x92>
  80038f:	8b 45 14             	mov    0x14(%ebp),%eax
  800392:	8d 50 04             	lea    0x4(%eax),%edx
  800395:	89 55 14             	mov    %edx,0x14(%ebp)
  800398:	8b 00                	mov    (%eax),%eax
  80039a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80039d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003a4:	79 94                	jns    80033a <vprintfmt+0x54>
  8003a6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003ac:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003b3:	eb 85                	jmp    80033a <vprintfmt+0x54>
  8003b5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003b8:	85 d2                	test   %edx,%edx
  8003ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8003bf:	0f 49 c2             	cmovns %edx,%eax
  8003c2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003c5:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003c8:	e9 6d ff ff ff       	jmp    80033a <vprintfmt+0x54>
  8003cd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003d0:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8003d7:	e9 5e ff ff ff       	jmp    80033a <vprintfmt+0x54>
  8003dc:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8003df:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003e2:	eb bc                	jmp    8003a0 <vprintfmt+0xba>
  8003e4:	83 c1 01             	add    $0x1,%ecx
  8003e7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003ea:	e9 4b ff ff ff       	jmp    80033a <vprintfmt+0x54>
  8003ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8003f2:	8d 50 04             	lea    0x4(%eax),%edx
  8003f5:	89 55 14             	mov    %edx,0x14(%ebp)
  8003f8:	83 ec 08             	sub    $0x8,%esp
  8003fb:	56                   	push   %esi
  8003fc:	ff 30                	push   (%eax)
  8003fe:	ff d3                	call   *%ebx
  800400:	83 c4 10             	add    $0x10,%esp
  800403:	e9 a0 01 00 00       	jmp    8005a8 <vprintfmt+0x2c2>
  800408:	8b 45 14             	mov    0x14(%ebp),%eax
  80040b:	8d 50 04             	lea    0x4(%eax),%edx
  80040e:	89 55 14             	mov    %edx,0x14(%ebp)
  800411:	8b 10                	mov    (%eax),%edx
  800413:	89 d0                	mov    %edx,%eax
  800415:	f7 d8                	neg    %eax
  800417:	0f 48 c2             	cmovs  %edx,%eax
  80041a:	83 f8 08             	cmp    $0x8,%eax
  80041d:	7f 20                	jg     80043f <vprintfmt+0x159>
  80041f:	8b 14 85 00 12 80 00 	mov    0x801200(,%eax,4),%edx
  800426:	85 d2                	test   %edx,%edx
  800428:	74 15                	je     80043f <vprintfmt+0x159>
  80042a:	52                   	push   %edx
  80042b:	68 be 0f 80 00       	push   $0x800fbe
  800430:	56                   	push   %esi
  800431:	53                   	push   %ebx
  800432:	e8 92 fe ff ff       	call   8002c9 <printfmt>
  800437:	83 c4 10             	add    $0x10,%esp
  80043a:	e9 69 01 00 00       	jmp    8005a8 <vprintfmt+0x2c2>
  80043f:	50                   	push   %eax
  800440:	68 b5 0f 80 00       	push   $0x800fb5
  800445:	56                   	push   %esi
  800446:	53                   	push   %ebx
  800447:	e8 7d fe ff ff       	call   8002c9 <printfmt>
  80044c:	83 c4 10             	add    $0x10,%esp
  80044f:	e9 54 01 00 00       	jmp    8005a8 <vprintfmt+0x2c2>
  800454:	8b 45 14             	mov    0x14(%ebp),%eax
  800457:	8d 50 04             	lea    0x4(%eax),%edx
  80045a:	89 55 14             	mov    %edx,0x14(%ebp)
  80045d:	8b 08                	mov    (%eax),%ecx
  80045f:	85 c9                	test   %ecx,%ecx
  800461:	b8 ae 0f 80 00       	mov    $0x800fae,%eax
  800466:	0f 45 c1             	cmovne %ecx,%eax
  800469:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80046c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800470:	7e 06                	jle    800478 <vprintfmt+0x192>
  800472:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800476:	75 0b                	jne    800483 <vprintfmt+0x19d>
  800478:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80047b:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80047e:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800481:	eb 5c                	jmp    8004df <vprintfmt+0x1f9>
  800483:	83 ec 08             	sub    $0x8,%esp
  800486:	ff 75 d0             	push   -0x30(%ebp)
  800489:	ff 75 cc             	push   -0x34(%ebp)
  80048c:	e8 20 02 00 00       	call   8006b1 <strnlen>
  800491:	89 c2                	mov    %eax,%edx
  800493:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800496:	29 d0                	sub    %edx,%eax
  800498:	83 c4 10             	add    $0x10,%esp
  80049b:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80049f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004a2:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004a5:	89 c3                	mov    %eax,%ebx
  8004a7:	eb 0e                	jmp    8004b7 <vprintfmt+0x1d1>
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	56                   	push   %esi
  8004ad:	57                   	push   %edi
  8004ae:	ff 55 08             	call   *0x8(%ebp)
  8004b1:	83 eb 01             	sub    $0x1,%ebx
  8004b4:	83 c4 10             	add    $0x10,%esp
  8004b7:	85 db                	test   %ebx,%ebx
  8004b9:	7f ee                	jg     8004a9 <vprintfmt+0x1c3>
  8004bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004be:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004c1:	85 c0                	test   %eax,%eax
  8004c3:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c8:	0f 49 d0             	cmovns %eax,%edx
  8004cb:	29 d0                	sub    %edx,%eax
  8004cd:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004d0:	eb a6                	jmp    800478 <vprintfmt+0x192>
  8004d2:	83 ec 08             	sub    $0x8,%esp
  8004d5:	56                   	push   %esi
  8004d6:	52                   	push   %edx
  8004d7:	ff 55 08             	call   *0x8(%ebp)
  8004da:	83 c4 10             	add    $0x10,%esp
  8004dd:	89 d9                	mov    %ebx,%ecx
  8004df:	8d 59 01             	lea    0x1(%ecx),%ebx
  8004e2:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8004e6:	0f be d0             	movsbl %al,%edx
  8004e9:	85 d2                	test   %edx,%edx
  8004eb:	74 28                	je     800515 <vprintfmt+0x22f>
  8004ed:	85 ff                	test   %edi,%edi
  8004ef:	78 05                	js     8004f6 <vprintfmt+0x210>
  8004f1:	83 ef 01             	sub    $0x1,%edi
  8004f4:	78 2e                	js     800524 <vprintfmt+0x23e>
  8004f6:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004fa:	74 d6                	je     8004d2 <vprintfmt+0x1ec>
  8004fc:	0f be c0             	movsbl %al,%eax
  8004ff:	83 e8 20             	sub    $0x20,%eax
  800502:	83 f8 5e             	cmp    $0x5e,%eax
  800505:	76 cb                	jbe    8004d2 <vprintfmt+0x1ec>
  800507:	83 ec 08             	sub    $0x8,%esp
  80050a:	56                   	push   %esi
  80050b:	6a 3f                	push   $0x3f
  80050d:	ff 55 08             	call   *0x8(%ebp)
  800510:	83 c4 10             	add    $0x10,%esp
  800513:	eb c8                	jmp    8004dd <vprintfmt+0x1f7>
  800515:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800518:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80051b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80051e:	01 c7                	add    %eax,%edi
  800520:	29 cf                	sub    %ecx,%edi
  800522:	eb 13                	jmp    800537 <vprintfmt+0x251>
  800524:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800527:	eb ef                	jmp    800518 <vprintfmt+0x232>
  800529:	83 ec 08             	sub    $0x8,%esp
  80052c:	56                   	push   %esi
  80052d:	6a 20                	push   $0x20
  80052f:	ff d3                	call   *%ebx
  800531:	83 ef 01             	sub    $0x1,%edi
  800534:	83 c4 10             	add    $0x10,%esp
  800537:	85 ff                	test   %edi,%edi
  800539:	7f ee                	jg     800529 <vprintfmt+0x243>
  80053b:	eb 6b                	jmp    8005a8 <vprintfmt+0x2c2>
  80053d:	89 ca                	mov    %ecx,%edx
  80053f:	8d 45 14             	lea    0x14(%ebp),%eax
  800542:	e8 39 fd ff ff       	call   800280 <getint>
  800547:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80054a:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80054d:	85 d2                	test   %edx,%edx
  80054f:	78 0b                	js     80055c <vprintfmt+0x276>
  800551:	89 d1                	mov    %edx,%ecx
  800553:	89 c2                	mov    %eax,%edx
  800555:	bf 0a 00 00 00       	mov    $0xa,%edi
  80055a:	eb 32                	jmp    80058e <vprintfmt+0x2a8>
  80055c:	83 ec 08             	sub    $0x8,%esp
  80055f:	56                   	push   %esi
  800560:	6a 2d                	push   $0x2d
  800562:	ff d3                	call   *%ebx
  800564:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800567:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80056a:	f7 da                	neg    %edx
  80056c:	83 d1 00             	adc    $0x0,%ecx
  80056f:	f7 d9                	neg    %ecx
  800571:	83 c4 10             	add    $0x10,%esp
  800574:	bf 0a 00 00 00       	mov    $0xa,%edi
  800579:	eb 13                	jmp    80058e <vprintfmt+0x2a8>
  80057b:	89 ca                	mov    %ecx,%edx
  80057d:	8d 45 14             	lea    0x14(%ebp),%eax
  800580:	e8 c7 fc ff ff       	call   80024c <getuint>
  800585:	89 d1                	mov    %edx,%ecx
  800587:	89 c2                	mov    %eax,%edx
  800589:	bf 0a 00 00 00       	mov    $0xa,%edi
  80058e:	83 ec 0c             	sub    $0xc,%esp
  800591:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800595:	50                   	push   %eax
  800596:	ff 75 e0             	push   -0x20(%ebp)
  800599:	57                   	push   %edi
  80059a:	51                   	push   %ecx
  80059b:	52                   	push   %edx
  80059c:	89 f2                	mov    %esi,%edx
  80059e:	89 d8                	mov    %ebx,%eax
  8005a0:	e8 fe fb ff ff       	call   8001a3 <printnum>
  8005a5:	83 c4 20             	add    $0x20,%esp
  8005a8:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ab:	e9 54 fd ff ff       	jmp    800304 <vprintfmt+0x1e>
  8005b0:	89 ca                	mov    %ecx,%edx
  8005b2:	8d 45 14             	lea    0x14(%ebp),%eax
  8005b5:	e8 92 fc ff ff       	call   80024c <getuint>
  8005ba:	89 d1                	mov    %edx,%ecx
  8005bc:	89 c2                	mov    %eax,%edx
  8005be:	bf 08 00 00 00       	mov    $0x8,%edi
  8005c3:	eb c9                	jmp    80058e <vprintfmt+0x2a8>
  8005c5:	83 ec 08             	sub    $0x8,%esp
  8005c8:	56                   	push   %esi
  8005c9:	6a 30                	push   $0x30
  8005cb:	ff d3                	call   *%ebx
  8005cd:	83 c4 08             	add    $0x8,%esp
  8005d0:	56                   	push   %esi
  8005d1:	6a 78                	push   $0x78
  8005d3:	ff d3                	call   *%ebx
  8005d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8005d8:	8d 50 04             	lea    0x4(%eax),%edx
  8005db:	89 55 14             	mov    %edx,0x14(%ebp)
  8005de:	8b 10                	mov    (%eax),%edx
  8005e0:	b9 00 00 00 00       	mov    $0x0,%ecx
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	bf 10 00 00 00       	mov    $0x10,%edi
  8005ed:	eb 9f                	jmp    80058e <vprintfmt+0x2a8>
  8005ef:	89 ca                	mov    %ecx,%edx
  8005f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8005f4:	e8 53 fc ff ff       	call   80024c <getuint>
  8005f9:	89 d1                	mov    %edx,%ecx
  8005fb:	89 c2                	mov    %eax,%edx
  8005fd:	bf 10 00 00 00       	mov    $0x10,%edi
  800602:	eb 8a                	jmp    80058e <vprintfmt+0x2a8>
  800604:	83 ec 08             	sub    $0x8,%esp
  800607:	56                   	push   %esi
  800608:	6a 25                	push   $0x25
  80060a:	ff d3                	call   *%ebx
  80060c:	83 c4 10             	add    $0x10,%esp
  80060f:	eb 97                	jmp    8005a8 <vprintfmt+0x2c2>
  800611:	83 ec 08             	sub    $0x8,%esp
  800614:	56                   	push   %esi
  800615:	6a 25                	push   $0x25
  800617:	ff d3                	call   *%ebx
  800619:	83 c4 10             	add    $0x10,%esp
  80061c:	89 f8                	mov    %edi,%eax
  80061e:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800622:	74 05                	je     800629 <vprintfmt+0x343>
  800624:	83 e8 01             	sub    $0x1,%eax
  800627:	eb f5                	jmp    80061e <vprintfmt+0x338>
  800629:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80062c:	e9 77 ff ff ff       	jmp    8005a8 <vprintfmt+0x2c2>

00800631 <vsnprintf>:
  800631:	55                   	push   %ebp
  800632:	89 e5                	mov    %esp,%ebp
  800634:	83 ec 18             	sub    $0x18,%esp
  800637:	8b 45 08             	mov    0x8(%ebp),%eax
  80063a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80063d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800640:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800644:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800647:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80064e:	85 c0                	test   %eax,%eax
  800650:	74 26                	je     800678 <vsnprintf+0x47>
  800652:	85 d2                	test   %edx,%edx
  800654:	7e 22                	jle    800678 <vsnprintf+0x47>
  800656:	ff 75 14             	push   0x14(%ebp)
  800659:	ff 75 10             	push   0x10(%ebp)
  80065c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80065f:	50                   	push   %eax
  800660:	68 ac 02 80 00       	push   $0x8002ac
  800665:	e8 7c fc ff ff       	call   8002e6 <vprintfmt>
  80066a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80066d:	c6 00 00             	movb   $0x0,(%eax)
  800670:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800673:	83 c4 10             	add    $0x10,%esp
  800676:	c9                   	leave
  800677:	c3                   	ret
  800678:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80067d:	eb f7                	jmp    800676 <vsnprintf+0x45>

0080067f <snprintf>:
  80067f:	55                   	push   %ebp
  800680:	89 e5                	mov    %esp,%ebp
  800682:	83 ec 08             	sub    $0x8,%esp
  800685:	8d 45 14             	lea    0x14(%ebp),%eax
  800688:	50                   	push   %eax
  800689:	ff 75 10             	push   0x10(%ebp)
  80068c:	ff 75 0c             	push   0xc(%ebp)
  80068f:	ff 75 08             	push   0x8(%ebp)
  800692:	e8 9a ff ff ff       	call   800631 <vsnprintf>
  800697:	c9                   	leave
  800698:	c3                   	ret

00800699 <strlen>:
  800699:	55                   	push   %ebp
  80069a:	89 e5                	mov    %esp,%ebp
  80069c:	8b 55 08             	mov    0x8(%ebp),%edx
  80069f:	b8 00 00 00 00       	mov    $0x0,%eax
  8006a4:	eb 03                	jmp    8006a9 <strlen+0x10>
  8006a6:	83 c0 01             	add    $0x1,%eax
  8006a9:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006ad:	75 f7                	jne    8006a6 <strlen+0xd>
  8006af:	5d                   	pop    %ebp
  8006b0:	c3                   	ret

008006b1 <strnlen>:
  8006b1:	55                   	push   %ebp
  8006b2:	89 e5                	mov    %esp,%ebp
  8006b4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8006bf:	eb 03                	jmp    8006c4 <strnlen+0x13>
  8006c1:	83 c0 01             	add    $0x1,%eax
  8006c4:	39 d0                	cmp    %edx,%eax
  8006c6:	74 08                	je     8006d0 <strnlen+0x1f>
  8006c8:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006cc:	75 f3                	jne    8006c1 <strnlen+0x10>
  8006ce:	89 c2                	mov    %eax,%edx
  8006d0:	89 d0                	mov    %edx,%eax
  8006d2:	5d                   	pop    %ebp
  8006d3:	c3                   	ret

008006d4 <strcpy>:
  8006d4:	55                   	push   %ebp
  8006d5:	89 e5                	mov    %esp,%ebp
  8006d7:	53                   	push   %ebx
  8006d8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006db:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8006de:	b8 00 00 00 00       	mov    $0x0,%eax
  8006e3:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8006e7:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8006ea:	83 c0 01             	add    $0x1,%eax
  8006ed:	84 d2                	test   %dl,%dl
  8006ef:	75 f2                	jne    8006e3 <strcpy+0xf>
  8006f1:	89 c8                	mov    %ecx,%eax
  8006f3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006f6:	c9                   	leave
  8006f7:	c3                   	ret

008006f8 <strcat>:
  8006f8:	55                   	push   %ebp
  8006f9:	89 e5                	mov    %esp,%ebp
  8006fb:	53                   	push   %ebx
  8006fc:	83 ec 10             	sub    $0x10,%esp
  8006ff:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800702:	53                   	push   %ebx
  800703:	e8 91 ff ff ff       	call   800699 <strlen>
  800708:	83 c4 08             	add    $0x8,%esp
  80070b:	ff 75 0c             	push   0xc(%ebp)
  80070e:	01 d8                	add    %ebx,%eax
  800710:	50                   	push   %eax
  800711:	e8 be ff ff ff       	call   8006d4 <strcpy>
  800716:	89 d8                	mov    %ebx,%eax
  800718:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80071b:	c9                   	leave
  80071c:	c3                   	ret

0080071d <strncpy>:
  80071d:	55                   	push   %ebp
  80071e:	89 e5                	mov    %esp,%ebp
  800720:	56                   	push   %esi
  800721:	53                   	push   %ebx
  800722:	8b 75 08             	mov    0x8(%ebp),%esi
  800725:	8b 55 0c             	mov    0xc(%ebp),%edx
  800728:	89 f3                	mov    %esi,%ebx
  80072a:	03 5d 10             	add    0x10(%ebp),%ebx
  80072d:	89 f0                	mov    %esi,%eax
  80072f:	eb 0f                	jmp    800740 <strncpy+0x23>
  800731:	83 c0 01             	add    $0x1,%eax
  800734:	0f b6 0a             	movzbl (%edx),%ecx
  800737:	88 48 ff             	mov    %cl,-0x1(%eax)
  80073a:	80 f9 01             	cmp    $0x1,%cl
  80073d:	83 da ff             	sbb    $0xffffffff,%edx
  800740:	39 d8                	cmp    %ebx,%eax
  800742:	75 ed                	jne    800731 <strncpy+0x14>
  800744:	89 f0                	mov    %esi,%eax
  800746:	5b                   	pop    %ebx
  800747:	5e                   	pop    %esi
  800748:	5d                   	pop    %ebp
  800749:	c3                   	ret

0080074a <strlcpy>:
  80074a:	55                   	push   %ebp
  80074b:	89 e5                	mov    %esp,%ebp
  80074d:	56                   	push   %esi
  80074e:	53                   	push   %ebx
  80074f:	8b 75 08             	mov    0x8(%ebp),%esi
  800752:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800755:	8b 55 10             	mov    0x10(%ebp),%edx
  800758:	89 f0                	mov    %esi,%eax
  80075a:	85 d2                	test   %edx,%edx
  80075c:	74 21                	je     80077f <strlcpy+0x35>
  80075e:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800762:	89 f2                	mov    %esi,%edx
  800764:	eb 09                	jmp    80076f <strlcpy+0x25>
  800766:	83 c1 01             	add    $0x1,%ecx
  800769:	83 c2 01             	add    $0x1,%edx
  80076c:	88 5a ff             	mov    %bl,-0x1(%edx)
  80076f:	39 c2                	cmp    %eax,%edx
  800771:	74 09                	je     80077c <strlcpy+0x32>
  800773:	0f b6 19             	movzbl (%ecx),%ebx
  800776:	84 db                	test   %bl,%bl
  800778:	75 ec                	jne    800766 <strlcpy+0x1c>
  80077a:	89 d0                	mov    %edx,%eax
  80077c:	c6 00 00             	movb   $0x0,(%eax)
  80077f:	29 f0                	sub    %esi,%eax
  800781:	5b                   	pop    %ebx
  800782:	5e                   	pop    %esi
  800783:	5d                   	pop    %ebp
  800784:	c3                   	ret

00800785 <strcmp>:
  800785:	55                   	push   %ebp
  800786:	89 e5                	mov    %esp,%ebp
  800788:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80078b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80078e:	eb 06                	jmp    800796 <strcmp+0x11>
  800790:	83 c1 01             	add    $0x1,%ecx
  800793:	83 c2 01             	add    $0x1,%edx
  800796:	0f b6 01             	movzbl (%ecx),%eax
  800799:	84 c0                	test   %al,%al
  80079b:	74 04                	je     8007a1 <strcmp+0x1c>
  80079d:	3a 02                	cmp    (%edx),%al
  80079f:	74 ef                	je     800790 <strcmp+0xb>
  8007a1:	0f b6 c0             	movzbl %al,%eax
  8007a4:	0f b6 12             	movzbl (%edx),%edx
  8007a7:	29 d0                	sub    %edx,%eax
  8007a9:	5d                   	pop    %ebp
  8007aa:	c3                   	ret

008007ab <strncmp>:
  8007ab:	55                   	push   %ebp
  8007ac:	89 e5                	mov    %esp,%ebp
  8007ae:	53                   	push   %ebx
  8007af:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007b5:	8b 55 10             	mov    0x10(%ebp),%edx
  8007b8:	eb 09                	jmp    8007c3 <strncmp+0x18>
  8007ba:	83 ea 01             	sub    $0x1,%edx
  8007bd:	83 c0 01             	add    $0x1,%eax
  8007c0:	83 c1 01             	add    $0x1,%ecx
  8007c3:	85 d2                	test   %edx,%edx
  8007c5:	74 18                	je     8007df <strncmp+0x34>
  8007c7:	0f b6 18             	movzbl (%eax),%ebx
  8007ca:	84 db                	test   %bl,%bl
  8007cc:	74 04                	je     8007d2 <strncmp+0x27>
  8007ce:	3a 19                	cmp    (%ecx),%bl
  8007d0:	74 e8                	je     8007ba <strncmp+0xf>
  8007d2:	0f b6 00             	movzbl (%eax),%eax
  8007d5:	0f b6 11             	movzbl (%ecx),%edx
  8007d8:	29 d0                	sub    %edx,%eax
  8007da:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007dd:	c9                   	leave
  8007de:	c3                   	ret
  8007df:	b8 00 00 00 00       	mov    $0x0,%eax
  8007e4:	eb f4                	jmp    8007da <strncmp+0x2f>

008007e6 <strchr>:
  8007e6:	55                   	push   %ebp
  8007e7:	89 e5                	mov    %esp,%ebp
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007f0:	eb 03                	jmp    8007f5 <strchr+0xf>
  8007f2:	83 c0 01             	add    $0x1,%eax
  8007f5:	0f b6 10             	movzbl (%eax),%edx
  8007f8:	84 d2                	test   %dl,%dl
  8007fa:	74 06                	je     800802 <strchr+0x1c>
  8007fc:	38 ca                	cmp    %cl,%dl
  8007fe:	75 f2                	jne    8007f2 <strchr+0xc>
  800800:	eb 05                	jmp    800807 <strchr+0x21>
  800802:	b8 00 00 00 00       	mov    $0x0,%eax
  800807:	5d                   	pop    %ebp
  800808:	c3                   	ret

00800809 <strfind>:
  800809:	55                   	push   %ebp
  80080a:	89 e5                	mov    %esp,%ebp
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800813:	0f b6 10             	movzbl (%eax),%edx
  800816:	38 ca                	cmp    %cl,%dl
  800818:	74 09                	je     800823 <strfind+0x1a>
  80081a:	84 d2                	test   %dl,%dl
  80081c:	74 05                	je     800823 <strfind+0x1a>
  80081e:	83 c0 01             	add    $0x1,%eax
  800821:	eb f0                	jmp    800813 <strfind+0xa>
  800823:	5d                   	pop    %ebp
  800824:	c3                   	ret

00800825 <memset>:
  800825:	55                   	push   %ebp
  800826:	89 e5                	mov    %esp,%ebp
  800828:	57                   	push   %edi
  800829:	8b 55 08             	mov    0x8(%ebp),%edx
  80082c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80082f:	85 c9                	test   %ecx,%ecx
  800831:	74 24                	je     800857 <memset+0x32>
  800833:	89 d0                	mov    %edx,%eax
  800835:	09 c8                	or     %ecx,%eax
  800837:	a8 03                	test   $0x3,%al
  800839:	75 14                	jne    80084f <memset+0x2a>
  80083b:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  80083f:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800845:	c1 e9 02             	shr    $0x2,%ecx
  800848:	89 d7                	mov    %edx,%edi
  80084a:	fc                   	cld
  80084b:	f3 ab                	rep stos %eax,%es:(%edi)
  80084d:	eb 08                	jmp    800857 <memset+0x32>
  80084f:	89 d7                	mov    %edx,%edi
  800851:	8b 45 0c             	mov    0xc(%ebp),%eax
  800854:	fc                   	cld
  800855:	f3 aa                	rep stos %al,%es:(%edi)
  800857:	89 d0                	mov    %edx,%eax
  800859:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80085c:	c9                   	leave
  80085d:	c3                   	ret

0080085e <memmove>:
  80085e:	55                   	push   %ebp
  80085f:	89 e5                	mov    %esp,%ebp
  800861:	57                   	push   %edi
  800862:	56                   	push   %esi
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	8b 75 0c             	mov    0xc(%ebp),%esi
  800869:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80086c:	39 c6                	cmp    %eax,%esi
  80086e:	73 32                	jae    8008a2 <memmove+0x44>
  800870:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800873:	39 d0                	cmp    %edx,%eax
  800875:	73 2b                	jae    8008a2 <memmove+0x44>
  800877:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80087a:	89 fe                	mov    %edi,%esi
  80087c:	09 ce                	or     %ecx,%esi
  80087e:	09 d6                	or     %edx,%esi
  800880:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800886:	75 0e                	jne    800896 <memmove+0x38>
  800888:	83 ef 04             	sub    $0x4,%edi
  80088b:	8d 72 fc             	lea    -0x4(%edx),%esi
  80088e:	c1 e9 02             	shr    $0x2,%ecx
  800891:	fd                   	std
  800892:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800894:	eb 09                	jmp    80089f <memmove+0x41>
  800896:	83 ef 01             	sub    $0x1,%edi
  800899:	8d 72 ff             	lea    -0x1(%edx),%esi
  80089c:	fd                   	std
  80089d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80089f:	fc                   	cld
  8008a0:	eb 1a                	jmp    8008bc <memmove+0x5e>
  8008a2:	89 c2                	mov    %eax,%edx
  8008a4:	09 ca                	or     %ecx,%edx
  8008a6:	09 f2                	or     %esi,%edx
  8008a8:	f6 c2 03             	test   $0x3,%dl
  8008ab:	75 0a                	jne    8008b7 <memmove+0x59>
  8008ad:	c1 e9 02             	shr    $0x2,%ecx
  8008b0:	89 c7                	mov    %eax,%edi
  8008b2:	fc                   	cld
  8008b3:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008b5:	eb 05                	jmp    8008bc <memmove+0x5e>
  8008b7:	89 c7                	mov    %eax,%edi
  8008b9:	fc                   	cld
  8008ba:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008bc:	5e                   	pop    %esi
  8008bd:	5f                   	pop    %edi
  8008be:	5d                   	pop    %ebp
  8008bf:	c3                   	ret

008008c0 <memcpy>:
  8008c0:	55                   	push   %ebp
  8008c1:	89 e5                	mov    %esp,%ebp
  8008c3:	83 ec 0c             	sub    $0xc,%esp
  8008c6:	ff 75 10             	push   0x10(%ebp)
  8008c9:	ff 75 0c             	push   0xc(%ebp)
  8008cc:	ff 75 08             	push   0x8(%ebp)
  8008cf:	e8 8a ff ff ff       	call   80085e <memmove>
  8008d4:	c9                   	leave
  8008d5:	c3                   	ret

008008d6 <memcmp>:
  8008d6:	55                   	push   %ebp
  8008d7:	89 e5                	mov    %esp,%ebp
  8008d9:	56                   	push   %esi
  8008da:	53                   	push   %ebx
  8008db:	8b 45 08             	mov    0x8(%ebp),%eax
  8008de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008e1:	89 c6                	mov    %eax,%esi
  8008e3:	03 75 10             	add    0x10(%ebp),%esi
  8008e6:	eb 06                	jmp    8008ee <memcmp+0x18>
  8008e8:	83 c0 01             	add    $0x1,%eax
  8008eb:	83 c2 01             	add    $0x1,%edx
  8008ee:	39 f0                	cmp    %esi,%eax
  8008f0:	74 14                	je     800906 <memcmp+0x30>
  8008f2:	0f b6 08             	movzbl (%eax),%ecx
  8008f5:	0f b6 1a             	movzbl (%edx),%ebx
  8008f8:	38 d9                	cmp    %bl,%cl
  8008fa:	74 ec                	je     8008e8 <memcmp+0x12>
  8008fc:	0f b6 c1             	movzbl %cl,%eax
  8008ff:	0f b6 db             	movzbl %bl,%ebx
  800902:	29 d8                	sub    %ebx,%eax
  800904:	eb 05                	jmp    80090b <memcmp+0x35>
  800906:	b8 00 00 00 00       	mov    $0x0,%eax
  80090b:	5b                   	pop    %ebx
  80090c:	5e                   	pop    %esi
  80090d:	5d                   	pop    %ebp
  80090e:	c3                   	ret

0080090f <memfind>:
  80090f:	55                   	push   %ebp
  800910:	89 e5                	mov    %esp,%ebp
  800912:	8b 45 08             	mov    0x8(%ebp),%eax
  800915:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800918:	89 c2                	mov    %eax,%edx
  80091a:	03 55 10             	add    0x10(%ebp),%edx
  80091d:	eb 03                	jmp    800922 <memfind+0x13>
  80091f:	83 c0 01             	add    $0x1,%eax
  800922:	39 d0                	cmp    %edx,%eax
  800924:	73 04                	jae    80092a <memfind+0x1b>
  800926:	38 08                	cmp    %cl,(%eax)
  800928:	75 f5                	jne    80091f <memfind+0x10>
  80092a:	5d                   	pop    %ebp
  80092b:	c3                   	ret

0080092c <strtol>:
  80092c:	55                   	push   %ebp
  80092d:	89 e5                	mov    %esp,%ebp
  80092f:	57                   	push   %edi
  800930:	56                   	push   %esi
  800931:	53                   	push   %ebx
  800932:	8b 55 08             	mov    0x8(%ebp),%edx
  800935:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800938:	eb 03                	jmp    80093d <strtol+0x11>
  80093a:	83 c2 01             	add    $0x1,%edx
  80093d:	0f b6 02             	movzbl (%edx),%eax
  800940:	3c 20                	cmp    $0x20,%al
  800942:	74 f6                	je     80093a <strtol+0xe>
  800944:	3c 09                	cmp    $0x9,%al
  800946:	74 f2                	je     80093a <strtol+0xe>
  800948:	3c 2b                	cmp    $0x2b,%al
  80094a:	74 2a                	je     800976 <strtol+0x4a>
  80094c:	bf 00 00 00 00       	mov    $0x0,%edi
  800951:	3c 2d                	cmp    $0x2d,%al
  800953:	74 2b                	je     800980 <strtol+0x54>
  800955:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80095b:	75 0f                	jne    80096c <strtol+0x40>
  80095d:	80 3a 30             	cmpb   $0x30,(%edx)
  800960:	74 28                	je     80098a <strtol+0x5e>
  800962:	85 db                	test   %ebx,%ebx
  800964:	b8 0a 00 00 00       	mov    $0xa,%eax
  800969:	0f 44 d8             	cmove  %eax,%ebx
  80096c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800971:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800974:	eb 46                	jmp    8009bc <strtol+0x90>
  800976:	83 c2 01             	add    $0x1,%edx
  800979:	bf 00 00 00 00       	mov    $0x0,%edi
  80097e:	eb d5                	jmp    800955 <strtol+0x29>
  800980:	83 c2 01             	add    $0x1,%edx
  800983:	bf 01 00 00 00       	mov    $0x1,%edi
  800988:	eb cb                	jmp    800955 <strtol+0x29>
  80098a:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  80098e:	74 0e                	je     80099e <strtol+0x72>
  800990:	85 db                	test   %ebx,%ebx
  800992:	75 d8                	jne    80096c <strtol+0x40>
  800994:	83 c2 01             	add    $0x1,%edx
  800997:	bb 08 00 00 00       	mov    $0x8,%ebx
  80099c:	eb ce                	jmp    80096c <strtol+0x40>
  80099e:	83 c2 02             	add    $0x2,%edx
  8009a1:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009a6:	eb c4                	jmp    80096c <strtol+0x40>
  8009a8:	0f be c0             	movsbl %al,%eax
  8009ab:	83 e8 30             	sub    $0x30,%eax
  8009ae:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009b1:	7d 3a                	jge    8009ed <strtol+0xc1>
  8009b3:	83 c2 01             	add    $0x1,%edx
  8009b6:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009ba:	01 c1                	add    %eax,%ecx
  8009bc:	0f b6 02             	movzbl (%edx),%eax
  8009bf:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009c2:	89 f3                	mov    %esi,%ebx
  8009c4:	80 fb 09             	cmp    $0x9,%bl
  8009c7:	76 df                	jbe    8009a8 <strtol+0x7c>
  8009c9:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009cc:	89 f3                	mov    %esi,%ebx
  8009ce:	80 fb 19             	cmp    $0x19,%bl
  8009d1:	77 08                	ja     8009db <strtol+0xaf>
  8009d3:	0f be c0             	movsbl %al,%eax
  8009d6:	83 e8 57             	sub    $0x57,%eax
  8009d9:	eb d3                	jmp    8009ae <strtol+0x82>
  8009db:	8d 70 bf             	lea    -0x41(%eax),%esi
  8009de:	89 f3                	mov    %esi,%ebx
  8009e0:	80 fb 19             	cmp    $0x19,%bl
  8009e3:	77 08                	ja     8009ed <strtol+0xc1>
  8009e5:	0f be c0             	movsbl %al,%eax
  8009e8:	83 e8 37             	sub    $0x37,%eax
  8009eb:	eb c1                	jmp    8009ae <strtol+0x82>
  8009ed:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f1:	74 05                	je     8009f8 <strtol+0xcc>
  8009f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f6:	89 10                	mov    %edx,(%eax)
  8009f8:	89 c8                	mov    %ecx,%eax
  8009fa:	f7 d8                	neg    %eax
  8009fc:	85 ff                	test   %edi,%edi
  8009fe:	0f 45 c8             	cmovne %eax,%ecx
  800a01:	89 c8                	mov    %ecx,%eax
  800a03:	5b                   	pop    %ebx
  800a04:	5e                   	pop    %esi
  800a05:	5f                   	pop    %edi
  800a06:	5d                   	pop    %ebp
  800a07:	c3                   	ret

00800a08 <syscall>:
  800a08:	55                   	push   %ebp
  800a09:	89 e5                	mov    %esp,%ebp
  800a0b:	57                   	push   %edi
  800a0c:	56                   	push   %esi
  800a0d:	53                   	push   %ebx
  800a0e:	83 ec 1c             	sub    $0x1c,%esp
  800a11:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a14:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a17:	89 ca                	mov    %ecx,%edx
  800a19:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a1c:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a1f:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a22:	8b 75 14             	mov    0x14(%ebp),%esi
  800a25:	cd 30                	int    $0x30
  800a27:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a2b:	74 04                	je     800a31 <syscall+0x29>
  800a2d:	85 c0                	test   %eax,%eax
  800a2f:	7f 08                	jg     800a39 <syscall+0x31>
  800a31:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a34:	5b                   	pop    %ebx
  800a35:	5e                   	pop    %esi
  800a36:	5f                   	pop    %edi
  800a37:	5d                   	pop    %ebp
  800a38:	c3                   	ret
  800a39:	83 ec 0c             	sub    $0xc,%esp
  800a3c:	50                   	push   %eax
  800a3d:	ff 75 e0             	push   -0x20(%ebp)
  800a40:	68 54 10 80 00       	push   $0x801054
  800a45:	6a 1e                	push   $0x1e
  800a47:	68 71 10 80 00       	push   $0x801071
  800a4c:	e8 f6 01 00 00       	call   800c47 <_panic>

00800a51 <sys_cputs>:
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
  800a54:	83 ec 08             	sub    $0x8,%esp
  800a57:	6a 00                	push   $0x0
  800a59:	6a 00                	push   $0x0
  800a5b:	6a 00                	push   $0x0
  800a5d:	ff 75 0c             	push   0xc(%ebp)
  800a60:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a63:	ba 00 00 00 00       	mov    $0x0,%edx
  800a68:	b8 00 00 00 00       	mov    $0x0,%eax
  800a6d:	e8 96 ff ff ff       	call   800a08 <syscall>
  800a72:	83 c4 10             	add    $0x10,%esp
  800a75:	c9                   	leave
  800a76:	c3                   	ret

00800a77 <sys_cgetc>:
  800a77:	55                   	push   %ebp
  800a78:	89 e5                	mov    %esp,%ebp
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	6a 00                	push   $0x0
  800a7f:	6a 00                	push   $0x0
  800a81:	6a 00                	push   $0x0
  800a83:	6a 00                	push   $0x0
  800a85:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a8a:	ba 00 00 00 00       	mov    $0x0,%edx
  800a8f:	b8 01 00 00 00       	mov    $0x1,%eax
  800a94:	e8 6f ff ff ff       	call   800a08 <syscall>
  800a99:	c9                   	leave
  800a9a:	c3                   	ret

00800a9b <sys_env_destroy>:
  800a9b:	55                   	push   %ebp
  800a9c:	89 e5                	mov    %esp,%ebp
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	6a 00                	push   $0x0
  800aa3:	6a 00                	push   $0x0
  800aa5:	6a 00                	push   $0x0
  800aa7:	6a 00                	push   $0x0
  800aa9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800aac:	ba 01 00 00 00       	mov    $0x1,%edx
  800ab1:	b8 03 00 00 00       	mov    $0x3,%eax
  800ab6:	e8 4d ff ff ff       	call   800a08 <syscall>
  800abb:	c9                   	leave
  800abc:	c3                   	ret

00800abd <sys_getenvid>:
  800abd:	55                   	push   %ebp
  800abe:	89 e5                	mov    %esp,%ebp
  800ac0:	83 ec 08             	sub    $0x8,%esp
  800ac3:	6a 00                	push   $0x0
  800ac5:	6a 00                	push   $0x0
  800ac7:	6a 00                	push   $0x0
  800ac9:	6a 00                	push   $0x0
  800acb:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ad0:	ba 00 00 00 00       	mov    $0x0,%edx
  800ad5:	b8 02 00 00 00       	mov    $0x2,%eax
  800ada:	e8 29 ff ff ff       	call   800a08 <syscall>
  800adf:	c9                   	leave
  800ae0:	c3                   	ret

00800ae1 <sys_yield>:
  800ae1:	55                   	push   %ebp
  800ae2:	89 e5                	mov    %esp,%ebp
  800ae4:	83 ec 08             	sub    $0x8,%esp
  800ae7:	6a 00                	push   $0x0
  800ae9:	6a 00                	push   $0x0
  800aeb:	6a 00                	push   $0x0
  800aed:	6a 00                	push   $0x0
  800aef:	b9 00 00 00 00       	mov    $0x0,%ecx
  800af4:	ba 00 00 00 00       	mov    $0x0,%edx
  800af9:	b8 0a 00 00 00       	mov    $0xa,%eax
  800afe:	e8 05 ff ff ff       	call   800a08 <syscall>
  800b03:	83 c4 10             	add    $0x10,%esp
  800b06:	c9                   	leave
  800b07:	c3                   	ret

00800b08 <sys_page_alloc>:
  800b08:	55                   	push   %ebp
  800b09:	89 e5                	mov    %esp,%ebp
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	6a 00                	push   $0x0
  800b10:	6a 00                	push   $0x0
  800b12:	ff 75 10             	push   0x10(%ebp)
  800b15:	ff 75 0c             	push   0xc(%ebp)
  800b18:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b1b:	ba 01 00 00 00       	mov    $0x1,%edx
  800b20:	b8 04 00 00 00       	mov    $0x4,%eax
  800b25:	e8 de fe ff ff       	call   800a08 <syscall>
  800b2a:	c9                   	leave
  800b2b:	c3                   	ret

00800b2c <sys_page_map>:
  800b2c:	55                   	push   %ebp
  800b2d:	89 e5                	mov    %esp,%ebp
  800b2f:	83 ec 08             	sub    $0x8,%esp
  800b32:	ff 75 18             	push   0x18(%ebp)
  800b35:	ff 75 14             	push   0x14(%ebp)
  800b38:	ff 75 10             	push   0x10(%ebp)
  800b3b:	ff 75 0c             	push   0xc(%ebp)
  800b3e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b41:	ba 01 00 00 00       	mov    $0x1,%edx
  800b46:	b8 05 00 00 00       	mov    $0x5,%eax
  800b4b:	e8 b8 fe ff ff       	call   800a08 <syscall>
  800b50:	c9                   	leave
  800b51:	c3                   	ret

00800b52 <sys_page_unmap>:
  800b52:	55                   	push   %ebp
  800b53:	89 e5                	mov    %esp,%ebp
  800b55:	83 ec 08             	sub    $0x8,%esp
  800b58:	6a 00                	push   $0x0
  800b5a:	6a 00                	push   $0x0
  800b5c:	6a 00                	push   $0x0
  800b5e:	ff 75 0c             	push   0xc(%ebp)
  800b61:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b64:	ba 01 00 00 00       	mov    $0x1,%edx
  800b69:	b8 06 00 00 00       	mov    $0x6,%eax
  800b6e:	e8 95 fe ff ff       	call   800a08 <syscall>
  800b73:	c9                   	leave
  800b74:	c3                   	ret

00800b75 <sys_env_set_status>:
  800b75:	55                   	push   %ebp
  800b76:	89 e5                	mov    %esp,%ebp
  800b78:	83 ec 08             	sub    $0x8,%esp
  800b7b:	6a 00                	push   $0x0
  800b7d:	6a 00                	push   $0x0
  800b7f:	6a 00                	push   $0x0
  800b81:	ff 75 0c             	push   0xc(%ebp)
  800b84:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b87:	ba 01 00 00 00       	mov    $0x1,%edx
  800b8c:	b8 08 00 00 00       	mov    $0x8,%eax
  800b91:	e8 72 fe ff ff       	call   800a08 <syscall>
  800b96:	c9                   	leave
  800b97:	c3                   	ret

00800b98 <sys_env_set_pgfault_upcall>:
  800b98:	55                   	push   %ebp
  800b99:	89 e5                	mov    %esp,%ebp
  800b9b:	83 ec 08             	sub    $0x8,%esp
  800b9e:	6a 00                	push   $0x0
  800ba0:	6a 00                	push   $0x0
  800ba2:	6a 00                	push   $0x0
  800ba4:	ff 75 0c             	push   0xc(%ebp)
  800ba7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800baa:	ba 01 00 00 00       	mov    $0x1,%edx
  800baf:	b8 09 00 00 00       	mov    $0x9,%eax
  800bb4:	e8 4f fe ff ff       	call   800a08 <syscall>
  800bb9:	c9                   	leave
  800bba:	c3                   	ret

00800bbb <sys_ipc_try_send>:
  800bbb:	55                   	push   %ebp
  800bbc:	89 e5                	mov    %esp,%ebp
  800bbe:	83 ec 08             	sub    $0x8,%esp
  800bc1:	6a 00                	push   $0x0
  800bc3:	ff 75 14             	push   0x14(%ebp)
  800bc6:	ff 75 10             	push   0x10(%ebp)
  800bc9:	ff 75 0c             	push   0xc(%ebp)
  800bcc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bcf:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd4:	b8 0b 00 00 00       	mov    $0xb,%eax
  800bd9:	e8 2a fe ff ff       	call   800a08 <syscall>
  800bde:	c9                   	leave
  800bdf:	c3                   	ret

00800be0 <sys_ipc_recv>:
  800be0:	55                   	push   %ebp
  800be1:	89 e5                	mov    %esp,%ebp
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	6a 00                	push   $0x0
  800be8:	6a 00                	push   $0x0
  800bea:	6a 00                	push   $0x0
  800bec:	6a 00                	push   $0x0
  800bee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf1:	ba 01 00 00 00       	mov    $0x1,%edx
  800bf6:	b8 0c 00 00 00       	mov    $0xc,%eax
  800bfb:	e8 08 fe ff ff       	call   800a08 <syscall>
  800c00:	c9                   	leave
  800c01:	c3                   	ret

00800c02 <sys_env_get_priority>:
  800c02:	55                   	push   %ebp
  800c03:	89 e5                	mov    %esp,%ebp
  800c05:	83 ec 08             	sub    $0x8,%esp
  800c08:	6a 00                	push   $0x0
  800c0a:	6a 00                	push   $0x0
  800c0c:	6a 00                	push   $0x0
  800c0e:	6a 00                	push   $0x0
  800c10:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c13:	ba 00 00 00 00       	mov    $0x0,%edx
  800c18:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c1d:	e8 e6 fd ff ff       	call   800a08 <syscall>
  800c22:	c9                   	leave
  800c23:	c3                   	ret

00800c24 <sys_env_set_priority>:
  800c24:	55                   	push   %ebp
  800c25:	89 e5                	mov    %esp,%ebp
  800c27:	83 ec 08             	sub    $0x8,%esp
  800c2a:	6a 00                	push   $0x0
  800c2c:	6a 00                	push   $0x0
  800c2e:	6a 00                	push   $0x0
  800c30:	ff 75 0c             	push   0xc(%ebp)
  800c33:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c36:	ba 00 00 00 00       	mov    $0x0,%edx
  800c3b:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c40:	e8 c3 fd ff ff       	call   800a08 <syscall>
  800c45:	c9                   	leave
  800c46:	c3                   	ret

00800c47 <_panic>:
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	56                   	push   %esi
  800c4b:	53                   	push   %ebx
  800c4c:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800c4f:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800c55:	e8 63 fe ff ff       	call   800abd <sys_getenvid>
  800c5a:	83 ec 0c             	sub    $0xc,%esp
  800c5d:	ff 75 0c             	push   0xc(%ebp)
  800c60:	ff 75 08             	push   0x8(%ebp)
  800c63:	56                   	push   %esi
  800c64:	50                   	push   %eax
  800c65:	68 70 0f 80 00       	push   $0x800f70
  800c6a:	e8 20 f5 ff ff       	call   80018f <cprintf>
  800c6f:	83 c4 18             	add    $0x18,%esp
  800c72:	53                   	push   %ebx
  800c73:	ff 75 10             	push   0x10(%ebp)
  800c76:	e8 c3 f4 ff ff       	call   80013e <vcprintf>
  800c7b:	c7 04 24 7f 10 80 00 	movl   $0x80107f,(%esp)
  800c82:	e8 08 f5 ff ff       	call   80018f <cprintf>
  800c87:	83 c4 10             	add    $0x10,%esp
  800c8a:	cc                   	int3
  800c8b:	eb fd                	jmp    800c8a <_panic+0x43>
  800c8d:	66 90                	xchg   %ax,%ax
  800c8f:	90                   	nop

00800c90 <__udivdi3>:
  800c90:	f3 0f 1e fb          	endbr32
  800c94:	55                   	push   %ebp
  800c95:	89 e5                	mov    %esp,%ebp
  800c97:	57                   	push   %edi
  800c98:	56                   	push   %esi
  800c99:	53                   	push   %ebx
  800c9a:	83 ec 1c             	sub    $0x1c,%esp
  800c9d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800ca0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ca3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800ca6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800ca9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800cac:	85 c0                	test   %eax,%eax
  800cae:	75 20                	jne    800cd0 <__udivdi3+0x40>
  800cb0:	39 de                	cmp    %ebx,%esi
  800cb2:	73 54                	jae    800d08 <__udivdi3+0x78>
  800cb4:	89 f8                	mov    %edi,%eax
  800cb6:	31 ff                	xor    %edi,%edi
  800cb8:	89 f2                	mov    %esi,%edx
  800cba:	f7 f3                	div    %ebx
  800cbc:	89 fa                	mov    %edi,%edx
  800cbe:	83 c4 1c             	add    $0x1c,%esp
  800cc1:	5b                   	pop    %ebx
  800cc2:	5e                   	pop    %esi
  800cc3:	5f                   	pop    %edi
  800cc4:	5d                   	pop    %ebp
  800cc5:	c3                   	ret
  800cc6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ccd:	00 
  800cce:	66 90                	xchg   %ax,%ax
  800cd0:	39 c6                	cmp    %eax,%esi
  800cd2:	73 14                	jae    800ce8 <__udivdi3+0x58>
  800cd4:	31 ff                	xor    %edi,%edi
  800cd6:	31 c0                	xor    %eax,%eax
  800cd8:	89 fa                	mov    %edi,%edx
  800cda:	83 c4 1c             	add    $0x1c,%esp
  800cdd:	5b                   	pop    %ebx
  800cde:	5e                   	pop    %esi
  800cdf:	5f                   	pop    %edi
  800ce0:	5d                   	pop    %ebp
  800ce1:	c3                   	ret
  800ce2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ce8:	0f bd f8             	bsr    %eax,%edi
  800ceb:	83 f7 1f             	xor    $0x1f,%edi
  800cee:	75 48                	jne    800d38 <__udivdi3+0xa8>
  800cf0:	39 f0                	cmp    %esi,%eax
  800cf2:	72 07                	jb     800cfb <__udivdi3+0x6b>
  800cf4:	31 c0                	xor    %eax,%eax
  800cf6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800cf9:	72 dd                	jb     800cd8 <__udivdi3+0x48>
  800cfb:	b8 01 00 00 00       	mov    $0x1,%eax
  800d00:	eb d6                	jmp    800cd8 <__udivdi3+0x48>
  800d02:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d08:	89 d9                	mov    %ebx,%ecx
  800d0a:	85 db                	test   %ebx,%ebx
  800d0c:	75 0b                	jne    800d19 <__udivdi3+0x89>
  800d0e:	b8 01 00 00 00       	mov    $0x1,%eax
  800d13:	31 d2                	xor    %edx,%edx
  800d15:	f7 f3                	div    %ebx
  800d17:	89 c1                	mov    %eax,%ecx
  800d19:	31 d2                	xor    %edx,%edx
  800d1b:	89 f0                	mov    %esi,%eax
  800d1d:	f7 f1                	div    %ecx
  800d1f:	89 c6                	mov    %eax,%esi
  800d21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800d24:	89 f7                	mov    %esi,%edi
  800d26:	f7 f1                	div    %ecx
  800d28:	89 fa                	mov    %edi,%edx
  800d2a:	83 c4 1c             	add    $0x1c,%esp
  800d2d:	5b                   	pop    %ebx
  800d2e:	5e                   	pop    %esi
  800d2f:	5f                   	pop    %edi
  800d30:	5d                   	pop    %ebp
  800d31:	c3                   	ret
  800d32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d38:	89 f9                	mov    %edi,%ecx
  800d3a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d3f:	29 fa                	sub    %edi,%edx
  800d41:	d3 e0                	shl    %cl,%eax
  800d43:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d46:	89 d1                	mov    %edx,%ecx
  800d48:	89 d8                	mov    %ebx,%eax
  800d4a:	d3 e8                	shr    %cl,%eax
  800d4c:	89 c1                	mov    %eax,%ecx
  800d4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d51:	09 c1                	or     %eax,%ecx
  800d53:	89 f0                	mov    %esi,%eax
  800d55:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d58:	89 f9                	mov    %edi,%ecx
  800d5a:	d3 e3                	shl    %cl,%ebx
  800d5c:	89 d1                	mov    %edx,%ecx
  800d5e:	d3 e8                	shr    %cl,%eax
  800d60:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d63:	89 f9                	mov    %edi,%ecx
  800d65:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d68:	d3 e6                	shl    %cl,%esi
  800d6a:	89 d1                	mov    %edx,%ecx
  800d6c:	d3 eb                	shr    %cl,%ebx
  800d6e:	09 f3                	or     %esi,%ebx
  800d70:	89 c6                	mov    %eax,%esi
  800d72:	89 f2                	mov    %esi,%edx
  800d74:	89 d8                	mov    %ebx,%eax
  800d76:	f7 75 e0             	divl   -0x20(%ebp)
  800d79:	89 d6                	mov    %edx,%esi
  800d7b:	89 c3                	mov    %eax,%ebx
  800d7d:	f7 65 dc             	mull   -0x24(%ebp)
  800d80:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d83:	39 d6                	cmp    %edx,%esi
  800d85:	72 21                	jb     800da8 <__udivdi3+0x118>
  800d87:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d8a:	89 f9                	mov    %edi,%ecx
  800d8c:	d3 e2                	shl    %cl,%edx
  800d8e:	39 c2                	cmp    %eax,%edx
  800d90:	73 07                	jae    800d99 <__udivdi3+0x109>
  800d92:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d95:	39 d6                	cmp    %edx,%esi
  800d97:	74 0f                	je     800da8 <__udivdi3+0x118>
  800d99:	89 d8                	mov    %ebx,%eax
  800d9b:	31 ff                	xor    %edi,%edi
  800d9d:	e9 36 ff ff ff       	jmp    800cd8 <__udivdi3+0x48>
  800da2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800da8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800dab:	31 ff                	xor    %edi,%edi
  800dad:	e9 26 ff ff ff       	jmp    800cd8 <__udivdi3+0x48>
  800db2:	66 90                	xchg   %ax,%ax
  800db4:	66 90                	xchg   %ax,%ax
  800db6:	66 90                	xchg   %ax,%ax
  800db8:	66 90                	xchg   %ax,%ax
  800dba:	66 90                	xchg   %ax,%ax
  800dbc:	66 90                	xchg   %ax,%ax
  800dbe:	66 90                	xchg   %ax,%ax

00800dc0 <__umoddi3>:
  800dc0:	f3 0f 1e fb          	endbr32
  800dc4:	55                   	push   %ebp
  800dc5:	89 e5                	mov    %esp,%ebp
  800dc7:	57                   	push   %edi
  800dc8:	56                   	push   %esi
  800dc9:	53                   	push   %ebx
  800dca:	83 ec 2c             	sub    $0x2c,%esp
  800dcd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800dd0:	8b 45 14             	mov    0x14(%ebp),%eax
  800dd3:	8b 75 08             	mov    0x8(%ebp),%esi
  800dd6:	8b 7d 10             	mov    0x10(%ebp),%edi
  800dd9:	89 da                	mov    %ebx,%edx
  800ddb:	85 c0                	test   %eax,%eax
  800ddd:	75 19                	jne    800df8 <__umoddi3+0x38>
  800ddf:	39 fb                	cmp    %edi,%ebx
  800de1:	73 5d                	jae    800e40 <__umoddi3+0x80>
  800de3:	89 f0                	mov    %esi,%eax
  800de5:	f7 f7                	div    %edi
  800de7:	89 d0                	mov    %edx,%eax
  800de9:	31 d2                	xor    %edx,%edx
  800deb:	83 c4 2c             	add    $0x2c,%esp
  800dee:	5b                   	pop    %ebx
  800def:	5e                   	pop    %esi
  800df0:	5f                   	pop    %edi
  800df1:	5d                   	pop    %ebp
  800df2:	c3                   	ret
  800df3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800df8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800dfb:	39 c3                	cmp    %eax,%ebx
  800dfd:	73 11                	jae    800e10 <__umoddi3+0x50>
  800dff:	89 f0                	mov    %esi,%eax
  800e01:	83 c4 2c             	add    $0x2c,%esp
  800e04:	5b                   	pop    %ebx
  800e05:	5e                   	pop    %esi
  800e06:	5f                   	pop    %edi
  800e07:	5d                   	pop    %ebp
  800e08:	c3                   	ret
  800e09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800e10:	0f bd c8             	bsr    %eax,%ecx
  800e13:	83 f1 1f             	xor    $0x1f,%ecx
  800e16:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800e19:	75 45                	jne    800e60 <__umoddi3+0xa0>
  800e1b:	39 d8                	cmp    %ebx,%eax
  800e1d:	0f 82 d5 00 00 00    	jb     800ef8 <__umoddi3+0x138>
  800e23:	39 fe                	cmp    %edi,%esi
  800e25:	0f 83 cd 00 00 00    	jae    800ef8 <__umoddi3+0x138>
  800e2b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e2e:	83 c4 2c             	add    $0x2c,%esp
  800e31:	5b                   	pop    %ebx
  800e32:	5e                   	pop    %esi
  800e33:	5f                   	pop    %edi
  800e34:	5d                   	pop    %ebp
  800e35:	c3                   	ret
  800e36:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e3d:	00 
  800e3e:	66 90                	xchg   %ax,%ax
  800e40:	89 f9                	mov    %edi,%ecx
  800e42:	85 ff                	test   %edi,%edi
  800e44:	75 0b                	jne    800e51 <__umoddi3+0x91>
  800e46:	b8 01 00 00 00       	mov    $0x1,%eax
  800e4b:	31 d2                	xor    %edx,%edx
  800e4d:	f7 f7                	div    %edi
  800e4f:	89 c1                	mov    %eax,%ecx
  800e51:	89 d8                	mov    %ebx,%eax
  800e53:	31 d2                	xor    %edx,%edx
  800e55:	f7 f1                	div    %ecx
  800e57:	89 f0                	mov    %esi,%eax
  800e59:	f7 f1                	div    %ecx
  800e5b:	eb 8a                	jmp    800de7 <__umoddi3+0x27>
  800e5d:	8d 76 00             	lea    0x0(%esi),%esi
  800e60:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e63:	ba 20 00 00 00       	mov    $0x20,%edx
  800e68:	29 ca                	sub    %ecx,%edx
  800e6a:	d3 e0                	shl    %cl,%eax
  800e6c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e6f:	89 d1                	mov    %edx,%ecx
  800e71:	89 f8                	mov    %edi,%eax
  800e73:	d3 e8                	shr    %cl,%eax
  800e75:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e78:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e7c:	89 c2                	mov    %eax,%edx
  800e7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e81:	d3 e7                	shl    %cl,%edi
  800e83:	09 c2                	or     %eax,%edx
  800e85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e88:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e8b:	89 f7                	mov    %esi,%edi
  800e8d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e90:	89 da                	mov    %ebx,%edx
  800e92:	89 c1                	mov    %eax,%ecx
  800e94:	d3 ea                	shr    %cl,%edx
  800e96:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e9a:	d3 e3                	shl    %cl,%ebx
  800e9c:	89 c1                	mov    %eax,%ecx
  800e9e:	d3 ef                	shr    %cl,%edi
  800ea0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ea4:	89 f8                	mov    %edi,%eax
  800ea6:	d3 e6                	shl    %cl,%esi
  800ea8:	09 d8                	or     %ebx,%eax
  800eaa:	f7 75 dc             	divl   -0x24(%ebp)
  800ead:	89 d3                	mov    %edx,%ebx
  800eaf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800eb2:	89 f7                	mov    %esi,%edi
  800eb4:	f7 65 d8             	mull   -0x28(%ebp)
  800eb7:	89 c6                	mov    %eax,%esi
  800eb9:	89 d1                	mov    %edx,%ecx
  800ebb:	39 d3                	cmp    %edx,%ebx
  800ebd:	72 06                	jb     800ec5 <__umoddi3+0x105>
  800ebf:	75 0e                	jne    800ecf <__umoddi3+0x10f>
  800ec1:	39 c7                	cmp    %eax,%edi
  800ec3:	73 0a                	jae    800ecf <__umoddi3+0x10f>
  800ec5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800ec8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800ecb:	89 d1                	mov    %edx,%ecx
  800ecd:	89 c6                	mov    %eax,%esi
  800ecf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800ed2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800ed5:	29 f0                	sub    %esi,%eax
  800ed7:	19 cb                	sbb    %ecx,%ebx
  800ed9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800edd:	89 da                	mov    %ebx,%edx
  800edf:	d3 e2                	shl    %cl,%edx
  800ee1:	89 f9                	mov    %edi,%ecx
  800ee3:	d3 e8                	shr    %cl,%eax
  800ee5:	d3 eb                	shr    %cl,%ebx
  800ee7:	09 d0                	or     %edx,%eax
  800ee9:	89 da                	mov    %ebx,%edx
  800eeb:	83 c4 2c             	add    $0x2c,%esp
  800eee:	5b                   	pop    %ebx
  800eef:	5e                   	pop    %esi
  800ef0:	5f                   	pop    %edi
  800ef1:	5d                   	pop    %ebp
  800ef2:	c3                   	ret
  800ef3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ef8:	89 da                	mov    %ebx,%edx
  800efa:	29 fe                	sub    %edi,%esi
  800efc:	19 c2                	sbb    %eax,%edx
  800efe:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f01:	e9 25 ff ff ff       	jmp    800e2b <__umoddi3+0x6b>
