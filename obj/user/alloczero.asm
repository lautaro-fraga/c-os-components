
obj/user/alloczero:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 03 01 00 00       	call   800134 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <write>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	56                   	push   %esi
  800037:	53                   	push   %ebx
  800038:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80003b:	8b 75 0c             	mov    0xc(%ebp),%esi
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	6a 07                	push   $0x7
  800043:	53                   	push   %ebx
  800044:	6a 00                	push   $0x0
  800046:	e8 99 0b 00 00       	call   800be4 <sys_page_alloc>
  80004b:	83 c4 10             	add    $0x10,%esp
  80004e:	85 c0                	test   %eax,%eax
  800050:	78 1c                	js     80006e <write+0x3b>
  800052:	66 89 33             	mov    %si,(%ebx)
  800055:	83 ec 08             	sub    $0x8,%esp
  800058:	53                   	push   %ebx
  800059:	6a 00                	push   $0x0
  80005b:	e8 ce 0b 00 00       	call   800c2e <sys_page_unmap>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	85 c0                	test   %eax,%eax
  800065:	78 19                	js     800080 <write+0x4d>
  800067:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80006a:	5b                   	pop    %ebx
  80006b:	5e                   	pop    %esi
  80006c:	5d                   	pop    %ebp
  80006d:	c3                   	ret
  80006e:	50                   	push   %eax
  80006f:	68 c0 0f 80 00       	push   $0x800fc0
  800074:	6a 0b                	push   $0xb
  800076:	68 d3 0f 80 00       	push   $0x800fd3
  80007b:	e8 10 01 00 00       	call   800190 <_panic>
  800080:	50                   	push   %eax
  800081:	68 e4 0f 80 00       	push   $0x800fe4
  800086:	6a 0e                	push   $0xe
  800088:	68 d3 0f 80 00       	push   $0x800fd3
  80008d:	e8 fe 00 00 00       	call   800190 <_panic>

00800092 <check>:
  800092:	55                   	push   %ebp
  800093:	89 e5                	mov    %esp,%ebp
  800095:	53                   	push   %ebx
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80009c:	6a 05                	push   $0x5
  80009e:	53                   	push   %ebx
  80009f:	6a 00                	push   $0x0
  8000a1:	e8 3e 0b 00 00       	call   800be4 <sys_page_alloc>
  8000a6:	83 c4 10             	add    $0x10,%esp
  8000a9:	85 c0                	test   %eax,%eax
  8000ab:	78 1d                	js     8000ca <check+0x38>
  8000ad:	66 83 3b 00          	cmpw   $0x0,(%ebx)
  8000b1:	75 29                	jne    8000dc <check+0x4a>
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	53                   	push   %ebx
  8000b7:	6a 00                	push   $0x0
  8000b9:	e8 70 0b 00 00       	call   800c2e <sys_page_unmap>
  8000be:	83 c4 10             	add    $0x10,%esp
  8000c1:	85 c0                	test   %eax,%eax
  8000c3:	78 2b                	js     8000f0 <check+0x5e>
  8000c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000c8:	c9                   	leave
  8000c9:	c3                   	ret
  8000ca:	50                   	push   %eax
  8000cb:	68 c0 0f 80 00       	push   $0x800fc0
  8000d0:	6a 17                	push   $0x17
  8000d2:	68 d3 0f 80 00       	push   $0x800fd3
  8000d7:	e8 b4 00 00 00       	call   800190 <_panic>
  8000dc:	83 ec 04             	sub    $0x4,%esp
  8000df:	68 e8 10 80 00       	push   $0x8010e8
  8000e4:	6a 19                	push   $0x19
  8000e6:	68 d3 0f 80 00       	push   $0x800fd3
  8000eb:	e8 a0 00 00 00       	call   800190 <_panic>
  8000f0:	50                   	push   %eax
  8000f1:	68 e4 0f 80 00       	push   $0x800fe4
  8000f6:	6a 1b                	push   $0x1b
  8000f8:	68 d3 0f 80 00       	push   $0x800fd3
  8000fd:	e8 8e 00 00 00       	call   800190 <_panic>

00800102 <umain>:
  800102:	55                   	push   %ebp
  800103:	89 e5                	mov    %esp,%ebp
  800105:	83 ec 10             	sub    $0x10,%esp
  800108:	68 08 75 00 00       	push   $0x7508
  80010d:	68 00 00 40 00       	push   $0x400000
  800112:	e8 1c ff ff ff       	call   800033 <write>
  800117:	c7 04 24 00 00 40 00 	movl   $0x400000,(%esp)
  80011e:	e8 6f ff ff ff       	call   800092 <check>
  800123:	c7 04 24 18 11 80 00 	movl   $0x801118,(%esp)
  80012a:	e8 3c 01 00 00       	call   80026b <cprintf>
  80012f:	83 c4 10             	add    $0x10,%esp
  800132:	c9                   	leave
  800133:	c3                   	ret

00800134 <libmain>:
  800134:	55                   	push   %ebp
  800135:	89 e5                	mov    %esp,%ebp
  800137:	56                   	push   %esi
  800138:	53                   	push   %ebx
  800139:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80013c:	8b 75 0c             	mov    0xc(%ebp),%esi
  80013f:	e8 55 0a 00 00       	call   800b99 <sys_getenvid>
  800144:	85 c0                	test   %eax,%eax
  800146:	78 12                	js     80015a <libmain+0x26>
  800148:	25 ff 03 00 00       	and    $0x3ff,%eax
  80014d:	c1 e0 07             	shl    $0x7,%eax
  800150:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800155:	a3 04 20 80 00       	mov    %eax,0x802004
  80015a:	85 db                	test   %ebx,%ebx
  80015c:	7e 07                	jle    800165 <libmain+0x31>
  80015e:	8b 06                	mov    (%esi),%eax
  800160:	a3 00 20 80 00       	mov    %eax,0x802000
  800165:	83 ec 08             	sub    $0x8,%esp
  800168:	56                   	push   %esi
  800169:	53                   	push   %ebx
  80016a:	e8 93 ff ff ff       	call   800102 <umain>
  80016f:	e8 0a 00 00 00       	call   80017e <exit>
  800174:	83 c4 10             	add    $0x10,%esp
  800177:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80017a:	5b                   	pop    %ebx
  80017b:	5e                   	pop    %esi
  80017c:	5d                   	pop    %ebp
  80017d:	c3                   	ret

0080017e <exit>:
  80017e:	55                   	push   %ebp
  80017f:	89 e5                	mov    %esp,%ebp
  800181:	83 ec 14             	sub    $0x14,%esp
  800184:	6a 00                	push   $0x0
  800186:	e8 ec 09 00 00       	call   800b77 <sys_env_destroy>
  80018b:	83 c4 10             	add    $0x10,%esp
  80018e:	c9                   	leave
  80018f:	c3                   	ret

00800190 <_panic>:
  800190:	55                   	push   %ebp
  800191:	89 e5                	mov    %esp,%ebp
  800193:	56                   	push   %esi
  800194:	53                   	push   %ebx
  800195:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800198:	8b 35 00 20 80 00    	mov    0x802000,%esi
  80019e:	e8 f6 09 00 00       	call   800b99 <sys_getenvid>
  8001a3:	83 ec 0c             	sub    $0xc,%esp
  8001a6:	ff 75 0c             	push   0xc(%ebp)
  8001a9:	ff 75 08             	push   0x8(%ebp)
  8001ac:	56                   	push   %esi
  8001ad:	50                   	push   %eax
  8001ae:	68 48 11 80 00       	push   $0x801148
  8001b3:	e8 b3 00 00 00       	call   80026b <cprintf>
  8001b8:	83 c4 18             	add    $0x18,%esp
  8001bb:	53                   	push   %ebx
  8001bc:	ff 75 10             	push   0x10(%ebp)
  8001bf:	e8 56 00 00 00       	call   80021a <vcprintf>
  8001c4:	c7 04 24 01 10 80 00 	movl   $0x801001,(%esp)
  8001cb:	e8 9b 00 00 00       	call   80026b <cprintf>
  8001d0:	83 c4 10             	add    $0x10,%esp
  8001d3:	cc                   	int3
  8001d4:	eb fd                	jmp    8001d3 <_panic+0x43>

008001d6 <putch>:
  8001d6:	55                   	push   %ebp
  8001d7:	89 e5                	mov    %esp,%ebp
  8001d9:	53                   	push   %ebx
  8001da:	83 ec 04             	sub    $0x4,%esp
  8001dd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8001e0:	8b 13                	mov    (%ebx),%edx
  8001e2:	8d 42 01             	lea    0x1(%edx),%eax
  8001e5:	89 03                	mov    %eax,(%ebx)
  8001e7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ea:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8001ee:	3d ff 00 00 00       	cmp    $0xff,%eax
  8001f3:	74 09                	je     8001fe <putch+0x28>
  8001f5:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8001f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8001fc:	c9                   	leave
  8001fd:	c3                   	ret
  8001fe:	83 ec 08             	sub    $0x8,%esp
  800201:	68 ff 00 00 00       	push   $0xff
  800206:	8d 43 08             	lea    0x8(%ebx),%eax
  800209:	50                   	push   %eax
  80020a:	e8 1e 09 00 00       	call   800b2d <sys_cputs>
  80020f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800215:	83 c4 10             	add    $0x10,%esp
  800218:	eb db                	jmp    8001f5 <putch+0x1f>

0080021a <vcprintf>:
  80021a:	55                   	push   %ebp
  80021b:	89 e5                	mov    %esp,%ebp
  80021d:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800223:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80022a:	00 00 00 
  80022d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800234:	00 00 00 
  800237:	ff 75 0c             	push   0xc(%ebp)
  80023a:	ff 75 08             	push   0x8(%ebp)
  80023d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800243:	50                   	push   %eax
  800244:	68 d6 01 80 00       	push   $0x8001d6
  800249:	e8 74 01 00 00       	call   8003c2 <vprintfmt>
  80024e:	83 c4 08             	add    $0x8,%esp
  800251:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800257:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  80025d:	50                   	push   %eax
  80025e:	e8 ca 08 00 00       	call   800b2d <sys_cputs>
  800263:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800269:	c9                   	leave
  80026a:	c3                   	ret

0080026b <cprintf>:
  80026b:	55                   	push   %ebp
  80026c:	89 e5                	mov    %esp,%ebp
  80026e:	83 ec 10             	sub    $0x10,%esp
  800271:	8d 45 0c             	lea    0xc(%ebp),%eax
  800274:	50                   	push   %eax
  800275:	ff 75 08             	push   0x8(%ebp)
  800278:	e8 9d ff ff ff       	call   80021a <vcprintf>
  80027d:	c9                   	leave
  80027e:	c3                   	ret

0080027f <printnum>:
  80027f:	55                   	push   %ebp
  800280:	89 e5                	mov    %esp,%ebp
  800282:	57                   	push   %edi
  800283:	56                   	push   %esi
  800284:	53                   	push   %ebx
  800285:	83 ec 1c             	sub    $0x1c,%esp
  800288:	89 c7                	mov    %eax,%edi
  80028a:	89 d6                	mov    %edx,%esi
  80028c:	8b 45 08             	mov    0x8(%ebp),%eax
  80028f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800292:	89 d1                	mov    %edx,%ecx
  800294:	89 c2                	mov    %eax,%edx
  800296:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800299:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  80029c:	8b 45 10             	mov    0x10(%ebp),%eax
  80029f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8002a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8002a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002ac:	39 c2                	cmp    %eax,%edx
  8002ae:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8002b1:	72 3e                	jb     8002f1 <printnum+0x72>
  8002b3:	83 ec 0c             	sub    $0xc,%esp
  8002b6:	ff 75 18             	push   0x18(%ebp)
  8002b9:	83 eb 01             	sub    $0x1,%ebx
  8002bc:	53                   	push   %ebx
  8002bd:	50                   	push   %eax
  8002be:	83 ec 08             	sub    $0x8,%esp
  8002c1:	ff 75 e4             	push   -0x1c(%ebp)
  8002c4:	ff 75 e0             	push   -0x20(%ebp)
  8002c7:	ff 75 dc             	push   -0x24(%ebp)
  8002ca:	ff 75 d8             	push   -0x28(%ebp)
  8002cd:	e8 5e 0a 00 00       	call   800d30 <__udivdi3>
  8002d2:	83 c4 18             	add    $0x18,%esp
  8002d5:	52                   	push   %edx
  8002d6:	50                   	push   %eax
  8002d7:	89 f2                	mov    %esi,%edx
  8002d9:	89 f8                	mov    %edi,%eax
  8002db:	e8 9f ff ff ff       	call   80027f <printnum>
  8002e0:	83 c4 20             	add    $0x20,%esp
  8002e3:	eb 13                	jmp    8002f8 <printnum+0x79>
  8002e5:	83 ec 08             	sub    $0x8,%esp
  8002e8:	56                   	push   %esi
  8002e9:	ff 75 18             	push   0x18(%ebp)
  8002ec:	ff d7                	call   *%edi
  8002ee:	83 c4 10             	add    $0x10,%esp
  8002f1:	83 eb 01             	sub    $0x1,%ebx
  8002f4:	85 db                	test   %ebx,%ebx
  8002f6:	7f ed                	jg     8002e5 <printnum+0x66>
  8002f8:	83 ec 08             	sub    $0x8,%esp
  8002fb:	56                   	push   %esi
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	ff 75 e4             	push   -0x1c(%ebp)
  800302:	ff 75 e0             	push   -0x20(%ebp)
  800305:	ff 75 dc             	push   -0x24(%ebp)
  800308:	ff 75 d8             	push   -0x28(%ebp)
  80030b:	e8 50 0b 00 00       	call   800e60 <__umoddi3>
  800310:	83 c4 14             	add    $0x14,%esp
  800313:	0f be 80 03 10 80 00 	movsbl 0x801003(%eax),%eax
  80031a:	50                   	push   %eax
  80031b:	ff d7                	call   *%edi
  80031d:	83 c4 10             	add    $0x10,%esp
  800320:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800323:	5b                   	pop    %ebx
  800324:	5e                   	pop    %esi
  800325:	5f                   	pop    %edi
  800326:	5d                   	pop    %ebp
  800327:	c3                   	ret

00800328 <getuint>:
  800328:	83 fa 01             	cmp    $0x1,%edx
  80032b:	7f 13                	jg     800340 <getuint+0x18>
  80032d:	85 d2                	test   %edx,%edx
  80032f:	74 1c                	je     80034d <getuint+0x25>
  800331:	8b 10                	mov    (%eax),%edx
  800333:	8d 4a 04             	lea    0x4(%edx),%ecx
  800336:	89 08                	mov    %ecx,(%eax)
  800338:	8b 02                	mov    (%edx),%eax
  80033a:	ba 00 00 00 00       	mov    $0x0,%edx
  80033f:	c3                   	ret
  800340:	8b 10                	mov    (%eax),%edx
  800342:	8d 4a 08             	lea    0x8(%edx),%ecx
  800345:	89 08                	mov    %ecx,(%eax)
  800347:	8b 02                	mov    (%edx),%eax
  800349:	8b 52 04             	mov    0x4(%edx),%edx
  80034c:	c3                   	ret
  80034d:	8b 10                	mov    (%eax),%edx
  80034f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800352:	89 08                	mov    %ecx,(%eax)
  800354:	8b 02                	mov    (%edx),%eax
  800356:	ba 00 00 00 00       	mov    $0x0,%edx
  80035b:	c3                   	ret

0080035c <getint>:
  80035c:	83 fa 01             	cmp    $0x1,%edx
  80035f:	7f 0f                	jg     800370 <getint+0x14>
  800361:	85 d2                	test   %edx,%edx
  800363:	74 18                	je     80037d <getint+0x21>
  800365:	8b 10                	mov    (%eax),%edx
  800367:	8d 4a 04             	lea    0x4(%edx),%ecx
  80036a:	89 08                	mov    %ecx,(%eax)
  80036c:	8b 02                	mov    (%edx),%eax
  80036e:	99                   	cltd
  80036f:	c3                   	ret
  800370:	8b 10                	mov    (%eax),%edx
  800372:	8d 4a 08             	lea    0x8(%edx),%ecx
  800375:	89 08                	mov    %ecx,(%eax)
  800377:	8b 02                	mov    (%edx),%eax
  800379:	8b 52 04             	mov    0x4(%edx),%edx
  80037c:	c3                   	ret
  80037d:	8b 10                	mov    (%eax),%edx
  80037f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800382:	89 08                	mov    %ecx,(%eax)
  800384:	8b 02                	mov    (%edx),%eax
  800386:	99                   	cltd
  800387:	c3                   	ret

00800388 <sprintputch>:
  800388:	55                   	push   %ebp
  800389:	89 e5                	mov    %esp,%ebp
  80038b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038e:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800392:	8b 10                	mov    (%eax),%edx
  800394:	3b 50 04             	cmp    0x4(%eax),%edx
  800397:	73 0a                	jae    8003a3 <sprintputch+0x1b>
  800399:	8d 4a 01             	lea    0x1(%edx),%ecx
  80039c:	89 08                	mov    %ecx,(%eax)
  80039e:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a1:	88 02                	mov    %al,(%edx)
  8003a3:	5d                   	pop    %ebp
  8003a4:	c3                   	ret

008003a5 <printfmt>:
  8003a5:	55                   	push   %ebp
  8003a6:	89 e5                	mov    %esp,%ebp
  8003a8:	83 ec 08             	sub    $0x8,%esp
  8003ab:	8d 45 14             	lea    0x14(%ebp),%eax
  8003ae:	50                   	push   %eax
  8003af:	ff 75 10             	push   0x10(%ebp)
  8003b2:	ff 75 0c             	push   0xc(%ebp)
  8003b5:	ff 75 08             	push   0x8(%ebp)
  8003b8:	e8 05 00 00 00       	call   8003c2 <vprintfmt>
  8003bd:	83 c4 10             	add    $0x10,%esp
  8003c0:	c9                   	leave
  8003c1:	c3                   	ret

008003c2 <vprintfmt>:
  8003c2:	55                   	push   %ebp
  8003c3:	89 e5                	mov    %esp,%ebp
  8003c5:	57                   	push   %edi
  8003c6:	56                   	push   %esi
  8003c7:	53                   	push   %ebx
  8003c8:	83 ec 2c             	sub    $0x2c,%esp
  8003cb:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8003ce:	8b 75 0c             	mov    0xc(%ebp),%esi
  8003d1:	8b 7d 10             	mov    0x10(%ebp),%edi
  8003d4:	eb 0a                	jmp    8003e0 <vprintfmt+0x1e>
  8003d6:	83 ec 08             	sub    $0x8,%esp
  8003d9:	56                   	push   %esi
  8003da:	50                   	push   %eax
  8003db:	ff d3                	call   *%ebx
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 c7 01             	add    $0x1,%edi
  8003e3:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8003e7:	83 f8 25             	cmp    $0x25,%eax
  8003ea:	74 0c                	je     8003f8 <vprintfmt+0x36>
  8003ec:	85 c0                	test   %eax,%eax
  8003ee:	75 e6                	jne    8003d6 <vprintfmt+0x14>
  8003f0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003f3:	5b                   	pop    %ebx
  8003f4:	5e                   	pop    %esi
  8003f5:	5f                   	pop    %edi
  8003f6:	5d                   	pop    %ebp
  8003f7:	c3                   	ret
  8003f8:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8003fc:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800403:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80040a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800411:	b9 00 00 00 00       	mov    $0x0,%ecx
  800416:	8d 47 01             	lea    0x1(%edi),%eax
  800419:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80041c:	0f b6 17             	movzbl (%edi),%edx
  80041f:	8d 42 dd             	lea    -0x23(%edx),%eax
  800422:	3c 55                	cmp    $0x55,%al
  800424:	0f 87 c3 02 00 00    	ja     8006ed <vprintfmt+0x32b>
  80042a:	0f b6 c0             	movzbl %al,%eax
  80042d:	ff 24 85 80 11 80 00 	jmp    *0x801180(,%eax,4)
  800434:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800437:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80043b:	eb d9                	jmp    800416 <vprintfmt+0x54>
  80043d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800440:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800444:	eb d0                	jmp    800416 <vprintfmt+0x54>
  800446:	0f b6 d2             	movzbl %dl,%edx
  800449:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80044c:	b8 00 00 00 00       	mov    $0x0,%eax
  800451:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800454:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800457:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80045b:	0f be 17             	movsbl (%edi),%edx
  80045e:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800461:	83 f9 09             	cmp    $0x9,%ecx
  800464:	77 52                	ja     8004b8 <vprintfmt+0xf6>
  800466:	83 c7 01             	add    $0x1,%edi
  800469:	eb e9                	jmp    800454 <vprintfmt+0x92>
  80046b:	8b 45 14             	mov    0x14(%ebp),%eax
  80046e:	8d 50 04             	lea    0x4(%eax),%edx
  800471:	89 55 14             	mov    %edx,0x14(%ebp)
  800474:	8b 00                	mov    (%eax),%eax
  800476:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800479:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80047c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800480:	79 94                	jns    800416 <vprintfmt+0x54>
  800482:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800485:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800488:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80048f:	eb 85                	jmp    800416 <vprintfmt+0x54>
  800491:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800494:	85 d2                	test   %edx,%edx
  800496:	b8 00 00 00 00       	mov    $0x0,%eax
  80049b:	0f 49 c2             	cmovns %edx,%eax
  80049e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004a1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004a4:	e9 6d ff ff ff       	jmp    800416 <vprintfmt+0x54>
  8004a9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004ac:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8004b3:	e9 5e ff ff ff       	jmp    800416 <vprintfmt+0x54>
  8004b8:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8004bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8004be:	eb bc                	jmp    80047c <vprintfmt+0xba>
  8004c0:	83 c1 01             	add    $0x1,%ecx
  8004c3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004c6:	e9 4b ff ff ff       	jmp    800416 <vprintfmt+0x54>
  8004cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8004ce:	8d 50 04             	lea    0x4(%eax),%edx
  8004d1:	89 55 14             	mov    %edx,0x14(%ebp)
  8004d4:	83 ec 08             	sub    $0x8,%esp
  8004d7:	56                   	push   %esi
  8004d8:	ff 30                	push   (%eax)
  8004da:	ff d3                	call   *%ebx
  8004dc:	83 c4 10             	add    $0x10,%esp
  8004df:	e9 a0 01 00 00       	jmp    800684 <vprintfmt+0x2c2>
  8004e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8004e7:	8d 50 04             	lea    0x4(%eax),%edx
  8004ea:	89 55 14             	mov    %edx,0x14(%ebp)
  8004ed:	8b 10                	mov    (%eax),%edx
  8004ef:	89 d0                	mov    %edx,%eax
  8004f1:	f7 d8                	neg    %eax
  8004f3:	0f 48 c2             	cmovs  %edx,%eax
  8004f6:	83 f8 08             	cmp    $0x8,%eax
  8004f9:	7f 20                	jg     80051b <vprintfmt+0x159>
  8004fb:	8b 14 85 e0 12 80 00 	mov    0x8012e0(,%eax,4),%edx
  800502:	85 d2                	test   %edx,%edx
  800504:	74 15                	je     80051b <vprintfmt+0x159>
  800506:	52                   	push   %edx
  800507:	68 24 10 80 00       	push   $0x801024
  80050c:	56                   	push   %esi
  80050d:	53                   	push   %ebx
  80050e:	e8 92 fe ff ff       	call   8003a5 <printfmt>
  800513:	83 c4 10             	add    $0x10,%esp
  800516:	e9 69 01 00 00       	jmp    800684 <vprintfmt+0x2c2>
  80051b:	50                   	push   %eax
  80051c:	68 1b 10 80 00       	push   $0x80101b
  800521:	56                   	push   %esi
  800522:	53                   	push   %ebx
  800523:	e8 7d fe ff ff       	call   8003a5 <printfmt>
  800528:	83 c4 10             	add    $0x10,%esp
  80052b:	e9 54 01 00 00       	jmp    800684 <vprintfmt+0x2c2>
  800530:	8b 45 14             	mov    0x14(%ebp),%eax
  800533:	8d 50 04             	lea    0x4(%eax),%edx
  800536:	89 55 14             	mov    %edx,0x14(%ebp)
  800539:	8b 08                	mov    (%eax),%ecx
  80053b:	85 c9                	test   %ecx,%ecx
  80053d:	b8 14 10 80 00       	mov    $0x801014,%eax
  800542:	0f 45 c1             	cmovne %ecx,%eax
  800545:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800548:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80054c:	7e 06                	jle    800554 <vprintfmt+0x192>
  80054e:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800552:	75 0b                	jne    80055f <vprintfmt+0x19d>
  800554:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800557:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80055a:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80055d:	eb 5c                	jmp    8005bb <vprintfmt+0x1f9>
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	ff 75 d0             	push   -0x30(%ebp)
  800565:	ff 75 cc             	push   -0x34(%ebp)
  800568:	e8 20 02 00 00       	call   80078d <strnlen>
  80056d:	89 c2                	mov    %eax,%edx
  80056f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800572:	29 d0                	sub    %edx,%eax
  800574:	83 c4 10             	add    $0x10,%esp
  800577:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80057b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80057e:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800581:	89 c3                	mov    %eax,%ebx
  800583:	eb 0e                	jmp    800593 <vprintfmt+0x1d1>
  800585:	83 ec 08             	sub    $0x8,%esp
  800588:	56                   	push   %esi
  800589:	57                   	push   %edi
  80058a:	ff 55 08             	call   *0x8(%ebp)
  80058d:	83 eb 01             	sub    $0x1,%ebx
  800590:	83 c4 10             	add    $0x10,%esp
  800593:	85 db                	test   %ebx,%ebx
  800595:	7f ee                	jg     800585 <vprintfmt+0x1c3>
  800597:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80059d:	85 c0                	test   %eax,%eax
  80059f:	ba 00 00 00 00       	mov    $0x0,%edx
  8005a4:	0f 49 d0             	cmovns %eax,%edx
  8005a7:	29 d0                	sub    %edx,%eax
  8005a9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005ac:	eb a6                	jmp    800554 <vprintfmt+0x192>
  8005ae:	83 ec 08             	sub    $0x8,%esp
  8005b1:	56                   	push   %esi
  8005b2:	52                   	push   %edx
  8005b3:	ff 55 08             	call   *0x8(%ebp)
  8005b6:	83 c4 10             	add    $0x10,%esp
  8005b9:	89 d9                	mov    %ebx,%ecx
  8005bb:	8d 59 01             	lea    0x1(%ecx),%ebx
  8005be:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  8005c2:	0f be d0             	movsbl %al,%edx
  8005c5:	85 d2                	test   %edx,%edx
  8005c7:	74 28                	je     8005f1 <vprintfmt+0x22f>
  8005c9:	85 ff                	test   %edi,%edi
  8005cb:	78 05                	js     8005d2 <vprintfmt+0x210>
  8005cd:	83 ef 01             	sub    $0x1,%edi
  8005d0:	78 2e                	js     800600 <vprintfmt+0x23e>
  8005d2:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8005d6:	74 d6                	je     8005ae <vprintfmt+0x1ec>
  8005d8:	0f be c0             	movsbl %al,%eax
  8005db:	83 e8 20             	sub    $0x20,%eax
  8005de:	83 f8 5e             	cmp    $0x5e,%eax
  8005e1:	76 cb                	jbe    8005ae <vprintfmt+0x1ec>
  8005e3:	83 ec 08             	sub    $0x8,%esp
  8005e6:	56                   	push   %esi
  8005e7:	6a 3f                	push   $0x3f
  8005e9:	ff 55 08             	call   *0x8(%ebp)
  8005ec:	83 c4 10             	add    $0x10,%esp
  8005ef:	eb c8                	jmp    8005b9 <vprintfmt+0x1f7>
  8005f1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005f4:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8005f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005fa:	01 c7                	add    %eax,%edi
  8005fc:	29 cf                	sub    %ecx,%edi
  8005fe:	eb 13                	jmp    800613 <vprintfmt+0x251>
  800600:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800603:	eb ef                	jmp    8005f4 <vprintfmt+0x232>
  800605:	83 ec 08             	sub    $0x8,%esp
  800608:	56                   	push   %esi
  800609:	6a 20                	push   $0x20
  80060b:	ff d3                	call   *%ebx
  80060d:	83 ef 01             	sub    $0x1,%edi
  800610:	83 c4 10             	add    $0x10,%esp
  800613:	85 ff                	test   %edi,%edi
  800615:	7f ee                	jg     800605 <vprintfmt+0x243>
  800617:	eb 6b                	jmp    800684 <vprintfmt+0x2c2>
  800619:	89 ca                	mov    %ecx,%edx
  80061b:	8d 45 14             	lea    0x14(%ebp),%eax
  80061e:	e8 39 fd ff ff       	call   80035c <getint>
  800623:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800626:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800629:	85 d2                	test   %edx,%edx
  80062b:	78 0b                	js     800638 <vprintfmt+0x276>
  80062d:	89 d1                	mov    %edx,%ecx
  80062f:	89 c2                	mov    %eax,%edx
  800631:	bf 0a 00 00 00       	mov    $0xa,%edi
  800636:	eb 32                	jmp    80066a <vprintfmt+0x2a8>
  800638:	83 ec 08             	sub    $0x8,%esp
  80063b:	56                   	push   %esi
  80063c:	6a 2d                	push   $0x2d
  80063e:	ff d3                	call   *%ebx
  800640:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800643:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800646:	f7 da                	neg    %edx
  800648:	83 d1 00             	adc    $0x0,%ecx
  80064b:	f7 d9                	neg    %ecx
  80064d:	83 c4 10             	add    $0x10,%esp
  800650:	bf 0a 00 00 00       	mov    $0xa,%edi
  800655:	eb 13                	jmp    80066a <vprintfmt+0x2a8>
  800657:	89 ca                	mov    %ecx,%edx
  800659:	8d 45 14             	lea    0x14(%ebp),%eax
  80065c:	e8 c7 fc ff ff       	call   800328 <getuint>
  800661:	89 d1                	mov    %edx,%ecx
  800663:	89 c2                	mov    %eax,%edx
  800665:	bf 0a 00 00 00       	mov    $0xa,%edi
  80066a:	83 ec 0c             	sub    $0xc,%esp
  80066d:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800671:	50                   	push   %eax
  800672:	ff 75 e0             	push   -0x20(%ebp)
  800675:	57                   	push   %edi
  800676:	51                   	push   %ecx
  800677:	52                   	push   %edx
  800678:	89 f2                	mov    %esi,%edx
  80067a:	89 d8                	mov    %ebx,%eax
  80067c:	e8 fe fb ff ff       	call   80027f <printnum>
  800681:	83 c4 20             	add    $0x20,%esp
  800684:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800687:	e9 54 fd ff ff       	jmp    8003e0 <vprintfmt+0x1e>
  80068c:	89 ca                	mov    %ecx,%edx
  80068e:	8d 45 14             	lea    0x14(%ebp),%eax
  800691:	e8 92 fc ff ff       	call   800328 <getuint>
  800696:	89 d1                	mov    %edx,%ecx
  800698:	89 c2                	mov    %eax,%edx
  80069a:	bf 08 00 00 00       	mov    $0x8,%edi
  80069f:	eb c9                	jmp    80066a <vprintfmt+0x2a8>
  8006a1:	83 ec 08             	sub    $0x8,%esp
  8006a4:	56                   	push   %esi
  8006a5:	6a 30                	push   $0x30
  8006a7:	ff d3                	call   *%ebx
  8006a9:	83 c4 08             	add    $0x8,%esp
  8006ac:	56                   	push   %esi
  8006ad:	6a 78                	push   $0x78
  8006af:	ff d3                	call   *%ebx
  8006b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b4:	8d 50 04             	lea    0x4(%eax),%edx
  8006b7:	89 55 14             	mov    %edx,0x14(%ebp)
  8006ba:	8b 10                	mov    (%eax),%edx
  8006bc:	b9 00 00 00 00       	mov    $0x0,%ecx
  8006c1:	83 c4 10             	add    $0x10,%esp
  8006c4:	bf 10 00 00 00       	mov    $0x10,%edi
  8006c9:	eb 9f                	jmp    80066a <vprintfmt+0x2a8>
  8006cb:	89 ca                	mov    %ecx,%edx
  8006cd:	8d 45 14             	lea    0x14(%ebp),%eax
  8006d0:	e8 53 fc ff ff       	call   800328 <getuint>
  8006d5:	89 d1                	mov    %edx,%ecx
  8006d7:	89 c2                	mov    %eax,%edx
  8006d9:	bf 10 00 00 00       	mov    $0x10,%edi
  8006de:	eb 8a                	jmp    80066a <vprintfmt+0x2a8>
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	56                   	push   %esi
  8006e4:	6a 25                	push   $0x25
  8006e6:	ff d3                	call   *%ebx
  8006e8:	83 c4 10             	add    $0x10,%esp
  8006eb:	eb 97                	jmp    800684 <vprintfmt+0x2c2>
  8006ed:	83 ec 08             	sub    $0x8,%esp
  8006f0:	56                   	push   %esi
  8006f1:	6a 25                	push   $0x25
  8006f3:	ff d3                	call   *%ebx
  8006f5:	83 c4 10             	add    $0x10,%esp
  8006f8:	89 f8                	mov    %edi,%eax
  8006fa:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8006fe:	74 05                	je     800705 <vprintfmt+0x343>
  800700:	83 e8 01             	sub    $0x1,%eax
  800703:	eb f5                	jmp    8006fa <vprintfmt+0x338>
  800705:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800708:	e9 77 ff ff ff       	jmp    800684 <vprintfmt+0x2c2>

0080070d <vsnprintf>:
  80070d:	55                   	push   %ebp
  80070e:	89 e5                	mov    %esp,%ebp
  800710:	83 ec 18             	sub    $0x18,%esp
  800713:	8b 45 08             	mov    0x8(%ebp),%eax
  800716:	8b 55 0c             	mov    0xc(%ebp),%edx
  800719:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80071c:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800720:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800723:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80072a:	85 c0                	test   %eax,%eax
  80072c:	74 26                	je     800754 <vsnprintf+0x47>
  80072e:	85 d2                	test   %edx,%edx
  800730:	7e 22                	jle    800754 <vsnprintf+0x47>
  800732:	ff 75 14             	push   0x14(%ebp)
  800735:	ff 75 10             	push   0x10(%ebp)
  800738:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80073b:	50                   	push   %eax
  80073c:	68 88 03 80 00       	push   $0x800388
  800741:	e8 7c fc ff ff       	call   8003c2 <vprintfmt>
  800746:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800749:	c6 00 00             	movb   $0x0,(%eax)
  80074c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80074f:	83 c4 10             	add    $0x10,%esp
  800752:	c9                   	leave
  800753:	c3                   	ret
  800754:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800759:	eb f7                	jmp    800752 <vsnprintf+0x45>

0080075b <snprintf>:
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	83 ec 08             	sub    $0x8,%esp
  800761:	8d 45 14             	lea    0x14(%ebp),%eax
  800764:	50                   	push   %eax
  800765:	ff 75 10             	push   0x10(%ebp)
  800768:	ff 75 0c             	push   0xc(%ebp)
  80076b:	ff 75 08             	push   0x8(%ebp)
  80076e:	e8 9a ff ff ff       	call   80070d <vsnprintf>
  800773:	c9                   	leave
  800774:	c3                   	ret

00800775 <strlen>:
  800775:	55                   	push   %ebp
  800776:	89 e5                	mov    %esp,%ebp
  800778:	8b 55 08             	mov    0x8(%ebp),%edx
  80077b:	b8 00 00 00 00       	mov    $0x0,%eax
  800780:	eb 03                	jmp    800785 <strlen+0x10>
  800782:	83 c0 01             	add    $0x1,%eax
  800785:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800789:	75 f7                	jne    800782 <strlen+0xd>
  80078b:	5d                   	pop    %ebp
  80078c:	c3                   	ret

0080078d <strnlen>:
  80078d:	55                   	push   %ebp
  80078e:	89 e5                	mov    %esp,%ebp
  800790:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800793:	8b 55 0c             	mov    0xc(%ebp),%edx
  800796:	b8 00 00 00 00       	mov    $0x0,%eax
  80079b:	eb 03                	jmp    8007a0 <strnlen+0x13>
  80079d:	83 c0 01             	add    $0x1,%eax
  8007a0:	39 d0                	cmp    %edx,%eax
  8007a2:	74 08                	je     8007ac <strnlen+0x1f>
  8007a4:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8007a8:	75 f3                	jne    80079d <strnlen+0x10>
  8007aa:	89 c2                	mov    %eax,%edx
  8007ac:	89 d0                	mov    %edx,%eax
  8007ae:	5d                   	pop    %ebp
  8007af:	c3                   	ret

008007b0 <strcpy>:
  8007b0:	55                   	push   %ebp
  8007b1:	89 e5                	mov    %esp,%ebp
  8007b3:	53                   	push   %ebx
  8007b4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007b7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8007ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8007bf:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  8007c3:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8007c6:	83 c0 01             	add    $0x1,%eax
  8007c9:	84 d2                	test   %dl,%dl
  8007cb:	75 f2                	jne    8007bf <strcpy+0xf>
  8007cd:	89 c8                	mov    %ecx,%eax
  8007cf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007d2:	c9                   	leave
  8007d3:	c3                   	ret

008007d4 <strcat>:
  8007d4:	55                   	push   %ebp
  8007d5:	89 e5                	mov    %esp,%ebp
  8007d7:	53                   	push   %ebx
  8007d8:	83 ec 10             	sub    $0x10,%esp
  8007db:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8007de:	53                   	push   %ebx
  8007df:	e8 91 ff ff ff       	call   800775 <strlen>
  8007e4:	83 c4 08             	add    $0x8,%esp
  8007e7:	ff 75 0c             	push   0xc(%ebp)
  8007ea:	01 d8                	add    %ebx,%eax
  8007ec:	50                   	push   %eax
  8007ed:	e8 be ff ff ff       	call   8007b0 <strcpy>
  8007f2:	89 d8                	mov    %ebx,%eax
  8007f4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007f7:	c9                   	leave
  8007f8:	c3                   	ret

008007f9 <strncpy>:
  8007f9:	55                   	push   %ebp
  8007fa:	89 e5                	mov    %esp,%ebp
  8007fc:	56                   	push   %esi
  8007fd:	53                   	push   %ebx
  8007fe:	8b 75 08             	mov    0x8(%ebp),%esi
  800801:	8b 55 0c             	mov    0xc(%ebp),%edx
  800804:	89 f3                	mov    %esi,%ebx
  800806:	03 5d 10             	add    0x10(%ebp),%ebx
  800809:	89 f0                	mov    %esi,%eax
  80080b:	eb 0f                	jmp    80081c <strncpy+0x23>
  80080d:	83 c0 01             	add    $0x1,%eax
  800810:	0f b6 0a             	movzbl (%edx),%ecx
  800813:	88 48 ff             	mov    %cl,-0x1(%eax)
  800816:	80 f9 01             	cmp    $0x1,%cl
  800819:	83 da ff             	sbb    $0xffffffff,%edx
  80081c:	39 d8                	cmp    %ebx,%eax
  80081e:	75 ed                	jne    80080d <strncpy+0x14>
  800820:	89 f0                	mov    %esi,%eax
  800822:	5b                   	pop    %ebx
  800823:	5e                   	pop    %esi
  800824:	5d                   	pop    %ebp
  800825:	c3                   	ret

00800826 <strlcpy>:
  800826:	55                   	push   %ebp
  800827:	89 e5                	mov    %esp,%ebp
  800829:	56                   	push   %esi
  80082a:	53                   	push   %ebx
  80082b:	8b 75 08             	mov    0x8(%ebp),%esi
  80082e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800831:	8b 55 10             	mov    0x10(%ebp),%edx
  800834:	89 f0                	mov    %esi,%eax
  800836:	85 d2                	test   %edx,%edx
  800838:	74 21                	je     80085b <strlcpy+0x35>
  80083a:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  80083e:	89 f2                	mov    %esi,%edx
  800840:	eb 09                	jmp    80084b <strlcpy+0x25>
  800842:	83 c1 01             	add    $0x1,%ecx
  800845:	83 c2 01             	add    $0x1,%edx
  800848:	88 5a ff             	mov    %bl,-0x1(%edx)
  80084b:	39 c2                	cmp    %eax,%edx
  80084d:	74 09                	je     800858 <strlcpy+0x32>
  80084f:	0f b6 19             	movzbl (%ecx),%ebx
  800852:	84 db                	test   %bl,%bl
  800854:	75 ec                	jne    800842 <strlcpy+0x1c>
  800856:	89 d0                	mov    %edx,%eax
  800858:	c6 00 00             	movb   $0x0,(%eax)
  80085b:	29 f0                	sub    %esi,%eax
  80085d:	5b                   	pop    %ebx
  80085e:	5e                   	pop    %esi
  80085f:	5d                   	pop    %ebp
  800860:	c3                   	ret

00800861 <strcmp>:
  800861:	55                   	push   %ebp
  800862:	89 e5                	mov    %esp,%ebp
  800864:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800867:	8b 55 0c             	mov    0xc(%ebp),%edx
  80086a:	eb 06                	jmp    800872 <strcmp+0x11>
  80086c:	83 c1 01             	add    $0x1,%ecx
  80086f:	83 c2 01             	add    $0x1,%edx
  800872:	0f b6 01             	movzbl (%ecx),%eax
  800875:	84 c0                	test   %al,%al
  800877:	74 04                	je     80087d <strcmp+0x1c>
  800879:	3a 02                	cmp    (%edx),%al
  80087b:	74 ef                	je     80086c <strcmp+0xb>
  80087d:	0f b6 c0             	movzbl %al,%eax
  800880:	0f b6 12             	movzbl (%edx),%edx
  800883:	29 d0                	sub    %edx,%eax
  800885:	5d                   	pop    %ebp
  800886:	c3                   	ret

00800887 <strncmp>:
  800887:	55                   	push   %ebp
  800888:	89 e5                	mov    %esp,%ebp
  80088a:	53                   	push   %ebx
  80088b:	8b 45 08             	mov    0x8(%ebp),%eax
  80088e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800891:	8b 55 10             	mov    0x10(%ebp),%edx
  800894:	eb 09                	jmp    80089f <strncmp+0x18>
  800896:	83 ea 01             	sub    $0x1,%edx
  800899:	83 c0 01             	add    $0x1,%eax
  80089c:	83 c1 01             	add    $0x1,%ecx
  80089f:	85 d2                	test   %edx,%edx
  8008a1:	74 18                	je     8008bb <strncmp+0x34>
  8008a3:	0f b6 18             	movzbl (%eax),%ebx
  8008a6:	84 db                	test   %bl,%bl
  8008a8:	74 04                	je     8008ae <strncmp+0x27>
  8008aa:	3a 19                	cmp    (%ecx),%bl
  8008ac:	74 e8                	je     800896 <strncmp+0xf>
  8008ae:	0f b6 00             	movzbl (%eax),%eax
  8008b1:	0f b6 11             	movzbl (%ecx),%edx
  8008b4:	29 d0                	sub    %edx,%eax
  8008b6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008b9:	c9                   	leave
  8008ba:	c3                   	ret
  8008bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c0:	eb f4                	jmp    8008b6 <strncmp+0x2f>

008008c2 <strchr>:
  8008c2:	55                   	push   %ebp
  8008c3:	89 e5                	mov    %esp,%ebp
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8008cc:	eb 03                	jmp    8008d1 <strchr+0xf>
  8008ce:	83 c0 01             	add    $0x1,%eax
  8008d1:	0f b6 10             	movzbl (%eax),%edx
  8008d4:	84 d2                	test   %dl,%dl
  8008d6:	74 06                	je     8008de <strchr+0x1c>
  8008d8:	38 ca                	cmp    %cl,%dl
  8008da:	75 f2                	jne    8008ce <strchr+0xc>
  8008dc:	eb 05                	jmp    8008e3 <strchr+0x21>
  8008de:	b8 00 00 00 00       	mov    $0x0,%eax
  8008e3:	5d                   	pop    %ebp
  8008e4:	c3                   	ret

008008e5 <strfind>:
  8008e5:	55                   	push   %ebp
  8008e6:	89 e5                	mov    %esp,%ebp
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8008ef:	0f b6 10             	movzbl (%eax),%edx
  8008f2:	38 ca                	cmp    %cl,%dl
  8008f4:	74 09                	je     8008ff <strfind+0x1a>
  8008f6:	84 d2                	test   %dl,%dl
  8008f8:	74 05                	je     8008ff <strfind+0x1a>
  8008fa:	83 c0 01             	add    $0x1,%eax
  8008fd:	eb f0                	jmp    8008ef <strfind+0xa>
  8008ff:	5d                   	pop    %ebp
  800900:	c3                   	ret

00800901 <memset>:
  800901:	55                   	push   %ebp
  800902:	89 e5                	mov    %esp,%ebp
  800904:	57                   	push   %edi
  800905:	8b 55 08             	mov    0x8(%ebp),%edx
  800908:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80090b:	85 c9                	test   %ecx,%ecx
  80090d:	74 24                	je     800933 <memset+0x32>
  80090f:	89 d0                	mov    %edx,%eax
  800911:	09 c8                	or     %ecx,%eax
  800913:	a8 03                	test   $0x3,%al
  800915:	75 14                	jne    80092b <memset+0x2a>
  800917:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  80091b:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800921:	c1 e9 02             	shr    $0x2,%ecx
  800924:	89 d7                	mov    %edx,%edi
  800926:	fc                   	cld
  800927:	f3 ab                	rep stos %eax,%es:(%edi)
  800929:	eb 08                	jmp    800933 <memset+0x32>
  80092b:	89 d7                	mov    %edx,%edi
  80092d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800930:	fc                   	cld
  800931:	f3 aa                	rep stos %al,%es:(%edi)
  800933:	89 d0                	mov    %edx,%eax
  800935:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800938:	c9                   	leave
  800939:	c3                   	ret

0080093a <memmove>:
  80093a:	55                   	push   %ebp
  80093b:	89 e5                	mov    %esp,%ebp
  80093d:	57                   	push   %edi
  80093e:	56                   	push   %esi
  80093f:	8b 45 08             	mov    0x8(%ebp),%eax
  800942:	8b 75 0c             	mov    0xc(%ebp),%esi
  800945:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800948:	39 c6                	cmp    %eax,%esi
  80094a:	73 32                	jae    80097e <memmove+0x44>
  80094c:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  80094f:	39 d0                	cmp    %edx,%eax
  800951:	73 2b                	jae    80097e <memmove+0x44>
  800953:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800956:	89 fe                	mov    %edi,%esi
  800958:	09 ce                	or     %ecx,%esi
  80095a:	09 d6                	or     %edx,%esi
  80095c:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800962:	75 0e                	jne    800972 <memmove+0x38>
  800964:	83 ef 04             	sub    $0x4,%edi
  800967:	8d 72 fc             	lea    -0x4(%edx),%esi
  80096a:	c1 e9 02             	shr    $0x2,%ecx
  80096d:	fd                   	std
  80096e:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800970:	eb 09                	jmp    80097b <memmove+0x41>
  800972:	83 ef 01             	sub    $0x1,%edi
  800975:	8d 72 ff             	lea    -0x1(%edx),%esi
  800978:	fd                   	std
  800979:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80097b:	fc                   	cld
  80097c:	eb 1a                	jmp    800998 <memmove+0x5e>
  80097e:	89 c2                	mov    %eax,%edx
  800980:	09 ca                	or     %ecx,%edx
  800982:	09 f2                	or     %esi,%edx
  800984:	f6 c2 03             	test   $0x3,%dl
  800987:	75 0a                	jne    800993 <memmove+0x59>
  800989:	c1 e9 02             	shr    $0x2,%ecx
  80098c:	89 c7                	mov    %eax,%edi
  80098e:	fc                   	cld
  80098f:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800991:	eb 05                	jmp    800998 <memmove+0x5e>
  800993:	89 c7                	mov    %eax,%edi
  800995:	fc                   	cld
  800996:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800998:	5e                   	pop    %esi
  800999:	5f                   	pop    %edi
  80099a:	5d                   	pop    %ebp
  80099b:	c3                   	ret

0080099c <memcpy>:
  80099c:	55                   	push   %ebp
  80099d:	89 e5                	mov    %esp,%ebp
  80099f:	83 ec 0c             	sub    $0xc,%esp
  8009a2:	ff 75 10             	push   0x10(%ebp)
  8009a5:	ff 75 0c             	push   0xc(%ebp)
  8009a8:	ff 75 08             	push   0x8(%ebp)
  8009ab:	e8 8a ff ff ff       	call   80093a <memmove>
  8009b0:	c9                   	leave
  8009b1:	c3                   	ret

008009b2 <memcmp>:
  8009b2:	55                   	push   %ebp
  8009b3:	89 e5                	mov    %esp,%ebp
  8009b5:	56                   	push   %esi
  8009b6:	53                   	push   %ebx
  8009b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009bd:	89 c6                	mov    %eax,%esi
  8009bf:	03 75 10             	add    0x10(%ebp),%esi
  8009c2:	eb 06                	jmp    8009ca <memcmp+0x18>
  8009c4:	83 c0 01             	add    $0x1,%eax
  8009c7:	83 c2 01             	add    $0x1,%edx
  8009ca:	39 f0                	cmp    %esi,%eax
  8009cc:	74 14                	je     8009e2 <memcmp+0x30>
  8009ce:	0f b6 08             	movzbl (%eax),%ecx
  8009d1:	0f b6 1a             	movzbl (%edx),%ebx
  8009d4:	38 d9                	cmp    %bl,%cl
  8009d6:	74 ec                	je     8009c4 <memcmp+0x12>
  8009d8:	0f b6 c1             	movzbl %cl,%eax
  8009db:	0f b6 db             	movzbl %bl,%ebx
  8009de:	29 d8                	sub    %ebx,%eax
  8009e0:	eb 05                	jmp    8009e7 <memcmp+0x35>
  8009e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8009e7:	5b                   	pop    %ebx
  8009e8:	5e                   	pop    %esi
  8009e9:	5d                   	pop    %ebp
  8009ea:	c3                   	ret

008009eb <memfind>:
  8009eb:	55                   	push   %ebp
  8009ec:	89 e5                	mov    %esp,%ebp
  8009ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009f4:	89 c2                	mov    %eax,%edx
  8009f6:	03 55 10             	add    0x10(%ebp),%edx
  8009f9:	eb 03                	jmp    8009fe <memfind+0x13>
  8009fb:	83 c0 01             	add    $0x1,%eax
  8009fe:	39 d0                	cmp    %edx,%eax
  800a00:	73 04                	jae    800a06 <memfind+0x1b>
  800a02:	38 08                	cmp    %cl,(%eax)
  800a04:	75 f5                	jne    8009fb <memfind+0x10>
  800a06:	5d                   	pop    %ebp
  800a07:	c3                   	ret

00800a08 <strtol>:
  800a08:	55                   	push   %ebp
  800a09:	89 e5                	mov    %esp,%ebp
  800a0b:	57                   	push   %edi
  800a0c:	56                   	push   %esi
  800a0d:	53                   	push   %ebx
  800a0e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a11:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800a14:	eb 03                	jmp    800a19 <strtol+0x11>
  800a16:	83 c2 01             	add    $0x1,%edx
  800a19:	0f b6 02             	movzbl (%edx),%eax
  800a1c:	3c 20                	cmp    $0x20,%al
  800a1e:	74 f6                	je     800a16 <strtol+0xe>
  800a20:	3c 09                	cmp    $0x9,%al
  800a22:	74 f2                	je     800a16 <strtol+0xe>
  800a24:	3c 2b                	cmp    $0x2b,%al
  800a26:	74 2a                	je     800a52 <strtol+0x4a>
  800a28:	bf 00 00 00 00       	mov    $0x0,%edi
  800a2d:	3c 2d                	cmp    $0x2d,%al
  800a2f:	74 2b                	je     800a5c <strtol+0x54>
  800a31:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800a37:	75 0f                	jne    800a48 <strtol+0x40>
  800a39:	80 3a 30             	cmpb   $0x30,(%edx)
  800a3c:	74 28                	je     800a66 <strtol+0x5e>
  800a3e:	85 db                	test   %ebx,%ebx
  800a40:	b8 0a 00 00 00       	mov    $0xa,%eax
  800a45:	0f 44 d8             	cmove  %eax,%ebx
  800a48:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a4d:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800a50:	eb 46                	jmp    800a98 <strtol+0x90>
  800a52:	83 c2 01             	add    $0x1,%edx
  800a55:	bf 00 00 00 00       	mov    $0x0,%edi
  800a5a:	eb d5                	jmp    800a31 <strtol+0x29>
  800a5c:	83 c2 01             	add    $0x1,%edx
  800a5f:	bf 01 00 00 00       	mov    $0x1,%edi
  800a64:	eb cb                	jmp    800a31 <strtol+0x29>
  800a66:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800a6a:	74 0e                	je     800a7a <strtol+0x72>
  800a6c:	85 db                	test   %ebx,%ebx
  800a6e:	75 d8                	jne    800a48 <strtol+0x40>
  800a70:	83 c2 01             	add    $0x1,%edx
  800a73:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a78:	eb ce                	jmp    800a48 <strtol+0x40>
  800a7a:	83 c2 02             	add    $0x2,%edx
  800a7d:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a82:	eb c4                	jmp    800a48 <strtol+0x40>
  800a84:	0f be c0             	movsbl %al,%eax
  800a87:	83 e8 30             	sub    $0x30,%eax
  800a8a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a8d:	7d 3a                	jge    800ac9 <strtol+0xc1>
  800a8f:	83 c2 01             	add    $0x1,%edx
  800a92:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a96:	01 c1                	add    %eax,%ecx
  800a98:	0f b6 02             	movzbl (%edx),%eax
  800a9b:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a9e:	89 f3                	mov    %esi,%ebx
  800aa0:	80 fb 09             	cmp    $0x9,%bl
  800aa3:	76 df                	jbe    800a84 <strtol+0x7c>
  800aa5:	8d 70 9f             	lea    -0x61(%eax),%esi
  800aa8:	89 f3                	mov    %esi,%ebx
  800aaa:	80 fb 19             	cmp    $0x19,%bl
  800aad:	77 08                	ja     800ab7 <strtol+0xaf>
  800aaf:	0f be c0             	movsbl %al,%eax
  800ab2:	83 e8 57             	sub    $0x57,%eax
  800ab5:	eb d3                	jmp    800a8a <strtol+0x82>
  800ab7:	8d 70 bf             	lea    -0x41(%eax),%esi
  800aba:	89 f3                	mov    %esi,%ebx
  800abc:	80 fb 19             	cmp    $0x19,%bl
  800abf:	77 08                	ja     800ac9 <strtol+0xc1>
  800ac1:	0f be c0             	movsbl %al,%eax
  800ac4:	83 e8 37             	sub    $0x37,%eax
  800ac7:	eb c1                	jmp    800a8a <strtol+0x82>
  800ac9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800acd:	74 05                	je     800ad4 <strtol+0xcc>
  800acf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad2:	89 10                	mov    %edx,(%eax)
  800ad4:	89 c8                	mov    %ecx,%eax
  800ad6:	f7 d8                	neg    %eax
  800ad8:	85 ff                	test   %edi,%edi
  800ada:	0f 45 c8             	cmovne %eax,%ecx
  800add:	89 c8                	mov    %ecx,%eax
  800adf:	5b                   	pop    %ebx
  800ae0:	5e                   	pop    %esi
  800ae1:	5f                   	pop    %edi
  800ae2:	5d                   	pop    %ebp
  800ae3:	c3                   	ret

00800ae4 <syscall>:
  800ae4:	55                   	push   %ebp
  800ae5:	89 e5                	mov    %esp,%ebp
  800ae7:	57                   	push   %edi
  800ae8:	56                   	push   %esi
  800ae9:	53                   	push   %ebx
  800aea:	83 ec 1c             	sub    $0x1c,%esp
  800aed:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800af0:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800af3:	89 ca                	mov    %ecx,%edx
  800af5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800af8:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800afb:	8b 7d 10             	mov    0x10(%ebp),%edi
  800afe:	8b 75 14             	mov    0x14(%ebp),%esi
  800b01:	cd 30                	int    $0x30
  800b03:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b07:	74 04                	je     800b0d <syscall+0x29>
  800b09:	85 c0                	test   %eax,%eax
  800b0b:	7f 08                	jg     800b15 <syscall+0x31>
  800b0d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800b10:	5b                   	pop    %ebx
  800b11:	5e                   	pop    %esi
  800b12:	5f                   	pop    %edi
  800b13:	5d                   	pop    %ebp
  800b14:	c3                   	ret
  800b15:	83 ec 0c             	sub    $0xc,%esp
  800b18:	50                   	push   %eax
  800b19:	ff 75 e0             	push   -0x20(%ebp)
  800b1c:	68 ba 10 80 00       	push   $0x8010ba
  800b21:	6a 1e                	push   $0x1e
  800b23:	68 d7 10 80 00       	push   $0x8010d7
  800b28:	e8 63 f6 ff ff       	call   800190 <_panic>

00800b2d <sys_cputs>:
  800b2d:	55                   	push   %ebp
  800b2e:	89 e5                	mov    %esp,%ebp
  800b30:	83 ec 08             	sub    $0x8,%esp
  800b33:	6a 00                	push   $0x0
  800b35:	6a 00                	push   $0x0
  800b37:	6a 00                	push   $0x0
  800b39:	ff 75 0c             	push   0xc(%ebp)
  800b3c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b3f:	ba 00 00 00 00       	mov    $0x0,%edx
  800b44:	b8 00 00 00 00       	mov    $0x0,%eax
  800b49:	e8 96 ff ff ff       	call   800ae4 <syscall>
  800b4e:	83 c4 10             	add    $0x10,%esp
  800b51:	c9                   	leave
  800b52:	c3                   	ret

00800b53 <sys_cgetc>:
  800b53:	55                   	push   %ebp
  800b54:	89 e5                	mov    %esp,%ebp
  800b56:	83 ec 08             	sub    $0x8,%esp
  800b59:	6a 00                	push   $0x0
  800b5b:	6a 00                	push   $0x0
  800b5d:	6a 00                	push   $0x0
  800b5f:	6a 00                	push   $0x0
  800b61:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b66:	ba 00 00 00 00       	mov    $0x0,%edx
  800b6b:	b8 01 00 00 00       	mov    $0x1,%eax
  800b70:	e8 6f ff ff ff       	call   800ae4 <syscall>
  800b75:	c9                   	leave
  800b76:	c3                   	ret

00800b77 <sys_env_destroy>:
  800b77:	55                   	push   %ebp
  800b78:	89 e5                	mov    %esp,%ebp
  800b7a:	83 ec 08             	sub    $0x8,%esp
  800b7d:	6a 00                	push   $0x0
  800b7f:	6a 00                	push   $0x0
  800b81:	6a 00                	push   $0x0
  800b83:	6a 00                	push   $0x0
  800b85:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b88:	ba 01 00 00 00       	mov    $0x1,%edx
  800b8d:	b8 03 00 00 00       	mov    $0x3,%eax
  800b92:	e8 4d ff ff ff       	call   800ae4 <syscall>
  800b97:	c9                   	leave
  800b98:	c3                   	ret

00800b99 <sys_getenvid>:
  800b99:	55                   	push   %ebp
  800b9a:	89 e5                	mov    %esp,%ebp
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	6a 00                	push   $0x0
  800ba1:	6a 00                	push   $0x0
  800ba3:	6a 00                	push   $0x0
  800ba5:	6a 00                	push   $0x0
  800ba7:	b9 00 00 00 00       	mov    $0x0,%ecx
  800bac:	ba 00 00 00 00       	mov    $0x0,%edx
  800bb1:	b8 02 00 00 00       	mov    $0x2,%eax
  800bb6:	e8 29 ff ff ff       	call   800ae4 <syscall>
  800bbb:	c9                   	leave
  800bbc:	c3                   	ret

00800bbd <sys_yield>:
  800bbd:	55                   	push   %ebp
  800bbe:	89 e5                	mov    %esp,%ebp
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	6a 00                	push   $0x0
  800bc5:	6a 00                	push   $0x0
  800bc7:	6a 00                	push   $0x0
  800bc9:	6a 00                	push   $0x0
  800bcb:	b9 00 00 00 00       	mov    $0x0,%ecx
  800bd0:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd5:	b8 0a 00 00 00       	mov    $0xa,%eax
  800bda:	e8 05 ff ff ff       	call   800ae4 <syscall>
  800bdf:	83 c4 10             	add    $0x10,%esp
  800be2:	c9                   	leave
  800be3:	c3                   	ret

00800be4 <sys_page_alloc>:
  800be4:	55                   	push   %ebp
  800be5:	89 e5                	mov    %esp,%ebp
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	6a 00                	push   $0x0
  800bec:	6a 00                	push   $0x0
  800bee:	ff 75 10             	push   0x10(%ebp)
  800bf1:	ff 75 0c             	push   0xc(%ebp)
  800bf4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bf7:	ba 01 00 00 00       	mov    $0x1,%edx
  800bfc:	b8 04 00 00 00       	mov    $0x4,%eax
  800c01:	e8 de fe ff ff       	call   800ae4 <syscall>
  800c06:	c9                   	leave
  800c07:	c3                   	ret

00800c08 <sys_page_map>:
  800c08:	55                   	push   %ebp
  800c09:	89 e5                	mov    %esp,%ebp
  800c0b:	83 ec 08             	sub    $0x8,%esp
  800c0e:	ff 75 18             	push   0x18(%ebp)
  800c11:	ff 75 14             	push   0x14(%ebp)
  800c14:	ff 75 10             	push   0x10(%ebp)
  800c17:	ff 75 0c             	push   0xc(%ebp)
  800c1a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c1d:	ba 01 00 00 00       	mov    $0x1,%edx
  800c22:	b8 05 00 00 00       	mov    $0x5,%eax
  800c27:	e8 b8 fe ff ff       	call   800ae4 <syscall>
  800c2c:	c9                   	leave
  800c2d:	c3                   	ret

00800c2e <sys_page_unmap>:
  800c2e:	55                   	push   %ebp
  800c2f:	89 e5                	mov    %esp,%ebp
  800c31:	83 ec 08             	sub    $0x8,%esp
  800c34:	6a 00                	push   $0x0
  800c36:	6a 00                	push   $0x0
  800c38:	6a 00                	push   $0x0
  800c3a:	ff 75 0c             	push   0xc(%ebp)
  800c3d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c40:	ba 01 00 00 00       	mov    $0x1,%edx
  800c45:	b8 06 00 00 00       	mov    $0x6,%eax
  800c4a:	e8 95 fe ff ff       	call   800ae4 <syscall>
  800c4f:	c9                   	leave
  800c50:	c3                   	ret

00800c51 <sys_env_set_status>:
  800c51:	55                   	push   %ebp
  800c52:	89 e5                	mov    %esp,%ebp
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	6a 00                	push   $0x0
  800c59:	6a 00                	push   $0x0
  800c5b:	6a 00                	push   $0x0
  800c5d:	ff 75 0c             	push   0xc(%ebp)
  800c60:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c63:	ba 01 00 00 00       	mov    $0x1,%edx
  800c68:	b8 08 00 00 00       	mov    $0x8,%eax
  800c6d:	e8 72 fe ff ff       	call   800ae4 <syscall>
  800c72:	c9                   	leave
  800c73:	c3                   	ret

00800c74 <sys_env_set_pgfault_upcall>:
  800c74:	55                   	push   %ebp
  800c75:	89 e5                	mov    %esp,%ebp
  800c77:	83 ec 08             	sub    $0x8,%esp
  800c7a:	6a 00                	push   $0x0
  800c7c:	6a 00                	push   $0x0
  800c7e:	6a 00                	push   $0x0
  800c80:	ff 75 0c             	push   0xc(%ebp)
  800c83:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c86:	ba 01 00 00 00       	mov    $0x1,%edx
  800c8b:	b8 09 00 00 00       	mov    $0x9,%eax
  800c90:	e8 4f fe ff ff       	call   800ae4 <syscall>
  800c95:	c9                   	leave
  800c96:	c3                   	ret

00800c97 <sys_ipc_try_send>:
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
  800c9a:	83 ec 08             	sub    $0x8,%esp
  800c9d:	6a 00                	push   $0x0
  800c9f:	ff 75 14             	push   0x14(%ebp)
  800ca2:	ff 75 10             	push   0x10(%ebp)
  800ca5:	ff 75 0c             	push   0xc(%ebp)
  800ca8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cab:	ba 00 00 00 00       	mov    $0x0,%edx
  800cb0:	b8 0b 00 00 00       	mov    $0xb,%eax
  800cb5:	e8 2a fe ff ff       	call   800ae4 <syscall>
  800cba:	c9                   	leave
  800cbb:	c3                   	ret

00800cbc <sys_ipc_recv>:
  800cbc:	55                   	push   %ebp
  800cbd:	89 e5                	mov    %esp,%ebp
  800cbf:	83 ec 08             	sub    $0x8,%esp
  800cc2:	6a 00                	push   $0x0
  800cc4:	6a 00                	push   $0x0
  800cc6:	6a 00                	push   $0x0
  800cc8:	6a 00                	push   $0x0
  800cca:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ccd:	ba 01 00 00 00       	mov    $0x1,%edx
  800cd2:	b8 0c 00 00 00       	mov    $0xc,%eax
  800cd7:	e8 08 fe ff ff       	call   800ae4 <syscall>
  800cdc:	c9                   	leave
  800cdd:	c3                   	ret

00800cde <sys_env_get_priority>:
  800cde:	55                   	push   %ebp
  800cdf:	89 e5                	mov    %esp,%ebp
  800ce1:	83 ec 08             	sub    $0x8,%esp
  800ce4:	6a 00                	push   $0x0
  800ce6:	6a 00                	push   $0x0
  800ce8:	6a 00                	push   $0x0
  800cea:	6a 00                	push   $0x0
  800cec:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cef:	ba 00 00 00 00       	mov    $0x0,%edx
  800cf4:	b8 0d 00 00 00       	mov    $0xd,%eax
  800cf9:	e8 e6 fd ff ff       	call   800ae4 <syscall>
  800cfe:	c9                   	leave
  800cff:	c3                   	ret

00800d00 <sys_env_set_priority>:
  800d00:	55                   	push   %ebp
  800d01:	89 e5                	mov    %esp,%ebp
  800d03:	83 ec 08             	sub    $0x8,%esp
  800d06:	6a 00                	push   $0x0
  800d08:	6a 00                	push   $0x0
  800d0a:	6a 00                	push   $0x0
  800d0c:	ff 75 0c             	push   0xc(%ebp)
  800d0f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d12:	ba 00 00 00 00       	mov    $0x0,%edx
  800d17:	b8 0e 00 00 00       	mov    $0xe,%eax
  800d1c:	e8 c3 fd ff ff       	call   800ae4 <syscall>
  800d21:	c9                   	leave
  800d22:	c3                   	ret
  800d23:	66 90                	xchg   %ax,%ax
  800d25:	66 90                	xchg   %ax,%ax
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
