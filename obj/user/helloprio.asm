
obj/user/helloprio:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 a0 00 00 00       	call   8000d1 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	53                   	push   %ebx
  800037:	83 ec 04             	sub    $0x4,%esp
  80003a:	e8 5a 0f 00 00       	call   800f99 <fork>
  80003f:	85 c0                	test   %eax,%eax
  800041:	78 4f                	js     800092 <umain+0x5f>
  800043:	75 5f                	jne    8000a4 <umain+0x71>
  800045:	e8 a6 0a 00 00       	call   800af0 <sys_getenvid>
  80004a:	89 c3                	mov    %eax,%ebx
  80004c:	83 ec 0c             	sub    $0xc,%esp
  80004f:	50                   	push   %eax
  800050:	e8 e0 0b 00 00       	call   800c35 <sys_env_get_priority>
  800055:	83 c4 08             	add    $0x8,%esp
  800058:	05 e8 03 00 00       	add    $0x3e8,%eax
  80005d:	50                   	push   %eax
  80005e:	53                   	push   %ebx
  80005f:	e8 f3 0b 00 00       	call   800c57 <sys_env_set_priority>
  800064:	83 c4 10             	add    $0x10,%esp
  800067:	bb f4 01 00 00       	mov    $0x1f4,%ebx
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	53                   	push   %ebx
  800070:	68 4c 14 80 00       	push   $0x80144c
  800075:	e8 48 01 00 00       	call   8001c2 <cprintf>
  80007a:	e8 95 0a 00 00       	call   800b14 <sys_yield>
  80007f:	83 c3 01             	add    $0x1,%ebx
  800082:	83 c4 10             	add    $0x10,%esp
  800085:	81 fb e8 03 00 00    	cmp    $0x3e8,%ebx
  80008b:	75 df                	jne    80006c <umain+0x39>
  80008d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800090:	c9                   	leave
  800091:	c3                   	ret
  800092:	83 ec 0c             	sub    $0xc,%esp
  800095:	68 40 14 80 00       	push   $0x801440
  80009a:	e8 23 01 00 00       	call   8001c2 <cprintf>
  80009f:	83 c4 10             	add    $0x10,%esp
  8000a2:	eb e9                	jmp    80008d <umain+0x5a>
  8000a4:	e8 47 0a 00 00       	call   800af0 <sys_getenvid>
  8000a9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8000ae:	83 ec 08             	sub    $0x8,%esp
  8000b1:	53                   	push   %ebx
  8000b2:	68 5f 14 80 00       	push   $0x80145f
  8000b7:	e8 06 01 00 00       	call   8001c2 <cprintf>
  8000bc:	e8 53 0a 00 00       	call   800b14 <sys_yield>
  8000c1:	83 c3 01             	add    $0x1,%ebx
  8000c4:	83 c4 10             	add    $0x10,%esp
  8000c7:	81 fb f4 01 00 00    	cmp    $0x1f4,%ebx
  8000cd:	75 df                	jne    8000ae <umain+0x7b>
  8000cf:	eb bc                	jmp    80008d <umain+0x5a>

008000d1 <libmain>:
  8000d1:	55                   	push   %ebp
  8000d2:	89 e5                	mov    %esp,%ebp
  8000d4:	56                   	push   %esi
  8000d5:	53                   	push   %ebx
  8000d6:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8000d9:	8b 75 0c             	mov    0xc(%ebp),%esi
  8000dc:	e8 0f 0a 00 00       	call   800af0 <sys_getenvid>
  8000e1:	85 c0                	test   %eax,%eax
  8000e3:	78 12                	js     8000f7 <libmain+0x26>
  8000e5:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000ea:	c1 e0 07             	shl    $0x7,%eax
  8000ed:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f2:	a3 04 20 80 00       	mov    %eax,0x802004
  8000f7:	85 db                	test   %ebx,%ebx
  8000f9:	7e 07                	jle    800102 <libmain+0x31>
  8000fb:	8b 06                	mov    (%esi),%eax
  8000fd:	a3 00 20 80 00       	mov    %eax,0x802000
  800102:	83 ec 08             	sub    $0x8,%esp
  800105:	56                   	push   %esi
  800106:	53                   	push   %ebx
  800107:	e8 27 ff ff ff       	call   800033 <umain>
  80010c:	e8 0a 00 00 00       	call   80011b <exit>
  800111:	83 c4 10             	add    $0x10,%esp
  800114:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800117:	5b                   	pop    %ebx
  800118:	5e                   	pop    %esi
  800119:	5d                   	pop    %ebp
  80011a:	c3                   	ret

0080011b <exit>:
  80011b:	55                   	push   %ebp
  80011c:	89 e5                	mov    %esp,%ebp
  80011e:	83 ec 14             	sub    $0x14,%esp
  800121:	6a 00                	push   $0x0
  800123:	e8 a6 09 00 00       	call   800ace <sys_env_destroy>
  800128:	83 c4 10             	add    $0x10,%esp
  80012b:	c9                   	leave
  80012c:	c3                   	ret

0080012d <putch>:
  80012d:	55                   	push   %ebp
  80012e:	89 e5                	mov    %esp,%ebp
  800130:	53                   	push   %ebx
  800131:	83 ec 04             	sub    $0x4,%esp
  800134:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800137:	8b 13                	mov    (%ebx),%edx
  800139:	8d 42 01             	lea    0x1(%edx),%eax
  80013c:	89 03                	mov    %eax,(%ebx)
  80013e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800141:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800145:	3d ff 00 00 00       	cmp    $0xff,%eax
  80014a:	74 09                	je     800155 <putch+0x28>
  80014c:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800150:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800153:	c9                   	leave
  800154:	c3                   	ret
  800155:	83 ec 08             	sub    $0x8,%esp
  800158:	68 ff 00 00 00       	push   $0xff
  80015d:	8d 43 08             	lea    0x8(%ebx),%eax
  800160:	50                   	push   %eax
  800161:	e8 1e 09 00 00       	call   800a84 <sys_cputs>
  800166:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80016c:	83 c4 10             	add    $0x10,%esp
  80016f:	eb db                	jmp    80014c <putch+0x1f>

00800171 <vcprintf>:
  800171:	55                   	push   %ebp
  800172:	89 e5                	mov    %esp,%ebp
  800174:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80017a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800181:	00 00 00 
  800184:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80018b:	00 00 00 
  80018e:	ff 75 0c             	push   0xc(%ebp)
  800191:	ff 75 08             	push   0x8(%ebp)
  800194:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80019a:	50                   	push   %eax
  80019b:	68 2d 01 80 00       	push   $0x80012d
  8001a0:	e8 74 01 00 00       	call   800319 <vprintfmt>
  8001a5:	83 c4 08             	add    $0x8,%esp
  8001a8:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001ae:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001b4:	50                   	push   %eax
  8001b5:	e8 ca 08 00 00       	call   800a84 <sys_cputs>
  8001ba:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001c0:	c9                   	leave
  8001c1:	c3                   	ret

008001c2 <cprintf>:
  8001c2:	55                   	push   %ebp
  8001c3:	89 e5                	mov    %esp,%ebp
  8001c5:	83 ec 10             	sub    $0x10,%esp
  8001c8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001cb:	50                   	push   %eax
  8001cc:	ff 75 08             	push   0x8(%ebp)
  8001cf:	e8 9d ff ff ff       	call   800171 <vcprintf>
  8001d4:	c9                   	leave
  8001d5:	c3                   	ret

008001d6 <printnum>:
  8001d6:	55                   	push   %ebp
  8001d7:	89 e5                	mov    %esp,%ebp
  8001d9:	57                   	push   %edi
  8001da:	56                   	push   %esi
  8001db:	53                   	push   %ebx
  8001dc:	83 ec 1c             	sub    $0x1c,%esp
  8001df:	89 c7                	mov    %eax,%edi
  8001e1:	89 d6                	mov    %edx,%esi
  8001e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8001e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001e9:	89 d1                	mov    %edx,%ecx
  8001eb:	89 c2                	mov    %eax,%edx
  8001ed:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8001f0:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8001f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8001f6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8001f9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8001fc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800203:	39 c2                	cmp    %eax,%edx
  800205:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800208:	72 3e                	jb     800248 <printnum+0x72>
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	ff 75 18             	push   0x18(%ebp)
  800210:	83 eb 01             	sub    $0x1,%ebx
  800213:	53                   	push   %ebx
  800214:	50                   	push   %eax
  800215:	83 ec 08             	sub    $0x8,%esp
  800218:	ff 75 e4             	push   -0x1c(%ebp)
  80021b:	ff 75 e0             	push   -0x20(%ebp)
  80021e:	ff 75 dc             	push   -0x24(%ebp)
  800221:	ff 75 d8             	push   -0x28(%ebp)
  800224:	e8 87 0f 00 00       	call   8011b0 <__udivdi3>
  800229:	83 c4 18             	add    $0x18,%esp
  80022c:	52                   	push   %edx
  80022d:	50                   	push   %eax
  80022e:	89 f2                	mov    %esi,%edx
  800230:	89 f8                	mov    %edi,%eax
  800232:	e8 9f ff ff ff       	call   8001d6 <printnum>
  800237:	83 c4 20             	add    $0x20,%esp
  80023a:	eb 13                	jmp    80024f <printnum+0x79>
  80023c:	83 ec 08             	sub    $0x8,%esp
  80023f:	56                   	push   %esi
  800240:	ff 75 18             	push   0x18(%ebp)
  800243:	ff d7                	call   *%edi
  800245:	83 c4 10             	add    $0x10,%esp
  800248:	83 eb 01             	sub    $0x1,%ebx
  80024b:	85 db                	test   %ebx,%ebx
  80024d:	7f ed                	jg     80023c <printnum+0x66>
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	56                   	push   %esi
  800253:	83 ec 04             	sub    $0x4,%esp
  800256:	ff 75 e4             	push   -0x1c(%ebp)
  800259:	ff 75 e0             	push   -0x20(%ebp)
  80025c:	ff 75 dc             	push   -0x24(%ebp)
  80025f:	ff 75 d8             	push   -0x28(%ebp)
  800262:	e8 79 10 00 00       	call   8012e0 <__umoddi3>
  800267:	83 c4 14             	add    $0x14,%esp
  80026a:	0f be 80 7d 14 80 00 	movsbl 0x80147d(%eax),%eax
  800271:	50                   	push   %eax
  800272:	ff d7                	call   *%edi
  800274:	83 c4 10             	add    $0x10,%esp
  800277:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80027a:	5b                   	pop    %ebx
  80027b:	5e                   	pop    %esi
  80027c:	5f                   	pop    %edi
  80027d:	5d                   	pop    %ebp
  80027e:	c3                   	ret

0080027f <getuint>:
  80027f:	83 fa 01             	cmp    $0x1,%edx
  800282:	7f 13                	jg     800297 <getuint+0x18>
  800284:	85 d2                	test   %edx,%edx
  800286:	74 1c                	je     8002a4 <getuint+0x25>
  800288:	8b 10                	mov    (%eax),%edx
  80028a:	8d 4a 04             	lea    0x4(%edx),%ecx
  80028d:	89 08                	mov    %ecx,(%eax)
  80028f:	8b 02                	mov    (%edx),%eax
  800291:	ba 00 00 00 00       	mov    $0x0,%edx
  800296:	c3                   	ret
  800297:	8b 10                	mov    (%eax),%edx
  800299:	8d 4a 08             	lea    0x8(%edx),%ecx
  80029c:	89 08                	mov    %ecx,(%eax)
  80029e:	8b 02                	mov    (%edx),%eax
  8002a0:	8b 52 04             	mov    0x4(%edx),%edx
  8002a3:	c3                   	ret
  8002a4:	8b 10                	mov    (%eax),%edx
  8002a6:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002a9:	89 08                	mov    %ecx,(%eax)
  8002ab:	8b 02                	mov    (%edx),%eax
  8002ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8002b2:	c3                   	ret

008002b3 <getint>:
  8002b3:	83 fa 01             	cmp    $0x1,%edx
  8002b6:	7f 0f                	jg     8002c7 <getint+0x14>
  8002b8:	85 d2                	test   %edx,%edx
  8002ba:	74 18                	je     8002d4 <getint+0x21>
  8002bc:	8b 10                	mov    (%eax),%edx
  8002be:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002c1:	89 08                	mov    %ecx,(%eax)
  8002c3:	8b 02                	mov    (%edx),%eax
  8002c5:	99                   	cltd
  8002c6:	c3                   	ret
  8002c7:	8b 10                	mov    (%eax),%edx
  8002c9:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002cc:	89 08                	mov    %ecx,(%eax)
  8002ce:	8b 02                	mov    (%edx),%eax
  8002d0:	8b 52 04             	mov    0x4(%edx),%edx
  8002d3:	c3                   	ret
  8002d4:	8b 10                	mov    (%eax),%edx
  8002d6:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002d9:	89 08                	mov    %ecx,(%eax)
  8002db:	8b 02                	mov    (%edx),%eax
  8002dd:	99                   	cltd
  8002de:	c3                   	ret

008002df <sprintputch>:
  8002df:	55                   	push   %ebp
  8002e0:	89 e5                	mov    %esp,%ebp
  8002e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002e5:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8002e9:	8b 10                	mov    (%eax),%edx
  8002eb:	3b 50 04             	cmp    0x4(%eax),%edx
  8002ee:	73 0a                	jae    8002fa <sprintputch+0x1b>
  8002f0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8002f3:	89 08                	mov    %ecx,(%eax)
  8002f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f8:	88 02                	mov    %al,(%edx)
  8002fa:	5d                   	pop    %ebp
  8002fb:	c3                   	ret

008002fc <printfmt>:
  8002fc:	55                   	push   %ebp
  8002fd:	89 e5                	mov    %esp,%ebp
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	8d 45 14             	lea    0x14(%ebp),%eax
  800305:	50                   	push   %eax
  800306:	ff 75 10             	push   0x10(%ebp)
  800309:	ff 75 0c             	push   0xc(%ebp)
  80030c:	ff 75 08             	push   0x8(%ebp)
  80030f:	e8 05 00 00 00       	call   800319 <vprintfmt>
  800314:	83 c4 10             	add    $0x10,%esp
  800317:	c9                   	leave
  800318:	c3                   	ret

00800319 <vprintfmt>:
  800319:	55                   	push   %ebp
  80031a:	89 e5                	mov    %esp,%ebp
  80031c:	57                   	push   %edi
  80031d:	56                   	push   %esi
  80031e:	53                   	push   %ebx
  80031f:	83 ec 2c             	sub    $0x2c,%esp
  800322:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800325:	8b 75 0c             	mov    0xc(%ebp),%esi
  800328:	8b 7d 10             	mov    0x10(%ebp),%edi
  80032b:	eb 0a                	jmp    800337 <vprintfmt+0x1e>
  80032d:	83 ec 08             	sub    $0x8,%esp
  800330:	56                   	push   %esi
  800331:	50                   	push   %eax
  800332:	ff d3                	call   *%ebx
  800334:	83 c4 10             	add    $0x10,%esp
  800337:	83 c7 01             	add    $0x1,%edi
  80033a:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80033e:	83 f8 25             	cmp    $0x25,%eax
  800341:	74 0c                	je     80034f <vprintfmt+0x36>
  800343:	85 c0                	test   %eax,%eax
  800345:	75 e6                	jne    80032d <vprintfmt+0x14>
  800347:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80034a:	5b                   	pop    %ebx
  80034b:	5e                   	pop    %esi
  80034c:	5f                   	pop    %edi
  80034d:	5d                   	pop    %ebp
  80034e:	c3                   	ret
  80034f:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800353:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80035a:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800361:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800368:	b9 00 00 00 00       	mov    $0x0,%ecx
  80036d:	8d 47 01             	lea    0x1(%edi),%eax
  800370:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800373:	0f b6 17             	movzbl (%edi),%edx
  800376:	8d 42 dd             	lea    -0x23(%edx),%eax
  800379:	3c 55                	cmp    $0x55,%al
  80037b:	0f 87 c3 02 00 00    	ja     800644 <vprintfmt+0x32b>
  800381:	0f b6 c0             	movzbl %al,%eax
  800384:	ff 24 85 00 16 80 00 	jmp    *0x801600(,%eax,4)
  80038b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80038e:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800392:	eb d9                	jmp    80036d <vprintfmt+0x54>
  800394:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800397:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80039b:	eb d0                	jmp    80036d <vprintfmt+0x54>
  80039d:	0f b6 d2             	movzbl %dl,%edx
  8003a0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8003a8:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003ab:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003ae:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003b2:	0f be 17             	movsbl (%edi),%edx
  8003b5:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003b8:	83 f9 09             	cmp    $0x9,%ecx
  8003bb:	77 52                	ja     80040f <vprintfmt+0xf6>
  8003bd:	83 c7 01             	add    $0x1,%edi
  8003c0:	eb e9                	jmp    8003ab <vprintfmt+0x92>
  8003c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8003c5:	8d 50 04             	lea    0x4(%eax),%edx
  8003c8:	89 55 14             	mov    %edx,0x14(%ebp)
  8003cb:	8b 00                	mov    (%eax),%eax
  8003cd:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8003d0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003d3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8003d7:	79 94                	jns    80036d <vprintfmt+0x54>
  8003d9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003df:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8003e6:	eb 85                	jmp    80036d <vprintfmt+0x54>
  8003e8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003eb:	85 d2                	test   %edx,%edx
  8003ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8003f2:	0f 49 c2             	cmovns %edx,%eax
  8003f5:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003f8:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003fb:	e9 6d ff ff ff       	jmp    80036d <vprintfmt+0x54>
  800400:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800403:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80040a:	e9 5e ff ff ff       	jmp    80036d <vprintfmt+0x54>
  80040f:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800412:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800415:	eb bc                	jmp    8003d3 <vprintfmt+0xba>
  800417:	83 c1 01             	add    $0x1,%ecx
  80041a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80041d:	e9 4b ff ff ff       	jmp    80036d <vprintfmt+0x54>
  800422:	8b 45 14             	mov    0x14(%ebp),%eax
  800425:	8d 50 04             	lea    0x4(%eax),%edx
  800428:	89 55 14             	mov    %edx,0x14(%ebp)
  80042b:	83 ec 08             	sub    $0x8,%esp
  80042e:	56                   	push   %esi
  80042f:	ff 30                	push   (%eax)
  800431:	ff d3                	call   *%ebx
  800433:	83 c4 10             	add    $0x10,%esp
  800436:	e9 a0 01 00 00       	jmp    8005db <vprintfmt+0x2c2>
  80043b:	8b 45 14             	mov    0x14(%ebp),%eax
  80043e:	8d 50 04             	lea    0x4(%eax),%edx
  800441:	89 55 14             	mov    %edx,0x14(%ebp)
  800444:	8b 10                	mov    (%eax),%edx
  800446:	89 d0                	mov    %edx,%eax
  800448:	f7 d8                	neg    %eax
  80044a:	0f 48 c2             	cmovs  %edx,%eax
  80044d:	83 f8 08             	cmp    $0x8,%eax
  800450:	7f 20                	jg     800472 <vprintfmt+0x159>
  800452:	8b 14 85 60 17 80 00 	mov    0x801760(,%eax,4),%edx
  800459:	85 d2                	test   %edx,%edx
  80045b:	74 15                	je     800472 <vprintfmt+0x159>
  80045d:	52                   	push   %edx
  80045e:	68 9e 14 80 00       	push   $0x80149e
  800463:	56                   	push   %esi
  800464:	53                   	push   %ebx
  800465:	e8 92 fe ff ff       	call   8002fc <printfmt>
  80046a:	83 c4 10             	add    $0x10,%esp
  80046d:	e9 69 01 00 00       	jmp    8005db <vprintfmt+0x2c2>
  800472:	50                   	push   %eax
  800473:	68 95 14 80 00       	push   $0x801495
  800478:	56                   	push   %esi
  800479:	53                   	push   %ebx
  80047a:	e8 7d fe ff ff       	call   8002fc <printfmt>
  80047f:	83 c4 10             	add    $0x10,%esp
  800482:	e9 54 01 00 00       	jmp    8005db <vprintfmt+0x2c2>
  800487:	8b 45 14             	mov    0x14(%ebp),%eax
  80048a:	8d 50 04             	lea    0x4(%eax),%edx
  80048d:	89 55 14             	mov    %edx,0x14(%ebp)
  800490:	8b 08                	mov    (%eax),%ecx
  800492:	85 c9                	test   %ecx,%ecx
  800494:	b8 8e 14 80 00       	mov    $0x80148e,%eax
  800499:	0f 45 c1             	cmovne %ecx,%eax
  80049c:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80049f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004a3:	7e 06                	jle    8004ab <vprintfmt+0x192>
  8004a5:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004a9:	75 0b                	jne    8004b6 <vprintfmt+0x19d>
  8004ab:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004ae:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004b1:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004b4:	eb 5c                	jmp    800512 <vprintfmt+0x1f9>
  8004b6:	83 ec 08             	sub    $0x8,%esp
  8004b9:	ff 75 d0             	push   -0x30(%ebp)
  8004bc:	ff 75 cc             	push   -0x34(%ebp)
  8004bf:	e8 20 02 00 00       	call   8006e4 <strnlen>
  8004c4:	89 c2                	mov    %eax,%edx
  8004c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004c9:	29 d0                	sub    %edx,%eax
  8004cb:	83 c4 10             	add    $0x10,%esp
  8004ce:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8004d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8004d5:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004d8:	89 c3                	mov    %eax,%ebx
  8004da:	eb 0e                	jmp    8004ea <vprintfmt+0x1d1>
  8004dc:	83 ec 08             	sub    $0x8,%esp
  8004df:	56                   	push   %esi
  8004e0:	57                   	push   %edi
  8004e1:	ff 55 08             	call   *0x8(%ebp)
  8004e4:	83 eb 01             	sub    $0x1,%ebx
  8004e7:	83 c4 10             	add    $0x10,%esp
  8004ea:	85 db                	test   %ebx,%ebx
  8004ec:	7f ee                	jg     8004dc <vprintfmt+0x1c3>
  8004ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004f1:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004f4:	85 c0                	test   %eax,%eax
  8004f6:	ba 00 00 00 00       	mov    $0x0,%edx
  8004fb:	0f 49 d0             	cmovns %eax,%edx
  8004fe:	29 d0                	sub    %edx,%eax
  800500:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800503:	eb a6                	jmp    8004ab <vprintfmt+0x192>
  800505:	83 ec 08             	sub    $0x8,%esp
  800508:	56                   	push   %esi
  800509:	52                   	push   %edx
  80050a:	ff 55 08             	call   *0x8(%ebp)
  80050d:	83 c4 10             	add    $0x10,%esp
  800510:	89 d9                	mov    %ebx,%ecx
  800512:	8d 59 01             	lea    0x1(%ecx),%ebx
  800515:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800519:	0f be d0             	movsbl %al,%edx
  80051c:	85 d2                	test   %edx,%edx
  80051e:	74 28                	je     800548 <vprintfmt+0x22f>
  800520:	85 ff                	test   %edi,%edi
  800522:	78 05                	js     800529 <vprintfmt+0x210>
  800524:	83 ef 01             	sub    $0x1,%edi
  800527:	78 2e                	js     800557 <vprintfmt+0x23e>
  800529:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80052d:	74 d6                	je     800505 <vprintfmt+0x1ec>
  80052f:	0f be c0             	movsbl %al,%eax
  800532:	83 e8 20             	sub    $0x20,%eax
  800535:	83 f8 5e             	cmp    $0x5e,%eax
  800538:	76 cb                	jbe    800505 <vprintfmt+0x1ec>
  80053a:	83 ec 08             	sub    $0x8,%esp
  80053d:	56                   	push   %esi
  80053e:	6a 3f                	push   $0x3f
  800540:	ff 55 08             	call   *0x8(%ebp)
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	eb c8                	jmp    800510 <vprintfmt+0x1f7>
  800548:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80054b:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80054e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800551:	01 c7                	add    %eax,%edi
  800553:	29 cf                	sub    %ecx,%edi
  800555:	eb 13                	jmp    80056a <vprintfmt+0x251>
  800557:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80055a:	eb ef                	jmp    80054b <vprintfmt+0x232>
  80055c:	83 ec 08             	sub    $0x8,%esp
  80055f:	56                   	push   %esi
  800560:	6a 20                	push   $0x20
  800562:	ff d3                	call   *%ebx
  800564:	83 ef 01             	sub    $0x1,%edi
  800567:	83 c4 10             	add    $0x10,%esp
  80056a:	85 ff                	test   %edi,%edi
  80056c:	7f ee                	jg     80055c <vprintfmt+0x243>
  80056e:	eb 6b                	jmp    8005db <vprintfmt+0x2c2>
  800570:	89 ca                	mov    %ecx,%edx
  800572:	8d 45 14             	lea    0x14(%ebp),%eax
  800575:	e8 39 fd ff ff       	call   8002b3 <getint>
  80057a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80057d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800580:	85 d2                	test   %edx,%edx
  800582:	78 0b                	js     80058f <vprintfmt+0x276>
  800584:	89 d1                	mov    %edx,%ecx
  800586:	89 c2                	mov    %eax,%edx
  800588:	bf 0a 00 00 00       	mov    $0xa,%edi
  80058d:	eb 32                	jmp    8005c1 <vprintfmt+0x2a8>
  80058f:	83 ec 08             	sub    $0x8,%esp
  800592:	56                   	push   %esi
  800593:	6a 2d                	push   $0x2d
  800595:	ff d3                	call   *%ebx
  800597:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80059a:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80059d:	f7 da                	neg    %edx
  80059f:	83 d1 00             	adc    $0x0,%ecx
  8005a2:	f7 d9                	neg    %ecx
  8005a4:	83 c4 10             	add    $0x10,%esp
  8005a7:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005ac:	eb 13                	jmp    8005c1 <vprintfmt+0x2a8>
  8005ae:	89 ca                	mov    %ecx,%edx
  8005b0:	8d 45 14             	lea    0x14(%ebp),%eax
  8005b3:	e8 c7 fc ff ff       	call   80027f <getuint>
  8005b8:	89 d1                	mov    %edx,%ecx
  8005ba:	89 c2                	mov    %eax,%edx
  8005bc:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005c1:	83 ec 0c             	sub    $0xc,%esp
  8005c4:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005c8:	50                   	push   %eax
  8005c9:	ff 75 e0             	push   -0x20(%ebp)
  8005cc:	57                   	push   %edi
  8005cd:	51                   	push   %ecx
  8005ce:	52                   	push   %edx
  8005cf:	89 f2                	mov    %esi,%edx
  8005d1:	89 d8                	mov    %ebx,%eax
  8005d3:	e8 fe fb ff ff       	call   8001d6 <printnum>
  8005d8:	83 c4 20             	add    $0x20,%esp
  8005db:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005de:	e9 54 fd ff ff       	jmp    800337 <vprintfmt+0x1e>
  8005e3:	89 ca                	mov    %ecx,%edx
  8005e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8005e8:	e8 92 fc ff ff       	call   80027f <getuint>
  8005ed:	89 d1                	mov    %edx,%ecx
  8005ef:	89 c2                	mov    %eax,%edx
  8005f1:	bf 08 00 00 00       	mov    $0x8,%edi
  8005f6:	eb c9                	jmp    8005c1 <vprintfmt+0x2a8>
  8005f8:	83 ec 08             	sub    $0x8,%esp
  8005fb:	56                   	push   %esi
  8005fc:	6a 30                	push   $0x30
  8005fe:	ff d3                	call   *%ebx
  800600:	83 c4 08             	add    $0x8,%esp
  800603:	56                   	push   %esi
  800604:	6a 78                	push   $0x78
  800606:	ff d3                	call   *%ebx
  800608:	8b 45 14             	mov    0x14(%ebp),%eax
  80060b:	8d 50 04             	lea    0x4(%eax),%edx
  80060e:	89 55 14             	mov    %edx,0x14(%ebp)
  800611:	8b 10                	mov    (%eax),%edx
  800613:	b9 00 00 00 00       	mov    $0x0,%ecx
  800618:	83 c4 10             	add    $0x10,%esp
  80061b:	bf 10 00 00 00       	mov    $0x10,%edi
  800620:	eb 9f                	jmp    8005c1 <vprintfmt+0x2a8>
  800622:	89 ca                	mov    %ecx,%edx
  800624:	8d 45 14             	lea    0x14(%ebp),%eax
  800627:	e8 53 fc ff ff       	call   80027f <getuint>
  80062c:	89 d1                	mov    %edx,%ecx
  80062e:	89 c2                	mov    %eax,%edx
  800630:	bf 10 00 00 00       	mov    $0x10,%edi
  800635:	eb 8a                	jmp    8005c1 <vprintfmt+0x2a8>
  800637:	83 ec 08             	sub    $0x8,%esp
  80063a:	56                   	push   %esi
  80063b:	6a 25                	push   $0x25
  80063d:	ff d3                	call   *%ebx
  80063f:	83 c4 10             	add    $0x10,%esp
  800642:	eb 97                	jmp    8005db <vprintfmt+0x2c2>
  800644:	83 ec 08             	sub    $0x8,%esp
  800647:	56                   	push   %esi
  800648:	6a 25                	push   $0x25
  80064a:	ff d3                	call   *%ebx
  80064c:	83 c4 10             	add    $0x10,%esp
  80064f:	89 f8                	mov    %edi,%eax
  800651:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800655:	74 05                	je     80065c <vprintfmt+0x343>
  800657:	83 e8 01             	sub    $0x1,%eax
  80065a:	eb f5                	jmp    800651 <vprintfmt+0x338>
  80065c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80065f:	e9 77 ff ff ff       	jmp    8005db <vprintfmt+0x2c2>

00800664 <vsnprintf>:
  800664:	55                   	push   %ebp
  800665:	89 e5                	mov    %esp,%ebp
  800667:	83 ec 18             	sub    $0x18,%esp
  80066a:	8b 45 08             	mov    0x8(%ebp),%eax
  80066d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800670:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800673:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800677:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80067a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800681:	85 c0                	test   %eax,%eax
  800683:	74 26                	je     8006ab <vsnprintf+0x47>
  800685:	85 d2                	test   %edx,%edx
  800687:	7e 22                	jle    8006ab <vsnprintf+0x47>
  800689:	ff 75 14             	push   0x14(%ebp)
  80068c:	ff 75 10             	push   0x10(%ebp)
  80068f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800692:	50                   	push   %eax
  800693:	68 df 02 80 00       	push   $0x8002df
  800698:	e8 7c fc ff ff       	call   800319 <vprintfmt>
  80069d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006a0:	c6 00 00             	movb   $0x0,(%eax)
  8006a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a6:	83 c4 10             	add    $0x10,%esp
  8006a9:	c9                   	leave
  8006aa:	c3                   	ret
  8006ab:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006b0:	eb f7                	jmp    8006a9 <vsnprintf+0x45>

008006b2 <snprintf>:
  8006b2:	55                   	push   %ebp
  8006b3:	89 e5                	mov    %esp,%ebp
  8006b5:	83 ec 08             	sub    $0x8,%esp
  8006b8:	8d 45 14             	lea    0x14(%ebp),%eax
  8006bb:	50                   	push   %eax
  8006bc:	ff 75 10             	push   0x10(%ebp)
  8006bf:	ff 75 0c             	push   0xc(%ebp)
  8006c2:	ff 75 08             	push   0x8(%ebp)
  8006c5:	e8 9a ff ff ff       	call   800664 <vsnprintf>
  8006ca:	c9                   	leave
  8006cb:	c3                   	ret

008006cc <strlen>:
  8006cc:	55                   	push   %ebp
  8006cd:	89 e5                	mov    %esp,%ebp
  8006cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8006d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8006d7:	eb 03                	jmp    8006dc <strlen+0x10>
  8006d9:	83 c0 01             	add    $0x1,%eax
  8006dc:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8006e0:	75 f7                	jne    8006d9 <strlen+0xd>
  8006e2:	5d                   	pop    %ebp
  8006e3:	c3                   	ret

008006e4 <strnlen>:
  8006e4:	55                   	push   %ebp
  8006e5:	89 e5                	mov    %esp,%ebp
  8006e7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8006ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8006f2:	eb 03                	jmp    8006f7 <strnlen+0x13>
  8006f4:	83 c0 01             	add    $0x1,%eax
  8006f7:	39 d0                	cmp    %edx,%eax
  8006f9:	74 08                	je     800703 <strnlen+0x1f>
  8006fb:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8006ff:	75 f3                	jne    8006f4 <strnlen+0x10>
  800701:	89 c2                	mov    %eax,%edx
  800703:	89 d0                	mov    %edx,%eax
  800705:	5d                   	pop    %ebp
  800706:	c3                   	ret

00800707 <strcpy>:
  800707:	55                   	push   %ebp
  800708:	89 e5                	mov    %esp,%ebp
  80070a:	53                   	push   %ebx
  80070b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80070e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800711:	b8 00 00 00 00       	mov    $0x0,%eax
  800716:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80071a:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80071d:	83 c0 01             	add    $0x1,%eax
  800720:	84 d2                	test   %dl,%dl
  800722:	75 f2                	jne    800716 <strcpy+0xf>
  800724:	89 c8                	mov    %ecx,%eax
  800726:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800729:	c9                   	leave
  80072a:	c3                   	ret

0080072b <strcat>:
  80072b:	55                   	push   %ebp
  80072c:	89 e5                	mov    %esp,%ebp
  80072e:	53                   	push   %ebx
  80072f:	83 ec 10             	sub    $0x10,%esp
  800732:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800735:	53                   	push   %ebx
  800736:	e8 91 ff ff ff       	call   8006cc <strlen>
  80073b:	83 c4 08             	add    $0x8,%esp
  80073e:	ff 75 0c             	push   0xc(%ebp)
  800741:	01 d8                	add    %ebx,%eax
  800743:	50                   	push   %eax
  800744:	e8 be ff ff ff       	call   800707 <strcpy>
  800749:	89 d8                	mov    %ebx,%eax
  80074b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074e:	c9                   	leave
  80074f:	c3                   	ret

00800750 <strncpy>:
  800750:	55                   	push   %ebp
  800751:	89 e5                	mov    %esp,%ebp
  800753:	56                   	push   %esi
  800754:	53                   	push   %ebx
  800755:	8b 75 08             	mov    0x8(%ebp),%esi
  800758:	8b 55 0c             	mov    0xc(%ebp),%edx
  80075b:	89 f3                	mov    %esi,%ebx
  80075d:	03 5d 10             	add    0x10(%ebp),%ebx
  800760:	89 f0                	mov    %esi,%eax
  800762:	eb 0f                	jmp    800773 <strncpy+0x23>
  800764:	83 c0 01             	add    $0x1,%eax
  800767:	0f b6 0a             	movzbl (%edx),%ecx
  80076a:	88 48 ff             	mov    %cl,-0x1(%eax)
  80076d:	80 f9 01             	cmp    $0x1,%cl
  800770:	83 da ff             	sbb    $0xffffffff,%edx
  800773:	39 d8                	cmp    %ebx,%eax
  800775:	75 ed                	jne    800764 <strncpy+0x14>
  800777:	89 f0                	mov    %esi,%eax
  800779:	5b                   	pop    %ebx
  80077a:	5e                   	pop    %esi
  80077b:	5d                   	pop    %ebp
  80077c:	c3                   	ret

0080077d <strlcpy>:
  80077d:	55                   	push   %ebp
  80077e:	89 e5                	mov    %esp,%ebp
  800780:	56                   	push   %esi
  800781:	53                   	push   %ebx
  800782:	8b 75 08             	mov    0x8(%ebp),%esi
  800785:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800788:	8b 55 10             	mov    0x10(%ebp),%edx
  80078b:	89 f0                	mov    %esi,%eax
  80078d:	85 d2                	test   %edx,%edx
  80078f:	74 21                	je     8007b2 <strlcpy+0x35>
  800791:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800795:	89 f2                	mov    %esi,%edx
  800797:	eb 09                	jmp    8007a2 <strlcpy+0x25>
  800799:	83 c1 01             	add    $0x1,%ecx
  80079c:	83 c2 01             	add    $0x1,%edx
  80079f:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007a2:	39 c2                	cmp    %eax,%edx
  8007a4:	74 09                	je     8007af <strlcpy+0x32>
  8007a6:	0f b6 19             	movzbl (%ecx),%ebx
  8007a9:	84 db                	test   %bl,%bl
  8007ab:	75 ec                	jne    800799 <strlcpy+0x1c>
  8007ad:	89 d0                	mov    %edx,%eax
  8007af:	c6 00 00             	movb   $0x0,(%eax)
  8007b2:	29 f0                	sub    %esi,%eax
  8007b4:	5b                   	pop    %ebx
  8007b5:	5e                   	pop    %esi
  8007b6:	5d                   	pop    %ebp
  8007b7:	c3                   	ret

008007b8 <strcmp>:
  8007b8:	55                   	push   %ebp
  8007b9:	89 e5                	mov    %esp,%ebp
  8007bb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007c1:	eb 06                	jmp    8007c9 <strcmp+0x11>
  8007c3:	83 c1 01             	add    $0x1,%ecx
  8007c6:	83 c2 01             	add    $0x1,%edx
  8007c9:	0f b6 01             	movzbl (%ecx),%eax
  8007cc:	84 c0                	test   %al,%al
  8007ce:	74 04                	je     8007d4 <strcmp+0x1c>
  8007d0:	3a 02                	cmp    (%edx),%al
  8007d2:	74 ef                	je     8007c3 <strcmp+0xb>
  8007d4:	0f b6 c0             	movzbl %al,%eax
  8007d7:	0f b6 12             	movzbl (%edx),%edx
  8007da:	29 d0                	sub    %edx,%eax
  8007dc:	5d                   	pop    %ebp
  8007dd:	c3                   	ret

008007de <strncmp>:
  8007de:	55                   	push   %ebp
  8007df:	89 e5                	mov    %esp,%ebp
  8007e1:	53                   	push   %ebx
  8007e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007e8:	8b 55 10             	mov    0x10(%ebp),%edx
  8007eb:	eb 09                	jmp    8007f6 <strncmp+0x18>
  8007ed:	83 ea 01             	sub    $0x1,%edx
  8007f0:	83 c0 01             	add    $0x1,%eax
  8007f3:	83 c1 01             	add    $0x1,%ecx
  8007f6:	85 d2                	test   %edx,%edx
  8007f8:	74 18                	je     800812 <strncmp+0x34>
  8007fa:	0f b6 18             	movzbl (%eax),%ebx
  8007fd:	84 db                	test   %bl,%bl
  8007ff:	74 04                	je     800805 <strncmp+0x27>
  800801:	3a 19                	cmp    (%ecx),%bl
  800803:	74 e8                	je     8007ed <strncmp+0xf>
  800805:	0f b6 00             	movzbl (%eax),%eax
  800808:	0f b6 11             	movzbl (%ecx),%edx
  80080b:	29 d0                	sub    %edx,%eax
  80080d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800810:	c9                   	leave
  800811:	c3                   	ret
  800812:	b8 00 00 00 00       	mov    $0x0,%eax
  800817:	eb f4                	jmp    80080d <strncmp+0x2f>

00800819 <strchr>:
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
  80081c:	8b 45 08             	mov    0x8(%ebp),%eax
  80081f:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800823:	eb 03                	jmp    800828 <strchr+0xf>
  800825:	83 c0 01             	add    $0x1,%eax
  800828:	0f b6 10             	movzbl (%eax),%edx
  80082b:	84 d2                	test   %dl,%dl
  80082d:	74 06                	je     800835 <strchr+0x1c>
  80082f:	38 ca                	cmp    %cl,%dl
  800831:	75 f2                	jne    800825 <strchr+0xc>
  800833:	eb 05                	jmp    80083a <strchr+0x21>
  800835:	b8 00 00 00 00       	mov    $0x0,%eax
  80083a:	5d                   	pop    %ebp
  80083b:	c3                   	ret

0080083c <strfind>:
  80083c:	55                   	push   %ebp
  80083d:	89 e5                	mov    %esp,%ebp
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800846:	0f b6 10             	movzbl (%eax),%edx
  800849:	38 ca                	cmp    %cl,%dl
  80084b:	74 09                	je     800856 <strfind+0x1a>
  80084d:	84 d2                	test   %dl,%dl
  80084f:	74 05                	je     800856 <strfind+0x1a>
  800851:	83 c0 01             	add    $0x1,%eax
  800854:	eb f0                	jmp    800846 <strfind+0xa>
  800856:	5d                   	pop    %ebp
  800857:	c3                   	ret

00800858 <memset>:
  800858:	55                   	push   %ebp
  800859:	89 e5                	mov    %esp,%ebp
  80085b:	57                   	push   %edi
  80085c:	8b 55 08             	mov    0x8(%ebp),%edx
  80085f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800862:	85 c9                	test   %ecx,%ecx
  800864:	74 24                	je     80088a <memset+0x32>
  800866:	89 d0                	mov    %edx,%eax
  800868:	09 c8                	or     %ecx,%eax
  80086a:	a8 03                	test   $0x3,%al
  80086c:	75 14                	jne    800882 <memset+0x2a>
  80086e:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800872:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800878:	c1 e9 02             	shr    $0x2,%ecx
  80087b:	89 d7                	mov    %edx,%edi
  80087d:	fc                   	cld
  80087e:	f3 ab                	rep stos %eax,%es:(%edi)
  800880:	eb 08                	jmp    80088a <memset+0x32>
  800882:	89 d7                	mov    %edx,%edi
  800884:	8b 45 0c             	mov    0xc(%ebp),%eax
  800887:	fc                   	cld
  800888:	f3 aa                	rep stos %al,%es:(%edi)
  80088a:	89 d0                	mov    %edx,%eax
  80088c:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80088f:	c9                   	leave
  800890:	c3                   	ret

00800891 <memmove>:
  800891:	55                   	push   %ebp
  800892:	89 e5                	mov    %esp,%ebp
  800894:	57                   	push   %edi
  800895:	56                   	push   %esi
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	8b 75 0c             	mov    0xc(%ebp),%esi
  80089c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80089f:	39 c6                	cmp    %eax,%esi
  8008a1:	73 32                	jae    8008d5 <memmove+0x44>
  8008a3:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008a6:	39 d0                	cmp    %edx,%eax
  8008a8:	73 2b                	jae    8008d5 <memmove+0x44>
  8008aa:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008ad:	89 fe                	mov    %edi,%esi
  8008af:	09 ce                	or     %ecx,%esi
  8008b1:	09 d6                	or     %edx,%esi
  8008b3:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008b9:	75 0e                	jne    8008c9 <memmove+0x38>
  8008bb:	83 ef 04             	sub    $0x4,%edi
  8008be:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008c1:	c1 e9 02             	shr    $0x2,%ecx
  8008c4:	fd                   	std
  8008c5:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008c7:	eb 09                	jmp    8008d2 <memmove+0x41>
  8008c9:	83 ef 01             	sub    $0x1,%edi
  8008cc:	8d 72 ff             	lea    -0x1(%edx),%esi
  8008cf:	fd                   	std
  8008d0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008d2:	fc                   	cld
  8008d3:	eb 1a                	jmp    8008ef <memmove+0x5e>
  8008d5:	89 c2                	mov    %eax,%edx
  8008d7:	09 ca                	or     %ecx,%edx
  8008d9:	09 f2                	or     %esi,%edx
  8008db:	f6 c2 03             	test   $0x3,%dl
  8008de:	75 0a                	jne    8008ea <memmove+0x59>
  8008e0:	c1 e9 02             	shr    $0x2,%ecx
  8008e3:	89 c7                	mov    %eax,%edi
  8008e5:	fc                   	cld
  8008e6:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008e8:	eb 05                	jmp    8008ef <memmove+0x5e>
  8008ea:	89 c7                	mov    %eax,%edi
  8008ec:	fc                   	cld
  8008ed:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008ef:	5e                   	pop    %esi
  8008f0:	5f                   	pop    %edi
  8008f1:	5d                   	pop    %ebp
  8008f2:	c3                   	ret

008008f3 <memcpy>:
  8008f3:	55                   	push   %ebp
  8008f4:	89 e5                	mov    %esp,%ebp
  8008f6:	83 ec 0c             	sub    $0xc,%esp
  8008f9:	ff 75 10             	push   0x10(%ebp)
  8008fc:	ff 75 0c             	push   0xc(%ebp)
  8008ff:	ff 75 08             	push   0x8(%ebp)
  800902:	e8 8a ff ff ff       	call   800891 <memmove>
  800907:	c9                   	leave
  800908:	c3                   	ret

00800909 <memcmp>:
  800909:	55                   	push   %ebp
  80090a:	89 e5                	mov    %esp,%ebp
  80090c:	56                   	push   %esi
  80090d:	53                   	push   %ebx
  80090e:	8b 45 08             	mov    0x8(%ebp),%eax
  800911:	8b 55 0c             	mov    0xc(%ebp),%edx
  800914:	89 c6                	mov    %eax,%esi
  800916:	03 75 10             	add    0x10(%ebp),%esi
  800919:	eb 06                	jmp    800921 <memcmp+0x18>
  80091b:	83 c0 01             	add    $0x1,%eax
  80091e:	83 c2 01             	add    $0x1,%edx
  800921:	39 f0                	cmp    %esi,%eax
  800923:	74 14                	je     800939 <memcmp+0x30>
  800925:	0f b6 08             	movzbl (%eax),%ecx
  800928:	0f b6 1a             	movzbl (%edx),%ebx
  80092b:	38 d9                	cmp    %bl,%cl
  80092d:	74 ec                	je     80091b <memcmp+0x12>
  80092f:	0f b6 c1             	movzbl %cl,%eax
  800932:	0f b6 db             	movzbl %bl,%ebx
  800935:	29 d8                	sub    %ebx,%eax
  800937:	eb 05                	jmp    80093e <memcmp+0x35>
  800939:	b8 00 00 00 00       	mov    $0x0,%eax
  80093e:	5b                   	pop    %ebx
  80093f:	5e                   	pop    %esi
  800940:	5d                   	pop    %ebp
  800941:	c3                   	ret

00800942 <memfind>:
  800942:	55                   	push   %ebp
  800943:	89 e5                	mov    %esp,%ebp
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80094b:	89 c2                	mov    %eax,%edx
  80094d:	03 55 10             	add    0x10(%ebp),%edx
  800950:	eb 03                	jmp    800955 <memfind+0x13>
  800952:	83 c0 01             	add    $0x1,%eax
  800955:	39 d0                	cmp    %edx,%eax
  800957:	73 04                	jae    80095d <memfind+0x1b>
  800959:	38 08                	cmp    %cl,(%eax)
  80095b:	75 f5                	jne    800952 <memfind+0x10>
  80095d:	5d                   	pop    %ebp
  80095e:	c3                   	ret

0080095f <strtol>:
  80095f:	55                   	push   %ebp
  800960:	89 e5                	mov    %esp,%ebp
  800962:	57                   	push   %edi
  800963:	56                   	push   %esi
  800964:	53                   	push   %ebx
  800965:	8b 55 08             	mov    0x8(%ebp),%edx
  800968:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80096b:	eb 03                	jmp    800970 <strtol+0x11>
  80096d:	83 c2 01             	add    $0x1,%edx
  800970:	0f b6 02             	movzbl (%edx),%eax
  800973:	3c 20                	cmp    $0x20,%al
  800975:	74 f6                	je     80096d <strtol+0xe>
  800977:	3c 09                	cmp    $0x9,%al
  800979:	74 f2                	je     80096d <strtol+0xe>
  80097b:	3c 2b                	cmp    $0x2b,%al
  80097d:	74 2a                	je     8009a9 <strtol+0x4a>
  80097f:	bf 00 00 00 00       	mov    $0x0,%edi
  800984:	3c 2d                	cmp    $0x2d,%al
  800986:	74 2b                	je     8009b3 <strtol+0x54>
  800988:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80098e:	75 0f                	jne    80099f <strtol+0x40>
  800990:	80 3a 30             	cmpb   $0x30,(%edx)
  800993:	74 28                	je     8009bd <strtol+0x5e>
  800995:	85 db                	test   %ebx,%ebx
  800997:	b8 0a 00 00 00       	mov    $0xa,%eax
  80099c:	0f 44 d8             	cmove  %eax,%ebx
  80099f:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009a4:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009a7:	eb 46                	jmp    8009ef <strtol+0x90>
  8009a9:	83 c2 01             	add    $0x1,%edx
  8009ac:	bf 00 00 00 00       	mov    $0x0,%edi
  8009b1:	eb d5                	jmp    800988 <strtol+0x29>
  8009b3:	83 c2 01             	add    $0x1,%edx
  8009b6:	bf 01 00 00 00       	mov    $0x1,%edi
  8009bb:	eb cb                	jmp    800988 <strtol+0x29>
  8009bd:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009c1:	74 0e                	je     8009d1 <strtol+0x72>
  8009c3:	85 db                	test   %ebx,%ebx
  8009c5:	75 d8                	jne    80099f <strtol+0x40>
  8009c7:	83 c2 01             	add    $0x1,%edx
  8009ca:	bb 08 00 00 00       	mov    $0x8,%ebx
  8009cf:	eb ce                	jmp    80099f <strtol+0x40>
  8009d1:	83 c2 02             	add    $0x2,%edx
  8009d4:	bb 10 00 00 00       	mov    $0x10,%ebx
  8009d9:	eb c4                	jmp    80099f <strtol+0x40>
  8009db:	0f be c0             	movsbl %al,%eax
  8009de:	83 e8 30             	sub    $0x30,%eax
  8009e1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009e4:	7d 3a                	jge    800a20 <strtol+0xc1>
  8009e6:	83 c2 01             	add    $0x1,%edx
  8009e9:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  8009ed:	01 c1                	add    %eax,%ecx
  8009ef:	0f b6 02             	movzbl (%edx),%eax
  8009f2:	8d 70 d0             	lea    -0x30(%eax),%esi
  8009f5:	89 f3                	mov    %esi,%ebx
  8009f7:	80 fb 09             	cmp    $0x9,%bl
  8009fa:	76 df                	jbe    8009db <strtol+0x7c>
  8009fc:	8d 70 9f             	lea    -0x61(%eax),%esi
  8009ff:	89 f3                	mov    %esi,%ebx
  800a01:	80 fb 19             	cmp    $0x19,%bl
  800a04:	77 08                	ja     800a0e <strtol+0xaf>
  800a06:	0f be c0             	movsbl %al,%eax
  800a09:	83 e8 57             	sub    $0x57,%eax
  800a0c:	eb d3                	jmp    8009e1 <strtol+0x82>
  800a0e:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a11:	89 f3                	mov    %esi,%ebx
  800a13:	80 fb 19             	cmp    $0x19,%bl
  800a16:	77 08                	ja     800a20 <strtol+0xc1>
  800a18:	0f be c0             	movsbl %al,%eax
  800a1b:	83 e8 37             	sub    $0x37,%eax
  800a1e:	eb c1                	jmp    8009e1 <strtol+0x82>
  800a20:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a24:	74 05                	je     800a2b <strtol+0xcc>
  800a26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a29:	89 10                	mov    %edx,(%eax)
  800a2b:	89 c8                	mov    %ecx,%eax
  800a2d:	f7 d8                	neg    %eax
  800a2f:	85 ff                	test   %edi,%edi
  800a31:	0f 45 c8             	cmovne %eax,%ecx
  800a34:	89 c8                	mov    %ecx,%eax
  800a36:	5b                   	pop    %ebx
  800a37:	5e                   	pop    %esi
  800a38:	5f                   	pop    %edi
  800a39:	5d                   	pop    %ebp
  800a3a:	c3                   	ret

00800a3b <syscall>:
  800a3b:	55                   	push   %ebp
  800a3c:	89 e5                	mov    %esp,%ebp
  800a3e:	57                   	push   %edi
  800a3f:	56                   	push   %esi
  800a40:	53                   	push   %ebx
  800a41:	83 ec 1c             	sub    $0x1c,%esp
  800a44:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a47:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a4a:	89 ca                	mov    %ecx,%edx
  800a4c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a4f:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a52:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a55:	8b 75 14             	mov    0x14(%ebp),%esi
  800a58:	cd 30                	int    $0x30
  800a5a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a5e:	74 04                	je     800a64 <syscall+0x29>
  800a60:	85 c0                	test   %eax,%eax
  800a62:	7f 08                	jg     800a6c <syscall+0x31>
  800a64:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a67:	5b                   	pop    %ebx
  800a68:	5e                   	pop    %esi
  800a69:	5f                   	pop    %edi
  800a6a:	5d                   	pop    %ebp
  800a6b:	c3                   	ret
  800a6c:	83 ec 0c             	sub    $0xc,%esp
  800a6f:	50                   	push   %eax
  800a70:	ff 75 e0             	push   -0x20(%ebp)
  800a73:	68 34 15 80 00       	push   $0x801534
  800a78:	6a 1e                	push   $0x1e
  800a7a:	68 51 15 80 00       	push   $0x801551
  800a7f:	e8 73 06 00 00       	call   8010f7 <_panic>

00800a84 <sys_cputs>:
  800a84:	55                   	push   %ebp
  800a85:	89 e5                	mov    %esp,%ebp
  800a87:	83 ec 08             	sub    $0x8,%esp
  800a8a:	6a 00                	push   $0x0
  800a8c:	6a 00                	push   $0x0
  800a8e:	6a 00                	push   $0x0
  800a90:	ff 75 0c             	push   0xc(%ebp)
  800a93:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a96:	ba 00 00 00 00       	mov    $0x0,%edx
  800a9b:	b8 00 00 00 00       	mov    $0x0,%eax
  800aa0:	e8 96 ff ff ff       	call   800a3b <syscall>
  800aa5:	83 c4 10             	add    $0x10,%esp
  800aa8:	c9                   	leave
  800aa9:	c3                   	ret

00800aaa <sys_cgetc>:
  800aaa:	55                   	push   %ebp
  800aab:	89 e5                	mov    %esp,%ebp
  800aad:	83 ec 08             	sub    $0x8,%esp
  800ab0:	6a 00                	push   $0x0
  800ab2:	6a 00                	push   $0x0
  800ab4:	6a 00                	push   $0x0
  800ab6:	6a 00                	push   $0x0
  800ab8:	b9 00 00 00 00       	mov    $0x0,%ecx
  800abd:	ba 00 00 00 00       	mov    $0x0,%edx
  800ac2:	b8 01 00 00 00       	mov    $0x1,%eax
  800ac7:	e8 6f ff ff ff       	call   800a3b <syscall>
  800acc:	c9                   	leave
  800acd:	c3                   	ret

00800ace <sys_env_destroy>:
  800ace:	55                   	push   %ebp
  800acf:	89 e5                	mov    %esp,%ebp
  800ad1:	83 ec 08             	sub    $0x8,%esp
  800ad4:	6a 00                	push   $0x0
  800ad6:	6a 00                	push   $0x0
  800ad8:	6a 00                	push   $0x0
  800ada:	6a 00                	push   $0x0
  800adc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800adf:	ba 01 00 00 00       	mov    $0x1,%edx
  800ae4:	b8 03 00 00 00       	mov    $0x3,%eax
  800ae9:	e8 4d ff ff ff       	call   800a3b <syscall>
  800aee:	c9                   	leave
  800aef:	c3                   	ret

00800af0 <sys_getenvid>:
  800af0:	55                   	push   %ebp
  800af1:	89 e5                	mov    %esp,%ebp
  800af3:	83 ec 08             	sub    $0x8,%esp
  800af6:	6a 00                	push   $0x0
  800af8:	6a 00                	push   $0x0
  800afa:	6a 00                	push   $0x0
  800afc:	6a 00                	push   $0x0
  800afe:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b03:	ba 00 00 00 00       	mov    $0x0,%edx
  800b08:	b8 02 00 00 00       	mov    $0x2,%eax
  800b0d:	e8 29 ff ff ff       	call   800a3b <syscall>
  800b12:	c9                   	leave
  800b13:	c3                   	ret

00800b14 <sys_yield>:
  800b14:	55                   	push   %ebp
  800b15:	89 e5                	mov    %esp,%ebp
  800b17:	83 ec 08             	sub    $0x8,%esp
  800b1a:	6a 00                	push   $0x0
  800b1c:	6a 00                	push   $0x0
  800b1e:	6a 00                	push   $0x0
  800b20:	6a 00                	push   $0x0
  800b22:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b27:	ba 00 00 00 00       	mov    $0x0,%edx
  800b2c:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b31:	e8 05 ff ff ff       	call   800a3b <syscall>
  800b36:	83 c4 10             	add    $0x10,%esp
  800b39:	c9                   	leave
  800b3a:	c3                   	ret

00800b3b <sys_page_alloc>:
  800b3b:	55                   	push   %ebp
  800b3c:	89 e5                	mov    %esp,%ebp
  800b3e:	83 ec 08             	sub    $0x8,%esp
  800b41:	6a 00                	push   $0x0
  800b43:	6a 00                	push   $0x0
  800b45:	ff 75 10             	push   0x10(%ebp)
  800b48:	ff 75 0c             	push   0xc(%ebp)
  800b4b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b4e:	ba 01 00 00 00       	mov    $0x1,%edx
  800b53:	b8 04 00 00 00       	mov    $0x4,%eax
  800b58:	e8 de fe ff ff       	call   800a3b <syscall>
  800b5d:	c9                   	leave
  800b5e:	c3                   	ret

00800b5f <sys_page_map>:
  800b5f:	55                   	push   %ebp
  800b60:	89 e5                	mov    %esp,%ebp
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 18             	push   0x18(%ebp)
  800b68:	ff 75 14             	push   0x14(%ebp)
  800b6b:	ff 75 10             	push   0x10(%ebp)
  800b6e:	ff 75 0c             	push   0xc(%ebp)
  800b71:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b74:	ba 01 00 00 00       	mov    $0x1,%edx
  800b79:	b8 05 00 00 00       	mov    $0x5,%eax
  800b7e:	e8 b8 fe ff ff       	call   800a3b <syscall>
  800b83:	c9                   	leave
  800b84:	c3                   	ret

00800b85 <sys_page_unmap>:
  800b85:	55                   	push   %ebp
  800b86:	89 e5                	mov    %esp,%ebp
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	6a 00                	push   $0x0
  800b8d:	6a 00                	push   $0x0
  800b8f:	6a 00                	push   $0x0
  800b91:	ff 75 0c             	push   0xc(%ebp)
  800b94:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b97:	ba 01 00 00 00       	mov    $0x1,%edx
  800b9c:	b8 06 00 00 00       	mov    $0x6,%eax
  800ba1:	e8 95 fe ff ff       	call   800a3b <syscall>
  800ba6:	c9                   	leave
  800ba7:	c3                   	ret

00800ba8 <sys_env_set_status>:
  800ba8:	55                   	push   %ebp
  800ba9:	89 e5                	mov    %esp,%ebp
  800bab:	83 ec 08             	sub    $0x8,%esp
  800bae:	6a 00                	push   $0x0
  800bb0:	6a 00                	push   $0x0
  800bb2:	6a 00                	push   $0x0
  800bb4:	ff 75 0c             	push   0xc(%ebp)
  800bb7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bba:	ba 01 00 00 00       	mov    $0x1,%edx
  800bbf:	b8 08 00 00 00       	mov    $0x8,%eax
  800bc4:	e8 72 fe ff ff       	call   800a3b <syscall>
  800bc9:	c9                   	leave
  800bca:	c3                   	ret

00800bcb <sys_env_set_pgfault_upcall>:
  800bcb:	55                   	push   %ebp
  800bcc:	89 e5                	mov    %esp,%ebp
  800bce:	83 ec 08             	sub    $0x8,%esp
  800bd1:	6a 00                	push   $0x0
  800bd3:	6a 00                	push   $0x0
  800bd5:	6a 00                	push   $0x0
  800bd7:	ff 75 0c             	push   0xc(%ebp)
  800bda:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bdd:	ba 01 00 00 00       	mov    $0x1,%edx
  800be2:	b8 09 00 00 00       	mov    $0x9,%eax
  800be7:	e8 4f fe ff ff       	call   800a3b <syscall>
  800bec:	c9                   	leave
  800bed:	c3                   	ret

00800bee <sys_ipc_try_send>:
  800bee:	55                   	push   %ebp
  800bef:	89 e5                	mov    %esp,%ebp
  800bf1:	83 ec 08             	sub    $0x8,%esp
  800bf4:	6a 00                	push   $0x0
  800bf6:	ff 75 14             	push   0x14(%ebp)
  800bf9:	ff 75 10             	push   0x10(%ebp)
  800bfc:	ff 75 0c             	push   0xc(%ebp)
  800bff:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c02:	ba 00 00 00 00       	mov    $0x0,%edx
  800c07:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c0c:	e8 2a fe ff ff       	call   800a3b <syscall>
  800c11:	c9                   	leave
  800c12:	c3                   	ret

00800c13 <sys_ipc_recv>:
  800c13:	55                   	push   %ebp
  800c14:	89 e5                	mov    %esp,%ebp
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	6a 00                	push   $0x0
  800c1b:	6a 00                	push   $0x0
  800c1d:	6a 00                	push   $0x0
  800c1f:	6a 00                	push   $0x0
  800c21:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c24:	ba 01 00 00 00       	mov    $0x1,%edx
  800c29:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c2e:	e8 08 fe ff ff       	call   800a3b <syscall>
  800c33:	c9                   	leave
  800c34:	c3                   	ret

00800c35 <sys_env_get_priority>:
  800c35:	55                   	push   %ebp
  800c36:	89 e5                	mov    %esp,%ebp
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	6a 00                	push   $0x0
  800c3d:	6a 00                	push   $0x0
  800c3f:	6a 00                	push   $0x0
  800c41:	6a 00                	push   $0x0
  800c43:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c46:	ba 00 00 00 00       	mov    $0x0,%edx
  800c4b:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c50:	e8 e6 fd ff ff       	call   800a3b <syscall>
  800c55:	c9                   	leave
  800c56:	c3                   	ret

00800c57 <sys_env_set_priority>:
  800c57:	55                   	push   %ebp
  800c58:	89 e5                	mov    %esp,%ebp
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	6a 00                	push   $0x0
  800c5f:	6a 00                	push   $0x0
  800c61:	6a 00                	push   $0x0
  800c63:	ff 75 0c             	push   0xc(%ebp)
  800c66:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c69:	ba 00 00 00 00       	mov    $0x0,%edx
  800c6e:	b8 0e 00 00 00       	mov    $0xe,%eax
  800c73:	e8 c3 fd ff ff       	call   800a3b <syscall>
  800c78:	c9                   	leave
  800c79:	c3                   	ret

00800c7a <duppage>:
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
  800c7d:	56                   	push   %esi
  800c7e:	53                   	push   %ebx
  800c7f:	89 c1                	mov    %eax,%ecx
  800c81:	89 d6                	mov    %edx,%esi
  800c83:	c1 e6 0c             	shl    $0xc,%esi
  800c86:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800c8d:	89 d0                	mov    %edx,%eax
  800c8f:	f7 d0                	not    %eax
  800c91:	a8 05                	test   $0x5,%al
  800c93:	75 5a                	jne    800cef <duppage+0x75>
  800c95:	89 d0                	mov    %edx,%eax
  800c97:	83 e0 18             	and    $0x18,%eax
  800c9a:	83 f8 01             	cmp    $0x1,%eax
  800c9d:	19 c0                	sbb    %eax,%eax
  800c9f:	83 e0 e8             	and    $0xffffffe8,%eax
  800ca2:	83 c0 1d             	add    $0x1d,%eax
  800ca5:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800cab:	74 68                	je     800d15 <duppage+0x9b>
  800cad:	80 cc 08             	or     $0x8,%ah
  800cb0:	89 c3                	mov    %eax,%ebx
  800cb2:	83 ec 0c             	sub    $0xc,%esp
  800cb5:	53                   	push   %ebx
  800cb6:	56                   	push   %esi
  800cb7:	51                   	push   %ecx
  800cb8:	56                   	push   %esi
  800cb9:	6a 00                	push   $0x0
  800cbb:	e8 9f fe ff ff       	call   800b5f <sys_page_map>
  800cc0:	83 c4 20             	add    $0x20,%esp
  800cc3:	85 c0                	test   %eax,%eax
  800cc5:	78 3c                	js     800d03 <duppage+0x89>
  800cc7:	83 ec 0c             	sub    $0xc,%esp
  800cca:	53                   	push   %ebx
  800ccb:	56                   	push   %esi
  800ccc:	6a 00                	push   $0x0
  800cce:	56                   	push   %esi
  800ccf:	6a 00                	push   $0x0
  800cd1:	e8 89 fe ff ff       	call   800b5f <sys_page_map>
  800cd6:	83 c4 20             	add    $0x20,%esp
  800cd9:	85 c0                	test   %eax,%eax
  800cdb:	79 4d                	jns    800d2a <duppage+0xb0>
  800cdd:	50                   	push   %eax
  800cde:	68 e0 17 80 00       	push   $0x8017e0
  800ce3:	6a 57                	push   $0x57
  800ce5:	68 5f 15 80 00       	push   $0x80155f
  800cea:	e8 08 04 00 00       	call   8010f7 <_panic>
  800cef:	83 ec 04             	sub    $0x4,%esp
  800cf2:	68 84 17 80 00       	push   $0x801784
  800cf7:	6a 47                	push   $0x47
  800cf9:	68 5f 15 80 00       	push   $0x80155f
  800cfe:	e8 f4 03 00 00       	call   8010f7 <_panic>
  800d03:	50                   	push   %eax
  800d04:	68 b4 17 80 00       	push   $0x8017b4
  800d09:	6a 53                	push   $0x53
  800d0b:	68 5f 15 80 00       	push   $0x80155f
  800d10:	e8 e2 03 00 00       	call   8010f7 <_panic>
  800d15:	83 ec 0c             	sub    $0xc,%esp
  800d18:	50                   	push   %eax
  800d19:	56                   	push   %esi
  800d1a:	51                   	push   %ecx
  800d1b:	56                   	push   %esi
  800d1c:	6a 00                	push   $0x0
  800d1e:	e8 3c fe ff ff       	call   800b5f <sys_page_map>
  800d23:	83 c4 20             	add    $0x20,%esp
  800d26:	85 c0                	test   %eax,%eax
  800d28:	78 0c                	js     800d36 <duppage+0xbc>
  800d2a:	b8 00 00 00 00       	mov    $0x0,%eax
  800d2f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d32:	5b                   	pop    %ebx
  800d33:	5e                   	pop    %esi
  800d34:	5d                   	pop    %ebp
  800d35:	c3                   	ret
  800d36:	50                   	push   %eax
  800d37:	68 08 18 80 00       	push   $0x801808
  800d3c:	6a 5b                	push   $0x5b
  800d3e:	68 5f 15 80 00       	push   $0x80155f
  800d43:	e8 af 03 00 00       	call   8010f7 <_panic>

00800d48 <dup_or_share>:
  800d48:	55                   	push   %ebp
  800d49:	89 e5                	mov    %esp,%ebp
  800d4b:	57                   	push   %edi
  800d4c:	56                   	push   %esi
  800d4d:	53                   	push   %ebx
  800d4e:	83 ec 0c             	sub    $0xc,%esp
  800d51:	89 c7                	mov    %eax,%edi
  800d53:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d5a:	a8 01                	test   $0x1,%al
  800d5c:	74 33                	je     800d91 <dup_or_share+0x49>
  800d5e:	89 d6                	mov    %edx,%esi
  800d60:	21 c1                	and    %eax,%ecx
  800d62:	89 cb                	mov    %ecx,%ebx
  800d64:	83 e3 02             	and    $0x2,%ebx
  800d67:	89 da                	mov    %ebx,%edx
  800d69:	83 ca 18             	or     $0x18,%edx
  800d6c:	a8 18                	test   $0x18,%al
  800d6e:	0f 45 da             	cmovne %edx,%ebx
  800d71:	c1 e6 0c             	shl    $0xc,%esi
  800d74:	83 e0 1a             	and    $0x1a,%eax
  800d77:	83 f8 02             	cmp    $0x2,%eax
  800d7a:	74 32                	je     800dae <dup_or_share+0x66>
  800d7c:	83 ec 0c             	sub    $0xc,%esp
  800d7f:	53                   	push   %ebx
  800d80:	56                   	push   %esi
  800d81:	57                   	push   %edi
  800d82:	56                   	push   %esi
  800d83:	6a 00                	push   $0x0
  800d85:	e8 d5 fd ff ff       	call   800b5f <sys_page_map>
  800d8a:	83 c4 20             	add    $0x20,%esp
  800d8d:	85 c0                	test   %eax,%eax
  800d8f:	78 08                	js     800d99 <dup_or_share+0x51>
  800d91:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800d94:	5b                   	pop    %ebx
  800d95:	5e                   	pop    %esi
  800d96:	5f                   	pop    %edi
  800d97:	5d                   	pop    %ebp
  800d98:	c3                   	ret
  800d99:	50                   	push   %eax
  800d9a:	68 34 18 80 00       	push   $0x801834
  800d9f:	68 84 00 00 00       	push   $0x84
  800da4:	68 5f 15 80 00       	push   $0x80155f
  800da9:	e8 49 03 00 00       	call   8010f7 <_panic>
  800dae:	83 ec 04             	sub    $0x4,%esp
  800db1:	53                   	push   %ebx
  800db2:	56                   	push   %esi
  800db3:	57                   	push   %edi
  800db4:	e8 82 fd ff ff       	call   800b3b <sys_page_alloc>
  800db9:	83 c4 10             	add    $0x10,%esp
  800dbc:	85 c0                	test   %eax,%eax
  800dbe:	78 57                	js     800e17 <dup_or_share+0xcf>
  800dc0:	83 ec 0c             	sub    $0xc,%esp
  800dc3:	53                   	push   %ebx
  800dc4:	68 00 00 40 00       	push   $0x400000
  800dc9:	6a 00                	push   $0x0
  800dcb:	56                   	push   %esi
  800dcc:	57                   	push   %edi
  800dcd:	e8 8d fd ff ff       	call   800b5f <sys_page_map>
  800dd2:	83 c4 20             	add    $0x20,%esp
  800dd5:	85 c0                	test   %eax,%eax
  800dd7:	78 53                	js     800e2c <dup_or_share+0xe4>
  800dd9:	83 ec 04             	sub    $0x4,%esp
  800ddc:	68 00 10 00 00       	push   $0x1000
  800de1:	56                   	push   %esi
  800de2:	68 00 00 40 00       	push   $0x400000
  800de7:	e8 a5 fa ff ff       	call   800891 <memmove>
  800dec:	83 c4 08             	add    $0x8,%esp
  800def:	68 00 00 40 00       	push   $0x400000
  800df4:	6a 00                	push   $0x0
  800df6:	e8 8a fd ff ff       	call   800b85 <sys_page_unmap>
  800dfb:	83 c4 10             	add    $0x10,%esp
  800dfe:	85 c0                	test   %eax,%eax
  800e00:	79 8f                	jns    800d91 <dup_or_share+0x49>
  800e02:	50                   	push   %eax
  800e03:	68 a9 15 80 00       	push   $0x8015a9
  800e08:	68 8d 00 00 00       	push   $0x8d
  800e0d:	68 5f 15 80 00       	push   $0x80155f
  800e12:	e8 e0 02 00 00       	call   8010f7 <_panic>
  800e17:	50                   	push   %eax
  800e18:	68 54 18 80 00       	push   $0x801854
  800e1d:	68 88 00 00 00       	push   $0x88
  800e22:	68 5f 15 80 00       	push   $0x80155f
  800e27:	e8 cb 02 00 00       	call   8010f7 <_panic>
  800e2c:	50                   	push   %eax
  800e2d:	68 34 18 80 00       	push   $0x801834
  800e32:	68 8a 00 00 00       	push   $0x8a
  800e37:	68 5f 15 80 00       	push   $0x80155f
  800e3c:	e8 b6 02 00 00       	call   8010f7 <_panic>

00800e41 <pgfault>:
  800e41:	55                   	push   %ebp
  800e42:	89 e5                	mov    %esp,%ebp
  800e44:	53                   	push   %ebx
  800e45:	83 ec 08             	sub    $0x8,%esp
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	8b 18                	mov    (%eax),%ebx
  800e4d:	89 d8                	mov    %ebx,%eax
  800e4f:	c1 e8 0c             	shr    $0xc,%eax
  800e52:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e59:	6a 07                	push   $0x7
  800e5b:	68 00 f0 7f 00       	push   $0x7ff000
  800e60:	6a 00                	push   $0x0
  800e62:	e8 d4 fc ff ff       	call   800b3b <sys_page_alloc>
  800e67:	83 c4 10             	add    $0x10,%esp
  800e6a:	85 c0                	test   %eax,%eax
  800e6c:	78 51                	js     800ebf <pgfault+0x7e>
  800e6e:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800e74:	83 ec 04             	sub    $0x4,%esp
  800e77:	68 00 10 00 00       	push   $0x1000
  800e7c:	53                   	push   %ebx
  800e7d:	68 00 f0 7f 00       	push   $0x7ff000
  800e82:	e8 0a fa ff ff       	call   800891 <memmove>
  800e87:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800e8e:	53                   	push   %ebx
  800e8f:	6a 00                	push   $0x0
  800e91:	68 00 f0 7f 00       	push   $0x7ff000
  800e96:	6a 00                	push   $0x0
  800e98:	e8 c2 fc ff ff       	call   800b5f <sys_page_map>
  800e9d:	83 c4 20             	add    $0x20,%esp
  800ea0:	85 c0                	test   %eax,%eax
  800ea2:	78 2d                	js     800ed1 <pgfault+0x90>
  800ea4:	83 ec 08             	sub    $0x8,%esp
  800ea7:	68 00 f0 7f 00       	push   $0x7ff000
  800eac:	6a 00                	push   $0x0
  800eae:	e8 d2 fc ff ff       	call   800b85 <sys_page_unmap>
  800eb3:	83 c4 10             	add    $0x10,%esp
  800eb6:	85 c0                	test   %eax,%eax
  800eb8:	78 29                	js     800ee3 <pgfault+0xa2>
  800eba:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ebd:	c9                   	leave
  800ebe:	c3                   	ret
  800ebf:	50                   	push   %eax
  800ec0:	68 6a 15 80 00       	push   $0x80156a
  800ec5:	6a 27                	push   $0x27
  800ec7:	68 5f 15 80 00       	push   $0x80155f
  800ecc:	e8 26 02 00 00       	call   8010f7 <_panic>
  800ed1:	50                   	push   %eax
  800ed2:	68 86 15 80 00       	push   $0x801586
  800ed7:	6a 2c                	push   $0x2c
  800ed9:	68 5f 15 80 00       	push   $0x80155f
  800ede:	e8 14 02 00 00       	call   8010f7 <_panic>
  800ee3:	50                   	push   %eax
  800ee4:	68 a0 15 80 00       	push   $0x8015a0
  800ee9:	6a 2f                	push   $0x2f
  800eeb:	68 5f 15 80 00       	push   $0x80155f
  800ef0:	e8 02 02 00 00       	call   8010f7 <_panic>

00800ef5 <fork_v0>:
  800ef5:	55                   	push   %ebp
  800ef6:	89 e5                	mov    %esp,%ebp
  800ef8:	56                   	push   %esi
  800ef9:	53                   	push   %ebx
  800efa:	b8 07 00 00 00       	mov    $0x7,%eax
  800eff:	cd 30                	int    $0x30
  800f01:	89 c6                	mov    %eax,%esi
  800f03:	85 c0                	test   %eax,%eax
  800f05:	78 20                	js     800f27 <fork_v0+0x32>
  800f07:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f0c:	75 39                	jne    800f47 <fork_v0+0x52>
  800f0e:	e8 dd fb ff ff       	call   800af0 <sys_getenvid>
  800f13:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f18:	c1 e0 07             	shl    $0x7,%eax
  800f1b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f20:	a3 04 20 80 00       	mov    %eax,0x802004
  800f25:	eb 54                	jmp    800f7b <fork_v0+0x86>
  800f27:	50                   	push   %eax
  800f28:	68 bc 15 80 00       	push   $0x8015bc
  800f2d:	68 a2 00 00 00       	push   $0xa2
  800f32:	68 5f 15 80 00       	push   $0x80155f
  800f37:	e8 bb 01 00 00       	call   8010f7 <_panic>
  800f3c:	83 c3 01             	add    $0x1,%ebx
  800f3f:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f45:	74 22                	je     800f69 <fork_v0+0x74>
  800f47:	89 d8                	mov    %ebx,%eax
  800f49:	c1 e8 0a             	shr    $0xa,%eax
  800f4c:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f53:	f7 d0                	not    %eax
  800f55:	a8 05                	test   $0x5,%al
  800f57:	75 e3                	jne    800f3c <fork_v0+0x47>
  800f59:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f5e:	89 da                	mov    %ebx,%edx
  800f60:	89 f0                	mov    %esi,%eax
  800f62:	e8 e1 fd ff ff       	call   800d48 <dup_or_share>
  800f67:	eb d3                	jmp    800f3c <fork_v0+0x47>
  800f69:	83 ec 08             	sub    $0x8,%esp
  800f6c:	6a 02                	push   $0x2
  800f6e:	56                   	push   %esi
  800f6f:	e8 34 fc ff ff       	call   800ba8 <sys_env_set_status>
  800f74:	83 c4 10             	add    $0x10,%esp
  800f77:	85 c0                	test   %eax,%eax
  800f79:	78 09                	js     800f84 <fork_v0+0x8f>
  800f7b:	89 f0                	mov    %esi,%eax
  800f7d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f80:	5b                   	pop    %ebx
  800f81:	5e                   	pop    %esi
  800f82:	5d                   	pop    %ebp
  800f83:	c3                   	ret
  800f84:	50                   	push   %eax
  800f85:	68 cc 15 80 00       	push   $0x8015cc
  800f8a:	68 b8 00 00 00       	push   $0xb8
  800f8f:	68 5f 15 80 00       	push   $0x80155f
  800f94:	e8 5e 01 00 00       	call   8010f7 <_panic>

00800f99 <fork>:
  800f99:	55                   	push   %ebp
  800f9a:	89 e5                	mov    %esp,%ebp
  800f9c:	57                   	push   %edi
  800f9d:	56                   	push   %esi
  800f9e:	53                   	push   %ebx
  800f9f:	83 ec 18             	sub    $0x18,%esp
  800fa2:	68 41 0e 80 00       	push   $0x800e41
  800fa7:	e8 91 01 00 00       	call   80113d <set_pgfault_handler>
  800fac:	e8 3f fb ff ff       	call   800af0 <sys_getenvid>
  800fb1:	89 04 24             	mov    %eax,(%esp)
  800fb4:	e8 7c fc ff ff       	call   800c35 <sys_env_get_priority>
  800fb9:	89 c7                	mov    %eax,%edi
  800fbb:	b8 07 00 00 00       	mov    $0x7,%eax
  800fc0:	cd 30                	int    $0x30
  800fc2:	89 c6                	mov    %eax,%esi
  800fc4:	83 c4 10             	add    $0x10,%esp
  800fc7:	85 c0                	test   %eax,%eax
  800fc9:	78 35                	js     801000 <fork+0x67>
  800fcb:	bb 00 00 00 00       	mov    $0x0,%ebx
  800fd0:	75 56                	jne    801028 <fork+0x8f>
  800fd2:	e8 19 fb ff ff       	call   800af0 <sys_getenvid>
  800fd7:	25 ff 03 00 00       	and    $0x3ff,%eax
  800fdc:	c1 e0 07             	shl    $0x7,%eax
  800fdf:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800fe4:	a3 04 20 80 00       	mov    %eax,0x802004
  800fe9:	e8 02 fb ff ff       	call   800af0 <sys_getenvid>
  800fee:	83 ec 08             	sub    $0x8,%esp
  800ff1:	57                   	push   %edi
  800ff2:	50                   	push   %eax
  800ff3:	e8 5f fc ff ff       	call   800c57 <sys_env_set_priority>
  800ff8:	83 c4 10             	add    $0x10,%esp
  800ffb:	e9 94 00 00 00       	jmp    801094 <fork+0xfb>
  801000:	50                   	push   %eax
  801001:	68 bc 15 80 00       	push   $0x8015bc
  801006:	68 d5 00 00 00       	push   $0xd5
  80100b:	68 5f 15 80 00       	push   $0x80155f
  801010:	e8 e2 00 00 00       	call   8010f7 <_panic>
  801015:	83 c3 01             	add    $0x1,%ebx
  801018:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  80101e:	74 32                	je     801052 <fork+0xb9>
  801020:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801026:	74 ed                	je     801015 <fork+0x7c>
  801028:	89 d8                	mov    %ebx,%eax
  80102a:	c1 e8 0a             	shr    $0xa,%eax
  80102d:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801034:	f7 d0                	not    %eax
  801036:	a8 05                	test   $0x5,%al
  801038:	75 db                	jne    801015 <fork+0x7c>
  80103a:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801041:	f7 d0                	not    %eax
  801043:	a8 05                	test   $0x5,%al
  801045:	75 ce                	jne    801015 <fork+0x7c>
  801047:	89 da                	mov    %ebx,%edx
  801049:	89 f0                	mov    %esi,%eax
  80104b:	e8 2a fc ff ff       	call   800c7a <duppage>
  801050:	eb c3                	jmp    801015 <fork+0x7c>
  801052:	83 ec 04             	sub    $0x4,%esp
  801055:	6a 07                	push   $0x7
  801057:	68 00 f0 bf ee       	push   $0xeebff000
  80105c:	56                   	push   %esi
  80105d:	e8 d9 fa ff ff       	call   800b3b <sys_page_alloc>
  801062:	83 c4 10             	add    $0x10,%esp
  801065:	85 c0                	test   %eax,%eax
  801067:	78 35                	js     80109e <fork+0x105>
  801069:	a1 04 20 80 00       	mov    0x802004,%eax
  80106e:	8b 40 64             	mov    0x64(%eax),%eax
  801071:	83 ec 08             	sub    $0x8,%esp
  801074:	50                   	push   %eax
  801075:	56                   	push   %esi
  801076:	e8 50 fb ff ff       	call   800bcb <sys_env_set_pgfault_upcall>
  80107b:	83 c4 10             	add    $0x10,%esp
  80107e:	85 c0                	test   %eax,%eax
  801080:	78 31                	js     8010b3 <fork+0x11a>
  801082:	83 ec 08             	sub    $0x8,%esp
  801085:	6a 02                	push   $0x2
  801087:	56                   	push   %esi
  801088:	e8 1b fb ff ff       	call   800ba8 <sys_env_set_status>
  80108d:	83 c4 10             	add    $0x10,%esp
  801090:	85 c0                	test   %eax,%eax
  801092:	78 34                	js     8010c8 <fork+0x12f>
  801094:	89 f0                	mov    %esi,%eax
  801096:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801099:	5b                   	pop    %ebx
  80109a:	5e                   	pop    %esi
  80109b:	5f                   	pop    %edi
  80109c:	5d                   	pop    %ebp
  80109d:	c3                   	ret
  80109e:	50                   	push   %eax
  80109f:	68 78 18 80 00       	push   $0x801878
  8010a4:	68 f3 00 00 00       	push   $0xf3
  8010a9:	68 5f 15 80 00       	push   $0x80155f
  8010ae:	e8 44 00 00 00       	call   8010f7 <_panic>
  8010b3:	50                   	push   %eax
  8010b4:	68 a4 18 80 00       	push   $0x8018a4
  8010b9:	68 f6 00 00 00       	push   $0xf6
  8010be:	68 5f 15 80 00       	push   $0x80155f
  8010c3:	e8 2f 00 00 00       	call   8010f7 <_panic>
  8010c8:	50                   	push   %eax
  8010c9:	68 cc 15 80 00       	push   $0x8015cc
  8010ce:	68 f9 00 00 00       	push   $0xf9
  8010d3:	68 5f 15 80 00       	push   $0x80155f
  8010d8:	e8 1a 00 00 00       	call   8010f7 <_panic>

008010dd <sfork>:
  8010dd:	55                   	push   %ebp
  8010de:	89 e5                	mov    %esp,%ebp
  8010e0:	83 ec 0c             	sub    $0xc,%esp
  8010e3:	68 e3 15 80 00       	push   $0x8015e3
  8010e8:	68 02 01 00 00       	push   $0x102
  8010ed:	68 5f 15 80 00       	push   $0x80155f
  8010f2:	e8 00 00 00 00       	call   8010f7 <_panic>

008010f7 <_panic>:
  8010f7:	55                   	push   %ebp
  8010f8:	89 e5                	mov    %esp,%ebp
  8010fa:	56                   	push   %esi
  8010fb:	53                   	push   %ebx
  8010fc:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8010ff:	8b 35 00 20 80 00    	mov    0x802000,%esi
  801105:	e8 e6 f9 ff ff       	call   800af0 <sys_getenvid>
  80110a:	83 ec 0c             	sub    $0xc,%esp
  80110d:	ff 75 0c             	push   0xc(%ebp)
  801110:	ff 75 08             	push   0x8(%ebp)
  801113:	56                   	push   %esi
  801114:	50                   	push   %eax
  801115:	68 d8 18 80 00       	push   $0x8018d8
  80111a:	e8 a3 f0 ff ff       	call   8001c2 <cprintf>
  80111f:	83 c4 18             	add    $0x18,%esp
  801122:	53                   	push   %ebx
  801123:	ff 75 10             	push   0x10(%ebp)
  801126:	e8 46 f0 ff ff       	call   800171 <vcprintf>
  80112b:	c7 04 24 5d 14 80 00 	movl   $0x80145d,(%esp)
  801132:	e8 8b f0 ff ff       	call   8001c2 <cprintf>
  801137:	83 c4 10             	add    $0x10,%esp
  80113a:	cc                   	int3
  80113b:	eb fd                	jmp    80113a <_panic+0x43>

0080113d <set_pgfault_handler>:
  80113d:	55                   	push   %ebp
  80113e:	89 e5                	mov    %esp,%ebp
  801140:	83 ec 08             	sub    $0x8,%esp
  801143:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  80114a:	74 0a                	je     801156 <set_pgfault_handler+0x19>
  80114c:	8b 45 08             	mov    0x8(%ebp),%eax
  80114f:	a3 08 20 80 00       	mov    %eax,0x802008
  801154:	c9                   	leave
  801155:	c3                   	ret
  801156:	83 ec 04             	sub    $0x4,%esp
  801159:	6a 07                	push   $0x7
  80115b:	68 00 f0 bf ee       	push   $0xeebff000
  801160:	6a 00                	push   $0x0
  801162:	e8 d4 f9 ff ff       	call   800b3b <sys_page_alloc>
  801167:	83 c4 10             	add    $0x10,%esp
  80116a:	85 c0                	test   %eax,%eax
  80116c:	78 e6                	js     801154 <set_pgfault_handler+0x17>
  80116e:	83 ec 08             	sub    $0x8,%esp
  801171:	68 86 11 80 00       	push   $0x801186
  801176:	6a 00                	push   $0x0
  801178:	e8 4e fa ff ff       	call   800bcb <sys_env_set_pgfault_upcall>
  80117d:	83 c4 10             	add    $0x10,%esp
  801180:	85 c0                	test   %eax,%eax
  801182:	79 c8                	jns    80114c <set_pgfault_handler+0xf>
  801184:	eb ce                	jmp    801154 <set_pgfault_handler+0x17>

00801186 <_pgfault_upcall>:
  801186:	54                   	push   %esp
  801187:	a1 08 20 80 00       	mov    0x802008,%eax
  80118c:	ff d0                	call   *%eax
  80118e:	83 c4 04             	add    $0x4,%esp
  801191:	8b 44 24 28          	mov    0x28(%esp),%eax
  801195:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801199:	83 eb 04             	sub    $0x4,%ebx
  80119c:	89 03                	mov    %eax,(%ebx)
  80119e:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  8011a2:	58                   	pop    %eax
  8011a3:	58                   	pop    %eax
  8011a4:	61                   	popa
  8011a5:	83 c4 04             	add    $0x4,%esp
  8011a8:	9d                   	popf
  8011a9:	5c                   	pop    %esp
  8011aa:	c3                   	ret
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
