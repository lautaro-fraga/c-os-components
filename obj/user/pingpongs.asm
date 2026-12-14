
obj/user/pingpongs:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 d2 00 00 00       	call   800103 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	57                   	push   %edi
  800037:	56                   	push   %esi
  800038:	53                   	push   %ebx
  800039:	83 ec 2c             	sub    $0x2c,%esp
  80003c:	e8 ce 10 00 00       	call   80110f <sfork>
  800041:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800044:	85 c0                	test   %eax,%eax
  800046:	75 74                	jne    8000bc <umain+0x89>
  800048:	83 ec 04             	sub    $0x4,%esp
  80004b:	6a 00                	push   $0x0
  80004d:	6a 00                	push   $0x0
  80004f:	8d 45 e4             	lea    -0x1c(%ebp),%eax
  800052:	50                   	push   %eax
  800053:	e8 d1 10 00 00       	call   801129 <ipc_recv>
  800058:	8b 1d 08 20 80 00    	mov    0x802008,%ebx
  80005e:	8b 7b 48             	mov    0x48(%ebx),%edi
  800061:	8b 75 e4             	mov    -0x1c(%ebp),%esi
  800064:	a1 04 20 80 00       	mov    0x802004,%eax
  800069:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80006c:	e8 b1 0a 00 00       	call   800b22 <sys_getenvid>
  800071:	83 c4 08             	add    $0x8,%esp
  800074:	57                   	push   %edi
  800075:	53                   	push   %ebx
  800076:	56                   	push   %esi
  800077:	ff 75 d4             	push   -0x2c(%ebp)
  80007a:	50                   	push   %eax
  80007b:	68 30 17 80 00       	push   $0x801730
  800080:	e8 6f 01 00 00       	call   8001f4 <cprintf>
  800085:	a1 04 20 80 00       	mov    0x802004,%eax
  80008a:	83 c4 20             	add    $0x20,%esp
  80008d:	83 f8 0a             	cmp    $0xa,%eax
  800090:	74 22                	je     8000b4 <umain+0x81>
  800092:	83 c0 01             	add    $0x1,%eax
  800095:	a3 04 20 80 00       	mov    %eax,0x802004
  80009a:	6a 00                	push   $0x0
  80009c:	6a 00                	push   $0x0
  80009e:	6a 00                	push   $0x0
  8000a0:	ff 75 e4             	push   -0x1c(%ebp)
  8000a3:	e8 e1 10 00 00       	call   801189 <ipc_send>
  8000a8:	83 c4 10             	add    $0x10,%esp
  8000ab:	83 3d 04 20 80 00 0a 	cmpl   $0xa,0x802004
  8000b2:	75 94                	jne    800048 <umain+0x15>
  8000b4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000b7:	5b                   	pop    %ebx
  8000b8:	5e                   	pop    %esi
  8000b9:	5f                   	pop    %edi
  8000ba:	5d                   	pop    %ebp
  8000bb:	c3                   	ret
  8000bc:	8b 1d 08 20 80 00    	mov    0x802008,%ebx
  8000c2:	e8 5b 0a 00 00       	call   800b22 <sys_getenvid>
  8000c7:	83 ec 04             	sub    $0x4,%esp
  8000ca:	53                   	push   %ebx
  8000cb:	50                   	push   %eax
  8000cc:	68 60 15 80 00       	push   $0x801560
  8000d1:	e8 1e 01 00 00       	call   8001f4 <cprintf>
  8000d6:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8000d9:	e8 44 0a 00 00       	call   800b22 <sys_getenvid>
  8000de:	83 c4 0c             	add    $0xc,%esp
  8000e1:	53                   	push   %ebx
  8000e2:	50                   	push   %eax
  8000e3:	68 7a 15 80 00       	push   $0x80157a
  8000e8:	e8 07 01 00 00       	call   8001f4 <cprintf>
  8000ed:	6a 00                	push   $0x0
  8000ef:	6a 00                	push   $0x0
  8000f1:	6a 00                	push   $0x0
  8000f3:	ff 75 e4             	push   -0x1c(%ebp)
  8000f6:	e8 8e 10 00 00       	call   801189 <ipc_send>
  8000fb:	83 c4 20             	add    $0x20,%esp
  8000fe:	e9 45 ff ff ff       	jmp    800048 <umain+0x15>

00800103 <libmain>:
  800103:	55                   	push   %ebp
  800104:	89 e5                	mov    %esp,%ebp
  800106:	56                   	push   %esi
  800107:	53                   	push   %ebx
  800108:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80010b:	8b 75 0c             	mov    0xc(%ebp),%esi
  80010e:	e8 0f 0a 00 00       	call   800b22 <sys_getenvid>
  800113:	85 c0                	test   %eax,%eax
  800115:	78 12                	js     800129 <libmain+0x26>
  800117:	25 ff 03 00 00       	and    $0x3ff,%eax
  80011c:	c1 e0 07             	shl    $0x7,%eax
  80011f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800124:	a3 08 20 80 00       	mov    %eax,0x802008
  800129:	85 db                	test   %ebx,%ebx
  80012b:	7e 07                	jle    800134 <libmain+0x31>
  80012d:	8b 06                	mov    (%esi),%eax
  80012f:	a3 00 20 80 00       	mov    %eax,0x802000
  800134:	83 ec 08             	sub    $0x8,%esp
  800137:	56                   	push   %esi
  800138:	53                   	push   %ebx
  800139:	e8 f5 fe ff ff       	call   800033 <umain>
  80013e:	e8 0a 00 00 00       	call   80014d <exit>
  800143:	83 c4 10             	add    $0x10,%esp
  800146:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800149:	5b                   	pop    %ebx
  80014a:	5e                   	pop    %esi
  80014b:	5d                   	pop    %ebp
  80014c:	c3                   	ret

0080014d <exit>:
  80014d:	55                   	push   %ebp
  80014e:	89 e5                	mov    %esp,%ebp
  800150:	83 ec 14             	sub    $0x14,%esp
  800153:	6a 00                	push   $0x0
  800155:	e8 a6 09 00 00       	call   800b00 <sys_env_destroy>
  80015a:	83 c4 10             	add    $0x10,%esp
  80015d:	c9                   	leave
  80015e:	c3                   	ret

0080015f <putch>:
  80015f:	55                   	push   %ebp
  800160:	89 e5                	mov    %esp,%ebp
  800162:	53                   	push   %ebx
  800163:	83 ec 04             	sub    $0x4,%esp
  800166:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800169:	8b 13                	mov    (%ebx),%edx
  80016b:	8d 42 01             	lea    0x1(%edx),%eax
  80016e:	89 03                	mov    %eax,(%ebx)
  800170:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800173:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800177:	3d ff 00 00 00       	cmp    $0xff,%eax
  80017c:	74 09                	je     800187 <putch+0x28>
  80017e:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800182:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800185:	c9                   	leave
  800186:	c3                   	ret
  800187:	83 ec 08             	sub    $0x8,%esp
  80018a:	68 ff 00 00 00       	push   $0xff
  80018f:	8d 43 08             	lea    0x8(%ebx),%eax
  800192:	50                   	push   %eax
  800193:	e8 1e 09 00 00       	call   800ab6 <sys_cputs>
  800198:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80019e:	83 c4 10             	add    $0x10,%esp
  8001a1:	eb db                	jmp    80017e <putch+0x1f>

008001a3 <vcprintf>:
  8001a3:	55                   	push   %ebp
  8001a4:	89 e5                	mov    %esp,%ebp
  8001a6:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8001ac:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8001b3:	00 00 00 
  8001b6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8001bd:	00 00 00 
  8001c0:	ff 75 0c             	push   0xc(%ebp)
  8001c3:	ff 75 08             	push   0x8(%ebp)
  8001c6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8001cc:	50                   	push   %eax
  8001cd:	68 5f 01 80 00       	push   $0x80015f
  8001d2:	e8 74 01 00 00       	call   80034b <vprintfmt>
  8001d7:	83 c4 08             	add    $0x8,%esp
  8001da:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8001e0:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8001e6:	50                   	push   %eax
  8001e7:	e8 ca 08 00 00       	call   800ab6 <sys_cputs>
  8001ec:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8001f2:	c9                   	leave
  8001f3:	c3                   	ret

008001f4 <cprintf>:
  8001f4:	55                   	push   %ebp
  8001f5:	89 e5                	mov    %esp,%ebp
  8001f7:	83 ec 10             	sub    $0x10,%esp
  8001fa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8001fd:	50                   	push   %eax
  8001fe:	ff 75 08             	push   0x8(%ebp)
  800201:	e8 9d ff ff ff       	call   8001a3 <vcprintf>
  800206:	c9                   	leave
  800207:	c3                   	ret

00800208 <printnum>:
  800208:	55                   	push   %ebp
  800209:	89 e5                	mov    %esp,%ebp
  80020b:	57                   	push   %edi
  80020c:	56                   	push   %esi
  80020d:	53                   	push   %ebx
  80020e:	83 ec 1c             	sub    $0x1c,%esp
  800211:	89 c7                	mov    %eax,%edi
  800213:	89 d6                	mov    %edx,%esi
  800215:	8b 45 08             	mov    0x8(%ebp),%eax
  800218:	8b 55 0c             	mov    0xc(%ebp),%edx
  80021b:	89 d1                	mov    %edx,%ecx
  80021d:	89 c2                	mov    %eax,%edx
  80021f:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800222:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800225:	8b 45 10             	mov    0x10(%ebp),%eax
  800228:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80022b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80022e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800235:	39 c2                	cmp    %eax,%edx
  800237:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  80023a:	72 3e                	jb     80027a <printnum+0x72>
  80023c:	83 ec 0c             	sub    $0xc,%esp
  80023f:	ff 75 18             	push   0x18(%ebp)
  800242:	83 eb 01             	sub    $0x1,%ebx
  800245:	53                   	push   %ebx
  800246:	50                   	push   %eax
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	ff 75 e4             	push   -0x1c(%ebp)
  80024d:	ff 75 e0             	push   -0x20(%ebp)
  800250:	ff 75 dc             	push   -0x24(%ebp)
  800253:	ff 75 d8             	push   -0x28(%ebp)
  800256:	e8 85 10 00 00       	call   8012e0 <__udivdi3>
  80025b:	83 c4 18             	add    $0x18,%esp
  80025e:	52                   	push   %edx
  80025f:	50                   	push   %eax
  800260:	89 f2                	mov    %esi,%edx
  800262:	89 f8                	mov    %edi,%eax
  800264:	e8 9f ff ff ff       	call   800208 <printnum>
  800269:	83 c4 20             	add    $0x20,%esp
  80026c:	eb 13                	jmp    800281 <printnum+0x79>
  80026e:	83 ec 08             	sub    $0x8,%esp
  800271:	56                   	push   %esi
  800272:	ff 75 18             	push   0x18(%ebp)
  800275:	ff d7                	call   *%edi
  800277:	83 c4 10             	add    $0x10,%esp
  80027a:	83 eb 01             	sub    $0x1,%ebx
  80027d:	85 db                	test   %ebx,%ebx
  80027f:	7f ed                	jg     80026e <printnum+0x66>
  800281:	83 ec 08             	sub    $0x8,%esp
  800284:	56                   	push   %esi
  800285:	83 ec 04             	sub    $0x4,%esp
  800288:	ff 75 e4             	push   -0x1c(%ebp)
  80028b:	ff 75 e0             	push   -0x20(%ebp)
  80028e:	ff 75 dc             	push   -0x24(%ebp)
  800291:	ff 75 d8             	push   -0x28(%ebp)
  800294:	e8 77 11 00 00       	call   801410 <__umoddi3>
  800299:	83 c4 14             	add    $0x14,%esp
  80029c:	0f be 80 9a 15 80 00 	movsbl 0x80159a(%eax),%eax
  8002a3:	50                   	push   %eax
  8002a4:	ff d7                	call   *%edi
  8002a6:	83 c4 10             	add    $0x10,%esp
  8002a9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ac:	5b                   	pop    %ebx
  8002ad:	5e                   	pop    %esi
  8002ae:	5f                   	pop    %edi
  8002af:	5d                   	pop    %ebp
  8002b0:	c3                   	ret

008002b1 <getuint>:
  8002b1:	83 fa 01             	cmp    $0x1,%edx
  8002b4:	7f 13                	jg     8002c9 <getuint+0x18>
  8002b6:	85 d2                	test   %edx,%edx
  8002b8:	74 1c                	je     8002d6 <getuint+0x25>
  8002ba:	8b 10                	mov    (%eax),%edx
  8002bc:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002bf:	89 08                	mov    %ecx,(%eax)
  8002c1:	8b 02                	mov    (%edx),%eax
  8002c3:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c8:	c3                   	ret
  8002c9:	8b 10                	mov    (%eax),%edx
  8002cb:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002ce:	89 08                	mov    %ecx,(%eax)
  8002d0:	8b 02                	mov    (%edx),%eax
  8002d2:	8b 52 04             	mov    0x4(%edx),%edx
  8002d5:	c3                   	ret
  8002d6:	8b 10                	mov    (%eax),%edx
  8002d8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002db:	89 08                	mov    %ecx,(%eax)
  8002dd:	8b 02                	mov    (%edx),%eax
  8002df:	ba 00 00 00 00       	mov    $0x0,%edx
  8002e4:	c3                   	ret

008002e5 <getint>:
  8002e5:	83 fa 01             	cmp    $0x1,%edx
  8002e8:	7f 0f                	jg     8002f9 <getint+0x14>
  8002ea:	85 d2                	test   %edx,%edx
  8002ec:	74 18                	je     800306 <getint+0x21>
  8002ee:	8b 10                	mov    (%eax),%edx
  8002f0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8002f3:	89 08                	mov    %ecx,(%eax)
  8002f5:	8b 02                	mov    (%edx),%eax
  8002f7:	99                   	cltd
  8002f8:	c3                   	ret
  8002f9:	8b 10                	mov    (%eax),%edx
  8002fb:	8d 4a 08             	lea    0x8(%edx),%ecx
  8002fe:	89 08                	mov    %ecx,(%eax)
  800300:	8b 02                	mov    (%edx),%eax
  800302:	8b 52 04             	mov    0x4(%edx),%edx
  800305:	c3                   	ret
  800306:	8b 10                	mov    (%eax),%edx
  800308:	8d 4a 04             	lea    0x4(%edx),%ecx
  80030b:	89 08                	mov    %ecx,(%eax)
  80030d:	8b 02                	mov    (%edx),%eax
  80030f:	99                   	cltd
  800310:	c3                   	ret

00800311 <sprintputch>:
  800311:	55                   	push   %ebp
  800312:	89 e5                	mov    %esp,%ebp
  800314:	8b 45 0c             	mov    0xc(%ebp),%eax
  800317:	83 40 08 01          	addl   $0x1,0x8(%eax)
  80031b:	8b 10                	mov    (%eax),%edx
  80031d:	3b 50 04             	cmp    0x4(%eax),%edx
  800320:	73 0a                	jae    80032c <sprintputch+0x1b>
  800322:	8d 4a 01             	lea    0x1(%edx),%ecx
  800325:	89 08                	mov    %ecx,(%eax)
  800327:	8b 45 08             	mov    0x8(%ebp),%eax
  80032a:	88 02                	mov    %al,(%edx)
  80032c:	5d                   	pop    %ebp
  80032d:	c3                   	ret

0080032e <printfmt>:
  80032e:	55                   	push   %ebp
  80032f:	89 e5                	mov    %esp,%ebp
  800331:	83 ec 08             	sub    $0x8,%esp
  800334:	8d 45 14             	lea    0x14(%ebp),%eax
  800337:	50                   	push   %eax
  800338:	ff 75 10             	push   0x10(%ebp)
  80033b:	ff 75 0c             	push   0xc(%ebp)
  80033e:	ff 75 08             	push   0x8(%ebp)
  800341:	e8 05 00 00 00       	call   80034b <vprintfmt>
  800346:	83 c4 10             	add    $0x10,%esp
  800349:	c9                   	leave
  80034a:	c3                   	ret

0080034b <vprintfmt>:
  80034b:	55                   	push   %ebp
  80034c:	89 e5                	mov    %esp,%ebp
  80034e:	57                   	push   %edi
  80034f:	56                   	push   %esi
  800350:	53                   	push   %ebx
  800351:	83 ec 2c             	sub    $0x2c,%esp
  800354:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800357:	8b 75 0c             	mov    0xc(%ebp),%esi
  80035a:	8b 7d 10             	mov    0x10(%ebp),%edi
  80035d:	eb 0a                	jmp    800369 <vprintfmt+0x1e>
  80035f:	83 ec 08             	sub    $0x8,%esp
  800362:	56                   	push   %esi
  800363:	50                   	push   %eax
  800364:	ff d3                	call   *%ebx
  800366:	83 c4 10             	add    $0x10,%esp
  800369:	83 c7 01             	add    $0x1,%edi
  80036c:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800370:	83 f8 25             	cmp    $0x25,%eax
  800373:	74 0c                	je     800381 <vprintfmt+0x36>
  800375:	85 c0                	test   %eax,%eax
  800377:	75 e6                	jne    80035f <vprintfmt+0x14>
  800379:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80037c:	5b                   	pop    %ebx
  80037d:	5e                   	pop    %esi
  80037e:	5f                   	pop    %edi
  80037f:	5d                   	pop    %ebp
  800380:	c3                   	ret
  800381:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800385:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80038c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800393:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80039a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80039f:	8d 47 01             	lea    0x1(%edi),%eax
  8003a2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8003a5:	0f b6 17             	movzbl (%edi),%edx
  8003a8:	8d 42 dd             	lea    -0x23(%edx),%eax
  8003ab:	3c 55                	cmp    $0x55,%al
  8003ad:	0f 87 c3 02 00 00    	ja     800676 <vprintfmt+0x32b>
  8003b3:	0f b6 c0             	movzbl %al,%eax
  8003b6:	ff 24 85 e0 18 80 00 	jmp    *0x8018e0(,%eax,4)
  8003bd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003c0:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8003c4:	eb d9                	jmp    80039f <vprintfmt+0x54>
  8003c6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003c9:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8003cd:	eb d0                	jmp    80039f <vprintfmt+0x54>
  8003cf:	0f b6 d2             	movzbl %dl,%edx
  8003d2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8003d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8003da:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8003dd:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8003e0:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8003e4:	0f be 17             	movsbl (%edi),%edx
  8003e7:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8003ea:	83 f9 09             	cmp    $0x9,%ecx
  8003ed:	77 52                	ja     800441 <vprintfmt+0xf6>
  8003ef:	83 c7 01             	add    $0x1,%edi
  8003f2:	eb e9                	jmp    8003dd <vprintfmt+0x92>
  8003f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8003f7:	8d 50 04             	lea    0x4(%eax),%edx
  8003fa:	89 55 14             	mov    %edx,0x14(%ebp)
  8003fd:	8b 00                	mov    (%eax),%eax
  8003ff:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800402:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800405:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800409:	79 94                	jns    80039f <vprintfmt+0x54>
  80040b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80040e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800411:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800418:	eb 85                	jmp    80039f <vprintfmt+0x54>
  80041a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80041d:	85 d2                	test   %edx,%edx
  80041f:	b8 00 00 00 00       	mov    $0x0,%eax
  800424:	0f 49 c2             	cmovns %edx,%eax
  800427:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80042a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80042d:	e9 6d ff ff ff       	jmp    80039f <vprintfmt+0x54>
  800432:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800435:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80043c:	e9 5e ff ff ff       	jmp    80039f <vprintfmt+0x54>
  800441:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800444:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800447:	eb bc                	jmp    800405 <vprintfmt+0xba>
  800449:	83 c1 01             	add    $0x1,%ecx
  80044c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80044f:	e9 4b ff ff ff       	jmp    80039f <vprintfmt+0x54>
  800454:	8b 45 14             	mov    0x14(%ebp),%eax
  800457:	8d 50 04             	lea    0x4(%eax),%edx
  80045a:	89 55 14             	mov    %edx,0x14(%ebp)
  80045d:	83 ec 08             	sub    $0x8,%esp
  800460:	56                   	push   %esi
  800461:	ff 30                	push   (%eax)
  800463:	ff d3                	call   *%ebx
  800465:	83 c4 10             	add    $0x10,%esp
  800468:	e9 a0 01 00 00       	jmp    80060d <vprintfmt+0x2c2>
  80046d:	8b 45 14             	mov    0x14(%ebp),%eax
  800470:	8d 50 04             	lea    0x4(%eax),%edx
  800473:	89 55 14             	mov    %edx,0x14(%ebp)
  800476:	8b 10                	mov    (%eax),%edx
  800478:	89 d0                	mov    %edx,%eax
  80047a:	f7 d8                	neg    %eax
  80047c:	0f 48 c2             	cmovs  %edx,%eax
  80047f:	83 f8 08             	cmp    $0x8,%eax
  800482:	7f 20                	jg     8004a4 <vprintfmt+0x159>
  800484:	8b 14 85 40 1a 80 00 	mov    0x801a40(,%eax,4),%edx
  80048b:	85 d2                	test   %edx,%edx
  80048d:	74 15                	je     8004a4 <vprintfmt+0x159>
  80048f:	52                   	push   %edx
  800490:	68 bb 15 80 00       	push   $0x8015bb
  800495:	56                   	push   %esi
  800496:	53                   	push   %ebx
  800497:	e8 92 fe ff ff       	call   80032e <printfmt>
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	e9 69 01 00 00       	jmp    80060d <vprintfmt+0x2c2>
  8004a4:	50                   	push   %eax
  8004a5:	68 b2 15 80 00       	push   $0x8015b2
  8004aa:	56                   	push   %esi
  8004ab:	53                   	push   %ebx
  8004ac:	e8 7d fe ff ff       	call   80032e <printfmt>
  8004b1:	83 c4 10             	add    $0x10,%esp
  8004b4:	e9 54 01 00 00       	jmp    80060d <vprintfmt+0x2c2>
  8004b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8004bc:	8d 50 04             	lea    0x4(%eax),%edx
  8004bf:	89 55 14             	mov    %edx,0x14(%ebp)
  8004c2:	8b 08                	mov    (%eax),%ecx
  8004c4:	85 c9                	test   %ecx,%ecx
  8004c6:	b8 ab 15 80 00       	mov    $0x8015ab,%eax
  8004cb:	0f 45 c1             	cmovne %ecx,%eax
  8004ce:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8004d1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8004d5:	7e 06                	jle    8004dd <vprintfmt+0x192>
  8004d7:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8004db:	75 0b                	jne    8004e8 <vprintfmt+0x19d>
  8004dd:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8004e0:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8004e3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8004e6:	eb 5c                	jmp    800544 <vprintfmt+0x1f9>
  8004e8:	83 ec 08             	sub    $0x8,%esp
  8004eb:	ff 75 d0             	push   -0x30(%ebp)
  8004ee:	ff 75 cc             	push   -0x34(%ebp)
  8004f1:	e8 20 02 00 00       	call   800716 <strnlen>
  8004f6:	89 c2                	mov    %eax,%edx
  8004f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004fb:	29 d0                	sub    %edx,%eax
  8004fd:	83 c4 10             	add    $0x10,%esp
  800500:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800504:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800507:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80050a:	89 c3                	mov    %eax,%ebx
  80050c:	eb 0e                	jmp    80051c <vprintfmt+0x1d1>
  80050e:	83 ec 08             	sub    $0x8,%esp
  800511:	56                   	push   %esi
  800512:	57                   	push   %edi
  800513:	ff 55 08             	call   *0x8(%ebp)
  800516:	83 eb 01             	sub    $0x1,%ebx
  800519:	83 c4 10             	add    $0x10,%esp
  80051c:	85 db                	test   %ebx,%ebx
  80051e:	7f ee                	jg     80050e <vprintfmt+0x1c3>
  800520:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800523:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800526:	85 c0                	test   %eax,%eax
  800528:	ba 00 00 00 00       	mov    $0x0,%edx
  80052d:	0f 49 d0             	cmovns %eax,%edx
  800530:	29 d0                	sub    %edx,%eax
  800532:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800535:	eb a6                	jmp    8004dd <vprintfmt+0x192>
  800537:	83 ec 08             	sub    $0x8,%esp
  80053a:	56                   	push   %esi
  80053b:	52                   	push   %edx
  80053c:	ff 55 08             	call   *0x8(%ebp)
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 d9                	mov    %ebx,%ecx
  800544:	8d 59 01             	lea    0x1(%ecx),%ebx
  800547:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80054b:	0f be d0             	movsbl %al,%edx
  80054e:	85 d2                	test   %edx,%edx
  800550:	74 28                	je     80057a <vprintfmt+0x22f>
  800552:	85 ff                	test   %edi,%edi
  800554:	78 05                	js     80055b <vprintfmt+0x210>
  800556:	83 ef 01             	sub    $0x1,%edi
  800559:	78 2e                	js     800589 <vprintfmt+0x23e>
  80055b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80055f:	74 d6                	je     800537 <vprintfmt+0x1ec>
  800561:	0f be c0             	movsbl %al,%eax
  800564:	83 e8 20             	sub    $0x20,%eax
  800567:	83 f8 5e             	cmp    $0x5e,%eax
  80056a:	76 cb                	jbe    800537 <vprintfmt+0x1ec>
  80056c:	83 ec 08             	sub    $0x8,%esp
  80056f:	56                   	push   %esi
  800570:	6a 3f                	push   $0x3f
  800572:	ff 55 08             	call   *0x8(%ebp)
  800575:	83 c4 10             	add    $0x10,%esp
  800578:	eb c8                	jmp    800542 <vprintfmt+0x1f7>
  80057a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80057d:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800580:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800583:	01 c7                	add    %eax,%edi
  800585:	29 cf                	sub    %ecx,%edi
  800587:	eb 13                	jmp    80059c <vprintfmt+0x251>
  800589:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80058c:	eb ef                	jmp    80057d <vprintfmt+0x232>
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	56                   	push   %esi
  800592:	6a 20                	push   $0x20
  800594:	ff d3                	call   *%ebx
  800596:	83 ef 01             	sub    $0x1,%edi
  800599:	83 c4 10             	add    $0x10,%esp
  80059c:	85 ff                	test   %edi,%edi
  80059e:	7f ee                	jg     80058e <vprintfmt+0x243>
  8005a0:	eb 6b                	jmp    80060d <vprintfmt+0x2c2>
  8005a2:	89 ca                	mov    %ecx,%edx
  8005a4:	8d 45 14             	lea    0x14(%ebp),%eax
  8005a7:	e8 39 fd ff ff       	call   8002e5 <getint>
  8005ac:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8005af:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8005b2:	85 d2                	test   %edx,%edx
  8005b4:	78 0b                	js     8005c1 <vprintfmt+0x276>
  8005b6:	89 d1                	mov    %edx,%ecx
  8005b8:	89 c2                	mov    %eax,%edx
  8005ba:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005bf:	eb 32                	jmp    8005f3 <vprintfmt+0x2a8>
  8005c1:	83 ec 08             	sub    $0x8,%esp
  8005c4:	56                   	push   %esi
  8005c5:	6a 2d                	push   $0x2d
  8005c7:	ff d3                	call   *%ebx
  8005c9:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005cc:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8005cf:	f7 da                	neg    %edx
  8005d1:	83 d1 00             	adc    $0x0,%ecx
  8005d4:	f7 d9                	neg    %ecx
  8005d6:	83 c4 10             	add    $0x10,%esp
  8005d9:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005de:	eb 13                	jmp    8005f3 <vprintfmt+0x2a8>
  8005e0:	89 ca                	mov    %ecx,%edx
  8005e2:	8d 45 14             	lea    0x14(%ebp),%eax
  8005e5:	e8 c7 fc ff ff       	call   8002b1 <getuint>
  8005ea:	89 d1                	mov    %edx,%ecx
  8005ec:	89 c2                	mov    %eax,%edx
  8005ee:	bf 0a 00 00 00       	mov    $0xa,%edi
  8005f3:	83 ec 0c             	sub    $0xc,%esp
  8005f6:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8005fa:	50                   	push   %eax
  8005fb:	ff 75 e0             	push   -0x20(%ebp)
  8005fe:	57                   	push   %edi
  8005ff:	51                   	push   %ecx
  800600:	52                   	push   %edx
  800601:	89 f2                	mov    %esi,%edx
  800603:	89 d8                	mov    %ebx,%eax
  800605:	e8 fe fb ff ff       	call   800208 <printnum>
  80060a:	83 c4 20             	add    $0x20,%esp
  80060d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800610:	e9 54 fd ff ff       	jmp    800369 <vprintfmt+0x1e>
  800615:	89 ca                	mov    %ecx,%edx
  800617:	8d 45 14             	lea    0x14(%ebp),%eax
  80061a:	e8 92 fc ff ff       	call   8002b1 <getuint>
  80061f:	89 d1                	mov    %edx,%ecx
  800621:	89 c2                	mov    %eax,%edx
  800623:	bf 08 00 00 00       	mov    $0x8,%edi
  800628:	eb c9                	jmp    8005f3 <vprintfmt+0x2a8>
  80062a:	83 ec 08             	sub    $0x8,%esp
  80062d:	56                   	push   %esi
  80062e:	6a 30                	push   $0x30
  800630:	ff d3                	call   *%ebx
  800632:	83 c4 08             	add    $0x8,%esp
  800635:	56                   	push   %esi
  800636:	6a 78                	push   $0x78
  800638:	ff d3                	call   *%ebx
  80063a:	8b 45 14             	mov    0x14(%ebp),%eax
  80063d:	8d 50 04             	lea    0x4(%eax),%edx
  800640:	89 55 14             	mov    %edx,0x14(%ebp)
  800643:	8b 10                	mov    (%eax),%edx
  800645:	b9 00 00 00 00       	mov    $0x0,%ecx
  80064a:	83 c4 10             	add    $0x10,%esp
  80064d:	bf 10 00 00 00       	mov    $0x10,%edi
  800652:	eb 9f                	jmp    8005f3 <vprintfmt+0x2a8>
  800654:	89 ca                	mov    %ecx,%edx
  800656:	8d 45 14             	lea    0x14(%ebp),%eax
  800659:	e8 53 fc ff ff       	call   8002b1 <getuint>
  80065e:	89 d1                	mov    %edx,%ecx
  800660:	89 c2                	mov    %eax,%edx
  800662:	bf 10 00 00 00       	mov    $0x10,%edi
  800667:	eb 8a                	jmp    8005f3 <vprintfmt+0x2a8>
  800669:	83 ec 08             	sub    $0x8,%esp
  80066c:	56                   	push   %esi
  80066d:	6a 25                	push   $0x25
  80066f:	ff d3                	call   *%ebx
  800671:	83 c4 10             	add    $0x10,%esp
  800674:	eb 97                	jmp    80060d <vprintfmt+0x2c2>
  800676:	83 ec 08             	sub    $0x8,%esp
  800679:	56                   	push   %esi
  80067a:	6a 25                	push   $0x25
  80067c:	ff d3                	call   *%ebx
  80067e:	83 c4 10             	add    $0x10,%esp
  800681:	89 f8                	mov    %edi,%eax
  800683:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800687:	74 05                	je     80068e <vprintfmt+0x343>
  800689:	83 e8 01             	sub    $0x1,%eax
  80068c:	eb f5                	jmp    800683 <vprintfmt+0x338>
  80068e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800691:	e9 77 ff ff ff       	jmp    80060d <vprintfmt+0x2c2>

00800696 <vsnprintf>:
  800696:	55                   	push   %ebp
  800697:	89 e5                	mov    %esp,%ebp
  800699:	83 ec 18             	sub    $0x18,%esp
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006a2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8006a5:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8006a9:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8006ac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8006b3:	85 c0                	test   %eax,%eax
  8006b5:	74 26                	je     8006dd <vsnprintf+0x47>
  8006b7:	85 d2                	test   %edx,%edx
  8006b9:	7e 22                	jle    8006dd <vsnprintf+0x47>
  8006bb:	ff 75 14             	push   0x14(%ebp)
  8006be:	ff 75 10             	push   0x10(%ebp)
  8006c1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8006c4:	50                   	push   %eax
  8006c5:	68 11 03 80 00       	push   $0x800311
  8006ca:	e8 7c fc ff ff       	call   80034b <vprintfmt>
  8006cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006d2:	c6 00 00             	movb   $0x0,(%eax)
  8006d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006d8:	83 c4 10             	add    $0x10,%esp
  8006db:	c9                   	leave
  8006dc:	c3                   	ret
  8006dd:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8006e2:	eb f7                	jmp    8006db <vsnprintf+0x45>

008006e4 <snprintf>:
  8006e4:	55                   	push   %ebp
  8006e5:	89 e5                	mov    %esp,%ebp
  8006e7:	83 ec 08             	sub    $0x8,%esp
  8006ea:	8d 45 14             	lea    0x14(%ebp),%eax
  8006ed:	50                   	push   %eax
  8006ee:	ff 75 10             	push   0x10(%ebp)
  8006f1:	ff 75 0c             	push   0xc(%ebp)
  8006f4:	ff 75 08             	push   0x8(%ebp)
  8006f7:	e8 9a ff ff ff       	call   800696 <vsnprintf>
  8006fc:	c9                   	leave
  8006fd:	c3                   	ret

008006fe <strlen>:
  8006fe:	55                   	push   %ebp
  8006ff:	89 e5                	mov    %esp,%ebp
  800701:	8b 55 08             	mov    0x8(%ebp),%edx
  800704:	b8 00 00 00 00       	mov    $0x0,%eax
  800709:	eb 03                	jmp    80070e <strlen+0x10>
  80070b:	83 c0 01             	add    $0x1,%eax
  80070e:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800712:	75 f7                	jne    80070b <strlen+0xd>
  800714:	5d                   	pop    %ebp
  800715:	c3                   	ret

00800716 <strnlen>:
  800716:	55                   	push   %ebp
  800717:	89 e5                	mov    %esp,%ebp
  800719:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80071c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80071f:	b8 00 00 00 00       	mov    $0x0,%eax
  800724:	eb 03                	jmp    800729 <strnlen+0x13>
  800726:	83 c0 01             	add    $0x1,%eax
  800729:	39 d0                	cmp    %edx,%eax
  80072b:	74 08                	je     800735 <strnlen+0x1f>
  80072d:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800731:	75 f3                	jne    800726 <strnlen+0x10>
  800733:	89 c2                	mov    %eax,%edx
  800735:	89 d0                	mov    %edx,%eax
  800737:	5d                   	pop    %ebp
  800738:	c3                   	ret

00800739 <strcpy>:
  800739:	55                   	push   %ebp
  80073a:	89 e5                	mov    %esp,%ebp
  80073c:	53                   	push   %ebx
  80073d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800740:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800743:	b8 00 00 00 00       	mov    $0x0,%eax
  800748:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80074c:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80074f:	83 c0 01             	add    $0x1,%eax
  800752:	84 d2                	test   %dl,%dl
  800754:	75 f2                	jne    800748 <strcpy+0xf>
  800756:	89 c8                	mov    %ecx,%eax
  800758:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80075b:	c9                   	leave
  80075c:	c3                   	ret

0080075d <strcat>:
  80075d:	55                   	push   %ebp
  80075e:	89 e5                	mov    %esp,%ebp
  800760:	53                   	push   %ebx
  800761:	83 ec 10             	sub    $0x10,%esp
  800764:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800767:	53                   	push   %ebx
  800768:	e8 91 ff ff ff       	call   8006fe <strlen>
  80076d:	83 c4 08             	add    $0x8,%esp
  800770:	ff 75 0c             	push   0xc(%ebp)
  800773:	01 d8                	add    %ebx,%eax
  800775:	50                   	push   %eax
  800776:	e8 be ff ff ff       	call   800739 <strcpy>
  80077b:	89 d8                	mov    %ebx,%eax
  80077d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800780:	c9                   	leave
  800781:	c3                   	ret

00800782 <strncpy>:
  800782:	55                   	push   %ebp
  800783:	89 e5                	mov    %esp,%ebp
  800785:	56                   	push   %esi
  800786:	53                   	push   %ebx
  800787:	8b 75 08             	mov    0x8(%ebp),%esi
  80078a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80078d:	89 f3                	mov    %esi,%ebx
  80078f:	03 5d 10             	add    0x10(%ebp),%ebx
  800792:	89 f0                	mov    %esi,%eax
  800794:	eb 0f                	jmp    8007a5 <strncpy+0x23>
  800796:	83 c0 01             	add    $0x1,%eax
  800799:	0f b6 0a             	movzbl (%edx),%ecx
  80079c:	88 48 ff             	mov    %cl,-0x1(%eax)
  80079f:	80 f9 01             	cmp    $0x1,%cl
  8007a2:	83 da ff             	sbb    $0xffffffff,%edx
  8007a5:	39 d8                	cmp    %ebx,%eax
  8007a7:	75 ed                	jne    800796 <strncpy+0x14>
  8007a9:	89 f0                	mov    %esi,%eax
  8007ab:	5b                   	pop    %ebx
  8007ac:	5e                   	pop    %esi
  8007ad:	5d                   	pop    %ebp
  8007ae:	c3                   	ret

008007af <strlcpy>:
  8007af:	55                   	push   %ebp
  8007b0:	89 e5                	mov    %esp,%ebp
  8007b2:	56                   	push   %esi
  8007b3:	53                   	push   %ebx
  8007b4:	8b 75 08             	mov    0x8(%ebp),%esi
  8007b7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007ba:	8b 55 10             	mov    0x10(%ebp),%edx
  8007bd:	89 f0                	mov    %esi,%eax
  8007bf:	85 d2                	test   %edx,%edx
  8007c1:	74 21                	je     8007e4 <strlcpy+0x35>
  8007c3:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8007c7:	89 f2                	mov    %esi,%edx
  8007c9:	eb 09                	jmp    8007d4 <strlcpy+0x25>
  8007cb:	83 c1 01             	add    $0x1,%ecx
  8007ce:	83 c2 01             	add    $0x1,%edx
  8007d1:	88 5a ff             	mov    %bl,-0x1(%edx)
  8007d4:	39 c2                	cmp    %eax,%edx
  8007d6:	74 09                	je     8007e1 <strlcpy+0x32>
  8007d8:	0f b6 19             	movzbl (%ecx),%ebx
  8007db:	84 db                	test   %bl,%bl
  8007dd:	75 ec                	jne    8007cb <strlcpy+0x1c>
  8007df:	89 d0                	mov    %edx,%eax
  8007e1:	c6 00 00             	movb   $0x0,(%eax)
  8007e4:	29 f0                	sub    %esi,%eax
  8007e6:	5b                   	pop    %ebx
  8007e7:	5e                   	pop    %esi
  8007e8:	5d                   	pop    %ebp
  8007e9:	c3                   	ret

008007ea <strcmp>:
  8007ea:	55                   	push   %ebp
  8007eb:	89 e5                	mov    %esp,%ebp
  8007ed:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8007f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007f3:	eb 06                	jmp    8007fb <strcmp+0x11>
  8007f5:	83 c1 01             	add    $0x1,%ecx
  8007f8:	83 c2 01             	add    $0x1,%edx
  8007fb:	0f b6 01             	movzbl (%ecx),%eax
  8007fe:	84 c0                	test   %al,%al
  800800:	74 04                	je     800806 <strcmp+0x1c>
  800802:	3a 02                	cmp    (%edx),%al
  800804:	74 ef                	je     8007f5 <strcmp+0xb>
  800806:	0f b6 c0             	movzbl %al,%eax
  800809:	0f b6 12             	movzbl (%edx),%edx
  80080c:	29 d0                	sub    %edx,%eax
  80080e:	5d                   	pop    %ebp
  80080f:	c3                   	ret

00800810 <strncmp>:
  800810:	55                   	push   %ebp
  800811:	89 e5                	mov    %esp,%ebp
  800813:	53                   	push   %ebx
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80081a:	8b 55 10             	mov    0x10(%ebp),%edx
  80081d:	eb 09                	jmp    800828 <strncmp+0x18>
  80081f:	83 ea 01             	sub    $0x1,%edx
  800822:	83 c0 01             	add    $0x1,%eax
  800825:	83 c1 01             	add    $0x1,%ecx
  800828:	85 d2                	test   %edx,%edx
  80082a:	74 18                	je     800844 <strncmp+0x34>
  80082c:	0f b6 18             	movzbl (%eax),%ebx
  80082f:	84 db                	test   %bl,%bl
  800831:	74 04                	je     800837 <strncmp+0x27>
  800833:	3a 19                	cmp    (%ecx),%bl
  800835:	74 e8                	je     80081f <strncmp+0xf>
  800837:	0f b6 00             	movzbl (%eax),%eax
  80083a:	0f b6 11             	movzbl (%ecx),%edx
  80083d:	29 d0                	sub    %edx,%eax
  80083f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800842:	c9                   	leave
  800843:	c3                   	ret
  800844:	b8 00 00 00 00       	mov    $0x0,%eax
  800849:	eb f4                	jmp    80083f <strncmp+0x2f>

0080084b <strchr>:
  80084b:	55                   	push   %ebp
  80084c:	89 e5                	mov    %esp,%ebp
  80084e:	8b 45 08             	mov    0x8(%ebp),%eax
  800851:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800855:	eb 03                	jmp    80085a <strchr+0xf>
  800857:	83 c0 01             	add    $0x1,%eax
  80085a:	0f b6 10             	movzbl (%eax),%edx
  80085d:	84 d2                	test   %dl,%dl
  80085f:	74 06                	je     800867 <strchr+0x1c>
  800861:	38 ca                	cmp    %cl,%dl
  800863:	75 f2                	jne    800857 <strchr+0xc>
  800865:	eb 05                	jmp    80086c <strchr+0x21>
  800867:	b8 00 00 00 00       	mov    $0x0,%eax
  80086c:	5d                   	pop    %ebp
  80086d:	c3                   	ret

0080086e <strfind>:
  80086e:	55                   	push   %ebp
  80086f:	89 e5                	mov    %esp,%ebp
  800871:	8b 45 08             	mov    0x8(%ebp),%eax
  800874:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800878:	0f b6 10             	movzbl (%eax),%edx
  80087b:	38 ca                	cmp    %cl,%dl
  80087d:	74 09                	je     800888 <strfind+0x1a>
  80087f:	84 d2                	test   %dl,%dl
  800881:	74 05                	je     800888 <strfind+0x1a>
  800883:	83 c0 01             	add    $0x1,%eax
  800886:	eb f0                	jmp    800878 <strfind+0xa>
  800888:	5d                   	pop    %ebp
  800889:	c3                   	ret

0080088a <memset>:
  80088a:	55                   	push   %ebp
  80088b:	89 e5                	mov    %esp,%ebp
  80088d:	57                   	push   %edi
  80088e:	8b 55 08             	mov    0x8(%ebp),%edx
  800891:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800894:	85 c9                	test   %ecx,%ecx
  800896:	74 24                	je     8008bc <memset+0x32>
  800898:	89 d0                	mov    %edx,%eax
  80089a:	09 c8                	or     %ecx,%eax
  80089c:	a8 03                	test   $0x3,%al
  80089e:	75 14                	jne    8008b4 <memset+0x2a>
  8008a0:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8008a4:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8008aa:	c1 e9 02             	shr    $0x2,%ecx
  8008ad:	89 d7                	mov    %edx,%edi
  8008af:	fc                   	cld
  8008b0:	f3 ab                	rep stos %eax,%es:(%edi)
  8008b2:	eb 08                	jmp    8008bc <memset+0x32>
  8008b4:	89 d7                	mov    %edx,%edi
  8008b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008b9:	fc                   	cld
  8008ba:	f3 aa                	rep stos %al,%es:(%edi)
  8008bc:	89 d0                	mov    %edx,%eax
  8008be:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8008c1:	c9                   	leave
  8008c2:	c3                   	ret

008008c3 <memmove>:
  8008c3:	55                   	push   %ebp
  8008c4:	89 e5                	mov    %esp,%ebp
  8008c6:	57                   	push   %edi
  8008c7:	56                   	push   %esi
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	8b 75 0c             	mov    0xc(%ebp),%esi
  8008ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008d1:	39 c6                	cmp    %eax,%esi
  8008d3:	73 32                	jae    800907 <memmove+0x44>
  8008d5:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8008d8:	39 d0                	cmp    %edx,%eax
  8008da:	73 2b                	jae    800907 <memmove+0x44>
  8008dc:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8008df:	89 fe                	mov    %edi,%esi
  8008e1:	09 ce                	or     %ecx,%esi
  8008e3:	09 d6                	or     %edx,%esi
  8008e5:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8008eb:	75 0e                	jne    8008fb <memmove+0x38>
  8008ed:	83 ef 04             	sub    $0x4,%edi
  8008f0:	8d 72 fc             	lea    -0x4(%edx),%esi
  8008f3:	c1 e9 02             	shr    $0x2,%ecx
  8008f6:	fd                   	std
  8008f7:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  8008f9:	eb 09                	jmp    800904 <memmove+0x41>
  8008fb:	83 ef 01             	sub    $0x1,%edi
  8008fe:	8d 72 ff             	lea    -0x1(%edx),%esi
  800901:	fd                   	std
  800902:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800904:	fc                   	cld
  800905:	eb 1a                	jmp    800921 <memmove+0x5e>
  800907:	89 c2                	mov    %eax,%edx
  800909:	09 ca                	or     %ecx,%edx
  80090b:	09 f2                	or     %esi,%edx
  80090d:	f6 c2 03             	test   $0x3,%dl
  800910:	75 0a                	jne    80091c <memmove+0x59>
  800912:	c1 e9 02             	shr    $0x2,%ecx
  800915:	89 c7                	mov    %eax,%edi
  800917:	fc                   	cld
  800918:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80091a:	eb 05                	jmp    800921 <memmove+0x5e>
  80091c:	89 c7                	mov    %eax,%edi
  80091e:	fc                   	cld
  80091f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800921:	5e                   	pop    %esi
  800922:	5f                   	pop    %edi
  800923:	5d                   	pop    %ebp
  800924:	c3                   	ret

00800925 <memcpy>:
  800925:	55                   	push   %ebp
  800926:	89 e5                	mov    %esp,%ebp
  800928:	83 ec 0c             	sub    $0xc,%esp
  80092b:	ff 75 10             	push   0x10(%ebp)
  80092e:	ff 75 0c             	push   0xc(%ebp)
  800931:	ff 75 08             	push   0x8(%ebp)
  800934:	e8 8a ff ff ff       	call   8008c3 <memmove>
  800939:	c9                   	leave
  80093a:	c3                   	ret

0080093b <memcmp>:
  80093b:	55                   	push   %ebp
  80093c:	89 e5                	mov    %esp,%ebp
  80093e:	56                   	push   %esi
  80093f:	53                   	push   %ebx
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	8b 55 0c             	mov    0xc(%ebp),%edx
  800946:	89 c6                	mov    %eax,%esi
  800948:	03 75 10             	add    0x10(%ebp),%esi
  80094b:	eb 06                	jmp    800953 <memcmp+0x18>
  80094d:	83 c0 01             	add    $0x1,%eax
  800950:	83 c2 01             	add    $0x1,%edx
  800953:	39 f0                	cmp    %esi,%eax
  800955:	74 14                	je     80096b <memcmp+0x30>
  800957:	0f b6 08             	movzbl (%eax),%ecx
  80095a:	0f b6 1a             	movzbl (%edx),%ebx
  80095d:	38 d9                	cmp    %bl,%cl
  80095f:	74 ec                	je     80094d <memcmp+0x12>
  800961:	0f b6 c1             	movzbl %cl,%eax
  800964:	0f b6 db             	movzbl %bl,%ebx
  800967:	29 d8                	sub    %ebx,%eax
  800969:	eb 05                	jmp    800970 <memcmp+0x35>
  80096b:	b8 00 00 00 00       	mov    $0x0,%eax
  800970:	5b                   	pop    %ebx
  800971:	5e                   	pop    %esi
  800972:	5d                   	pop    %ebp
  800973:	c3                   	ret

00800974 <memfind>:
  800974:	55                   	push   %ebp
  800975:	89 e5                	mov    %esp,%ebp
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80097d:	89 c2                	mov    %eax,%edx
  80097f:	03 55 10             	add    0x10(%ebp),%edx
  800982:	eb 03                	jmp    800987 <memfind+0x13>
  800984:	83 c0 01             	add    $0x1,%eax
  800987:	39 d0                	cmp    %edx,%eax
  800989:	73 04                	jae    80098f <memfind+0x1b>
  80098b:	38 08                	cmp    %cl,(%eax)
  80098d:	75 f5                	jne    800984 <memfind+0x10>
  80098f:	5d                   	pop    %ebp
  800990:	c3                   	ret

00800991 <strtol>:
  800991:	55                   	push   %ebp
  800992:	89 e5                	mov    %esp,%ebp
  800994:	57                   	push   %edi
  800995:	56                   	push   %esi
  800996:	53                   	push   %ebx
  800997:	8b 55 08             	mov    0x8(%ebp),%edx
  80099a:	8b 5d 10             	mov    0x10(%ebp),%ebx
  80099d:	eb 03                	jmp    8009a2 <strtol+0x11>
  80099f:	83 c2 01             	add    $0x1,%edx
  8009a2:	0f b6 02             	movzbl (%edx),%eax
  8009a5:	3c 20                	cmp    $0x20,%al
  8009a7:	74 f6                	je     80099f <strtol+0xe>
  8009a9:	3c 09                	cmp    $0x9,%al
  8009ab:	74 f2                	je     80099f <strtol+0xe>
  8009ad:	3c 2b                	cmp    $0x2b,%al
  8009af:	74 2a                	je     8009db <strtol+0x4a>
  8009b1:	bf 00 00 00 00       	mov    $0x0,%edi
  8009b6:	3c 2d                	cmp    $0x2d,%al
  8009b8:	74 2b                	je     8009e5 <strtol+0x54>
  8009ba:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  8009c0:	75 0f                	jne    8009d1 <strtol+0x40>
  8009c2:	80 3a 30             	cmpb   $0x30,(%edx)
  8009c5:	74 28                	je     8009ef <strtol+0x5e>
  8009c7:	85 db                	test   %ebx,%ebx
  8009c9:	b8 0a 00 00 00       	mov    $0xa,%eax
  8009ce:	0f 44 d8             	cmove  %eax,%ebx
  8009d1:	b9 00 00 00 00       	mov    $0x0,%ecx
  8009d6:	89 5d 10             	mov    %ebx,0x10(%ebp)
  8009d9:	eb 46                	jmp    800a21 <strtol+0x90>
  8009db:	83 c2 01             	add    $0x1,%edx
  8009de:	bf 00 00 00 00       	mov    $0x0,%edi
  8009e3:	eb d5                	jmp    8009ba <strtol+0x29>
  8009e5:	83 c2 01             	add    $0x1,%edx
  8009e8:	bf 01 00 00 00       	mov    $0x1,%edi
  8009ed:	eb cb                	jmp    8009ba <strtol+0x29>
  8009ef:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  8009f3:	74 0e                	je     800a03 <strtol+0x72>
  8009f5:	85 db                	test   %ebx,%ebx
  8009f7:	75 d8                	jne    8009d1 <strtol+0x40>
  8009f9:	83 c2 01             	add    $0x1,%edx
  8009fc:	bb 08 00 00 00       	mov    $0x8,%ebx
  800a01:	eb ce                	jmp    8009d1 <strtol+0x40>
  800a03:	83 c2 02             	add    $0x2,%edx
  800a06:	bb 10 00 00 00       	mov    $0x10,%ebx
  800a0b:	eb c4                	jmp    8009d1 <strtol+0x40>
  800a0d:	0f be c0             	movsbl %al,%eax
  800a10:	83 e8 30             	sub    $0x30,%eax
  800a13:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a16:	7d 3a                	jge    800a52 <strtol+0xc1>
  800a18:	83 c2 01             	add    $0x1,%edx
  800a1b:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800a1f:	01 c1                	add    %eax,%ecx
  800a21:	0f b6 02             	movzbl (%edx),%eax
  800a24:	8d 70 d0             	lea    -0x30(%eax),%esi
  800a27:	89 f3                	mov    %esi,%ebx
  800a29:	80 fb 09             	cmp    $0x9,%bl
  800a2c:	76 df                	jbe    800a0d <strtol+0x7c>
  800a2e:	8d 70 9f             	lea    -0x61(%eax),%esi
  800a31:	89 f3                	mov    %esi,%ebx
  800a33:	80 fb 19             	cmp    $0x19,%bl
  800a36:	77 08                	ja     800a40 <strtol+0xaf>
  800a38:	0f be c0             	movsbl %al,%eax
  800a3b:	83 e8 57             	sub    $0x57,%eax
  800a3e:	eb d3                	jmp    800a13 <strtol+0x82>
  800a40:	8d 70 bf             	lea    -0x41(%eax),%esi
  800a43:	89 f3                	mov    %esi,%ebx
  800a45:	80 fb 19             	cmp    $0x19,%bl
  800a48:	77 08                	ja     800a52 <strtol+0xc1>
  800a4a:	0f be c0             	movsbl %al,%eax
  800a4d:	83 e8 37             	sub    $0x37,%eax
  800a50:	eb c1                	jmp    800a13 <strtol+0x82>
  800a52:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a56:	74 05                	je     800a5d <strtol+0xcc>
  800a58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5b:	89 10                	mov    %edx,(%eax)
  800a5d:	89 c8                	mov    %ecx,%eax
  800a5f:	f7 d8                	neg    %eax
  800a61:	85 ff                	test   %edi,%edi
  800a63:	0f 45 c8             	cmovne %eax,%ecx
  800a66:	89 c8                	mov    %ecx,%eax
  800a68:	5b                   	pop    %ebx
  800a69:	5e                   	pop    %esi
  800a6a:	5f                   	pop    %edi
  800a6b:	5d                   	pop    %ebp
  800a6c:	c3                   	ret

00800a6d <syscall>:
  800a6d:	55                   	push   %ebp
  800a6e:	89 e5                	mov    %esp,%ebp
  800a70:	57                   	push   %edi
  800a71:	56                   	push   %esi
  800a72:	53                   	push   %ebx
  800a73:	83 ec 1c             	sub    $0x1c,%esp
  800a76:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a79:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800a7c:	89 ca                	mov    %ecx,%edx
  800a7e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800a81:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800a84:	8b 7d 10             	mov    0x10(%ebp),%edi
  800a87:	8b 75 14             	mov    0x14(%ebp),%esi
  800a8a:	cd 30                	int    $0x30
  800a8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a90:	74 04                	je     800a96 <syscall+0x29>
  800a92:	85 c0                	test   %eax,%eax
  800a94:	7f 08                	jg     800a9e <syscall+0x31>
  800a96:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a99:	5b                   	pop    %ebx
  800a9a:	5e                   	pop    %esi
  800a9b:	5f                   	pop    %edi
  800a9c:	5d                   	pop    %ebp
  800a9d:	c3                   	ret
  800a9e:	83 ec 0c             	sub    $0xc,%esp
  800aa1:	50                   	push   %eax
  800aa2:	ff 75 e0             	push   -0x20(%ebp)
  800aa5:	68 51 16 80 00       	push   $0x801651
  800aaa:	6a 1e                	push   $0x1e
  800aac:	68 6e 16 80 00       	push   $0x80166e
  800ab1:	e8 70 07 00 00       	call   801226 <_panic>

00800ab6 <sys_cputs>:
  800ab6:	55                   	push   %ebp
  800ab7:	89 e5                	mov    %esp,%ebp
  800ab9:	83 ec 08             	sub    $0x8,%esp
  800abc:	6a 00                	push   $0x0
  800abe:	6a 00                	push   $0x0
  800ac0:	6a 00                	push   $0x0
  800ac2:	ff 75 0c             	push   0xc(%ebp)
  800ac5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ac8:	ba 00 00 00 00       	mov    $0x0,%edx
  800acd:	b8 00 00 00 00       	mov    $0x0,%eax
  800ad2:	e8 96 ff ff ff       	call   800a6d <syscall>
  800ad7:	83 c4 10             	add    $0x10,%esp
  800ada:	c9                   	leave
  800adb:	c3                   	ret

00800adc <sys_cgetc>:
  800adc:	55                   	push   %ebp
  800add:	89 e5                	mov    %esp,%ebp
  800adf:	83 ec 08             	sub    $0x8,%esp
  800ae2:	6a 00                	push   $0x0
  800ae4:	6a 00                	push   $0x0
  800ae6:	6a 00                	push   $0x0
  800ae8:	6a 00                	push   $0x0
  800aea:	b9 00 00 00 00       	mov    $0x0,%ecx
  800aef:	ba 00 00 00 00       	mov    $0x0,%edx
  800af4:	b8 01 00 00 00       	mov    $0x1,%eax
  800af9:	e8 6f ff ff ff       	call   800a6d <syscall>
  800afe:	c9                   	leave
  800aff:	c3                   	ret

00800b00 <sys_env_destroy>:
  800b00:	55                   	push   %ebp
  800b01:	89 e5                	mov    %esp,%ebp
  800b03:	83 ec 08             	sub    $0x8,%esp
  800b06:	6a 00                	push   $0x0
  800b08:	6a 00                	push   $0x0
  800b0a:	6a 00                	push   $0x0
  800b0c:	6a 00                	push   $0x0
  800b0e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b11:	ba 01 00 00 00       	mov    $0x1,%edx
  800b16:	b8 03 00 00 00       	mov    $0x3,%eax
  800b1b:	e8 4d ff ff ff       	call   800a6d <syscall>
  800b20:	c9                   	leave
  800b21:	c3                   	ret

00800b22 <sys_getenvid>:
  800b22:	55                   	push   %ebp
  800b23:	89 e5                	mov    %esp,%ebp
  800b25:	83 ec 08             	sub    $0x8,%esp
  800b28:	6a 00                	push   $0x0
  800b2a:	6a 00                	push   $0x0
  800b2c:	6a 00                	push   $0x0
  800b2e:	6a 00                	push   $0x0
  800b30:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b35:	ba 00 00 00 00       	mov    $0x0,%edx
  800b3a:	b8 02 00 00 00       	mov    $0x2,%eax
  800b3f:	e8 29 ff ff ff       	call   800a6d <syscall>
  800b44:	c9                   	leave
  800b45:	c3                   	ret

00800b46 <sys_yield>:
  800b46:	55                   	push   %ebp
  800b47:	89 e5                	mov    %esp,%ebp
  800b49:	83 ec 08             	sub    $0x8,%esp
  800b4c:	6a 00                	push   $0x0
  800b4e:	6a 00                	push   $0x0
  800b50:	6a 00                	push   $0x0
  800b52:	6a 00                	push   $0x0
  800b54:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b59:	ba 00 00 00 00       	mov    $0x0,%edx
  800b5e:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b63:	e8 05 ff ff ff       	call   800a6d <syscall>
  800b68:	83 c4 10             	add    $0x10,%esp
  800b6b:	c9                   	leave
  800b6c:	c3                   	ret

00800b6d <sys_page_alloc>:
  800b6d:	55                   	push   %ebp
  800b6e:	89 e5                	mov    %esp,%ebp
  800b70:	83 ec 08             	sub    $0x8,%esp
  800b73:	6a 00                	push   $0x0
  800b75:	6a 00                	push   $0x0
  800b77:	ff 75 10             	push   0x10(%ebp)
  800b7a:	ff 75 0c             	push   0xc(%ebp)
  800b7d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b80:	ba 01 00 00 00       	mov    $0x1,%edx
  800b85:	b8 04 00 00 00       	mov    $0x4,%eax
  800b8a:	e8 de fe ff ff       	call   800a6d <syscall>
  800b8f:	c9                   	leave
  800b90:	c3                   	ret

00800b91 <sys_page_map>:
  800b91:	55                   	push   %ebp
  800b92:	89 e5                	mov    %esp,%ebp
  800b94:	83 ec 08             	sub    $0x8,%esp
  800b97:	ff 75 18             	push   0x18(%ebp)
  800b9a:	ff 75 14             	push   0x14(%ebp)
  800b9d:	ff 75 10             	push   0x10(%ebp)
  800ba0:	ff 75 0c             	push   0xc(%ebp)
  800ba3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800ba6:	ba 01 00 00 00       	mov    $0x1,%edx
  800bab:	b8 05 00 00 00       	mov    $0x5,%eax
  800bb0:	e8 b8 fe ff ff       	call   800a6d <syscall>
  800bb5:	c9                   	leave
  800bb6:	c3                   	ret

00800bb7 <sys_page_unmap>:
  800bb7:	55                   	push   %ebp
  800bb8:	89 e5                	mov    %esp,%ebp
  800bba:	83 ec 08             	sub    $0x8,%esp
  800bbd:	6a 00                	push   $0x0
  800bbf:	6a 00                	push   $0x0
  800bc1:	6a 00                	push   $0x0
  800bc3:	ff 75 0c             	push   0xc(%ebp)
  800bc6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bc9:	ba 01 00 00 00       	mov    $0x1,%edx
  800bce:	b8 06 00 00 00       	mov    $0x6,%eax
  800bd3:	e8 95 fe ff ff       	call   800a6d <syscall>
  800bd8:	c9                   	leave
  800bd9:	c3                   	ret

00800bda <sys_env_set_status>:
  800bda:	55                   	push   %ebp
  800bdb:	89 e5                	mov    %esp,%ebp
  800bdd:	83 ec 08             	sub    $0x8,%esp
  800be0:	6a 00                	push   $0x0
  800be2:	6a 00                	push   $0x0
  800be4:	6a 00                	push   $0x0
  800be6:	ff 75 0c             	push   0xc(%ebp)
  800be9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bec:	ba 01 00 00 00       	mov    $0x1,%edx
  800bf1:	b8 08 00 00 00       	mov    $0x8,%eax
  800bf6:	e8 72 fe ff ff       	call   800a6d <syscall>
  800bfb:	c9                   	leave
  800bfc:	c3                   	ret

00800bfd <sys_env_set_pgfault_upcall>:
  800bfd:	55                   	push   %ebp
  800bfe:	89 e5                	mov    %esp,%ebp
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	6a 00                	push   $0x0
  800c05:	6a 00                	push   $0x0
  800c07:	6a 00                	push   $0x0
  800c09:	ff 75 0c             	push   0xc(%ebp)
  800c0c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c0f:	ba 01 00 00 00       	mov    $0x1,%edx
  800c14:	b8 09 00 00 00       	mov    $0x9,%eax
  800c19:	e8 4f fe ff ff       	call   800a6d <syscall>
  800c1e:	c9                   	leave
  800c1f:	c3                   	ret

00800c20 <sys_ipc_try_send>:
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
  800c23:	83 ec 08             	sub    $0x8,%esp
  800c26:	6a 00                	push   $0x0
  800c28:	ff 75 14             	push   0x14(%ebp)
  800c2b:	ff 75 10             	push   0x10(%ebp)
  800c2e:	ff 75 0c             	push   0xc(%ebp)
  800c31:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c34:	ba 00 00 00 00       	mov    $0x0,%edx
  800c39:	b8 0b 00 00 00       	mov    $0xb,%eax
  800c3e:	e8 2a fe ff ff       	call   800a6d <syscall>
  800c43:	c9                   	leave
  800c44:	c3                   	ret

00800c45 <sys_ipc_recv>:
  800c45:	55                   	push   %ebp
  800c46:	89 e5                	mov    %esp,%ebp
  800c48:	83 ec 08             	sub    $0x8,%esp
  800c4b:	6a 00                	push   $0x0
  800c4d:	6a 00                	push   $0x0
  800c4f:	6a 00                	push   $0x0
  800c51:	6a 00                	push   $0x0
  800c53:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c56:	ba 01 00 00 00       	mov    $0x1,%edx
  800c5b:	b8 0c 00 00 00       	mov    $0xc,%eax
  800c60:	e8 08 fe ff ff       	call   800a6d <syscall>
  800c65:	c9                   	leave
  800c66:	c3                   	ret

00800c67 <sys_env_get_priority>:
  800c67:	55                   	push   %ebp
  800c68:	89 e5                	mov    %esp,%ebp
  800c6a:	83 ec 08             	sub    $0x8,%esp
  800c6d:	6a 00                	push   $0x0
  800c6f:	6a 00                	push   $0x0
  800c71:	6a 00                	push   $0x0
  800c73:	6a 00                	push   $0x0
  800c75:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c78:	ba 00 00 00 00       	mov    $0x0,%edx
  800c7d:	b8 0d 00 00 00       	mov    $0xd,%eax
  800c82:	e8 e6 fd ff ff       	call   800a6d <syscall>
  800c87:	c9                   	leave
  800c88:	c3                   	ret

00800c89 <sys_env_set_priority>:
  800c89:	55                   	push   %ebp
  800c8a:	89 e5                	mov    %esp,%ebp
  800c8c:	83 ec 08             	sub    $0x8,%esp
  800c8f:	6a 00                	push   $0x0
  800c91:	6a 00                	push   $0x0
  800c93:	6a 00                	push   $0x0
  800c95:	ff 75 0c             	push   0xc(%ebp)
  800c98:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c9b:	ba 00 00 00 00       	mov    $0x0,%edx
  800ca0:	b8 0e 00 00 00       	mov    $0xe,%eax
  800ca5:	e8 c3 fd ff ff       	call   800a6d <syscall>
  800caa:	c9                   	leave
  800cab:	c3                   	ret

00800cac <duppage>:
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	56                   	push   %esi
  800cb0:	53                   	push   %ebx
  800cb1:	89 c1                	mov    %eax,%ecx
  800cb3:	89 d6                	mov    %edx,%esi
  800cb5:	c1 e6 0c             	shl    $0xc,%esi
  800cb8:	8b 14 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%edx
  800cbf:	89 d0                	mov    %edx,%eax
  800cc1:	f7 d0                	not    %eax
  800cc3:	a8 05                	test   $0x5,%al
  800cc5:	75 5a                	jne    800d21 <duppage+0x75>
  800cc7:	89 d0                	mov    %edx,%eax
  800cc9:	83 e0 18             	and    $0x18,%eax
  800ccc:	83 f8 01             	cmp    $0x1,%eax
  800ccf:	19 c0                	sbb    %eax,%eax
  800cd1:	83 e0 e8             	and    $0xffffffe8,%eax
  800cd4:	83 c0 1d             	add    $0x1d,%eax
  800cd7:	f7 c2 02 08 00 00    	test   $0x802,%edx
  800cdd:	74 68                	je     800d47 <duppage+0x9b>
  800cdf:	80 cc 08             	or     $0x8,%ah
  800ce2:	89 c3                	mov    %eax,%ebx
  800ce4:	83 ec 0c             	sub    $0xc,%esp
  800ce7:	53                   	push   %ebx
  800ce8:	56                   	push   %esi
  800ce9:	51                   	push   %ecx
  800cea:	56                   	push   %esi
  800ceb:	6a 00                	push   $0x0
  800ced:	e8 9f fe ff ff       	call   800b91 <sys_page_map>
  800cf2:	83 c4 20             	add    $0x20,%esp
  800cf5:	85 c0                	test   %eax,%eax
  800cf7:	78 3c                	js     800d35 <duppage+0x89>
  800cf9:	83 ec 0c             	sub    $0xc,%esp
  800cfc:	53                   	push   %ebx
  800cfd:	56                   	push   %esi
  800cfe:	6a 00                	push   $0x0
  800d00:	56                   	push   %esi
  800d01:	6a 00                	push   $0x0
  800d03:	e8 89 fe ff ff       	call   800b91 <sys_page_map>
  800d08:	83 c4 20             	add    $0x20,%esp
  800d0b:	85 c0                	test   %eax,%eax
  800d0d:	79 4d                	jns    800d5c <duppage+0xb0>
  800d0f:	50                   	push   %eax
  800d10:	68 b4 17 80 00       	push   $0x8017b4
  800d15:	6a 57                	push   $0x57
  800d17:	68 7c 16 80 00       	push   $0x80167c
  800d1c:	e8 05 05 00 00       	call   801226 <_panic>
  800d21:	83 ec 04             	sub    $0x4,%esp
  800d24:	68 58 17 80 00       	push   $0x801758
  800d29:	6a 47                	push   $0x47
  800d2b:	68 7c 16 80 00       	push   $0x80167c
  800d30:	e8 f1 04 00 00       	call   801226 <_panic>
  800d35:	50                   	push   %eax
  800d36:	68 88 17 80 00       	push   $0x801788
  800d3b:	6a 53                	push   $0x53
  800d3d:	68 7c 16 80 00       	push   $0x80167c
  800d42:	e8 df 04 00 00       	call   801226 <_panic>
  800d47:	83 ec 0c             	sub    $0xc,%esp
  800d4a:	50                   	push   %eax
  800d4b:	56                   	push   %esi
  800d4c:	51                   	push   %ecx
  800d4d:	56                   	push   %esi
  800d4e:	6a 00                	push   $0x0
  800d50:	e8 3c fe ff ff       	call   800b91 <sys_page_map>
  800d55:	83 c4 20             	add    $0x20,%esp
  800d58:	85 c0                	test   %eax,%eax
  800d5a:	78 0c                	js     800d68 <duppage+0xbc>
  800d5c:	b8 00 00 00 00       	mov    $0x0,%eax
  800d61:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d64:	5b                   	pop    %ebx
  800d65:	5e                   	pop    %esi
  800d66:	5d                   	pop    %ebp
  800d67:	c3                   	ret
  800d68:	50                   	push   %eax
  800d69:	68 dc 17 80 00       	push   $0x8017dc
  800d6e:	6a 5b                	push   $0x5b
  800d70:	68 7c 16 80 00       	push   $0x80167c
  800d75:	e8 ac 04 00 00       	call   801226 <_panic>

00800d7a <dup_or_share>:
  800d7a:	55                   	push   %ebp
  800d7b:	89 e5                	mov    %esp,%ebp
  800d7d:	57                   	push   %edi
  800d7e:	56                   	push   %esi
  800d7f:	53                   	push   %ebx
  800d80:	83 ec 0c             	sub    $0xc,%esp
  800d83:	89 c7                	mov    %eax,%edi
  800d85:	8b 04 95 00 00 40 ef 	mov    -0x10c00000(,%edx,4),%eax
  800d8c:	a8 01                	test   $0x1,%al
  800d8e:	74 33                	je     800dc3 <dup_or_share+0x49>
  800d90:	89 d6                	mov    %edx,%esi
  800d92:	21 c1                	and    %eax,%ecx
  800d94:	89 cb                	mov    %ecx,%ebx
  800d96:	83 e3 02             	and    $0x2,%ebx
  800d99:	89 da                	mov    %ebx,%edx
  800d9b:	83 ca 18             	or     $0x18,%edx
  800d9e:	a8 18                	test   $0x18,%al
  800da0:	0f 45 da             	cmovne %edx,%ebx
  800da3:	c1 e6 0c             	shl    $0xc,%esi
  800da6:	83 e0 1a             	and    $0x1a,%eax
  800da9:	83 f8 02             	cmp    $0x2,%eax
  800dac:	74 32                	je     800de0 <dup_or_share+0x66>
  800dae:	83 ec 0c             	sub    $0xc,%esp
  800db1:	53                   	push   %ebx
  800db2:	56                   	push   %esi
  800db3:	57                   	push   %edi
  800db4:	56                   	push   %esi
  800db5:	6a 00                	push   $0x0
  800db7:	e8 d5 fd ff ff       	call   800b91 <sys_page_map>
  800dbc:	83 c4 20             	add    $0x20,%esp
  800dbf:	85 c0                	test   %eax,%eax
  800dc1:	78 08                	js     800dcb <dup_or_share+0x51>
  800dc3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800dc6:	5b                   	pop    %ebx
  800dc7:	5e                   	pop    %esi
  800dc8:	5f                   	pop    %edi
  800dc9:	5d                   	pop    %ebp
  800dca:	c3                   	ret
  800dcb:	50                   	push   %eax
  800dcc:	68 08 18 80 00       	push   $0x801808
  800dd1:	68 84 00 00 00       	push   $0x84
  800dd6:	68 7c 16 80 00       	push   $0x80167c
  800ddb:	e8 46 04 00 00       	call   801226 <_panic>
  800de0:	83 ec 04             	sub    $0x4,%esp
  800de3:	53                   	push   %ebx
  800de4:	56                   	push   %esi
  800de5:	57                   	push   %edi
  800de6:	e8 82 fd ff ff       	call   800b6d <sys_page_alloc>
  800deb:	83 c4 10             	add    $0x10,%esp
  800dee:	85 c0                	test   %eax,%eax
  800df0:	78 57                	js     800e49 <dup_or_share+0xcf>
  800df2:	83 ec 0c             	sub    $0xc,%esp
  800df5:	53                   	push   %ebx
  800df6:	68 00 00 40 00       	push   $0x400000
  800dfb:	6a 00                	push   $0x0
  800dfd:	56                   	push   %esi
  800dfe:	57                   	push   %edi
  800dff:	e8 8d fd ff ff       	call   800b91 <sys_page_map>
  800e04:	83 c4 20             	add    $0x20,%esp
  800e07:	85 c0                	test   %eax,%eax
  800e09:	78 53                	js     800e5e <dup_or_share+0xe4>
  800e0b:	83 ec 04             	sub    $0x4,%esp
  800e0e:	68 00 10 00 00       	push   $0x1000
  800e13:	56                   	push   %esi
  800e14:	68 00 00 40 00       	push   $0x400000
  800e19:	e8 a5 fa ff ff       	call   8008c3 <memmove>
  800e1e:	83 c4 08             	add    $0x8,%esp
  800e21:	68 00 00 40 00       	push   $0x400000
  800e26:	6a 00                	push   $0x0
  800e28:	e8 8a fd ff ff       	call   800bb7 <sys_page_unmap>
  800e2d:	83 c4 10             	add    $0x10,%esp
  800e30:	85 c0                	test   %eax,%eax
  800e32:	79 8f                	jns    800dc3 <dup_or_share+0x49>
  800e34:	50                   	push   %eax
  800e35:	68 c6 16 80 00       	push   $0x8016c6
  800e3a:	68 8d 00 00 00       	push   $0x8d
  800e3f:	68 7c 16 80 00       	push   $0x80167c
  800e44:	e8 dd 03 00 00       	call   801226 <_panic>
  800e49:	50                   	push   %eax
  800e4a:	68 28 18 80 00       	push   $0x801828
  800e4f:	68 88 00 00 00       	push   $0x88
  800e54:	68 7c 16 80 00       	push   $0x80167c
  800e59:	e8 c8 03 00 00       	call   801226 <_panic>
  800e5e:	50                   	push   %eax
  800e5f:	68 08 18 80 00       	push   $0x801808
  800e64:	68 8a 00 00 00       	push   $0x8a
  800e69:	68 7c 16 80 00       	push   $0x80167c
  800e6e:	e8 b3 03 00 00       	call   801226 <_panic>

00800e73 <pgfault>:
  800e73:	55                   	push   %ebp
  800e74:	89 e5                	mov    %esp,%ebp
  800e76:	53                   	push   %ebx
  800e77:	83 ec 08             	sub    $0x8,%esp
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	8b 18                	mov    (%eax),%ebx
  800e7f:	89 d8                	mov    %ebx,%eax
  800e81:	c1 e8 0c             	shr    $0xc,%eax
  800e84:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800e8b:	6a 07                	push   $0x7
  800e8d:	68 00 f0 7f 00       	push   $0x7ff000
  800e92:	6a 00                	push   $0x0
  800e94:	e8 d4 fc ff ff       	call   800b6d <sys_page_alloc>
  800e99:	83 c4 10             	add    $0x10,%esp
  800e9c:	85 c0                	test   %eax,%eax
  800e9e:	78 51                	js     800ef1 <pgfault+0x7e>
  800ea0:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  800ea6:	83 ec 04             	sub    $0x4,%esp
  800ea9:	68 00 10 00 00       	push   $0x1000
  800eae:	53                   	push   %ebx
  800eaf:	68 00 f0 7f 00       	push   $0x7ff000
  800eb4:	e8 0a fa ff ff       	call   8008c3 <memmove>
  800eb9:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
  800ec0:	53                   	push   %ebx
  800ec1:	6a 00                	push   $0x0
  800ec3:	68 00 f0 7f 00       	push   $0x7ff000
  800ec8:	6a 00                	push   $0x0
  800eca:	e8 c2 fc ff ff       	call   800b91 <sys_page_map>
  800ecf:	83 c4 20             	add    $0x20,%esp
  800ed2:	85 c0                	test   %eax,%eax
  800ed4:	78 2d                	js     800f03 <pgfault+0x90>
  800ed6:	83 ec 08             	sub    $0x8,%esp
  800ed9:	68 00 f0 7f 00       	push   $0x7ff000
  800ede:	6a 00                	push   $0x0
  800ee0:	e8 d2 fc ff ff       	call   800bb7 <sys_page_unmap>
  800ee5:	83 c4 10             	add    $0x10,%esp
  800ee8:	85 c0                	test   %eax,%eax
  800eea:	78 29                	js     800f15 <pgfault+0xa2>
  800eec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800eef:	c9                   	leave
  800ef0:	c3                   	ret
  800ef1:	50                   	push   %eax
  800ef2:	68 87 16 80 00       	push   $0x801687
  800ef7:	6a 27                	push   $0x27
  800ef9:	68 7c 16 80 00       	push   $0x80167c
  800efe:	e8 23 03 00 00       	call   801226 <_panic>
  800f03:	50                   	push   %eax
  800f04:	68 a3 16 80 00       	push   $0x8016a3
  800f09:	6a 2c                	push   $0x2c
  800f0b:	68 7c 16 80 00       	push   $0x80167c
  800f10:	e8 11 03 00 00       	call   801226 <_panic>
  800f15:	50                   	push   %eax
  800f16:	68 bd 16 80 00       	push   $0x8016bd
  800f1b:	6a 2f                	push   $0x2f
  800f1d:	68 7c 16 80 00       	push   $0x80167c
  800f22:	e8 ff 02 00 00       	call   801226 <_panic>

00800f27 <fork_v0>:
  800f27:	55                   	push   %ebp
  800f28:	89 e5                	mov    %esp,%ebp
  800f2a:	56                   	push   %esi
  800f2b:	53                   	push   %ebx
  800f2c:	b8 07 00 00 00       	mov    $0x7,%eax
  800f31:	cd 30                	int    $0x30
  800f33:	89 c6                	mov    %eax,%esi
  800f35:	85 c0                	test   %eax,%eax
  800f37:	78 20                	js     800f59 <fork_v0+0x32>
  800f39:	bb 00 00 00 00       	mov    $0x0,%ebx
  800f3e:	75 39                	jne    800f79 <fork_v0+0x52>
  800f40:	e8 dd fb ff ff       	call   800b22 <sys_getenvid>
  800f45:	25 ff 03 00 00       	and    $0x3ff,%eax
  800f4a:	c1 e0 07             	shl    $0x7,%eax
  800f4d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800f52:	a3 08 20 80 00       	mov    %eax,0x802008
  800f57:	eb 54                	jmp    800fad <fork_v0+0x86>
  800f59:	50                   	push   %eax
  800f5a:	68 d9 16 80 00       	push   $0x8016d9
  800f5f:	68 a2 00 00 00       	push   $0xa2
  800f64:	68 7c 16 80 00       	push   $0x80167c
  800f69:	e8 b8 02 00 00       	call   801226 <_panic>
  800f6e:	83 c3 01             	add    $0x1,%ebx
  800f71:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  800f77:	74 22                	je     800f9b <fork_v0+0x74>
  800f79:	89 d8                	mov    %ebx,%eax
  800f7b:	c1 e8 0a             	shr    $0xa,%eax
  800f7e:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  800f85:	f7 d0                	not    %eax
  800f87:	a8 05                	test   $0x5,%al
  800f89:	75 e3                	jne    800f6e <fork_v0+0x47>
  800f8b:	b9 07 00 00 00       	mov    $0x7,%ecx
  800f90:	89 da                	mov    %ebx,%edx
  800f92:	89 f0                	mov    %esi,%eax
  800f94:	e8 e1 fd ff ff       	call   800d7a <dup_or_share>
  800f99:	eb d3                	jmp    800f6e <fork_v0+0x47>
  800f9b:	83 ec 08             	sub    $0x8,%esp
  800f9e:	6a 02                	push   $0x2
  800fa0:	56                   	push   %esi
  800fa1:	e8 34 fc ff ff       	call   800bda <sys_env_set_status>
  800fa6:	83 c4 10             	add    $0x10,%esp
  800fa9:	85 c0                	test   %eax,%eax
  800fab:	78 09                	js     800fb6 <fork_v0+0x8f>
  800fad:	89 f0                	mov    %esi,%eax
  800faf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800fb2:	5b                   	pop    %ebx
  800fb3:	5e                   	pop    %esi
  800fb4:	5d                   	pop    %ebp
  800fb5:	c3                   	ret
  800fb6:	50                   	push   %eax
  800fb7:	68 e9 16 80 00       	push   $0x8016e9
  800fbc:	68 b8 00 00 00       	push   $0xb8
  800fc1:	68 7c 16 80 00       	push   $0x80167c
  800fc6:	e8 5b 02 00 00       	call   801226 <_panic>

00800fcb <fork>:
  800fcb:	55                   	push   %ebp
  800fcc:	89 e5                	mov    %esp,%ebp
  800fce:	57                   	push   %edi
  800fcf:	56                   	push   %esi
  800fd0:	53                   	push   %ebx
  800fd1:	83 ec 18             	sub    $0x18,%esp
  800fd4:	68 73 0e 80 00       	push   $0x800e73
  800fd9:	e8 8e 02 00 00       	call   80126c <set_pgfault_handler>
  800fde:	e8 3f fb ff ff       	call   800b22 <sys_getenvid>
  800fe3:	89 04 24             	mov    %eax,(%esp)
  800fe6:	e8 7c fc ff ff       	call   800c67 <sys_env_get_priority>
  800feb:	89 c7                	mov    %eax,%edi
  800fed:	b8 07 00 00 00       	mov    $0x7,%eax
  800ff2:	cd 30                	int    $0x30
  800ff4:	89 c6                	mov    %eax,%esi
  800ff6:	83 c4 10             	add    $0x10,%esp
  800ff9:	85 c0                	test   %eax,%eax
  800ffb:	78 35                	js     801032 <fork+0x67>
  800ffd:	bb 00 00 00 00       	mov    $0x0,%ebx
  801002:	75 56                	jne    80105a <fork+0x8f>
  801004:	e8 19 fb ff ff       	call   800b22 <sys_getenvid>
  801009:	25 ff 03 00 00       	and    $0x3ff,%eax
  80100e:	c1 e0 07             	shl    $0x7,%eax
  801011:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801016:	a3 08 20 80 00       	mov    %eax,0x802008
  80101b:	e8 02 fb ff ff       	call   800b22 <sys_getenvid>
  801020:	83 ec 08             	sub    $0x8,%esp
  801023:	57                   	push   %edi
  801024:	50                   	push   %eax
  801025:	e8 5f fc ff ff       	call   800c89 <sys_env_set_priority>
  80102a:	83 c4 10             	add    $0x10,%esp
  80102d:	e9 94 00 00 00       	jmp    8010c6 <fork+0xfb>
  801032:	50                   	push   %eax
  801033:	68 d9 16 80 00       	push   $0x8016d9
  801038:	68 d5 00 00 00       	push   $0xd5
  80103d:	68 7c 16 80 00       	push   $0x80167c
  801042:	e8 df 01 00 00       	call   801226 <_panic>
  801047:	83 c3 01             	add    $0x1,%ebx
  80104a:	81 fb 00 ec 0e 00    	cmp    $0xeec00,%ebx
  801050:	74 32                	je     801084 <fork+0xb9>
  801052:	81 fb ff eb 0e 00    	cmp    $0xeebff,%ebx
  801058:	74 ed                	je     801047 <fork+0x7c>
  80105a:	89 d8                	mov    %ebx,%eax
  80105c:	c1 e8 0a             	shr    $0xa,%eax
  80105f:	8b 04 85 00 d0 7b ef 	mov    -0x10843000(,%eax,4),%eax
  801066:	f7 d0                	not    %eax
  801068:	a8 05                	test   $0x5,%al
  80106a:	75 db                	jne    801047 <fork+0x7c>
  80106c:	8b 04 9d 00 00 40 ef 	mov    -0x10c00000(,%ebx,4),%eax
  801073:	f7 d0                	not    %eax
  801075:	a8 05                	test   $0x5,%al
  801077:	75 ce                	jne    801047 <fork+0x7c>
  801079:	89 da                	mov    %ebx,%edx
  80107b:	89 f0                	mov    %esi,%eax
  80107d:	e8 2a fc ff ff       	call   800cac <duppage>
  801082:	eb c3                	jmp    801047 <fork+0x7c>
  801084:	83 ec 04             	sub    $0x4,%esp
  801087:	6a 07                	push   $0x7
  801089:	68 00 f0 bf ee       	push   $0xeebff000
  80108e:	56                   	push   %esi
  80108f:	e8 d9 fa ff ff       	call   800b6d <sys_page_alloc>
  801094:	83 c4 10             	add    $0x10,%esp
  801097:	85 c0                	test   %eax,%eax
  801099:	78 35                	js     8010d0 <fork+0x105>
  80109b:	a1 08 20 80 00       	mov    0x802008,%eax
  8010a0:	8b 40 64             	mov    0x64(%eax),%eax
  8010a3:	83 ec 08             	sub    $0x8,%esp
  8010a6:	50                   	push   %eax
  8010a7:	56                   	push   %esi
  8010a8:	e8 50 fb ff ff       	call   800bfd <sys_env_set_pgfault_upcall>
  8010ad:	83 c4 10             	add    $0x10,%esp
  8010b0:	85 c0                	test   %eax,%eax
  8010b2:	78 31                	js     8010e5 <fork+0x11a>
  8010b4:	83 ec 08             	sub    $0x8,%esp
  8010b7:	6a 02                	push   $0x2
  8010b9:	56                   	push   %esi
  8010ba:	e8 1b fb ff ff       	call   800bda <sys_env_set_status>
  8010bf:	83 c4 10             	add    $0x10,%esp
  8010c2:	85 c0                	test   %eax,%eax
  8010c4:	78 34                	js     8010fa <fork+0x12f>
  8010c6:	89 f0                	mov    %esi,%eax
  8010c8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8010cb:	5b                   	pop    %ebx
  8010cc:	5e                   	pop    %esi
  8010cd:	5f                   	pop    %edi
  8010ce:	5d                   	pop    %ebp
  8010cf:	c3                   	ret
  8010d0:	50                   	push   %eax
  8010d1:	68 4c 18 80 00       	push   $0x80184c
  8010d6:	68 f3 00 00 00       	push   $0xf3
  8010db:	68 7c 16 80 00       	push   $0x80167c
  8010e0:	e8 41 01 00 00       	call   801226 <_panic>
  8010e5:	50                   	push   %eax
  8010e6:	68 78 18 80 00       	push   $0x801878
  8010eb:	68 f6 00 00 00       	push   $0xf6
  8010f0:	68 7c 16 80 00       	push   $0x80167c
  8010f5:	e8 2c 01 00 00       	call   801226 <_panic>
  8010fa:	50                   	push   %eax
  8010fb:	68 e9 16 80 00       	push   $0x8016e9
  801100:	68 f9 00 00 00       	push   $0xf9
  801105:	68 7c 16 80 00       	push   $0x80167c
  80110a:	e8 17 01 00 00       	call   801226 <_panic>

0080110f <sfork>:
  80110f:	55                   	push   %ebp
  801110:	89 e5                	mov    %esp,%ebp
  801112:	83 ec 0c             	sub    $0xc,%esp
  801115:	68 00 17 80 00       	push   $0x801700
  80111a:	68 02 01 00 00       	push   $0x102
  80111f:	68 7c 16 80 00       	push   $0x80167c
  801124:	e8 fd 00 00 00       	call   801226 <_panic>

00801129 <ipc_recv>:
  801129:	55                   	push   %ebp
  80112a:	89 e5                	mov    %esp,%ebp
  80112c:	56                   	push   %esi
  80112d:	53                   	push   %ebx
  80112e:	8b 75 08             	mov    0x8(%ebp),%esi
  801131:	8b 5d 10             	mov    0x10(%ebp),%ebx
  801134:	83 ec 0c             	sub    $0xc,%esp
  801137:	ff 75 0c             	push   0xc(%ebp)
  80113a:	e8 06 fb ff ff       	call   800c45 <sys_ipc_recv>
  80113f:	83 c4 10             	add    $0x10,%esp
  801142:	85 f6                	test   %esi,%esi
  801144:	74 14                	je     80115a <ipc_recv+0x31>
  801146:	ba 00 00 00 00       	mov    $0x0,%edx
  80114b:	85 c0                	test   %eax,%eax
  80114d:	75 09                	jne    801158 <ipc_recv+0x2f>
  80114f:	8b 15 08 20 80 00    	mov    0x802008,%edx
  801155:	8b 52 74             	mov    0x74(%edx),%edx
  801158:	89 16                	mov    %edx,(%esi)
  80115a:	85 db                	test   %ebx,%ebx
  80115c:	74 25                	je     801183 <ipc_recv+0x5a>
  80115e:	85 c0                	test   %eax,%eax
  801160:	74 0d                	je     80116f <ipc_recv+0x46>
  801162:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  801168:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80116b:	5b                   	pop    %ebx
  80116c:	5e                   	pop    %esi
  80116d:	5d                   	pop    %ebp
  80116e:	c3                   	ret
  80116f:	a1 08 20 80 00       	mov    0x802008,%eax
  801174:	8b 40 78             	mov    0x78(%eax),%eax
  801177:	89 03                	mov    %eax,(%ebx)
  801179:	a1 08 20 80 00       	mov    0x802008,%eax
  80117e:	8b 40 70             	mov    0x70(%eax),%eax
  801181:	eb e5                	jmp    801168 <ipc_recv+0x3f>
  801183:	85 c0                	test   %eax,%eax
  801185:	75 e1                	jne    801168 <ipc_recv+0x3f>
  801187:	eb f0                	jmp    801179 <ipc_recv+0x50>

00801189 <ipc_send>:
  801189:	55                   	push   %ebp
  80118a:	89 e5                	mov    %esp,%ebp
  80118c:	57                   	push   %edi
  80118d:	56                   	push   %esi
  80118e:	53                   	push   %ebx
  80118f:	83 ec 0c             	sub    $0xc,%esp
  801192:	8b 75 0c             	mov    0xc(%ebp),%esi
  801195:	8b 5d 10             	mov    0x10(%ebp),%ebx
  801198:	8b 7d 14             	mov    0x14(%ebp),%edi
  80119b:	85 db                	test   %ebx,%ebx
  80119d:	b8 00 00 c0 ee       	mov    $0xeec00000,%eax
  8011a2:	0f 44 d8             	cmove  %eax,%ebx
  8011a5:	57                   	push   %edi
  8011a6:	53                   	push   %ebx
  8011a7:	56                   	push   %esi
  8011a8:	ff 75 08             	push   0x8(%ebp)
  8011ab:	e8 70 fa ff ff       	call   800c20 <sys_ipc_try_send>
  8011b0:	83 c4 10             	add    $0x10,%esp
  8011b3:	eb 13                	jmp    8011c8 <ipc_send+0x3f>
  8011b5:	e8 8c f9 ff ff       	call   800b46 <sys_yield>
  8011ba:	57                   	push   %edi
  8011bb:	53                   	push   %ebx
  8011bc:	56                   	push   %esi
  8011bd:	ff 75 08             	push   0x8(%ebp)
  8011c0:	e8 5b fa ff ff       	call   800c20 <sys_ipc_try_send>
  8011c5:	83 c4 10             	add    $0x10,%esp
  8011c8:	83 f8 f9             	cmp    $0xfffffff9,%eax
  8011cb:	74 e8                	je     8011b5 <ipc_send+0x2c>
  8011cd:	85 c0                	test   %eax,%eax
  8011cf:	78 08                	js     8011d9 <ipc_send+0x50>
  8011d1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8011d4:	5b                   	pop    %ebx
  8011d5:	5e                   	pop    %esi
  8011d6:	5f                   	pop    %edi
  8011d7:	5d                   	pop    %ebp
  8011d8:	c3                   	ret
  8011d9:	50                   	push   %eax
  8011da:	68 16 17 80 00       	push   $0x801716
  8011df:	6a 3b                	push   $0x3b
  8011e1:	68 23 17 80 00       	push   $0x801723
  8011e6:	e8 3b 00 00 00       	call   801226 <_panic>

008011eb <ipc_find_env>:
  8011eb:	55                   	push   %ebp
  8011ec:	89 e5                	mov    %esp,%ebp
  8011ee:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8011f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8011f6:	89 c2                	mov    %eax,%edx
  8011f8:	c1 e2 07             	shl    $0x7,%edx
  8011fb:	81 c2 00 00 c0 ee    	add    $0xeec00000,%edx
  801201:	8b 52 50             	mov    0x50(%edx),%edx
  801204:	39 ca                	cmp    %ecx,%edx
  801206:	74 11                	je     801219 <ipc_find_env+0x2e>
  801208:	83 c0 01             	add    $0x1,%eax
  80120b:	3d 00 04 00 00       	cmp    $0x400,%eax
  801210:	75 e4                	jne    8011f6 <ipc_find_env+0xb>
  801212:	b8 00 00 00 00       	mov    $0x0,%eax
  801217:	eb 0b                	jmp    801224 <ipc_find_env+0x39>
  801219:	c1 e0 07             	shl    $0x7,%eax
  80121c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801221:	8b 40 48             	mov    0x48(%eax),%eax
  801224:	5d                   	pop    %ebp
  801225:	c3                   	ret

00801226 <_panic>:
  801226:	55                   	push   %ebp
  801227:	89 e5                	mov    %esp,%ebp
  801229:	56                   	push   %esi
  80122a:	53                   	push   %ebx
  80122b:	8d 5d 14             	lea    0x14(%ebp),%ebx
  80122e:	8b 35 00 20 80 00    	mov    0x802000,%esi
  801234:	e8 e9 f8 ff ff       	call   800b22 <sys_getenvid>
  801239:	83 ec 0c             	sub    $0xc,%esp
  80123c:	ff 75 0c             	push   0xc(%ebp)
  80123f:	ff 75 08             	push   0x8(%ebp)
  801242:	56                   	push   %esi
  801243:	50                   	push   %eax
  801244:	68 ac 18 80 00       	push   $0x8018ac
  801249:	e8 a6 ef ff ff       	call   8001f4 <cprintf>
  80124e:	83 c4 18             	add    $0x18,%esp
  801251:	53                   	push   %ebx
  801252:	ff 75 10             	push   0x10(%ebp)
  801255:	e8 49 ef ff ff       	call   8001a3 <vcprintf>
  80125a:	c7 04 24 78 15 80 00 	movl   $0x801578,(%esp)
  801261:	e8 8e ef ff ff       	call   8001f4 <cprintf>
  801266:	83 c4 10             	add    $0x10,%esp
  801269:	cc                   	int3
  80126a:	eb fd                	jmp    801269 <_panic+0x43>

0080126c <set_pgfault_handler>:
  80126c:	55                   	push   %ebp
  80126d:	89 e5                	mov    %esp,%ebp
  80126f:	83 ec 08             	sub    $0x8,%esp
  801272:	83 3d 0c 20 80 00 00 	cmpl   $0x0,0x80200c
  801279:	74 0a                	je     801285 <set_pgfault_handler+0x19>
  80127b:	8b 45 08             	mov    0x8(%ebp),%eax
  80127e:	a3 0c 20 80 00       	mov    %eax,0x80200c
  801283:	c9                   	leave
  801284:	c3                   	ret
  801285:	83 ec 04             	sub    $0x4,%esp
  801288:	6a 07                	push   $0x7
  80128a:	68 00 f0 bf ee       	push   $0xeebff000
  80128f:	6a 00                	push   $0x0
  801291:	e8 d7 f8 ff ff       	call   800b6d <sys_page_alloc>
  801296:	83 c4 10             	add    $0x10,%esp
  801299:	85 c0                	test   %eax,%eax
  80129b:	78 e6                	js     801283 <set_pgfault_handler+0x17>
  80129d:	83 ec 08             	sub    $0x8,%esp
  8012a0:	68 b5 12 80 00       	push   $0x8012b5
  8012a5:	6a 00                	push   $0x0
  8012a7:	e8 51 f9 ff ff       	call   800bfd <sys_env_set_pgfault_upcall>
  8012ac:	83 c4 10             	add    $0x10,%esp
  8012af:	85 c0                	test   %eax,%eax
  8012b1:	79 c8                	jns    80127b <set_pgfault_handler+0xf>
  8012b3:	eb ce                	jmp    801283 <set_pgfault_handler+0x17>

008012b5 <_pgfault_upcall>:
  8012b5:	54                   	push   %esp
  8012b6:	a1 0c 20 80 00       	mov    0x80200c,%eax
  8012bb:	ff d0                	call   *%eax
  8012bd:	83 c4 04             	add    $0x4,%esp
  8012c0:	8b 44 24 28          	mov    0x28(%esp),%eax
  8012c4:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8012c8:	83 eb 04             	sub    $0x4,%ebx
  8012cb:	89 03                	mov    %eax,(%ebx)
  8012cd:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  8012d1:	58                   	pop    %eax
  8012d2:	58                   	pop    %eax
  8012d3:	61                   	popa
  8012d4:	83 c4 04             	add    $0x4,%esp
  8012d7:	9d                   	popf
  8012d8:	5c                   	pop    %esp
  8012d9:	c3                   	ret
  8012da:	66 90                	xchg   %ax,%ax
  8012dc:	66 90                	xchg   %ax,%ax
  8012de:	66 90                	xchg   %ax,%ax

008012e0 <__udivdi3>:
  8012e0:	f3 0f 1e fb          	endbr32
  8012e4:	55                   	push   %ebp
  8012e5:	89 e5                	mov    %esp,%ebp
  8012e7:	57                   	push   %edi
  8012e8:	56                   	push   %esi
  8012e9:	53                   	push   %ebx
  8012ea:	83 ec 1c             	sub    $0x1c,%esp
  8012ed:	8b 7d 08             	mov    0x8(%ebp),%edi
  8012f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012f3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8012f6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  8012f9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  8012fc:	85 c0                	test   %eax,%eax
  8012fe:	75 20                	jne    801320 <__udivdi3+0x40>
  801300:	39 de                	cmp    %ebx,%esi
  801302:	73 54                	jae    801358 <__udivdi3+0x78>
  801304:	89 f8                	mov    %edi,%eax
  801306:	31 ff                	xor    %edi,%edi
  801308:	89 f2                	mov    %esi,%edx
  80130a:	f7 f3                	div    %ebx
  80130c:	89 fa                	mov    %edi,%edx
  80130e:	83 c4 1c             	add    $0x1c,%esp
  801311:	5b                   	pop    %ebx
  801312:	5e                   	pop    %esi
  801313:	5f                   	pop    %edi
  801314:	5d                   	pop    %ebp
  801315:	c3                   	ret
  801316:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80131d:	00 
  80131e:	66 90                	xchg   %ax,%ax
  801320:	39 c6                	cmp    %eax,%esi
  801322:	73 14                	jae    801338 <__udivdi3+0x58>
  801324:	31 ff                	xor    %edi,%edi
  801326:	31 c0                	xor    %eax,%eax
  801328:	89 fa                	mov    %edi,%edx
  80132a:	83 c4 1c             	add    $0x1c,%esp
  80132d:	5b                   	pop    %ebx
  80132e:	5e                   	pop    %esi
  80132f:	5f                   	pop    %edi
  801330:	5d                   	pop    %ebp
  801331:	c3                   	ret
  801332:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801338:	0f bd f8             	bsr    %eax,%edi
  80133b:	83 f7 1f             	xor    $0x1f,%edi
  80133e:	75 48                	jne    801388 <__udivdi3+0xa8>
  801340:	39 f0                	cmp    %esi,%eax
  801342:	72 07                	jb     80134b <__udivdi3+0x6b>
  801344:	31 c0                	xor    %eax,%eax
  801346:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  801349:	72 dd                	jb     801328 <__udivdi3+0x48>
  80134b:	b8 01 00 00 00       	mov    $0x1,%eax
  801350:	eb d6                	jmp    801328 <__udivdi3+0x48>
  801352:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801358:	89 d9                	mov    %ebx,%ecx
  80135a:	85 db                	test   %ebx,%ebx
  80135c:	75 0b                	jne    801369 <__udivdi3+0x89>
  80135e:	b8 01 00 00 00       	mov    $0x1,%eax
  801363:	31 d2                	xor    %edx,%edx
  801365:	f7 f3                	div    %ebx
  801367:	89 c1                	mov    %eax,%ecx
  801369:	31 d2                	xor    %edx,%edx
  80136b:	89 f0                	mov    %esi,%eax
  80136d:	f7 f1                	div    %ecx
  80136f:	89 c6                	mov    %eax,%esi
  801371:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801374:	89 f7                	mov    %esi,%edi
  801376:	f7 f1                	div    %ecx
  801378:	89 fa                	mov    %edi,%edx
  80137a:	83 c4 1c             	add    $0x1c,%esp
  80137d:	5b                   	pop    %ebx
  80137e:	5e                   	pop    %esi
  80137f:	5f                   	pop    %edi
  801380:	5d                   	pop    %ebp
  801381:	c3                   	ret
  801382:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801388:	89 f9                	mov    %edi,%ecx
  80138a:	ba 20 00 00 00       	mov    $0x20,%edx
  80138f:	29 fa                	sub    %edi,%edx
  801391:	d3 e0                	shl    %cl,%eax
  801393:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801396:	89 d1                	mov    %edx,%ecx
  801398:	89 d8                	mov    %ebx,%eax
  80139a:	d3 e8                	shr    %cl,%eax
  80139c:	89 c1                	mov    %eax,%ecx
  80139e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013a1:	09 c1                	or     %eax,%ecx
  8013a3:	89 f0                	mov    %esi,%eax
  8013a5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  8013a8:	89 f9                	mov    %edi,%ecx
  8013aa:	d3 e3                	shl    %cl,%ebx
  8013ac:	89 d1                	mov    %edx,%ecx
  8013ae:	d3 e8                	shr    %cl,%eax
  8013b0:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  8013b3:	89 f9                	mov    %edi,%ecx
  8013b5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8013b8:	d3 e6                	shl    %cl,%esi
  8013ba:	89 d1                	mov    %edx,%ecx
  8013bc:	d3 eb                	shr    %cl,%ebx
  8013be:	09 f3                	or     %esi,%ebx
  8013c0:	89 c6                	mov    %eax,%esi
  8013c2:	89 f2                	mov    %esi,%edx
  8013c4:	89 d8                	mov    %ebx,%eax
  8013c6:	f7 75 e0             	divl   -0x20(%ebp)
  8013c9:	89 d6                	mov    %edx,%esi
  8013cb:	89 c3                	mov    %eax,%ebx
  8013cd:	f7 65 dc             	mull   -0x24(%ebp)
  8013d0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8013d3:	39 d6                	cmp    %edx,%esi
  8013d5:	72 21                	jb     8013f8 <__udivdi3+0x118>
  8013d7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8013da:	89 f9                	mov    %edi,%ecx
  8013dc:	d3 e2                	shl    %cl,%edx
  8013de:	39 c2                	cmp    %eax,%edx
  8013e0:	73 07                	jae    8013e9 <__udivdi3+0x109>
  8013e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8013e5:	39 d6                	cmp    %edx,%esi
  8013e7:	74 0f                	je     8013f8 <__udivdi3+0x118>
  8013e9:	89 d8                	mov    %ebx,%eax
  8013eb:	31 ff                	xor    %edi,%edi
  8013ed:	e9 36 ff ff ff       	jmp    801328 <__udivdi3+0x48>
  8013f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8013f8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8013fb:	31 ff                	xor    %edi,%edi
  8013fd:	e9 26 ff ff ff       	jmp    801328 <__udivdi3+0x48>
  801402:	66 90                	xchg   %ax,%ax
  801404:	66 90                	xchg   %ax,%ax
  801406:	66 90                	xchg   %ax,%ax
  801408:	66 90                	xchg   %ax,%ax
  80140a:	66 90                	xchg   %ax,%ax
  80140c:	66 90                	xchg   %ax,%ax
  80140e:	66 90                	xchg   %ax,%ax

00801410 <__umoddi3>:
  801410:	f3 0f 1e fb          	endbr32
  801414:	55                   	push   %ebp
  801415:	89 e5                	mov    %esp,%ebp
  801417:	57                   	push   %edi
  801418:	56                   	push   %esi
  801419:	53                   	push   %ebx
  80141a:	83 ec 2c             	sub    $0x2c,%esp
  80141d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  801420:	8b 45 14             	mov    0x14(%ebp),%eax
  801423:	8b 75 08             	mov    0x8(%ebp),%esi
  801426:	8b 7d 10             	mov    0x10(%ebp),%edi
  801429:	89 da                	mov    %ebx,%edx
  80142b:	85 c0                	test   %eax,%eax
  80142d:	75 19                	jne    801448 <__umoddi3+0x38>
  80142f:	39 fb                	cmp    %edi,%ebx
  801431:	73 5d                	jae    801490 <__umoddi3+0x80>
  801433:	89 f0                	mov    %esi,%eax
  801435:	f7 f7                	div    %edi
  801437:	89 d0                	mov    %edx,%eax
  801439:	31 d2                	xor    %edx,%edx
  80143b:	83 c4 2c             	add    $0x2c,%esp
  80143e:	5b                   	pop    %ebx
  80143f:	5e                   	pop    %esi
  801440:	5f                   	pop    %edi
  801441:	5d                   	pop    %ebp
  801442:	c3                   	ret
  801443:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801448:	89 75 e0             	mov    %esi,-0x20(%ebp)
  80144b:	39 c3                	cmp    %eax,%ebx
  80144d:	73 11                	jae    801460 <__umoddi3+0x50>
  80144f:	89 f0                	mov    %esi,%eax
  801451:	83 c4 2c             	add    $0x2c,%esp
  801454:	5b                   	pop    %ebx
  801455:	5e                   	pop    %esi
  801456:	5f                   	pop    %edi
  801457:	5d                   	pop    %ebp
  801458:	c3                   	ret
  801459:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  801460:	0f bd c8             	bsr    %eax,%ecx
  801463:	83 f1 1f             	xor    $0x1f,%ecx
  801466:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  801469:	75 45                	jne    8014b0 <__umoddi3+0xa0>
  80146b:	39 d8                	cmp    %ebx,%eax
  80146d:	0f 82 d5 00 00 00    	jb     801548 <__umoddi3+0x138>
  801473:	39 fe                	cmp    %edi,%esi
  801475:	0f 83 cd 00 00 00    	jae    801548 <__umoddi3+0x138>
  80147b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80147e:	83 c4 2c             	add    $0x2c,%esp
  801481:	5b                   	pop    %ebx
  801482:	5e                   	pop    %esi
  801483:	5f                   	pop    %edi
  801484:	5d                   	pop    %ebp
  801485:	c3                   	ret
  801486:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80148d:	00 
  80148e:	66 90                	xchg   %ax,%ax
  801490:	89 f9                	mov    %edi,%ecx
  801492:	85 ff                	test   %edi,%edi
  801494:	75 0b                	jne    8014a1 <__umoddi3+0x91>
  801496:	b8 01 00 00 00       	mov    $0x1,%eax
  80149b:	31 d2                	xor    %edx,%edx
  80149d:	f7 f7                	div    %edi
  80149f:	89 c1                	mov    %eax,%ecx
  8014a1:	89 d8                	mov    %ebx,%eax
  8014a3:	31 d2                	xor    %edx,%edx
  8014a5:	f7 f1                	div    %ecx
  8014a7:	89 f0                	mov    %esi,%eax
  8014a9:	f7 f1                	div    %ecx
  8014ab:	eb 8a                	jmp    801437 <__umoddi3+0x27>
  8014ad:	8d 76 00             	lea    0x0(%esi),%esi
  8014b0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8014b3:	ba 20 00 00 00       	mov    $0x20,%edx
  8014b8:	29 ca                	sub    %ecx,%edx
  8014ba:	d3 e0                	shl    %cl,%eax
  8014bc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8014bf:	89 d1                	mov    %edx,%ecx
  8014c1:	89 f8                	mov    %edi,%eax
  8014c3:	d3 e8                	shr    %cl,%eax
  8014c5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  8014c8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014cc:	89 c2                	mov    %eax,%edx
  8014ce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8014d1:	d3 e7                	shl    %cl,%edi
  8014d3:	09 c2                	or     %eax,%edx
  8014d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014d8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  8014db:	89 f7                	mov    %esi,%edi
  8014dd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8014e0:	89 da                	mov    %ebx,%edx
  8014e2:	89 c1                	mov    %eax,%ecx
  8014e4:	d3 ea                	shr    %cl,%edx
  8014e6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014ea:	d3 e3                	shl    %cl,%ebx
  8014ec:	89 c1                	mov    %eax,%ecx
  8014ee:	d3 ef                	shr    %cl,%edi
  8014f0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  8014f4:	89 f8                	mov    %edi,%eax
  8014f6:	d3 e6                	shl    %cl,%esi
  8014f8:	09 d8                	or     %ebx,%eax
  8014fa:	f7 75 dc             	divl   -0x24(%ebp)
  8014fd:	89 d3                	mov    %edx,%ebx
  8014ff:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  801502:	89 f7                	mov    %esi,%edi
  801504:	f7 65 d8             	mull   -0x28(%ebp)
  801507:	89 c6                	mov    %eax,%esi
  801509:	89 d1                	mov    %edx,%ecx
  80150b:	39 d3                	cmp    %edx,%ebx
  80150d:	72 06                	jb     801515 <__umoddi3+0x105>
  80150f:	75 0e                	jne    80151f <__umoddi3+0x10f>
  801511:	39 c7                	cmp    %eax,%edi
  801513:	73 0a                	jae    80151f <__umoddi3+0x10f>
  801515:	2b 45 d8             	sub    -0x28(%ebp),%eax
  801518:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  80151b:	89 d1                	mov    %edx,%ecx
  80151d:	89 c6                	mov    %eax,%esi
  80151f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801522:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801525:	29 f0                	sub    %esi,%eax
  801527:	19 cb                	sbb    %ecx,%ebx
  801529:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80152d:	89 da                	mov    %ebx,%edx
  80152f:	d3 e2                	shl    %cl,%edx
  801531:	89 f9                	mov    %edi,%ecx
  801533:	d3 e8                	shr    %cl,%eax
  801535:	d3 eb                	shr    %cl,%ebx
  801537:	09 d0                	or     %edx,%eax
  801539:	89 da                	mov    %ebx,%edx
  80153b:	83 c4 2c             	add    $0x2c,%esp
  80153e:	5b                   	pop    %ebx
  80153f:	5e                   	pop    %esi
  801540:	5f                   	pop    %edi
  801541:	5d                   	pop    %ebp
  801542:	c3                   	ret
  801543:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801548:	89 da                	mov    %ebx,%edx
  80154a:	29 fe                	sub    %edi,%esi
  80154c:	19 c2                	sbb    %eax,%edx
  80154e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801551:	e9 25 ff ff ff       	jmp    80147b <__umoddi3+0x6b>
