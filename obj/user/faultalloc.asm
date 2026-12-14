
obj/user/faultalloc:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 99 00 00 00       	call   8000ca <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <handler>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 0c             	sub    $0xc,%esp
  80003a:	8b 45 08             	mov    0x8(%ebp),%eax
  80003d:	8b 18                	mov    (%eax),%ebx
  80003f:	53                   	push   %ebx
  800040:	68 c0 0f 80 00       	push   $0x800fc0
  800045:	e8 b7 01 00 00       	call   800201 <cprintf>
  80004a:	83 c4 0c             	add    $0xc,%esp
  80004d:	6a 07                	push   $0x7
  80004f:	89 d8                	mov    %ebx,%eax
  800051:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800056:	50                   	push   %eax
  800057:	6a 00                	push   $0x0
  800059:	e8 1c 0b 00 00       	call   800b7a <sys_page_alloc>
  80005e:	83 c4 10             	add    $0x10,%esp
  800061:	85 c0                	test   %eax,%eax
  800063:	78 16                	js     80007b <handler+0x48>
  800065:	53                   	push   %ebx
  800066:	68 f8 10 80 00       	push   $0x8010f8
  80006b:	6a 64                	push   $0x64
  80006d:	53                   	push   %ebx
  80006e:	e8 7e 06 00 00       	call   8006f1 <snprintf>
  800073:	83 c4 10             	add    $0x10,%esp
  800076:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800079:	c9                   	leave
  80007a:	c3                   	ret
  80007b:	83 ec 0c             	sub    $0xc,%esp
  80007e:	50                   	push   %eax
  80007f:	53                   	push   %ebx
  800080:	68 cc 10 80 00       	push   $0x8010cc
  800085:	6a 0e                	push   $0xe
  800087:	68 ca 0f 80 00       	push   $0x800fca
  80008c:	e8 95 00 00 00       	call   800126 <_panic>

00800091 <umain>:
  800091:	55                   	push   %ebp
  800092:	89 e5                	mov    %esp,%ebp
  800094:	83 ec 14             	sub    $0x14,%esp
  800097:	68 33 00 80 00       	push   $0x800033
  80009c:	e8 18 0c 00 00       	call   800cb9 <set_pgfault_handler>
  8000a1:	83 c4 08             	add    $0x8,%esp
  8000a4:	68 ef be ad de       	push   $0xdeadbeef
  8000a9:	68 dc 0f 80 00       	push   $0x800fdc
  8000ae:	e8 4e 01 00 00       	call   800201 <cprintf>
  8000b3:	83 c4 08             	add    $0x8,%esp
  8000b6:	68 fe bf fe ca       	push   $0xcafebffe
  8000bb:	68 dc 0f 80 00       	push   $0x800fdc
  8000c0:	e8 3c 01 00 00       	call   800201 <cprintf>
  8000c5:	83 c4 10             	add    $0x10,%esp
  8000c8:	c9                   	leave
  8000c9:	c3                   	ret

008000ca <libmain>:
  8000ca:	55                   	push   %ebp
  8000cb:	89 e5                	mov    %esp,%ebp
  8000cd:	56                   	push   %esi
  8000ce:	53                   	push   %ebx
  8000cf:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000d2:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000d5:	e8 55 0a 00 00       	call   800b2f <sys_getenvid>
  8000da:	85 c0                	test   %eax,%eax
  8000dc:	78 12                	js     8000f0 <libmain+0x26>
  8000de:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000e3:	c1 e0 07             	shl    $0x7,%eax
  8000e6:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000eb:	a3 04 20 80 00       	mov    %eax,0x802004
  8000f0:	85 db                	test   %ebx,%ebx
  8000f2:	7e 07                	jle    8000fb <libmain+0x31>
  8000f4:	8b 06                	mov    (%esi),%eax
  8000f6:	a3 00 20 80 00       	mov    %eax,0x802000
  8000fb:	83 ec 08             	sub    $0x8,%esp
  8000fe:	56                   	push   %esi
  8000ff:	53                   	push   %ebx
  800100:	e8 8c ff ff ff       	call   800091 <umain>
  800105:	e8 0a 00 00 00       	call   800114 <exit>
  80010a:	83 c4 10             	add    $0x10,%esp
  80010d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800110:	5b                   	pop    %ebx
  800111:	5e                   	pop    %esi
  800112:	5d                   	pop    %ebp
  800113:	c3                   	ret

00800114 <exit>:
  800114:	55                   	push   %ebp
  800115:	89 e5                	mov    %esp,%ebp
  800117:	83 ec 14             	sub    $0x14,%esp
  80011a:	6a 00                	push   $0x0
  80011c:	e8 ec 09 00 00       	call   800b0d <sys_env_destroy>
  800121:	83 c4 10             	add    $0x10,%esp
  800124:	c9                   	leave
  800125:	c3                   	ret

00800126 <_panic>:
  800126:	55                   	push   %ebp
  800127:	89 e5                	mov    %esp,%ebp
  800129:	56                   	push   %esi
  80012a:	53                   	push   %ebx
  80012b:	8d 5d 14             	lea    0x14(%ebp),%ebx
  80012e:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800134:	e8 f6 09 00 00       	call   800b2f <sys_getenvid>
  800139:	83 ec 0c             	sub    $0xc,%esp
  80013c:	ff 75 0c             	push   0xc(%ebp)
  80013f:	ff 75 08             	push   0x8(%ebp)
  800142:	56                   	push   %esi
  800143:	50                   	push   %eax
  800144:	68 1c 11 80 00       	push   $0x80111c
  800149:	e8 b3 00 00 00       	call   800201 <cprintf>
  80014e:	83 c4 18             	add    $0x18,%esp
  800151:	53                   	push   %ebx
  800152:	ff 75 10             	push   0x10(%ebp)
  800155:	e8 56 00 00 00       	call   8001b0 <vcprintf>
  80015a:	c7 04 24 de 0f 80 00 	movl   $0x800fde,(%esp)
  800161:	e8 9b 00 00 00       	call   800201 <cprintf>
  800166:	83 c4 10             	add    $0x10,%esp
  800169:	cc                   	int3
  80016a:	eb fd                	jmp    800169 <_panic+0x43>

0080016c <putch>:
  80016c:	55                   	push   %ebp
  80016d:	89 e5                	mov    %esp,%ebp
  80016f:	53                   	push   %ebx
  800170:	83 ec 04             	sub    $0x4,%esp
  800173:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800176:	8b 13                	mov    (%ebx),%edx
  800178:	8d 42 01             	lea    0x1(%edx),%eax
  80017b:	89 03                	mov    %eax,(%ebx)
  80017d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800180:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800184:	3d ff 00 00 00       	cmp    $0xff,%eax
  800189:	74 09                	je     800194 <putch+0x28>
  80018b:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80018f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800192:	c9                   	leave
  800193:	c3                   	ret
  800194:	83 ec 08             	sub    $0x8,%esp
  800197:	68 ff 00 00 00       	push   $0xff
  80019c:	8d 43 08             	lea    0x8(%ebx),%eax
  80019f:	50                   	push   %eax
  8001a0:	e8 1e 09 00 00       	call   800ac3 <sys_cputs>
  8001a5:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8001ab:	83 c4 10             	add    $0x10,%esp
  8001ae:	eb db                	jmp    80018b <putch+0x1f>

008001b0 <vcprintf>:
  8001b0:	55                   	push   %ebp
  8001b1:	89 e5                	mov    %esp,%ebp
  8001b3:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001b9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001c0:	00 00 00 
  8001c3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001ca:	00 00 00 
  8001cd:	ff 75 0c             	push   0xc(%ebp)
  8001d0:	ff 75 08             	push   0x8(%ebp)
  8001d3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001d9:	50                   	push   %eax
  8001da:	68 6c 01 80 00       	push   $0x80016c
  8001df:	e8 74 01 00 00       	call   800358 <vprintfmt>
  8001e4:	83 c4 08             	add    $0x8,%esp
  8001e7:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001ed:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001f3:	50                   	push   %eax
  8001f4:	e8 ca 08 00 00       	call   800ac3 <sys_cputs>
  8001f9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001ff:	c9                   	leave
  800200:	c3                   	ret

00800201 <cprintf>:
  800201:	55                   	push   %ebp
  800202:	89 e5                	mov    %esp,%ebp
  800204:	83 ec 10             	sub    $0x10,%esp
  800207:	8d 45 0c             	lea    0xc(%ebp),%eax
  80020a:	50                   	push   %eax
  80020b:	ff 75 08             	push   0x8(%ebp)
  80020e:	e8 9d ff ff ff       	call   8001b0 <vcprintf>
  800213:	c9                   	leave
  800214:	c3                   	ret

00800215 <printnum>:
  800215:	55                   	push   %ebp
  800216:	89 e5                	mov    %esp,%ebp
  800218:	57                   	push   %edi
  800219:	56                   	push   %esi
  80021a:	53                   	push   %ebx
  80021b:	83 ec 1c             	sub    $0x1c,%esp
  80021e:	89 c7                	mov    %eax,%edi
  800220:	89 d6                	mov    %edx,%esi
  800222:	8b 45 08             	mov    0x8(%ebp),%eax
  800225:	8b 55 0c             	mov    0xc(%ebp),%edx
  800228:	89 d1                	mov    %edx,%ecx
  80022a:	89 c2                	mov    %eax,%edx
  80022c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80022f:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800232:	8b 45 10             	mov    0x10(%ebp),%eax
  800235:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800238:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80023b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800242:	39 c2                	cmp    %eax,%edx
  800244:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800247:	72 3e                	jb     800287 <printnum+0x72>
  800249:	83 ec 0c             	sub    $0xc,%esp
  80024c:	ff 75 18             	push   0x18(%ebp)
  80024f:	83 eb 01             	sub    $0x1,%ebx
  800252:	53                   	push   %ebx
  800253:	50                   	push   %eax
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 e4             	push   -0x1c(%ebp)
  80025a:	ff 75 e0             	push   -0x20(%ebp)
  80025d:	ff 75 dc             	push   -0x24(%ebp)
  800260:	ff 75 d8             	push   -0x28(%ebp)
  800263:	e8 c8 0a 00 00       	call   800d30 <__udivdi3>
  800268:	83 c4 18             	add    $0x18,%esp
  80026b:	52                   	push   %edx
  80026c:	50                   	push   %eax
  80026d:	89 f2                	mov    %esi,%edx
  80026f:	89 f8                	mov    %edi,%eax
  800271:	e8 9f ff ff ff       	call   800215 <printnum>
  800276:	83 c4 20             	add    $0x20,%esp
  800279:	eb 13                	jmp    80028e <printnum+0x79>
  80027b:	83 ec 08             	sub    $0x8,%esp
  80027e:	56                   	push   %esi
  80027f:	ff 75 18             	push   0x18(%ebp)
  800282:	ff d7                	call   *%edi
  800284:	83 c4 10             	add    $0x10,%esp
  800287:	83 eb 01             	sub    $0x1,%ebx
  80028a:	85 db                	test   %ebx,%ebx
  80028c:	7f ed                	jg     80027b <printnum+0x66>
  80028e:	83 ec 08             	sub    $0x8,%esp
  800291:	56                   	push   %esi
  800292:	83 ec 04             	sub    $0x4,%esp
  800295:	ff 75 e4             	push   -0x1c(%ebp)
  800298:	ff 75 e0             	push   -0x20(%ebp)
  80029b:	ff 75 dc             	push   -0x24(%ebp)
  80029e:	ff 75 d8             	push   -0x28(%ebp)
  8002a1:	e8 ba 0b 00 00       	call   800e60 <__umoddi3>
  8002a6:	83 c4 14             	add    $0x14,%esp
  8002a9:	0f be 80 ea 0f 80 00 	movsbl 0x800fea(%eax),%eax
  8002b0:	50                   	push   %eax
  8002b1:	ff d7                	call   *%edi
  8002b3:	83 c4 10             	add    $0x10,%esp
  8002b6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002b9:	5b                   	pop    %ebx
  8002ba:	5e                   	pop    %esi
  8002bb:	5f                   	pop    %edi
  8002bc:	5d                   	pop    %ebp
  8002bd:	c3                   	ret

008002be <getuint>:
  8002be:	83 fa 01             	cmp    $0x1,%edx
  8002c1:	7f 13                	jg     8002d6 <getuint+0x18>
  8002c3:	85 d2                	test   %edx,%edx
  8002c5:	74 1c                	je     8002e3 <getuint+0x25>
  8002c7:	8b 10                	mov    (%eax),%edx
  8002c9:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002cc:	89 08                	mov    %ecx,(%eax)
  8002ce:	8b 02                	mov    (%edx),%eax
  8002d0:	ba 00 00 00 00       	mov    $0x0,%edx
  8002d5:	c3                   	ret
  8002d6:	8b 10                	mov    (%eax),%edx
  8002d8:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002db:	89 08                	mov    %ecx,(%eax)
  8002dd:	8b 02                	mov    (%edx),%eax
  8002df:	8b 52 04             	mov    0x4(%edx),%edx
  8002e2:	c3                   	ret
  8002e3:	8b 10                	mov    (%eax),%edx
  8002e5:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002e8:	89 08                	mov    %ecx,(%eax)
  8002ea:	8b 02                	mov    (%edx),%eax
  8002ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8002f1:	c3                   	ret

008002f2 <getint>:
  8002f2:	83 fa 01             	cmp    $0x1,%edx
  8002f5:	7f 0f                	jg     800306 <getint+0x14>
  8002f7:	85 d2                	test   %edx,%edx
  8002f9:	74 18                	je     800313 <getint+0x21>
  8002fb:	8b 10                	mov    (%eax),%edx
  8002fd:	8d 4a 04             	lea    0x4(%edx),%ecx
  800300:	89 08                	mov    %ecx,(%eax)
  800302:	8b 02                	mov    (%edx),%eax
  800304:	99                   	cltd
  800305:	c3                   	ret
  800306:	8b 10                	mov    (%eax),%edx
  800308:	8d 4a 08             	lea    0x8(%edx),%ecx
  80030b:	89 08                	mov    %ecx,(%eax)
  80030d:	8b 02                	mov    (%edx),%eax
  80030f:	8b 52 04             	mov    0x4(%edx),%edx
  800312:	c3                   	ret
  800313:	8b 10                	mov    (%eax),%edx
  800315:	8d 4a 04             	lea    0x4(%edx),%ecx
  800318:	89 08                	mov    %ecx,(%eax)
  80031a:	8b 02                	mov    (%edx),%eax
  80031c:	99                   	cltd
  80031d:	c3                   	ret

0080031e <sprintputch>:
  80031e:	55                   	push   %ebp
  80031f:	89 e5                	mov    %esp,%ebp
  800321:	8b 45 0c             	mov    0xc(%ebp),%eax
  800324:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800328:	8b 10                	mov    (%eax),%edx
  80032a:	3b 50 04             	cmp    0x4(%eax),%edx
  80032d:	73 0a                	jae    800339 <sprintputch+0x1b>
  80032f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800332:	89 08                	mov    %ecx,(%eax)
  800334:	8b 45 08             	mov    0x8(%ebp),%eax
  800337:	88 02                	mov    %al,(%edx)
  800339:	5d                   	pop    %ebp
  80033a:	c3                   	ret

0080033b <printfmt>:
  80033b:	55                   	push   %ebp
  80033c:	89 e5                	mov    %esp,%ebp
  80033e:	83 ec 08             	sub    $0x8,%esp
  800341:	8d 45 14             	lea    0x14(%ebp),%eax
  800344:	50                   	push   %eax
  800345:	ff 75 10             	push   0x10(%ebp)
  800348:	ff 75 0c             	push   0xc(%ebp)
  80034b:	ff 75 08             	push   0x8(%ebp)
  80034e:	e8 05 00 00 00       	call   800358 <vprintfmt>
  800353:	83 c4 10             	add    $0x10,%esp
  800356:	c9                   	leave
  800357:	c3                   	ret

00800358 <vprintfmt>:
  800358:	55                   	push   %ebp
  800359:	89 e5                	mov    %esp,%ebp
  80035b:	57                   	push   %edi
  80035c:	56                   	push   %esi
  80035d:	53                   	push   %ebx
  80035e:	83 ec 2c             	sub    $0x2c,%esp
  800361:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800364:	8b 75 0c             	mov    0xc(%ebp),%esi
  800367:	8b 7d 10             	mov    0x10(%ebp),%edi
  80036a:	eb 0a                	jmp    800376 <vprintfmt+0x1e>
  80036c:	83 ec 08             	sub    $0x8,%esp
  80036f:	56                   	push   %esi
  800370:	50                   	push   %eax
  800371:	ff d3                	call   *%ebx
  800373:	83 c4 10             	add    $0x10,%esp
  800376:	83 c7 01             	add    $0x1,%edi
  800379:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80037d:	83 f8 25             	cmp    $0x25,%eax
  800380:	74 0c                	je     80038e <vprintfmt+0x36>
  800382:	85 c0                	test   %eax,%eax
  800384:	75 e6                	jne    80036c <vprintfmt+0x14>
  800386:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800389:	5b                   	pop    %ebx
  80038a:	5e                   	pop    %esi
  80038b:	5f                   	pop    %edi
  80038c:	5d                   	pop    %ebp
  80038d:	c3                   	ret
  80038e:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800392:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800399:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003a0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8003a7:	b9 00 00 00 00       	mov    $0x0,%ecx
  8003ac:	8d 47 01             	lea    0x1(%edi),%eax
  8003af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8003b2:	0f b6 17             	movzbl (%edi),%edx
  8003b5:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003b8:	3c 55                	cmp    $0x55,%al
  8003ba:	0f 87 c3 02 00 00    	ja     800683 <vprintfmt+0x32b>
  8003c0:	0f b6 c0             	movzbl %al,%eax
  8003c3:	ff 24 85 40 11 80 00 	jmp    *0x801140(,%eax,4)
  8003ca:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003cd:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003d1:	eb d9                	jmp    8003ac <vprintfmt+0x54>
  8003d3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003d6:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003da:	eb d0                	jmp    8003ac <vprintfmt+0x54>
  8003dc:	0f b6 d2             	movzbl %dl,%edx
  8003df:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8003e7:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003ea:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003ed:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003f1:	0f be 17             	movsbl (%edi),%edx
  8003f4:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003f7:	83 f9 09             	cmp    $0x9,%ecx
  8003fa:	77 52                	ja     80044e <vprintfmt+0xf6>
  8003fc:	83 c7 01             	add    $0x1,%edi
  8003ff:	eb e9                	jmp    8003ea <vprintfmt+0x92>
  800401:	8b 45 14             	mov    0x14(%ebp),%eax
  800404:	8d 50 04             	lea    0x4(%eax),%edx
  800407:	89 55 14             	mov    %edx,0x14(%ebp)
  80040a:	8b 00                	mov    (%eax),%eax
  80040c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80040f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800412:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800416:	79 94                	jns    8003ac <vprintfmt+0x54>
  800418:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80041b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80041e:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800425:	eb 85                	jmp    8003ac <vprintfmt+0x54>
  800427:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80042a:	85 d2                	test   %edx,%edx
  80042c:	b8 00 00 00 00       	mov    $0x0,%eax
  800431:	0f 49 c2             	cmovns %edx,%eax
  800434:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800437:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80043a:	e9 6d ff ff ff       	jmp    8003ac <vprintfmt+0x54>
  80043f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800442:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800449:	e9 5e ff ff ff       	jmp    8003ac <vprintfmt+0x54>
  80044e:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800451:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800454:	eb bc                	jmp    800412 <vprintfmt+0xba>
  800456:	83 c1 01             	add    $0x1,%ecx
  800459:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80045c:	e9 4b ff ff ff       	jmp    8003ac <vprintfmt+0x54>
  800461:	8b 45 14             	mov    0x14(%ebp),%eax
  800464:	8d 50 04             	lea    0x4(%eax),%edx
  800467:	89 55 14             	mov    %edx,0x14(%ebp)
  80046a:	83 ec 08             	sub    $0x8,%esp
  80046d:	56                   	push   %esi
  80046e:	ff 30                	push   (%eax)
  800470:	ff d3                	call   *%ebx
  800472:	83 c4 10             	add    $0x10,%esp
  800475:	e9 a0 01 00 00       	jmp    80061a <vprintfmt+0x2c2>
  80047a:	8b 45 14             	mov    0x14(%ebp),%eax
  80047d:	8d 50 04             	lea    0x4(%eax),%edx
  800480:	89 55 14             	mov    %edx,0x14(%ebp)
  800483:	8b 10                	mov    (%eax),%edx
  800485:	89 d0                	mov    %edx,%eax
  800487:	f7 d8                	neg    %eax
  800489:	0f 48 c2             	cmovs  %edx,%eax
  80048c:	83 f8 08             	cmp    $0x8,%eax
  80048f:	7f 20                	jg     8004b1 <vprintfmt+0x159>
  800491:	8b 14 85 a0 12 80 00 	mov    0x8012a0(,%eax,4),%edx
  800498:	85 d2                	test   %edx,%edx
  80049a:	74 15                	je     8004b1 <vprintfmt+0x159>
  80049c:	52                   	push   %edx
  80049d:	68 0b 10 80 00       	push   $0x80100b
  8004a2:	56                   	push   %esi
  8004a3:	53                   	push   %ebx
  8004a4:	e8 92 fe ff ff       	call   80033b <printfmt>
  8004a9:	83 c4 10             	add    $0x10,%esp
  8004ac:	e9 69 01 00 00       	jmp    80061a <vprintfmt+0x2c2>
  8004b1:	50                   	push   %eax
  8004b2:	68 02 10 80 00       	push   $0x801002
  8004b7:	56                   	push   %esi
  8004b8:	53                   	push   %ebx
  8004b9:	e8 7d fe ff ff       	call   80033b <printfmt>
  8004be:	83 c4 10             	add    $0x10,%esp
  8004c1:	e9 54 01 00 00       	jmp    80061a <vprintfmt+0x2c2>
  8004c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8004c9:	8d 50 04             	lea    0x4(%eax),%edx
  8004cc:	89 55 14             	mov    %edx,0x14(%ebp)
  8004cf:	8b 08                	mov    (%eax),%ecx
  8004d1:	85 c9                	test   %ecx,%ecx
  8004d3:	b8 fb 0f 80 00       	mov    $0x800ffb,%eax
  8004d8:	0f 45 c1             	cmovne %ecx,%eax
  8004db:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004de:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004e2:	7e 06                	jle    8004ea <vprintfmt+0x192>
  8004e4:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004e8:	75 0b                	jne    8004f5 <vprintfmt+0x19d>
  8004ea:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004ed:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004f0:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004f3:	eb 5c                	jmp    800551 <vprintfmt+0x1f9>
  8004f5:	83 ec 08             	sub    $0x8,%esp
  8004f8:	ff 75 d0             	push   -0x30(%ebp)
  8004fb:	ff 75 cc             	push   -0x34(%ebp)
  8004fe:	e8 20 02 00 00       	call   800723 <strnlen>
  800503:	89 c2                	mov    %eax,%edx
  800505:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800508:	29 d0                	sub    %edx,%eax
  80050a:	83 c4 10             	add    $0x10,%esp
  80050d:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800511:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800514:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800517:	89 c3                	mov    %eax,%ebx
  800519:	eb 0e                	jmp    800529 <vprintfmt+0x1d1>
  80051b:	83 ec 08             	sub    $0x8,%esp
  80051e:	56                   	push   %esi
  80051f:	57                   	push   %edi
  800520:	ff 55 08             	call   *0x8(%ebp)
  800523:	83 eb 01             	sub    $0x1,%ebx
  800526:	83 c4 10             	add    $0x10,%esp
  800529:	85 db                	test   %ebx,%ebx
  80052b:	7f ee                	jg     80051b <vprintfmt+0x1c3>
  80052d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800530:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800533:	85 c0                	test   %eax,%eax
  800535:	ba 00 00 00 00       	mov    $0x0,%edx
  80053a:	0f 49 d0             	cmovns %eax,%edx
  80053d:	29 d0                	sub    %edx,%eax
  80053f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800542:	eb a6                	jmp    8004ea <vprintfmt+0x192>
  800544:	83 ec 08             	sub    $0x8,%esp
  800547:	56                   	push   %esi
  800548:	52                   	push   %edx
  800549:	ff 55 08             	call   *0x8(%ebp)
  80054c:	83 c4 10             	add    $0x10,%esp
  80054f:	89 d9                	mov    %ebx,%ecx
  800551:	8d 59 01             	lea    0x1(%ecx),%ebx
  800554:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800558:	0f be d0             	movsbl %al,%edx
  80055b:	85 d2                	test   %edx,%edx
  80055d:	74 28                	je     800587 <vprintfmt+0x22f>
  80055f:	85 ff                	test   %edi,%edi
  800561:	78 05                	js     800568 <vprintfmt+0x210>
  800563:	83 ef 01             	sub    $0x1,%edi
  800566:	78 2e                	js     800596 <vprintfmt+0x23e>
  800568:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80056c:	74 d6                	je     800544 <vprintfmt+0x1ec>
  80056e:	0f be c0             	movsbl %al,%eax
  800571:	83 e8 20             	sub    $0x20,%eax
  800574:	83 f8 5e             	cmp    $0x5e,%eax
  800577:	76 cb                	jbe    800544 <vprintfmt+0x1ec>
  800579:	83 ec 08             	sub    $0x8,%esp
  80057c:	56                   	push   %esi
  80057d:	6a 3f                	push   $0x3f
  80057f:	ff 55 08             	call   *0x8(%ebp)
  800582:	83 c4 10             	add    $0x10,%esp
  800585:	eb c8                	jmp    80054f <vprintfmt+0x1f7>
  800587:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80058a:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80058d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800590:	01 c7                	add    %eax,%edi
  800592:	29 cf                	sub    %ecx,%edi
  800594:	eb 13                	jmp    8005a9 <vprintfmt+0x251>
  800596:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800599:	eb ef                	jmp    80058a <vprintfmt+0x232>
  80059b:	83 ec 08             	sub    $0x8,%esp
  80059e:	56                   	push   %esi
  80059f:	6a 20                	push   $0x20
  8005a1:	ff d3                	call   *%ebx
  8005a3:	83 ef 01             	sub    $0x1,%edi
  8005a6:	83 c4 10             	add    $0x10,%esp
  8005a9:	85 ff                	test   %edi,%edi
  8005ab:	7f ee                	jg     80059b <vprintfmt+0x243>
  8005ad:	eb 6b                	jmp    80061a <vprintfmt+0x2c2>
  8005af:	89 ca                	mov    %ecx,%edx
  8005b1:	8d 45 14             	lea    0x14(%ebp),%eax
  8005b4:	e8 39 fd ff ff       	call   8002f2 <getint>
  8005b9:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005bc:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005bf:	85 d2                	test   %edx,%edx
  8005c1:	78 0b                	js     8005ce <vprintfmt+0x276>
  8005c3:	89 d1                	mov    %edx,%ecx
  8005c5:	89 c2                	mov    %eax,%edx
  8005c7:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005cc:	eb 32                	jmp    800600 <vprintfmt+0x2a8>
  8005ce:	83 ec 08             	sub    $0x8,%esp
  8005d1:	56                   	push   %esi
  8005d2:	6a 2d                	push   $0x2d
  8005d4:	ff d3                	call   *%ebx
  8005d6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005d9:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005dc:	f7 da                	neg    %edx
  8005de:	83 d1 00             	adc    $0x0,%ecx
  8005e1:	f7 d9                	neg    %ecx
  8005e3:	83 c4 10             	add    $0x10,%esp
  8005e6:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005eb:	eb 13                	jmp    800600 <vprintfmt+0x2a8>
  8005ed:	89 ca                	mov    %ecx,%edx
  8005ef:	8d 45 14             	lea    0x14(%ebp),%eax
  8005f2:	e8 c7 fc ff ff       	call   8002be <getuint>
  8005f7:	89 d1                	mov    %edx,%ecx
  8005f9:	89 c2                	mov    %eax,%edx
  8005fb:	bf 0a 00 00 00       	mov    $0xa,%edi
  800600:	83 ec 0c             	sub    $0xc,%esp
  800603:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800607:	50                   	push   %eax
  800608:	ff 75 e0             	push   -0x20(%ebp)
  80060b:	57                   	push   %edi
  80060c:	51                   	push   %ecx
  80060d:	52                   	push   %edx
  80060e:	89 f2                	mov    %esi,%edx
  800610:	89 d8                	mov    %ebx,%eax
  800612:	e8 fe fb ff ff       	call   800215 <printnum>
  800617:	83 c4 20             	add    $0x20,%esp
  80061a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80061d:	e9 54 fd ff ff       	jmp    800376 <vprintfmt+0x1e>
  800622:	89 ca                	mov    %ecx,%edx
  800624:	8d 45 14             	lea    0x14(%ebp),%eax
  800627:	e8 92 fc ff ff       	call   8002be <getuint>
  80062c:	89 d1                	mov    %edx,%ecx
  80062e:	89 c2                	mov    %eax,%edx
  800630:	bf 08 00 00 00       	mov    $0x8,%edi
  800635:	eb c9                	jmp    800600 <vprintfmt+0x2a8>
  800637:	83 ec 08             	sub    $0x8,%esp
  80063a:	56                   	push   %esi
  80063b:	6a 30                	push   $0x30
  80063d:	ff d3                	call   *%ebx
  80063f:	83 c4 08             	add    $0x8,%esp
  800642:	56                   	push   %esi
  800643:	6a 78                	push   $0x78
  800645:	ff d3                	call   *%ebx
  800647:	8b 45 14             	mov    0x14(%ebp),%eax
  80064a:	8d 50 04             	lea    0x4(%eax),%edx
  80064d:	89 55 14             	mov    %edx,0x14(%ebp)
  800650:	8b 10                	mov    (%eax),%edx
  800652:	b9 00 00 00 00       	mov    $0x0,%ecx
  800657:	83 c4 10             	add    $0x10,%esp
  80065a:	bf 10 00 00 00       	mov    $0x10,%edi
  80065f:	eb 9f                	jmp    800600 <vprintfmt+0x2a8>
  800661:	89 ca                	mov    %ecx,%edx
  800663:	8d 45 14             	lea    0x14(%ebp),%eax
  800666:	e8 53 fc ff ff       	call   8002be <getuint>
  80066b:	89 d1                	mov    %edx,%ecx
  80066d:	89 c2                	mov    %eax,%edx
  80066f:	bf 10 00 00 00       	mov    $0x10,%edi
  800674:	eb 8a                	jmp    800600 <vprintfmt+0x2a8>
  800676:	83 ec 08             	sub    $0x8,%esp
  800679:	56                   	push   %esi
  80067a:	6a 25                	push   $0x25
  80067c:	ff d3                	call   *%ebx
  80067e:	83 c4 10             	add    $0x10,%esp
  800681:	eb 97                	jmp    80061a <vprintfmt+0x2c2>
  800683:	83 ec 08             	sub    $0x8,%esp
  800686:	56                   	push   %esi
  800687:	6a 25                	push   $0x25
  800689:	ff d3                	call   *%ebx
  80068b:	83 c4 10             	add    $0x10,%esp
  80068e:	89 f8                	mov    %edi,%eax
  800690:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800694:	74 05                	je     80069b <vprintfmt+0x343>
  800696:	83 e8 01             	sub    $0x1,%eax
  800699:	eb f5                	jmp    800690 <vprintfmt+0x338>
  80069b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80069e:	e9 77 ff ff ff       	jmp    80061a <vprintfmt+0x2c2>

008006a3 <vsnprintf>:
  8006a3:	55                   	push   %ebp
  8006a4:	89 e5                	mov    %esp,%ebp
  8006a6:	83 ec 18             	sub    $0x18,%esp
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006af:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8006b2:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006b6:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006b9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006c0:	85 c0                	test   %eax,%eax
  8006c2:	74 26                	je     8006ea <vsnprintf+0x47>
  8006c4:	85 d2                	test   %edx,%edx
  8006c6:	7e 22                	jle    8006ea <vsnprintf+0x47>
  8006c8:	ff 75 14             	push   0x14(%ebp)
  8006cb:	ff 75 10             	push   0x10(%ebp)
  8006ce:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006d1:	50                   	push   %eax
  8006d2:	68 1e 03 80 00       	push   $0x80031e
  8006d7:	e8 7c fc ff ff       	call   800358 <vprintfmt>
  8006dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006df:	c6 00 00             	movb   $0x0,(%eax)
  8006e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006e5:	83 c4 10             	add    $0x10,%esp
  8006e8:	c9                   	leave
  8006e9:	c3                   	ret
  8006ea:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006ef:	eb f7                	jmp    8006e8 <vsnprintf+0x45>

008006f1 <snprintf>:
  8006f1:	55                   	push   %ebp
  8006f2:	89 e5                	mov    %esp,%ebp
  8006f4:	83 ec 08             	sub    $0x8,%esp
  8006f7:	8d 45 14             	lea    0x14(%ebp),%eax
  8006fa:	50                   	push   %eax
  8006fb:	ff 75 10             	push   0x10(%ebp)
  8006fe:	ff 75 0c             	push   0xc(%ebp)
  800701:	ff 75 08             	push   0x8(%ebp)
  800704:	e8 9a ff ff ff       	call   8006a3 <vsnprintf>
  800709:	c9                   	leave
  80070a:	c3                   	ret

0080070b <strlen>:
  80070b:	55                   	push   %ebp
  80070c:	89 e5                	mov    %esp,%ebp
  80070e:	8b 55 08             	mov    0x8(%ebp),%edx
  800711:	b8 00 00 00 00       	mov    $0x0,%eax
  800716:	eb 03                	jmp    80071b <strlen+0x10>
  800718:	83 c0 01             	add    $0x1,%eax
  80071b:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80071f:	75 f7                	jne    800718 <strlen+0xd>
  800721:	5d                   	pop    %ebp
  800722:	c3                   	ret

00800723 <strnlen>:
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800729:	8b 55 0c             	mov    0xc(%ebp),%edx
  80072c:	b8 00 00 00 00       	mov    $0x0,%eax
  800731:	eb 03                	jmp    800736 <strnlen+0x13>
  800733:	83 c0 01             	add    $0x1,%eax
  800736:	39 d0                	cmp    %edx,%eax
  800738:	74 08                	je     800742 <strnlen+0x1f>
  80073a:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80073e:	75 f3                	jne    800733 <strnlen+0x10>
  800740:	89 c2                	mov    %eax,%edx
  800742:	89 d0                	mov    %edx,%eax
  800744:	5d                   	pop    %ebp
  800745:	c3                   	ret

00800746 <strcpy>:
  800746:	55                   	push   %ebp
  800747:	89 e5                	mov    %esp,%ebp
  800749:	53                   	push   %ebx
  80074a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80074d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800750:	b8 00 00 00 00       	mov    $0x0,%eax
  800755:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800759:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80075c:	83 c0 01             	add    $0x1,%eax
  80075f:	84 d2                	test   %dl,%dl
  800761:	75 f2                	jne    800755 <strcpy+0xf>
  800763:	89 c8                	mov    %ecx,%eax
  800765:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800768:	c9                   	leave
  800769:	c3                   	ret

0080076a <strcat>:
  80076a:	55                   	push   %ebp
  80076b:	89 e5                	mov    %esp,%ebp
  80076d:	53                   	push   %ebx
  80076e:	83 ec 10             	sub    $0x10,%esp
  800771:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800774:	53                   	push   %ebx
  800775:	e8 91 ff ff ff       	call   80070b <strlen>
  80077a:	83 c4 08             	add    $0x8,%esp
  80077d:	ff 75 0c             	push   0xc(%ebp)
  800780:	01 d8                	add    %ebx,%eax
  800782:	50                   	push   %eax
  800783:	e8 be ff ff ff       	call   800746 <strcpy>
  800788:	89 d8                	mov    %ebx,%eax
  80078a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80078d:	c9                   	leave
  80078e:	c3                   	ret

0080078f <strncpy>:
  80078f:	55                   	push   %ebp
  800790:	89 e5                	mov    %esp,%ebp
  800792:	56                   	push   %esi
  800793:	53                   	push   %ebx
  800794:	8b 75 08             	mov    0x8(%ebp),%esi
  800797:	8b 55 0c             	mov    0xc(%ebp),%edx
  80079a:	89 f3                	mov    %esi,%ebx
  80079c:	03 5d 10             	add    0x10(%ebp),%ebx
  80079f:	89 f0                	mov    %esi,%eax
  8007a1:	eb 0f                	jmp    8007b2 <strncpy+0x23>
  8007a3:	83 c0 01             	add    $0x1,%eax
  8007a6:	0f b6 0a             	movzbl (%edx),%ecx
  8007a9:	88 48 ff             	mov    %cl,-0x1(%eax)
  8007ac:	80 f9 01             	cmp    $0x1,%cl
  8007af:	83 da ff             	sbb    $0xffffffff,%edx
  8007b2:	39 d8                	cmp    %ebx,%eax
  8007b4:	75 ed                	jne    8007a3 <strncpy+0x14>
  8007b6:	89 f0                	mov    %esi,%eax
  8007b8:	5b                   	pop    %ebx
  8007b9:	5e                   	pop    %esi
  8007ba:	5d                   	pop    %ebp
  8007bb:	c3                   	ret

008007bc <strlcpy>:
  8007bc:	55                   	push   %ebp
  8007bd:	89 e5                	mov    %esp,%ebp
  8007bf:	56                   	push   %esi
  8007c0:	53                   	push   %ebx
  8007c1:	8b 75 08             	mov    0x8(%ebp),%esi
  8007c4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007c7:	8b 55 10             	mov    0x10(%ebp),%edx
  8007ca:	89 f0                	mov    %esi,%eax
  8007cc:	85 d2                	test   %edx,%edx
  8007ce:	74 21                	je     8007f1 <strlcpy+0x35>
  8007d0:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007d4:	89 f2                	mov    %esi,%edx
  8007d6:	eb 09                	jmp    8007e1 <strlcpy+0x25>
  8007d8:	83 c1 01             	add    $0x1,%ecx
  8007db:	83 c2 01             	add    $0x1,%edx
  8007de:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007e1:	39 c2                	cmp    %eax,%edx
  8007e3:	74 09                	je     8007ee <strlcpy+0x32>
  8007e5:	0f b6 19             	movzbl (%ecx),%ebx
  8007e8:	84 db                	test   %bl,%bl
  8007ea:	75 ec                	jne    8007d8 <strlcpy+0x1c>
  8007ec:	89 d0                	mov    %edx,%eax
  8007ee:	c6 00 00             	movb   $0x0,(%eax)
  8007f1:	29 f0                	sub    %esi,%eax
  8007f3:	5b                   	pop    %ebx
  8007f4:	5e                   	pop    %esi
  8007f5:	5d                   	pop    %ebp
  8007f6:	c3                   	ret

008007f7 <strcmp>:
  8007f7:	55                   	push   %ebp
  8007f8:	89 e5                	mov    %esp,%ebp
  8007fa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800800:	eb 06                	jmp    800808 <strcmp+0x11>
  800802:	83 c1 01             	add    $0x1,%ecx
  800805:	83 c2 01             	add    $0x1,%edx
  800808:	0f b6 01             	movzbl (%ecx),%eax
  80080b:	84 c0                	test   %al,%al
  80080d:	74 04                	je     800813 <strcmp+0x1c>
  80080f:	3a 02                	cmp    (%edx),%al
  800811:	74 ef                	je     800802 <strcmp+0xb>
  800813:	0f b6 c0             	movzbl %al,%eax
  800816:	0f b6 12             	movzbl (%edx),%edx
  800819:	29 d0                	sub    %edx,%eax
  80081b:	5d                   	pop    %ebp
  80081c:	c3                   	ret

0080081d <strncmp>:
  80081d:	55                   	push   %ebp
  80081e:	89 e5                	mov    %esp,%ebp
  800820:	53                   	push   %ebx
  800821:	8b 45 08             	mov    0x8(%ebp),%eax
  800824:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800827:	8b 55 10             	mov    0x10(%ebp),%edx
  80082a:	eb 09                	jmp    800835 <strncmp+0x18>
  80082c:	83 ea 01             	sub    $0x1,%edx
  80082f:	83 c0 01             	add    $0x1,%eax
  800832:	83 c1 01             	add    $0x1,%ecx
  800835:	85 d2                	test   %edx,%edx
  800837:	74 18                	je     800851 <strncmp+0x34>
  800839:	0f b6 18             	movzbl (%eax),%ebx
  80083c:	84 db                	test   %bl,%bl
  80083e:	74 04                	je     800844 <strncmp+0x27>
  800840:	3a 19                	cmp    (%ecx),%bl
  800842:	74 e8                	je     80082c <strncmp+0xf>
  800844:	0f b6 00             	movzbl (%eax),%eax
  800847:	0f b6 11             	movzbl (%ecx),%edx
  80084a:	29 d0                	sub    %edx,%eax
  80084c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80084f:	c9                   	leave
  800850:	c3                   	ret
  800851:	b8 00 00 00 00       	mov    $0x0,%eax
  800856:	eb f4                	jmp    80084c <strncmp+0x2f>

00800858 <strchr>:
  800858:	55                   	push   %ebp
  800859:	89 e5                	mov    %esp,%ebp
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800862:	eb 03                	jmp    800867 <strchr+0xf>
  800864:	83 c0 01             	add    $0x1,%eax
  800867:	0f b6 10             	movzbl (%eax),%edx
  80086a:	84 d2                	test   %dl,%dl
  80086c:	74 06                	je     800874 <strchr+0x1c>
  80086e:	38 ca                	cmp    %cl,%dl
  800870:	75 f2                	jne    800864 <strchr+0xc>
  800872:	eb 05                	jmp    800879 <strchr+0x21>
  800874:	b8 00 00 00 00       	mov    $0x0,%eax
  800879:	5d                   	pop    %ebp
  80087a:	c3                   	ret

0080087b <strfind>:
  80087b:	55                   	push   %ebp
  80087c:	89 e5                	mov    %esp,%ebp
  80087e:	8b 45 08             	mov    0x8(%ebp),%eax
  800881:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800885:	0f b6 10             	movzbl (%eax),%edx
  800888:	38 ca                	cmp    %cl,%dl
  80088a:	74 09                	je     800895 <strfind+0x1a>
  80088c:	84 d2                	test   %dl,%dl
  80088e:	74 05                	je     800895 <strfind+0x1a>
  800890:	83 c0 01             	add    $0x1,%eax
  800893:	eb f0                	jmp    800885 <strfind+0xa>
  800895:	5d                   	pop    %ebp
  800896:	c3                   	ret

00800897 <memset>:
  800897:	55                   	push   %ebp
  800898:	89 e5                	mov    %esp,%ebp
  80089a:	57                   	push   %edi
  80089b:	8b 55 08             	mov    0x8(%ebp),%edx
  80089e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008a1:	85 c9                	test   %ecx,%ecx
  8008a3:	74 24                	je     8008c9 <memset+0x32>
  8008a5:	89 d0                	mov    %edx,%eax
  8008a7:	09 c8                	or     %ecx,%eax
  8008a9:	a8 03                	test   $0x3,%al
  8008ab:	75 14                	jne    8008c1 <memset+0x2a>
  8008ad:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8008b1:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008b7:	c1 e9 02             	shr    $0x2,%ecx
  8008ba:	89 d7                	mov    %edx,%edi
  8008bc:	fc                   	cld
  8008bd:	f3 ab                	rep stos %eax,%es:(%edi)
  8008bf:	eb 08                	jmp    8008c9 <memset+0x32>
  8008c1:	89 d7                	mov    %edx,%edi
  8008c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008c6:	fc                   	cld
  8008c7:	f3 aa                	rep stos %al,%es:(%edi)
  8008c9:	89 d0                	mov    %edx,%eax
  8008cb:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008ce:	c9                   	leave
  8008cf:	c3                   	ret

008008d0 <memmove>:
  8008d0:	55                   	push   %ebp
  8008d1:	89 e5                	mov    %esp,%ebp
  8008d3:	57                   	push   %edi
  8008d4:	56                   	push   %esi
  8008d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d8:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008db:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008de:	39 c6                	cmp    %eax,%esi
  8008e0:	73 32                	jae    800914 <memmove+0x44>
  8008e2:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008e5:	39 d0                	cmp    %edx,%eax
  8008e7:	73 2b                	jae    800914 <memmove+0x44>
  8008e9:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008ec:	89 fe                	mov    %edi,%esi
  8008ee:	09 ce                	or     %ecx,%esi
  8008f0:	09 d6                	or     %edx,%esi
  8008f2:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008f8:	75 0e                	jne    800908 <memmove+0x38>
  8008fa:	83 ef 04             	sub    $0x4,%edi
  8008fd:	8d 72 fc             	lea    -0x4(%edx),%esi
  800900:	c1 e9 02             	shr    $0x2,%ecx
  800903:	fd                   	std
  800904:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800906:	eb 09                	jmp    800911 <memmove+0x41>
  800908:	83 ef 01             	sub    $0x1,%edi
  80090b:	8d 72 ff             	lea    -0x1(%edx),%esi
  80090e:	fd                   	std
  80090f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800911:	fc                   	cld
  800912:	eb 1a                	jmp    80092e <memmove+0x5e>
  800914:	89 c2                	mov    %eax,%edx
  800916:	09 ca                	or     %ecx,%edx
  800918:	09 f2                	or     %esi,%edx
  80091a:	f6 c2 03             	test   $0x3,%dl
  80091d:	75 0a                	jne    800929 <memmove+0x59>
  80091f:	c1 e9 02             	shr    $0x2,%ecx
  800922:	89 c7                	mov    %eax,%edi
  800924:	fc                   	cld
  800925:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800927:	eb 05                	jmp    80092e <memmove+0x5e>
  800929:	89 c7                	mov    %eax,%edi
  80092b:	fc                   	cld
  80092c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80092e:	5e                   	pop    %esi
  80092f:	5f                   	pop    %edi
  800930:	5d                   	pop    %ebp
  800931:	c3                   	ret

00800932 <memcpy>:
  800932:	55                   	push   %ebp
  800933:	89 e5                	mov    %esp,%ebp
  800935:	83 ec 0c             	sub    $0xc,%esp
  800938:	ff 75 10             	push   0x10(%ebp)
  80093b:	ff 75 0c             	push   0xc(%ebp)
  80093e:	ff 75 08             	push   0x8(%ebp)
  800941:	e8 8a ff ff ff       	call   8008d0 <memmove>
  800946:	c9                   	leave
  800947:	c3                   	ret

00800948 <memcmp>:
  800948:	55                   	push   %ebp
  800949:	89 e5                	mov    %esp,%ebp
  80094b:	56                   	push   %esi
  80094c:	53                   	push   %ebx
  80094d:	8b 45 08             	mov    0x8(%ebp),%eax
  800950:	8b 55 0c             	mov    0xc(%ebp),%edx
  800953:	89 c6                	mov    %eax,%esi
  800955:	03 75 10             	add    0x10(%ebp),%esi
  800958:	eb 06                	jmp    800960 <memcmp+0x18>
  80095a:	83 c0 01             	add    $0x1,%eax
  80095d:	83 c2 01             	add    $0x1,%edx
  800960:	39 f0                	cmp    %esi,%eax
  800962:	74 14                	je     800978 <memcmp+0x30>
  800964:	0f b6 08             	movzbl (%eax),%ecx
  800967:	0f b6 1a             	movzbl (%edx),%ebx
  80096a:	38 d9                	cmp    %bl,%cl
  80096c:	74 ec                	je     80095a <memcmp+0x12>
  80096e:	0f b6 c1             	movzbl %cl,%eax
  800971:	0f b6 db             	movzbl %bl,%ebx
  800974:	29 d8                	sub    %ebx,%eax
  800976:	eb 05                	jmp    80097d <memcmp+0x35>
  800978:	b8 00 00 00 00       	mov    $0x0,%eax
  80097d:	5b                   	pop    %ebx
  80097e:	5e                   	pop    %esi
  80097f:	5d                   	pop    %ebp
  800980:	c3                   	ret

00800981 <memfind>:
  800981:	55                   	push   %ebp
  800982:	89 e5                	mov    %esp,%ebp
  800984:	8b 45 08             	mov    0x8(%ebp),%eax
  800987:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80098a:	89 c2                	mov    %eax,%edx
  80098c:	03 55 10             	add    0x10(%ebp),%edx
  80098f:	eb 03                	jmp    800994 <memfind+0x13>
  800991:	83 c0 01             	add    $0x1,%eax
  800994:	39 d0                	cmp    %edx,%eax
  800996:	73 04                	jae    80099c <memfind+0x1b>
  800998:	38 08                	cmp    %cl,(%eax)
  80099a:	75 f5                	jne    800991 <memfind+0x10>
  80099c:	5d                   	pop    %ebp
  80099d:	c3                   	ret

0080099e <strtol>:
  80099e:	55                   	push   %ebp
  80099f:	89 e5                	mov    %esp,%ebp
  8009a1:	57                   	push   %edi
  8009a2:	56                   	push   %esi
  8009a3:	53                   	push   %ebx
  8009a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8009a7:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8009aa:	eb 03                	jmp    8009af <strtol+0x11>
  8009ac:	83 c2 01             	add    $0x1,%edx
  8009af:	0f b6 02             	movzbl (%edx),%eax
  8009b2:	3c 20                	cmp    $0x20,%al
  8009b4:	74 f6                	je     8009ac <strtol+0xe>
  8009b6:	3c 09                	cmp    $0x9,%al
  8009b8:	74 f2                	je     8009ac <strtol+0xe>
  8009ba:	3c 2b                	cmp    $0x2b,%al
  8009bc:	74 2a                	je     8009e8 <strtol+0x4a>
  8009be:	bf 00 00 00 00       	mov    $0x0,%edi
  8009c3:	3c 2d                	cmp    $0x2d,%al
  8009c5:	74 2b                	je     8009f2 <strtol+0x54>
  8009c7:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009cd:	75 0f                	jne    8009de <strtol+0x40>
  8009cf:	80 3a 30             	cmpb   $0x30,(%edx)
  8009d2:	74 28                	je     8009fc <strtol+0x5e>
  8009d4:	85 db                	test   %ebx,%ebx
  8009d6:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009db:	0f 44 d8             	cmove  %eax,%ebx
  8009de:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009e3:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009e6:	eb 46                	jmp    800a2e <strtol+0x90>
  8009e8:	83 c2 01             	add    $0x1,%edx
  8009eb:	bf 00 00 00 00       	mov    $0x0,%edi
  8009f0:	eb d5                	jmp    8009c7 <strtol+0x29>
  8009f2:	83 c2 01             	add    $0x1,%edx
  8009f5:	bf 01 00 00 00       	mov    $0x1,%edi
  8009fa:	eb cb                	jmp    8009c7 <strtol+0x29>
  8009fc:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800a00:	74 0e                	je     800a10 <strtol+0x72>
  800a02:	85 db                	test   %ebx,%ebx
  800a04:	75 d8                	jne    8009de <strtol+0x40>
  800a06:	83 c2 01             	add    $0x1,%edx
  800a09:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a0e:	eb ce                	jmp    8009de <strtol+0x40>
  800a10:	83 c2 02             	add    $0x2,%edx
  800a13:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a18:	eb c4                	jmp    8009de <strtol+0x40>
  800a1a:	0f be c0             	movsbl %al,%eax
  800a1d:	83 e8 30             	sub    $0x30,%eax
  800a20:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a23:	7d 3a                	jge    800a5f <strtol+0xc1>
  800a25:	83 c2 01             	add    $0x1,%edx
  800a28:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a2c:	01 c1                	add    %eax,%ecx
  800a2e:	0f b6 02             	movzbl (%edx),%eax
  800a31:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a34:	89 f3                	mov    %esi,%ebx
  800a36:	80 fb 09             	cmp    $0x9,%bl
  800a39:	76 df                	jbe    800a1a <strtol+0x7c>
  800a3b:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a3e:	89 f3                	mov    %esi,%ebx
  800a40:	80 fb 19             	cmp    $0x19,%bl
  800a43:	77 08                	ja     800a4d <strtol+0xaf>
  800a45:	0f be c0             	movsbl %al,%eax
  800a48:	83 e8 57             	sub    $0x57,%eax
  800a4b:	eb d3                	jmp    800a20 <strtol+0x82>
  800a4d:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a50:	89 f3                	mov    %esi,%ebx
  800a52:	80 fb 19             	cmp    $0x19,%bl
  800a55:	77 08                	ja     800a5f <strtol+0xc1>
  800a57:	0f be c0             	movsbl %al,%eax
  800a5a:	83 e8 37             	sub    $0x37,%eax
  800a5d:	eb c1                	jmp    800a20 <strtol+0x82>
  800a5f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a63:	74 05                	je     800a6a <strtol+0xcc>
  800a65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a68:	89 10                	mov    %edx,(%eax)
  800a6a:	89 c8                	mov    %ecx,%eax
  800a6c:	f7 d8                	neg    %eax
  800a6e:	85 ff                	test   %edi,%edi
  800a70:	0f 45 c8             	cmovne %eax,%ecx
  800a73:	89 c8                	mov    %ecx,%eax
  800a75:	5b                   	pop    %ebx
  800a76:	5e                   	pop    %esi
  800a77:	5f                   	pop    %edi
  800a78:	5d                   	pop    %ebp
  800a79:	c3                   	ret

00800a7a <syscall>:
  800a7a:	55                   	push   %ebp
  800a7b:	89 e5                	mov    %esp,%ebp
  800a7d:	57                   	push   %edi
  800a7e:	56                   	push   %esi
  800a7f:	53                   	push   %ebx
  800a80:	83 ec 1c             	sub    $0x1c,%esp
  800a83:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a86:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a89:	89 ca                	mov    %ecx,%edx
  800a8b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a8e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a91:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a94:	8b 75 14             	mov    0x14(%ebp),%esi
  800a97:	cd 30                	int    $0x30
  800a99:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9d:	74 04                	je     800aa3 <syscall+0x29>
  800a9f:	85 c0                	test   %eax,%eax
  800aa1:	7f 08                	jg     800aab <syscall+0x31>
  800aa3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800aa6:	5b                   	pop    %ebx
  800aa7:	5e                   	pop    %esi
  800aa8:	5f                   	pop    %edi
  800aa9:	5d                   	pop    %ebp
  800aaa:	c3                   	ret
  800aab:	83 ec 0c             	sub    $0xc,%esp
  800aae:	50                   	push   %eax
  800aaf:	ff 75 e0             	push   -0x20(%ebp)
  800ab2:	68 a1 10 80 00       	push   $0x8010a1
  800ab7:	6a 1e                	push   $0x1e
  800ab9:	68 be 10 80 00       	push   $0x8010be
  800abe:	e8 63 f6 ff ff       	call   800126 <_panic>

00800ac3 <sys_cputs>:
  800ac3:	55                   	push   %ebp
  800ac4:	89 e5                	mov    %esp,%ebp
  800ac6:	83 ec 08             	sub    $0x8,%esp
  800ac9:	6a 00                	push   $0x0
  800acb:	6a 00                	push   $0x0
  800acd:	6a 00                	push   $0x0
  800acf:	ff 75 0c             	push   0xc(%ebp)
  800ad2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ad5:	ba 00 00 00 00       	mov    $0x0,%edx
  800ada:	b8 00 00 00 00       	mov    $0x0,%eax
  800adf:	e8 96 ff ff ff       	call   800a7a <syscall>
  800ae4:	83 c4 10             	add    $0x10,%esp
  800ae7:	c9                   	leave
  800ae8:	c3                   	ret

00800ae9 <sys_cgetc>:
  800ae9:	55                   	push   %ebp
  800aea:	89 e5                	mov    %esp,%ebp
  800aec:	83 ec 08             	sub    $0x8,%esp
  800aef:	6a 00                	push   $0x0
  800af1:	6a 00                	push   $0x0
  800af3:	6a 00                	push   $0x0
  800af5:	6a 00                	push   $0x0
  800af7:	b9 00 00 00 00       	mov    $0x0,%ecx
  800afc:	ba 00 00 00 00       	mov    $0x0,%edx
  800b01:	b8 01 00 00 00       	mov    $0x1,%eax
  800b06:	e8 6f ff ff ff       	call   800a7a <syscall>
  800b0b:	c9                   	leave
  800b0c:	c3                   	ret

00800b0d <sys_env_destroy>:
  800b0d:	55                   	push   %ebp
  800b0e:	89 e5                	mov    %esp,%ebp
  800b10:	83 ec 08             	sub    $0x8,%esp
  800b13:	6a 00                	push   $0x0
  800b15:	6a 00                	push   $0x0
  800b17:	6a 00                	push   $0x0
  800b19:	6a 00                	push   $0x0
  800b1b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b1e:	ba 01 00 00 00       	mov    $0x1,%edx
  800b23:	b8 03 00 00 00       	mov    $0x3,%eax
  800b28:	e8 4d ff ff ff       	call   800a7a <syscall>
  800b2d:	c9                   	leave
  800b2e:	c3                   	ret

00800b2f <sys_getenvid>:
  800b2f:	55                   	push   %ebp
  800b30:	89 e5                	mov    %esp,%ebp
  800b32:	83 ec 08             	sub    $0x8,%esp
  800b35:	6a 00                	push   $0x0
  800b37:	6a 00                	push   $0x0
  800b39:	6a 00                	push   $0x0
  800b3b:	6a 00                	push   $0x0
  800b3d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b42:	ba 00 00 00 00       	mov    $0x0,%edx
  800b47:	b8 02 00 00 00       	mov    $0x2,%eax
  800b4c:	e8 29 ff ff ff       	call   800a7a <syscall>
  800b51:	c9                   	leave
  800b52:	c3                   	ret

00800b53 <sys_yield>:
  800b53:	55                   	push   %ebp
  800b54:	89 e5                	mov    %esp,%ebp
  800b56:	83 ec 08             	sub    $0x8,%esp
  800b59:	6a 00                	push   $0x0
  800b5b:	6a 00                	push   $0x0
  800b5d:	6a 00                	push   $0x0
  800b5f:	6a 00                	push   $0x0
  800b61:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b66:	ba 00 00 00 00       	mov    $0x0,%edx
  800b6b:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b70:	e8 05 ff ff ff       	call   800a7a <syscall>
  800b75:	83 c4 10             	add    $0x10,%esp
  800b78:	c9                   	leave
  800b79:	c3                   	ret

00800b7a <sys_page_alloc>:
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
  800b7d:	83 ec 08             	sub    $0x8,%esp
  800b80:	6a 00                	push   $0x0
  800b82:	6a 00                	push   $0x0
  800b84:	ff 75 10             	push   0x10(%ebp)
  800b87:	ff 75 0c             	push   0xc(%ebp)
  800b8a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8d:	ba 01 00 00 00       	mov    $0x1,%edx
  800b92:	b8 04 00 00 00       	mov    $0x4,%eax
  800b97:	e8 de fe ff ff       	call   800a7a <syscall>
  800b9c:	c9                   	leave
  800b9d:	c3                   	ret

00800b9e <sys_page_map>:
  800b9e:	55                   	push   %ebp
  800b9f:	89 e5                	mov    %esp,%ebp
  800ba1:	83 ec 08             	sub    $0x8,%esp
  800ba4:	ff 75 18             	push   0x18(%ebp)
  800ba7:	ff 75 14             	push   0x14(%ebp)
  800baa:	ff 75 10             	push   0x10(%ebp)
  800bad:	ff 75 0c             	push   0xc(%ebp)
  800bb0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bb3:	ba 01 00 00 00       	mov    $0x1,%edx
  800bb8:	b8 05 00 00 00       	mov    $0x5,%eax
  800bbd:	e8 b8 fe ff ff       	call   800a7a <syscall>
  800bc2:	c9                   	leave
  800bc3:	c3                   	ret

00800bc4 <sys_page_unmap>:
  800bc4:	55                   	push   %ebp
  800bc5:	89 e5                	mov    %esp,%ebp
  800bc7:	83 ec 08             	sub    $0x8,%esp
  800bca:	6a 00                	push   $0x0
  800bcc:	6a 00                	push   $0x0
  800bce:	6a 00                	push   $0x0
  800bd0:	ff 75 0c             	push   0xc(%ebp)
  800bd3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd6:	ba 01 00 00 00       	mov    $0x1,%edx
  800bdb:	b8 06 00 00 00       	mov    $0x6,%eax
  800be0:	e8 95 fe ff ff       	call   800a7a <syscall>
  800be5:	c9                   	leave
  800be6:	c3                   	ret

00800be7 <sys_env_set_status>:
  800be7:	55                   	push   %ebp
  800be8:	89 e5                	mov    %esp,%ebp
  800bea:	83 ec 08             	sub    $0x8,%esp
  800bed:	6a 00                	push   $0x0
  800bef:	6a 00                	push   $0x0
  800bf1:	6a 00                	push   $0x0
  800bf3:	ff 75 0c             	push   0xc(%ebp)
  800bf6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf9:	ba 01 00 00 00       	mov    $0x1,%edx
  800bfe:	b8 08 00 00 00       	mov    $0x8,%eax
  800c03:	e8 72 fe ff ff       	call   800a7a <syscall>
  800c08:	c9                   	leave
  800c09:	c3                   	ret

00800c0a <sys_env_set_pgfault_upcall>:
  800c0a:	55                   	push   %ebp
  800c0b:	89 e5                	mov    %esp,%ebp
  800c0d:	83 ec 08             	sub    $0x8,%esp
  800c10:	6a 00                	push   $0x0
  800c12:	6a 00                	push   $0x0
  800c14:	6a 00                	push   $0x0
  800c16:	ff 75 0c             	push   0xc(%ebp)
  800c19:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c1c:	ba 01 00 00 00       	mov    $0x1,%edx
  800c21:	b8 09 00 00 00       	mov    $0x9,%eax
  800c26:	e8 4f fe ff ff       	call   800a7a <syscall>
  800c2b:	c9                   	leave
  800c2c:	c3                   	ret

00800c2d <sys_ipc_try_send>:
  800c2d:	55                   	push   %ebp
  800c2e:	89 e5                	mov    %esp,%ebp
  800c30:	83 ec 08             	sub    $0x8,%esp
  800c33:	6a 00                	push   $0x0
  800c35:	ff 75 14             	push   0x14(%ebp)
  800c38:	ff 75 10             	push   0x10(%ebp)
  800c3b:	ff 75 0c             	push   0xc(%ebp)
  800c3e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c41:	ba 00 00 00 00       	mov    $0x0,%edx
  800c46:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c4b:	e8 2a fe ff ff       	call   800a7a <syscall>
  800c50:	c9                   	leave
  800c51:	c3                   	ret

00800c52 <sys_ipc_recv>:
  800c52:	55                   	push   %ebp
  800c53:	89 e5                	mov    %esp,%ebp
  800c55:	83 ec 08             	sub    $0x8,%esp
  800c58:	6a 00                	push   $0x0
  800c5a:	6a 00                	push   $0x0
  800c5c:	6a 00                	push   $0x0
  800c5e:	6a 00                	push   $0x0
  800c60:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c63:	ba 01 00 00 00       	mov    $0x1,%edx
  800c68:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c6d:	e8 08 fe ff ff       	call   800a7a <syscall>
  800c72:	c9                   	leave
  800c73:	c3                   	ret

00800c74 <sys_env_get_priority>:
  800c74:	55                   	push   %ebp
  800c75:	89 e5                	mov    %esp,%ebp
  800c77:	83 ec 08             	sub    $0x8,%esp
  800c7a:	6a 00                	push   $0x0
  800c7c:	6a 00                	push   $0x0
  800c7e:	6a 00                	push   $0x0
  800c80:	6a 00                	push   $0x0
  800c82:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c85:	ba 00 00 00 00       	mov    $0x0,%edx
  800c8a:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c8f:	e8 e6 fd ff ff       	call   800a7a <syscall>
  800c94:	c9                   	leave
  800c95:	c3                   	ret

00800c96 <sys_env_set_priority>:
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
  800c99:	83 ec 08             	sub    $0x8,%esp
  800c9c:	6a 00                	push   $0x0
  800c9e:	6a 00                	push   $0x0
  800ca0:	6a 00                	push   $0x0
  800ca2:	ff 75 0c             	push   0xc(%ebp)
  800ca5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ca8:	ba 00 00 00 00       	mov    $0x0,%edx
  800cad:	b8 0e 00 00 00       	mov    $0xe,%eax
  800cb2:	e8 c3 fd ff ff       	call   800a7a <syscall>
  800cb7:	c9                   	leave
  800cb8:	c3                   	ret

00800cb9 <set_pgfault_handler>:
  800cb9:	55                   	push   %ebp
  800cba:	89 e5                	mov    %esp,%ebp
  800cbc:	83 ec 08             	sub    $0x8,%esp
  800cbf:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  800cc6:	74 0a                	je     800cd2 <set_pgfault_handler+0x19>
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	a3 08 20 80 00       	mov    %eax,0x802008
  800cd0:	c9                   	leave
  800cd1:	c3                   	ret
  800cd2:	83 ec 04             	sub    $0x4,%esp
  800cd5:	6a 07                	push   $0x7
  800cd7:	68 00 f0 bf ee       	push   $0xeebff000
  800cdc:	6a 00                	push   $0x0
  800cde:	e8 97 fe ff ff       	call   800b7a <sys_page_alloc>
  800ce3:	83 c4 10             	add    $0x10,%esp
  800ce6:	85 c0                	test   %eax,%eax
  800ce8:	78 e6                	js     800cd0 <set_pgfault_handler+0x17>
  800cea:	83 ec 08             	sub    $0x8,%esp
  800ced:	68 02 0d 80 00       	push   $0x800d02
  800cf2:	6a 00                	push   $0x0
  800cf4:	e8 11 ff ff ff       	call   800c0a <sys_env_set_pgfault_upcall>
  800cf9:	83 c4 10             	add    $0x10,%esp
  800cfc:	85 c0                	test   %eax,%eax
  800cfe:	79 c8                	jns    800cc8 <set_pgfault_handler+0xf>
  800d00:	eb ce                	jmp    800cd0 <set_pgfault_handler+0x17>

00800d02 <_pgfault_upcall>:
  800d02:	54                   	push   %esp
  800d03:	a1 08 20 80 00       	mov    0x802008,%eax
  800d08:	ff d0                	call   *%eax
  800d0a:	83 c4 04             	add    $0x4,%esp
  800d0d:	8b 44 24 28          	mov    0x28(%esp),%eax
  800d11:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  800d15:	83 eb 04             	sub    $0x4,%ebx
  800d18:	89 03                	mov    %eax,(%ebx)
  800d1a:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  800d1e:	58                   	pop    %eax
  800d1f:	58                   	pop    %eax
  800d20:	61                   	popa
  800d21:	83 c4 04             	add    $0x4,%esp
  800d24:	9d                   	popf
  800d25:	5c                   	pop    %esp
  800d26:	c3                   	ret
  800d27:	66 90                	xchg   %ax,%ax
  800d29:	66 90                	xchg   %ax,%ax
  800d2b:	66 90                	xchg   %ax,%ax
  800d2d:	66 90                	xchg   %ax,%ax
  800d2f:	90                   	nop

00800d30 <__udivdi3>:
  800d30:	f3 0f 1e fb          	endbr32
  800d34:	55                   	push   %ebp
  800d35:	89 e5                	mov    %esp,%ebp
  800d37:	57                   	push   %edi
  800d38:	56                   	push   %esi
  800d39:	53                   	push   %ebx
  800d3a:	83 ec 1c             	sub    $0x1c,%esp
  800d3d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800d40:	8b 45 14             	mov    0x14(%ebp),%eax
  800d43:	8b 75 0c             	mov    0xc(%ebp),%esi
  800d46:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800d49:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800d4c:	85 c0                	test   %eax,%eax
  800d4e:	75 20                	jne    800d70 <__udivdi3+0x40>
  800d50:	39 de                	cmp    %ebx,%esi
  800d52:	73 54                	jae    800da8 <__udivdi3+0x78>
  800d54:	89 f8                	mov    %edi,%eax
  800d56:	31 ff                	xor    %edi,%edi
  800d58:	89 f2                	mov    %esi,%edx
  800d5a:	f7 f3                	div    %ebx
  800d5c:	89 fa                	mov    %edi,%edx
  800d5e:	83 c4 1c             	add    $0x1c,%esp
  800d61:	5b                   	pop    %ebx
  800d62:	5e                   	pop    %esi
  800d63:	5f                   	pop    %edi
  800d64:	5d                   	pop    %ebp
  800d65:	c3                   	ret
  800d66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d6d:	00 
  800d6e:	66 90                	xchg   %ax,%ax
  800d70:	39 c6                	cmp    %eax,%esi
  800d72:	73 14                	jae    800d88 <__udivdi3+0x58>
  800d74:	31 ff                	xor    %edi,%edi
  800d76:	31 c0                	xor    %eax,%eax
  800d78:	89 fa                	mov    %edi,%edx
  800d7a:	83 c4 1c             	add    $0x1c,%esp
  800d7d:	5b                   	pop    %ebx
  800d7e:	5e                   	pop    %esi
  800d7f:	5f                   	pop    %edi
  800d80:	5d                   	pop    %ebp
  800d81:	c3                   	ret
  800d82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d88:	0f bd f8             	bsr    %eax,%edi
  800d8b:	83 f7 1f             	xor    $0x1f,%edi
  800d8e:	75 48                	jne    800dd8 <__udivdi3+0xa8>
  800d90:	39 f0                	cmp    %esi,%eax
  800d92:	72 07                	jb     800d9b <__udivdi3+0x6b>
  800d94:	31 c0                	xor    %eax,%eax
  800d96:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d99:	72 dd                	jb     800d78 <__udivdi3+0x48>
  800d9b:	b8 01 00 00 00       	mov    $0x1,%eax
  800da0:	eb d6                	jmp    800d78 <__udivdi3+0x48>
  800da2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800da8:	89 d9                	mov    %ebx,%ecx
  800daa:	85 db                	test   %ebx,%ebx
  800dac:	75 0b                	jne    800db9 <__udivdi3+0x89>
  800dae:	b8 01 00 00 00       	mov    $0x1,%eax
  800db3:	31 d2                	xor    %edx,%edx
  800db5:	f7 f3                	div    %ebx
  800db7:	89 c1                	mov    %eax,%ecx
  800db9:	31 d2                	xor    %edx,%edx
  800dbb:	89 f0                	mov    %esi,%eax
  800dbd:	f7 f1                	div    %ecx
  800dbf:	89 c6                	mov    %eax,%esi
  800dc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800dc4:	89 f7                	mov    %esi,%edi
  800dc6:	f7 f1                	div    %ecx
  800dc8:	89 fa                	mov    %edi,%edx
  800dca:	83 c4 1c             	add    $0x1c,%esp
  800dcd:	5b                   	pop    %ebx
  800dce:	5e                   	pop    %esi
  800dcf:	5f                   	pop    %edi
  800dd0:	5d                   	pop    %ebp
  800dd1:	c3                   	ret
  800dd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800dd8:	89 f9                	mov    %edi,%ecx
  800dda:	ba 20 00 00 00       	mov    $0x20,%edx
  800ddf:	29 fa                	sub    %edi,%edx
  800de1:	d3 e0                	shl    %cl,%eax
  800de3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800de6:	89 d1                	mov    %edx,%ecx
  800de8:	89 d8                	mov    %ebx,%eax
  800dea:	d3 e8                	shr    %cl,%eax
  800dec:	89 c1                	mov    %eax,%ecx
  800dee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800df1:	09 c1                	or     %eax,%ecx
  800df3:	89 f0                	mov    %esi,%eax
  800df5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800df8:	89 f9                	mov    %edi,%ecx
  800dfa:	d3 e3                	shl    %cl,%ebx
  800dfc:	89 d1                	mov    %edx,%ecx
  800dfe:	d3 e8                	shr    %cl,%eax
  800e00:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800e03:	89 f9                	mov    %edi,%ecx
  800e05:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800e08:	d3 e6                	shl    %cl,%esi
  800e0a:	89 d1                	mov    %edx,%ecx
  800e0c:	d3 eb                	shr    %cl,%ebx
  800e0e:	09 f3                	or     %esi,%ebx
  800e10:	89 c6                	mov    %eax,%esi
  800e12:	89 f2                	mov    %esi,%edx
  800e14:	89 d8                	mov    %ebx,%eax
  800e16:	f7 75 e0             	divl   -0x20(%ebp)
  800e19:	89 d6                	mov    %edx,%esi
  800e1b:	89 c3                	mov    %eax,%ebx
  800e1d:	f7 65 dc             	mull   -0x24(%ebp)
  800e20:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e23:	39 d6                	cmp    %edx,%esi
  800e25:	72 21                	jb     800e48 <__udivdi3+0x118>
  800e27:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800e2a:	89 f9                	mov    %edi,%ecx
  800e2c:	d3 e2                	shl    %cl,%edx
  800e2e:	39 c2                	cmp    %eax,%edx
  800e30:	73 07                	jae    800e39 <__udivdi3+0x109>
  800e32:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e35:	39 d6                	cmp    %edx,%esi
  800e37:	74 0f                	je     800e48 <__udivdi3+0x118>
  800e39:	89 d8                	mov    %ebx,%eax
  800e3b:	31 ff                	xor    %edi,%edi
  800e3d:	e9 36 ff ff ff       	jmp    800d78 <__udivdi3+0x48>
  800e42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800e48:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800e4b:	31 ff                	xor    %edi,%edi
  800e4d:	e9 26 ff ff ff       	jmp    800d78 <__udivdi3+0x48>
  800e52:	66 90                	xchg   %ax,%ax
  800e54:	66 90                	xchg   %ax,%ax
  800e56:	66 90                	xchg   %ax,%ax
  800e58:	66 90                	xchg   %ax,%ax
  800e5a:	66 90                	xchg   %ax,%ax
  800e5c:	66 90                	xchg   %ax,%ax
  800e5e:	66 90                	xchg   %ax,%ax

00800e60 <__umoddi3>:
  800e60:	f3 0f 1e fb          	endbr32
  800e64:	55                   	push   %ebp
  800e65:	89 e5                	mov    %esp,%ebp
  800e67:	57                   	push   %edi
  800e68:	56                   	push   %esi
  800e69:	53                   	push   %ebx
  800e6a:	83 ec 2c             	sub    $0x2c,%esp
  800e6d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800e70:	8b 45 14             	mov    0x14(%ebp),%eax
  800e73:	8b 75 08             	mov    0x8(%ebp),%esi
  800e76:	8b 7d 10             	mov    0x10(%ebp),%edi
  800e79:	89 da                	mov    %ebx,%edx
  800e7b:	85 c0                	test   %eax,%eax
  800e7d:	75 19                	jne    800e98 <__umoddi3+0x38>
  800e7f:	39 fb                	cmp    %edi,%ebx
  800e81:	73 5d                	jae    800ee0 <__umoddi3+0x80>
  800e83:	89 f0                	mov    %esi,%eax
  800e85:	f7 f7                	div    %edi
  800e87:	89 d0                	mov    %edx,%eax
  800e89:	31 d2                	xor    %edx,%edx
  800e8b:	83 c4 2c             	add    $0x2c,%esp
  800e8e:	5b                   	pop    %ebx
  800e8f:	5e                   	pop    %esi
  800e90:	5f                   	pop    %edi
  800e91:	5d                   	pop    %ebp
  800e92:	c3                   	ret
  800e93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e98:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e9b:	39 c3                	cmp    %eax,%ebx
  800e9d:	73 11                	jae    800eb0 <__umoddi3+0x50>
  800e9f:	89 f0                	mov    %esi,%eax
  800ea1:	83 c4 2c             	add    $0x2c,%esp
  800ea4:	5b                   	pop    %ebx
  800ea5:	5e                   	pop    %esi
  800ea6:	5f                   	pop    %edi
  800ea7:	5d                   	pop    %ebp
  800ea8:	c3                   	ret
  800ea9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800eb0:	0f bd c8             	bsr    %eax,%ecx
  800eb3:	83 f1 1f             	xor    $0x1f,%ecx
  800eb6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800eb9:	75 45                	jne    800f00 <__umoddi3+0xa0>
  800ebb:	39 d8                	cmp    %ebx,%eax
  800ebd:	0f 82 d5 00 00 00    	jb     800f98 <__umoddi3+0x138>
  800ec3:	39 fe                	cmp    %edi,%esi
  800ec5:	0f 83 cd 00 00 00    	jae    800f98 <__umoddi3+0x138>
  800ecb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ece:	83 c4 2c             	add    $0x2c,%esp
  800ed1:	5b                   	pop    %ebx
  800ed2:	5e                   	pop    %esi
  800ed3:	5f                   	pop    %edi
  800ed4:	5d                   	pop    %ebp
  800ed5:	c3                   	ret
  800ed6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800edd:	00 
  800ede:	66 90                	xchg   %ax,%ax
  800ee0:	89 f9                	mov    %edi,%ecx
  800ee2:	85 ff                	test   %edi,%edi
  800ee4:	75 0b                	jne    800ef1 <__umoddi3+0x91>
  800ee6:	b8 01 00 00 00       	mov    $0x1,%eax
  800eeb:	31 d2                	xor    %edx,%edx
  800eed:	f7 f7                	div    %edi
  800eef:	89 c1                	mov    %eax,%ecx
  800ef1:	89 d8                	mov    %ebx,%eax
  800ef3:	31 d2                	xor    %edx,%edx
  800ef5:	f7 f1                	div    %ecx
  800ef7:	89 f0                	mov    %esi,%eax
  800ef9:	f7 f1                	div    %ecx
  800efb:	eb 8a                	jmp    800e87 <__umoddi3+0x27>
  800efd:	8d 76 00             	lea    0x0(%esi),%esi
  800f00:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800f03:	ba 20 00 00 00       	mov    $0x20,%edx
  800f08:	29 ca                	sub    %ecx,%edx
  800f0a:	d3 e0                	shl    %cl,%eax
  800f0c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800f0f:	89 d1                	mov    %edx,%ecx
  800f11:	89 f8                	mov    %edi,%eax
  800f13:	d3 e8                	shr    %cl,%eax
  800f15:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800f18:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f1c:	89 c2                	mov    %eax,%edx
  800f1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800f21:	d3 e7                	shl    %cl,%edi
  800f23:	09 c2                	or     %eax,%edx
  800f25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f28:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800f2b:	89 f7                	mov    %esi,%edi
  800f2d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800f30:	89 da                	mov    %ebx,%edx
  800f32:	89 c1                	mov    %eax,%ecx
  800f34:	d3 ea                	shr    %cl,%edx
  800f36:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f3a:	d3 e3                	shl    %cl,%ebx
  800f3c:	89 c1                	mov    %eax,%ecx
  800f3e:	d3 ef                	shr    %cl,%edi
  800f40:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f44:	89 f8                	mov    %edi,%eax
  800f46:	d3 e6                	shl    %cl,%esi
  800f48:	09 d8                	or     %ebx,%eax
  800f4a:	f7 75 dc             	divl   -0x24(%ebp)
  800f4d:	89 d3                	mov    %edx,%ebx
  800f4f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800f52:	89 f7                	mov    %esi,%edi
  800f54:	f7 65 d8             	mull   -0x28(%ebp)
  800f57:	89 c6                	mov    %eax,%esi
  800f59:	89 d1                	mov    %edx,%ecx
  800f5b:	39 d3                	cmp    %edx,%ebx
  800f5d:	72 06                	jb     800f65 <__umoddi3+0x105>
  800f5f:	75 0e                	jne    800f6f <__umoddi3+0x10f>
  800f61:	39 c7                	cmp    %eax,%edi
  800f63:	73 0a                	jae    800f6f <__umoddi3+0x10f>
  800f65:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800f68:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800f6b:	89 d1                	mov    %edx,%ecx
  800f6d:	89 c6                	mov    %eax,%esi
  800f6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800f72:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800f75:	29 f0                	sub    %esi,%eax
  800f77:	19 cb                	sbb    %ecx,%ebx
  800f79:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800f7d:	89 da                	mov    %ebx,%edx
  800f7f:	d3 e2                	shl    %cl,%edx
  800f81:	89 f9                	mov    %edi,%ecx
  800f83:	d3 e8                	shr    %cl,%eax
  800f85:	d3 eb                	shr    %cl,%ebx
  800f87:	09 d0                	or     %edx,%eax
  800f89:	89 da                	mov    %ebx,%edx
  800f8b:	83 c4 2c             	add    $0x2c,%esp
  800f8e:	5b                   	pop    %ebx
  800f8f:	5e                   	pop    %esi
  800f90:	5f                   	pop    %edi
  800f91:	5d                   	pop    %ebp
  800f92:	c3                   	ret
  800f93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f98:	89 da                	mov    %ebx,%edx
  800f9a:	29 fe                	sub    %edi,%esi
  800f9c:	19 c2                	sbb    %eax,%edx
  800f9e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800fa1:	e9 25 ff ff ff       	jmp    800ecb <__umoddi3+0x6b>
