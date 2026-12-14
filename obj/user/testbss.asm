
obj/user/testbss:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 ab 00 00 00       	call   8000dc <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 14             	sub    $0x14,%esp
  800039:	68 60 0f 80 00       	push   $0x800f60
  80003e:	e8 d0 01 00 00       	call   800213 <cprintf>
  800043:	83 c4 10             	add    $0x10,%esp
  800046:	b8 00 00 00 00       	mov    $0x0,%eax
  80004b:	83 3c 85 20 20 80 00 	cmpl   $0x0,0x802020(,%eax,4)
  800052:	00 
  800053:	75 63                	jne    8000b8 <umain+0x85>
  800055:	83 c0 01             	add    $0x1,%eax
  800058:	3d 00 00 10 00       	cmp    $0x100000,%eax
  80005d:	75 ec                	jne    80004b <umain+0x18>
  80005f:	b8 00 00 00 00       	mov    $0x0,%eax
  800064:	89 04 85 20 20 80 00 	mov    %eax,0x802020(,%eax,4)
  80006b:	83 c0 01             	add    $0x1,%eax
  80006e:	3d 00 00 10 00       	cmp    $0x100000,%eax
  800073:	75 ef                	jne    800064 <umain+0x31>
  800075:	b8 00 00 00 00       	mov    $0x0,%eax
  80007a:	39 04 85 20 20 80 00 	cmp    %eax,0x802020(,%eax,4)
  800081:	75 47                	jne    8000ca <umain+0x97>
  800083:	83 c0 01             	add    $0x1,%eax
  800086:	3d 00 00 10 00       	cmp    $0x100000,%eax
  80008b:	75 ed                	jne    80007a <umain+0x47>
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 a8 0f 80 00       	push   $0x800fa8
  800095:	e8 79 01 00 00       	call   800213 <cprintf>
  80009a:	c7 05 20 30 c0 00 00 	movl   $0x0,0xc03020
  8000a1:	00 00 00 
  8000a4:	83 c4 0c             	add    $0xc,%esp
  8000a7:	68 2b 10 80 00       	push   $0x80102b
  8000ac:	6a 1a                	push   $0x1a
  8000ae:	68 1c 10 80 00       	push   $0x80101c
  8000b3:	e8 80 00 00 00       	call   800138 <_panic>
  8000b8:	50                   	push   %eax
  8000b9:	68 ff 0f 80 00       	push   $0x800fff
  8000be:	6a 11                	push   $0x11
  8000c0:	68 1c 10 80 00       	push   $0x80101c
  8000c5:	e8 6e 00 00 00       	call   800138 <_panic>
  8000ca:	50                   	push   %eax
  8000cb:	68 80 0f 80 00       	push   $0x800f80
  8000d0:	6a 16                	push   $0x16
  8000d2:	68 1c 10 80 00       	push   $0x80101c
  8000d7:	e8 5c 00 00 00       	call   800138 <_panic>

008000dc <libmain>:
  8000dc:	55                   	push   %ebp
  8000dd:	89 e5                	mov    %esp,%ebp
  8000df:	56                   	push   %esi
  8000e0:	53                   	push   %ebx
  8000e1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000e4:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000e7:	e8 55 0a 00 00       	call   800b41 <sys_getenvid>
  8000ec:	85 c0                	test   %eax,%eax
  8000ee:	78 12                	js     800102 <libmain+0x26>
  8000f0:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000f5:	c1 e0 07             	shl    $0x7,%eax
  8000f8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000fd:	a3 20 20 c0 00       	mov    %eax,0xc02020
  800102:	85 db                	test   %ebx,%ebx
  800104:	7e 07                	jle    80010d <libmain+0x31>
  800106:	8b 06                	mov    (%esi),%eax
  800108:	a3 00 20 80 00       	mov    %eax,0x802000
  80010d:	83 ec 08             	sub    $0x8,%esp
  800110:	56                   	push   %esi
  800111:	53                   	push   %ebx
  800112:	e8 1c ff ff ff       	call   800033 <umain>
  800117:	e8 0a 00 00 00       	call   800126 <exit>
  80011c:	83 c4 10             	add    $0x10,%esp
  80011f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800122:	5b                   	pop    %ebx
  800123:	5e                   	pop    %esi
  800124:	5d                   	pop    %ebp
  800125:	c3                   	ret

00800126 <exit>:
  800126:	55                   	push   %ebp
  800127:	89 e5                	mov    %esp,%ebp
  800129:	83 ec 14             	sub    $0x14,%esp
  80012c:	6a 00                	push   $0x0
  80012e:	e8 ec 09 00 00       	call   800b1f <sys_env_destroy>
  800133:	83 c4 10             	add    $0x10,%esp
  800136:	c9                   	leave
  800137:	c3                   	ret

00800138 <_panic>:
  800138:	55                   	push   %ebp
  800139:	89 e5                	mov    %esp,%ebp
  80013b:	56                   	push   %esi
  80013c:	53                   	push   %ebx
  80013d:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800140:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800146:	e8 f6 09 00 00       	call   800b41 <sys_getenvid>
  80014b:	83 ec 0c             	sub    $0xc,%esp
  80014e:	ff 75 0c             	push   0xc(%ebp)
  800151:	ff 75 08             	push   0x8(%ebp)
  800154:	56                   	push   %esi
  800155:	50                   	push   %eax
  800156:	68 dc 0f 80 00       	push   $0x800fdc
  80015b:	e8 b3 00 00 00       	call   800213 <cprintf>
  800160:	83 c4 18             	add    $0x18,%esp
  800163:	53                   	push   %ebx
  800164:	ff 75 10             	push   0x10(%ebp)
  800167:	e8 56 00 00 00       	call   8001c2 <vcprintf>
  80016c:	c7 04 24 1a 10 80 00 	movl   $0x80101a,(%esp)
  800173:	e8 9b 00 00 00       	call   800213 <cprintf>
  800178:	83 c4 10             	add    $0x10,%esp
  80017b:	cc                   	int3
  80017c:	eb fd                	jmp    80017b <_panic+0x43>

0080017e <putch>:
  80017e:	55                   	push   %ebp
  80017f:	89 e5                	mov    %esp,%ebp
  800181:	53                   	push   %ebx
  800182:	83 ec 04             	sub    $0x4,%esp
  800185:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800188:	8b 13                	mov    (%ebx),%edx
  80018a:	8d 42 01             	lea    0x1(%edx),%eax
  80018d:	89 03                	mov    %eax,(%ebx)
  80018f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800192:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800196:	3d ff 00 00 00       	cmp    $0xff,%eax
  80019b:	74 09                	je     8001a6 <putch+0x28>
  80019d:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8001a1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8001a4:	c9                   	leave
  8001a5:	c3                   	ret
  8001a6:	83 ec 08             	sub    $0x8,%esp
  8001a9:	68 ff 00 00 00       	push   $0xff
  8001ae:	8d 43 08             	lea    0x8(%ebx),%eax
  8001b1:	50                   	push   %eax
  8001b2:	e8 1e 09 00 00       	call   800ad5 <sys_cputs>
  8001b7:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8001bd:	83 c4 10             	add    $0x10,%esp
  8001c0:	eb db                	jmp    80019d <putch+0x1f>

008001c2 <vcprintf>:
  8001c2:	55                   	push   %ebp
  8001c3:	89 e5                	mov    %esp,%ebp
  8001c5:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001cb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001d2:	00 00 00 
  8001d5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001dc:	00 00 00 
  8001df:	ff 75 0c             	push   0xc(%ebp)
  8001e2:	ff 75 08             	push   0x8(%ebp)
  8001e5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001eb:	50                   	push   %eax
  8001ec:	68 7e 01 80 00       	push   $0x80017e
  8001f1:	e8 74 01 00 00       	call   80036a <vprintfmt>
  8001f6:	83 c4 08             	add    $0x8,%esp
  8001f9:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001ff:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800205:	50                   	push   %eax
  800206:	e8 ca 08 00 00       	call   800ad5 <sys_cputs>
  80020b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800211:	c9                   	leave
  800212:	c3                   	ret

00800213 <cprintf>:
  800213:	55                   	push   %ebp
  800214:	89 e5                	mov    %esp,%ebp
  800216:	83 ec 10             	sub    $0x10,%esp
  800219:	8d 45 0c             	lea    0xc(%ebp),%eax
  80021c:	50                   	push   %eax
  80021d:	ff 75 08             	push   0x8(%ebp)
  800220:	e8 9d ff ff ff       	call   8001c2 <vcprintf>
  800225:	c9                   	leave
  800226:	c3                   	ret

00800227 <printnum>:
  800227:	55                   	push   %ebp
  800228:	89 e5                	mov    %esp,%ebp
  80022a:	57                   	push   %edi
  80022b:	56                   	push   %esi
  80022c:	53                   	push   %ebx
  80022d:	83 ec 1c             	sub    $0x1c,%esp
  800230:	89 c7                	mov    %eax,%edi
  800232:	89 d6                	mov    %edx,%esi
  800234:	8b 45 08             	mov    0x8(%ebp),%eax
  800237:	8b 55 0c             	mov    0xc(%ebp),%edx
  80023a:	89 d1                	mov    %edx,%ecx
  80023c:	89 c2                	mov    %eax,%edx
  80023e:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800241:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800244:	8b 45 10             	mov    0x10(%ebp),%eax
  800247:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80024a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80024d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800254:	39 c2                	cmp    %eax,%edx
  800256:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800259:	72 3e                	jb     800299 <printnum+0x72>
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	ff 75 18             	push   0x18(%ebp)
  800261:	83 eb 01             	sub    $0x1,%ebx
  800264:	53                   	push   %ebx
  800265:	50                   	push   %eax
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	ff 75 e4             	push   -0x1c(%ebp)
  80026c:	ff 75 e0             	push   -0x20(%ebp)
  80026f:	ff 75 dc             	push   -0x24(%ebp)
  800272:	ff 75 d8             	push   -0x28(%ebp)
  800275:	e8 56 0a 00 00       	call   800cd0 <__udivdi3>
  80027a:	83 c4 18             	add    $0x18,%esp
  80027d:	52                   	push   %edx
  80027e:	50                   	push   %eax
  80027f:	89 f2                	mov    %esi,%edx
  800281:	89 f8                	mov    %edi,%eax
  800283:	e8 9f ff ff ff       	call   800227 <printnum>
  800288:	83 c4 20             	add    $0x20,%esp
  80028b:	eb 13                	jmp    8002a0 <printnum+0x79>
  80028d:	83 ec 08             	sub    $0x8,%esp
  800290:	56                   	push   %esi
  800291:	ff 75 18             	push   0x18(%ebp)
  800294:	ff d7                	call   *%edi
  800296:	83 c4 10             	add    $0x10,%esp
  800299:	83 eb 01             	sub    $0x1,%ebx
  80029c:	85 db                	test   %ebx,%ebx
  80029e:	7f ed                	jg     80028d <printnum+0x66>
  8002a0:	83 ec 08             	sub    $0x8,%esp
  8002a3:	56                   	push   %esi
  8002a4:	83 ec 04             	sub    $0x4,%esp
  8002a7:	ff 75 e4             	push   -0x1c(%ebp)
  8002aa:	ff 75 e0             	push   -0x20(%ebp)
  8002ad:	ff 75 dc             	push   -0x24(%ebp)
  8002b0:	ff 75 d8             	push   -0x28(%ebp)
  8002b3:	e8 48 0b 00 00       	call   800e00 <__umoddi3>
  8002b8:	83 c4 14             	add    $0x14,%esp
  8002bb:	0f be 80 4c 10 80 00 	movsbl 0x80104c(%eax),%eax
  8002c2:	50                   	push   %eax
  8002c3:	ff d7                	call   *%edi
  8002c5:	83 c4 10             	add    $0x10,%esp
  8002c8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002cb:	5b                   	pop    %ebx
  8002cc:	5e                   	pop    %esi
  8002cd:	5f                   	pop    %edi
  8002ce:	5d                   	pop    %ebp
  8002cf:	c3                   	ret

008002d0 <getuint>:
  8002d0:	83 fa 01             	cmp    $0x1,%edx
  8002d3:	7f 13                	jg     8002e8 <getuint+0x18>
  8002d5:	85 d2                	test   %edx,%edx
  8002d7:	74 1c                	je     8002f5 <getuint+0x25>
  8002d9:	8b 10                	mov    (%eax),%edx
  8002db:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002de:	89 08                	mov    %ecx,(%eax)
  8002e0:	8b 02                	mov    (%edx),%eax
  8002e2:	ba 00 00 00 00       	mov    $0x0,%edx
  8002e7:	c3                   	ret
  8002e8:	8b 10                	mov    (%eax),%edx
  8002ea:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002ed:	89 08                	mov    %ecx,(%eax)
  8002ef:	8b 02                	mov    (%edx),%eax
  8002f1:	8b 52 04             	mov    0x4(%edx),%edx
  8002f4:	c3                   	ret
  8002f5:	8b 10                	mov    (%eax),%edx
  8002f7:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002fa:	89 08                	mov    %ecx,(%eax)
  8002fc:	8b 02                	mov    (%edx),%eax
  8002fe:	ba 00 00 00 00       	mov    $0x0,%edx
  800303:	c3                   	ret

00800304 <getint>:
  800304:	83 fa 01             	cmp    $0x1,%edx
  800307:	7f 0f                	jg     800318 <getint+0x14>
  800309:	85 d2                	test   %edx,%edx
  80030b:	74 18                	je     800325 <getint+0x21>
  80030d:	8b 10                	mov    (%eax),%edx
  80030f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800312:	89 08                	mov    %ecx,(%eax)
  800314:	8b 02                	mov    (%edx),%eax
  800316:	99                   	cltd
  800317:	c3                   	ret
  800318:	8b 10                	mov    (%eax),%edx
  80031a:	8d 4a 08             	lea    0x8(%edx),%ecx
  80031d:	89 08                	mov    %ecx,(%eax)
  80031f:	8b 02                	mov    (%edx),%eax
  800321:	8b 52 04             	mov    0x4(%edx),%edx
  800324:	c3                   	ret
  800325:	8b 10                	mov    (%eax),%edx
  800327:	8d 4a 04             	lea    0x4(%edx),%ecx
  80032a:	89 08                	mov    %ecx,(%eax)
  80032c:	8b 02                	mov    (%edx),%eax
  80032e:	99                   	cltd
  80032f:	c3                   	ret

00800330 <sprintputch>:
  800330:	55                   	push   %ebp
  800331:	89 e5                	mov    %esp,%ebp
  800333:	8b 45 0c             	mov    0xc(%ebp),%eax
  800336:	83 40 08 01          	addl   $0x1,0x8(%eax)
  80033a:	8b 10                	mov    (%eax),%edx
  80033c:	3b 50 04             	cmp    0x4(%eax),%edx
  80033f:	73 0a                	jae    80034b <sprintputch+0x1b>
  800341:	8d 4a 01             	lea    0x1(%edx),%ecx
  800344:	89 08                	mov    %ecx,(%eax)
  800346:	8b 45 08             	mov    0x8(%ebp),%eax
  800349:	88 02                	mov    %al,(%edx)
  80034b:	5d                   	pop    %ebp
  80034c:	c3                   	ret

0080034d <printfmt>:
  80034d:	55                   	push   %ebp
  80034e:	89 e5                	mov    %esp,%ebp
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	8d 45 14             	lea    0x14(%ebp),%eax
  800356:	50                   	push   %eax
  800357:	ff 75 10             	push   0x10(%ebp)
  80035a:	ff 75 0c             	push   0xc(%ebp)
  80035d:	ff 75 08             	push   0x8(%ebp)
  800360:	e8 05 00 00 00       	call   80036a <vprintfmt>
  800365:	83 c4 10             	add    $0x10,%esp
  800368:	c9                   	leave
  800369:	c3                   	ret

0080036a <vprintfmt>:
  80036a:	55                   	push   %ebp
  80036b:	89 e5                	mov    %esp,%ebp
  80036d:	57                   	push   %edi
  80036e:	56                   	push   %esi
  80036f:	53                   	push   %ebx
  800370:	83 ec 2c             	sub    $0x2c,%esp
  800373:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800376:	8b 75 0c             	mov    0xc(%ebp),%esi
  800379:	8b 7d 10             	mov    0x10(%ebp),%edi
  80037c:	eb 0a                	jmp    800388 <vprintfmt+0x1e>
  80037e:	83 ec 08             	sub    $0x8,%esp
  800381:	56                   	push   %esi
  800382:	50                   	push   %eax
  800383:	ff d3                	call   *%ebx
  800385:	83 c4 10             	add    $0x10,%esp
  800388:	83 c7 01             	add    $0x1,%edi
  80038b:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80038f:	83 f8 25             	cmp    $0x25,%eax
  800392:	74 0c                	je     8003a0 <vprintfmt+0x36>
  800394:	85 c0                	test   %eax,%eax
  800396:	75 e6                	jne    80037e <vprintfmt+0x14>
  800398:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80039b:	5b                   	pop    %ebx
  80039c:	5e                   	pop    %esi
  80039d:	5f                   	pop    %edi
  80039e:	5d                   	pop    %ebp
  80039f:	c3                   	ret
  8003a0:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8003a4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8003ab:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003b2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8003b9:	b9 00 00 00 00       	mov    $0x0,%ecx
  8003be:	8d 47 01             	lea    0x1(%edi),%eax
  8003c1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8003c4:	0f b6 17             	movzbl (%edi),%edx
  8003c7:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003ca:	3c 55                	cmp    $0x55,%al
  8003cc:	0f 87 c3 02 00 00    	ja     800695 <vprintfmt+0x32b>
  8003d2:	0f b6 c0             	movzbl %al,%eax
  8003d5:	ff 24 85 40 11 80 00 	jmp    *0x801140(,%eax,4)
  8003dc:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003df:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003e3:	eb d9                	jmp    8003be <vprintfmt+0x54>
  8003e5:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003e8:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003ec:	eb d0                	jmp    8003be <vprintfmt+0x54>
  8003ee:	0f b6 d2             	movzbl %dl,%edx
  8003f1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8003f9:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003fc:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003ff:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800403:	0f be 17             	movsbl (%edi),%edx
  800406:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800409:	83 f9 09             	cmp    $0x9,%ecx
  80040c:	77 52                	ja     800460 <vprintfmt+0xf6>
  80040e:	83 c7 01             	add    $0x1,%edi
  800411:	eb e9                	jmp    8003fc <vprintfmt+0x92>
  800413:	8b 45 14             	mov    0x14(%ebp),%eax
  800416:	8d 50 04             	lea    0x4(%eax),%edx
  800419:	89 55 14             	mov    %edx,0x14(%ebp)
  80041c:	8b 00                	mov    (%eax),%eax
  80041e:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800421:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800424:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800428:	79 94                	jns    8003be <vprintfmt+0x54>
  80042a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80042d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800430:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800437:	eb 85                	jmp    8003be <vprintfmt+0x54>
  800439:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80043c:	85 d2                	test   %edx,%edx
  80043e:	b8 00 00 00 00       	mov    $0x0,%eax
  800443:	0f 49 c2             	cmovns %edx,%eax
  800446:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800449:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80044c:	e9 6d ff ff ff       	jmp    8003be <vprintfmt+0x54>
  800451:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800454:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80045b:	e9 5e ff ff ff       	jmp    8003be <vprintfmt+0x54>
  800460:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800463:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800466:	eb bc                	jmp    800424 <vprintfmt+0xba>
  800468:	83 c1 01             	add    $0x1,%ecx
  80046b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80046e:	e9 4b ff ff ff       	jmp    8003be <vprintfmt+0x54>
  800473:	8b 45 14             	mov    0x14(%ebp),%eax
  800476:	8d 50 04             	lea    0x4(%eax),%edx
  800479:	89 55 14             	mov    %edx,0x14(%ebp)
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	56                   	push   %esi
  800480:	ff 30                	push   (%eax)
  800482:	ff d3                	call   *%ebx
  800484:	83 c4 10             	add    $0x10,%esp
  800487:	e9 a0 01 00 00       	jmp    80062c <vprintfmt+0x2c2>
  80048c:	8b 45 14             	mov    0x14(%ebp),%eax
  80048f:	8d 50 04             	lea    0x4(%eax),%edx
  800492:	89 55 14             	mov    %edx,0x14(%ebp)
  800495:	8b 10                	mov    (%eax),%edx
  800497:	89 d0                	mov    %edx,%eax
  800499:	f7 d8                	neg    %eax
  80049b:	0f 48 c2             	cmovs  %edx,%eax
  80049e:	83 f8 08             	cmp    $0x8,%eax
  8004a1:	7f 20                	jg     8004c3 <vprintfmt+0x159>
  8004a3:	8b 14 85 a0 12 80 00 	mov    0x8012a0(,%eax,4),%edx
  8004aa:	85 d2                	test   %edx,%edx
  8004ac:	74 15                	je     8004c3 <vprintfmt+0x159>
  8004ae:	52                   	push   %edx
  8004af:	68 6d 10 80 00       	push   $0x80106d
  8004b4:	56                   	push   %esi
  8004b5:	53                   	push   %ebx
  8004b6:	e8 92 fe ff ff       	call   80034d <printfmt>
  8004bb:	83 c4 10             	add    $0x10,%esp
  8004be:	e9 69 01 00 00       	jmp    80062c <vprintfmt+0x2c2>
  8004c3:	50                   	push   %eax
  8004c4:	68 64 10 80 00       	push   $0x801064
  8004c9:	56                   	push   %esi
  8004ca:	53                   	push   %ebx
  8004cb:	e8 7d fe ff ff       	call   80034d <printfmt>
  8004d0:	83 c4 10             	add    $0x10,%esp
  8004d3:	e9 54 01 00 00       	jmp    80062c <vprintfmt+0x2c2>
  8004d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8004db:	8d 50 04             	lea    0x4(%eax),%edx
  8004de:	89 55 14             	mov    %edx,0x14(%ebp)
  8004e1:	8b 08                	mov    (%eax),%ecx
  8004e3:	85 c9                	test   %ecx,%ecx
  8004e5:	b8 5d 10 80 00       	mov    $0x80105d,%eax
  8004ea:	0f 45 c1             	cmovne %ecx,%eax
  8004ed:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004f0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004f4:	7e 06                	jle    8004fc <vprintfmt+0x192>
  8004f6:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004fa:	75 0b                	jne    800507 <vprintfmt+0x19d>
  8004fc:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004ff:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800502:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800505:	eb 5c                	jmp    800563 <vprintfmt+0x1f9>
  800507:	83 ec 08             	sub    $0x8,%esp
  80050a:	ff 75 d0             	push   -0x30(%ebp)
  80050d:	ff 75 cc             	push   -0x34(%ebp)
  800510:	e8 20 02 00 00       	call   800735 <strnlen>
  800515:	89 c2                	mov    %eax,%edx
  800517:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80051a:	29 d0                	sub    %edx,%eax
  80051c:	83 c4 10             	add    $0x10,%esp
  80051f:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800523:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800526:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800529:	89 c3                	mov    %eax,%ebx
  80052b:	eb 0e                	jmp    80053b <vprintfmt+0x1d1>
  80052d:	83 ec 08             	sub    $0x8,%esp
  800530:	56                   	push   %esi
  800531:	57                   	push   %edi
  800532:	ff 55 08             	call   *0x8(%ebp)
  800535:	83 eb 01             	sub    $0x1,%ebx
  800538:	83 c4 10             	add    $0x10,%esp
  80053b:	85 db                	test   %ebx,%ebx
  80053d:	7f ee                	jg     80052d <vprintfmt+0x1c3>
  80053f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800542:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800545:	85 c0                	test   %eax,%eax
  800547:	ba 00 00 00 00       	mov    $0x0,%edx
  80054c:	0f 49 d0             	cmovns %eax,%edx
  80054f:	29 d0                	sub    %edx,%eax
  800551:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800554:	eb a6                	jmp    8004fc <vprintfmt+0x192>
  800556:	83 ec 08             	sub    $0x8,%esp
  800559:	56                   	push   %esi
  80055a:	52                   	push   %edx
  80055b:	ff 55 08             	call   *0x8(%ebp)
  80055e:	83 c4 10             	add    $0x10,%esp
  800561:	89 d9                	mov    %ebx,%ecx
  800563:	8d 59 01             	lea    0x1(%ecx),%ebx
  800566:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80056a:	0f be d0             	movsbl %al,%edx
  80056d:	85 d2                	test   %edx,%edx
  80056f:	74 28                	je     800599 <vprintfmt+0x22f>
  800571:	85 ff                	test   %edi,%edi
  800573:	78 05                	js     80057a <vprintfmt+0x210>
  800575:	83 ef 01             	sub    $0x1,%edi
  800578:	78 2e                	js     8005a8 <vprintfmt+0x23e>
  80057a:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80057e:	74 d6                	je     800556 <vprintfmt+0x1ec>
  800580:	0f be c0             	movsbl %al,%eax
  800583:	83 e8 20             	sub    $0x20,%eax
  800586:	83 f8 5e             	cmp    $0x5e,%eax
  800589:	76 cb                	jbe    800556 <vprintfmt+0x1ec>
  80058b:	83 ec 08             	sub    $0x8,%esp
  80058e:	56                   	push   %esi
  80058f:	6a 3f                	push   $0x3f
  800591:	ff 55 08             	call   *0x8(%ebp)
  800594:	83 c4 10             	add    $0x10,%esp
  800597:	eb c8                	jmp    800561 <vprintfmt+0x1f7>
  800599:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80059c:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80059f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005a2:	01 c7                	add    %eax,%edi
  8005a4:	29 cf                	sub    %ecx,%edi
  8005a6:	eb 13                	jmp    8005bb <vprintfmt+0x251>
  8005a8:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005ab:	eb ef                	jmp    80059c <vprintfmt+0x232>
  8005ad:	83 ec 08             	sub    $0x8,%esp
  8005b0:	56                   	push   %esi
  8005b1:	6a 20                	push   $0x20
  8005b3:	ff d3                	call   *%ebx
  8005b5:	83 ef 01             	sub    $0x1,%edi
  8005b8:	83 c4 10             	add    $0x10,%esp
  8005bb:	85 ff                	test   %edi,%edi
  8005bd:	7f ee                	jg     8005ad <vprintfmt+0x243>
  8005bf:	eb 6b                	jmp    80062c <vprintfmt+0x2c2>
  8005c1:	89 ca                	mov    %ecx,%edx
  8005c3:	8d 45 14             	lea    0x14(%ebp),%eax
  8005c6:	e8 39 fd ff ff       	call   800304 <getint>
  8005cb:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005ce:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005d1:	85 d2                	test   %edx,%edx
  8005d3:	78 0b                	js     8005e0 <vprintfmt+0x276>
  8005d5:	89 d1                	mov    %edx,%ecx
  8005d7:	89 c2                	mov    %eax,%edx
  8005d9:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005de:	eb 32                	jmp    800612 <vprintfmt+0x2a8>
  8005e0:	83 ec 08             	sub    $0x8,%esp
  8005e3:	56                   	push   %esi
  8005e4:	6a 2d                	push   $0x2d
  8005e6:	ff d3                	call   *%ebx
  8005e8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005eb:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005ee:	f7 da                	neg    %edx
  8005f0:	83 d1 00             	adc    $0x0,%ecx
  8005f3:	f7 d9                	neg    %ecx
  8005f5:	83 c4 10             	add    $0x10,%esp
  8005f8:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005fd:	eb 13                	jmp    800612 <vprintfmt+0x2a8>
  8005ff:	89 ca                	mov    %ecx,%edx
  800601:	8d 45 14             	lea    0x14(%ebp),%eax
  800604:	e8 c7 fc ff ff       	call   8002d0 <getuint>
  800609:	89 d1                	mov    %edx,%ecx
  80060b:	89 c2                	mov    %eax,%edx
  80060d:	bf 0a 00 00 00       	mov    $0xa,%edi
  800612:	83 ec 0c             	sub    $0xc,%esp
  800615:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800619:	50                   	push   %eax
  80061a:	ff 75 e0             	push   -0x20(%ebp)
  80061d:	57                   	push   %edi
  80061e:	51                   	push   %ecx
  80061f:	52                   	push   %edx
  800620:	89 f2                	mov    %esi,%edx
  800622:	89 d8                	mov    %ebx,%eax
  800624:	e8 fe fb ff ff       	call   800227 <printnum>
  800629:	83 c4 20             	add    $0x20,%esp
  80062c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80062f:	e9 54 fd ff ff       	jmp    800388 <vprintfmt+0x1e>
  800634:	89 ca                	mov    %ecx,%edx
  800636:	8d 45 14             	lea    0x14(%ebp),%eax
  800639:	e8 92 fc ff ff       	call   8002d0 <getuint>
  80063e:	89 d1                	mov    %edx,%ecx
  800640:	89 c2                	mov    %eax,%edx
  800642:	bf 08 00 00 00       	mov    $0x8,%edi
  800647:	eb c9                	jmp    800612 <vprintfmt+0x2a8>
  800649:	83 ec 08             	sub    $0x8,%esp
  80064c:	56                   	push   %esi
  80064d:	6a 30                	push   $0x30
  80064f:	ff d3                	call   *%ebx
  800651:	83 c4 08             	add    $0x8,%esp
  800654:	56                   	push   %esi
  800655:	6a 78                	push   $0x78
  800657:	ff d3                	call   *%ebx
  800659:	8b 45 14             	mov    0x14(%ebp),%eax
  80065c:	8d 50 04             	lea    0x4(%eax),%edx
  80065f:	89 55 14             	mov    %edx,0x14(%ebp)
  800662:	8b 10                	mov    (%eax),%edx
  800664:	b9 00 00 00 00       	mov    $0x0,%ecx
  800669:	83 c4 10             	add    $0x10,%esp
  80066c:	bf 10 00 00 00       	mov    $0x10,%edi
  800671:	eb 9f                	jmp    800612 <vprintfmt+0x2a8>
  800673:	89 ca                	mov    %ecx,%edx
  800675:	8d 45 14             	lea    0x14(%ebp),%eax
  800678:	e8 53 fc ff ff       	call   8002d0 <getuint>
  80067d:	89 d1                	mov    %edx,%ecx
  80067f:	89 c2                	mov    %eax,%edx
  800681:	bf 10 00 00 00       	mov    $0x10,%edi
  800686:	eb 8a                	jmp    800612 <vprintfmt+0x2a8>
  800688:	83 ec 08             	sub    $0x8,%esp
  80068b:	56                   	push   %esi
  80068c:	6a 25                	push   $0x25
  80068e:	ff d3                	call   *%ebx
  800690:	83 c4 10             	add    $0x10,%esp
  800693:	eb 97                	jmp    80062c <vprintfmt+0x2c2>
  800695:	83 ec 08             	sub    $0x8,%esp
  800698:	56                   	push   %esi
  800699:	6a 25                	push   $0x25
  80069b:	ff d3                	call   *%ebx
  80069d:	83 c4 10             	add    $0x10,%esp
  8006a0:	89 f8                	mov    %edi,%eax
  8006a2:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8006a6:	74 05                	je     8006ad <vprintfmt+0x343>
  8006a8:	83 e8 01             	sub    $0x1,%eax
  8006ab:	eb f5                	jmp    8006a2 <vprintfmt+0x338>
  8006ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006b0:	e9 77 ff ff ff       	jmp    80062c <vprintfmt+0x2c2>

008006b5 <vsnprintf>:
  8006b5:	55                   	push   %ebp
  8006b6:	89 e5                	mov    %esp,%ebp
  8006b8:	83 ec 18             	sub    $0x18,%esp
  8006bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8006c4:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006c8:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006d2:	85 c0                	test   %eax,%eax
  8006d4:	74 26                	je     8006fc <vsnprintf+0x47>
  8006d6:	85 d2                	test   %edx,%edx
  8006d8:	7e 22                	jle    8006fc <vsnprintf+0x47>
  8006da:	ff 75 14             	push   0x14(%ebp)
  8006dd:	ff 75 10             	push   0x10(%ebp)
  8006e0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006e3:	50                   	push   %eax
  8006e4:	68 30 03 80 00       	push   $0x800330
  8006e9:	e8 7c fc ff ff       	call   80036a <vprintfmt>
  8006ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f1:	c6 00 00             	movb   $0x0,(%eax)
  8006f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	c9                   	leave
  8006fb:	c3                   	ret
  8006fc:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800701:	eb f7                	jmp    8006fa <vsnprintf+0x45>

00800703 <snprintf>:
  800703:	55                   	push   %ebp
  800704:	89 e5                	mov    %esp,%ebp
  800706:	83 ec 08             	sub    $0x8,%esp
  800709:	8d 45 14             	lea    0x14(%ebp),%eax
  80070c:	50                   	push   %eax
  80070d:	ff 75 10             	push   0x10(%ebp)
  800710:	ff 75 0c             	push   0xc(%ebp)
  800713:	ff 75 08             	push   0x8(%ebp)
  800716:	e8 9a ff ff ff       	call   8006b5 <vsnprintf>
  80071b:	c9                   	leave
  80071c:	c3                   	ret

0080071d <strlen>:
  80071d:	55                   	push   %ebp
  80071e:	89 e5                	mov    %esp,%ebp
  800720:	8b 55 08             	mov    0x8(%ebp),%edx
  800723:	b8 00 00 00 00       	mov    $0x0,%eax
  800728:	eb 03                	jmp    80072d <strlen+0x10>
  80072a:	83 c0 01             	add    $0x1,%eax
  80072d:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800731:	75 f7                	jne    80072a <strlen+0xd>
  800733:	5d                   	pop    %ebp
  800734:	c3                   	ret

00800735 <strnlen>:
  800735:	55                   	push   %ebp
  800736:	89 e5                	mov    %esp,%ebp
  800738:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80073b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80073e:	b8 00 00 00 00       	mov    $0x0,%eax
  800743:	eb 03                	jmp    800748 <strnlen+0x13>
  800745:	83 c0 01             	add    $0x1,%eax
  800748:	39 d0                	cmp    %edx,%eax
  80074a:	74 08                	je     800754 <strnlen+0x1f>
  80074c:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800750:	75 f3                	jne    800745 <strnlen+0x10>
  800752:	89 c2                	mov    %eax,%edx
  800754:	89 d0                	mov    %edx,%eax
  800756:	5d                   	pop    %ebp
  800757:	c3                   	ret

00800758 <strcpy>:
  800758:	55                   	push   %ebp
  800759:	89 e5                	mov    %esp,%ebp
  80075b:	53                   	push   %ebx
  80075c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80075f:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800762:	b8 00 00 00 00       	mov    $0x0,%eax
  800767:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80076b:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80076e:	83 c0 01             	add    $0x1,%eax
  800771:	84 d2                	test   %dl,%dl
  800773:	75 f2                	jne    800767 <strcpy+0xf>
  800775:	89 c8                	mov    %ecx,%eax
  800777:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077a:	c9                   	leave
  80077b:	c3                   	ret

0080077c <strcat>:
  80077c:	55                   	push   %ebp
  80077d:	89 e5                	mov    %esp,%ebp
  80077f:	53                   	push   %ebx
  800780:	83 ec 10             	sub    $0x10,%esp
  800783:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800786:	53                   	push   %ebx
  800787:	e8 91 ff ff ff       	call   80071d <strlen>
  80078c:	83 c4 08             	add    $0x8,%esp
  80078f:	ff 75 0c             	push   0xc(%ebp)
  800792:	01 d8                	add    %ebx,%eax
  800794:	50                   	push   %eax
  800795:	e8 be ff ff ff       	call   800758 <strcpy>
  80079a:	89 d8                	mov    %ebx,%eax
  80079c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80079f:	c9                   	leave
  8007a0:	c3                   	ret

008007a1 <strncpy>:
  8007a1:	55                   	push   %ebp
  8007a2:	89 e5                	mov    %esp,%ebp
  8007a4:	56                   	push   %esi
  8007a5:	53                   	push   %ebx
  8007a6:	8b 75 08             	mov    0x8(%ebp),%esi
  8007a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007ac:	89 f3                	mov    %esi,%ebx
  8007ae:	03 5d 10             	add    0x10(%ebp),%ebx
  8007b1:	89 f0                	mov    %esi,%eax
  8007b3:	eb 0f                	jmp    8007c4 <strncpy+0x23>
  8007b5:	83 c0 01             	add    $0x1,%eax
  8007b8:	0f b6 0a             	movzbl (%edx),%ecx
  8007bb:	88 48 ff             	mov    %cl,-0x1(%eax)
  8007be:	80 f9 01             	cmp    $0x1,%cl
  8007c1:	83 da ff             	sbb    $0xffffffff,%edx
  8007c4:	39 d8                	cmp    %ebx,%eax
  8007c6:	75 ed                	jne    8007b5 <strncpy+0x14>
  8007c8:	89 f0                	mov    %esi,%eax
  8007ca:	5b                   	pop    %ebx
  8007cb:	5e                   	pop    %esi
  8007cc:	5d                   	pop    %ebp
  8007cd:	c3                   	ret

008007ce <strlcpy>:
  8007ce:	55                   	push   %ebp
  8007cf:	89 e5                	mov    %esp,%ebp
  8007d1:	56                   	push   %esi
  8007d2:	53                   	push   %ebx
  8007d3:	8b 75 08             	mov    0x8(%ebp),%esi
  8007d6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007d9:	8b 55 10             	mov    0x10(%ebp),%edx
  8007dc:	89 f0                	mov    %esi,%eax
  8007de:	85 d2                	test   %edx,%edx
  8007e0:	74 21                	je     800803 <strlcpy+0x35>
  8007e2:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007e6:	89 f2                	mov    %esi,%edx
  8007e8:	eb 09                	jmp    8007f3 <strlcpy+0x25>
  8007ea:	83 c1 01             	add    $0x1,%ecx
  8007ed:	83 c2 01             	add    $0x1,%edx
  8007f0:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007f3:	39 c2                	cmp    %eax,%edx
  8007f5:	74 09                	je     800800 <strlcpy+0x32>
  8007f7:	0f b6 19             	movzbl (%ecx),%ebx
  8007fa:	84 db                	test   %bl,%bl
  8007fc:	75 ec                	jne    8007ea <strlcpy+0x1c>
  8007fe:	89 d0                	mov    %edx,%eax
  800800:	c6 00 00             	movb   $0x0,(%eax)
  800803:	29 f0                	sub    %esi,%eax
  800805:	5b                   	pop    %ebx
  800806:	5e                   	pop    %esi
  800807:	5d                   	pop    %ebp
  800808:	c3                   	ret

00800809 <strcmp>:
  800809:	55                   	push   %ebp
  80080a:	89 e5                	mov    %esp,%ebp
  80080c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80080f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800812:	eb 06                	jmp    80081a <strcmp+0x11>
  800814:	83 c1 01             	add    $0x1,%ecx
  800817:	83 c2 01             	add    $0x1,%edx
  80081a:	0f b6 01             	movzbl (%ecx),%eax
  80081d:	84 c0                	test   %al,%al
  80081f:	74 04                	je     800825 <strcmp+0x1c>
  800821:	3a 02                	cmp    (%edx),%al
  800823:	74 ef                	je     800814 <strcmp+0xb>
  800825:	0f b6 c0             	movzbl %al,%eax
  800828:	0f b6 12             	movzbl (%edx),%edx
  80082b:	29 d0                	sub    %edx,%eax
  80082d:	5d                   	pop    %ebp
  80082e:	c3                   	ret

0080082f <strncmp>:
  80082f:	55                   	push   %ebp
  800830:	89 e5                	mov    %esp,%ebp
  800832:	53                   	push   %ebx
  800833:	8b 45 08             	mov    0x8(%ebp),%eax
  800836:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800839:	8b 55 10             	mov    0x10(%ebp),%edx
  80083c:	eb 09                	jmp    800847 <strncmp+0x18>
  80083e:	83 ea 01             	sub    $0x1,%edx
  800841:	83 c0 01             	add    $0x1,%eax
  800844:	83 c1 01             	add    $0x1,%ecx
  800847:	85 d2                	test   %edx,%edx
  800849:	74 18                	je     800863 <strncmp+0x34>
  80084b:	0f b6 18             	movzbl (%eax),%ebx
  80084e:	84 db                	test   %bl,%bl
  800850:	74 04                	je     800856 <strncmp+0x27>
  800852:	3a 19                	cmp    (%ecx),%bl
  800854:	74 e8                	je     80083e <strncmp+0xf>
  800856:	0f b6 00             	movzbl (%eax),%eax
  800859:	0f b6 11             	movzbl (%ecx),%edx
  80085c:	29 d0                	sub    %edx,%eax
  80085e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800861:	c9                   	leave
  800862:	c3                   	ret
  800863:	b8 00 00 00 00       	mov    $0x0,%eax
  800868:	eb f4                	jmp    80085e <strncmp+0x2f>

0080086a <strchr>:
  80086a:	55                   	push   %ebp
  80086b:	89 e5                	mov    %esp,%ebp
  80086d:	8b 45 08             	mov    0x8(%ebp),%eax
  800870:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800874:	eb 03                	jmp    800879 <strchr+0xf>
  800876:	83 c0 01             	add    $0x1,%eax
  800879:	0f b6 10             	movzbl (%eax),%edx
  80087c:	84 d2                	test   %dl,%dl
  80087e:	74 06                	je     800886 <strchr+0x1c>
  800880:	38 ca                	cmp    %cl,%dl
  800882:	75 f2                	jne    800876 <strchr+0xc>
  800884:	eb 05                	jmp    80088b <strchr+0x21>
  800886:	b8 00 00 00 00       	mov    $0x0,%eax
  80088b:	5d                   	pop    %ebp
  80088c:	c3                   	ret

0080088d <strfind>:
  80088d:	55                   	push   %ebp
  80088e:	89 e5                	mov    %esp,%ebp
  800890:	8b 45 08             	mov    0x8(%ebp),%eax
  800893:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800897:	0f b6 10             	movzbl (%eax),%edx
  80089a:	38 ca                	cmp    %cl,%dl
  80089c:	74 09                	je     8008a7 <strfind+0x1a>
  80089e:	84 d2                	test   %dl,%dl
  8008a0:	74 05                	je     8008a7 <strfind+0x1a>
  8008a2:	83 c0 01             	add    $0x1,%eax
  8008a5:	eb f0                	jmp    800897 <strfind+0xa>
  8008a7:	5d                   	pop    %ebp
  8008a8:	c3                   	ret

008008a9 <memset>:
  8008a9:	55                   	push   %ebp
  8008aa:	89 e5                	mov    %esp,%ebp
  8008ac:	57                   	push   %edi
  8008ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8008b0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008b3:	85 c9                	test   %ecx,%ecx
  8008b5:	74 24                	je     8008db <memset+0x32>
  8008b7:	89 d0                	mov    %edx,%eax
  8008b9:	09 c8                	or     %ecx,%eax
  8008bb:	a8 03                	test   $0x3,%al
  8008bd:	75 14                	jne    8008d3 <memset+0x2a>
  8008bf:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8008c3:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008c9:	c1 e9 02             	shr    $0x2,%ecx
  8008cc:	89 d7                	mov    %edx,%edi
  8008ce:	fc                   	cld
  8008cf:	f3 ab                	rep stos %eax,%es:(%edi)
  8008d1:	eb 08                	jmp    8008db <memset+0x32>
  8008d3:	89 d7                	mov    %edx,%edi
  8008d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008d8:	fc                   	cld
  8008d9:	f3 aa                	rep stos %al,%es:(%edi)
  8008db:	89 d0                	mov    %edx,%eax
  8008dd:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008e0:	c9                   	leave
  8008e1:	c3                   	ret

008008e2 <memmove>:
  8008e2:	55                   	push   %ebp
  8008e3:	89 e5                	mov    %esp,%ebp
  8008e5:	57                   	push   %edi
  8008e6:	56                   	push   %esi
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008ed:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008f0:	39 c6                	cmp    %eax,%esi
  8008f2:	73 32                	jae    800926 <memmove+0x44>
  8008f4:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008f7:	39 d0                	cmp    %edx,%eax
  8008f9:	73 2b                	jae    800926 <memmove+0x44>
  8008fb:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008fe:	89 fe                	mov    %edi,%esi
  800900:	09 ce                	or     %ecx,%esi
  800902:	09 d6                	or     %edx,%esi
  800904:	f7 c6 03 00 00 00    	test   $0x3,%esi
  80090a:	75 0e                	jne    80091a <memmove+0x38>
  80090c:	83 ef 04             	sub    $0x4,%edi
  80090f:	8d 72 fc             	lea    -0x4(%edx),%esi
  800912:	c1 e9 02             	shr    $0x2,%ecx
  800915:	fd                   	std
  800916:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800918:	eb 09                	jmp    800923 <memmove+0x41>
  80091a:	83 ef 01             	sub    $0x1,%edi
  80091d:	8d 72 ff             	lea    -0x1(%edx),%esi
  800920:	fd                   	std
  800921:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800923:	fc                   	cld
  800924:	eb 1a                	jmp    800940 <memmove+0x5e>
  800926:	89 c2                	mov    %eax,%edx
  800928:	09 ca                	or     %ecx,%edx
  80092a:	09 f2                	or     %esi,%edx
  80092c:	f6 c2 03             	test   $0x3,%dl
  80092f:	75 0a                	jne    80093b <memmove+0x59>
  800931:	c1 e9 02             	shr    $0x2,%ecx
  800934:	89 c7                	mov    %eax,%edi
  800936:	fc                   	cld
  800937:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800939:	eb 05                	jmp    800940 <memmove+0x5e>
  80093b:	89 c7                	mov    %eax,%edi
  80093d:	fc                   	cld
  80093e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800940:	5e                   	pop    %esi
  800941:	5f                   	pop    %edi
  800942:	5d                   	pop    %ebp
  800943:	c3                   	ret

00800944 <memcpy>:
  800944:	55                   	push   %ebp
  800945:	89 e5                	mov    %esp,%ebp
  800947:	83 ec 0c             	sub    $0xc,%esp
  80094a:	ff 75 10             	push   0x10(%ebp)
  80094d:	ff 75 0c             	push   0xc(%ebp)
  800950:	ff 75 08             	push   0x8(%ebp)
  800953:	e8 8a ff ff ff       	call   8008e2 <memmove>
  800958:	c9                   	leave
  800959:	c3                   	ret

0080095a <memcmp>:
  80095a:	55                   	push   %ebp
  80095b:	89 e5                	mov    %esp,%ebp
  80095d:	56                   	push   %esi
  80095e:	53                   	push   %ebx
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	8b 55 0c             	mov    0xc(%ebp),%edx
  800965:	89 c6                	mov    %eax,%esi
  800967:	03 75 10             	add    0x10(%ebp),%esi
  80096a:	eb 06                	jmp    800972 <memcmp+0x18>
  80096c:	83 c0 01             	add    $0x1,%eax
  80096f:	83 c2 01             	add    $0x1,%edx
  800972:	39 f0                	cmp    %esi,%eax
  800974:	74 14                	je     80098a <memcmp+0x30>
  800976:	0f b6 08             	movzbl (%eax),%ecx
  800979:	0f b6 1a             	movzbl (%edx),%ebx
  80097c:	38 d9                	cmp    %bl,%cl
  80097e:	74 ec                	je     80096c <memcmp+0x12>
  800980:	0f b6 c1             	movzbl %cl,%eax
  800983:	0f b6 db             	movzbl %bl,%ebx
  800986:	29 d8                	sub    %ebx,%eax
  800988:	eb 05                	jmp    80098f <memcmp+0x35>
  80098a:	b8 00 00 00 00       	mov    $0x0,%eax
  80098f:	5b                   	pop    %ebx
  800990:	5e                   	pop    %esi
  800991:	5d                   	pop    %ebp
  800992:	c3                   	ret

00800993 <memfind>:
  800993:	55                   	push   %ebp
  800994:	89 e5                	mov    %esp,%ebp
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80099c:	89 c2                	mov    %eax,%edx
  80099e:	03 55 10             	add    0x10(%ebp),%edx
  8009a1:	eb 03                	jmp    8009a6 <memfind+0x13>
  8009a3:	83 c0 01             	add    $0x1,%eax
  8009a6:	39 d0                	cmp    %edx,%eax
  8009a8:	73 04                	jae    8009ae <memfind+0x1b>
  8009aa:	38 08                	cmp    %cl,(%eax)
  8009ac:	75 f5                	jne    8009a3 <memfind+0x10>
  8009ae:	5d                   	pop    %ebp
  8009af:	c3                   	ret

008009b0 <strtol>:
  8009b0:	55                   	push   %ebp
  8009b1:	89 e5                	mov    %esp,%ebp
  8009b3:	57                   	push   %edi
  8009b4:	56                   	push   %esi
  8009b5:	53                   	push   %ebx
  8009b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8009b9:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8009bc:	eb 03                	jmp    8009c1 <strtol+0x11>
  8009be:	83 c2 01             	add    $0x1,%edx
  8009c1:	0f b6 02             	movzbl (%edx),%eax
  8009c4:	3c 20                	cmp    $0x20,%al
  8009c6:	74 f6                	je     8009be <strtol+0xe>
  8009c8:	3c 09                	cmp    $0x9,%al
  8009ca:	74 f2                	je     8009be <strtol+0xe>
  8009cc:	3c 2b                	cmp    $0x2b,%al
  8009ce:	74 2a                	je     8009fa <strtol+0x4a>
  8009d0:	bf 00 00 00 00       	mov    $0x0,%edi
  8009d5:	3c 2d                	cmp    $0x2d,%al
  8009d7:	74 2b                	je     800a04 <strtol+0x54>
  8009d9:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009df:	75 0f                	jne    8009f0 <strtol+0x40>
  8009e1:	80 3a 30             	cmpb   $0x30,(%edx)
  8009e4:	74 28                	je     800a0e <strtol+0x5e>
  8009e6:	85 db                	test   %ebx,%ebx
  8009e8:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009ed:	0f 44 d8             	cmove  %eax,%ebx
  8009f0:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009f5:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009f8:	eb 46                	jmp    800a40 <strtol+0x90>
  8009fa:	83 c2 01             	add    $0x1,%edx
  8009fd:	bf 00 00 00 00       	mov    $0x0,%edi
  800a02:	eb d5                	jmp    8009d9 <strtol+0x29>
  800a04:	83 c2 01             	add    $0x1,%edx
  800a07:	bf 01 00 00 00       	mov    $0x1,%edi
  800a0c:	eb cb                	jmp    8009d9 <strtol+0x29>
  800a0e:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800a12:	74 0e                	je     800a22 <strtol+0x72>
  800a14:	85 db                	test   %ebx,%ebx
  800a16:	75 d8                	jne    8009f0 <strtol+0x40>
  800a18:	83 c2 01             	add    $0x1,%edx
  800a1b:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a20:	eb ce                	jmp    8009f0 <strtol+0x40>
  800a22:	83 c2 02             	add    $0x2,%edx
  800a25:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a2a:	eb c4                	jmp    8009f0 <strtol+0x40>
  800a2c:	0f be c0             	movsbl %al,%eax
  800a2f:	83 e8 30             	sub    $0x30,%eax
  800a32:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a35:	7d 3a                	jge    800a71 <strtol+0xc1>
  800a37:	83 c2 01             	add    $0x1,%edx
  800a3a:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a3e:	01 c1                	add    %eax,%ecx
  800a40:	0f b6 02             	movzbl (%edx),%eax
  800a43:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a46:	89 f3                	mov    %esi,%ebx
  800a48:	80 fb 09             	cmp    $0x9,%bl
  800a4b:	76 df                	jbe    800a2c <strtol+0x7c>
  800a4d:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a50:	89 f3                	mov    %esi,%ebx
  800a52:	80 fb 19             	cmp    $0x19,%bl
  800a55:	77 08                	ja     800a5f <strtol+0xaf>
  800a57:	0f be c0             	movsbl %al,%eax
  800a5a:	83 e8 57             	sub    $0x57,%eax
  800a5d:	eb d3                	jmp    800a32 <strtol+0x82>
  800a5f:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a62:	89 f3                	mov    %esi,%ebx
  800a64:	80 fb 19             	cmp    $0x19,%bl
  800a67:	77 08                	ja     800a71 <strtol+0xc1>
  800a69:	0f be c0             	movsbl %al,%eax
  800a6c:	83 e8 37             	sub    $0x37,%eax
  800a6f:	eb c1                	jmp    800a32 <strtol+0x82>
  800a71:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a75:	74 05                	je     800a7c <strtol+0xcc>
  800a77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7a:	89 10                	mov    %edx,(%eax)
  800a7c:	89 c8                	mov    %ecx,%eax
  800a7e:	f7 d8                	neg    %eax
  800a80:	85 ff                	test   %edi,%edi
  800a82:	0f 45 c8             	cmovne %eax,%ecx
  800a85:	89 c8                	mov    %ecx,%eax
  800a87:	5b                   	pop    %ebx
  800a88:	5e                   	pop    %esi
  800a89:	5f                   	pop    %edi
  800a8a:	5d                   	pop    %ebp
  800a8b:	c3                   	ret

00800a8c <syscall>:
  800a8c:	55                   	push   %ebp
  800a8d:	89 e5                	mov    %esp,%ebp
  800a8f:	57                   	push   %edi
  800a90:	56                   	push   %esi
  800a91:	53                   	push   %ebx
  800a92:	83 ec 1c             	sub    $0x1c,%esp
  800a95:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a98:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a9b:	89 ca                	mov    %ecx,%edx
  800a9d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800aa0:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800aa3:	8b 7d 10             	mov    0x10(%ebp),%edi
  800aa6:	8b 75 14             	mov    0x14(%ebp),%esi
  800aa9:	cd 30                	int    $0x30
  800aab:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aaf:	74 04                	je     800ab5 <syscall+0x29>
  800ab1:	85 c0                	test   %eax,%eax
  800ab3:	7f 08                	jg     800abd <syscall+0x31>
  800ab5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800ab8:	5b                   	pop    %ebx
  800ab9:	5e                   	pop    %esi
  800aba:	5f                   	pop    %edi
  800abb:	5d                   	pop    %ebp
  800abc:	c3                   	ret
  800abd:	83 ec 0c             	sub    $0xc,%esp
  800ac0:	50                   	push   %eax
  800ac1:	ff 75 e0             	push   -0x20(%ebp)
  800ac4:	68 03 11 80 00       	push   $0x801103
  800ac9:	6a 1e                	push   $0x1e
  800acb:	68 20 11 80 00       	push   $0x801120
  800ad0:	e8 63 f6 ff ff       	call   800138 <_panic>

00800ad5 <sys_cputs>:
  800ad5:	55                   	push   %ebp
  800ad6:	89 e5                	mov    %esp,%ebp
  800ad8:	83 ec 08             	sub    $0x8,%esp
  800adb:	6a 00                	push   $0x0
  800add:	6a 00                	push   $0x0
  800adf:	6a 00                	push   $0x0
  800ae1:	ff 75 0c             	push   0xc(%ebp)
  800ae4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ae7:	ba 00 00 00 00       	mov    $0x0,%edx
  800aec:	b8 00 00 00 00       	mov    $0x0,%eax
  800af1:	e8 96 ff ff ff       	call   800a8c <syscall>
  800af6:	83 c4 10             	add    $0x10,%esp
  800af9:	c9                   	leave
  800afa:	c3                   	ret

00800afb <sys_cgetc>:
  800afb:	55                   	push   %ebp
  800afc:	89 e5                	mov    %esp,%ebp
  800afe:	83 ec 08             	sub    $0x8,%esp
  800b01:	6a 00                	push   $0x0
  800b03:	6a 00                	push   $0x0
  800b05:	6a 00                	push   $0x0
  800b07:	6a 00                	push   $0x0
  800b09:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b0e:	ba 00 00 00 00       	mov    $0x0,%edx
  800b13:	b8 01 00 00 00       	mov    $0x1,%eax
  800b18:	e8 6f ff ff ff       	call   800a8c <syscall>
  800b1d:	c9                   	leave
  800b1e:	c3                   	ret

00800b1f <sys_env_destroy>:
  800b1f:	55                   	push   %ebp
  800b20:	89 e5                	mov    %esp,%ebp
  800b22:	83 ec 08             	sub    $0x8,%esp
  800b25:	6a 00                	push   $0x0
  800b27:	6a 00                	push   $0x0
  800b29:	6a 00                	push   $0x0
  800b2b:	6a 00                	push   $0x0
  800b2d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b30:	ba 01 00 00 00       	mov    $0x1,%edx
  800b35:	b8 03 00 00 00       	mov    $0x3,%eax
  800b3a:	e8 4d ff ff ff       	call   800a8c <syscall>
  800b3f:	c9                   	leave
  800b40:	c3                   	ret

00800b41 <sys_getenvid>:
  800b41:	55                   	push   %ebp
  800b42:	89 e5                	mov    %esp,%ebp
  800b44:	83 ec 08             	sub    $0x8,%esp
  800b47:	6a 00                	push   $0x0
  800b49:	6a 00                	push   $0x0
  800b4b:	6a 00                	push   $0x0
  800b4d:	6a 00                	push   $0x0
  800b4f:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b54:	ba 00 00 00 00       	mov    $0x0,%edx
  800b59:	b8 02 00 00 00       	mov    $0x2,%eax
  800b5e:	e8 29 ff ff ff       	call   800a8c <syscall>
  800b63:	c9                   	leave
  800b64:	c3                   	ret

00800b65 <sys_yield>:
  800b65:	55                   	push   %ebp
  800b66:	89 e5                	mov    %esp,%ebp
  800b68:	83 ec 08             	sub    $0x8,%esp
  800b6b:	6a 00                	push   $0x0
  800b6d:	6a 00                	push   $0x0
  800b6f:	6a 00                	push   $0x0
  800b71:	6a 00                	push   $0x0
  800b73:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b78:	ba 00 00 00 00       	mov    $0x0,%edx
  800b7d:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b82:	e8 05 ff ff ff       	call   800a8c <syscall>
  800b87:	83 c4 10             	add    $0x10,%esp
  800b8a:	c9                   	leave
  800b8b:	c3                   	ret

00800b8c <sys_page_alloc>:
  800b8c:	55                   	push   %ebp
  800b8d:	89 e5                	mov    %esp,%ebp
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	6a 00                	push   $0x0
  800b94:	6a 00                	push   $0x0
  800b96:	ff 75 10             	push   0x10(%ebp)
  800b99:	ff 75 0c             	push   0xc(%ebp)
  800b9c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b9f:	ba 01 00 00 00       	mov    $0x1,%edx
  800ba4:	b8 04 00 00 00       	mov    $0x4,%eax
  800ba9:	e8 de fe ff ff       	call   800a8c <syscall>
  800bae:	c9                   	leave
  800baf:	c3                   	ret

00800bb0 <sys_page_map>:
  800bb0:	55                   	push   %ebp
  800bb1:	89 e5                	mov    %esp,%ebp
  800bb3:	83 ec 08             	sub    $0x8,%esp
  800bb6:	ff 75 18             	push   0x18(%ebp)
  800bb9:	ff 75 14             	push   0x14(%ebp)
  800bbc:	ff 75 10             	push   0x10(%ebp)
  800bbf:	ff 75 0c             	push   0xc(%ebp)
  800bc2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc5:	ba 01 00 00 00       	mov    $0x1,%edx
  800bca:	b8 05 00 00 00       	mov    $0x5,%eax
  800bcf:	e8 b8 fe ff ff       	call   800a8c <syscall>
  800bd4:	c9                   	leave
  800bd5:	c3                   	ret

00800bd6 <sys_page_unmap>:
  800bd6:	55                   	push   %ebp
  800bd7:	89 e5                	mov    %esp,%ebp
  800bd9:	83 ec 08             	sub    $0x8,%esp
  800bdc:	6a 00                	push   $0x0
  800bde:	6a 00                	push   $0x0
  800be0:	6a 00                	push   $0x0
  800be2:	ff 75 0c             	push   0xc(%ebp)
  800be5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800be8:	ba 01 00 00 00       	mov    $0x1,%edx
  800bed:	b8 06 00 00 00       	mov    $0x6,%eax
  800bf2:	e8 95 fe ff ff       	call   800a8c <syscall>
  800bf7:	c9                   	leave
  800bf8:	c3                   	ret

00800bf9 <sys_env_set_status>:
  800bf9:	55                   	push   %ebp
  800bfa:	89 e5                	mov    %esp,%ebp
  800bfc:	83 ec 08             	sub    $0x8,%esp
  800bff:	6a 00                	push   $0x0
  800c01:	6a 00                	push   $0x0
  800c03:	6a 00                	push   $0x0
  800c05:	ff 75 0c             	push   0xc(%ebp)
  800c08:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c0b:	ba 01 00 00 00       	mov    $0x1,%edx
  800c10:	b8 08 00 00 00       	mov    $0x8,%eax
  800c15:	e8 72 fe ff ff       	call   800a8c <syscall>
  800c1a:	c9                   	leave
  800c1b:	c3                   	ret

00800c1c <sys_env_set_pgfault_upcall>:
  800c1c:	55                   	push   %ebp
  800c1d:	89 e5                	mov    %esp,%ebp
  800c1f:	83 ec 08             	sub    $0x8,%esp
  800c22:	6a 00                	push   $0x0
  800c24:	6a 00                	push   $0x0
  800c26:	6a 00                	push   $0x0
  800c28:	ff 75 0c             	push   0xc(%ebp)
  800c2b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c2e:	ba 01 00 00 00       	mov    $0x1,%edx
  800c33:	b8 09 00 00 00       	mov    $0x9,%eax
  800c38:	e8 4f fe ff ff       	call   800a8c <syscall>
  800c3d:	c9                   	leave
  800c3e:	c3                   	ret

00800c3f <sys_ipc_try_send>:
  800c3f:	55                   	push   %ebp
  800c40:	89 e5                	mov    %esp,%ebp
  800c42:	83 ec 08             	sub    $0x8,%esp
  800c45:	6a 00                	push   $0x0
  800c47:	ff 75 14             	push   0x14(%ebp)
  800c4a:	ff 75 10             	push   0x10(%ebp)
  800c4d:	ff 75 0c             	push   0xc(%ebp)
  800c50:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c53:	ba 00 00 00 00       	mov    $0x0,%edx
  800c58:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c5d:	e8 2a fe ff ff       	call   800a8c <syscall>
  800c62:	c9                   	leave
  800c63:	c3                   	ret

00800c64 <sys_ipc_recv>:
  800c64:	55                   	push   %ebp
  800c65:	89 e5                	mov    %esp,%ebp
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	6a 00                	push   $0x0
  800c6c:	6a 00                	push   $0x0
  800c6e:	6a 00                	push   $0x0
  800c70:	6a 00                	push   $0x0
  800c72:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c75:	ba 01 00 00 00       	mov    $0x1,%edx
  800c7a:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c7f:	e8 08 fe ff ff       	call   800a8c <syscall>
  800c84:	c9                   	leave
  800c85:	c3                   	ret

00800c86 <sys_env_get_priority>:
  800c86:	55                   	push   %ebp
  800c87:	89 e5                	mov    %esp,%ebp
  800c89:	83 ec 08             	sub    $0x8,%esp
  800c8c:	6a 00                	push   $0x0
  800c8e:	6a 00                	push   $0x0
  800c90:	6a 00                	push   $0x0
  800c92:	6a 00                	push   $0x0
  800c94:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c97:	ba 00 00 00 00       	mov    $0x0,%edx
  800c9c:	b8 0d 00 00 00       	mov    $0xd,%eax
  800ca1:	e8 e6 fd ff ff       	call   800a8c <syscall>
  800ca6:	c9                   	leave
  800ca7:	c3                   	ret

00800ca8 <sys_env_set_priority>:
  800ca8:	55                   	push   %ebp
  800ca9:	89 e5                	mov    %esp,%ebp
  800cab:	83 ec 08             	sub    $0x8,%esp
  800cae:	6a 00                	push   $0x0
  800cb0:	6a 00                	push   $0x0
  800cb2:	6a 00                	push   $0x0
  800cb4:	ff 75 0c             	push   0xc(%ebp)
  800cb7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cba:	ba 00 00 00 00       	mov    $0x0,%edx
  800cbf:	b8 0e 00 00 00       	mov    $0xe,%eax
  800cc4:	e8 c3 fd ff ff       	call   800a8c <syscall>
  800cc9:	c9                   	leave
  800cca:	c3                   	ret
  800ccb:	66 90                	xchg   %ax,%ax
  800ccd:	66 90                	xchg   %ax,%ax
  800ccf:	90                   	nop

00800cd0 <__udivdi3>:
  800cd0:	f3 0f 1e fb          	endbr32
  800cd4:	55                   	push   %ebp
  800cd5:	89 e5                	mov    %esp,%ebp
  800cd7:	57                   	push   %edi
  800cd8:	56                   	push   %esi
  800cd9:	53                   	push   %ebx
  800cda:	83 ec 1c             	sub    $0x1c,%esp
  800cdd:	8b 7d 08             	mov    0x8(%ebp),%edi
  800ce0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ce3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800ce6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800ce9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800cec:	85 c0                	test   %eax,%eax
  800cee:	75 20                	jne    800d10 <__udivdi3+0x40>
  800cf0:	39 de                	cmp    %ebx,%esi
  800cf2:	73 54                	jae    800d48 <__udivdi3+0x78>
  800cf4:	89 f8                	mov    %edi,%eax
  800cf6:	31 ff                	xor    %edi,%edi
  800cf8:	89 f2                	mov    %esi,%edx
  800cfa:	f7 f3                	div    %ebx
  800cfc:	89 fa                	mov    %edi,%edx
  800cfe:	83 c4 1c             	add    $0x1c,%esp
  800d01:	5b                   	pop    %ebx
  800d02:	5e                   	pop    %esi
  800d03:	5f                   	pop    %edi
  800d04:	5d                   	pop    %ebp
  800d05:	c3                   	ret
  800d06:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d0d:	00 
  800d0e:	66 90                	xchg   %ax,%ax
  800d10:	39 c6                	cmp    %eax,%esi
  800d12:	73 14                	jae    800d28 <__udivdi3+0x58>
  800d14:	31 ff                	xor    %edi,%edi
  800d16:	31 c0                	xor    %eax,%eax
  800d18:	89 fa                	mov    %edi,%edx
  800d1a:	83 c4 1c             	add    $0x1c,%esp
  800d1d:	5b                   	pop    %ebx
  800d1e:	5e                   	pop    %esi
  800d1f:	5f                   	pop    %edi
  800d20:	5d                   	pop    %ebp
  800d21:	c3                   	ret
  800d22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d28:	0f bd f8             	bsr    %eax,%edi
  800d2b:	83 f7 1f             	xor    $0x1f,%edi
  800d2e:	75 48                	jne    800d78 <__udivdi3+0xa8>
  800d30:	39 f0                	cmp    %esi,%eax
  800d32:	72 07                	jb     800d3b <__udivdi3+0x6b>
  800d34:	31 c0                	xor    %eax,%eax
  800d36:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d39:	72 dd                	jb     800d18 <__udivdi3+0x48>
  800d3b:	b8 01 00 00 00       	mov    $0x1,%eax
  800d40:	eb d6                	jmp    800d18 <__udivdi3+0x48>
  800d42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d48:	89 d9                	mov    %ebx,%ecx
  800d4a:	85 db                	test   %ebx,%ebx
  800d4c:	75 0b                	jne    800d59 <__udivdi3+0x89>
  800d4e:	b8 01 00 00 00       	mov    $0x1,%eax
  800d53:	31 d2                	xor    %edx,%edx
  800d55:	f7 f3                	div    %ebx
  800d57:	89 c1                	mov    %eax,%ecx
  800d59:	31 d2                	xor    %edx,%edx
  800d5b:	89 f0                	mov    %esi,%eax
  800d5d:	f7 f1                	div    %ecx
  800d5f:	89 c6                	mov    %eax,%esi
  800d61:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800d64:	89 f7                	mov    %esi,%edi
  800d66:	f7 f1                	div    %ecx
  800d68:	89 fa                	mov    %edi,%edx
  800d6a:	83 c4 1c             	add    $0x1c,%esp
  800d6d:	5b                   	pop    %ebx
  800d6e:	5e                   	pop    %esi
  800d6f:	5f                   	pop    %edi
  800d70:	5d                   	pop    %ebp
  800d71:	c3                   	ret
  800d72:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d78:	89 f9                	mov    %edi,%ecx
  800d7a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d7f:	29 fa                	sub    %edi,%edx
  800d81:	d3 e0                	shl    %cl,%eax
  800d83:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d86:	89 d1                	mov    %edx,%ecx
  800d88:	89 d8                	mov    %ebx,%eax
  800d8a:	d3 e8                	shr    %cl,%eax
  800d8c:	89 c1                	mov    %eax,%ecx
  800d8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d91:	09 c1                	or     %eax,%ecx
  800d93:	89 f0                	mov    %esi,%eax
  800d95:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d98:	89 f9                	mov    %edi,%ecx
  800d9a:	d3 e3                	shl    %cl,%ebx
  800d9c:	89 d1                	mov    %edx,%ecx
  800d9e:	d3 e8                	shr    %cl,%eax
  800da0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800da3:	89 f9                	mov    %edi,%ecx
  800da5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800da8:	d3 e6                	shl    %cl,%esi
  800daa:	89 d1                	mov    %edx,%ecx
  800dac:	d3 eb                	shr    %cl,%ebx
  800dae:	09 f3                	or     %esi,%ebx
  800db0:	89 c6                	mov    %eax,%esi
  800db2:	89 f2                	mov    %esi,%edx
  800db4:	89 d8                	mov    %ebx,%eax
  800db6:	f7 75 e0             	divl   -0x20(%ebp)
  800db9:	89 d6                	mov    %edx,%esi
  800dbb:	89 c3                	mov    %eax,%ebx
  800dbd:	f7 65 dc             	mull   -0x24(%ebp)
  800dc0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800dc3:	39 d6                	cmp    %edx,%esi
  800dc5:	72 21                	jb     800de8 <__udivdi3+0x118>
  800dc7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800dca:	89 f9                	mov    %edi,%ecx
  800dcc:	d3 e2                	shl    %cl,%edx
  800dce:	39 c2                	cmp    %eax,%edx
  800dd0:	73 07                	jae    800dd9 <__udivdi3+0x109>
  800dd2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dd5:	39 d6                	cmp    %edx,%esi
  800dd7:	74 0f                	je     800de8 <__udivdi3+0x118>
  800dd9:	89 d8                	mov    %ebx,%eax
  800ddb:	31 ff                	xor    %edi,%edi
  800ddd:	e9 36 ff ff ff       	jmp    800d18 <__udivdi3+0x48>
  800de2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800de8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800deb:	31 ff                	xor    %edi,%edi
  800ded:	e9 26 ff ff ff       	jmp    800d18 <__udivdi3+0x48>
  800df2:	66 90                	xchg   %ax,%ax
  800df4:	66 90                	xchg   %ax,%ax
  800df6:	66 90                	xchg   %ax,%ax
  800df8:	66 90                	xchg   %ax,%ax
  800dfa:	66 90                	xchg   %ax,%ax
  800dfc:	66 90                	xchg   %ax,%ax
  800dfe:	66 90                	xchg   %ax,%ax

00800e00 <__umoddi3>:
  800e00:	f3 0f 1e fb          	endbr32
  800e04:	55                   	push   %ebp
  800e05:	89 e5                	mov    %esp,%ebp
  800e07:	57                   	push   %edi
  800e08:	56                   	push   %esi
  800e09:	53                   	push   %ebx
  800e0a:	83 ec 2c             	sub    $0x2c,%esp
  800e0d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800e10:	8b 45 14             	mov    0x14(%ebp),%eax
  800e13:	8b 75 08             	mov    0x8(%ebp),%esi
  800e16:	8b 7d 10             	mov    0x10(%ebp),%edi
  800e19:	89 da                	mov    %ebx,%edx
  800e1b:	85 c0                	test   %eax,%eax
  800e1d:	75 19                	jne    800e38 <__umoddi3+0x38>
  800e1f:	39 fb                	cmp    %edi,%ebx
  800e21:	73 5d                	jae    800e80 <__umoddi3+0x80>
  800e23:	89 f0                	mov    %esi,%eax
  800e25:	f7 f7                	div    %edi
  800e27:	89 d0                	mov    %edx,%eax
  800e29:	31 d2                	xor    %edx,%edx
  800e2b:	83 c4 2c             	add    $0x2c,%esp
  800e2e:	5b                   	pop    %ebx
  800e2f:	5e                   	pop    %esi
  800e30:	5f                   	pop    %edi
  800e31:	5d                   	pop    %ebp
  800e32:	c3                   	ret
  800e33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e38:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e3b:	39 c3                	cmp    %eax,%ebx
  800e3d:	73 11                	jae    800e50 <__umoddi3+0x50>
  800e3f:	89 f0                	mov    %esi,%eax
  800e41:	83 c4 2c             	add    $0x2c,%esp
  800e44:	5b                   	pop    %ebx
  800e45:	5e                   	pop    %esi
  800e46:	5f                   	pop    %edi
  800e47:	5d                   	pop    %ebp
  800e48:	c3                   	ret
  800e49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800e50:	0f bd c8             	bsr    %eax,%ecx
  800e53:	83 f1 1f             	xor    $0x1f,%ecx
  800e56:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800e59:	75 45                	jne    800ea0 <__umoddi3+0xa0>
  800e5b:	39 d8                	cmp    %ebx,%eax
  800e5d:	0f 82 d5 00 00 00    	jb     800f38 <__umoddi3+0x138>
  800e63:	39 fe                	cmp    %edi,%esi
  800e65:	0f 83 cd 00 00 00    	jae    800f38 <__umoddi3+0x138>
  800e6b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e6e:	83 c4 2c             	add    $0x2c,%esp
  800e71:	5b                   	pop    %ebx
  800e72:	5e                   	pop    %esi
  800e73:	5f                   	pop    %edi
  800e74:	5d                   	pop    %ebp
  800e75:	c3                   	ret
  800e76:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e7d:	00 
  800e7e:	66 90                	xchg   %ax,%ax
  800e80:	89 f9                	mov    %edi,%ecx
  800e82:	85 ff                	test   %edi,%edi
  800e84:	75 0b                	jne    800e91 <__umoddi3+0x91>
  800e86:	b8 01 00 00 00       	mov    $0x1,%eax
  800e8b:	31 d2                	xor    %edx,%edx
  800e8d:	f7 f7                	div    %edi
  800e8f:	89 c1                	mov    %eax,%ecx
  800e91:	89 d8                	mov    %ebx,%eax
  800e93:	31 d2                	xor    %edx,%edx
  800e95:	f7 f1                	div    %ecx
  800e97:	89 f0                	mov    %esi,%eax
  800e99:	f7 f1                	div    %ecx
  800e9b:	eb 8a                	jmp    800e27 <__umoddi3+0x27>
  800e9d:	8d 76 00             	lea    0x0(%esi),%esi
  800ea0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800ea3:	ba 20 00 00 00       	mov    $0x20,%edx
  800ea8:	29 ca                	sub    %ecx,%edx
  800eaa:	d3 e0                	shl    %cl,%eax
  800eac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800eaf:	89 d1                	mov    %edx,%ecx
  800eb1:	89 f8                	mov    %edi,%eax
  800eb3:	d3 e8                	shr    %cl,%eax
  800eb5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800eb8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ebc:	89 c2                	mov    %eax,%edx
  800ebe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ec1:	d3 e7                	shl    %cl,%edi
  800ec3:	09 c2                	or     %eax,%edx
  800ec5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ec8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800ecb:	89 f7                	mov    %esi,%edi
  800ecd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800ed0:	89 da                	mov    %ebx,%edx
  800ed2:	89 c1                	mov    %eax,%ecx
  800ed4:	d3 ea                	shr    %cl,%edx
  800ed6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eda:	d3 e3                	shl    %cl,%ebx
  800edc:	89 c1                	mov    %eax,%ecx
  800ede:	d3 ef                	shr    %cl,%edi
  800ee0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ee4:	89 f8                	mov    %edi,%eax
  800ee6:	d3 e6                	shl    %cl,%esi
  800ee8:	09 d8                	or     %ebx,%eax
  800eea:	f7 75 dc             	divl   -0x24(%ebp)
  800eed:	89 d3                	mov    %edx,%ebx
  800eef:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800ef2:	89 f7                	mov    %esi,%edi
  800ef4:	f7 65 d8             	mull   -0x28(%ebp)
  800ef7:	89 c6                	mov    %eax,%esi
  800ef9:	89 d1                	mov    %edx,%ecx
  800efb:	39 d3                	cmp    %edx,%ebx
  800efd:	72 06                	jb     800f05 <__umoddi3+0x105>
  800eff:	75 0e                	jne    800f0f <__umoddi3+0x10f>
  800f01:	39 c7                	cmp    %eax,%edi
  800f03:	73 0a                	jae    800f0f <__umoddi3+0x10f>
  800f05:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800f08:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800f0b:	89 d1                	mov    %edx,%ecx
  800f0d:	89 c6                	mov    %eax,%esi
  800f0f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800f12:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800f15:	29 f0                	sub    %esi,%eax
  800f17:	19 cb                	sbb    %ecx,%ebx
  800f19:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800f1d:	89 da                	mov    %ebx,%edx
  800f1f:	d3 e2                	shl    %cl,%edx
  800f21:	89 f9                	mov    %edi,%ecx
  800f23:	d3 e8                	shr    %cl,%eax
  800f25:	d3 eb                	shr    %cl,%ebx
  800f27:	09 d0                	or     %edx,%eax
  800f29:	89 da                	mov    %ebx,%edx
  800f2b:	83 c4 2c             	add    $0x2c,%esp
  800f2e:	5b                   	pop    %ebx
  800f2f:	5e                   	pop    %esi
  800f30:	5f                   	pop    %edi
  800f31:	5d                   	pop    %ebp
  800f32:	c3                   	ret
  800f33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f38:	89 da                	mov    %ebx,%edx
  800f3a:	29 fe                	sub    %edi,%esi
  800f3c:	19 c2                	sbb    %eax,%edx
  800f3e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f41:	e9 25 ff ff ff       	jmp    800e6b <__umoddi3+0x6b>
