
obj/user/dumbfork:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 9a 01 00 00       	call   8001cb <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <duppage>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	56                   	push   %esi
  800037:	53                   	push   %ebx
  800038:	8b 75 08             	mov    0x8(%ebp),%esi
  80003b:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	6a 07                	push   $0x7
  800043:	53                   	push   %ebx
  800044:	56                   	push   %esi
  800045:	e8 31 0c 00 00       	call   800c7b <sys_page_alloc>
  80004a:	83 c4 10             	add    $0x10,%esp
  80004d:	85 c0                	test   %eax,%eax
  80004f:	78 4a                	js     80009b <duppage+0x68>
  800051:	83 ec 0c             	sub    $0xc,%esp
  800054:	6a 07                	push   $0x7
  800056:	68 00 00 40 00       	push   $0x400000
  80005b:	6a 00                	push   $0x0
  80005d:	53                   	push   %ebx
  80005e:	56                   	push   %esi
  80005f:	e8 3b 0c 00 00       	call   800c9f <sys_page_map>
  800064:	83 c4 20             	add    $0x20,%esp
  800067:	85 c0                	test   %eax,%eax
  800069:	78 42                	js     8000ad <duppage+0x7a>
  80006b:	83 ec 04             	sub    $0x4,%esp
  80006e:	68 00 10 00 00       	push   $0x1000
  800073:	53                   	push   %ebx
  800074:	68 00 00 40 00       	push   $0x400000
  800079:	e8 53 09 00 00       	call   8009d1 <memmove>
  80007e:	83 c4 08             	add    $0x8,%esp
  800081:	68 00 00 40 00       	push   $0x400000
  800086:	6a 00                	push   $0x0
  800088:	e8 38 0c 00 00       	call   800cc5 <sys_page_unmap>
  80008d:	83 c4 10             	add    $0x10,%esp
  800090:	85 c0                	test   %eax,%eax
  800092:	78 2b                	js     8000bf <duppage+0x8c>
  800094:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800097:	5b                   	pop    %ebx
  800098:	5e                   	pop    %esi
  800099:	5d                   	pop    %ebp
  80009a:	c3                   	ret
  80009b:	50                   	push   %eax
  80009c:	68 40 10 80 00       	push   $0x801040
  8000a1:	6a 20                	push   $0x20
  8000a3:	68 53 10 80 00       	push   $0x801053
  8000a8:	e8 7a 01 00 00       	call   800227 <_panic>
  8000ad:	50                   	push   %eax
  8000ae:	68 63 10 80 00       	push   $0x801063
  8000b3:	6a 22                	push   $0x22
  8000b5:	68 53 10 80 00       	push   $0x801053
  8000ba:	e8 68 01 00 00       	call   800227 <_panic>
  8000bf:	50                   	push   %eax
  8000c0:	68 74 10 80 00       	push   $0x801074
  8000c5:	6a 25                	push   $0x25
  8000c7:	68 53 10 80 00       	push   $0x801053
  8000cc:	e8 56 01 00 00       	call   800227 <_panic>

008000d1 <dumbfork>:
  8000d1:	55                   	push   %ebp
  8000d2:	89 e5                	mov    %esp,%ebp
  8000d4:	53                   	push   %ebx
  8000d5:	83 ec 14             	sub    $0x14,%esp
  8000d8:	b8 07 00 00 00       	mov    $0x7,%eax
  8000dd:	cd 30                	int    $0x30
  8000df:	89 c3                	mov    %eax,%ebx
  8000e1:	85 c0                	test   %eax,%eax
  8000e3:	78 20                	js     800105 <dumbfork+0x34>
  8000e5:	ba 00 00 80 00       	mov    $0x800000,%edx
  8000ea:	75 41                	jne    80012d <dumbfork+0x5c>
  8000ec:	e8 3f 0b 00 00       	call   800c30 <sys_getenvid>
  8000f1:	25 ff 03 00 00       	and    $0x3ff,%eax
  8000f6:	c1 e0 07             	shl    $0x7,%eax
  8000f9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000fe:	a3 04 20 80 00       	mov    %eax,0x802004
  800103:	eb 57                	jmp    80015c <dumbfork+0x8b>
  800105:	50                   	push   %eax
  800106:	68 87 10 80 00       	push   $0x801087
  80010b:	6a 37                	push   $0x37
  80010d:	68 53 10 80 00       	push   $0x801053
  800112:	e8 10 01 00 00       	call   800227 <_panic>
  800117:	83 ec 08             	sub    $0x8,%esp
  80011a:	52                   	push   %edx
  80011b:	53                   	push   %ebx
  80011c:	e8 12 ff ff ff       	call   800033 <duppage>
  800121:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800124:	8d 90 00 10 00 00    	lea    0x1000(%eax),%edx
  80012a:	83 c4 10             	add    $0x10,%esp
  80012d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800130:	81 fa 08 20 80 00    	cmp    $0x802008,%edx
  800136:	72 df                	jb     800117 <dumbfork+0x46>
  800138:	83 ec 08             	sub    $0x8,%esp
  80013b:	8d 45 f4             	lea    -0xc(%ebp),%eax
  80013e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800143:	50                   	push   %eax
  800144:	53                   	push   %ebx
  800145:	e8 e9 fe ff ff       	call   800033 <duppage>
  80014a:	83 c4 08             	add    $0x8,%esp
  80014d:	6a 02                	push   $0x2
  80014f:	53                   	push   %ebx
  800150:	e8 93 0b 00 00       	call   800ce8 <sys_env_set_status>
  800155:	83 c4 10             	add    $0x10,%esp
  800158:	85 c0                	test   %eax,%eax
  80015a:	78 07                	js     800163 <dumbfork+0x92>
  80015c:	89 d8                	mov    %ebx,%eax
  80015e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800161:	c9                   	leave
  800162:	c3                   	ret
  800163:	50                   	push   %eax
  800164:	68 97 10 80 00       	push   $0x801097
  800169:	6a 4c                	push   $0x4c
  80016b:	68 53 10 80 00       	push   $0x801053
  800170:	e8 b2 00 00 00       	call   800227 <_panic>

00800175 <umain>:
  800175:	55                   	push   %ebp
  800176:	89 e5                	mov    %esp,%ebp
  800178:	57                   	push   %edi
  800179:	56                   	push   %esi
  80017a:	53                   	push   %ebx
  80017b:	83 ec 0c             	sub    $0xc,%esp
  80017e:	e8 4e ff ff ff       	call   8000d1 <dumbfork>
  800183:	89 c6                	mov    %eax,%esi
  800185:	85 c0                	test   %eax,%eax
  800187:	bf ae 10 80 00       	mov    $0x8010ae,%edi
  80018c:	b8 b5 10 80 00       	mov    $0x8010b5,%eax
  800191:	0f 44 f8             	cmove  %eax,%edi
  800194:	bb 00 00 00 00       	mov    $0x0,%ebx
  800199:	eb 1f                	jmp    8001ba <umain+0x45>
  80019b:	83 fb 13             	cmp    $0x13,%ebx
  80019e:	7f 23                	jg     8001c3 <umain+0x4e>
  8001a0:	83 ec 04             	sub    $0x4,%esp
  8001a3:	57                   	push   %edi
  8001a4:	53                   	push   %ebx
  8001a5:	68 bb 10 80 00       	push   $0x8010bb
  8001aa:	e8 53 01 00 00       	call   800302 <cprintf>
  8001af:	e8 a0 0a 00 00       	call   800c54 <sys_yield>
  8001b4:	83 c3 01             	add    $0x1,%ebx
  8001b7:	83 c4 10             	add    $0x10,%esp
  8001ba:	85 f6                	test   %esi,%esi
  8001bc:	74 dd                	je     80019b <umain+0x26>
  8001be:	83 fb 09             	cmp    $0x9,%ebx
  8001c1:	7e dd                	jle    8001a0 <umain+0x2b>
  8001c3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001c6:	5b                   	pop    %ebx
  8001c7:	5e                   	pop    %esi
  8001c8:	5f                   	pop    %edi
  8001c9:	5d                   	pop    %ebp
  8001ca:	c3                   	ret

008001cb <libmain>:
  8001cb:	55                   	push   %ebp
  8001cc:	89 e5                	mov    %esp,%ebp
  8001ce:	56                   	push   %esi
  8001cf:	53                   	push   %ebx
  8001d0:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8001d3:	8b 75 0c             	mov    0xc(%ebp),%esi
  8001d6:	e8 55 0a 00 00       	call   800c30 <sys_getenvid>
  8001db:	85 c0                	test   %eax,%eax
  8001dd:	78 12                	js     8001f1 <libmain+0x26>
  8001df:	25 ff 03 00 00       	and    $0x3ff,%eax
  8001e4:	c1 e0 07             	shl    $0x7,%eax
  8001e7:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001ec:	a3 04 20 80 00       	mov    %eax,0x802004
  8001f1:	85 db                	test   %ebx,%ebx
  8001f3:	7e 07                	jle    8001fc <libmain+0x31>
  8001f5:	8b 06                	mov    (%esi),%eax
  8001f7:	a3 00 20 80 00       	mov    %eax,0x802000
  8001fc:	83 ec 08             	sub    $0x8,%esp
  8001ff:	56                   	push   %esi
  800200:	53                   	push   %ebx
  800201:	e8 6f ff ff ff       	call   800175 <umain>
  800206:	e8 0a 00 00 00       	call   800215 <exit>
  80020b:	83 c4 10             	add    $0x10,%esp
  80020e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800211:	5b                   	pop    %ebx
  800212:	5e                   	pop    %esi
  800213:	5d                   	pop    %ebp
  800214:	c3                   	ret

00800215 <exit>:
  800215:	55                   	push   %ebp
  800216:	89 e5                	mov    %esp,%ebp
  800218:	83 ec 14             	sub    $0x14,%esp
  80021b:	6a 00                	push   $0x0
  80021d:	e8 ec 09 00 00       	call   800c0e <sys_env_destroy>
  800222:	83 c4 10             	add    $0x10,%esp
  800225:	c9                   	leave
  800226:	c3                   	ret

00800227 <_panic>:
  800227:	55                   	push   %ebp
  800228:	89 e5                	mov    %esp,%ebp
  80022a:	56                   	push   %esi
  80022b:	53                   	push   %ebx
  80022c:	8d 5d 14             	lea    0x14(%ebp),%ebx
  80022f:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800235:	e8 f6 09 00 00       	call   800c30 <sys_getenvid>
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	ff 75 0c             	push   0xc(%ebp)
  800240:	ff 75 08             	push   0x8(%ebp)
  800243:	56                   	push   %esi
  800244:	50                   	push   %eax
  800245:	68 bc 11 80 00       	push   $0x8011bc
  80024a:	e8 b3 00 00 00       	call   800302 <cprintf>
  80024f:	83 c4 18             	add    $0x18,%esp
  800252:	53                   	push   %ebx
  800253:	ff 75 10             	push   0x10(%ebp)
  800256:	e8 56 00 00 00       	call   8002b1 <vcprintf>
  80025b:	c7 04 24 cb 10 80 00 	movl   $0x8010cb,(%esp)
  800262:	e8 9b 00 00 00       	call   800302 <cprintf>
  800267:	83 c4 10             	add    $0x10,%esp
  80026a:	cc                   	int3
  80026b:	eb fd                	jmp    80026a <_panic+0x43>

0080026d <putch>:
  80026d:	55                   	push   %ebp
  80026e:	89 e5                	mov    %esp,%ebp
  800270:	53                   	push   %ebx
  800271:	83 ec 04             	sub    $0x4,%esp
  800274:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800277:	8b 13                	mov    (%ebx),%edx
  800279:	8d 42 01             	lea    0x1(%edx),%eax
  80027c:	89 03                	mov    %eax,(%ebx)
  80027e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800281:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800285:	3d ff 00 00 00       	cmp    $0xff,%eax
  80028a:	74 09                	je     800295 <putch+0x28>
  80028c:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800290:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800293:	c9                   	leave
  800294:	c3                   	ret
  800295:	83 ec 08             	sub    $0x8,%esp
  800298:	68 ff 00 00 00       	push   $0xff
  80029d:	8d 43 08             	lea    0x8(%ebx),%eax
  8002a0:	50                   	push   %eax
  8002a1:	e8 1e 09 00 00       	call   800bc4 <sys_cputs>
  8002a6:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8002ac:	83 c4 10             	add    $0x10,%esp
  8002af:	eb db                	jmp    80028c <putch+0x1f>

008002b1 <vcprintf>:
  8002b1:	55                   	push   %ebp
  8002b2:	89 e5                	mov    %esp,%ebp
  8002b4:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8002ba:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8002c1:	00 00 00 
  8002c4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8002cb:	00 00 00 
  8002ce:	ff 75 0c             	push   0xc(%ebp)
  8002d1:	ff 75 08             	push   0x8(%ebp)
  8002d4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8002da:	50                   	push   %eax
  8002db:	68 6d 02 80 00       	push   $0x80026d
  8002e0:	e8 74 01 00 00       	call   800459 <vprintfmt>
  8002e5:	83 c4 08             	add    $0x8,%esp
  8002e8:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8002ee:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8002f4:	50                   	push   %eax
  8002f5:	e8 ca 08 00 00       	call   800bc4 <sys_cputs>
  8002fa:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800300:	c9                   	leave
  800301:	c3                   	ret

00800302 <cprintf>:
  800302:	55                   	push   %ebp
  800303:	89 e5                	mov    %esp,%ebp
  800305:	83 ec 10             	sub    $0x10,%esp
  800308:	8d 45 0c             	lea    0xc(%ebp),%eax
  80030b:	50                   	push   %eax
  80030c:	ff 75 08             	push   0x8(%ebp)
  80030f:	e8 9d ff ff ff       	call   8002b1 <vcprintf>
  800314:	c9                   	leave
  800315:	c3                   	ret

00800316 <printnum>:
  800316:	55                   	push   %ebp
  800317:	89 e5                	mov    %esp,%ebp
  800319:	57                   	push   %edi
  80031a:	56                   	push   %esi
  80031b:	53                   	push   %ebx
  80031c:	83 ec 1c             	sub    $0x1c,%esp
  80031f:	89 c7                	mov    %eax,%edi
  800321:	89 d6                	mov    %edx,%esi
  800323:	8b 45 08             	mov    0x8(%ebp),%eax
  800326:	8b 55 0c             	mov    0xc(%ebp),%edx
  800329:	89 d1                	mov    %edx,%ecx
  80032b:	89 c2                	mov    %eax,%edx
  80032d:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800330:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800333:	8b 45 10             	mov    0x10(%ebp),%eax
  800336:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800339:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80033c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800343:	39 c2                	cmp    %eax,%edx
  800345:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800348:	72 3e                	jb     800388 <printnum+0x72>
  80034a:	83 ec 0c             	sub    $0xc,%esp
  80034d:	ff 75 18             	push   0x18(%ebp)
  800350:	83 eb 01             	sub    $0x1,%ebx
  800353:	53                   	push   %ebx
  800354:	50                   	push   %eax
  800355:	83 ec 08             	sub    $0x8,%esp
  800358:	ff 75 e4             	push   -0x1c(%ebp)
  80035b:	ff 75 e0             	push   -0x20(%ebp)
  80035e:	ff 75 dc             	push   -0x24(%ebp)
  800361:	ff 75 d8             	push   -0x28(%ebp)
  800364:	e8 57 0a 00 00       	call   800dc0 <__udivdi3>
  800369:	83 c4 18             	add    $0x18,%esp
  80036c:	52                   	push   %edx
  80036d:	50                   	push   %eax
  80036e:	89 f2                	mov    %esi,%edx
  800370:	89 f8                	mov    %edi,%eax
  800372:	e8 9f ff ff ff       	call   800316 <printnum>
  800377:	83 c4 20             	add    $0x20,%esp
  80037a:	eb 13                	jmp    80038f <printnum+0x79>
  80037c:	83 ec 08             	sub    $0x8,%esp
  80037f:	56                   	push   %esi
  800380:	ff 75 18             	push   0x18(%ebp)
  800383:	ff d7                	call   *%edi
  800385:	83 c4 10             	add    $0x10,%esp
  800388:	83 eb 01             	sub    $0x1,%ebx
  80038b:	85 db                	test   %ebx,%ebx
  80038d:	7f ed                	jg     80037c <printnum+0x66>
  80038f:	83 ec 08             	sub    $0x8,%esp
  800392:	56                   	push   %esi
  800393:	83 ec 04             	sub    $0x4,%esp
  800396:	ff 75 e4             	push   -0x1c(%ebp)
  800399:	ff 75 e0             	push   -0x20(%ebp)
  80039c:	ff 75 dc             	push   -0x24(%ebp)
  80039f:	ff 75 d8             	push   -0x28(%ebp)
  8003a2:	e8 49 0b 00 00       	call   800ef0 <__umoddi3>
  8003a7:	83 c4 14             	add    $0x14,%esp
  8003aa:	0f be 80 d7 10 80 00 	movsbl 0x8010d7(%eax),%eax
  8003b1:	50                   	push   %eax
  8003b2:	ff d7                	call   *%edi
  8003b4:	83 c4 10             	add    $0x10,%esp
  8003b7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ba:	5b                   	pop    %ebx
  8003bb:	5e                   	pop    %esi
  8003bc:	5f                   	pop    %edi
  8003bd:	5d                   	pop    %ebp
  8003be:	c3                   	ret

008003bf <getuint>:
  8003bf:	83 fa 01             	cmp    $0x1,%edx
  8003c2:	7f 13                	jg     8003d7 <getuint+0x18>
  8003c4:	85 d2                	test   %edx,%edx
  8003c6:	74 1c                	je     8003e4 <getuint+0x25>
  8003c8:	8b 10                	mov    (%eax),%edx
  8003ca:	8d 4a 04             	lea    0x4(%edx),%ecx
  8003cd:	89 08                	mov    %ecx,(%eax)
  8003cf:	8b 02                	mov    (%edx),%eax
  8003d1:	ba 00 00 00 00       	mov    $0x0,%edx
  8003d6:	c3                   	ret
  8003d7:	8b 10                	mov    (%eax),%edx
  8003d9:	8d 4a 08             	lea    0x8(%edx),%ecx
  8003dc:	89 08                	mov    %ecx,(%eax)
  8003de:	8b 02                	mov    (%edx),%eax
  8003e0:	8b 52 04             	mov    0x4(%edx),%edx
  8003e3:	c3                   	ret
  8003e4:	8b 10                	mov    (%eax),%edx
  8003e6:	8d 4a 04             	lea    0x4(%edx),%ecx
  8003e9:	89 08                	mov    %ecx,(%eax)
  8003eb:	8b 02                	mov    (%edx),%eax
  8003ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8003f2:	c3                   	ret

008003f3 <getint>:
  8003f3:	83 fa 01             	cmp    $0x1,%edx
  8003f6:	7f 0f                	jg     800407 <getint+0x14>
  8003f8:	85 d2                	test   %edx,%edx
  8003fa:	74 18                	je     800414 <getint+0x21>
  8003fc:	8b 10                	mov    (%eax),%edx
  8003fe:	8d 4a 04             	lea    0x4(%edx),%ecx
  800401:	89 08                	mov    %ecx,(%eax)
  800403:	8b 02                	mov    (%edx),%eax
  800405:	99                   	cltd
  800406:	c3                   	ret
  800407:	8b 10                	mov    (%eax),%edx
  800409:	8d 4a 08             	lea    0x8(%edx),%ecx
  80040c:	89 08                	mov    %ecx,(%eax)
  80040e:	8b 02                	mov    (%edx),%eax
  800410:	8b 52 04             	mov    0x4(%edx),%edx
  800413:	c3                   	ret
  800414:	8b 10                	mov    (%eax),%edx
  800416:	8d 4a 04             	lea    0x4(%edx),%ecx
  800419:	89 08                	mov    %ecx,(%eax)
  80041b:	8b 02                	mov    (%edx),%eax
  80041d:	99                   	cltd
  80041e:	c3                   	ret

0080041f <sprintputch>:
  80041f:	55                   	push   %ebp
  800420:	89 e5                	mov    %esp,%ebp
  800422:	8b 45 0c             	mov    0xc(%ebp),%eax
  800425:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800429:	8b 10                	mov    (%eax),%edx
  80042b:	3b 50 04             	cmp    0x4(%eax),%edx
  80042e:	73 0a                	jae    80043a <sprintputch+0x1b>
  800430:	8d 4a 01             	lea    0x1(%edx),%ecx
  800433:	89 08                	mov    %ecx,(%eax)
  800435:	8b 45 08             	mov    0x8(%ebp),%eax
  800438:	88 02                	mov    %al,(%edx)
  80043a:	5d                   	pop    %ebp
  80043b:	c3                   	ret

0080043c <printfmt>:
  80043c:	55                   	push   %ebp
  80043d:	89 e5                	mov    %esp,%ebp
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	8d 45 14             	lea    0x14(%ebp),%eax
  800445:	50                   	push   %eax
  800446:	ff 75 10             	push   0x10(%ebp)
  800449:	ff 75 0c             	push   0xc(%ebp)
  80044c:	ff 75 08             	push   0x8(%ebp)
  80044f:	e8 05 00 00 00       	call   800459 <vprintfmt>
  800454:	83 c4 10             	add    $0x10,%esp
  800457:	c9                   	leave
  800458:	c3                   	ret

00800459 <vprintfmt>:
  800459:	55                   	push   %ebp
  80045a:	89 e5                	mov    %esp,%ebp
  80045c:	57                   	push   %edi
  80045d:	56                   	push   %esi
  80045e:	53                   	push   %ebx
  80045f:	83 ec 2c             	sub    $0x2c,%esp
  800462:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800465:	8b 75 0c             	mov    0xc(%ebp),%esi
  800468:	8b 7d 10             	mov    0x10(%ebp),%edi
  80046b:	eb 0a                	jmp    800477 <vprintfmt+0x1e>
  80046d:	83 ec 08             	sub    $0x8,%esp
  800470:	56                   	push   %esi
  800471:	50                   	push   %eax
  800472:	ff d3                	call   *%ebx
  800474:	83 c4 10             	add    $0x10,%esp
  800477:	83 c7 01             	add    $0x1,%edi
  80047a:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80047e:	83 f8 25             	cmp    $0x25,%eax
  800481:	74 0c                	je     80048f <vprintfmt+0x36>
  800483:	85 c0                	test   %eax,%eax
  800485:	75 e6                	jne    80046d <vprintfmt+0x14>
  800487:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80048a:	5b                   	pop    %ebx
  80048b:	5e                   	pop    %esi
  80048c:	5f                   	pop    %edi
  80048d:	5d                   	pop    %ebp
  80048e:	c3                   	ret
  80048f:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800493:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80049a:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8004a1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8004a8:	b9 00 00 00 00       	mov    $0x0,%ecx
  8004ad:	8d 47 01             	lea    0x1(%edi),%eax
  8004b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8004b3:	0f b6 17             	movzbl (%edi),%edx
  8004b6:	8d 42 dd             	lea    -0x23(%edx),%eax
  8004b9:	3c 55                	cmp    $0x55,%al
  8004bb:	0f 87 c3 02 00 00    	ja     800784 <vprintfmt+0x32b>
  8004c1:	0f b6 c0             	movzbl %al,%eax
  8004c4:	ff 24 85 e0 11 80 00 	jmp    *0x8011e0(,%eax,4)
  8004cb:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004ce:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8004d2:	eb d9                	jmp    8004ad <vprintfmt+0x54>
  8004d4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004d7:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8004db:	eb d0                	jmp    8004ad <vprintfmt+0x54>
  8004dd:	0f b6 d2             	movzbl %dl,%edx
  8004e0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8004e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8004e8:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8004eb:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8004ee:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8004f2:	0f be 17             	movsbl (%edi),%edx
  8004f5:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8004f8:	83 f9 09             	cmp    $0x9,%ecx
  8004fb:	77 52                	ja     80054f <vprintfmt+0xf6>
  8004fd:	83 c7 01             	add    $0x1,%edi
  800500:	eb e9                	jmp    8004eb <vprintfmt+0x92>
  800502:	8b 45 14             	mov    0x14(%ebp),%eax
  800505:	8d 50 04             	lea    0x4(%eax),%edx
  800508:	89 55 14             	mov    %edx,0x14(%ebp)
  80050b:	8b 00                	mov    (%eax),%eax
  80050d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800510:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800513:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800517:	79 94                	jns    8004ad <vprintfmt+0x54>
  800519:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80051c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80051f:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800526:	eb 85                	jmp    8004ad <vprintfmt+0x54>
  800528:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80052b:	85 d2                	test   %edx,%edx
  80052d:	b8 00 00 00 00       	mov    $0x0,%eax
  800532:	0f 49 c2             	cmovns %edx,%eax
  800535:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800538:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80053b:	e9 6d ff ff ff       	jmp    8004ad <vprintfmt+0x54>
  800540:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800543:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80054a:	e9 5e ff ff ff       	jmp    8004ad <vprintfmt+0x54>
  80054f:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800552:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800555:	eb bc                	jmp    800513 <vprintfmt+0xba>
  800557:	83 c1 01             	add    $0x1,%ecx
  80055a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80055d:	e9 4b ff ff ff       	jmp    8004ad <vprintfmt+0x54>
  800562:	8b 45 14             	mov    0x14(%ebp),%eax
  800565:	8d 50 04             	lea    0x4(%eax),%edx
  800568:	89 55 14             	mov    %edx,0x14(%ebp)
  80056b:	83 ec 08             	sub    $0x8,%esp
  80056e:	56                   	push   %esi
  80056f:	ff 30                	push   (%eax)
  800571:	ff d3                	call   *%ebx
  800573:	83 c4 10             	add    $0x10,%esp
  800576:	e9 a0 01 00 00       	jmp    80071b <vprintfmt+0x2c2>
  80057b:	8b 45 14             	mov    0x14(%ebp),%eax
  80057e:	8d 50 04             	lea    0x4(%eax),%edx
  800581:	89 55 14             	mov    %edx,0x14(%ebp)
  800584:	8b 10                	mov    (%eax),%edx
  800586:	89 d0                	mov    %edx,%eax
  800588:	f7 d8                	neg    %eax
  80058a:	0f 48 c2             	cmovs  %edx,%eax
  80058d:	83 f8 08             	cmp    $0x8,%eax
  800590:	7f 20                	jg     8005b2 <vprintfmt+0x159>
  800592:	8b 14 85 40 13 80 00 	mov    0x801340(,%eax,4),%edx
  800599:	85 d2                	test   %edx,%edx
  80059b:	74 15                	je     8005b2 <vprintfmt+0x159>
  80059d:	52                   	push   %edx
  80059e:	68 f8 10 80 00       	push   $0x8010f8
  8005a3:	56                   	push   %esi
  8005a4:	53                   	push   %ebx
  8005a5:	e8 92 fe ff ff       	call   80043c <printfmt>
  8005aa:	83 c4 10             	add    $0x10,%esp
  8005ad:	e9 69 01 00 00       	jmp    80071b <vprintfmt+0x2c2>
  8005b2:	50                   	push   %eax
  8005b3:	68 ef 10 80 00       	push   $0x8010ef
  8005b8:	56                   	push   %esi
  8005b9:	53                   	push   %ebx
  8005ba:	e8 7d fe ff ff       	call   80043c <printfmt>
  8005bf:	83 c4 10             	add    $0x10,%esp
  8005c2:	e9 54 01 00 00       	jmp    80071b <vprintfmt+0x2c2>
  8005c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8005ca:	8d 50 04             	lea    0x4(%eax),%edx
  8005cd:	89 55 14             	mov    %edx,0x14(%ebp)
  8005d0:	8b 08                	mov    (%eax),%ecx
  8005d2:	85 c9                	test   %ecx,%ecx
  8005d4:	b8 e8 10 80 00       	mov    $0x8010e8,%eax
  8005d9:	0f 45 c1             	cmovne %ecx,%eax
  8005dc:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8005df:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005e3:	7e 06                	jle    8005eb <vprintfmt+0x192>
  8005e5:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8005e9:	75 0b                	jne    8005f6 <vprintfmt+0x19d>
  8005eb:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8005ee:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8005f1:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8005f4:	eb 5c                	jmp    800652 <vprintfmt+0x1f9>
  8005f6:	83 ec 08             	sub    $0x8,%esp
  8005f9:	ff 75 d0             	push   -0x30(%ebp)
  8005fc:	ff 75 cc             	push   -0x34(%ebp)
  8005ff:	e8 20 02 00 00       	call   800824 <strnlen>
  800604:	89 c2                	mov    %eax,%edx
  800606:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800609:	29 d0                	sub    %edx,%eax
  80060b:	83 c4 10             	add    $0x10,%esp
  80060e:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800612:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800615:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800618:	89 c3                	mov    %eax,%ebx
  80061a:	eb 0e                	jmp    80062a <vprintfmt+0x1d1>
  80061c:	83 ec 08             	sub    $0x8,%esp
  80061f:	56                   	push   %esi
  800620:	57                   	push   %edi
  800621:	ff 55 08             	call   *0x8(%ebp)
  800624:	83 eb 01             	sub    $0x1,%ebx
  800627:	83 c4 10             	add    $0x10,%esp
  80062a:	85 db                	test   %ebx,%ebx
  80062c:	7f ee                	jg     80061c <vprintfmt+0x1c3>
  80062e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800631:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800634:	85 c0                	test   %eax,%eax
  800636:	ba 00 00 00 00       	mov    $0x0,%edx
  80063b:	0f 49 d0             	cmovns %eax,%edx
  80063e:	29 d0                	sub    %edx,%eax
  800640:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800643:	eb a6                	jmp    8005eb <vprintfmt+0x192>
  800645:	83 ec 08             	sub    $0x8,%esp
  800648:	56                   	push   %esi
  800649:	52                   	push   %edx
  80064a:	ff 55 08             	call   *0x8(%ebp)
  80064d:	83 c4 10             	add    $0x10,%esp
  800650:	89 d9                	mov    %ebx,%ecx
  800652:	8d 59 01             	lea    0x1(%ecx),%ebx
  800655:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800659:	0f be d0             	movsbl %al,%edx
  80065c:	85 d2                	test   %edx,%edx
  80065e:	74 28                	je     800688 <vprintfmt+0x22f>
  800660:	85 ff                	test   %edi,%edi
  800662:	78 05                	js     800669 <vprintfmt+0x210>
  800664:	83 ef 01             	sub    $0x1,%edi
  800667:	78 2e                	js     800697 <vprintfmt+0x23e>
  800669:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80066d:	74 d6                	je     800645 <vprintfmt+0x1ec>
  80066f:	0f be c0             	movsbl %al,%eax
  800672:	83 e8 20             	sub    $0x20,%eax
  800675:	83 f8 5e             	cmp    $0x5e,%eax
  800678:	76 cb                	jbe    800645 <vprintfmt+0x1ec>
  80067a:	83 ec 08             	sub    $0x8,%esp
  80067d:	56                   	push   %esi
  80067e:	6a 3f                	push   $0x3f
  800680:	ff 55 08             	call   *0x8(%ebp)
  800683:	83 c4 10             	add    $0x10,%esp
  800686:	eb c8                	jmp    800650 <vprintfmt+0x1f7>
  800688:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80068b:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80068e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800691:	01 c7                	add    %eax,%edi
  800693:	29 cf                	sub    %ecx,%edi
  800695:	eb 13                	jmp    8006aa <vprintfmt+0x251>
  800697:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80069a:	eb ef                	jmp    80068b <vprintfmt+0x232>
  80069c:	83 ec 08             	sub    $0x8,%esp
  80069f:	56                   	push   %esi
  8006a0:	6a 20                	push   $0x20
  8006a2:	ff d3                	call   *%ebx
  8006a4:	83 ef 01             	sub    $0x1,%edi
  8006a7:	83 c4 10             	add    $0x10,%esp
  8006aa:	85 ff                	test   %edi,%edi
  8006ac:	7f ee                	jg     80069c <vprintfmt+0x243>
  8006ae:	eb 6b                	jmp    80071b <vprintfmt+0x2c2>
  8006b0:	89 ca                	mov    %ecx,%edx
  8006b2:	8d 45 14             	lea    0x14(%ebp),%eax
  8006b5:	e8 39 fd ff ff       	call   8003f3 <getint>
  8006ba:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8006bd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8006c0:	85 d2                	test   %edx,%edx
  8006c2:	78 0b                	js     8006cf <vprintfmt+0x276>
  8006c4:	89 d1                	mov    %edx,%ecx
  8006c6:	89 c2                	mov    %eax,%edx
  8006c8:	bf 0a 00 00 00       	mov    $0xa,%edi
  8006cd:	eb 32                	jmp    800701 <vprintfmt+0x2a8>
  8006cf:	83 ec 08             	sub    $0x8,%esp
  8006d2:	56                   	push   %esi
  8006d3:	6a 2d                	push   $0x2d
  8006d5:	ff d3                	call   *%ebx
  8006d7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8006da:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8006dd:	f7 da                	neg    %edx
  8006df:	83 d1 00             	adc    $0x0,%ecx
  8006e2:	f7 d9                	neg    %ecx
  8006e4:	83 c4 10             	add    $0x10,%esp
  8006e7:	bf 0a 00 00 00       	mov    $0xa,%edi
  8006ec:	eb 13                	jmp    800701 <vprintfmt+0x2a8>
  8006ee:	89 ca                	mov    %ecx,%edx
  8006f0:	8d 45 14             	lea    0x14(%ebp),%eax
  8006f3:	e8 c7 fc ff ff       	call   8003bf <getuint>
  8006f8:	89 d1                	mov    %edx,%ecx
  8006fa:	89 c2                	mov    %eax,%edx
  8006fc:	bf 0a 00 00 00       	mov    $0xa,%edi
  800701:	83 ec 0c             	sub    $0xc,%esp
  800704:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800708:	50                   	push   %eax
  800709:	ff 75 e0             	push   -0x20(%ebp)
  80070c:	57                   	push   %edi
  80070d:	51                   	push   %ecx
  80070e:	52                   	push   %edx
  80070f:	89 f2                	mov    %esi,%edx
  800711:	89 d8                	mov    %ebx,%eax
  800713:	e8 fe fb ff ff       	call   800316 <printnum>
  800718:	83 c4 20             	add    $0x20,%esp
  80071b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80071e:	e9 54 fd ff ff       	jmp    800477 <vprintfmt+0x1e>
  800723:	89 ca                	mov    %ecx,%edx
  800725:	8d 45 14             	lea    0x14(%ebp),%eax
  800728:	e8 92 fc ff ff       	call   8003bf <getuint>
  80072d:	89 d1                	mov    %edx,%ecx
  80072f:	89 c2                	mov    %eax,%edx
  800731:	bf 08 00 00 00       	mov    $0x8,%edi
  800736:	eb c9                	jmp    800701 <vprintfmt+0x2a8>
  800738:	83 ec 08             	sub    $0x8,%esp
  80073b:	56                   	push   %esi
  80073c:	6a 30                	push   $0x30
  80073e:	ff d3                	call   *%ebx
  800740:	83 c4 08             	add    $0x8,%esp
  800743:	56                   	push   %esi
  800744:	6a 78                	push   $0x78
  800746:	ff d3                	call   *%ebx
  800748:	8b 45 14             	mov    0x14(%ebp),%eax
  80074b:	8d 50 04             	lea    0x4(%eax),%edx
  80074e:	89 55 14             	mov    %edx,0x14(%ebp)
  800751:	8b 10                	mov    (%eax),%edx
  800753:	b9 00 00 00 00       	mov    $0x0,%ecx
  800758:	83 c4 10             	add    $0x10,%esp
  80075b:	bf 10 00 00 00       	mov    $0x10,%edi
  800760:	eb 9f                	jmp    800701 <vprintfmt+0x2a8>
  800762:	89 ca                	mov    %ecx,%edx
  800764:	8d 45 14             	lea    0x14(%ebp),%eax
  800767:	e8 53 fc ff ff       	call   8003bf <getuint>
  80076c:	89 d1                	mov    %edx,%ecx
  80076e:	89 c2                	mov    %eax,%edx
  800770:	bf 10 00 00 00       	mov    $0x10,%edi
  800775:	eb 8a                	jmp    800701 <vprintfmt+0x2a8>
  800777:	83 ec 08             	sub    $0x8,%esp
  80077a:	56                   	push   %esi
  80077b:	6a 25                	push   $0x25
  80077d:	ff d3                	call   *%ebx
  80077f:	83 c4 10             	add    $0x10,%esp
  800782:	eb 97                	jmp    80071b <vprintfmt+0x2c2>
  800784:	83 ec 08             	sub    $0x8,%esp
  800787:	56                   	push   %esi
  800788:	6a 25                	push   $0x25
  80078a:	ff d3                	call   *%ebx
  80078c:	83 c4 10             	add    $0x10,%esp
  80078f:	89 f8                	mov    %edi,%eax
  800791:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800795:	74 05                	je     80079c <vprintfmt+0x343>
  800797:	83 e8 01             	sub    $0x1,%eax
  80079a:	eb f5                	jmp    800791 <vprintfmt+0x338>
  80079c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80079f:	e9 77 ff ff ff       	jmp    80071b <vprintfmt+0x2c2>

008007a4 <vsnprintf>:
  8007a4:	55                   	push   %ebp
  8007a5:	89 e5                	mov    %esp,%ebp
  8007a7:	83 ec 18             	sub    $0x18,%esp
  8007aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8007b0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8007b3:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8007b7:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8007ba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8007c1:	85 c0                	test   %eax,%eax
  8007c3:	74 26                	je     8007eb <vsnprintf+0x47>
  8007c5:	85 d2                	test   %edx,%edx
  8007c7:	7e 22                	jle    8007eb <vsnprintf+0x47>
  8007c9:	ff 75 14             	push   0x14(%ebp)
  8007cc:	ff 75 10             	push   0x10(%ebp)
  8007cf:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8007d2:	50                   	push   %eax
  8007d3:	68 1f 04 80 00       	push   $0x80041f
  8007d8:	e8 7c fc ff ff       	call   800459 <vprintfmt>
  8007dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007e0:	c6 00 00             	movb   $0x0,(%eax)
  8007e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007e6:	83 c4 10             	add    $0x10,%esp
  8007e9:	c9                   	leave
  8007ea:	c3                   	ret
  8007eb:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8007f0:	eb f7                	jmp    8007e9 <vsnprintf+0x45>

008007f2 <snprintf>:
  8007f2:	55                   	push   %ebp
  8007f3:	89 e5                	mov    %esp,%ebp
  8007f5:	83 ec 08             	sub    $0x8,%esp
  8007f8:	8d 45 14             	lea    0x14(%ebp),%eax
  8007fb:	50                   	push   %eax
  8007fc:	ff 75 10             	push   0x10(%ebp)
  8007ff:	ff 75 0c             	push   0xc(%ebp)
  800802:	ff 75 08             	push   0x8(%ebp)
  800805:	e8 9a ff ff ff       	call   8007a4 <vsnprintf>
  80080a:	c9                   	leave
  80080b:	c3                   	ret

0080080c <strlen>:
  80080c:	55                   	push   %ebp
  80080d:	89 e5                	mov    %esp,%ebp
  80080f:	8b 55 08             	mov    0x8(%ebp),%edx
  800812:	b8 00 00 00 00       	mov    $0x0,%eax
  800817:	eb 03                	jmp    80081c <strlen+0x10>
  800819:	83 c0 01             	add    $0x1,%eax
  80081c:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800820:	75 f7                	jne    800819 <strlen+0xd>
  800822:	5d                   	pop    %ebp
  800823:	c3                   	ret

00800824 <strnlen>:
  800824:	55                   	push   %ebp
  800825:	89 e5                	mov    %esp,%ebp
  800827:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80082a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80082d:	b8 00 00 00 00       	mov    $0x0,%eax
  800832:	eb 03                	jmp    800837 <strnlen+0x13>
  800834:	83 c0 01             	add    $0x1,%eax
  800837:	39 d0                	cmp    %edx,%eax
  800839:	74 08                	je     800843 <strnlen+0x1f>
  80083b:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80083f:	75 f3                	jne    800834 <strnlen+0x10>
  800841:	89 c2                	mov    %eax,%edx
  800843:	89 d0                	mov    %edx,%eax
  800845:	5d                   	pop    %ebp
  800846:	c3                   	ret

00800847 <strcpy>:
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	53                   	push   %ebx
  80084b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80084e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800851:	b8 00 00 00 00       	mov    $0x0,%eax
  800856:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80085a:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80085d:	83 c0 01             	add    $0x1,%eax
  800860:	84 d2                	test   %dl,%dl
  800862:	75 f2                	jne    800856 <strcpy+0xf>
  800864:	89 c8                	mov    %ecx,%eax
  800866:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800869:	c9                   	leave
  80086a:	c3                   	ret

0080086b <strcat>:
  80086b:	55                   	push   %ebp
  80086c:	89 e5                	mov    %esp,%ebp
  80086e:	53                   	push   %ebx
  80086f:	83 ec 10             	sub    $0x10,%esp
  800872:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800875:	53                   	push   %ebx
  800876:	e8 91 ff ff ff       	call   80080c <strlen>
  80087b:	83 c4 08             	add    $0x8,%esp
  80087e:	ff 75 0c             	push   0xc(%ebp)
  800881:	01 d8                	add    %ebx,%eax
  800883:	50                   	push   %eax
  800884:	e8 be ff ff ff       	call   800847 <strcpy>
  800889:	89 d8                	mov    %ebx,%eax
  80088b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80088e:	c9                   	leave
  80088f:	c3                   	ret

00800890 <strncpy>:
  800890:	55                   	push   %ebp
  800891:	89 e5                	mov    %esp,%ebp
  800893:	56                   	push   %esi
  800894:	53                   	push   %ebx
  800895:	8b 75 08             	mov    0x8(%ebp),%esi
  800898:	8b 55 0c             	mov    0xc(%ebp),%edx
  80089b:	89 f3                	mov    %esi,%ebx
  80089d:	03 5d 10             	add    0x10(%ebp),%ebx
  8008a0:	89 f0                	mov    %esi,%eax
  8008a2:	eb 0f                	jmp    8008b3 <strncpy+0x23>
  8008a4:	83 c0 01             	add    $0x1,%eax
  8008a7:	0f b6 0a             	movzbl (%edx),%ecx
  8008aa:	88 48 ff             	mov    %cl,-0x1(%eax)
  8008ad:	80 f9 01             	cmp    $0x1,%cl
  8008b0:	83 da ff             	sbb    $0xffffffff,%edx
  8008b3:	39 d8                	cmp    %ebx,%eax
  8008b5:	75 ed                	jne    8008a4 <strncpy+0x14>
  8008b7:	89 f0                	mov    %esi,%eax
  8008b9:	5b                   	pop    %ebx
  8008ba:	5e                   	pop    %esi
  8008bb:	5d                   	pop    %ebp
  8008bc:	c3                   	ret

008008bd <strlcpy>:
  8008bd:	55                   	push   %ebp
  8008be:	89 e5                	mov    %esp,%ebp
  8008c0:	56                   	push   %esi
  8008c1:	53                   	push   %ebx
  8008c2:	8b 75 08             	mov    0x8(%ebp),%esi
  8008c5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8008c8:	8b 55 10             	mov    0x10(%ebp),%edx
  8008cb:	89 f0                	mov    %esi,%eax
  8008cd:	85 d2                	test   %edx,%edx
  8008cf:	74 21                	je     8008f2 <strlcpy+0x35>
  8008d1:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8008d5:	89 f2                	mov    %esi,%edx
  8008d7:	eb 09                	jmp    8008e2 <strlcpy+0x25>
  8008d9:	83 c1 01             	add    $0x1,%ecx
  8008dc:	83 c2 01             	add    $0x1,%edx
  8008df:	88 5a ff             	mov    %bl,-0x1(%edx)
  8008e2:	39 c2                	cmp    %eax,%edx
  8008e4:	74 09                	je     8008ef <strlcpy+0x32>
  8008e6:	0f b6 19             	movzbl (%ecx),%ebx
  8008e9:	84 db                	test   %bl,%bl
  8008eb:	75 ec                	jne    8008d9 <strlcpy+0x1c>
  8008ed:	89 d0                	mov    %edx,%eax
  8008ef:	c6 00 00             	movb   $0x0,(%eax)
  8008f2:	29 f0                	sub    %esi,%eax
  8008f4:	5b                   	pop    %ebx
  8008f5:	5e                   	pop    %esi
  8008f6:	5d                   	pop    %ebp
  8008f7:	c3                   	ret

008008f8 <strcmp>:
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
  8008fb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800901:	eb 06                	jmp    800909 <strcmp+0x11>
  800903:	83 c1 01             	add    $0x1,%ecx
  800906:	83 c2 01             	add    $0x1,%edx
  800909:	0f b6 01             	movzbl (%ecx),%eax
  80090c:	84 c0                	test   %al,%al
  80090e:	74 04                	je     800914 <strcmp+0x1c>
  800910:	3a 02                	cmp    (%edx),%al
  800912:	74 ef                	je     800903 <strcmp+0xb>
  800914:	0f b6 c0             	movzbl %al,%eax
  800917:	0f b6 12             	movzbl (%edx),%edx
  80091a:	29 d0                	sub    %edx,%eax
  80091c:	5d                   	pop    %ebp
  80091d:	c3                   	ret

0080091e <strncmp>:
  80091e:	55                   	push   %ebp
  80091f:	89 e5                	mov    %esp,%ebp
  800921:	53                   	push   %ebx
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800928:	8b 55 10             	mov    0x10(%ebp),%edx
  80092b:	eb 09                	jmp    800936 <strncmp+0x18>
  80092d:	83 ea 01             	sub    $0x1,%edx
  800930:	83 c0 01             	add    $0x1,%eax
  800933:	83 c1 01             	add    $0x1,%ecx
  800936:	85 d2                	test   %edx,%edx
  800938:	74 18                	je     800952 <strncmp+0x34>
  80093a:	0f b6 18             	movzbl (%eax),%ebx
  80093d:	84 db                	test   %bl,%bl
  80093f:	74 04                	je     800945 <strncmp+0x27>
  800941:	3a 19                	cmp    (%ecx),%bl
  800943:	74 e8                	je     80092d <strncmp+0xf>
  800945:	0f b6 00             	movzbl (%eax),%eax
  800948:	0f b6 11             	movzbl (%ecx),%edx
  80094b:	29 d0                	sub    %edx,%eax
  80094d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800950:	c9                   	leave
  800951:	c3                   	ret
  800952:	b8 00 00 00 00       	mov    $0x0,%eax
  800957:	eb f4                	jmp    80094d <strncmp+0x2f>

00800959 <strchr>:
  800959:	55                   	push   %ebp
  80095a:	89 e5                	mov    %esp,%ebp
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800963:	eb 03                	jmp    800968 <strchr+0xf>
  800965:	83 c0 01             	add    $0x1,%eax
  800968:	0f b6 10             	movzbl (%eax),%edx
  80096b:	84 d2                	test   %dl,%dl
  80096d:	74 06                	je     800975 <strchr+0x1c>
  80096f:	38 ca                	cmp    %cl,%dl
  800971:	75 f2                	jne    800965 <strchr+0xc>
  800973:	eb 05                	jmp    80097a <strchr+0x21>
  800975:	b8 00 00 00 00       	mov    $0x0,%eax
  80097a:	5d                   	pop    %ebp
  80097b:	c3                   	ret

0080097c <strfind>:
  80097c:	55                   	push   %ebp
  80097d:	89 e5                	mov    %esp,%ebp
  80097f:	8b 45 08             	mov    0x8(%ebp),%eax
  800982:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800986:	0f b6 10             	movzbl (%eax),%edx
  800989:	38 ca                	cmp    %cl,%dl
  80098b:	74 09                	je     800996 <strfind+0x1a>
  80098d:	84 d2                	test   %dl,%dl
  80098f:	74 05                	je     800996 <strfind+0x1a>
  800991:	83 c0 01             	add    $0x1,%eax
  800994:	eb f0                	jmp    800986 <strfind+0xa>
  800996:	5d                   	pop    %ebp
  800997:	c3                   	ret

00800998 <memset>:
  800998:	55                   	push   %ebp
  800999:	89 e5                	mov    %esp,%ebp
  80099b:	57                   	push   %edi
  80099c:	8b 55 08             	mov    0x8(%ebp),%edx
  80099f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8009a2:	85 c9                	test   %ecx,%ecx
  8009a4:	74 24                	je     8009ca <memset+0x32>
  8009a6:	89 d0                	mov    %edx,%eax
  8009a8:	09 c8                	or     %ecx,%eax
  8009aa:	a8 03                	test   $0x3,%al
  8009ac:	75 14                	jne    8009c2 <memset+0x2a>
  8009ae:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  8009b2:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  8009b8:	c1 e9 02             	shr    $0x2,%ecx
  8009bb:	89 d7                	mov    %edx,%edi
  8009bd:	fc                   	cld
  8009be:	f3 ab                	rep stos %eax,%es:(%edi)
  8009c0:	eb 08                	jmp    8009ca <memset+0x32>
  8009c2:	89 d7                	mov    %edx,%edi
  8009c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c7:	fc                   	cld
  8009c8:	f3 aa                	rep stos %al,%es:(%edi)
  8009ca:	89 d0                	mov    %edx,%eax
  8009cc:	8b 7d fc             	mov    -0x4(%ebp),%edi
  8009cf:	c9                   	leave
  8009d0:	c3                   	ret

008009d1 <memmove>:
  8009d1:	55                   	push   %ebp
  8009d2:	89 e5                	mov    %esp,%ebp
  8009d4:	57                   	push   %edi
  8009d5:	56                   	push   %esi
  8009d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d9:	8b 75 0c             	mov    0xc(%ebp),%esi
  8009dc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8009df:	39 c6                	cmp    %eax,%esi
  8009e1:	73 32                	jae    800a15 <memmove+0x44>
  8009e3:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  8009e6:	39 d0                	cmp    %edx,%eax
  8009e8:	73 2b                	jae    800a15 <memmove+0x44>
  8009ea:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  8009ed:	89 fe                	mov    %edi,%esi
  8009ef:	09 ce                	or     %ecx,%esi
  8009f1:	09 d6                	or     %edx,%esi
  8009f3:	f7 c6 03 00 00 00    	test   $0x3,%esi
  8009f9:	75 0e                	jne    800a09 <memmove+0x38>
  8009fb:	83 ef 04             	sub    $0x4,%edi
  8009fe:	8d 72 fc             	lea    -0x4(%edx),%esi
  800a01:	c1 e9 02             	shr    $0x2,%ecx
  800a04:	fd                   	std
  800a05:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800a07:	eb 09                	jmp    800a12 <memmove+0x41>
  800a09:	83 ef 01             	sub    $0x1,%edi
  800a0c:	8d 72 ff             	lea    -0x1(%edx),%esi
  800a0f:	fd                   	std
  800a10:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800a12:	fc                   	cld
  800a13:	eb 1a                	jmp    800a2f <memmove+0x5e>
  800a15:	89 c2                	mov    %eax,%edx
  800a17:	09 ca                	or     %ecx,%edx
  800a19:	09 f2                	or     %esi,%edx
  800a1b:	f6 c2 03             	test   $0x3,%dl
  800a1e:	75 0a                	jne    800a2a <memmove+0x59>
  800a20:	c1 e9 02             	shr    $0x2,%ecx
  800a23:	89 c7                	mov    %eax,%edi
  800a25:	fc                   	cld
  800a26:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800a28:	eb 05                	jmp    800a2f <memmove+0x5e>
  800a2a:	89 c7                	mov    %eax,%edi
  800a2c:	fc                   	cld
  800a2d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800a2f:	5e                   	pop    %esi
  800a30:	5f                   	pop    %edi
  800a31:	5d                   	pop    %ebp
  800a32:	c3                   	ret

00800a33 <memcpy>:
  800a33:	55                   	push   %ebp
  800a34:	89 e5                	mov    %esp,%ebp
  800a36:	83 ec 0c             	sub    $0xc,%esp
  800a39:	ff 75 10             	push   0x10(%ebp)
  800a3c:	ff 75 0c             	push   0xc(%ebp)
  800a3f:	ff 75 08             	push   0x8(%ebp)
  800a42:	e8 8a ff ff ff       	call   8009d1 <memmove>
  800a47:	c9                   	leave
  800a48:	c3                   	ret

00800a49 <memcmp>:
  800a49:	55                   	push   %ebp
  800a4a:	89 e5                	mov    %esp,%ebp
  800a4c:	56                   	push   %esi
  800a4d:	53                   	push   %ebx
  800a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a54:	89 c6                	mov    %eax,%esi
  800a56:	03 75 10             	add    0x10(%ebp),%esi
  800a59:	eb 06                	jmp    800a61 <memcmp+0x18>
  800a5b:	83 c0 01             	add    $0x1,%eax
  800a5e:	83 c2 01             	add    $0x1,%edx
  800a61:	39 f0                	cmp    %esi,%eax
  800a63:	74 14                	je     800a79 <memcmp+0x30>
  800a65:	0f b6 08             	movzbl (%eax),%ecx
  800a68:	0f b6 1a             	movzbl (%edx),%ebx
  800a6b:	38 d9                	cmp    %bl,%cl
  800a6d:	74 ec                	je     800a5b <memcmp+0x12>
  800a6f:	0f b6 c1             	movzbl %cl,%eax
  800a72:	0f b6 db             	movzbl %bl,%ebx
  800a75:	29 d8                	sub    %ebx,%eax
  800a77:	eb 05                	jmp    800a7e <memcmp+0x35>
  800a79:	b8 00 00 00 00       	mov    $0x0,%eax
  800a7e:	5b                   	pop    %ebx
  800a7f:	5e                   	pop    %esi
  800a80:	5d                   	pop    %ebp
  800a81:	c3                   	ret

00800a82 <memfind>:
  800a82:	55                   	push   %ebp
  800a83:	89 e5                	mov    %esp,%ebp
  800a85:	8b 45 08             	mov    0x8(%ebp),%eax
  800a88:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a8b:	89 c2                	mov    %eax,%edx
  800a8d:	03 55 10             	add    0x10(%ebp),%edx
  800a90:	eb 03                	jmp    800a95 <memfind+0x13>
  800a92:	83 c0 01             	add    $0x1,%eax
  800a95:	39 d0                	cmp    %edx,%eax
  800a97:	73 04                	jae    800a9d <memfind+0x1b>
  800a99:	38 08                	cmp    %cl,(%eax)
  800a9b:	75 f5                	jne    800a92 <memfind+0x10>
  800a9d:	5d                   	pop    %ebp
  800a9e:	c3                   	ret

00800a9f <strtol>:
  800a9f:	55                   	push   %ebp
  800aa0:	89 e5                	mov    %esp,%ebp
  800aa2:	57                   	push   %edi
  800aa3:	56                   	push   %esi
  800aa4:	53                   	push   %ebx
  800aa5:	8b 55 08             	mov    0x8(%ebp),%edx
  800aa8:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800aab:	eb 03                	jmp    800ab0 <strtol+0x11>
  800aad:	83 c2 01             	add    $0x1,%edx
  800ab0:	0f b6 02             	movzbl (%edx),%eax
  800ab3:	3c 20                	cmp    $0x20,%al
  800ab5:	74 f6                	je     800aad <strtol+0xe>
  800ab7:	3c 09                	cmp    $0x9,%al
  800ab9:	74 f2                	je     800aad <strtol+0xe>
  800abb:	3c 2b                	cmp    $0x2b,%al
  800abd:	74 2a                	je     800ae9 <strtol+0x4a>
  800abf:	bf 00 00 00 00       	mov    $0x0,%edi
  800ac4:	3c 2d                	cmp    $0x2d,%al
  800ac6:	74 2b                	je     800af3 <strtol+0x54>
  800ac8:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800ace:	75 0f                	jne    800adf <strtol+0x40>
  800ad0:	80 3a 30             	cmpb   $0x30,(%edx)
  800ad3:	74 28                	je     800afd <strtol+0x5e>
  800ad5:	85 db                	test   %ebx,%ebx
  800ad7:	b8 0a 00 00 00       	mov    $0xa,%eax
  800adc:	0f 44 d8             	cmove  %eax,%ebx
  800adf:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ae4:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800ae7:	eb 46                	jmp    800b2f <strtol+0x90>
  800ae9:	83 c2 01             	add    $0x1,%edx
  800aec:	bf 00 00 00 00       	mov    $0x0,%edi
  800af1:	eb d5                	jmp    800ac8 <strtol+0x29>
  800af3:	83 c2 01             	add    $0x1,%edx
  800af6:	bf 01 00 00 00       	mov    $0x1,%edi
  800afb:	eb cb                	jmp    800ac8 <strtol+0x29>
  800afd:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800b01:	74 0e                	je     800b11 <strtol+0x72>
  800b03:	85 db                	test   %ebx,%ebx
  800b05:	75 d8                	jne    800adf <strtol+0x40>
  800b07:	83 c2 01             	add    $0x1,%edx
  800b0a:	bb 08 00 00 00       	mov    $0x8,%ebx
  800b0f:	eb ce                	jmp    800adf <strtol+0x40>
  800b11:	83 c2 02             	add    $0x2,%edx
  800b14:	bb 10 00 00 00       	mov    $0x10,%ebx
  800b19:	eb c4                	jmp    800adf <strtol+0x40>
  800b1b:	0f be c0             	movsbl %al,%eax
  800b1e:	83 e8 30             	sub    $0x30,%eax
  800b21:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b24:	7d 3a                	jge    800b60 <strtol+0xc1>
  800b26:	83 c2 01             	add    $0x1,%edx
  800b29:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800b2d:	01 c1                	add    %eax,%ecx
  800b2f:	0f b6 02             	movzbl (%edx),%eax
  800b32:	8d 70 d0             	lea    -0x30(%eax),%esi
  800b35:	89 f3                	mov    %esi,%ebx
  800b37:	80 fb 09             	cmp    $0x9,%bl
  800b3a:	76 df                	jbe    800b1b <strtol+0x7c>
  800b3c:	8d 70 9f             	lea    -0x61(%eax),%esi
  800b3f:	89 f3                	mov    %esi,%ebx
  800b41:	80 fb 19             	cmp    $0x19,%bl
  800b44:	77 08                	ja     800b4e <strtol+0xaf>
  800b46:	0f be c0             	movsbl %al,%eax
  800b49:	83 e8 57             	sub    $0x57,%eax
  800b4c:	eb d3                	jmp    800b21 <strtol+0x82>
  800b4e:	8d 70 bf             	lea    -0x41(%eax),%esi
  800b51:	89 f3                	mov    %esi,%ebx
  800b53:	80 fb 19             	cmp    $0x19,%bl
  800b56:	77 08                	ja     800b60 <strtol+0xc1>
  800b58:	0f be c0             	movsbl %al,%eax
  800b5b:	83 e8 37             	sub    $0x37,%eax
  800b5e:	eb c1                	jmp    800b21 <strtol+0x82>
  800b60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b64:	74 05                	je     800b6b <strtol+0xcc>
  800b66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b69:	89 10                	mov    %edx,(%eax)
  800b6b:	89 c8                	mov    %ecx,%eax
  800b6d:	f7 d8                	neg    %eax
  800b6f:	85 ff                	test   %edi,%edi
  800b71:	0f 45 c8             	cmovne %eax,%ecx
  800b74:	89 c8                	mov    %ecx,%eax
  800b76:	5b                   	pop    %ebx
  800b77:	5e                   	pop    %esi
  800b78:	5f                   	pop    %edi
  800b79:	5d                   	pop    %ebp
  800b7a:	c3                   	ret

00800b7b <syscall>:
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	57                   	push   %edi
  800b7f:	56                   	push   %esi
  800b80:	53                   	push   %ebx
  800b81:	83 ec 1c             	sub    $0x1c,%esp
  800b84:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800b87:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800b8a:	89 ca                	mov    %ecx,%edx
  800b8c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800b8f:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800b92:	8b 7d 10             	mov    0x10(%ebp),%edi
  800b95:	8b 75 14             	mov    0x14(%ebp),%esi
  800b98:	cd 30                	int    $0x30
  800b9a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b9e:	74 04                	je     800ba4 <syscall+0x29>
  800ba0:	85 c0                	test   %eax,%eax
  800ba2:	7f 08                	jg     800bac <syscall+0x31>
  800ba4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800ba7:	5b                   	pop    %ebx
  800ba8:	5e                   	pop    %esi
  800ba9:	5f                   	pop    %edi
  800baa:	5d                   	pop    %ebp
  800bab:	c3                   	ret
  800bac:	83 ec 0c             	sub    $0xc,%esp
  800baf:	50                   	push   %eax
  800bb0:	ff 75 e0             	push   -0x20(%ebp)
  800bb3:	68 8e 11 80 00       	push   $0x80118e
  800bb8:	6a 1e                	push   $0x1e
  800bba:	68 ab 11 80 00       	push   $0x8011ab
  800bbf:	e8 63 f6 ff ff       	call   800227 <_panic>

00800bc4 <sys_cputs>:
  800bc4:	55                   	push   %ebp
  800bc5:	89 e5                	mov    %esp,%ebp
  800bc7:	83 ec 08             	sub    $0x8,%esp
  800bca:	6a 00                	push   $0x0
  800bcc:	6a 00                	push   $0x0
  800bce:	6a 00                	push   $0x0
  800bd0:	ff 75 0c             	push   0xc(%ebp)
  800bd3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800bd6:	ba 00 00 00 00       	mov    $0x0,%edx
  800bdb:	b8 00 00 00 00       	mov    $0x0,%eax
  800be0:	e8 96 ff ff ff       	call   800b7b <syscall>
  800be5:	83 c4 10             	add    $0x10,%esp
  800be8:	c9                   	leave
  800be9:	c3                   	ret

00800bea <sys_cgetc>:
  800bea:	55                   	push   %ebp
  800beb:	89 e5                	mov    %esp,%ebp
  800bed:	83 ec 08             	sub    $0x8,%esp
  800bf0:	6a 00                	push   $0x0
  800bf2:	6a 00                	push   $0x0
  800bf4:	6a 00                	push   $0x0
  800bf6:	6a 00                	push   $0x0
  800bf8:	b9 00 00 00 00       	mov    $0x0,%ecx
  800bfd:	ba 00 00 00 00       	mov    $0x0,%edx
  800c02:	b8 01 00 00 00       	mov    $0x1,%eax
  800c07:	e8 6f ff ff ff       	call   800b7b <syscall>
  800c0c:	c9                   	leave
  800c0d:	c3                   	ret

00800c0e <sys_env_destroy>:
  800c0e:	55                   	push   %ebp
  800c0f:	89 e5                	mov    %esp,%ebp
  800c11:	83 ec 08             	sub    $0x8,%esp
  800c14:	6a 00                	push   $0x0
  800c16:	6a 00                	push   $0x0
  800c18:	6a 00                	push   $0x0
  800c1a:	6a 00                	push   $0x0
  800c1c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c1f:	ba 01 00 00 00       	mov    $0x1,%edx
  800c24:	b8 03 00 00 00       	mov    $0x3,%eax
  800c29:	e8 4d ff ff ff       	call   800b7b <syscall>
  800c2e:	c9                   	leave
  800c2f:	c3                   	ret

00800c30 <sys_getenvid>:
  800c30:	55                   	push   %ebp
  800c31:	89 e5                	mov    %esp,%ebp
  800c33:	83 ec 08             	sub    $0x8,%esp
  800c36:	6a 00                	push   $0x0
  800c38:	6a 00                	push   $0x0
  800c3a:	6a 00                	push   $0x0
  800c3c:	6a 00                	push   $0x0
  800c3e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800c43:	ba 00 00 00 00       	mov    $0x0,%edx
  800c48:	b8 02 00 00 00       	mov    $0x2,%eax
  800c4d:	e8 29 ff ff ff       	call   800b7b <syscall>
  800c52:	c9                   	leave
  800c53:	c3                   	ret

00800c54 <sys_yield>:
  800c54:	55                   	push   %ebp
  800c55:	89 e5                	mov    %esp,%ebp
  800c57:	83 ec 08             	sub    $0x8,%esp
  800c5a:	6a 00                	push   $0x0
  800c5c:	6a 00                	push   $0x0
  800c5e:	6a 00                	push   $0x0
  800c60:	6a 00                	push   $0x0
  800c62:	b9 00 00 00 00       	mov    $0x0,%ecx
  800c67:	ba 00 00 00 00       	mov    $0x0,%edx
  800c6c:	b8 0a 00 00 00       	mov    $0xa,%eax
  800c71:	e8 05 ff ff ff       	call   800b7b <syscall>
  800c76:	83 c4 10             	add    $0x10,%esp
  800c79:	c9                   	leave
  800c7a:	c3                   	ret

00800c7b <sys_page_alloc>:
  800c7b:	55                   	push   %ebp
  800c7c:	89 e5                	mov    %esp,%ebp
  800c7e:	83 ec 08             	sub    $0x8,%esp
  800c81:	6a 00                	push   $0x0
  800c83:	6a 00                	push   $0x0
  800c85:	ff 75 10             	push   0x10(%ebp)
  800c88:	ff 75 0c             	push   0xc(%ebp)
  800c8b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c8e:	ba 01 00 00 00       	mov    $0x1,%edx
  800c93:	b8 04 00 00 00       	mov    $0x4,%eax
  800c98:	e8 de fe ff ff       	call   800b7b <syscall>
  800c9d:	c9                   	leave
  800c9e:	c3                   	ret

00800c9f <sys_page_map>:
  800c9f:	55                   	push   %ebp
  800ca0:	89 e5                	mov    %esp,%ebp
  800ca2:	83 ec 08             	sub    $0x8,%esp
  800ca5:	ff 75 18             	push   0x18(%ebp)
  800ca8:	ff 75 14             	push   0x14(%ebp)
  800cab:	ff 75 10             	push   0x10(%ebp)
  800cae:	ff 75 0c             	push   0xc(%ebp)
  800cb1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cb4:	ba 01 00 00 00       	mov    $0x1,%edx
  800cb9:	b8 05 00 00 00       	mov    $0x5,%eax
  800cbe:	e8 b8 fe ff ff       	call   800b7b <syscall>
  800cc3:	c9                   	leave
  800cc4:	c3                   	ret

00800cc5 <sys_page_unmap>:
  800cc5:	55                   	push   %ebp
  800cc6:	89 e5                	mov    %esp,%ebp
  800cc8:	83 ec 08             	sub    $0x8,%esp
  800ccb:	6a 00                	push   $0x0
  800ccd:	6a 00                	push   $0x0
  800ccf:	6a 00                	push   $0x0
  800cd1:	ff 75 0c             	push   0xc(%ebp)
  800cd4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cd7:	ba 01 00 00 00       	mov    $0x1,%edx
  800cdc:	b8 06 00 00 00       	mov    $0x6,%eax
  800ce1:	e8 95 fe ff ff       	call   800b7b <syscall>
  800ce6:	c9                   	leave
  800ce7:	c3                   	ret

00800ce8 <sys_env_set_status>:
  800ce8:	55                   	push   %ebp
  800ce9:	89 e5                	mov    %esp,%ebp
  800ceb:	83 ec 08             	sub    $0x8,%esp
  800cee:	6a 00                	push   $0x0
  800cf0:	6a 00                	push   $0x0
  800cf2:	6a 00                	push   $0x0
  800cf4:	ff 75 0c             	push   0xc(%ebp)
  800cf7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800cfa:	ba 01 00 00 00       	mov    $0x1,%edx
  800cff:	b8 08 00 00 00       	mov    $0x8,%eax
  800d04:	e8 72 fe ff ff       	call   800b7b <syscall>
  800d09:	c9                   	leave
  800d0a:	c3                   	ret

00800d0b <sys_env_set_pgfault_upcall>:
  800d0b:	55                   	push   %ebp
  800d0c:	89 e5                	mov    %esp,%ebp
  800d0e:	83 ec 08             	sub    $0x8,%esp
  800d11:	6a 00                	push   $0x0
  800d13:	6a 00                	push   $0x0
  800d15:	6a 00                	push   $0x0
  800d17:	ff 75 0c             	push   0xc(%ebp)
  800d1a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d1d:	ba 01 00 00 00       	mov    $0x1,%edx
  800d22:	b8 09 00 00 00       	mov    $0x9,%eax
  800d27:	e8 4f fe ff ff       	call   800b7b <syscall>
  800d2c:	c9                   	leave
  800d2d:	c3                   	ret

00800d2e <sys_ipc_try_send>:
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 08             	sub    $0x8,%esp
  800d34:	6a 00                	push   $0x0
  800d36:	ff 75 14             	push   0x14(%ebp)
  800d39:	ff 75 10             	push   0x10(%ebp)
  800d3c:	ff 75 0c             	push   0xc(%ebp)
  800d3f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d42:	ba 00 00 00 00       	mov    $0x0,%edx
  800d47:	b8 0b 00 00 00       	mov    $0xb,%eax
  800d4c:	e8 2a fe ff ff       	call   800b7b <syscall>
  800d51:	c9                   	leave
  800d52:	c3                   	ret

00800d53 <sys_ipc_recv>:
  800d53:	55                   	push   %ebp
  800d54:	89 e5                	mov    %esp,%ebp
  800d56:	83 ec 08             	sub    $0x8,%esp
  800d59:	6a 00                	push   $0x0
  800d5b:	6a 00                	push   $0x0
  800d5d:	6a 00                	push   $0x0
  800d5f:	6a 00                	push   $0x0
  800d61:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d64:	ba 01 00 00 00       	mov    $0x1,%edx
  800d69:	b8 0c 00 00 00       	mov    $0xc,%eax
  800d6e:	e8 08 fe ff ff       	call   800b7b <syscall>
  800d73:	c9                   	leave
  800d74:	c3                   	ret

00800d75 <sys_env_get_priority>:
  800d75:	55                   	push   %ebp
  800d76:	89 e5                	mov    %esp,%ebp
  800d78:	83 ec 08             	sub    $0x8,%esp
  800d7b:	6a 00                	push   $0x0
  800d7d:	6a 00                	push   $0x0
  800d7f:	6a 00                	push   $0x0
  800d81:	6a 00                	push   $0x0
  800d83:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d86:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8b:	b8 0d 00 00 00       	mov    $0xd,%eax
  800d90:	e8 e6 fd ff ff       	call   800b7b <syscall>
  800d95:	c9                   	leave
  800d96:	c3                   	ret

00800d97 <sys_env_set_priority>:
  800d97:	55                   	push   %ebp
  800d98:	89 e5                	mov    %esp,%ebp
  800d9a:	83 ec 08             	sub    $0x8,%esp
  800d9d:	6a 00                	push   $0x0
  800d9f:	6a 00                	push   $0x0
  800da1:	6a 00                	push   $0x0
  800da3:	ff 75 0c             	push   0xc(%ebp)
  800da6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800da9:	ba 00 00 00 00       	mov    $0x0,%edx
  800dae:	b8 0e 00 00 00       	mov    $0xe,%eax
  800db3:	e8 c3 fd ff ff       	call   800b7b <syscall>
  800db8:	c9                   	leave
  800db9:	c3                   	ret
  800dba:	66 90                	xchg   %ax,%ax
  800dbc:	66 90                	xchg   %ax,%ax
  800dbe:	66 90                	xchg   %ax,%ax

00800dc0 <__udivdi3>:
  800dc0:	f3 0f 1e fb          	endbr32
  800dc4:	55                   	push   %ebp
  800dc5:	89 e5                	mov    %esp,%ebp
  800dc7:	57                   	push   %edi
  800dc8:	56                   	push   %esi
  800dc9:	53                   	push   %ebx
  800dca:	83 ec 1c             	sub    $0x1c,%esp
  800dcd:	8b 7d 08             	mov    0x8(%ebp),%edi
  800dd0:	8b 45 14             	mov    0x14(%ebp),%eax
  800dd3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800dd6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800dd9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800ddc:	85 c0                	test   %eax,%eax
  800dde:	75 20                	jne    800e00 <__udivdi3+0x40>
  800de0:	39 de                	cmp    %ebx,%esi
  800de2:	73 54                	jae    800e38 <__udivdi3+0x78>
  800de4:	89 f8                	mov    %edi,%eax
  800de6:	31 ff                	xor    %edi,%edi
  800de8:	89 f2                	mov    %esi,%edx
  800dea:	f7 f3                	div    %ebx
  800dec:	89 fa                	mov    %edi,%edx
  800dee:	83 c4 1c             	add    $0x1c,%esp
  800df1:	5b                   	pop    %ebx
  800df2:	5e                   	pop    %esi
  800df3:	5f                   	pop    %edi
  800df4:	5d                   	pop    %ebp
  800df5:	c3                   	ret
  800df6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800dfd:	00 
  800dfe:	66 90                	xchg   %ax,%ax
  800e00:	39 c6                	cmp    %eax,%esi
  800e02:	73 14                	jae    800e18 <__udivdi3+0x58>
  800e04:	31 ff                	xor    %edi,%edi
  800e06:	31 c0                	xor    %eax,%eax
  800e08:	89 fa                	mov    %edi,%edx
  800e0a:	83 c4 1c             	add    $0x1c,%esp
  800e0d:	5b                   	pop    %ebx
  800e0e:	5e                   	pop    %esi
  800e0f:	5f                   	pop    %edi
  800e10:	5d                   	pop    %ebp
  800e11:	c3                   	ret
  800e12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800e18:	0f bd f8             	bsr    %eax,%edi
  800e1b:	83 f7 1f             	xor    $0x1f,%edi
  800e1e:	75 48                	jne    800e68 <__udivdi3+0xa8>
  800e20:	39 f0                	cmp    %esi,%eax
  800e22:	72 07                	jb     800e2b <__udivdi3+0x6b>
  800e24:	31 c0                	xor    %eax,%eax
  800e26:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800e29:	72 dd                	jb     800e08 <__udivdi3+0x48>
  800e2b:	b8 01 00 00 00       	mov    $0x1,%eax
  800e30:	eb d6                	jmp    800e08 <__udivdi3+0x48>
  800e32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800e38:	89 d9                	mov    %ebx,%ecx
  800e3a:	85 db                	test   %ebx,%ebx
  800e3c:	75 0b                	jne    800e49 <__udivdi3+0x89>
  800e3e:	b8 01 00 00 00       	mov    $0x1,%eax
  800e43:	31 d2                	xor    %edx,%edx
  800e45:	f7 f3                	div    %ebx
  800e47:	89 c1                	mov    %eax,%ecx
  800e49:	31 d2                	xor    %edx,%edx
  800e4b:	89 f0                	mov    %esi,%eax
  800e4d:	f7 f1                	div    %ecx
  800e4f:	89 c6                	mov    %eax,%esi
  800e51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800e54:	89 f7                	mov    %esi,%edi
  800e56:	f7 f1                	div    %ecx
  800e58:	89 fa                	mov    %edi,%edx
  800e5a:	83 c4 1c             	add    $0x1c,%esp
  800e5d:	5b                   	pop    %ebx
  800e5e:	5e                   	pop    %esi
  800e5f:	5f                   	pop    %edi
  800e60:	5d                   	pop    %ebp
  800e61:	c3                   	ret
  800e62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800e68:	89 f9                	mov    %edi,%ecx
  800e6a:	ba 20 00 00 00       	mov    $0x20,%edx
  800e6f:	29 fa                	sub    %edi,%edx
  800e71:	d3 e0                	shl    %cl,%eax
  800e73:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800e76:	89 d1                	mov    %edx,%ecx
  800e78:	89 d8                	mov    %ebx,%eax
  800e7a:	d3 e8                	shr    %cl,%eax
  800e7c:	89 c1                	mov    %eax,%ecx
  800e7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e81:	09 c1                	or     %eax,%ecx
  800e83:	89 f0                	mov    %esi,%eax
  800e85:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800e88:	89 f9                	mov    %edi,%ecx
  800e8a:	d3 e3                	shl    %cl,%ebx
  800e8c:	89 d1                	mov    %edx,%ecx
  800e8e:	d3 e8                	shr    %cl,%eax
  800e90:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800e93:	89 f9                	mov    %edi,%ecx
  800e95:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800e98:	d3 e6                	shl    %cl,%esi
  800e9a:	89 d1                	mov    %edx,%ecx
  800e9c:	d3 eb                	shr    %cl,%ebx
  800e9e:	09 f3                	or     %esi,%ebx
  800ea0:	89 c6                	mov    %eax,%esi
  800ea2:	89 f2                	mov    %esi,%edx
  800ea4:	89 d8                	mov    %ebx,%eax
  800ea6:	f7 75 e0             	divl   -0x20(%ebp)
  800ea9:	89 d6                	mov    %edx,%esi
  800eab:	89 c3                	mov    %eax,%ebx
  800ead:	f7 65 dc             	mull   -0x24(%ebp)
  800eb0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800eb3:	39 d6                	cmp    %edx,%esi
  800eb5:	72 21                	jb     800ed8 <__udivdi3+0x118>
  800eb7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800eba:	89 f9                	mov    %edi,%ecx
  800ebc:	d3 e2                	shl    %cl,%edx
  800ebe:	39 c2                	cmp    %eax,%edx
  800ec0:	73 07                	jae    800ec9 <__udivdi3+0x109>
  800ec2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ec5:	39 d6                	cmp    %edx,%esi
  800ec7:	74 0f                	je     800ed8 <__udivdi3+0x118>
  800ec9:	89 d8                	mov    %ebx,%eax
  800ecb:	31 ff                	xor    %edi,%edi
  800ecd:	e9 36 ff ff ff       	jmp    800e08 <__udivdi3+0x48>
  800ed2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ed8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800edb:	31 ff                	xor    %edi,%edi
  800edd:	e9 26 ff ff ff       	jmp    800e08 <__udivdi3+0x48>
  800ee2:	66 90                	xchg   %ax,%ax
  800ee4:	66 90                	xchg   %ax,%ax
  800ee6:	66 90                	xchg   %ax,%ax
  800ee8:	66 90                	xchg   %ax,%ax
  800eea:	66 90                	xchg   %ax,%ax
  800eec:	66 90                	xchg   %ax,%ax
  800eee:	66 90                	xchg   %ax,%ax

00800ef0 <__umoddi3>:
  800ef0:	f3 0f 1e fb          	endbr32
  800ef4:	55                   	push   %ebp
  800ef5:	89 e5                	mov    %esp,%ebp
  800ef7:	57                   	push   %edi
  800ef8:	56                   	push   %esi
  800ef9:	53                   	push   %ebx
  800efa:	83 ec 2c             	sub    $0x2c,%esp
  800efd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800f00:	8b 45 14             	mov    0x14(%ebp),%eax
  800f03:	8b 75 08             	mov    0x8(%ebp),%esi
  800f06:	8b 7d 10             	mov    0x10(%ebp),%edi
  800f09:	89 da                	mov    %ebx,%edx
  800f0b:	85 c0                	test   %eax,%eax
  800f0d:	75 19                	jne    800f28 <__umoddi3+0x38>
  800f0f:	39 fb                	cmp    %edi,%ebx
  800f11:	73 5d                	jae    800f70 <__umoddi3+0x80>
  800f13:	89 f0                	mov    %esi,%eax
  800f15:	f7 f7                	div    %edi
  800f17:	89 d0                	mov    %edx,%eax
  800f19:	31 d2                	xor    %edx,%edx
  800f1b:	83 c4 2c             	add    $0x2c,%esp
  800f1e:	5b                   	pop    %ebx
  800f1f:	5e                   	pop    %esi
  800f20:	5f                   	pop    %edi
  800f21:	5d                   	pop    %ebp
  800f22:	c3                   	ret
  800f23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f28:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f2b:	39 c3                	cmp    %eax,%ebx
  800f2d:	73 11                	jae    800f40 <__umoddi3+0x50>
  800f2f:	89 f0                	mov    %esi,%eax
  800f31:	83 c4 2c             	add    $0x2c,%esp
  800f34:	5b                   	pop    %ebx
  800f35:	5e                   	pop    %esi
  800f36:	5f                   	pop    %edi
  800f37:	5d                   	pop    %ebp
  800f38:	c3                   	ret
  800f39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800f40:	0f bd c8             	bsr    %eax,%ecx
  800f43:	83 f1 1f             	xor    $0x1f,%ecx
  800f46:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800f49:	75 45                	jne    800f90 <__umoddi3+0xa0>
  800f4b:	39 d8                	cmp    %ebx,%eax
  800f4d:	0f 82 d5 00 00 00    	jb     801028 <__umoddi3+0x138>
  800f53:	39 fe                	cmp    %edi,%esi
  800f55:	0f 83 cd 00 00 00    	jae    801028 <__umoddi3+0x138>
  800f5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f5e:	83 c4 2c             	add    $0x2c,%esp
  800f61:	5b                   	pop    %ebx
  800f62:	5e                   	pop    %esi
  800f63:	5f                   	pop    %edi
  800f64:	5d                   	pop    %ebp
  800f65:	c3                   	ret
  800f66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f6d:	00 
  800f6e:	66 90                	xchg   %ax,%ax
  800f70:	89 f9                	mov    %edi,%ecx
  800f72:	85 ff                	test   %edi,%edi
  800f74:	75 0b                	jne    800f81 <__umoddi3+0x91>
  800f76:	b8 01 00 00 00       	mov    $0x1,%eax
  800f7b:	31 d2                	xor    %edx,%edx
  800f7d:	f7 f7                	div    %edi
  800f7f:	89 c1                	mov    %eax,%ecx
  800f81:	89 d8                	mov    %ebx,%eax
  800f83:	31 d2                	xor    %edx,%edx
  800f85:	f7 f1                	div    %ecx
  800f87:	89 f0                	mov    %esi,%eax
  800f89:	f7 f1                	div    %ecx
  800f8b:	eb 8a                	jmp    800f17 <__umoddi3+0x27>
  800f8d:	8d 76 00             	lea    0x0(%esi),%esi
  800f90:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800f93:	ba 20 00 00 00       	mov    $0x20,%edx
  800f98:	29 ca                	sub    %ecx,%edx
  800f9a:	d3 e0                	shl    %cl,%eax
  800f9c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800f9f:	89 d1                	mov    %edx,%ecx
  800fa1:	89 f8                	mov    %edi,%eax
  800fa3:	d3 e8                	shr    %cl,%eax
  800fa5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800fa8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800fac:	89 c2                	mov    %eax,%edx
  800fae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800fb1:	d3 e7                	shl    %cl,%edi
  800fb3:	09 c2                	or     %eax,%edx
  800fb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fb8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800fbb:	89 f7                	mov    %esi,%edi
  800fbd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800fc0:	89 da                	mov    %ebx,%edx
  800fc2:	89 c1                	mov    %eax,%ecx
  800fc4:	d3 ea                	shr    %cl,%edx
  800fc6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800fca:	d3 e3                	shl    %cl,%ebx
  800fcc:	89 c1                	mov    %eax,%ecx
  800fce:	d3 ef                	shr    %cl,%edi
  800fd0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800fd4:	89 f8                	mov    %edi,%eax
  800fd6:	d3 e6                	shl    %cl,%esi
  800fd8:	09 d8                	or     %ebx,%eax
  800fda:	f7 75 dc             	divl   -0x24(%ebp)
  800fdd:	89 d3                	mov    %edx,%ebx
  800fdf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800fe2:	89 f7                	mov    %esi,%edi
  800fe4:	f7 65 d8             	mull   -0x28(%ebp)
  800fe7:	89 c6                	mov    %eax,%esi
  800fe9:	89 d1                	mov    %edx,%ecx
  800feb:	39 d3                	cmp    %edx,%ebx
  800fed:	72 06                	jb     800ff5 <__umoddi3+0x105>
  800fef:	75 0e                	jne    800fff <__umoddi3+0x10f>
  800ff1:	39 c7                	cmp    %eax,%edi
  800ff3:	73 0a                	jae    800fff <__umoddi3+0x10f>
  800ff5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800ff8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800ffb:	89 d1                	mov    %edx,%ecx
  800ffd:	89 c6                	mov    %eax,%esi
  800fff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801002:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801005:	29 f0                	sub    %esi,%eax
  801007:	19 cb                	sbb    %ecx,%ebx
  801009:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80100d:	89 da                	mov    %ebx,%edx
  80100f:	d3 e2                	shl    %cl,%edx
  801011:	89 f9                	mov    %edi,%ecx
  801013:	d3 e8                	shr    %cl,%eax
  801015:	d3 eb                	shr    %cl,%ebx
  801017:	09 d0                	or     %edx,%eax
  801019:	89 da                	mov    %ebx,%edx
  80101b:	83 c4 2c             	add    $0x2c,%esp
  80101e:	5b                   	pop    %ebx
  80101f:	5e                   	pop    %esi
  801020:	5f                   	pop    %edi
  801021:	5d                   	pop    %ebp
  801022:	c3                   	ret
  801023:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  801028:	89 da                	mov    %ebx,%edx
  80102a:	29 fe                	sub    %edi,%esi
  80102c:	19 c2                	sbb    %eax,%edx
  80102e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  801031:	e9 25 ff ff ff       	jmp    800f5b <__umoddi3+0x6b>
