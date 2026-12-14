
obj/user/faultallocbad:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 84 00 00 00       	call   8000b5 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <handler>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 0c             	sub    $0xc,%esp
  80003a:	8b 45 08             	mov    0x8(%ebp),%eax
  80003d:	8b 18                	mov    (%eax),%ebx
  80003f:	53                   	push   %ebx
  800040:	68 a0 0f 80 00       	push   $0x800fa0
  800045:	e8 a2 01 00 00       	call   8001ec <cprintf>
  80004a:	83 c4 0c             	add    $0xc,%esp
  80004d:	6a 07                	push   $0x7
  80004f:	89 d8                	mov    %ebx,%eax
  800051:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800056:	50                   	push   %eax
  800057:	6a 00                	push   $0x0
  800059:	e8 07 0b 00 00       	call   800b65 <sys_page_alloc>
  80005e:	83 c4 10             	add    $0x10,%esp
  800061:	85 c0                	test   %eax,%eax
  800063:	78 16                	js     80007b <handler+0x48>
  800065:	53                   	push   %ebx
  800066:	68 d8 10 80 00       	push   $0x8010d8
  80006b:	6a 64                	push   $0x64
  80006d:	53                   	push   %ebx
  80006e:	e8 69 06 00 00       	call   8006dc <snprintf>
  800073:	83 c4 10             	add    $0x10,%esp
  800076:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800079:	c9                   	leave
  80007a:	c3                   	ret
  80007b:	83 ec 0c             	sub    $0xc,%esp
  80007e:	50                   	push   %eax
  80007f:	53                   	push   %ebx
  800080:	68 ac 10 80 00       	push   $0x8010ac
  800085:	6a 0f                	push   $0xf
  800087:	68 aa 0f 80 00       	push   $0x800faa
  80008c:	e8 80 00 00 00       	call   800111 <_panic>

00800091 <umain>:
  800091:	55                   	push   %ebp
  800092:	89 e5                	mov    %esp,%ebp
  800094:	83 ec 14             	sub    $0x14,%esp
  800097:	68 33 00 80 00       	push   $0x800033
  80009c:	e8 03 0c 00 00       	call   800ca4 <set_pgfault_handler>
  8000a1:	83 c4 08             	add    $0x8,%esp
  8000a4:	6a 04                	push   $0x4
  8000a6:	68 ef be ad de       	push   $0xdeadbeef
  8000ab:	e8 fe 09 00 00       	call   800aae <sys_cputs>
  8000b0:	83 c4 10             	add    $0x10,%esp
  8000b3:	c9                   	leave
  8000b4:	c3                   	ret

008000b5 <libmain>:
  8000b5:	55                   	push   %ebp
  8000b6:	89 e5                	mov    %esp,%ebp
  8000b8:	56                   	push   %esi
  8000b9:	53                   	push   %ebx
  8000ba:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000bd:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000c0:	e8 55 0a 00 00       	call   800b1a <sys_getenvid>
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
  8000eb:	e8 a1 ff ff ff       	call   800091 <umain>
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
  800107:	e8 ec 09 00 00       	call   800af8 <sys_env_destroy>
  80010c:	83 c4 10             	add    $0x10,%esp
  80010f:	c9                   	leave
  800110:	c3                   	ret

00800111 <_panic>:
  800111:	55                   	push   %ebp
  800112:	89 e5                	mov    %esp,%ebp
  800114:	56                   	push   %esi
  800115:	53                   	push   %ebx
  800116:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800119:	8b 35 00 20 80 00    	mov    0x802000,%esi
  80011f:	e8 f6 09 00 00       	call   800b1a <sys_getenvid>
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	ff 75 0c             	push   0xc(%ebp)
  80012a:	ff 75 08             	push   0x8(%ebp)
  80012d:	56                   	push   %esi
  80012e:	50                   	push   %eax
  80012f:	68 fc 10 80 00       	push   $0x8010fc
  800134:	e8 b3 00 00 00       	call   8001ec <cprintf>
  800139:	83 c4 18             	add    $0x18,%esp
  80013c:	53                   	push   %ebx
  80013d:	ff 75 10             	push   0x10(%ebp)
  800140:	e8 56 00 00 00       	call   80019b <vcprintf>
  800145:	c7 04 24 a8 0f 80 00 	movl   $0x800fa8,(%esp)
  80014c:	e8 9b 00 00 00       	call   8001ec <cprintf>
  800151:	83 c4 10             	add    $0x10,%esp
  800154:	cc                   	int3
  800155:	eb fd                	jmp    800154 <_panic+0x43>

00800157 <putch>:
  800157:	55                   	push   %ebp
  800158:	89 e5                	mov    %esp,%ebp
  80015a:	53                   	push   %ebx
  80015b:	83 ec 04             	sub    $0x4,%esp
  80015e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800161:	8b 13                	mov    (%ebx),%edx
  800163:	8d 42 01             	lea    0x1(%edx),%eax
  800166:	89 03                	mov    %eax,(%ebx)
  800168:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80016b:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80016f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800174:	74 09                	je     80017f <putch+0x28>
  800176:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80017a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80017d:	c9                   	leave
  80017e:	c3                   	ret
  80017f:	83 ec 08             	sub    $0x8,%esp
  800182:	68 ff 00 00 00       	push   $0xff
  800187:	8d 43 08             	lea    0x8(%ebx),%eax
  80018a:	50                   	push   %eax
  80018b:	e8 1e 09 00 00       	call   800aae <sys_cputs>
  800190:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800196:	83 c4 10             	add    $0x10,%esp
  800199:	eb db                	jmp    800176 <putch+0x1f>

0080019b <vcprintf>:
  80019b:	55                   	push   %ebp
  80019c:	89 e5                	mov    %esp,%ebp
  80019e:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001a4:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001ab:	00 00 00 
  8001ae:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001b5:	00 00 00 
  8001b8:	ff 75 0c             	push   0xc(%ebp)
  8001bb:	ff 75 08             	push   0x8(%ebp)
  8001be:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001c4:	50                   	push   %eax
  8001c5:	68 57 01 80 00       	push   $0x800157
  8001ca:	e8 74 01 00 00       	call   800343 <vprintfmt>
  8001cf:	83 c4 08             	add    $0x8,%esp
  8001d2:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001d8:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001de:	50                   	push   %eax
  8001df:	e8 ca 08 00 00       	call   800aae <sys_cputs>
  8001e4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001ea:	c9                   	leave
  8001eb:	c3                   	ret

008001ec <cprintf>:
  8001ec:	55                   	push   %ebp
  8001ed:	89 e5                	mov    %esp,%ebp
  8001ef:	83 ec 10             	sub    $0x10,%esp
  8001f2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001f5:	50                   	push   %eax
  8001f6:	ff 75 08             	push   0x8(%ebp)
  8001f9:	e8 9d ff ff ff       	call   80019b <vcprintf>
  8001fe:	c9                   	leave
  8001ff:	c3                   	ret

00800200 <printnum>:
  800200:	55                   	push   %ebp
  800201:	89 e5                	mov    %esp,%ebp
  800203:	57                   	push   %edi
  800204:	56                   	push   %esi
  800205:	53                   	push   %ebx
  800206:	83 ec 1c             	sub    $0x1c,%esp
  800209:	89 c7                	mov    %eax,%edi
  80020b:	89 d6                	mov    %edx,%esi
  80020d:	8b 45 08             	mov    0x8(%ebp),%eax
  800210:	8b 55 0c             	mov    0xc(%ebp),%edx
  800213:	89 d1                	mov    %edx,%ecx
  800215:	89 c2                	mov    %eax,%edx
  800217:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80021a:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  80021d:	8b 45 10             	mov    0x10(%ebp),%eax
  800220:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800223:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800226:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80022d:	39 c2                	cmp    %eax,%edx
  80022f:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800232:	72 3e                	jb     800272 <printnum+0x72>
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	ff 75 18             	push   0x18(%ebp)
  80023a:	83 eb 01             	sub    $0x1,%ebx
  80023d:	53                   	push   %ebx
  80023e:	50                   	push   %eax
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	ff 75 e4             	push   -0x1c(%ebp)
  800245:	ff 75 e0             	push   -0x20(%ebp)
  800248:	ff 75 dc             	push   -0x24(%ebp)
  80024b:	ff 75 d8             	push   -0x28(%ebp)
  80024e:	e8 cd 0a 00 00       	call   800d20 <__udivdi3>
  800253:	83 c4 18             	add    $0x18,%esp
  800256:	52                   	push   %edx
  800257:	50                   	push   %eax
  800258:	89 f2                	mov    %esi,%edx
  80025a:	89 f8                	mov    %edi,%eax
  80025c:	e8 9f ff ff ff       	call   800200 <printnum>
  800261:	83 c4 20             	add    $0x20,%esp
  800264:	eb 13                	jmp    800279 <printnum+0x79>
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	56                   	push   %esi
  80026a:	ff 75 18             	push   0x18(%ebp)
  80026d:	ff d7                	call   *%edi
  80026f:	83 c4 10             	add    $0x10,%esp
  800272:	83 eb 01             	sub    $0x1,%ebx
  800275:	85 db                	test   %ebx,%ebx
  800277:	7f ed                	jg     800266 <printnum+0x66>
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	56                   	push   %esi
  80027d:	83 ec 04             	sub    $0x4,%esp
  800280:	ff 75 e4             	push   -0x1c(%ebp)
  800283:	ff 75 e0             	push   -0x20(%ebp)
  800286:	ff 75 dc             	push   -0x24(%ebp)
  800289:	ff 75 d8             	push   -0x28(%ebp)
  80028c:	e8 bf 0b 00 00       	call   800e50 <__umoddi3>
  800291:	83 c4 14             	add    $0x14,%esp
  800294:	0f be 80 c9 0f 80 00 	movsbl 0x800fc9(%eax),%eax
  80029b:	50                   	push   %eax
  80029c:	ff d7                	call   *%edi
  80029e:	83 c4 10             	add    $0x10,%esp
  8002a1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a4:	5b                   	pop    %ebx
  8002a5:	5e                   	pop    %esi
  8002a6:	5f                   	pop    %edi
  8002a7:	5d                   	pop    %ebp
  8002a8:	c3                   	ret

008002a9 <getuint>:
  8002a9:	83 fa 01             	cmp    $0x1,%edx
  8002ac:	7f 13                	jg     8002c1 <getuint+0x18>
  8002ae:	85 d2                	test   %edx,%edx
  8002b0:	74 1c                	je     8002ce <getuint+0x25>
  8002b2:	8b 10                	mov    (%eax),%edx
  8002b4:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002b7:	89 08                	mov    %ecx,(%eax)
  8002b9:	8b 02                	mov    (%edx),%eax
  8002bb:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c0:	c3                   	ret
  8002c1:	8b 10                	mov    (%eax),%edx
  8002c3:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002c6:	89 08                	mov    %ecx,(%eax)
  8002c8:	8b 02                	mov    (%edx),%eax
  8002ca:	8b 52 04             	mov    0x4(%edx),%edx
  8002cd:	c3                   	ret
  8002ce:	8b 10                	mov    (%eax),%edx
  8002d0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002d3:	89 08                	mov    %ecx,(%eax)
  8002d5:	8b 02                	mov    (%edx),%eax
  8002d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8002dc:	c3                   	ret

008002dd <getint>:
  8002dd:	83 fa 01             	cmp    $0x1,%edx
  8002e0:	7f 0f                	jg     8002f1 <getint+0x14>
  8002e2:	85 d2                	test   %edx,%edx
  8002e4:	74 18                	je     8002fe <getint+0x21>
  8002e6:	8b 10                	mov    (%eax),%edx
  8002e8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002eb:	89 08                	mov    %ecx,(%eax)
  8002ed:	8b 02                	mov    (%edx),%eax
  8002ef:	99                   	cltd
  8002f0:	c3                   	ret
  8002f1:	8b 10                	mov    (%eax),%edx
  8002f3:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002f6:	89 08                	mov    %ecx,(%eax)
  8002f8:	8b 02                	mov    (%edx),%eax
  8002fa:	8b 52 04             	mov    0x4(%edx),%edx
  8002fd:	c3                   	ret
  8002fe:	8b 10                	mov    (%eax),%edx
  800300:	8d 4a 04             	lea    0x4(%edx),%ecx
  800303:	89 08                	mov    %ecx,(%eax)
  800305:	8b 02                	mov    (%edx),%eax
  800307:	99                   	cltd
  800308:	c3                   	ret

00800309 <sprintputch>:
  800309:	55                   	push   %ebp
  80030a:	89 e5                	mov    %esp,%ebp
  80030c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030f:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800313:	8b 10                	mov    (%eax),%edx
  800315:	3b 50 04             	cmp    0x4(%eax),%edx
  800318:	73 0a                	jae    800324 <sprintputch+0x1b>
  80031a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80031d:	89 08                	mov    %ecx,(%eax)
  80031f:	8b 45 08             	mov    0x8(%ebp),%eax
  800322:	88 02                	mov    %al,(%edx)
  800324:	5d                   	pop    %ebp
  800325:	c3                   	ret

00800326 <printfmt>:
  800326:	55                   	push   %ebp
  800327:	89 e5                	mov    %esp,%ebp
  800329:	83 ec 08             	sub    $0x8,%esp
  80032c:	8d 45 14             	lea    0x14(%ebp),%eax
  80032f:	50                   	push   %eax
  800330:	ff 75 10             	push   0x10(%ebp)
  800333:	ff 75 0c             	push   0xc(%ebp)
  800336:	ff 75 08             	push   0x8(%ebp)
  800339:	e8 05 00 00 00       	call   800343 <vprintfmt>
  80033e:	83 c4 10             	add    $0x10,%esp
  800341:	c9                   	leave
  800342:	c3                   	ret

00800343 <vprintfmt>:
  800343:	55                   	push   %ebp
  800344:	89 e5                	mov    %esp,%ebp
  800346:	57                   	push   %edi
  800347:	56                   	push   %esi
  800348:	53                   	push   %ebx
  800349:	83 ec 2c             	sub    $0x2c,%esp
  80034c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80034f:	8b 75 0c             	mov    0xc(%ebp),%esi
  800352:	8b 7d 10             	mov    0x10(%ebp),%edi
  800355:	eb 0a                	jmp    800361 <vprintfmt+0x1e>
  800357:	83 ec 08             	sub    $0x8,%esp
  80035a:	56                   	push   %esi
  80035b:	50                   	push   %eax
  80035c:	ff d3                	call   *%ebx
  80035e:	83 c4 10             	add    $0x10,%esp
  800361:	83 c7 01             	add    $0x1,%edi
  800364:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800368:	83 f8 25             	cmp    $0x25,%eax
  80036b:	74 0c                	je     800379 <vprintfmt+0x36>
  80036d:	85 c0                	test   %eax,%eax
  80036f:	75 e6                	jne    800357 <vprintfmt+0x14>
  800371:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800374:	5b                   	pop    %ebx
  800375:	5e                   	pop    %esi
  800376:	5f                   	pop    %edi
  800377:	5d                   	pop    %ebp
  800378:	c3                   	ret
  800379:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80037d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800384:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80038b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800392:	b9 00 00 00 00       	mov    $0x0,%ecx
  800397:	8d 47 01             	lea    0x1(%edi),%eax
  80039a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80039d:	0f b6 17             	movzbl (%edi),%edx
  8003a0:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003a3:	3c 55                	cmp    $0x55,%al
  8003a5:	0f 87 c3 02 00 00    	ja     80066e <vprintfmt+0x32b>
  8003ab:	0f b6 c0             	movzbl %al,%eax
  8003ae:	ff 24 85 20 11 80 00 	jmp    *0x801120(,%eax,4)
  8003b5:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003b8:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003bc:	eb d9                	jmp    800397 <vprintfmt+0x54>
  8003be:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003c1:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003c5:	eb d0                	jmp    800397 <vprintfmt+0x54>
  8003c7:	0f b6 d2             	movzbl %dl,%edx
  8003ca:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8003d2:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003d5:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003d8:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003dc:	0f be 17             	movsbl (%edi),%edx
  8003df:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003e2:	83 f9 09             	cmp    $0x9,%ecx
  8003e5:	77 52                	ja     800439 <vprintfmt+0xf6>
  8003e7:	83 c7 01             	add    $0x1,%edi
  8003ea:	eb e9                	jmp    8003d5 <vprintfmt+0x92>
  8003ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8003ef:	8d 50 04             	lea    0x4(%eax),%edx
  8003f2:	89 55 14             	mov    %edx,0x14(%ebp)
  8003f5:	8b 00                	mov    (%eax),%eax
  8003f7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003fa:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003fd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800401:	79 94                	jns    800397 <vprintfmt+0x54>
  800403:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800406:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800409:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800410:	eb 85                	jmp    800397 <vprintfmt+0x54>
  800412:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800415:	85 d2                	test   %edx,%edx
  800417:	b8 00 00 00 00       	mov    $0x0,%eax
  80041c:	0f 49 c2             	cmovns %edx,%eax
  80041f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800422:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800425:	e9 6d ff ff ff       	jmp    800397 <vprintfmt+0x54>
  80042a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80042d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800434:	e9 5e ff ff ff       	jmp    800397 <vprintfmt+0x54>
  800439:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80043c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80043f:	eb bc                	jmp    8003fd <vprintfmt+0xba>
  800441:	83 c1 01             	add    $0x1,%ecx
  800444:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800447:	e9 4b ff ff ff       	jmp    800397 <vprintfmt+0x54>
  80044c:	8b 45 14             	mov    0x14(%ebp),%eax
  80044f:	8d 50 04             	lea    0x4(%eax),%edx
  800452:	89 55 14             	mov    %edx,0x14(%ebp)
  800455:	83 ec 08             	sub    $0x8,%esp
  800458:	56                   	push   %esi
  800459:	ff 30                	push   (%eax)
  80045b:	ff d3                	call   *%ebx
  80045d:	83 c4 10             	add    $0x10,%esp
  800460:	e9 a0 01 00 00       	jmp    800605 <vprintfmt+0x2c2>
  800465:	8b 45 14             	mov    0x14(%ebp),%eax
  800468:	8d 50 04             	lea    0x4(%eax),%edx
  80046b:	89 55 14             	mov    %edx,0x14(%ebp)
  80046e:	8b 10                	mov    (%eax),%edx
  800470:	89 d0                	mov    %edx,%eax
  800472:	f7 d8                	neg    %eax
  800474:	0f 48 c2             	cmovs  %edx,%eax
  800477:	83 f8 08             	cmp    $0x8,%eax
  80047a:	7f 20                	jg     80049c <vprintfmt+0x159>
  80047c:	8b 14 85 80 12 80 00 	mov    0x801280(,%eax,4),%edx
  800483:	85 d2                	test   %edx,%edx
  800485:	74 15                	je     80049c <vprintfmt+0x159>
  800487:	52                   	push   %edx
  800488:	68 ea 0f 80 00       	push   $0x800fea
  80048d:	56                   	push   %esi
  80048e:	53                   	push   %ebx
  80048f:	e8 92 fe ff ff       	call   800326 <printfmt>
  800494:	83 c4 10             	add    $0x10,%esp
  800497:	e9 69 01 00 00       	jmp    800605 <vprintfmt+0x2c2>
  80049c:	50                   	push   %eax
  80049d:	68 e1 0f 80 00       	push   $0x800fe1
  8004a2:	56                   	push   %esi
  8004a3:	53                   	push   %ebx
  8004a4:	e8 7d fe ff ff       	call   800326 <printfmt>
  8004a9:	83 c4 10             	add    $0x10,%esp
  8004ac:	e9 54 01 00 00       	jmp    800605 <vprintfmt+0x2c2>
  8004b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8004b4:	8d 50 04             	lea    0x4(%eax),%edx
  8004b7:	89 55 14             	mov    %edx,0x14(%ebp)
  8004ba:	8b 08                	mov    (%eax),%ecx
  8004bc:	85 c9                	test   %ecx,%ecx
  8004be:	b8 da 0f 80 00       	mov    $0x800fda,%eax
  8004c3:	0f 45 c1             	cmovne %ecx,%eax
  8004c6:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004c9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004cd:	7e 06                	jle    8004d5 <vprintfmt+0x192>
  8004cf:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004d3:	75 0b                	jne    8004e0 <vprintfmt+0x19d>
  8004d5:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004d8:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004db:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004de:	eb 5c                	jmp    80053c <vprintfmt+0x1f9>
  8004e0:	83 ec 08             	sub    $0x8,%esp
  8004e3:	ff 75 d0             	push   -0x30(%ebp)
  8004e6:	ff 75 cc             	push   -0x34(%ebp)
  8004e9:	e8 20 02 00 00       	call   80070e <strnlen>
  8004ee:	89 c2                	mov    %eax,%edx
  8004f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004f3:	29 d0                	sub    %edx,%eax
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004fc:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004ff:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800502:	89 c3                	mov    %eax,%ebx
  800504:	eb 0e                	jmp    800514 <vprintfmt+0x1d1>
  800506:	83 ec 08             	sub    $0x8,%esp
  800509:	56                   	push   %esi
  80050a:	57                   	push   %edi
  80050b:	ff 55 08             	call   *0x8(%ebp)
  80050e:	83 eb 01             	sub    $0x1,%ebx
  800511:	83 c4 10             	add    $0x10,%esp
  800514:	85 db                	test   %ebx,%ebx
  800516:	7f ee                	jg     800506 <vprintfmt+0x1c3>
  800518:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80051b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80051e:	85 c0                	test   %eax,%eax
  800520:	ba 00 00 00 00       	mov    $0x0,%edx
  800525:	0f 49 d0             	cmovns %eax,%edx
  800528:	29 d0                	sub    %edx,%eax
  80052a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80052d:	eb a6                	jmp    8004d5 <vprintfmt+0x192>
  80052f:	83 ec 08             	sub    $0x8,%esp
  800532:	56                   	push   %esi
  800533:	52                   	push   %edx
  800534:	ff 55 08             	call   *0x8(%ebp)
  800537:	83 c4 10             	add    $0x10,%esp
  80053a:	89 d9                	mov    %ebx,%ecx
  80053c:	8d 59 01             	lea    0x1(%ecx),%ebx
  80053f:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800543:	0f be d0             	movsbl %al,%edx
  800546:	85 d2                	test   %edx,%edx
  800548:	74 28                	je     800572 <vprintfmt+0x22f>
  80054a:	85 ff                	test   %edi,%edi
  80054c:	78 05                	js     800553 <vprintfmt+0x210>
  80054e:	83 ef 01             	sub    $0x1,%edi
  800551:	78 2e                	js     800581 <vprintfmt+0x23e>
  800553:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800557:	74 d6                	je     80052f <vprintfmt+0x1ec>
  800559:	0f be c0             	movsbl %al,%eax
  80055c:	83 e8 20             	sub    $0x20,%eax
  80055f:	83 f8 5e             	cmp    $0x5e,%eax
  800562:	76 cb                	jbe    80052f <vprintfmt+0x1ec>
  800564:	83 ec 08             	sub    $0x8,%esp
  800567:	56                   	push   %esi
  800568:	6a 3f                	push   $0x3f
  80056a:	ff 55 08             	call   *0x8(%ebp)
  80056d:	83 c4 10             	add    $0x10,%esp
  800570:	eb c8                	jmp    80053a <vprintfmt+0x1f7>
  800572:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800575:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800578:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057b:	01 c7                	add    %eax,%edi
  80057d:	29 cf                	sub    %ecx,%edi
  80057f:	eb 13                	jmp    800594 <vprintfmt+0x251>
  800581:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800584:	eb ef                	jmp    800575 <vprintfmt+0x232>
  800586:	83 ec 08             	sub    $0x8,%esp
  800589:	56                   	push   %esi
  80058a:	6a 20                	push   $0x20
  80058c:	ff d3                	call   *%ebx
  80058e:	83 ef 01             	sub    $0x1,%edi
  800591:	83 c4 10             	add    $0x10,%esp
  800594:	85 ff                	test   %edi,%edi
  800596:	7f ee                	jg     800586 <vprintfmt+0x243>
  800598:	eb 6b                	jmp    800605 <vprintfmt+0x2c2>
  80059a:	89 ca                	mov    %ecx,%edx
  80059c:	8d 45 14             	lea    0x14(%ebp),%eax
  80059f:	e8 39 fd ff ff       	call   8002dd <getint>
  8005a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005a7:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005aa:	85 d2                	test   %edx,%edx
  8005ac:	78 0b                	js     8005b9 <vprintfmt+0x276>
  8005ae:	89 d1                	mov    %edx,%ecx
  8005b0:	89 c2                	mov    %eax,%edx
  8005b2:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005b7:	eb 32                	jmp    8005eb <vprintfmt+0x2a8>
  8005b9:	83 ec 08             	sub    $0x8,%esp
  8005bc:	56                   	push   %esi
  8005bd:	6a 2d                	push   $0x2d
  8005bf:	ff d3                	call   *%ebx
  8005c1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005c4:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005c7:	f7 da                	neg    %edx
  8005c9:	83 d1 00             	adc    $0x0,%ecx
  8005cc:	f7 d9                	neg    %ecx
  8005ce:	83 c4 10             	add    $0x10,%esp
  8005d1:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005d6:	eb 13                	jmp    8005eb <vprintfmt+0x2a8>
  8005d8:	89 ca                	mov    %ecx,%edx
  8005da:	8d 45 14             	lea    0x14(%ebp),%eax
  8005dd:	e8 c7 fc ff ff       	call   8002a9 <getuint>
  8005e2:	89 d1                	mov    %edx,%ecx
  8005e4:	89 c2                	mov    %eax,%edx
  8005e6:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005eb:	83 ec 0c             	sub    $0xc,%esp
  8005ee:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005f2:	50                   	push   %eax
  8005f3:	ff 75 e0             	push   -0x20(%ebp)
  8005f6:	57                   	push   %edi
  8005f7:	51                   	push   %ecx
  8005f8:	52                   	push   %edx
  8005f9:	89 f2                	mov    %esi,%edx
  8005fb:	89 d8                	mov    %ebx,%eax
  8005fd:	e8 fe fb ff ff       	call   800200 <printnum>
  800602:	83 c4 20             	add    $0x20,%esp
  800605:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800608:	e9 54 fd ff ff       	jmp    800361 <vprintfmt+0x1e>
  80060d:	89 ca                	mov    %ecx,%edx
  80060f:	8d 45 14             	lea    0x14(%ebp),%eax
  800612:	e8 92 fc ff ff       	call   8002a9 <getuint>
  800617:	89 d1                	mov    %edx,%ecx
  800619:	89 c2                	mov    %eax,%edx
  80061b:	bf 08 00 00 00       	mov    $0x8,%edi
  800620:	eb c9                	jmp    8005eb <vprintfmt+0x2a8>
  800622:	83 ec 08             	sub    $0x8,%esp
  800625:	56                   	push   %esi
  800626:	6a 30                	push   $0x30
  800628:	ff d3                	call   *%ebx
  80062a:	83 c4 08             	add    $0x8,%esp
  80062d:	56                   	push   %esi
  80062e:	6a 78                	push   $0x78
  800630:	ff d3                	call   *%ebx
  800632:	8b 45 14             	mov    0x14(%ebp),%eax
  800635:	8d 50 04             	lea    0x4(%eax),%edx
  800638:	89 55 14             	mov    %edx,0x14(%ebp)
  80063b:	8b 10                	mov    (%eax),%edx
  80063d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800642:	83 c4 10             	add    $0x10,%esp
  800645:	bf 10 00 00 00       	mov    $0x10,%edi
  80064a:	eb 9f                	jmp    8005eb <vprintfmt+0x2a8>
  80064c:	89 ca                	mov    %ecx,%edx
  80064e:	8d 45 14             	lea    0x14(%ebp),%eax
  800651:	e8 53 fc ff ff       	call   8002a9 <getuint>
  800656:	89 d1                	mov    %edx,%ecx
  800658:	89 c2                	mov    %eax,%edx
  80065a:	bf 10 00 00 00       	mov    $0x10,%edi
  80065f:	eb 8a                	jmp    8005eb <vprintfmt+0x2a8>
  800661:	83 ec 08             	sub    $0x8,%esp
  800664:	56                   	push   %esi
  800665:	6a 25                	push   $0x25
  800667:	ff d3                	call   *%ebx
  800669:	83 c4 10             	add    $0x10,%esp
  80066c:	eb 97                	jmp    800605 <vprintfmt+0x2c2>
  80066e:	83 ec 08             	sub    $0x8,%esp
  800671:	56                   	push   %esi
  800672:	6a 25                	push   $0x25
  800674:	ff d3                	call   *%ebx
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 f8                	mov    %edi,%eax
  80067b:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  80067f:	74 05                	je     800686 <vprintfmt+0x343>
  800681:	83 e8 01             	sub    $0x1,%eax
  800684:	eb f5                	jmp    80067b <vprintfmt+0x338>
  800686:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800689:	e9 77 ff ff ff       	jmp    800605 <vprintfmt+0x2c2>

0080068e <vsnprintf>:
  80068e:	55                   	push   %ebp
  80068f:	89 e5                	mov    %esp,%ebp
  800691:	83 ec 18             	sub    $0x18,%esp
  800694:	8b 45 08             	mov    0x8(%ebp),%eax
  800697:	8b 55 0c             	mov    0xc(%ebp),%edx
  80069a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80069d:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006a1:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006a4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006ab:	85 c0                	test   %eax,%eax
  8006ad:	74 26                	je     8006d5 <vsnprintf+0x47>
  8006af:	85 d2                	test   %edx,%edx
  8006b1:	7e 22                	jle    8006d5 <vsnprintf+0x47>
  8006b3:	ff 75 14             	push   0x14(%ebp)
  8006b6:	ff 75 10             	push   0x10(%ebp)
  8006b9:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006bc:	50                   	push   %eax
  8006bd:	68 09 03 80 00       	push   $0x800309
  8006c2:	e8 7c fc ff ff       	call   800343 <vprintfmt>
  8006c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006ca:	c6 00 00             	movb   $0x0,(%eax)
  8006cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006d0:	83 c4 10             	add    $0x10,%esp
  8006d3:	c9                   	leave
  8006d4:	c3                   	ret
  8006d5:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006da:	eb f7                	jmp    8006d3 <vsnprintf+0x45>

008006dc <snprintf>:
  8006dc:	55                   	push   %ebp
  8006dd:	89 e5                	mov    %esp,%ebp
  8006df:	83 ec 08             	sub    $0x8,%esp
  8006e2:	8d 45 14             	lea    0x14(%ebp),%eax
  8006e5:	50                   	push   %eax
  8006e6:	ff 75 10             	push   0x10(%ebp)
  8006e9:	ff 75 0c             	push   0xc(%ebp)
  8006ec:	ff 75 08             	push   0x8(%ebp)
  8006ef:	e8 9a ff ff ff       	call   80068e <vsnprintf>
  8006f4:	c9                   	leave
  8006f5:	c3                   	ret

008006f6 <strlen>:
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8006fc:	b8 00 00 00 00       	mov    $0x0,%eax
  800701:	eb 03                	jmp    800706 <strlen+0x10>
  800703:	83 c0 01             	add    $0x1,%eax
  800706:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80070a:	75 f7                	jne    800703 <strlen+0xd>
  80070c:	5d                   	pop    %ebp
  80070d:	c3                   	ret

0080070e <strnlen>:
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800714:	8b 55 0c             	mov    0xc(%ebp),%edx
  800717:	b8 00 00 00 00       	mov    $0x0,%eax
  80071c:	eb 03                	jmp    800721 <strnlen+0x13>
  80071e:	83 c0 01             	add    $0x1,%eax
  800721:	39 d0                	cmp    %edx,%eax
  800723:	74 08                	je     80072d <strnlen+0x1f>
  800725:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800729:	75 f3                	jne    80071e <strnlen+0x10>
  80072b:	89 c2                	mov    %eax,%edx
  80072d:	89 d0                	mov    %edx,%eax
  80072f:	5d                   	pop    %ebp
  800730:	c3                   	ret

00800731 <strcpy>:
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	53                   	push   %ebx
  800735:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800738:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80073b:	b8 00 00 00 00       	mov    $0x0,%eax
  800740:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800744:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800747:	83 c0 01             	add    $0x1,%eax
  80074a:	84 d2                	test   %dl,%dl
  80074c:	75 f2                	jne    800740 <strcpy+0xf>
  80074e:	89 c8                	mov    %ecx,%eax
  800750:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800753:	c9                   	leave
  800754:	c3                   	ret

00800755 <strcat>:
  800755:	55                   	push   %ebp
  800756:	89 e5                	mov    %esp,%ebp
  800758:	53                   	push   %ebx
  800759:	83 ec 10             	sub    $0x10,%esp
  80075c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80075f:	53                   	push   %ebx
  800760:	e8 91 ff ff ff       	call   8006f6 <strlen>
  800765:	83 c4 08             	add    $0x8,%esp
  800768:	ff 75 0c             	push   0xc(%ebp)
  80076b:	01 d8                	add    %ebx,%eax
  80076d:	50                   	push   %eax
  80076e:	e8 be ff ff ff       	call   800731 <strcpy>
  800773:	89 d8                	mov    %ebx,%eax
  800775:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800778:	c9                   	leave
  800779:	c3                   	ret

0080077a <strncpy>:
  80077a:	55                   	push   %ebp
  80077b:	89 e5                	mov    %esp,%ebp
  80077d:	56                   	push   %esi
  80077e:	53                   	push   %ebx
  80077f:	8b 75 08             	mov    0x8(%ebp),%esi
  800782:	8b 55 0c             	mov    0xc(%ebp),%edx
  800785:	89 f3                	mov    %esi,%ebx
  800787:	03 5d 10             	add    0x10(%ebp),%ebx
  80078a:	89 f0                	mov    %esi,%eax
  80078c:	eb 0f                	jmp    80079d <strncpy+0x23>
  80078e:	83 c0 01             	add    $0x1,%eax
  800791:	0f b6 0a             	movzbl (%edx),%ecx
  800794:	88 48 ff             	mov    %cl,-0x1(%eax)
  800797:	80 f9 01             	cmp    $0x1,%cl
  80079a:	83 da ff             	sbb    $0xffffffff,%edx
  80079d:	39 d8                	cmp    %ebx,%eax
  80079f:	75 ed                	jne    80078e <strncpy+0x14>
  8007a1:	89 f0                	mov    %esi,%eax
  8007a3:	5b                   	pop    %ebx
  8007a4:	5e                   	pop    %esi
  8007a5:	5d                   	pop    %ebp
  8007a6:	c3                   	ret

008007a7 <strlcpy>:
  8007a7:	55                   	push   %ebp
  8007a8:	89 e5                	mov    %esp,%ebp
  8007aa:	56                   	push   %esi
  8007ab:	53                   	push   %ebx
  8007ac:	8b 75 08             	mov    0x8(%ebp),%esi
  8007af:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007b2:	8b 55 10             	mov    0x10(%ebp),%edx
  8007b5:	89 f0                	mov    %esi,%eax
  8007b7:	85 d2                	test   %edx,%edx
  8007b9:	74 21                	je     8007dc <strlcpy+0x35>
  8007bb:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007bf:	89 f2                	mov    %esi,%edx
  8007c1:	eb 09                	jmp    8007cc <strlcpy+0x25>
  8007c3:	83 c1 01             	add    $0x1,%ecx
  8007c6:	83 c2 01             	add    $0x1,%edx
  8007c9:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007cc:	39 c2                	cmp    %eax,%edx
  8007ce:	74 09                	je     8007d9 <strlcpy+0x32>
  8007d0:	0f b6 19             	movzbl (%ecx),%ebx
  8007d3:	84 db                	test   %bl,%bl
  8007d5:	75 ec                	jne    8007c3 <strlcpy+0x1c>
  8007d7:	89 d0                	mov    %edx,%eax
  8007d9:	c6 00 00             	movb   $0x0,(%eax)
  8007dc:	29 f0                	sub    %esi,%eax
  8007de:	5b                   	pop    %ebx
  8007df:	5e                   	pop    %esi
  8007e0:	5d                   	pop    %ebp
  8007e1:	c3                   	ret

008007e2 <strcmp>:
  8007e2:	55                   	push   %ebp
  8007e3:	89 e5                	mov    %esp,%ebp
  8007e5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007eb:	eb 06                	jmp    8007f3 <strcmp+0x11>
  8007ed:	83 c1 01             	add    $0x1,%ecx
  8007f0:	83 c2 01             	add    $0x1,%edx
  8007f3:	0f b6 01             	movzbl (%ecx),%eax
  8007f6:	84 c0                	test   %al,%al
  8007f8:	74 04                	je     8007fe <strcmp+0x1c>
  8007fa:	3a 02                	cmp    (%edx),%al
  8007fc:	74 ef                	je     8007ed <strcmp+0xb>
  8007fe:	0f b6 c0             	movzbl %al,%eax
  800801:	0f b6 12             	movzbl (%edx),%edx
  800804:	29 d0                	sub    %edx,%eax
  800806:	5d                   	pop    %ebp
  800807:	c3                   	ret

00800808 <strncmp>:
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	53                   	push   %ebx
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800812:	8b 55 10             	mov    0x10(%ebp),%edx
  800815:	eb 09                	jmp    800820 <strncmp+0x18>
  800817:	83 ea 01             	sub    $0x1,%edx
  80081a:	83 c0 01             	add    $0x1,%eax
  80081d:	83 c1 01             	add    $0x1,%ecx
  800820:	85 d2                	test   %edx,%edx
  800822:	74 18                	je     80083c <strncmp+0x34>
  800824:	0f b6 18             	movzbl (%eax),%ebx
  800827:	84 db                	test   %bl,%bl
  800829:	74 04                	je     80082f <strncmp+0x27>
  80082b:	3a 19                	cmp    (%ecx),%bl
  80082d:	74 e8                	je     800817 <strncmp+0xf>
  80082f:	0f b6 00             	movzbl (%eax),%eax
  800832:	0f b6 11             	movzbl (%ecx),%edx
  800835:	29 d0                	sub    %edx,%eax
  800837:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80083a:	c9                   	leave
  80083b:	c3                   	ret
  80083c:	b8 00 00 00 00       	mov    $0x0,%eax
  800841:	eb f4                	jmp    800837 <strncmp+0x2f>

00800843 <strchr>:
  800843:	55                   	push   %ebp
  800844:	89 e5                	mov    %esp,%ebp
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80084d:	eb 03                	jmp    800852 <strchr+0xf>
  80084f:	83 c0 01             	add    $0x1,%eax
  800852:	0f b6 10             	movzbl (%eax),%edx
  800855:	84 d2                	test   %dl,%dl
  800857:	74 06                	je     80085f <strchr+0x1c>
  800859:	38 ca                	cmp    %cl,%dl
  80085b:	75 f2                	jne    80084f <strchr+0xc>
  80085d:	eb 05                	jmp    800864 <strchr+0x21>
  80085f:	b8 00 00 00 00       	mov    $0x0,%eax
  800864:	5d                   	pop    %ebp
  800865:	c3                   	ret

00800866 <strfind>:
  800866:	55                   	push   %ebp
  800867:	89 e5                	mov    %esp,%ebp
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800870:	0f b6 10             	movzbl (%eax),%edx
  800873:	38 ca                	cmp    %cl,%dl
  800875:	74 09                	je     800880 <strfind+0x1a>
  800877:	84 d2                	test   %dl,%dl
  800879:	74 05                	je     800880 <strfind+0x1a>
  80087b:	83 c0 01             	add    $0x1,%eax
  80087e:	eb f0                	jmp    800870 <strfind+0xa>
  800880:	5d                   	pop    %ebp
  800881:	c3                   	ret

00800882 <memset>:
  800882:	55                   	push   %ebp
  800883:	89 e5                	mov    %esp,%ebp
  800885:	57                   	push   %edi
  800886:	8b 55 08             	mov    0x8(%ebp),%edx
  800889:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80088c:	85 c9                	test   %ecx,%ecx
  80088e:	74 24                	je     8008b4 <memset+0x32>
  800890:	89 d0                	mov    %edx,%eax
  800892:	09 c8                	or     %ecx,%eax
  800894:	a8 03                	test   $0x3,%al
  800896:	75 14                	jne    8008ac <memset+0x2a>
  800898:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  80089c:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008a2:	c1 e9 02             	shr    $0x2,%ecx
  8008a5:	89 d7                	mov    %edx,%edi
  8008a7:	fc                   	cld
  8008a8:	f3 ab                	rep stos %eax,%es:(%edi)
  8008aa:	eb 08                	jmp    8008b4 <memset+0x32>
  8008ac:	89 d7                	mov    %edx,%edi
  8008ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008b1:	fc                   	cld
  8008b2:	f3 aa                	rep stos %al,%es:(%edi)
  8008b4:	89 d0                	mov    %edx,%eax
  8008b6:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008b9:	c9                   	leave
  8008ba:	c3                   	ret

008008bb <memmove>:
  8008bb:	55                   	push   %ebp
  8008bc:	89 e5                	mov    %esp,%ebp
  8008be:	57                   	push   %edi
  8008bf:	56                   	push   %esi
  8008c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008c9:	39 c6                	cmp    %eax,%esi
  8008cb:	73 32                	jae    8008ff <memmove+0x44>
  8008cd:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008d0:	39 d0                	cmp    %edx,%eax
  8008d2:	73 2b                	jae    8008ff <memmove+0x44>
  8008d4:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008d7:	89 fe                	mov    %edi,%esi
  8008d9:	09 ce                	or     %ecx,%esi
  8008db:	09 d6                	or     %edx,%esi
  8008dd:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008e3:	75 0e                	jne    8008f3 <memmove+0x38>
  8008e5:	83 ef 04             	sub    $0x4,%edi
  8008e8:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008eb:	c1 e9 02             	shr    $0x2,%ecx
  8008ee:	fd                   	std
  8008ef:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008f1:	eb 09                	jmp    8008fc <memmove+0x41>
  8008f3:	83 ef 01             	sub    $0x1,%edi
  8008f6:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008f9:	fd                   	std
  8008fa:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008fc:	fc                   	cld
  8008fd:	eb 1a                	jmp    800919 <memmove+0x5e>
  8008ff:	89 c2                	mov    %eax,%edx
  800901:	09 ca                	or     %ecx,%edx
  800903:	09 f2                	or     %esi,%edx
  800905:	f6 c2 03             	test   $0x3,%dl
  800908:	75 0a                	jne    800914 <memmove+0x59>
  80090a:	c1 e9 02             	shr    $0x2,%ecx
  80090d:	89 c7                	mov    %eax,%edi
  80090f:	fc                   	cld
  800910:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800912:	eb 05                	jmp    800919 <memmove+0x5e>
  800914:	89 c7                	mov    %eax,%edi
  800916:	fc                   	cld
  800917:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800919:	5e                   	pop    %esi
  80091a:	5f                   	pop    %edi
  80091b:	5d                   	pop    %ebp
  80091c:	c3                   	ret

0080091d <memcpy>:
  80091d:	55                   	push   %ebp
  80091e:	89 e5                	mov    %esp,%ebp
  800920:	83 ec 0c             	sub    $0xc,%esp
  800923:	ff 75 10             	push   0x10(%ebp)
  800926:	ff 75 0c             	push   0xc(%ebp)
  800929:	ff 75 08             	push   0x8(%ebp)
  80092c:	e8 8a ff ff ff       	call   8008bb <memmove>
  800931:	c9                   	leave
  800932:	c3                   	ret

00800933 <memcmp>:
  800933:	55                   	push   %ebp
  800934:	89 e5                	mov    %esp,%ebp
  800936:	56                   	push   %esi
  800937:	53                   	push   %ebx
  800938:	8b 45 08             	mov    0x8(%ebp),%eax
  80093b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80093e:	89 c6                	mov    %eax,%esi
  800940:	03 75 10             	add    0x10(%ebp),%esi
  800943:	eb 06                	jmp    80094b <memcmp+0x18>
  800945:	83 c0 01             	add    $0x1,%eax
  800948:	83 c2 01             	add    $0x1,%edx
  80094b:	39 f0                	cmp    %esi,%eax
  80094d:	74 14                	je     800963 <memcmp+0x30>
  80094f:	0f b6 08             	movzbl (%eax),%ecx
  800952:	0f b6 1a             	movzbl (%edx),%ebx
  800955:	38 d9                	cmp    %bl,%cl
  800957:	74 ec                	je     800945 <memcmp+0x12>
  800959:	0f b6 c1             	movzbl %cl,%eax
  80095c:	0f b6 db             	movzbl %bl,%ebx
  80095f:	29 d8                	sub    %ebx,%eax
  800961:	eb 05                	jmp    800968 <memcmp+0x35>
  800963:	b8 00 00 00 00       	mov    $0x0,%eax
  800968:	5b                   	pop    %ebx
  800969:	5e                   	pop    %esi
  80096a:	5d                   	pop    %ebp
  80096b:	c3                   	ret

0080096c <memfind>:
  80096c:	55                   	push   %ebp
  80096d:	89 e5                	mov    %esp,%ebp
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800975:	89 c2                	mov    %eax,%edx
  800977:	03 55 10             	add    0x10(%ebp),%edx
  80097a:	eb 03                	jmp    80097f <memfind+0x13>
  80097c:	83 c0 01             	add    $0x1,%eax
  80097f:	39 d0                	cmp    %edx,%eax
  800981:	73 04                	jae    800987 <memfind+0x1b>
  800983:	38 08                	cmp    %cl,(%eax)
  800985:	75 f5                	jne    80097c <memfind+0x10>
  800987:	5d                   	pop    %ebp
  800988:	c3                   	ret

00800989 <strtol>:
  800989:	55                   	push   %ebp
  80098a:	89 e5                	mov    %esp,%ebp
  80098c:	57                   	push   %edi
  80098d:	56                   	push   %esi
  80098e:	53                   	push   %ebx
  80098f:	8b 55 08             	mov    0x8(%ebp),%edx
  800992:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800995:	eb 03                	jmp    80099a <strtol+0x11>
  800997:	83 c2 01             	add    $0x1,%edx
  80099a:	0f b6 02             	movzbl (%edx),%eax
  80099d:	3c 20                	cmp    $0x20,%al
  80099f:	74 f6                	je     800997 <strtol+0xe>
  8009a1:	3c 09                	cmp    $0x9,%al
  8009a3:	74 f2                	je     800997 <strtol+0xe>
  8009a5:	3c 2b                	cmp    $0x2b,%al
  8009a7:	74 2a                	je     8009d3 <strtol+0x4a>
  8009a9:	bf 00 00 00 00       	mov    $0x0,%edi
  8009ae:	3c 2d                	cmp    $0x2d,%al
  8009b0:	74 2b                	je     8009dd <strtol+0x54>
  8009b2:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009b8:	75 0f                	jne    8009c9 <strtol+0x40>
  8009ba:	80 3a 30             	cmpb   $0x30,(%edx)
  8009bd:	74 28                	je     8009e7 <strtol+0x5e>
  8009bf:	85 db                	test   %ebx,%ebx
  8009c1:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009c6:	0f 44 d8             	cmove  %eax,%ebx
  8009c9:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009ce:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009d1:	eb 46                	jmp    800a19 <strtol+0x90>
  8009d3:	83 c2 01             	add    $0x1,%edx
  8009d6:	bf 00 00 00 00       	mov    $0x0,%edi
  8009db:	eb d5                	jmp    8009b2 <strtol+0x29>
  8009dd:	83 c2 01             	add    $0x1,%edx
  8009e0:	bf 01 00 00 00       	mov    $0x1,%edi
  8009e5:	eb cb                	jmp    8009b2 <strtol+0x29>
  8009e7:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009eb:	74 0e                	je     8009fb <strtol+0x72>
  8009ed:	85 db                	test   %ebx,%ebx
  8009ef:	75 d8                	jne    8009c9 <strtol+0x40>
  8009f1:	83 c2 01             	add    $0x1,%edx
  8009f4:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009f9:	eb ce                	jmp    8009c9 <strtol+0x40>
  8009fb:	83 c2 02             	add    $0x2,%edx
  8009fe:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a03:	eb c4                	jmp    8009c9 <strtol+0x40>
  800a05:	0f be c0             	movsbl %al,%eax
  800a08:	83 e8 30             	sub    $0x30,%eax
  800a0b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a0e:	7d 3a                	jge    800a4a <strtol+0xc1>
  800a10:	83 c2 01             	add    $0x1,%edx
  800a13:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a17:	01 c1                	add    %eax,%ecx
  800a19:	0f b6 02             	movzbl (%edx),%eax
  800a1c:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a1f:	89 f3                	mov    %esi,%ebx
  800a21:	80 fb 09             	cmp    $0x9,%bl
  800a24:	76 df                	jbe    800a05 <strtol+0x7c>
  800a26:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a29:	89 f3                	mov    %esi,%ebx
  800a2b:	80 fb 19             	cmp    $0x19,%bl
  800a2e:	77 08                	ja     800a38 <strtol+0xaf>
  800a30:	0f be c0             	movsbl %al,%eax
  800a33:	83 e8 57             	sub    $0x57,%eax
  800a36:	eb d3                	jmp    800a0b <strtol+0x82>
  800a38:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a3b:	89 f3                	mov    %esi,%ebx
  800a3d:	80 fb 19             	cmp    $0x19,%bl
  800a40:	77 08                	ja     800a4a <strtol+0xc1>
  800a42:	0f be c0             	movsbl %al,%eax
  800a45:	83 e8 37             	sub    $0x37,%eax
  800a48:	eb c1                	jmp    800a0b <strtol+0x82>
  800a4a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a4e:	74 05                	je     800a55 <strtol+0xcc>
  800a50:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a53:	89 10                	mov    %edx,(%eax)
  800a55:	89 c8                	mov    %ecx,%eax
  800a57:	f7 d8                	neg    %eax
  800a59:	85 ff                	test   %edi,%edi
  800a5b:	0f 45 c8             	cmovne %eax,%ecx
  800a5e:	89 c8                	mov    %ecx,%eax
  800a60:	5b                   	pop    %ebx
  800a61:	5e                   	pop    %esi
  800a62:	5f                   	pop    %edi
  800a63:	5d                   	pop    %ebp
  800a64:	c3                   	ret

00800a65 <syscall>:
  800a65:	55                   	push   %ebp
  800a66:	89 e5                	mov    %esp,%ebp
  800a68:	57                   	push   %edi
  800a69:	56                   	push   %esi
  800a6a:	53                   	push   %ebx
  800a6b:	83 ec 1c             	sub    $0x1c,%esp
  800a6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a71:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a74:	89 ca                	mov    %ecx,%edx
  800a76:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a79:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a7c:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a7f:	8b 75 14             	mov    0x14(%ebp),%esi
  800a82:	cd 30                	int    $0x30
  800a84:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a88:	74 04                	je     800a8e <syscall+0x29>
  800a8a:	85 c0                	test   %eax,%eax
  800a8c:	7f 08                	jg     800a96 <syscall+0x31>
  800a8e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a91:	5b                   	pop    %ebx
  800a92:	5e                   	pop    %esi
  800a93:	5f                   	pop    %edi
  800a94:	5d                   	pop    %ebp
  800a95:	c3                   	ret
  800a96:	83 ec 0c             	sub    $0xc,%esp
  800a99:	50                   	push   %eax
  800a9a:	ff 75 e0             	push   -0x20(%ebp)
  800a9d:	68 80 10 80 00       	push   $0x801080
  800aa2:	6a 1e                	push   $0x1e
  800aa4:	68 9d 10 80 00       	push   $0x80109d
  800aa9:	e8 63 f6 ff ff       	call   800111 <_panic>

00800aae <sys_cputs>:
  800aae:	55                   	push   %ebp
  800aaf:	89 e5                	mov    %esp,%ebp
  800ab1:	83 ec 08             	sub    $0x8,%esp
  800ab4:	6a 00                	push   $0x0
  800ab6:	6a 00                	push   $0x0
  800ab8:	6a 00                	push   $0x0
  800aba:	ff 75 0c             	push   0xc(%ebp)
  800abd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ac0:	ba 00 00 00 00       	mov    $0x0,%edx
  800ac5:	b8 00 00 00 00       	mov    $0x0,%eax
  800aca:	e8 96 ff ff ff       	call   800a65 <syscall>
  800acf:	83 c4 10             	add    $0x10,%esp
  800ad2:	c9                   	leave
  800ad3:	c3                   	ret

00800ad4 <sys_cgetc>:
  800ad4:	55                   	push   %ebp
  800ad5:	89 e5                	mov    %esp,%ebp
  800ad7:	83 ec 08             	sub    $0x8,%esp
  800ada:	6a 00                	push   $0x0
  800adc:	6a 00                	push   $0x0
  800ade:	6a 00                	push   $0x0
  800ae0:	6a 00                	push   $0x0
  800ae2:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ae7:	ba 00 00 00 00       	mov    $0x0,%edx
  800aec:	b8 01 00 00 00       	mov    $0x1,%eax
  800af1:	e8 6f ff ff ff       	call   800a65 <syscall>
  800af6:	c9                   	leave
  800af7:	c3                   	ret

00800af8 <sys_env_destroy>:
  800af8:	55                   	push   %ebp
  800af9:	89 e5                	mov    %esp,%ebp
  800afb:	83 ec 08             	sub    $0x8,%esp
  800afe:	6a 00                	push   $0x0
  800b00:	6a 00                	push   $0x0
  800b02:	6a 00                	push   $0x0
  800b04:	6a 00                	push   $0x0
  800b06:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b09:	ba 01 00 00 00       	mov    $0x1,%edx
  800b0e:	b8 03 00 00 00       	mov    $0x3,%eax
  800b13:	e8 4d ff ff ff       	call   800a65 <syscall>
  800b18:	c9                   	leave
  800b19:	c3                   	ret

00800b1a <sys_getenvid>:
  800b1a:	55                   	push   %ebp
  800b1b:	89 e5                	mov    %esp,%ebp
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	6a 00                	push   $0x0
  800b22:	6a 00                	push   $0x0
  800b24:	6a 00                	push   $0x0
  800b26:	6a 00                	push   $0x0
  800b28:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b2d:	ba 00 00 00 00       	mov    $0x0,%edx
  800b32:	b8 02 00 00 00       	mov    $0x2,%eax
  800b37:	e8 29 ff ff ff       	call   800a65 <syscall>
  800b3c:	c9                   	leave
  800b3d:	c3                   	ret

00800b3e <sys_yield>:
  800b3e:	55                   	push   %ebp
  800b3f:	89 e5                	mov    %esp,%ebp
  800b41:	83 ec 08             	sub    $0x8,%esp
  800b44:	6a 00                	push   $0x0
  800b46:	6a 00                	push   $0x0
  800b48:	6a 00                	push   $0x0
  800b4a:	6a 00                	push   $0x0
  800b4c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b51:	ba 00 00 00 00       	mov    $0x0,%edx
  800b56:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b5b:	e8 05 ff ff ff       	call   800a65 <syscall>
  800b60:	83 c4 10             	add    $0x10,%esp
  800b63:	c9                   	leave
  800b64:	c3                   	ret

00800b65 <sys_page_alloc>:
  800b65:	55                   	push   %ebp
  800b66:	89 e5                	mov    %esp,%ebp
  800b68:	83 ec 08             	sub    $0x8,%esp
  800b6b:	6a 00                	push   $0x0
  800b6d:	6a 00                	push   $0x0
  800b6f:	ff 75 10             	push   0x10(%ebp)
  800b72:	ff 75 0c             	push   0xc(%ebp)
  800b75:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b78:	ba 01 00 00 00       	mov    $0x1,%edx
  800b7d:	b8 04 00 00 00       	mov    $0x4,%eax
  800b82:	e8 de fe ff ff       	call   800a65 <syscall>
  800b87:	c9                   	leave
  800b88:	c3                   	ret

00800b89 <sys_page_map>:
  800b89:	55                   	push   %ebp
  800b8a:	89 e5                	mov    %esp,%ebp
  800b8c:	83 ec 08             	sub    $0x8,%esp
  800b8f:	ff 75 18             	push   0x18(%ebp)
  800b92:	ff 75 14             	push   0x14(%ebp)
  800b95:	ff 75 10             	push   0x10(%ebp)
  800b98:	ff 75 0c             	push   0xc(%ebp)
  800b9b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b9e:	ba 01 00 00 00       	mov    $0x1,%edx
  800ba3:	b8 05 00 00 00       	mov    $0x5,%eax
  800ba8:	e8 b8 fe ff ff       	call   800a65 <syscall>
  800bad:	c9                   	leave
  800bae:	c3                   	ret

00800baf <sys_page_unmap>:
  800baf:	55                   	push   %ebp
  800bb0:	89 e5                	mov    %esp,%ebp
  800bb2:	83 ec 08             	sub    $0x8,%esp
  800bb5:	6a 00                	push   $0x0
  800bb7:	6a 00                	push   $0x0
  800bb9:	6a 00                	push   $0x0
  800bbb:	ff 75 0c             	push   0xc(%ebp)
  800bbe:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc1:	ba 01 00 00 00       	mov    $0x1,%edx
  800bc6:	b8 06 00 00 00       	mov    $0x6,%eax
  800bcb:	e8 95 fe ff ff       	call   800a65 <syscall>
  800bd0:	c9                   	leave
  800bd1:	c3                   	ret

00800bd2 <sys_env_set_status>:
  800bd2:	55                   	push   %ebp
  800bd3:	89 e5                	mov    %esp,%ebp
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	6a 00                	push   $0x0
  800bda:	6a 00                	push   $0x0
  800bdc:	6a 00                	push   $0x0
  800bde:	ff 75 0c             	push   0xc(%ebp)
  800be1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800be4:	ba 01 00 00 00       	mov    $0x1,%edx
  800be9:	b8 08 00 00 00       	mov    $0x8,%eax
  800bee:	e8 72 fe ff ff       	call   800a65 <syscall>
  800bf3:	c9                   	leave
  800bf4:	c3                   	ret

00800bf5 <sys_env_set_pgfault_upcall>:
  800bf5:	55                   	push   %ebp
  800bf6:	89 e5                	mov    %esp,%ebp
  800bf8:	83 ec 08             	sub    $0x8,%esp
  800bfb:	6a 00                	push   $0x0
  800bfd:	6a 00                	push   $0x0
  800bff:	6a 00                	push   $0x0
  800c01:	ff 75 0c             	push   0xc(%ebp)
  800c04:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c07:	ba 01 00 00 00       	mov    $0x1,%edx
  800c0c:	b8 09 00 00 00       	mov    $0x9,%eax
  800c11:	e8 4f fe ff ff       	call   800a65 <syscall>
  800c16:	c9                   	leave
  800c17:	c3                   	ret

00800c18 <sys_ipc_try_send>:
  800c18:	55                   	push   %ebp
  800c19:	89 e5                	mov    %esp,%ebp
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	6a 00                	push   $0x0
  800c20:	ff 75 14             	push   0x14(%ebp)
  800c23:	ff 75 10             	push   0x10(%ebp)
  800c26:	ff 75 0c             	push   0xc(%ebp)
  800c29:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c2c:	ba 00 00 00 00       	mov    $0x0,%edx
  800c31:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c36:	e8 2a fe ff ff       	call   800a65 <syscall>
  800c3b:	c9                   	leave
  800c3c:	c3                   	ret

00800c3d <sys_ipc_recv>:
  800c3d:	55                   	push   %ebp
  800c3e:	89 e5                	mov    %esp,%ebp
  800c40:	83 ec 08             	sub    $0x8,%esp
  800c43:	6a 00                	push   $0x0
  800c45:	6a 00                	push   $0x0
  800c47:	6a 00                	push   $0x0
  800c49:	6a 00                	push   $0x0
  800c4b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c4e:	ba 01 00 00 00       	mov    $0x1,%edx
  800c53:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c58:	e8 08 fe ff ff       	call   800a65 <syscall>
  800c5d:	c9                   	leave
  800c5e:	c3                   	ret

00800c5f <sys_env_get_priority>:
  800c5f:	55                   	push   %ebp
  800c60:	89 e5                	mov    %esp,%ebp
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	6a 00                	push   $0x0
  800c67:	6a 00                	push   $0x0
  800c69:	6a 00                	push   $0x0
  800c6b:	6a 00                	push   $0x0
  800c6d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c70:	ba 00 00 00 00       	mov    $0x0,%edx
  800c75:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c7a:	e8 e6 fd ff ff       	call   800a65 <syscall>
  800c7f:	c9                   	leave
  800c80:	c3                   	ret

00800c81 <sys_env_set_priority>:
  800c81:	55                   	push   %ebp
  800c82:	89 e5                	mov    %esp,%ebp
  800c84:	83 ec 08             	sub    $0x8,%esp
  800c87:	6a 00                	push   $0x0
  800c89:	6a 00                	push   $0x0
  800c8b:	6a 00                	push   $0x0
  800c8d:	ff 75 0c             	push   0xc(%ebp)
  800c90:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c93:	ba 00 00 00 00       	mov    $0x0,%edx
  800c98:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c9d:	e8 c3 fd ff ff       	call   800a65 <syscall>
  800ca2:	c9                   	leave
  800ca3:	c3                   	ret

00800ca4 <set_pgfault_handler>:
  800ca4:	55                   	push   %ebp
  800ca5:	89 e5                	mov    %esp,%ebp
  800ca7:	83 ec 08             	sub    $0x8,%esp
  800caa:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  800cb1:	74 0a                	je     800cbd <set_pgfault_handler+0x19>
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb6:	a3 08 20 80 00       	mov    %eax,0x802008
  800cbb:	c9                   	leave
  800cbc:	c3                   	ret
  800cbd:	83 ec 04             	sub    $0x4,%esp
  800cc0:	6a 07                	push   $0x7
  800cc2:	68 00 f0 bf ee       	push   $0xeebff000
  800cc7:	6a 00                	push   $0x0
  800cc9:	e8 97 fe ff ff       	call   800b65 <sys_page_alloc>
  800cce:	83 c4 10             	add    $0x10,%esp
  800cd1:	85 c0                	test   %eax,%eax
  800cd3:	78 e6                	js     800cbb <set_pgfault_handler+0x17>
  800cd5:	83 ec 08             	sub    $0x8,%esp
  800cd8:	68 ed 0c 80 00       	push   $0x800ced
  800cdd:	6a 00                	push   $0x0
  800cdf:	e8 11 ff ff ff       	call   800bf5 <sys_env_set_pgfault_upcall>
  800ce4:	83 c4 10             	add    $0x10,%esp
  800ce7:	85 c0                	test   %eax,%eax
  800ce9:	79 c8                	jns    800cb3 <set_pgfault_handler+0xf>
  800ceb:	eb ce                	jmp    800cbb <set_pgfault_handler+0x17>

00800ced <_pgfault_upcall>:
  800ced:	54                   	push   %esp
  800cee:	a1 08 20 80 00       	mov    0x802008,%eax
  800cf3:	ff d0                	call   *%eax
  800cf5:	83 c4 04             	add    $0x4,%esp
  800cf8:	8b 44 24 28          	mov    0x28(%esp),%eax
  800cfc:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  800d00:	83 eb 04             	sub    $0x4,%ebx
  800d03:	89 03                	mov    %eax,(%ebx)
  800d05:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  800d09:	58                   	pop    %eax
  800d0a:	58                   	pop    %eax
  800d0b:	61                   	popa
  800d0c:	83 c4 04             	add    $0x4,%esp
  800d0f:	9d                   	popf
  800d10:	5c                   	pop    %esp
  800d11:	c3                   	ret
  800d12:	66 90                	xchg   %ax,%ax
  800d14:	66 90                	xchg   %ax,%ax
  800d16:	66 90                	xchg   %ax,%ax
  800d18:	66 90                	xchg   %ax,%ax
  800d1a:	66 90                	xchg   %ax,%ax
  800d1c:	66 90                	xchg   %ax,%ax
  800d1e:	66 90                	xchg   %ax,%ax

00800d20 <__udivdi3>:
  800d20:	f3 0f 1e fb          	endbr32
  800d24:	55                   	push   %ebp
  800d25:	89 e5                	mov    %esp,%ebp
  800d27:	57                   	push   %edi
  800d28:	56                   	push   %esi
  800d29:	53                   	push   %ebx
  800d2a:	83 ec 1c             	sub    $0x1c,%esp
  800d2d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800d30:	8b 45 14             	mov    0x14(%ebp),%eax
  800d33:	8b 75 0c             	mov    0xc(%ebp),%esi
  800d36:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800d39:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800d3c:	85 c0                	test   %eax,%eax
  800d3e:	75 20                	jne    800d60 <__udivdi3+0x40>
  800d40:	39 de                	cmp    %ebx,%esi
  800d42:	73 54                	jae    800d98 <__udivdi3+0x78>
  800d44:	89 f8                	mov    %edi,%eax
  800d46:	31 ff                	xor    %edi,%edi
  800d48:	89 f2                	mov    %esi,%edx
  800d4a:	f7 f3                	div    %ebx
  800d4c:	89 fa                	mov    %edi,%edx
  800d4e:	83 c4 1c             	add    $0x1c,%esp
  800d51:	5b                   	pop    %ebx
  800d52:	5e                   	pop    %esi
  800d53:	5f                   	pop    %edi
  800d54:	5d                   	pop    %ebp
  800d55:	c3                   	ret
  800d56:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d5d:	00 
  800d5e:	66 90                	xchg   %ax,%ax
  800d60:	39 c6                	cmp    %eax,%esi
  800d62:	73 14                	jae    800d78 <__udivdi3+0x58>
  800d64:	31 ff                	xor    %edi,%edi
  800d66:	31 c0                	xor    %eax,%eax
  800d68:	89 fa                	mov    %edi,%edx
  800d6a:	83 c4 1c             	add    $0x1c,%esp
  800d6d:	5b                   	pop    %ebx
  800d6e:	5e                   	pop    %esi
  800d6f:	5f                   	pop    %edi
  800d70:	5d                   	pop    %ebp
  800d71:	c3                   	ret
  800d72:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d78:	0f bd f8             	bsr    %eax,%edi
  800d7b:	83 f7 1f             	xor    $0x1f,%edi
  800d7e:	75 48                	jne    800dc8 <__udivdi3+0xa8>
  800d80:	39 f0                	cmp    %esi,%eax
  800d82:	72 07                	jb     800d8b <__udivdi3+0x6b>
  800d84:	31 c0                	xor    %eax,%eax
  800d86:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d89:	72 dd                	jb     800d68 <__udivdi3+0x48>
  800d8b:	b8 01 00 00 00       	mov    $0x1,%eax
  800d90:	eb d6                	jmp    800d68 <__udivdi3+0x48>
  800d92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d98:	89 d9                	mov    %ebx,%ecx
  800d9a:	85 db                	test   %ebx,%ebx
  800d9c:	75 0b                	jne    800da9 <__udivdi3+0x89>
  800d9e:	b8 01 00 00 00       	mov    $0x1,%eax
  800da3:	31 d2                	xor    %edx,%edx
  800da5:	f7 f3                	div    %ebx
  800da7:	89 c1                	mov    %eax,%ecx
  800da9:	31 d2                	xor    %edx,%edx
  800dab:	89 f0                	mov    %esi,%eax
  800dad:	f7 f1                	div    %ecx
  800daf:	89 c6                	mov    %eax,%esi
  800db1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800db4:	89 f7                	mov    %esi,%edi
  800db6:	f7 f1                	div    %ecx
  800db8:	89 fa                	mov    %edi,%edx
  800dba:	83 c4 1c             	add    $0x1c,%esp
  800dbd:	5b                   	pop    %ebx
  800dbe:	5e                   	pop    %esi
  800dbf:	5f                   	pop    %edi
  800dc0:	5d                   	pop    %ebp
  800dc1:	c3                   	ret
  800dc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800dc8:	89 f9                	mov    %edi,%ecx
  800dca:	ba 20 00 00 00       	mov    $0x20,%edx
  800dcf:	29 fa                	sub    %edi,%edx
  800dd1:	d3 e0                	shl    %cl,%eax
  800dd3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800dd6:	89 d1                	mov    %edx,%ecx
  800dd8:	89 d8                	mov    %ebx,%eax
  800dda:	d3 e8                	shr    %cl,%eax
  800ddc:	89 c1                	mov    %eax,%ecx
  800dde:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800de1:	09 c1                	or     %eax,%ecx
  800de3:	89 f0                	mov    %esi,%eax
  800de5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800de8:	89 f9                	mov    %edi,%ecx
  800dea:	d3 e3                	shl    %cl,%ebx
  800dec:	89 d1                	mov    %edx,%ecx
  800dee:	d3 e8                	shr    %cl,%eax
  800df0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800df3:	89 f9                	mov    %edi,%ecx
  800df5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800df8:	d3 e6                	shl    %cl,%esi
  800dfa:	89 d1                	mov    %edx,%ecx
  800dfc:	d3 eb                	shr    %cl,%ebx
  800dfe:	09 f3                	or     %esi,%ebx
  800e00:	89 c6                	mov    %eax,%esi
  800e02:	89 f2                	mov    %esi,%edx
  800e04:	89 d8                	mov    %ebx,%eax
  800e06:	f7 75 e0             	divl   -0x20(%ebp)
  800e09:	89 d6                	mov    %edx,%esi
  800e0b:	89 c3                	mov    %eax,%ebx
  800e0d:	f7 65 dc             	mull   -0x24(%ebp)
  800e10:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e13:	39 d6                	cmp    %edx,%esi
  800e15:	72 21                	jb     800e38 <__udivdi3+0x118>
  800e17:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800e1a:	89 f9                	mov    %edi,%ecx
  800e1c:	d3 e2                	shl    %cl,%edx
  800e1e:	39 c2                	cmp    %eax,%edx
  800e20:	73 07                	jae    800e29 <__udivdi3+0x109>
  800e22:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e25:	39 d6                	cmp    %edx,%esi
  800e27:	74 0f                	je     800e38 <__udivdi3+0x118>
  800e29:	89 d8                	mov    %ebx,%eax
  800e2b:	31 ff                	xor    %edi,%edi
  800e2d:	e9 36 ff ff ff       	jmp    800d68 <__udivdi3+0x48>
  800e32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800e38:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800e3b:	31 ff                	xor    %edi,%edi
  800e3d:	e9 26 ff ff ff       	jmp    800d68 <__udivdi3+0x48>
  800e42:	66 90                	xchg   %ax,%ax
  800e44:	66 90                	xchg   %ax,%ax
  800e46:	66 90                	xchg   %ax,%ax
  800e48:	66 90                	xchg   %ax,%ax
  800e4a:	66 90                	xchg   %ax,%ax
  800e4c:	66 90                	xchg   %ax,%ax
  800e4e:	66 90                	xchg   %ax,%ax

00800e50 <__umoddi3>:
  800e50:	f3 0f 1e fb          	endbr32
  800e54:	55                   	push   %ebp
  800e55:	89 e5                	mov    %esp,%ebp
  800e57:	57                   	push   %edi
  800e58:	56                   	push   %esi
  800e59:	53                   	push   %ebx
  800e5a:	83 ec 2c             	sub    $0x2c,%esp
  800e5d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800e60:	8b 45 14             	mov    0x14(%ebp),%eax
  800e63:	8b 75 08             	mov    0x8(%ebp),%esi
  800e66:	8b 7d 10             	mov    0x10(%ebp),%edi
  800e69:	89 da                	mov    %ebx,%edx
  800e6b:	85 c0                	test   %eax,%eax
  800e6d:	75 19                	jne    800e88 <__umoddi3+0x38>
  800e6f:	39 fb                	cmp    %edi,%ebx
  800e71:	73 5d                	jae    800ed0 <__umoddi3+0x80>
  800e73:	89 f0                	mov    %esi,%eax
  800e75:	f7 f7                	div    %edi
  800e77:	89 d0                	mov    %edx,%eax
  800e79:	31 d2                	xor    %edx,%edx
  800e7b:	83 c4 2c             	add    $0x2c,%esp
  800e7e:	5b                   	pop    %ebx
  800e7f:	5e                   	pop    %esi
  800e80:	5f                   	pop    %edi
  800e81:	5d                   	pop    %ebp
  800e82:	c3                   	ret
  800e83:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e88:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e8b:	39 c3                	cmp    %eax,%ebx
  800e8d:	73 11                	jae    800ea0 <__umoddi3+0x50>
  800e8f:	89 f0                	mov    %esi,%eax
  800e91:	83 c4 2c             	add    $0x2c,%esp
  800e94:	5b                   	pop    %ebx
  800e95:	5e                   	pop    %esi
  800e96:	5f                   	pop    %edi
  800e97:	5d                   	pop    %ebp
  800e98:	c3                   	ret
  800e99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800ea0:	0f bd c8             	bsr    %eax,%ecx
  800ea3:	83 f1 1f             	xor    $0x1f,%ecx
  800ea6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800ea9:	75 45                	jne    800ef0 <__umoddi3+0xa0>
  800eab:	39 d8                	cmp    %ebx,%eax
  800ead:	0f 82 d5 00 00 00    	jb     800f88 <__umoddi3+0x138>
  800eb3:	39 fe                	cmp    %edi,%esi
  800eb5:	0f 83 cd 00 00 00    	jae    800f88 <__umoddi3+0x138>
  800ebb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ebe:	83 c4 2c             	add    $0x2c,%esp
  800ec1:	5b                   	pop    %ebx
  800ec2:	5e                   	pop    %esi
  800ec3:	5f                   	pop    %edi
  800ec4:	5d                   	pop    %ebp
  800ec5:	c3                   	ret
  800ec6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ecd:	00 
  800ece:	66 90                	xchg   %ax,%ax
  800ed0:	89 f9                	mov    %edi,%ecx
  800ed2:	85 ff                	test   %edi,%edi
  800ed4:	75 0b                	jne    800ee1 <__umoddi3+0x91>
  800ed6:	b8 01 00 00 00       	mov    $0x1,%eax
  800edb:	31 d2                	xor    %edx,%edx
  800edd:	f7 f7                	div    %edi
  800edf:	89 c1                	mov    %eax,%ecx
  800ee1:	89 d8                	mov    %ebx,%eax
  800ee3:	31 d2                	xor    %edx,%edx
  800ee5:	f7 f1                	div    %ecx
  800ee7:	89 f0                	mov    %esi,%eax
  800ee9:	f7 f1                	div    %ecx
  800eeb:	eb 8a                	jmp    800e77 <__umoddi3+0x27>
  800eed:	8d 76 00             	lea    0x0(%esi),%esi
  800ef0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800ef3:	ba 20 00 00 00       	mov    $0x20,%edx
  800ef8:	29 ca                	sub    %ecx,%edx
  800efa:	d3 e0                	shl    %cl,%eax
  800efc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800eff:	89 d1                	mov    %edx,%ecx
  800f01:	89 f8                	mov    %edi,%eax
  800f03:	d3 e8                	shr    %cl,%eax
  800f05:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800f08:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f0c:	89 c2                	mov    %eax,%edx
  800f0e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800f11:	d3 e7                	shl    %cl,%edi
  800f13:	09 c2                	or     %eax,%edx
  800f15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f18:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800f1b:	89 f7                	mov    %esi,%edi
  800f1d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800f20:	89 da                	mov    %ebx,%edx
  800f22:	89 c1                	mov    %eax,%ecx
  800f24:	d3 ea                	shr    %cl,%edx
  800f26:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f2a:	d3 e3                	shl    %cl,%ebx
  800f2c:	89 c1                	mov    %eax,%ecx
  800f2e:	d3 ef                	shr    %cl,%edi
  800f30:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800f34:	89 f8                	mov    %edi,%eax
  800f36:	d3 e6                	shl    %cl,%esi
  800f38:	09 d8                	or     %ebx,%eax
  800f3a:	f7 75 dc             	divl   -0x24(%ebp)
  800f3d:	89 d3                	mov    %edx,%ebx
  800f3f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800f42:	89 f7                	mov    %esi,%edi
  800f44:	f7 65 d8             	mull   -0x28(%ebp)
  800f47:	89 c6                	mov    %eax,%esi
  800f49:	89 d1                	mov    %edx,%ecx
  800f4b:	39 d3                	cmp    %edx,%ebx
  800f4d:	72 06                	jb     800f55 <__umoddi3+0x105>
  800f4f:	75 0e                	jne    800f5f <__umoddi3+0x10f>
  800f51:	39 c7                	cmp    %eax,%edi
  800f53:	73 0a                	jae    800f5f <__umoddi3+0x10f>
  800f55:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800f58:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800f5b:	89 d1                	mov    %edx,%ecx
  800f5d:	89 c6                	mov    %eax,%esi
  800f5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800f62:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800f65:	29 f0                	sub    %esi,%eax
  800f67:	19 cb                	sbb    %ecx,%ebx
  800f69:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800f6d:	89 da                	mov    %ebx,%edx
  800f6f:	d3 e2                	shl    %cl,%edx
  800f71:	89 f9                	mov    %edi,%ecx
  800f73:	d3 e8                	shr    %cl,%eax
  800f75:	d3 eb                	shr    %cl,%ebx
  800f77:	09 d0                	or     %edx,%eax
  800f79:	89 da                	mov    %ebx,%edx
  800f7b:	83 c4 2c             	add    $0x2c,%esp
  800f7e:	5b                   	pop    %ebx
  800f7f:	5e                   	pop    %esi
  800f80:	5f                   	pop    %edi
  800f81:	5d                   	pop    %ebp
  800f82:	c3                   	ret
  800f83:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f88:	89 da                	mov    %ebx,%edx
  800f8a:	29 fe                	sub    %edi,%esi
  800f8c:	19 c2                	sbb    %eax,%edx
  800f8e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f91:	e9 25 ff ff ff       	jmp    800ebb <__umoddi3+0x6b>
