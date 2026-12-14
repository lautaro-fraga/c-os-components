
obj/user/forktree:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 b2 00 00 00       	call   8000e3 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <forktree>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 04             	sub    $0x4,%esp
  80003a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80003d:	e8 c0 0a 00 00       	call   800b02 <sys_getenvid>
  800042:	83 ec 04             	sub    $0x4,%esp
  800045:	53                   	push   %ebx
  800046:	50                   	push   %eax
  800047:	68 40 14 80 00       	push   $0x801440
  80004c:	e8 83 01 00 00       	call   8001d4 <cprintf>
  800051:	83 c4 08             	add    $0x8,%esp
  800054:	6a 30                	push   $0x30
  800056:	53                   	push   %ebx
  800057:	e8 13 00 00 00       	call   80006f <forkchild>
  80005c:	83 c4 08             	add    $0x8,%esp
  80005f:	6a 31                	push   $0x31
  800061:	53                   	push   %ebx
  800062:	e8 08 00 00 00       	call   80006f <forkchild>
  800067:	83 c4 10             	add    $0x10,%esp
  80006a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80006d:	c9                   	leave
  80006e:	c3                   	ret

0080006f <forkchild>:
  80006f:	55                   	push   %ebp
  800070:	89 e5                	mov    %esp,%ebp
  800072:	56                   	push   %esi
  800073:	53                   	push   %ebx
  800074:	83 ec 1c             	sub    $0x1c,%esp
  800077:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80007a:	8b 75 0c             	mov    0xc(%ebp),%esi
  80007d:	53                   	push   %ebx
  80007e:	e8 5b 06 00 00       	call   8006de <strlen>
  800083:	83 c4 10             	add    $0x10,%esp
  800086:	83 f8 02             	cmp    $0x2,%eax
  800089:	7e 07                	jle    800092 <forkchild+0x23>
  80008b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80008e:	5b                   	pop    %ebx
  80008f:	5e                   	pop    %esi
  800090:	5d                   	pop    %ebp
  800091:	c3                   	ret
  800092:	83 ec 0c             	sub    $0xc,%esp
  800095:	89 f0                	mov    %esi,%eax
  800097:	0f be f0             	movsbl %al,%esi
  80009a:	56                   	push   %esi
  80009b:	53                   	push   %ebx
  80009c:	68 51 14 80 00       	push   $0x801451
  8000a1:	6a 04                	push   $0x4
  8000a3:	8d 45 f4             	lea    -0xc(%ebp),%eax
  8000a6:	50                   	push   %eax
  8000a7:	e8 18 06 00 00       	call   8006c4 <snprintf>
  8000ac:	83 c4 20             	add    $0x20,%esp
  8000af:	e8 f7 0e 00 00       	call   800fab <fork>
  8000b4:	85 c0                	test   %eax,%eax
  8000b6:	75 d3                	jne    80008b <forkchild+0x1c>
  8000b8:	83 ec 0c             	sub    $0xc,%esp
  8000bb:	8d 45 f4             	lea    -0xc(%ebp),%eax
  8000be:	50                   	push   %eax
  8000bf:	e8 6f ff ff ff       	call   800033 <forktree>
  8000c4:	e8 64 00 00 00       	call   80012d <exit>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	eb bd                	jmp    80008b <forkchild+0x1c>

008000ce <umain>:
  8000ce:	55                   	push   %ebp
  8000cf:	89 e5                	mov    %esp,%ebp
  8000d1:	83 ec 14             	sub    $0x14,%esp
  8000d4:	68 50 14 80 00       	push   $0x801450
  8000d9:	e8 55 ff ff ff       	call   800033 <forktree>
  8000de:	83 c4 10             	add    $0x10,%esp
  8000e1:	c9                   	leave
  8000e2:	c3                   	ret

008000e3 <libmain>:
  8000e3:	55                   	push   %ebp
  8000e4:	89 e5                	mov    %esp,%ebp
  8000e6:	56                   	push   %esi
  8000e7:	53                   	push   %ebx
  8000e8:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000eb:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000ee:	e8 0f 0a 00 00       	call   800b02 <sys_getenvid>
  8000f3:	85 c0                	test   %eax,%eax
  8000f5:	78 12                	js     800109 <libmain+0x26>
  8000f7:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000fc:	c1 e0 07             	shl    $0x7,%eax
  8000ff:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800104:	a3 04 20 80 00       	mov    %eax,0x802004
  800109:	85 db                	test   %ebx,%ebx
  80010b:	7e 07                	jle    800114 <libmain+0x31>
  80010d:	8b 06                	mov    (%esi),%eax
  80010f:	a3 00 20 80 00       	mov    %eax,0x802000
  800114:	83 ec 08             	sub    $0x8,%esp
  800117:	56                   	push   %esi
  800118:	53                   	push   %ebx
  800119:	e8 b0 ff ff ff       	call   8000ce <umain>
  80011e:	e8 0a 00 00 00       	call   80012d <exit>
  800123:	83 c4 10             	add    $0x10,%esp
  800126:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800129:	5b                   	pop    %ebx
  80012a:	5e                   	pop    %esi
  80012b:	5d                   	pop    %ebp
  80012c:	c3                   	ret

0080012d <exit>:
  80012d:	55                   	push   %ebp
  80012e:	89 e5                	mov    %esp,%ebp
  800130:	83 ec 14             	sub    $0x14,%esp
  800133:	6a 00                	push   $0x0
  800135:	e8 a6 09 00 00       	call   800ae0 <sys_env_destroy>
  80013a:	83 c4 10             	add    $0x10,%esp
  80013d:	c9                   	leave
  80013e:	c3                   	ret

0080013f <putch>:
  80013f:	55                   	push   %ebp
  800140:	89 e5                	mov    %esp,%ebp
  800142:	53                   	push   %ebx
  800143:	83 ec 04             	sub    $0x4,%esp
  800146:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800149:	8b 13                	mov    (%ebx),%edx
  80014b:	8d 42 01             	lea    0x1(%edx),%eax
  80014e:	89 03                	mov    %eax,(%ebx)
  800150:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800153:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800157:	3d ff 00 00 00       	cmp    $0xff,%eax
  80015c:	74 09                	je     800167 <putch+0x28>
  80015e:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800162:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800165:	c9                   	leave
  800166:	c3                   	ret
  800167:	83 ec 08             	sub    $0x8,%esp
  80016a:	68 ff 00 00 00       	push   $0xff
  80016f:	8d 43 08             	lea    0x8(%ebx),%eax
  800172:	50                   	push   %eax
  800173:	e8 1e 09 00 00       	call   800a96 <sys_cputs>
  800178:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80017e:	83 c4 10             	add    $0x10,%esp
  800181:	eb db                	jmp    80015e <putch+0x1f>

00800183 <vcprintf>:
  800183:	55                   	push   %ebp
  800184:	89 e5                	mov    %esp,%ebp
  800186:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80018c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800193:	00 00 00 
  800196:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80019d:	00 00 00 
  8001a0:	ff 75 0c             	push   0xc(%ebp)
  8001a3:	ff 75 08             	push   0x8(%ebp)
  8001a6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001ac:	50                   	push   %eax
  8001ad:	68 3f 01 80 00       	push   $0x80013f
  8001b2:	e8 74 01 00 00       	call   80032b <vprintfmt>
  8001b7:	83 c4 08             	add    $0x8,%esp
  8001ba:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001c0:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001c6:	50                   	push   %eax
  8001c7:	e8 ca 08 00 00       	call   800a96 <sys_cputs>
  8001cc:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001d2:	c9                   	leave
  8001d3:	c3                   	ret

008001d4 <cprintf>:
  8001d4:	55                   	push   %ebp
  8001d5:	89 e5                	mov    %esp,%ebp
  8001d7:	83 ec 10             	sub    $0x10,%esp
  8001da:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001dd:	50                   	push   %eax
  8001de:	ff 75 08             	push   0x8(%ebp)
  8001e1:	e8 9d ff ff ff       	call   800183 <vcprintf>
  8001e6:	c9                   	leave
  8001e7:	c3                   	ret

008001e8 <printnum>:
  8001e8:	55                   	push   %ebp
  8001e9:	89 e5                	mov    %esp,%ebp
  8001eb:	57                   	push   %edi
  8001ec:	56                   	push   %esi
  8001ed:	53                   	push   %ebx
  8001ee:	83 ec 1c             	sub    $0x1c,%esp
  8001f1:	89 c7                	mov    %eax,%edi
  8001f3:	89 d6                	mov    %edx,%esi
  8001f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8001f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001fb:	89 d1                	mov    %edx,%ecx
  8001fd:	89 c2                	mov    %eax,%edx
  8001ff:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800202:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800205:	8b 45 10             	mov    0x10(%ebp),%eax
  800208:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80020b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80020e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800215:	39 c2                	cmp    %eax,%edx
  800217:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  80021a:	72 3e                	jb     80025a <printnum+0x72>
  80021c:	83 ec 0c             	sub    $0xc,%esp
  80021f:	ff 75 18             	push   0x18(%ebp)
  800222:	83 eb 01             	sub    $0x1,%ebx
  800225:	53                   	push   %ebx
  800226:	50                   	push   %eax
  800227:	83 ec 08             	sub    $0x8,%esp
  80022a:	ff 75 e4             	push   -0x1c(%ebp)
  80022d:	ff 75 e0             	push   -0x20(%ebp)
  800230:	ff 75 dc             	push   -0x24(%ebp)
  800233:	ff 75 d8             	push   -0x28(%ebp)
  800236:	e8 85 0f 00 00       	call   8011c0 <__udivdi3>
  80023b:	83 c4 18             	add    $0x18,%esp
  80023e:	52                   	push   %edx
  80023f:	50                   	push   %eax
  800240:	89 f2                	mov    %esi,%edx
  800242:	89 f8                	mov    %edi,%eax
  800244:	e8 9f ff ff ff       	call   8001e8 <printnum>
  800249:	83 c4 20             	add    $0x20,%esp
  80024c:	eb 13                	jmp    800261 <printnum+0x79>
  80024e:	83 ec 08             	sub    $0x8,%esp
  800251:	56                   	push   %esi
  800252:	ff 75 18             	push   0x18(%ebp)
  800255:	ff d7                	call   *%edi
  800257:	83 c4 10             	add    $0x10,%esp
  80025a:	83 eb 01             	sub    $0x1,%ebx
  80025d:	85 db                	test   %ebx,%ebx
  80025f:	7f ed                	jg     80024e <printnum+0x66>
  800261:	83 ec 08             	sub    $0x8,%esp
  800264:	56                   	push   %esi
  800265:	83 ec 04             	sub    $0x4,%esp
  800268:	ff 75 e4             	push   -0x1c(%ebp)
  80026b:	ff 75 e0             	push   -0x20(%ebp)
  80026e:	ff 75 dc             	push   -0x24(%ebp)
  800271:	ff 75 d8             	push   -0x28(%ebp)
  800274:	e8 77 10 00 00       	call   8012f0 <__umoddi3>
  800279:	83 c4 14             	add    $0x14,%esp
  80027c:	0f be 80 60 14 80 00 	movsbl 0x801460(%eax),%eax
  800283:	50                   	push   %eax
  800284:	ff d7                	call   *%edi
  800286:	83 c4 10             	add    $0x10,%esp
  800289:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80028c:	5b                   	pop    %ebx
  80028d:	5e                   	pop    %esi
  80028e:	5f                   	pop    %edi
  80028f:	5d                   	pop    %ebp
  800290:	c3                   	ret

00800291 <getuint>:
  800291:	83 fa 01             	cmp    $0x1,%edx
  800294:	7f 13                	jg     8002a9 <getuint+0x18>
  800296:	85 d2                	test   %edx,%edx
  800298:	74 1c                	je     8002b6 <getuint+0x25>
  80029a:	8b 10                	mov    (%eax),%edx
  80029c:	8d 4a 04             	lea    0x4(%edx),%ecx
  80029f:	89 08                	mov    %ecx,(%eax)
  8002a1:	8b 02                	mov    (%edx),%eax
  8002a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8002a8:	c3                   	ret
  8002a9:	8b 10                	mov    (%eax),%edx
  8002ab:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002ae:	89 08                	mov    %ecx,(%eax)
  8002b0:	8b 02                	mov    (%edx),%eax
  8002b2:	8b 52 04             	mov    0x4(%edx),%edx
  8002b5:	c3                   	ret
  8002b6:	8b 10                	mov    (%eax),%edx
  8002b8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002bb:	89 08                	mov    %ecx,(%eax)
  8002bd:	8b 02                	mov    (%edx),%eax
  8002bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c4:	c3                   	ret

008002c5 <getint>:
  8002c5:	83 fa 01             	cmp    $0x1,%edx
  8002c8:	7f 0f                	jg     8002d9 <getint+0x14>
  8002ca:	85 d2                	test   %edx,%edx
  8002cc:	74 18                	je     8002e6 <getint+0x21>
  8002ce:	8b 10                	mov    (%eax),%edx
  8002d0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002d3:	89 08                	mov    %ecx,(%eax)
  8002d5:	8b 02                	mov    (%edx),%eax
  8002d7:	99                   	cltd
  8002d8:	c3                   	ret
  8002d9:	8b 10                	mov    (%eax),%edx
  8002db:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002de:	89 08                	mov    %ecx,(%eax)
  8002e0:	8b 02                	mov    (%edx),%eax
  8002e2:	8b 52 04             	mov    0x4(%edx),%edx
  8002e5:	c3                   	ret
  8002e6:	8b 10                	mov    (%eax),%edx
  8002e8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002eb:	89 08                	mov    %ecx,(%eax)
  8002ed:	8b 02                	mov    (%edx),%eax
  8002ef:	99                   	cltd
  8002f0:	c3                   	ret

008002f1 <sprintputch>:
  8002f1:	55                   	push   %ebp
  8002f2:	89 e5                	mov    %esp,%ebp
  8002f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f7:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002fb:	8b 10                	mov    (%eax),%edx
  8002fd:	3b 50 04             	cmp    0x4(%eax),%edx
  800300:	73 0a                	jae    80030c <sprintputch+0x1b>
  800302:	8d 4a 01             	lea    0x1(%edx),%ecx
  800305:	89 08                	mov    %ecx,(%eax)
  800307:	8b 45 08             	mov    0x8(%ebp),%eax
  80030a:	88 02                	mov    %al,(%edx)
  80030c:	5d                   	pop    %ebp
  80030d:	c3                   	ret

0080030e <printfmt>:
  80030e:	55                   	push   %ebp
  80030f:	89 e5                	mov    %esp,%ebp
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	8d 45 14             	lea    0x14(%ebp),%eax
  800317:	50                   	push   %eax
  800318:	ff 75 10             	push   0x10(%ebp)
  80031b:	ff 75 0c             	push   0xc(%ebp)
  80031e:	ff 75 08             	push   0x8(%ebp)
  800321:	e8 05 00 00 00       	call   80032b <vprintfmt>
  800326:	83 c4 10             	add    $0x10,%esp
  800329:	c9                   	leave
  80032a:	c3                   	ret

0080032b <vprintfmt>:
  80032b:	55                   	push   %ebp
  80032c:	89 e5                	mov    %esp,%ebp
  80032e:	57                   	push   %edi
  80032f:	56                   	push   %esi
  800330:	53                   	push   %ebx
  800331:	83 ec 2c             	sub    $0x2c,%esp
  800334:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800337:	8b 75 0c             	mov    0xc(%ebp),%esi
  80033a:	8b 7d 10             	mov    0x10(%ebp),%edi
  80033d:	eb 0a                	jmp    800349 <vprintfmt+0x1e>
  80033f:	83 ec 08             	sub    $0x8,%esp
  800342:	56                   	push   %esi
  800343:	50                   	push   %eax
  800344:	ff d3                	call   *%ebx
  800346:	83 c4 10             	add    $0x10,%esp
  800349:	83 c7 01             	add    $0x1,%edi
  80034c:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800350:	83 f8 25             	cmp    $0x25,%eax
  800353:	74 0c                	je     800361 <vprintfmt+0x36>
  800355:	85 c0                	test   %eax,%eax
  800357:	75 e6                	jne    80033f <vprintfmt+0x14>
  800359:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80035c:	5b                   	pop    %ebx
  80035d:	5e                   	pop    %esi
  80035e:	5f                   	pop    %edi
  80035f:	5d                   	pop    %ebp
  800360:	c3                   	ret
  800361:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800365:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80036c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800373:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80037a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80037f:	8d 47 01             	lea    0x1(%edi),%eax
  800382:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800385:	0f b6 17             	movzbl (%edi),%edx
  800388:	8d 42 dd             	lea    -0x23(%edx),%eax
  80038b:	3c 55                	cmp    $0x55,%al
  80038d:	0f 87 c3 02 00 00    	ja     800656 <vprintfmt+0x32b>
  800393:	0f b6 c0             	movzbl %al,%eax
  800396:	ff 24 85 e0 15 80 00 	jmp    *0x8015e0(,%eax,4)
  80039d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a0:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003a4:	eb d9                	jmp    80037f <vprintfmt+0x54>
  8003a6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a9:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003ad:	eb d0                	jmp    80037f <vprintfmt+0x54>
  8003af:	0f b6 d2             	movzbl %dl,%edx
  8003b2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8003ba:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003bd:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003c0:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003c4:	0f be 17             	movsbl (%edi),%edx
  8003c7:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003ca:	83 f9 09             	cmp    $0x9,%ecx
  8003cd:	77 52                	ja     800421 <vprintfmt+0xf6>
  8003cf:	83 c7 01             	add    $0x1,%edi
  8003d2:	eb e9                	jmp    8003bd <vprintfmt+0x92>
  8003d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8003d7:	8d 50 04             	lea    0x4(%eax),%edx
  8003da:	89 55 14             	mov    %edx,0x14(%ebp)
  8003dd:	8b 00                	mov    (%eax),%eax
  8003df:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003e2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003e5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003e9:	79 94                	jns    80037f <vprintfmt+0x54>
  8003eb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003ee:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003f1:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003f8:	eb 85                	jmp    80037f <vprintfmt+0x54>
  8003fa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003fd:	85 d2                	test   %edx,%edx
  8003ff:	b8 00 00 00 00       	mov    $0x0,%eax
  800404:	0f 49 c2             	cmovns %edx,%eax
  800407:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80040a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80040d:	e9 6d ff ff ff       	jmp    80037f <vprintfmt+0x54>
  800412:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800415:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80041c:	e9 5e ff ff ff       	jmp    80037f <vprintfmt+0x54>
  800421:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800424:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800427:	eb bc                	jmp    8003e5 <vprintfmt+0xba>
  800429:	83 c1 01             	add    $0x1,%ecx
  80042c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80042f:	e9 4b ff ff ff       	jmp    80037f <vprintfmt+0x54>
  800434:	8b 45 14             	mov    0x14(%ebp),%eax
  800437:	8d 50 04             	lea    0x4(%eax),%edx
  80043a:	89 55 14             	mov    %edx,0x14(%ebp)
  80043d:	83 ec 08             	sub    $0x8,%esp
  800440:	56                   	push   %esi
  800441:	ff 30                	push   (%eax)
  800443:	ff d3                	call   *%ebx
  800445:	83 c4 10             	add    $0x10,%esp
  800448:	e9 a0 01 00 00       	jmp    8005ed <vprintfmt+0x2c2>
  80044d:	8b 45 14             	mov    0x14(%ebp),%eax
  800450:	8d 50 04             	lea    0x4(%eax),%edx
  800453:	89 55 14             	mov    %edx,0x14(%ebp)
  800456:	8b 10                	mov    (%eax),%edx
  800458:	89 d0                	mov    %edx,%eax
  80045a:	f7 d8                	neg    %eax
  80045c:	0f 48 c2             	cmovs  %edx,%eax
  80045f:	83 f8 08             	cmp    $0x8,%eax
  800462:	7f 20                	jg     800484 <vprintfmt+0x159>
  800464:	8b 14 85 40 17 80 00 	mov    0x801740(,%eax,4),%edx
  80046b:	85 d2                	test   %edx,%edx
  80046d:	74 15                	je     800484 <vprintfmt+0x159>
  80046f:	52                   	push   %edx
  800470:	68 81 14 80 00       	push   $0x801481
  800475:	56                   	push   %esi
  800476:	53                   	push   %ebx
  800477:	e8 92 fe ff ff       	call   80030e <printfmt>
  80047c:	83 c4 10             	add    $0x10,%esp
  80047f:	e9 69 01 00 00       	jmp    8005ed <vprintfmt+0x2c2>
  800484:	50                   	push   %eax
  800485:	68 78 14 80 00       	push   $0x801478
  80048a:	56                   	push   %esi
  80048b:	53                   	push   %ebx
  80048c:	e8 7d fe ff ff       	call   80030e <printfmt>
  800491:	83 c4 10             	add    $0x10,%esp
  800494:	e9 54 01 00 00       	jmp    8005ed <vprintfmt+0x2c2>
  800499:	8b 45 14             	mov    0x14(%ebp),%eax
  80049c:	8d 50 04             	lea    0x4(%eax),%edx
  80049f:	89 55 14             	mov    %edx,0x14(%ebp)
  8004a2:	8b 08                	mov    (%eax),%ecx
  8004a4:	85 c9                	test   %ecx,%ecx
  8004a6:	b8 71 14 80 00       	mov    $0x801471,%eax
  8004ab:	0f 45 c1             	cmovne %ecx,%eax
  8004ae:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004b1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004b5:	7e 06                	jle    8004bd <vprintfmt+0x192>
  8004b7:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004bb:	75 0b                	jne    8004c8 <vprintfmt+0x19d>
  8004bd:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004c0:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004c3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004c6:	eb 5c                	jmp    800524 <vprintfmt+0x1f9>
  8004c8:	83 ec 08             	sub    $0x8,%esp
  8004cb:	ff 75 d0             	push   -0x30(%ebp)
  8004ce:	ff 75 cc             	push   -0x34(%ebp)
  8004d1:	e8 20 02 00 00       	call   8006f6 <strnlen>
  8004d6:	89 c2                	mov    %eax,%edx
  8004d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004db:	29 d0                	sub    %edx,%eax
  8004dd:	83 c4 10             	add    $0x10,%esp
  8004e0:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004e7:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004ea:	89 c3                	mov    %eax,%ebx
  8004ec:	eb 0e                	jmp    8004fc <vprintfmt+0x1d1>
  8004ee:	83 ec 08             	sub    $0x8,%esp
  8004f1:	56                   	push   %esi
  8004f2:	57                   	push   %edi
  8004f3:	ff 55 08             	call   *0x8(%ebp)
  8004f6:	83 eb 01             	sub    $0x1,%ebx
  8004f9:	83 c4 10             	add    $0x10,%esp
  8004fc:	85 db                	test   %ebx,%ebx
  8004fe:	7f ee                	jg     8004ee <vprintfmt+0x1c3>
  800500:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800503:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800506:	85 c0                	test   %eax,%eax
  800508:	ba 00 00 00 00       	mov    $0x0,%edx
  80050d:	0f 49 d0             	cmovns %eax,%edx
  800510:	29 d0                	sub    %edx,%eax
  800512:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800515:	eb a6                	jmp    8004bd <vprintfmt+0x192>
  800517:	83 ec 08             	sub    $0x8,%esp
  80051a:	56                   	push   %esi
  80051b:	52                   	push   %edx
  80051c:	ff 55 08             	call   *0x8(%ebp)
  80051f:	83 c4 10             	add    $0x10,%esp
  800522:	89 d9                	mov    %ebx,%ecx
  800524:	8d 59 01             	lea    0x1(%ecx),%ebx
  800527:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80052b:	0f be d0             	movsbl %al,%edx
  80052e:	85 d2                	test   %edx,%edx
  800530:	74 28                	je     80055a <vprintfmt+0x22f>
  800532:	85 ff                	test   %edi,%edi
  800534:	78 05                	js     80053b <vprintfmt+0x210>
  800536:	83 ef 01             	sub    $0x1,%edi
  800539:	78 2e                	js     800569 <vprintfmt+0x23e>
  80053b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80053f:	74 d6                	je     800517 <vprintfmt+0x1ec>
  800541:	0f be c0             	movsbl %al,%eax
  800544:	83 e8 20             	sub    $0x20,%eax
  800547:	83 f8 5e             	cmp    $0x5e,%eax
  80054a:	76 cb                	jbe    800517 <vprintfmt+0x1ec>
  80054c:	83 ec 08             	sub    $0x8,%esp
  80054f:	56                   	push   %esi
  800550:	6a 3f                	push   $0x3f
  800552:	ff 55 08             	call   *0x8(%ebp)
  800555:	83 c4 10             	add    $0x10,%esp
  800558:	eb c8                	jmp    800522 <vprintfmt+0x1f7>
  80055a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80055d:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800560:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800563:	01 c7                	add    %eax,%edi
  800565:	29 cf                	sub    %ecx,%edi
  800567:	eb 13                	jmp    80057c <vprintfmt+0x251>
  800569:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80056c:	eb ef                	jmp    80055d <vprintfmt+0x232>
  80056e:	83 ec 08             	sub    $0x8,%esp
  800571:	56                   	push   %esi
  800572:	6a 20                	push   $0x20
  800574:	ff d3                	call   *%ebx
  800576:	83 ef 01             	sub    $0x1,%edi
  800579:	83 c4 10             	add    $0x10,%esp
  80057c:	85 ff                	test   %edi,%edi
  80057e:	7f ee                	jg     80056e <vprintfmt+0x243>
  800580:	eb 6b                	jmp    8005ed <vprintfmt+0x2c2>
  800582:	89 ca                	mov    %ecx,%edx
  800584:	8d 45 14             	lea    0x14(%ebp),%eax
  800587:	e8 39 fd ff ff       	call   8002c5 <getint>
  80058c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80058f:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800592:	85 d2                	test   %edx,%edx
  800594:	78 0b                	js     8005a1 <vprintfmt+0x276>
  800596:	89 d1                	mov    %edx,%ecx
  800598:	89 c2                	mov    %eax,%edx
  80059a:	bf 0a 00 00 00       	mov    $0xa,%edi
  80059f:	eb 32                	jmp    8005d3 <vprintfmt+0x2a8>
  8005a1:	83 ec 08             	sub    $0x8,%esp
  8005a4:	56                   	push   %esi
  8005a5:	6a 2d                	push   $0x2d
  8005a7:	ff d3                	call   *%ebx
  8005a9:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005ac:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005af:	f7 da                	neg    %edx
  8005b1:	83 d1 00             	adc    $0x0,%ecx
  8005b4:	f7 d9                	neg    %ecx
  8005b6:	83 c4 10             	add    $0x10,%esp
  8005b9:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005be:	eb 13                	jmp    8005d3 <vprintfmt+0x2a8>
  8005c0:	89 ca                	mov    %ecx,%edx
  8005c2:	8d 45 14             	lea    0x14(%ebp),%eax
  8005c5:	e8 c7 fc ff ff       	call   800291 <getuint>
  8005ca:	89 d1                	mov    %edx,%ecx
  8005cc:	89 c2                	mov    %eax,%edx
  8005ce:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005d3:	83 ec 0c             	sub    $0xc,%esp
  8005d6:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005da:	50                   	push   %eax
  8005db:	ff 75 e0             	push   -0x20(%ebp)
  8005de:	57                   	push   %edi
  8005df:	51                   	push   %ecx
  8005e0:	52                   	push   %edx
  8005e1:	89 f2                	mov    %esi,%edx
  8005e3:	89 d8                	mov    %ebx,%eax
  8005e5:	e8 fe fb ff ff       	call   8001e8 <printnum>
  8005ea:	83 c4 20             	add    $0x20,%esp
  8005ed:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005f0:	e9 54 fd ff ff       	jmp    800349 <vprintfmt+0x1e>
  8005f5:	89 ca                	mov    %ecx,%edx
  8005f7:	8d 45 14             	lea    0x14(%ebp),%eax
  8005fa:	e8 92 fc ff ff       	call   800291 <getuint>
  8005ff:	89 d1                	mov    %edx,%ecx
  800601:	89 c2                	mov    %eax,%edx
  800603:	bf 08 00 00 00       	mov    $0x8,%edi
  800608:	eb c9                	jmp    8005d3 <vprintfmt+0x2a8>
  80060a:	83 ec 08             	sub    $0x8,%esp
  80060d:	56                   	push   %esi
  80060e:	6a 30                	push   $0x30
  800610:	ff d3                	call   *%ebx
  800612:	83 c4 08             	add    $0x8,%esp
  800615:	56                   	push   %esi
  800616:	6a 78                	push   $0x78
  800618:	ff d3                	call   *%ebx
  80061a:	8b 45 14             	mov    0x14(%ebp),%eax
  80061d:	8d 50 04             	lea    0x4(%eax),%edx
  800620:	89 55 14             	mov    %edx,0x14(%ebp)
  800623:	8b 10                	mov    (%eax),%edx
  800625:	b9 00 00 00 00       	mov    $0x0,%ecx
  80062a:	83 c4 10             	add    $0x10,%esp
  80062d:	bf 10 00 00 00       	mov    $0x10,%edi
  800632:	eb 9f                	jmp    8005d3 <vprintfmt+0x2a8>
  800634:	89 ca                	mov    %ecx,%edx
  800636:	8d 45 14             	lea    0x14(%ebp),%eax
  800639:	e8 53 fc ff ff       	call   800291 <getuint>
  80063e:	89 d1                	mov    %edx,%ecx
  800640:	89 c2                	mov    %eax,%edx
  800642:	bf 10 00 00 00       	mov    $0x10,%edi
  800647:	eb 8a                	jmp    8005d3 <vprintfmt+0x2a8>
  800649:	83 ec 08             	sub    $0x8,%esp
  80064c:	56                   	push   %esi
  80064d:	6a 25                	push   $0x25
  80064f:	ff d3                	call   *%ebx
  800651:	83 c4 10             	add    $0x10,%esp
  800654:	eb 97                	jmp    8005ed <vprintfmt+0x2c2>
  800656:	83 ec 08             	sub    $0x8,%esp
  800659:	56                   	push   %esi
  80065a:	6a 25                	push   $0x25
  80065c:	ff d3                	call   *%ebx
  80065e:	83 c4 10             	add    $0x10,%esp
  800661:	89 f8                	mov    %edi,%eax
  800663:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800667:	74 05                	je     80066e <vprintfmt+0x343>
  800669:	83 e8 01             	sub    $0x1,%eax
  80066c:	eb f5                	jmp    800663 <vprintfmt+0x338>
  80066e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800671:	e9 77 ff ff ff       	jmp    8005ed <vprintfmt+0x2c2>

00800676 <vsnprintf>:
  800676:	55                   	push   %ebp
  800677:	89 e5                	mov    %esp,%ebp
  800679:	83 ec 18             	sub    $0x18,%esp
  80067c:	8b 45 08             	mov    0x8(%ebp),%eax
  80067f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800682:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800685:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800689:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80068c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800693:	85 c0                	test   %eax,%eax
  800695:	74 26                	je     8006bd <vsnprintf+0x47>
  800697:	85 d2                	test   %edx,%edx
  800699:	7e 22                	jle    8006bd <vsnprintf+0x47>
  80069b:	ff 75 14             	push   0x14(%ebp)
  80069e:	ff 75 10             	push   0x10(%ebp)
  8006a1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006a4:	50                   	push   %eax
  8006a5:	68 f1 02 80 00       	push   $0x8002f1
  8006aa:	e8 7c fc ff ff       	call   80032b <vprintfmt>
  8006af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006b2:	c6 00 00             	movb   $0x0,(%eax)
  8006b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006b8:	83 c4 10             	add    $0x10,%esp
  8006bb:	c9                   	leave
  8006bc:	c3                   	ret
  8006bd:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006c2:	eb f7                	jmp    8006bb <vsnprintf+0x45>

008006c4 <snprintf>:
  8006c4:	55                   	push   %ebp
  8006c5:	89 e5                	mov    %esp,%ebp
  8006c7:	83 ec 08             	sub    $0x8,%esp
  8006ca:	8d 45 14             	lea    0x14(%ebp),%eax
  8006cd:	50                   	push   %eax
  8006ce:	ff 75 10             	push   0x10(%ebp)
  8006d1:	ff 75 0c             	push   0xc(%ebp)
  8006d4:	ff 75 08             	push   0x8(%ebp)
  8006d7:	e8 9a ff ff ff       	call   800676 <vsnprintf>
  8006dc:	c9                   	leave
  8006dd:	c3                   	ret

008006de <strlen>:
  8006de:	55                   	push   %ebp
  8006df:	89 e5                	mov    %esp,%ebp
  8006e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8006e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8006e9:	eb 03                	jmp    8006ee <strlen+0x10>
  8006eb:	83 c0 01             	add    $0x1,%eax
  8006ee:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006f2:	75 f7                	jne    8006eb <strlen+0xd>
  8006f4:	5d                   	pop    %ebp
  8006f5:	c3                   	ret

008006f6 <strnlen>:
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ff:	b8 00 00 00 00       	mov    $0x0,%eax
  800704:	eb 03                	jmp    800709 <strnlen+0x13>
  800706:	83 c0 01             	add    $0x1,%eax
  800709:	39 d0                	cmp    %edx,%eax
  80070b:	74 08                	je     800715 <strnlen+0x1f>
  80070d:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800711:	75 f3                	jne    800706 <strnlen+0x10>
  800713:	89 c2                	mov    %eax,%edx
  800715:	89 d0                	mov    %edx,%eax
  800717:	5d                   	pop    %ebp
  800718:	c3                   	ret

00800719 <strcpy>:
  800719:	55                   	push   %ebp
  80071a:	89 e5                	mov    %esp,%ebp
  80071c:	53                   	push   %ebx
  80071d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800720:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800723:	b8 00 00 00 00       	mov    $0x0,%eax
  800728:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80072c:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80072f:	83 c0 01             	add    $0x1,%eax
  800732:	84 d2                	test   %dl,%dl
  800734:	75 f2                	jne    800728 <strcpy+0xf>
  800736:	89 c8                	mov    %ecx,%eax
  800738:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80073b:	c9                   	leave
  80073c:	c3                   	ret

0080073d <strcat>:
  80073d:	55                   	push   %ebp
  80073e:	89 e5                	mov    %esp,%ebp
  800740:	53                   	push   %ebx
  800741:	83 ec 10             	sub    $0x10,%esp
  800744:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800747:	53                   	push   %ebx
  800748:	e8 91 ff ff ff       	call   8006de <strlen>
  80074d:	83 c4 08             	add    $0x8,%esp
  800750:	ff 75 0c             	push   0xc(%ebp)
  800753:	01 d8                	add    %ebx,%eax
  800755:	50                   	push   %eax
  800756:	e8 be ff ff ff       	call   800719 <strcpy>
  80075b:	89 d8                	mov    %ebx,%eax
  80075d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800760:	c9                   	leave
  800761:	c3                   	ret

00800762 <strncpy>:
  800762:	55                   	push   %ebp
  800763:	89 e5                	mov    %esp,%ebp
  800765:	56                   	push   %esi
  800766:	53                   	push   %ebx
  800767:	8b 75 08             	mov    0x8(%ebp),%esi
  80076a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80076d:	89 f3                	mov    %esi,%ebx
  80076f:	03 5d 10             	add    0x10(%ebp),%ebx
  800772:	89 f0                	mov    %esi,%eax
  800774:	eb 0f                	jmp    800785 <strncpy+0x23>
  800776:	83 c0 01             	add    $0x1,%eax
  800779:	0f b6 0a             	movzbl (%edx),%ecx
  80077c:	88 48 ff             	mov    %cl,-0x1(%eax)
  80077f:	80 f9 01             	cmp    $0x1,%cl
  800782:	83 da ff             	sbb    $0xffffffff,%edx
  800785:	39 d8                	cmp    %ebx,%eax
  800787:	75 ed                	jne    800776 <strncpy+0x14>
  800789:	89 f0                	mov    %esi,%eax
  80078b:	5b                   	pop    %ebx
  80078c:	5e                   	pop    %esi
  80078d:	5d                   	pop    %ebp
  80078e:	c3                   	ret

0080078f <strlcpy>:
  80078f:	55                   	push   %ebp
  800790:	89 e5                	mov    %esp,%ebp
  800792:	56                   	push   %esi
  800793:	53                   	push   %ebx
  800794:	8b 75 08             	mov    0x8(%ebp),%esi
  800797:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80079a:	8b 55 10             	mov    0x10(%ebp),%edx
  80079d:	89 f0                	mov    %esi,%eax
  80079f:	85 d2                	test   %edx,%edx
  8007a1:	74 21                	je     8007c4 <strlcpy+0x35>
  8007a3:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007a7:	89 f2                	mov    %esi,%edx
  8007a9:	eb 09                	jmp    8007b4 <strlcpy+0x25>
  8007ab:	83 c1 01             	add    $0x1,%ecx
  8007ae:	83 c2 01             	add    $0x1,%edx
  8007b1:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007b4:	39 c2                	cmp    %eax,%edx
  8007b6:	74 09                	je     8007c1 <strlcpy+0x32>
  8007b8:	0f b6 19             	movzbl (%ecx),%ebx
  8007bb:	84 db                	test   %bl,%bl
  8007bd:	75 ec                	jne    8007ab <strlcpy+0x1c>
  8007bf:	89 d0                	mov    %edx,%eax
  8007c1:	c6 00 00             	movb   $0x0,(%eax)
  8007c4:	29 f0                	sub    %esi,%eax
  8007c6:	5b                   	pop    %ebx
  8007c7:	5e                   	pop    %esi
  8007c8:	5d                   	pop    %ebp
  8007c9:	c3                   	ret

008007ca <strcmp>:
  8007ca:	55                   	push   %ebp
  8007cb:	89 e5                	mov    %esp,%ebp
  8007cd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007d3:	eb 06                	jmp    8007db <strcmp+0x11>
  8007d5:	83 c1 01             	add    $0x1,%ecx
  8007d8:	83 c2 01             	add    $0x1,%edx
  8007db:	0f b6 01             	movzbl (%ecx),%eax
  8007de:	84 c0                	test   %al,%al
  8007e0:	74 04                	je     8007e6 <strcmp+0x1c>
  8007e2:	3a 02                	cmp    (%edx),%al
  8007e4:	74 ef                	je     8007d5 <strcmp+0xb>
  8007e6:	0f b6 c0             	movzbl %al,%eax
  8007e9:	0f b6 12             	movzbl (%edx),%edx
  8007ec:	29 d0                	sub    %edx,%eax
  8007ee:	5d                   	pop    %ebp
  8007ef:	c3                   	ret

008007f0 <strncmp>:
  8007f0:	55                   	push   %ebp
  8007f1:	89 e5                	mov    %esp,%ebp
  8007f3:	53                   	push   %ebx
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007fa:	8b 55 10             	mov    0x10(%ebp),%edx
  8007fd:	eb 09                	jmp    800808 <strncmp+0x18>
  8007ff:	83 ea 01             	sub    $0x1,%edx
  800802:	83 c0 01             	add    $0x1,%eax
  800805:	83 c1 01             	add    $0x1,%ecx
  800808:	85 d2                	test   %edx,%edx
  80080a:	74 18                	je     800824 <strncmp+0x34>
  80080c:	0f b6 18             	movzbl (%eax),%ebx
  80080f:	84 db                	test   %bl,%bl
  800811:	74 04                	je     800817 <strncmp+0x27>
  800813:	3a 19                	cmp    (%ecx),%bl
  800815:	74 e8                	je     8007ff <strncmp+0xf>
  800817:	0f b6 00             	movzbl (%eax),%eax
  80081a:	0f b6 11             	movzbl (%ecx),%edx
  80081d:	29 d0                	sub    %edx,%eax
  80081f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800822:	c9                   	leave
  800823:	c3                   	ret
  800824:	b8 00 00 00 00       	mov    $0x0,%eax
  800829:	eb f4                	jmp    80081f <strncmp+0x2f>

0080082b <strchr>:
  80082b:	55                   	push   %ebp
  80082c:	89 e5                	mov    %esp,%ebp
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800835:	eb 03                	jmp    80083a <strchr+0xf>
  800837:	83 c0 01             	add    $0x1,%eax
  80083a:	0f b6 10             	movzbl (%eax),%edx
  80083d:	84 d2                	test   %dl,%dl
  80083f:	74 06                	je     800847 <strchr+0x1c>
  800841:	38 ca                	cmp    %cl,%dl
  800843:	75 f2                	jne    800837 <strchr+0xc>
  800845:	eb 05                	jmp    80084c <strchr+0x21>
  800847:	b8 00 00 00 00       	mov    $0x0,%eax
  80084c:	5d                   	pop    %ebp
  80084d:	c3                   	ret

0080084e <strfind>:
  80084e:	55                   	push   %ebp
  80084f:	89 e5                	mov    %esp,%ebp
  800851:	8b 45 08             	mov    0x8(%ebp),%eax
  800854:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800858:	0f b6 10             	movzbl (%eax),%edx
  80085b:	38 ca                	cmp    %cl,%dl
  80085d:	74 09                	je     800868 <strfind+0x1a>
  80085f:	84 d2                	test   %dl,%dl
  800861:	74 05                	je     800868 <strfind+0x1a>
  800863:	83 c0 01             	add    $0x1,%eax
  800866:	eb f0                	jmp    800858 <strfind+0xa>
  800868:	5d                   	pop    %ebp
  800869:	c3                   	ret

0080086a <memset>:
  80086a:	55                   	push   %ebp
  80086b:	89 e5                	mov    %esp,%ebp
  80086d:	57                   	push   %edi
  80086e:	8b 55 08             	mov    0x8(%ebp),%edx
  800871:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800874:	85 c9                	test   %ecx,%ecx
  800876:	74 24                	je     80089c <memset+0x32>
  800878:	89 d0                	mov    %edx,%eax
  80087a:	09 c8                	or     %ecx,%eax
  80087c:	a8 03                	test   $0x3,%al
  80087e:	75 14                	jne    800894 <memset+0x2a>
  800880:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800884:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  80088a:	c1 e9 02             	shr    $0x2,%ecx
  80088d:	89 d7                	mov    %edx,%edi
  80088f:	fc                   	cld
  800890:	f3 ab                	rep stos %eax,%es:(%edi)
  800892:	eb 08                	jmp    80089c <memset+0x32>
  800894:	89 d7                	mov    %edx,%edi
  800896:	8b 45 0c             	mov    0xc(%ebp),%eax
  800899:	fc                   	cld
  80089a:	f3 aa                	rep stos %al,%es:(%edi)
  80089c:	89 d0                	mov    %edx,%eax
  80089e:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008a1:	c9                   	leave
  8008a2:	c3                   	ret

008008a3 <memmove>:
  8008a3:	55                   	push   %ebp
  8008a4:	89 e5                	mov    %esp,%ebp
  8008a6:	57                   	push   %edi
  8008a7:	56                   	push   %esi
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008ae:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008b1:	39 c6                	cmp    %eax,%esi
  8008b3:	73 32                	jae    8008e7 <memmove+0x44>
  8008b5:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008b8:	39 d0                	cmp    %edx,%eax
  8008ba:	73 2b                	jae    8008e7 <memmove+0x44>
  8008bc:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008bf:	89 fe                	mov    %edi,%esi
  8008c1:	09 ce                	or     %ecx,%esi
  8008c3:	09 d6                	or     %edx,%esi
  8008c5:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008cb:	75 0e                	jne    8008db <memmove+0x38>
  8008cd:	83 ef 04             	sub    $0x4,%edi
  8008d0:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008d3:	c1 e9 02             	shr    $0x2,%ecx
  8008d6:	fd                   	std
  8008d7:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008d9:	eb 09                	jmp    8008e4 <memmove+0x41>
  8008db:	83 ef 01             	sub    $0x1,%edi
  8008de:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008e1:	fd                   	std
  8008e2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008e4:	fc                   	cld
  8008e5:	eb 1a                	jmp    800901 <memmove+0x5e>
  8008e7:	89 c2                	mov    %eax,%edx
  8008e9:	09 ca                	or     %ecx,%edx
  8008eb:	09 f2                	or     %esi,%edx
  8008ed:	f6 c2 03             	test   $0x3,%dl
  8008f0:	75 0a                	jne    8008fc <memmove+0x59>
  8008f2:	c1 e9 02             	shr    $0x2,%ecx
  8008f5:	89 c7                	mov    %eax,%edi
  8008f7:	fc                   	cld
  8008f8:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008fa:	eb 05                	jmp    800901 <memmove+0x5e>
  8008fc:	89 c7                	mov    %eax,%edi
  8008fe:	fc                   	cld
  8008ff:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800901:	5e                   	pop    %esi
  800902:	5f                   	pop    %edi
  800903:	5d                   	pop    %ebp
  800904:	c3                   	ret

00800905 <memcpy>:
  800905:	55                   	push   %ebp
  800906:	89 e5                	mov    %esp,%ebp
  800908:	83 ec 0c             	sub    $0xc,%esp
  80090b:	ff 75 10             	push   0x10(%ebp)
  80090e:	ff 75 0c             	push   0xc(%ebp)
  800911:	ff 75 08             	push   0x8(%ebp)
  800914:	e8 8a ff ff ff       	call   8008a3 <memmove>
  800919:	c9                   	leave
  80091a:	c3                   	ret

0080091b <memcmp>:
  80091b:	55                   	push   %ebp
  80091c:	89 e5                	mov    %esp,%ebp
  80091e:	56                   	push   %esi
  80091f:	53                   	push   %ebx
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	8b 55 0c             	mov    0xc(%ebp),%edx
  800926:	89 c6                	mov    %eax,%esi
  800928:	03 75 10             	add    0x10(%ebp),%esi
  80092b:	eb 06                	jmp    800933 <memcmp+0x18>
  80092d:	83 c0 01             	add    $0x1,%eax
  800930:	83 c2 01             	add    $0x1,%edx
  800933:	39 f0                	cmp    %esi,%eax
  800935:	74 14                	je     80094b <memcmp+0x30>
  800937:	0f b6 08             	movzbl (%eax),%ecx
  80093a:	0f b6 1a             	movzbl (%edx),%ebx
  80093d:	38 d9                	cmp    %bl,%cl
  80093f:	74 ec                	je     80092d <memcmp+0x12>
  800941:	0f b6 c1             	movzbl %cl,%eax
  800944:	0f b6 db             	movzbl %bl,%ebx
  800947:	29 d8                	sub    %ebx,%eax
  800949:	eb 05                	jmp    800950 <memcmp+0x35>
  80094b:	b8 00 00 00 00       	mov    $0x0,%eax
  800950:	5b                   	pop    %ebx
  800951:	5e                   	pop    %esi
  800952:	5d                   	pop    %ebp
  800953:	c3                   	ret

00800954 <memfind>:
  800954:	55                   	push   %ebp
  800955:	89 e5                	mov    %esp,%ebp
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80095d:	89 c2                	mov    %eax,%edx
  80095f:	03 55 10             	add    0x10(%ebp),%edx
  800962:	eb 03                	jmp    800967 <memfind+0x13>
  800964:	83 c0 01             	add    $0x1,%eax
  800967:	39 d0                	cmp    %edx,%eax
  800969:	73 04                	jae    80096f <memfind+0x1b>
  80096b:	38 08                	cmp    %cl,(%eax)
  80096d:	75 f5                	jne    800964 <memfind+0x10>
  80096f:	5d                   	pop    %ebp
  800970:	c3                   	ret

00800971 <strtol>:
  800971:	55                   	push   %ebp
  800972:	89 e5                	mov    %esp,%ebp
  800974:	57                   	push   %edi
  800975:	56                   	push   %esi
  800976:	53                   	push   %ebx
  800977:	8b 55 08             	mov    0x8(%ebp),%edx
  80097a:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80097d:	eb 03                	jmp    800982 <strtol+0x11>
  80097f:	83 c2 01             	add    $0x1,%edx
  800982:	0f b6 02             	movzbl (%edx),%eax
  800985:	3c 20                	cmp    $0x20,%al
  800987:	74 f6                	je     80097f <strtol+0xe>
  800989:	3c 09                	cmp    $0x9,%al
  80098b:	74 f2                	je     80097f <strtol+0xe>
  80098d:	3c 2b                	cmp    $0x2b,%al
  80098f:	74 2a                	je     8009bb <strtol+0x4a>
  800991:	bf 00 00 00 00       	mov    $0x0,%edi
  800996:	3c 2d                	cmp    $0x2d,%al
  800998:	74 2b                	je     8009c5 <strtol+0x54>
  80099a:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009a0:	75 0f                	jne    8009b1 <strtol+0x40>
  8009a2:	80 3a 30             	cmpb   $0x30,(%edx)
  8009a5:	74 28                	je     8009cf <strtol+0x5e>
  8009a7:	85 db                	test   %ebx,%ebx
  8009a9:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009ae:	0f 44 d8             	cmove  %eax,%ebx
  8009b1:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009b6:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009b9:	eb 46                	jmp    800a01 <strtol+0x90>
  8009bb:	83 c2 01             	add    $0x1,%edx
  8009be:	bf 00 00 00 00       	mov    $0x0,%edi
  8009c3:	eb d5                	jmp    80099a <strtol+0x29>
  8009c5:	83 c2 01             	add    $0x1,%edx
  8009c8:	bf 01 00 00 00       	mov    $0x1,%edi
  8009cd:	eb cb                	jmp    80099a <strtol+0x29>
  8009cf:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009d3:	74 0e                	je     8009e3 <strtol+0x72>
  8009d5:	85 db                	test   %ebx,%ebx
  8009d7:	75 d8                	jne    8009b1 <strtol+0x40>
  8009d9:	83 c2 01             	add    $0x1,%edx
  8009dc:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009e1:	eb ce                	jmp    8009b1 <strtol+0x40>
  8009e3:	83 c2 02             	add    $0x2,%edx
  8009e6:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009eb:	eb c4                	jmp    8009b1 <strtol+0x40>
  8009ed:	0f be c0             	movsbl %al,%eax
  8009f0:	83 e8 30             	sub    $0x30,%eax
  8009f3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009f6:	7d 3a                	jge    800a32 <strtol+0xc1>
  8009f8:	83 c2 01             	add    $0x1,%edx
  8009fb:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009ff:	01 c1                	add    %eax,%ecx
  800a01:	0f b6 02             	movzbl (%edx),%eax
  800a04:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a07:	89 f3                	mov    %esi,%ebx
  800a09:	80 fb 09             	cmp    $0x9,%bl
  800a0c:	76 df                	jbe    8009ed <strtol+0x7c>
  800a0e:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a11:	89 f3                	mov    %esi,%ebx
  800a13:	80 fb 19             	cmp    $0x19,%bl
  800a16:	77 08                	ja     800a20 <strtol+0xaf>
  800a18:	0f be c0             	movsbl %al,%eax
  800a1b:	83 e8 57             	sub    $0x57,%eax
  800a1e:	eb d3                	jmp    8009f3 <strtol+0x82>
  800a20:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a23:	89 f3                	mov    %esi,%ebx
  800a25:	80 fb 19             	cmp    $0x19,%bl
  800a28:	77 08                	ja     800a32 <strtol+0xc1>
  800a2a:	0f be c0             	movsbl %al,%eax
  800a2d:	83 e8 37             	sub    $0x37,%eax
  800a30:	eb c1                	jmp    8009f3 <strtol+0x82>
  800a32:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a36:	74 05                	je     800a3d <strtol+0xcc>
  800a38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3b:	89 10                	mov    %edx,(%eax)
  800a3d:	89 c8                	mov    %ecx,%eax
  800a3f:	f7 d8                	neg    %eax
  800a41:	85 ff                	test   %edi,%edi
  800a43:	0f 45 c8             	cmovne %eax,%ecx
  800a46:	89 c8                	mov    %ecx,%eax
  800a48:	5b                   	pop    %ebx
  800a49:	5e                   	pop    %esi
  800a4a:	5f                   	pop    %edi
  800a4b:	5d                   	pop    %ebp
  800a4c:	c3                   	ret

00800a4d <syscall>:
  800a4d:	55                   	push   %ebp
  800a4e:	89 e5                	mov    %esp,%ebp
  800a50:	57                   	push   %edi
  800a51:	56                   	push   %esi
  800a52:	53                   	push   %ebx
  800a53:	83 ec 1c             	sub    $0x1c,%esp
  800a56:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a59:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a5c:	89 ca                	mov    %ecx,%edx
  800a5e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a61:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a64:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a67:	8b 75 14             	mov    0x14(%ebp),%esi
  800a6a:	cd 30                	int    $0x30
  800a6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a70:	74 04                	je     800a76 <syscall+0x29>
  800a72:	85 c0                	test   %eax,%eax
  800a74:	7f 08                	jg     800a7e <syscall+0x31>
  800a76:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a79:	5b                   	pop    %ebx
  800a7a:	5e                   	pop    %esi
  800a7b:	5f                   	pop    %edi
  800a7c:	5d                   	pop    %ebp
  800a7d:	c3                   	ret
  800a7e:	83 ec 0c             	sub    $0xc,%esp
  800a81:	50                   	push   %eax
  800a82:	ff 75 e0             	push   -0x20(%ebp)
  800a85:	68 17 15 80 00       	push   $0x801517
  800a8a:	6a 1e                	push   $0x1e
  800a8c:	68 34 15 80 00       	push   $0x801534
  800a91:	e8 73 06 00 00       	call   801109 <_panic>

00800a96 <sys_cputs>:
  800a96:	55                   	push   %ebp
  800a97:	89 e5                	mov    %esp,%ebp
  800a99:	83 ec 08             	sub    $0x8,%esp
  800a9c:	6a 00                	push   $0x0
  800a9e:	6a 00                	push   $0x0
  800aa0:	6a 00                	push   $0x0
  800aa2:	ff 75 0c             	push   0xc(%ebp)
  800aa5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800aa8:	ba 00 00 00 00       	mov    $0x0,%edx
  800aad:	b8 00 00 00 00       	mov    $0x0,%eax
  800ab2:	e8 96 ff ff ff       	call   800a4d <syscall>
  800ab7:	83 c4 10             	add    $0x10,%esp
  800aba:	c9                   	leave
  800abb:	c3                   	ret

00800abc <sys_cgetc>:
  800abc:	55                   	push   %ebp
  800abd:	89 e5                	mov    %esp,%ebp
  800abf:	83 ec 08             	sub    $0x8,%esp
  800ac2:	6a 00                	push   $0x0
  800ac4:	6a 00                	push   $0x0
  800ac6:	6a 00                	push   $0x0
  800ac8:	6a 00                	push   $0x0
  800aca:	b9 00 00 00 00       	mov    $0x0,%ecx
  800acf:	ba 00 00 00 00       	mov    $0x0,%edx
  800ad4:	b8 01 00 00 00       	mov    $0x1,%eax
  800ad9:	e8 6f ff ff ff       	call   800a4d <syscall>
  800ade:	c9                   	leave
  800adf:	c3                   	ret

00800ae0 <sys_env_destroy>:
  800ae0:	55                   	push   %ebp
  800ae1:	89 e5                	mov    %esp,%ebp
  800ae3:	83 ec 08             	sub    $0x8,%esp
  800ae6:	6a 00                	push   $0x0
  800ae8:	6a 00                	push   $0x0
  800aea:	6a 00                	push   $0x0
  800aec:	6a 00                	push   $0x0
  800aee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800af1:	ba 01 00 00 00       	mov    $0x1,%edx
  800af6:	b8 03 00 00 00       	mov    $0x3,%eax
  800afb:	e8 4d ff ff ff       	call   800a4d <syscall>
  800b00:	c9                   	leave
  800b01:	c3                   	ret

00800b02 <sys_getenvid>:
  800b02:	55                   	push   %ebp
  800b03:	89 e5                	mov    %esp,%ebp
  800b05:	83 ec 08             	sub    $0x8,%esp
  800b08:	6a 00                	push   $0x0
  800b0a:	6a 00                	push   $0x0
  800b0c:	6a 00                	push   $0x0
  800b0e:	6a 00                	push   $0x0
  800b10:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b15:	ba 00 00 00 00       	mov    $0x0,%edx
  800b1a:	b8 02 00 00 00       	mov    $0x2,%eax
  800b1f:	e8 29 ff ff ff       	call   800a4d <syscall>
  800b24:	c9                   	leave
  800b25:	c3                   	ret

00800b26 <sys_yield>:
  800b26:	55                   	push   %ebp
  800b27:	89 e5                	mov    %esp,%ebp
  800b29:	83 ec 08             	sub    $0x8,%esp
  800b2c:	6a 00                	push   $0x0
  800b2e:	6a 00                	push   $0x0
  800b30:	6a 00                	push   $0x0
  800b32:	6a 00                	push   $0x0
  800b34:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b39:	ba 00 00 00 00       	mov    $0x0,%edx
  800b3e:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b43:	e8 05 ff ff ff       	call   800a4d <syscall>
  800b48:	83 c4 10             	add    $0x10,%esp
  800b4b:	c9                   	leave
  800b4c:	c3                   	ret

00800b4d <sys_page_alloc>:
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	83 ec 08             	sub    $0x8,%esp
  800b53:	6a 00                	push   $0x0
  800b55:	6a 00                	push   $0x0
  800b57:	ff 75 10             	push   0x10(%ebp)
  800b5a:	ff 75 0c             	push   0xc(%ebp)
  800b5d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b60:	ba 01 00 00 00       	mov    $0x1,%edx
  800b65:	b8 04 00 00 00       	mov    $0x4,%eax
  800b6a:	e8 de fe ff ff       	call   800a4d <syscall>
  800b6f:	c9                   	leave
  800b70:	c3                   	ret

00800b71 <sys_page_map>:
  800b71:	55                   	push   %ebp
  800b72:	89 e5                	mov    %esp,%ebp
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	ff 75 18             	push   0x18(%ebp)
  800b7a:	ff 75 14             	push   0x14(%ebp)
  800b7d:	ff 75 10             	push   0x10(%ebp)
  800b80:	ff 75 0c             	push   0xc(%ebp)
  800b83:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b86:	ba 01 00 00 00       	mov    $0x1,%edx
  800b8b:	b8 05 00 00 00       	mov    $0x5,%eax
  800b90:	e8 b8 fe ff ff       	call   800a4d <syscall>
  800b95:	c9                   	leave
  800b96:	c3                   	ret

00800b97 <sys_page_unmap>:
  800b97:	55                   	push   %ebp
  800b98:	89 e5                	mov    %esp,%ebp
  800b9a:	83 ec 08             	sub    $0x8,%esp
  800b9d:	6a 00                	push   $0x0
  800b9f:	6a 00                	push   $0x0
  800ba1:	6a 00                	push   $0x0
  800ba3:	ff 75 0c             	push   0xc(%ebp)
  800ba6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ba9:	ba 01 00 00 00       	mov    $0x1,%edx
  800bae:	b8 06 00 00 00       	mov    $0x6,%eax
  800bb3:	e8 95 fe ff ff       	call   800a4d <syscall>
  800bb8:	c9                   	leave
  800bb9:	c3                   	ret

00800bba <sys_env_set_status>:
  800bba:	55                   	push   %ebp
  800bbb:	89 e5                	mov    %esp,%ebp
  800bbd:	83 ec 08             	sub    $0x8,%esp
  800bc0:	6a 00                	push   $0x0
  800bc2:	6a 00                	push   $0x0
  800bc4:	6a 00                	push   $0x0
  800bc6:	ff 75 0c             	push   0xc(%ebp)
  800bc9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bcc:	ba 01 00 00 00       	mov    $0x1,%edx
  800bd1:	b8 08 00 00 00       	mov    $0x8,%eax
  800bd6:	e8 72 fe ff ff       	call   800a4d <syscall>
  800bdb:	c9                   	leave
  800bdc:	c3                   	ret

00800bdd <sys_env_set_pgfault_upcall>:
  800bdd:	55                   	push   %ebp
  800bde:	89 e5                	mov    %esp,%ebp
  800be0:	83 ec 08             	sub    $0x8,%esp
  800be3:	6a 00                	push   $0x0
  800be5:	6a 00                	push   $0x0
  800be7:	6a 00                	push   $0x0
  800be9:	ff 75 0c             	push   0xc(%ebp)
  800bec:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bef:	ba 01 00 00 00       	mov    $0x1,%edx
  800bf4:	b8 09 00 00 00       	mov    $0x9,%eax
  800bf9:	e8 4f fe ff ff       	call   800a4d <syscall>
  800bfe:	c9                   	leave
  800bff:	c3                   	ret

00800c00 <sys_ipc_try_send>:
  800c00:	55                   	push   %ebp
  800c01:	89 e5                	mov    %esp,%ebp
  800c03:	83 ec 08             	sub    $0x8,%esp
  800c06:	6a 00                	push   $0x0
  800c08:	ff 75 14             	push   0x14(%ebp)
  800c0b:	ff 75 10             	push   0x10(%ebp)
  800c0e:	ff 75 0c             	push   0xc(%ebp)
  800c11:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c14:	ba 00 00 00 00       	mov    $0x0,%edx
  800c19:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c1e:	e8 2a fe ff ff       	call   800a4d <syscall>
  800c23:	c9                   	leave
  800c24:	c3                   	ret

00800c25 <sys_ipc_recv>:
  800c25:	55                   	push   %ebp
  800c26:	89 e5                	mov    %esp,%ebp
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	6a 00                	push   $0x0
  800c2d:	6a 00                	push   $0x0
  800c2f:	6a 00                	push   $0x0
  800c31:	6a 00                	push   $0x0
  800c33:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c36:	ba 01 00 00 00       	mov    $0x1,%edx
  800c3b:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c40:	e8 08 fe ff ff       	call   800a4d <syscall>
  800c45:	c9                   	leave
  800c46:	c3                   	ret

00800c47 <sys_env_get_priority>:
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	83 ec 08             	sub    $0x8,%esp
  800c4d:	6a 00                	push   $0x0
  800c4f:	6a 00                	push   $0x0
  800c51:	6a 00                	push   $0x0
  800c53:	6a 00                	push   $0x0
  800c55:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c58:	ba 00 00 00 00       	mov    $0x0,%edx
  800c5d:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c62:	e8 e6 fd ff ff       	call   800a4d <syscall>
  800c67:	c9                   	leave
  800c68:	c3                   	ret

00800c69 <sys_env_set_priority>:
  800c69:	55                   	push   %ebp
  800c6a:	89 e5                	mov    %esp,%ebp
  800c6c:	83 ec 08             	sub    $0x8,%esp
  800c6f:	6a 00                	push   $0x0
  800c71:	6a 00                	push   $0x0
  800c73:	6a 00                	push   $0x0
  800c75:	ff 75 0c             	push   0xc(%ebp)
  800c78:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c7b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c80:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c85:	e8 c3 fd ff ff       	call   800a4d <syscall>
  800c8a:	c9                   	leave
  800c8b:	c3                   	ret

00800c8c <duppage>:
  800c8c:	55                   	push   %ebp
  800c8d:	89 e5                	mov    %esp,%ebp
  800c8f:	56                   	push   %esi
  800c90:	53                   	push   %ebx
  800c91:	89 c1                	mov    %eax,%ecx
  800c93:	89 d6                	mov    %edx,%esi
  800c95:	c1 e6 0c             	shl    $0xc,%esi
  800c98:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800c9f:	89 d0                	mov    %edx,%eax
  800ca1:	f7 d0                	not    %eax
  800ca3:	a8 05                	test   $0x5,%al
  800ca5:	75 5a                	jne    800d01 <duppage+0x75>
  800ca7:	89 d0                	mov    %edx,%eax
  800ca9:	83 e0 18             	and    $0x18,%eax
  800cac:	83 f8 01             	cmp    $0x1,%eax
  800caf:	19 c0                	sbb    %eax,%eax
  800cb1:	83 e0 e8             	and    $0xffffffe8,%eax
  800cb4:	83 c0 1d             	add    $0x1d,%eax
  800cb7:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800cbd:	74 68                	je     800d27 <duppage+0x9b>
  800cbf:	80 cc 08             	or     $0x8,%ah
  800cc2:	89 c3                	mov    %eax,%ebx
  800cc4:	83 ec 0c             	sub    $0xc,%esp
  800cc7:	53                   	push   %ebx
  800cc8:	56                   	push   %esi
  800cc9:	51                   	push   %ecx
  800cca:	56                   	push   %esi
  800ccb:	6a 00                	push   $0x0
  800ccd:	e8 9f fe ff ff       	call   800b71 <sys_page_map>
  800cd2:	83 c4 20             	add    $0x20,%esp
  800cd5:	85 c0                	test   %eax,%eax
  800cd7:	78 3c                	js     800d15 <duppage+0x89>
  800cd9:	83 ec 0c             	sub    $0xc,%esp
  800cdc:	53                   	push   %ebx
  800cdd:	56                   	push   %esi
  800cde:	6a 00                	push   $0x0
  800ce0:	56                   	push   %esi
  800ce1:	6a 00                	push   $0x0
  800ce3:	e8 89 fe ff ff       	call   800b71 <sys_page_map>
  800ce8:	83 c4 20             	add    $0x20,%esp
  800ceb:	85 c0                	test   %eax,%eax
  800ced:	79 4d                	jns    800d3c <duppage+0xb0>
  800cef:	50                   	push   %eax
  800cf0:	68 c0 17 80 00       	push   $0x8017c0
  800cf5:	6a 57                	push   $0x57
  800cf7:	68 42 15 80 00       	push   $0x801542
  800cfc:	e8 08 04 00 00       	call   801109 <_panic>
  800d01:	83 ec 04             	sub    $0x4,%esp
  800d04:	68 64 17 80 00       	push   $0x801764
  800d09:	6a 47                	push   $0x47
  800d0b:	68 42 15 80 00       	push   $0x801542
  800d10:	e8 f4 03 00 00       	call   801109 <_panic>
  800d15:	50                   	push   %eax
  800d16:	68 94 17 80 00       	push   $0x801794
  800d1b:	6a 53                	push   $0x53
  800d1d:	68 42 15 80 00       	push   $0x801542
  800d22:	e8 e2 03 00 00       	call   801109 <_panic>
  800d27:	83 ec 0c             	sub    $0xc,%esp
  800d2a:	50                   	push   %eax
  800d2b:	56                   	push   %esi
  800d2c:	51                   	push   %ecx
  800d2d:	56                   	push   %esi
  800d2e:	6a 00                	push   $0x0
  800d30:	e8 3c fe ff ff       	call   800b71 <sys_page_map>
  800d35:	83 c4 20             	add    $0x20,%esp
  800d38:	85 c0                	test   %eax,%eax
  800d3a:	78 0c                	js     800d48 <duppage+0xbc>
  800d3c:	b8 00 00 00 00       	mov    $0x0,%eax
  800d41:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d44:	5b                   	pop    %ebx
  800d45:	5e                   	pop    %esi
  800d46:	5d                   	pop    %ebp
  800d47:	c3                   	ret
  800d48:	50                   	push   %eax
  800d49:	68 e8 17 80 00       	push   $0x8017e8
  800d4e:	6a 5b                	push   $0x5b
  800d50:	68 42 15 80 00       	push   $0x801542
  800d55:	e8 af 03 00 00       	call   801109 <_panic>

00800d5a <dup_or_share>:
  800d5a:	55                   	push   %ebp
  800d5b:	89 e5                	mov    %esp,%ebp
  800d5d:	57                   	push   %edi
  800d5e:	56                   	push   %esi
  800d5f:	53                   	push   %ebx
  800d60:	83 ec 0c             	sub    $0xc,%esp
  800d63:	89 c7                	mov    %eax,%edi
  800d65:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d6c:	a8 01                	test   $0x1,%al
  800d6e:	74 33                	je     800da3 <dup_or_share+0x49>
  800d70:	89 d6                	mov    %edx,%esi
  800d72:	21 c1                	and    %eax,%ecx
  800d74:	89 cb                	mov    %ecx,%ebx
  800d76:	83 e3 02             	and    $0x2,%ebx
  800d79:	89 da                	mov    %ebx,%edx
  800d7b:	83 ca 18             	or     $0x18,%edx
  800d7e:	a8 18                	test   $0x18,%al
  800d80:	0f 45 da             	cmovne %edx,%ebx
  800d83:	c1 e6 0c             	shl    $0xc,%esi
  800d86:	83 e0 1a             	and    $0x1a,%eax
  800d89:	83 f8 02             	cmp    $0x2,%eax
  800d8c:	74 32                	je     800dc0 <dup_or_share+0x66>
  800d8e:	83 ec 0c             	sub    $0xc,%esp
  800d91:	53                   	push   %ebx
  800d92:	56                   	push   %esi
  800d93:	57                   	push   %edi
  800d94:	56                   	push   %esi
  800d95:	6a 00                	push   $0x0
  800d97:	e8 d5 fd ff ff       	call   800b71 <sys_page_map>
  800d9c:	83 c4 20             	add    $0x20,%esp
  800d9f:	85 c0                	test   %eax,%eax
  800da1:	78 08                	js     800dab <dup_or_share+0x51>
  800da3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800da6:	5b                   	pop    %ebx
  800da7:	5e                   	pop    %esi
  800da8:	5f                   	pop    %edi
  800da9:	5d                   	pop    %ebp
  800daa:	c3                   	ret
  800dab:	50                   	push   %eax
  800dac:	68 14 18 80 00       	push   $0x801814
  800db1:	68 84 00 00 00       	push   $0x84
  800db6:	68 42 15 80 00       	push   $0x801542
  800dbb:	e8 49 03 00 00       	call   801109 <_panic>
  800dc0:	83 ec 04             	sub    $0x4,%esp
  800dc3:	53                   	push   %ebx
  800dc4:	56                   	push   %esi
  800dc5:	57                   	push   %edi
  800dc6:	e8 82 fd ff ff       	call   800b4d <sys_page_alloc>
  800dcb:	83 c4 10             	add    $0x10,%esp
  800dce:	85 c0                	test   %eax,%eax
  800dd0:	78 57                	js     800e29 <dup_or_share+0xcf>
  800dd2:	83 ec 0c             	sub    $0xc,%esp
  800dd5:	53                   	push   %ebx
  800dd6:	68 00 00 40 00       	push   $0x400000
  800ddb:	6a 00                	push   $0x0
  800ddd:	56                   	push   %esi
  800dde:	57                   	push   %edi
  800ddf:	e8 8d fd ff ff       	call   800b71 <sys_page_map>
  800de4:	83 c4 20             	add    $0x20,%esp
  800de7:	85 c0                	test   %eax,%eax
  800de9:	78 53                	js     800e3e <dup_or_share+0xe4>
  800deb:	83 ec 04             	sub    $0x4,%esp
  800dee:	68 00 10 00 00       	push   $0x1000
  800df3:	56                   	push   %esi
  800df4:	68 00 00 40 00       	push   $0x400000
  800df9:	e8 a5 fa ff ff       	call   8008a3 <memmove>
  800dfe:	83 c4 08             	add    $0x8,%esp
  800e01:	68 00 00 40 00       	push   $0x400000
  800e06:	6a 00                	push   $0x0
  800e08:	e8 8a fd ff ff       	call   800b97 <sys_page_unmap>
  800e0d:	83 c4 10             	add    $0x10,%esp
  800e10:	85 c0                	test   %eax,%eax
  800e12:	79 8f                	jns    800da3 <dup_or_share+0x49>
  800e14:	50                   	push   %eax
  800e15:	68 8c 15 80 00       	push   $0x80158c
  800e1a:	68 8d 00 00 00       	push   $0x8d
  800e1f:	68 42 15 80 00       	push   $0x801542
  800e24:	e8 e0 02 00 00       	call   801109 <_panic>
  800e29:	50                   	push   %eax
  800e2a:	68 34 18 80 00       	push   $0x801834
  800e2f:	68 88 00 00 00       	push   $0x88
  800e34:	68 42 15 80 00       	push   $0x801542
  800e39:	e8 cb 02 00 00       	call   801109 <_panic>
  800e3e:	50                   	push   %eax
  800e3f:	68 14 18 80 00       	push   $0x801814
  800e44:	68 8a 00 00 00       	push   $0x8a
  800e49:	68 42 15 80 00       	push   $0x801542
  800e4e:	e8 b6 02 00 00       	call   801109 <_panic>

00800e53 <pgfault>:
  800e53:	55                   	push   %ebp
  800e54:	89 e5                	mov    %esp,%ebp
  800e56:	53                   	push   %ebx
  800e57:	83 ec 08             	sub    $0x8,%esp
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	8b 18                	mov    (%eax),%ebx
  800e5f:	89 d8                	mov    %ebx,%eax
  800e61:	c1 e8 0c             	shr    $0xc,%eax
  800e64:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e6b:	6a 07                	push   $0x7
  800e6d:	68 00 f0 7f 00       	push   $0x7ff000
  800e72:	6a 00                	push   $0x0
  800e74:	e8 d4 fc ff ff       	call   800b4d <sys_page_alloc>
  800e79:	83 c4 10             	add    $0x10,%esp
  800e7c:	85 c0                	test   %eax,%eax
  800e7e:	78 51                	js     800ed1 <pgfault+0x7e>
  800e80:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800e86:	83 ec 04             	sub    $0x4,%esp
  800e89:	68 00 10 00 00       	push   $0x1000
  800e8e:	53                   	push   %ebx
  800e8f:	68 00 f0 7f 00       	push   $0x7ff000
  800e94:	e8 0a fa ff ff       	call   8008a3 <memmove>
  800e99:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800ea0:	53                   	push   %ebx
  800ea1:	6a 00                	push   $0x0
  800ea3:	68 00 f0 7f 00       	push   $0x7ff000
  800ea8:	6a 00                	push   $0x0
  800eaa:	e8 c2 fc ff ff       	call   800b71 <sys_page_map>
  800eaf:	83 c4 20             	add    $0x20,%esp
  800eb2:	85 c0                	test   %eax,%eax
  800eb4:	78 2d                	js     800ee3 <pgfault+0x90>
  800eb6:	83 ec 08             	sub    $0x8,%esp
  800eb9:	68 00 f0 7f 00       	push   $0x7ff000
  800ebe:	6a 00                	push   $0x0
  800ec0:	e8 d2 fc ff ff       	call   800b97 <sys_page_unmap>
  800ec5:	83 c4 10             	add    $0x10,%esp
  800ec8:	85 c0                	test   %eax,%eax
  800eca:	78 29                	js     800ef5 <pgfault+0xa2>
  800ecc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ecf:	c9                   	leave
  800ed0:	c3                   	ret
  800ed1:	50                   	push   %eax
  800ed2:	68 4d 15 80 00       	push   $0x80154d
  800ed7:	6a 27                	push   $0x27
  800ed9:	68 42 15 80 00       	push   $0x801542
  800ede:	e8 26 02 00 00       	call   801109 <_panic>
  800ee3:	50                   	push   %eax
  800ee4:	68 69 15 80 00       	push   $0x801569
  800ee9:	6a 2c                	push   $0x2c
  800eeb:	68 42 15 80 00       	push   $0x801542
  800ef0:	e8 14 02 00 00       	call   801109 <_panic>
  800ef5:	50                   	push   %eax
  800ef6:	68 83 15 80 00       	push   $0x801583
  800efb:	6a 2f                	push   $0x2f
  800efd:	68 42 15 80 00       	push   $0x801542
  800f02:	e8 02 02 00 00       	call   801109 <_panic>

00800f07 <fork_v0>:
  800f07:	55                   	push   %ebp
  800f08:	89 e5                	mov    %esp,%ebp
  800f0a:	56                   	push   %esi
  800f0b:	53                   	push   %ebx
  800f0c:	b8 07 00 00 00       	mov    $0x7,%eax
  800f11:	cd 30                	int    $0x30
  800f13:	89 c6                	mov    %eax,%esi
  800f15:	85 c0                	test   %eax,%eax
  800f17:	78 20                	js     800f39 <fork_v0+0x32>
  800f19:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f1e:	75 39                	jne    800f59 <fork_v0+0x52>
  800f20:	e8 dd fb ff ff       	call   800b02 <sys_getenvid>
  800f25:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f2a:	c1 e0 07             	shl    $0x7,%eax
  800f2d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f32:	a3 04 20 80 00       	mov    %eax,0x802004
  800f37:	eb 54                	jmp    800f8d <fork_v0+0x86>
  800f39:	50                   	push   %eax
  800f3a:	68 9f 15 80 00       	push   $0x80159f
  800f3f:	68 a2 00 00 00       	push   $0xa2
  800f44:	68 42 15 80 00       	push   $0x801542
  800f49:	e8 bb 01 00 00       	call   801109 <_panic>
  800f4e:	83 c3 01             	add    $0x1,%ebx
  800f51:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f57:	74 22                	je     800f7b <fork_v0+0x74>
  800f59:	89 d8                	mov    %ebx,%eax
  800f5b:	c1 e8 0a             	shr    $0xa,%eax
  800f5e:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f65:	f7 d0                	not    %eax
  800f67:	a8 05                	test   $0x5,%al
  800f69:	75 e3                	jne    800f4e <fork_v0+0x47>
  800f6b:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f70:	89 da                	mov    %ebx,%edx
  800f72:	89 f0                	mov    %esi,%eax
  800f74:	e8 e1 fd ff ff       	call   800d5a <dup_or_share>
  800f79:	eb d3                	jmp    800f4e <fork_v0+0x47>
  800f7b:	83 ec 08             	sub    $0x8,%esp
  800f7e:	6a 02                	push   $0x2
  800f80:	56                   	push   %esi
  800f81:	e8 34 fc ff ff       	call   800bba <sys_env_set_status>
  800f86:	83 c4 10             	add    $0x10,%esp
  800f89:	85 c0                	test   %eax,%eax
  800f8b:	78 09                	js     800f96 <fork_v0+0x8f>
  800f8d:	89 f0                	mov    %esi,%eax
  800f8f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f92:	5b                   	pop    %ebx
  800f93:	5e                   	pop    %esi
  800f94:	5d                   	pop    %ebp
  800f95:	c3                   	ret
  800f96:	50                   	push   %eax
  800f97:	68 af 15 80 00       	push   $0x8015af
  800f9c:	68 b8 00 00 00       	push   $0xb8
  800fa1:	68 42 15 80 00       	push   $0x801542
  800fa6:	e8 5e 01 00 00       	call   801109 <_panic>

00800fab <fork>:
  800fab:	55                   	push   %ebp
  800fac:	89 e5                	mov    %esp,%ebp
  800fae:	57                   	push   %edi
  800faf:	56                   	push   %esi
  800fb0:	53                   	push   %ebx
  800fb1:	83 ec 18             	sub    $0x18,%esp
  800fb4:	68 53 0e 80 00       	push   $0x800e53
  800fb9:	e8 91 01 00 00       	call   80114f <set_pgfault_handler>
  800fbe:	e8 3f fb ff ff       	call   800b02 <sys_getenvid>
  800fc3:	89 04 24             	mov    %eax,(%esp)
  800fc6:	e8 7c fc ff ff       	call   800c47 <sys_env_get_priority>
  800fcb:	89 c7                	mov    %eax,%edi
  800fcd:	b8 07 00 00 00       	mov    $0x7,%eax
  800fd2:	cd 30                	int    $0x30
  800fd4:	89 c6                	mov    %eax,%esi
  800fd6:	83 c4 10             	add    $0x10,%esp
  800fd9:	85 c0                	test   %eax,%eax
  800fdb:	78 35                	js     801012 <fork+0x67>
  800fdd:	bb 00 00 00 00       	mov    $0x0,%ebx
  800fe2:	75 56                	jne    80103a <fork+0x8f>
  800fe4:	e8 19 fb ff ff       	call   800b02 <sys_getenvid>
  800fe9:	25 ff 03 00 00       	and    $0x3ff,%eax
  800fee:	c1 e0 07             	shl    $0x7,%eax
  800ff1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800ff6:	a3 04 20 80 00       	mov    %eax,0x802004
  800ffb:	e8 02 fb ff ff       	call   800b02 <sys_getenvid>
  801000:	83 ec 08             	sub    $0x8,%esp
  801003:	57                   	push   %edi
  801004:	50                   	push   %eax
  801005:	e8 5f fc ff ff       	call   800c69 <sys_env_set_priority>
  80100a:	83 c4 10             	add    $0x10,%esp
  80100d:	e9 94 00 00 00       	jmp    8010a6 <fork+0xfb>
  801012:	50                   	push   %eax
  801013:	68 9f 15 80 00       	push   $0x80159f
  801018:	68 d5 00 00 00       	push   $0xd5
  80101d:	68 42 15 80 00       	push   $0x801542
  801022:	e8 e2 00 00 00       	call   801109 <_panic>
  801027:	83 c3 01             	add    $0x1,%ebx
  80102a:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801030:	74 32                	je     801064 <fork+0xb9>
  801032:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801038:	74 ed                	je     801027 <fork+0x7c>
  80103a:	89 d8                	mov    %ebx,%eax
  80103c:	c1 e8 0a             	shr    $0xa,%eax
  80103f:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801046:	f7 d0                	not    %eax
  801048:	a8 05                	test   $0x5,%al
  80104a:	75 db                	jne    801027 <fork+0x7c>
  80104c:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801053:	f7 d0                	not    %eax
  801055:	a8 05                	test   $0x5,%al
  801057:	75 ce                	jne    801027 <fork+0x7c>
  801059:	89 da                	mov    %ebx,%edx
  80105b:	89 f0                	mov    %esi,%eax
  80105d:	e8 2a fc ff ff       	call   800c8c <duppage>
  801062:	eb c3                	jmp    801027 <fork+0x7c>
  801064:	83 ec 04             	sub    $0x4,%esp
  801067:	6a 07                	push   $0x7
  801069:	68 00 f0 bf ee       	push   $0xeebff000
  80106e:	56                   	push   %esi
  80106f:	e8 d9 fa ff ff       	call   800b4d <sys_page_alloc>
  801074:	83 c4 10             	add    $0x10,%esp
  801077:	85 c0                	test   %eax,%eax
  801079:	78 35                	js     8010b0 <fork+0x105>
  80107b:	a1 04 20 80 00       	mov    0x802004,%eax
  801080:	8b 40 64             	mov    0x64(%eax),%eax
  801083:	83 ec 08             	sub    $0x8,%esp
  801086:	50                   	push   %eax
  801087:	56                   	push   %esi
  801088:	e8 50 fb ff ff       	call   800bdd <sys_env_set_pgfault_upcall>
  80108d:	83 c4 10             	add    $0x10,%esp
  801090:	85 c0                	test   %eax,%eax
  801092:	78 31                	js     8010c5 <fork+0x11a>
  801094:	83 ec 08             	sub    $0x8,%esp
  801097:	6a 02                	push   $0x2
  801099:	56                   	push   %esi
  80109a:	e8 1b fb ff ff       	call   800bba <sys_env_set_status>
  80109f:	83 c4 10             	add    $0x10,%esp
  8010a2:	85 c0                	test   %eax,%eax
  8010a4:	78 34                	js     8010da <fork+0x12f>
  8010a6:	89 f0                	mov    %esi,%eax
  8010a8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8010ab:	5b                   	pop    %ebx
  8010ac:	5e                   	pop    %esi
  8010ad:	5f                   	pop    %edi
  8010ae:	5d                   	pop    %ebp
  8010af:	c3                   	ret
  8010b0:	50                   	push   %eax
  8010b1:	68 58 18 80 00       	push   $0x801858
  8010b6:	68 f3 00 00 00       	push   $0xf3
  8010bb:	68 42 15 80 00       	push   $0x801542
  8010c0:	e8 44 00 00 00       	call   801109 <_panic>
  8010c5:	50                   	push   %eax
  8010c6:	68 84 18 80 00       	push   $0x801884
  8010cb:	68 f6 00 00 00       	push   $0xf6
  8010d0:	68 42 15 80 00       	push   $0x801542
  8010d5:	e8 2f 00 00 00       	call   801109 <_panic>
  8010da:	50                   	push   %eax
  8010db:	68 af 15 80 00       	push   $0x8015af
  8010e0:	68 f9 00 00 00       	push   $0xf9
  8010e5:	68 42 15 80 00       	push   $0x801542
  8010ea:	e8 1a 00 00 00       	call   801109 <_panic>

008010ef <sfork>:
  8010ef:	55                   	push   %ebp
  8010f0:	89 e5                	mov    %esp,%ebp
  8010f2:	83 ec 0c             	sub    $0xc,%esp
  8010f5:	68 c6 15 80 00       	push   $0x8015c6
  8010fa:	68 02 01 00 00       	push   $0x102
  8010ff:	68 42 15 80 00       	push   $0x801542
  801104:	e8 00 00 00 00       	call   801109 <_panic>

00801109 <_panic>:
  801109:	55                   	push   %ebp
  80110a:	89 e5                	mov    %esp,%ebp
  80110c:	56                   	push   %esi
  80110d:	53                   	push   %ebx
  80110e:	8d 5d 14             	lea    0x14(%ebp),%ebx
  801111:	8b 35 00 20 80 00    	mov    0x802000,%esi
  801117:	e8 e6 f9 ff ff       	call   800b02 <sys_getenvid>
  80111c:	83 ec 0c             	sub    $0xc,%esp
  80111f:	ff 75 0c             	push   0xc(%ebp)
  801122:	ff 75 08             	push   0x8(%ebp)
  801125:	56                   	push   %esi
  801126:	50                   	push   %eax
  801127:	68 b8 18 80 00       	push   $0x8018b8
  80112c:	e8 a3 f0 ff ff       	call   8001d4 <cprintf>
  801131:	83 c4 18             	add    $0x18,%esp
  801134:	53                   	push   %ebx
  801135:	ff 75 10             	push   0x10(%ebp)
  801138:	e8 46 f0 ff ff       	call   800183 <vcprintf>
  80113d:	c7 04 24 4f 14 80 00 	movl   $0x80144f,(%esp)
  801144:	e8 8b f0 ff ff       	call   8001d4 <cprintf>
  801149:	83 c4 10             	add    $0x10,%esp
  80114c:	cc                   	int3
  80114d:	eb fd                	jmp    80114c <_panic+0x43>

0080114f <set_pgfault_handler>:
  80114f:	55                   	push   %ebp
  801150:	89 e5                	mov    %esp,%ebp
  801152:	83 ec 08             	sub    $0x8,%esp
  801155:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  80115c:	74 0a                	je     801168 <set_pgfault_handler+0x19>
  80115e:	8b 45 08             	mov    0x8(%ebp),%eax
  801161:	a3 08 20 80 00       	mov    %eax,0x802008
  801166:	c9                   	leave
  801167:	c3                   	ret
  801168:	83 ec 04             	sub    $0x4,%esp
  80116b:	6a 07                	push   $0x7
  80116d:	68 00 f0 bf ee       	push   $0xeebff000
  801172:	6a 00                	push   $0x0
  801174:	e8 d4 f9 ff ff       	call   800b4d <sys_page_alloc>
  801179:	83 c4 10             	add    $0x10,%esp
  80117c:	85 c0                	test   %eax,%eax
  80117e:	78 e6                	js     801166 <set_pgfault_handler+0x17>
  801180:	83 ec 08             	sub    $0x8,%esp
  801183:	68 98 11 80 00       	push   $0x801198
  801188:	6a 00                	push   $0x0
  80118a:	e8 4e fa ff ff       	call   800bdd <sys_env_set_pgfault_upcall>
  80118f:	83 c4 10             	add    $0x10,%esp
  801192:	85 c0                	test   %eax,%eax
  801194:	79 c8                	jns    80115e <set_pgfault_handler+0xf>
  801196:	eb ce                	jmp    801166 <set_pgfault_handler+0x17>

00801198 <_pgfault_upcall>:
  801198:	54                   	push   %esp
  801199:	a1 08 20 80 00       	mov    0x802008,%eax
  80119e:	ff d0                	call   *%eax
  8011a0:	83 c4 04             	add    $0x4,%esp
  8011a3:	8b 44 24 28          	mov    0x28(%esp),%eax
  8011a7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8011ab:	83 eb 04             	sub    $0x4,%ebx
  8011ae:	89 03                	mov    %eax,(%ebx)
  8011b0:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  8011b4:	58                   	pop    %eax
  8011b5:	58                   	pop    %eax
  8011b6:	61                   	popa
  8011b7:	83 c4 04             	add    $0x4,%esp
  8011ba:	9d                   	popf
  8011bb:	5c                   	pop    %esp
  8011bc:	c3                   	ret
  8011bd:	66 90                	xchg   %ax,%ax
  8011bf:	90                   	nop

008011c0 <__udivdi3>:
  8011c0:	f3 0f 1e fb          	endbr32
  8011c4:	55                   	push   %ebp
  8011c5:	89 e5                	mov    %esp,%ebp
  8011c7:	57                   	push   %edi
  8011c8:	56                   	push   %esi
  8011c9:	53                   	push   %ebx
  8011ca:	83 ec 1c             	sub    $0x1c,%esp
  8011cd:	8b 7d 08             	mov    0x8(%ebp),%edi
  8011d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8011d6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8011d9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8011dc:	85 c0                	test   %eax,%eax
  8011de:	75 20                	jne    801200 <__udivdi3+0x40>
  8011e0:	39 de                	cmp    %ebx,%esi
  8011e2:	73 54                	jae    801238 <__udivdi3+0x78>
  8011e4:	89 f8                	mov    %edi,%eax
  8011e6:	31 ff                	xor    %edi,%edi
  8011e8:	89 f2                	mov    %esi,%edx
  8011ea:	f7 f3                	div    %ebx
  8011ec:	89 fa                	mov    %edi,%edx
  8011ee:	83 c4 1c             	add    $0x1c,%esp
  8011f1:	5b                   	pop    %ebx
  8011f2:	5e                   	pop    %esi
  8011f3:	5f                   	pop    %edi
  8011f4:	5d                   	pop    %ebp
  8011f5:	c3                   	ret
  8011f6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8011fd:	00 
  8011fe:	66 90                	xchg   %ax,%ax
  801200:	39 c6                	cmp    %eax,%esi
  801202:	73 14                	jae    801218 <__udivdi3+0x58>
  801204:	31 ff                	xor    %edi,%edi
  801206:	31 c0                	xor    %eax,%eax
  801208:	89 fa                	mov    %edi,%edx
  80120a:	83 c4 1c             	add    $0x1c,%esp
  80120d:	5b                   	pop    %ebx
  80120e:	5e                   	pop    %esi
  80120f:	5f                   	pop    %edi
  801210:	5d                   	pop    %ebp
  801211:	c3                   	ret
  801212:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801218:	0f bd f8             	bsr    %eax,%edi
  80121b:	83 f7 1f             	xor    $0x1f,%edi
  80121e:	75 48                	jne    801268 <__udivdi3+0xa8>
  801220:	39 f0                	cmp    %esi,%eax
  801222:	72 07                	jb     80122b <__udivdi3+0x6b>
  801224:	31 c0                	xor    %eax,%eax
  801226:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801229:	72 dd                	jb     801208 <__udivdi3+0x48>
  80122b:	b8 01 00 00 00       	mov    $0x1,%eax
  801230:	eb d6                	jmp    801208 <__udivdi3+0x48>
  801232:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801238:	89 d9                	mov    %ebx,%ecx
  80123a:	85 db                	test   %ebx,%ebx
  80123c:	75 0b                	jne    801249 <__udivdi3+0x89>
  80123e:	b8 01 00 00 00       	mov    $0x1,%eax
  801243:	31 d2                	xor    %edx,%edx
  801245:	f7 f3                	div    %ebx
  801247:	89 c1                	mov    %eax,%ecx
  801249:	31 d2                	xor    %edx,%edx
  80124b:	89 f0                	mov    %esi,%eax
  80124d:	f7 f1                	div    %ecx
  80124f:	89 c6                	mov    %eax,%esi
  801251:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801254:	89 f7                	mov    %esi,%edi
  801256:	f7 f1                	div    %ecx
  801258:	89 fa                	mov    %edi,%edx
  80125a:	83 c4 1c             	add    $0x1c,%esp
  80125d:	5b                   	pop    %ebx
  80125e:	5e                   	pop    %esi
  80125f:	5f                   	pop    %edi
  801260:	5d                   	pop    %ebp
  801261:	c3                   	ret
  801262:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801268:	89 f9                	mov    %edi,%ecx
  80126a:	ba 20 00 00 00       	mov    $0x20,%edx
  80126f:	29 fa                	sub    %edi,%edx
  801271:	d3 e0                	shl    %cl,%eax
  801273:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801276:	89 d1                	mov    %edx,%ecx
  801278:	89 d8                	mov    %ebx,%eax
  80127a:	d3 e8                	shr    %cl,%eax
  80127c:	89 c1                	mov    %eax,%ecx
  80127e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801281:	09 c1                	or     %eax,%ecx
  801283:	89 f0                	mov    %esi,%eax
  801285:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801288:	89 f9                	mov    %edi,%ecx
  80128a:	d3 e3                	shl    %cl,%ebx
  80128c:	89 d1                	mov    %edx,%ecx
  80128e:	d3 e8                	shr    %cl,%eax
  801290:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801293:	89 f9                	mov    %edi,%ecx
  801295:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801298:	d3 e6                	shl    %cl,%esi
  80129a:	89 d1                	mov    %edx,%ecx
  80129c:	d3 eb                	shr    %cl,%ebx
  80129e:	09 f3                	or     %esi,%ebx
  8012a0:	89 c6                	mov    %eax,%esi
  8012a2:	89 f2                	mov    %esi,%edx
  8012a4:	89 d8                	mov    %ebx,%eax
  8012a6:	f7 75 e0             	divl   -0x20(%ebp)
  8012a9:	89 d6                	mov    %edx,%esi
  8012ab:	89 c3                	mov    %eax,%ebx
  8012ad:	f7 65 dc             	mull   -0x24(%ebp)
  8012b0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8012b3:	39 d6                	cmp    %edx,%esi
  8012b5:	72 21                	jb     8012d8 <__udivdi3+0x118>
  8012b7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8012ba:	89 f9                	mov    %edi,%ecx
  8012bc:	d3 e2                	shl    %cl,%edx
  8012be:	39 c2                	cmp    %eax,%edx
  8012c0:	73 07                	jae    8012c9 <__udivdi3+0x109>
  8012c2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8012c5:	39 d6                	cmp    %edx,%esi
  8012c7:	74 0f                	je     8012d8 <__udivdi3+0x118>
  8012c9:	89 d8                	mov    %ebx,%eax
  8012cb:	31 ff                	xor    %edi,%edi
  8012cd:	e9 36 ff ff ff       	jmp    801208 <__udivdi3+0x48>
  8012d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012d8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8012db:	31 ff                	xor    %edi,%edi
  8012dd:	e9 26 ff ff ff       	jmp    801208 <__udivdi3+0x48>
  8012e2:	66 90                	xchg   %ax,%ax
  8012e4:	66 90                	xchg   %ax,%ax
  8012e6:	66 90                	xchg   %ax,%ax
  8012e8:	66 90                	xchg   %ax,%ax
  8012ea:	66 90                	xchg   %ax,%ax
  8012ec:	66 90                	xchg   %ax,%ax
  8012ee:	66 90                	xchg   %ax,%ax

008012f0 <__umoddi3>:
  8012f0:	f3 0f 1e fb          	endbr32
  8012f4:	55                   	push   %ebp
  8012f5:	89 e5                	mov    %esp,%ebp
  8012f7:	57                   	push   %edi
  8012f8:	56                   	push   %esi
  8012f9:	53                   	push   %ebx
  8012fa:	83 ec 2c             	sub    $0x2c,%esp
  8012fd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  801300:	8b 45 14             	mov    0x14(%ebp),%eax
  801303:	8b 75 08             	mov    0x8(%ebp),%esi
  801306:	8b 7d 10             	mov    0x10(%ebp),%edi
  801309:	89 da                	mov    %ebx,%edx
  80130b:	85 c0                	test   %eax,%eax
  80130d:	75 19                	jne    801328 <__umoddi3+0x38>
  80130f:	39 fb                	cmp    %edi,%ebx
  801311:	73 5d                	jae    801370 <__umoddi3+0x80>
  801313:	89 f0                	mov    %esi,%eax
  801315:	f7 f7                	div    %edi
  801317:	89 d0                	mov    %edx,%eax
  801319:	31 d2                	xor    %edx,%edx
  80131b:	83 c4 2c             	add    $0x2c,%esp
  80131e:	5b                   	pop    %ebx
  80131f:	5e                   	pop    %esi
  801320:	5f                   	pop    %edi
  801321:	5d                   	pop    %ebp
  801322:	c3                   	ret
  801323:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801328:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80132b:	39 c3                	cmp    %eax,%ebx
  80132d:	73 11                	jae    801340 <__umoddi3+0x50>
  80132f:	89 f0                	mov    %esi,%eax
  801331:	83 c4 2c             	add    $0x2c,%esp
  801334:	5b                   	pop    %ebx
  801335:	5e                   	pop    %esi
  801336:	5f                   	pop    %edi
  801337:	5d                   	pop    %ebp
  801338:	c3                   	ret
  801339:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801340:	0f bd c8             	bsr    %eax,%ecx
  801343:	83 f1 1f             	xor    $0x1f,%ecx
  801346:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801349:	75 45                	jne    801390 <__umoddi3+0xa0>
  80134b:	39 d8                	cmp    %ebx,%eax
  80134d:	0f 82 d5 00 00 00    	jb     801428 <__umoddi3+0x138>
  801353:	39 fe                	cmp    %edi,%esi
  801355:	0f 83 cd 00 00 00    	jae    801428 <__umoddi3+0x138>
  80135b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80135e:	83 c4 2c             	add    $0x2c,%esp
  801361:	5b                   	pop    %ebx
  801362:	5e                   	pop    %esi
  801363:	5f                   	pop    %edi
  801364:	5d                   	pop    %ebp
  801365:	c3                   	ret
  801366:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80136d:	00 
  80136e:	66 90                	xchg   %ax,%ax
  801370:	89 f9                	mov    %edi,%ecx
  801372:	85 ff                	test   %edi,%edi
  801374:	75 0b                	jne    801381 <__umoddi3+0x91>
  801376:	b8 01 00 00 00       	mov    $0x1,%eax
  80137b:	31 d2                	xor    %edx,%edx
  80137d:	f7 f7                	div    %edi
  80137f:	89 c1                	mov    %eax,%ecx
  801381:	89 d8                	mov    %ebx,%eax
  801383:	31 d2                	xor    %edx,%edx
  801385:	f7 f1                	div    %ecx
  801387:	89 f0                	mov    %esi,%eax
  801389:	f7 f1                	div    %ecx
  80138b:	eb 8a                	jmp    801317 <__umoddi3+0x27>
  80138d:	8d 76 00             	lea    0x0(%esi),%esi
  801390:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801393:	ba 20 00 00 00       	mov    $0x20,%edx
  801398:	29 ca                	sub    %ecx,%edx
  80139a:	d3 e0                	shl    %cl,%eax
  80139c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80139f:	89 d1                	mov    %edx,%ecx
  8013a1:	89 f8                	mov    %edi,%eax
  8013a3:	d3 e8                	shr    %cl,%eax
  8013a5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8013a8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013ac:	89 c2                	mov    %eax,%edx
  8013ae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8013b1:	d3 e7                	shl    %cl,%edi
  8013b3:	09 c2                	or     %eax,%edx
  8013b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013b8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  8013bb:	89 f7                	mov    %esi,%edi
  8013bd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8013c0:	89 da                	mov    %ebx,%edx
  8013c2:	89 c1                	mov    %eax,%ecx
  8013c4:	d3 ea                	shr    %cl,%edx
  8013c6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013ca:	d3 e3                	shl    %cl,%ebx
  8013cc:	89 c1                	mov    %eax,%ecx
  8013ce:	d3 ef                	shr    %cl,%edi
  8013d0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8013d4:	89 f8                	mov    %edi,%eax
  8013d6:	d3 e6                	shl    %cl,%esi
  8013d8:	09 d8                	or     %ebx,%eax
  8013da:	f7 75 dc             	divl   -0x24(%ebp)
  8013dd:	89 d3                	mov    %edx,%ebx
  8013df:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  8013e2:	89 f7                	mov    %esi,%edi
  8013e4:	f7 65 d8             	mull   -0x28(%ebp)
  8013e7:	89 c6                	mov    %eax,%esi
  8013e9:	89 d1                	mov    %edx,%ecx
  8013eb:	39 d3                	cmp    %edx,%ebx
  8013ed:	72 06                	jb     8013f5 <__umoddi3+0x105>
  8013ef:	75 0e                	jne    8013ff <__umoddi3+0x10f>
  8013f1:	39 c7                	cmp    %eax,%edi
  8013f3:	73 0a                	jae    8013ff <__umoddi3+0x10f>
  8013f5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  8013f8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  8013fb:	89 d1                	mov    %edx,%ecx
  8013fd:	89 c6                	mov    %eax,%esi
  8013ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801402:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801405:	29 f0                	sub    %esi,%eax
  801407:	19 cb                	sbb    %ecx,%ebx
  801409:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80140d:	89 da                	mov    %ebx,%edx
  80140f:	d3 e2                	shl    %cl,%edx
  801411:	89 f9                	mov    %edi,%ecx
  801413:	d3 e8                	shr    %cl,%eax
  801415:	d3 eb                	shr    %cl,%ebx
  801417:	09 d0                	or     %edx,%eax
  801419:	89 da                	mov    %ebx,%edx
  80141b:	83 c4 2c             	add    $0x2c,%esp
  80141e:	5b                   	pop    %ebx
  80141f:	5e                   	pop    %esi
  801420:	5f                   	pop    %edi
  801421:	5d                   	pop    %ebp
  801422:	c3                   	ret
  801423:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801428:	89 da                	mov    %ebx,%edx
  80142a:	29 fe                	sub    %edi,%esi
  80142c:	19 c2                	sbb    %eax,%edx
  80142e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801431:	e9 25 ff ff ff       	jmp    80135b <__umoddi3+0x6b>
