
obj/user/pingpong:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 8f 00 00 00       	call   8000c0 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	57                   	push   %edi
  800037:	56                   	push   %esi
  800038:	53                   	push   %ebx
  800039:	83 ec 1c             	sub    $0x1c,%esp
  80003c:	e8 47 0f 00 00       	call   800f88 <fork>
  800041:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800044:	85 c0                	test   %eax,%eax
  800046:	75 4f                	jne    800097 <umain+0x64>
  800048:	8d 75 e4             	lea    -0x1c(%ebp),%esi
  80004b:	83 ec 04             	sub    $0x4,%esp
  80004e:	6a 00                	push   $0x0
  800050:	6a 00                	push   $0x0
  800052:	56                   	push   %esi
  800053:	e8 8e 10 00 00       	call   8010e6 <ipc_recv>
  800058:	89 c3                	mov    %eax,%ebx
  80005a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80005d:	e8 7d 0a 00 00       	call   800adf <sys_getenvid>
  800062:	57                   	push   %edi
  800063:	53                   	push   %ebx
  800064:	50                   	push   %eax
  800065:	68 36 15 80 00       	push   $0x801536
  80006a:	e8 42 01 00 00       	call   8001b1 <cprintf>
  80006f:	83 c4 20             	add    $0x20,%esp
  800072:	83 fb 0a             	cmp    $0xa,%ebx
  800075:	74 18                	je     80008f <umain+0x5c>
  800077:	83 c3 01             	add    $0x1,%ebx
  80007a:	6a 00                	push   $0x0
  80007c:	6a 00                	push   $0x0
  80007e:	53                   	push   %ebx
  80007f:	ff 75 e4             	push   -0x1c(%ebp)
  800082:	e8 bf 10 00 00       	call   801146 <ipc_send>
  800087:	83 c4 10             	add    $0x10,%esp
  80008a:	83 fb 0a             	cmp    $0xa,%ebx
  80008d:	75 bc                	jne    80004b <umain+0x18>
  80008f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800092:	5b                   	pop    %ebx
  800093:	5e                   	pop    %esi
  800094:	5f                   	pop    %edi
  800095:	5d                   	pop    %ebp
  800096:	c3                   	ret
  800097:	89 c3                	mov    %eax,%ebx
  800099:	e8 41 0a 00 00       	call   800adf <sys_getenvid>
  80009e:	83 ec 04             	sub    $0x4,%esp
  8000a1:	53                   	push   %ebx
  8000a2:	50                   	push   %eax
  8000a3:	68 20 15 80 00       	push   $0x801520
  8000a8:	e8 04 01 00 00       	call   8001b1 <cprintf>
  8000ad:	6a 00                	push   $0x0
  8000af:	6a 00                	push   $0x0
  8000b1:	6a 00                	push   $0x0
  8000b3:	ff 75 e4             	push   -0x1c(%ebp)
  8000b6:	e8 8b 10 00 00       	call   801146 <ipc_send>
  8000bb:	83 c4 20             	add    $0x20,%esp
  8000be:	eb 88                	jmp    800048 <umain+0x15>

008000c0 <libmain>:
  8000c0:	55                   	push   %ebp
  8000c1:	89 e5                	mov    %esp,%ebp
  8000c3:	56                   	push   %esi
  8000c4:	53                   	push   %ebx
  8000c5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000c8:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000cb:	e8 0f 0a 00 00       	call   800adf <sys_getenvid>
  8000d0:	85 c0                	test   %eax,%eax
  8000d2:	78 12                	js     8000e6 <libmain+0x26>
  8000d4:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000d9:	c1 e0 07             	shl    $0x7,%eax
  8000dc:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000e1:	a3 04 20 80 00       	mov    %eax,0x802004
  8000e6:	85 db                	test   %ebx,%ebx
  8000e8:	7e 07                	jle    8000f1 <libmain+0x31>
  8000ea:	8b 06                	mov    (%esi),%eax
  8000ec:	a3 00 20 80 00       	mov    %eax,0x802000
  8000f1:	83 ec 08             	sub    $0x8,%esp
  8000f4:	56                   	push   %esi
  8000f5:	53                   	push   %ebx
  8000f6:	e8 38 ff ff ff       	call   800033 <umain>
  8000fb:	e8 0a 00 00 00       	call   80010a <exit>
  800100:	83 c4 10             	add    $0x10,%esp
  800103:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800106:	5b                   	pop    %ebx
  800107:	5e                   	pop    %esi
  800108:	5d                   	pop    %ebp
  800109:	c3                   	ret

0080010a <exit>:
  80010a:	55                   	push   %ebp
  80010b:	89 e5                	mov    %esp,%ebp
  80010d:	83 ec 14             	sub    $0x14,%esp
  800110:	6a 00                	push   $0x0
  800112:	e8 a6 09 00 00       	call   800abd <sys_env_destroy>
  800117:	83 c4 10             	add    $0x10,%esp
  80011a:	c9                   	leave
  80011b:	c3                   	ret

0080011c <putch>:
  80011c:	55                   	push   %ebp
  80011d:	89 e5                	mov    %esp,%ebp
  80011f:	53                   	push   %ebx
  800120:	83 ec 04             	sub    $0x4,%esp
  800123:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800126:	8b 13                	mov    (%ebx),%edx
  800128:	8d 42 01             	lea    0x1(%edx),%eax
  80012b:	89 03                	mov    %eax,(%ebx)
  80012d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800130:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800134:	3d ff 00 00 00       	cmp    $0xff,%eax
  800139:	74 09                	je     800144 <putch+0x28>
  80013b:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80013f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800142:	c9                   	leave
  800143:	c3                   	ret
  800144:	83 ec 08             	sub    $0x8,%esp
  800147:	68 ff 00 00 00       	push   $0xff
  80014c:	8d 43 08             	lea    0x8(%ebx),%eax
  80014f:	50                   	push   %eax
  800150:	e8 1e 09 00 00       	call   800a73 <sys_cputs>
  800155:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80015b:	83 c4 10             	add    $0x10,%esp
  80015e:	eb db                	jmp    80013b <putch+0x1f>

00800160 <vcprintf>:
  800160:	55                   	push   %ebp
  800161:	89 e5                	mov    %esp,%ebp
  800163:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800169:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800170:	00 00 00 
  800173:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80017a:	00 00 00 
  80017d:	ff 75 0c             	push   0xc(%ebp)
  800180:	ff 75 08             	push   0x8(%ebp)
  800183:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800189:	50                   	push   %eax
  80018a:	68 1c 01 80 00       	push   $0x80011c
  80018f:	e8 74 01 00 00       	call   800308 <vprintfmt>
  800194:	83 c4 08             	add    $0x8,%esp
  800197:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80019d:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001a3:	50                   	push   %eax
  8001a4:	e8 ca 08 00 00       	call   800a73 <sys_cputs>
  8001a9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001af:	c9                   	leave
  8001b0:	c3                   	ret

008001b1 <cprintf>:
  8001b1:	55                   	push   %ebp
  8001b2:	89 e5                	mov    %esp,%ebp
  8001b4:	83 ec 10             	sub    $0x10,%esp
  8001b7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001ba:	50                   	push   %eax
  8001bb:	ff 75 08             	push   0x8(%ebp)
  8001be:	e8 9d ff ff ff       	call   800160 <vcprintf>
  8001c3:	c9                   	leave
  8001c4:	c3                   	ret

008001c5 <printnum>:
  8001c5:	55                   	push   %ebp
  8001c6:	89 e5                	mov    %esp,%ebp
  8001c8:	57                   	push   %edi
  8001c9:	56                   	push   %esi
  8001ca:	53                   	push   %ebx
  8001cb:	83 ec 1c             	sub    $0x1c,%esp
  8001ce:	89 c7                	mov    %eax,%edi
  8001d0:	89 d6                	mov    %edx,%esi
  8001d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8001d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001d8:	89 d1                	mov    %edx,%ecx
  8001da:	89 c2                	mov    %eax,%edx
  8001dc:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001df:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8001e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001e8:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001eb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001f2:	39 c2                	cmp    %eax,%edx
  8001f4:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8001f7:	72 3e                	jb     800237 <printnum+0x72>
  8001f9:	83 ec 0c             	sub    $0xc,%esp
  8001fc:	ff 75 18             	push   0x18(%ebp)
  8001ff:	83 eb 01             	sub    $0x1,%ebx
  800202:	53                   	push   %ebx
  800203:	50                   	push   %eax
  800204:	83 ec 08             	sub    $0x8,%esp
  800207:	ff 75 e4             	push   -0x1c(%ebp)
  80020a:	ff 75 e0             	push   -0x20(%ebp)
  80020d:	ff 75 dc             	push   -0x24(%ebp)
  800210:	ff 75 d8             	push   -0x28(%ebp)
  800213:	e8 88 10 00 00       	call   8012a0 <__udivdi3>
  800218:	83 c4 18             	add    $0x18,%esp
  80021b:	52                   	push   %edx
  80021c:	50                   	push   %eax
  80021d:	89 f2                	mov    %esi,%edx
  80021f:	89 f8                	mov    %edi,%eax
  800221:	e8 9f ff ff ff       	call   8001c5 <printnum>
  800226:	83 c4 20             	add    $0x20,%esp
  800229:	eb 13                	jmp    80023e <printnum+0x79>
  80022b:	83 ec 08             	sub    $0x8,%esp
  80022e:	56                   	push   %esi
  80022f:	ff 75 18             	push   0x18(%ebp)
  800232:	ff d7                	call   *%edi
  800234:	83 c4 10             	add    $0x10,%esp
  800237:	83 eb 01             	sub    $0x1,%ebx
  80023a:	85 db                	test   %ebx,%ebx
  80023c:	7f ed                	jg     80022b <printnum+0x66>
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	56                   	push   %esi
  800242:	83 ec 04             	sub    $0x4,%esp
  800245:	ff 75 e4             	push   -0x1c(%ebp)
  800248:	ff 75 e0             	push   -0x20(%ebp)
  80024b:	ff 75 dc             	push   -0x24(%ebp)
  80024e:	ff 75 d8             	push   -0x28(%ebp)
  800251:	e8 7a 11 00 00       	call   8013d0 <__umoddi3>
  800256:	83 c4 14             	add    $0x14,%esp
  800259:	0f be 80 53 15 80 00 	movsbl 0x801553(%eax),%eax
  800260:	50                   	push   %eax
  800261:	ff d7                	call   *%edi
  800263:	83 c4 10             	add    $0x10,%esp
  800266:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800269:	5b                   	pop    %ebx
  80026a:	5e                   	pop    %esi
  80026b:	5f                   	pop    %edi
  80026c:	5d                   	pop    %ebp
  80026d:	c3                   	ret

0080026e <getuint>:
  80026e:	83 fa 01             	cmp    $0x1,%edx
  800271:	7f 13                	jg     800286 <getuint+0x18>
  800273:	85 d2                	test   %edx,%edx
  800275:	74 1c                	je     800293 <getuint+0x25>
  800277:	8b 10                	mov    (%eax),%edx
  800279:	8d 4a 04             	lea    0x4(%edx),%ecx
  80027c:	89 08                	mov    %ecx,(%eax)
  80027e:	8b 02                	mov    (%edx),%eax
  800280:	ba 00 00 00 00       	mov    $0x0,%edx
  800285:	c3                   	ret
  800286:	8b 10                	mov    (%eax),%edx
  800288:	8d 4a 08             	lea    0x8(%edx),%ecx
  80028b:	89 08                	mov    %ecx,(%eax)
  80028d:	8b 02                	mov    (%edx),%eax
  80028f:	8b 52 04             	mov    0x4(%edx),%edx
  800292:	c3                   	ret
  800293:	8b 10                	mov    (%eax),%edx
  800295:	8d 4a 04             	lea    0x4(%edx),%ecx
  800298:	89 08                	mov    %ecx,(%eax)
  80029a:	8b 02                	mov    (%edx),%eax
  80029c:	ba 00 00 00 00       	mov    $0x0,%edx
  8002a1:	c3                   	ret

008002a2 <getint>:
  8002a2:	83 fa 01             	cmp    $0x1,%edx
  8002a5:	7f 0f                	jg     8002b6 <getint+0x14>
  8002a7:	85 d2                	test   %edx,%edx
  8002a9:	74 18                	je     8002c3 <getint+0x21>
  8002ab:	8b 10                	mov    (%eax),%edx
  8002ad:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002b0:	89 08                	mov    %ecx,(%eax)
  8002b2:	8b 02                	mov    (%edx),%eax
  8002b4:	99                   	cltd
  8002b5:	c3                   	ret
  8002b6:	8b 10                	mov    (%eax),%edx
  8002b8:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002bb:	89 08                	mov    %ecx,(%eax)
  8002bd:	8b 02                	mov    (%edx),%eax
  8002bf:	8b 52 04             	mov    0x4(%edx),%edx
  8002c2:	c3                   	ret
  8002c3:	8b 10                	mov    (%eax),%edx
  8002c5:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002c8:	89 08                	mov    %ecx,(%eax)
  8002ca:	8b 02                	mov    (%edx),%eax
  8002cc:	99                   	cltd
  8002cd:	c3                   	ret

008002ce <sprintputch>:
  8002ce:	55                   	push   %ebp
  8002cf:	89 e5                	mov    %esp,%ebp
  8002d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d4:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002d8:	8b 10                	mov    (%eax),%edx
  8002da:	3b 50 04             	cmp    0x4(%eax),%edx
  8002dd:	73 0a                	jae    8002e9 <sprintputch+0x1b>
  8002df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002e2:	89 08                	mov    %ecx,(%eax)
  8002e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e7:	88 02                	mov    %al,(%edx)
  8002e9:	5d                   	pop    %ebp
  8002ea:	c3                   	ret

008002eb <printfmt>:
  8002eb:	55                   	push   %ebp
  8002ec:	89 e5                	mov    %esp,%ebp
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8002f4:	50                   	push   %eax
  8002f5:	ff 75 10             	push   0x10(%ebp)
  8002f8:	ff 75 0c             	push   0xc(%ebp)
  8002fb:	ff 75 08             	push   0x8(%ebp)
  8002fe:	e8 05 00 00 00       	call   800308 <vprintfmt>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	c9                   	leave
  800307:	c3                   	ret

00800308 <vprintfmt>:
  800308:	55                   	push   %ebp
  800309:	89 e5                	mov    %esp,%ebp
  80030b:	57                   	push   %edi
  80030c:	56                   	push   %esi
  80030d:	53                   	push   %ebx
  80030e:	83 ec 2c             	sub    $0x2c,%esp
  800311:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800314:	8b 75 0c             	mov    0xc(%ebp),%esi
  800317:	8b 7d 10             	mov    0x10(%ebp),%edi
  80031a:	eb 0a                	jmp    800326 <vprintfmt+0x1e>
  80031c:	83 ec 08             	sub    $0x8,%esp
  80031f:	56                   	push   %esi
  800320:	50                   	push   %eax
  800321:	ff d3                	call   *%ebx
  800323:	83 c4 10             	add    $0x10,%esp
  800326:	83 c7 01             	add    $0x1,%edi
  800329:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80032d:	83 f8 25             	cmp    $0x25,%eax
  800330:	74 0c                	je     80033e <vprintfmt+0x36>
  800332:	85 c0                	test   %eax,%eax
  800334:	75 e6                	jne    80031c <vprintfmt+0x14>
  800336:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800339:	5b                   	pop    %ebx
  80033a:	5e                   	pop    %esi
  80033b:	5f                   	pop    %edi
  80033c:	5d                   	pop    %ebp
  80033d:	c3                   	ret
  80033e:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800342:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800349:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800350:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800357:	b9 00 00 00 00       	mov    $0x0,%ecx
  80035c:	8d 47 01             	lea    0x1(%edi),%eax
  80035f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800362:	0f b6 17             	movzbl (%edi),%edx
  800365:	8d 42 dd             	lea    -0x23(%edx),%eax
  800368:	3c 55                	cmp    $0x55,%al
  80036a:	0f 87 c3 02 00 00    	ja     800633 <vprintfmt+0x32b>
  800370:	0f b6 c0             	movzbl %al,%eax
  800373:	ff 24 85 00 17 80 00 	jmp    *0x801700(,%eax,4)
  80037a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80037d:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800381:	eb d9                	jmp    80035c <vprintfmt+0x54>
  800383:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800386:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80038a:	eb d0                	jmp    80035c <vprintfmt+0x54>
  80038c:	0f b6 d2             	movzbl %dl,%edx
  80038f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800392:	b8 00 00 00 00       	mov    $0x0,%eax
  800397:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80039a:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80039d:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003a1:	0f be 17             	movsbl (%edi),%edx
  8003a4:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003a7:	83 f9 09             	cmp    $0x9,%ecx
  8003aa:	77 52                	ja     8003fe <vprintfmt+0xf6>
  8003ac:	83 c7 01             	add    $0x1,%edi
  8003af:	eb e9                	jmp    80039a <vprintfmt+0x92>
  8003b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8003b4:	8d 50 04             	lea    0x4(%eax),%edx
  8003b7:	89 55 14             	mov    %edx,0x14(%ebp)
  8003ba:	8b 00                	mov    (%eax),%eax
  8003bc:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003bf:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003c2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003c6:	79 94                	jns    80035c <vprintfmt+0x54>
  8003c8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003ce:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003d5:	eb 85                	jmp    80035c <vprintfmt+0x54>
  8003d7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003da:	85 d2                	test   %edx,%edx
  8003dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8003e1:	0f 49 c2             	cmovns %edx,%eax
  8003e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003e7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003ea:	e9 6d ff ff ff       	jmp    80035c <vprintfmt+0x54>
  8003ef:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003f2:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8003f9:	e9 5e ff ff ff       	jmp    80035c <vprintfmt+0x54>
  8003fe:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800401:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800404:	eb bc                	jmp    8003c2 <vprintfmt+0xba>
  800406:	83 c1 01             	add    $0x1,%ecx
  800409:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80040c:	e9 4b ff ff ff       	jmp    80035c <vprintfmt+0x54>
  800411:	8b 45 14             	mov    0x14(%ebp),%eax
  800414:	8d 50 04             	lea    0x4(%eax),%edx
  800417:	89 55 14             	mov    %edx,0x14(%ebp)
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	56                   	push   %esi
  80041e:	ff 30                	push   (%eax)
  800420:	ff d3                	call   *%ebx
  800422:	83 c4 10             	add    $0x10,%esp
  800425:	e9 a0 01 00 00       	jmp    8005ca <vprintfmt+0x2c2>
  80042a:	8b 45 14             	mov    0x14(%ebp),%eax
  80042d:	8d 50 04             	lea    0x4(%eax),%edx
  800430:	89 55 14             	mov    %edx,0x14(%ebp)
  800433:	8b 10                	mov    (%eax),%edx
  800435:	89 d0                	mov    %edx,%eax
  800437:	f7 d8                	neg    %eax
  800439:	0f 48 c2             	cmovs  %edx,%eax
  80043c:	83 f8 08             	cmp    $0x8,%eax
  80043f:	7f 20                	jg     800461 <vprintfmt+0x159>
  800441:	8b 14 85 60 18 80 00 	mov    0x801860(,%eax,4),%edx
  800448:	85 d2                	test   %edx,%edx
  80044a:	74 15                	je     800461 <vprintfmt+0x159>
  80044c:	52                   	push   %edx
  80044d:	68 74 15 80 00       	push   $0x801574
  800452:	56                   	push   %esi
  800453:	53                   	push   %ebx
  800454:	e8 92 fe ff ff       	call   8002eb <printfmt>
  800459:	83 c4 10             	add    $0x10,%esp
  80045c:	e9 69 01 00 00       	jmp    8005ca <vprintfmt+0x2c2>
  800461:	50                   	push   %eax
  800462:	68 6b 15 80 00       	push   $0x80156b
  800467:	56                   	push   %esi
  800468:	53                   	push   %ebx
  800469:	e8 7d fe ff ff       	call   8002eb <printfmt>
  80046e:	83 c4 10             	add    $0x10,%esp
  800471:	e9 54 01 00 00       	jmp    8005ca <vprintfmt+0x2c2>
  800476:	8b 45 14             	mov    0x14(%ebp),%eax
  800479:	8d 50 04             	lea    0x4(%eax),%edx
  80047c:	89 55 14             	mov    %edx,0x14(%ebp)
  80047f:	8b 08                	mov    (%eax),%ecx
  800481:	85 c9                	test   %ecx,%ecx
  800483:	b8 64 15 80 00       	mov    $0x801564,%eax
  800488:	0f 45 c1             	cmovne %ecx,%eax
  80048b:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80048e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800492:	7e 06                	jle    80049a <vprintfmt+0x192>
  800494:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800498:	75 0b                	jne    8004a5 <vprintfmt+0x19d>
  80049a:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80049d:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004a0:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004a3:	eb 5c                	jmp    800501 <vprintfmt+0x1f9>
  8004a5:	83 ec 08             	sub    $0x8,%esp
  8004a8:	ff 75 d0             	push   -0x30(%ebp)
  8004ab:	ff 75 cc             	push   -0x34(%ebp)
  8004ae:	e8 20 02 00 00       	call   8006d3 <strnlen>
  8004b3:	89 c2                	mov    %eax,%edx
  8004b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004b8:	29 d0                	sub    %edx,%eax
  8004ba:	83 c4 10             	add    $0x10,%esp
  8004bd:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004c4:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004c7:	89 c3                	mov    %eax,%ebx
  8004c9:	eb 0e                	jmp    8004d9 <vprintfmt+0x1d1>
  8004cb:	83 ec 08             	sub    $0x8,%esp
  8004ce:	56                   	push   %esi
  8004cf:	57                   	push   %edi
  8004d0:	ff 55 08             	call   *0x8(%ebp)
  8004d3:	83 eb 01             	sub    $0x1,%ebx
  8004d6:	83 c4 10             	add    $0x10,%esp
  8004d9:	85 db                	test   %ebx,%ebx
  8004db:	7f ee                	jg     8004cb <vprintfmt+0x1c3>
  8004dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004e0:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004e3:	85 c0                	test   %eax,%eax
  8004e5:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ea:	0f 49 d0             	cmovns %eax,%edx
  8004ed:	29 d0                	sub    %edx,%eax
  8004ef:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004f2:	eb a6                	jmp    80049a <vprintfmt+0x192>
  8004f4:	83 ec 08             	sub    $0x8,%esp
  8004f7:	56                   	push   %esi
  8004f8:	52                   	push   %edx
  8004f9:	ff 55 08             	call   *0x8(%ebp)
  8004fc:	83 c4 10             	add    $0x10,%esp
  8004ff:	89 d9                	mov    %ebx,%ecx
  800501:	8d 59 01             	lea    0x1(%ecx),%ebx
  800504:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800508:	0f be d0             	movsbl %al,%edx
  80050b:	85 d2                	test   %edx,%edx
  80050d:	74 28                	je     800537 <vprintfmt+0x22f>
  80050f:	85 ff                	test   %edi,%edi
  800511:	78 05                	js     800518 <vprintfmt+0x210>
  800513:	83 ef 01             	sub    $0x1,%edi
  800516:	78 2e                	js     800546 <vprintfmt+0x23e>
  800518:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80051c:	74 d6                	je     8004f4 <vprintfmt+0x1ec>
  80051e:	0f be c0             	movsbl %al,%eax
  800521:	83 e8 20             	sub    $0x20,%eax
  800524:	83 f8 5e             	cmp    $0x5e,%eax
  800527:	76 cb                	jbe    8004f4 <vprintfmt+0x1ec>
  800529:	83 ec 08             	sub    $0x8,%esp
  80052c:	56                   	push   %esi
  80052d:	6a 3f                	push   $0x3f
  80052f:	ff 55 08             	call   *0x8(%ebp)
  800532:	83 c4 10             	add    $0x10,%esp
  800535:	eb c8                	jmp    8004ff <vprintfmt+0x1f7>
  800537:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80053a:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80053d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800540:	01 c7                	add    %eax,%edi
  800542:	29 cf                	sub    %ecx,%edi
  800544:	eb 13                	jmp    800559 <vprintfmt+0x251>
  800546:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800549:	eb ef                	jmp    80053a <vprintfmt+0x232>
  80054b:	83 ec 08             	sub    $0x8,%esp
  80054e:	56                   	push   %esi
  80054f:	6a 20                	push   $0x20
  800551:	ff d3                	call   *%ebx
  800553:	83 ef 01             	sub    $0x1,%edi
  800556:	83 c4 10             	add    $0x10,%esp
  800559:	85 ff                	test   %edi,%edi
  80055b:	7f ee                	jg     80054b <vprintfmt+0x243>
  80055d:	eb 6b                	jmp    8005ca <vprintfmt+0x2c2>
  80055f:	89 ca                	mov    %ecx,%edx
  800561:	8d 45 14             	lea    0x14(%ebp),%eax
  800564:	e8 39 fd ff ff       	call   8002a2 <getint>
  800569:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80056c:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80056f:	85 d2                	test   %edx,%edx
  800571:	78 0b                	js     80057e <vprintfmt+0x276>
  800573:	89 d1                	mov    %edx,%ecx
  800575:	89 c2                	mov    %eax,%edx
  800577:	bf 0a 00 00 00       	mov    $0xa,%edi
  80057c:	eb 32                	jmp    8005b0 <vprintfmt+0x2a8>
  80057e:	83 ec 08             	sub    $0x8,%esp
  800581:	56                   	push   %esi
  800582:	6a 2d                	push   $0x2d
  800584:	ff d3                	call   *%ebx
  800586:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800589:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80058c:	f7 da                	neg    %edx
  80058e:	83 d1 00             	adc    $0x0,%ecx
  800591:	f7 d9                	neg    %ecx
  800593:	83 c4 10             	add    $0x10,%esp
  800596:	bf 0a 00 00 00       	mov    $0xa,%edi
  80059b:	eb 13                	jmp    8005b0 <vprintfmt+0x2a8>
  80059d:	89 ca                	mov    %ecx,%edx
  80059f:	8d 45 14             	lea    0x14(%ebp),%eax
  8005a2:	e8 c7 fc ff ff       	call   80026e <getuint>
  8005a7:	89 d1                	mov    %edx,%ecx
  8005a9:	89 c2                	mov    %eax,%edx
  8005ab:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005b0:	83 ec 0c             	sub    $0xc,%esp
  8005b3:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005b7:	50                   	push   %eax
  8005b8:	ff 75 e0             	push   -0x20(%ebp)
  8005bb:	57                   	push   %edi
  8005bc:	51                   	push   %ecx
  8005bd:	52                   	push   %edx
  8005be:	89 f2                	mov    %esi,%edx
  8005c0:	89 d8                	mov    %ebx,%eax
  8005c2:	e8 fe fb ff ff       	call   8001c5 <printnum>
  8005c7:	83 c4 20             	add    $0x20,%esp
  8005ca:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005cd:	e9 54 fd ff ff       	jmp    800326 <vprintfmt+0x1e>
  8005d2:	89 ca                	mov    %ecx,%edx
  8005d4:	8d 45 14             	lea    0x14(%ebp),%eax
  8005d7:	e8 92 fc ff ff       	call   80026e <getuint>
  8005dc:	89 d1                	mov    %edx,%ecx
  8005de:	89 c2                	mov    %eax,%edx
  8005e0:	bf 08 00 00 00       	mov    $0x8,%edi
  8005e5:	eb c9                	jmp    8005b0 <vprintfmt+0x2a8>
  8005e7:	83 ec 08             	sub    $0x8,%esp
  8005ea:	56                   	push   %esi
  8005eb:	6a 30                	push   $0x30
  8005ed:	ff d3                	call   *%ebx
  8005ef:	83 c4 08             	add    $0x8,%esp
  8005f2:	56                   	push   %esi
  8005f3:	6a 78                	push   $0x78
  8005f5:	ff d3                	call   *%ebx
  8005f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8005fa:	8d 50 04             	lea    0x4(%eax),%edx
  8005fd:	89 55 14             	mov    %edx,0x14(%ebp)
  800600:	8b 10                	mov    (%eax),%edx
  800602:	b9 00 00 00 00       	mov    $0x0,%ecx
  800607:	83 c4 10             	add    $0x10,%esp
  80060a:	bf 10 00 00 00       	mov    $0x10,%edi
  80060f:	eb 9f                	jmp    8005b0 <vprintfmt+0x2a8>
  800611:	89 ca                	mov    %ecx,%edx
  800613:	8d 45 14             	lea    0x14(%ebp),%eax
  800616:	e8 53 fc ff ff       	call   80026e <getuint>
  80061b:	89 d1                	mov    %edx,%ecx
  80061d:	89 c2                	mov    %eax,%edx
  80061f:	bf 10 00 00 00       	mov    $0x10,%edi
  800624:	eb 8a                	jmp    8005b0 <vprintfmt+0x2a8>
  800626:	83 ec 08             	sub    $0x8,%esp
  800629:	56                   	push   %esi
  80062a:	6a 25                	push   $0x25
  80062c:	ff d3                	call   *%ebx
  80062e:	83 c4 10             	add    $0x10,%esp
  800631:	eb 97                	jmp    8005ca <vprintfmt+0x2c2>
  800633:	83 ec 08             	sub    $0x8,%esp
  800636:	56                   	push   %esi
  800637:	6a 25                	push   $0x25
  800639:	ff d3                	call   *%ebx
  80063b:	83 c4 10             	add    $0x10,%esp
  80063e:	89 f8                	mov    %edi,%eax
  800640:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800644:	74 05                	je     80064b <vprintfmt+0x343>
  800646:	83 e8 01             	sub    $0x1,%eax
  800649:	eb f5                	jmp    800640 <vprintfmt+0x338>
  80064b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80064e:	e9 77 ff ff ff       	jmp    8005ca <vprintfmt+0x2c2>

00800653 <vsnprintf>:
  800653:	55                   	push   %ebp
  800654:	89 e5                	mov    %esp,%ebp
  800656:	83 ec 18             	sub    $0x18,%esp
  800659:	8b 45 08             	mov    0x8(%ebp),%eax
  80065c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80065f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800662:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800666:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800669:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800670:	85 c0                	test   %eax,%eax
  800672:	74 26                	je     80069a <vsnprintf+0x47>
  800674:	85 d2                	test   %edx,%edx
  800676:	7e 22                	jle    80069a <vsnprintf+0x47>
  800678:	ff 75 14             	push   0x14(%ebp)
  80067b:	ff 75 10             	push   0x10(%ebp)
  80067e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800681:	50                   	push   %eax
  800682:	68 ce 02 80 00       	push   $0x8002ce
  800687:	e8 7c fc ff ff       	call   800308 <vprintfmt>
  80068c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80068f:	c6 00 00             	movb   $0x0,(%eax)
  800692:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800695:	83 c4 10             	add    $0x10,%esp
  800698:	c9                   	leave
  800699:	c3                   	ret
  80069a:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80069f:	eb f7                	jmp    800698 <vsnprintf+0x45>

008006a1 <snprintf>:
  8006a1:	55                   	push   %ebp
  8006a2:	89 e5                	mov    %esp,%ebp
  8006a4:	83 ec 08             	sub    $0x8,%esp
  8006a7:	8d 45 14             	lea    0x14(%ebp),%eax
  8006aa:	50                   	push   %eax
  8006ab:	ff 75 10             	push   0x10(%ebp)
  8006ae:	ff 75 0c             	push   0xc(%ebp)
  8006b1:	ff 75 08             	push   0x8(%ebp)
  8006b4:	e8 9a ff ff ff       	call   800653 <vsnprintf>
  8006b9:	c9                   	leave
  8006ba:	c3                   	ret

008006bb <strlen>:
  8006bb:	55                   	push   %ebp
  8006bc:	89 e5                	mov    %esp,%ebp
  8006be:	8b 55 08             	mov    0x8(%ebp),%edx
  8006c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8006c6:	eb 03                	jmp    8006cb <strlen+0x10>
  8006c8:	83 c0 01             	add    $0x1,%eax
  8006cb:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006cf:	75 f7                	jne    8006c8 <strlen+0xd>
  8006d1:	5d                   	pop    %ebp
  8006d2:	c3                   	ret

008006d3 <strnlen>:
  8006d3:	55                   	push   %ebp
  8006d4:	89 e5                	mov    %esp,%ebp
  8006d6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8006e1:	eb 03                	jmp    8006e6 <strnlen+0x13>
  8006e3:	83 c0 01             	add    $0x1,%eax
  8006e6:	39 d0                	cmp    %edx,%eax
  8006e8:	74 08                	je     8006f2 <strnlen+0x1f>
  8006ea:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006ee:	75 f3                	jne    8006e3 <strnlen+0x10>
  8006f0:	89 c2                	mov    %eax,%edx
  8006f2:	89 d0                	mov    %edx,%eax
  8006f4:	5d                   	pop    %ebp
  8006f5:	c3                   	ret

008006f6 <strcpy>:
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	53                   	push   %ebx
  8006fa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006fd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800700:	b8 00 00 00 00       	mov    $0x0,%eax
  800705:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800709:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80070c:	83 c0 01             	add    $0x1,%eax
  80070f:	84 d2                	test   %dl,%dl
  800711:	75 f2                	jne    800705 <strcpy+0xf>
  800713:	89 c8                	mov    %ecx,%eax
  800715:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800718:	c9                   	leave
  800719:	c3                   	ret

0080071a <strcat>:
  80071a:	55                   	push   %ebp
  80071b:	89 e5                	mov    %esp,%ebp
  80071d:	53                   	push   %ebx
  80071e:	83 ec 10             	sub    $0x10,%esp
  800721:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800724:	53                   	push   %ebx
  800725:	e8 91 ff ff ff       	call   8006bb <strlen>
  80072a:	83 c4 08             	add    $0x8,%esp
  80072d:	ff 75 0c             	push   0xc(%ebp)
  800730:	01 d8                	add    %ebx,%eax
  800732:	50                   	push   %eax
  800733:	e8 be ff ff ff       	call   8006f6 <strcpy>
  800738:	89 d8                	mov    %ebx,%eax
  80073a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80073d:	c9                   	leave
  80073e:	c3                   	ret

0080073f <strncpy>:
  80073f:	55                   	push   %ebp
  800740:	89 e5                	mov    %esp,%ebp
  800742:	56                   	push   %esi
  800743:	53                   	push   %ebx
  800744:	8b 75 08             	mov    0x8(%ebp),%esi
  800747:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074a:	89 f3                	mov    %esi,%ebx
  80074c:	03 5d 10             	add    0x10(%ebp),%ebx
  80074f:	89 f0                	mov    %esi,%eax
  800751:	eb 0f                	jmp    800762 <strncpy+0x23>
  800753:	83 c0 01             	add    $0x1,%eax
  800756:	0f b6 0a             	movzbl (%edx),%ecx
  800759:	88 48 ff             	mov    %cl,-0x1(%eax)
  80075c:	80 f9 01             	cmp    $0x1,%cl
  80075f:	83 da ff             	sbb    $0xffffffff,%edx
  800762:	39 d8                	cmp    %ebx,%eax
  800764:	75 ed                	jne    800753 <strncpy+0x14>
  800766:	89 f0                	mov    %esi,%eax
  800768:	5b                   	pop    %ebx
  800769:	5e                   	pop    %esi
  80076a:	5d                   	pop    %ebp
  80076b:	c3                   	ret

0080076c <strlcpy>:
  80076c:	55                   	push   %ebp
  80076d:	89 e5                	mov    %esp,%ebp
  80076f:	56                   	push   %esi
  800770:	53                   	push   %ebx
  800771:	8b 75 08             	mov    0x8(%ebp),%esi
  800774:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800777:	8b 55 10             	mov    0x10(%ebp),%edx
  80077a:	89 f0                	mov    %esi,%eax
  80077c:	85 d2                	test   %edx,%edx
  80077e:	74 21                	je     8007a1 <strlcpy+0x35>
  800780:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800784:	89 f2                	mov    %esi,%edx
  800786:	eb 09                	jmp    800791 <strlcpy+0x25>
  800788:	83 c1 01             	add    $0x1,%ecx
  80078b:	83 c2 01             	add    $0x1,%edx
  80078e:	88 5a ff             	mov    %bl,-0x1(%edx)
  800791:	39 c2                	cmp    %eax,%edx
  800793:	74 09                	je     80079e <strlcpy+0x32>
  800795:	0f b6 19             	movzbl (%ecx),%ebx
  800798:	84 db                	test   %bl,%bl
  80079a:	75 ec                	jne    800788 <strlcpy+0x1c>
  80079c:	89 d0                	mov    %edx,%eax
  80079e:	c6 00 00             	movb   $0x0,(%eax)
  8007a1:	29 f0                	sub    %esi,%eax
  8007a3:	5b                   	pop    %ebx
  8007a4:	5e                   	pop    %esi
  8007a5:	5d                   	pop    %ebp
  8007a6:	c3                   	ret

008007a7 <strcmp>:
  8007a7:	55                   	push   %ebp
  8007a8:	89 e5                	mov    %esp,%ebp
  8007aa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007b0:	eb 06                	jmp    8007b8 <strcmp+0x11>
  8007b2:	83 c1 01             	add    $0x1,%ecx
  8007b5:	83 c2 01             	add    $0x1,%edx
  8007b8:	0f b6 01             	movzbl (%ecx),%eax
  8007bb:	84 c0                	test   %al,%al
  8007bd:	74 04                	je     8007c3 <strcmp+0x1c>
  8007bf:	3a 02                	cmp    (%edx),%al
  8007c1:	74 ef                	je     8007b2 <strcmp+0xb>
  8007c3:	0f b6 c0             	movzbl %al,%eax
  8007c6:	0f b6 12             	movzbl (%edx),%edx
  8007c9:	29 d0                	sub    %edx,%eax
  8007cb:	5d                   	pop    %ebp
  8007cc:	c3                   	ret

008007cd <strncmp>:
  8007cd:	55                   	push   %ebp
  8007ce:	89 e5                	mov    %esp,%ebp
  8007d0:	53                   	push   %ebx
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007d7:	8b 55 10             	mov    0x10(%ebp),%edx
  8007da:	eb 09                	jmp    8007e5 <strncmp+0x18>
  8007dc:	83 ea 01             	sub    $0x1,%edx
  8007df:	83 c0 01             	add    $0x1,%eax
  8007e2:	83 c1 01             	add    $0x1,%ecx
  8007e5:	85 d2                	test   %edx,%edx
  8007e7:	74 18                	je     800801 <strncmp+0x34>
  8007e9:	0f b6 18             	movzbl (%eax),%ebx
  8007ec:	84 db                	test   %bl,%bl
  8007ee:	74 04                	je     8007f4 <strncmp+0x27>
  8007f0:	3a 19                	cmp    (%ecx),%bl
  8007f2:	74 e8                	je     8007dc <strncmp+0xf>
  8007f4:	0f b6 00             	movzbl (%eax),%eax
  8007f7:	0f b6 11             	movzbl (%ecx),%edx
  8007fa:	29 d0                	sub    %edx,%eax
  8007fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ff:	c9                   	leave
  800800:	c3                   	ret
  800801:	b8 00 00 00 00       	mov    $0x0,%eax
  800806:	eb f4                	jmp    8007fc <strncmp+0x2f>

00800808 <strchr>:
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	8b 45 08             	mov    0x8(%ebp),%eax
  80080e:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800812:	eb 03                	jmp    800817 <strchr+0xf>
  800814:	83 c0 01             	add    $0x1,%eax
  800817:	0f b6 10             	movzbl (%eax),%edx
  80081a:	84 d2                	test   %dl,%dl
  80081c:	74 06                	je     800824 <strchr+0x1c>
  80081e:	38 ca                	cmp    %cl,%dl
  800820:	75 f2                	jne    800814 <strchr+0xc>
  800822:	eb 05                	jmp    800829 <strchr+0x21>
  800824:	b8 00 00 00 00       	mov    $0x0,%eax
  800829:	5d                   	pop    %ebp
  80082a:	c3                   	ret

0080082b <strfind>:
  80082b:	55                   	push   %ebp
  80082c:	89 e5                	mov    %esp,%ebp
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800835:	0f b6 10             	movzbl (%eax),%edx
  800838:	38 ca                	cmp    %cl,%dl
  80083a:	74 09                	je     800845 <strfind+0x1a>
  80083c:	84 d2                	test   %dl,%dl
  80083e:	74 05                	je     800845 <strfind+0x1a>
  800840:	83 c0 01             	add    $0x1,%eax
  800843:	eb f0                	jmp    800835 <strfind+0xa>
  800845:	5d                   	pop    %ebp
  800846:	c3                   	ret

00800847 <memset>:
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	57                   	push   %edi
  80084b:	8b 55 08             	mov    0x8(%ebp),%edx
  80084e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800851:	85 c9                	test   %ecx,%ecx
  800853:	74 24                	je     800879 <memset+0x32>
  800855:	89 d0                	mov    %edx,%eax
  800857:	09 c8                	or     %ecx,%eax
  800859:	a8 03                	test   $0x3,%al
  80085b:	75 14                	jne    800871 <memset+0x2a>
  80085d:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800861:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800867:	c1 e9 02             	shr    $0x2,%ecx
  80086a:	89 d7                	mov    %edx,%edi
  80086c:	fc                   	cld
  80086d:	f3 ab                	rep stos %eax,%es:(%edi)
  80086f:	eb 08                	jmp    800879 <memset+0x32>
  800871:	89 d7                	mov    %edx,%edi
  800873:	8b 45 0c             	mov    0xc(%ebp),%eax
  800876:	fc                   	cld
  800877:	f3 aa                	rep stos %al,%es:(%edi)
  800879:	89 d0                	mov    %edx,%eax
  80087b:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80087e:	c9                   	leave
  80087f:	c3                   	ret

00800880 <memmove>:
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	57                   	push   %edi
  800884:	56                   	push   %esi
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	8b 75 0c             	mov    0xc(%ebp),%esi
  80088b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80088e:	39 c6                	cmp    %eax,%esi
  800890:	73 32                	jae    8008c4 <memmove+0x44>
  800892:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800895:	39 d0                	cmp    %edx,%eax
  800897:	73 2b                	jae    8008c4 <memmove+0x44>
  800899:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80089c:	89 fe                	mov    %edi,%esi
  80089e:	09 ce                	or     %ecx,%esi
  8008a0:	09 d6                	or     %edx,%esi
  8008a2:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008a8:	75 0e                	jne    8008b8 <memmove+0x38>
  8008aa:	83 ef 04             	sub    $0x4,%edi
  8008ad:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008b0:	c1 e9 02             	shr    $0x2,%ecx
  8008b3:	fd                   	std
  8008b4:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008b6:	eb 09                	jmp    8008c1 <memmove+0x41>
  8008b8:	83 ef 01             	sub    $0x1,%edi
  8008bb:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008be:	fd                   	std
  8008bf:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008c1:	fc                   	cld
  8008c2:	eb 1a                	jmp    8008de <memmove+0x5e>
  8008c4:	89 c2                	mov    %eax,%edx
  8008c6:	09 ca                	or     %ecx,%edx
  8008c8:	09 f2                	or     %esi,%edx
  8008ca:	f6 c2 03             	test   $0x3,%dl
  8008cd:	75 0a                	jne    8008d9 <memmove+0x59>
  8008cf:	c1 e9 02             	shr    $0x2,%ecx
  8008d2:	89 c7                	mov    %eax,%edi
  8008d4:	fc                   	cld
  8008d5:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008d7:	eb 05                	jmp    8008de <memmove+0x5e>
  8008d9:	89 c7                	mov    %eax,%edi
  8008db:	fc                   	cld
  8008dc:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008de:	5e                   	pop    %esi
  8008df:	5f                   	pop    %edi
  8008e0:	5d                   	pop    %ebp
  8008e1:	c3                   	ret

008008e2 <memcpy>:
  8008e2:	55                   	push   %ebp
  8008e3:	89 e5                	mov    %esp,%ebp
  8008e5:	83 ec 0c             	sub    $0xc,%esp
  8008e8:	ff 75 10             	push   0x10(%ebp)
  8008eb:	ff 75 0c             	push   0xc(%ebp)
  8008ee:	ff 75 08             	push   0x8(%ebp)
  8008f1:	e8 8a ff ff ff       	call   800880 <memmove>
  8008f6:	c9                   	leave
  8008f7:	c3                   	ret

008008f8 <memcmp>:
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
  8008fb:	56                   	push   %esi
  8008fc:	53                   	push   %ebx
  8008fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800900:	8b 55 0c             	mov    0xc(%ebp),%edx
  800903:	89 c6                	mov    %eax,%esi
  800905:	03 75 10             	add    0x10(%ebp),%esi
  800908:	eb 06                	jmp    800910 <memcmp+0x18>
  80090a:	83 c0 01             	add    $0x1,%eax
  80090d:	83 c2 01             	add    $0x1,%edx
  800910:	39 f0                	cmp    %esi,%eax
  800912:	74 14                	je     800928 <memcmp+0x30>
  800914:	0f b6 08             	movzbl (%eax),%ecx
  800917:	0f b6 1a             	movzbl (%edx),%ebx
  80091a:	38 d9                	cmp    %bl,%cl
  80091c:	74 ec                	je     80090a <memcmp+0x12>
  80091e:	0f b6 c1             	movzbl %cl,%eax
  800921:	0f b6 db             	movzbl %bl,%ebx
  800924:	29 d8                	sub    %ebx,%eax
  800926:	eb 05                	jmp    80092d <memcmp+0x35>
  800928:	b8 00 00 00 00       	mov    $0x0,%eax
  80092d:	5b                   	pop    %ebx
  80092e:	5e                   	pop    %esi
  80092f:	5d                   	pop    %ebp
  800930:	c3                   	ret

00800931 <memfind>:
  800931:	55                   	push   %ebp
  800932:	89 e5                	mov    %esp,%ebp
  800934:	8b 45 08             	mov    0x8(%ebp),%eax
  800937:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80093a:	89 c2                	mov    %eax,%edx
  80093c:	03 55 10             	add    0x10(%ebp),%edx
  80093f:	eb 03                	jmp    800944 <memfind+0x13>
  800941:	83 c0 01             	add    $0x1,%eax
  800944:	39 d0                	cmp    %edx,%eax
  800946:	73 04                	jae    80094c <memfind+0x1b>
  800948:	38 08                	cmp    %cl,(%eax)
  80094a:	75 f5                	jne    800941 <memfind+0x10>
  80094c:	5d                   	pop    %ebp
  80094d:	c3                   	ret

0080094e <strtol>:
  80094e:	55                   	push   %ebp
  80094f:	89 e5                	mov    %esp,%ebp
  800951:	57                   	push   %edi
  800952:	56                   	push   %esi
  800953:	53                   	push   %ebx
  800954:	8b 55 08             	mov    0x8(%ebp),%edx
  800957:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80095a:	eb 03                	jmp    80095f <strtol+0x11>
  80095c:	83 c2 01             	add    $0x1,%edx
  80095f:	0f b6 02             	movzbl (%edx),%eax
  800962:	3c 20                	cmp    $0x20,%al
  800964:	74 f6                	je     80095c <strtol+0xe>
  800966:	3c 09                	cmp    $0x9,%al
  800968:	74 f2                	je     80095c <strtol+0xe>
  80096a:	3c 2b                	cmp    $0x2b,%al
  80096c:	74 2a                	je     800998 <strtol+0x4a>
  80096e:	bf 00 00 00 00       	mov    $0x0,%edi
  800973:	3c 2d                	cmp    $0x2d,%al
  800975:	74 2b                	je     8009a2 <strtol+0x54>
  800977:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80097d:	75 0f                	jne    80098e <strtol+0x40>
  80097f:	80 3a 30             	cmpb   $0x30,(%edx)
  800982:	74 28                	je     8009ac <strtol+0x5e>
  800984:	85 db                	test   %ebx,%ebx
  800986:	b8 0a 00 00 00       	mov    $0xa,%eax
  80098b:	0f 44 d8             	cmove  %eax,%ebx
  80098e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800993:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800996:	eb 46                	jmp    8009de <strtol+0x90>
  800998:	83 c2 01             	add    $0x1,%edx
  80099b:	bf 00 00 00 00       	mov    $0x0,%edi
  8009a0:	eb d5                	jmp    800977 <strtol+0x29>
  8009a2:	83 c2 01             	add    $0x1,%edx
  8009a5:	bf 01 00 00 00       	mov    $0x1,%edi
  8009aa:	eb cb                	jmp    800977 <strtol+0x29>
  8009ac:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009b0:	74 0e                	je     8009c0 <strtol+0x72>
  8009b2:	85 db                	test   %ebx,%ebx
  8009b4:	75 d8                	jne    80098e <strtol+0x40>
  8009b6:	83 c2 01             	add    $0x1,%edx
  8009b9:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009be:	eb ce                	jmp    80098e <strtol+0x40>
  8009c0:	83 c2 02             	add    $0x2,%edx
  8009c3:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009c8:	eb c4                	jmp    80098e <strtol+0x40>
  8009ca:	0f be c0             	movsbl %al,%eax
  8009cd:	83 e8 30             	sub    $0x30,%eax
  8009d0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009d3:	7d 3a                	jge    800a0f <strtol+0xc1>
  8009d5:	83 c2 01             	add    $0x1,%edx
  8009d8:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009dc:	01 c1                	add    %eax,%ecx
  8009de:	0f b6 02             	movzbl (%edx),%eax
  8009e1:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009e4:	89 f3                	mov    %esi,%ebx
  8009e6:	80 fb 09             	cmp    $0x9,%bl
  8009e9:	76 df                	jbe    8009ca <strtol+0x7c>
  8009eb:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009ee:	89 f3                	mov    %esi,%ebx
  8009f0:	80 fb 19             	cmp    $0x19,%bl
  8009f3:	77 08                	ja     8009fd <strtol+0xaf>
  8009f5:	0f be c0             	movsbl %al,%eax
  8009f8:	83 e8 57             	sub    $0x57,%eax
  8009fb:	eb d3                	jmp    8009d0 <strtol+0x82>
  8009fd:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a00:	89 f3                	mov    %esi,%ebx
  800a02:	80 fb 19             	cmp    $0x19,%bl
  800a05:	77 08                	ja     800a0f <strtol+0xc1>
  800a07:	0f be c0             	movsbl %al,%eax
  800a0a:	83 e8 37             	sub    $0x37,%eax
  800a0d:	eb c1                	jmp    8009d0 <strtol+0x82>
  800a0f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a13:	74 05                	je     800a1a <strtol+0xcc>
  800a15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a18:	89 10                	mov    %edx,(%eax)
  800a1a:	89 c8                	mov    %ecx,%eax
  800a1c:	f7 d8                	neg    %eax
  800a1e:	85 ff                	test   %edi,%edi
  800a20:	0f 45 c8             	cmovne %eax,%ecx
  800a23:	89 c8                	mov    %ecx,%eax
  800a25:	5b                   	pop    %ebx
  800a26:	5e                   	pop    %esi
  800a27:	5f                   	pop    %edi
  800a28:	5d                   	pop    %ebp
  800a29:	c3                   	ret

00800a2a <syscall>:
  800a2a:	55                   	push   %ebp
  800a2b:	89 e5                	mov    %esp,%ebp
  800a2d:	57                   	push   %edi
  800a2e:	56                   	push   %esi
  800a2f:	53                   	push   %ebx
  800a30:	83 ec 1c             	sub    $0x1c,%esp
  800a33:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a36:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a39:	89 ca                	mov    %ecx,%edx
  800a3b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a3e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a41:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a44:	8b 75 14             	mov    0x14(%ebp),%esi
  800a47:	cd 30                	int    $0x30
  800a49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a4d:	74 04                	je     800a53 <syscall+0x29>
  800a4f:	85 c0                	test   %eax,%eax
  800a51:	7f 08                	jg     800a5b <syscall+0x31>
  800a53:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a56:	5b                   	pop    %ebx
  800a57:	5e                   	pop    %esi
  800a58:	5f                   	pop    %edi
  800a59:	5d                   	pop    %ebp
  800a5a:	c3                   	ret
  800a5b:	83 ec 0c             	sub    $0xc,%esp
  800a5e:	50                   	push   %eax
  800a5f:	ff 75 e0             	push   -0x20(%ebp)
  800a62:	68 0a 16 80 00       	push   $0x80160a
  800a67:	6a 1e                	push   $0x1e
  800a69:	68 27 16 80 00       	push   $0x801627
  800a6e:	e8 70 07 00 00       	call   8011e3 <_panic>

00800a73 <sys_cputs>:
  800a73:	55                   	push   %ebp
  800a74:	89 e5                	mov    %esp,%ebp
  800a76:	83 ec 08             	sub    $0x8,%esp
  800a79:	6a 00                	push   $0x0
  800a7b:	6a 00                	push   $0x0
  800a7d:	6a 00                	push   $0x0
  800a7f:	ff 75 0c             	push   0xc(%ebp)
  800a82:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a85:	ba 00 00 00 00       	mov    $0x0,%edx
  800a8a:	b8 00 00 00 00       	mov    $0x0,%eax
  800a8f:	e8 96 ff ff ff       	call   800a2a <syscall>
  800a94:	83 c4 10             	add    $0x10,%esp
  800a97:	c9                   	leave
  800a98:	c3                   	ret

00800a99 <sys_cgetc>:
  800a99:	55                   	push   %ebp
  800a9a:	89 e5                	mov    %esp,%ebp
  800a9c:	83 ec 08             	sub    $0x8,%esp
  800a9f:	6a 00                	push   $0x0
  800aa1:	6a 00                	push   $0x0
  800aa3:	6a 00                	push   $0x0
  800aa5:	6a 00                	push   $0x0
  800aa7:	b9 00 00 00 00       	mov    $0x0,%ecx
  800aac:	ba 00 00 00 00       	mov    $0x0,%edx
  800ab1:	b8 01 00 00 00       	mov    $0x1,%eax
  800ab6:	e8 6f ff ff ff       	call   800a2a <syscall>
  800abb:	c9                   	leave
  800abc:	c3                   	ret

00800abd <sys_env_destroy>:
  800abd:	55                   	push   %ebp
  800abe:	89 e5                	mov    %esp,%ebp
  800ac0:	83 ec 08             	sub    $0x8,%esp
  800ac3:	6a 00                	push   $0x0
  800ac5:	6a 00                	push   $0x0
  800ac7:	6a 00                	push   $0x0
  800ac9:	6a 00                	push   $0x0
  800acb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ace:	ba 01 00 00 00       	mov    $0x1,%edx
  800ad3:	b8 03 00 00 00       	mov    $0x3,%eax
  800ad8:	e8 4d ff ff ff       	call   800a2a <syscall>
  800add:	c9                   	leave
  800ade:	c3                   	ret

00800adf <sys_getenvid>:
  800adf:	55                   	push   %ebp
  800ae0:	89 e5                	mov    %esp,%ebp
  800ae2:	83 ec 08             	sub    $0x8,%esp
  800ae5:	6a 00                	push   $0x0
  800ae7:	6a 00                	push   $0x0
  800ae9:	6a 00                	push   $0x0
  800aeb:	6a 00                	push   $0x0
  800aed:	b9 00 00 00 00       	mov    $0x0,%ecx
  800af2:	ba 00 00 00 00       	mov    $0x0,%edx
  800af7:	b8 02 00 00 00       	mov    $0x2,%eax
  800afc:	e8 29 ff ff ff       	call   800a2a <syscall>
  800b01:	c9                   	leave
  800b02:	c3                   	ret

00800b03 <sys_yield>:
  800b03:	55                   	push   %ebp
  800b04:	89 e5                	mov    %esp,%ebp
  800b06:	83 ec 08             	sub    $0x8,%esp
  800b09:	6a 00                	push   $0x0
  800b0b:	6a 00                	push   $0x0
  800b0d:	6a 00                	push   $0x0
  800b0f:	6a 00                	push   $0x0
  800b11:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b16:	ba 00 00 00 00       	mov    $0x0,%edx
  800b1b:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b20:	e8 05 ff ff ff       	call   800a2a <syscall>
  800b25:	83 c4 10             	add    $0x10,%esp
  800b28:	c9                   	leave
  800b29:	c3                   	ret

00800b2a <sys_page_alloc>:
  800b2a:	55                   	push   %ebp
  800b2b:	89 e5                	mov    %esp,%ebp
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	6a 00                	push   $0x0
  800b32:	6a 00                	push   $0x0
  800b34:	ff 75 10             	push   0x10(%ebp)
  800b37:	ff 75 0c             	push   0xc(%ebp)
  800b3a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b3d:	ba 01 00 00 00       	mov    $0x1,%edx
  800b42:	b8 04 00 00 00       	mov    $0x4,%eax
  800b47:	e8 de fe ff ff       	call   800a2a <syscall>
  800b4c:	c9                   	leave
  800b4d:	c3                   	ret

00800b4e <sys_page_map>:
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 08             	sub    $0x8,%esp
  800b54:	ff 75 18             	push   0x18(%ebp)
  800b57:	ff 75 14             	push   0x14(%ebp)
  800b5a:	ff 75 10             	push   0x10(%ebp)
  800b5d:	ff 75 0c             	push   0xc(%ebp)
  800b60:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b63:	ba 01 00 00 00       	mov    $0x1,%edx
  800b68:	b8 05 00 00 00       	mov    $0x5,%eax
  800b6d:	e8 b8 fe ff ff       	call   800a2a <syscall>
  800b72:	c9                   	leave
  800b73:	c3                   	ret

00800b74 <sys_page_unmap>:
  800b74:	55                   	push   %ebp
  800b75:	89 e5                	mov    %esp,%ebp
  800b77:	83 ec 08             	sub    $0x8,%esp
  800b7a:	6a 00                	push   $0x0
  800b7c:	6a 00                	push   $0x0
  800b7e:	6a 00                	push   $0x0
  800b80:	ff 75 0c             	push   0xc(%ebp)
  800b83:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b86:	ba 01 00 00 00       	mov    $0x1,%edx
  800b8b:	b8 06 00 00 00       	mov    $0x6,%eax
  800b90:	e8 95 fe ff ff       	call   800a2a <syscall>
  800b95:	c9                   	leave
  800b96:	c3                   	ret

00800b97 <sys_env_set_status>:
  800b97:	55                   	push   %ebp
  800b98:	89 e5                	mov    %esp,%ebp
  800b9a:	83 ec 08             	sub    $0x8,%esp
  800b9d:	6a 00                	push   $0x0
  800b9f:	6a 00                	push   $0x0
  800ba1:	6a 00                	push   $0x0
  800ba3:	ff 75 0c             	push   0xc(%ebp)
  800ba6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ba9:	ba 01 00 00 00       	mov    $0x1,%edx
  800bae:	b8 08 00 00 00       	mov    $0x8,%eax
  800bb3:	e8 72 fe ff ff       	call   800a2a <syscall>
  800bb8:	c9                   	leave
  800bb9:	c3                   	ret

00800bba <sys_env_set_pgfault_upcall>:
  800bba:	55                   	push   %ebp
  800bbb:	89 e5                	mov    %esp,%ebp
  800bbd:	83 ec 08             	sub    $0x8,%esp
  800bc0:	6a 00                	push   $0x0
  800bc2:	6a 00                	push   $0x0
  800bc4:	6a 00                	push   $0x0
  800bc6:	ff 75 0c             	push   0xc(%ebp)
  800bc9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bcc:	ba 01 00 00 00       	mov    $0x1,%edx
  800bd1:	b8 09 00 00 00       	mov    $0x9,%eax
  800bd6:	e8 4f fe ff ff       	call   800a2a <syscall>
  800bdb:	c9                   	leave
  800bdc:	c3                   	ret

00800bdd <sys_ipc_try_send>:
  800bdd:	55                   	push   %ebp
  800bde:	89 e5                	mov    %esp,%ebp
  800be0:	83 ec 08             	sub    $0x8,%esp
  800be3:	6a 00                	push   $0x0
  800be5:	ff 75 14             	push   0x14(%ebp)
  800be8:	ff 75 10             	push   0x10(%ebp)
  800beb:	ff 75 0c             	push   0xc(%ebp)
  800bee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf1:	ba 00 00 00 00       	mov    $0x0,%edx
  800bf6:	b8 0b 00 00 00       	mov    $0xb,%eax
  800bfb:	e8 2a fe ff ff       	call   800a2a <syscall>
  800c00:	c9                   	leave
  800c01:	c3                   	ret

00800c02 <sys_ipc_recv>:
  800c02:	55                   	push   %ebp
  800c03:	89 e5                	mov    %esp,%ebp
  800c05:	83 ec 08             	sub    $0x8,%esp
  800c08:	6a 00                	push   $0x0
  800c0a:	6a 00                	push   $0x0
  800c0c:	6a 00                	push   $0x0
  800c0e:	6a 00                	push   $0x0
  800c10:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c13:	ba 01 00 00 00       	mov    $0x1,%edx
  800c18:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c1d:	e8 08 fe ff ff       	call   800a2a <syscall>
  800c22:	c9                   	leave
  800c23:	c3                   	ret

00800c24 <sys_env_get_priority>:
  800c24:	55                   	push   %ebp
  800c25:	89 e5                	mov    %esp,%ebp
  800c27:	83 ec 08             	sub    $0x8,%esp
  800c2a:	6a 00                	push   $0x0
  800c2c:	6a 00                	push   $0x0
  800c2e:	6a 00                	push   $0x0
  800c30:	6a 00                	push   $0x0
  800c32:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c35:	ba 00 00 00 00       	mov    $0x0,%edx
  800c3a:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c3f:	e8 e6 fd ff ff       	call   800a2a <syscall>
  800c44:	c9                   	leave
  800c45:	c3                   	ret

00800c46 <sys_env_set_priority>:
  800c46:	55                   	push   %ebp
  800c47:	89 e5                	mov    %esp,%ebp
  800c49:	83 ec 08             	sub    $0x8,%esp
  800c4c:	6a 00                	push   $0x0
  800c4e:	6a 00                	push   $0x0
  800c50:	6a 00                	push   $0x0
  800c52:	ff 75 0c             	push   0xc(%ebp)
  800c55:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c58:	ba 00 00 00 00       	mov    $0x0,%edx
  800c5d:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c62:	e8 c3 fd ff ff       	call   800a2a <syscall>
  800c67:	c9                   	leave
  800c68:	c3                   	ret

00800c69 <duppage>:
  800c69:	55                   	push   %ebp
  800c6a:	89 e5                	mov    %esp,%ebp
  800c6c:	56                   	push   %esi
  800c6d:	53                   	push   %ebx
  800c6e:	89 c1                	mov    %eax,%ecx
  800c70:	89 d6                	mov    %edx,%esi
  800c72:	c1 e6 0c             	shl    $0xc,%esi
  800c75:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800c7c:	89 d0                	mov    %edx,%eax
  800c7e:	f7 d0                	not    %eax
  800c80:	a8 05                	test   $0x5,%al
  800c82:	75 5a                	jne    800cde <duppage+0x75>
  800c84:	89 d0                	mov    %edx,%eax
  800c86:	83 e0 18             	and    $0x18,%eax
  800c89:	83 f8 01             	cmp    $0x1,%eax
  800c8c:	19 c0                	sbb    %eax,%eax
  800c8e:	83 e0 e8             	and    $0xffffffe8,%eax
  800c91:	83 c0 1d             	add    $0x1d,%eax
  800c94:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800c9a:	74 68                	je     800d04 <duppage+0x9b>
  800c9c:	80 cc 08             	or     $0x8,%ah
  800c9f:	89 c3                	mov    %eax,%ebx
  800ca1:	83 ec 0c             	sub    $0xc,%esp
  800ca4:	53                   	push   %ebx
  800ca5:	56                   	push   %esi
  800ca6:	51                   	push   %ecx
  800ca7:	56                   	push   %esi
  800ca8:	6a 00                	push   $0x0
  800caa:	e8 9f fe ff ff       	call   800b4e <sys_page_map>
  800caf:	83 c4 20             	add    $0x20,%esp
  800cb2:	85 c0                	test   %eax,%eax
  800cb4:	78 3c                	js     800cf2 <duppage+0x89>
  800cb6:	83 ec 0c             	sub    $0xc,%esp
  800cb9:	53                   	push   %ebx
  800cba:	56                   	push   %esi
  800cbb:	6a 00                	push   $0x0
  800cbd:	56                   	push   %esi
  800cbe:	6a 00                	push   $0x0
  800cc0:	e8 89 fe ff ff       	call   800b4e <sys_page_map>
  800cc5:	83 c4 20             	add    $0x20,%esp
  800cc8:	85 c0                	test   %eax,%eax
  800cca:	79 4d                	jns    800d19 <duppage+0xb0>
  800ccc:	50                   	push   %eax
  800ccd:	68 e0 18 80 00       	push   $0x8018e0
  800cd2:	6a 57                	push   $0x57
  800cd4:	68 35 16 80 00       	push   $0x801635
  800cd9:	e8 05 05 00 00       	call   8011e3 <_panic>
  800cde:	83 ec 04             	sub    $0x4,%esp
  800ce1:	68 84 18 80 00       	push   $0x801884
  800ce6:	6a 47                	push   $0x47
  800ce8:	68 35 16 80 00       	push   $0x801635
  800ced:	e8 f1 04 00 00       	call   8011e3 <_panic>
  800cf2:	50                   	push   %eax
  800cf3:	68 b4 18 80 00       	push   $0x8018b4
  800cf8:	6a 53                	push   $0x53
  800cfa:	68 35 16 80 00       	push   $0x801635
  800cff:	e8 df 04 00 00       	call   8011e3 <_panic>
  800d04:	83 ec 0c             	sub    $0xc,%esp
  800d07:	50                   	push   %eax
  800d08:	56                   	push   %esi
  800d09:	51                   	push   %ecx
  800d0a:	56                   	push   %esi
  800d0b:	6a 00                	push   $0x0
  800d0d:	e8 3c fe ff ff       	call   800b4e <sys_page_map>
  800d12:	83 c4 20             	add    $0x20,%esp
  800d15:	85 c0                	test   %eax,%eax
  800d17:	78 0c                	js     800d25 <duppage+0xbc>
  800d19:	b8 00 00 00 00       	mov    $0x0,%eax
  800d1e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d21:	5b                   	pop    %ebx
  800d22:	5e                   	pop    %esi
  800d23:	5d                   	pop    %ebp
  800d24:	c3                   	ret
  800d25:	50                   	push   %eax
  800d26:	68 08 19 80 00       	push   $0x801908
  800d2b:	6a 5b                	push   $0x5b
  800d2d:	68 35 16 80 00       	push   $0x801635
  800d32:	e8 ac 04 00 00       	call   8011e3 <_panic>

00800d37 <dup_or_share>:
  800d37:	55                   	push   %ebp
  800d38:	89 e5                	mov    %esp,%ebp
  800d3a:	57                   	push   %edi
  800d3b:	56                   	push   %esi
  800d3c:	53                   	push   %ebx
  800d3d:	83 ec 0c             	sub    $0xc,%esp
  800d40:	89 c7                	mov    %eax,%edi
  800d42:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d49:	a8 01                	test   $0x1,%al
  800d4b:	74 33                	je     800d80 <dup_or_share+0x49>
  800d4d:	89 d6                	mov    %edx,%esi
  800d4f:	21 c1                	and    %eax,%ecx
  800d51:	89 cb                	mov    %ecx,%ebx
  800d53:	83 e3 02             	and    $0x2,%ebx
  800d56:	89 da                	mov    %ebx,%edx
  800d58:	83 ca 18             	or     $0x18,%edx
  800d5b:	a8 18                	test   $0x18,%al
  800d5d:	0f 45 da             	cmovne %edx,%ebx
  800d60:	c1 e6 0c             	shl    $0xc,%esi
  800d63:	83 e0 1a             	and    $0x1a,%eax
  800d66:	83 f8 02             	cmp    $0x2,%eax
  800d69:	74 32                	je     800d9d <dup_or_share+0x66>
  800d6b:	83 ec 0c             	sub    $0xc,%esp
  800d6e:	53                   	push   %ebx
  800d6f:	56                   	push   %esi
  800d70:	57                   	push   %edi
  800d71:	56                   	push   %esi
  800d72:	6a 00                	push   $0x0
  800d74:	e8 d5 fd ff ff       	call   800b4e <sys_page_map>
  800d79:	83 c4 20             	add    $0x20,%esp
  800d7c:	85 c0                	test   %eax,%eax
  800d7e:	78 08                	js     800d88 <dup_or_share+0x51>
  800d80:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800d83:	5b                   	pop    %ebx
  800d84:	5e                   	pop    %esi
  800d85:	5f                   	pop    %edi
  800d86:	5d                   	pop    %ebp
  800d87:	c3                   	ret
  800d88:	50                   	push   %eax
  800d89:	68 34 19 80 00       	push   $0x801934
  800d8e:	68 84 00 00 00       	push   $0x84
  800d93:	68 35 16 80 00       	push   $0x801635
  800d98:	e8 46 04 00 00       	call   8011e3 <_panic>
  800d9d:	83 ec 04             	sub    $0x4,%esp
  800da0:	53                   	push   %ebx
  800da1:	56                   	push   %esi
  800da2:	57                   	push   %edi
  800da3:	e8 82 fd ff ff       	call   800b2a <sys_page_alloc>
  800da8:	83 c4 10             	add    $0x10,%esp
  800dab:	85 c0                	test   %eax,%eax
  800dad:	78 57                	js     800e06 <dup_or_share+0xcf>
  800daf:	83 ec 0c             	sub    $0xc,%esp
  800db2:	53                   	push   %ebx
  800db3:	68 00 00 40 00       	push   $0x400000
  800db8:	6a 00                	push   $0x0
  800dba:	56                   	push   %esi
  800dbb:	57                   	push   %edi
  800dbc:	e8 8d fd ff ff       	call   800b4e <sys_page_map>
  800dc1:	83 c4 20             	add    $0x20,%esp
  800dc4:	85 c0                	test   %eax,%eax
  800dc6:	78 53                	js     800e1b <dup_or_share+0xe4>
  800dc8:	83 ec 04             	sub    $0x4,%esp
  800dcb:	68 00 10 00 00       	push   $0x1000
  800dd0:	56                   	push   %esi
  800dd1:	68 00 00 40 00       	push   $0x400000
  800dd6:	e8 a5 fa ff ff       	call   800880 <memmove>
  800ddb:	83 c4 08             	add    $0x8,%esp
  800dde:	68 00 00 40 00       	push   $0x400000
  800de3:	6a 00                	push   $0x0
  800de5:	e8 8a fd ff ff       	call   800b74 <sys_page_unmap>
  800dea:	83 c4 10             	add    $0x10,%esp
  800ded:	85 c0                	test   %eax,%eax
  800def:	79 8f                	jns    800d80 <dup_or_share+0x49>
  800df1:	50                   	push   %eax
  800df2:	68 7f 16 80 00       	push   $0x80167f
  800df7:	68 8d 00 00 00       	push   $0x8d
  800dfc:	68 35 16 80 00       	push   $0x801635
  800e01:	e8 dd 03 00 00       	call   8011e3 <_panic>
  800e06:	50                   	push   %eax
  800e07:	68 54 19 80 00       	push   $0x801954
  800e0c:	68 88 00 00 00       	push   $0x88
  800e11:	68 35 16 80 00       	push   $0x801635
  800e16:	e8 c8 03 00 00       	call   8011e3 <_panic>
  800e1b:	50                   	push   %eax
  800e1c:	68 34 19 80 00       	push   $0x801934
  800e21:	68 8a 00 00 00       	push   $0x8a
  800e26:	68 35 16 80 00       	push   $0x801635
  800e2b:	e8 b3 03 00 00       	call   8011e3 <_panic>

00800e30 <pgfault>:
  800e30:	55                   	push   %ebp
  800e31:	89 e5                	mov    %esp,%ebp
  800e33:	53                   	push   %ebx
  800e34:	83 ec 08             	sub    $0x8,%esp
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8b 18                	mov    (%eax),%ebx
  800e3c:	89 d8                	mov    %ebx,%eax
  800e3e:	c1 e8 0c             	shr    $0xc,%eax
  800e41:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e48:	6a 07                	push   $0x7
  800e4a:	68 00 f0 7f 00       	push   $0x7ff000
  800e4f:	6a 00                	push   $0x0
  800e51:	e8 d4 fc ff ff       	call   800b2a <sys_page_alloc>
  800e56:	83 c4 10             	add    $0x10,%esp
  800e59:	85 c0                	test   %eax,%eax
  800e5b:	78 51                	js     800eae <pgfault+0x7e>
  800e5d:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800e63:	83 ec 04             	sub    $0x4,%esp
  800e66:	68 00 10 00 00       	push   $0x1000
  800e6b:	53                   	push   %ebx
  800e6c:	68 00 f0 7f 00       	push   $0x7ff000
  800e71:	e8 0a fa ff ff       	call   800880 <memmove>
  800e76:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800e7d:	53                   	push   %ebx
  800e7e:	6a 00                	push   $0x0
  800e80:	68 00 f0 7f 00       	push   $0x7ff000
  800e85:	6a 00                	push   $0x0
  800e87:	e8 c2 fc ff ff       	call   800b4e <sys_page_map>
  800e8c:	83 c4 20             	add    $0x20,%esp
  800e8f:	85 c0                	test   %eax,%eax
  800e91:	78 2d                	js     800ec0 <pgfault+0x90>
  800e93:	83 ec 08             	sub    $0x8,%esp
  800e96:	68 00 f0 7f 00       	push   $0x7ff000
  800e9b:	6a 00                	push   $0x0
  800e9d:	e8 d2 fc ff ff       	call   800b74 <sys_page_unmap>
  800ea2:	83 c4 10             	add    $0x10,%esp
  800ea5:	85 c0                	test   %eax,%eax
  800ea7:	78 29                	js     800ed2 <pgfault+0xa2>
  800ea9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eac:	c9                   	leave
  800ead:	c3                   	ret
  800eae:	50                   	push   %eax
  800eaf:	68 40 16 80 00       	push   $0x801640
  800eb4:	6a 27                	push   $0x27
  800eb6:	68 35 16 80 00       	push   $0x801635
  800ebb:	e8 23 03 00 00       	call   8011e3 <_panic>
  800ec0:	50                   	push   %eax
  800ec1:	68 5c 16 80 00       	push   $0x80165c
  800ec6:	6a 2c                	push   $0x2c
  800ec8:	68 35 16 80 00       	push   $0x801635
  800ecd:	e8 11 03 00 00       	call   8011e3 <_panic>
  800ed2:	50                   	push   %eax
  800ed3:	68 76 16 80 00       	push   $0x801676
  800ed8:	6a 2f                	push   $0x2f
  800eda:	68 35 16 80 00       	push   $0x801635
  800edf:	e8 ff 02 00 00       	call   8011e3 <_panic>

00800ee4 <fork_v0>:
  800ee4:	55                   	push   %ebp
  800ee5:	89 e5                	mov    %esp,%ebp
  800ee7:	56                   	push   %esi
  800ee8:	53                   	push   %ebx
  800ee9:	b8 07 00 00 00       	mov    $0x7,%eax
  800eee:	cd 30                	int    $0x30
  800ef0:	89 c6                	mov    %eax,%esi
  800ef2:	85 c0                	test   %eax,%eax
  800ef4:	78 20                	js     800f16 <fork_v0+0x32>
  800ef6:	bb 00 00 00 00       	mov    $0x0,%ebx
  800efb:	75 39                	jne    800f36 <fork_v0+0x52>
  800efd:	e8 dd fb ff ff       	call   800adf <sys_getenvid>
  800f02:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f07:	c1 e0 07             	shl    $0x7,%eax
  800f0a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f0f:	a3 04 20 80 00       	mov    %eax,0x802004
  800f14:	eb 54                	jmp    800f6a <fork_v0+0x86>
  800f16:	50                   	push   %eax
  800f17:	68 92 16 80 00       	push   $0x801692
  800f1c:	68 a2 00 00 00       	push   $0xa2
  800f21:	68 35 16 80 00       	push   $0x801635
  800f26:	e8 b8 02 00 00       	call   8011e3 <_panic>
  800f2b:	83 c3 01             	add    $0x1,%ebx
  800f2e:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f34:	74 22                	je     800f58 <fork_v0+0x74>
  800f36:	89 d8                	mov    %ebx,%eax
  800f38:	c1 e8 0a             	shr    $0xa,%eax
  800f3b:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f42:	f7 d0                	not    %eax
  800f44:	a8 05                	test   $0x5,%al
  800f46:	75 e3                	jne    800f2b <fork_v0+0x47>
  800f48:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f4d:	89 da                	mov    %ebx,%edx
  800f4f:	89 f0                	mov    %esi,%eax
  800f51:	e8 e1 fd ff ff       	call   800d37 <dup_or_share>
  800f56:	eb d3                	jmp    800f2b <fork_v0+0x47>
  800f58:	83 ec 08             	sub    $0x8,%esp
  800f5b:	6a 02                	push   $0x2
  800f5d:	56                   	push   %esi
  800f5e:	e8 34 fc ff ff       	call   800b97 <sys_env_set_status>
  800f63:	83 c4 10             	add    $0x10,%esp
  800f66:	85 c0                	test   %eax,%eax
  800f68:	78 09                	js     800f73 <fork_v0+0x8f>
  800f6a:	89 f0                	mov    %esi,%eax
  800f6c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f6f:	5b                   	pop    %ebx
  800f70:	5e                   	pop    %esi
  800f71:	5d                   	pop    %ebp
  800f72:	c3                   	ret
  800f73:	50                   	push   %eax
  800f74:	68 a2 16 80 00       	push   $0x8016a2
  800f79:	68 b8 00 00 00       	push   $0xb8
  800f7e:	68 35 16 80 00       	push   $0x801635
  800f83:	e8 5b 02 00 00       	call   8011e3 <_panic>

00800f88 <fork>:
  800f88:	55                   	push   %ebp
  800f89:	89 e5                	mov    %esp,%ebp
  800f8b:	57                   	push   %edi
  800f8c:	56                   	push   %esi
  800f8d:	53                   	push   %ebx
  800f8e:	83 ec 18             	sub    $0x18,%esp
  800f91:	68 30 0e 80 00       	push   $0x800e30
  800f96:	e8 8e 02 00 00       	call   801229 <set_pgfault_handler>
  800f9b:	e8 3f fb ff ff       	call   800adf <sys_getenvid>
  800fa0:	89 04 24             	mov    %eax,(%esp)
  800fa3:	e8 7c fc ff ff       	call   800c24 <sys_env_get_priority>
  800fa8:	89 c7                	mov    %eax,%edi
  800faa:	b8 07 00 00 00       	mov    $0x7,%eax
  800faf:	cd 30                	int    $0x30
  800fb1:	89 c6                	mov    %eax,%esi
  800fb3:	83 c4 10             	add    $0x10,%esp
  800fb6:	85 c0                	test   %eax,%eax
  800fb8:	78 35                	js     800fef <fork+0x67>
  800fba:	bb 00 00 00 00       	mov    $0x0,%ebx
  800fbf:	75 56                	jne    801017 <fork+0x8f>
  800fc1:	e8 19 fb ff ff       	call   800adf <sys_getenvid>
  800fc6:	25 ff 03 00 00       	and    $0x3ff,%eax
  800fcb:	c1 e0 07             	shl    $0x7,%eax
  800fce:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800fd3:	a3 04 20 80 00       	mov    %eax,0x802004
  800fd8:	e8 02 fb ff ff       	call   800adf <sys_getenvid>
  800fdd:	83 ec 08             	sub    $0x8,%esp
  800fe0:	57                   	push   %edi
  800fe1:	50                   	push   %eax
  800fe2:	e8 5f fc ff ff       	call   800c46 <sys_env_set_priority>
  800fe7:	83 c4 10             	add    $0x10,%esp
  800fea:	e9 94 00 00 00       	jmp    801083 <fork+0xfb>
  800fef:	50                   	push   %eax
  800ff0:	68 92 16 80 00       	push   $0x801692
  800ff5:	68 d5 00 00 00       	push   $0xd5
  800ffa:	68 35 16 80 00       	push   $0x801635
  800fff:	e8 df 01 00 00       	call   8011e3 <_panic>
  801004:	83 c3 01             	add    $0x1,%ebx
  801007:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  80100d:	74 32                	je     801041 <fork+0xb9>
  80100f:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801015:	74 ed                	je     801004 <fork+0x7c>
  801017:	89 d8                	mov    %ebx,%eax
  801019:	c1 e8 0a             	shr    $0xa,%eax
  80101c:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801023:	f7 d0                	not    %eax
  801025:	a8 05                	test   $0x5,%al
  801027:	75 db                	jne    801004 <fork+0x7c>
  801029:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801030:	f7 d0                	not    %eax
  801032:	a8 05                	test   $0x5,%al
  801034:	75 ce                	jne    801004 <fork+0x7c>
  801036:	89 da                	mov    %ebx,%edx
  801038:	89 f0                	mov    %esi,%eax
  80103a:	e8 2a fc ff ff       	call   800c69 <duppage>
  80103f:	eb c3                	jmp    801004 <fork+0x7c>
  801041:	83 ec 04             	sub    $0x4,%esp
  801044:	6a 07                	push   $0x7
  801046:	68 00 f0 bf ee       	push   $0xeebff000
  80104b:	56                   	push   %esi
  80104c:	e8 d9 fa ff ff       	call   800b2a <sys_page_alloc>
  801051:	83 c4 10             	add    $0x10,%esp
  801054:	85 c0                	test   %eax,%eax
  801056:	78 35                	js     80108d <fork+0x105>
  801058:	a1 04 20 80 00       	mov    0x802004,%eax
  80105d:	8b 40 64             	mov    0x64(%eax),%eax
  801060:	83 ec 08             	sub    $0x8,%esp
  801063:	50                   	push   %eax
  801064:	56                   	push   %esi
  801065:	e8 50 fb ff ff       	call   800bba <sys_env_set_pgfault_upcall>
  80106a:	83 c4 10             	add    $0x10,%esp
  80106d:	85 c0                	test   %eax,%eax
  80106f:	78 31                	js     8010a2 <fork+0x11a>
  801071:	83 ec 08             	sub    $0x8,%esp
  801074:	6a 02                	push   $0x2
  801076:	56                   	push   %esi
  801077:	e8 1b fb ff ff       	call   800b97 <sys_env_set_status>
  80107c:	83 c4 10             	add    $0x10,%esp
  80107f:	85 c0                	test   %eax,%eax
  801081:	78 34                	js     8010b7 <fork+0x12f>
  801083:	89 f0                	mov    %esi,%eax
  801085:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801088:	5b                   	pop    %ebx
  801089:	5e                   	pop    %esi
  80108a:	5f                   	pop    %edi
  80108b:	5d                   	pop    %ebp
  80108c:	c3                   	ret
  80108d:	50                   	push   %eax
  80108e:	68 78 19 80 00       	push   $0x801978
  801093:	68 f3 00 00 00       	push   $0xf3
  801098:	68 35 16 80 00       	push   $0x801635
  80109d:	e8 41 01 00 00       	call   8011e3 <_panic>
  8010a2:	50                   	push   %eax
  8010a3:	68 a4 19 80 00       	push   $0x8019a4
  8010a8:	68 f6 00 00 00       	push   $0xf6
  8010ad:	68 35 16 80 00       	push   $0x801635
  8010b2:	e8 2c 01 00 00       	call   8011e3 <_panic>
  8010b7:	50                   	push   %eax
  8010b8:	68 a2 16 80 00       	push   $0x8016a2
  8010bd:	68 f9 00 00 00       	push   $0xf9
  8010c2:	68 35 16 80 00       	push   $0x801635
  8010c7:	e8 17 01 00 00       	call   8011e3 <_panic>

008010cc <sfork>:
  8010cc:	55                   	push   %ebp
  8010cd:	89 e5                	mov    %esp,%ebp
  8010cf:	83 ec 0c             	sub    $0xc,%esp
  8010d2:	68 b9 16 80 00       	push   $0x8016b9
  8010d7:	68 02 01 00 00       	push   $0x102
  8010dc:	68 35 16 80 00       	push   $0x801635
  8010e1:	e8 fd 00 00 00       	call   8011e3 <_panic>

008010e6 <ipc_recv>:
  8010e6:	55                   	push   %ebp
  8010e7:	89 e5                	mov    %esp,%ebp
  8010e9:	56                   	push   %esi
  8010ea:	53                   	push   %ebx
  8010eb:	8b 75 08             	mov    0x8(%ebp),%esi
  8010ee:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8010f1:	83 ec 0c             	sub    $0xc,%esp
  8010f4:	ff 75 0c             	push   0xc(%ebp)
  8010f7:	e8 06 fb ff ff       	call   800c02 <sys_ipc_recv>
  8010fc:	83 c4 10             	add    $0x10,%esp
  8010ff:	85 f6                	test   %esi,%esi
  801101:	74 14                	je     801117 <ipc_recv+0x31>
  801103:	ba 00 00 00 00       	mov    $0x0,%edx
  801108:	85 c0                	test   %eax,%eax
  80110a:	75 09                	jne    801115 <ipc_recv+0x2f>
  80110c:	8b 15 04 20 80 00    	mov    0x802004,%edx
  801112:	8b 52 74             	mov    0x74(%edx),%edx
  801115:	89 16                	mov    %edx,(%esi)
  801117:	85 db                	test   %ebx,%ebx
  801119:	74 25                	je     801140 <ipc_recv+0x5a>
  80111b:	85 c0                	test   %eax,%eax
  80111d:	74 0d                	je     80112c <ipc_recv+0x46>
  80111f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  801125:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801128:	5b                   	pop    %ebx
  801129:	5e                   	pop    %esi
  80112a:	5d                   	pop    %ebp
  80112b:	c3                   	ret
  80112c:	a1 04 20 80 00       	mov    0x802004,%eax
  801131:	8b 40 78             	mov    0x78(%eax),%eax
  801134:	89 03                	mov    %eax,(%ebx)
  801136:	a1 04 20 80 00       	mov    0x802004,%eax
  80113b:	8b 40 70             	mov    0x70(%eax),%eax
  80113e:	eb e5                	jmp    801125 <ipc_recv+0x3f>
  801140:	85 c0                	test   %eax,%eax
  801142:	75 e1                	jne    801125 <ipc_recv+0x3f>
  801144:	eb f0                	jmp    801136 <ipc_recv+0x50>

00801146 <ipc_send>:
  801146:	55                   	push   %ebp
  801147:	89 e5                	mov    %esp,%ebp
  801149:	57                   	push   %edi
  80114a:	56                   	push   %esi
  80114b:	53                   	push   %ebx
  80114c:	83 ec 0c             	sub    $0xc,%esp
  80114f:	8b 75 0c             	mov    0xc(%ebp),%esi
  801152:	8b 5d 10             	mov    0x10(%ebp),%ebx
  801155:	8b 7d 14             	mov    0x14(%ebp),%edi
  801158:	85 db                	test   %ebx,%ebx
  80115a:	b8 00 00 c0 ee       	mov    $0xeec00000,%eax
  80115f:	0f 44 d8             	cmove  %eax,%ebx
  801162:	57                   	push   %edi
  801163:	53                   	push   %ebx
  801164:	56                   	push   %esi
  801165:	ff 75 08             	push   0x8(%ebp)
  801168:	e8 70 fa ff ff       	call   800bdd <sys_ipc_try_send>
  80116d:	83 c4 10             	add    $0x10,%esp
  801170:	eb 13                	jmp    801185 <ipc_send+0x3f>
  801172:	e8 8c f9 ff ff       	call   800b03 <sys_yield>
  801177:	57                   	push   %edi
  801178:	53                   	push   %ebx
  801179:	56                   	push   %esi
  80117a:	ff 75 08             	push   0x8(%ebp)
  80117d:	e8 5b fa ff ff       	call   800bdd <sys_ipc_try_send>
  801182:	83 c4 10             	add    $0x10,%esp
  801185:	83 f8 f9             	cmp    $0xfffffff9,%eax
  801188:	74 e8                	je     801172 <ipc_send+0x2c>
  80118a:	85 c0                	test   %eax,%eax
  80118c:	78 08                	js     801196 <ipc_send+0x50>
  80118e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801191:	5b                   	pop    %ebx
  801192:	5e                   	pop    %esi
  801193:	5f                   	pop    %edi
  801194:	5d                   	pop    %ebp
  801195:	c3                   	ret
  801196:	50                   	push   %eax
  801197:	68 cf 16 80 00       	push   $0x8016cf
  80119c:	6a 3b                	push   $0x3b
  80119e:	68 dc 16 80 00       	push   $0x8016dc
  8011a3:	e8 3b 00 00 00       	call   8011e3 <_panic>

008011a8 <ipc_find_env>:
  8011a8:	55                   	push   %ebp
  8011a9:	89 e5                	mov    %esp,%ebp
  8011ab:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8011ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b3:	89 c2                	mov    %eax,%edx
  8011b5:	c1 e2 07             	shl    $0x7,%edx
  8011b8:	81 c2 00 00 c0 ee    	add    $0xeec00000,%edx
  8011be:	8b 52 50             	mov    0x50(%edx),%edx
  8011c1:	39 ca                	cmp    %ecx,%edx
  8011c3:	74 11                	je     8011d6 <ipc_find_env+0x2e>
  8011c5:	83 c0 01             	add    $0x1,%eax
  8011c8:	3d 00 04 00 00       	cmp    $0x400,%eax
  8011cd:	75 e4                	jne    8011b3 <ipc_find_env+0xb>
  8011cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8011d4:	eb 0b                	jmp    8011e1 <ipc_find_env+0x39>
  8011d6:	c1 e0 07             	shl    $0x7,%eax
  8011d9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8011de:	8b 40 48             	mov    0x48(%eax),%eax
  8011e1:	5d                   	pop    %ebp
  8011e2:	c3                   	ret

008011e3 <_panic>:
  8011e3:	55                   	push   %ebp
  8011e4:	89 e5                	mov    %esp,%ebp
  8011e6:	56                   	push   %esi
  8011e7:	53                   	push   %ebx
  8011e8:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8011eb:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8011f1:	e8 e9 f8 ff ff       	call   800adf <sys_getenvid>
  8011f6:	83 ec 0c             	sub    $0xc,%esp
  8011f9:	ff 75 0c             	push   0xc(%ebp)
  8011fc:	ff 75 08             	push   0x8(%ebp)
  8011ff:	56                   	push   %esi
  801200:	50                   	push   %eax
  801201:	68 d8 19 80 00       	push   $0x8019d8
  801206:	e8 a6 ef ff ff       	call   8001b1 <cprintf>
  80120b:	83 c4 18             	add    $0x18,%esp
  80120e:	53                   	push   %ebx
  80120f:	ff 75 10             	push   0x10(%ebp)
  801212:	e8 49 ef ff ff       	call   800160 <vcprintf>
  801217:	c7 04 24 47 15 80 00 	movl   $0x801547,(%esp)
  80121e:	e8 8e ef ff ff       	call   8001b1 <cprintf>
  801223:	83 c4 10             	add    $0x10,%esp
  801226:	cc                   	int3
  801227:	eb fd                	jmp    801226 <_panic+0x43>

00801229 <set_pgfault_handler>:
  801229:	55                   	push   %ebp
  80122a:	89 e5                	mov    %esp,%ebp
  80122c:	83 ec 08             	sub    $0x8,%esp
  80122f:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  801236:	74 0a                	je     801242 <set_pgfault_handler+0x19>
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	a3 08 20 80 00       	mov    %eax,0x802008
  801240:	c9                   	leave
  801241:	c3                   	ret
  801242:	83 ec 04             	sub    $0x4,%esp
  801245:	6a 07                	push   $0x7
  801247:	68 00 f0 bf ee       	push   $0xeebff000
  80124c:	6a 00                	push   $0x0
  80124e:	e8 d7 f8 ff ff       	call   800b2a <sys_page_alloc>
  801253:	83 c4 10             	add    $0x10,%esp
  801256:	85 c0                	test   %eax,%eax
  801258:	78 e6                	js     801240 <set_pgfault_handler+0x17>
  80125a:	83 ec 08             	sub    $0x8,%esp
  80125d:	68 72 12 80 00       	push   $0x801272
  801262:	6a 00                	push   $0x0
  801264:	e8 51 f9 ff ff       	call   800bba <sys_env_set_pgfault_upcall>
  801269:	83 c4 10             	add    $0x10,%esp
  80126c:	85 c0                	test   %eax,%eax
  80126e:	79 c8                	jns    801238 <set_pgfault_handler+0xf>
  801270:	eb ce                	jmp    801240 <set_pgfault_handler+0x17>

00801272 <_pgfault_upcall>:
  801272:	54                   	push   %esp
  801273:	a1 08 20 80 00       	mov    0x802008,%eax
  801278:	ff d0                	call   *%eax
  80127a:	83 c4 04             	add    $0x4,%esp
  80127d:	8b 44 24 28          	mov    0x28(%esp),%eax
  801281:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801285:	83 eb 04             	sub    $0x4,%ebx
  801288:	89 03                	mov    %eax,(%ebx)
  80128a:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  80128e:	58                   	pop    %eax
  80128f:	58                   	pop    %eax
  801290:	61                   	popa
  801291:	83 c4 04             	add    $0x4,%esp
  801294:	9d                   	popf
  801295:	5c                   	pop    %esp
  801296:	c3                   	ret
  801297:	66 90                	xchg   %ax,%ax
  801299:	66 90                	xchg   %ax,%ax
  80129b:	66 90                	xchg   %ax,%ax
  80129d:	66 90                	xchg   %ax,%ax
  80129f:	90                   	nop

008012a0 <__udivdi3>:
  8012a0:	f3 0f 1e fb          	endbr32
  8012a4:	55                   	push   %ebp
  8012a5:	89 e5                	mov    %esp,%ebp
  8012a7:	57                   	push   %edi
  8012a8:	56                   	push   %esi
  8012a9:	53                   	push   %ebx
  8012aa:	83 ec 1c             	sub    $0x1c,%esp
  8012ad:	8b 7d 08             	mov    0x8(%ebp),%edi
  8012b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8012b6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8012b9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8012bc:	85 c0                	test   %eax,%eax
  8012be:	75 20                	jne    8012e0 <__udivdi3+0x40>
  8012c0:	39 de                	cmp    %ebx,%esi
  8012c2:	73 54                	jae    801318 <__udivdi3+0x78>
  8012c4:	89 f8                	mov    %edi,%eax
  8012c6:	31 ff                	xor    %edi,%edi
  8012c8:	89 f2                	mov    %esi,%edx
  8012ca:	f7 f3                	div    %ebx
  8012cc:	89 fa                	mov    %edi,%edx
  8012ce:	83 c4 1c             	add    $0x1c,%esp
  8012d1:	5b                   	pop    %ebx
  8012d2:	5e                   	pop    %esi
  8012d3:	5f                   	pop    %edi
  8012d4:	5d                   	pop    %ebp
  8012d5:	c3                   	ret
  8012d6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8012dd:	00 
  8012de:	66 90                	xchg   %ax,%ax
  8012e0:	39 c6                	cmp    %eax,%esi
  8012e2:	73 14                	jae    8012f8 <__udivdi3+0x58>
  8012e4:	31 ff                	xor    %edi,%edi
  8012e6:	31 c0                	xor    %eax,%eax
  8012e8:	89 fa                	mov    %edi,%edx
  8012ea:	83 c4 1c             	add    $0x1c,%esp
  8012ed:	5b                   	pop    %ebx
  8012ee:	5e                   	pop    %esi
  8012ef:	5f                   	pop    %edi
  8012f0:	5d                   	pop    %ebp
  8012f1:	c3                   	ret
  8012f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012f8:	0f bd f8             	bsr    %eax,%edi
  8012fb:	83 f7 1f             	xor    $0x1f,%edi
  8012fe:	75 48                	jne    801348 <__udivdi3+0xa8>
  801300:	39 f0                	cmp    %esi,%eax
  801302:	72 07                	jb     80130b <__udivdi3+0x6b>
  801304:	31 c0                	xor    %eax,%eax
  801306:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801309:	72 dd                	jb     8012e8 <__udivdi3+0x48>
  80130b:	b8 01 00 00 00       	mov    $0x1,%eax
  801310:	eb d6                	jmp    8012e8 <__udivdi3+0x48>
  801312:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801318:	89 d9                	mov    %ebx,%ecx
  80131a:	85 db                	test   %ebx,%ebx
  80131c:	75 0b                	jne    801329 <__udivdi3+0x89>
  80131e:	b8 01 00 00 00       	mov    $0x1,%eax
  801323:	31 d2                	xor    %edx,%edx
  801325:	f7 f3                	div    %ebx
  801327:	89 c1                	mov    %eax,%ecx
  801329:	31 d2                	xor    %edx,%edx
  80132b:	89 f0                	mov    %esi,%eax
  80132d:	f7 f1                	div    %ecx
  80132f:	89 c6                	mov    %eax,%esi
  801331:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801334:	89 f7                	mov    %esi,%edi
  801336:	f7 f1                	div    %ecx
  801338:	89 fa                	mov    %edi,%edx
  80133a:	83 c4 1c             	add    $0x1c,%esp
  80133d:	5b                   	pop    %ebx
  80133e:	5e                   	pop    %esi
  80133f:	5f                   	pop    %edi
  801340:	5d                   	pop    %ebp
  801341:	c3                   	ret
  801342:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801348:	89 f9                	mov    %edi,%ecx
  80134a:	ba 20 00 00 00       	mov    $0x20,%edx
  80134f:	29 fa                	sub    %edi,%edx
  801351:	d3 e0                	shl    %cl,%eax
  801353:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801356:	89 d1                	mov    %edx,%ecx
  801358:	89 d8                	mov    %ebx,%eax
  80135a:	d3 e8                	shr    %cl,%eax
  80135c:	89 c1                	mov    %eax,%ecx
  80135e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801361:	09 c1                	or     %eax,%ecx
  801363:	89 f0                	mov    %esi,%eax
  801365:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801368:	89 f9                	mov    %edi,%ecx
  80136a:	d3 e3                	shl    %cl,%ebx
  80136c:	89 d1                	mov    %edx,%ecx
  80136e:	d3 e8                	shr    %cl,%eax
  801370:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801373:	89 f9                	mov    %edi,%ecx
  801375:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801378:	d3 e6                	shl    %cl,%esi
  80137a:	89 d1                	mov    %edx,%ecx
  80137c:	d3 eb                	shr    %cl,%ebx
  80137e:	09 f3                	or     %esi,%ebx
  801380:	89 c6                	mov    %eax,%esi
  801382:	89 f2                	mov    %esi,%edx
  801384:	89 d8                	mov    %ebx,%eax
  801386:	f7 75 e0             	divl   -0x20(%ebp)
  801389:	89 d6                	mov    %edx,%esi
  80138b:	89 c3                	mov    %eax,%ebx
  80138d:	f7 65 dc             	mull   -0x24(%ebp)
  801390:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801393:	39 d6                	cmp    %edx,%esi
  801395:	72 21                	jb     8013b8 <__udivdi3+0x118>
  801397:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80139a:	89 f9                	mov    %edi,%ecx
  80139c:	d3 e2                	shl    %cl,%edx
  80139e:	39 c2                	cmp    %eax,%edx
  8013a0:	73 07                	jae    8013a9 <__udivdi3+0x109>
  8013a2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8013a5:	39 d6                	cmp    %edx,%esi
  8013a7:	74 0f                	je     8013b8 <__udivdi3+0x118>
  8013a9:	89 d8                	mov    %ebx,%eax
  8013ab:	31 ff                	xor    %edi,%edi
  8013ad:	e9 36 ff ff ff       	jmp    8012e8 <__udivdi3+0x48>
  8013b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8013b8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8013bb:	31 ff                	xor    %edi,%edi
  8013bd:	e9 26 ff ff ff       	jmp    8012e8 <__udivdi3+0x48>
  8013c2:	66 90                	xchg   %ax,%ax
  8013c4:	66 90                	xchg   %ax,%ax
  8013c6:	66 90                	xchg   %ax,%ax
  8013c8:	66 90                	xchg   %ax,%ax
  8013ca:	66 90                	xchg   %ax,%ax
  8013cc:	66 90                	xchg   %ax,%ax
  8013ce:	66 90                	xchg   %ax,%ax

008013d0 <__umoddi3>:
  8013d0:	f3 0f 1e fb          	endbr32
  8013d4:	55                   	push   %ebp
  8013d5:	89 e5                	mov    %esp,%ebp
  8013d7:	57                   	push   %edi
  8013d8:	56                   	push   %esi
  8013d9:	53                   	push   %ebx
  8013da:	83 ec 2c             	sub    $0x2c,%esp
  8013dd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8013e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e3:	8b 75 08             	mov    0x8(%ebp),%esi
  8013e6:	8b 7d 10             	mov    0x10(%ebp),%edi
  8013e9:	89 da                	mov    %ebx,%edx
  8013eb:	85 c0                	test   %eax,%eax
  8013ed:	75 19                	jne    801408 <__umoddi3+0x38>
  8013ef:	39 fb                	cmp    %edi,%ebx
  8013f1:	73 5d                	jae    801450 <__umoddi3+0x80>
  8013f3:	89 f0                	mov    %esi,%eax
  8013f5:	f7 f7                	div    %edi
  8013f7:	89 d0                	mov    %edx,%eax
  8013f9:	31 d2                	xor    %edx,%edx
  8013fb:	83 c4 2c             	add    $0x2c,%esp
  8013fe:	5b                   	pop    %ebx
  8013ff:	5e                   	pop    %esi
  801400:	5f                   	pop    %edi
  801401:	5d                   	pop    %ebp
  801402:	c3                   	ret
  801403:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801408:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80140b:	39 c3                	cmp    %eax,%ebx
  80140d:	73 11                	jae    801420 <__umoddi3+0x50>
  80140f:	89 f0                	mov    %esi,%eax
  801411:	83 c4 2c             	add    $0x2c,%esp
  801414:	5b                   	pop    %ebx
  801415:	5e                   	pop    %esi
  801416:	5f                   	pop    %edi
  801417:	5d                   	pop    %ebp
  801418:	c3                   	ret
  801419:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801420:	0f bd c8             	bsr    %eax,%ecx
  801423:	83 f1 1f             	xor    $0x1f,%ecx
  801426:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801429:	75 45                	jne    801470 <__umoddi3+0xa0>
  80142b:	39 d8                	cmp    %ebx,%eax
  80142d:	0f 82 d5 00 00 00    	jb     801508 <__umoddi3+0x138>
  801433:	39 fe                	cmp    %edi,%esi
  801435:	0f 83 cd 00 00 00    	jae    801508 <__umoddi3+0x138>
  80143b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80143e:	83 c4 2c             	add    $0x2c,%esp
  801441:	5b                   	pop    %ebx
  801442:	5e                   	pop    %esi
  801443:	5f                   	pop    %edi
  801444:	5d                   	pop    %ebp
  801445:	c3                   	ret
  801446:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80144d:	00 
  80144e:	66 90                	xchg   %ax,%ax
  801450:	89 f9                	mov    %edi,%ecx
  801452:	85 ff                	test   %edi,%edi
  801454:	75 0b                	jne    801461 <__umoddi3+0x91>
  801456:	b8 01 00 00 00       	mov    $0x1,%eax
  80145b:	31 d2                	xor    %edx,%edx
  80145d:	f7 f7                	div    %edi
  80145f:	89 c1                	mov    %eax,%ecx
  801461:	89 d8                	mov    %ebx,%eax
  801463:	31 d2                	xor    %edx,%edx
  801465:	f7 f1                	div    %ecx
  801467:	89 f0                	mov    %esi,%eax
  801469:	f7 f1                	div    %ecx
  80146b:	eb 8a                	jmp    8013f7 <__umoddi3+0x27>
  80146d:	8d 76 00             	lea    0x0(%esi),%esi
  801470:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801473:	ba 20 00 00 00       	mov    $0x20,%edx
  801478:	29 ca                	sub    %ecx,%edx
  80147a:	d3 e0                	shl    %cl,%eax
  80147c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80147f:	89 d1                	mov    %edx,%ecx
  801481:	89 f8                	mov    %edi,%eax
  801483:	d3 e8                	shr    %cl,%eax
  801485:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801488:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80148c:	89 c2                	mov    %eax,%edx
  80148e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801491:	d3 e7                	shl    %cl,%edi
  801493:	09 c2                	or     %eax,%edx
  801495:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801498:	89 7d d8             	mov    %edi,-0x28(%ebp)
  80149b:	89 f7                	mov    %esi,%edi
  80149d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8014a0:	89 da                	mov    %ebx,%edx
  8014a2:	89 c1                	mov    %eax,%ecx
  8014a4:	d3 ea                	shr    %cl,%edx
  8014a6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014aa:	d3 e3                	shl    %cl,%ebx
  8014ac:	89 c1                	mov    %eax,%ecx
  8014ae:	d3 ef                	shr    %cl,%edi
  8014b0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014b4:	89 f8                	mov    %edi,%eax
  8014b6:	d3 e6                	shl    %cl,%esi
  8014b8:	09 d8                	or     %ebx,%eax
  8014ba:	f7 75 dc             	divl   -0x24(%ebp)
  8014bd:	89 d3                	mov    %edx,%ebx
  8014bf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8014c2:	89 f7                	mov    %esi,%edi
  8014c4:	f7 65 d8             	mull   -0x28(%ebp)
  8014c7:	89 c6                	mov    %eax,%esi
  8014c9:	89 d1                	mov    %edx,%ecx
  8014cb:	39 d3                	cmp    %edx,%ebx
  8014cd:	72 06                	jb     8014d5 <__umoddi3+0x105>
  8014cf:	75 0e                	jne    8014df <__umoddi3+0x10f>
  8014d1:	39 c7                	cmp    %eax,%edi
  8014d3:	73 0a                	jae    8014df <__umoddi3+0x10f>
  8014d5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  8014d8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  8014db:	89 d1                	mov    %edx,%ecx
  8014dd:	89 c6                	mov    %eax,%esi
  8014df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8014e2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8014e5:	29 f0                	sub    %esi,%eax
  8014e7:	19 cb                	sbb    %ecx,%ebx
  8014e9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  8014ed:	89 da                	mov    %ebx,%edx
  8014ef:	d3 e2                	shl    %cl,%edx
  8014f1:	89 f9                	mov    %edi,%ecx
  8014f3:	d3 e8                	shr    %cl,%eax
  8014f5:	d3 eb                	shr    %cl,%ebx
  8014f7:	09 d0                	or     %edx,%eax
  8014f9:	89 da                	mov    %ebx,%edx
  8014fb:	83 c4 2c             	add    $0x2c,%esp
  8014fe:	5b                   	pop    %ebx
  8014ff:	5e                   	pop    %esi
  801500:	5f                   	pop    %edi
  801501:	5d                   	pop    %ebp
  801502:	c3                   	ret
  801503:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801508:	89 da                	mov    %ebx,%edx
  80150a:	29 fe                	sub    %edi,%esi
  80150c:	19 c2                	sbb    %eax,%edx
  80150e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801511:	e9 25 ff ff ff       	jmp    80143b <__umoddi3+0x6b>
