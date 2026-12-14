
obj/user/faultreadkernel:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 1d 00 00 00       	call   80004e <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 10             	sub    $0x10,%esp
  800039:	ff 35 00 00 10 f0    	push   0xf0100000
  80003f:	68 c0 0e 80 00       	push   $0x800ec0
  800044:	e8 f6 00 00 00       	call   80013f <cprintf>
  800049:	83 c4 10             	add    $0x10,%esp
  80004c:	c9                   	leave
  80004d:	c3                   	ret

0080004e <libmain>:
  80004e:	55                   	push   %ebp
  80004f:	89 e5                	mov    %esp,%ebp
  800051:	56                   	push   %esi
  800052:	53                   	push   %ebx
  800053:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800056:	8b 75 0c             	mov    0xc(%ebp),%esi
  800059:	e8 0f 0a 00 00       	call   800a6d <sys_getenvid>
  80005e:	85 c0                	test   %eax,%eax
  800060:	78 12                	js     800074 <libmain+0x26>
  800062:	25 ff 03 00 00       	and    $0x3ff,%eax
  800067:	c1 e0 07             	shl    $0x7,%eax
  80006a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80006f:	a3 04 20 80 00       	mov    %eax,0x802004
  800074:	85 db                	test   %ebx,%ebx
  800076:	7e 07                	jle    80007f <libmain+0x31>
  800078:	8b 06                	mov    (%esi),%eax
  80007a:	a3 00 20 80 00       	mov    %eax,0x802000
  80007f:	83 ec 08             	sub    $0x8,%esp
  800082:	56                   	push   %esi
  800083:	53                   	push   %ebx
  800084:	e8 aa ff ff ff       	call   800033 <umain>
  800089:	e8 0a 00 00 00       	call   800098 <exit>
  80008e:	83 c4 10             	add    $0x10,%esp
  800091:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800094:	5b                   	pop    %ebx
  800095:	5e                   	pop    %esi
  800096:	5d                   	pop    %ebp
  800097:	c3                   	ret

00800098 <exit>:
  800098:	55                   	push   %ebp
  800099:	89 e5                	mov    %esp,%ebp
  80009b:	83 ec 14             	sub    $0x14,%esp
  80009e:	6a 00                	push   $0x0
  8000a0:	e8 a6 09 00 00       	call   800a4b <sys_env_destroy>
  8000a5:	83 c4 10             	add    $0x10,%esp
  8000a8:	c9                   	leave
  8000a9:	c3                   	ret

008000aa <putch>:
  8000aa:	55                   	push   %ebp
  8000ab:	89 e5                	mov    %esp,%ebp
  8000ad:	53                   	push   %ebx
  8000ae:	83 ec 04             	sub    $0x4,%esp
  8000b1:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000b4:	8b 13                	mov    (%ebx),%edx
  8000b6:	8d 42 01             	lea    0x1(%edx),%eax
  8000b9:	89 03                	mov    %eax,(%ebx)
  8000bb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000be:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  8000c2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8000c7:	74 09                	je     8000d2 <putch+0x28>
  8000c9:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8000cd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000d0:	c9                   	leave
  8000d1:	c3                   	ret
  8000d2:	83 ec 08             	sub    $0x8,%esp
  8000d5:	68 ff 00 00 00       	push   $0xff
  8000da:	8d 43 08             	lea    0x8(%ebx),%eax
  8000dd:	50                   	push   %eax
  8000de:	e8 1e 09 00 00       	call   800a01 <sys_cputs>
  8000e3:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8000e9:	83 c4 10             	add    $0x10,%esp
  8000ec:	eb db                	jmp    8000c9 <putch+0x1f>

008000ee <vcprintf>:
  8000ee:	55                   	push   %ebp
  8000ef:	89 e5                	mov    %esp,%ebp
  8000f1:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8000f7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8000fe:	00 00 00 
  800101:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800108:	00 00 00 
  80010b:	ff 75 0c             	push   0xc(%ebp)
  80010e:	ff 75 08             	push   0x8(%ebp)
  800111:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800117:	50                   	push   %eax
  800118:	68 aa 00 80 00       	push   $0x8000aa
  80011d:	e8 74 01 00 00       	call   800296 <vprintfmt>
  800122:	83 c4 08             	add    $0x8,%esp
  800125:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  80012b:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  800131:	50                   	push   %eax
  800132:	e8 ca 08 00 00       	call   800a01 <sys_cputs>
  800137:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  80013d:	c9                   	leave
  80013e:	c3                   	ret

0080013f <cprintf>:
  80013f:	55                   	push   %ebp
  800140:	89 e5                	mov    %esp,%ebp
  800142:	83 ec 10             	sub    $0x10,%esp
  800145:	8d 45 0c             	lea    0xc(%ebp),%eax
  800148:	50                   	push   %eax
  800149:	ff 75 08             	push   0x8(%ebp)
  80014c:	e8 9d ff ff ff       	call   8000ee <vcprintf>
  800151:	c9                   	leave
  800152:	c3                   	ret

00800153 <printnum>:
  800153:	55                   	push   %ebp
  800154:	89 e5                	mov    %esp,%ebp
  800156:	57                   	push   %edi
  800157:	56                   	push   %esi
  800158:	53                   	push   %ebx
  800159:	83 ec 1c             	sub    $0x1c,%esp
  80015c:	89 c7                	mov    %eax,%edi
  80015e:	89 d6                	mov    %edx,%esi
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	8b 55 0c             	mov    0xc(%ebp),%edx
  800166:	89 d1                	mov    %edx,%ecx
  800168:	89 c2                	mov    %eax,%edx
  80016a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80016d:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800170:	8b 45 10             	mov    0x10(%ebp),%eax
  800173:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800176:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800179:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800180:	39 c2                	cmp    %eax,%edx
  800182:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800185:	72 3e                	jb     8001c5 <printnum+0x72>
  800187:	83 ec 0c             	sub    $0xc,%esp
  80018a:	ff 75 18             	push   0x18(%ebp)
  80018d:	83 eb 01             	sub    $0x1,%ebx
  800190:	53                   	push   %ebx
  800191:	50                   	push   %eax
  800192:	83 ec 08             	sub    $0x8,%esp
  800195:	ff 75 e4             	push   -0x1c(%ebp)
  800198:	ff 75 e0             	push   -0x20(%ebp)
  80019b:	ff 75 dc             	push   -0x24(%ebp)
  80019e:	ff 75 d8             	push   -0x28(%ebp)
  8001a1:	e8 9a 0a 00 00       	call   800c40 <__udivdi3>
  8001a6:	83 c4 18             	add    $0x18,%esp
  8001a9:	52                   	push   %edx
  8001aa:	50                   	push   %eax
  8001ab:	89 f2                	mov    %esi,%edx
  8001ad:	89 f8                	mov    %edi,%eax
  8001af:	e8 9f ff ff ff       	call   800153 <printnum>
  8001b4:	83 c4 20             	add    $0x20,%esp
  8001b7:	eb 13                	jmp    8001cc <printnum+0x79>
  8001b9:	83 ec 08             	sub    $0x8,%esp
  8001bc:	56                   	push   %esi
  8001bd:	ff 75 18             	push   0x18(%ebp)
  8001c0:	ff d7                	call   *%edi
  8001c2:	83 c4 10             	add    $0x10,%esp
  8001c5:	83 eb 01             	sub    $0x1,%ebx
  8001c8:	85 db                	test   %ebx,%ebx
  8001ca:	7f ed                	jg     8001b9 <printnum+0x66>
  8001cc:	83 ec 08             	sub    $0x8,%esp
  8001cf:	56                   	push   %esi
  8001d0:	83 ec 04             	sub    $0x4,%esp
  8001d3:	ff 75 e4             	push   -0x1c(%ebp)
  8001d6:	ff 75 e0             	push   -0x20(%ebp)
  8001d9:	ff 75 dc             	push   -0x24(%ebp)
  8001dc:	ff 75 d8             	push   -0x28(%ebp)
  8001df:	e8 8c 0b 00 00       	call   800d70 <__umoddi3>
  8001e4:	83 c4 14             	add    $0x14,%esp
  8001e7:	0f be 80 15 0f 80 00 	movsbl 0x800f15(%eax),%eax
  8001ee:	50                   	push   %eax
  8001ef:	ff d7                	call   *%edi
  8001f1:	83 c4 10             	add    $0x10,%esp
  8001f4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001f7:	5b                   	pop    %ebx
  8001f8:	5e                   	pop    %esi
  8001f9:	5f                   	pop    %edi
  8001fa:	5d                   	pop    %ebp
  8001fb:	c3                   	ret

008001fc <getuint>:
  8001fc:	83 fa 01             	cmp    $0x1,%edx
  8001ff:	7f 13                	jg     800214 <getuint+0x18>
  800201:	85 d2                	test   %edx,%edx
  800203:	74 1c                	je     800221 <getuint+0x25>
  800205:	8b 10                	mov    (%eax),%edx
  800207:	8d 4a 04             	lea    0x4(%edx),%ecx
  80020a:	89 08                	mov    %ecx,(%eax)
  80020c:	8b 02                	mov    (%edx),%eax
  80020e:	ba 00 00 00 00       	mov    $0x0,%edx
  800213:	c3                   	ret
  800214:	8b 10                	mov    (%eax),%edx
  800216:	8d 4a 08             	lea    0x8(%edx),%ecx
  800219:	89 08                	mov    %ecx,(%eax)
  80021b:	8b 02                	mov    (%edx),%eax
  80021d:	8b 52 04             	mov    0x4(%edx),%edx
  800220:	c3                   	ret
  800221:	8b 10                	mov    (%eax),%edx
  800223:	8d 4a 04             	lea    0x4(%edx),%ecx
  800226:	89 08                	mov    %ecx,(%eax)
  800228:	8b 02                	mov    (%edx),%eax
  80022a:	ba 00 00 00 00       	mov    $0x0,%edx
  80022f:	c3                   	ret

00800230 <getint>:
  800230:	83 fa 01             	cmp    $0x1,%edx
  800233:	7f 0f                	jg     800244 <getint+0x14>
  800235:	85 d2                	test   %edx,%edx
  800237:	74 18                	je     800251 <getint+0x21>
  800239:	8b 10                	mov    (%eax),%edx
  80023b:	8d 4a 04             	lea    0x4(%edx),%ecx
  80023e:	89 08                	mov    %ecx,(%eax)
  800240:	8b 02                	mov    (%edx),%eax
  800242:	99                   	cltd
  800243:	c3                   	ret
  800244:	8b 10                	mov    (%eax),%edx
  800246:	8d 4a 08             	lea    0x8(%edx),%ecx
  800249:	89 08                	mov    %ecx,(%eax)
  80024b:	8b 02                	mov    (%edx),%eax
  80024d:	8b 52 04             	mov    0x4(%edx),%edx
  800250:	c3                   	ret
  800251:	8b 10                	mov    (%eax),%edx
  800253:	8d 4a 04             	lea    0x4(%edx),%ecx
  800256:	89 08                	mov    %ecx,(%eax)
  800258:	8b 02                	mov    (%edx),%eax
  80025a:	99                   	cltd
  80025b:	c3                   	ret

0080025c <sprintputch>:
  80025c:	55                   	push   %ebp
  80025d:	89 e5                	mov    %esp,%ebp
  80025f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800262:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800266:	8b 10                	mov    (%eax),%edx
  800268:	3b 50 04             	cmp    0x4(%eax),%edx
  80026b:	73 0a                	jae    800277 <sprintputch+0x1b>
  80026d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800270:	89 08                	mov    %ecx,(%eax)
  800272:	8b 45 08             	mov    0x8(%ebp),%eax
  800275:	88 02                	mov    %al,(%edx)
  800277:	5d                   	pop    %ebp
  800278:	c3                   	ret

00800279 <printfmt>:
  800279:	55                   	push   %ebp
  80027a:	89 e5                	mov    %esp,%ebp
  80027c:	83 ec 08             	sub    $0x8,%esp
  80027f:	8d 45 14             	lea    0x14(%ebp),%eax
  800282:	50                   	push   %eax
  800283:	ff 75 10             	push   0x10(%ebp)
  800286:	ff 75 0c             	push   0xc(%ebp)
  800289:	ff 75 08             	push   0x8(%ebp)
  80028c:	e8 05 00 00 00       	call   800296 <vprintfmt>
  800291:	83 c4 10             	add    $0x10,%esp
  800294:	c9                   	leave
  800295:	c3                   	ret

00800296 <vprintfmt>:
  800296:	55                   	push   %ebp
  800297:	89 e5                	mov    %esp,%ebp
  800299:	57                   	push   %edi
  80029a:	56                   	push   %esi
  80029b:	53                   	push   %ebx
  80029c:	83 ec 2c             	sub    $0x2c,%esp
  80029f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8002a2:	8b 75 0c             	mov    0xc(%ebp),%esi
  8002a5:	8b 7d 10             	mov    0x10(%ebp),%edi
  8002a8:	eb 0a                	jmp    8002b4 <vprintfmt+0x1e>
  8002aa:	83 ec 08             	sub    $0x8,%esp
  8002ad:	56                   	push   %esi
  8002ae:	50                   	push   %eax
  8002af:	ff d3                	call   *%ebx
  8002b1:	83 c4 10             	add    $0x10,%esp
  8002b4:	83 c7 01             	add    $0x1,%edi
  8002b7:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  8002bb:	83 f8 25             	cmp    $0x25,%eax
  8002be:	74 0c                	je     8002cc <vprintfmt+0x36>
  8002c0:	85 c0                	test   %eax,%eax
  8002c2:	75 e6                	jne    8002aa <vprintfmt+0x14>
  8002c4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002c7:	5b                   	pop    %ebx
  8002c8:	5e                   	pop    %esi
  8002c9:	5f                   	pop    %edi
  8002ca:	5d                   	pop    %ebp
  8002cb:	c3                   	ret
  8002cc:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8002d0:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8002d7:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8002de:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8002e5:	b9 00 00 00 00       	mov    $0x0,%ecx
  8002ea:	8d 47 01             	lea    0x1(%edi),%eax
  8002ed:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8002f0:	0f b6 17             	movzbl (%edi),%edx
  8002f3:	8d 42 dd             	lea    -0x23(%edx),%eax
  8002f6:	3c 55                	cmp    $0x55,%al
  8002f8:	0f 87 c3 02 00 00    	ja     8005c1 <vprintfmt+0x32b>
  8002fe:	0f b6 c0             	movzbl %al,%eax
  800301:	ff 24 85 00 10 80 00 	jmp    *0x801000(,%eax,4)
  800308:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80030b:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80030f:	eb d9                	jmp    8002ea <vprintfmt+0x54>
  800311:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800314:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800318:	eb d0                	jmp    8002ea <vprintfmt+0x54>
  80031a:	0f b6 d2             	movzbl %dl,%edx
  80031d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800320:	b8 00 00 00 00       	mov    $0x0,%eax
  800325:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800328:	8d 04 80             	lea    (%eax,%eax,4),%eax
  80032b:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80032f:	0f be 17             	movsbl (%edi),%edx
  800332:	8d 4a d0             	lea    -0x30(%edx),%ecx
  800335:	83 f9 09             	cmp    $0x9,%ecx
  800338:	77 52                	ja     80038c <vprintfmt+0xf6>
  80033a:	83 c7 01             	add    $0x1,%edi
  80033d:	eb e9                	jmp    800328 <vprintfmt+0x92>
  80033f:	8b 45 14             	mov    0x14(%ebp),%eax
  800342:	8d 50 04             	lea    0x4(%eax),%edx
  800345:	89 55 14             	mov    %edx,0x14(%ebp)
  800348:	8b 00                	mov    (%eax),%eax
  80034a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80034d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800350:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800354:	79 94                	jns    8002ea <vprintfmt+0x54>
  800356:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800359:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80035c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800363:	eb 85                	jmp    8002ea <vprintfmt+0x54>
  800365:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800368:	85 d2                	test   %edx,%edx
  80036a:	b8 00 00 00 00       	mov    $0x0,%eax
  80036f:	0f 49 c2             	cmovns %edx,%eax
  800372:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800375:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800378:	e9 6d ff ff ff       	jmp    8002ea <vprintfmt+0x54>
  80037d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800380:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800387:	e9 5e ff ff ff       	jmp    8002ea <vprintfmt+0x54>
  80038c:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80038f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800392:	eb bc                	jmp    800350 <vprintfmt+0xba>
  800394:	83 c1 01             	add    $0x1,%ecx
  800397:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80039a:	e9 4b ff ff ff       	jmp    8002ea <vprintfmt+0x54>
  80039f:	8b 45 14             	mov    0x14(%ebp),%eax
  8003a2:	8d 50 04             	lea    0x4(%eax),%edx
  8003a5:	89 55 14             	mov    %edx,0x14(%ebp)
  8003a8:	83 ec 08             	sub    $0x8,%esp
  8003ab:	56                   	push   %esi
  8003ac:	ff 30                	push   (%eax)
  8003ae:	ff d3                	call   *%ebx
  8003b0:	83 c4 10             	add    $0x10,%esp
  8003b3:	e9 a0 01 00 00       	jmp    800558 <vprintfmt+0x2c2>
  8003b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8003bb:	8d 50 04             	lea    0x4(%eax),%edx
  8003be:	89 55 14             	mov    %edx,0x14(%ebp)
  8003c1:	8b 10                	mov    (%eax),%edx
  8003c3:	89 d0                	mov    %edx,%eax
  8003c5:	f7 d8                	neg    %eax
  8003c7:	0f 48 c2             	cmovs  %edx,%eax
  8003ca:	83 f8 08             	cmp    $0x8,%eax
  8003cd:	7f 20                	jg     8003ef <vprintfmt+0x159>
  8003cf:	8b 14 85 60 11 80 00 	mov    0x801160(,%eax,4),%edx
  8003d6:	85 d2                	test   %edx,%edx
  8003d8:	74 15                	je     8003ef <vprintfmt+0x159>
  8003da:	52                   	push   %edx
  8003db:	68 36 0f 80 00       	push   $0x800f36
  8003e0:	56                   	push   %esi
  8003e1:	53                   	push   %ebx
  8003e2:	e8 92 fe ff ff       	call   800279 <printfmt>
  8003e7:	83 c4 10             	add    $0x10,%esp
  8003ea:	e9 69 01 00 00       	jmp    800558 <vprintfmt+0x2c2>
  8003ef:	50                   	push   %eax
  8003f0:	68 2d 0f 80 00       	push   $0x800f2d
  8003f5:	56                   	push   %esi
  8003f6:	53                   	push   %ebx
  8003f7:	e8 7d fe ff ff       	call   800279 <printfmt>
  8003fc:	83 c4 10             	add    $0x10,%esp
  8003ff:	e9 54 01 00 00       	jmp    800558 <vprintfmt+0x2c2>
  800404:	8b 45 14             	mov    0x14(%ebp),%eax
  800407:	8d 50 04             	lea    0x4(%eax),%edx
  80040a:	89 55 14             	mov    %edx,0x14(%ebp)
  80040d:	8b 08                	mov    (%eax),%ecx
  80040f:	85 c9                	test   %ecx,%ecx
  800411:	b8 26 0f 80 00       	mov    $0x800f26,%eax
  800416:	0f 45 c1             	cmovne %ecx,%eax
  800419:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80041c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800420:	7e 06                	jle    800428 <vprintfmt+0x192>
  800422:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800426:	75 0b                	jne    800433 <vprintfmt+0x19d>
  800428:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80042b:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80042e:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800431:	eb 5c                	jmp    80048f <vprintfmt+0x1f9>
  800433:	83 ec 08             	sub    $0x8,%esp
  800436:	ff 75 d0             	push   -0x30(%ebp)
  800439:	ff 75 cc             	push   -0x34(%ebp)
  80043c:	e8 20 02 00 00       	call   800661 <strnlen>
  800441:	89 c2                	mov    %eax,%edx
  800443:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800446:	29 d0                	sub    %edx,%eax
  800448:	83 c4 10             	add    $0x10,%esp
  80044b:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  80044f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800452:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800455:	89 c3                	mov    %eax,%ebx
  800457:	eb 0e                	jmp    800467 <vprintfmt+0x1d1>
  800459:	83 ec 08             	sub    $0x8,%esp
  80045c:	56                   	push   %esi
  80045d:	57                   	push   %edi
  80045e:	ff 55 08             	call   *0x8(%ebp)
  800461:	83 eb 01             	sub    $0x1,%ebx
  800464:	83 c4 10             	add    $0x10,%esp
  800467:	85 db                	test   %ebx,%ebx
  800469:	7f ee                	jg     800459 <vprintfmt+0x1c3>
  80046b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80046e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800471:	85 c0                	test   %eax,%eax
  800473:	ba 00 00 00 00       	mov    $0x0,%edx
  800478:	0f 49 d0             	cmovns %eax,%edx
  80047b:	29 d0                	sub    %edx,%eax
  80047d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800480:	eb a6                	jmp    800428 <vprintfmt+0x192>
  800482:	83 ec 08             	sub    $0x8,%esp
  800485:	56                   	push   %esi
  800486:	52                   	push   %edx
  800487:	ff 55 08             	call   *0x8(%ebp)
  80048a:	83 c4 10             	add    $0x10,%esp
  80048d:	89 d9                	mov    %ebx,%ecx
  80048f:	8d 59 01             	lea    0x1(%ecx),%ebx
  800492:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800496:	0f be d0             	movsbl %al,%edx
  800499:	85 d2                	test   %edx,%edx
  80049b:	74 28                	je     8004c5 <vprintfmt+0x22f>
  80049d:	85 ff                	test   %edi,%edi
  80049f:	78 05                	js     8004a6 <vprintfmt+0x210>
  8004a1:	83 ef 01             	sub    $0x1,%edi
  8004a4:	78 2e                	js     8004d4 <vprintfmt+0x23e>
  8004a6:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8004aa:	74 d6                	je     800482 <vprintfmt+0x1ec>
  8004ac:	0f be c0             	movsbl %al,%eax
  8004af:	83 e8 20             	sub    $0x20,%eax
  8004b2:	83 f8 5e             	cmp    $0x5e,%eax
  8004b5:	76 cb                	jbe    800482 <vprintfmt+0x1ec>
  8004b7:	83 ec 08             	sub    $0x8,%esp
  8004ba:	56                   	push   %esi
  8004bb:	6a 3f                	push   $0x3f
  8004bd:	ff 55 08             	call   *0x8(%ebp)
  8004c0:	83 c4 10             	add    $0x10,%esp
  8004c3:	eb c8                	jmp    80048d <vprintfmt+0x1f7>
  8004c5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004c8:	8b 7d cc             	mov    -0x34(%ebp),%edi
  8004cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004ce:	01 c7                	add    %eax,%edi
  8004d0:	29 cf                	sub    %ecx,%edi
  8004d2:	eb 13                	jmp    8004e7 <vprintfmt+0x251>
  8004d4:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8004d7:	eb ef                	jmp    8004c8 <vprintfmt+0x232>
  8004d9:	83 ec 08             	sub    $0x8,%esp
  8004dc:	56                   	push   %esi
  8004dd:	6a 20                	push   $0x20
  8004df:	ff d3                	call   *%ebx
  8004e1:	83 ef 01             	sub    $0x1,%edi
  8004e4:	83 c4 10             	add    $0x10,%esp
  8004e7:	85 ff                	test   %edi,%edi
  8004e9:	7f ee                	jg     8004d9 <vprintfmt+0x243>
  8004eb:	eb 6b                	jmp    800558 <vprintfmt+0x2c2>
  8004ed:	89 ca                	mov    %ecx,%edx
  8004ef:	8d 45 14             	lea    0x14(%ebp),%eax
  8004f2:	e8 39 fd ff ff       	call   800230 <getint>
  8004f7:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8004fa:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8004fd:	85 d2                	test   %edx,%edx
  8004ff:	78 0b                	js     80050c <vprintfmt+0x276>
  800501:	89 d1                	mov    %edx,%ecx
  800503:	89 c2                	mov    %eax,%edx
  800505:	bf 0a 00 00 00       	mov    $0xa,%edi
  80050a:	eb 32                	jmp    80053e <vprintfmt+0x2a8>
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	56                   	push   %esi
  800510:	6a 2d                	push   $0x2d
  800512:	ff d3                	call   *%ebx
  800514:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800517:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80051a:	f7 da                	neg    %edx
  80051c:	83 d1 00             	adc    $0x0,%ecx
  80051f:	f7 d9                	neg    %ecx
  800521:	83 c4 10             	add    $0x10,%esp
  800524:	bf 0a 00 00 00       	mov    $0xa,%edi
  800529:	eb 13                	jmp    80053e <vprintfmt+0x2a8>
  80052b:	89 ca                	mov    %ecx,%edx
  80052d:	8d 45 14             	lea    0x14(%ebp),%eax
  800530:	e8 c7 fc ff ff       	call   8001fc <getuint>
  800535:	89 d1                	mov    %edx,%ecx
  800537:	89 c2                	mov    %eax,%edx
  800539:	bf 0a 00 00 00       	mov    $0xa,%edi
  80053e:	83 ec 0c             	sub    $0xc,%esp
  800541:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800545:	50                   	push   %eax
  800546:	ff 75 e0             	push   -0x20(%ebp)
  800549:	57                   	push   %edi
  80054a:	51                   	push   %ecx
  80054b:	52                   	push   %edx
  80054c:	89 f2                	mov    %esi,%edx
  80054e:	89 d8                	mov    %ebx,%eax
  800550:	e8 fe fb ff ff       	call   800153 <printnum>
  800555:	83 c4 20             	add    $0x20,%esp
  800558:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80055b:	e9 54 fd ff ff       	jmp    8002b4 <vprintfmt+0x1e>
  800560:	89 ca                	mov    %ecx,%edx
  800562:	8d 45 14             	lea    0x14(%ebp),%eax
  800565:	e8 92 fc ff ff       	call   8001fc <getuint>
  80056a:	89 d1                	mov    %edx,%ecx
  80056c:	89 c2                	mov    %eax,%edx
  80056e:	bf 08 00 00 00       	mov    $0x8,%edi
  800573:	eb c9                	jmp    80053e <vprintfmt+0x2a8>
  800575:	83 ec 08             	sub    $0x8,%esp
  800578:	56                   	push   %esi
  800579:	6a 30                	push   $0x30
  80057b:	ff d3                	call   *%ebx
  80057d:	83 c4 08             	add    $0x8,%esp
  800580:	56                   	push   %esi
  800581:	6a 78                	push   $0x78
  800583:	ff d3                	call   *%ebx
  800585:	8b 45 14             	mov    0x14(%ebp),%eax
  800588:	8d 50 04             	lea    0x4(%eax),%edx
  80058b:	89 55 14             	mov    %edx,0x14(%ebp)
  80058e:	8b 10                	mov    (%eax),%edx
  800590:	b9 00 00 00 00       	mov    $0x0,%ecx
  800595:	83 c4 10             	add    $0x10,%esp
  800598:	bf 10 00 00 00       	mov    $0x10,%edi
  80059d:	eb 9f                	jmp    80053e <vprintfmt+0x2a8>
  80059f:	89 ca                	mov    %ecx,%edx
  8005a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8005a4:	e8 53 fc ff ff       	call   8001fc <getuint>
  8005a9:	89 d1                	mov    %edx,%ecx
  8005ab:	89 c2                	mov    %eax,%edx
  8005ad:	bf 10 00 00 00       	mov    $0x10,%edi
  8005b2:	eb 8a                	jmp    80053e <vprintfmt+0x2a8>
  8005b4:	83 ec 08             	sub    $0x8,%esp
  8005b7:	56                   	push   %esi
  8005b8:	6a 25                	push   $0x25
  8005ba:	ff d3                	call   *%ebx
  8005bc:	83 c4 10             	add    $0x10,%esp
  8005bf:	eb 97                	jmp    800558 <vprintfmt+0x2c2>
  8005c1:	83 ec 08             	sub    $0x8,%esp
  8005c4:	56                   	push   %esi
  8005c5:	6a 25                	push   $0x25
  8005c7:	ff d3                	call   *%ebx
  8005c9:	83 c4 10             	add    $0x10,%esp
  8005cc:	89 f8                	mov    %edi,%eax
  8005ce:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  8005d2:	74 05                	je     8005d9 <vprintfmt+0x343>
  8005d4:	83 e8 01             	sub    $0x1,%eax
  8005d7:	eb f5                	jmp    8005ce <vprintfmt+0x338>
  8005d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005dc:	e9 77 ff ff ff       	jmp    800558 <vprintfmt+0x2c2>

008005e1 <vsnprintf>:
  8005e1:	55                   	push   %ebp
  8005e2:	89 e5                	mov    %esp,%ebp
  8005e4:	83 ec 18             	sub    $0x18,%esp
  8005e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8005f0:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8005f4:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8005f7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8005fe:	85 c0                	test   %eax,%eax
  800600:	74 26                	je     800628 <vsnprintf+0x47>
  800602:	85 d2                	test   %edx,%edx
  800604:	7e 22                	jle    800628 <vsnprintf+0x47>
  800606:	ff 75 14             	push   0x14(%ebp)
  800609:	ff 75 10             	push   0x10(%ebp)
  80060c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80060f:	50                   	push   %eax
  800610:	68 5c 02 80 00       	push   $0x80025c
  800615:	e8 7c fc ff ff       	call   800296 <vprintfmt>
  80061a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80061d:	c6 00 00             	movb   $0x0,(%eax)
  800620:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800623:	83 c4 10             	add    $0x10,%esp
  800626:	c9                   	leave
  800627:	c3                   	ret
  800628:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80062d:	eb f7                	jmp    800626 <vsnprintf+0x45>

0080062f <snprintf>:
  80062f:	55                   	push   %ebp
  800630:	89 e5                	mov    %esp,%ebp
  800632:	83 ec 08             	sub    $0x8,%esp
  800635:	8d 45 14             	lea    0x14(%ebp),%eax
  800638:	50                   	push   %eax
  800639:	ff 75 10             	push   0x10(%ebp)
  80063c:	ff 75 0c             	push   0xc(%ebp)
  80063f:	ff 75 08             	push   0x8(%ebp)
  800642:	e8 9a ff ff ff       	call   8005e1 <vsnprintf>
  800647:	c9                   	leave
  800648:	c3                   	ret

00800649 <strlen>:
  800649:	55                   	push   %ebp
  80064a:	89 e5                	mov    %esp,%ebp
  80064c:	8b 55 08             	mov    0x8(%ebp),%edx
  80064f:	b8 00 00 00 00       	mov    $0x0,%eax
  800654:	eb 03                	jmp    800659 <strlen+0x10>
  800656:	83 c0 01             	add    $0x1,%eax
  800659:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80065d:	75 f7                	jne    800656 <strlen+0xd>
  80065f:	5d                   	pop    %ebp
  800660:	c3                   	ret

00800661 <strnlen>:
  800661:	55                   	push   %ebp
  800662:	89 e5                	mov    %esp,%ebp
  800664:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800667:	8b 55 0c             	mov    0xc(%ebp),%edx
  80066a:	b8 00 00 00 00       	mov    $0x0,%eax
  80066f:	eb 03                	jmp    800674 <strnlen+0x13>
  800671:	83 c0 01             	add    $0x1,%eax
  800674:	39 d0                	cmp    %edx,%eax
  800676:	74 08                	je     800680 <strnlen+0x1f>
  800678:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80067c:	75 f3                	jne    800671 <strnlen+0x10>
  80067e:	89 c2                	mov    %eax,%edx
  800680:	89 d0                	mov    %edx,%eax
  800682:	5d                   	pop    %ebp
  800683:	c3                   	ret

00800684 <strcpy>:
  800684:	55                   	push   %ebp
  800685:	89 e5                	mov    %esp,%ebp
  800687:	53                   	push   %ebx
  800688:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80068b:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80068e:	b8 00 00 00 00       	mov    $0x0,%eax
  800693:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800697:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80069a:	83 c0 01             	add    $0x1,%eax
  80069d:	84 d2                	test   %dl,%dl
  80069f:	75 f2                	jne    800693 <strcpy+0xf>
  8006a1:	89 c8                	mov    %ecx,%eax
  8006a3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006a6:	c9                   	leave
  8006a7:	c3                   	ret

008006a8 <strcat>:
  8006a8:	55                   	push   %ebp
  8006a9:	89 e5                	mov    %esp,%ebp
  8006ab:	53                   	push   %ebx
  8006ac:	83 ec 10             	sub    $0x10,%esp
  8006af:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006b2:	53                   	push   %ebx
  8006b3:	e8 91 ff ff ff       	call   800649 <strlen>
  8006b8:	83 c4 08             	add    $0x8,%esp
  8006bb:	ff 75 0c             	push   0xc(%ebp)
  8006be:	01 d8                	add    %ebx,%eax
  8006c0:	50                   	push   %eax
  8006c1:	e8 be ff ff ff       	call   800684 <strcpy>
  8006c6:	89 d8                	mov    %ebx,%eax
  8006c8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006cb:	c9                   	leave
  8006cc:	c3                   	ret

008006cd <strncpy>:
  8006cd:	55                   	push   %ebp
  8006ce:	89 e5                	mov    %esp,%ebp
  8006d0:	56                   	push   %esi
  8006d1:	53                   	push   %ebx
  8006d2:	8b 75 08             	mov    0x8(%ebp),%esi
  8006d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d8:	89 f3                	mov    %esi,%ebx
  8006da:	03 5d 10             	add    0x10(%ebp),%ebx
  8006dd:	89 f0                	mov    %esi,%eax
  8006df:	eb 0f                	jmp    8006f0 <strncpy+0x23>
  8006e1:	83 c0 01             	add    $0x1,%eax
  8006e4:	0f b6 0a             	movzbl (%edx),%ecx
  8006e7:	88 48 ff             	mov    %cl,-0x1(%eax)
  8006ea:	80 f9 01             	cmp    $0x1,%cl
  8006ed:	83 da ff             	sbb    $0xffffffff,%edx
  8006f0:	39 d8                	cmp    %ebx,%eax
  8006f2:	75 ed                	jne    8006e1 <strncpy+0x14>
  8006f4:	89 f0                	mov    %esi,%eax
  8006f6:	5b                   	pop    %ebx
  8006f7:	5e                   	pop    %esi
  8006f8:	5d                   	pop    %ebp
  8006f9:	c3                   	ret

008006fa <strlcpy>:
  8006fa:	55                   	push   %ebp
  8006fb:	89 e5                	mov    %esp,%ebp
  8006fd:	56                   	push   %esi
  8006fe:	53                   	push   %ebx
  8006ff:	8b 75 08             	mov    0x8(%ebp),%esi
  800702:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800705:	8b 55 10             	mov    0x10(%ebp),%edx
  800708:	89 f0                	mov    %esi,%eax
  80070a:	85 d2                	test   %edx,%edx
  80070c:	74 21                	je     80072f <strlcpy+0x35>
  80070e:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800712:	89 f2                	mov    %esi,%edx
  800714:	eb 09                	jmp    80071f <strlcpy+0x25>
  800716:	83 c1 01             	add    $0x1,%ecx
  800719:	83 c2 01             	add    $0x1,%edx
  80071c:	88 5a ff             	mov    %bl,-0x1(%edx)
  80071f:	39 c2                	cmp    %eax,%edx
  800721:	74 09                	je     80072c <strlcpy+0x32>
  800723:	0f b6 19             	movzbl (%ecx),%ebx
  800726:	84 db                	test   %bl,%bl
  800728:	75 ec                	jne    800716 <strlcpy+0x1c>
  80072a:	89 d0                	mov    %edx,%eax
  80072c:	c6 00 00             	movb   $0x0,(%eax)
  80072f:	29 f0                	sub    %esi,%eax
  800731:	5b                   	pop    %ebx
  800732:	5e                   	pop    %esi
  800733:	5d                   	pop    %ebp
  800734:	c3                   	ret

00800735 <strcmp>:
  800735:	55                   	push   %ebp
  800736:	89 e5                	mov    %esp,%ebp
  800738:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80073b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80073e:	eb 06                	jmp    800746 <strcmp+0x11>
  800740:	83 c1 01             	add    $0x1,%ecx
  800743:	83 c2 01             	add    $0x1,%edx
  800746:	0f b6 01             	movzbl (%ecx),%eax
  800749:	84 c0                	test   %al,%al
  80074b:	74 04                	je     800751 <strcmp+0x1c>
  80074d:	3a 02                	cmp    (%edx),%al
  80074f:	74 ef                	je     800740 <strcmp+0xb>
  800751:	0f b6 c0             	movzbl %al,%eax
  800754:	0f b6 12             	movzbl (%edx),%edx
  800757:	29 d0                	sub    %edx,%eax
  800759:	5d                   	pop    %ebp
  80075a:	c3                   	ret

0080075b <strncmp>:
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	53                   	push   %ebx
  80075f:	8b 45 08             	mov    0x8(%ebp),%eax
  800762:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800765:	8b 55 10             	mov    0x10(%ebp),%edx
  800768:	eb 09                	jmp    800773 <strncmp+0x18>
  80076a:	83 ea 01             	sub    $0x1,%edx
  80076d:	83 c0 01             	add    $0x1,%eax
  800770:	83 c1 01             	add    $0x1,%ecx
  800773:	85 d2                	test   %edx,%edx
  800775:	74 18                	je     80078f <strncmp+0x34>
  800777:	0f b6 18             	movzbl (%eax),%ebx
  80077a:	84 db                	test   %bl,%bl
  80077c:	74 04                	je     800782 <strncmp+0x27>
  80077e:	3a 19                	cmp    (%ecx),%bl
  800780:	74 e8                	je     80076a <strncmp+0xf>
  800782:	0f b6 00             	movzbl (%eax),%eax
  800785:	0f b6 11             	movzbl (%ecx),%edx
  800788:	29 d0                	sub    %edx,%eax
  80078a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80078d:	c9                   	leave
  80078e:	c3                   	ret
  80078f:	b8 00 00 00 00       	mov    $0x0,%eax
  800794:	eb f4                	jmp    80078a <strncmp+0x2f>

00800796 <strchr>:
  800796:	55                   	push   %ebp
  800797:	89 e5                	mov    %esp,%ebp
  800799:	8b 45 08             	mov    0x8(%ebp),%eax
  80079c:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007a0:	eb 03                	jmp    8007a5 <strchr+0xf>
  8007a2:	83 c0 01             	add    $0x1,%eax
  8007a5:	0f b6 10             	movzbl (%eax),%edx
  8007a8:	84 d2                	test   %dl,%dl
  8007aa:	74 06                	je     8007b2 <strchr+0x1c>
  8007ac:	38 ca                	cmp    %cl,%dl
  8007ae:	75 f2                	jne    8007a2 <strchr+0xc>
  8007b0:	eb 05                	jmp    8007b7 <strchr+0x21>
  8007b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8007b7:	5d                   	pop    %ebp
  8007b8:	c3                   	ret

008007b9 <strfind>:
  8007b9:	55                   	push   %ebp
  8007ba:	89 e5                	mov    %esp,%ebp
  8007bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bf:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  8007c3:	0f b6 10             	movzbl (%eax),%edx
  8007c6:	38 ca                	cmp    %cl,%dl
  8007c8:	74 09                	je     8007d3 <strfind+0x1a>
  8007ca:	84 d2                	test   %dl,%dl
  8007cc:	74 05                	je     8007d3 <strfind+0x1a>
  8007ce:	83 c0 01             	add    $0x1,%eax
  8007d1:	eb f0                	jmp    8007c3 <strfind+0xa>
  8007d3:	5d                   	pop    %ebp
  8007d4:	c3                   	ret

008007d5 <memset>:
  8007d5:	55                   	push   %ebp
  8007d6:	89 e5                	mov    %esp,%ebp
  8007d8:	57                   	push   %edi
  8007d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8007dc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8007df:	85 c9                	test   %ecx,%ecx
  8007e1:	74 24                	je     800807 <memset+0x32>
  8007e3:	89 d0                	mov    %edx,%eax
  8007e5:	09 c8                	or     %ecx,%eax
  8007e7:	a8 03                	test   $0x3,%al
  8007e9:	75 14                	jne    8007ff <memset+0x2a>
  8007eb:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8007ef:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8007f5:	c1 e9 02             	shr    $0x2,%ecx
  8007f8:	89 d7                	mov    %edx,%edi
  8007fa:	fc                   	cld
  8007fb:	f3 ab                	rep stos %eax,%es:(%edi)
  8007fd:	eb 08                	jmp    800807 <memset+0x32>
  8007ff:	89 d7                	mov    %edx,%edi
  800801:	8b 45 0c             	mov    0xc(%ebp),%eax
  800804:	fc                   	cld
  800805:	f3 aa                	rep stos %al,%es:(%edi)
  800807:	89 d0                	mov    %edx,%eax
  800809:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80080c:	c9                   	leave
  80080d:	c3                   	ret

0080080e <memmove>:
  80080e:	55                   	push   %ebp
  80080f:	89 e5                	mov    %esp,%ebp
  800811:	57                   	push   %edi
  800812:	56                   	push   %esi
  800813:	8b 45 08             	mov    0x8(%ebp),%eax
  800816:	8b 75 0c             	mov    0xc(%ebp),%esi
  800819:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80081c:	39 c6                	cmp    %eax,%esi
  80081e:	73 32                	jae    800852 <memmove+0x44>
  800820:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800823:	39 d0                	cmp    %edx,%eax
  800825:	73 2b                	jae    800852 <memmove+0x44>
  800827:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  80082a:	89 fe                	mov    %edi,%esi
  80082c:	09 ce                	or     %ecx,%esi
  80082e:	09 d6                	or     %edx,%esi
  800830:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800836:	75 0e                	jne    800846 <memmove+0x38>
  800838:	83 ef 04             	sub    $0x4,%edi
  80083b:	8d 72 fc             	lea    -0x4(%edx),%esi
  80083e:	c1 e9 02             	shr    $0x2,%ecx
  800841:	fd                   	std
  800842:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800844:	eb 09                	jmp    80084f <memmove+0x41>
  800846:	83 ef 01             	sub    $0x1,%edi
  800849:	8d 72 ff             	lea    -0x1(%edx),%esi
  80084c:	fd                   	std
  80084d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80084f:	fc                   	cld
  800850:	eb 1a                	jmp    80086c <memmove+0x5e>
  800852:	89 c2                	mov    %eax,%edx
  800854:	09 ca                	or     %ecx,%edx
  800856:	09 f2                	or     %esi,%edx
  800858:	f6 c2 03             	test   $0x3,%dl
  80085b:	75 0a                	jne    800867 <memmove+0x59>
  80085d:	c1 e9 02             	shr    $0x2,%ecx
  800860:	89 c7                	mov    %eax,%edi
  800862:	fc                   	cld
  800863:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800865:	eb 05                	jmp    80086c <memmove+0x5e>
  800867:	89 c7                	mov    %eax,%edi
  800869:	fc                   	cld
  80086a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80086c:	5e                   	pop    %esi
  80086d:	5f                   	pop    %edi
  80086e:	5d                   	pop    %ebp
  80086f:	c3                   	ret

00800870 <memcpy>:
  800870:	55                   	push   %ebp
  800871:	89 e5                	mov    %esp,%ebp
  800873:	83 ec 0c             	sub    $0xc,%esp
  800876:	ff 75 10             	push   0x10(%ebp)
  800879:	ff 75 0c             	push   0xc(%ebp)
  80087c:	ff 75 08             	push   0x8(%ebp)
  80087f:	e8 8a ff ff ff       	call   80080e <memmove>
  800884:	c9                   	leave
  800885:	c3                   	ret

00800886 <memcmp>:
  800886:	55                   	push   %ebp
  800887:	89 e5                	mov    %esp,%ebp
  800889:	56                   	push   %esi
  80088a:	53                   	push   %ebx
  80088b:	8b 45 08             	mov    0x8(%ebp),%eax
  80088e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800891:	89 c6                	mov    %eax,%esi
  800893:	03 75 10             	add    0x10(%ebp),%esi
  800896:	eb 06                	jmp    80089e <memcmp+0x18>
  800898:	83 c0 01             	add    $0x1,%eax
  80089b:	83 c2 01             	add    $0x1,%edx
  80089e:	39 f0                	cmp    %esi,%eax
  8008a0:	74 14                	je     8008b6 <memcmp+0x30>
  8008a2:	0f b6 08             	movzbl (%eax),%ecx
  8008a5:	0f b6 1a             	movzbl (%edx),%ebx
  8008a8:	38 d9                	cmp    %bl,%cl
  8008aa:	74 ec                	je     800898 <memcmp+0x12>
  8008ac:	0f b6 c1             	movzbl %cl,%eax
  8008af:	0f b6 db             	movzbl %bl,%ebx
  8008b2:	29 d8                	sub    %ebx,%eax
  8008b4:	eb 05                	jmp    8008bb <memcmp+0x35>
  8008b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8008bb:	5b                   	pop    %ebx
  8008bc:	5e                   	pop    %esi
  8008bd:	5d                   	pop    %ebp
  8008be:	c3                   	ret

008008bf <memfind>:
  8008bf:	55                   	push   %ebp
  8008c0:	89 e5                	mov    %esp,%ebp
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008c8:	89 c2                	mov    %eax,%edx
  8008ca:	03 55 10             	add    0x10(%ebp),%edx
  8008cd:	eb 03                	jmp    8008d2 <memfind+0x13>
  8008cf:	83 c0 01             	add    $0x1,%eax
  8008d2:	39 d0                	cmp    %edx,%eax
  8008d4:	73 04                	jae    8008da <memfind+0x1b>
  8008d6:	38 08                	cmp    %cl,(%eax)
  8008d8:	75 f5                	jne    8008cf <memfind+0x10>
  8008da:	5d                   	pop    %ebp
  8008db:	c3                   	ret

008008dc <strtol>:
  8008dc:	55                   	push   %ebp
  8008dd:	89 e5                	mov    %esp,%ebp
  8008df:	57                   	push   %edi
  8008e0:	56                   	push   %esi
  8008e1:	53                   	push   %ebx
  8008e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8008e5:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8008e8:	eb 03                	jmp    8008ed <strtol+0x11>
  8008ea:	83 c2 01             	add    $0x1,%edx
  8008ed:	0f b6 02             	movzbl (%edx),%eax
  8008f0:	3c 20                	cmp    $0x20,%al
  8008f2:	74 f6                	je     8008ea <strtol+0xe>
  8008f4:	3c 09                	cmp    $0x9,%al
  8008f6:	74 f2                	je     8008ea <strtol+0xe>
  8008f8:	3c 2b                	cmp    $0x2b,%al
  8008fa:	74 2a                	je     800926 <strtol+0x4a>
  8008fc:	bf 00 00 00 00       	mov    $0x0,%edi
  800901:	3c 2d                	cmp    $0x2d,%al
  800903:	74 2b                	je     800930 <strtol+0x54>
  800905:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  80090b:	75 0f                	jne    80091c <strtol+0x40>
  80090d:	80 3a 30             	cmpb   $0x30,(%edx)
  800910:	74 28                	je     80093a <strtol+0x5e>
  800912:	85 db                	test   %ebx,%ebx
  800914:	b8 0a 00 00 00       	mov    $0xa,%eax
  800919:	0f 44 d8             	cmove  %eax,%ebx
  80091c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800921:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800924:	eb 46                	jmp    80096c <strtol+0x90>
  800926:	83 c2 01             	add    $0x1,%edx
  800929:	bf 00 00 00 00       	mov    $0x0,%edi
  80092e:	eb d5                	jmp    800905 <strtol+0x29>
  800930:	83 c2 01             	add    $0x1,%edx
  800933:	bf 01 00 00 00       	mov    $0x1,%edi
  800938:	eb cb                	jmp    800905 <strtol+0x29>
  80093a:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  80093e:	74 0e                	je     80094e <strtol+0x72>
  800940:	85 db                	test   %ebx,%ebx
  800942:	75 d8                	jne    80091c <strtol+0x40>
  800944:	83 c2 01             	add    $0x1,%edx
  800947:	bb 08 00 00 00       	mov    $0x8,%ebx
  80094c:	eb ce                	jmp    80091c <strtol+0x40>
  80094e:	83 c2 02             	add    $0x2,%edx
  800951:	bb 10 00 00 00       	mov    $0x10,%ebx
  800956:	eb c4                	jmp    80091c <strtol+0x40>
  800958:	0f be c0             	movsbl %al,%eax
  80095b:	83 e8 30             	sub    $0x30,%eax
  80095e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800961:	7d 3a                	jge    80099d <strtol+0xc1>
  800963:	83 c2 01             	add    $0x1,%edx
  800966:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  80096a:	01 c1                	add    %eax,%ecx
  80096c:	0f b6 02             	movzbl (%edx),%eax
  80096f:	8d 70 d0             	lea    -0x30(%eax),%esi
  800972:	89 f3                	mov    %esi,%ebx
  800974:	80 fb 09             	cmp    $0x9,%bl
  800977:	76 df                	jbe    800958 <strtol+0x7c>
  800979:	8d 70 9f             	lea    -0x61(%eax),%esi
  80097c:	89 f3                	mov    %esi,%ebx
  80097e:	80 fb 19             	cmp    $0x19,%bl
  800981:	77 08                	ja     80098b <strtol+0xaf>
  800983:	0f be c0             	movsbl %al,%eax
  800986:	83 e8 57             	sub    $0x57,%eax
  800989:	eb d3                	jmp    80095e <strtol+0x82>
  80098b:	8d 70 bf             	lea    -0x41(%eax),%esi
  80098e:	89 f3                	mov    %esi,%ebx
  800990:	80 fb 19             	cmp    $0x19,%bl
  800993:	77 08                	ja     80099d <strtol+0xc1>
  800995:	0f be c0             	movsbl %al,%eax
  800998:	83 e8 37             	sub    $0x37,%eax
  80099b:	eb c1                	jmp    80095e <strtol+0x82>
  80099d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a1:	74 05                	je     8009a8 <strtol+0xcc>
  8009a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009a6:	89 10                	mov    %edx,(%eax)
  8009a8:	89 c8                	mov    %ecx,%eax
  8009aa:	f7 d8                	neg    %eax
  8009ac:	85 ff                	test   %edi,%edi
  8009ae:	0f 45 c8             	cmovne %eax,%ecx
  8009b1:	89 c8                	mov    %ecx,%eax
  8009b3:	5b                   	pop    %ebx
  8009b4:	5e                   	pop    %esi
  8009b5:	5f                   	pop    %edi
  8009b6:	5d                   	pop    %ebp
  8009b7:	c3                   	ret

008009b8 <syscall>:
  8009b8:	55                   	push   %ebp
  8009b9:	89 e5                	mov    %esp,%ebp
  8009bb:	57                   	push   %edi
  8009bc:	56                   	push   %esi
  8009bd:	53                   	push   %ebx
  8009be:	83 ec 1c             	sub    $0x1c,%esp
  8009c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8009c4:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8009c7:	89 ca                	mov    %ecx,%edx
  8009c9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009cc:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8009cf:	8b 7d 10             	mov    0x10(%ebp),%edi
  8009d2:	8b 75 14             	mov    0x14(%ebp),%esi
  8009d5:	cd 30                	int    $0x30
  8009d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009db:	74 04                	je     8009e1 <syscall+0x29>
  8009dd:	85 c0                	test   %eax,%eax
  8009df:	7f 08                	jg     8009e9 <syscall+0x31>
  8009e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009e4:	5b                   	pop    %ebx
  8009e5:	5e                   	pop    %esi
  8009e6:	5f                   	pop    %edi
  8009e7:	5d                   	pop    %ebp
  8009e8:	c3                   	ret
  8009e9:	83 ec 0c             	sub    $0xc,%esp
  8009ec:	50                   	push   %eax
  8009ed:	ff 75 e0             	push   -0x20(%ebp)
  8009f0:	68 cc 0f 80 00       	push   $0x800fcc
  8009f5:	6a 1e                	push   $0x1e
  8009f7:	68 e9 0f 80 00       	push   $0x800fe9
  8009fc:	e8 f6 01 00 00       	call   800bf7 <_panic>

00800a01 <sys_cputs>:
  800a01:	55                   	push   %ebp
  800a02:	89 e5                	mov    %esp,%ebp
  800a04:	83 ec 08             	sub    $0x8,%esp
  800a07:	6a 00                	push   $0x0
  800a09:	6a 00                	push   $0x0
  800a0b:	6a 00                	push   $0x0
  800a0d:	ff 75 0c             	push   0xc(%ebp)
  800a10:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a13:	ba 00 00 00 00       	mov    $0x0,%edx
  800a18:	b8 00 00 00 00       	mov    $0x0,%eax
  800a1d:	e8 96 ff ff ff       	call   8009b8 <syscall>
  800a22:	83 c4 10             	add    $0x10,%esp
  800a25:	c9                   	leave
  800a26:	c3                   	ret

00800a27 <sys_cgetc>:
  800a27:	55                   	push   %ebp
  800a28:	89 e5                	mov    %esp,%ebp
  800a2a:	83 ec 08             	sub    $0x8,%esp
  800a2d:	6a 00                	push   $0x0
  800a2f:	6a 00                	push   $0x0
  800a31:	6a 00                	push   $0x0
  800a33:	6a 00                	push   $0x0
  800a35:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a3a:	ba 00 00 00 00       	mov    $0x0,%edx
  800a3f:	b8 01 00 00 00       	mov    $0x1,%eax
  800a44:	e8 6f ff ff ff       	call   8009b8 <syscall>
  800a49:	c9                   	leave
  800a4a:	c3                   	ret

00800a4b <sys_env_destroy>:
  800a4b:	55                   	push   %ebp
  800a4c:	89 e5                	mov    %esp,%ebp
  800a4e:	83 ec 08             	sub    $0x8,%esp
  800a51:	6a 00                	push   $0x0
  800a53:	6a 00                	push   $0x0
  800a55:	6a 00                	push   $0x0
  800a57:	6a 00                	push   $0x0
  800a59:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a5c:	ba 01 00 00 00       	mov    $0x1,%edx
  800a61:	b8 03 00 00 00       	mov    $0x3,%eax
  800a66:	e8 4d ff ff ff       	call   8009b8 <syscall>
  800a6b:	c9                   	leave
  800a6c:	c3                   	ret

00800a6d <sys_getenvid>:
  800a6d:	55                   	push   %ebp
  800a6e:	89 e5                	mov    %esp,%ebp
  800a70:	83 ec 08             	sub    $0x8,%esp
  800a73:	6a 00                	push   $0x0
  800a75:	6a 00                	push   $0x0
  800a77:	6a 00                	push   $0x0
  800a79:	6a 00                	push   $0x0
  800a7b:	b9 00 00 00 00       	mov    $0x0,%ecx
  800a80:	ba 00 00 00 00       	mov    $0x0,%edx
  800a85:	b8 02 00 00 00       	mov    $0x2,%eax
  800a8a:	e8 29 ff ff ff       	call   8009b8 <syscall>
  800a8f:	c9                   	leave
  800a90:	c3                   	ret

00800a91 <sys_yield>:
  800a91:	55                   	push   %ebp
  800a92:	89 e5                	mov    %esp,%ebp
  800a94:	83 ec 08             	sub    $0x8,%esp
  800a97:	6a 00                	push   $0x0
  800a99:	6a 00                	push   $0x0
  800a9b:	6a 00                	push   $0x0
  800a9d:	6a 00                	push   $0x0
  800a9f:	b9 00 00 00 00       	mov    $0x0,%ecx
  800aa4:	ba 00 00 00 00       	mov    $0x0,%edx
  800aa9:	b8 0a 00 00 00       	mov    $0xa,%eax
  800aae:	e8 05 ff ff ff       	call   8009b8 <syscall>
  800ab3:	83 c4 10             	add    $0x10,%esp
  800ab6:	c9                   	leave
  800ab7:	c3                   	ret

00800ab8 <sys_page_alloc>:
  800ab8:	55                   	push   %ebp
  800ab9:	89 e5                	mov    %esp,%ebp
  800abb:	83 ec 08             	sub    $0x8,%esp
  800abe:	6a 00                	push   $0x0
  800ac0:	6a 00                	push   $0x0
  800ac2:	ff 75 10             	push   0x10(%ebp)
  800ac5:	ff 75 0c             	push   0xc(%ebp)
  800ac8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800acb:	ba 01 00 00 00       	mov    $0x1,%edx
  800ad0:	b8 04 00 00 00       	mov    $0x4,%eax
  800ad5:	e8 de fe ff ff       	call   8009b8 <syscall>
  800ada:	c9                   	leave
  800adb:	c3                   	ret

00800adc <sys_page_map>:
  800adc:	55                   	push   %ebp
  800add:	89 e5                	mov    %esp,%ebp
  800adf:	83 ec 08             	sub    $0x8,%esp
  800ae2:	ff 75 18             	push   0x18(%ebp)
  800ae5:	ff 75 14             	push   0x14(%ebp)
  800ae8:	ff 75 10             	push   0x10(%ebp)
  800aeb:	ff 75 0c             	push   0xc(%ebp)
  800aee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800af1:	ba 01 00 00 00       	mov    $0x1,%edx
  800af6:	b8 05 00 00 00       	mov    $0x5,%eax
  800afb:	e8 b8 fe ff ff       	call   8009b8 <syscall>
  800b00:	c9                   	leave
  800b01:	c3                   	ret

00800b02 <sys_page_unmap>:
  800b02:	55                   	push   %ebp
  800b03:	89 e5                	mov    %esp,%ebp
  800b05:	83 ec 08             	sub    $0x8,%esp
  800b08:	6a 00                	push   $0x0
  800b0a:	6a 00                	push   $0x0
  800b0c:	6a 00                	push   $0x0
  800b0e:	ff 75 0c             	push   0xc(%ebp)
  800b11:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b14:	ba 01 00 00 00       	mov    $0x1,%edx
  800b19:	b8 06 00 00 00       	mov    $0x6,%eax
  800b1e:	e8 95 fe ff ff       	call   8009b8 <syscall>
  800b23:	c9                   	leave
  800b24:	c3                   	ret

00800b25 <sys_env_set_status>:
  800b25:	55                   	push   %ebp
  800b26:	89 e5                	mov    %esp,%ebp
  800b28:	83 ec 08             	sub    $0x8,%esp
  800b2b:	6a 00                	push   $0x0
  800b2d:	6a 00                	push   $0x0
  800b2f:	6a 00                	push   $0x0
  800b31:	ff 75 0c             	push   0xc(%ebp)
  800b34:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b37:	ba 01 00 00 00       	mov    $0x1,%edx
  800b3c:	b8 08 00 00 00       	mov    $0x8,%eax
  800b41:	e8 72 fe ff ff       	call   8009b8 <syscall>
  800b46:	c9                   	leave
  800b47:	c3                   	ret

00800b48 <sys_env_set_pgfault_upcall>:
  800b48:	55                   	push   %ebp
  800b49:	89 e5                	mov    %esp,%ebp
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	6a 00                	push   $0x0
  800b50:	6a 00                	push   $0x0
  800b52:	6a 00                	push   $0x0
  800b54:	ff 75 0c             	push   0xc(%ebp)
  800b57:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b5a:	ba 01 00 00 00       	mov    $0x1,%edx
  800b5f:	b8 09 00 00 00       	mov    $0x9,%eax
  800b64:	e8 4f fe ff ff       	call   8009b8 <syscall>
  800b69:	c9                   	leave
  800b6a:	c3                   	ret

00800b6b <sys_ipc_try_send>:
  800b6b:	55                   	push   %ebp
  800b6c:	89 e5                	mov    %esp,%ebp
  800b6e:	83 ec 08             	sub    $0x8,%esp
  800b71:	6a 00                	push   $0x0
  800b73:	ff 75 14             	push   0x14(%ebp)
  800b76:	ff 75 10             	push   0x10(%ebp)
  800b79:	ff 75 0c             	push   0xc(%ebp)
  800b7c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b7f:	ba 00 00 00 00       	mov    $0x0,%edx
  800b84:	b8 0b 00 00 00       	mov    $0xb,%eax
  800b89:	e8 2a fe ff ff       	call   8009b8 <syscall>
  800b8e:	c9                   	leave
  800b8f:	c3                   	ret

00800b90 <sys_ipc_recv>:
  800b90:	55                   	push   %ebp
  800b91:	89 e5                	mov    %esp,%ebp
  800b93:	83 ec 08             	sub    $0x8,%esp
  800b96:	6a 00                	push   $0x0
  800b98:	6a 00                	push   $0x0
  800b9a:	6a 00                	push   $0x0
  800b9c:	6a 00                	push   $0x0
  800b9e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ba1:	ba 01 00 00 00       	mov    $0x1,%edx
  800ba6:	b8 0c 00 00 00       	mov    $0xc,%eax
  800bab:	e8 08 fe ff ff       	call   8009b8 <syscall>
  800bb0:	c9                   	leave
  800bb1:	c3                   	ret

00800bb2 <sys_env_get_priority>:
  800bb2:	55                   	push   %ebp
  800bb3:	89 e5                	mov    %esp,%ebp
  800bb5:	83 ec 08             	sub    $0x8,%esp
  800bb8:	6a 00                	push   $0x0
  800bba:	6a 00                	push   $0x0
  800bbc:	6a 00                	push   $0x0
  800bbe:	6a 00                	push   $0x0
  800bc0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc3:	ba 00 00 00 00       	mov    $0x0,%edx
  800bc8:	b8 0d 00 00 00       	mov    $0xd,%eax
  800bcd:	e8 e6 fd ff ff       	call   8009b8 <syscall>
  800bd2:	c9                   	leave
  800bd3:	c3                   	ret

00800bd4 <sys_env_set_priority>:
  800bd4:	55                   	push   %ebp
  800bd5:	89 e5                	mov    %esp,%ebp
  800bd7:	83 ec 08             	sub    $0x8,%esp
  800bda:	6a 00                	push   $0x0
  800bdc:	6a 00                	push   $0x0
  800bde:	6a 00                	push   $0x0
  800be0:	ff 75 0c             	push   0xc(%ebp)
  800be3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800be6:	ba 00 00 00 00       	mov    $0x0,%edx
  800beb:	b8 0e 00 00 00       	mov    $0xe,%eax
  800bf0:	e8 c3 fd ff ff       	call   8009b8 <syscall>
  800bf5:	c9                   	leave
  800bf6:	c3                   	ret

00800bf7 <_panic>:
  800bf7:	55                   	push   %ebp
  800bf8:	89 e5                	mov    %esp,%ebp
  800bfa:	56                   	push   %esi
  800bfb:	53                   	push   %ebx
  800bfc:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800bff:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800c05:	e8 63 fe ff ff       	call   800a6d <sys_getenvid>
  800c0a:	83 ec 0c             	sub    $0xc,%esp
  800c0d:	ff 75 0c             	push   0xc(%ebp)
  800c10:	ff 75 08             	push   0x8(%ebp)
  800c13:	56                   	push   %esi
  800c14:	50                   	push   %eax
  800c15:	68 e8 0e 80 00       	push   $0x800ee8
  800c1a:	e8 20 f5 ff ff       	call   80013f <cprintf>
  800c1f:	83 c4 18             	add    $0x18,%esp
  800c22:	53                   	push   %ebx
  800c23:	ff 75 10             	push   0x10(%ebp)
  800c26:	e8 c3 f4 ff ff       	call   8000ee <vcprintf>
  800c2b:	c7 04 24 f7 0f 80 00 	movl   $0x800ff7,(%esp)
  800c32:	e8 08 f5 ff ff       	call   80013f <cprintf>
  800c37:	83 c4 10             	add    $0x10,%esp
  800c3a:	cc                   	int3
  800c3b:	eb fd                	jmp    800c3a <_panic+0x43>
  800c3d:	66 90                	xchg   %ax,%ax
  800c3f:	90                   	nop

00800c40 <__udivdi3>:
  800c40:	f3 0f 1e fb          	endbr32
  800c44:	55                   	push   %ebp
  800c45:	89 e5                	mov    %esp,%ebp
  800c47:	57                   	push   %edi
  800c48:	56                   	push   %esi
  800c49:	53                   	push   %ebx
  800c4a:	83 ec 1c             	sub    $0x1c,%esp
  800c4d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c50:	8b 45 14             	mov    0x14(%ebp),%eax
  800c53:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c56:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c59:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c5c:	85 c0                	test   %eax,%eax
  800c5e:	75 20                	jne    800c80 <__udivdi3+0x40>
  800c60:	39 de                	cmp    %ebx,%esi
  800c62:	73 54                	jae    800cb8 <__udivdi3+0x78>
  800c64:	89 f8                	mov    %edi,%eax
  800c66:	31 ff                	xor    %edi,%edi
  800c68:	89 f2                	mov    %esi,%edx
  800c6a:	f7 f3                	div    %ebx
  800c6c:	89 fa                	mov    %edi,%edx
  800c6e:	83 c4 1c             	add    $0x1c,%esp
  800c71:	5b                   	pop    %ebx
  800c72:	5e                   	pop    %esi
  800c73:	5f                   	pop    %edi
  800c74:	5d                   	pop    %ebp
  800c75:	c3                   	ret
  800c76:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c7d:	00 
  800c7e:	66 90                	xchg   %ax,%ax
  800c80:	39 c6                	cmp    %eax,%esi
  800c82:	73 14                	jae    800c98 <__udivdi3+0x58>
  800c84:	31 ff                	xor    %edi,%edi
  800c86:	31 c0                	xor    %eax,%eax
  800c88:	89 fa                	mov    %edi,%edx
  800c8a:	83 c4 1c             	add    $0x1c,%esp
  800c8d:	5b                   	pop    %ebx
  800c8e:	5e                   	pop    %esi
  800c8f:	5f                   	pop    %edi
  800c90:	5d                   	pop    %ebp
  800c91:	c3                   	ret
  800c92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800c98:	0f bd f8             	bsr    %eax,%edi
  800c9b:	83 f7 1f             	xor    $0x1f,%edi
  800c9e:	75 48                	jne    800ce8 <__udivdi3+0xa8>
  800ca0:	39 f0                	cmp    %esi,%eax
  800ca2:	72 07                	jb     800cab <__udivdi3+0x6b>
  800ca4:	31 c0                	xor    %eax,%eax
  800ca6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800ca9:	72 dd                	jb     800c88 <__udivdi3+0x48>
  800cab:	b8 01 00 00 00       	mov    $0x1,%eax
  800cb0:	eb d6                	jmp    800c88 <__udivdi3+0x48>
  800cb2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cb8:	89 d9                	mov    %ebx,%ecx
  800cba:	85 db                	test   %ebx,%ebx
  800cbc:	75 0b                	jne    800cc9 <__udivdi3+0x89>
  800cbe:	b8 01 00 00 00       	mov    $0x1,%eax
  800cc3:	31 d2                	xor    %edx,%edx
  800cc5:	f7 f3                	div    %ebx
  800cc7:	89 c1                	mov    %eax,%ecx
  800cc9:	31 d2                	xor    %edx,%edx
  800ccb:	89 f0                	mov    %esi,%eax
  800ccd:	f7 f1                	div    %ecx
  800ccf:	89 c6                	mov    %eax,%esi
  800cd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800cd4:	89 f7                	mov    %esi,%edi
  800cd6:	f7 f1                	div    %ecx
  800cd8:	89 fa                	mov    %edi,%edx
  800cda:	83 c4 1c             	add    $0x1c,%esp
  800cdd:	5b                   	pop    %ebx
  800cde:	5e                   	pop    %esi
  800cdf:	5f                   	pop    %edi
  800ce0:	5d                   	pop    %ebp
  800ce1:	c3                   	ret
  800ce2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ce8:	89 f9                	mov    %edi,%ecx
  800cea:	ba 20 00 00 00       	mov    $0x20,%edx
  800cef:	29 fa                	sub    %edi,%edx
  800cf1:	d3 e0                	shl    %cl,%eax
  800cf3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800cf6:	89 d1                	mov    %edx,%ecx
  800cf8:	89 d8                	mov    %ebx,%eax
  800cfa:	d3 e8                	shr    %cl,%eax
  800cfc:	89 c1                	mov    %eax,%ecx
  800cfe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d01:	09 c1                	or     %eax,%ecx
  800d03:	89 f0                	mov    %esi,%eax
  800d05:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d08:	89 f9                	mov    %edi,%ecx
  800d0a:	d3 e3                	shl    %cl,%ebx
  800d0c:	89 d1                	mov    %edx,%ecx
  800d0e:	d3 e8                	shr    %cl,%eax
  800d10:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d13:	89 f9                	mov    %edi,%ecx
  800d15:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d18:	d3 e6                	shl    %cl,%esi
  800d1a:	89 d1                	mov    %edx,%ecx
  800d1c:	d3 eb                	shr    %cl,%ebx
  800d1e:	09 f3                	or     %esi,%ebx
  800d20:	89 c6                	mov    %eax,%esi
  800d22:	89 f2                	mov    %esi,%edx
  800d24:	89 d8                	mov    %ebx,%eax
  800d26:	f7 75 e0             	divl   -0x20(%ebp)
  800d29:	89 d6                	mov    %edx,%esi
  800d2b:	89 c3                	mov    %eax,%ebx
  800d2d:	f7 65 dc             	mull   -0x24(%ebp)
  800d30:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d33:	39 d6                	cmp    %edx,%esi
  800d35:	72 21                	jb     800d58 <__udivdi3+0x118>
  800d37:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d3a:	89 f9                	mov    %edi,%ecx
  800d3c:	d3 e2                	shl    %cl,%edx
  800d3e:	39 c2                	cmp    %eax,%edx
  800d40:	73 07                	jae    800d49 <__udivdi3+0x109>
  800d42:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d45:	39 d6                	cmp    %edx,%esi
  800d47:	74 0f                	je     800d58 <__udivdi3+0x118>
  800d49:	89 d8                	mov    %ebx,%eax
  800d4b:	31 ff                	xor    %edi,%edi
  800d4d:	e9 36 ff ff ff       	jmp    800c88 <__udivdi3+0x48>
  800d52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d58:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d5b:	31 ff                	xor    %edi,%edi
  800d5d:	e9 26 ff ff ff       	jmp    800c88 <__udivdi3+0x48>
  800d62:	66 90                	xchg   %ax,%ax
  800d64:	66 90                	xchg   %ax,%ax
  800d66:	66 90                	xchg   %ax,%ax
  800d68:	66 90                	xchg   %ax,%ax
  800d6a:	66 90                	xchg   %ax,%ax
  800d6c:	66 90                	xchg   %ax,%ax
  800d6e:	66 90                	xchg   %ax,%ax

00800d70 <__umoddi3>:
  800d70:	f3 0f 1e fb          	endbr32
  800d74:	55                   	push   %ebp
  800d75:	89 e5                	mov    %esp,%ebp
  800d77:	57                   	push   %edi
  800d78:	56                   	push   %esi
  800d79:	53                   	push   %ebx
  800d7a:	83 ec 2c             	sub    $0x2c,%esp
  800d7d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800d80:	8b 45 14             	mov    0x14(%ebp),%eax
  800d83:	8b 75 08             	mov    0x8(%ebp),%esi
  800d86:	8b 7d 10             	mov    0x10(%ebp),%edi
  800d89:	89 da                	mov    %ebx,%edx
  800d8b:	85 c0                	test   %eax,%eax
  800d8d:	75 19                	jne    800da8 <__umoddi3+0x38>
  800d8f:	39 fb                	cmp    %edi,%ebx
  800d91:	73 5d                	jae    800df0 <__umoddi3+0x80>
  800d93:	89 f0                	mov    %esi,%eax
  800d95:	f7 f7                	div    %edi
  800d97:	89 d0                	mov    %edx,%eax
  800d99:	31 d2                	xor    %edx,%edx
  800d9b:	83 c4 2c             	add    $0x2c,%esp
  800d9e:	5b                   	pop    %ebx
  800d9f:	5e                   	pop    %esi
  800da0:	5f                   	pop    %edi
  800da1:	5d                   	pop    %ebp
  800da2:	c3                   	ret
  800da3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800da8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800dab:	39 c3                	cmp    %eax,%ebx
  800dad:	73 11                	jae    800dc0 <__umoddi3+0x50>
  800daf:	89 f0                	mov    %esi,%eax
  800db1:	83 c4 2c             	add    $0x2c,%esp
  800db4:	5b                   	pop    %ebx
  800db5:	5e                   	pop    %esi
  800db6:	5f                   	pop    %edi
  800db7:	5d                   	pop    %ebp
  800db8:	c3                   	ret
  800db9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800dc0:	0f bd c8             	bsr    %eax,%ecx
  800dc3:	83 f1 1f             	xor    $0x1f,%ecx
  800dc6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800dc9:	75 45                	jne    800e10 <__umoddi3+0xa0>
  800dcb:	39 d8                	cmp    %ebx,%eax
  800dcd:	0f 82 d5 00 00 00    	jb     800ea8 <__umoddi3+0x138>
  800dd3:	39 fe                	cmp    %edi,%esi
  800dd5:	0f 83 cd 00 00 00    	jae    800ea8 <__umoddi3+0x138>
  800ddb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dde:	83 c4 2c             	add    $0x2c,%esp
  800de1:	5b                   	pop    %ebx
  800de2:	5e                   	pop    %esi
  800de3:	5f                   	pop    %edi
  800de4:	5d                   	pop    %ebp
  800de5:	c3                   	ret
  800de6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ded:	00 
  800dee:	66 90                	xchg   %ax,%ax
  800df0:	89 f9                	mov    %edi,%ecx
  800df2:	85 ff                	test   %edi,%edi
  800df4:	75 0b                	jne    800e01 <__umoddi3+0x91>
  800df6:	b8 01 00 00 00       	mov    $0x1,%eax
  800dfb:	31 d2                	xor    %edx,%edx
  800dfd:	f7 f7                	div    %edi
  800dff:	89 c1                	mov    %eax,%ecx
  800e01:	89 d8                	mov    %ebx,%eax
  800e03:	31 d2                	xor    %edx,%edx
  800e05:	f7 f1                	div    %ecx
  800e07:	89 f0                	mov    %esi,%eax
  800e09:	f7 f1                	div    %ecx
  800e0b:	eb 8a                	jmp    800d97 <__umoddi3+0x27>
  800e0d:	8d 76 00             	lea    0x0(%esi),%esi
  800e10:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e13:	ba 20 00 00 00       	mov    $0x20,%edx
  800e18:	29 ca                	sub    %ecx,%edx
  800e1a:	d3 e0                	shl    %cl,%eax
  800e1c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e1f:	89 d1                	mov    %edx,%ecx
  800e21:	89 f8                	mov    %edi,%eax
  800e23:	d3 e8                	shr    %cl,%eax
  800e25:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e28:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e2c:	89 c2                	mov    %eax,%edx
  800e2e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e31:	d3 e7                	shl    %cl,%edi
  800e33:	09 c2                	or     %eax,%edx
  800e35:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e38:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e3b:	89 f7                	mov    %esi,%edi
  800e3d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e40:	89 da                	mov    %ebx,%edx
  800e42:	89 c1                	mov    %eax,%ecx
  800e44:	d3 ea                	shr    %cl,%edx
  800e46:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e4a:	d3 e3                	shl    %cl,%ebx
  800e4c:	89 c1                	mov    %eax,%ecx
  800e4e:	d3 ef                	shr    %cl,%edi
  800e50:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e54:	89 f8                	mov    %edi,%eax
  800e56:	d3 e6                	shl    %cl,%esi
  800e58:	09 d8                	or     %ebx,%eax
  800e5a:	f7 75 dc             	divl   -0x24(%ebp)
  800e5d:	89 d3                	mov    %edx,%ebx
  800e5f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e62:	89 f7                	mov    %esi,%edi
  800e64:	f7 65 d8             	mull   -0x28(%ebp)
  800e67:	89 c6                	mov    %eax,%esi
  800e69:	89 d1                	mov    %edx,%ecx
  800e6b:	39 d3                	cmp    %edx,%ebx
  800e6d:	72 06                	jb     800e75 <__umoddi3+0x105>
  800e6f:	75 0e                	jne    800e7f <__umoddi3+0x10f>
  800e71:	39 c7                	cmp    %eax,%edi
  800e73:	73 0a                	jae    800e7f <__umoddi3+0x10f>
  800e75:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e78:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e7b:	89 d1                	mov    %edx,%ecx
  800e7d:	89 c6                	mov    %eax,%esi
  800e7f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800e82:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800e85:	29 f0                	sub    %esi,%eax
  800e87:	19 cb                	sbb    %ecx,%ebx
  800e89:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800e8d:	89 da                	mov    %ebx,%edx
  800e8f:	d3 e2                	shl    %cl,%edx
  800e91:	89 f9                	mov    %edi,%ecx
  800e93:	d3 e8                	shr    %cl,%eax
  800e95:	d3 eb                	shr    %cl,%ebx
  800e97:	09 d0                	or     %edx,%eax
  800e99:	89 da                	mov    %ebx,%edx
  800e9b:	83 c4 2c             	add    $0x2c,%esp
  800e9e:	5b                   	pop    %ebx
  800e9f:	5e                   	pop    %esi
  800ea0:	5f                   	pop    %edi
  800ea1:	5d                   	pop    %ebp
  800ea2:	c3                   	ret
  800ea3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ea8:	89 da                	mov    %ebx,%edx
  800eaa:	29 fe                	sub    %edi,%esi
  800eac:	19 c2                	sbb    %eax,%edx
  800eae:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800eb1:	e9 25 ff ff ff       	jmp    800ddb <__umoddi3+0x6b>
