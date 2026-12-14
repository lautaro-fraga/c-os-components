
obj/user/spin:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 84 00 00 00       	call   8000b5 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 10             	sub    $0x10,%esp
  80003a:	68 20 14 80 00       	push   $0x801420
  80003f:	e8 62 01 00 00       	call   8001a6 <cprintf>
  800044:	e8 34 0f 00 00       	call   800f7d <fork>
  800049:	83 c4 10             	add    $0x10,%esp
  80004c:	85 c0                	test   %eax,%eax
  80004e:	75 12                	jne    800062 <umain+0x2f>
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 0f 16 80 00       	push   $0x80160f
  800058:	e8 49 01 00 00       	call   8001a6 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	eb fe                	jmp    800060 <umain+0x2d>
  800062:	89 c3                	mov    %eax,%ebx
  800064:	83 ec 0c             	sub    $0xc,%esp
  800067:	68 48 14 80 00       	push   $0x801448
  80006c:	e8 35 01 00 00       	call   8001a6 <cprintf>
  800071:	e8 82 0a 00 00       	call   800af8 <sys_yield>
  800076:	e8 7d 0a 00 00       	call   800af8 <sys_yield>
  80007b:	e8 78 0a 00 00       	call   800af8 <sys_yield>
  800080:	e8 73 0a 00 00       	call   800af8 <sys_yield>
  800085:	e8 6e 0a 00 00       	call   800af8 <sys_yield>
  80008a:	e8 69 0a 00 00       	call   800af8 <sys_yield>
  80008f:	e8 64 0a 00 00       	call   800af8 <sys_yield>
  800094:	e8 5f 0a 00 00       	call   800af8 <sys_yield>
  800099:	c7 04 24 70 14 80 00 	movl   $0x801470,(%esp)
  8000a0:	e8 01 01 00 00       	call   8001a6 <cprintf>
  8000a5:	89 1c 24             	mov    %ebx,(%esp)
  8000a8:	e8 05 0a 00 00       	call   800ab2 <sys_env_destroy>
  8000ad:	83 c4 10             	add    $0x10,%esp
  8000b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000b3:	c9                   	leave
  8000b4:	c3                   	ret

008000b5 <libmain>:
  8000b5:	55                   	push   %ebp
  8000b6:	89 e5                	mov    %esp,%ebp
  8000b8:	56                   	push   %esi
  8000b9:	53                   	push   %ebx
  8000ba:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000bd:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000c0:	e8 0f 0a 00 00       	call   800ad4 <sys_getenvid>
  8000c5:	85 c0                	test   %eax,%eax
  8000c7:	78 12                	js     8000db <libmain+0x26>
  8000c9:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000ce:	c1 e0 07             	shl    $0x7,%eax
  8000d1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000d6:	a3 04 20 80 00       	mov    %eax,0x802004
  8000db:	85 db                	test   %ebx,%ebx
  8000dd:	7e 07                	jle    8000e6 <libmain+0x31>
  8000df:	8b 06                	mov    (%esi),%eax
  8000e1:	a3 00 20 80 00       	mov    %eax,0x802000
  8000e6:	83 ec 08             	sub    $0x8,%esp
  8000e9:	56                   	push   %esi
  8000ea:	53                   	push   %ebx
  8000eb:	e8 43 ff ff ff       	call   800033 <umain>
  8000f0:	e8 0a 00 00 00       	call   8000ff <exit>
  8000f5:	83 c4 10             	add    $0x10,%esp
  8000f8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000fb:	5b                   	pop    %ebx
  8000fc:	5e                   	pop    %esi
  8000fd:	5d                   	pop    %ebp
  8000fe:	c3                   	ret

008000ff <exit>:
  8000ff:	55                   	push   %ebp
  800100:	89 e5                	mov    %esp,%ebp
  800102:	83 ec 14             	sub    $0x14,%esp
  800105:	6a 00                	push   $0x0
  800107:	e8 a6 09 00 00       	call   800ab2 <sys_env_destroy>
  80010c:	83 c4 10             	add    $0x10,%esp
  80010f:	c9                   	leave
  800110:	c3                   	ret

00800111 <putch>:
  800111:	55                   	push   %ebp
  800112:	89 e5                	mov    %esp,%ebp
  800114:	53                   	push   %ebx
  800115:	83 ec 04             	sub    $0x4,%esp
  800118:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80011b:	8b 13                	mov    (%ebx),%edx
  80011d:	8d 42 01             	lea    0x1(%edx),%eax
  800120:	89 03                	mov    %eax,(%ebx)
  800122:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800125:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800129:	3d ff 00 00 00       	cmp    $0xff,%eax
  80012e:	74 09                	je     800139 <putch+0x28>
  800130:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800134:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800137:	c9                   	leave
  800138:	c3                   	ret
  800139:	83 ec 08             	sub    $0x8,%esp
  80013c:	68 ff 00 00 00       	push   $0xff
  800141:	8d 43 08             	lea    0x8(%ebx),%eax
  800144:	50                   	push   %eax
  800145:	e8 1e 09 00 00       	call   800a68 <sys_cputs>
  80014a:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800150:	83 c4 10             	add    $0x10,%esp
  800153:	eb db                	jmp    800130 <putch+0x1f>

00800155 <vcprintf>:
  800155:	55                   	push   %ebp
  800156:	89 e5                	mov    %esp,%ebp
  800158:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80015e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800165:	00 00 00 
  800168:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80016f:	00 00 00 
  800172:	ff 75 0c             	push   0xc(%ebp)
  800175:	ff 75 08             	push   0x8(%ebp)
  800178:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80017e:	50                   	push   %eax
  80017f:	68 11 01 80 00       	push   $0x800111
  800184:	e8 74 01 00 00       	call   8002fd <vprintfmt>
  800189:	83 c4 08             	add    $0x8,%esp
  80018c:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800192:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800198:	50                   	push   %eax
  800199:	e8 ca 08 00 00       	call   800a68 <sys_cputs>
  80019e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001a4:	c9                   	leave
  8001a5:	c3                   	ret

008001a6 <cprintf>:
  8001a6:	55                   	push   %ebp
  8001a7:	89 e5                	mov    %esp,%ebp
  8001a9:	83 ec 10             	sub    $0x10,%esp
  8001ac:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001af:	50                   	push   %eax
  8001b0:	ff 75 08             	push   0x8(%ebp)
  8001b3:	e8 9d ff ff ff       	call   800155 <vcprintf>
  8001b8:	c9                   	leave
  8001b9:	c3                   	ret

008001ba <printnum>:
  8001ba:	55                   	push   %ebp
  8001bb:	89 e5                	mov    %esp,%ebp
  8001bd:	57                   	push   %edi
  8001be:	56                   	push   %esi
  8001bf:	53                   	push   %ebx
  8001c0:	83 ec 1c             	sub    $0x1c,%esp
  8001c3:	89 c7                	mov    %eax,%edi
  8001c5:	89 d6                	mov    %edx,%esi
  8001c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8001ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001cd:	89 d1                	mov    %edx,%ecx
  8001cf:	89 c2                	mov    %eax,%edx
  8001d1:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001d4:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8001da:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001dd:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001e0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001e7:	39 c2                	cmp    %eax,%edx
  8001e9:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8001ec:	72 3e                	jb     80022c <printnum+0x72>
  8001ee:	83 ec 0c             	sub    $0xc,%esp
  8001f1:	ff 75 18             	push   0x18(%ebp)
  8001f4:	83 eb 01             	sub    $0x1,%ebx
  8001f7:	53                   	push   %ebx
  8001f8:	50                   	push   %eax
  8001f9:	83 ec 08             	sub    $0x8,%esp
  8001fc:	ff 75 e4             	push   -0x1c(%ebp)
  8001ff:	ff 75 e0             	push   -0x20(%ebp)
  800202:	ff 75 dc             	push   -0x24(%ebp)
  800205:	ff 75 d8             	push   -0x28(%ebp)
  800208:	e8 83 0f 00 00       	call   801190 <__udivdi3>
  80020d:	83 c4 18             	add    $0x18,%esp
  800210:	52                   	push   %edx
  800211:	50                   	push   %eax
  800212:	89 f2                	mov    %esi,%edx
  800214:	89 f8                	mov    %edi,%eax
  800216:	e8 9f ff ff ff       	call   8001ba <printnum>
  80021b:	83 c4 20             	add    $0x20,%esp
  80021e:	eb 13                	jmp    800233 <printnum+0x79>
  800220:	83 ec 08             	sub    $0x8,%esp
  800223:	56                   	push   %esi
  800224:	ff 75 18             	push   0x18(%ebp)
  800227:	ff d7                	call   *%edi
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	83 eb 01             	sub    $0x1,%ebx
  80022f:	85 db                	test   %ebx,%ebx
  800231:	7f ed                	jg     800220 <printnum+0x66>
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	56                   	push   %esi
  800237:	83 ec 04             	sub    $0x4,%esp
  80023a:	ff 75 e4             	push   -0x1c(%ebp)
  80023d:	ff 75 e0             	push   -0x20(%ebp)
  800240:	ff 75 dc             	push   -0x24(%ebp)
  800243:	ff 75 d8             	push   -0x28(%ebp)
  800246:	e8 75 10 00 00       	call   8012c0 <__umoddi3>
  80024b:	83 c4 14             	add    $0x14,%esp
  80024e:	0f be 80 37 16 80 00 	movsbl 0x801637(%eax),%eax
  800255:	50                   	push   %eax
  800256:	ff d7                	call   *%edi
  800258:	83 c4 10             	add    $0x10,%esp
  80025b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80025e:	5b                   	pop    %ebx
  80025f:	5e                   	pop    %esi
  800260:	5f                   	pop    %edi
  800261:	5d                   	pop    %ebp
  800262:	c3                   	ret

00800263 <getuint>:
  800263:	83 fa 01             	cmp    $0x1,%edx
  800266:	7f 13                	jg     80027b <getuint+0x18>
  800268:	85 d2                	test   %edx,%edx
  80026a:	74 1c                	je     800288 <getuint+0x25>
  80026c:	8b 10                	mov    (%eax),%edx
  80026e:	8d 4a 04             	lea    0x4(%edx),%ecx
  800271:	89 08                	mov    %ecx,(%eax)
  800273:	8b 02                	mov    (%edx),%eax
  800275:	ba 00 00 00 00       	mov    $0x0,%edx
  80027a:	c3                   	ret
  80027b:	8b 10                	mov    (%eax),%edx
  80027d:	8d 4a 08             	lea    0x8(%edx),%ecx
  800280:	89 08                	mov    %ecx,(%eax)
  800282:	8b 02                	mov    (%edx),%eax
  800284:	8b 52 04             	mov    0x4(%edx),%edx
  800287:	c3                   	ret
  800288:	8b 10                	mov    (%eax),%edx
  80028a:	8d 4a 04             	lea    0x4(%edx),%ecx
  80028d:	89 08                	mov    %ecx,(%eax)
  80028f:	8b 02                	mov    (%edx),%eax
  800291:	ba 00 00 00 00       	mov    $0x0,%edx
  800296:	c3                   	ret

00800297 <getint>:
  800297:	83 fa 01             	cmp    $0x1,%edx
  80029a:	7f 0f                	jg     8002ab <getint+0x14>
  80029c:	85 d2                	test   %edx,%edx
  80029e:	74 18                	je     8002b8 <getint+0x21>
  8002a0:	8b 10                	mov    (%eax),%edx
  8002a2:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002a5:	89 08                	mov    %ecx,(%eax)
  8002a7:	8b 02                	mov    (%edx),%eax
  8002a9:	99                   	cltd
  8002aa:	c3                   	ret
  8002ab:	8b 10                	mov    (%eax),%edx
  8002ad:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002b0:	89 08                	mov    %ecx,(%eax)
  8002b2:	8b 02                	mov    (%edx),%eax
  8002b4:	8b 52 04             	mov    0x4(%edx),%edx
  8002b7:	c3                   	ret
  8002b8:	8b 10                	mov    (%eax),%edx
  8002ba:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002bd:	89 08                	mov    %ecx,(%eax)
  8002bf:	8b 02                	mov    (%edx),%eax
  8002c1:	99                   	cltd
  8002c2:	c3                   	ret

008002c3 <sprintputch>:
  8002c3:	55                   	push   %ebp
  8002c4:	89 e5                	mov    %esp,%ebp
  8002c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002c9:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002cd:	8b 10                	mov    (%eax),%edx
  8002cf:	3b 50 04             	cmp    0x4(%eax),%edx
  8002d2:	73 0a                	jae    8002de <sprintputch+0x1b>
  8002d4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002d7:	89 08                	mov    %ecx,(%eax)
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	88 02                	mov    %al,(%edx)
  8002de:	5d                   	pop    %ebp
  8002df:	c3                   	ret

008002e0 <printfmt>:
  8002e0:	55                   	push   %ebp
  8002e1:	89 e5                	mov    %esp,%ebp
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	8d 45 14             	lea    0x14(%ebp),%eax
  8002e9:	50                   	push   %eax
  8002ea:	ff 75 10             	push   0x10(%ebp)
  8002ed:	ff 75 0c             	push   0xc(%ebp)
  8002f0:	ff 75 08             	push   0x8(%ebp)
  8002f3:	e8 05 00 00 00       	call   8002fd <vprintfmt>
  8002f8:	83 c4 10             	add    $0x10,%esp
  8002fb:	c9                   	leave
  8002fc:	c3                   	ret

008002fd <vprintfmt>:
  8002fd:	55                   	push   %ebp
  8002fe:	89 e5                	mov    %esp,%ebp
  800300:	57                   	push   %edi
  800301:	56                   	push   %esi
  800302:	53                   	push   %ebx
  800303:	83 ec 2c             	sub    $0x2c,%esp
  800306:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800309:	8b 75 0c             	mov    0xc(%ebp),%esi
  80030c:	8b 7d 10             	mov    0x10(%ebp),%edi
  80030f:	eb 0a                	jmp    80031b <vprintfmt+0x1e>
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	56                   	push   %esi
  800315:	50                   	push   %eax
  800316:	ff d3                	call   *%ebx
  800318:	83 c4 10             	add    $0x10,%esp
  80031b:	83 c7 01             	add    $0x1,%edi
  80031e:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800322:	83 f8 25             	cmp    $0x25,%eax
  800325:	74 0c                	je     800333 <vprintfmt+0x36>
  800327:	85 c0                	test   %eax,%eax
  800329:	75 e6                	jne    800311 <vprintfmt+0x14>
  80032b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80032e:	5b                   	pop    %ebx
  80032f:	5e                   	pop    %esi
  800330:	5f                   	pop    %edi
  800331:	5d                   	pop    %ebp
  800332:	c3                   	ret
  800333:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800337:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80033e:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800345:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80034c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800351:	8d 47 01             	lea    0x1(%edi),%eax
  800354:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800357:	0f b6 17             	movzbl (%edi),%edx
  80035a:	8d 42 dd             	lea    -0x23(%edx),%eax
  80035d:	3c 55                	cmp    $0x55,%al
  80035f:	0f 87 c3 02 00 00    	ja     800628 <vprintfmt+0x32b>
  800365:	0f b6 c0             	movzbl %al,%eax
  800368:	ff 24 85 c0 17 80 00 	jmp    *0x8017c0(,%eax,4)
  80036f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800372:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800376:	eb d9                	jmp    800351 <vprintfmt+0x54>
  800378:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80037b:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80037f:	eb d0                	jmp    800351 <vprintfmt+0x54>
  800381:	0f b6 d2             	movzbl %dl,%edx
  800384:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800387:	b8 00 00 00 00       	mov    $0x0,%eax
  80038c:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80038f:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800392:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800396:	0f be 17             	movsbl (%edi),%edx
  800399:	8d 4a d0             	lea    -0x30(%edx),%ecx
  80039c:	83 f9 09             	cmp    $0x9,%ecx
  80039f:	77 52                	ja     8003f3 <vprintfmt+0xf6>
  8003a1:	83 c7 01             	add    $0x1,%edi
  8003a4:	eb e9                	jmp    80038f <vprintfmt+0x92>
  8003a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8003a9:	8d 50 04             	lea    0x4(%eax),%edx
  8003ac:	89 55 14             	mov    %edx,0x14(%ebp)
  8003af:	8b 00                	mov    (%eax),%eax
  8003b1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003b4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003b7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003bb:	79 94                	jns    800351 <vprintfmt+0x54>
  8003bd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003c3:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003ca:	eb 85                	jmp    800351 <vprintfmt+0x54>
  8003cc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003cf:	85 d2                	test   %edx,%edx
  8003d1:	b8 00 00 00 00       	mov    $0x0,%eax
  8003d6:	0f 49 c2             	cmovns %edx,%eax
  8003d9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003dc:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003df:	e9 6d ff ff ff       	jmp    800351 <vprintfmt+0x54>
  8003e4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003e7:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8003ee:	e9 5e ff ff ff       	jmp    800351 <vprintfmt+0x54>
  8003f3:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8003f6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003f9:	eb bc                	jmp    8003b7 <vprintfmt+0xba>
  8003fb:	83 c1 01             	add    $0x1,%ecx
  8003fe:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800401:	e9 4b ff ff ff       	jmp    800351 <vprintfmt+0x54>
  800406:	8b 45 14             	mov    0x14(%ebp),%eax
  800409:	8d 50 04             	lea    0x4(%eax),%edx
  80040c:	89 55 14             	mov    %edx,0x14(%ebp)
  80040f:	83 ec 08             	sub    $0x8,%esp
  800412:	56                   	push   %esi
  800413:	ff 30                	push   (%eax)
  800415:	ff d3                	call   *%ebx
  800417:	83 c4 10             	add    $0x10,%esp
  80041a:	e9 a0 01 00 00       	jmp    8005bf <vprintfmt+0x2c2>
  80041f:	8b 45 14             	mov    0x14(%ebp),%eax
  800422:	8d 50 04             	lea    0x4(%eax),%edx
  800425:	89 55 14             	mov    %edx,0x14(%ebp)
  800428:	8b 10                	mov    (%eax),%edx
  80042a:	89 d0                	mov    %edx,%eax
  80042c:	f7 d8                	neg    %eax
  80042e:	0f 48 c2             	cmovs  %edx,%eax
  800431:	83 f8 08             	cmp    $0x8,%eax
  800434:	7f 20                	jg     800456 <vprintfmt+0x159>
  800436:	8b 14 85 20 19 80 00 	mov    0x801920(,%eax,4),%edx
  80043d:	85 d2                	test   %edx,%edx
  80043f:	74 15                	je     800456 <vprintfmt+0x159>
  800441:	52                   	push   %edx
  800442:	68 58 16 80 00       	push   $0x801658
  800447:	56                   	push   %esi
  800448:	53                   	push   %ebx
  800449:	e8 92 fe ff ff       	call   8002e0 <printfmt>
  80044e:	83 c4 10             	add    $0x10,%esp
  800451:	e9 69 01 00 00       	jmp    8005bf <vprintfmt+0x2c2>
  800456:	50                   	push   %eax
  800457:	68 4f 16 80 00       	push   $0x80164f
  80045c:	56                   	push   %esi
  80045d:	53                   	push   %ebx
  80045e:	e8 7d fe ff ff       	call   8002e0 <printfmt>
  800463:	83 c4 10             	add    $0x10,%esp
  800466:	e9 54 01 00 00       	jmp    8005bf <vprintfmt+0x2c2>
  80046b:	8b 45 14             	mov    0x14(%ebp),%eax
  80046e:	8d 50 04             	lea    0x4(%eax),%edx
  800471:	89 55 14             	mov    %edx,0x14(%ebp)
  800474:	8b 08                	mov    (%eax),%ecx
  800476:	85 c9                	test   %ecx,%ecx
  800478:	b8 48 16 80 00       	mov    $0x801648,%eax
  80047d:	0f 45 c1             	cmovne %ecx,%eax
  800480:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800483:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800487:	7e 06                	jle    80048f <vprintfmt+0x192>
  800489:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  80048d:	75 0b                	jne    80049a <vprintfmt+0x19d>
  80048f:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800492:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800495:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800498:	eb 5c                	jmp    8004f6 <vprintfmt+0x1f9>
  80049a:	83 ec 08             	sub    $0x8,%esp
  80049d:	ff 75 d0             	push   -0x30(%ebp)
  8004a0:	ff 75 cc             	push   -0x34(%ebp)
  8004a3:	e8 20 02 00 00       	call   8006c8 <strnlen>
  8004a8:	89 c2                	mov    %eax,%edx
  8004aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004ad:	29 d0                	sub    %edx,%eax
  8004af:	83 c4 10             	add    $0x10,%esp
  8004b2:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004b6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004b9:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004bc:	89 c3                	mov    %eax,%ebx
  8004be:	eb 0e                	jmp    8004ce <vprintfmt+0x1d1>
  8004c0:	83 ec 08             	sub    $0x8,%esp
  8004c3:	56                   	push   %esi
  8004c4:	57                   	push   %edi
  8004c5:	ff 55 08             	call   *0x8(%ebp)
  8004c8:	83 eb 01             	sub    $0x1,%ebx
  8004cb:	83 c4 10             	add    $0x10,%esp
  8004ce:	85 db                	test   %ebx,%ebx
  8004d0:	7f ee                	jg     8004c0 <vprintfmt+0x1c3>
  8004d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004d5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004d8:	85 c0                	test   %eax,%eax
  8004da:	ba 00 00 00 00       	mov    $0x0,%edx
  8004df:	0f 49 d0             	cmovns %eax,%edx
  8004e2:	29 d0                	sub    %edx,%eax
  8004e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004e7:	eb a6                	jmp    80048f <vprintfmt+0x192>
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	56                   	push   %esi
  8004ed:	52                   	push   %edx
  8004ee:	ff 55 08             	call   *0x8(%ebp)
  8004f1:	83 c4 10             	add    $0x10,%esp
  8004f4:	89 d9                	mov    %ebx,%ecx
  8004f6:	8d 59 01             	lea    0x1(%ecx),%ebx
  8004f9:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8004fd:	0f be d0             	movsbl %al,%edx
  800500:	85 d2                	test   %edx,%edx
  800502:	74 28                	je     80052c <vprintfmt+0x22f>
  800504:	85 ff                	test   %edi,%edi
  800506:	78 05                	js     80050d <vprintfmt+0x210>
  800508:	83 ef 01             	sub    $0x1,%edi
  80050b:	78 2e                	js     80053b <vprintfmt+0x23e>
  80050d:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800511:	74 d6                	je     8004e9 <vprintfmt+0x1ec>
  800513:	0f be c0             	movsbl %al,%eax
  800516:	83 e8 20             	sub    $0x20,%eax
  800519:	83 f8 5e             	cmp    $0x5e,%eax
  80051c:	76 cb                	jbe    8004e9 <vprintfmt+0x1ec>
  80051e:	83 ec 08             	sub    $0x8,%esp
  800521:	56                   	push   %esi
  800522:	6a 3f                	push   $0x3f
  800524:	ff 55 08             	call   *0x8(%ebp)
  800527:	83 c4 10             	add    $0x10,%esp
  80052a:	eb c8                	jmp    8004f4 <vprintfmt+0x1f7>
  80052c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80052f:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800535:	01 c7                	add    %eax,%edi
  800537:	29 cf                	sub    %ecx,%edi
  800539:	eb 13                	jmp    80054e <vprintfmt+0x251>
  80053b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80053e:	eb ef                	jmp    80052f <vprintfmt+0x232>
  800540:	83 ec 08             	sub    $0x8,%esp
  800543:	56                   	push   %esi
  800544:	6a 20                	push   $0x20
  800546:	ff d3                	call   *%ebx
  800548:	83 ef 01             	sub    $0x1,%edi
  80054b:	83 c4 10             	add    $0x10,%esp
  80054e:	85 ff                	test   %edi,%edi
  800550:	7f ee                	jg     800540 <vprintfmt+0x243>
  800552:	eb 6b                	jmp    8005bf <vprintfmt+0x2c2>
  800554:	89 ca                	mov    %ecx,%edx
  800556:	8d 45 14             	lea    0x14(%ebp),%eax
  800559:	e8 39 fd ff ff       	call   800297 <getint>
  80055e:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800561:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800564:	85 d2                	test   %edx,%edx
  800566:	78 0b                	js     800573 <vprintfmt+0x276>
  800568:	89 d1                	mov    %edx,%ecx
  80056a:	89 c2                	mov    %eax,%edx
  80056c:	bf 0a 00 00 00       	mov    $0xa,%edi
  800571:	eb 32                	jmp    8005a5 <vprintfmt+0x2a8>
  800573:	83 ec 08             	sub    $0x8,%esp
  800576:	56                   	push   %esi
  800577:	6a 2d                	push   $0x2d
  800579:	ff d3                	call   *%ebx
  80057b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80057e:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800581:	f7 da                	neg    %edx
  800583:	83 d1 00             	adc    $0x0,%ecx
  800586:	f7 d9                	neg    %ecx
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	bf 0a 00 00 00       	mov    $0xa,%edi
  800590:	eb 13                	jmp    8005a5 <vprintfmt+0x2a8>
  800592:	89 ca                	mov    %ecx,%edx
  800594:	8d 45 14             	lea    0x14(%ebp),%eax
  800597:	e8 c7 fc ff ff       	call   800263 <getuint>
  80059c:	89 d1                	mov    %edx,%ecx
  80059e:	89 c2                	mov    %eax,%edx
  8005a0:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005a5:	83 ec 0c             	sub    $0xc,%esp
  8005a8:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005ac:	50                   	push   %eax
  8005ad:	ff 75 e0             	push   -0x20(%ebp)
  8005b0:	57                   	push   %edi
  8005b1:	51                   	push   %ecx
  8005b2:	52                   	push   %edx
  8005b3:	89 f2                	mov    %esi,%edx
  8005b5:	89 d8                	mov    %ebx,%eax
  8005b7:	e8 fe fb ff ff       	call   8001ba <printnum>
  8005bc:	83 c4 20             	add    $0x20,%esp
  8005bf:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005c2:	e9 54 fd ff ff       	jmp    80031b <vprintfmt+0x1e>
  8005c7:	89 ca                	mov    %ecx,%edx
  8005c9:	8d 45 14             	lea    0x14(%ebp),%eax
  8005cc:	e8 92 fc ff ff       	call   800263 <getuint>
  8005d1:	89 d1                	mov    %edx,%ecx
  8005d3:	89 c2                	mov    %eax,%edx
  8005d5:	bf 08 00 00 00       	mov    $0x8,%edi
  8005da:	eb c9                	jmp    8005a5 <vprintfmt+0x2a8>
  8005dc:	83 ec 08             	sub    $0x8,%esp
  8005df:	56                   	push   %esi
  8005e0:	6a 30                	push   $0x30
  8005e2:	ff d3                	call   *%ebx
  8005e4:	83 c4 08             	add    $0x8,%esp
  8005e7:	56                   	push   %esi
  8005e8:	6a 78                	push   $0x78
  8005ea:	ff d3                	call   *%ebx
  8005ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8005ef:	8d 50 04             	lea    0x4(%eax),%edx
  8005f2:	89 55 14             	mov    %edx,0x14(%ebp)
  8005f5:	8b 10                	mov    (%eax),%edx
  8005f7:	b9 00 00 00 00       	mov    $0x0,%ecx
  8005fc:	83 c4 10             	add    $0x10,%esp
  8005ff:	bf 10 00 00 00       	mov    $0x10,%edi
  800604:	eb 9f                	jmp    8005a5 <vprintfmt+0x2a8>
  800606:	89 ca                	mov    %ecx,%edx
  800608:	8d 45 14             	lea    0x14(%ebp),%eax
  80060b:	e8 53 fc ff ff       	call   800263 <getuint>
  800610:	89 d1                	mov    %edx,%ecx
  800612:	89 c2                	mov    %eax,%edx
  800614:	bf 10 00 00 00       	mov    $0x10,%edi
  800619:	eb 8a                	jmp    8005a5 <vprintfmt+0x2a8>
  80061b:	83 ec 08             	sub    $0x8,%esp
  80061e:	56                   	push   %esi
  80061f:	6a 25                	push   $0x25
  800621:	ff d3                	call   *%ebx
  800623:	83 c4 10             	add    $0x10,%esp
  800626:	eb 97                	jmp    8005bf <vprintfmt+0x2c2>
  800628:	83 ec 08             	sub    $0x8,%esp
  80062b:	56                   	push   %esi
  80062c:	6a 25                	push   $0x25
  80062e:	ff d3                	call   *%ebx
  800630:	83 c4 10             	add    $0x10,%esp
  800633:	89 f8                	mov    %edi,%eax
  800635:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800639:	74 05                	je     800640 <vprintfmt+0x343>
  80063b:	83 e8 01             	sub    $0x1,%eax
  80063e:	eb f5                	jmp    800635 <vprintfmt+0x338>
  800640:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800643:	e9 77 ff ff ff       	jmp    8005bf <vprintfmt+0x2c2>

00800648 <vsnprintf>:
  800648:	55                   	push   %ebp
  800649:	89 e5                	mov    %esp,%ebp
  80064b:	83 ec 18             	sub    $0x18,%esp
  80064e:	8b 45 08             	mov    0x8(%ebp),%eax
  800651:	8b 55 0c             	mov    0xc(%ebp),%edx
  800654:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800657:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  80065b:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80065e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800665:	85 c0                	test   %eax,%eax
  800667:	74 26                	je     80068f <vsnprintf+0x47>
  800669:	85 d2                	test   %edx,%edx
  80066b:	7e 22                	jle    80068f <vsnprintf+0x47>
  80066d:	ff 75 14             	push   0x14(%ebp)
  800670:	ff 75 10             	push   0x10(%ebp)
  800673:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800676:	50                   	push   %eax
  800677:	68 c3 02 80 00       	push   $0x8002c3
  80067c:	e8 7c fc ff ff       	call   8002fd <vprintfmt>
  800681:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800684:	c6 00 00             	movb   $0x0,(%eax)
  800687:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80068a:	83 c4 10             	add    $0x10,%esp
  80068d:	c9                   	leave
  80068e:	c3                   	ret
  80068f:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800694:	eb f7                	jmp    80068d <vsnprintf+0x45>

00800696 <snprintf>:
  800696:	55                   	push   %ebp
  800697:	89 e5                	mov    %esp,%ebp
  800699:	83 ec 08             	sub    $0x8,%esp
  80069c:	8d 45 14             	lea    0x14(%ebp),%eax
  80069f:	50                   	push   %eax
  8006a0:	ff 75 10             	push   0x10(%ebp)
  8006a3:	ff 75 0c             	push   0xc(%ebp)
  8006a6:	ff 75 08             	push   0x8(%ebp)
  8006a9:	e8 9a ff ff ff       	call   800648 <vsnprintf>
  8006ae:	c9                   	leave
  8006af:	c3                   	ret

008006b0 <strlen>:
  8006b0:	55                   	push   %ebp
  8006b1:	89 e5                	mov    %esp,%ebp
  8006b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8006b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8006bb:	eb 03                	jmp    8006c0 <strlen+0x10>
  8006bd:	83 c0 01             	add    $0x1,%eax
  8006c0:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006c4:	75 f7                	jne    8006bd <strlen+0xd>
  8006c6:	5d                   	pop    %ebp
  8006c7:	c3                   	ret

008006c8 <strnlen>:
  8006c8:	55                   	push   %ebp
  8006c9:	89 e5                	mov    %esp,%ebp
  8006cb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d1:	b8 00 00 00 00       	mov    $0x0,%eax
  8006d6:	eb 03                	jmp    8006db <strnlen+0x13>
  8006d8:	83 c0 01             	add    $0x1,%eax
  8006db:	39 d0                	cmp    %edx,%eax
  8006dd:	74 08                	je     8006e7 <strnlen+0x1f>
  8006df:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006e3:	75 f3                	jne    8006d8 <strnlen+0x10>
  8006e5:	89 c2                	mov    %eax,%edx
  8006e7:	89 d0                	mov    %edx,%eax
  8006e9:	5d                   	pop    %ebp
  8006ea:	c3                   	ret

008006eb <strcpy>:
  8006eb:	55                   	push   %ebp
  8006ec:	89 e5                	mov    %esp,%ebp
  8006ee:	53                   	push   %ebx
  8006ef:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006f2:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8006f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8006fa:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8006fe:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800701:	83 c0 01             	add    $0x1,%eax
  800704:	84 d2                	test   %dl,%dl
  800706:	75 f2                	jne    8006fa <strcpy+0xf>
  800708:	89 c8                	mov    %ecx,%eax
  80070a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80070d:	c9                   	leave
  80070e:	c3                   	ret

0080070f <strcat>:
  80070f:	55                   	push   %ebp
  800710:	89 e5                	mov    %esp,%ebp
  800712:	53                   	push   %ebx
  800713:	83 ec 10             	sub    $0x10,%esp
  800716:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800719:	53                   	push   %ebx
  80071a:	e8 91 ff ff ff       	call   8006b0 <strlen>
  80071f:	83 c4 08             	add    $0x8,%esp
  800722:	ff 75 0c             	push   0xc(%ebp)
  800725:	01 d8                	add    %ebx,%eax
  800727:	50                   	push   %eax
  800728:	e8 be ff ff ff       	call   8006eb <strcpy>
  80072d:	89 d8                	mov    %ebx,%eax
  80072f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800732:	c9                   	leave
  800733:	c3                   	ret

00800734 <strncpy>:
  800734:	55                   	push   %ebp
  800735:	89 e5                	mov    %esp,%ebp
  800737:	56                   	push   %esi
  800738:	53                   	push   %ebx
  800739:	8b 75 08             	mov    0x8(%ebp),%esi
  80073c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80073f:	89 f3                	mov    %esi,%ebx
  800741:	03 5d 10             	add    0x10(%ebp),%ebx
  800744:	89 f0                	mov    %esi,%eax
  800746:	eb 0f                	jmp    800757 <strncpy+0x23>
  800748:	83 c0 01             	add    $0x1,%eax
  80074b:	0f b6 0a             	movzbl (%edx),%ecx
  80074e:	88 48 ff             	mov    %cl,-0x1(%eax)
  800751:	80 f9 01             	cmp    $0x1,%cl
  800754:	83 da ff             	sbb    $0xffffffff,%edx
  800757:	39 d8                	cmp    %ebx,%eax
  800759:	75 ed                	jne    800748 <strncpy+0x14>
  80075b:	89 f0                	mov    %esi,%eax
  80075d:	5b                   	pop    %ebx
  80075e:	5e                   	pop    %esi
  80075f:	5d                   	pop    %ebp
  800760:	c3                   	ret

00800761 <strlcpy>:
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
  800764:	56                   	push   %esi
  800765:	53                   	push   %ebx
  800766:	8b 75 08             	mov    0x8(%ebp),%esi
  800769:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076c:	8b 55 10             	mov    0x10(%ebp),%edx
  80076f:	89 f0                	mov    %esi,%eax
  800771:	85 d2                	test   %edx,%edx
  800773:	74 21                	je     800796 <strlcpy+0x35>
  800775:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800779:	89 f2                	mov    %esi,%edx
  80077b:	eb 09                	jmp    800786 <strlcpy+0x25>
  80077d:	83 c1 01             	add    $0x1,%ecx
  800780:	83 c2 01             	add    $0x1,%edx
  800783:	88 5a ff             	mov    %bl,-0x1(%edx)
  800786:	39 c2                	cmp    %eax,%edx
  800788:	74 09                	je     800793 <strlcpy+0x32>
  80078a:	0f b6 19             	movzbl (%ecx),%ebx
  80078d:	84 db                	test   %bl,%bl
  80078f:	75 ec                	jne    80077d <strlcpy+0x1c>
  800791:	89 d0                	mov    %edx,%eax
  800793:	c6 00 00             	movb   $0x0,(%eax)
  800796:	29 f0                	sub    %esi,%eax
  800798:	5b                   	pop    %ebx
  800799:	5e                   	pop    %esi
  80079a:	5d                   	pop    %ebp
  80079b:	c3                   	ret

0080079c <strcmp>:
  80079c:	55                   	push   %ebp
  80079d:	89 e5                	mov    %esp,%ebp
  80079f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007a5:	eb 06                	jmp    8007ad <strcmp+0x11>
  8007a7:	83 c1 01             	add    $0x1,%ecx
  8007aa:	83 c2 01             	add    $0x1,%edx
  8007ad:	0f b6 01             	movzbl (%ecx),%eax
  8007b0:	84 c0                	test   %al,%al
  8007b2:	74 04                	je     8007b8 <strcmp+0x1c>
  8007b4:	3a 02                	cmp    (%edx),%al
  8007b6:	74 ef                	je     8007a7 <strcmp+0xb>
  8007b8:	0f b6 c0             	movzbl %al,%eax
  8007bb:	0f b6 12             	movzbl (%edx),%edx
  8007be:	29 d0                	sub    %edx,%eax
  8007c0:	5d                   	pop    %ebp
  8007c1:	c3                   	ret

008007c2 <strncmp>:
  8007c2:	55                   	push   %ebp
  8007c3:	89 e5                	mov    %esp,%ebp
  8007c5:	53                   	push   %ebx
  8007c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007cc:	8b 55 10             	mov    0x10(%ebp),%edx
  8007cf:	eb 09                	jmp    8007da <strncmp+0x18>
  8007d1:	83 ea 01             	sub    $0x1,%edx
  8007d4:	83 c0 01             	add    $0x1,%eax
  8007d7:	83 c1 01             	add    $0x1,%ecx
  8007da:	85 d2                	test   %edx,%edx
  8007dc:	74 18                	je     8007f6 <strncmp+0x34>
  8007de:	0f b6 18             	movzbl (%eax),%ebx
  8007e1:	84 db                	test   %bl,%bl
  8007e3:	74 04                	je     8007e9 <strncmp+0x27>
  8007e5:	3a 19                	cmp    (%ecx),%bl
  8007e7:	74 e8                	je     8007d1 <strncmp+0xf>
  8007e9:	0f b6 00             	movzbl (%eax),%eax
  8007ec:	0f b6 11             	movzbl (%ecx),%edx
  8007ef:	29 d0                	sub    %edx,%eax
  8007f1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007f4:	c9                   	leave
  8007f5:	c3                   	ret
  8007f6:	b8 00 00 00 00       	mov    $0x0,%eax
  8007fb:	eb f4                	jmp    8007f1 <strncmp+0x2f>

008007fd <strchr>:
  8007fd:	55                   	push   %ebp
  8007fe:	89 e5                	mov    %esp,%ebp
  800800:	8b 45 08             	mov    0x8(%ebp),%eax
  800803:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800807:	eb 03                	jmp    80080c <strchr+0xf>
  800809:	83 c0 01             	add    $0x1,%eax
  80080c:	0f b6 10             	movzbl (%eax),%edx
  80080f:	84 d2                	test   %dl,%dl
  800811:	74 06                	je     800819 <strchr+0x1c>
  800813:	38 ca                	cmp    %cl,%dl
  800815:	75 f2                	jne    800809 <strchr+0xc>
  800817:	eb 05                	jmp    80081e <strchr+0x21>
  800819:	b8 00 00 00 00       	mov    $0x0,%eax
  80081e:	5d                   	pop    %ebp
  80081f:	c3                   	ret

00800820 <strfind>:
  800820:	55                   	push   %ebp
  800821:	89 e5                	mov    %esp,%ebp
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80082a:	0f b6 10             	movzbl (%eax),%edx
  80082d:	38 ca                	cmp    %cl,%dl
  80082f:	74 09                	je     80083a <strfind+0x1a>
  800831:	84 d2                	test   %dl,%dl
  800833:	74 05                	je     80083a <strfind+0x1a>
  800835:	83 c0 01             	add    $0x1,%eax
  800838:	eb f0                	jmp    80082a <strfind+0xa>
  80083a:	5d                   	pop    %ebp
  80083b:	c3                   	ret

0080083c <memset>:
  80083c:	55                   	push   %ebp
  80083d:	89 e5                	mov    %esp,%ebp
  80083f:	57                   	push   %edi
  800840:	8b 55 08             	mov    0x8(%ebp),%edx
  800843:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800846:	85 c9                	test   %ecx,%ecx
  800848:	74 24                	je     80086e <memset+0x32>
  80084a:	89 d0                	mov    %edx,%eax
  80084c:	09 c8                	or     %ecx,%eax
  80084e:	a8 03                	test   $0x3,%al
  800850:	75 14                	jne    800866 <memset+0x2a>
  800852:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800856:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  80085c:	c1 e9 02             	shr    $0x2,%ecx
  80085f:	89 d7                	mov    %edx,%edi
  800861:	fc                   	cld
  800862:	f3 ab                	rep stos %eax,%es:(%edi)
  800864:	eb 08                	jmp    80086e <memset+0x32>
  800866:	89 d7                	mov    %edx,%edi
  800868:	8b 45 0c             	mov    0xc(%ebp),%eax
  80086b:	fc                   	cld
  80086c:	f3 aa                	rep stos %al,%es:(%edi)
  80086e:	89 d0                	mov    %edx,%eax
  800870:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800873:	c9                   	leave
  800874:	c3                   	ret

00800875 <memmove>:
  800875:	55                   	push   %ebp
  800876:	89 e5                	mov    %esp,%ebp
  800878:	57                   	push   %edi
  800879:	56                   	push   %esi
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	8b 75 0c             	mov    0xc(%ebp),%esi
  800880:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800883:	39 c6                	cmp    %eax,%esi
  800885:	73 32                	jae    8008b9 <memmove+0x44>
  800887:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  80088a:	39 d0                	cmp    %edx,%eax
  80088c:	73 2b                	jae    8008b9 <memmove+0x44>
  80088e:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800891:	89 fe                	mov    %edi,%esi
  800893:	09 ce                	or     %ecx,%esi
  800895:	09 d6                	or     %edx,%esi
  800897:	f7 c6 03 00 00 00    	test   $0x3,%esi
  80089d:	75 0e                	jne    8008ad <memmove+0x38>
  80089f:	83 ef 04             	sub    $0x4,%edi
  8008a2:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008a5:	c1 e9 02             	shr    $0x2,%ecx
  8008a8:	fd                   	std
  8008a9:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008ab:	eb 09                	jmp    8008b6 <memmove+0x41>
  8008ad:	83 ef 01             	sub    $0x1,%edi
  8008b0:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008b3:	fd                   	std
  8008b4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008b6:	fc                   	cld
  8008b7:	eb 1a                	jmp    8008d3 <memmove+0x5e>
  8008b9:	89 c2                	mov    %eax,%edx
  8008bb:	09 ca                	or     %ecx,%edx
  8008bd:	09 f2                	or     %esi,%edx
  8008bf:	f6 c2 03             	test   $0x3,%dl
  8008c2:	75 0a                	jne    8008ce <memmove+0x59>
  8008c4:	c1 e9 02             	shr    $0x2,%ecx
  8008c7:	89 c7                	mov    %eax,%edi
  8008c9:	fc                   	cld
  8008ca:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008cc:	eb 05                	jmp    8008d3 <memmove+0x5e>
  8008ce:	89 c7                	mov    %eax,%edi
  8008d0:	fc                   	cld
  8008d1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008d3:	5e                   	pop    %esi
  8008d4:	5f                   	pop    %edi
  8008d5:	5d                   	pop    %ebp
  8008d6:	c3                   	ret

008008d7 <memcpy>:
  8008d7:	55                   	push   %ebp
  8008d8:	89 e5                	mov    %esp,%ebp
  8008da:	83 ec 0c             	sub    $0xc,%esp
  8008dd:	ff 75 10             	push   0x10(%ebp)
  8008e0:	ff 75 0c             	push   0xc(%ebp)
  8008e3:	ff 75 08             	push   0x8(%ebp)
  8008e6:	e8 8a ff ff ff       	call   800875 <memmove>
  8008eb:	c9                   	leave
  8008ec:	c3                   	ret

008008ed <memcmp>:
  8008ed:	55                   	push   %ebp
  8008ee:	89 e5                	mov    %esp,%ebp
  8008f0:	56                   	push   %esi
  8008f1:	53                   	push   %ebx
  8008f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008f8:	89 c6                	mov    %eax,%esi
  8008fa:	03 75 10             	add    0x10(%ebp),%esi
  8008fd:	eb 06                	jmp    800905 <memcmp+0x18>
  8008ff:	83 c0 01             	add    $0x1,%eax
  800902:	83 c2 01             	add    $0x1,%edx
  800905:	39 f0                	cmp    %esi,%eax
  800907:	74 14                	je     80091d <memcmp+0x30>
  800909:	0f b6 08             	movzbl (%eax),%ecx
  80090c:	0f b6 1a             	movzbl (%edx),%ebx
  80090f:	38 d9                	cmp    %bl,%cl
  800911:	74 ec                	je     8008ff <memcmp+0x12>
  800913:	0f b6 c1             	movzbl %cl,%eax
  800916:	0f b6 db             	movzbl %bl,%ebx
  800919:	29 d8                	sub    %ebx,%eax
  80091b:	eb 05                	jmp    800922 <memcmp+0x35>
  80091d:	b8 00 00 00 00       	mov    $0x0,%eax
  800922:	5b                   	pop    %ebx
  800923:	5e                   	pop    %esi
  800924:	5d                   	pop    %ebp
  800925:	c3                   	ret

00800926 <memfind>:
  800926:	55                   	push   %ebp
  800927:	89 e5                	mov    %esp,%ebp
  800929:	8b 45 08             	mov    0x8(%ebp),%eax
  80092c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80092f:	89 c2                	mov    %eax,%edx
  800931:	03 55 10             	add    0x10(%ebp),%edx
  800934:	eb 03                	jmp    800939 <memfind+0x13>
  800936:	83 c0 01             	add    $0x1,%eax
  800939:	39 d0                	cmp    %edx,%eax
  80093b:	73 04                	jae    800941 <memfind+0x1b>
  80093d:	38 08                	cmp    %cl,(%eax)
  80093f:	75 f5                	jne    800936 <memfind+0x10>
  800941:	5d                   	pop    %ebp
  800942:	c3                   	ret

00800943 <strtol>:
  800943:	55                   	push   %ebp
  800944:	89 e5                	mov    %esp,%ebp
  800946:	57                   	push   %edi
  800947:	56                   	push   %esi
  800948:	53                   	push   %ebx
  800949:	8b 55 08             	mov    0x8(%ebp),%edx
  80094c:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80094f:	eb 03                	jmp    800954 <strtol+0x11>
  800951:	83 c2 01             	add    $0x1,%edx
  800954:	0f b6 02             	movzbl (%edx),%eax
  800957:	3c 20                	cmp    $0x20,%al
  800959:	74 f6                	je     800951 <strtol+0xe>
  80095b:	3c 09                	cmp    $0x9,%al
  80095d:	74 f2                	je     800951 <strtol+0xe>
  80095f:	3c 2b                	cmp    $0x2b,%al
  800961:	74 2a                	je     80098d <strtol+0x4a>
  800963:	bf 00 00 00 00       	mov    $0x0,%edi
  800968:	3c 2d                	cmp    $0x2d,%al
  80096a:	74 2b                	je     800997 <strtol+0x54>
  80096c:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800972:	75 0f                	jne    800983 <strtol+0x40>
  800974:	80 3a 30             	cmpb   $0x30,(%edx)
  800977:	74 28                	je     8009a1 <strtol+0x5e>
  800979:	85 db                	test   %ebx,%ebx
  80097b:	b8 0a 00 00 00       	mov    $0xa,%eax
  800980:	0f 44 d8             	cmove  %eax,%ebx
  800983:	b9 00 00 00 00       	mov    $0x0,%ecx
  800988:	89 5d 10             	mov    %ebx,0x10(%ebp)
  80098b:	eb 46                	jmp    8009d3 <strtol+0x90>
  80098d:	83 c2 01             	add    $0x1,%edx
  800990:	bf 00 00 00 00       	mov    $0x0,%edi
  800995:	eb d5                	jmp    80096c <strtol+0x29>
  800997:	83 c2 01             	add    $0x1,%edx
  80099a:	bf 01 00 00 00       	mov    $0x1,%edi
  80099f:	eb cb                	jmp    80096c <strtol+0x29>
  8009a1:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009a5:	74 0e                	je     8009b5 <strtol+0x72>
  8009a7:	85 db                	test   %ebx,%ebx
  8009a9:	75 d8                	jne    800983 <strtol+0x40>
  8009ab:	83 c2 01             	add    $0x1,%edx
  8009ae:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009b3:	eb ce                	jmp    800983 <strtol+0x40>
  8009b5:	83 c2 02             	add    $0x2,%edx
  8009b8:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009bd:	eb c4                	jmp    800983 <strtol+0x40>
  8009bf:	0f be c0             	movsbl %al,%eax
  8009c2:	83 e8 30             	sub    $0x30,%eax
  8009c5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009c8:	7d 3a                	jge    800a04 <strtol+0xc1>
  8009ca:	83 c2 01             	add    $0x1,%edx
  8009cd:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009d1:	01 c1                	add    %eax,%ecx
  8009d3:	0f b6 02             	movzbl (%edx),%eax
  8009d6:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009d9:	89 f3                	mov    %esi,%ebx
  8009db:	80 fb 09             	cmp    $0x9,%bl
  8009de:	76 df                	jbe    8009bf <strtol+0x7c>
  8009e0:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009e3:	89 f3                	mov    %esi,%ebx
  8009e5:	80 fb 19             	cmp    $0x19,%bl
  8009e8:	77 08                	ja     8009f2 <strtol+0xaf>
  8009ea:	0f be c0             	movsbl %al,%eax
  8009ed:	83 e8 57             	sub    $0x57,%eax
  8009f0:	eb d3                	jmp    8009c5 <strtol+0x82>
  8009f2:	8d 70 bf             	lea    -0x41(%eax),%esi
  8009f5:	89 f3                	mov    %esi,%ebx
  8009f7:	80 fb 19             	cmp    $0x19,%bl
  8009fa:	77 08                	ja     800a04 <strtol+0xc1>
  8009fc:	0f be c0             	movsbl %al,%eax
  8009ff:	83 e8 37             	sub    $0x37,%eax
  800a02:	eb c1                	jmp    8009c5 <strtol+0x82>
  800a04:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a08:	74 05                	je     800a0f <strtol+0xcc>
  800a0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a0d:	89 10                	mov    %edx,(%eax)
  800a0f:	89 c8                	mov    %ecx,%eax
  800a11:	f7 d8                	neg    %eax
  800a13:	85 ff                	test   %edi,%edi
  800a15:	0f 45 c8             	cmovne %eax,%ecx
  800a18:	89 c8                	mov    %ecx,%eax
  800a1a:	5b                   	pop    %ebx
  800a1b:	5e                   	pop    %esi
  800a1c:	5f                   	pop    %edi
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret

00800a1f <syscall>:
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	57                   	push   %edi
  800a23:	56                   	push   %esi
  800a24:	53                   	push   %ebx
  800a25:	83 ec 1c             	sub    $0x1c,%esp
  800a28:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a2b:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a2e:	89 ca                	mov    %ecx,%edx
  800a30:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a33:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a36:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a39:	8b 75 14             	mov    0x14(%ebp),%esi
  800a3c:	cd 30                	int    $0x30
  800a3e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a42:	74 04                	je     800a48 <syscall+0x29>
  800a44:	85 c0                	test   %eax,%eax
  800a46:	7f 08                	jg     800a50 <syscall+0x31>
  800a48:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a4b:	5b                   	pop    %ebx
  800a4c:	5e                   	pop    %esi
  800a4d:	5f                   	pop    %edi
  800a4e:	5d                   	pop    %ebp
  800a4f:	c3                   	ret
  800a50:	83 ec 0c             	sub    $0xc,%esp
  800a53:	50                   	push   %eax
  800a54:	ff 75 e0             	push   -0x20(%ebp)
  800a57:	68 ee 16 80 00       	push   $0x8016ee
  800a5c:	6a 1e                	push   $0x1e
  800a5e:	68 0b 17 80 00       	push   $0x80170b
  800a63:	e8 73 06 00 00       	call   8010db <_panic>

00800a68 <sys_cputs>:
  800a68:	55                   	push   %ebp
  800a69:	89 e5                	mov    %esp,%ebp
  800a6b:	83 ec 08             	sub    $0x8,%esp
  800a6e:	6a 00                	push   $0x0
  800a70:	6a 00                	push   $0x0
  800a72:	6a 00                	push   $0x0
  800a74:	ff 75 0c             	push   0xc(%ebp)
  800a77:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a7a:	ba 00 00 00 00       	mov    $0x0,%edx
  800a7f:	b8 00 00 00 00       	mov    $0x0,%eax
  800a84:	e8 96 ff ff ff       	call   800a1f <syscall>
  800a89:	83 c4 10             	add    $0x10,%esp
  800a8c:	c9                   	leave
  800a8d:	c3                   	ret

00800a8e <sys_cgetc>:
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 08             	sub    $0x8,%esp
  800a94:	6a 00                	push   $0x0
  800a96:	6a 00                	push   $0x0
  800a98:	6a 00                	push   $0x0
  800a9a:	6a 00                	push   $0x0
  800a9c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800aa1:	ba 00 00 00 00       	mov    $0x0,%edx
  800aa6:	b8 01 00 00 00       	mov    $0x1,%eax
  800aab:	e8 6f ff ff ff       	call   800a1f <syscall>
  800ab0:	c9                   	leave
  800ab1:	c3                   	ret

00800ab2 <sys_env_destroy>:
  800ab2:	55                   	push   %ebp
  800ab3:	89 e5                	mov    %esp,%ebp
  800ab5:	83 ec 08             	sub    $0x8,%esp
  800ab8:	6a 00                	push   $0x0
  800aba:	6a 00                	push   $0x0
  800abc:	6a 00                	push   $0x0
  800abe:	6a 00                	push   $0x0
  800ac0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ac3:	ba 01 00 00 00       	mov    $0x1,%edx
  800ac8:	b8 03 00 00 00       	mov    $0x3,%eax
  800acd:	e8 4d ff ff ff       	call   800a1f <syscall>
  800ad2:	c9                   	leave
  800ad3:	c3                   	ret

00800ad4 <sys_getenvid>:
  800ad4:	55                   	push   %ebp
  800ad5:	89 e5                	mov    %esp,%ebp
  800ad7:	83 ec 08             	sub    $0x8,%esp
  800ada:	6a 00                	push   $0x0
  800adc:	6a 00                	push   $0x0
  800ade:	6a 00                	push   $0x0
  800ae0:	6a 00                	push   $0x0
  800ae2:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ae7:	ba 00 00 00 00       	mov    $0x0,%edx
  800aec:	b8 02 00 00 00       	mov    $0x2,%eax
  800af1:	e8 29 ff ff ff       	call   800a1f <syscall>
  800af6:	c9                   	leave
  800af7:	c3                   	ret

00800af8 <sys_yield>:
  800af8:	55                   	push   %ebp
  800af9:	89 e5                	mov    %esp,%ebp
  800afb:	83 ec 08             	sub    $0x8,%esp
  800afe:	6a 00                	push   $0x0
  800b00:	6a 00                	push   $0x0
  800b02:	6a 00                	push   $0x0
  800b04:	6a 00                	push   $0x0
  800b06:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b0b:	ba 00 00 00 00       	mov    $0x0,%edx
  800b10:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b15:	e8 05 ff ff ff       	call   800a1f <syscall>
  800b1a:	83 c4 10             	add    $0x10,%esp
  800b1d:	c9                   	leave
  800b1e:	c3                   	ret

00800b1f <sys_page_alloc>:
  800b1f:	55                   	push   %ebp
  800b20:	89 e5                	mov    %esp,%ebp
  800b22:	83 ec 08             	sub    $0x8,%esp
  800b25:	6a 00                	push   $0x0
  800b27:	6a 00                	push   $0x0
  800b29:	ff 75 10             	push   0x10(%ebp)
  800b2c:	ff 75 0c             	push   0xc(%ebp)
  800b2f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b32:	ba 01 00 00 00       	mov    $0x1,%edx
  800b37:	b8 04 00 00 00       	mov    $0x4,%eax
  800b3c:	e8 de fe ff ff       	call   800a1f <syscall>
  800b41:	c9                   	leave
  800b42:	c3                   	ret

00800b43 <sys_page_map>:
  800b43:	55                   	push   %ebp
  800b44:	89 e5                	mov    %esp,%ebp
  800b46:	83 ec 08             	sub    $0x8,%esp
  800b49:	ff 75 18             	push   0x18(%ebp)
  800b4c:	ff 75 14             	push   0x14(%ebp)
  800b4f:	ff 75 10             	push   0x10(%ebp)
  800b52:	ff 75 0c             	push   0xc(%ebp)
  800b55:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b58:	ba 01 00 00 00       	mov    $0x1,%edx
  800b5d:	b8 05 00 00 00       	mov    $0x5,%eax
  800b62:	e8 b8 fe ff ff       	call   800a1f <syscall>
  800b67:	c9                   	leave
  800b68:	c3                   	ret

00800b69 <sys_page_unmap>:
  800b69:	55                   	push   %ebp
  800b6a:	89 e5                	mov    %esp,%ebp
  800b6c:	83 ec 08             	sub    $0x8,%esp
  800b6f:	6a 00                	push   $0x0
  800b71:	6a 00                	push   $0x0
  800b73:	6a 00                	push   $0x0
  800b75:	ff 75 0c             	push   0xc(%ebp)
  800b78:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b7b:	ba 01 00 00 00       	mov    $0x1,%edx
  800b80:	b8 06 00 00 00       	mov    $0x6,%eax
  800b85:	e8 95 fe ff ff       	call   800a1f <syscall>
  800b8a:	c9                   	leave
  800b8b:	c3                   	ret

00800b8c <sys_env_set_status>:
  800b8c:	55                   	push   %ebp
  800b8d:	89 e5                	mov    %esp,%ebp
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	6a 00                	push   $0x0
  800b94:	6a 00                	push   $0x0
  800b96:	6a 00                	push   $0x0
  800b98:	ff 75 0c             	push   0xc(%ebp)
  800b9b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b9e:	ba 01 00 00 00       	mov    $0x1,%edx
  800ba3:	b8 08 00 00 00       	mov    $0x8,%eax
  800ba8:	e8 72 fe ff ff       	call   800a1f <syscall>
  800bad:	c9                   	leave
  800bae:	c3                   	ret

00800baf <sys_env_set_pgfault_upcall>:
  800baf:	55                   	push   %ebp
  800bb0:	89 e5                	mov    %esp,%ebp
  800bb2:	83 ec 08             	sub    $0x8,%esp
  800bb5:	6a 00                	push   $0x0
  800bb7:	6a 00                	push   $0x0
  800bb9:	6a 00                	push   $0x0
  800bbb:	ff 75 0c             	push   0xc(%ebp)
  800bbe:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc1:	ba 01 00 00 00       	mov    $0x1,%edx
  800bc6:	b8 09 00 00 00       	mov    $0x9,%eax
  800bcb:	e8 4f fe ff ff       	call   800a1f <syscall>
  800bd0:	c9                   	leave
  800bd1:	c3                   	ret

00800bd2 <sys_ipc_try_send>:
  800bd2:	55                   	push   %ebp
  800bd3:	89 e5                	mov    %esp,%ebp
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	6a 00                	push   $0x0
  800bda:	ff 75 14             	push   0x14(%ebp)
  800bdd:	ff 75 10             	push   0x10(%ebp)
  800be0:	ff 75 0c             	push   0xc(%ebp)
  800be3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800be6:	ba 00 00 00 00       	mov    $0x0,%edx
  800beb:	b8 0b 00 00 00       	mov    $0xb,%eax
  800bf0:	e8 2a fe ff ff       	call   800a1f <syscall>
  800bf5:	c9                   	leave
  800bf6:	c3                   	ret

00800bf7 <sys_ipc_recv>:
  800bf7:	55                   	push   %ebp
  800bf8:	89 e5                	mov    %esp,%ebp
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	6a 00                	push   $0x0
  800bff:	6a 00                	push   $0x0
  800c01:	6a 00                	push   $0x0
  800c03:	6a 00                	push   $0x0
  800c05:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c08:	ba 01 00 00 00       	mov    $0x1,%edx
  800c0d:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c12:	e8 08 fe ff ff       	call   800a1f <syscall>
  800c17:	c9                   	leave
  800c18:	c3                   	ret

00800c19 <sys_env_get_priority>:
  800c19:	55                   	push   %ebp
  800c1a:	89 e5                	mov    %esp,%ebp
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	6a 00                	push   $0x0
  800c21:	6a 00                	push   $0x0
  800c23:	6a 00                	push   $0x0
  800c25:	6a 00                	push   $0x0
  800c27:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c2a:	ba 00 00 00 00       	mov    $0x0,%edx
  800c2f:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c34:	e8 e6 fd ff ff       	call   800a1f <syscall>
  800c39:	c9                   	leave
  800c3a:	c3                   	ret

00800c3b <sys_env_set_priority>:
  800c3b:	55                   	push   %ebp
  800c3c:	89 e5                	mov    %esp,%ebp
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	6a 00                	push   $0x0
  800c43:	6a 00                	push   $0x0
  800c45:	6a 00                	push   $0x0
  800c47:	ff 75 0c             	push   0xc(%ebp)
  800c4a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c4d:	ba 00 00 00 00       	mov    $0x0,%edx
  800c52:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c57:	e8 c3 fd ff ff       	call   800a1f <syscall>
  800c5c:	c9                   	leave
  800c5d:	c3                   	ret

00800c5e <duppage>:
  800c5e:	55                   	push   %ebp
  800c5f:	89 e5                	mov    %esp,%ebp
  800c61:	56                   	push   %esi
  800c62:	53                   	push   %ebx
  800c63:	89 c1                	mov    %eax,%ecx
  800c65:	89 d6                	mov    %edx,%esi
  800c67:	c1 e6 0c             	shl    $0xc,%esi
  800c6a:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800c71:	89 d0                	mov    %edx,%eax
  800c73:	f7 d0                	not    %eax
  800c75:	a8 05                	test   $0x5,%al
  800c77:	75 5a                	jne    800cd3 <duppage+0x75>
  800c79:	89 d0                	mov    %edx,%eax
  800c7b:	83 e0 18             	and    $0x18,%eax
  800c7e:	83 f8 01             	cmp    $0x1,%eax
  800c81:	19 c0                	sbb    %eax,%eax
  800c83:	83 e0 e8             	and    $0xffffffe8,%eax
  800c86:	83 c0 1d             	add    $0x1d,%eax
  800c89:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800c8f:	74 68                	je     800cf9 <duppage+0x9b>
  800c91:	80 cc 08             	or     $0x8,%ah
  800c94:	89 c3                	mov    %eax,%ebx
  800c96:	83 ec 0c             	sub    $0xc,%esp
  800c99:	53                   	push   %ebx
  800c9a:	56                   	push   %esi
  800c9b:	51                   	push   %ecx
  800c9c:	56                   	push   %esi
  800c9d:	6a 00                	push   $0x0
  800c9f:	e8 9f fe ff ff       	call   800b43 <sys_page_map>
  800ca4:	83 c4 20             	add    $0x20,%esp
  800ca7:	85 c0                	test   %eax,%eax
  800ca9:	78 3c                	js     800ce7 <duppage+0x89>
  800cab:	83 ec 0c             	sub    $0xc,%esp
  800cae:	53                   	push   %ebx
  800caf:	56                   	push   %esi
  800cb0:	6a 00                	push   $0x0
  800cb2:	56                   	push   %esi
  800cb3:	6a 00                	push   $0x0
  800cb5:	e8 89 fe ff ff       	call   800b43 <sys_page_map>
  800cba:	83 c4 20             	add    $0x20,%esp
  800cbd:	85 c0                	test   %eax,%eax
  800cbf:	79 4d                	jns    800d0e <duppage+0xb0>
  800cc1:	50                   	push   %eax
  800cc2:	68 f4 14 80 00       	push   $0x8014f4
  800cc7:	6a 57                	push   $0x57
  800cc9:	68 19 17 80 00       	push   $0x801719
  800cce:	e8 08 04 00 00       	call   8010db <_panic>
  800cd3:	83 ec 04             	sub    $0x4,%esp
  800cd6:	68 98 14 80 00       	push   $0x801498
  800cdb:	6a 47                	push   $0x47
  800cdd:	68 19 17 80 00       	push   $0x801719
  800ce2:	e8 f4 03 00 00       	call   8010db <_panic>
  800ce7:	50                   	push   %eax
  800ce8:	68 c8 14 80 00       	push   $0x8014c8
  800ced:	6a 53                	push   $0x53
  800cef:	68 19 17 80 00       	push   $0x801719
  800cf4:	e8 e2 03 00 00       	call   8010db <_panic>
  800cf9:	83 ec 0c             	sub    $0xc,%esp
  800cfc:	50                   	push   %eax
  800cfd:	56                   	push   %esi
  800cfe:	51                   	push   %ecx
  800cff:	56                   	push   %esi
  800d00:	6a 00                	push   $0x0
  800d02:	e8 3c fe ff ff       	call   800b43 <sys_page_map>
  800d07:	83 c4 20             	add    $0x20,%esp
  800d0a:	85 c0                	test   %eax,%eax
  800d0c:	78 0c                	js     800d1a <duppage+0xbc>
  800d0e:	b8 00 00 00 00       	mov    $0x0,%eax
  800d13:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d16:	5b                   	pop    %ebx
  800d17:	5e                   	pop    %esi
  800d18:	5d                   	pop    %ebp
  800d19:	c3                   	ret
  800d1a:	50                   	push   %eax
  800d1b:	68 1c 15 80 00       	push   $0x80151c
  800d20:	6a 5b                	push   $0x5b
  800d22:	68 19 17 80 00       	push   $0x801719
  800d27:	e8 af 03 00 00       	call   8010db <_panic>

00800d2c <dup_or_share>:
  800d2c:	55                   	push   %ebp
  800d2d:	89 e5                	mov    %esp,%ebp
  800d2f:	57                   	push   %edi
  800d30:	56                   	push   %esi
  800d31:	53                   	push   %ebx
  800d32:	83 ec 0c             	sub    $0xc,%esp
  800d35:	89 c7                	mov    %eax,%edi
  800d37:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d3e:	a8 01                	test   $0x1,%al
  800d40:	74 33                	je     800d75 <dup_or_share+0x49>
  800d42:	89 d6                	mov    %edx,%esi
  800d44:	21 c1                	and    %eax,%ecx
  800d46:	89 cb                	mov    %ecx,%ebx
  800d48:	83 e3 02             	and    $0x2,%ebx
  800d4b:	89 da                	mov    %ebx,%edx
  800d4d:	83 ca 18             	or     $0x18,%edx
  800d50:	a8 18                	test   $0x18,%al
  800d52:	0f 45 da             	cmovne %edx,%ebx
  800d55:	c1 e6 0c             	shl    $0xc,%esi
  800d58:	83 e0 1a             	and    $0x1a,%eax
  800d5b:	83 f8 02             	cmp    $0x2,%eax
  800d5e:	74 32                	je     800d92 <dup_or_share+0x66>
  800d60:	83 ec 0c             	sub    $0xc,%esp
  800d63:	53                   	push   %ebx
  800d64:	56                   	push   %esi
  800d65:	57                   	push   %edi
  800d66:	56                   	push   %esi
  800d67:	6a 00                	push   $0x0
  800d69:	e8 d5 fd ff ff       	call   800b43 <sys_page_map>
  800d6e:	83 c4 20             	add    $0x20,%esp
  800d71:	85 c0                	test   %eax,%eax
  800d73:	78 08                	js     800d7d <dup_or_share+0x51>
  800d75:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800d78:	5b                   	pop    %ebx
  800d79:	5e                   	pop    %esi
  800d7a:	5f                   	pop    %edi
  800d7b:	5d                   	pop    %ebp
  800d7c:	c3                   	ret
  800d7d:	50                   	push   %eax
  800d7e:	68 48 15 80 00       	push   $0x801548
  800d83:	68 84 00 00 00       	push   $0x84
  800d88:	68 19 17 80 00       	push   $0x801719
  800d8d:	e8 49 03 00 00       	call   8010db <_panic>
  800d92:	83 ec 04             	sub    $0x4,%esp
  800d95:	53                   	push   %ebx
  800d96:	56                   	push   %esi
  800d97:	57                   	push   %edi
  800d98:	e8 82 fd ff ff       	call   800b1f <sys_page_alloc>
  800d9d:	83 c4 10             	add    $0x10,%esp
  800da0:	85 c0                	test   %eax,%eax
  800da2:	78 57                	js     800dfb <dup_or_share+0xcf>
  800da4:	83 ec 0c             	sub    $0xc,%esp
  800da7:	53                   	push   %ebx
  800da8:	68 00 00 40 00       	push   $0x400000
  800dad:	6a 00                	push   $0x0
  800daf:	56                   	push   %esi
  800db0:	57                   	push   %edi
  800db1:	e8 8d fd ff ff       	call   800b43 <sys_page_map>
  800db6:	83 c4 20             	add    $0x20,%esp
  800db9:	85 c0                	test   %eax,%eax
  800dbb:	78 53                	js     800e10 <dup_or_share+0xe4>
  800dbd:	83 ec 04             	sub    $0x4,%esp
  800dc0:	68 00 10 00 00       	push   $0x1000
  800dc5:	56                   	push   %esi
  800dc6:	68 00 00 40 00       	push   $0x400000
  800dcb:	e8 a5 fa ff ff       	call   800875 <memmove>
  800dd0:	83 c4 08             	add    $0x8,%esp
  800dd3:	68 00 00 40 00       	push   $0x400000
  800dd8:	6a 00                	push   $0x0
  800dda:	e8 8a fd ff ff       	call   800b69 <sys_page_unmap>
  800ddf:	83 c4 10             	add    $0x10,%esp
  800de2:	85 c0                	test   %eax,%eax
  800de4:	79 8f                	jns    800d75 <dup_or_share+0x49>
  800de6:	50                   	push   %eax
  800de7:	68 63 17 80 00       	push   $0x801763
  800dec:	68 8d 00 00 00       	push   $0x8d
  800df1:	68 19 17 80 00       	push   $0x801719
  800df6:	e8 e0 02 00 00       	call   8010db <_panic>
  800dfb:	50                   	push   %eax
  800dfc:	68 68 15 80 00       	push   $0x801568
  800e01:	68 88 00 00 00       	push   $0x88
  800e06:	68 19 17 80 00       	push   $0x801719
  800e0b:	e8 cb 02 00 00       	call   8010db <_panic>
  800e10:	50                   	push   %eax
  800e11:	68 48 15 80 00       	push   $0x801548
  800e16:	68 8a 00 00 00       	push   $0x8a
  800e1b:	68 19 17 80 00       	push   $0x801719
  800e20:	e8 b6 02 00 00       	call   8010db <_panic>

00800e25 <pgfault>:
  800e25:	55                   	push   %ebp
  800e26:	89 e5                	mov    %esp,%ebp
  800e28:	53                   	push   %ebx
  800e29:	83 ec 08             	sub    $0x8,%esp
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8b 18                	mov    (%eax),%ebx
  800e31:	89 d8                	mov    %ebx,%eax
  800e33:	c1 e8 0c             	shr    $0xc,%eax
  800e36:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e3d:	6a 07                	push   $0x7
  800e3f:	68 00 f0 7f 00       	push   $0x7ff000
  800e44:	6a 00                	push   $0x0
  800e46:	e8 d4 fc ff ff       	call   800b1f <sys_page_alloc>
  800e4b:	83 c4 10             	add    $0x10,%esp
  800e4e:	85 c0                	test   %eax,%eax
  800e50:	78 51                	js     800ea3 <pgfault+0x7e>
  800e52:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800e58:	83 ec 04             	sub    $0x4,%esp
  800e5b:	68 00 10 00 00       	push   $0x1000
  800e60:	53                   	push   %ebx
  800e61:	68 00 f0 7f 00       	push   $0x7ff000
  800e66:	e8 0a fa ff ff       	call   800875 <memmove>
  800e6b:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800e72:	53                   	push   %ebx
  800e73:	6a 00                	push   $0x0
  800e75:	68 00 f0 7f 00       	push   $0x7ff000
  800e7a:	6a 00                	push   $0x0
  800e7c:	e8 c2 fc ff ff       	call   800b43 <sys_page_map>
  800e81:	83 c4 20             	add    $0x20,%esp
  800e84:	85 c0                	test   %eax,%eax
  800e86:	78 2d                	js     800eb5 <pgfault+0x90>
  800e88:	83 ec 08             	sub    $0x8,%esp
  800e8b:	68 00 f0 7f 00       	push   $0x7ff000
  800e90:	6a 00                	push   $0x0
  800e92:	e8 d2 fc ff ff       	call   800b69 <sys_page_unmap>
  800e97:	83 c4 10             	add    $0x10,%esp
  800e9a:	85 c0                	test   %eax,%eax
  800e9c:	78 29                	js     800ec7 <pgfault+0xa2>
  800e9e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ea1:	c9                   	leave
  800ea2:	c3                   	ret
  800ea3:	50                   	push   %eax
  800ea4:	68 24 17 80 00       	push   $0x801724
  800ea9:	6a 27                	push   $0x27
  800eab:	68 19 17 80 00       	push   $0x801719
  800eb0:	e8 26 02 00 00       	call   8010db <_panic>
  800eb5:	50                   	push   %eax
  800eb6:	68 40 17 80 00       	push   $0x801740
  800ebb:	6a 2c                	push   $0x2c
  800ebd:	68 19 17 80 00       	push   $0x801719
  800ec2:	e8 14 02 00 00       	call   8010db <_panic>
  800ec7:	50                   	push   %eax
  800ec8:	68 5a 17 80 00       	push   $0x80175a
  800ecd:	6a 2f                	push   $0x2f
  800ecf:	68 19 17 80 00       	push   $0x801719
  800ed4:	e8 02 02 00 00       	call   8010db <_panic>

00800ed9 <fork_v0>:
  800ed9:	55                   	push   %ebp
  800eda:	89 e5                	mov    %esp,%ebp
  800edc:	56                   	push   %esi
  800edd:	53                   	push   %ebx
  800ede:	b8 07 00 00 00       	mov    $0x7,%eax
  800ee3:	cd 30                	int    $0x30
  800ee5:	89 c6                	mov    %eax,%esi
  800ee7:	85 c0                	test   %eax,%eax
  800ee9:	78 20                	js     800f0b <fork_v0+0x32>
  800eeb:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ef0:	75 39                	jne    800f2b <fork_v0+0x52>
  800ef2:	e8 dd fb ff ff       	call   800ad4 <sys_getenvid>
  800ef7:	25 ff 03 00 00       	and    $0x3ff,%eax
  800efc:	c1 e0 07             	shl    $0x7,%eax
  800eff:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f04:	a3 04 20 80 00       	mov    %eax,0x802004
  800f09:	eb 54                	jmp    800f5f <fork_v0+0x86>
  800f0b:	50                   	push   %eax
  800f0c:	68 76 17 80 00       	push   $0x801776
  800f11:	68 a2 00 00 00       	push   $0xa2
  800f16:	68 19 17 80 00       	push   $0x801719
  800f1b:	e8 bb 01 00 00       	call   8010db <_panic>
  800f20:	83 c3 01             	add    $0x1,%ebx
  800f23:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f29:	74 22                	je     800f4d <fork_v0+0x74>
  800f2b:	89 d8                	mov    %ebx,%eax
  800f2d:	c1 e8 0a             	shr    $0xa,%eax
  800f30:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f37:	f7 d0                	not    %eax
  800f39:	a8 05                	test   $0x5,%al
  800f3b:	75 e3                	jne    800f20 <fork_v0+0x47>
  800f3d:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f42:	89 da                	mov    %ebx,%edx
  800f44:	89 f0                	mov    %esi,%eax
  800f46:	e8 e1 fd ff ff       	call   800d2c <dup_or_share>
  800f4b:	eb d3                	jmp    800f20 <fork_v0+0x47>
  800f4d:	83 ec 08             	sub    $0x8,%esp
  800f50:	6a 02                	push   $0x2
  800f52:	56                   	push   %esi
  800f53:	e8 34 fc ff ff       	call   800b8c <sys_env_set_status>
  800f58:	83 c4 10             	add    $0x10,%esp
  800f5b:	85 c0                	test   %eax,%eax
  800f5d:	78 09                	js     800f68 <fork_v0+0x8f>
  800f5f:	89 f0                	mov    %esi,%eax
  800f61:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f64:	5b                   	pop    %ebx
  800f65:	5e                   	pop    %esi
  800f66:	5d                   	pop    %ebp
  800f67:	c3                   	ret
  800f68:	50                   	push   %eax
  800f69:	68 86 17 80 00       	push   $0x801786
  800f6e:	68 b8 00 00 00       	push   $0xb8
  800f73:	68 19 17 80 00       	push   $0x801719
  800f78:	e8 5e 01 00 00       	call   8010db <_panic>

00800f7d <fork>:
  800f7d:	55                   	push   %ebp
  800f7e:	89 e5                	mov    %esp,%ebp
  800f80:	57                   	push   %edi
  800f81:	56                   	push   %esi
  800f82:	53                   	push   %ebx
  800f83:	83 ec 18             	sub    $0x18,%esp
  800f86:	68 25 0e 80 00       	push   $0x800e25
  800f8b:	e8 91 01 00 00       	call   801121 <set_pgfault_handler>
  800f90:	e8 3f fb ff ff       	call   800ad4 <sys_getenvid>
  800f95:	89 04 24             	mov    %eax,(%esp)
  800f98:	e8 7c fc ff ff       	call   800c19 <sys_env_get_priority>
  800f9d:	89 c7                	mov    %eax,%edi
  800f9f:	b8 07 00 00 00       	mov    $0x7,%eax
  800fa4:	cd 30                	int    $0x30
  800fa6:	89 c6                	mov    %eax,%esi
  800fa8:	83 c4 10             	add    $0x10,%esp
  800fab:	85 c0                	test   %eax,%eax
  800fad:	78 35                	js     800fe4 <fork+0x67>
  800faf:	bb 00 00 00 00       	mov    $0x0,%ebx
  800fb4:	75 56                	jne    80100c <fork+0x8f>
  800fb6:	e8 19 fb ff ff       	call   800ad4 <sys_getenvid>
  800fbb:	25 ff 03 00 00       	and    $0x3ff,%eax
  800fc0:	c1 e0 07             	shl    $0x7,%eax
  800fc3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800fc8:	a3 04 20 80 00       	mov    %eax,0x802004
  800fcd:	e8 02 fb ff ff       	call   800ad4 <sys_getenvid>
  800fd2:	83 ec 08             	sub    $0x8,%esp
  800fd5:	57                   	push   %edi
  800fd6:	50                   	push   %eax
  800fd7:	e8 5f fc ff ff       	call   800c3b <sys_env_set_priority>
  800fdc:	83 c4 10             	add    $0x10,%esp
  800fdf:	e9 94 00 00 00       	jmp    801078 <fork+0xfb>
  800fe4:	50                   	push   %eax
  800fe5:	68 76 17 80 00       	push   $0x801776
  800fea:	68 d5 00 00 00       	push   $0xd5
  800fef:	68 19 17 80 00       	push   $0x801719
  800ff4:	e8 e2 00 00 00       	call   8010db <_panic>
  800ff9:	83 c3 01             	add    $0x1,%ebx
  800ffc:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801002:	74 32                	je     801036 <fork+0xb9>
  801004:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  80100a:	74 ed                	je     800ff9 <fork+0x7c>
  80100c:	89 d8                	mov    %ebx,%eax
  80100e:	c1 e8 0a             	shr    $0xa,%eax
  801011:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801018:	f7 d0                	not    %eax
  80101a:	a8 05                	test   $0x5,%al
  80101c:	75 db                	jne    800ff9 <fork+0x7c>
  80101e:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801025:	f7 d0                	not    %eax
  801027:	a8 05                	test   $0x5,%al
  801029:	75 ce                	jne    800ff9 <fork+0x7c>
  80102b:	89 da                	mov    %ebx,%edx
  80102d:	89 f0                	mov    %esi,%eax
  80102f:	e8 2a fc ff ff       	call   800c5e <duppage>
  801034:	eb c3                	jmp    800ff9 <fork+0x7c>
  801036:	83 ec 04             	sub    $0x4,%esp
  801039:	6a 07                	push   $0x7
  80103b:	68 00 f0 bf ee       	push   $0xeebff000
  801040:	56                   	push   %esi
  801041:	e8 d9 fa ff ff       	call   800b1f <sys_page_alloc>
  801046:	83 c4 10             	add    $0x10,%esp
  801049:	85 c0                	test   %eax,%eax
  80104b:	78 35                	js     801082 <fork+0x105>
  80104d:	a1 04 20 80 00       	mov    0x802004,%eax
  801052:	8b 40 64             	mov    0x64(%eax),%eax
  801055:	83 ec 08             	sub    $0x8,%esp
  801058:	50                   	push   %eax
  801059:	56                   	push   %esi
  80105a:	e8 50 fb ff ff       	call   800baf <sys_env_set_pgfault_upcall>
  80105f:	83 c4 10             	add    $0x10,%esp
  801062:	85 c0                	test   %eax,%eax
  801064:	78 31                	js     801097 <fork+0x11a>
  801066:	83 ec 08             	sub    $0x8,%esp
  801069:	6a 02                	push   $0x2
  80106b:	56                   	push   %esi
  80106c:	e8 1b fb ff ff       	call   800b8c <sys_env_set_status>
  801071:	83 c4 10             	add    $0x10,%esp
  801074:	85 c0                	test   %eax,%eax
  801076:	78 34                	js     8010ac <fork+0x12f>
  801078:	89 f0                	mov    %esi,%eax
  80107a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80107d:	5b                   	pop    %ebx
  80107e:	5e                   	pop    %esi
  80107f:	5f                   	pop    %edi
  801080:	5d                   	pop    %ebp
  801081:	c3                   	ret
  801082:	50                   	push   %eax
  801083:	68 8c 15 80 00       	push   $0x80158c
  801088:	68 f3 00 00 00       	push   $0xf3
  80108d:	68 19 17 80 00       	push   $0x801719
  801092:	e8 44 00 00 00       	call   8010db <_panic>
  801097:	50                   	push   %eax
  801098:	68 b8 15 80 00       	push   $0x8015b8
  80109d:	68 f6 00 00 00       	push   $0xf6
  8010a2:	68 19 17 80 00       	push   $0x801719
  8010a7:	e8 2f 00 00 00       	call   8010db <_panic>
  8010ac:	50                   	push   %eax
  8010ad:	68 86 17 80 00       	push   $0x801786
  8010b2:	68 f9 00 00 00       	push   $0xf9
  8010b7:	68 19 17 80 00       	push   $0x801719
  8010bc:	e8 1a 00 00 00       	call   8010db <_panic>

008010c1 <sfork>:
  8010c1:	55                   	push   %ebp
  8010c2:	89 e5                	mov    %esp,%ebp
  8010c4:	83 ec 0c             	sub    $0xc,%esp
  8010c7:	68 9d 17 80 00       	push   $0x80179d
  8010cc:	68 02 01 00 00       	push   $0x102
  8010d1:	68 19 17 80 00       	push   $0x801719
  8010d6:	e8 00 00 00 00       	call   8010db <_panic>

008010db <_panic>:
  8010db:	55                   	push   %ebp
  8010dc:	89 e5                	mov    %esp,%ebp
  8010de:	56                   	push   %esi
  8010df:	53                   	push   %ebx
  8010e0:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8010e3:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8010e9:	e8 e6 f9 ff ff       	call   800ad4 <sys_getenvid>
  8010ee:	83 ec 0c             	sub    $0xc,%esp
  8010f1:	ff 75 0c             	push   0xc(%ebp)
  8010f4:	ff 75 08             	push   0x8(%ebp)
  8010f7:	56                   	push   %esi
  8010f8:	50                   	push   %eax
  8010f9:	68 ec 15 80 00       	push   $0x8015ec
  8010fe:	e8 a3 f0 ff ff       	call   8001a6 <cprintf>
  801103:	83 c4 18             	add    $0x18,%esp
  801106:	53                   	push   %ebx
  801107:	ff 75 10             	push   0x10(%ebp)
  80110a:	e8 46 f0 ff ff       	call   800155 <vcprintf>
  80110f:	c7 04 24 2b 16 80 00 	movl   $0x80162b,(%esp)
  801116:	e8 8b f0 ff ff       	call   8001a6 <cprintf>
  80111b:	83 c4 10             	add    $0x10,%esp
  80111e:	cc                   	int3
  80111f:	eb fd                	jmp    80111e <_panic+0x43>

00801121 <set_pgfault_handler>:
  801121:	55                   	push   %ebp
  801122:	89 e5                	mov    %esp,%ebp
  801124:	83 ec 08             	sub    $0x8,%esp
  801127:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  80112e:	74 0a                	je     80113a <set_pgfault_handler+0x19>
  801130:	8b 45 08             	mov    0x8(%ebp),%eax
  801133:	a3 08 20 80 00       	mov    %eax,0x802008
  801138:	c9                   	leave
  801139:	c3                   	ret
  80113a:	83 ec 04             	sub    $0x4,%esp
  80113d:	6a 07                	push   $0x7
  80113f:	68 00 f0 bf ee       	push   $0xeebff000
  801144:	6a 00                	push   $0x0
  801146:	e8 d4 f9 ff ff       	call   800b1f <sys_page_alloc>
  80114b:	83 c4 10             	add    $0x10,%esp
  80114e:	85 c0                	test   %eax,%eax
  801150:	78 e6                	js     801138 <set_pgfault_handler+0x17>
  801152:	83 ec 08             	sub    $0x8,%esp
  801155:	68 6a 11 80 00       	push   $0x80116a
  80115a:	6a 00                	push   $0x0
  80115c:	e8 4e fa ff ff       	call   800baf <sys_env_set_pgfault_upcall>
  801161:	83 c4 10             	add    $0x10,%esp
  801164:	85 c0                	test   %eax,%eax
  801166:	79 c8                	jns    801130 <set_pgfault_handler+0xf>
  801168:	eb ce                	jmp    801138 <set_pgfault_handler+0x17>

0080116a <_pgfault_upcall>:
  80116a:	54                   	push   %esp
  80116b:	a1 08 20 80 00       	mov    0x802008,%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 04             	add    $0x4,%esp
  801175:	8b 44 24 28          	mov    0x28(%esp),%eax
  801179:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80117d:	83 eb 04             	sub    $0x4,%ebx
  801180:	89 03                	mov    %eax,(%ebx)
  801182:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  801186:	58                   	pop    %eax
  801187:	58                   	pop    %eax
  801188:	61                   	popa
  801189:	83 c4 04             	add    $0x4,%esp
  80118c:	9d                   	popf
  80118d:	5c                   	pop    %esp
  80118e:	c3                   	ret
  80118f:	90                   	nop

00801190 <__udivdi3>:
  801190:	f3 0f 1e fb          	endbr32
  801194:	55                   	push   %ebp
  801195:	89 e5                	mov    %esp,%ebp
  801197:	57                   	push   %edi
  801198:	56                   	push   %esi
  801199:	53                   	push   %ebx
  80119a:	83 ec 1c             	sub    $0x1c,%esp
  80119d:	8b 7d 08             	mov    0x8(%ebp),%edi
  8011a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8011a6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011a9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8011ac:	85 c0                	test   %eax,%eax
  8011ae:	75 20                	jne    8011d0 <__udivdi3+0x40>
  8011b0:	39 de                	cmp    %ebx,%esi
  8011b2:	73 54                	jae    801208 <__udivdi3+0x78>
  8011b4:	89 f8                	mov    %edi,%eax
  8011b6:	31 ff                	xor    %edi,%edi
  8011b8:	89 f2                	mov    %esi,%edx
  8011ba:	f7 f3                	div    %ebx
  8011bc:	89 fa                	mov    %edi,%edx
  8011be:	83 c4 1c             	add    $0x1c,%esp
  8011c1:	5b                   	pop    %ebx
  8011c2:	5e                   	pop    %esi
  8011c3:	5f                   	pop    %edi
  8011c4:	5d                   	pop    %ebp
  8011c5:	c3                   	ret
  8011c6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8011cd:	00 
  8011ce:	66 90                	xchg   %ax,%ax
  8011d0:	39 c6                	cmp    %eax,%esi
  8011d2:	73 14                	jae    8011e8 <__udivdi3+0x58>
  8011d4:	31 ff                	xor    %edi,%edi
  8011d6:	31 c0                	xor    %eax,%eax
  8011d8:	89 fa                	mov    %edi,%edx
  8011da:	83 c4 1c             	add    $0x1c,%esp
  8011dd:	5b                   	pop    %ebx
  8011de:	5e                   	pop    %esi
  8011df:	5f                   	pop    %edi
  8011e0:	5d                   	pop    %ebp
  8011e1:	c3                   	ret
  8011e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8011e8:	0f bd f8             	bsr    %eax,%edi
  8011eb:	83 f7 1f             	xor    $0x1f,%edi
  8011ee:	75 48                	jne    801238 <__udivdi3+0xa8>
  8011f0:	39 f0                	cmp    %esi,%eax
  8011f2:	72 07                	jb     8011fb <__udivdi3+0x6b>
  8011f4:	31 c0                	xor    %eax,%eax
  8011f6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  8011f9:	72 dd                	jb     8011d8 <__udivdi3+0x48>
  8011fb:	b8 01 00 00 00       	mov    $0x1,%eax
  801200:	eb d6                	jmp    8011d8 <__udivdi3+0x48>
  801202:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801208:	89 d9                	mov    %ebx,%ecx
  80120a:	85 db                	test   %ebx,%ebx
  80120c:	75 0b                	jne    801219 <__udivdi3+0x89>
  80120e:	b8 01 00 00 00       	mov    $0x1,%eax
  801213:	31 d2                	xor    %edx,%edx
  801215:	f7 f3                	div    %ebx
  801217:	89 c1                	mov    %eax,%ecx
  801219:	31 d2                	xor    %edx,%edx
  80121b:	89 f0                	mov    %esi,%eax
  80121d:	f7 f1                	div    %ecx
  80121f:	89 c6                	mov    %eax,%esi
  801221:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801224:	89 f7                	mov    %esi,%edi
  801226:	f7 f1                	div    %ecx
  801228:	89 fa                	mov    %edi,%edx
  80122a:	83 c4 1c             	add    $0x1c,%esp
  80122d:	5b                   	pop    %ebx
  80122e:	5e                   	pop    %esi
  80122f:	5f                   	pop    %edi
  801230:	5d                   	pop    %ebp
  801231:	c3                   	ret
  801232:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801238:	89 f9                	mov    %edi,%ecx
  80123a:	ba 20 00 00 00       	mov    $0x20,%edx
  80123f:	29 fa                	sub    %edi,%edx
  801241:	d3 e0                	shl    %cl,%eax
  801243:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801246:	89 d1                	mov    %edx,%ecx
  801248:	89 d8                	mov    %ebx,%eax
  80124a:	d3 e8                	shr    %cl,%eax
  80124c:	89 c1                	mov    %eax,%ecx
  80124e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801251:	09 c1                	or     %eax,%ecx
  801253:	89 f0                	mov    %esi,%eax
  801255:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801258:	89 f9                	mov    %edi,%ecx
  80125a:	d3 e3                	shl    %cl,%ebx
  80125c:	89 d1                	mov    %edx,%ecx
  80125e:	d3 e8                	shr    %cl,%eax
  801260:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801263:	89 f9                	mov    %edi,%ecx
  801265:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801268:	d3 e6                	shl    %cl,%esi
  80126a:	89 d1                	mov    %edx,%ecx
  80126c:	d3 eb                	shr    %cl,%ebx
  80126e:	09 f3                	or     %esi,%ebx
  801270:	89 c6                	mov    %eax,%esi
  801272:	89 f2                	mov    %esi,%edx
  801274:	89 d8                	mov    %ebx,%eax
  801276:	f7 75 e0             	divl   -0x20(%ebp)
  801279:	89 d6                	mov    %edx,%esi
  80127b:	89 c3                	mov    %eax,%ebx
  80127d:	f7 65 dc             	mull   -0x24(%ebp)
  801280:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801283:	39 d6                	cmp    %edx,%esi
  801285:	72 21                	jb     8012a8 <__udivdi3+0x118>
  801287:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80128a:	89 f9                	mov    %edi,%ecx
  80128c:	d3 e2                	shl    %cl,%edx
  80128e:	39 c2                	cmp    %eax,%edx
  801290:	73 07                	jae    801299 <__udivdi3+0x109>
  801292:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801295:	39 d6                	cmp    %edx,%esi
  801297:	74 0f                	je     8012a8 <__udivdi3+0x118>
  801299:	89 d8                	mov    %ebx,%eax
  80129b:	31 ff                	xor    %edi,%edi
  80129d:	e9 36 ff ff ff       	jmp    8011d8 <__udivdi3+0x48>
  8012a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012a8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8012ab:	31 ff                	xor    %edi,%edi
  8012ad:	e9 26 ff ff ff       	jmp    8011d8 <__udivdi3+0x48>
  8012b2:	66 90                	xchg   %ax,%ax
  8012b4:	66 90                	xchg   %ax,%ax
  8012b6:	66 90                	xchg   %ax,%ax
  8012b8:	66 90                	xchg   %ax,%ax
  8012ba:	66 90                	xchg   %ax,%ax
  8012bc:	66 90                	xchg   %ax,%ax
  8012be:	66 90                	xchg   %ax,%ax

008012c0 <__umoddi3>:
  8012c0:	f3 0f 1e fb          	endbr32
  8012c4:	55                   	push   %ebp
  8012c5:	89 e5                	mov    %esp,%ebp
  8012c7:	57                   	push   %edi
  8012c8:	56                   	push   %esi
  8012c9:	53                   	push   %ebx
  8012ca:	83 ec 2c             	sub    $0x2c,%esp
  8012cd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8012d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012d3:	8b 75 08             	mov    0x8(%ebp),%esi
  8012d6:	8b 7d 10             	mov    0x10(%ebp),%edi
  8012d9:	89 da                	mov    %ebx,%edx
  8012db:	85 c0                	test   %eax,%eax
  8012dd:	75 19                	jne    8012f8 <__umoddi3+0x38>
  8012df:	39 fb                	cmp    %edi,%ebx
  8012e1:	73 5d                	jae    801340 <__umoddi3+0x80>
  8012e3:	89 f0                	mov    %esi,%eax
  8012e5:	f7 f7                	div    %edi
  8012e7:	89 d0                	mov    %edx,%eax
  8012e9:	31 d2                	xor    %edx,%edx
  8012eb:	83 c4 2c             	add    $0x2c,%esp
  8012ee:	5b                   	pop    %ebx
  8012ef:	5e                   	pop    %esi
  8012f0:	5f                   	pop    %edi
  8012f1:	5d                   	pop    %ebp
  8012f2:	c3                   	ret
  8012f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8012f8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  8012fb:	39 c3                	cmp    %eax,%ebx
  8012fd:	73 11                	jae    801310 <__umoddi3+0x50>
  8012ff:	89 f0                	mov    %esi,%eax
  801301:	83 c4 2c             	add    $0x2c,%esp
  801304:	5b                   	pop    %ebx
  801305:	5e                   	pop    %esi
  801306:	5f                   	pop    %edi
  801307:	5d                   	pop    %ebp
  801308:	c3                   	ret
  801309:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801310:	0f bd c8             	bsr    %eax,%ecx
  801313:	83 f1 1f             	xor    $0x1f,%ecx
  801316:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801319:	75 45                	jne    801360 <__umoddi3+0xa0>
  80131b:	39 d8                	cmp    %ebx,%eax
  80131d:	0f 82 d5 00 00 00    	jb     8013f8 <__umoddi3+0x138>
  801323:	39 fe                	cmp    %edi,%esi
  801325:	0f 83 cd 00 00 00    	jae    8013f8 <__umoddi3+0x138>
  80132b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80132e:	83 c4 2c             	add    $0x2c,%esp
  801331:	5b                   	pop    %ebx
  801332:	5e                   	pop    %esi
  801333:	5f                   	pop    %edi
  801334:	5d                   	pop    %ebp
  801335:	c3                   	ret
  801336:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80133d:	00 
  80133e:	66 90                	xchg   %ax,%ax
  801340:	89 f9                	mov    %edi,%ecx
  801342:	85 ff                	test   %edi,%edi
  801344:	75 0b                	jne    801351 <__umoddi3+0x91>
  801346:	b8 01 00 00 00       	mov    $0x1,%eax
  80134b:	31 d2                	xor    %edx,%edx
  80134d:	f7 f7                	div    %edi
  80134f:	89 c1                	mov    %eax,%ecx
  801351:	89 d8                	mov    %ebx,%eax
  801353:	31 d2                	xor    %edx,%edx
  801355:	f7 f1                	div    %ecx
  801357:	89 f0                	mov    %esi,%eax
  801359:	f7 f1                	div    %ecx
  80135b:	eb 8a                	jmp    8012e7 <__umoddi3+0x27>
  80135d:	8d 76 00             	lea    0x0(%esi),%esi
  801360:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801363:	ba 20 00 00 00       	mov    $0x20,%edx
  801368:	29 ca                	sub    %ecx,%edx
  80136a:	d3 e0                	shl    %cl,%eax
  80136c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80136f:	89 d1                	mov    %edx,%ecx
  801371:	89 f8                	mov    %edi,%eax
  801373:	d3 e8                	shr    %cl,%eax
  801375:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801378:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80137c:	89 c2                	mov    %eax,%edx
  80137e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801381:	d3 e7                	shl    %cl,%edi
  801383:	09 c2                	or     %eax,%edx
  801385:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801388:	89 7d d8             	mov    %edi,-0x28(%ebp)
  80138b:	89 f7                	mov    %esi,%edi
  80138d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  801390:	89 da                	mov    %ebx,%edx
  801392:	89 c1                	mov    %eax,%ecx
  801394:	d3 ea                	shr    %cl,%edx
  801396:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80139a:	d3 e3                	shl    %cl,%ebx
  80139c:	89 c1                	mov    %eax,%ecx
  80139e:	d3 ef                	shr    %cl,%edi
  8013a0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013a4:	89 f8                	mov    %edi,%eax
  8013a6:	d3 e6                	shl    %cl,%esi
  8013a8:	09 d8                	or     %ebx,%eax
  8013aa:	f7 75 dc             	divl   -0x24(%ebp)
  8013ad:	89 d3                	mov    %edx,%ebx
  8013af:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8013b2:	89 f7                	mov    %esi,%edi
  8013b4:	f7 65 d8             	mull   -0x28(%ebp)
  8013b7:	89 c6                	mov    %eax,%esi
  8013b9:	89 d1                	mov    %edx,%ecx
  8013bb:	39 d3                	cmp    %edx,%ebx
  8013bd:	72 06                	jb     8013c5 <__umoddi3+0x105>
  8013bf:	75 0e                	jne    8013cf <__umoddi3+0x10f>
  8013c1:	39 c7                	cmp    %eax,%edi
  8013c3:	73 0a                	jae    8013cf <__umoddi3+0x10f>
  8013c5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  8013c8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  8013cb:	89 d1                	mov    %edx,%ecx
  8013cd:	89 c6                	mov    %eax,%esi
  8013cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8013d2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8013d5:	29 f0                	sub    %esi,%eax
  8013d7:	19 cb                	sbb    %ecx,%ebx
  8013d9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  8013dd:	89 da                	mov    %ebx,%edx
  8013df:	d3 e2                	shl    %cl,%edx
  8013e1:	89 f9                	mov    %edi,%ecx
  8013e3:	d3 e8                	shr    %cl,%eax
  8013e5:	d3 eb                	shr    %cl,%ebx
  8013e7:	09 d0                	or     %edx,%eax
  8013e9:	89 da                	mov    %ebx,%edx
  8013eb:	83 c4 2c             	add    $0x2c,%esp
  8013ee:	5b                   	pop    %ebx
  8013ef:	5e                   	pop    %esi
  8013f0:	5f                   	pop    %edi
  8013f1:	5d                   	pop    %ebp
  8013f2:	c3                   	ret
  8013f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8013f8:	89 da                	mov    %ebx,%edx
  8013fa:	29 fe                	sub    %edi,%esi
  8013fc:	19 c2                	sbb    %eax,%edx
  8013fe:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801401:	e9 25 ff ff ff       	jmp    80132b <__umoddi3+0x6b>
