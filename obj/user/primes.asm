
obj/user/primes:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 c3 00 00 00       	call   8000f4 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <primeproc>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	57                   	push   %edi
  800037:	56                   	push   %esi
  800038:	53                   	push   %ebx
  800039:	83 ec 1c             	sub    $0x1c,%esp
  80003c:	8d 75 e4             	lea    -0x1c(%ebp),%esi
  80003f:	83 ec 04             	sub    $0x4,%esp
  800042:	6a 00                	push   $0x0
  800044:	6a 00                	push   $0x0
  800046:	56                   	push   %esi
  800047:	e8 14 11 00 00       	call   801160 <ipc_recv>
  80004c:	89 c3                	mov    %eax,%ebx
  80004e:	a1 04 20 80 00       	mov    0x802004,%eax
  800053:	8b 40 5c             	mov    0x5c(%eax),%eax
  800056:	83 c4 0c             	add    $0xc,%esp
  800059:	53                   	push   %ebx
  80005a:	50                   	push   %eax
  80005b:	68 60 15 80 00       	push   $0x801560
  800060:	e8 c6 01 00 00       	call   80022b <cprintf>
  800065:	e8 98 0f 00 00       	call   801002 <fork>
  80006a:	89 c7                	mov    %eax,%edi
  80006c:	83 c4 10             	add    $0x10,%esp
  80006f:	85 c0                	test   %eax,%eax
  800071:	78 2e                	js     8000a1 <primeproc+0x6e>
  800073:	74 ca                	je     80003f <primeproc+0xc>
  800075:	8d 75 e4             	lea    -0x1c(%ebp),%esi
  800078:	83 ec 04             	sub    $0x4,%esp
  80007b:	6a 00                	push   $0x0
  80007d:	6a 00                	push   $0x0
  80007f:	56                   	push   %esi
  800080:	e8 db 10 00 00       	call   801160 <ipc_recv>
  800085:	89 c1                	mov    %eax,%ecx
  800087:	99                   	cltd
  800088:	f7 fb                	idiv   %ebx
  80008a:	83 c4 10             	add    $0x10,%esp
  80008d:	85 d2                	test   %edx,%edx
  80008f:	74 e7                	je     800078 <primeproc+0x45>
  800091:	6a 00                	push   $0x0
  800093:	6a 00                	push   $0x0
  800095:	51                   	push   %ecx
  800096:	57                   	push   %edi
  800097:	e8 24 11 00 00       	call   8011c0 <ipc_send>
  80009c:	83 c4 10             	add    $0x10,%esp
  80009f:	eb d7                	jmp    800078 <primeproc+0x45>
  8000a1:	50                   	push   %eax
  8000a2:	68 cc 16 80 00       	push   $0x8016cc
  8000a7:	6a 1a                	push   $0x1a
  8000a9:	68 6c 15 80 00       	push   $0x80156c
  8000ae:	e8 9d 00 00 00       	call   800150 <_panic>

008000b3 <umain>:
  8000b3:	55                   	push   %ebp
  8000b4:	89 e5                	mov    %esp,%ebp
  8000b6:	56                   	push   %esi
  8000b7:	53                   	push   %ebx
  8000b8:	e8 45 0f 00 00       	call   801002 <fork>
  8000bd:	89 c6                	mov    %eax,%esi
  8000bf:	85 c0                	test   %eax,%eax
  8000c1:	78 1a                	js     8000dd <umain+0x2a>
  8000c3:	bb 02 00 00 00       	mov    $0x2,%ebx
  8000c8:	74 25                	je     8000ef <umain+0x3c>
  8000ca:	6a 00                	push   $0x0
  8000cc:	6a 00                	push   $0x0
  8000ce:	53                   	push   %ebx
  8000cf:	56                   	push   %esi
  8000d0:	e8 eb 10 00 00       	call   8011c0 <ipc_send>
  8000d5:	83 c3 01             	add    $0x1,%ebx
  8000d8:	83 c4 10             	add    $0x10,%esp
  8000db:	eb ed                	jmp    8000ca <umain+0x17>
  8000dd:	50                   	push   %eax
  8000de:	68 cc 16 80 00       	push   $0x8016cc
  8000e3:	6a 2d                	push   $0x2d
  8000e5:	68 6c 15 80 00       	push   $0x80156c
  8000ea:	e8 61 00 00 00       	call   800150 <_panic>
  8000ef:	e8 3f ff ff ff       	call   800033 <primeproc>

008000f4 <libmain>:
  8000f4:	55                   	push   %ebp
  8000f5:	89 e5                	mov    %esp,%ebp
  8000f7:	56                   	push   %esi
  8000f8:	53                   	push   %ebx
  8000f9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000fc:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000ff:	e8 55 0a 00 00       	call   800b59 <sys_getenvid>
  800104:	85 c0                	test   %eax,%eax
  800106:	78 12                	js     80011a <libmain+0x26>
  800108:	25 ff 03 00 00       	and    $0x3ff,%eax
  80010d:	c1 e0 07             	shl    $0x7,%eax
  800110:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800115:	a3 04 20 80 00       	mov    %eax,0x802004
  80011a:	85 db                	test   %ebx,%ebx
  80011c:	7e 07                	jle    800125 <libmain+0x31>
  80011e:	8b 06                	mov    (%esi),%eax
  800120:	a3 00 20 80 00       	mov    %eax,0x802000
  800125:	83 ec 08             	sub    $0x8,%esp
  800128:	56                   	push   %esi
  800129:	53                   	push   %ebx
  80012a:	e8 84 ff ff ff       	call   8000b3 <umain>
  80012f:	e8 0a 00 00 00       	call   80013e <exit>
  800134:	83 c4 10             	add    $0x10,%esp
  800137:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80013a:	5b                   	pop    %ebx
  80013b:	5e                   	pop    %esi
  80013c:	5d                   	pop    %ebp
  80013d:	c3                   	ret

0080013e <exit>:
  80013e:	55                   	push   %ebp
  80013f:	89 e5                	mov    %esp,%ebp
  800141:	83 ec 14             	sub    $0x14,%esp
  800144:	6a 00                	push   $0x0
  800146:	e8 ec 09 00 00       	call   800b37 <sys_env_destroy>
  80014b:	83 c4 10             	add    $0x10,%esp
  80014e:	c9                   	leave
  80014f:	c3                   	ret

00800150 <_panic>:
  800150:	55                   	push   %ebp
  800151:	89 e5                	mov    %esp,%ebp
  800153:	56                   	push   %esi
  800154:	53                   	push   %ebx
  800155:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800158:	8b 35 00 20 80 00    	mov    0x802000,%esi
  80015e:	e8 f6 09 00 00       	call   800b59 <sys_getenvid>
  800163:	83 ec 0c             	sub    $0xc,%esp
  800166:	ff 75 0c             	push   0xc(%ebp)
  800169:	ff 75 08             	push   0x8(%ebp)
  80016c:	56                   	push   %esi
  80016d:	50                   	push   %eax
  80016e:	68 1c 17 80 00       	push   $0x80171c
  800173:	e8 b3 00 00 00       	call   80022b <cprintf>
  800178:	83 c4 18             	add    $0x18,%esp
  80017b:	53                   	push   %ebx
  80017c:	ff 75 10             	push   0x10(%ebp)
  80017f:	e8 56 00 00 00       	call   8001da <vcprintf>
  800184:	c7 04 24 84 15 80 00 	movl   $0x801584,(%esp)
  80018b:	e8 9b 00 00 00       	call   80022b <cprintf>
  800190:	83 c4 10             	add    $0x10,%esp
  800193:	cc                   	int3
  800194:	eb fd                	jmp    800193 <_panic+0x43>

00800196 <putch>:
  800196:	55                   	push   %ebp
  800197:	89 e5                	mov    %esp,%ebp
  800199:	53                   	push   %ebx
  80019a:	83 ec 04             	sub    $0x4,%esp
  80019d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8001a0:	8b 13                	mov    (%ebx),%edx
  8001a2:	8d 42 01             	lea    0x1(%edx),%eax
  8001a5:	89 03                	mov    %eax,(%ebx)
  8001a7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001aa:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8001ae:	3d ff 00 00 00       	cmp    $0xff,%eax
  8001b3:	74 09                	je     8001be <putch+0x28>
  8001b5:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8001b9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8001bc:	c9                   	leave
  8001bd:	c3                   	ret
  8001be:	83 ec 08             	sub    $0x8,%esp
  8001c1:	68 ff 00 00 00       	push   $0xff
  8001c6:	8d 43 08             	lea    0x8(%ebx),%eax
  8001c9:	50                   	push   %eax
  8001ca:	e8 1e 09 00 00       	call   800aed <sys_cputs>
  8001cf:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8001d5:	83 c4 10             	add    $0x10,%esp
  8001d8:	eb db                	jmp    8001b5 <putch+0x1f>

008001da <vcprintf>:
  8001da:	55                   	push   %ebp
  8001db:	89 e5                	mov    %esp,%ebp
  8001dd:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001e3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001ea:	00 00 00 
  8001ed:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001f4:	00 00 00 
  8001f7:	ff 75 0c             	push   0xc(%ebp)
  8001fa:	ff 75 08             	push   0x8(%ebp)
  8001fd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800203:	50                   	push   %eax
  800204:	68 96 01 80 00       	push   $0x800196
  800209:	e8 74 01 00 00       	call   800382 <vprintfmt>
  80020e:	83 c4 08             	add    $0x8,%esp
  800211:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800217:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  80021d:	50                   	push   %eax
  80021e:	e8 ca 08 00 00       	call   800aed <sys_cputs>
  800223:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800229:	c9                   	leave
  80022a:	c3                   	ret

0080022b <cprintf>:
  80022b:	55                   	push   %ebp
  80022c:	89 e5                	mov    %esp,%ebp
  80022e:	83 ec 10             	sub    $0x10,%esp
  800231:	8d 45 0c             	lea    0xc(%ebp),%eax
  800234:	50                   	push   %eax
  800235:	ff 75 08             	push   0x8(%ebp)
  800238:	e8 9d ff ff ff       	call   8001da <vcprintf>
  80023d:	c9                   	leave
  80023e:	c3                   	ret

0080023f <printnum>:
  80023f:	55                   	push   %ebp
  800240:	89 e5                	mov    %esp,%ebp
  800242:	57                   	push   %edi
  800243:	56                   	push   %esi
  800244:	53                   	push   %ebx
  800245:	83 ec 1c             	sub    $0x1c,%esp
  800248:	89 c7                	mov    %eax,%edi
  80024a:	89 d6                	mov    %edx,%esi
  80024c:	8b 45 08             	mov    0x8(%ebp),%eax
  80024f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800252:	89 d1                	mov    %edx,%ecx
  800254:	89 c2                	mov    %eax,%edx
  800256:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800259:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  80025c:	8b 45 10             	mov    0x10(%ebp),%eax
  80025f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800262:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800265:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80026c:	39 c2                	cmp    %eax,%edx
  80026e:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800271:	72 3e                	jb     8002b1 <printnum+0x72>
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	ff 75 18             	push   0x18(%ebp)
  800279:	83 eb 01             	sub    $0x1,%ebx
  80027c:	53                   	push   %ebx
  80027d:	50                   	push   %eax
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 e4             	push   -0x1c(%ebp)
  800284:	ff 75 e0             	push   -0x20(%ebp)
  800287:	ff 75 dc             	push   -0x24(%ebp)
  80028a:	ff 75 d8             	push   -0x28(%ebp)
  80028d:	e8 3e 10 00 00       	call   8012d0 <__udivdi3>
  800292:	83 c4 18             	add    $0x18,%esp
  800295:	52                   	push   %edx
  800296:	50                   	push   %eax
  800297:	89 f2                	mov    %esi,%edx
  800299:	89 f8                	mov    %edi,%eax
  80029b:	e8 9f ff ff ff       	call   80023f <printnum>
  8002a0:	83 c4 20             	add    $0x20,%esp
  8002a3:	eb 13                	jmp    8002b8 <printnum+0x79>
  8002a5:	83 ec 08             	sub    $0x8,%esp
  8002a8:	56                   	push   %esi
  8002a9:	ff 75 18             	push   0x18(%ebp)
  8002ac:	ff d7                	call   *%edi
  8002ae:	83 c4 10             	add    $0x10,%esp
  8002b1:	83 eb 01             	sub    $0x1,%ebx
  8002b4:	85 db                	test   %ebx,%ebx
  8002b6:	7f ed                	jg     8002a5 <printnum+0x66>
  8002b8:	83 ec 08             	sub    $0x8,%esp
  8002bb:	56                   	push   %esi
  8002bc:	83 ec 04             	sub    $0x4,%esp
  8002bf:	ff 75 e4             	push   -0x1c(%ebp)
  8002c2:	ff 75 e0             	push   -0x20(%ebp)
  8002c5:	ff 75 dc             	push   -0x24(%ebp)
  8002c8:	ff 75 d8             	push   -0x28(%ebp)
  8002cb:	e8 30 11 00 00       	call   801400 <__umoddi3>
  8002d0:	83 c4 14             	add    $0x14,%esp
  8002d3:	0f be 80 86 15 80 00 	movsbl 0x801586(%eax),%eax
  8002da:	50                   	push   %eax
  8002db:	ff d7                	call   *%edi
  8002dd:	83 c4 10             	add    $0x10,%esp
  8002e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002e3:	5b                   	pop    %ebx
  8002e4:	5e                   	pop    %esi
  8002e5:	5f                   	pop    %edi
  8002e6:	5d                   	pop    %ebp
  8002e7:	c3                   	ret

008002e8 <getuint>:
  8002e8:	83 fa 01             	cmp    $0x1,%edx
  8002eb:	7f 13                	jg     800300 <getuint+0x18>
  8002ed:	85 d2                	test   %edx,%edx
  8002ef:	74 1c                	je     80030d <getuint+0x25>
  8002f1:	8b 10                	mov    (%eax),%edx
  8002f3:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002f6:	89 08                	mov    %ecx,(%eax)
  8002f8:	8b 02                	mov    (%edx),%eax
  8002fa:	ba 00 00 00 00       	mov    $0x0,%edx
  8002ff:	c3                   	ret
  800300:	8b 10                	mov    (%eax),%edx
  800302:	8d 4a 08             	lea    0x8(%edx),%ecx
  800305:	89 08                	mov    %ecx,(%eax)
  800307:	8b 02                	mov    (%edx),%eax
  800309:	8b 52 04             	mov    0x4(%edx),%edx
  80030c:	c3                   	ret
  80030d:	8b 10                	mov    (%eax),%edx
  80030f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800312:	89 08                	mov    %ecx,(%eax)
  800314:	8b 02                	mov    (%edx),%eax
  800316:	ba 00 00 00 00       	mov    $0x0,%edx
  80031b:	c3                   	ret

0080031c <getint>:
  80031c:	83 fa 01             	cmp    $0x1,%edx
  80031f:	7f 0f                	jg     800330 <getint+0x14>
  800321:	85 d2                	test   %edx,%edx
  800323:	74 18                	je     80033d <getint+0x21>
  800325:	8b 10                	mov    (%eax),%edx
  800327:	8d 4a 04             	lea    0x4(%edx),%ecx
  80032a:	89 08                	mov    %ecx,(%eax)
  80032c:	8b 02                	mov    (%edx),%eax
  80032e:	99                   	cltd
  80032f:	c3                   	ret
  800330:	8b 10                	mov    (%eax),%edx
  800332:	8d 4a 08             	lea    0x8(%edx),%ecx
  800335:	89 08                	mov    %ecx,(%eax)
  800337:	8b 02                	mov    (%edx),%eax
  800339:	8b 52 04             	mov    0x4(%edx),%edx
  80033c:	c3                   	ret
  80033d:	8b 10                	mov    (%eax),%edx
  80033f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800342:	89 08                	mov    %ecx,(%eax)
  800344:	8b 02                	mov    (%edx),%eax
  800346:	99                   	cltd
  800347:	c3                   	ret

00800348 <sprintputch>:
  800348:	55                   	push   %ebp
  800349:	89 e5                	mov    %esp,%ebp
  80034b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034e:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800352:	8b 10                	mov    (%eax),%edx
  800354:	3b 50 04             	cmp    0x4(%eax),%edx
  800357:	73 0a                	jae    800363 <sprintputch+0x1b>
  800359:	8d 4a 01             	lea    0x1(%edx),%ecx
  80035c:	89 08                	mov    %ecx,(%eax)
  80035e:	8b 45 08             	mov    0x8(%ebp),%eax
  800361:	88 02                	mov    %al,(%edx)
  800363:	5d                   	pop    %ebp
  800364:	c3                   	ret

00800365 <printfmt>:
  800365:	55                   	push   %ebp
  800366:	89 e5                	mov    %esp,%ebp
  800368:	83 ec 08             	sub    $0x8,%esp
  80036b:	8d 45 14             	lea    0x14(%ebp),%eax
  80036e:	50                   	push   %eax
  80036f:	ff 75 10             	push   0x10(%ebp)
  800372:	ff 75 0c             	push   0xc(%ebp)
  800375:	ff 75 08             	push   0x8(%ebp)
  800378:	e8 05 00 00 00       	call   800382 <vprintfmt>
  80037d:	83 c4 10             	add    $0x10,%esp
  800380:	c9                   	leave
  800381:	c3                   	ret

00800382 <vprintfmt>:
  800382:	55                   	push   %ebp
  800383:	89 e5                	mov    %esp,%ebp
  800385:	57                   	push   %edi
  800386:	56                   	push   %esi
  800387:	53                   	push   %ebx
  800388:	83 ec 2c             	sub    $0x2c,%esp
  80038b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80038e:	8b 75 0c             	mov    0xc(%ebp),%esi
  800391:	8b 7d 10             	mov    0x10(%ebp),%edi
  800394:	eb 0a                	jmp    8003a0 <vprintfmt+0x1e>
  800396:	83 ec 08             	sub    $0x8,%esp
  800399:	56                   	push   %esi
  80039a:	50                   	push   %eax
  80039b:	ff d3                	call   *%ebx
  80039d:	83 c4 10             	add    $0x10,%esp
  8003a0:	83 c7 01             	add    $0x1,%edi
  8003a3:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8003a7:	83 f8 25             	cmp    $0x25,%eax
  8003aa:	74 0c                	je     8003b8 <vprintfmt+0x36>
  8003ac:	85 c0                	test   %eax,%eax
  8003ae:	75 e6                	jne    800396 <vprintfmt+0x14>
  8003b0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003b3:	5b                   	pop    %ebx
  8003b4:	5e                   	pop    %esi
  8003b5:	5f                   	pop    %edi
  8003b6:	5d                   	pop    %ebp
  8003b7:	c3                   	ret
  8003b8:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8003bc:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8003c3:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003ca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8003d1:	b9 00 00 00 00       	mov    $0x0,%ecx
  8003d6:	8d 47 01             	lea    0x1(%edi),%eax
  8003d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8003dc:	0f b6 17             	movzbl (%edi),%edx
  8003df:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003e2:	3c 55                	cmp    $0x55,%al
  8003e4:	0f 87 c3 02 00 00    	ja     8006ad <vprintfmt+0x32b>
  8003ea:	0f b6 c0             	movzbl %al,%eax
  8003ed:	ff 24 85 a0 18 80 00 	jmp    *0x8018a0(,%eax,4)
  8003f4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003f7:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003fb:	eb d9                	jmp    8003d6 <vprintfmt+0x54>
  8003fd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800400:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800404:	eb d0                	jmp    8003d6 <vprintfmt+0x54>
  800406:	0f b6 d2             	movzbl %dl,%edx
  800409:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80040c:	b8 00 00 00 00       	mov    $0x0,%eax
  800411:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800414:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800417:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80041b:	0f be 17             	movsbl (%edi),%edx
  80041e:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800421:	83 f9 09             	cmp    $0x9,%ecx
  800424:	77 52                	ja     800478 <vprintfmt+0xf6>
  800426:	83 c7 01             	add    $0x1,%edi
  800429:	eb e9                	jmp    800414 <vprintfmt+0x92>
  80042b:	8b 45 14             	mov    0x14(%ebp),%eax
  80042e:	8d 50 04             	lea    0x4(%eax),%edx
  800431:	89 55 14             	mov    %edx,0x14(%ebp)
  800434:	8b 00                	mov    (%eax),%eax
  800436:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800439:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80043c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800440:	79 94                	jns    8003d6 <vprintfmt+0x54>
  800442:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800445:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800448:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80044f:	eb 85                	jmp    8003d6 <vprintfmt+0x54>
  800451:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800454:	85 d2                	test   %edx,%edx
  800456:	b8 00 00 00 00       	mov    $0x0,%eax
  80045b:	0f 49 c2             	cmovns %edx,%eax
  80045e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800461:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800464:	e9 6d ff ff ff       	jmp    8003d6 <vprintfmt+0x54>
  800469:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80046c:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800473:	e9 5e ff ff ff       	jmp    8003d6 <vprintfmt+0x54>
  800478:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80047b:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80047e:	eb bc                	jmp    80043c <vprintfmt+0xba>
  800480:	83 c1 01             	add    $0x1,%ecx
  800483:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800486:	e9 4b ff ff ff       	jmp    8003d6 <vprintfmt+0x54>
  80048b:	8b 45 14             	mov    0x14(%ebp),%eax
  80048e:	8d 50 04             	lea    0x4(%eax),%edx
  800491:	89 55 14             	mov    %edx,0x14(%ebp)
  800494:	83 ec 08             	sub    $0x8,%esp
  800497:	56                   	push   %esi
  800498:	ff 30                	push   (%eax)
  80049a:	ff d3                	call   *%ebx
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	e9 a0 01 00 00       	jmp    800644 <vprintfmt+0x2c2>
  8004a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8004a7:	8d 50 04             	lea    0x4(%eax),%edx
  8004aa:	89 55 14             	mov    %edx,0x14(%ebp)
  8004ad:	8b 10                	mov    (%eax),%edx
  8004af:	89 d0                	mov    %edx,%eax
  8004b1:	f7 d8                	neg    %eax
  8004b3:	0f 48 c2             	cmovs  %edx,%eax
  8004b6:	83 f8 08             	cmp    $0x8,%eax
  8004b9:	7f 20                	jg     8004db <vprintfmt+0x159>
  8004bb:	8b 14 85 00 1a 80 00 	mov    0x801a00(,%eax,4),%edx
  8004c2:	85 d2                	test   %edx,%edx
  8004c4:	74 15                	je     8004db <vprintfmt+0x159>
  8004c6:	52                   	push   %edx
  8004c7:	68 a7 15 80 00       	push   $0x8015a7
  8004cc:	56                   	push   %esi
  8004cd:	53                   	push   %ebx
  8004ce:	e8 92 fe ff ff       	call   800365 <printfmt>
  8004d3:	83 c4 10             	add    $0x10,%esp
  8004d6:	e9 69 01 00 00       	jmp    800644 <vprintfmt+0x2c2>
  8004db:	50                   	push   %eax
  8004dc:	68 9e 15 80 00       	push   $0x80159e
  8004e1:	56                   	push   %esi
  8004e2:	53                   	push   %ebx
  8004e3:	e8 7d fe ff ff       	call   800365 <printfmt>
  8004e8:	83 c4 10             	add    $0x10,%esp
  8004eb:	e9 54 01 00 00       	jmp    800644 <vprintfmt+0x2c2>
  8004f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8004f3:	8d 50 04             	lea    0x4(%eax),%edx
  8004f6:	89 55 14             	mov    %edx,0x14(%ebp)
  8004f9:	8b 08                	mov    (%eax),%ecx
  8004fb:	85 c9                	test   %ecx,%ecx
  8004fd:	b8 97 15 80 00       	mov    $0x801597,%eax
  800502:	0f 45 c1             	cmovne %ecx,%eax
  800505:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800508:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80050c:	7e 06                	jle    800514 <vprintfmt+0x192>
  80050e:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800512:	75 0b                	jne    80051f <vprintfmt+0x19d>
  800514:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800517:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80051a:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80051d:	eb 5c                	jmp    80057b <vprintfmt+0x1f9>
  80051f:	83 ec 08             	sub    $0x8,%esp
  800522:	ff 75 d0             	push   -0x30(%ebp)
  800525:	ff 75 cc             	push   -0x34(%ebp)
  800528:	e8 20 02 00 00       	call   80074d <strnlen>
  80052d:	89 c2                	mov    %eax,%edx
  80052f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800532:	29 d0                	sub    %edx,%eax
  800534:	83 c4 10             	add    $0x10,%esp
  800537:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80053b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80053e:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800541:	89 c3                	mov    %eax,%ebx
  800543:	eb 0e                	jmp    800553 <vprintfmt+0x1d1>
  800545:	83 ec 08             	sub    $0x8,%esp
  800548:	56                   	push   %esi
  800549:	57                   	push   %edi
  80054a:	ff 55 08             	call   *0x8(%ebp)
  80054d:	83 eb 01             	sub    $0x1,%ebx
  800550:	83 c4 10             	add    $0x10,%esp
  800553:	85 db                	test   %ebx,%ebx
  800555:	7f ee                	jg     800545 <vprintfmt+0x1c3>
  800557:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80055a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80055d:	85 c0                	test   %eax,%eax
  80055f:	ba 00 00 00 00       	mov    $0x0,%edx
  800564:	0f 49 d0             	cmovns %eax,%edx
  800567:	29 d0                	sub    %edx,%eax
  800569:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80056c:	eb a6                	jmp    800514 <vprintfmt+0x192>
  80056e:	83 ec 08             	sub    $0x8,%esp
  800571:	56                   	push   %esi
  800572:	52                   	push   %edx
  800573:	ff 55 08             	call   *0x8(%ebp)
  800576:	83 c4 10             	add    $0x10,%esp
  800579:	89 d9                	mov    %ebx,%ecx
  80057b:	8d 59 01             	lea    0x1(%ecx),%ebx
  80057e:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800582:	0f be d0             	movsbl %al,%edx
  800585:	85 d2                	test   %edx,%edx
  800587:	74 28                	je     8005b1 <vprintfmt+0x22f>
  800589:	85 ff                	test   %edi,%edi
  80058b:	78 05                	js     800592 <vprintfmt+0x210>
  80058d:	83 ef 01             	sub    $0x1,%edi
  800590:	78 2e                	js     8005c0 <vprintfmt+0x23e>
  800592:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800596:	74 d6                	je     80056e <vprintfmt+0x1ec>
  800598:	0f be c0             	movsbl %al,%eax
  80059b:	83 e8 20             	sub    $0x20,%eax
  80059e:	83 f8 5e             	cmp    $0x5e,%eax
  8005a1:	76 cb                	jbe    80056e <vprintfmt+0x1ec>
  8005a3:	83 ec 08             	sub    $0x8,%esp
  8005a6:	56                   	push   %esi
  8005a7:	6a 3f                	push   $0x3f
  8005a9:	ff 55 08             	call   *0x8(%ebp)
  8005ac:	83 c4 10             	add    $0x10,%esp
  8005af:	eb c8                	jmp    800579 <vprintfmt+0x1f7>
  8005b1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005b4:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8005b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005ba:	01 c7                	add    %eax,%edi
  8005bc:	29 cf                	sub    %ecx,%edi
  8005be:	eb 13                	jmp    8005d3 <vprintfmt+0x251>
  8005c0:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005c3:	eb ef                	jmp    8005b4 <vprintfmt+0x232>
  8005c5:	83 ec 08             	sub    $0x8,%esp
  8005c8:	56                   	push   %esi
  8005c9:	6a 20                	push   $0x20
  8005cb:	ff d3                	call   *%ebx
  8005cd:	83 ef 01             	sub    $0x1,%edi
  8005d0:	83 c4 10             	add    $0x10,%esp
  8005d3:	85 ff                	test   %edi,%edi
  8005d5:	7f ee                	jg     8005c5 <vprintfmt+0x243>
  8005d7:	eb 6b                	jmp    800644 <vprintfmt+0x2c2>
  8005d9:	89 ca                	mov    %ecx,%edx
  8005db:	8d 45 14             	lea    0x14(%ebp),%eax
  8005de:	e8 39 fd ff ff       	call   80031c <getint>
  8005e3:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005e6:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005e9:	85 d2                	test   %edx,%edx
  8005eb:	78 0b                	js     8005f8 <vprintfmt+0x276>
  8005ed:	89 d1                	mov    %edx,%ecx
  8005ef:	89 c2                	mov    %eax,%edx
  8005f1:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005f6:	eb 32                	jmp    80062a <vprintfmt+0x2a8>
  8005f8:	83 ec 08             	sub    $0x8,%esp
  8005fb:	56                   	push   %esi
  8005fc:	6a 2d                	push   $0x2d
  8005fe:	ff d3                	call   *%ebx
  800600:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800603:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800606:	f7 da                	neg    %edx
  800608:	83 d1 00             	adc    $0x0,%ecx
  80060b:	f7 d9                	neg    %ecx
  80060d:	83 c4 10             	add    $0x10,%esp
  800610:	bf 0a 00 00 00       	mov    $0xa,%edi
  800615:	eb 13                	jmp    80062a <vprintfmt+0x2a8>
  800617:	89 ca                	mov    %ecx,%edx
  800619:	8d 45 14             	lea    0x14(%ebp),%eax
  80061c:	e8 c7 fc ff ff       	call   8002e8 <getuint>
  800621:	89 d1                	mov    %edx,%ecx
  800623:	89 c2                	mov    %eax,%edx
  800625:	bf 0a 00 00 00       	mov    $0xa,%edi
  80062a:	83 ec 0c             	sub    $0xc,%esp
  80062d:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800631:	50                   	push   %eax
  800632:	ff 75 e0             	push   -0x20(%ebp)
  800635:	57                   	push   %edi
  800636:	51                   	push   %ecx
  800637:	52                   	push   %edx
  800638:	89 f2                	mov    %esi,%edx
  80063a:	89 d8                	mov    %ebx,%eax
  80063c:	e8 fe fb ff ff       	call   80023f <printnum>
  800641:	83 c4 20             	add    $0x20,%esp
  800644:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800647:	e9 54 fd ff ff       	jmp    8003a0 <vprintfmt+0x1e>
  80064c:	89 ca                	mov    %ecx,%edx
  80064e:	8d 45 14             	lea    0x14(%ebp),%eax
  800651:	e8 92 fc ff ff       	call   8002e8 <getuint>
  800656:	89 d1                	mov    %edx,%ecx
  800658:	89 c2                	mov    %eax,%edx
  80065a:	bf 08 00 00 00       	mov    $0x8,%edi
  80065f:	eb c9                	jmp    80062a <vprintfmt+0x2a8>
  800661:	83 ec 08             	sub    $0x8,%esp
  800664:	56                   	push   %esi
  800665:	6a 30                	push   $0x30
  800667:	ff d3                	call   *%ebx
  800669:	83 c4 08             	add    $0x8,%esp
  80066c:	56                   	push   %esi
  80066d:	6a 78                	push   $0x78
  80066f:	ff d3                	call   *%ebx
  800671:	8b 45 14             	mov    0x14(%ebp),%eax
  800674:	8d 50 04             	lea    0x4(%eax),%edx
  800677:	89 55 14             	mov    %edx,0x14(%ebp)
  80067a:	8b 10                	mov    (%eax),%edx
  80067c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800681:	83 c4 10             	add    $0x10,%esp
  800684:	bf 10 00 00 00       	mov    $0x10,%edi
  800689:	eb 9f                	jmp    80062a <vprintfmt+0x2a8>
  80068b:	89 ca                	mov    %ecx,%edx
  80068d:	8d 45 14             	lea    0x14(%ebp),%eax
  800690:	e8 53 fc ff ff       	call   8002e8 <getuint>
  800695:	89 d1                	mov    %edx,%ecx
  800697:	89 c2                	mov    %eax,%edx
  800699:	bf 10 00 00 00       	mov    $0x10,%edi
  80069e:	eb 8a                	jmp    80062a <vprintfmt+0x2a8>
  8006a0:	83 ec 08             	sub    $0x8,%esp
  8006a3:	56                   	push   %esi
  8006a4:	6a 25                	push   $0x25
  8006a6:	ff d3                	call   *%ebx
  8006a8:	83 c4 10             	add    $0x10,%esp
  8006ab:	eb 97                	jmp    800644 <vprintfmt+0x2c2>
  8006ad:	83 ec 08             	sub    $0x8,%esp
  8006b0:	56                   	push   %esi
  8006b1:	6a 25                	push   $0x25
  8006b3:	ff d3                	call   *%ebx
  8006b5:	83 c4 10             	add    $0x10,%esp
  8006b8:	89 f8                	mov    %edi,%eax
  8006ba:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8006be:	74 05                	je     8006c5 <vprintfmt+0x343>
  8006c0:	83 e8 01             	sub    $0x1,%eax
  8006c3:	eb f5                	jmp    8006ba <vprintfmt+0x338>
  8006c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006c8:	e9 77 ff ff ff       	jmp    800644 <vprintfmt+0x2c2>

008006cd <vsnprintf>:
  8006cd:	55                   	push   %ebp
  8006ce:	89 e5                	mov    %esp,%ebp
  8006d0:	83 ec 18             	sub    $0x18,%esp
  8006d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8006dc:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006e0:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006e3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006ea:	85 c0                	test   %eax,%eax
  8006ec:	74 26                	je     800714 <vsnprintf+0x47>
  8006ee:	85 d2                	test   %edx,%edx
  8006f0:	7e 22                	jle    800714 <vsnprintf+0x47>
  8006f2:	ff 75 14             	push   0x14(%ebp)
  8006f5:	ff 75 10             	push   0x10(%ebp)
  8006f8:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006fb:	50                   	push   %eax
  8006fc:	68 48 03 80 00       	push   $0x800348
  800701:	e8 7c fc ff ff       	call   800382 <vprintfmt>
  800706:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800709:	c6 00 00             	movb   $0x0,(%eax)
  80070c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80070f:	83 c4 10             	add    $0x10,%esp
  800712:	c9                   	leave
  800713:	c3                   	ret
  800714:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800719:	eb f7                	jmp    800712 <vsnprintf+0x45>

0080071b <snprintf>:
  80071b:	55                   	push   %ebp
  80071c:	89 e5                	mov    %esp,%ebp
  80071e:	83 ec 08             	sub    $0x8,%esp
  800721:	8d 45 14             	lea    0x14(%ebp),%eax
  800724:	50                   	push   %eax
  800725:	ff 75 10             	push   0x10(%ebp)
  800728:	ff 75 0c             	push   0xc(%ebp)
  80072b:	ff 75 08             	push   0x8(%ebp)
  80072e:	e8 9a ff ff ff       	call   8006cd <vsnprintf>
  800733:	c9                   	leave
  800734:	c3                   	ret

00800735 <strlen>:
  800735:	55                   	push   %ebp
  800736:	89 e5                	mov    %esp,%ebp
  800738:	8b 55 08             	mov    0x8(%ebp),%edx
  80073b:	b8 00 00 00 00       	mov    $0x0,%eax
  800740:	eb 03                	jmp    800745 <strlen+0x10>
  800742:	83 c0 01             	add    $0x1,%eax
  800745:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800749:	75 f7                	jne    800742 <strlen+0xd>
  80074b:	5d                   	pop    %ebp
  80074c:	c3                   	ret

0080074d <strnlen>:
  80074d:	55                   	push   %ebp
  80074e:	89 e5                	mov    %esp,%ebp
  800750:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800753:	8b 55 0c             	mov    0xc(%ebp),%edx
  800756:	b8 00 00 00 00       	mov    $0x0,%eax
  80075b:	eb 03                	jmp    800760 <strnlen+0x13>
  80075d:	83 c0 01             	add    $0x1,%eax
  800760:	39 d0                	cmp    %edx,%eax
  800762:	74 08                	je     80076c <strnlen+0x1f>
  800764:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800768:	75 f3                	jne    80075d <strnlen+0x10>
  80076a:	89 c2                	mov    %eax,%edx
  80076c:	89 d0                	mov    %edx,%eax
  80076e:	5d                   	pop    %ebp
  80076f:	c3                   	ret

00800770 <strcpy>:
  800770:	55                   	push   %ebp
  800771:	89 e5                	mov    %esp,%ebp
  800773:	53                   	push   %ebx
  800774:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800777:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80077a:	b8 00 00 00 00       	mov    $0x0,%eax
  80077f:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800783:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800786:	83 c0 01             	add    $0x1,%eax
  800789:	84 d2                	test   %dl,%dl
  80078b:	75 f2                	jne    80077f <strcpy+0xf>
  80078d:	89 c8                	mov    %ecx,%eax
  80078f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800792:	c9                   	leave
  800793:	c3                   	ret

00800794 <strcat>:
  800794:	55                   	push   %ebp
  800795:	89 e5                	mov    %esp,%ebp
  800797:	53                   	push   %ebx
  800798:	83 ec 10             	sub    $0x10,%esp
  80079b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80079e:	53                   	push   %ebx
  80079f:	e8 91 ff ff ff       	call   800735 <strlen>
  8007a4:	83 c4 08             	add    $0x8,%esp
  8007a7:	ff 75 0c             	push   0xc(%ebp)
  8007aa:	01 d8                	add    %ebx,%eax
  8007ac:	50                   	push   %eax
  8007ad:	e8 be ff ff ff       	call   800770 <strcpy>
  8007b2:	89 d8                	mov    %ebx,%eax
  8007b4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b7:	c9                   	leave
  8007b8:	c3                   	ret

008007b9 <strncpy>:
  8007b9:	55                   	push   %ebp
  8007ba:	89 e5                	mov    %esp,%ebp
  8007bc:	56                   	push   %esi
  8007bd:	53                   	push   %ebx
  8007be:	8b 75 08             	mov    0x8(%ebp),%esi
  8007c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007c4:	89 f3                	mov    %esi,%ebx
  8007c6:	03 5d 10             	add    0x10(%ebp),%ebx
  8007c9:	89 f0                	mov    %esi,%eax
  8007cb:	eb 0f                	jmp    8007dc <strncpy+0x23>
  8007cd:	83 c0 01             	add    $0x1,%eax
  8007d0:	0f b6 0a             	movzbl (%edx),%ecx
  8007d3:	88 48 ff             	mov    %cl,-0x1(%eax)
  8007d6:	80 f9 01             	cmp    $0x1,%cl
  8007d9:	83 da ff             	sbb    $0xffffffff,%edx
  8007dc:	39 d8                	cmp    %ebx,%eax
  8007de:	75 ed                	jne    8007cd <strncpy+0x14>
  8007e0:	89 f0                	mov    %esi,%eax
  8007e2:	5b                   	pop    %ebx
  8007e3:	5e                   	pop    %esi
  8007e4:	5d                   	pop    %ebp
  8007e5:	c3                   	ret

008007e6 <strlcpy>:
  8007e6:	55                   	push   %ebp
  8007e7:	89 e5                	mov    %esp,%ebp
  8007e9:	56                   	push   %esi
  8007ea:	53                   	push   %ebx
  8007eb:	8b 75 08             	mov    0x8(%ebp),%esi
  8007ee:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007f1:	8b 55 10             	mov    0x10(%ebp),%edx
  8007f4:	89 f0                	mov    %esi,%eax
  8007f6:	85 d2                	test   %edx,%edx
  8007f8:	74 21                	je     80081b <strlcpy+0x35>
  8007fa:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007fe:	89 f2                	mov    %esi,%edx
  800800:	eb 09                	jmp    80080b <strlcpy+0x25>
  800802:	83 c1 01             	add    $0x1,%ecx
  800805:	83 c2 01             	add    $0x1,%edx
  800808:	88 5a ff             	mov    %bl,-0x1(%edx)
  80080b:	39 c2                	cmp    %eax,%edx
  80080d:	74 09                	je     800818 <strlcpy+0x32>
  80080f:	0f b6 19             	movzbl (%ecx),%ebx
  800812:	84 db                	test   %bl,%bl
  800814:	75 ec                	jne    800802 <strlcpy+0x1c>
  800816:	89 d0                	mov    %edx,%eax
  800818:	c6 00 00             	movb   $0x0,(%eax)
  80081b:	29 f0                	sub    %esi,%eax
  80081d:	5b                   	pop    %ebx
  80081e:	5e                   	pop    %esi
  80081f:	5d                   	pop    %ebp
  800820:	c3                   	ret

00800821 <strcmp>:
  800821:	55                   	push   %ebp
  800822:	89 e5                	mov    %esp,%ebp
  800824:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800827:	8b 55 0c             	mov    0xc(%ebp),%edx
  80082a:	eb 06                	jmp    800832 <strcmp+0x11>
  80082c:	83 c1 01             	add    $0x1,%ecx
  80082f:	83 c2 01             	add    $0x1,%edx
  800832:	0f b6 01             	movzbl (%ecx),%eax
  800835:	84 c0                	test   %al,%al
  800837:	74 04                	je     80083d <strcmp+0x1c>
  800839:	3a 02                	cmp    (%edx),%al
  80083b:	74 ef                	je     80082c <strcmp+0xb>
  80083d:	0f b6 c0             	movzbl %al,%eax
  800840:	0f b6 12             	movzbl (%edx),%edx
  800843:	29 d0                	sub    %edx,%eax
  800845:	5d                   	pop    %ebp
  800846:	c3                   	ret

00800847 <strncmp>:
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	53                   	push   %ebx
  80084b:	8b 45 08             	mov    0x8(%ebp),%eax
  80084e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800851:	8b 55 10             	mov    0x10(%ebp),%edx
  800854:	eb 09                	jmp    80085f <strncmp+0x18>
  800856:	83 ea 01             	sub    $0x1,%edx
  800859:	83 c0 01             	add    $0x1,%eax
  80085c:	83 c1 01             	add    $0x1,%ecx
  80085f:	85 d2                	test   %edx,%edx
  800861:	74 18                	je     80087b <strncmp+0x34>
  800863:	0f b6 18             	movzbl (%eax),%ebx
  800866:	84 db                	test   %bl,%bl
  800868:	74 04                	je     80086e <strncmp+0x27>
  80086a:	3a 19                	cmp    (%ecx),%bl
  80086c:	74 e8                	je     800856 <strncmp+0xf>
  80086e:	0f b6 00             	movzbl (%eax),%eax
  800871:	0f b6 11             	movzbl (%ecx),%edx
  800874:	29 d0                	sub    %edx,%eax
  800876:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800879:	c9                   	leave
  80087a:	c3                   	ret
  80087b:	b8 00 00 00 00       	mov    $0x0,%eax
  800880:	eb f4                	jmp    800876 <strncmp+0x2f>

00800882 <strchr>:
  800882:	55                   	push   %ebp
  800883:	89 e5                	mov    %esp,%ebp
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  80088c:	eb 03                	jmp    800891 <strchr+0xf>
  80088e:	83 c0 01             	add    $0x1,%eax
  800891:	0f b6 10             	movzbl (%eax),%edx
  800894:	84 d2                	test   %dl,%dl
  800896:	74 06                	je     80089e <strchr+0x1c>
  800898:	38 ca                	cmp    %cl,%dl
  80089a:	75 f2                	jne    80088e <strchr+0xc>
  80089c:	eb 05                	jmp    8008a3 <strchr+0x21>
  80089e:	b8 00 00 00 00       	mov    $0x0,%eax
  8008a3:	5d                   	pop    %ebp
  8008a4:	c3                   	ret

008008a5 <strfind>:
  8008a5:	55                   	push   %ebp
  8008a6:	89 e5                	mov    %esp,%ebp
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8008af:	0f b6 10             	movzbl (%eax),%edx
  8008b2:	38 ca                	cmp    %cl,%dl
  8008b4:	74 09                	je     8008bf <strfind+0x1a>
  8008b6:	84 d2                	test   %dl,%dl
  8008b8:	74 05                	je     8008bf <strfind+0x1a>
  8008ba:	83 c0 01             	add    $0x1,%eax
  8008bd:	eb f0                	jmp    8008af <strfind+0xa>
  8008bf:	5d                   	pop    %ebp
  8008c0:	c3                   	ret

008008c1 <memset>:
  8008c1:	55                   	push   %ebp
  8008c2:	89 e5                	mov    %esp,%ebp
  8008c4:	57                   	push   %edi
  8008c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8008c8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008cb:	85 c9                	test   %ecx,%ecx
  8008cd:	74 24                	je     8008f3 <memset+0x32>
  8008cf:	89 d0                	mov    %edx,%eax
  8008d1:	09 c8                	or     %ecx,%eax
  8008d3:	a8 03                	test   $0x3,%al
  8008d5:	75 14                	jne    8008eb <memset+0x2a>
  8008d7:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8008db:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008e1:	c1 e9 02             	shr    $0x2,%ecx
  8008e4:	89 d7                	mov    %edx,%edi
  8008e6:	fc                   	cld
  8008e7:	f3 ab                	rep stos %eax,%es:(%edi)
  8008e9:	eb 08                	jmp    8008f3 <memset+0x32>
  8008eb:	89 d7                	mov    %edx,%edi
  8008ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008f0:	fc                   	cld
  8008f1:	f3 aa                	rep stos %al,%es:(%edi)
  8008f3:	89 d0                	mov    %edx,%eax
  8008f5:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008f8:	c9                   	leave
  8008f9:	c3                   	ret

008008fa <memmove>:
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
  8008fd:	57                   	push   %edi
  8008fe:	56                   	push   %esi
  8008ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800902:	8b 75 0c             	mov    0xc(%ebp),%esi
  800905:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800908:	39 c6                	cmp    %eax,%esi
  80090a:	73 32                	jae    80093e <memmove+0x44>
  80090c:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  80090f:	39 d0                	cmp    %edx,%eax
  800911:	73 2b                	jae    80093e <memmove+0x44>
  800913:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800916:	89 fe                	mov    %edi,%esi
  800918:	09 ce                	or     %ecx,%esi
  80091a:	09 d6                	or     %edx,%esi
  80091c:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800922:	75 0e                	jne    800932 <memmove+0x38>
  800924:	83 ef 04             	sub    $0x4,%edi
  800927:	8d 72 fc             	lea    -0x4(%edx),%esi
  80092a:	c1 e9 02             	shr    $0x2,%ecx
  80092d:	fd                   	std
  80092e:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800930:	eb 09                	jmp    80093b <memmove+0x41>
  800932:	83 ef 01             	sub    $0x1,%edi
  800935:	8d 72 ff             	lea    -0x1(%edx),%esi
  800938:	fd                   	std
  800939:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80093b:	fc                   	cld
  80093c:	eb 1a                	jmp    800958 <memmove+0x5e>
  80093e:	89 c2                	mov    %eax,%edx
  800940:	09 ca                	or     %ecx,%edx
  800942:	09 f2                	or     %esi,%edx
  800944:	f6 c2 03             	test   $0x3,%dl
  800947:	75 0a                	jne    800953 <memmove+0x59>
  800949:	c1 e9 02             	shr    $0x2,%ecx
  80094c:	89 c7                	mov    %eax,%edi
  80094e:	fc                   	cld
  80094f:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800951:	eb 05                	jmp    800958 <memmove+0x5e>
  800953:	89 c7                	mov    %eax,%edi
  800955:	fc                   	cld
  800956:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800958:	5e                   	pop    %esi
  800959:	5f                   	pop    %edi
  80095a:	5d                   	pop    %ebp
  80095b:	c3                   	ret

0080095c <memcpy>:
  80095c:	55                   	push   %ebp
  80095d:	89 e5                	mov    %esp,%ebp
  80095f:	83 ec 0c             	sub    $0xc,%esp
  800962:	ff 75 10             	push   0x10(%ebp)
  800965:	ff 75 0c             	push   0xc(%ebp)
  800968:	ff 75 08             	push   0x8(%ebp)
  80096b:	e8 8a ff ff ff       	call   8008fa <memmove>
  800970:	c9                   	leave
  800971:	c3                   	ret

00800972 <memcmp>:
  800972:	55                   	push   %ebp
  800973:	89 e5                	mov    %esp,%ebp
  800975:	56                   	push   %esi
  800976:	53                   	push   %ebx
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80097d:	89 c6                	mov    %eax,%esi
  80097f:	03 75 10             	add    0x10(%ebp),%esi
  800982:	eb 06                	jmp    80098a <memcmp+0x18>
  800984:	83 c0 01             	add    $0x1,%eax
  800987:	83 c2 01             	add    $0x1,%edx
  80098a:	39 f0                	cmp    %esi,%eax
  80098c:	74 14                	je     8009a2 <memcmp+0x30>
  80098e:	0f b6 08             	movzbl (%eax),%ecx
  800991:	0f b6 1a             	movzbl (%edx),%ebx
  800994:	38 d9                	cmp    %bl,%cl
  800996:	74 ec                	je     800984 <memcmp+0x12>
  800998:	0f b6 c1             	movzbl %cl,%eax
  80099b:	0f b6 db             	movzbl %bl,%ebx
  80099e:	29 d8                	sub    %ebx,%eax
  8009a0:	eb 05                	jmp    8009a7 <memcmp+0x35>
  8009a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8009a7:	5b                   	pop    %ebx
  8009a8:	5e                   	pop    %esi
  8009a9:	5d                   	pop    %ebp
  8009aa:	c3                   	ret

008009ab <memfind>:
  8009ab:	55                   	push   %ebp
  8009ac:	89 e5                	mov    %esp,%ebp
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009b4:	89 c2                	mov    %eax,%edx
  8009b6:	03 55 10             	add    0x10(%ebp),%edx
  8009b9:	eb 03                	jmp    8009be <memfind+0x13>
  8009bb:	83 c0 01             	add    $0x1,%eax
  8009be:	39 d0                	cmp    %edx,%eax
  8009c0:	73 04                	jae    8009c6 <memfind+0x1b>
  8009c2:	38 08                	cmp    %cl,(%eax)
  8009c4:	75 f5                	jne    8009bb <memfind+0x10>
  8009c6:	5d                   	pop    %ebp
  8009c7:	c3                   	ret

008009c8 <strtol>:
  8009c8:	55                   	push   %ebp
  8009c9:	89 e5                	mov    %esp,%ebp
  8009cb:	57                   	push   %edi
  8009cc:	56                   	push   %esi
  8009cd:	53                   	push   %ebx
  8009ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8009d1:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8009d4:	eb 03                	jmp    8009d9 <strtol+0x11>
  8009d6:	83 c2 01             	add    $0x1,%edx
  8009d9:	0f b6 02             	movzbl (%edx),%eax
  8009dc:	3c 20                	cmp    $0x20,%al
  8009de:	74 f6                	je     8009d6 <strtol+0xe>
  8009e0:	3c 09                	cmp    $0x9,%al
  8009e2:	74 f2                	je     8009d6 <strtol+0xe>
  8009e4:	3c 2b                	cmp    $0x2b,%al
  8009e6:	74 2a                	je     800a12 <strtol+0x4a>
  8009e8:	bf 00 00 00 00       	mov    $0x0,%edi
  8009ed:	3c 2d                	cmp    $0x2d,%al
  8009ef:	74 2b                	je     800a1c <strtol+0x54>
  8009f1:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009f7:	75 0f                	jne    800a08 <strtol+0x40>
  8009f9:	80 3a 30             	cmpb   $0x30,(%edx)
  8009fc:	74 28                	je     800a26 <strtol+0x5e>
  8009fe:	85 db                	test   %ebx,%ebx
  800a00:	b8 0a 00 00 00       	mov    $0xa,%eax
  800a05:	0f 44 d8             	cmove  %eax,%ebx
  800a08:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a0d:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800a10:	eb 46                	jmp    800a58 <strtol+0x90>
  800a12:	83 c2 01             	add    $0x1,%edx
  800a15:	bf 00 00 00 00       	mov    $0x0,%edi
  800a1a:	eb d5                	jmp    8009f1 <strtol+0x29>
  800a1c:	83 c2 01             	add    $0x1,%edx
  800a1f:	bf 01 00 00 00       	mov    $0x1,%edi
  800a24:	eb cb                	jmp    8009f1 <strtol+0x29>
  800a26:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800a2a:	74 0e                	je     800a3a <strtol+0x72>
  800a2c:	85 db                	test   %ebx,%ebx
  800a2e:	75 d8                	jne    800a08 <strtol+0x40>
  800a30:	83 c2 01             	add    $0x1,%edx
  800a33:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a38:	eb ce                	jmp    800a08 <strtol+0x40>
  800a3a:	83 c2 02             	add    $0x2,%edx
  800a3d:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a42:	eb c4                	jmp    800a08 <strtol+0x40>
  800a44:	0f be c0             	movsbl %al,%eax
  800a47:	83 e8 30             	sub    $0x30,%eax
  800a4a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a4d:	7d 3a                	jge    800a89 <strtol+0xc1>
  800a4f:	83 c2 01             	add    $0x1,%edx
  800a52:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a56:	01 c1                	add    %eax,%ecx
  800a58:	0f b6 02             	movzbl (%edx),%eax
  800a5b:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a5e:	89 f3                	mov    %esi,%ebx
  800a60:	80 fb 09             	cmp    $0x9,%bl
  800a63:	76 df                	jbe    800a44 <strtol+0x7c>
  800a65:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a68:	89 f3                	mov    %esi,%ebx
  800a6a:	80 fb 19             	cmp    $0x19,%bl
  800a6d:	77 08                	ja     800a77 <strtol+0xaf>
  800a6f:	0f be c0             	movsbl %al,%eax
  800a72:	83 e8 57             	sub    $0x57,%eax
  800a75:	eb d3                	jmp    800a4a <strtol+0x82>
  800a77:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a7a:	89 f3                	mov    %esi,%ebx
  800a7c:	80 fb 19             	cmp    $0x19,%bl
  800a7f:	77 08                	ja     800a89 <strtol+0xc1>
  800a81:	0f be c0             	movsbl %al,%eax
  800a84:	83 e8 37             	sub    $0x37,%eax
  800a87:	eb c1                	jmp    800a4a <strtol+0x82>
  800a89:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a8d:	74 05                	je     800a94 <strtol+0xcc>
  800a8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a92:	89 10                	mov    %edx,(%eax)
  800a94:	89 c8                	mov    %ecx,%eax
  800a96:	f7 d8                	neg    %eax
  800a98:	85 ff                	test   %edi,%edi
  800a9a:	0f 45 c8             	cmovne %eax,%ecx
  800a9d:	89 c8                	mov    %ecx,%eax
  800a9f:	5b                   	pop    %ebx
  800aa0:	5e                   	pop    %esi
  800aa1:	5f                   	pop    %edi
  800aa2:	5d                   	pop    %ebp
  800aa3:	c3                   	ret

00800aa4 <syscall>:
  800aa4:	55                   	push   %ebp
  800aa5:	89 e5                	mov    %esp,%ebp
  800aa7:	57                   	push   %edi
  800aa8:	56                   	push   %esi
  800aa9:	53                   	push   %ebx
  800aaa:	83 ec 1c             	sub    $0x1c,%esp
  800aad:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800ab0:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800ab3:	89 ca                	mov    %ecx,%edx
  800ab5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ab8:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800abb:	8b 7d 10             	mov    0x10(%ebp),%edi
  800abe:	8b 75 14             	mov    0x14(%ebp),%esi
  800ac1:	cd 30                	int    $0x30
  800ac3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac7:	74 04                	je     800acd <syscall+0x29>
  800ac9:	85 c0                	test   %eax,%eax
  800acb:	7f 08                	jg     800ad5 <syscall+0x31>
  800acd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800ad0:	5b                   	pop    %ebx
  800ad1:	5e                   	pop    %esi
  800ad2:	5f                   	pop    %edi
  800ad3:	5d                   	pop    %ebp
  800ad4:	c3                   	ret
  800ad5:	83 ec 0c             	sub    $0xc,%esp
  800ad8:	50                   	push   %eax
  800ad9:	ff 75 e0             	push   -0x20(%ebp)
  800adc:	68 3d 16 80 00       	push   $0x80163d
  800ae1:	6a 1e                	push   $0x1e
  800ae3:	68 5a 16 80 00       	push   $0x80165a
  800ae8:	e8 63 f6 ff ff       	call   800150 <_panic>

00800aed <sys_cputs>:
  800aed:	55                   	push   %ebp
  800aee:	89 e5                	mov    %esp,%ebp
  800af0:	83 ec 08             	sub    $0x8,%esp
  800af3:	6a 00                	push   $0x0
  800af5:	6a 00                	push   $0x0
  800af7:	6a 00                	push   $0x0
  800af9:	ff 75 0c             	push   0xc(%ebp)
  800afc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800aff:	ba 00 00 00 00       	mov    $0x0,%edx
  800b04:	b8 00 00 00 00       	mov    $0x0,%eax
  800b09:	e8 96 ff ff ff       	call   800aa4 <syscall>
  800b0e:	83 c4 10             	add    $0x10,%esp
  800b11:	c9                   	leave
  800b12:	c3                   	ret

00800b13 <sys_cgetc>:
  800b13:	55                   	push   %ebp
  800b14:	89 e5                	mov    %esp,%ebp
  800b16:	83 ec 08             	sub    $0x8,%esp
  800b19:	6a 00                	push   $0x0
  800b1b:	6a 00                	push   $0x0
  800b1d:	6a 00                	push   $0x0
  800b1f:	6a 00                	push   $0x0
  800b21:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b26:	ba 00 00 00 00       	mov    $0x0,%edx
  800b2b:	b8 01 00 00 00       	mov    $0x1,%eax
  800b30:	e8 6f ff ff ff       	call   800aa4 <syscall>
  800b35:	c9                   	leave
  800b36:	c3                   	ret

00800b37 <sys_env_destroy>:
  800b37:	55                   	push   %ebp
  800b38:	89 e5                	mov    %esp,%ebp
  800b3a:	83 ec 08             	sub    $0x8,%esp
  800b3d:	6a 00                	push   $0x0
  800b3f:	6a 00                	push   $0x0
  800b41:	6a 00                	push   $0x0
  800b43:	6a 00                	push   $0x0
  800b45:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b48:	ba 01 00 00 00       	mov    $0x1,%edx
  800b4d:	b8 03 00 00 00       	mov    $0x3,%eax
  800b52:	e8 4d ff ff ff       	call   800aa4 <syscall>
  800b57:	c9                   	leave
  800b58:	c3                   	ret

00800b59 <sys_getenvid>:
  800b59:	55                   	push   %ebp
  800b5a:	89 e5                	mov    %esp,%ebp
  800b5c:	83 ec 08             	sub    $0x8,%esp
  800b5f:	6a 00                	push   $0x0
  800b61:	6a 00                	push   $0x0
  800b63:	6a 00                	push   $0x0
  800b65:	6a 00                	push   $0x0
  800b67:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b6c:	ba 00 00 00 00       	mov    $0x0,%edx
  800b71:	b8 02 00 00 00       	mov    $0x2,%eax
  800b76:	e8 29 ff ff ff       	call   800aa4 <syscall>
  800b7b:	c9                   	leave
  800b7c:	c3                   	ret

00800b7d <sys_yield>:
  800b7d:	55                   	push   %ebp
  800b7e:	89 e5                	mov    %esp,%ebp
  800b80:	83 ec 08             	sub    $0x8,%esp
  800b83:	6a 00                	push   $0x0
  800b85:	6a 00                	push   $0x0
  800b87:	6a 00                	push   $0x0
  800b89:	6a 00                	push   $0x0
  800b8b:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b90:	ba 00 00 00 00       	mov    $0x0,%edx
  800b95:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b9a:	e8 05 ff ff ff       	call   800aa4 <syscall>
  800b9f:	83 c4 10             	add    $0x10,%esp
  800ba2:	c9                   	leave
  800ba3:	c3                   	ret

00800ba4 <sys_page_alloc>:
  800ba4:	55                   	push   %ebp
  800ba5:	89 e5                	mov    %esp,%ebp
  800ba7:	83 ec 08             	sub    $0x8,%esp
  800baa:	6a 00                	push   $0x0
  800bac:	6a 00                	push   $0x0
  800bae:	ff 75 10             	push   0x10(%ebp)
  800bb1:	ff 75 0c             	push   0xc(%ebp)
  800bb4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bb7:	ba 01 00 00 00       	mov    $0x1,%edx
  800bbc:	b8 04 00 00 00       	mov    $0x4,%eax
  800bc1:	e8 de fe ff ff       	call   800aa4 <syscall>
  800bc6:	c9                   	leave
  800bc7:	c3                   	ret

00800bc8 <sys_page_map>:
  800bc8:	55                   	push   %ebp
  800bc9:	89 e5                	mov    %esp,%ebp
  800bcb:	83 ec 08             	sub    $0x8,%esp
  800bce:	ff 75 18             	push   0x18(%ebp)
  800bd1:	ff 75 14             	push   0x14(%ebp)
  800bd4:	ff 75 10             	push   0x10(%ebp)
  800bd7:	ff 75 0c             	push   0xc(%ebp)
  800bda:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bdd:	ba 01 00 00 00       	mov    $0x1,%edx
  800be2:	b8 05 00 00 00       	mov    $0x5,%eax
  800be7:	e8 b8 fe ff ff       	call   800aa4 <syscall>
  800bec:	c9                   	leave
  800bed:	c3                   	ret

00800bee <sys_page_unmap>:
  800bee:	55                   	push   %ebp
  800bef:	89 e5                	mov    %esp,%ebp
  800bf1:	83 ec 08             	sub    $0x8,%esp
  800bf4:	6a 00                	push   $0x0
  800bf6:	6a 00                	push   $0x0
  800bf8:	6a 00                	push   $0x0
  800bfa:	ff 75 0c             	push   0xc(%ebp)
  800bfd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c00:	ba 01 00 00 00       	mov    $0x1,%edx
  800c05:	b8 06 00 00 00       	mov    $0x6,%eax
  800c0a:	e8 95 fe ff ff       	call   800aa4 <syscall>
  800c0f:	c9                   	leave
  800c10:	c3                   	ret

00800c11 <sys_env_set_status>:
  800c11:	55                   	push   %ebp
  800c12:	89 e5                	mov    %esp,%ebp
  800c14:	83 ec 08             	sub    $0x8,%esp
  800c17:	6a 00                	push   $0x0
  800c19:	6a 00                	push   $0x0
  800c1b:	6a 00                	push   $0x0
  800c1d:	ff 75 0c             	push   0xc(%ebp)
  800c20:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c23:	ba 01 00 00 00       	mov    $0x1,%edx
  800c28:	b8 08 00 00 00       	mov    $0x8,%eax
  800c2d:	e8 72 fe ff ff       	call   800aa4 <syscall>
  800c32:	c9                   	leave
  800c33:	c3                   	ret

00800c34 <sys_env_set_pgfault_upcall>:
  800c34:	55                   	push   %ebp
  800c35:	89 e5                	mov    %esp,%ebp
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	6a 00                	push   $0x0
  800c3c:	6a 00                	push   $0x0
  800c3e:	6a 00                	push   $0x0
  800c40:	ff 75 0c             	push   0xc(%ebp)
  800c43:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c46:	ba 01 00 00 00       	mov    $0x1,%edx
  800c4b:	b8 09 00 00 00       	mov    $0x9,%eax
  800c50:	e8 4f fe ff ff       	call   800aa4 <syscall>
  800c55:	c9                   	leave
  800c56:	c3                   	ret

00800c57 <sys_ipc_try_send>:
  800c57:	55                   	push   %ebp
  800c58:	89 e5                	mov    %esp,%ebp
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	6a 00                	push   $0x0
  800c5f:	ff 75 14             	push   0x14(%ebp)
  800c62:	ff 75 10             	push   0x10(%ebp)
  800c65:	ff 75 0c             	push   0xc(%ebp)
  800c68:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c6b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c70:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c75:	e8 2a fe ff ff       	call   800aa4 <syscall>
  800c7a:	c9                   	leave
  800c7b:	c3                   	ret

00800c7c <sys_ipc_recv>:
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
  800c7f:	83 ec 08             	sub    $0x8,%esp
  800c82:	6a 00                	push   $0x0
  800c84:	6a 00                	push   $0x0
  800c86:	6a 00                	push   $0x0
  800c88:	6a 00                	push   $0x0
  800c8a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c8d:	ba 01 00 00 00       	mov    $0x1,%edx
  800c92:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c97:	e8 08 fe ff ff       	call   800aa4 <syscall>
  800c9c:	c9                   	leave
  800c9d:	c3                   	ret

00800c9e <sys_env_get_priority>:
  800c9e:	55                   	push   %ebp
  800c9f:	89 e5                	mov    %esp,%ebp
  800ca1:	83 ec 08             	sub    $0x8,%esp
  800ca4:	6a 00                	push   $0x0
  800ca6:	6a 00                	push   $0x0
  800ca8:	6a 00                	push   $0x0
  800caa:	6a 00                	push   $0x0
  800cac:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800caf:	ba 00 00 00 00       	mov    $0x0,%edx
  800cb4:	b8 0d 00 00 00       	mov    $0xd,%eax
  800cb9:	e8 e6 fd ff ff       	call   800aa4 <syscall>
  800cbe:	c9                   	leave
  800cbf:	c3                   	ret

00800cc0 <sys_env_set_priority>:
  800cc0:	55                   	push   %ebp
  800cc1:	89 e5                	mov    %esp,%ebp
  800cc3:	83 ec 08             	sub    $0x8,%esp
  800cc6:	6a 00                	push   $0x0
  800cc8:	6a 00                	push   $0x0
  800cca:	6a 00                	push   $0x0
  800ccc:	ff 75 0c             	push   0xc(%ebp)
  800ccf:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cd2:	ba 00 00 00 00       	mov    $0x0,%edx
  800cd7:	b8 0e 00 00 00       	mov    $0xe,%eax
  800cdc:	e8 c3 fd ff ff       	call   800aa4 <syscall>
  800ce1:	c9                   	leave
  800ce2:	c3                   	ret

00800ce3 <duppage>:
  800ce3:	55                   	push   %ebp
  800ce4:	89 e5                	mov    %esp,%ebp
  800ce6:	56                   	push   %esi
  800ce7:	53                   	push   %ebx
  800ce8:	89 c1                	mov    %eax,%ecx
  800cea:	89 d6                	mov    %edx,%esi
  800cec:	c1 e6 0c             	shl    $0xc,%esi
  800cef:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800cf6:	89 d0                	mov    %edx,%eax
  800cf8:	f7 d0                	not    %eax
  800cfa:	a8 05                	test   $0x5,%al
  800cfc:	75 5a                	jne    800d58 <duppage+0x75>
  800cfe:	89 d0                	mov    %edx,%eax
  800d00:	83 e0 18             	and    $0x18,%eax
  800d03:	83 f8 01             	cmp    $0x1,%eax
  800d06:	19 c0                	sbb    %eax,%eax
  800d08:	83 e0 e8             	and    $0xffffffe8,%eax
  800d0b:	83 c0 1d             	add    $0x1d,%eax
  800d0e:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800d14:	74 68                	je     800d7e <duppage+0x9b>
  800d16:	80 cc 08             	or     $0x8,%ah
  800d19:	89 c3                	mov    %eax,%ebx
  800d1b:	83 ec 0c             	sub    $0xc,%esp
  800d1e:	53                   	push   %ebx
  800d1f:	56                   	push   %esi
  800d20:	51                   	push   %ecx
  800d21:	56                   	push   %esi
  800d22:	6a 00                	push   $0x0
  800d24:	e8 9f fe ff ff       	call   800bc8 <sys_page_map>
  800d29:	83 c4 20             	add    $0x20,%esp
  800d2c:	85 c0                	test   %eax,%eax
  800d2e:	78 3c                	js     800d6c <duppage+0x89>
  800d30:	83 ec 0c             	sub    $0xc,%esp
  800d33:	53                   	push   %ebx
  800d34:	56                   	push   %esi
  800d35:	6a 00                	push   $0x0
  800d37:	56                   	push   %esi
  800d38:	6a 00                	push   $0x0
  800d3a:	e8 89 fe ff ff       	call   800bc8 <sys_page_map>
  800d3f:	83 c4 20             	add    $0x20,%esp
  800d42:	85 c0                	test   %eax,%eax
  800d44:	79 4d                	jns    800d93 <duppage+0xb0>
  800d46:	50                   	push   %eax
  800d47:	68 9c 17 80 00       	push   $0x80179c
  800d4c:	6a 57                	push   $0x57
  800d4e:	68 68 16 80 00       	push   $0x801668
  800d53:	e8 f8 f3 ff ff       	call   800150 <_panic>
  800d58:	83 ec 04             	sub    $0x4,%esp
  800d5b:	68 40 17 80 00       	push   $0x801740
  800d60:	6a 47                	push   $0x47
  800d62:	68 68 16 80 00       	push   $0x801668
  800d67:	e8 e4 f3 ff ff       	call   800150 <_panic>
  800d6c:	50                   	push   %eax
  800d6d:	68 70 17 80 00       	push   $0x801770
  800d72:	6a 53                	push   $0x53
  800d74:	68 68 16 80 00       	push   $0x801668
  800d79:	e8 d2 f3 ff ff       	call   800150 <_panic>
  800d7e:	83 ec 0c             	sub    $0xc,%esp
  800d81:	50                   	push   %eax
  800d82:	56                   	push   %esi
  800d83:	51                   	push   %ecx
  800d84:	56                   	push   %esi
  800d85:	6a 00                	push   $0x0
  800d87:	e8 3c fe ff ff       	call   800bc8 <sys_page_map>
  800d8c:	83 c4 20             	add    $0x20,%esp
  800d8f:	85 c0                	test   %eax,%eax
  800d91:	78 0c                	js     800d9f <duppage+0xbc>
  800d93:	b8 00 00 00 00       	mov    $0x0,%eax
  800d98:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d9b:	5b                   	pop    %ebx
  800d9c:	5e                   	pop    %esi
  800d9d:	5d                   	pop    %ebp
  800d9e:	c3                   	ret
  800d9f:	50                   	push   %eax
  800da0:	68 c4 17 80 00       	push   $0x8017c4
  800da5:	6a 5b                	push   $0x5b
  800da7:	68 68 16 80 00       	push   $0x801668
  800dac:	e8 9f f3 ff ff       	call   800150 <_panic>

00800db1 <dup_or_share>:
  800db1:	55                   	push   %ebp
  800db2:	89 e5                	mov    %esp,%ebp
  800db4:	57                   	push   %edi
  800db5:	56                   	push   %esi
  800db6:	53                   	push   %ebx
  800db7:	83 ec 0c             	sub    $0xc,%esp
  800dba:	89 c7                	mov    %eax,%edi
  800dbc:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800dc3:	a8 01                	test   $0x1,%al
  800dc5:	74 33                	je     800dfa <dup_or_share+0x49>
  800dc7:	89 d6                	mov    %edx,%esi
  800dc9:	21 c1                	and    %eax,%ecx
  800dcb:	89 cb                	mov    %ecx,%ebx
  800dcd:	83 e3 02             	and    $0x2,%ebx
  800dd0:	89 da                	mov    %ebx,%edx
  800dd2:	83 ca 18             	or     $0x18,%edx
  800dd5:	a8 18                	test   $0x18,%al
  800dd7:	0f 45 da             	cmovne %edx,%ebx
  800dda:	c1 e6 0c             	shl    $0xc,%esi
  800ddd:	83 e0 1a             	and    $0x1a,%eax
  800de0:	83 f8 02             	cmp    $0x2,%eax
  800de3:	74 32                	je     800e17 <dup_or_share+0x66>
  800de5:	83 ec 0c             	sub    $0xc,%esp
  800de8:	53                   	push   %ebx
  800de9:	56                   	push   %esi
  800dea:	57                   	push   %edi
  800deb:	56                   	push   %esi
  800dec:	6a 00                	push   $0x0
  800dee:	e8 d5 fd ff ff       	call   800bc8 <sys_page_map>
  800df3:	83 c4 20             	add    $0x20,%esp
  800df6:	85 c0                	test   %eax,%eax
  800df8:	78 08                	js     800e02 <dup_or_share+0x51>
  800dfa:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800dfd:	5b                   	pop    %ebx
  800dfe:	5e                   	pop    %esi
  800dff:	5f                   	pop    %edi
  800e00:	5d                   	pop    %ebp
  800e01:	c3                   	ret
  800e02:	50                   	push   %eax
  800e03:	68 f0 17 80 00       	push   $0x8017f0
  800e08:	68 84 00 00 00       	push   $0x84
  800e0d:	68 68 16 80 00       	push   $0x801668
  800e12:	e8 39 f3 ff ff       	call   800150 <_panic>
  800e17:	83 ec 04             	sub    $0x4,%esp
  800e1a:	53                   	push   %ebx
  800e1b:	56                   	push   %esi
  800e1c:	57                   	push   %edi
  800e1d:	e8 82 fd ff ff       	call   800ba4 <sys_page_alloc>
  800e22:	83 c4 10             	add    $0x10,%esp
  800e25:	85 c0                	test   %eax,%eax
  800e27:	78 57                	js     800e80 <dup_or_share+0xcf>
  800e29:	83 ec 0c             	sub    $0xc,%esp
  800e2c:	53                   	push   %ebx
  800e2d:	68 00 00 40 00       	push   $0x400000
  800e32:	6a 00                	push   $0x0
  800e34:	56                   	push   %esi
  800e35:	57                   	push   %edi
  800e36:	e8 8d fd ff ff       	call   800bc8 <sys_page_map>
  800e3b:	83 c4 20             	add    $0x20,%esp
  800e3e:	85 c0                	test   %eax,%eax
  800e40:	78 53                	js     800e95 <dup_or_share+0xe4>
  800e42:	83 ec 04             	sub    $0x4,%esp
  800e45:	68 00 10 00 00       	push   $0x1000
  800e4a:	56                   	push   %esi
  800e4b:	68 00 00 40 00       	push   $0x400000
  800e50:	e8 a5 fa ff ff       	call   8008fa <memmove>
  800e55:	83 c4 08             	add    $0x8,%esp
  800e58:	68 00 00 40 00       	push   $0x400000
  800e5d:	6a 00                	push   $0x0
  800e5f:	e8 8a fd ff ff       	call   800bee <sys_page_unmap>
  800e64:	83 c4 10             	add    $0x10,%esp
  800e67:	85 c0                	test   %eax,%eax
  800e69:	79 8f                	jns    800dfa <dup_or_share+0x49>
  800e6b:	50                   	push   %eax
  800e6c:	68 b2 16 80 00       	push   $0x8016b2
  800e71:	68 8d 00 00 00       	push   $0x8d
  800e76:	68 68 16 80 00       	push   $0x801668
  800e7b:	e8 d0 f2 ff ff       	call   800150 <_panic>
  800e80:	50                   	push   %eax
  800e81:	68 10 18 80 00       	push   $0x801810
  800e86:	68 88 00 00 00       	push   $0x88
  800e8b:	68 68 16 80 00       	push   $0x801668
  800e90:	e8 bb f2 ff ff       	call   800150 <_panic>
  800e95:	50                   	push   %eax
  800e96:	68 f0 17 80 00       	push   $0x8017f0
  800e9b:	68 8a 00 00 00       	push   $0x8a
  800ea0:	68 68 16 80 00       	push   $0x801668
  800ea5:	e8 a6 f2 ff ff       	call   800150 <_panic>

00800eaa <pgfault>:
  800eaa:	55                   	push   %ebp
  800eab:	89 e5                	mov    %esp,%ebp
  800ead:	53                   	push   %ebx
  800eae:	83 ec 08             	sub    $0x8,%esp
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	8b 18                	mov    (%eax),%ebx
  800eb6:	89 d8                	mov    %ebx,%eax
  800eb8:	c1 e8 0c             	shr    $0xc,%eax
  800ebb:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800ec2:	6a 07                	push   $0x7
  800ec4:	68 00 f0 7f 00       	push   $0x7ff000
  800ec9:	6a 00                	push   $0x0
  800ecb:	e8 d4 fc ff ff       	call   800ba4 <sys_page_alloc>
  800ed0:	83 c4 10             	add    $0x10,%esp
  800ed3:	85 c0                	test   %eax,%eax
  800ed5:	78 51                	js     800f28 <pgfault+0x7e>
  800ed7:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800edd:	83 ec 04             	sub    $0x4,%esp
  800ee0:	68 00 10 00 00       	push   $0x1000
  800ee5:	53                   	push   %ebx
  800ee6:	68 00 f0 7f 00       	push   $0x7ff000
  800eeb:	e8 0a fa ff ff       	call   8008fa <memmove>
  800ef0:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800ef7:	53                   	push   %ebx
  800ef8:	6a 00                	push   $0x0
  800efa:	68 00 f0 7f 00       	push   $0x7ff000
  800eff:	6a 00                	push   $0x0
  800f01:	e8 c2 fc ff ff       	call   800bc8 <sys_page_map>
  800f06:	83 c4 20             	add    $0x20,%esp
  800f09:	85 c0                	test   %eax,%eax
  800f0b:	78 2d                	js     800f3a <pgfault+0x90>
  800f0d:	83 ec 08             	sub    $0x8,%esp
  800f10:	68 00 f0 7f 00       	push   $0x7ff000
  800f15:	6a 00                	push   $0x0
  800f17:	e8 d2 fc ff ff       	call   800bee <sys_page_unmap>
  800f1c:	83 c4 10             	add    $0x10,%esp
  800f1f:	85 c0                	test   %eax,%eax
  800f21:	78 29                	js     800f4c <pgfault+0xa2>
  800f23:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f26:	c9                   	leave
  800f27:	c3                   	ret
  800f28:	50                   	push   %eax
  800f29:	68 73 16 80 00       	push   $0x801673
  800f2e:	6a 27                	push   $0x27
  800f30:	68 68 16 80 00       	push   $0x801668
  800f35:	e8 16 f2 ff ff       	call   800150 <_panic>
  800f3a:	50                   	push   %eax
  800f3b:	68 8f 16 80 00       	push   $0x80168f
  800f40:	6a 2c                	push   $0x2c
  800f42:	68 68 16 80 00       	push   $0x801668
  800f47:	e8 04 f2 ff ff       	call   800150 <_panic>
  800f4c:	50                   	push   %eax
  800f4d:	68 a9 16 80 00       	push   $0x8016a9
  800f52:	6a 2f                	push   $0x2f
  800f54:	68 68 16 80 00       	push   $0x801668
  800f59:	e8 f2 f1 ff ff       	call   800150 <_panic>

00800f5e <fork_v0>:
  800f5e:	55                   	push   %ebp
  800f5f:	89 e5                	mov    %esp,%ebp
  800f61:	56                   	push   %esi
  800f62:	53                   	push   %ebx
  800f63:	b8 07 00 00 00       	mov    $0x7,%eax
  800f68:	cd 30                	int    $0x30
  800f6a:	89 c6                	mov    %eax,%esi
  800f6c:	85 c0                	test   %eax,%eax
  800f6e:	78 20                	js     800f90 <fork_v0+0x32>
  800f70:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f75:	75 39                	jne    800fb0 <fork_v0+0x52>
  800f77:	e8 dd fb ff ff       	call   800b59 <sys_getenvid>
  800f7c:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f81:	c1 e0 07             	shl    $0x7,%eax
  800f84:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f89:	a3 04 20 80 00       	mov    %eax,0x802004
  800f8e:	eb 54                	jmp    800fe4 <fork_v0+0x86>
  800f90:	50                   	push   %eax
  800f91:	68 c5 16 80 00       	push   $0x8016c5
  800f96:	68 a2 00 00 00       	push   $0xa2
  800f9b:	68 68 16 80 00       	push   $0x801668
  800fa0:	e8 ab f1 ff ff       	call   800150 <_panic>
  800fa5:	83 c3 01             	add    $0x1,%ebx
  800fa8:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800fae:	74 22                	je     800fd2 <fork_v0+0x74>
  800fb0:	89 d8                	mov    %ebx,%eax
  800fb2:	c1 e8 0a             	shr    $0xa,%eax
  800fb5:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800fbc:	f7 d0                	not    %eax
  800fbe:	a8 05                	test   $0x5,%al
  800fc0:	75 e3                	jne    800fa5 <fork_v0+0x47>
  800fc2:	b9 07 00 00 00       	mov    $0x7,%ecx
  800fc7:	89 da                	mov    %ebx,%edx
  800fc9:	89 f0                	mov    %esi,%eax
  800fcb:	e8 e1 fd ff ff       	call   800db1 <dup_or_share>
  800fd0:	eb d3                	jmp    800fa5 <fork_v0+0x47>
  800fd2:	83 ec 08             	sub    $0x8,%esp
  800fd5:	6a 02                	push   $0x2
  800fd7:	56                   	push   %esi
  800fd8:	e8 34 fc ff ff       	call   800c11 <sys_env_set_status>
  800fdd:	83 c4 10             	add    $0x10,%esp
  800fe0:	85 c0                	test   %eax,%eax
  800fe2:	78 09                	js     800fed <fork_v0+0x8f>
  800fe4:	89 f0                	mov    %esi,%eax
  800fe6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800fe9:	5b                   	pop    %ebx
  800fea:	5e                   	pop    %esi
  800feb:	5d                   	pop    %ebp
  800fec:	c3                   	ret
  800fed:	50                   	push   %eax
  800fee:	68 d5 16 80 00       	push   $0x8016d5
  800ff3:	68 b8 00 00 00       	push   $0xb8
  800ff8:	68 68 16 80 00       	push   $0x801668
  800ffd:	e8 4e f1 ff ff       	call   800150 <_panic>

00801002 <fork>:
  801002:	55                   	push   %ebp
  801003:	89 e5                	mov    %esp,%ebp
  801005:	57                   	push   %edi
  801006:	56                   	push   %esi
  801007:	53                   	push   %ebx
  801008:	83 ec 18             	sub    $0x18,%esp
  80100b:	68 aa 0e 80 00       	push   $0x800eaa
  801010:	e8 48 02 00 00       	call   80125d <set_pgfault_handler>
  801015:	e8 3f fb ff ff       	call   800b59 <sys_getenvid>
  80101a:	89 04 24             	mov    %eax,(%esp)
  80101d:	e8 7c fc ff ff       	call   800c9e <sys_env_get_priority>
  801022:	89 c7                	mov    %eax,%edi
  801024:	b8 07 00 00 00       	mov    $0x7,%eax
  801029:	cd 30                	int    $0x30
  80102b:	89 c6                	mov    %eax,%esi
  80102d:	83 c4 10             	add    $0x10,%esp
  801030:	85 c0                	test   %eax,%eax
  801032:	78 35                	js     801069 <fork+0x67>
  801034:	bb 00 00 00 00       	mov    $0x0,%ebx
  801039:	75 56                	jne    801091 <fork+0x8f>
  80103b:	e8 19 fb ff ff       	call   800b59 <sys_getenvid>
  801040:	25 ff 03 00 00       	and    $0x3ff,%eax
  801045:	c1 e0 07             	shl    $0x7,%eax
  801048:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80104d:	a3 04 20 80 00       	mov    %eax,0x802004
  801052:	e8 02 fb ff ff       	call   800b59 <sys_getenvid>
  801057:	83 ec 08             	sub    $0x8,%esp
  80105a:	57                   	push   %edi
  80105b:	50                   	push   %eax
  80105c:	e8 5f fc ff ff       	call   800cc0 <sys_env_set_priority>
  801061:	83 c4 10             	add    $0x10,%esp
  801064:	e9 94 00 00 00       	jmp    8010fd <fork+0xfb>
  801069:	50                   	push   %eax
  80106a:	68 c5 16 80 00       	push   $0x8016c5
  80106f:	68 d5 00 00 00       	push   $0xd5
  801074:	68 68 16 80 00       	push   $0x801668
  801079:	e8 d2 f0 ff ff       	call   800150 <_panic>
  80107e:	83 c3 01             	add    $0x1,%ebx
  801081:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801087:	74 32                	je     8010bb <fork+0xb9>
  801089:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  80108f:	74 ed                	je     80107e <fork+0x7c>
  801091:	89 d8                	mov    %ebx,%eax
  801093:	c1 e8 0a             	shr    $0xa,%eax
  801096:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  80109d:	f7 d0                	not    %eax
  80109f:	a8 05                	test   $0x5,%al
  8010a1:	75 db                	jne    80107e <fork+0x7c>
  8010a3:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  8010aa:	f7 d0                	not    %eax
  8010ac:	a8 05                	test   $0x5,%al
  8010ae:	75 ce                	jne    80107e <fork+0x7c>
  8010b0:	89 da                	mov    %ebx,%edx
  8010b2:	89 f0                	mov    %esi,%eax
  8010b4:	e8 2a fc ff ff       	call   800ce3 <duppage>
  8010b9:	eb c3                	jmp    80107e <fork+0x7c>
  8010bb:	83 ec 04             	sub    $0x4,%esp
  8010be:	6a 07                	push   $0x7
  8010c0:	68 00 f0 bf ee       	push   $0xeebff000
  8010c5:	56                   	push   %esi
  8010c6:	e8 d9 fa ff ff       	call   800ba4 <sys_page_alloc>
  8010cb:	83 c4 10             	add    $0x10,%esp
  8010ce:	85 c0                	test   %eax,%eax
  8010d0:	78 35                	js     801107 <fork+0x105>
  8010d2:	a1 04 20 80 00       	mov    0x802004,%eax
  8010d7:	8b 40 64             	mov    0x64(%eax),%eax
  8010da:	83 ec 08             	sub    $0x8,%esp
  8010dd:	50                   	push   %eax
  8010de:	56                   	push   %esi
  8010df:	e8 50 fb ff ff       	call   800c34 <sys_env_set_pgfault_upcall>
  8010e4:	83 c4 10             	add    $0x10,%esp
  8010e7:	85 c0                	test   %eax,%eax
  8010e9:	78 31                	js     80111c <fork+0x11a>
  8010eb:	83 ec 08             	sub    $0x8,%esp
  8010ee:	6a 02                	push   $0x2
  8010f0:	56                   	push   %esi
  8010f1:	e8 1b fb ff ff       	call   800c11 <sys_env_set_status>
  8010f6:	83 c4 10             	add    $0x10,%esp
  8010f9:	85 c0                	test   %eax,%eax
  8010fb:	78 34                	js     801131 <fork+0x12f>
  8010fd:	89 f0                	mov    %esi,%eax
  8010ff:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801102:	5b                   	pop    %ebx
  801103:	5e                   	pop    %esi
  801104:	5f                   	pop    %edi
  801105:	5d                   	pop    %ebp
  801106:	c3                   	ret
  801107:	50                   	push   %eax
  801108:	68 34 18 80 00       	push   $0x801834
  80110d:	68 f3 00 00 00       	push   $0xf3
  801112:	68 68 16 80 00       	push   $0x801668
  801117:	e8 34 f0 ff ff       	call   800150 <_panic>
  80111c:	50                   	push   %eax
  80111d:	68 60 18 80 00       	push   $0x801860
  801122:	68 f6 00 00 00       	push   $0xf6
  801127:	68 68 16 80 00       	push   $0x801668
  80112c:	e8 1f f0 ff ff       	call   800150 <_panic>
  801131:	50                   	push   %eax
  801132:	68 d5 16 80 00       	push   $0x8016d5
  801137:	68 f9 00 00 00       	push   $0xf9
  80113c:	68 68 16 80 00       	push   $0x801668
  801141:	e8 0a f0 ff ff       	call   800150 <_panic>

00801146 <sfork>:
  801146:	55                   	push   %ebp
  801147:	89 e5                	mov    %esp,%ebp
  801149:	83 ec 0c             	sub    $0xc,%esp
  80114c:	68 ec 16 80 00       	push   $0x8016ec
  801151:	68 02 01 00 00       	push   $0x102
  801156:	68 68 16 80 00       	push   $0x801668
  80115b:	e8 f0 ef ff ff       	call   800150 <_panic>

00801160 <ipc_recv>:
  801160:	55                   	push   %ebp
  801161:	89 e5                	mov    %esp,%ebp
  801163:	56                   	push   %esi
  801164:	53                   	push   %ebx
  801165:	8b 75 08             	mov    0x8(%ebp),%esi
  801168:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80116b:	83 ec 0c             	sub    $0xc,%esp
  80116e:	ff 75 0c             	push   0xc(%ebp)
  801171:	e8 06 fb ff ff       	call   800c7c <sys_ipc_recv>
  801176:	83 c4 10             	add    $0x10,%esp
  801179:	85 f6                	test   %esi,%esi
  80117b:	74 14                	je     801191 <ipc_recv+0x31>
  80117d:	ba 00 00 00 00       	mov    $0x0,%edx
  801182:	85 c0                	test   %eax,%eax
  801184:	75 09                	jne    80118f <ipc_recv+0x2f>
  801186:	8b 15 04 20 80 00    	mov    0x802004,%edx
  80118c:	8b 52 74             	mov    0x74(%edx),%edx
  80118f:	89 16                	mov    %edx,(%esi)
  801191:	85 db                	test   %ebx,%ebx
  801193:	74 25                	je     8011ba <ipc_recv+0x5a>
  801195:	85 c0                	test   %eax,%eax
  801197:	74 0d                	je     8011a6 <ipc_recv+0x46>
  801199:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80119f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8011a2:	5b                   	pop    %ebx
  8011a3:	5e                   	pop    %esi
  8011a4:	5d                   	pop    %ebp
  8011a5:	c3                   	ret
  8011a6:	a1 04 20 80 00       	mov    0x802004,%eax
  8011ab:	8b 40 78             	mov    0x78(%eax),%eax
  8011ae:	89 03                	mov    %eax,(%ebx)
  8011b0:	a1 04 20 80 00       	mov    0x802004,%eax
  8011b5:	8b 40 70             	mov    0x70(%eax),%eax
  8011b8:	eb e5                	jmp    80119f <ipc_recv+0x3f>
  8011ba:	85 c0                	test   %eax,%eax
  8011bc:	75 e1                	jne    80119f <ipc_recv+0x3f>
  8011be:	eb f0                	jmp    8011b0 <ipc_recv+0x50>

008011c0 <ipc_send>:
  8011c0:	55                   	push   %ebp
  8011c1:	89 e5                	mov    %esp,%ebp
  8011c3:	57                   	push   %edi
  8011c4:	56                   	push   %esi
  8011c5:	53                   	push   %ebx
  8011c6:	83 ec 0c             	sub    $0xc,%esp
  8011c9:	8b 75 0c             	mov    0xc(%ebp),%esi
  8011cc:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011cf:	8b 7d 14             	mov    0x14(%ebp),%edi
  8011d2:	85 db                	test   %ebx,%ebx
  8011d4:	b8 00 00 c0 ee       	mov    $0xeec00000,%eax
  8011d9:	0f 44 d8             	cmove  %eax,%ebx
  8011dc:	57                   	push   %edi
  8011dd:	53                   	push   %ebx
  8011de:	56                   	push   %esi
  8011df:	ff 75 08             	push   0x8(%ebp)
  8011e2:	e8 70 fa ff ff       	call   800c57 <sys_ipc_try_send>
  8011e7:	83 c4 10             	add    $0x10,%esp
  8011ea:	eb 13                	jmp    8011ff <ipc_send+0x3f>
  8011ec:	e8 8c f9 ff ff       	call   800b7d <sys_yield>
  8011f1:	57                   	push   %edi
  8011f2:	53                   	push   %ebx
  8011f3:	56                   	push   %esi
  8011f4:	ff 75 08             	push   0x8(%ebp)
  8011f7:	e8 5b fa ff ff       	call   800c57 <sys_ipc_try_send>
  8011fc:	83 c4 10             	add    $0x10,%esp
  8011ff:	83 f8 f9             	cmp    $0xfffffff9,%eax
  801202:	74 e8                	je     8011ec <ipc_send+0x2c>
  801204:	85 c0                	test   %eax,%eax
  801206:	78 08                	js     801210 <ipc_send+0x50>
  801208:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80120b:	5b                   	pop    %ebx
  80120c:	5e                   	pop    %esi
  80120d:	5f                   	pop    %edi
  80120e:	5d                   	pop    %ebp
  80120f:	c3                   	ret
  801210:	50                   	push   %eax
  801211:	68 02 17 80 00       	push   $0x801702
  801216:	6a 3b                	push   $0x3b
  801218:	68 0f 17 80 00       	push   $0x80170f
  80121d:	e8 2e ef ff ff       	call   800150 <_panic>

00801222 <ipc_find_env>:
  801222:	55                   	push   %ebp
  801223:	89 e5                	mov    %esp,%ebp
  801225:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801228:	b8 00 00 00 00       	mov    $0x0,%eax
  80122d:	89 c2                	mov    %eax,%edx
  80122f:	c1 e2 07             	shl    $0x7,%edx
  801232:	81 c2 00 00 c0 ee    	add    $0xeec00000,%edx
  801238:	8b 52 50             	mov    0x50(%edx),%edx
  80123b:	39 ca                	cmp    %ecx,%edx
  80123d:	74 11                	je     801250 <ipc_find_env+0x2e>
  80123f:	83 c0 01             	add    $0x1,%eax
  801242:	3d 00 04 00 00       	cmp    $0x400,%eax
  801247:	75 e4                	jne    80122d <ipc_find_env+0xb>
  801249:	b8 00 00 00 00       	mov    $0x0,%eax
  80124e:	eb 0b                	jmp    80125b <ipc_find_env+0x39>
  801250:	c1 e0 07             	shl    $0x7,%eax
  801253:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801258:	8b 40 48             	mov    0x48(%eax),%eax
  80125b:	5d                   	pop    %ebp
  80125c:	c3                   	ret

0080125d <set_pgfault_handler>:
  80125d:	55                   	push   %ebp
  80125e:	89 e5                	mov    %esp,%ebp
  801260:	83 ec 08             	sub    $0x8,%esp
  801263:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  80126a:	74 0a                	je     801276 <set_pgfault_handler+0x19>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	a3 08 20 80 00       	mov    %eax,0x802008
  801274:	c9                   	leave
  801275:	c3                   	ret
  801276:	83 ec 04             	sub    $0x4,%esp
  801279:	6a 07                	push   $0x7
  80127b:	68 00 f0 bf ee       	push   $0xeebff000
  801280:	6a 00                	push   $0x0
  801282:	e8 1d f9 ff ff       	call   800ba4 <sys_page_alloc>
  801287:	83 c4 10             	add    $0x10,%esp
  80128a:	85 c0                	test   %eax,%eax
  80128c:	78 e6                	js     801274 <set_pgfault_handler+0x17>
  80128e:	83 ec 08             	sub    $0x8,%esp
  801291:	68 a6 12 80 00       	push   $0x8012a6
  801296:	6a 00                	push   $0x0
  801298:	e8 97 f9 ff ff       	call   800c34 <sys_env_set_pgfault_upcall>
  80129d:	83 c4 10             	add    $0x10,%esp
  8012a0:	85 c0                	test   %eax,%eax
  8012a2:	79 c8                	jns    80126c <set_pgfault_handler+0xf>
  8012a4:	eb ce                	jmp    801274 <set_pgfault_handler+0x17>

008012a6 <_pgfault_upcall>:
  8012a6:	54                   	push   %esp
  8012a7:	a1 08 20 80 00       	mov    0x802008,%eax
  8012ac:	ff d0                	call   *%eax
  8012ae:	83 c4 04             	add    $0x4,%esp
  8012b1:	8b 44 24 28          	mov    0x28(%esp),%eax
  8012b5:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8012b9:	83 eb 04             	sub    $0x4,%ebx
  8012bc:	89 03                	mov    %eax,(%ebx)
  8012be:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  8012c2:	58                   	pop    %eax
  8012c3:	58                   	pop    %eax
  8012c4:	61                   	popa
  8012c5:	83 c4 04             	add    $0x4,%esp
  8012c8:	9d                   	popf
  8012c9:	5c                   	pop    %esp
  8012ca:	c3                   	ret
  8012cb:	66 90                	xchg   %ax,%ax
  8012cd:	66 90                	xchg   %ax,%ax
  8012cf:	90                   	nop

008012d0 <__udivdi3>:
  8012d0:	f3 0f 1e fb          	endbr32
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
  8012d7:	57                   	push   %edi
  8012d8:	56                   	push   %esi
  8012d9:	53                   	push   %ebx
  8012da:	83 ec 1c             	sub    $0x1c,%esp
  8012dd:	8b 7d 08             	mov    0x8(%ebp),%edi
  8012e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012e3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8012e6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8012e9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8012ec:	85 c0                	test   %eax,%eax
  8012ee:	75 20                	jne    801310 <__udivdi3+0x40>
  8012f0:	39 de                	cmp    %ebx,%esi
  8012f2:	73 54                	jae    801348 <__udivdi3+0x78>
  8012f4:	89 f8                	mov    %edi,%eax
  8012f6:	31 ff                	xor    %edi,%edi
  8012f8:	89 f2                	mov    %esi,%edx
  8012fa:	f7 f3                	div    %ebx
  8012fc:	89 fa                	mov    %edi,%edx
  8012fe:	83 c4 1c             	add    $0x1c,%esp
  801301:	5b                   	pop    %ebx
  801302:	5e                   	pop    %esi
  801303:	5f                   	pop    %edi
  801304:	5d                   	pop    %ebp
  801305:	c3                   	ret
  801306:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80130d:	00 
  80130e:	66 90                	xchg   %ax,%ax
  801310:	39 c6                	cmp    %eax,%esi
  801312:	73 14                	jae    801328 <__udivdi3+0x58>
  801314:	31 ff                	xor    %edi,%edi
  801316:	31 c0                	xor    %eax,%eax
  801318:	89 fa                	mov    %edi,%edx
  80131a:	83 c4 1c             	add    $0x1c,%esp
  80131d:	5b                   	pop    %ebx
  80131e:	5e                   	pop    %esi
  80131f:	5f                   	pop    %edi
  801320:	5d                   	pop    %ebp
  801321:	c3                   	ret
  801322:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801328:	0f bd f8             	bsr    %eax,%edi
  80132b:	83 f7 1f             	xor    $0x1f,%edi
  80132e:	75 48                	jne    801378 <__udivdi3+0xa8>
  801330:	39 f0                	cmp    %esi,%eax
  801332:	72 07                	jb     80133b <__udivdi3+0x6b>
  801334:	31 c0                	xor    %eax,%eax
  801336:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801339:	72 dd                	jb     801318 <__udivdi3+0x48>
  80133b:	b8 01 00 00 00       	mov    $0x1,%eax
  801340:	eb d6                	jmp    801318 <__udivdi3+0x48>
  801342:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801348:	89 d9                	mov    %ebx,%ecx
  80134a:	85 db                	test   %ebx,%ebx
  80134c:	75 0b                	jne    801359 <__udivdi3+0x89>
  80134e:	b8 01 00 00 00       	mov    $0x1,%eax
  801353:	31 d2                	xor    %edx,%edx
  801355:	f7 f3                	div    %ebx
  801357:	89 c1                	mov    %eax,%ecx
  801359:	31 d2                	xor    %edx,%edx
  80135b:	89 f0                	mov    %esi,%eax
  80135d:	f7 f1                	div    %ecx
  80135f:	89 c6                	mov    %eax,%esi
  801361:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801364:	89 f7                	mov    %esi,%edi
  801366:	f7 f1                	div    %ecx
  801368:	89 fa                	mov    %edi,%edx
  80136a:	83 c4 1c             	add    $0x1c,%esp
  80136d:	5b                   	pop    %ebx
  80136e:	5e                   	pop    %esi
  80136f:	5f                   	pop    %edi
  801370:	5d                   	pop    %ebp
  801371:	c3                   	ret
  801372:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801378:	89 f9                	mov    %edi,%ecx
  80137a:	ba 20 00 00 00       	mov    $0x20,%edx
  80137f:	29 fa                	sub    %edi,%edx
  801381:	d3 e0                	shl    %cl,%eax
  801383:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801386:	89 d1                	mov    %edx,%ecx
  801388:	89 d8                	mov    %ebx,%eax
  80138a:	d3 e8                	shr    %cl,%eax
  80138c:	89 c1                	mov    %eax,%ecx
  80138e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801391:	09 c1                	or     %eax,%ecx
  801393:	89 f0                	mov    %esi,%eax
  801395:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801398:	89 f9                	mov    %edi,%ecx
  80139a:	d3 e3                	shl    %cl,%ebx
  80139c:	89 d1                	mov    %edx,%ecx
  80139e:	d3 e8                	shr    %cl,%eax
  8013a0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  8013a3:	89 f9                	mov    %edi,%ecx
  8013a5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8013a8:	d3 e6                	shl    %cl,%esi
  8013aa:	89 d1                	mov    %edx,%ecx
  8013ac:	d3 eb                	shr    %cl,%ebx
  8013ae:	09 f3                	or     %esi,%ebx
  8013b0:	89 c6                	mov    %eax,%esi
  8013b2:	89 f2                	mov    %esi,%edx
  8013b4:	89 d8                	mov    %ebx,%eax
  8013b6:	f7 75 e0             	divl   -0x20(%ebp)
  8013b9:	89 d6                	mov    %edx,%esi
  8013bb:	89 c3                	mov    %eax,%ebx
  8013bd:	f7 65 dc             	mull   -0x24(%ebp)
  8013c0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8013c3:	39 d6                	cmp    %edx,%esi
  8013c5:	72 21                	jb     8013e8 <__udivdi3+0x118>
  8013c7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8013ca:	89 f9                	mov    %edi,%ecx
  8013cc:	d3 e2                	shl    %cl,%edx
  8013ce:	39 c2                	cmp    %eax,%edx
  8013d0:	73 07                	jae    8013d9 <__udivdi3+0x109>
  8013d2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8013d5:	39 d6                	cmp    %edx,%esi
  8013d7:	74 0f                	je     8013e8 <__udivdi3+0x118>
  8013d9:	89 d8                	mov    %ebx,%eax
  8013db:	31 ff                	xor    %edi,%edi
  8013dd:	e9 36 ff ff ff       	jmp    801318 <__udivdi3+0x48>
  8013e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8013e8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8013eb:	31 ff                	xor    %edi,%edi
  8013ed:	e9 26 ff ff ff       	jmp    801318 <__udivdi3+0x48>
  8013f2:	66 90                	xchg   %ax,%ax
  8013f4:	66 90                	xchg   %ax,%ax
  8013f6:	66 90                	xchg   %ax,%ax
  8013f8:	66 90                	xchg   %ax,%ax
  8013fa:	66 90                	xchg   %ax,%ax
  8013fc:	66 90                	xchg   %ax,%ax
  8013fe:	66 90                	xchg   %ax,%ax

00801400 <__umoddi3>:
  801400:	f3 0f 1e fb          	endbr32
  801404:	55                   	push   %ebp
  801405:	89 e5                	mov    %esp,%ebp
  801407:	57                   	push   %edi
  801408:	56                   	push   %esi
  801409:	53                   	push   %ebx
  80140a:	83 ec 2c             	sub    $0x2c,%esp
  80140d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  801410:	8b 45 14             	mov    0x14(%ebp),%eax
  801413:	8b 75 08             	mov    0x8(%ebp),%esi
  801416:	8b 7d 10             	mov    0x10(%ebp),%edi
  801419:	89 da                	mov    %ebx,%edx
  80141b:	85 c0                	test   %eax,%eax
  80141d:	75 19                	jne    801438 <__umoddi3+0x38>
  80141f:	39 fb                	cmp    %edi,%ebx
  801421:	73 5d                	jae    801480 <__umoddi3+0x80>
  801423:	89 f0                	mov    %esi,%eax
  801425:	f7 f7                	div    %edi
  801427:	89 d0                	mov    %edx,%eax
  801429:	31 d2                	xor    %edx,%edx
  80142b:	83 c4 2c             	add    $0x2c,%esp
  80142e:	5b                   	pop    %ebx
  80142f:	5e                   	pop    %esi
  801430:	5f                   	pop    %edi
  801431:	5d                   	pop    %ebp
  801432:	c3                   	ret
  801433:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801438:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80143b:	39 c3                	cmp    %eax,%ebx
  80143d:	73 11                	jae    801450 <__umoddi3+0x50>
  80143f:	89 f0                	mov    %esi,%eax
  801441:	83 c4 2c             	add    $0x2c,%esp
  801444:	5b                   	pop    %ebx
  801445:	5e                   	pop    %esi
  801446:	5f                   	pop    %edi
  801447:	5d                   	pop    %ebp
  801448:	c3                   	ret
  801449:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801450:	0f bd c8             	bsr    %eax,%ecx
  801453:	83 f1 1f             	xor    $0x1f,%ecx
  801456:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801459:	75 45                	jne    8014a0 <__umoddi3+0xa0>
  80145b:	39 d8                	cmp    %ebx,%eax
  80145d:	0f 82 d5 00 00 00    	jb     801538 <__umoddi3+0x138>
  801463:	39 fe                	cmp    %edi,%esi
  801465:	0f 83 cd 00 00 00    	jae    801538 <__umoddi3+0x138>
  80146b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80146e:	83 c4 2c             	add    $0x2c,%esp
  801471:	5b                   	pop    %ebx
  801472:	5e                   	pop    %esi
  801473:	5f                   	pop    %edi
  801474:	5d                   	pop    %ebp
  801475:	c3                   	ret
  801476:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80147d:	00 
  80147e:	66 90                	xchg   %ax,%ax
  801480:	89 f9                	mov    %edi,%ecx
  801482:	85 ff                	test   %edi,%edi
  801484:	75 0b                	jne    801491 <__umoddi3+0x91>
  801486:	b8 01 00 00 00       	mov    $0x1,%eax
  80148b:	31 d2                	xor    %edx,%edx
  80148d:	f7 f7                	div    %edi
  80148f:	89 c1                	mov    %eax,%ecx
  801491:	89 d8                	mov    %ebx,%eax
  801493:	31 d2                	xor    %edx,%edx
  801495:	f7 f1                	div    %ecx
  801497:	89 f0                	mov    %esi,%eax
  801499:	f7 f1                	div    %ecx
  80149b:	eb 8a                	jmp    801427 <__umoddi3+0x27>
  80149d:	8d 76 00             	lea    0x0(%esi),%esi
  8014a0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8014a3:	ba 20 00 00 00       	mov    $0x20,%edx
  8014a8:	29 ca                	sub    %ecx,%edx
  8014aa:	d3 e0                	shl    %cl,%eax
  8014ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8014af:	89 d1                	mov    %edx,%ecx
  8014b1:	89 f8                	mov    %edi,%eax
  8014b3:	d3 e8                	shr    %cl,%eax
  8014b5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8014b8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014bc:	89 c2                	mov    %eax,%edx
  8014be:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8014c1:	d3 e7                	shl    %cl,%edi
  8014c3:	09 c2                	or     %eax,%edx
  8014c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014c8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  8014cb:	89 f7                	mov    %esi,%edi
  8014cd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8014d0:	89 da                	mov    %ebx,%edx
  8014d2:	89 c1                	mov    %eax,%ecx
  8014d4:	d3 ea                	shr    %cl,%edx
  8014d6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014da:	d3 e3                	shl    %cl,%ebx
  8014dc:	89 c1                	mov    %eax,%ecx
  8014de:	d3 ef                	shr    %cl,%edi
  8014e0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014e4:	89 f8                	mov    %edi,%eax
  8014e6:	d3 e6                	shl    %cl,%esi
  8014e8:	09 d8                	or     %ebx,%eax
  8014ea:	f7 75 dc             	divl   -0x24(%ebp)
  8014ed:	89 d3                	mov    %edx,%ebx
  8014ef:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8014f2:	89 f7                	mov    %esi,%edi
  8014f4:	f7 65 d8             	mull   -0x28(%ebp)
  8014f7:	89 c6                	mov    %eax,%esi
  8014f9:	89 d1                	mov    %edx,%ecx
  8014fb:	39 d3                	cmp    %edx,%ebx
  8014fd:	72 06                	jb     801505 <__umoddi3+0x105>
  8014ff:	75 0e                	jne    80150f <__umoddi3+0x10f>
  801501:	39 c7                	cmp    %eax,%edi
  801503:	73 0a                	jae    80150f <__umoddi3+0x10f>
  801505:	2b 45 d8             	sub    -0x28(%ebp),%eax
  801508:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  80150b:	89 d1                	mov    %edx,%ecx
  80150d:	89 c6                	mov    %eax,%esi
  80150f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801512:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801515:	29 f0                	sub    %esi,%eax
  801517:	19 cb                	sbb    %ecx,%ebx
  801519:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80151d:	89 da                	mov    %ebx,%edx
  80151f:	d3 e2                	shl    %cl,%edx
  801521:	89 f9                	mov    %edi,%ecx
  801523:	d3 e8                	shr    %cl,%eax
  801525:	d3 eb                	shr    %cl,%ebx
  801527:	09 d0                	or     %edx,%eax
  801529:	89 da                	mov    %ebx,%edx
  80152b:	83 c4 2c             	add    $0x2c,%esp
  80152e:	5b                   	pop    %ebx
  80152f:	5e                   	pop    %esi
  801530:	5f                   	pop    %edi
  801531:	5d                   	pop    %ebp
  801532:	c3                   	ret
  801533:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801538:	89 da                	mov    %ebx,%edx
  80153a:	29 fe                	sub    %edi,%esi
  80153c:	19 c2                	sbb    %eax,%edx
  80153e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801541:	e9 25 ff ff ff       	jmp    80146b <__umoddi3+0x6b>
