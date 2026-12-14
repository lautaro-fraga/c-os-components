
obj/user/yield:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 72 00 00 00       	call   8000a3 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 08             	sub    $0x8,%esp
  80003a:	a1 04 20 80 00       	mov    0x802004,%eax
  80003f:	8b 50 5c             	mov    0x5c(%eax),%edx
  800042:	8b 40 48             	mov    0x48(%eax),%eax
  800045:	52                   	push   %edx
  800046:	50                   	push   %eax
  800047:	68 20 0f 80 00       	push   $0x800f20
  80004c:	e8 43 01 00 00       	call   800194 <cprintf>
  800051:	83 c4 10             	add    $0x10,%esp
  800054:	bb 00 00 00 00       	mov    $0x0,%ebx
  800059:	e8 88 0a 00 00       	call   800ae6 <sys_yield>
  80005e:	a1 04 20 80 00       	mov    0x802004,%eax
  800063:	8b 50 5c             	mov    0x5c(%eax),%edx
  800066:	8b 40 48             	mov    0x48(%eax),%eax
  800069:	52                   	push   %edx
  80006a:	53                   	push   %ebx
  80006b:	50                   	push   %eax
  80006c:	68 48 0f 80 00       	push   $0x800f48
  800071:	e8 1e 01 00 00       	call   800194 <cprintf>
  800076:	83 c3 01             	add    $0x1,%ebx
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	83 fb 05             	cmp    $0x5,%ebx
  80007f:	75 d8                	jne    800059 <umain+0x26>
  800081:	a1 04 20 80 00       	mov    0x802004,%eax
  800086:	8b 50 5c             	mov    0x5c(%eax),%edx
  800089:	8b 40 48             	mov    0x48(%eax),%eax
  80008c:	83 ec 04             	sub    $0x4,%esp
  80008f:	52                   	push   %edx
  800090:	50                   	push   %eax
  800091:	68 78 0f 80 00       	push   $0x800f78
  800096:	e8 f9 00 00 00       	call   800194 <cprintf>
  80009b:	83 c4 10             	add    $0x10,%esp
  80009e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000a1:	c9                   	leave
  8000a2:	c3                   	ret

008000a3 <libmain>:
  8000a3:	55                   	push   %ebp
  8000a4:	89 e5                	mov    %esp,%ebp
  8000a6:	56                   	push   %esi
  8000a7:	53                   	push   %ebx
  8000a8:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000ab:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000ae:	e8 0f 0a 00 00       	call   800ac2 <sys_getenvid>
  8000b3:	85 c0                	test   %eax,%eax
  8000b5:	78 12                	js     8000c9 <libmain+0x26>
  8000b7:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000bc:	c1 e0 07             	shl    $0x7,%eax
  8000bf:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000c4:	a3 04 20 80 00       	mov    %eax,0x802004
  8000c9:	85 db                	test   %ebx,%ebx
  8000cb:	7e 07                	jle    8000d4 <libmain+0x31>
  8000cd:	8b 06                	mov    (%esi),%eax
  8000cf:	a3 00 20 80 00       	mov    %eax,0x802000
  8000d4:	83 ec 08             	sub    $0x8,%esp
  8000d7:	56                   	push   %esi
  8000d8:	53                   	push   %ebx
  8000d9:	e8 55 ff ff ff       	call   800033 <umain>
  8000de:	e8 0a 00 00 00       	call   8000ed <exit>
  8000e3:	83 c4 10             	add    $0x10,%esp
  8000e6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000e9:	5b                   	pop    %ebx
  8000ea:	5e                   	pop    %esi
  8000eb:	5d                   	pop    %ebp
  8000ec:	c3                   	ret

008000ed <exit>:
  8000ed:	55                   	push   %ebp
  8000ee:	89 e5                	mov    %esp,%ebp
  8000f0:	83 ec 14             	sub    $0x14,%esp
  8000f3:	6a 00                	push   $0x0
  8000f5:	e8 a6 09 00 00       	call   800aa0 <sys_env_destroy>
  8000fa:	83 c4 10             	add    $0x10,%esp
  8000fd:	c9                   	leave
  8000fe:	c3                   	ret

008000ff <putch>:
  8000ff:	55                   	push   %ebp
  800100:	89 e5                	mov    %esp,%ebp
  800102:	53                   	push   %ebx
  800103:	83 ec 04             	sub    $0x4,%esp
  800106:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800109:	8b 13                	mov    (%ebx),%edx
  80010b:	8d 42 01             	lea    0x1(%edx),%eax
  80010e:	89 03                	mov    %eax,(%ebx)
  800110:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800113:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800117:	3d ff 00 00 00       	cmp    $0xff,%eax
  80011c:	74 09                	je     800127 <putch+0x28>
  80011e:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800122:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800125:	c9                   	leave
  800126:	c3                   	ret
  800127:	83 ec 08             	sub    $0x8,%esp
  80012a:	68 ff 00 00 00       	push   $0xff
  80012f:	8d 43 08             	lea    0x8(%ebx),%eax
  800132:	50                   	push   %eax
  800133:	e8 1e 09 00 00       	call   800a56 <sys_cputs>
  800138:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80013e:	83 c4 10             	add    $0x10,%esp
  800141:	eb db                	jmp    80011e <putch+0x1f>

00800143 <vcprintf>:
  800143:	55                   	push   %ebp
  800144:	89 e5                	mov    %esp,%ebp
  800146:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80014c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800153:	00 00 00 
  800156:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80015d:	00 00 00 
  800160:	ff 75 0c             	push   0xc(%ebp)
  800163:	ff 75 08             	push   0x8(%ebp)
  800166:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	68 ff 00 80 00       	push   $0x8000ff
  800172:	e8 74 01 00 00       	call   8002eb <vprintfmt>
  800177:	83 c4 08             	add    $0x8,%esp
  80017a:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800180:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800186:	50                   	push   %eax
  800187:	e8 ca 08 00 00       	call   800a56 <sys_cputs>
  80018c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800192:	c9                   	leave
  800193:	c3                   	ret

00800194 <cprintf>:
  800194:	55                   	push   %ebp
  800195:	89 e5                	mov    %esp,%ebp
  800197:	83 ec 10             	sub    $0x10,%esp
  80019a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80019d:	50                   	push   %eax
  80019e:	ff 75 08             	push   0x8(%ebp)
  8001a1:	e8 9d ff ff ff       	call   800143 <vcprintf>
  8001a6:	c9                   	leave
  8001a7:	c3                   	ret

008001a8 <printnum>:
  8001a8:	55                   	push   %ebp
  8001a9:	89 e5                	mov    %esp,%ebp
  8001ab:	57                   	push   %edi
  8001ac:	56                   	push   %esi
  8001ad:	53                   	push   %ebx
  8001ae:	83 ec 1c             	sub    $0x1c,%esp
  8001b1:	89 c7                	mov    %eax,%edi
  8001b3:	89 d6                	mov    %edx,%esi
  8001b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8001b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001bb:	89 d1                	mov    %edx,%ecx
  8001bd:	89 c2                	mov    %eax,%edx
  8001bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001c2:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8001c8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001ce:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001d5:	39 c2                	cmp    %eax,%edx
  8001d7:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8001da:	72 3e                	jb     80021a <printnum+0x72>
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	ff 75 18             	push   0x18(%ebp)
  8001e2:	83 eb 01             	sub    $0x1,%ebx
  8001e5:	53                   	push   %ebx
  8001e6:	50                   	push   %eax
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	ff 75 e4             	push   -0x1c(%ebp)
  8001ed:	ff 75 e0             	push   -0x20(%ebp)
  8001f0:	ff 75 dc             	push   -0x24(%ebp)
  8001f3:	ff 75 d8             	push   -0x28(%ebp)
  8001f6:	e8 a5 0a 00 00       	call   800ca0 <__udivdi3>
  8001fb:	83 c4 18             	add    $0x18,%esp
  8001fe:	52                   	push   %edx
  8001ff:	50                   	push   %eax
  800200:	89 f2                	mov    %esi,%edx
  800202:	89 f8                	mov    %edi,%eax
  800204:	e8 9f ff ff ff       	call   8001a8 <printnum>
  800209:	83 c4 20             	add    $0x20,%esp
  80020c:	eb 13                	jmp    800221 <printnum+0x79>
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	56                   	push   %esi
  800212:	ff 75 18             	push   0x18(%ebp)
  800215:	ff d7                	call   *%edi
  800217:	83 c4 10             	add    $0x10,%esp
  80021a:	83 eb 01             	sub    $0x1,%ebx
  80021d:	85 db                	test   %ebx,%ebx
  80021f:	7f ed                	jg     80020e <printnum+0x66>
  800221:	83 ec 08             	sub    $0x8,%esp
  800224:	56                   	push   %esi
  800225:	83 ec 04             	sub    $0x4,%esp
  800228:	ff 75 e4             	push   -0x1c(%ebp)
  80022b:	ff 75 e0             	push   -0x20(%ebp)
  80022e:	ff 75 dc             	push   -0x24(%ebp)
  800231:	ff 75 d8             	push   -0x28(%ebp)
  800234:	e8 97 0b 00 00       	call   800dd0 <__umoddi3>
  800239:	83 c4 14             	add    $0x14,%esp
  80023c:	0f be 80 cd 0f 80 00 	movsbl 0x800fcd(%eax),%eax
  800243:	50                   	push   %eax
  800244:	ff d7                	call   *%edi
  800246:	83 c4 10             	add    $0x10,%esp
  800249:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80024c:	5b                   	pop    %ebx
  80024d:	5e                   	pop    %esi
  80024e:	5f                   	pop    %edi
  80024f:	5d                   	pop    %ebp
  800250:	c3                   	ret

00800251 <getuint>:
  800251:	83 fa 01             	cmp    $0x1,%edx
  800254:	7f 13                	jg     800269 <getuint+0x18>
  800256:	85 d2                	test   %edx,%edx
  800258:	74 1c                	je     800276 <getuint+0x25>
  80025a:	8b 10                	mov    (%eax),%edx
  80025c:	8d 4a 04             	lea    0x4(%edx),%ecx
  80025f:	89 08                	mov    %ecx,(%eax)
  800261:	8b 02                	mov    (%edx),%eax
  800263:	ba 00 00 00 00       	mov    $0x0,%edx
  800268:	c3                   	ret
  800269:	8b 10                	mov    (%eax),%edx
  80026b:	8d 4a 08             	lea    0x8(%edx),%ecx
  80026e:	89 08                	mov    %ecx,(%eax)
  800270:	8b 02                	mov    (%edx),%eax
  800272:	8b 52 04             	mov    0x4(%edx),%edx
  800275:	c3                   	ret
  800276:	8b 10                	mov    (%eax),%edx
  800278:	8d 4a 04             	lea    0x4(%edx),%ecx
  80027b:	89 08                	mov    %ecx,(%eax)
  80027d:	8b 02                	mov    (%edx),%eax
  80027f:	ba 00 00 00 00       	mov    $0x0,%edx
  800284:	c3                   	ret

00800285 <getint>:
  800285:	83 fa 01             	cmp    $0x1,%edx
  800288:	7f 0f                	jg     800299 <getint+0x14>
  80028a:	85 d2                	test   %edx,%edx
  80028c:	74 18                	je     8002a6 <getint+0x21>
  80028e:	8b 10                	mov    (%eax),%edx
  800290:	8d 4a 04             	lea    0x4(%edx),%ecx
  800293:	89 08                	mov    %ecx,(%eax)
  800295:	8b 02                	mov    (%edx),%eax
  800297:	99                   	cltd
  800298:	c3                   	ret
  800299:	8b 10                	mov    (%eax),%edx
  80029b:	8d 4a 08             	lea    0x8(%edx),%ecx
  80029e:	89 08                	mov    %ecx,(%eax)
  8002a0:	8b 02                	mov    (%edx),%eax
  8002a2:	8b 52 04             	mov    0x4(%edx),%edx
  8002a5:	c3                   	ret
  8002a6:	8b 10                	mov    (%eax),%edx
  8002a8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002ab:	89 08                	mov    %ecx,(%eax)
  8002ad:	8b 02                	mov    (%edx),%eax
  8002af:	99                   	cltd
  8002b0:	c3                   	ret

008002b1 <sprintputch>:
  8002b1:	55                   	push   %ebp
  8002b2:	89 e5                	mov    %esp,%ebp
  8002b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002b7:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002bb:	8b 10                	mov    (%eax),%edx
  8002bd:	3b 50 04             	cmp    0x4(%eax),%edx
  8002c0:	73 0a                	jae    8002cc <sprintputch+0x1b>
  8002c2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002c5:	89 08                	mov    %ecx,(%eax)
  8002c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ca:	88 02                	mov    %al,(%edx)
  8002cc:	5d                   	pop    %ebp
  8002cd:	c3                   	ret

008002ce <printfmt>:
  8002ce:	55                   	push   %ebp
  8002cf:	89 e5                	mov    %esp,%ebp
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	8d 45 14             	lea    0x14(%ebp),%eax
  8002d7:	50                   	push   %eax
  8002d8:	ff 75 10             	push   0x10(%ebp)
  8002db:	ff 75 0c             	push   0xc(%ebp)
  8002de:	ff 75 08             	push   0x8(%ebp)
  8002e1:	e8 05 00 00 00       	call   8002eb <vprintfmt>
  8002e6:	83 c4 10             	add    $0x10,%esp
  8002e9:	c9                   	leave
  8002ea:	c3                   	ret

008002eb <vprintfmt>:
  8002eb:	55                   	push   %ebp
  8002ec:	89 e5                	mov    %esp,%ebp
  8002ee:	57                   	push   %edi
  8002ef:	56                   	push   %esi
  8002f0:	53                   	push   %ebx
  8002f1:	83 ec 2c             	sub    $0x2c,%esp
  8002f4:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002f7:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002fa:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002fd:	eb 0a                	jmp    800309 <vprintfmt+0x1e>
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	56                   	push   %esi
  800303:	50                   	push   %eax
  800304:	ff d3                	call   *%ebx
  800306:	83 c4 10             	add    $0x10,%esp
  800309:	83 c7 01             	add    $0x1,%edi
  80030c:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800310:	83 f8 25             	cmp    $0x25,%eax
  800313:	74 0c                	je     800321 <vprintfmt+0x36>
  800315:	85 c0                	test   %eax,%eax
  800317:	75 e6                	jne    8002ff <vprintfmt+0x14>
  800319:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80031c:	5b                   	pop    %ebx
  80031d:	5e                   	pop    %esi
  80031e:	5f                   	pop    %edi
  80031f:	5d                   	pop    %ebp
  800320:	c3                   	ret
  800321:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800325:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80032c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800333:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80033a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80033f:	8d 47 01             	lea    0x1(%edi),%eax
  800342:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800345:	0f b6 17             	movzbl (%edi),%edx
  800348:	8d 42 dd             	lea    -0x23(%edx),%eax
  80034b:	3c 55                	cmp    $0x55,%al
  80034d:	0f 87 c3 02 00 00    	ja     800616 <vprintfmt+0x32b>
  800353:	0f b6 c0             	movzbl %al,%eax
  800356:	ff 24 85 c0 10 80 00 	jmp    *0x8010c0(,%eax,4)
  80035d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800360:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800364:	eb d9                	jmp    80033f <vprintfmt+0x54>
  800366:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800369:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80036d:	eb d0                	jmp    80033f <vprintfmt+0x54>
  80036f:	0f b6 d2             	movzbl %dl,%edx
  800372:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800375:	b8 00 00 00 00       	mov    $0x0,%eax
  80037a:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80037d:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800380:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800384:	0f be 17             	movsbl (%edi),%edx
  800387:	8d 4a d0             	lea    -0x30(%edx),%ecx
  80038a:	83 f9 09             	cmp    $0x9,%ecx
  80038d:	77 52                	ja     8003e1 <vprintfmt+0xf6>
  80038f:	83 c7 01             	add    $0x1,%edi
  800392:	eb e9                	jmp    80037d <vprintfmt+0x92>
  800394:	8b 45 14             	mov    0x14(%ebp),%eax
  800397:	8d 50 04             	lea    0x4(%eax),%edx
  80039a:	89 55 14             	mov    %edx,0x14(%ebp)
  80039d:	8b 00                	mov    (%eax),%eax
  80039f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003a2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003a9:	79 94                	jns    80033f <vprintfmt+0x54>
  8003ab:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003ae:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003b1:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003b8:	eb 85                	jmp    80033f <vprintfmt+0x54>
  8003ba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003bd:	85 d2                	test   %edx,%edx
  8003bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8003c4:	0f 49 c2             	cmovns %edx,%eax
  8003c7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003ca:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003cd:	e9 6d ff ff ff       	jmp    80033f <vprintfmt+0x54>
  8003d2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003d5:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8003dc:	e9 5e ff ff ff       	jmp    80033f <vprintfmt+0x54>
  8003e1:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8003e4:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003e7:	eb bc                	jmp    8003a5 <vprintfmt+0xba>
  8003e9:	83 c1 01             	add    $0x1,%ecx
  8003ec:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003ef:	e9 4b ff ff ff       	jmp    80033f <vprintfmt+0x54>
  8003f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8003f7:	8d 50 04             	lea    0x4(%eax),%edx
  8003fa:	89 55 14             	mov    %edx,0x14(%ebp)
  8003fd:	83 ec 08             	sub    $0x8,%esp
  800400:	56                   	push   %esi
  800401:	ff 30                	push   (%eax)
  800403:	ff d3                	call   *%ebx
  800405:	83 c4 10             	add    $0x10,%esp
  800408:	e9 a0 01 00 00       	jmp    8005ad <vprintfmt+0x2c2>
  80040d:	8b 45 14             	mov    0x14(%ebp),%eax
  800410:	8d 50 04             	lea    0x4(%eax),%edx
  800413:	89 55 14             	mov    %edx,0x14(%ebp)
  800416:	8b 10                	mov    (%eax),%edx
  800418:	89 d0                	mov    %edx,%eax
  80041a:	f7 d8                	neg    %eax
  80041c:	0f 48 c2             	cmovs  %edx,%eax
  80041f:	83 f8 08             	cmp    $0x8,%eax
  800422:	7f 20                	jg     800444 <vprintfmt+0x159>
  800424:	8b 14 85 20 12 80 00 	mov    0x801220(,%eax,4),%edx
  80042b:	85 d2                	test   %edx,%edx
  80042d:	74 15                	je     800444 <vprintfmt+0x159>
  80042f:	52                   	push   %edx
  800430:	68 ee 0f 80 00       	push   $0x800fee
  800435:	56                   	push   %esi
  800436:	53                   	push   %ebx
  800437:	e8 92 fe ff ff       	call   8002ce <printfmt>
  80043c:	83 c4 10             	add    $0x10,%esp
  80043f:	e9 69 01 00 00       	jmp    8005ad <vprintfmt+0x2c2>
  800444:	50                   	push   %eax
  800445:	68 e5 0f 80 00       	push   $0x800fe5
  80044a:	56                   	push   %esi
  80044b:	53                   	push   %ebx
  80044c:	e8 7d fe ff ff       	call   8002ce <printfmt>
  800451:	83 c4 10             	add    $0x10,%esp
  800454:	e9 54 01 00 00       	jmp    8005ad <vprintfmt+0x2c2>
  800459:	8b 45 14             	mov    0x14(%ebp),%eax
  80045c:	8d 50 04             	lea    0x4(%eax),%edx
  80045f:	89 55 14             	mov    %edx,0x14(%ebp)
  800462:	8b 08                	mov    (%eax),%ecx
  800464:	85 c9                	test   %ecx,%ecx
  800466:	b8 de 0f 80 00       	mov    $0x800fde,%eax
  80046b:	0f 45 c1             	cmovne %ecx,%eax
  80046e:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800471:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800475:	7e 06                	jle    80047d <vprintfmt+0x192>
  800477:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  80047b:	75 0b                	jne    800488 <vprintfmt+0x19d>
  80047d:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800480:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800483:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800486:	eb 5c                	jmp    8004e4 <vprintfmt+0x1f9>
  800488:	83 ec 08             	sub    $0x8,%esp
  80048b:	ff 75 d0             	push   -0x30(%ebp)
  80048e:	ff 75 cc             	push   -0x34(%ebp)
  800491:	e8 20 02 00 00       	call   8006b6 <strnlen>
  800496:	89 c2                	mov    %eax,%edx
  800498:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80049b:	29 d0                	sub    %edx,%eax
  80049d:	83 c4 10             	add    $0x10,%esp
  8004a0:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004a4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004a7:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004aa:	89 c3                	mov    %eax,%ebx
  8004ac:	eb 0e                	jmp    8004bc <vprintfmt+0x1d1>
  8004ae:	83 ec 08             	sub    $0x8,%esp
  8004b1:	56                   	push   %esi
  8004b2:	57                   	push   %edi
  8004b3:	ff 55 08             	call   *0x8(%ebp)
  8004b6:	83 eb 01             	sub    $0x1,%ebx
  8004b9:	83 c4 10             	add    $0x10,%esp
  8004bc:	85 db                	test   %ebx,%ebx
  8004be:	7f ee                	jg     8004ae <vprintfmt+0x1c3>
  8004c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004c3:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004c6:	85 c0                	test   %eax,%eax
  8004c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004cd:	0f 49 d0             	cmovns %eax,%edx
  8004d0:	29 d0                	sub    %edx,%eax
  8004d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004d5:	eb a6                	jmp    80047d <vprintfmt+0x192>
  8004d7:	83 ec 08             	sub    $0x8,%esp
  8004da:	56                   	push   %esi
  8004db:	52                   	push   %edx
  8004dc:	ff 55 08             	call   *0x8(%ebp)
  8004df:	83 c4 10             	add    $0x10,%esp
  8004e2:	89 d9                	mov    %ebx,%ecx
  8004e4:	8d 59 01             	lea    0x1(%ecx),%ebx
  8004e7:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8004eb:	0f be d0             	movsbl %al,%edx
  8004ee:	85 d2                	test   %edx,%edx
  8004f0:	74 28                	je     80051a <vprintfmt+0x22f>
  8004f2:	85 ff                	test   %edi,%edi
  8004f4:	78 05                	js     8004fb <vprintfmt+0x210>
  8004f6:	83 ef 01             	sub    $0x1,%edi
  8004f9:	78 2e                	js     800529 <vprintfmt+0x23e>
  8004fb:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004ff:	74 d6                	je     8004d7 <vprintfmt+0x1ec>
  800501:	0f be c0             	movsbl %al,%eax
  800504:	83 e8 20             	sub    $0x20,%eax
  800507:	83 f8 5e             	cmp    $0x5e,%eax
  80050a:	76 cb                	jbe    8004d7 <vprintfmt+0x1ec>
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	56                   	push   %esi
  800510:	6a 3f                	push   $0x3f
  800512:	ff 55 08             	call   *0x8(%ebp)
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	eb c8                	jmp    8004e2 <vprintfmt+0x1f7>
  80051a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80051d:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800520:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800523:	01 c7                	add    %eax,%edi
  800525:	29 cf                	sub    %ecx,%edi
  800527:	eb 13                	jmp    80053c <vprintfmt+0x251>
  800529:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80052c:	eb ef                	jmp    80051d <vprintfmt+0x232>
  80052e:	83 ec 08             	sub    $0x8,%esp
  800531:	56                   	push   %esi
  800532:	6a 20                	push   $0x20
  800534:	ff d3                	call   *%ebx
  800536:	83 ef 01             	sub    $0x1,%edi
  800539:	83 c4 10             	add    $0x10,%esp
  80053c:	85 ff                	test   %edi,%edi
  80053e:	7f ee                	jg     80052e <vprintfmt+0x243>
  800540:	eb 6b                	jmp    8005ad <vprintfmt+0x2c2>
  800542:	89 ca                	mov    %ecx,%edx
  800544:	8d 45 14             	lea    0x14(%ebp),%eax
  800547:	e8 39 fd ff ff       	call   800285 <getint>
  80054c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80054f:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800552:	85 d2                	test   %edx,%edx
  800554:	78 0b                	js     800561 <vprintfmt+0x276>
  800556:	89 d1                	mov    %edx,%ecx
  800558:	89 c2                	mov    %eax,%edx
  80055a:	bf 0a 00 00 00       	mov    $0xa,%edi
  80055f:	eb 32                	jmp    800593 <vprintfmt+0x2a8>
  800561:	83 ec 08             	sub    $0x8,%esp
  800564:	56                   	push   %esi
  800565:	6a 2d                	push   $0x2d
  800567:	ff d3                	call   *%ebx
  800569:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80056c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80056f:	f7 da                	neg    %edx
  800571:	83 d1 00             	adc    $0x0,%ecx
  800574:	f7 d9                	neg    %ecx
  800576:	83 c4 10             	add    $0x10,%esp
  800579:	bf 0a 00 00 00       	mov    $0xa,%edi
  80057e:	eb 13                	jmp    800593 <vprintfmt+0x2a8>
  800580:	89 ca                	mov    %ecx,%edx
  800582:	8d 45 14             	lea    0x14(%ebp),%eax
  800585:	e8 c7 fc ff ff       	call   800251 <getuint>
  80058a:	89 d1                	mov    %edx,%ecx
  80058c:	89 c2                	mov    %eax,%edx
  80058e:	bf 0a 00 00 00       	mov    $0xa,%edi
  800593:	83 ec 0c             	sub    $0xc,%esp
  800596:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  80059a:	50                   	push   %eax
  80059b:	ff 75 e0             	push   -0x20(%ebp)
  80059e:	57                   	push   %edi
  80059f:	51                   	push   %ecx
  8005a0:	52                   	push   %edx
  8005a1:	89 f2                	mov    %esi,%edx
  8005a3:	89 d8                	mov    %ebx,%eax
  8005a5:	e8 fe fb ff ff       	call   8001a8 <printnum>
  8005aa:	83 c4 20             	add    $0x20,%esp
  8005ad:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005b0:	e9 54 fd ff ff       	jmp    800309 <vprintfmt+0x1e>
  8005b5:	89 ca                	mov    %ecx,%edx
  8005b7:	8d 45 14             	lea    0x14(%ebp),%eax
  8005ba:	e8 92 fc ff ff       	call   800251 <getuint>
  8005bf:	89 d1                	mov    %edx,%ecx
  8005c1:	89 c2                	mov    %eax,%edx
  8005c3:	bf 08 00 00 00       	mov    $0x8,%edi
  8005c8:	eb c9                	jmp    800593 <vprintfmt+0x2a8>
  8005ca:	83 ec 08             	sub    $0x8,%esp
  8005cd:	56                   	push   %esi
  8005ce:	6a 30                	push   $0x30
  8005d0:	ff d3                	call   *%ebx
  8005d2:	83 c4 08             	add    $0x8,%esp
  8005d5:	56                   	push   %esi
  8005d6:	6a 78                	push   $0x78
  8005d8:	ff d3                	call   *%ebx
  8005da:	8b 45 14             	mov    0x14(%ebp),%eax
  8005dd:	8d 50 04             	lea    0x4(%eax),%edx
  8005e0:	89 55 14             	mov    %edx,0x14(%ebp)
  8005e3:	8b 10                	mov    (%eax),%edx
  8005e5:	b9 00 00 00 00       	mov    $0x0,%ecx
  8005ea:	83 c4 10             	add    $0x10,%esp
  8005ed:	bf 10 00 00 00       	mov    $0x10,%edi
  8005f2:	eb 9f                	jmp    800593 <vprintfmt+0x2a8>
  8005f4:	89 ca                	mov    %ecx,%edx
  8005f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8005f9:	e8 53 fc ff ff       	call   800251 <getuint>
  8005fe:	89 d1                	mov    %edx,%ecx
  800600:	89 c2                	mov    %eax,%edx
  800602:	bf 10 00 00 00       	mov    $0x10,%edi
  800607:	eb 8a                	jmp    800593 <vprintfmt+0x2a8>
  800609:	83 ec 08             	sub    $0x8,%esp
  80060c:	56                   	push   %esi
  80060d:	6a 25                	push   $0x25
  80060f:	ff d3                	call   *%ebx
  800611:	83 c4 10             	add    $0x10,%esp
  800614:	eb 97                	jmp    8005ad <vprintfmt+0x2c2>
  800616:	83 ec 08             	sub    $0x8,%esp
  800619:	56                   	push   %esi
  80061a:	6a 25                	push   $0x25
  80061c:	ff d3                	call   *%ebx
  80061e:	83 c4 10             	add    $0x10,%esp
  800621:	89 f8                	mov    %edi,%eax
  800623:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800627:	74 05                	je     80062e <vprintfmt+0x343>
  800629:	83 e8 01             	sub    $0x1,%eax
  80062c:	eb f5                	jmp    800623 <vprintfmt+0x338>
  80062e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800631:	e9 77 ff ff ff       	jmp    8005ad <vprintfmt+0x2c2>

00800636 <vsnprintf>:
  800636:	55                   	push   %ebp
  800637:	89 e5                	mov    %esp,%ebp
  800639:	83 ec 18             	sub    $0x18,%esp
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800642:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800645:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800649:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80064c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800653:	85 c0                	test   %eax,%eax
  800655:	74 26                	je     80067d <vsnprintf+0x47>
  800657:	85 d2                	test   %edx,%edx
  800659:	7e 22                	jle    80067d <vsnprintf+0x47>
  80065b:	ff 75 14             	push   0x14(%ebp)
  80065e:	ff 75 10             	push   0x10(%ebp)
  800661:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800664:	50                   	push   %eax
  800665:	68 b1 02 80 00       	push   $0x8002b1
  80066a:	e8 7c fc ff ff       	call   8002eb <vprintfmt>
  80066f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800672:	c6 00 00             	movb   $0x0,(%eax)
  800675:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800678:	83 c4 10             	add    $0x10,%esp
  80067b:	c9                   	leave
  80067c:	c3                   	ret
  80067d:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800682:	eb f7                	jmp    80067b <vsnprintf+0x45>

00800684 <snprintf>:
  800684:	55                   	push   %ebp
  800685:	89 e5                	mov    %esp,%ebp
  800687:	83 ec 08             	sub    $0x8,%esp
  80068a:	8d 45 14             	lea    0x14(%ebp),%eax
  80068d:	50                   	push   %eax
  80068e:	ff 75 10             	push   0x10(%ebp)
  800691:	ff 75 0c             	push   0xc(%ebp)
  800694:	ff 75 08             	push   0x8(%ebp)
  800697:	e8 9a ff ff ff       	call   800636 <vsnprintf>
  80069c:	c9                   	leave
  80069d:	c3                   	ret

0080069e <strlen>:
  80069e:	55                   	push   %ebp
  80069f:	89 e5                	mov    %esp,%ebp
  8006a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8006a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8006a9:	eb 03                	jmp    8006ae <strlen+0x10>
  8006ab:	83 c0 01             	add    $0x1,%eax
  8006ae:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006b2:	75 f7                	jne    8006ab <strlen+0xd>
  8006b4:	5d                   	pop    %ebp
  8006b5:	c3                   	ret

008006b6 <strnlen>:
  8006b6:	55                   	push   %ebp
  8006b7:	89 e5                	mov    %esp,%ebp
  8006b9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8006c4:	eb 03                	jmp    8006c9 <strnlen+0x13>
  8006c6:	83 c0 01             	add    $0x1,%eax
  8006c9:	39 d0                	cmp    %edx,%eax
  8006cb:	74 08                	je     8006d5 <strnlen+0x1f>
  8006cd:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006d1:	75 f3                	jne    8006c6 <strnlen+0x10>
  8006d3:	89 c2                	mov    %eax,%edx
  8006d5:	89 d0                	mov    %edx,%eax
  8006d7:	5d                   	pop    %ebp
  8006d8:	c3                   	ret

008006d9 <strcpy>:
  8006d9:	55                   	push   %ebp
  8006da:	89 e5                	mov    %esp,%ebp
  8006dc:	53                   	push   %ebx
  8006dd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006e0:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8006e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8006e8:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8006ec:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8006ef:	83 c0 01             	add    $0x1,%eax
  8006f2:	84 d2                	test   %dl,%dl
  8006f4:	75 f2                	jne    8006e8 <strcpy+0xf>
  8006f6:	89 c8                	mov    %ecx,%eax
  8006f8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006fb:	c9                   	leave
  8006fc:	c3                   	ret

008006fd <strcat>:
  8006fd:	55                   	push   %ebp
  8006fe:	89 e5                	mov    %esp,%ebp
  800700:	53                   	push   %ebx
  800701:	83 ec 10             	sub    $0x10,%esp
  800704:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800707:	53                   	push   %ebx
  800708:	e8 91 ff ff ff       	call   80069e <strlen>
  80070d:	83 c4 08             	add    $0x8,%esp
  800710:	ff 75 0c             	push   0xc(%ebp)
  800713:	01 d8                	add    %ebx,%eax
  800715:	50                   	push   %eax
  800716:	e8 be ff ff ff       	call   8006d9 <strcpy>
  80071b:	89 d8                	mov    %ebx,%eax
  80071d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800720:	c9                   	leave
  800721:	c3                   	ret

00800722 <strncpy>:
  800722:	55                   	push   %ebp
  800723:	89 e5                	mov    %esp,%ebp
  800725:	56                   	push   %esi
  800726:	53                   	push   %ebx
  800727:	8b 75 08             	mov    0x8(%ebp),%esi
  80072a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80072d:	89 f3                	mov    %esi,%ebx
  80072f:	03 5d 10             	add    0x10(%ebp),%ebx
  800732:	89 f0                	mov    %esi,%eax
  800734:	eb 0f                	jmp    800745 <strncpy+0x23>
  800736:	83 c0 01             	add    $0x1,%eax
  800739:	0f b6 0a             	movzbl (%edx),%ecx
  80073c:	88 48 ff             	mov    %cl,-0x1(%eax)
  80073f:	80 f9 01             	cmp    $0x1,%cl
  800742:	83 da ff             	sbb    $0xffffffff,%edx
  800745:	39 d8                	cmp    %ebx,%eax
  800747:	75 ed                	jne    800736 <strncpy+0x14>
  800749:	89 f0                	mov    %esi,%eax
  80074b:	5b                   	pop    %ebx
  80074c:	5e                   	pop    %esi
  80074d:	5d                   	pop    %ebp
  80074e:	c3                   	ret

0080074f <strlcpy>:
  80074f:	55                   	push   %ebp
  800750:	89 e5                	mov    %esp,%ebp
  800752:	56                   	push   %esi
  800753:	53                   	push   %ebx
  800754:	8b 75 08             	mov    0x8(%ebp),%esi
  800757:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80075a:	8b 55 10             	mov    0x10(%ebp),%edx
  80075d:	89 f0                	mov    %esi,%eax
  80075f:	85 d2                	test   %edx,%edx
  800761:	74 21                	je     800784 <strlcpy+0x35>
  800763:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800767:	89 f2                	mov    %esi,%edx
  800769:	eb 09                	jmp    800774 <strlcpy+0x25>
  80076b:	83 c1 01             	add    $0x1,%ecx
  80076e:	83 c2 01             	add    $0x1,%edx
  800771:	88 5a ff             	mov    %bl,-0x1(%edx)
  800774:	39 c2                	cmp    %eax,%edx
  800776:	74 09                	je     800781 <strlcpy+0x32>
  800778:	0f b6 19             	movzbl (%ecx),%ebx
  80077b:	84 db                	test   %bl,%bl
  80077d:	75 ec                	jne    80076b <strlcpy+0x1c>
  80077f:	89 d0                	mov    %edx,%eax
  800781:	c6 00 00             	movb   $0x0,(%eax)
  800784:	29 f0                	sub    %esi,%eax
  800786:	5b                   	pop    %ebx
  800787:	5e                   	pop    %esi
  800788:	5d                   	pop    %ebp
  800789:	c3                   	ret

0080078a <strcmp>:
  80078a:	55                   	push   %ebp
  80078b:	89 e5                	mov    %esp,%ebp
  80078d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800790:	8b 55 0c             	mov    0xc(%ebp),%edx
  800793:	eb 06                	jmp    80079b <strcmp+0x11>
  800795:	83 c1 01             	add    $0x1,%ecx
  800798:	83 c2 01             	add    $0x1,%edx
  80079b:	0f b6 01             	movzbl (%ecx),%eax
  80079e:	84 c0                	test   %al,%al
  8007a0:	74 04                	je     8007a6 <strcmp+0x1c>
  8007a2:	3a 02                	cmp    (%edx),%al
  8007a4:	74 ef                	je     800795 <strcmp+0xb>
  8007a6:	0f b6 c0             	movzbl %al,%eax
  8007a9:	0f b6 12             	movzbl (%edx),%edx
  8007ac:	29 d0                	sub    %edx,%eax
  8007ae:	5d                   	pop    %ebp
  8007af:	c3                   	ret

008007b0 <strncmp>:
  8007b0:	55                   	push   %ebp
  8007b1:	89 e5                	mov    %esp,%ebp
  8007b3:	53                   	push   %ebx
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007ba:	8b 55 10             	mov    0x10(%ebp),%edx
  8007bd:	eb 09                	jmp    8007c8 <strncmp+0x18>
  8007bf:	83 ea 01             	sub    $0x1,%edx
  8007c2:	83 c0 01             	add    $0x1,%eax
  8007c5:	83 c1 01             	add    $0x1,%ecx
  8007c8:	85 d2                	test   %edx,%edx
  8007ca:	74 18                	je     8007e4 <strncmp+0x34>
  8007cc:	0f b6 18             	movzbl (%eax),%ebx
  8007cf:	84 db                	test   %bl,%bl
  8007d1:	74 04                	je     8007d7 <strncmp+0x27>
  8007d3:	3a 19                	cmp    (%ecx),%bl
  8007d5:	74 e8                	je     8007bf <strncmp+0xf>
  8007d7:	0f b6 00             	movzbl (%eax),%eax
  8007da:	0f b6 11             	movzbl (%ecx),%edx
  8007dd:	29 d0                	sub    %edx,%eax
  8007df:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e2:	c9                   	leave
  8007e3:	c3                   	ret
  8007e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8007e9:	eb f4                	jmp    8007df <strncmp+0x2f>

008007eb <strchr>:
  8007eb:	55                   	push   %ebp
  8007ec:	89 e5                	mov    %esp,%ebp
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007f5:	eb 03                	jmp    8007fa <strchr+0xf>
  8007f7:	83 c0 01             	add    $0x1,%eax
  8007fa:	0f b6 10             	movzbl (%eax),%edx
  8007fd:	84 d2                	test   %dl,%dl
  8007ff:	74 06                	je     800807 <strchr+0x1c>
  800801:	38 ca                	cmp    %cl,%dl
  800803:	75 f2                	jne    8007f7 <strchr+0xc>
  800805:	eb 05                	jmp    80080c <strchr+0x21>
  800807:	b8 00 00 00 00       	mov    $0x0,%eax
  80080c:	5d                   	pop    %ebp
  80080d:	c3                   	ret

0080080e <strfind>:
  80080e:	55                   	push   %ebp
  80080f:	89 e5                	mov    %esp,%ebp
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800818:	0f b6 10             	movzbl (%eax),%edx
  80081b:	38 ca                	cmp    %cl,%dl
  80081d:	74 09                	je     800828 <strfind+0x1a>
  80081f:	84 d2                	test   %dl,%dl
  800821:	74 05                	je     800828 <strfind+0x1a>
  800823:	83 c0 01             	add    $0x1,%eax
  800826:	eb f0                	jmp    800818 <strfind+0xa>
  800828:	5d                   	pop    %ebp
  800829:	c3                   	ret

0080082a <memset>:
  80082a:	55                   	push   %ebp
  80082b:	89 e5                	mov    %esp,%ebp
  80082d:	57                   	push   %edi
  80082e:	8b 55 08             	mov    0x8(%ebp),%edx
  800831:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800834:	85 c9                	test   %ecx,%ecx
  800836:	74 24                	je     80085c <memset+0x32>
  800838:	89 d0                	mov    %edx,%eax
  80083a:	09 c8                	or     %ecx,%eax
  80083c:	a8 03                	test   $0x3,%al
  80083e:	75 14                	jne    800854 <memset+0x2a>
  800840:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800844:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  80084a:	c1 e9 02             	shr    $0x2,%ecx
  80084d:	89 d7                	mov    %edx,%edi
  80084f:	fc                   	cld
  800850:	f3 ab                	rep stos %eax,%es:(%edi)
  800852:	eb 08                	jmp    80085c <memset+0x32>
  800854:	89 d7                	mov    %edx,%edi
  800856:	8b 45 0c             	mov    0xc(%ebp),%eax
  800859:	fc                   	cld
  80085a:	f3 aa                	rep stos %al,%es:(%edi)
  80085c:	89 d0                	mov    %edx,%eax
  80085e:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800861:	c9                   	leave
  800862:	c3                   	ret

00800863 <memmove>:
  800863:	55                   	push   %ebp
  800864:	89 e5                	mov    %esp,%ebp
  800866:	57                   	push   %edi
  800867:	56                   	push   %esi
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 75 0c             	mov    0xc(%ebp),%esi
  80086e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800871:	39 c6                	cmp    %eax,%esi
  800873:	73 32                	jae    8008a7 <memmove+0x44>
  800875:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800878:	39 d0                	cmp    %edx,%eax
  80087a:	73 2b                	jae    8008a7 <memmove+0x44>
  80087c:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80087f:	89 fe                	mov    %edi,%esi
  800881:	09 ce                	or     %ecx,%esi
  800883:	09 d6                	or     %edx,%esi
  800885:	f7 c6 03 00 00 00    	test   $0x3,%esi
  80088b:	75 0e                	jne    80089b <memmove+0x38>
  80088d:	83 ef 04             	sub    $0x4,%edi
  800890:	8d 72 fc             	lea    -0x4(%edx),%esi
  800893:	c1 e9 02             	shr    $0x2,%ecx
  800896:	fd                   	std
  800897:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800899:	eb 09                	jmp    8008a4 <memmove+0x41>
  80089b:	83 ef 01             	sub    $0x1,%edi
  80089e:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008a1:	fd                   	std
  8008a2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008a4:	fc                   	cld
  8008a5:	eb 1a                	jmp    8008c1 <memmove+0x5e>
  8008a7:	89 c2                	mov    %eax,%edx
  8008a9:	09 ca                	or     %ecx,%edx
  8008ab:	09 f2                	or     %esi,%edx
  8008ad:	f6 c2 03             	test   $0x3,%dl
  8008b0:	75 0a                	jne    8008bc <memmove+0x59>
  8008b2:	c1 e9 02             	shr    $0x2,%ecx
  8008b5:	89 c7                	mov    %eax,%edi
  8008b7:	fc                   	cld
  8008b8:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008ba:	eb 05                	jmp    8008c1 <memmove+0x5e>
  8008bc:	89 c7                	mov    %eax,%edi
  8008be:	fc                   	cld
  8008bf:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008c1:	5e                   	pop    %esi
  8008c2:	5f                   	pop    %edi
  8008c3:	5d                   	pop    %ebp
  8008c4:	c3                   	ret

008008c5 <memcpy>:
  8008c5:	55                   	push   %ebp
  8008c6:	89 e5                	mov    %esp,%ebp
  8008c8:	83 ec 0c             	sub    $0xc,%esp
  8008cb:	ff 75 10             	push   0x10(%ebp)
  8008ce:	ff 75 0c             	push   0xc(%ebp)
  8008d1:	ff 75 08             	push   0x8(%ebp)
  8008d4:	e8 8a ff ff ff       	call   800863 <memmove>
  8008d9:	c9                   	leave
  8008da:	c3                   	ret

008008db <memcmp>:
  8008db:	55                   	push   %ebp
  8008dc:	89 e5                	mov    %esp,%ebp
  8008de:	56                   	push   %esi
  8008df:	53                   	push   %ebx
  8008e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008e6:	89 c6                	mov    %eax,%esi
  8008e8:	03 75 10             	add    0x10(%ebp),%esi
  8008eb:	eb 06                	jmp    8008f3 <memcmp+0x18>
  8008ed:	83 c0 01             	add    $0x1,%eax
  8008f0:	83 c2 01             	add    $0x1,%edx
  8008f3:	39 f0                	cmp    %esi,%eax
  8008f5:	74 14                	je     80090b <memcmp+0x30>
  8008f7:	0f b6 08             	movzbl (%eax),%ecx
  8008fa:	0f b6 1a             	movzbl (%edx),%ebx
  8008fd:	38 d9                	cmp    %bl,%cl
  8008ff:	74 ec                	je     8008ed <memcmp+0x12>
  800901:	0f b6 c1             	movzbl %cl,%eax
  800904:	0f b6 db             	movzbl %bl,%ebx
  800907:	29 d8                	sub    %ebx,%eax
  800909:	eb 05                	jmp    800910 <memcmp+0x35>
  80090b:	b8 00 00 00 00       	mov    $0x0,%eax
  800910:	5b                   	pop    %ebx
  800911:	5e                   	pop    %esi
  800912:	5d                   	pop    %ebp
  800913:	c3                   	ret

00800914 <memfind>:
  800914:	55                   	push   %ebp
  800915:	89 e5                	mov    %esp,%ebp
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80091d:	89 c2                	mov    %eax,%edx
  80091f:	03 55 10             	add    0x10(%ebp),%edx
  800922:	eb 03                	jmp    800927 <memfind+0x13>
  800924:	83 c0 01             	add    $0x1,%eax
  800927:	39 d0                	cmp    %edx,%eax
  800929:	73 04                	jae    80092f <memfind+0x1b>
  80092b:	38 08                	cmp    %cl,(%eax)
  80092d:	75 f5                	jne    800924 <memfind+0x10>
  80092f:	5d                   	pop    %ebp
  800930:	c3                   	ret

00800931 <strtol>:
  800931:	55                   	push   %ebp
  800932:	89 e5                	mov    %esp,%ebp
  800934:	57                   	push   %edi
  800935:	56                   	push   %esi
  800936:	53                   	push   %ebx
  800937:	8b 55 08             	mov    0x8(%ebp),%edx
  80093a:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80093d:	eb 03                	jmp    800942 <strtol+0x11>
  80093f:	83 c2 01             	add    $0x1,%edx
  800942:	0f b6 02             	movzbl (%edx),%eax
  800945:	3c 20                	cmp    $0x20,%al
  800947:	74 f6                	je     80093f <strtol+0xe>
  800949:	3c 09                	cmp    $0x9,%al
  80094b:	74 f2                	je     80093f <strtol+0xe>
  80094d:	3c 2b                	cmp    $0x2b,%al
  80094f:	74 2a                	je     80097b <strtol+0x4a>
  800951:	bf 00 00 00 00       	mov    $0x0,%edi
  800956:	3c 2d                	cmp    $0x2d,%al
  800958:	74 2b                	je     800985 <strtol+0x54>
  80095a:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800960:	75 0f                	jne    800971 <strtol+0x40>
  800962:	80 3a 30             	cmpb   $0x30,(%edx)
  800965:	74 28                	je     80098f <strtol+0x5e>
  800967:	85 db                	test   %ebx,%ebx
  800969:	b8 0a 00 00 00       	mov    $0xa,%eax
  80096e:	0f 44 d8             	cmove  %eax,%ebx
  800971:	b9 00 00 00 00       	mov    $0x0,%ecx
  800976:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800979:	eb 46                	jmp    8009c1 <strtol+0x90>
  80097b:	83 c2 01             	add    $0x1,%edx
  80097e:	bf 00 00 00 00       	mov    $0x0,%edi
  800983:	eb d5                	jmp    80095a <strtol+0x29>
  800985:	83 c2 01             	add    $0x1,%edx
  800988:	bf 01 00 00 00       	mov    $0x1,%edi
  80098d:	eb cb                	jmp    80095a <strtol+0x29>
  80098f:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800993:	74 0e                	je     8009a3 <strtol+0x72>
  800995:	85 db                	test   %ebx,%ebx
  800997:	75 d8                	jne    800971 <strtol+0x40>
  800999:	83 c2 01             	add    $0x1,%edx
  80099c:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009a1:	eb ce                	jmp    800971 <strtol+0x40>
  8009a3:	83 c2 02             	add    $0x2,%edx
  8009a6:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009ab:	eb c4                	jmp    800971 <strtol+0x40>
  8009ad:	0f be c0             	movsbl %al,%eax
  8009b0:	83 e8 30             	sub    $0x30,%eax
  8009b3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009b6:	7d 3a                	jge    8009f2 <strtol+0xc1>
  8009b8:	83 c2 01             	add    $0x1,%edx
  8009bb:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009bf:	01 c1                	add    %eax,%ecx
  8009c1:	0f b6 02             	movzbl (%edx),%eax
  8009c4:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009c7:	89 f3                	mov    %esi,%ebx
  8009c9:	80 fb 09             	cmp    $0x9,%bl
  8009cc:	76 df                	jbe    8009ad <strtol+0x7c>
  8009ce:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009d1:	89 f3                	mov    %esi,%ebx
  8009d3:	80 fb 19             	cmp    $0x19,%bl
  8009d6:	77 08                	ja     8009e0 <strtol+0xaf>
  8009d8:	0f be c0             	movsbl %al,%eax
  8009db:	83 e8 57             	sub    $0x57,%eax
  8009de:	eb d3                	jmp    8009b3 <strtol+0x82>
  8009e0:	8d 70 bf             	lea    -0x41(%eax),%esi
  8009e3:	89 f3                	mov    %esi,%ebx
  8009e5:	80 fb 19             	cmp    $0x19,%bl
  8009e8:	77 08                	ja     8009f2 <strtol+0xc1>
  8009ea:	0f be c0             	movsbl %al,%eax
  8009ed:	83 e8 37             	sub    $0x37,%eax
  8009f0:	eb c1                	jmp    8009b3 <strtol+0x82>
  8009f2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f6:	74 05                	je     8009fd <strtol+0xcc>
  8009f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fb:	89 10                	mov    %edx,(%eax)
  8009fd:	89 c8                	mov    %ecx,%eax
  8009ff:	f7 d8                	neg    %eax
  800a01:	85 ff                	test   %edi,%edi
  800a03:	0f 45 c8             	cmovne %eax,%ecx
  800a06:	89 c8                	mov    %ecx,%eax
  800a08:	5b                   	pop    %ebx
  800a09:	5e                   	pop    %esi
  800a0a:	5f                   	pop    %edi
  800a0b:	5d                   	pop    %ebp
  800a0c:	c3                   	ret

00800a0d <syscall>:
  800a0d:	55                   	push   %ebp
  800a0e:	89 e5                	mov    %esp,%ebp
  800a10:	57                   	push   %edi
  800a11:	56                   	push   %esi
  800a12:	53                   	push   %ebx
  800a13:	83 ec 1c             	sub    $0x1c,%esp
  800a16:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a19:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a1c:	89 ca                	mov    %ecx,%edx
  800a1e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a21:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a24:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a27:	8b 75 14             	mov    0x14(%ebp),%esi
  800a2a:	cd 30                	int    $0x30
  800a2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a30:	74 04                	je     800a36 <syscall+0x29>
  800a32:	85 c0                	test   %eax,%eax
  800a34:	7f 08                	jg     800a3e <syscall+0x31>
  800a36:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a39:	5b                   	pop    %ebx
  800a3a:	5e                   	pop    %esi
  800a3b:	5f                   	pop    %edi
  800a3c:	5d                   	pop    %ebp
  800a3d:	c3                   	ret
  800a3e:	83 ec 0c             	sub    $0xc,%esp
  800a41:	50                   	push   %eax
  800a42:	ff 75 e0             	push   -0x20(%ebp)
  800a45:	68 84 10 80 00       	push   $0x801084
  800a4a:	6a 1e                	push   $0x1e
  800a4c:	68 a1 10 80 00       	push   $0x8010a1
  800a51:	e8 f6 01 00 00       	call   800c4c <_panic>

00800a56 <sys_cputs>:
  800a56:	55                   	push   %ebp
  800a57:	89 e5                	mov    %esp,%ebp
  800a59:	83 ec 08             	sub    $0x8,%esp
  800a5c:	6a 00                	push   $0x0
  800a5e:	6a 00                	push   $0x0
  800a60:	6a 00                	push   $0x0
  800a62:	ff 75 0c             	push   0xc(%ebp)
  800a65:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a68:	ba 00 00 00 00       	mov    $0x0,%edx
  800a6d:	b8 00 00 00 00       	mov    $0x0,%eax
  800a72:	e8 96 ff ff ff       	call   800a0d <syscall>
  800a77:	83 c4 10             	add    $0x10,%esp
  800a7a:	c9                   	leave
  800a7b:	c3                   	ret

00800a7c <sys_cgetc>:
  800a7c:	55                   	push   %ebp
  800a7d:	89 e5                	mov    %esp,%ebp
  800a7f:	83 ec 08             	sub    $0x8,%esp
  800a82:	6a 00                	push   $0x0
  800a84:	6a 00                	push   $0x0
  800a86:	6a 00                	push   $0x0
  800a88:	6a 00                	push   $0x0
  800a8a:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a8f:	ba 00 00 00 00       	mov    $0x0,%edx
  800a94:	b8 01 00 00 00       	mov    $0x1,%eax
  800a99:	e8 6f ff ff ff       	call   800a0d <syscall>
  800a9e:	c9                   	leave
  800a9f:	c3                   	ret

00800aa0 <sys_env_destroy>:
  800aa0:	55                   	push   %ebp
  800aa1:	89 e5                	mov    %esp,%ebp
  800aa3:	83 ec 08             	sub    $0x8,%esp
  800aa6:	6a 00                	push   $0x0
  800aa8:	6a 00                	push   $0x0
  800aaa:	6a 00                	push   $0x0
  800aac:	6a 00                	push   $0x0
  800aae:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ab1:	ba 01 00 00 00       	mov    $0x1,%edx
  800ab6:	b8 03 00 00 00       	mov    $0x3,%eax
  800abb:	e8 4d ff ff ff       	call   800a0d <syscall>
  800ac0:	c9                   	leave
  800ac1:	c3                   	ret

00800ac2 <sys_getenvid>:
  800ac2:	55                   	push   %ebp
  800ac3:	89 e5                	mov    %esp,%ebp
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	6a 00                	push   $0x0
  800aca:	6a 00                	push   $0x0
  800acc:	6a 00                	push   $0x0
  800ace:	6a 00                	push   $0x0
  800ad0:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ad5:	ba 00 00 00 00       	mov    $0x0,%edx
  800ada:	b8 02 00 00 00       	mov    $0x2,%eax
  800adf:	e8 29 ff ff ff       	call   800a0d <syscall>
  800ae4:	c9                   	leave
  800ae5:	c3                   	ret

00800ae6 <sys_yield>:
  800ae6:	55                   	push   %ebp
  800ae7:	89 e5                	mov    %esp,%ebp
  800ae9:	83 ec 08             	sub    $0x8,%esp
  800aec:	6a 00                	push   $0x0
  800aee:	6a 00                	push   $0x0
  800af0:	6a 00                	push   $0x0
  800af2:	6a 00                	push   $0x0
  800af4:	b9 00 00 00 00       	mov    $0x0,%ecx
  800af9:	ba 00 00 00 00       	mov    $0x0,%edx
  800afe:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b03:	e8 05 ff ff ff       	call   800a0d <syscall>
  800b08:	83 c4 10             	add    $0x10,%esp
  800b0b:	c9                   	leave
  800b0c:	c3                   	ret

00800b0d <sys_page_alloc>:
  800b0d:	55                   	push   %ebp
  800b0e:	89 e5                	mov    %esp,%ebp
  800b10:	83 ec 08             	sub    $0x8,%esp
  800b13:	6a 00                	push   $0x0
  800b15:	6a 00                	push   $0x0
  800b17:	ff 75 10             	push   0x10(%ebp)
  800b1a:	ff 75 0c             	push   0xc(%ebp)
  800b1d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b20:	ba 01 00 00 00       	mov    $0x1,%edx
  800b25:	b8 04 00 00 00       	mov    $0x4,%eax
  800b2a:	e8 de fe ff ff       	call   800a0d <syscall>
  800b2f:	c9                   	leave
  800b30:	c3                   	ret

00800b31 <sys_page_map>:
  800b31:	55                   	push   %ebp
  800b32:	89 e5                	mov    %esp,%ebp
  800b34:	83 ec 08             	sub    $0x8,%esp
  800b37:	ff 75 18             	push   0x18(%ebp)
  800b3a:	ff 75 14             	push   0x14(%ebp)
  800b3d:	ff 75 10             	push   0x10(%ebp)
  800b40:	ff 75 0c             	push   0xc(%ebp)
  800b43:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b46:	ba 01 00 00 00       	mov    $0x1,%edx
  800b4b:	b8 05 00 00 00       	mov    $0x5,%eax
  800b50:	e8 b8 fe ff ff       	call   800a0d <syscall>
  800b55:	c9                   	leave
  800b56:	c3                   	ret

00800b57 <sys_page_unmap>:
  800b57:	55                   	push   %ebp
  800b58:	89 e5                	mov    %esp,%ebp
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	6a 00                	push   $0x0
  800b5f:	6a 00                	push   $0x0
  800b61:	6a 00                	push   $0x0
  800b63:	ff 75 0c             	push   0xc(%ebp)
  800b66:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b69:	ba 01 00 00 00       	mov    $0x1,%edx
  800b6e:	b8 06 00 00 00       	mov    $0x6,%eax
  800b73:	e8 95 fe ff ff       	call   800a0d <syscall>
  800b78:	c9                   	leave
  800b79:	c3                   	ret

00800b7a <sys_env_set_status>:
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
  800b7d:	83 ec 08             	sub    $0x8,%esp
  800b80:	6a 00                	push   $0x0
  800b82:	6a 00                	push   $0x0
  800b84:	6a 00                	push   $0x0
  800b86:	ff 75 0c             	push   0xc(%ebp)
  800b89:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8c:	ba 01 00 00 00       	mov    $0x1,%edx
  800b91:	b8 08 00 00 00       	mov    $0x8,%eax
  800b96:	e8 72 fe ff ff       	call   800a0d <syscall>
  800b9b:	c9                   	leave
  800b9c:	c3                   	ret

00800b9d <sys_env_set_pgfault_upcall>:
  800b9d:	55                   	push   %ebp
  800b9e:	89 e5                	mov    %esp,%ebp
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	6a 00                	push   $0x0
  800ba5:	6a 00                	push   $0x0
  800ba7:	6a 00                	push   $0x0
  800ba9:	ff 75 0c             	push   0xc(%ebp)
  800bac:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800baf:	ba 01 00 00 00       	mov    $0x1,%edx
  800bb4:	b8 09 00 00 00       	mov    $0x9,%eax
  800bb9:	e8 4f fe ff ff       	call   800a0d <syscall>
  800bbe:	c9                   	leave
  800bbf:	c3                   	ret

00800bc0 <sys_ipc_try_send>:
  800bc0:	55                   	push   %ebp
  800bc1:	89 e5                	mov    %esp,%ebp
  800bc3:	83 ec 08             	sub    $0x8,%esp
  800bc6:	6a 00                	push   $0x0
  800bc8:	ff 75 14             	push   0x14(%ebp)
  800bcb:	ff 75 10             	push   0x10(%ebp)
  800bce:	ff 75 0c             	push   0xc(%ebp)
  800bd1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd4:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd9:	b8 0b 00 00 00       	mov    $0xb,%eax
  800bde:	e8 2a fe ff ff       	call   800a0d <syscall>
  800be3:	c9                   	leave
  800be4:	c3                   	ret

00800be5 <sys_ipc_recv>:
  800be5:	55                   	push   %ebp
  800be6:	89 e5                	mov    %esp,%ebp
  800be8:	83 ec 08             	sub    $0x8,%esp
  800beb:	6a 00                	push   $0x0
  800bed:	6a 00                	push   $0x0
  800bef:	6a 00                	push   $0x0
  800bf1:	6a 00                	push   $0x0
  800bf3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf6:	ba 01 00 00 00       	mov    $0x1,%edx
  800bfb:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c00:	e8 08 fe ff ff       	call   800a0d <syscall>
  800c05:	c9                   	leave
  800c06:	c3                   	ret

00800c07 <sys_env_get_priority>:
  800c07:	55                   	push   %ebp
  800c08:	89 e5                	mov    %esp,%ebp
  800c0a:	83 ec 08             	sub    $0x8,%esp
  800c0d:	6a 00                	push   $0x0
  800c0f:	6a 00                	push   $0x0
  800c11:	6a 00                	push   $0x0
  800c13:	6a 00                	push   $0x0
  800c15:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c18:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1d:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c22:	e8 e6 fd ff ff       	call   800a0d <syscall>
  800c27:	c9                   	leave
  800c28:	c3                   	ret

00800c29 <sys_env_set_priority>:
  800c29:	55                   	push   %ebp
  800c2a:	89 e5                	mov    %esp,%ebp
  800c2c:	83 ec 08             	sub    $0x8,%esp
  800c2f:	6a 00                	push   $0x0
  800c31:	6a 00                	push   $0x0
  800c33:	6a 00                	push   $0x0
  800c35:	ff 75 0c             	push   0xc(%ebp)
  800c38:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c3b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c40:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c45:	e8 c3 fd ff ff       	call   800a0d <syscall>
  800c4a:	c9                   	leave
  800c4b:	c3                   	ret

00800c4c <_panic>:
  800c4c:	55                   	push   %ebp
  800c4d:	89 e5                	mov    %esp,%ebp
  800c4f:	56                   	push   %esi
  800c50:	53                   	push   %ebx
  800c51:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800c54:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800c5a:	e8 63 fe ff ff       	call   800ac2 <sys_getenvid>
  800c5f:	83 ec 0c             	sub    $0xc,%esp
  800c62:	ff 75 0c             	push   0xc(%ebp)
  800c65:	ff 75 08             	push   0x8(%ebp)
  800c68:	56                   	push   %esi
  800c69:	50                   	push   %eax
  800c6a:	68 a0 0f 80 00       	push   $0x800fa0
  800c6f:	e8 20 f5 ff ff       	call   800194 <cprintf>
  800c74:	83 c4 18             	add    $0x18,%esp
  800c77:	53                   	push   %ebx
  800c78:	ff 75 10             	push   0x10(%ebp)
  800c7b:	e8 c3 f4 ff ff       	call   800143 <vcprintf>
  800c80:	c7 04 24 af 10 80 00 	movl   $0x8010af,(%esp)
  800c87:	e8 08 f5 ff ff       	call   800194 <cprintf>
  800c8c:	83 c4 10             	add    $0x10,%esp
  800c8f:	cc                   	int3
  800c90:	eb fd                	jmp    800c8f <_panic+0x43>
  800c92:	66 90                	xchg   %ax,%ax
  800c94:	66 90                	xchg   %ax,%ax
  800c96:	66 90                	xchg   %ax,%ax
  800c98:	66 90                	xchg   %ax,%ax
  800c9a:	66 90                	xchg   %ax,%ax
  800c9c:	66 90                	xchg   %ax,%ax
  800c9e:	66 90                	xchg   %ax,%ax

00800ca0 <__udivdi3>:
  800ca0:	f3 0f 1e fb          	endbr32
  800ca4:	55                   	push   %ebp
  800ca5:	89 e5                	mov    %esp,%ebp
  800ca7:	57                   	push   %edi
  800ca8:	56                   	push   %esi
  800ca9:	53                   	push   %ebx
  800caa:	83 ec 1c             	sub    $0x1c,%esp
  800cad:	8b 7d 08             	mov    0x8(%ebp),%edi
  800cb0:	8b 45 14             	mov    0x14(%ebp),%eax
  800cb3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800cb6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800cb9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800cbc:	85 c0                	test   %eax,%eax
  800cbe:	75 20                	jne    800ce0 <__udivdi3+0x40>
  800cc0:	39 de                	cmp    %ebx,%esi
  800cc2:	73 54                	jae    800d18 <__udivdi3+0x78>
  800cc4:	89 f8                	mov    %edi,%eax
  800cc6:	31 ff                	xor    %edi,%edi
  800cc8:	89 f2                	mov    %esi,%edx
  800cca:	f7 f3                	div    %ebx
  800ccc:	89 fa                	mov    %edi,%edx
  800cce:	83 c4 1c             	add    $0x1c,%esp
  800cd1:	5b                   	pop    %ebx
  800cd2:	5e                   	pop    %esi
  800cd3:	5f                   	pop    %edi
  800cd4:	5d                   	pop    %ebp
  800cd5:	c3                   	ret
  800cd6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800cdd:	00 
  800cde:	66 90                	xchg   %ax,%ax
  800ce0:	39 c6                	cmp    %eax,%esi
  800ce2:	73 14                	jae    800cf8 <__udivdi3+0x58>
  800ce4:	31 ff                	xor    %edi,%edi
  800ce6:	31 c0                	xor    %eax,%eax
  800ce8:	89 fa                	mov    %edi,%edx
  800cea:	83 c4 1c             	add    $0x1c,%esp
  800ced:	5b                   	pop    %ebx
  800cee:	5e                   	pop    %esi
  800cef:	5f                   	pop    %edi
  800cf0:	5d                   	pop    %ebp
  800cf1:	c3                   	ret
  800cf2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cf8:	0f bd f8             	bsr    %eax,%edi
  800cfb:	83 f7 1f             	xor    $0x1f,%edi
  800cfe:	75 48                	jne    800d48 <__udivdi3+0xa8>
  800d00:	39 f0                	cmp    %esi,%eax
  800d02:	72 07                	jb     800d0b <__udivdi3+0x6b>
  800d04:	31 c0                	xor    %eax,%eax
  800d06:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d09:	72 dd                	jb     800ce8 <__udivdi3+0x48>
  800d0b:	b8 01 00 00 00       	mov    $0x1,%eax
  800d10:	eb d6                	jmp    800ce8 <__udivdi3+0x48>
  800d12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d18:	89 d9                	mov    %ebx,%ecx
  800d1a:	85 db                	test   %ebx,%ebx
  800d1c:	75 0b                	jne    800d29 <__udivdi3+0x89>
  800d1e:	b8 01 00 00 00       	mov    $0x1,%eax
  800d23:	31 d2                	xor    %edx,%edx
  800d25:	f7 f3                	div    %ebx
  800d27:	89 c1                	mov    %eax,%ecx
  800d29:	31 d2                	xor    %edx,%edx
  800d2b:	89 f0                	mov    %esi,%eax
  800d2d:	f7 f1                	div    %ecx
  800d2f:	89 c6                	mov    %eax,%esi
  800d31:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800d34:	89 f7                	mov    %esi,%edi
  800d36:	f7 f1                	div    %ecx
  800d38:	89 fa                	mov    %edi,%edx
  800d3a:	83 c4 1c             	add    $0x1c,%esp
  800d3d:	5b                   	pop    %ebx
  800d3e:	5e                   	pop    %esi
  800d3f:	5f                   	pop    %edi
  800d40:	5d                   	pop    %ebp
  800d41:	c3                   	ret
  800d42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d48:	89 f9                	mov    %edi,%ecx
  800d4a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d4f:	29 fa                	sub    %edi,%edx
  800d51:	d3 e0                	shl    %cl,%eax
  800d53:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d56:	89 d1                	mov    %edx,%ecx
  800d58:	89 d8                	mov    %ebx,%eax
  800d5a:	d3 e8                	shr    %cl,%eax
  800d5c:	89 c1                	mov    %eax,%ecx
  800d5e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d61:	09 c1                	or     %eax,%ecx
  800d63:	89 f0                	mov    %esi,%eax
  800d65:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d68:	89 f9                	mov    %edi,%ecx
  800d6a:	d3 e3                	shl    %cl,%ebx
  800d6c:	89 d1                	mov    %edx,%ecx
  800d6e:	d3 e8                	shr    %cl,%eax
  800d70:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d73:	89 f9                	mov    %edi,%ecx
  800d75:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d78:	d3 e6                	shl    %cl,%esi
  800d7a:	89 d1                	mov    %edx,%ecx
  800d7c:	d3 eb                	shr    %cl,%ebx
  800d7e:	09 f3                	or     %esi,%ebx
  800d80:	89 c6                	mov    %eax,%esi
  800d82:	89 f2                	mov    %esi,%edx
  800d84:	89 d8                	mov    %ebx,%eax
  800d86:	f7 75 e0             	divl   -0x20(%ebp)
  800d89:	89 d6                	mov    %edx,%esi
  800d8b:	89 c3                	mov    %eax,%ebx
  800d8d:	f7 65 dc             	mull   -0x24(%ebp)
  800d90:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d93:	39 d6                	cmp    %edx,%esi
  800d95:	72 21                	jb     800db8 <__udivdi3+0x118>
  800d97:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d9a:	89 f9                	mov    %edi,%ecx
  800d9c:	d3 e2                	shl    %cl,%edx
  800d9e:	39 c2                	cmp    %eax,%edx
  800da0:	73 07                	jae    800da9 <__udivdi3+0x109>
  800da2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800da5:	39 d6                	cmp    %edx,%esi
  800da7:	74 0f                	je     800db8 <__udivdi3+0x118>
  800da9:	89 d8                	mov    %ebx,%eax
  800dab:	31 ff                	xor    %edi,%edi
  800dad:	e9 36 ff ff ff       	jmp    800ce8 <__udivdi3+0x48>
  800db2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800db8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800dbb:	31 ff                	xor    %edi,%edi
  800dbd:	e9 26 ff ff ff       	jmp    800ce8 <__udivdi3+0x48>
  800dc2:	66 90                	xchg   %ax,%ax
  800dc4:	66 90                	xchg   %ax,%ax
  800dc6:	66 90                	xchg   %ax,%ax
  800dc8:	66 90                	xchg   %ax,%ax
  800dca:	66 90                	xchg   %ax,%ax
  800dcc:	66 90                	xchg   %ax,%ax
  800dce:	66 90                	xchg   %ax,%ax

00800dd0 <__umoddi3>:
  800dd0:	f3 0f 1e fb          	endbr32
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
  800dd7:	57                   	push   %edi
  800dd8:	56                   	push   %esi
  800dd9:	53                   	push   %ebx
  800dda:	83 ec 2c             	sub    $0x2c,%esp
  800ddd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800de0:	8b 45 14             	mov    0x14(%ebp),%eax
  800de3:	8b 75 08             	mov    0x8(%ebp),%esi
  800de6:	8b 7d 10             	mov    0x10(%ebp),%edi
  800de9:	89 da                	mov    %ebx,%edx
  800deb:	85 c0                	test   %eax,%eax
  800ded:	75 19                	jne    800e08 <__umoddi3+0x38>
  800def:	39 fb                	cmp    %edi,%ebx
  800df1:	73 5d                	jae    800e50 <__umoddi3+0x80>
  800df3:	89 f0                	mov    %esi,%eax
  800df5:	f7 f7                	div    %edi
  800df7:	89 d0                	mov    %edx,%eax
  800df9:	31 d2                	xor    %edx,%edx
  800dfb:	83 c4 2c             	add    $0x2c,%esp
  800dfe:	5b                   	pop    %ebx
  800dff:	5e                   	pop    %esi
  800e00:	5f                   	pop    %edi
  800e01:	5d                   	pop    %ebp
  800e02:	c3                   	ret
  800e03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e08:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e0b:	39 c3                	cmp    %eax,%ebx
  800e0d:	73 11                	jae    800e20 <__umoddi3+0x50>
  800e0f:	89 f0                	mov    %esi,%eax
  800e11:	83 c4 2c             	add    $0x2c,%esp
  800e14:	5b                   	pop    %ebx
  800e15:	5e                   	pop    %esi
  800e16:	5f                   	pop    %edi
  800e17:	5d                   	pop    %ebp
  800e18:	c3                   	ret
  800e19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800e20:	0f bd c8             	bsr    %eax,%ecx
  800e23:	83 f1 1f             	xor    $0x1f,%ecx
  800e26:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800e29:	75 45                	jne    800e70 <__umoddi3+0xa0>
  800e2b:	39 d8                	cmp    %ebx,%eax
  800e2d:	0f 82 d5 00 00 00    	jb     800f08 <__umoddi3+0x138>
  800e33:	39 fe                	cmp    %edi,%esi
  800e35:	0f 83 cd 00 00 00    	jae    800f08 <__umoddi3+0x138>
  800e3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e3e:	83 c4 2c             	add    $0x2c,%esp
  800e41:	5b                   	pop    %ebx
  800e42:	5e                   	pop    %esi
  800e43:	5f                   	pop    %edi
  800e44:	5d                   	pop    %ebp
  800e45:	c3                   	ret
  800e46:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e4d:	00 
  800e4e:	66 90                	xchg   %ax,%ax
  800e50:	89 f9                	mov    %edi,%ecx
  800e52:	85 ff                	test   %edi,%edi
  800e54:	75 0b                	jne    800e61 <__umoddi3+0x91>
  800e56:	b8 01 00 00 00       	mov    $0x1,%eax
  800e5b:	31 d2                	xor    %edx,%edx
  800e5d:	f7 f7                	div    %edi
  800e5f:	89 c1                	mov    %eax,%ecx
  800e61:	89 d8                	mov    %ebx,%eax
  800e63:	31 d2                	xor    %edx,%edx
  800e65:	f7 f1                	div    %ecx
  800e67:	89 f0                	mov    %esi,%eax
  800e69:	f7 f1                	div    %ecx
  800e6b:	eb 8a                	jmp    800df7 <__umoddi3+0x27>
  800e6d:	8d 76 00             	lea    0x0(%esi),%esi
  800e70:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e73:	ba 20 00 00 00       	mov    $0x20,%edx
  800e78:	29 ca                	sub    %ecx,%edx
  800e7a:	d3 e0                	shl    %cl,%eax
  800e7c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e7f:	89 d1                	mov    %edx,%ecx
  800e81:	89 f8                	mov    %edi,%eax
  800e83:	d3 e8                	shr    %cl,%eax
  800e85:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e88:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e8c:	89 c2                	mov    %eax,%edx
  800e8e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e91:	d3 e7                	shl    %cl,%edi
  800e93:	09 c2                	or     %eax,%edx
  800e95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e98:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e9b:	89 f7                	mov    %esi,%edi
  800e9d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800ea0:	89 da                	mov    %ebx,%edx
  800ea2:	89 c1                	mov    %eax,%ecx
  800ea4:	d3 ea                	shr    %cl,%edx
  800ea6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eaa:	d3 e3                	shl    %cl,%ebx
  800eac:	89 c1                	mov    %eax,%ecx
  800eae:	d3 ef                	shr    %cl,%edi
  800eb0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eb4:	89 f8                	mov    %edi,%eax
  800eb6:	d3 e6                	shl    %cl,%esi
  800eb8:	09 d8                	or     %ebx,%eax
  800eba:	f7 75 dc             	divl   -0x24(%ebp)
  800ebd:	89 d3                	mov    %edx,%ebx
  800ebf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800ec2:	89 f7                	mov    %esi,%edi
  800ec4:	f7 65 d8             	mull   -0x28(%ebp)
  800ec7:	89 c6                	mov    %eax,%esi
  800ec9:	89 d1                	mov    %edx,%ecx
  800ecb:	39 d3                	cmp    %edx,%ebx
  800ecd:	72 06                	jb     800ed5 <__umoddi3+0x105>
  800ecf:	75 0e                	jne    800edf <__umoddi3+0x10f>
  800ed1:	39 c7                	cmp    %eax,%edi
  800ed3:	73 0a                	jae    800edf <__umoddi3+0x10f>
  800ed5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800ed8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800edb:	89 d1                	mov    %edx,%ecx
  800edd:	89 c6                	mov    %eax,%esi
  800edf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800ee2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800ee5:	29 f0                	sub    %esi,%eax
  800ee7:	19 cb                	sbb    %ecx,%ebx
  800ee9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800eed:	89 da                	mov    %ebx,%edx
  800eef:	d3 e2                	shl    %cl,%edx
  800ef1:	89 f9                	mov    %edi,%ecx
  800ef3:	d3 e8                	shr    %cl,%eax
  800ef5:	d3 eb                	shr    %cl,%ebx
  800ef7:	09 d0                	or     %edx,%eax
  800ef9:	89 da                	mov    %ebx,%edx
  800efb:	83 c4 2c             	add    $0x2c,%esp
  800efe:	5b                   	pop    %ebx
  800eff:	5e                   	pop    %esi
  800f00:	5f                   	pop    %edi
  800f01:	5d                   	pop    %ebp
  800f02:	c3                   	ret
  800f03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f08:	89 da                	mov    %ebx,%edx
  800f0a:	29 fe                	sub    %edi,%esi
  800f0c:	19 c2                	sbb    %eax,%edx
  800f0e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f11:	e9 25 ff ff ff       	jmp    800e3b <__umoddi3+0x6b>
