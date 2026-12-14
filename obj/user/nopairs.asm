
obj/user/nopairs:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 98 00 00 00       	call   8000c9 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	56                   	push   %esi
  800037:	53                   	push   %ebx
  800038:	e8 54 0f 00 00       	call   800f91 <fork>
  80003d:	85 c0                	test   %eax,%eax
  80003f:	78 3d                	js     80007e <umain+0x4b>
  800041:	89 c3                	mov    %eax,%ebx
  800043:	75 4b                	jne    800090 <umain+0x5d>
  800045:	e8 9e 0a 00 00       	call   800ae8 <sys_getenvid>
  80004a:	89 c6                	mov    %eax,%esi
  80004c:	83 ec 0c             	sub    $0xc,%esp
  80004f:	56                   	push   %esi
  800050:	e8 d8 0b 00 00       	call   800c2d <sys_env_get_priority>
  800055:	83 c4 0c             	add    $0xc,%esp
  800058:	50                   	push   %eax
  800059:	53                   	push   %ebx
  80005a:	68 4c 14 80 00       	push   $0x80144c
  80005f:	e8 56 01 00 00       	call   8001ba <cprintf>
  800064:	e8 a3 0a 00 00       	call   800b0c <sys_yield>
  800069:	83 c3 02             	add    $0x2,%ebx
  80006c:	83 c4 10             	add    $0x10,%esp
  80006f:	81 fb f4 01 00 00    	cmp    $0x1f4,%ebx
  800075:	75 d5                	jne    80004c <umain+0x19>
  800077:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80007a:	5b                   	pop    %ebx
  80007b:	5e                   	pop    %esi
  80007c:	5d                   	pop    %ebp
  80007d:	c3                   	ret
  80007e:	83 ec 0c             	sub    $0xc,%esp
  800081:	68 40 14 80 00       	push   $0x801440
  800086:	e8 2f 01 00 00       	call   8001ba <cprintf>
  80008b:	83 c4 10             	add    $0x10,%esp
  80008e:	eb e7                	jmp    800077 <umain+0x44>
  800090:	e8 53 0a 00 00       	call   800ae8 <sys_getenvid>
  800095:	89 c6                	mov    %eax,%esi
  800097:	bb 01 00 00 00       	mov    $0x1,%ebx
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	56                   	push   %esi
  8000a0:	e8 88 0b 00 00       	call   800c2d <sys_env_get_priority>
  8000a5:	83 c4 0c             	add    $0xc,%esp
  8000a8:	50                   	push   %eax
  8000a9:	53                   	push   %ebx
  8000aa:	68 68 14 80 00       	push   $0x801468
  8000af:	e8 06 01 00 00       	call   8001ba <cprintf>
  8000b4:	e8 53 0a 00 00       	call   800b0c <sys_yield>
  8000b9:	83 c3 02             	add    $0x2,%ebx
  8000bc:	83 c4 10             	add    $0x10,%esp
  8000bf:	81 fb f5 01 00 00    	cmp    $0x1f5,%ebx
  8000c5:	75 d5                	jne    80009c <umain+0x69>
  8000c7:	eb ae                	jmp    800077 <umain+0x44>

008000c9 <libmain>:
  8000c9:	55                   	push   %ebp
  8000ca:	89 e5                	mov    %esp,%ebp
  8000cc:	56                   	push   %esi
  8000cd:	53                   	push   %ebx
  8000ce:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000d1:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000d4:	e8 0f 0a 00 00       	call   800ae8 <sys_getenvid>
  8000d9:	85 c0                	test   %eax,%eax
  8000db:	78 12                	js     8000ef <libmain+0x26>
  8000dd:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000e2:	c1 e0 07             	shl    $0x7,%eax
  8000e5:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000ea:	a3 04 20 80 00       	mov    %eax,0x802004
  8000ef:	85 db                	test   %ebx,%ebx
  8000f1:	7e 07                	jle    8000fa <libmain+0x31>
  8000f3:	8b 06                	mov    (%esi),%eax
  8000f5:	a3 00 20 80 00       	mov    %eax,0x802000
  8000fa:	83 ec 08             	sub    $0x8,%esp
  8000fd:	56                   	push   %esi
  8000fe:	53                   	push   %ebx
  8000ff:	e8 2f ff ff ff       	call   800033 <umain>
  800104:	e8 0a 00 00 00       	call   800113 <exit>
  800109:	83 c4 10             	add    $0x10,%esp
  80010c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80010f:	5b                   	pop    %ebx
  800110:	5e                   	pop    %esi
  800111:	5d                   	pop    %ebp
  800112:	c3                   	ret

00800113 <exit>:
  800113:	55                   	push   %ebp
  800114:	89 e5                	mov    %esp,%ebp
  800116:	83 ec 14             	sub    $0x14,%esp
  800119:	6a 00                	push   $0x0
  80011b:	e8 a6 09 00 00       	call   800ac6 <sys_env_destroy>
  800120:	83 c4 10             	add    $0x10,%esp
  800123:	c9                   	leave
  800124:	c3                   	ret

00800125 <putch>:
  800125:	55                   	push   %ebp
  800126:	89 e5                	mov    %esp,%ebp
  800128:	53                   	push   %ebx
  800129:	83 ec 04             	sub    $0x4,%esp
  80012c:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80012f:	8b 13                	mov    (%ebx),%edx
  800131:	8d 42 01             	lea    0x1(%edx),%eax
  800134:	89 03                	mov    %eax,(%ebx)
  800136:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800139:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80013d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800142:	74 09                	je     80014d <putch+0x28>
  800144:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800148:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80014b:	c9                   	leave
  80014c:	c3                   	ret
  80014d:	83 ec 08             	sub    $0x8,%esp
  800150:	68 ff 00 00 00       	push   $0xff
  800155:	8d 43 08             	lea    0x8(%ebx),%eax
  800158:	50                   	push   %eax
  800159:	e8 1e 09 00 00       	call   800a7c <sys_cputs>
  80015e:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800164:	83 c4 10             	add    $0x10,%esp
  800167:	eb db                	jmp    800144 <putch+0x1f>

00800169 <vcprintf>:
  800169:	55                   	push   %ebp
  80016a:	89 e5                	mov    %esp,%ebp
  80016c:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800172:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800179:	00 00 00 
  80017c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800183:	00 00 00 
  800186:	ff 75 0c             	push   0xc(%ebp)
  800189:	ff 75 08             	push   0x8(%ebp)
  80018c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800192:	50                   	push   %eax
  800193:	68 25 01 80 00       	push   $0x800125
  800198:	e8 74 01 00 00       	call   800311 <vprintfmt>
  80019d:	83 c4 08             	add    $0x8,%esp
  8001a0:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001a6:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001ac:	50                   	push   %eax
  8001ad:	e8 ca 08 00 00       	call   800a7c <sys_cputs>
  8001b2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001b8:	c9                   	leave
  8001b9:	c3                   	ret

008001ba <cprintf>:
  8001ba:	55                   	push   %ebp
  8001bb:	89 e5                	mov    %esp,%ebp
  8001bd:	83 ec 10             	sub    $0x10,%esp
  8001c0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001c3:	50                   	push   %eax
  8001c4:	ff 75 08             	push   0x8(%ebp)
  8001c7:	e8 9d ff ff ff       	call   800169 <vcprintf>
  8001cc:	c9                   	leave
  8001cd:	c3                   	ret

008001ce <printnum>:
  8001ce:	55                   	push   %ebp
  8001cf:	89 e5                	mov    %esp,%ebp
  8001d1:	57                   	push   %edi
  8001d2:	56                   	push   %esi
  8001d3:	53                   	push   %ebx
  8001d4:	83 ec 1c             	sub    $0x1c,%esp
  8001d7:	89 c7                	mov    %eax,%edi
  8001d9:	89 d6                	mov    %edx,%esi
  8001db:	8b 45 08             	mov    0x8(%ebp),%eax
  8001de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001e1:	89 d1                	mov    %edx,%ecx
  8001e3:	89 c2                	mov    %eax,%edx
  8001e5:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001e8:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8001ee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001f4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001fb:	39 c2                	cmp    %eax,%edx
  8001fd:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800200:	72 3e                	jb     800240 <printnum+0x72>
  800202:	83 ec 0c             	sub    $0xc,%esp
  800205:	ff 75 18             	push   0x18(%ebp)
  800208:	83 eb 01             	sub    $0x1,%ebx
  80020b:	53                   	push   %ebx
  80020c:	50                   	push   %eax
  80020d:	83 ec 08             	sub    $0x8,%esp
  800210:	ff 75 e4             	push   -0x1c(%ebp)
  800213:	ff 75 e0             	push   -0x20(%ebp)
  800216:	ff 75 dc             	push   -0x24(%ebp)
  800219:	ff 75 d8             	push   -0x28(%ebp)
  80021c:	e8 8f 0f 00 00       	call   8011b0 <__udivdi3>
  800221:	83 c4 18             	add    $0x18,%esp
  800224:	52                   	push   %edx
  800225:	50                   	push   %eax
  800226:	89 f2                	mov    %esi,%edx
  800228:	89 f8                	mov    %edi,%eax
  80022a:	e8 9f ff ff ff       	call   8001ce <printnum>
  80022f:	83 c4 20             	add    $0x20,%esp
  800232:	eb 13                	jmp    800247 <printnum+0x79>
  800234:	83 ec 08             	sub    $0x8,%esp
  800237:	56                   	push   %esi
  800238:	ff 75 18             	push   0x18(%ebp)
  80023b:	ff d7                	call   *%edi
  80023d:	83 c4 10             	add    $0x10,%esp
  800240:	83 eb 01             	sub    $0x1,%ebx
  800243:	85 db                	test   %ebx,%ebx
  800245:	7f ed                	jg     800234 <printnum+0x66>
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	56                   	push   %esi
  80024b:	83 ec 04             	sub    $0x4,%esp
  80024e:	ff 75 e4             	push   -0x1c(%ebp)
  800251:	ff 75 e0             	push   -0x20(%ebp)
  800254:	ff 75 dc             	push   -0x24(%ebp)
  800257:	ff 75 d8             	push   -0x28(%ebp)
  80025a:	e8 81 10 00 00       	call   8012e0 <__umoddi3>
  80025f:	83 c4 14             	add    $0x14,%esp
  800262:	0f be 80 8f 14 80 00 	movsbl 0x80148f(%eax),%eax
  800269:	50                   	push   %eax
  80026a:	ff d7                	call   *%edi
  80026c:	83 c4 10             	add    $0x10,%esp
  80026f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800272:	5b                   	pop    %ebx
  800273:	5e                   	pop    %esi
  800274:	5f                   	pop    %edi
  800275:	5d                   	pop    %ebp
  800276:	c3                   	ret

00800277 <getuint>:
  800277:	83 fa 01             	cmp    $0x1,%edx
  80027a:	7f 13                	jg     80028f <getuint+0x18>
  80027c:	85 d2                	test   %edx,%edx
  80027e:	74 1c                	je     80029c <getuint+0x25>
  800280:	8b 10                	mov    (%eax),%edx
  800282:	8d 4a 04             	lea    0x4(%edx),%ecx
  800285:	89 08                	mov    %ecx,(%eax)
  800287:	8b 02                	mov    (%edx),%eax
  800289:	ba 00 00 00 00       	mov    $0x0,%edx
  80028e:	c3                   	ret
  80028f:	8b 10                	mov    (%eax),%edx
  800291:	8d 4a 08             	lea    0x8(%edx),%ecx
  800294:	89 08                	mov    %ecx,(%eax)
  800296:	8b 02                	mov    (%edx),%eax
  800298:	8b 52 04             	mov    0x4(%edx),%edx
  80029b:	c3                   	ret
  80029c:	8b 10                	mov    (%eax),%edx
  80029e:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002a1:	89 08                	mov    %ecx,(%eax)
  8002a3:	8b 02                	mov    (%edx),%eax
  8002a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8002aa:	c3                   	ret

008002ab <getint>:
  8002ab:	83 fa 01             	cmp    $0x1,%edx
  8002ae:	7f 0f                	jg     8002bf <getint+0x14>
  8002b0:	85 d2                	test   %edx,%edx
  8002b2:	74 18                	je     8002cc <getint+0x21>
  8002b4:	8b 10                	mov    (%eax),%edx
  8002b6:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002b9:	89 08                	mov    %ecx,(%eax)
  8002bb:	8b 02                	mov    (%edx),%eax
  8002bd:	99                   	cltd
  8002be:	c3                   	ret
  8002bf:	8b 10                	mov    (%eax),%edx
  8002c1:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002c4:	89 08                	mov    %ecx,(%eax)
  8002c6:	8b 02                	mov    (%edx),%eax
  8002c8:	8b 52 04             	mov    0x4(%edx),%edx
  8002cb:	c3                   	ret
  8002cc:	8b 10                	mov    (%eax),%edx
  8002ce:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002d1:	89 08                	mov    %ecx,(%eax)
  8002d3:	8b 02                	mov    (%edx),%eax
  8002d5:	99                   	cltd
  8002d6:	c3                   	ret

008002d7 <sprintputch>:
  8002d7:	55                   	push   %ebp
  8002d8:	89 e5                	mov    %esp,%ebp
  8002da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002dd:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002e1:	8b 10                	mov    (%eax),%edx
  8002e3:	3b 50 04             	cmp    0x4(%eax),%edx
  8002e6:	73 0a                	jae    8002f2 <sprintputch+0x1b>
  8002e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002eb:	89 08                	mov    %ecx,(%eax)
  8002ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f0:	88 02                	mov    %al,(%edx)
  8002f2:	5d                   	pop    %ebp
  8002f3:	c3                   	ret

008002f4 <printfmt>:
  8002f4:	55                   	push   %ebp
  8002f5:	89 e5                	mov    %esp,%ebp
  8002f7:	83 ec 08             	sub    $0x8,%esp
  8002fa:	8d 45 14             	lea    0x14(%ebp),%eax
  8002fd:	50                   	push   %eax
  8002fe:	ff 75 10             	push   0x10(%ebp)
  800301:	ff 75 0c             	push   0xc(%ebp)
  800304:	ff 75 08             	push   0x8(%ebp)
  800307:	e8 05 00 00 00       	call   800311 <vprintfmt>
  80030c:	83 c4 10             	add    $0x10,%esp
  80030f:	c9                   	leave
  800310:	c3                   	ret

00800311 <vprintfmt>:
  800311:	55                   	push   %ebp
  800312:	89 e5                	mov    %esp,%ebp
  800314:	57                   	push   %edi
  800315:	56                   	push   %esi
  800316:	53                   	push   %ebx
  800317:	83 ec 2c             	sub    $0x2c,%esp
  80031a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80031d:	8b 75 0c             	mov    0xc(%ebp),%esi
  800320:	8b 7d 10             	mov    0x10(%ebp),%edi
  800323:	eb 0a                	jmp    80032f <vprintfmt+0x1e>
  800325:	83 ec 08             	sub    $0x8,%esp
  800328:	56                   	push   %esi
  800329:	50                   	push   %eax
  80032a:	ff d3                	call   *%ebx
  80032c:	83 c4 10             	add    $0x10,%esp
  80032f:	83 c7 01             	add    $0x1,%edi
  800332:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800336:	83 f8 25             	cmp    $0x25,%eax
  800339:	74 0c                	je     800347 <vprintfmt+0x36>
  80033b:	85 c0                	test   %eax,%eax
  80033d:	75 e6                	jne    800325 <vprintfmt+0x14>
  80033f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800342:	5b                   	pop    %ebx
  800343:	5e                   	pop    %esi
  800344:	5f                   	pop    %edi
  800345:	5d                   	pop    %ebp
  800346:	c3                   	ret
  800347:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80034b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800352:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800359:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800360:	b9 00 00 00 00       	mov    $0x0,%ecx
  800365:	8d 47 01             	lea    0x1(%edi),%eax
  800368:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80036b:	0f b6 17             	movzbl (%edi),%edx
  80036e:	8d 42 dd             	lea    -0x23(%edx),%eax
  800371:	3c 55                	cmp    $0x55,%al
  800373:	0f 87 c3 02 00 00    	ja     80063c <vprintfmt+0x32b>
  800379:	0f b6 c0             	movzbl %al,%eax
  80037c:	ff 24 85 20 16 80 00 	jmp    *0x801620(,%eax,4)
  800383:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800386:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80038a:	eb d9                	jmp    800365 <vprintfmt+0x54>
  80038c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80038f:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800393:	eb d0                	jmp    800365 <vprintfmt+0x54>
  800395:	0f b6 d2             	movzbl %dl,%edx
  800398:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80039b:	b8 00 00 00 00       	mov    $0x0,%eax
  8003a0:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003a3:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003a6:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003aa:	0f be 17             	movsbl (%edi),%edx
  8003ad:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003b0:	83 f9 09             	cmp    $0x9,%ecx
  8003b3:	77 52                	ja     800407 <vprintfmt+0xf6>
  8003b5:	83 c7 01             	add    $0x1,%edi
  8003b8:	eb e9                	jmp    8003a3 <vprintfmt+0x92>
  8003ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8003bd:	8d 50 04             	lea    0x4(%eax),%edx
  8003c0:	89 55 14             	mov    %edx,0x14(%ebp)
  8003c3:	8b 00                	mov    (%eax),%eax
  8003c5:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003c8:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003cf:	79 94                	jns    800365 <vprintfmt+0x54>
  8003d1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003d7:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003de:	eb 85                	jmp    800365 <vprintfmt+0x54>
  8003e0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003e3:	85 d2                	test   %edx,%edx
  8003e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8003ea:	0f 49 c2             	cmovns %edx,%eax
  8003ed:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003f0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003f3:	e9 6d ff ff ff       	jmp    800365 <vprintfmt+0x54>
  8003f8:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003fb:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800402:	e9 5e ff ff ff       	jmp    800365 <vprintfmt+0x54>
  800407:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80040a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80040d:	eb bc                	jmp    8003cb <vprintfmt+0xba>
  80040f:	83 c1 01             	add    $0x1,%ecx
  800412:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800415:	e9 4b ff ff ff       	jmp    800365 <vprintfmt+0x54>
  80041a:	8b 45 14             	mov    0x14(%ebp),%eax
  80041d:	8d 50 04             	lea    0x4(%eax),%edx
  800420:	89 55 14             	mov    %edx,0x14(%ebp)
  800423:	83 ec 08             	sub    $0x8,%esp
  800426:	56                   	push   %esi
  800427:	ff 30                	push   (%eax)
  800429:	ff d3                	call   *%ebx
  80042b:	83 c4 10             	add    $0x10,%esp
  80042e:	e9 a0 01 00 00       	jmp    8005d3 <vprintfmt+0x2c2>
  800433:	8b 45 14             	mov    0x14(%ebp),%eax
  800436:	8d 50 04             	lea    0x4(%eax),%edx
  800439:	89 55 14             	mov    %edx,0x14(%ebp)
  80043c:	8b 10                	mov    (%eax),%edx
  80043e:	89 d0                	mov    %edx,%eax
  800440:	f7 d8                	neg    %eax
  800442:	0f 48 c2             	cmovs  %edx,%eax
  800445:	83 f8 08             	cmp    $0x8,%eax
  800448:	7f 20                	jg     80046a <vprintfmt+0x159>
  80044a:	8b 14 85 80 17 80 00 	mov    0x801780(,%eax,4),%edx
  800451:	85 d2                	test   %edx,%edx
  800453:	74 15                	je     80046a <vprintfmt+0x159>
  800455:	52                   	push   %edx
  800456:	68 b0 14 80 00       	push   $0x8014b0
  80045b:	56                   	push   %esi
  80045c:	53                   	push   %ebx
  80045d:	e8 92 fe ff ff       	call   8002f4 <printfmt>
  800462:	83 c4 10             	add    $0x10,%esp
  800465:	e9 69 01 00 00       	jmp    8005d3 <vprintfmt+0x2c2>
  80046a:	50                   	push   %eax
  80046b:	68 a7 14 80 00       	push   $0x8014a7
  800470:	56                   	push   %esi
  800471:	53                   	push   %ebx
  800472:	e8 7d fe ff ff       	call   8002f4 <printfmt>
  800477:	83 c4 10             	add    $0x10,%esp
  80047a:	e9 54 01 00 00       	jmp    8005d3 <vprintfmt+0x2c2>
  80047f:	8b 45 14             	mov    0x14(%ebp),%eax
  800482:	8d 50 04             	lea    0x4(%eax),%edx
  800485:	89 55 14             	mov    %edx,0x14(%ebp)
  800488:	8b 08                	mov    (%eax),%ecx
  80048a:	85 c9                	test   %ecx,%ecx
  80048c:	b8 a0 14 80 00       	mov    $0x8014a0,%eax
  800491:	0f 45 c1             	cmovne %ecx,%eax
  800494:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800497:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80049b:	7e 06                	jle    8004a3 <vprintfmt+0x192>
  80049d:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004a1:	75 0b                	jne    8004ae <vprintfmt+0x19d>
  8004a3:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004a6:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004a9:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004ac:	eb 5c                	jmp    80050a <vprintfmt+0x1f9>
  8004ae:	83 ec 08             	sub    $0x8,%esp
  8004b1:	ff 75 d0             	push   -0x30(%ebp)
  8004b4:	ff 75 cc             	push   -0x34(%ebp)
  8004b7:	e8 20 02 00 00       	call   8006dc <strnlen>
  8004bc:	89 c2                	mov    %eax,%edx
  8004be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004c1:	29 d0                	sub    %edx,%eax
  8004c3:	83 c4 10             	add    $0x10,%esp
  8004c6:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004ca:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004cd:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004d0:	89 c3                	mov    %eax,%ebx
  8004d2:	eb 0e                	jmp    8004e2 <vprintfmt+0x1d1>
  8004d4:	83 ec 08             	sub    $0x8,%esp
  8004d7:	56                   	push   %esi
  8004d8:	57                   	push   %edi
  8004d9:	ff 55 08             	call   *0x8(%ebp)
  8004dc:	83 eb 01             	sub    $0x1,%ebx
  8004df:	83 c4 10             	add    $0x10,%esp
  8004e2:	85 db                	test   %ebx,%ebx
  8004e4:	7f ee                	jg     8004d4 <vprintfmt+0x1c3>
  8004e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004e9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004ec:	85 c0                	test   %eax,%eax
  8004ee:	ba 00 00 00 00       	mov    $0x0,%edx
  8004f3:	0f 49 d0             	cmovns %eax,%edx
  8004f6:	29 d0                	sub    %edx,%eax
  8004f8:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004fb:	eb a6                	jmp    8004a3 <vprintfmt+0x192>
  8004fd:	83 ec 08             	sub    $0x8,%esp
  800500:	56                   	push   %esi
  800501:	52                   	push   %edx
  800502:	ff 55 08             	call   *0x8(%ebp)
  800505:	83 c4 10             	add    $0x10,%esp
  800508:	89 d9                	mov    %ebx,%ecx
  80050a:	8d 59 01             	lea    0x1(%ecx),%ebx
  80050d:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800511:	0f be d0             	movsbl %al,%edx
  800514:	85 d2                	test   %edx,%edx
  800516:	74 28                	je     800540 <vprintfmt+0x22f>
  800518:	85 ff                	test   %edi,%edi
  80051a:	78 05                	js     800521 <vprintfmt+0x210>
  80051c:	83 ef 01             	sub    $0x1,%edi
  80051f:	78 2e                	js     80054f <vprintfmt+0x23e>
  800521:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800525:	74 d6                	je     8004fd <vprintfmt+0x1ec>
  800527:	0f be c0             	movsbl %al,%eax
  80052a:	83 e8 20             	sub    $0x20,%eax
  80052d:	83 f8 5e             	cmp    $0x5e,%eax
  800530:	76 cb                	jbe    8004fd <vprintfmt+0x1ec>
  800532:	83 ec 08             	sub    $0x8,%esp
  800535:	56                   	push   %esi
  800536:	6a 3f                	push   $0x3f
  800538:	ff 55 08             	call   *0x8(%ebp)
  80053b:	83 c4 10             	add    $0x10,%esp
  80053e:	eb c8                	jmp    800508 <vprintfmt+0x1f7>
  800540:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800543:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800546:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800549:	01 c7                	add    %eax,%edi
  80054b:	29 cf                	sub    %ecx,%edi
  80054d:	eb 13                	jmp    800562 <vprintfmt+0x251>
  80054f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800552:	eb ef                	jmp    800543 <vprintfmt+0x232>
  800554:	83 ec 08             	sub    $0x8,%esp
  800557:	56                   	push   %esi
  800558:	6a 20                	push   $0x20
  80055a:	ff d3                	call   *%ebx
  80055c:	83 ef 01             	sub    $0x1,%edi
  80055f:	83 c4 10             	add    $0x10,%esp
  800562:	85 ff                	test   %edi,%edi
  800564:	7f ee                	jg     800554 <vprintfmt+0x243>
  800566:	eb 6b                	jmp    8005d3 <vprintfmt+0x2c2>
  800568:	89 ca                	mov    %ecx,%edx
  80056a:	8d 45 14             	lea    0x14(%ebp),%eax
  80056d:	e8 39 fd ff ff       	call   8002ab <getint>
  800572:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800575:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800578:	85 d2                	test   %edx,%edx
  80057a:	78 0b                	js     800587 <vprintfmt+0x276>
  80057c:	89 d1                	mov    %edx,%ecx
  80057e:	89 c2                	mov    %eax,%edx
  800580:	bf 0a 00 00 00       	mov    $0xa,%edi
  800585:	eb 32                	jmp    8005b9 <vprintfmt+0x2a8>
  800587:	83 ec 08             	sub    $0x8,%esp
  80058a:	56                   	push   %esi
  80058b:	6a 2d                	push   $0x2d
  80058d:	ff d3                	call   *%ebx
  80058f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800592:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800595:	f7 da                	neg    %edx
  800597:	83 d1 00             	adc    $0x0,%ecx
  80059a:	f7 d9                	neg    %ecx
  80059c:	83 c4 10             	add    $0x10,%esp
  80059f:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005a4:	eb 13                	jmp    8005b9 <vprintfmt+0x2a8>
  8005a6:	89 ca                	mov    %ecx,%edx
  8005a8:	8d 45 14             	lea    0x14(%ebp),%eax
  8005ab:	e8 c7 fc ff ff       	call   800277 <getuint>
  8005b0:	89 d1                	mov    %edx,%ecx
  8005b2:	89 c2                	mov    %eax,%edx
  8005b4:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005b9:	83 ec 0c             	sub    $0xc,%esp
  8005bc:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005c0:	50                   	push   %eax
  8005c1:	ff 75 e0             	push   -0x20(%ebp)
  8005c4:	57                   	push   %edi
  8005c5:	51                   	push   %ecx
  8005c6:	52                   	push   %edx
  8005c7:	89 f2                	mov    %esi,%edx
  8005c9:	89 d8                	mov    %ebx,%eax
  8005cb:	e8 fe fb ff ff       	call   8001ce <printnum>
  8005d0:	83 c4 20             	add    $0x20,%esp
  8005d3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005d6:	e9 54 fd ff ff       	jmp    80032f <vprintfmt+0x1e>
  8005db:	89 ca                	mov    %ecx,%edx
  8005dd:	8d 45 14             	lea    0x14(%ebp),%eax
  8005e0:	e8 92 fc ff ff       	call   800277 <getuint>
  8005e5:	89 d1                	mov    %edx,%ecx
  8005e7:	89 c2                	mov    %eax,%edx
  8005e9:	bf 08 00 00 00       	mov    $0x8,%edi
  8005ee:	eb c9                	jmp    8005b9 <vprintfmt+0x2a8>
  8005f0:	83 ec 08             	sub    $0x8,%esp
  8005f3:	56                   	push   %esi
  8005f4:	6a 30                	push   $0x30
  8005f6:	ff d3                	call   *%ebx
  8005f8:	83 c4 08             	add    $0x8,%esp
  8005fb:	56                   	push   %esi
  8005fc:	6a 78                	push   $0x78
  8005fe:	ff d3                	call   *%ebx
  800600:	8b 45 14             	mov    0x14(%ebp),%eax
  800603:	8d 50 04             	lea    0x4(%eax),%edx
  800606:	89 55 14             	mov    %edx,0x14(%ebp)
  800609:	8b 10                	mov    (%eax),%edx
  80060b:	b9 00 00 00 00       	mov    $0x0,%ecx
  800610:	83 c4 10             	add    $0x10,%esp
  800613:	bf 10 00 00 00       	mov    $0x10,%edi
  800618:	eb 9f                	jmp    8005b9 <vprintfmt+0x2a8>
  80061a:	89 ca                	mov    %ecx,%edx
  80061c:	8d 45 14             	lea    0x14(%ebp),%eax
  80061f:	e8 53 fc ff ff       	call   800277 <getuint>
  800624:	89 d1                	mov    %edx,%ecx
  800626:	89 c2                	mov    %eax,%edx
  800628:	bf 10 00 00 00       	mov    $0x10,%edi
  80062d:	eb 8a                	jmp    8005b9 <vprintfmt+0x2a8>
  80062f:	83 ec 08             	sub    $0x8,%esp
  800632:	56                   	push   %esi
  800633:	6a 25                	push   $0x25
  800635:	ff d3                	call   *%ebx
  800637:	83 c4 10             	add    $0x10,%esp
  80063a:	eb 97                	jmp    8005d3 <vprintfmt+0x2c2>
  80063c:	83 ec 08             	sub    $0x8,%esp
  80063f:	56                   	push   %esi
  800640:	6a 25                	push   $0x25
  800642:	ff d3                	call   *%ebx
  800644:	83 c4 10             	add    $0x10,%esp
  800647:	89 f8                	mov    %edi,%eax
  800649:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  80064d:	74 05                	je     800654 <vprintfmt+0x343>
  80064f:	83 e8 01             	sub    $0x1,%eax
  800652:	eb f5                	jmp    800649 <vprintfmt+0x338>
  800654:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800657:	e9 77 ff ff ff       	jmp    8005d3 <vprintfmt+0x2c2>

0080065c <vsnprintf>:
  80065c:	55                   	push   %ebp
  80065d:	89 e5                	mov    %esp,%ebp
  80065f:	83 ec 18             	sub    $0x18,%esp
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	8b 55 0c             	mov    0xc(%ebp),%edx
  800668:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80066b:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  80066f:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800672:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800679:	85 c0                	test   %eax,%eax
  80067b:	74 26                	je     8006a3 <vsnprintf+0x47>
  80067d:	85 d2                	test   %edx,%edx
  80067f:	7e 22                	jle    8006a3 <vsnprintf+0x47>
  800681:	ff 75 14             	push   0x14(%ebp)
  800684:	ff 75 10             	push   0x10(%ebp)
  800687:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80068a:	50                   	push   %eax
  80068b:	68 d7 02 80 00       	push   $0x8002d7
  800690:	e8 7c fc ff ff       	call   800311 <vprintfmt>
  800695:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800698:	c6 00 00             	movb   $0x0,(%eax)
  80069b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80069e:	83 c4 10             	add    $0x10,%esp
  8006a1:	c9                   	leave
  8006a2:	c3                   	ret
  8006a3:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006a8:	eb f7                	jmp    8006a1 <vsnprintf+0x45>

008006aa <snprintf>:
  8006aa:	55                   	push   %ebp
  8006ab:	89 e5                	mov    %esp,%ebp
  8006ad:	83 ec 08             	sub    $0x8,%esp
  8006b0:	8d 45 14             	lea    0x14(%ebp),%eax
  8006b3:	50                   	push   %eax
  8006b4:	ff 75 10             	push   0x10(%ebp)
  8006b7:	ff 75 0c             	push   0xc(%ebp)
  8006ba:	ff 75 08             	push   0x8(%ebp)
  8006bd:	e8 9a ff ff ff       	call   80065c <vsnprintf>
  8006c2:	c9                   	leave
  8006c3:	c3                   	ret

008006c4 <strlen>:
  8006c4:	55                   	push   %ebp
  8006c5:	89 e5                	mov    %esp,%ebp
  8006c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8006ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8006cf:	eb 03                	jmp    8006d4 <strlen+0x10>
  8006d1:	83 c0 01             	add    $0x1,%eax
  8006d4:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006d8:	75 f7                	jne    8006d1 <strlen+0xd>
  8006da:	5d                   	pop    %ebp
  8006db:	c3                   	ret

008006dc <strnlen>:
  8006dc:	55                   	push   %ebp
  8006dd:	89 e5                	mov    %esp,%ebp
  8006df:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8006ea:	eb 03                	jmp    8006ef <strnlen+0x13>
  8006ec:	83 c0 01             	add    $0x1,%eax
  8006ef:	39 d0                	cmp    %edx,%eax
  8006f1:	74 08                	je     8006fb <strnlen+0x1f>
  8006f3:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006f7:	75 f3                	jne    8006ec <strnlen+0x10>
  8006f9:	89 c2                	mov    %eax,%edx
  8006fb:	89 d0                	mov    %edx,%eax
  8006fd:	5d                   	pop    %ebp
  8006fe:	c3                   	ret

008006ff <strcpy>:
  8006ff:	55                   	push   %ebp
  800700:	89 e5                	mov    %esp,%ebp
  800702:	53                   	push   %ebx
  800703:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800706:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800709:	b8 00 00 00 00       	mov    $0x0,%eax
  80070e:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800712:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800715:	83 c0 01             	add    $0x1,%eax
  800718:	84 d2                	test   %dl,%dl
  80071a:	75 f2                	jne    80070e <strcpy+0xf>
  80071c:	89 c8                	mov    %ecx,%eax
  80071e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800721:	c9                   	leave
  800722:	c3                   	ret

00800723 <strcat>:
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	53                   	push   %ebx
  800727:	83 ec 10             	sub    $0x10,%esp
  80072a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80072d:	53                   	push   %ebx
  80072e:	e8 91 ff ff ff       	call   8006c4 <strlen>
  800733:	83 c4 08             	add    $0x8,%esp
  800736:	ff 75 0c             	push   0xc(%ebp)
  800739:	01 d8                	add    %ebx,%eax
  80073b:	50                   	push   %eax
  80073c:	e8 be ff ff ff       	call   8006ff <strcpy>
  800741:	89 d8                	mov    %ebx,%eax
  800743:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800746:	c9                   	leave
  800747:	c3                   	ret

00800748 <strncpy>:
  800748:	55                   	push   %ebp
  800749:	89 e5                	mov    %esp,%ebp
  80074b:	56                   	push   %esi
  80074c:	53                   	push   %ebx
  80074d:	8b 75 08             	mov    0x8(%ebp),%esi
  800750:	8b 55 0c             	mov    0xc(%ebp),%edx
  800753:	89 f3                	mov    %esi,%ebx
  800755:	03 5d 10             	add    0x10(%ebp),%ebx
  800758:	89 f0                	mov    %esi,%eax
  80075a:	eb 0f                	jmp    80076b <strncpy+0x23>
  80075c:	83 c0 01             	add    $0x1,%eax
  80075f:	0f b6 0a             	movzbl (%edx),%ecx
  800762:	88 48 ff             	mov    %cl,-0x1(%eax)
  800765:	80 f9 01             	cmp    $0x1,%cl
  800768:	83 da ff             	sbb    $0xffffffff,%edx
  80076b:	39 d8                	cmp    %ebx,%eax
  80076d:	75 ed                	jne    80075c <strncpy+0x14>
  80076f:	89 f0                	mov    %esi,%eax
  800771:	5b                   	pop    %ebx
  800772:	5e                   	pop    %esi
  800773:	5d                   	pop    %ebp
  800774:	c3                   	ret

00800775 <strlcpy>:
  800775:	55                   	push   %ebp
  800776:	89 e5                	mov    %esp,%ebp
  800778:	56                   	push   %esi
  800779:	53                   	push   %ebx
  80077a:	8b 75 08             	mov    0x8(%ebp),%esi
  80077d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800780:	8b 55 10             	mov    0x10(%ebp),%edx
  800783:	89 f0                	mov    %esi,%eax
  800785:	85 d2                	test   %edx,%edx
  800787:	74 21                	je     8007aa <strlcpy+0x35>
  800789:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  80078d:	89 f2                	mov    %esi,%edx
  80078f:	eb 09                	jmp    80079a <strlcpy+0x25>
  800791:	83 c1 01             	add    $0x1,%ecx
  800794:	83 c2 01             	add    $0x1,%edx
  800797:	88 5a ff             	mov    %bl,-0x1(%edx)
  80079a:	39 c2                	cmp    %eax,%edx
  80079c:	74 09                	je     8007a7 <strlcpy+0x32>
  80079e:	0f b6 19             	movzbl (%ecx),%ebx
  8007a1:	84 db                	test   %bl,%bl
  8007a3:	75 ec                	jne    800791 <strlcpy+0x1c>
  8007a5:	89 d0                	mov    %edx,%eax
  8007a7:	c6 00 00             	movb   $0x0,(%eax)
  8007aa:	29 f0                	sub    %esi,%eax
  8007ac:	5b                   	pop    %ebx
  8007ad:	5e                   	pop    %esi
  8007ae:	5d                   	pop    %ebp
  8007af:	c3                   	ret

008007b0 <strcmp>:
  8007b0:	55                   	push   %ebp
  8007b1:	89 e5                	mov    %esp,%ebp
  8007b3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007b9:	eb 06                	jmp    8007c1 <strcmp+0x11>
  8007bb:	83 c1 01             	add    $0x1,%ecx
  8007be:	83 c2 01             	add    $0x1,%edx
  8007c1:	0f b6 01             	movzbl (%ecx),%eax
  8007c4:	84 c0                	test   %al,%al
  8007c6:	74 04                	je     8007cc <strcmp+0x1c>
  8007c8:	3a 02                	cmp    (%edx),%al
  8007ca:	74 ef                	je     8007bb <strcmp+0xb>
  8007cc:	0f b6 c0             	movzbl %al,%eax
  8007cf:	0f b6 12             	movzbl (%edx),%edx
  8007d2:	29 d0                	sub    %edx,%eax
  8007d4:	5d                   	pop    %ebp
  8007d5:	c3                   	ret

008007d6 <strncmp>:
  8007d6:	55                   	push   %ebp
  8007d7:	89 e5                	mov    %esp,%ebp
  8007d9:	53                   	push   %ebx
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007e0:	8b 55 10             	mov    0x10(%ebp),%edx
  8007e3:	eb 09                	jmp    8007ee <strncmp+0x18>
  8007e5:	83 ea 01             	sub    $0x1,%edx
  8007e8:	83 c0 01             	add    $0x1,%eax
  8007eb:	83 c1 01             	add    $0x1,%ecx
  8007ee:	85 d2                	test   %edx,%edx
  8007f0:	74 18                	je     80080a <strncmp+0x34>
  8007f2:	0f b6 18             	movzbl (%eax),%ebx
  8007f5:	84 db                	test   %bl,%bl
  8007f7:	74 04                	je     8007fd <strncmp+0x27>
  8007f9:	3a 19                	cmp    (%ecx),%bl
  8007fb:	74 e8                	je     8007e5 <strncmp+0xf>
  8007fd:	0f b6 00             	movzbl (%eax),%eax
  800800:	0f b6 11             	movzbl (%ecx),%edx
  800803:	29 d0                	sub    %edx,%eax
  800805:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800808:	c9                   	leave
  800809:	c3                   	ret
  80080a:	b8 00 00 00 00       	mov    $0x0,%eax
  80080f:	eb f4                	jmp    800805 <strncmp+0x2f>

00800811 <strchr>:
  800811:	55                   	push   %ebp
  800812:	89 e5                	mov    %esp,%ebp
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80081b:	eb 03                	jmp    800820 <strchr+0xf>
  80081d:	83 c0 01             	add    $0x1,%eax
  800820:	0f b6 10             	movzbl (%eax),%edx
  800823:	84 d2                	test   %dl,%dl
  800825:	74 06                	je     80082d <strchr+0x1c>
  800827:	38 ca                	cmp    %cl,%dl
  800829:	75 f2                	jne    80081d <strchr+0xc>
  80082b:	eb 05                	jmp    800832 <strchr+0x21>
  80082d:	b8 00 00 00 00       	mov    $0x0,%eax
  800832:	5d                   	pop    %ebp
  800833:	c3                   	ret

00800834 <strfind>:
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80083e:	0f b6 10             	movzbl (%eax),%edx
  800841:	38 ca                	cmp    %cl,%dl
  800843:	74 09                	je     80084e <strfind+0x1a>
  800845:	84 d2                	test   %dl,%dl
  800847:	74 05                	je     80084e <strfind+0x1a>
  800849:	83 c0 01             	add    $0x1,%eax
  80084c:	eb f0                	jmp    80083e <strfind+0xa>
  80084e:	5d                   	pop    %ebp
  80084f:	c3                   	ret

00800850 <memset>:
  800850:	55                   	push   %ebp
  800851:	89 e5                	mov    %esp,%ebp
  800853:	57                   	push   %edi
  800854:	8b 55 08             	mov    0x8(%ebp),%edx
  800857:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80085a:	85 c9                	test   %ecx,%ecx
  80085c:	74 24                	je     800882 <memset+0x32>
  80085e:	89 d0                	mov    %edx,%eax
  800860:	09 c8                	or     %ecx,%eax
  800862:	a8 03                	test   $0x3,%al
  800864:	75 14                	jne    80087a <memset+0x2a>
  800866:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  80086a:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800870:	c1 e9 02             	shr    $0x2,%ecx
  800873:	89 d7                	mov    %edx,%edi
  800875:	fc                   	cld
  800876:	f3 ab                	rep stos %eax,%es:(%edi)
  800878:	eb 08                	jmp    800882 <memset+0x32>
  80087a:	89 d7                	mov    %edx,%edi
  80087c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80087f:	fc                   	cld
  800880:	f3 aa                	rep stos %al,%es:(%edi)
  800882:	89 d0                	mov    %edx,%eax
  800884:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800887:	c9                   	leave
  800888:	c3                   	ret

00800889 <memmove>:
  800889:	55                   	push   %ebp
  80088a:	89 e5                	mov    %esp,%ebp
  80088c:	57                   	push   %edi
  80088d:	56                   	push   %esi
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	8b 75 0c             	mov    0xc(%ebp),%esi
  800894:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800897:	39 c6                	cmp    %eax,%esi
  800899:	73 32                	jae    8008cd <memmove+0x44>
  80089b:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  80089e:	39 d0                	cmp    %edx,%eax
  8008a0:	73 2b                	jae    8008cd <memmove+0x44>
  8008a2:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008a5:	89 fe                	mov    %edi,%esi
  8008a7:	09 ce                	or     %ecx,%esi
  8008a9:	09 d6                	or     %edx,%esi
  8008ab:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008b1:	75 0e                	jne    8008c1 <memmove+0x38>
  8008b3:	83 ef 04             	sub    $0x4,%edi
  8008b6:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008b9:	c1 e9 02             	shr    $0x2,%ecx
  8008bc:	fd                   	std
  8008bd:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008bf:	eb 09                	jmp    8008ca <memmove+0x41>
  8008c1:	83 ef 01             	sub    $0x1,%edi
  8008c4:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008c7:	fd                   	std
  8008c8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008ca:	fc                   	cld
  8008cb:	eb 1a                	jmp    8008e7 <memmove+0x5e>
  8008cd:	89 c2                	mov    %eax,%edx
  8008cf:	09 ca                	or     %ecx,%edx
  8008d1:	09 f2                	or     %esi,%edx
  8008d3:	f6 c2 03             	test   $0x3,%dl
  8008d6:	75 0a                	jne    8008e2 <memmove+0x59>
  8008d8:	c1 e9 02             	shr    $0x2,%ecx
  8008db:	89 c7                	mov    %eax,%edi
  8008dd:	fc                   	cld
  8008de:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008e0:	eb 05                	jmp    8008e7 <memmove+0x5e>
  8008e2:	89 c7                	mov    %eax,%edi
  8008e4:	fc                   	cld
  8008e5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008e7:	5e                   	pop    %esi
  8008e8:	5f                   	pop    %edi
  8008e9:	5d                   	pop    %ebp
  8008ea:	c3                   	ret

008008eb <memcpy>:
  8008eb:	55                   	push   %ebp
  8008ec:	89 e5                	mov    %esp,%ebp
  8008ee:	83 ec 0c             	sub    $0xc,%esp
  8008f1:	ff 75 10             	push   0x10(%ebp)
  8008f4:	ff 75 0c             	push   0xc(%ebp)
  8008f7:	ff 75 08             	push   0x8(%ebp)
  8008fa:	e8 8a ff ff ff       	call   800889 <memmove>
  8008ff:	c9                   	leave
  800900:	c3                   	ret

00800901 <memcmp>:
  800901:	55                   	push   %ebp
  800902:	89 e5                	mov    %esp,%ebp
  800904:	56                   	push   %esi
  800905:	53                   	push   %ebx
  800906:	8b 45 08             	mov    0x8(%ebp),%eax
  800909:	8b 55 0c             	mov    0xc(%ebp),%edx
  80090c:	89 c6                	mov    %eax,%esi
  80090e:	03 75 10             	add    0x10(%ebp),%esi
  800911:	eb 06                	jmp    800919 <memcmp+0x18>
  800913:	83 c0 01             	add    $0x1,%eax
  800916:	83 c2 01             	add    $0x1,%edx
  800919:	39 f0                	cmp    %esi,%eax
  80091b:	74 14                	je     800931 <memcmp+0x30>
  80091d:	0f b6 08             	movzbl (%eax),%ecx
  800920:	0f b6 1a             	movzbl (%edx),%ebx
  800923:	38 d9                	cmp    %bl,%cl
  800925:	74 ec                	je     800913 <memcmp+0x12>
  800927:	0f b6 c1             	movzbl %cl,%eax
  80092a:	0f b6 db             	movzbl %bl,%ebx
  80092d:	29 d8                	sub    %ebx,%eax
  80092f:	eb 05                	jmp    800936 <memcmp+0x35>
  800931:	b8 00 00 00 00       	mov    $0x0,%eax
  800936:	5b                   	pop    %ebx
  800937:	5e                   	pop    %esi
  800938:	5d                   	pop    %ebp
  800939:	c3                   	ret

0080093a <memfind>:
  80093a:	55                   	push   %ebp
  80093b:	89 e5                	mov    %esp,%ebp
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800943:	89 c2                	mov    %eax,%edx
  800945:	03 55 10             	add    0x10(%ebp),%edx
  800948:	eb 03                	jmp    80094d <memfind+0x13>
  80094a:	83 c0 01             	add    $0x1,%eax
  80094d:	39 d0                	cmp    %edx,%eax
  80094f:	73 04                	jae    800955 <memfind+0x1b>
  800951:	38 08                	cmp    %cl,(%eax)
  800953:	75 f5                	jne    80094a <memfind+0x10>
  800955:	5d                   	pop    %ebp
  800956:	c3                   	ret

00800957 <strtol>:
  800957:	55                   	push   %ebp
  800958:	89 e5                	mov    %esp,%ebp
  80095a:	57                   	push   %edi
  80095b:	56                   	push   %esi
  80095c:	53                   	push   %ebx
  80095d:	8b 55 08             	mov    0x8(%ebp),%edx
  800960:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800963:	eb 03                	jmp    800968 <strtol+0x11>
  800965:	83 c2 01             	add    $0x1,%edx
  800968:	0f b6 02             	movzbl (%edx),%eax
  80096b:	3c 20                	cmp    $0x20,%al
  80096d:	74 f6                	je     800965 <strtol+0xe>
  80096f:	3c 09                	cmp    $0x9,%al
  800971:	74 f2                	je     800965 <strtol+0xe>
  800973:	3c 2b                	cmp    $0x2b,%al
  800975:	74 2a                	je     8009a1 <strtol+0x4a>
  800977:	bf 00 00 00 00       	mov    $0x0,%edi
  80097c:	3c 2d                	cmp    $0x2d,%al
  80097e:	74 2b                	je     8009ab <strtol+0x54>
  800980:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800986:	75 0f                	jne    800997 <strtol+0x40>
  800988:	80 3a 30             	cmpb   $0x30,(%edx)
  80098b:	74 28                	je     8009b5 <strtol+0x5e>
  80098d:	85 db                	test   %ebx,%ebx
  80098f:	b8 0a 00 00 00       	mov    $0xa,%eax
  800994:	0f 44 d8             	cmove  %eax,%ebx
  800997:	b9 00 00 00 00       	mov    $0x0,%ecx
  80099c:	89 5d 10             	mov    %ebx,0x10(%ebp)
  80099f:	eb 46                	jmp    8009e7 <strtol+0x90>
  8009a1:	83 c2 01             	add    $0x1,%edx
  8009a4:	bf 00 00 00 00       	mov    $0x0,%edi
  8009a9:	eb d5                	jmp    800980 <strtol+0x29>
  8009ab:	83 c2 01             	add    $0x1,%edx
  8009ae:	bf 01 00 00 00       	mov    $0x1,%edi
  8009b3:	eb cb                	jmp    800980 <strtol+0x29>
  8009b5:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009b9:	74 0e                	je     8009c9 <strtol+0x72>
  8009bb:	85 db                	test   %ebx,%ebx
  8009bd:	75 d8                	jne    800997 <strtol+0x40>
  8009bf:	83 c2 01             	add    $0x1,%edx
  8009c2:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009c7:	eb ce                	jmp    800997 <strtol+0x40>
  8009c9:	83 c2 02             	add    $0x2,%edx
  8009cc:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009d1:	eb c4                	jmp    800997 <strtol+0x40>
  8009d3:	0f be c0             	movsbl %al,%eax
  8009d6:	83 e8 30             	sub    $0x30,%eax
  8009d9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009dc:	7d 3a                	jge    800a18 <strtol+0xc1>
  8009de:	83 c2 01             	add    $0x1,%edx
  8009e1:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009e5:	01 c1                	add    %eax,%ecx
  8009e7:	0f b6 02             	movzbl (%edx),%eax
  8009ea:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009ed:	89 f3                	mov    %esi,%ebx
  8009ef:	80 fb 09             	cmp    $0x9,%bl
  8009f2:	76 df                	jbe    8009d3 <strtol+0x7c>
  8009f4:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009f7:	89 f3                	mov    %esi,%ebx
  8009f9:	80 fb 19             	cmp    $0x19,%bl
  8009fc:	77 08                	ja     800a06 <strtol+0xaf>
  8009fe:	0f be c0             	movsbl %al,%eax
  800a01:	83 e8 57             	sub    $0x57,%eax
  800a04:	eb d3                	jmp    8009d9 <strtol+0x82>
  800a06:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a09:	89 f3                	mov    %esi,%ebx
  800a0b:	80 fb 19             	cmp    $0x19,%bl
  800a0e:	77 08                	ja     800a18 <strtol+0xc1>
  800a10:	0f be c0             	movsbl %al,%eax
  800a13:	83 e8 37             	sub    $0x37,%eax
  800a16:	eb c1                	jmp    8009d9 <strtol+0x82>
  800a18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a1c:	74 05                	je     800a23 <strtol+0xcc>
  800a1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a21:	89 10                	mov    %edx,(%eax)
  800a23:	89 c8                	mov    %ecx,%eax
  800a25:	f7 d8                	neg    %eax
  800a27:	85 ff                	test   %edi,%edi
  800a29:	0f 45 c8             	cmovne %eax,%ecx
  800a2c:	89 c8                	mov    %ecx,%eax
  800a2e:	5b                   	pop    %ebx
  800a2f:	5e                   	pop    %esi
  800a30:	5f                   	pop    %edi
  800a31:	5d                   	pop    %ebp
  800a32:	c3                   	ret

00800a33 <syscall>:
  800a33:	55                   	push   %ebp
  800a34:	89 e5                	mov    %esp,%ebp
  800a36:	57                   	push   %edi
  800a37:	56                   	push   %esi
  800a38:	53                   	push   %ebx
  800a39:	83 ec 1c             	sub    $0x1c,%esp
  800a3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a3f:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a42:	89 ca                	mov    %ecx,%edx
  800a44:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a47:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a4a:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a4d:	8b 75 14             	mov    0x14(%ebp),%esi
  800a50:	cd 30                	int    $0x30
  800a52:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a56:	74 04                	je     800a5c <syscall+0x29>
  800a58:	85 c0                	test   %eax,%eax
  800a5a:	7f 08                	jg     800a64 <syscall+0x31>
  800a5c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a5f:	5b                   	pop    %ebx
  800a60:	5e                   	pop    %esi
  800a61:	5f                   	pop    %edi
  800a62:	5d                   	pop    %ebp
  800a63:	c3                   	ret
  800a64:	83 ec 0c             	sub    $0xc,%esp
  800a67:	50                   	push   %eax
  800a68:	ff 75 e0             	push   -0x20(%ebp)
  800a6b:	68 46 15 80 00       	push   $0x801546
  800a70:	6a 1e                	push   $0x1e
  800a72:	68 63 15 80 00       	push   $0x801563
  800a77:	e8 73 06 00 00       	call   8010ef <_panic>

00800a7c <sys_cputs>:
  800a7c:	55                   	push   %ebp
  800a7d:	89 e5                	mov    %esp,%ebp
  800a7f:	83 ec 08             	sub    $0x8,%esp
  800a82:	6a 00                	push   $0x0
  800a84:	6a 00                	push   $0x0
  800a86:	6a 00                	push   $0x0
  800a88:	ff 75 0c             	push   0xc(%ebp)
  800a8b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a8e:	ba 00 00 00 00       	mov    $0x0,%edx
  800a93:	b8 00 00 00 00       	mov    $0x0,%eax
  800a98:	e8 96 ff ff ff       	call   800a33 <syscall>
  800a9d:	83 c4 10             	add    $0x10,%esp
  800aa0:	c9                   	leave
  800aa1:	c3                   	ret

00800aa2 <sys_cgetc>:
  800aa2:	55                   	push   %ebp
  800aa3:	89 e5                	mov    %esp,%ebp
  800aa5:	83 ec 08             	sub    $0x8,%esp
  800aa8:	6a 00                	push   $0x0
  800aaa:	6a 00                	push   $0x0
  800aac:	6a 00                	push   $0x0
  800aae:	6a 00                	push   $0x0
  800ab0:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ab5:	ba 00 00 00 00       	mov    $0x0,%edx
  800aba:	b8 01 00 00 00       	mov    $0x1,%eax
  800abf:	e8 6f ff ff ff       	call   800a33 <syscall>
  800ac4:	c9                   	leave
  800ac5:	c3                   	ret

00800ac6 <sys_env_destroy>:
  800ac6:	55                   	push   %ebp
  800ac7:	89 e5                	mov    %esp,%ebp
  800ac9:	83 ec 08             	sub    $0x8,%esp
  800acc:	6a 00                	push   $0x0
  800ace:	6a 00                	push   $0x0
  800ad0:	6a 00                	push   $0x0
  800ad2:	6a 00                	push   $0x0
  800ad4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ad7:	ba 01 00 00 00       	mov    $0x1,%edx
  800adc:	b8 03 00 00 00       	mov    $0x3,%eax
  800ae1:	e8 4d ff ff ff       	call   800a33 <syscall>
  800ae6:	c9                   	leave
  800ae7:	c3                   	ret

00800ae8 <sys_getenvid>:
  800ae8:	55                   	push   %ebp
  800ae9:	89 e5                	mov    %esp,%ebp
  800aeb:	83 ec 08             	sub    $0x8,%esp
  800aee:	6a 00                	push   $0x0
  800af0:	6a 00                	push   $0x0
  800af2:	6a 00                	push   $0x0
  800af4:	6a 00                	push   $0x0
  800af6:	b9 00 00 00 00       	mov    $0x0,%ecx
  800afb:	ba 00 00 00 00       	mov    $0x0,%edx
  800b00:	b8 02 00 00 00       	mov    $0x2,%eax
  800b05:	e8 29 ff ff ff       	call   800a33 <syscall>
  800b0a:	c9                   	leave
  800b0b:	c3                   	ret

00800b0c <sys_yield>:
  800b0c:	55                   	push   %ebp
  800b0d:	89 e5                	mov    %esp,%ebp
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	6a 00                	push   $0x0
  800b14:	6a 00                	push   $0x0
  800b16:	6a 00                	push   $0x0
  800b18:	6a 00                	push   $0x0
  800b1a:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b1f:	ba 00 00 00 00       	mov    $0x0,%edx
  800b24:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b29:	e8 05 ff ff ff       	call   800a33 <syscall>
  800b2e:	83 c4 10             	add    $0x10,%esp
  800b31:	c9                   	leave
  800b32:	c3                   	ret

00800b33 <sys_page_alloc>:
  800b33:	55                   	push   %ebp
  800b34:	89 e5                	mov    %esp,%ebp
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	6a 00                	push   $0x0
  800b3b:	6a 00                	push   $0x0
  800b3d:	ff 75 10             	push   0x10(%ebp)
  800b40:	ff 75 0c             	push   0xc(%ebp)
  800b43:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b46:	ba 01 00 00 00       	mov    $0x1,%edx
  800b4b:	b8 04 00 00 00       	mov    $0x4,%eax
  800b50:	e8 de fe ff ff       	call   800a33 <syscall>
  800b55:	c9                   	leave
  800b56:	c3                   	ret

00800b57 <sys_page_map>:
  800b57:	55                   	push   %ebp
  800b58:	89 e5                	mov    %esp,%ebp
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	ff 75 18             	push   0x18(%ebp)
  800b60:	ff 75 14             	push   0x14(%ebp)
  800b63:	ff 75 10             	push   0x10(%ebp)
  800b66:	ff 75 0c             	push   0xc(%ebp)
  800b69:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b6c:	ba 01 00 00 00       	mov    $0x1,%edx
  800b71:	b8 05 00 00 00       	mov    $0x5,%eax
  800b76:	e8 b8 fe ff ff       	call   800a33 <syscall>
  800b7b:	c9                   	leave
  800b7c:	c3                   	ret

00800b7d <sys_page_unmap>:
  800b7d:	55                   	push   %ebp
  800b7e:	89 e5                	mov    %esp,%ebp
  800b80:	83 ec 08             	sub    $0x8,%esp
  800b83:	6a 00                	push   $0x0
  800b85:	6a 00                	push   $0x0
  800b87:	6a 00                	push   $0x0
  800b89:	ff 75 0c             	push   0xc(%ebp)
  800b8c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8f:	ba 01 00 00 00       	mov    $0x1,%edx
  800b94:	b8 06 00 00 00       	mov    $0x6,%eax
  800b99:	e8 95 fe ff ff       	call   800a33 <syscall>
  800b9e:	c9                   	leave
  800b9f:	c3                   	ret

00800ba0 <sys_env_set_status>:
  800ba0:	55                   	push   %ebp
  800ba1:	89 e5                	mov    %esp,%ebp
  800ba3:	83 ec 08             	sub    $0x8,%esp
  800ba6:	6a 00                	push   $0x0
  800ba8:	6a 00                	push   $0x0
  800baa:	6a 00                	push   $0x0
  800bac:	ff 75 0c             	push   0xc(%ebp)
  800baf:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bb2:	ba 01 00 00 00       	mov    $0x1,%edx
  800bb7:	b8 08 00 00 00       	mov    $0x8,%eax
  800bbc:	e8 72 fe ff ff       	call   800a33 <syscall>
  800bc1:	c9                   	leave
  800bc2:	c3                   	ret

00800bc3 <sys_env_set_pgfault_upcall>:
  800bc3:	55                   	push   %ebp
  800bc4:	89 e5                	mov    %esp,%ebp
  800bc6:	83 ec 08             	sub    $0x8,%esp
  800bc9:	6a 00                	push   $0x0
  800bcb:	6a 00                	push   $0x0
  800bcd:	6a 00                	push   $0x0
  800bcf:	ff 75 0c             	push   0xc(%ebp)
  800bd2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd5:	ba 01 00 00 00       	mov    $0x1,%edx
  800bda:	b8 09 00 00 00       	mov    $0x9,%eax
  800bdf:	e8 4f fe ff ff       	call   800a33 <syscall>
  800be4:	c9                   	leave
  800be5:	c3                   	ret

00800be6 <sys_ipc_try_send>:
  800be6:	55                   	push   %ebp
  800be7:	89 e5                	mov    %esp,%ebp
  800be9:	83 ec 08             	sub    $0x8,%esp
  800bec:	6a 00                	push   $0x0
  800bee:	ff 75 14             	push   0x14(%ebp)
  800bf1:	ff 75 10             	push   0x10(%ebp)
  800bf4:	ff 75 0c             	push   0xc(%ebp)
  800bf7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bfa:	ba 00 00 00 00       	mov    $0x0,%edx
  800bff:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c04:	e8 2a fe ff ff       	call   800a33 <syscall>
  800c09:	c9                   	leave
  800c0a:	c3                   	ret

00800c0b <sys_ipc_recv>:
  800c0b:	55                   	push   %ebp
  800c0c:	89 e5                	mov    %esp,%ebp
  800c0e:	83 ec 08             	sub    $0x8,%esp
  800c11:	6a 00                	push   $0x0
  800c13:	6a 00                	push   $0x0
  800c15:	6a 00                	push   $0x0
  800c17:	6a 00                	push   $0x0
  800c19:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c1c:	ba 01 00 00 00       	mov    $0x1,%edx
  800c21:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c26:	e8 08 fe ff ff       	call   800a33 <syscall>
  800c2b:	c9                   	leave
  800c2c:	c3                   	ret

00800c2d <sys_env_get_priority>:
  800c2d:	55                   	push   %ebp
  800c2e:	89 e5                	mov    %esp,%ebp
  800c30:	83 ec 08             	sub    $0x8,%esp
  800c33:	6a 00                	push   $0x0
  800c35:	6a 00                	push   $0x0
  800c37:	6a 00                	push   $0x0
  800c39:	6a 00                	push   $0x0
  800c3b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c3e:	ba 00 00 00 00       	mov    $0x0,%edx
  800c43:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c48:	e8 e6 fd ff ff       	call   800a33 <syscall>
  800c4d:	c9                   	leave
  800c4e:	c3                   	ret

00800c4f <sys_env_set_priority>:
  800c4f:	55                   	push   %ebp
  800c50:	89 e5                	mov    %esp,%ebp
  800c52:	83 ec 08             	sub    $0x8,%esp
  800c55:	6a 00                	push   $0x0
  800c57:	6a 00                	push   $0x0
  800c59:	6a 00                	push   $0x0
  800c5b:	ff 75 0c             	push   0xc(%ebp)
  800c5e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c61:	ba 00 00 00 00       	mov    $0x0,%edx
  800c66:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c6b:	e8 c3 fd ff ff       	call   800a33 <syscall>
  800c70:	c9                   	leave
  800c71:	c3                   	ret

00800c72 <duppage>:
  800c72:	55                   	push   %ebp
  800c73:	89 e5                	mov    %esp,%ebp
  800c75:	56                   	push   %esi
  800c76:	53                   	push   %ebx
  800c77:	89 c1                	mov    %eax,%ecx
  800c79:	89 d6                	mov    %edx,%esi
  800c7b:	c1 e6 0c             	shl    $0xc,%esi
  800c7e:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800c85:	89 d0                	mov    %edx,%eax
  800c87:	f7 d0                	not    %eax
  800c89:	a8 05                	test   $0x5,%al
  800c8b:	75 5a                	jne    800ce7 <duppage+0x75>
  800c8d:	89 d0                	mov    %edx,%eax
  800c8f:	83 e0 18             	and    $0x18,%eax
  800c92:	83 f8 01             	cmp    $0x1,%eax
  800c95:	19 c0                	sbb    %eax,%eax
  800c97:	83 e0 e8             	and    $0xffffffe8,%eax
  800c9a:	83 c0 1d             	add    $0x1d,%eax
  800c9d:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800ca3:	74 68                	je     800d0d <duppage+0x9b>
  800ca5:	80 cc 08             	or     $0x8,%ah
  800ca8:	89 c3                	mov    %eax,%ebx
  800caa:	83 ec 0c             	sub    $0xc,%esp
  800cad:	53                   	push   %ebx
  800cae:	56                   	push   %esi
  800caf:	51                   	push   %ecx
  800cb0:	56                   	push   %esi
  800cb1:	6a 00                	push   $0x0
  800cb3:	e8 9f fe ff ff       	call   800b57 <sys_page_map>
  800cb8:	83 c4 20             	add    $0x20,%esp
  800cbb:	85 c0                	test   %eax,%eax
  800cbd:	78 3c                	js     800cfb <duppage+0x89>
  800cbf:	83 ec 0c             	sub    $0xc,%esp
  800cc2:	53                   	push   %ebx
  800cc3:	56                   	push   %esi
  800cc4:	6a 00                	push   $0x0
  800cc6:	56                   	push   %esi
  800cc7:	6a 00                	push   $0x0
  800cc9:	e8 89 fe ff ff       	call   800b57 <sys_page_map>
  800cce:	83 c4 20             	add    $0x20,%esp
  800cd1:	85 c0                	test   %eax,%eax
  800cd3:	79 4d                	jns    800d22 <duppage+0xb0>
  800cd5:	50                   	push   %eax
  800cd6:	68 00 18 80 00       	push   $0x801800
  800cdb:	6a 57                	push   $0x57
  800cdd:	68 71 15 80 00       	push   $0x801571
  800ce2:	e8 08 04 00 00       	call   8010ef <_panic>
  800ce7:	83 ec 04             	sub    $0x4,%esp
  800cea:	68 a4 17 80 00       	push   $0x8017a4
  800cef:	6a 47                	push   $0x47
  800cf1:	68 71 15 80 00       	push   $0x801571
  800cf6:	e8 f4 03 00 00       	call   8010ef <_panic>
  800cfb:	50                   	push   %eax
  800cfc:	68 d4 17 80 00       	push   $0x8017d4
  800d01:	6a 53                	push   $0x53
  800d03:	68 71 15 80 00       	push   $0x801571
  800d08:	e8 e2 03 00 00       	call   8010ef <_panic>
  800d0d:	83 ec 0c             	sub    $0xc,%esp
  800d10:	50                   	push   %eax
  800d11:	56                   	push   %esi
  800d12:	51                   	push   %ecx
  800d13:	56                   	push   %esi
  800d14:	6a 00                	push   $0x0
  800d16:	e8 3c fe ff ff       	call   800b57 <sys_page_map>
  800d1b:	83 c4 20             	add    $0x20,%esp
  800d1e:	85 c0                	test   %eax,%eax
  800d20:	78 0c                	js     800d2e <duppage+0xbc>
  800d22:	b8 00 00 00 00       	mov    $0x0,%eax
  800d27:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d2a:	5b                   	pop    %ebx
  800d2b:	5e                   	pop    %esi
  800d2c:	5d                   	pop    %ebp
  800d2d:	c3                   	ret
  800d2e:	50                   	push   %eax
  800d2f:	68 28 18 80 00       	push   $0x801828
  800d34:	6a 5b                	push   $0x5b
  800d36:	68 71 15 80 00       	push   $0x801571
  800d3b:	e8 af 03 00 00       	call   8010ef <_panic>

00800d40 <dup_or_share>:
  800d40:	55                   	push   %ebp
  800d41:	89 e5                	mov    %esp,%ebp
  800d43:	57                   	push   %edi
  800d44:	56                   	push   %esi
  800d45:	53                   	push   %ebx
  800d46:	83 ec 0c             	sub    $0xc,%esp
  800d49:	89 c7                	mov    %eax,%edi
  800d4b:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d52:	a8 01                	test   $0x1,%al
  800d54:	74 33                	je     800d89 <dup_or_share+0x49>
  800d56:	89 d6                	mov    %edx,%esi
  800d58:	21 c1                	and    %eax,%ecx
  800d5a:	89 cb                	mov    %ecx,%ebx
  800d5c:	83 e3 02             	and    $0x2,%ebx
  800d5f:	89 da                	mov    %ebx,%edx
  800d61:	83 ca 18             	or     $0x18,%edx
  800d64:	a8 18                	test   $0x18,%al
  800d66:	0f 45 da             	cmovne %edx,%ebx
  800d69:	c1 e6 0c             	shl    $0xc,%esi
  800d6c:	83 e0 1a             	and    $0x1a,%eax
  800d6f:	83 f8 02             	cmp    $0x2,%eax
  800d72:	74 32                	je     800da6 <dup_or_share+0x66>
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	53                   	push   %ebx
  800d78:	56                   	push   %esi
  800d79:	57                   	push   %edi
  800d7a:	56                   	push   %esi
  800d7b:	6a 00                	push   $0x0
  800d7d:	e8 d5 fd ff ff       	call   800b57 <sys_page_map>
  800d82:	83 c4 20             	add    $0x20,%esp
  800d85:	85 c0                	test   %eax,%eax
  800d87:	78 08                	js     800d91 <dup_or_share+0x51>
  800d89:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800d8c:	5b                   	pop    %ebx
  800d8d:	5e                   	pop    %esi
  800d8e:	5f                   	pop    %edi
  800d8f:	5d                   	pop    %ebp
  800d90:	c3                   	ret
  800d91:	50                   	push   %eax
  800d92:	68 54 18 80 00       	push   $0x801854
  800d97:	68 84 00 00 00       	push   $0x84
  800d9c:	68 71 15 80 00       	push   $0x801571
  800da1:	e8 49 03 00 00       	call   8010ef <_panic>
  800da6:	83 ec 04             	sub    $0x4,%esp
  800da9:	53                   	push   %ebx
  800daa:	56                   	push   %esi
  800dab:	57                   	push   %edi
  800dac:	e8 82 fd ff ff       	call   800b33 <sys_page_alloc>
  800db1:	83 c4 10             	add    $0x10,%esp
  800db4:	85 c0                	test   %eax,%eax
  800db6:	78 57                	js     800e0f <dup_or_share+0xcf>
  800db8:	83 ec 0c             	sub    $0xc,%esp
  800dbb:	53                   	push   %ebx
  800dbc:	68 00 00 40 00       	push   $0x400000
  800dc1:	6a 00                	push   $0x0
  800dc3:	56                   	push   %esi
  800dc4:	57                   	push   %edi
  800dc5:	e8 8d fd ff ff       	call   800b57 <sys_page_map>
  800dca:	83 c4 20             	add    $0x20,%esp
  800dcd:	85 c0                	test   %eax,%eax
  800dcf:	78 53                	js     800e24 <dup_or_share+0xe4>
  800dd1:	83 ec 04             	sub    $0x4,%esp
  800dd4:	68 00 10 00 00       	push   $0x1000
  800dd9:	56                   	push   %esi
  800dda:	68 00 00 40 00       	push   $0x400000
  800ddf:	e8 a5 fa ff ff       	call   800889 <memmove>
  800de4:	83 c4 08             	add    $0x8,%esp
  800de7:	68 00 00 40 00       	push   $0x400000
  800dec:	6a 00                	push   $0x0
  800dee:	e8 8a fd ff ff       	call   800b7d <sys_page_unmap>
  800df3:	83 c4 10             	add    $0x10,%esp
  800df6:	85 c0                	test   %eax,%eax
  800df8:	79 8f                	jns    800d89 <dup_or_share+0x49>
  800dfa:	50                   	push   %eax
  800dfb:	68 bb 15 80 00       	push   $0x8015bb
  800e00:	68 8d 00 00 00       	push   $0x8d
  800e05:	68 71 15 80 00       	push   $0x801571
  800e0a:	e8 e0 02 00 00       	call   8010ef <_panic>
  800e0f:	50                   	push   %eax
  800e10:	68 74 18 80 00       	push   $0x801874
  800e15:	68 88 00 00 00       	push   $0x88
  800e1a:	68 71 15 80 00       	push   $0x801571
  800e1f:	e8 cb 02 00 00       	call   8010ef <_panic>
  800e24:	50                   	push   %eax
  800e25:	68 54 18 80 00       	push   $0x801854
  800e2a:	68 8a 00 00 00       	push   $0x8a
  800e2f:	68 71 15 80 00       	push   $0x801571
  800e34:	e8 b6 02 00 00       	call   8010ef <_panic>

00800e39 <pgfault>:
  800e39:	55                   	push   %ebp
  800e3a:	89 e5                	mov    %esp,%ebp
  800e3c:	53                   	push   %ebx
  800e3d:	83 ec 08             	sub    $0x8,%esp
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	8b 18                	mov    (%eax),%ebx
  800e45:	89 d8                	mov    %ebx,%eax
  800e47:	c1 e8 0c             	shr    $0xc,%eax
  800e4a:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e51:	6a 07                	push   $0x7
  800e53:	68 00 f0 7f 00       	push   $0x7ff000
  800e58:	6a 00                	push   $0x0
  800e5a:	e8 d4 fc ff ff       	call   800b33 <sys_page_alloc>
  800e5f:	83 c4 10             	add    $0x10,%esp
  800e62:	85 c0                	test   %eax,%eax
  800e64:	78 51                	js     800eb7 <pgfault+0x7e>
  800e66:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800e6c:	83 ec 04             	sub    $0x4,%esp
  800e6f:	68 00 10 00 00       	push   $0x1000
  800e74:	53                   	push   %ebx
  800e75:	68 00 f0 7f 00       	push   $0x7ff000
  800e7a:	e8 0a fa ff ff       	call   800889 <memmove>
  800e7f:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800e86:	53                   	push   %ebx
  800e87:	6a 00                	push   $0x0
  800e89:	68 00 f0 7f 00       	push   $0x7ff000
  800e8e:	6a 00                	push   $0x0
  800e90:	e8 c2 fc ff ff       	call   800b57 <sys_page_map>
  800e95:	83 c4 20             	add    $0x20,%esp
  800e98:	85 c0                	test   %eax,%eax
  800e9a:	78 2d                	js     800ec9 <pgfault+0x90>
  800e9c:	83 ec 08             	sub    $0x8,%esp
  800e9f:	68 00 f0 7f 00       	push   $0x7ff000
  800ea4:	6a 00                	push   $0x0
  800ea6:	e8 d2 fc ff ff       	call   800b7d <sys_page_unmap>
  800eab:	83 c4 10             	add    $0x10,%esp
  800eae:	85 c0                	test   %eax,%eax
  800eb0:	78 29                	js     800edb <pgfault+0xa2>
  800eb2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eb5:	c9                   	leave
  800eb6:	c3                   	ret
  800eb7:	50                   	push   %eax
  800eb8:	68 7c 15 80 00       	push   $0x80157c
  800ebd:	6a 27                	push   $0x27
  800ebf:	68 71 15 80 00       	push   $0x801571
  800ec4:	e8 26 02 00 00       	call   8010ef <_panic>
  800ec9:	50                   	push   %eax
  800eca:	68 98 15 80 00       	push   $0x801598
  800ecf:	6a 2c                	push   $0x2c
  800ed1:	68 71 15 80 00       	push   $0x801571
  800ed6:	e8 14 02 00 00       	call   8010ef <_panic>
  800edb:	50                   	push   %eax
  800edc:	68 b2 15 80 00       	push   $0x8015b2
  800ee1:	6a 2f                	push   $0x2f
  800ee3:	68 71 15 80 00       	push   $0x801571
  800ee8:	e8 02 02 00 00       	call   8010ef <_panic>

00800eed <fork_v0>:
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
  800ef0:	56                   	push   %esi
  800ef1:	53                   	push   %ebx
  800ef2:	b8 07 00 00 00       	mov    $0x7,%eax
  800ef7:	cd 30                	int    $0x30
  800ef9:	89 c6                	mov    %eax,%esi
  800efb:	85 c0                	test   %eax,%eax
  800efd:	78 20                	js     800f1f <fork_v0+0x32>
  800eff:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f04:	75 39                	jne    800f3f <fork_v0+0x52>
  800f06:	e8 dd fb ff ff       	call   800ae8 <sys_getenvid>
  800f0b:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f10:	c1 e0 07             	shl    $0x7,%eax
  800f13:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f18:	a3 04 20 80 00       	mov    %eax,0x802004
  800f1d:	eb 54                	jmp    800f73 <fork_v0+0x86>
  800f1f:	50                   	push   %eax
  800f20:	68 ce 15 80 00       	push   $0x8015ce
  800f25:	68 a2 00 00 00       	push   $0xa2
  800f2a:	68 71 15 80 00       	push   $0x801571
  800f2f:	e8 bb 01 00 00       	call   8010ef <_panic>
  800f34:	83 c3 01             	add    $0x1,%ebx
  800f37:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f3d:	74 22                	je     800f61 <fork_v0+0x74>
  800f3f:	89 d8                	mov    %ebx,%eax
  800f41:	c1 e8 0a             	shr    $0xa,%eax
  800f44:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f4b:	f7 d0                	not    %eax
  800f4d:	a8 05                	test   $0x5,%al
  800f4f:	75 e3                	jne    800f34 <fork_v0+0x47>
  800f51:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f56:	89 da                	mov    %ebx,%edx
  800f58:	89 f0                	mov    %esi,%eax
  800f5a:	e8 e1 fd ff ff       	call   800d40 <dup_or_share>
  800f5f:	eb d3                	jmp    800f34 <fork_v0+0x47>
  800f61:	83 ec 08             	sub    $0x8,%esp
  800f64:	6a 02                	push   $0x2
  800f66:	56                   	push   %esi
  800f67:	e8 34 fc ff ff       	call   800ba0 <sys_env_set_status>
  800f6c:	83 c4 10             	add    $0x10,%esp
  800f6f:	85 c0                	test   %eax,%eax
  800f71:	78 09                	js     800f7c <fork_v0+0x8f>
  800f73:	89 f0                	mov    %esi,%eax
  800f75:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f78:	5b                   	pop    %ebx
  800f79:	5e                   	pop    %esi
  800f7a:	5d                   	pop    %ebp
  800f7b:	c3                   	ret
  800f7c:	50                   	push   %eax
  800f7d:	68 de 15 80 00       	push   $0x8015de
  800f82:	68 b8 00 00 00       	push   $0xb8
  800f87:	68 71 15 80 00       	push   $0x801571
  800f8c:	e8 5e 01 00 00       	call   8010ef <_panic>

00800f91 <fork>:
  800f91:	55                   	push   %ebp
  800f92:	89 e5                	mov    %esp,%ebp
  800f94:	57                   	push   %edi
  800f95:	56                   	push   %esi
  800f96:	53                   	push   %ebx
  800f97:	83 ec 18             	sub    $0x18,%esp
  800f9a:	68 39 0e 80 00       	push   $0x800e39
  800f9f:	e8 91 01 00 00       	call   801135 <set_pgfault_handler>
  800fa4:	e8 3f fb ff ff       	call   800ae8 <sys_getenvid>
  800fa9:	89 04 24             	mov    %eax,(%esp)
  800fac:	e8 7c fc ff ff       	call   800c2d <sys_env_get_priority>
  800fb1:	89 c7                	mov    %eax,%edi
  800fb3:	b8 07 00 00 00       	mov    $0x7,%eax
  800fb8:	cd 30                	int    $0x30
  800fba:	89 c6                	mov    %eax,%esi
  800fbc:	83 c4 10             	add    $0x10,%esp
  800fbf:	85 c0                	test   %eax,%eax
  800fc1:	78 35                	js     800ff8 <fork+0x67>
  800fc3:	bb 00 00 00 00       	mov    $0x0,%ebx
  800fc8:	75 56                	jne    801020 <fork+0x8f>
  800fca:	e8 19 fb ff ff       	call   800ae8 <sys_getenvid>
  800fcf:	25 ff 03 00 00       	and    $0x3ff,%eax
  800fd4:	c1 e0 07             	shl    $0x7,%eax
  800fd7:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800fdc:	a3 04 20 80 00       	mov    %eax,0x802004
  800fe1:	e8 02 fb ff ff       	call   800ae8 <sys_getenvid>
  800fe6:	83 ec 08             	sub    $0x8,%esp
  800fe9:	57                   	push   %edi
  800fea:	50                   	push   %eax
  800feb:	e8 5f fc ff ff       	call   800c4f <sys_env_set_priority>
  800ff0:	83 c4 10             	add    $0x10,%esp
  800ff3:	e9 94 00 00 00       	jmp    80108c <fork+0xfb>
  800ff8:	50                   	push   %eax
  800ff9:	68 ce 15 80 00       	push   $0x8015ce
  800ffe:	68 d5 00 00 00       	push   $0xd5
  801003:	68 71 15 80 00       	push   $0x801571
  801008:	e8 e2 00 00 00       	call   8010ef <_panic>
  80100d:	83 c3 01             	add    $0x1,%ebx
  801010:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801016:	74 32                	je     80104a <fork+0xb9>
  801018:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  80101e:	74 ed                	je     80100d <fork+0x7c>
  801020:	89 d8                	mov    %ebx,%eax
  801022:	c1 e8 0a             	shr    $0xa,%eax
  801025:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  80102c:	f7 d0                	not    %eax
  80102e:	a8 05                	test   $0x5,%al
  801030:	75 db                	jne    80100d <fork+0x7c>
  801032:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801039:	f7 d0                	not    %eax
  80103b:	a8 05                	test   $0x5,%al
  80103d:	75 ce                	jne    80100d <fork+0x7c>
  80103f:	89 da                	mov    %ebx,%edx
  801041:	89 f0                	mov    %esi,%eax
  801043:	e8 2a fc ff ff       	call   800c72 <duppage>
  801048:	eb c3                	jmp    80100d <fork+0x7c>
  80104a:	83 ec 04             	sub    $0x4,%esp
  80104d:	6a 07                	push   $0x7
  80104f:	68 00 f0 bf ee       	push   $0xeebff000
  801054:	56                   	push   %esi
  801055:	e8 d9 fa ff ff       	call   800b33 <sys_page_alloc>
  80105a:	83 c4 10             	add    $0x10,%esp
  80105d:	85 c0                	test   %eax,%eax
  80105f:	78 35                	js     801096 <fork+0x105>
  801061:	a1 04 20 80 00       	mov    0x802004,%eax
  801066:	8b 40 64             	mov    0x64(%eax),%eax
  801069:	83 ec 08             	sub    $0x8,%esp
  80106c:	50                   	push   %eax
  80106d:	56                   	push   %esi
  80106e:	e8 50 fb ff ff       	call   800bc3 <sys_env_set_pgfault_upcall>
  801073:	83 c4 10             	add    $0x10,%esp
  801076:	85 c0                	test   %eax,%eax
  801078:	78 31                	js     8010ab <fork+0x11a>
  80107a:	83 ec 08             	sub    $0x8,%esp
  80107d:	6a 02                	push   $0x2
  80107f:	56                   	push   %esi
  801080:	e8 1b fb ff ff       	call   800ba0 <sys_env_set_status>
  801085:	83 c4 10             	add    $0x10,%esp
  801088:	85 c0                	test   %eax,%eax
  80108a:	78 34                	js     8010c0 <fork+0x12f>
  80108c:	89 f0                	mov    %esi,%eax
  80108e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801091:	5b                   	pop    %ebx
  801092:	5e                   	pop    %esi
  801093:	5f                   	pop    %edi
  801094:	5d                   	pop    %ebp
  801095:	c3                   	ret
  801096:	50                   	push   %eax
  801097:	68 98 18 80 00       	push   $0x801898
  80109c:	68 f3 00 00 00       	push   $0xf3
  8010a1:	68 71 15 80 00       	push   $0x801571
  8010a6:	e8 44 00 00 00       	call   8010ef <_panic>
  8010ab:	50                   	push   %eax
  8010ac:	68 c4 18 80 00       	push   $0x8018c4
  8010b1:	68 f6 00 00 00       	push   $0xf6
  8010b6:	68 71 15 80 00       	push   $0x801571
  8010bb:	e8 2f 00 00 00       	call   8010ef <_panic>
  8010c0:	50                   	push   %eax
  8010c1:	68 de 15 80 00       	push   $0x8015de
  8010c6:	68 f9 00 00 00       	push   $0xf9
  8010cb:	68 71 15 80 00       	push   $0x801571
  8010d0:	e8 1a 00 00 00       	call   8010ef <_panic>

008010d5 <sfork>:
  8010d5:	55                   	push   %ebp
  8010d6:	89 e5                	mov    %esp,%ebp
  8010d8:	83 ec 0c             	sub    $0xc,%esp
  8010db:	68 f5 15 80 00       	push   $0x8015f5
  8010e0:	68 02 01 00 00       	push   $0x102
  8010e5:	68 71 15 80 00       	push   $0x801571
  8010ea:	e8 00 00 00 00       	call   8010ef <_panic>

008010ef <_panic>:
  8010ef:	55                   	push   %ebp
  8010f0:	89 e5                	mov    %esp,%ebp
  8010f2:	56                   	push   %esi
  8010f3:	53                   	push   %ebx
  8010f4:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8010f7:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8010fd:	e8 e6 f9 ff ff       	call   800ae8 <sys_getenvid>
  801102:	83 ec 0c             	sub    $0xc,%esp
  801105:	ff 75 0c             	push   0xc(%ebp)
  801108:	ff 75 08             	push   0x8(%ebp)
  80110b:	56                   	push   %esi
  80110c:	50                   	push   %eax
  80110d:	68 f8 18 80 00       	push   $0x8018f8
  801112:	e8 a3 f0 ff ff       	call   8001ba <cprintf>
  801117:	83 c4 18             	add    $0x18,%esp
  80111a:	53                   	push   %ebx
  80111b:	ff 75 10             	push   0x10(%ebp)
  80111e:	e8 46 f0 ff ff       	call   800169 <vcprintf>
  801123:	c7 04 24 66 14 80 00 	movl   $0x801466,(%esp)
  80112a:	e8 8b f0 ff ff       	call   8001ba <cprintf>
  80112f:	83 c4 10             	add    $0x10,%esp
  801132:	cc                   	int3
  801133:	eb fd                	jmp    801132 <_panic+0x43>

00801135 <set_pgfault_handler>:
  801135:	55                   	push   %ebp
  801136:	89 e5                	mov    %esp,%ebp
  801138:	83 ec 08             	sub    $0x8,%esp
  80113b:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  801142:	74 0a                	je     80114e <set_pgfault_handler+0x19>
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
  801147:	a3 08 20 80 00       	mov    %eax,0x802008
  80114c:	c9                   	leave
  80114d:	c3                   	ret
  80114e:	83 ec 04             	sub    $0x4,%esp
  801151:	6a 07                	push   $0x7
  801153:	68 00 f0 bf ee       	push   $0xeebff000
  801158:	6a 00                	push   $0x0
  80115a:	e8 d4 f9 ff ff       	call   800b33 <sys_page_alloc>
  80115f:	83 c4 10             	add    $0x10,%esp
  801162:	85 c0                	test   %eax,%eax
  801164:	78 e6                	js     80114c <set_pgfault_handler+0x17>
  801166:	83 ec 08             	sub    $0x8,%esp
  801169:	68 7e 11 80 00       	push   $0x80117e
  80116e:	6a 00                	push   $0x0
  801170:	e8 4e fa ff ff       	call   800bc3 <sys_env_set_pgfault_upcall>
  801175:	83 c4 10             	add    $0x10,%esp
  801178:	85 c0                	test   %eax,%eax
  80117a:	79 c8                	jns    801144 <set_pgfault_handler+0xf>
  80117c:	eb ce                	jmp    80114c <set_pgfault_handler+0x17>

0080117e <_pgfault_upcall>:
  80117e:	54                   	push   %esp
  80117f:	a1 08 20 80 00       	mov    0x802008,%eax
  801184:	ff d0                	call   *%eax
  801186:	83 c4 04             	add    $0x4,%esp
  801189:	8b 44 24 28          	mov    0x28(%esp),%eax
  80118d:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801191:	83 eb 04             	sub    $0x4,%ebx
  801194:	89 03                	mov    %eax,(%ebx)
  801196:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  80119a:	58                   	pop    %eax
  80119b:	58                   	pop    %eax
  80119c:	61                   	popa
  80119d:	83 c4 04             	add    $0x4,%esp
  8011a0:	9d                   	popf
  8011a1:	5c                   	pop    %esp
  8011a2:	c3                   	ret
  8011a3:	66 90                	xchg   %ax,%ax
  8011a5:	66 90                	xchg   %ax,%ax
  8011a7:	66 90                	xchg   %ax,%ax
  8011a9:	66 90                	xchg   %ax,%ax
  8011ab:	66 90                	xchg   %ax,%ax
  8011ad:	66 90                	xchg   %ax,%ax
  8011af:	90                   	nop

008011b0 <__udivdi3>:
  8011b0:	f3 0f 1e fb          	endbr32
  8011b4:	55                   	push   %ebp
  8011b5:	89 e5                	mov    %esp,%ebp
  8011b7:	57                   	push   %edi
  8011b8:	56                   	push   %esi
  8011b9:	53                   	push   %ebx
  8011ba:	83 ec 1c             	sub    $0x1c,%esp
  8011bd:	8b 7d 08             	mov    0x8(%ebp),%edi
  8011c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8011c6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011c9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8011cc:	85 c0                	test   %eax,%eax
  8011ce:	75 20                	jne    8011f0 <__udivdi3+0x40>
  8011d0:	39 de                	cmp    %ebx,%esi
  8011d2:	73 54                	jae    801228 <__udivdi3+0x78>
  8011d4:	89 f8                	mov    %edi,%eax
  8011d6:	31 ff                	xor    %edi,%edi
  8011d8:	89 f2                	mov    %esi,%edx
  8011da:	f7 f3                	div    %ebx
  8011dc:	89 fa                	mov    %edi,%edx
  8011de:	83 c4 1c             	add    $0x1c,%esp
  8011e1:	5b                   	pop    %ebx
  8011e2:	5e                   	pop    %esi
  8011e3:	5f                   	pop    %edi
  8011e4:	5d                   	pop    %ebp
  8011e5:	c3                   	ret
  8011e6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8011ed:	00 
  8011ee:	66 90                	xchg   %ax,%ax
  8011f0:	39 c6                	cmp    %eax,%esi
  8011f2:	73 14                	jae    801208 <__udivdi3+0x58>
  8011f4:	31 ff                	xor    %edi,%edi
  8011f6:	31 c0                	xor    %eax,%eax
  8011f8:	89 fa                	mov    %edi,%edx
  8011fa:	83 c4 1c             	add    $0x1c,%esp
  8011fd:	5b                   	pop    %ebx
  8011fe:	5e                   	pop    %esi
  8011ff:	5f                   	pop    %edi
  801200:	5d                   	pop    %ebp
  801201:	c3                   	ret
  801202:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801208:	0f bd f8             	bsr    %eax,%edi
  80120b:	83 f7 1f             	xor    $0x1f,%edi
  80120e:	75 48                	jne    801258 <__udivdi3+0xa8>
  801210:	39 f0                	cmp    %esi,%eax
  801212:	72 07                	jb     80121b <__udivdi3+0x6b>
  801214:	31 c0                	xor    %eax,%eax
  801216:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801219:	72 dd                	jb     8011f8 <__udivdi3+0x48>
  80121b:	b8 01 00 00 00       	mov    $0x1,%eax
  801220:	eb d6                	jmp    8011f8 <__udivdi3+0x48>
  801222:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801228:	89 d9                	mov    %ebx,%ecx
  80122a:	85 db                	test   %ebx,%ebx
  80122c:	75 0b                	jne    801239 <__udivdi3+0x89>
  80122e:	b8 01 00 00 00       	mov    $0x1,%eax
  801233:	31 d2                	xor    %edx,%edx
  801235:	f7 f3                	div    %ebx
  801237:	89 c1                	mov    %eax,%ecx
  801239:	31 d2                	xor    %edx,%edx
  80123b:	89 f0                	mov    %esi,%eax
  80123d:	f7 f1                	div    %ecx
  80123f:	89 c6                	mov    %eax,%esi
  801241:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801244:	89 f7                	mov    %esi,%edi
  801246:	f7 f1                	div    %ecx
  801248:	89 fa                	mov    %edi,%edx
  80124a:	83 c4 1c             	add    $0x1c,%esp
  80124d:	5b                   	pop    %ebx
  80124e:	5e                   	pop    %esi
  80124f:	5f                   	pop    %edi
  801250:	5d                   	pop    %ebp
  801251:	c3                   	ret
  801252:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801258:	89 f9                	mov    %edi,%ecx
  80125a:	ba 20 00 00 00       	mov    $0x20,%edx
  80125f:	29 fa                	sub    %edi,%edx
  801261:	d3 e0                	shl    %cl,%eax
  801263:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801266:	89 d1                	mov    %edx,%ecx
  801268:	89 d8                	mov    %ebx,%eax
  80126a:	d3 e8                	shr    %cl,%eax
  80126c:	89 c1                	mov    %eax,%ecx
  80126e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801271:	09 c1                	or     %eax,%ecx
  801273:	89 f0                	mov    %esi,%eax
  801275:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801278:	89 f9                	mov    %edi,%ecx
  80127a:	d3 e3                	shl    %cl,%ebx
  80127c:	89 d1                	mov    %edx,%ecx
  80127e:	d3 e8                	shr    %cl,%eax
  801280:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801283:	89 f9                	mov    %edi,%ecx
  801285:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801288:	d3 e6                	shl    %cl,%esi
  80128a:	89 d1                	mov    %edx,%ecx
  80128c:	d3 eb                	shr    %cl,%ebx
  80128e:	09 f3                	or     %esi,%ebx
  801290:	89 c6                	mov    %eax,%esi
  801292:	89 f2                	mov    %esi,%edx
  801294:	89 d8                	mov    %ebx,%eax
  801296:	f7 75 e0             	divl   -0x20(%ebp)
  801299:	89 d6                	mov    %edx,%esi
  80129b:	89 c3                	mov    %eax,%ebx
  80129d:	f7 65 dc             	mull   -0x24(%ebp)
  8012a0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8012a3:	39 d6                	cmp    %edx,%esi
  8012a5:	72 21                	jb     8012c8 <__udivdi3+0x118>
  8012a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8012aa:	89 f9                	mov    %edi,%ecx
  8012ac:	d3 e2                	shl    %cl,%edx
  8012ae:	39 c2                	cmp    %eax,%edx
  8012b0:	73 07                	jae    8012b9 <__udivdi3+0x109>
  8012b2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8012b5:	39 d6                	cmp    %edx,%esi
  8012b7:	74 0f                	je     8012c8 <__udivdi3+0x118>
  8012b9:	89 d8                	mov    %ebx,%eax
  8012bb:	31 ff                	xor    %edi,%edi
  8012bd:	e9 36 ff ff ff       	jmp    8011f8 <__udivdi3+0x48>
  8012c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8012cb:	31 ff                	xor    %edi,%edi
  8012cd:	e9 26 ff ff ff       	jmp    8011f8 <__udivdi3+0x48>
  8012d2:	66 90                	xchg   %ax,%ax
  8012d4:	66 90                	xchg   %ax,%ax
  8012d6:	66 90                	xchg   %ax,%ax
  8012d8:	66 90                	xchg   %ax,%ax
  8012da:	66 90                	xchg   %ax,%ax
  8012dc:	66 90                	xchg   %ax,%ax
  8012de:	66 90                	xchg   %ax,%ax

008012e0 <__umoddi3>:
  8012e0:	f3 0f 1e fb          	endbr32
  8012e4:	55                   	push   %ebp
  8012e5:	89 e5                	mov    %esp,%ebp
  8012e7:	57                   	push   %edi
  8012e8:	56                   	push   %esi
  8012e9:	53                   	push   %ebx
  8012ea:	83 ec 2c             	sub    $0x2c,%esp
  8012ed:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8012f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012f3:	8b 75 08             	mov    0x8(%ebp),%esi
  8012f6:	8b 7d 10             	mov    0x10(%ebp),%edi
  8012f9:	89 da                	mov    %ebx,%edx
  8012fb:	85 c0                	test   %eax,%eax
  8012fd:	75 19                	jne    801318 <__umoddi3+0x38>
  8012ff:	39 fb                	cmp    %edi,%ebx
  801301:	73 5d                	jae    801360 <__umoddi3+0x80>
  801303:	89 f0                	mov    %esi,%eax
  801305:	f7 f7                	div    %edi
  801307:	89 d0                	mov    %edx,%eax
  801309:	31 d2                	xor    %edx,%edx
  80130b:	83 c4 2c             	add    $0x2c,%esp
  80130e:	5b                   	pop    %ebx
  80130f:	5e                   	pop    %esi
  801310:	5f                   	pop    %edi
  801311:	5d                   	pop    %ebp
  801312:	c3                   	ret
  801313:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801318:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80131b:	39 c3                	cmp    %eax,%ebx
  80131d:	73 11                	jae    801330 <__umoddi3+0x50>
  80131f:	89 f0                	mov    %esi,%eax
  801321:	83 c4 2c             	add    $0x2c,%esp
  801324:	5b                   	pop    %ebx
  801325:	5e                   	pop    %esi
  801326:	5f                   	pop    %edi
  801327:	5d                   	pop    %ebp
  801328:	c3                   	ret
  801329:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801330:	0f bd c8             	bsr    %eax,%ecx
  801333:	83 f1 1f             	xor    $0x1f,%ecx
  801336:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801339:	75 45                	jne    801380 <__umoddi3+0xa0>
  80133b:	39 d8                	cmp    %ebx,%eax
  80133d:	0f 82 d5 00 00 00    	jb     801418 <__umoddi3+0x138>
  801343:	39 fe                	cmp    %edi,%esi
  801345:	0f 83 cd 00 00 00    	jae    801418 <__umoddi3+0x138>
  80134b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80134e:	83 c4 2c             	add    $0x2c,%esp
  801351:	5b                   	pop    %ebx
  801352:	5e                   	pop    %esi
  801353:	5f                   	pop    %edi
  801354:	5d                   	pop    %ebp
  801355:	c3                   	ret
  801356:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80135d:	00 
  80135e:	66 90                	xchg   %ax,%ax
  801360:	89 f9                	mov    %edi,%ecx
  801362:	85 ff                	test   %edi,%edi
  801364:	75 0b                	jne    801371 <__umoddi3+0x91>
  801366:	b8 01 00 00 00       	mov    $0x1,%eax
  80136b:	31 d2                	xor    %edx,%edx
  80136d:	f7 f7                	div    %edi
  80136f:	89 c1                	mov    %eax,%ecx
  801371:	89 d8                	mov    %ebx,%eax
  801373:	31 d2                	xor    %edx,%edx
  801375:	f7 f1                	div    %ecx
  801377:	89 f0                	mov    %esi,%eax
  801379:	f7 f1                	div    %ecx
  80137b:	eb 8a                	jmp    801307 <__umoddi3+0x27>
  80137d:	8d 76 00             	lea    0x0(%esi),%esi
  801380:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801383:	ba 20 00 00 00       	mov    $0x20,%edx
  801388:	29 ca                	sub    %ecx,%edx
  80138a:	d3 e0                	shl    %cl,%eax
  80138c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80138f:	89 d1                	mov    %edx,%ecx
  801391:	89 f8                	mov    %edi,%eax
  801393:	d3 e8                	shr    %cl,%eax
  801395:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801398:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80139c:	89 c2                	mov    %eax,%edx
  80139e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8013a1:	d3 e7                	shl    %cl,%edi
  8013a3:	09 c2                	or     %eax,%edx
  8013a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013a8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  8013ab:	89 f7                	mov    %esi,%edi
  8013ad:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8013b0:	89 da                	mov    %ebx,%edx
  8013b2:	89 c1                	mov    %eax,%ecx
  8013b4:	d3 ea                	shr    %cl,%edx
  8013b6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013ba:	d3 e3                	shl    %cl,%ebx
  8013bc:	89 c1                	mov    %eax,%ecx
  8013be:	d3 ef                	shr    %cl,%edi
  8013c0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013c4:	89 f8                	mov    %edi,%eax
  8013c6:	d3 e6                	shl    %cl,%esi
  8013c8:	09 d8                	or     %ebx,%eax
  8013ca:	f7 75 dc             	divl   -0x24(%ebp)
  8013cd:	89 d3                	mov    %edx,%ebx
  8013cf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8013d2:	89 f7                	mov    %esi,%edi
  8013d4:	f7 65 d8             	mull   -0x28(%ebp)
  8013d7:	89 c6                	mov    %eax,%esi
  8013d9:	89 d1                	mov    %edx,%ecx
  8013db:	39 d3                	cmp    %edx,%ebx
  8013dd:	72 06                	jb     8013e5 <__umoddi3+0x105>
  8013df:	75 0e                	jne    8013ef <__umoddi3+0x10f>
  8013e1:	39 c7                	cmp    %eax,%edi
  8013e3:	73 0a                	jae    8013ef <__umoddi3+0x10f>
  8013e5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  8013e8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  8013eb:	89 d1                	mov    %edx,%ecx
  8013ed:	89 c6                	mov    %eax,%esi
  8013ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8013f2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8013f5:	29 f0                	sub    %esi,%eax
  8013f7:	19 cb                	sbb    %ecx,%ebx
  8013f9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  8013fd:	89 da                	mov    %ebx,%edx
  8013ff:	d3 e2                	shl    %cl,%edx
  801401:	89 f9                	mov    %edi,%ecx
  801403:	d3 e8                	shr    %cl,%eax
  801405:	d3 eb                	shr    %cl,%ebx
  801407:	09 d0                	or     %edx,%eax
  801409:	89 da                	mov    %ebx,%edx
  80140b:	83 c4 2c             	add    $0x2c,%esp
  80140e:	5b                   	pop    %ebx
  80140f:	5e                   	pop    %esi
  801410:	5f                   	pop    %edi
  801411:	5d                   	pop    %ebp
  801412:	c3                   	ret
  801413:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801418:	89 da                	mov    %ebx,%edx
  80141a:	29 fe                	sub    %edi,%esi
  80141c:	19 c2                	sbb    %eax,%edx
  80141e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801421:	e9 25 ff ff ff       	jmp    80134b <__umoddi3+0x6b>
