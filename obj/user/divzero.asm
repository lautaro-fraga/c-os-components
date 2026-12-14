
obj/user/divzero:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 23 00 00 00       	call   800054 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 10             	sub    $0x10,%esp
  800039:	c7 05 04 20 80 00 00 	movl   $0x0,0x802004
  800040:	00 00 00 
  800043:	6a 00                	push   $0x0
  800045:	68 e0 0e 80 00       	push   $0x800ee0
  80004a:	e8 f6 00 00 00       	call   800145 <cprintf>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	c9                   	leave
  800053:	c3                   	ret

00800054 <libmain>:
  800054:	55                   	push   %ebp
  800055:	89 e5                	mov    %esp,%ebp
  800057:	56                   	push   %esi
  800058:	53                   	push   %ebx
  800059:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80005c:	8b 75 0c             	mov    0xc(%ebp),%esi
  80005f:	e8 0f 0a 00 00       	call   800a73 <sys_getenvid>
  800064:	85 c0                	test   %eax,%eax
  800066:	78 12                	js     80007a <libmain+0x26>
  800068:	25 ff 03 00 00       	and    $0x3ff,%eax
  80006d:	c1 e0 07             	shl    $0x7,%eax
  800070:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800075:	a3 08 20 80 00       	mov    %eax,0x802008
  80007a:	85 db                	test   %ebx,%ebx
  80007c:	7e 07                	jle    800085 <libmain+0x31>
  80007e:	8b 06                	mov    (%esi),%eax
  800080:	a3 00 20 80 00       	mov    %eax,0x802000
  800085:	83 ec 08             	sub    $0x8,%esp
  800088:	56                   	push   %esi
  800089:	53                   	push   %ebx
  80008a:	e8 a4 ff ff ff       	call   800033 <umain>
  80008f:	e8 0a 00 00 00       	call   80009e <exit>
  800094:	83 c4 10             	add    $0x10,%esp
  800097:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80009a:	5b                   	pop    %ebx
  80009b:	5e                   	pop    %esi
  80009c:	5d                   	pop    %ebp
  80009d:	c3                   	ret

0080009e <exit>:
  80009e:	55                   	push   %ebp
  80009f:	89 e5                	mov    %esp,%ebp
  8000a1:	83 ec 14             	sub    $0x14,%esp
  8000a4:	6a 00                	push   $0x0
  8000a6:	e8 a6 09 00 00       	call   800a51 <sys_env_destroy>
  8000ab:	83 c4 10             	add    $0x10,%esp
  8000ae:	c9                   	leave
  8000af:	c3                   	ret

008000b0 <putch>:
  8000b0:	55                   	push   %ebp
  8000b1:	89 e5                	mov    %esp,%ebp
  8000b3:	53                   	push   %ebx
  8000b4:	83 ec 04             	sub    $0x4,%esp
  8000b7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000ba:	8b 13                	mov    (%ebx),%edx
  8000bc:	8d 42 01             	lea    0x1(%edx),%eax
  8000bf:	89 03                	mov    %eax,(%ebx)
  8000c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000c4:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8000c8:	3d ff 00 00 00       	cmp    $0xff,%eax
  8000cd:	74 09                	je     8000d8 <putch+0x28>
  8000cf:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8000d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000d6:	c9                   	leave
  8000d7:	c3                   	ret
  8000d8:	83 ec 08             	sub    $0x8,%esp
  8000db:	68 ff 00 00 00       	push   $0xff
  8000e0:	8d 43 08             	lea    0x8(%ebx),%eax
  8000e3:	50                   	push   %eax
  8000e4:	e8 1e 09 00 00       	call   800a07 <sys_cputs>
  8000e9:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8000ef:	83 c4 10             	add    $0x10,%esp
  8000f2:	eb db                	jmp    8000cf <putch+0x1f>

008000f4 <vcprintf>:
  8000f4:	55                   	push   %ebp
  8000f5:	89 e5                	mov    %esp,%ebp
  8000f7:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8000fd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800104:	00 00 00 
  800107:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80010e:	00 00 00 
  800111:	ff 75 0c             	push   0xc(%ebp)
  800114:	ff 75 08             	push   0x8(%ebp)
  800117:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80011d:	50                   	push   %eax
  80011e:	68 b0 00 80 00       	push   $0x8000b0
  800123:	e8 74 01 00 00       	call   80029c <vprintfmt>
  800128:	83 c4 08             	add    $0x8,%esp
  80012b:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800131:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800137:	50                   	push   %eax
  800138:	e8 ca 08 00 00       	call   800a07 <sys_cputs>
  80013d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800143:	c9                   	leave
  800144:	c3                   	ret

00800145 <cprintf>:
  800145:	55                   	push   %ebp
  800146:	89 e5                	mov    %esp,%ebp
  800148:	83 ec 10             	sub    $0x10,%esp
  80014b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80014e:	50                   	push   %eax
  80014f:	ff 75 08             	push   0x8(%ebp)
  800152:	e8 9d ff ff ff       	call   8000f4 <vcprintf>
  800157:	c9                   	leave
  800158:	c3                   	ret

00800159 <printnum>:
  800159:	55                   	push   %ebp
  80015a:	89 e5                	mov    %esp,%ebp
  80015c:	57                   	push   %edi
  80015d:	56                   	push   %esi
  80015e:	53                   	push   %ebx
  80015f:	83 ec 1c             	sub    $0x1c,%esp
  800162:	89 c7                	mov    %eax,%edi
  800164:	89 d6                	mov    %edx,%esi
  800166:	8b 45 08             	mov    0x8(%ebp),%eax
  800169:	8b 55 0c             	mov    0xc(%ebp),%edx
  80016c:	89 d1                	mov    %edx,%ecx
  80016e:	89 c2                	mov    %eax,%edx
  800170:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800173:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800176:	8b 45 10             	mov    0x10(%ebp),%eax
  800179:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80017c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80017f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800186:	39 c2                	cmp    %eax,%edx
  800188:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  80018b:	72 3e                	jb     8001cb <printnum+0x72>
  80018d:	83 ec 0c             	sub    $0xc,%esp
  800190:	ff 75 18             	push   0x18(%ebp)
  800193:	83 eb 01             	sub    $0x1,%ebx
  800196:	53                   	push   %ebx
  800197:	50                   	push   %eax
  800198:	83 ec 08             	sub    $0x8,%esp
  80019b:	ff 75 e4             	push   -0x1c(%ebp)
  80019e:	ff 75 e0             	push   -0x20(%ebp)
  8001a1:	ff 75 dc             	push   -0x24(%ebp)
  8001a4:	ff 75 d8             	push   -0x28(%ebp)
  8001a7:	e8 a4 0a 00 00       	call   800c50 <__udivdi3>
  8001ac:	83 c4 18             	add    $0x18,%esp
  8001af:	52                   	push   %edx
  8001b0:	50                   	push   %eax
  8001b1:	89 f2                	mov    %esi,%edx
  8001b3:	89 f8                	mov    %edi,%eax
  8001b5:	e8 9f ff ff ff       	call   800159 <printnum>
  8001ba:	83 c4 20             	add    $0x20,%esp
  8001bd:	eb 13                	jmp    8001d2 <printnum+0x79>
  8001bf:	83 ec 08             	sub    $0x8,%esp
  8001c2:	56                   	push   %esi
  8001c3:	ff 75 18             	push   0x18(%ebp)
  8001c6:	ff d7                	call   *%edi
  8001c8:	83 c4 10             	add    $0x10,%esp
  8001cb:	83 eb 01             	sub    $0x1,%ebx
  8001ce:	85 db                	test   %ebx,%ebx
  8001d0:	7f ed                	jg     8001bf <printnum+0x66>
  8001d2:	83 ec 08             	sub    $0x8,%esp
  8001d5:	56                   	push   %esi
  8001d6:	83 ec 04             	sub    $0x4,%esp
  8001d9:	ff 75 e4             	push   -0x1c(%ebp)
  8001dc:	ff 75 e0             	push   -0x20(%ebp)
  8001df:	ff 75 dc             	push   -0x24(%ebp)
  8001e2:	ff 75 d8             	push   -0x28(%ebp)
  8001e5:	e8 96 0b 00 00       	call   800d80 <__umoddi3>
  8001ea:	83 c4 14             	add    $0x14,%esp
  8001ed:	0f be 80 f8 0e 80 00 	movsbl 0x800ef8(%eax),%eax
  8001f4:	50                   	push   %eax
  8001f5:	ff d7                	call   *%edi
  8001f7:	83 c4 10             	add    $0x10,%esp
  8001fa:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001fd:	5b                   	pop    %ebx
  8001fe:	5e                   	pop    %esi
  8001ff:	5f                   	pop    %edi
  800200:	5d                   	pop    %ebp
  800201:	c3                   	ret

00800202 <getuint>:
  800202:	83 fa 01             	cmp    $0x1,%edx
  800205:	7f 13                	jg     80021a <getuint+0x18>
  800207:	85 d2                	test   %edx,%edx
  800209:	74 1c                	je     800227 <getuint+0x25>
  80020b:	8b 10                	mov    (%eax),%edx
  80020d:	8d 4a 04             	lea    0x4(%edx),%ecx
  800210:	89 08                	mov    %ecx,(%eax)
  800212:	8b 02                	mov    (%edx),%eax
  800214:	ba 00 00 00 00       	mov    $0x0,%edx
  800219:	c3                   	ret
  80021a:	8b 10                	mov    (%eax),%edx
  80021c:	8d 4a 08             	lea    0x8(%edx),%ecx
  80021f:	89 08                	mov    %ecx,(%eax)
  800221:	8b 02                	mov    (%edx),%eax
  800223:	8b 52 04             	mov    0x4(%edx),%edx
  800226:	c3                   	ret
  800227:	8b 10                	mov    (%eax),%edx
  800229:	8d 4a 04             	lea    0x4(%edx),%ecx
  80022c:	89 08                	mov    %ecx,(%eax)
  80022e:	8b 02                	mov    (%edx),%eax
  800230:	ba 00 00 00 00       	mov    $0x0,%edx
  800235:	c3                   	ret

00800236 <getint>:
  800236:	83 fa 01             	cmp    $0x1,%edx
  800239:	7f 0f                	jg     80024a <getint+0x14>
  80023b:	85 d2                	test   %edx,%edx
  80023d:	74 18                	je     800257 <getint+0x21>
  80023f:	8b 10                	mov    (%eax),%edx
  800241:	8d 4a 04             	lea    0x4(%edx),%ecx
  800244:	89 08                	mov    %ecx,(%eax)
  800246:	8b 02                	mov    (%edx),%eax
  800248:	99                   	cltd
  800249:	c3                   	ret
  80024a:	8b 10                	mov    (%eax),%edx
  80024c:	8d 4a 08             	lea    0x8(%edx),%ecx
  80024f:	89 08                	mov    %ecx,(%eax)
  800251:	8b 02                	mov    (%edx),%eax
  800253:	8b 52 04             	mov    0x4(%edx),%edx
  800256:	c3                   	ret
  800257:	8b 10                	mov    (%eax),%edx
  800259:	8d 4a 04             	lea    0x4(%edx),%ecx
  80025c:	89 08                	mov    %ecx,(%eax)
  80025e:	8b 02                	mov    (%edx),%eax
  800260:	99                   	cltd
  800261:	c3                   	ret

00800262 <sprintputch>:
  800262:	55                   	push   %ebp
  800263:	89 e5                	mov    %esp,%ebp
  800265:	8b 45 0c             	mov    0xc(%ebp),%eax
  800268:	83 40 08 01          	addl   $0x1,0x8(%eax)
  80026c:	8b 10                	mov    (%eax),%edx
  80026e:	3b 50 04             	cmp    0x4(%eax),%edx
  800271:	73 0a                	jae    80027d <sprintputch+0x1b>
  800273:	8d 4a 01             	lea    0x1(%edx),%ecx
  800276:	89 08                	mov    %ecx,(%eax)
  800278:	8b 45 08             	mov    0x8(%ebp),%eax
  80027b:	88 02                	mov    %al,(%edx)
  80027d:	5d                   	pop    %ebp
  80027e:	c3                   	ret

0080027f <printfmt>:
  80027f:	55                   	push   %ebp
  800280:	89 e5                	mov    %esp,%ebp
  800282:	83 ec 08             	sub    $0x8,%esp
  800285:	8d 45 14             	lea    0x14(%ebp),%eax
  800288:	50                   	push   %eax
  800289:	ff 75 10             	push   0x10(%ebp)
  80028c:	ff 75 0c             	push   0xc(%ebp)
  80028f:	ff 75 08             	push   0x8(%ebp)
  800292:	e8 05 00 00 00       	call   80029c <vprintfmt>
  800297:	83 c4 10             	add    $0x10,%esp
  80029a:	c9                   	leave
  80029b:	c3                   	ret

0080029c <vprintfmt>:
  80029c:	55                   	push   %ebp
  80029d:	89 e5                	mov    %esp,%ebp
  80029f:	57                   	push   %edi
  8002a0:	56                   	push   %esi
  8002a1:	53                   	push   %ebx
  8002a2:	83 ec 2c             	sub    $0x2c,%esp
  8002a5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002a8:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002ab:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002ae:	eb 0a                	jmp    8002ba <vprintfmt+0x1e>
  8002b0:	83 ec 08             	sub    $0x8,%esp
  8002b3:	56                   	push   %esi
  8002b4:	50                   	push   %eax
  8002b5:	ff d3                	call   *%ebx
  8002b7:	83 c4 10             	add    $0x10,%esp
  8002ba:	83 c7 01             	add    $0x1,%edi
  8002bd:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8002c1:	83 f8 25             	cmp    $0x25,%eax
  8002c4:	74 0c                	je     8002d2 <vprintfmt+0x36>
  8002c6:	85 c0                	test   %eax,%eax
  8002c8:	75 e6                	jne    8002b0 <vprintfmt+0x14>
  8002ca:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002cd:	5b                   	pop    %ebx
  8002ce:	5e                   	pop    %esi
  8002cf:	5f                   	pop    %edi
  8002d0:	5d                   	pop    %ebp
  8002d1:	c3                   	ret
  8002d2:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8002d6:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8002dd:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8002e4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8002eb:	b9 00 00 00 00       	mov    $0x0,%ecx
  8002f0:	8d 47 01             	lea    0x1(%edi),%eax
  8002f3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8002f6:	0f b6 17             	movzbl (%edi),%edx
  8002f9:	8d 42 dd             	lea    -0x23(%edx),%eax
  8002fc:	3c 55                	cmp    $0x55,%al
  8002fe:	0f 87 c3 02 00 00    	ja     8005c7 <vprintfmt+0x32b>
  800304:	0f b6 c0             	movzbl %al,%eax
  800307:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  80030e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800311:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800315:	eb d9                	jmp    8002f0 <vprintfmt+0x54>
  800317:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80031a:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80031e:	eb d0                	jmp    8002f0 <vprintfmt+0x54>
  800320:	0f b6 d2             	movzbl %dl,%edx
  800323:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800326:	b8 00 00 00 00       	mov    $0x0,%eax
  80032b:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80032e:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800331:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800335:	0f be 17             	movsbl (%edi),%edx
  800338:	8d 4a d0             	lea    -0x30(%edx),%ecx
  80033b:	83 f9 09             	cmp    $0x9,%ecx
  80033e:	77 52                	ja     800392 <vprintfmt+0xf6>
  800340:	83 c7 01             	add    $0x1,%edi
  800343:	eb e9                	jmp    80032e <vprintfmt+0x92>
  800345:	8b 45 14             	mov    0x14(%ebp),%eax
  800348:	8d 50 04             	lea    0x4(%eax),%edx
  80034b:	89 55 14             	mov    %edx,0x14(%ebp)
  80034e:	8b 00                	mov    (%eax),%eax
  800350:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800353:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800356:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80035a:	79 94                	jns    8002f0 <vprintfmt+0x54>
  80035c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80035f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800362:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800369:	eb 85                	jmp    8002f0 <vprintfmt+0x54>
  80036b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80036e:	85 d2                	test   %edx,%edx
  800370:	b8 00 00 00 00       	mov    $0x0,%eax
  800375:	0f 49 c2             	cmovns %edx,%eax
  800378:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80037b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80037e:	e9 6d ff ff ff       	jmp    8002f0 <vprintfmt+0x54>
  800383:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800386:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80038d:	e9 5e ff ff ff       	jmp    8002f0 <vprintfmt+0x54>
  800392:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800395:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800398:	eb bc                	jmp    800356 <vprintfmt+0xba>
  80039a:	83 c1 01             	add    $0x1,%ecx
  80039d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003a0:	e9 4b ff ff ff       	jmp    8002f0 <vprintfmt+0x54>
  8003a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8003a8:	8d 50 04             	lea    0x4(%eax),%edx
  8003ab:	89 55 14             	mov    %edx,0x14(%ebp)
  8003ae:	83 ec 08             	sub    $0x8,%esp
  8003b1:	56                   	push   %esi
  8003b2:	ff 30                	push   (%eax)
  8003b4:	ff d3                	call   *%ebx
  8003b6:	83 c4 10             	add    $0x10,%esp
  8003b9:	e9 a0 01 00 00       	jmp    80055e <vprintfmt+0x2c2>
  8003be:	8b 45 14             	mov    0x14(%ebp),%eax
  8003c1:	8d 50 04             	lea    0x4(%eax),%edx
  8003c4:	89 55 14             	mov    %edx,0x14(%ebp)
  8003c7:	8b 10                	mov    (%eax),%edx
  8003c9:	89 d0                	mov    %edx,%eax
  8003cb:	f7 d8                	neg    %eax
  8003cd:	0f 48 c2             	cmovs  %edx,%eax
  8003d0:	83 f8 08             	cmp    $0x8,%eax
  8003d3:	7f 20                	jg     8003f5 <vprintfmt+0x159>
  8003d5:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  8003dc:	85 d2                	test   %edx,%edx
  8003de:	74 15                	je     8003f5 <vprintfmt+0x159>
  8003e0:	52                   	push   %edx
  8003e1:	68 19 0f 80 00       	push   $0x800f19
  8003e6:	56                   	push   %esi
  8003e7:	53                   	push   %ebx
  8003e8:	e8 92 fe ff ff       	call   80027f <printfmt>
  8003ed:	83 c4 10             	add    $0x10,%esp
  8003f0:	e9 69 01 00 00       	jmp    80055e <vprintfmt+0x2c2>
  8003f5:	50                   	push   %eax
  8003f6:	68 10 0f 80 00       	push   $0x800f10
  8003fb:	56                   	push   %esi
  8003fc:	53                   	push   %ebx
  8003fd:	e8 7d fe ff ff       	call   80027f <printfmt>
  800402:	83 c4 10             	add    $0x10,%esp
  800405:	e9 54 01 00 00       	jmp    80055e <vprintfmt+0x2c2>
  80040a:	8b 45 14             	mov    0x14(%ebp),%eax
  80040d:	8d 50 04             	lea    0x4(%eax),%edx
  800410:	89 55 14             	mov    %edx,0x14(%ebp)
  800413:	8b 08                	mov    (%eax),%ecx
  800415:	85 c9                	test   %ecx,%ecx
  800417:	b8 09 0f 80 00       	mov    $0x800f09,%eax
  80041c:	0f 45 c1             	cmovne %ecx,%eax
  80041f:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800422:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800426:	7e 06                	jle    80042e <vprintfmt+0x192>
  800428:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  80042c:	75 0b                	jne    800439 <vprintfmt+0x19d>
  80042e:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800431:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800434:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800437:	eb 5c                	jmp    800495 <vprintfmt+0x1f9>
  800439:	83 ec 08             	sub    $0x8,%esp
  80043c:	ff 75 d0             	push   -0x30(%ebp)
  80043f:	ff 75 cc             	push   -0x34(%ebp)
  800442:	e8 20 02 00 00       	call   800667 <strnlen>
  800447:	89 c2                	mov    %eax,%edx
  800449:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80044c:	29 d0                	sub    %edx,%eax
  80044e:	83 c4 10             	add    $0x10,%esp
  800451:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800455:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800458:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80045b:	89 c3                	mov    %eax,%ebx
  80045d:	eb 0e                	jmp    80046d <vprintfmt+0x1d1>
  80045f:	83 ec 08             	sub    $0x8,%esp
  800462:	56                   	push   %esi
  800463:	57                   	push   %edi
  800464:	ff 55 08             	call   *0x8(%ebp)
  800467:	83 eb 01             	sub    $0x1,%ebx
  80046a:	83 c4 10             	add    $0x10,%esp
  80046d:	85 db                	test   %ebx,%ebx
  80046f:	7f ee                	jg     80045f <vprintfmt+0x1c3>
  800471:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800474:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800477:	85 c0                	test   %eax,%eax
  800479:	ba 00 00 00 00       	mov    $0x0,%edx
  80047e:	0f 49 d0             	cmovns %eax,%edx
  800481:	29 d0                	sub    %edx,%eax
  800483:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800486:	eb a6                	jmp    80042e <vprintfmt+0x192>
  800488:	83 ec 08             	sub    $0x8,%esp
  80048b:	56                   	push   %esi
  80048c:	52                   	push   %edx
  80048d:	ff 55 08             	call   *0x8(%ebp)
  800490:	83 c4 10             	add    $0x10,%esp
  800493:	89 d9                	mov    %ebx,%ecx
  800495:	8d 59 01             	lea    0x1(%ecx),%ebx
  800498:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80049c:	0f be d0             	movsbl %al,%edx
  80049f:	85 d2                	test   %edx,%edx
  8004a1:	74 28                	je     8004cb <vprintfmt+0x22f>
  8004a3:	85 ff                	test   %edi,%edi
  8004a5:	78 05                	js     8004ac <vprintfmt+0x210>
  8004a7:	83 ef 01             	sub    $0x1,%edi
  8004aa:	78 2e                	js     8004da <vprintfmt+0x23e>
  8004ac:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004b0:	74 d6                	je     800488 <vprintfmt+0x1ec>
  8004b2:	0f be c0             	movsbl %al,%eax
  8004b5:	83 e8 20             	sub    $0x20,%eax
  8004b8:	83 f8 5e             	cmp    $0x5e,%eax
  8004bb:	76 cb                	jbe    800488 <vprintfmt+0x1ec>
  8004bd:	83 ec 08             	sub    $0x8,%esp
  8004c0:	56                   	push   %esi
  8004c1:	6a 3f                	push   $0x3f
  8004c3:	ff 55 08             	call   *0x8(%ebp)
  8004c6:	83 c4 10             	add    $0x10,%esp
  8004c9:	eb c8                	jmp    800493 <vprintfmt+0x1f7>
  8004cb:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004ce:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8004d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004d4:	01 c7                	add    %eax,%edi
  8004d6:	29 cf                	sub    %ecx,%edi
  8004d8:	eb 13                	jmp    8004ed <vprintfmt+0x251>
  8004da:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004dd:	eb ef                	jmp    8004ce <vprintfmt+0x232>
  8004df:	83 ec 08             	sub    $0x8,%esp
  8004e2:	56                   	push   %esi
  8004e3:	6a 20                	push   $0x20
  8004e5:	ff d3                	call   *%ebx
  8004e7:	83 ef 01             	sub    $0x1,%edi
  8004ea:	83 c4 10             	add    $0x10,%esp
  8004ed:	85 ff                	test   %edi,%edi
  8004ef:	7f ee                	jg     8004df <vprintfmt+0x243>
  8004f1:	eb 6b                	jmp    80055e <vprintfmt+0x2c2>
  8004f3:	89 ca                	mov    %ecx,%edx
  8004f5:	8d 45 14             	lea    0x14(%ebp),%eax
  8004f8:	e8 39 fd ff ff       	call   800236 <getint>
  8004fd:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800500:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800503:	85 d2                	test   %edx,%edx
  800505:	78 0b                	js     800512 <vprintfmt+0x276>
  800507:	89 d1                	mov    %edx,%ecx
  800509:	89 c2                	mov    %eax,%edx
  80050b:	bf 0a 00 00 00       	mov    $0xa,%edi
  800510:	eb 32                	jmp    800544 <vprintfmt+0x2a8>
  800512:	83 ec 08             	sub    $0x8,%esp
  800515:	56                   	push   %esi
  800516:	6a 2d                	push   $0x2d
  800518:	ff d3                	call   *%ebx
  80051a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80051d:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800520:	f7 da                	neg    %edx
  800522:	83 d1 00             	adc    $0x0,%ecx
  800525:	f7 d9                	neg    %ecx
  800527:	83 c4 10             	add    $0x10,%esp
  80052a:	bf 0a 00 00 00       	mov    $0xa,%edi
  80052f:	eb 13                	jmp    800544 <vprintfmt+0x2a8>
  800531:	89 ca                	mov    %ecx,%edx
  800533:	8d 45 14             	lea    0x14(%ebp),%eax
  800536:	e8 c7 fc ff ff       	call   800202 <getuint>
  80053b:	89 d1                	mov    %edx,%ecx
  80053d:	89 c2                	mov    %eax,%edx
  80053f:	bf 0a 00 00 00       	mov    $0xa,%edi
  800544:	83 ec 0c             	sub    $0xc,%esp
  800547:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  80054b:	50                   	push   %eax
  80054c:	ff 75 e0             	push   -0x20(%ebp)
  80054f:	57                   	push   %edi
  800550:	51                   	push   %ecx
  800551:	52                   	push   %edx
  800552:	89 f2                	mov    %esi,%edx
  800554:	89 d8                	mov    %ebx,%eax
  800556:	e8 fe fb ff ff       	call   800159 <printnum>
  80055b:	83 c4 20             	add    $0x20,%esp
  80055e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800561:	e9 54 fd ff ff       	jmp    8002ba <vprintfmt+0x1e>
  800566:	89 ca                	mov    %ecx,%edx
  800568:	8d 45 14             	lea    0x14(%ebp),%eax
  80056b:	e8 92 fc ff ff       	call   800202 <getuint>
  800570:	89 d1                	mov    %edx,%ecx
  800572:	89 c2                	mov    %eax,%edx
  800574:	bf 08 00 00 00       	mov    $0x8,%edi
  800579:	eb c9                	jmp    800544 <vprintfmt+0x2a8>
  80057b:	83 ec 08             	sub    $0x8,%esp
  80057e:	56                   	push   %esi
  80057f:	6a 30                	push   $0x30
  800581:	ff d3                	call   *%ebx
  800583:	83 c4 08             	add    $0x8,%esp
  800586:	56                   	push   %esi
  800587:	6a 78                	push   $0x78
  800589:	ff d3                	call   *%ebx
  80058b:	8b 45 14             	mov    0x14(%ebp),%eax
  80058e:	8d 50 04             	lea    0x4(%eax),%edx
  800591:	89 55 14             	mov    %edx,0x14(%ebp)
  800594:	8b 10                	mov    (%eax),%edx
  800596:	b9 00 00 00 00       	mov    $0x0,%ecx
  80059b:	83 c4 10             	add    $0x10,%esp
  80059e:	bf 10 00 00 00       	mov    $0x10,%edi
  8005a3:	eb 9f                	jmp    800544 <vprintfmt+0x2a8>
  8005a5:	89 ca                	mov    %ecx,%edx
  8005a7:	8d 45 14             	lea    0x14(%ebp),%eax
  8005aa:	e8 53 fc ff ff       	call   800202 <getuint>
  8005af:	89 d1                	mov    %edx,%ecx
  8005b1:	89 c2                	mov    %eax,%edx
  8005b3:	bf 10 00 00 00       	mov    $0x10,%edi
  8005b8:	eb 8a                	jmp    800544 <vprintfmt+0x2a8>
  8005ba:	83 ec 08             	sub    $0x8,%esp
  8005bd:	56                   	push   %esi
  8005be:	6a 25                	push   $0x25
  8005c0:	ff d3                	call   *%ebx
  8005c2:	83 c4 10             	add    $0x10,%esp
  8005c5:	eb 97                	jmp    80055e <vprintfmt+0x2c2>
  8005c7:	83 ec 08             	sub    $0x8,%esp
  8005ca:	56                   	push   %esi
  8005cb:	6a 25                	push   $0x25
  8005cd:	ff d3                	call   *%ebx
  8005cf:	83 c4 10             	add    $0x10,%esp
  8005d2:	89 f8                	mov    %edi,%eax
  8005d4:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8005d8:	74 05                	je     8005df <vprintfmt+0x343>
  8005da:	83 e8 01             	sub    $0x1,%eax
  8005dd:	eb f5                	jmp    8005d4 <vprintfmt+0x338>
  8005df:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005e2:	e9 77 ff ff ff       	jmp    80055e <vprintfmt+0x2c2>

008005e7 <vsnprintf>:
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	83 ec 18             	sub    $0x18,%esp
  8005ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8005f6:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8005fa:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8005fd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800604:	85 c0                	test   %eax,%eax
  800606:	74 26                	je     80062e <vsnprintf+0x47>
  800608:	85 d2                	test   %edx,%edx
  80060a:	7e 22                	jle    80062e <vsnprintf+0x47>
  80060c:	ff 75 14             	push   0x14(%ebp)
  80060f:	ff 75 10             	push   0x10(%ebp)
  800612:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800615:	50                   	push   %eax
  800616:	68 62 02 80 00       	push   $0x800262
  80061b:	e8 7c fc ff ff       	call   80029c <vprintfmt>
  800620:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800623:	c6 00 00             	movb   $0x0,(%eax)
  800626:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800629:	83 c4 10             	add    $0x10,%esp
  80062c:	c9                   	leave
  80062d:	c3                   	ret
  80062e:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800633:	eb f7                	jmp    80062c <vsnprintf+0x45>

00800635 <snprintf>:
  800635:	55                   	push   %ebp
  800636:	89 e5                	mov    %esp,%ebp
  800638:	83 ec 08             	sub    $0x8,%esp
  80063b:	8d 45 14             	lea    0x14(%ebp),%eax
  80063e:	50                   	push   %eax
  80063f:	ff 75 10             	push   0x10(%ebp)
  800642:	ff 75 0c             	push   0xc(%ebp)
  800645:	ff 75 08             	push   0x8(%ebp)
  800648:	e8 9a ff ff ff       	call   8005e7 <vsnprintf>
  80064d:	c9                   	leave
  80064e:	c3                   	ret

0080064f <strlen>:
  80064f:	55                   	push   %ebp
  800650:	89 e5                	mov    %esp,%ebp
  800652:	8b 55 08             	mov    0x8(%ebp),%edx
  800655:	b8 00 00 00 00       	mov    $0x0,%eax
  80065a:	eb 03                	jmp    80065f <strlen+0x10>
  80065c:	83 c0 01             	add    $0x1,%eax
  80065f:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800663:	75 f7                	jne    80065c <strlen+0xd>
  800665:	5d                   	pop    %ebp
  800666:	c3                   	ret

00800667 <strnlen>:
  800667:	55                   	push   %ebp
  800668:	89 e5                	mov    %esp,%ebp
  80066a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80066d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800670:	b8 00 00 00 00       	mov    $0x0,%eax
  800675:	eb 03                	jmp    80067a <strnlen+0x13>
  800677:	83 c0 01             	add    $0x1,%eax
  80067a:	39 d0                	cmp    %edx,%eax
  80067c:	74 08                	je     800686 <strnlen+0x1f>
  80067e:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800682:	75 f3                	jne    800677 <strnlen+0x10>
  800684:	89 c2                	mov    %eax,%edx
  800686:	89 d0                	mov    %edx,%eax
  800688:	5d                   	pop    %ebp
  800689:	c3                   	ret

0080068a <strcpy>:
  80068a:	55                   	push   %ebp
  80068b:	89 e5                	mov    %esp,%ebp
  80068d:	53                   	push   %ebx
  80068e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800691:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800694:	b8 00 00 00 00       	mov    $0x0,%eax
  800699:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80069d:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  8006a0:	83 c0 01             	add    $0x1,%eax
  8006a3:	84 d2                	test   %dl,%dl
  8006a5:	75 f2                	jne    800699 <strcpy+0xf>
  8006a7:	89 c8                	mov    %ecx,%eax
  8006a9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006ac:	c9                   	leave
  8006ad:	c3                   	ret

008006ae <strcat>:
  8006ae:	55                   	push   %ebp
  8006af:	89 e5                	mov    %esp,%ebp
  8006b1:	53                   	push   %ebx
  8006b2:	83 ec 10             	sub    $0x10,%esp
  8006b5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006b8:	53                   	push   %ebx
  8006b9:	e8 91 ff ff ff       	call   80064f <strlen>
  8006be:	83 c4 08             	add    $0x8,%esp
  8006c1:	ff 75 0c             	push   0xc(%ebp)
  8006c4:	01 d8                	add    %ebx,%eax
  8006c6:	50                   	push   %eax
  8006c7:	e8 be ff ff ff       	call   80068a <strcpy>
  8006cc:	89 d8                	mov    %ebx,%eax
  8006ce:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006d1:	c9                   	leave
  8006d2:	c3                   	ret

008006d3 <strncpy>:
  8006d3:	55                   	push   %ebp
  8006d4:	89 e5                	mov    %esp,%ebp
  8006d6:	56                   	push   %esi
  8006d7:	53                   	push   %ebx
  8006d8:	8b 75 08             	mov    0x8(%ebp),%esi
  8006db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006de:	89 f3                	mov    %esi,%ebx
  8006e0:	03 5d 10             	add    0x10(%ebp),%ebx
  8006e3:	89 f0                	mov    %esi,%eax
  8006e5:	eb 0f                	jmp    8006f6 <strncpy+0x23>
  8006e7:	83 c0 01             	add    $0x1,%eax
  8006ea:	0f b6 0a             	movzbl (%edx),%ecx
  8006ed:	88 48 ff             	mov    %cl,-0x1(%eax)
  8006f0:	80 f9 01             	cmp    $0x1,%cl
  8006f3:	83 da ff             	sbb    $0xffffffff,%edx
  8006f6:	39 d8                	cmp    %ebx,%eax
  8006f8:	75 ed                	jne    8006e7 <strncpy+0x14>
  8006fa:	89 f0                	mov    %esi,%eax
  8006fc:	5b                   	pop    %ebx
  8006fd:	5e                   	pop    %esi
  8006fe:	5d                   	pop    %ebp
  8006ff:	c3                   	ret

00800700 <strlcpy>:
  800700:	55                   	push   %ebp
  800701:	89 e5                	mov    %esp,%ebp
  800703:	56                   	push   %esi
  800704:	53                   	push   %ebx
  800705:	8b 75 08             	mov    0x8(%ebp),%esi
  800708:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80070b:	8b 55 10             	mov    0x10(%ebp),%edx
  80070e:	89 f0                	mov    %esi,%eax
  800710:	85 d2                	test   %edx,%edx
  800712:	74 21                	je     800735 <strlcpy+0x35>
  800714:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800718:	89 f2                	mov    %esi,%edx
  80071a:	eb 09                	jmp    800725 <strlcpy+0x25>
  80071c:	83 c1 01             	add    $0x1,%ecx
  80071f:	83 c2 01             	add    $0x1,%edx
  800722:	88 5a ff             	mov    %bl,-0x1(%edx)
  800725:	39 c2                	cmp    %eax,%edx
  800727:	74 09                	je     800732 <strlcpy+0x32>
  800729:	0f b6 19             	movzbl (%ecx),%ebx
  80072c:	84 db                	test   %bl,%bl
  80072e:	75 ec                	jne    80071c <strlcpy+0x1c>
  800730:	89 d0                	mov    %edx,%eax
  800732:	c6 00 00             	movb   $0x0,(%eax)
  800735:	29 f0                	sub    %esi,%eax
  800737:	5b                   	pop    %ebx
  800738:	5e                   	pop    %esi
  800739:	5d                   	pop    %ebp
  80073a:	c3                   	ret

0080073b <strcmp>:
  80073b:	55                   	push   %ebp
  80073c:	89 e5                	mov    %esp,%ebp
  80073e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800741:	8b 55 0c             	mov    0xc(%ebp),%edx
  800744:	eb 06                	jmp    80074c <strcmp+0x11>
  800746:	83 c1 01             	add    $0x1,%ecx
  800749:	83 c2 01             	add    $0x1,%edx
  80074c:	0f b6 01             	movzbl (%ecx),%eax
  80074f:	84 c0                	test   %al,%al
  800751:	74 04                	je     800757 <strcmp+0x1c>
  800753:	3a 02                	cmp    (%edx),%al
  800755:	74 ef                	je     800746 <strcmp+0xb>
  800757:	0f b6 c0             	movzbl %al,%eax
  80075a:	0f b6 12             	movzbl (%edx),%edx
  80075d:	29 d0                	sub    %edx,%eax
  80075f:	5d                   	pop    %ebp
  800760:	c3                   	ret

00800761 <strncmp>:
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
  800764:	53                   	push   %ebx
  800765:	8b 45 08             	mov    0x8(%ebp),%eax
  800768:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076b:	8b 55 10             	mov    0x10(%ebp),%edx
  80076e:	eb 09                	jmp    800779 <strncmp+0x18>
  800770:	83 ea 01             	sub    $0x1,%edx
  800773:	83 c0 01             	add    $0x1,%eax
  800776:	83 c1 01             	add    $0x1,%ecx
  800779:	85 d2                	test   %edx,%edx
  80077b:	74 18                	je     800795 <strncmp+0x34>
  80077d:	0f b6 18             	movzbl (%eax),%ebx
  800780:	84 db                	test   %bl,%bl
  800782:	74 04                	je     800788 <strncmp+0x27>
  800784:	3a 19                	cmp    (%ecx),%bl
  800786:	74 e8                	je     800770 <strncmp+0xf>
  800788:	0f b6 00             	movzbl (%eax),%eax
  80078b:	0f b6 11             	movzbl (%ecx),%edx
  80078e:	29 d0                	sub    %edx,%eax
  800790:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800793:	c9                   	leave
  800794:	c3                   	ret
  800795:	b8 00 00 00 00       	mov    $0x0,%eax
  80079a:	eb f4                	jmp    800790 <strncmp+0x2f>

0080079c <strchr>:
  80079c:	55                   	push   %ebp
  80079d:	89 e5                	mov    %esp,%ebp
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007a6:	eb 03                	jmp    8007ab <strchr+0xf>
  8007a8:	83 c0 01             	add    $0x1,%eax
  8007ab:	0f b6 10             	movzbl (%eax),%edx
  8007ae:	84 d2                	test   %dl,%dl
  8007b0:	74 06                	je     8007b8 <strchr+0x1c>
  8007b2:	38 ca                	cmp    %cl,%dl
  8007b4:	75 f2                	jne    8007a8 <strchr+0xc>
  8007b6:	eb 05                	jmp    8007bd <strchr+0x21>
  8007b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8007bd:	5d                   	pop    %ebp
  8007be:	c3                   	ret

008007bf <strfind>:
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
  8007c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c5:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007c9:	0f b6 10             	movzbl (%eax),%edx
  8007cc:	38 ca                	cmp    %cl,%dl
  8007ce:	74 09                	je     8007d9 <strfind+0x1a>
  8007d0:	84 d2                	test   %dl,%dl
  8007d2:	74 05                	je     8007d9 <strfind+0x1a>
  8007d4:	83 c0 01             	add    $0x1,%eax
  8007d7:	eb f0                	jmp    8007c9 <strfind+0xa>
  8007d9:	5d                   	pop    %ebp
  8007da:	c3                   	ret

008007db <memset>:
  8007db:	55                   	push   %ebp
  8007dc:	89 e5                	mov    %esp,%ebp
  8007de:	57                   	push   %edi
  8007df:	8b 55 08             	mov    0x8(%ebp),%edx
  8007e2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8007e5:	85 c9                	test   %ecx,%ecx
  8007e7:	74 24                	je     80080d <memset+0x32>
  8007e9:	89 d0                	mov    %edx,%eax
  8007eb:	09 c8                	or     %ecx,%eax
  8007ed:	a8 03                	test   $0x3,%al
  8007ef:	75 14                	jne    800805 <memset+0x2a>
  8007f1:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8007f5:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8007fb:	c1 e9 02             	shr    $0x2,%ecx
  8007fe:	89 d7                	mov    %edx,%edi
  800800:	fc                   	cld
  800801:	f3 ab                	rep stos %eax,%es:(%edi)
  800803:	eb 08                	jmp    80080d <memset+0x32>
  800805:	89 d7                	mov    %edx,%edi
  800807:	8b 45 0c             	mov    0xc(%ebp),%eax
  80080a:	fc                   	cld
  80080b:	f3 aa                	rep stos %al,%es:(%edi)
  80080d:	89 d0                	mov    %edx,%eax
  80080f:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800812:	c9                   	leave
  800813:	c3                   	ret

00800814 <memmove>:
  800814:	55                   	push   %ebp
  800815:	89 e5                	mov    %esp,%ebp
  800817:	57                   	push   %edi
  800818:	56                   	push   %esi
  800819:	8b 45 08             	mov    0x8(%ebp),%eax
  80081c:	8b 75 0c             	mov    0xc(%ebp),%esi
  80081f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800822:	39 c6                	cmp    %eax,%esi
  800824:	73 32                	jae    800858 <memmove+0x44>
  800826:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800829:	39 d0                	cmp    %edx,%eax
  80082b:	73 2b                	jae    800858 <memmove+0x44>
  80082d:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800830:	89 fe                	mov    %edi,%esi
  800832:	09 ce                	or     %ecx,%esi
  800834:	09 d6                	or     %edx,%esi
  800836:	f7 c6 03 00 00 00    	test   $0x3,%esi
  80083c:	75 0e                	jne    80084c <memmove+0x38>
  80083e:	83 ef 04             	sub    $0x4,%edi
  800841:	8d 72 fc             	lea    -0x4(%edx),%esi
  800844:	c1 e9 02             	shr    $0x2,%ecx
  800847:	fd                   	std
  800848:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80084a:	eb 09                	jmp    800855 <memmove+0x41>
  80084c:	83 ef 01             	sub    $0x1,%edi
  80084f:	8d 72 ff             	lea    -0x1(%edx),%esi
  800852:	fd                   	std
  800853:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800855:	fc                   	cld
  800856:	eb 1a                	jmp    800872 <memmove+0x5e>
  800858:	89 c2                	mov    %eax,%edx
  80085a:	09 ca                	or     %ecx,%edx
  80085c:	09 f2                	or     %esi,%edx
  80085e:	f6 c2 03             	test   $0x3,%dl
  800861:	75 0a                	jne    80086d <memmove+0x59>
  800863:	c1 e9 02             	shr    $0x2,%ecx
  800866:	89 c7                	mov    %eax,%edi
  800868:	fc                   	cld
  800869:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80086b:	eb 05                	jmp    800872 <memmove+0x5e>
  80086d:	89 c7                	mov    %eax,%edi
  80086f:	fc                   	cld
  800870:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800872:	5e                   	pop    %esi
  800873:	5f                   	pop    %edi
  800874:	5d                   	pop    %ebp
  800875:	c3                   	ret

00800876 <memcpy>:
  800876:	55                   	push   %ebp
  800877:	89 e5                	mov    %esp,%ebp
  800879:	83 ec 0c             	sub    $0xc,%esp
  80087c:	ff 75 10             	push   0x10(%ebp)
  80087f:	ff 75 0c             	push   0xc(%ebp)
  800882:	ff 75 08             	push   0x8(%ebp)
  800885:	e8 8a ff ff ff       	call   800814 <memmove>
  80088a:	c9                   	leave
  80088b:	c3                   	ret

0080088c <memcmp>:
  80088c:	55                   	push   %ebp
  80088d:	89 e5                	mov    %esp,%ebp
  80088f:	56                   	push   %esi
  800890:	53                   	push   %ebx
  800891:	8b 45 08             	mov    0x8(%ebp),%eax
  800894:	8b 55 0c             	mov    0xc(%ebp),%edx
  800897:	89 c6                	mov    %eax,%esi
  800899:	03 75 10             	add    0x10(%ebp),%esi
  80089c:	eb 06                	jmp    8008a4 <memcmp+0x18>
  80089e:	83 c0 01             	add    $0x1,%eax
  8008a1:	83 c2 01             	add    $0x1,%edx
  8008a4:	39 f0                	cmp    %esi,%eax
  8008a6:	74 14                	je     8008bc <memcmp+0x30>
  8008a8:	0f b6 08             	movzbl (%eax),%ecx
  8008ab:	0f b6 1a             	movzbl (%edx),%ebx
  8008ae:	38 d9                	cmp    %bl,%cl
  8008b0:	74 ec                	je     80089e <memcmp+0x12>
  8008b2:	0f b6 c1             	movzbl %cl,%eax
  8008b5:	0f b6 db             	movzbl %bl,%ebx
  8008b8:	29 d8                	sub    %ebx,%eax
  8008ba:	eb 05                	jmp    8008c1 <memcmp+0x35>
  8008bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c1:	5b                   	pop    %ebx
  8008c2:	5e                   	pop    %esi
  8008c3:	5d                   	pop    %ebp
  8008c4:	c3                   	ret

008008c5 <memfind>:
  8008c5:	55                   	push   %ebp
  8008c6:	89 e5                	mov    %esp,%ebp
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008ce:	89 c2                	mov    %eax,%edx
  8008d0:	03 55 10             	add    0x10(%ebp),%edx
  8008d3:	eb 03                	jmp    8008d8 <memfind+0x13>
  8008d5:	83 c0 01             	add    $0x1,%eax
  8008d8:	39 d0                	cmp    %edx,%eax
  8008da:	73 04                	jae    8008e0 <memfind+0x1b>
  8008dc:	38 08                	cmp    %cl,(%eax)
  8008de:	75 f5                	jne    8008d5 <memfind+0x10>
  8008e0:	5d                   	pop    %ebp
  8008e1:	c3                   	ret

008008e2 <strtol>:
  8008e2:	55                   	push   %ebp
  8008e3:	89 e5                	mov    %esp,%ebp
  8008e5:	57                   	push   %edi
  8008e6:	56                   	push   %esi
  8008e7:	53                   	push   %ebx
  8008e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8008eb:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8008ee:	eb 03                	jmp    8008f3 <strtol+0x11>
  8008f0:	83 c2 01             	add    $0x1,%edx
  8008f3:	0f b6 02             	movzbl (%edx),%eax
  8008f6:	3c 20                	cmp    $0x20,%al
  8008f8:	74 f6                	je     8008f0 <strtol+0xe>
  8008fa:	3c 09                	cmp    $0x9,%al
  8008fc:	74 f2                	je     8008f0 <strtol+0xe>
  8008fe:	3c 2b                	cmp    $0x2b,%al
  800900:	74 2a                	je     80092c <strtol+0x4a>
  800902:	bf 00 00 00 00       	mov    $0x0,%edi
  800907:	3c 2d                	cmp    $0x2d,%al
  800909:	74 2b                	je     800936 <strtol+0x54>
  80090b:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800911:	75 0f                	jne    800922 <strtol+0x40>
  800913:	80 3a 30             	cmpb   $0x30,(%edx)
  800916:	74 28                	je     800940 <strtol+0x5e>
  800918:	85 db                	test   %ebx,%ebx
  80091a:	b8 0a 00 00 00       	mov    $0xa,%eax
  80091f:	0f 44 d8             	cmove  %eax,%ebx
  800922:	b9 00 00 00 00       	mov    $0x0,%ecx
  800927:	89 5d 10             	mov    %ebx,0x10(%ebp)
  80092a:	eb 46                	jmp    800972 <strtol+0x90>
  80092c:	83 c2 01             	add    $0x1,%edx
  80092f:	bf 00 00 00 00       	mov    $0x0,%edi
  800934:	eb d5                	jmp    80090b <strtol+0x29>
  800936:	83 c2 01             	add    $0x1,%edx
  800939:	bf 01 00 00 00       	mov    $0x1,%edi
  80093e:	eb cb                	jmp    80090b <strtol+0x29>
  800940:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800944:	74 0e                	je     800954 <strtol+0x72>
  800946:	85 db                	test   %ebx,%ebx
  800948:	75 d8                	jne    800922 <strtol+0x40>
  80094a:	83 c2 01             	add    $0x1,%edx
  80094d:	bb 08 00 00 00       	mov    $0x8,%ebx
  800952:	eb ce                	jmp    800922 <strtol+0x40>
  800954:	83 c2 02             	add    $0x2,%edx
  800957:	bb 10 00 00 00       	mov    $0x10,%ebx
  80095c:	eb c4                	jmp    800922 <strtol+0x40>
  80095e:	0f be c0             	movsbl %al,%eax
  800961:	83 e8 30             	sub    $0x30,%eax
  800964:	3b 45 10             	cmp    0x10(%ebp),%eax
  800967:	7d 3a                	jge    8009a3 <strtol+0xc1>
  800969:	83 c2 01             	add    $0x1,%edx
  80096c:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800970:	01 c1                	add    %eax,%ecx
  800972:	0f b6 02             	movzbl (%edx),%eax
  800975:	8d 70 d0             	lea    -0x30(%eax),%esi
  800978:	89 f3                	mov    %esi,%ebx
  80097a:	80 fb 09             	cmp    $0x9,%bl
  80097d:	76 df                	jbe    80095e <strtol+0x7c>
  80097f:	8d 70 9f             	lea    -0x61(%eax),%esi
  800982:	89 f3                	mov    %esi,%ebx
  800984:	80 fb 19             	cmp    $0x19,%bl
  800987:	77 08                	ja     800991 <strtol+0xaf>
  800989:	0f be c0             	movsbl %al,%eax
  80098c:	83 e8 57             	sub    $0x57,%eax
  80098f:	eb d3                	jmp    800964 <strtol+0x82>
  800991:	8d 70 bf             	lea    -0x41(%eax),%esi
  800994:	89 f3                	mov    %esi,%ebx
  800996:	80 fb 19             	cmp    $0x19,%bl
  800999:	77 08                	ja     8009a3 <strtol+0xc1>
  80099b:	0f be c0             	movsbl %al,%eax
  80099e:	83 e8 37             	sub    $0x37,%eax
  8009a1:	eb c1                	jmp    800964 <strtol+0x82>
  8009a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a7:	74 05                	je     8009ae <strtol+0xcc>
  8009a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ac:	89 10                	mov    %edx,(%eax)
  8009ae:	89 c8                	mov    %ecx,%eax
  8009b0:	f7 d8                	neg    %eax
  8009b2:	85 ff                	test   %edi,%edi
  8009b4:	0f 45 c8             	cmovne %eax,%ecx
  8009b7:	89 c8                	mov    %ecx,%eax
  8009b9:	5b                   	pop    %ebx
  8009ba:	5e                   	pop    %esi
  8009bb:	5f                   	pop    %edi
  8009bc:	5d                   	pop    %ebp
  8009bd:	c3                   	ret

008009be <syscall>:
  8009be:	55                   	push   %ebp
  8009bf:	89 e5                	mov    %esp,%ebp
  8009c1:	57                   	push   %edi
  8009c2:	56                   	push   %esi
  8009c3:	53                   	push   %ebx
  8009c4:	83 ec 1c             	sub    $0x1c,%esp
  8009c7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8009ca:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8009cd:	89 ca                	mov    %ecx,%edx
  8009cf:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009d2:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8009d5:	8b 7d 10             	mov    0x10(%ebp),%edi
  8009d8:	8b 75 14             	mov    0x14(%ebp),%esi
  8009db:	cd 30                	int    $0x30
  8009dd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e1:	74 04                	je     8009e7 <syscall+0x29>
  8009e3:	85 c0                	test   %eax,%eax
  8009e5:	7f 08                	jg     8009ef <syscall+0x31>
  8009e7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009ea:	5b                   	pop    %ebx
  8009eb:	5e                   	pop    %esi
  8009ec:	5f                   	pop    %edi
  8009ed:	5d                   	pop    %ebp
  8009ee:	c3                   	ret
  8009ef:	83 ec 0c             	sub    $0xc,%esp
  8009f2:	50                   	push   %eax
  8009f3:	ff 75 e0             	push   -0x20(%ebp)
  8009f6:	68 af 0f 80 00       	push   $0x800faf
  8009fb:	6a 1e                	push   $0x1e
  8009fd:	68 cc 0f 80 00       	push   $0x800fcc
  800a02:	e8 f6 01 00 00       	call   800bfd <_panic>

00800a07 <sys_cputs>:
  800a07:	55                   	push   %ebp
  800a08:	89 e5                	mov    %esp,%ebp
  800a0a:	83 ec 08             	sub    $0x8,%esp
  800a0d:	6a 00                	push   $0x0
  800a0f:	6a 00                	push   $0x0
  800a11:	6a 00                	push   $0x0
  800a13:	ff 75 0c             	push   0xc(%ebp)
  800a16:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a19:	ba 00 00 00 00       	mov    $0x0,%edx
  800a1e:	b8 00 00 00 00       	mov    $0x0,%eax
  800a23:	e8 96 ff ff ff       	call   8009be <syscall>
  800a28:	83 c4 10             	add    $0x10,%esp
  800a2b:	c9                   	leave
  800a2c:	c3                   	ret

00800a2d <sys_cgetc>:
  800a2d:	55                   	push   %ebp
  800a2e:	89 e5                	mov    %esp,%ebp
  800a30:	83 ec 08             	sub    $0x8,%esp
  800a33:	6a 00                	push   $0x0
  800a35:	6a 00                	push   $0x0
  800a37:	6a 00                	push   $0x0
  800a39:	6a 00                	push   $0x0
  800a3b:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a40:	ba 00 00 00 00       	mov    $0x0,%edx
  800a45:	b8 01 00 00 00       	mov    $0x1,%eax
  800a4a:	e8 6f ff ff ff       	call   8009be <syscall>
  800a4f:	c9                   	leave
  800a50:	c3                   	ret

00800a51 <sys_env_destroy>:
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
  800a54:	83 ec 08             	sub    $0x8,%esp
  800a57:	6a 00                	push   $0x0
  800a59:	6a 00                	push   $0x0
  800a5b:	6a 00                	push   $0x0
  800a5d:	6a 00                	push   $0x0
  800a5f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a62:	ba 01 00 00 00       	mov    $0x1,%edx
  800a67:	b8 03 00 00 00       	mov    $0x3,%eax
  800a6c:	e8 4d ff ff ff       	call   8009be <syscall>
  800a71:	c9                   	leave
  800a72:	c3                   	ret

00800a73 <sys_getenvid>:
  800a73:	55                   	push   %ebp
  800a74:	89 e5                	mov    %esp,%ebp
  800a76:	83 ec 08             	sub    $0x8,%esp
  800a79:	6a 00                	push   $0x0
  800a7b:	6a 00                	push   $0x0
  800a7d:	6a 00                	push   $0x0
  800a7f:	6a 00                	push   $0x0
  800a81:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a86:	ba 00 00 00 00       	mov    $0x0,%edx
  800a8b:	b8 02 00 00 00       	mov    $0x2,%eax
  800a90:	e8 29 ff ff ff       	call   8009be <syscall>
  800a95:	c9                   	leave
  800a96:	c3                   	ret

00800a97 <sys_yield>:
  800a97:	55                   	push   %ebp
  800a98:	89 e5                	mov    %esp,%ebp
  800a9a:	83 ec 08             	sub    $0x8,%esp
  800a9d:	6a 00                	push   $0x0
  800a9f:	6a 00                	push   $0x0
  800aa1:	6a 00                	push   $0x0
  800aa3:	6a 00                	push   $0x0
  800aa5:	b9 00 00 00 00       	mov    $0x0,%ecx
  800aaa:	ba 00 00 00 00       	mov    $0x0,%edx
  800aaf:	b8 0a 00 00 00       	mov    $0xa,%eax
  800ab4:	e8 05 ff ff ff       	call   8009be <syscall>
  800ab9:	83 c4 10             	add    $0x10,%esp
  800abc:	c9                   	leave
  800abd:	c3                   	ret

00800abe <sys_page_alloc>:
  800abe:	55                   	push   %ebp
  800abf:	89 e5                	mov    %esp,%ebp
  800ac1:	83 ec 08             	sub    $0x8,%esp
  800ac4:	6a 00                	push   $0x0
  800ac6:	6a 00                	push   $0x0
  800ac8:	ff 75 10             	push   0x10(%ebp)
  800acb:	ff 75 0c             	push   0xc(%ebp)
  800ace:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ad1:	ba 01 00 00 00       	mov    $0x1,%edx
  800ad6:	b8 04 00 00 00       	mov    $0x4,%eax
  800adb:	e8 de fe ff ff       	call   8009be <syscall>
  800ae0:	c9                   	leave
  800ae1:	c3                   	ret

00800ae2 <sys_page_map>:
  800ae2:	55                   	push   %ebp
  800ae3:	89 e5                	mov    %esp,%ebp
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	ff 75 18             	push   0x18(%ebp)
  800aeb:	ff 75 14             	push   0x14(%ebp)
  800aee:	ff 75 10             	push   0x10(%ebp)
  800af1:	ff 75 0c             	push   0xc(%ebp)
  800af4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800af7:	ba 01 00 00 00       	mov    $0x1,%edx
  800afc:	b8 05 00 00 00       	mov    $0x5,%eax
  800b01:	e8 b8 fe ff ff       	call   8009be <syscall>
  800b06:	c9                   	leave
  800b07:	c3                   	ret

00800b08 <sys_page_unmap>:
  800b08:	55                   	push   %ebp
  800b09:	89 e5                	mov    %esp,%ebp
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	6a 00                	push   $0x0
  800b10:	6a 00                	push   $0x0
  800b12:	6a 00                	push   $0x0
  800b14:	ff 75 0c             	push   0xc(%ebp)
  800b17:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b1a:	ba 01 00 00 00       	mov    $0x1,%edx
  800b1f:	b8 06 00 00 00       	mov    $0x6,%eax
  800b24:	e8 95 fe ff ff       	call   8009be <syscall>
  800b29:	c9                   	leave
  800b2a:	c3                   	ret

00800b2b <sys_env_set_status>:
  800b2b:	55                   	push   %ebp
  800b2c:	89 e5                	mov    %esp,%ebp
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	6a 00                	push   $0x0
  800b33:	6a 00                	push   $0x0
  800b35:	6a 00                	push   $0x0
  800b37:	ff 75 0c             	push   0xc(%ebp)
  800b3a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b3d:	ba 01 00 00 00       	mov    $0x1,%edx
  800b42:	b8 08 00 00 00       	mov    $0x8,%eax
  800b47:	e8 72 fe ff ff       	call   8009be <syscall>
  800b4c:	c9                   	leave
  800b4d:	c3                   	ret

00800b4e <sys_env_set_pgfault_upcall>:
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 08             	sub    $0x8,%esp
  800b54:	6a 00                	push   $0x0
  800b56:	6a 00                	push   $0x0
  800b58:	6a 00                	push   $0x0
  800b5a:	ff 75 0c             	push   0xc(%ebp)
  800b5d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b60:	ba 01 00 00 00       	mov    $0x1,%edx
  800b65:	b8 09 00 00 00       	mov    $0x9,%eax
  800b6a:	e8 4f fe ff ff       	call   8009be <syscall>
  800b6f:	c9                   	leave
  800b70:	c3                   	ret

00800b71 <sys_ipc_try_send>:
  800b71:	55                   	push   %ebp
  800b72:	89 e5                	mov    %esp,%ebp
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	6a 00                	push   $0x0
  800b79:	ff 75 14             	push   0x14(%ebp)
  800b7c:	ff 75 10             	push   0x10(%ebp)
  800b7f:	ff 75 0c             	push   0xc(%ebp)
  800b82:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b85:	ba 00 00 00 00       	mov    $0x0,%edx
  800b8a:	b8 0b 00 00 00       	mov    $0xb,%eax
  800b8f:	e8 2a fe ff ff       	call   8009be <syscall>
  800b94:	c9                   	leave
  800b95:	c3                   	ret

00800b96 <sys_ipc_recv>:
  800b96:	55                   	push   %ebp
  800b97:	89 e5                	mov    %esp,%ebp
  800b99:	83 ec 08             	sub    $0x8,%esp
  800b9c:	6a 00                	push   $0x0
  800b9e:	6a 00                	push   $0x0
  800ba0:	6a 00                	push   $0x0
  800ba2:	6a 00                	push   $0x0
  800ba4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ba7:	ba 01 00 00 00       	mov    $0x1,%edx
  800bac:	b8 0c 00 00 00       	mov    $0xc,%eax
  800bb1:	e8 08 fe ff ff       	call   8009be <syscall>
  800bb6:	c9                   	leave
  800bb7:	c3                   	ret

00800bb8 <sys_env_get_priority>:
  800bb8:	55                   	push   %ebp
  800bb9:	89 e5                	mov    %esp,%ebp
  800bbb:	83 ec 08             	sub    $0x8,%esp
  800bbe:	6a 00                	push   $0x0
  800bc0:	6a 00                	push   $0x0
  800bc2:	6a 00                	push   $0x0
  800bc4:	6a 00                	push   $0x0
  800bc6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc9:	ba 00 00 00 00       	mov    $0x0,%edx
  800bce:	b8 0d 00 00 00       	mov    $0xd,%eax
  800bd3:	e8 e6 fd ff ff       	call   8009be <syscall>
  800bd8:	c9                   	leave
  800bd9:	c3                   	ret

00800bda <sys_env_set_priority>:
  800bda:	55                   	push   %ebp
  800bdb:	89 e5                	mov    %esp,%ebp
  800bdd:	83 ec 08             	sub    $0x8,%esp
  800be0:	6a 00                	push   $0x0
  800be2:	6a 00                	push   $0x0
  800be4:	6a 00                	push   $0x0
  800be6:	ff 75 0c             	push   0xc(%ebp)
  800be9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bec:	ba 00 00 00 00       	mov    $0x0,%edx
  800bf1:	b8 0e 00 00 00       	mov    $0xe,%eax
  800bf6:	e8 c3 fd ff ff       	call   8009be <syscall>
  800bfb:	c9                   	leave
  800bfc:	c3                   	ret

00800bfd <_panic>:
  800bfd:	55                   	push   %ebp
  800bfe:	89 e5                	mov    %esp,%ebp
  800c00:	56                   	push   %esi
  800c01:	53                   	push   %ebx
  800c02:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800c05:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800c0b:	e8 63 fe ff ff       	call   800a73 <sys_getenvid>
  800c10:	83 ec 0c             	sub    $0xc,%esp
  800c13:	ff 75 0c             	push   0xc(%ebp)
  800c16:	ff 75 08             	push   0x8(%ebp)
  800c19:	56                   	push   %esi
  800c1a:	50                   	push   %eax
  800c1b:	68 64 11 80 00       	push   $0x801164
  800c20:	e8 20 f5 ff ff       	call   800145 <cprintf>
  800c25:	83 c4 18             	add    $0x18,%esp
  800c28:	53                   	push   %ebx
  800c29:	ff 75 10             	push   0x10(%ebp)
  800c2c:	e8 c3 f4 ff ff       	call   8000f4 <vcprintf>
  800c31:	c7 04 24 ec 0e 80 00 	movl   $0x800eec,(%esp)
  800c38:	e8 08 f5 ff ff       	call   800145 <cprintf>
  800c3d:	83 c4 10             	add    $0x10,%esp
  800c40:	cc                   	int3
  800c41:	eb fd                	jmp    800c40 <_panic+0x43>
  800c43:	66 90                	xchg   %ax,%ax
  800c45:	66 90                	xchg   %ax,%ax
  800c47:	66 90                	xchg   %ax,%ax
  800c49:	66 90                	xchg   %ax,%ax
  800c4b:	66 90                	xchg   %ax,%ax
  800c4d:	66 90                	xchg   %ax,%ax
  800c4f:	90                   	nop

00800c50 <__udivdi3>:
  800c50:	f3 0f 1e fb          	endbr32
  800c54:	55                   	push   %ebp
  800c55:	89 e5                	mov    %esp,%ebp
  800c57:	57                   	push   %edi
  800c58:	56                   	push   %esi
  800c59:	53                   	push   %ebx
  800c5a:	83 ec 1c             	sub    $0x1c,%esp
  800c5d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c60:	8b 45 14             	mov    0x14(%ebp),%eax
  800c63:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c66:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c69:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c6c:	85 c0                	test   %eax,%eax
  800c6e:	75 20                	jne    800c90 <__udivdi3+0x40>
  800c70:	39 de                	cmp    %ebx,%esi
  800c72:	73 54                	jae    800cc8 <__udivdi3+0x78>
  800c74:	89 f8                	mov    %edi,%eax
  800c76:	31 ff                	xor    %edi,%edi
  800c78:	89 f2                	mov    %esi,%edx
  800c7a:	f7 f3                	div    %ebx
  800c7c:	89 fa                	mov    %edi,%edx
  800c7e:	83 c4 1c             	add    $0x1c,%esp
  800c81:	5b                   	pop    %ebx
  800c82:	5e                   	pop    %esi
  800c83:	5f                   	pop    %edi
  800c84:	5d                   	pop    %ebp
  800c85:	c3                   	ret
  800c86:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c8d:	00 
  800c8e:	66 90                	xchg   %ax,%ax
  800c90:	39 c6                	cmp    %eax,%esi
  800c92:	73 14                	jae    800ca8 <__udivdi3+0x58>
  800c94:	31 ff                	xor    %edi,%edi
  800c96:	31 c0                	xor    %eax,%eax
  800c98:	89 fa                	mov    %edi,%edx
  800c9a:	83 c4 1c             	add    $0x1c,%esp
  800c9d:	5b                   	pop    %ebx
  800c9e:	5e                   	pop    %esi
  800c9f:	5f                   	pop    %edi
  800ca0:	5d                   	pop    %ebp
  800ca1:	c3                   	ret
  800ca2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ca8:	0f bd f8             	bsr    %eax,%edi
  800cab:	83 f7 1f             	xor    $0x1f,%edi
  800cae:	75 48                	jne    800cf8 <__udivdi3+0xa8>
  800cb0:	39 f0                	cmp    %esi,%eax
  800cb2:	72 07                	jb     800cbb <__udivdi3+0x6b>
  800cb4:	31 c0                	xor    %eax,%eax
  800cb6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800cb9:	72 dd                	jb     800c98 <__udivdi3+0x48>
  800cbb:	b8 01 00 00 00       	mov    $0x1,%eax
  800cc0:	eb d6                	jmp    800c98 <__udivdi3+0x48>
  800cc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cc8:	89 d9                	mov    %ebx,%ecx
  800cca:	85 db                	test   %ebx,%ebx
  800ccc:	75 0b                	jne    800cd9 <__udivdi3+0x89>
  800cce:	b8 01 00 00 00       	mov    $0x1,%eax
  800cd3:	31 d2                	xor    %edx,%edx
  800cd5:	f7 f3                	div    %ebx
  800cd7:	89 c1                	mov    %eax,%ecx
  800cd9:	31 d2                	xor    %edx,%edx
  800cdb:	89 f0                	mov    %esi,%eax
  800cdd:	f7 f1                	div    %ecx
  800cdf:	89 c6                	mov    %eax,%esi
  800ce1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800ce4:	89 f7                	mov    %esi,%edi
  800ce6:	f7 f1                	div    %ecx
  800ce8:	89 fa                	mov    %edi,%edx
  800cea:	83 c4 1c             	add    $0x1c,%esp
  800ced:	5b                   	pop    %ebx
  800cee:	5e                   	pop    %esi
  800cef:	5f                   	pop    %edi
  800cf0:	5d                   	pop    %ebp
  800cf1:	c3                   	ret
  800cf2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cf8:	89 f9                	mov    %edi,%ecx
  800cfa:	ba 20 00 00 00       	mov    $0x20,%edx
  800cff:	29 fa                	sub    %edi,%edx
  800d01:	d3 e0                	shl    %cl,%eax
  800d03:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d06:	89 d1                	mov    %edx,%ecx
  800d08:	89 d8                	mov    %ebx,%eax
  800d0a:	d3 e8                	shr    %cl,%eax
  800d0c:	89 c1                	mov    %eax,%ecx
  800d0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d11:	09 c1                	or     %eax,%ecx
  800d13:	89 f0                	mov    %esi,%eax
  800d15:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d18:	89 f9                	mov    %edi,%ecx
  800d1a:	d3 e3                	shl    %cl,%ebx
  800d1c:	89 d1                	mov    %edx,%ecx
  800d1e:	d3 e8                	shr    %cl,%eax
  800d20:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d23:	89 f9                	mov    %edi,%ecx
  800d25:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d28:	d3 e6                	shl    %cl,%esi
  800d2a:	89 d1                	mov    %edx,%ecx
  800d2c:	d3 eb                	shr    %cl,%ebx
  800d2e:	09 f3                	or     %esi,%ebx
  800d30:	89 c6                	mov    %eax,%esi
  800d32:	89 f2                	mov    %esi,%edx
  800d34:	89 d8                	mov    %ebx,%eax
  800d36:	f7 75 e0             	divl   -0x20(%ebp)
  800d39:	89 d6                	mov    %edx,%esi
  800d3b:	89 c3                	mov    %eax,%ebx
  800d3d:	f7 65 dc             	mull   -0x24(%ebp)
  800d40:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d43:	39 d6                	cmp    %edx,%esi
  800d45:	72 21                	jb     800d68 <__udivdi3+0x118>
  800d47:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d4a:	89 f9                	mov    %edi,%ecx
  800d4c:	d3 e2                	shl    %cl,%edx
  800d4e:	39 c2                	cmp    %eax,%edx
  800d50:	73 07                	jae    800d59 <__udivdi3+0x109>
  800d52:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d55:	39 d6                	cmp    %edx,%esi
  800d57:	74 0f                	je     800d68 <__udivdi3+0x118>
  800d59:	89 d8                	mov    %ebx,%eax
  800d5b:	31 ff                	xor    %edi,%edi
  800d5d:	e9 36 ff ff ff       	jmp    800c98 <__udivdi3+0x48>
  800d62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d6b:	31 ff                	xor    %edi,%edi
  800d6d:	e9 26 ff ff ff       	jmp    800c98 <__udivdi3+0x48>
  800d72:	66 90                	xchg   %ax,%ax
  800d74:	66 90                	xchg   %ax,%ax
  800d76:	66 90                	xchg   %ax,%ax
  800d78:	66 90                	xchg   %ax,%ax
  800d7a:	66 90                	xchg   %ax,%ax
  800d7c:	66 90                	xchg   %ax,%ax
  800d7e:	66 90                	xchg   %ax,%ax

00800d80 <__umoddi3>:
  800d80:	f3 0f 1e fb          	endbr32
  800d84:	55                   	push   %ebp
  800d85:	89 e5                	mov    %esp,%ebp
  800d87:	57                   	push   %edi
  800d88:	56                   	push   %esi
  800d89:	53                   	push   %ebx
  800d8a:	83 ec 2c             	sub    $0x2c,%esp
  800d8d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800d90:	8b 45 14             	mov    0x14(%ebp),%eax
  800d93:	8b 75 08             	mov    0x8(%ebp),%esi
  800d96:	8b 7d 10             	mov    0x10(%ebp),%edi
  800d99:	89 da                	mov    %ebx,%edx
  800d9b:	85 c0                	test   %eax,%eax
  800d9d:	75 19                	jne    800db8 <__umoddi3+0x38>
  800d9f:	39 fb                	cmp    %edi,%ebx
  800da1:	73 5d                	jae    800e00 <__umoddi3+0x80>
  800da3:	89 f0                	mov    %esi,%eax
  800da5:	f7 f7                	div    %edi
  800da7:	89 d0                	mov    %edx,%eax
  800da9:	31 d2                	xor    %edx,%edx
  800dab:	83 c4 2c             	add    $0x2c,%esp
  800dae:	5b                   	pop    %ebx
  800daf:	5e                   	pop    %esi
  800db0:	5f                   	pop    %edi
  800db1:	5d                   	pop    %ebp
  800db2:	c3                   	ret
  800db3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800db8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800dbb:	39 c3                	cmp    %eax,%ebx
  800dbd:	73 11                	jae    800dd0 <__umoddi3+0x50>
  800dbf:	89 f0                	mov    %esi,%eax
  800dc1:	83 c4 2c             	add    $0x2c,%esp
  800dc4:	5b                   	pop    %ebx
  800dc5:	5e                   	pop    %esi
  800dc6:	5f                   	pop    %edi
  800dc7:	5d                   	pop    %ebp
  800dc8:	c3                   	ret
  800dc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800dd0:	0f bd c8             	bsr    %eax,%ecx
  800dd3:	83 f1 1f             	xor    $0x1f,%ecx
  800dd6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800dd9:	75 45                	jne    800e20 <__umoddi3+0xa0>
  800ddb:	39 d8                	cmp    %ebx,%eax
  800ddd:	0f 82 d5 00 00 00    	jb     800eb8 <__umoddi3+0x138>
  800de3:	39 fe                	cmp    %edi,%esi
  800de5:	0f 83 cd 00 00 00    	jae    800eb8 <__umoddi3+0x138>
  800deb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dee:	83 c4 2c             	add    $0x2c,%esp
  800df1:	5b                   	pop    %ebx
  800df2:	5e                   	pop    %esi
  800df3:	5f                   	pop    %edi
  800df4:	5d                   	pop    %ebp
  800df5:	c3                   	ret
  800df6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800dfd:	00 
  800dfe:	66 90                	xchg   %ax,%ax
  800e00:	89 f9                	mov    %edi,%ecx
  800e02:	85 ff                	test   %edi,%edi
  800e04:	75 0b                	jne    800e11 <__umoddi3+0x91>
  800e06:	b8 01 00 00 00       	mov    $0x1,%eax
  800e0b:	31 d2                	xor    %edx,%edx
  800e0d:	f7 f7                	div    %edi
  800e0f:	89 c1                	mov    %eax,%ecx
  800e11:	89 d8                	mov    %ebx,%eax
  800e13:	31 d2                	xor    %edx,%edx
  800e15:	f7 f1                	div    %ecx
  800e17:	89 f0                	mov    %esi,%eax
  800e19:	f7 f1                	div    %ecx
  800e1b:	eb 8a                	jmp    800da7 <__umoddi3+0x27>
  800e1d:	8d 76 00             	lea    0x0(%esi),%esi
  800e20:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e23:	ba 20 00 00 00       	mov    $0x20,%edx
  800e28:	29 ca                	sub    %ecx,%edx
  800e2a:	d3 e0                	shl    %cl,%eax
  800e2c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e2f:	89 d1                	mov    %edx,%ecx
  800e31:	89 f8                	mov    %edi,%eax
  800e33:	d3 e8                	shr    %cl,%eax
  800e35:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e38:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e3c:	89 c2                	mov    %eax,%edx
  800e3e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e41:	d3 e7                	shl    %cl,%edi
  800e43:	09 c2                	or     %eax,%edx
  800e45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e48:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e4b:	89 f7                	mov    %esi,%edi
  800e4d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e50:	89 da                	mov    %ebx,%edx
  800e52:	89 c1                	mov    %eax,%ecx
  800e54:	d3 ea                	shr    %cl,%edx
  800e56:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e5a:	d3 e3                	shl    %cl,%ebx
  800e5c:	89 c1                	mov    %eax,%ecx
  800e5e:	d3 ef                	shr    %cl,%edi
  800e60:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e64:	89 f8                	mov    %edi,%eax
  800e66:	d3 e6                	shl    %cl,%esi
  800e68:	09 d8                	or     %ebx,%eax
  800e6a:	f7 75 dc             	divl   -0x24(%ebp)
  800e6d:	89 d3                	mov    %edx,%ebx
  800e6f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e72:	89 f7                	mov    %esi,%edi
  800e74:	f7 65 d8             	mull   -0x28(%ebp)
  800e77:	89 c6                	mov    %eax,%esi
  800e79:	89 d1                	mov    %edx,%ecx
  800e7b:	39 d3                	cmp    %edx,%ebx
  800e7d:	72 06                	jb     800e85 <__umoddi3+0x105>
  800e7f:	75 0e                	jne    800e8f <__umoddi3+0x10f>
  800e81:	39 c7                	cmp    %eax,%edi
  800e83:	73 0a                	jae    800e8f <__umoddi3+0x10f>
  800e85:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e88:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e8b:	89 d1                	mov    %edx,%ecx
  800e8d:	89 c6                	mov    %eax,%esi
  800e8f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800e92:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800e95:	29 f0                	sub    %esi,%eax
  800e97:	19 cb                	sbb    %ecx,%ebx
  800e99:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800e9d:	89 da                	mov    %ebx,%edx
  800e9f:	d3 e2                	shl    %cl,%edx
  800ea1:	89 f9                	mov    %edi,%ecx
  800ea3:	d3 e8                	shr    %cl,%eax
  800ea5:	d3 eb                	shr    %cl,%ebx
  800ea7:	09 d0                	or     %edx,%eax
  800ea9:	89 da                	mov    %ebx,%edx
  800eab:	83 c4 2c             	add    $0x2c,%esp
  800eae:	5b                   	pop    %ebx
  800eaf:	5e                   	pop    %esi
  800eb0:	5f                   	pop    %edi
  800eb1:	5d                   	pop    %ebp
  800eb2:	c3                   	ret
  800eb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800eb8:	89 da                	mov    %ebx,%edx
  800eba:	29 fe                	sub    %edi,%esi
  800ebc:	19 c2                	sbb    %eax,%edx
  800ebe:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800ec1:	e9 25 ff ff ff       	jmp    800deb <__umoddi3+0x6b>
