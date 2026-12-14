
obj/user/breakpoint:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 04 00 00 00       	call   800035 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	cc                   	int3
  800034:	c3                   	ret

00800035 <libmain>:
  800035:	55                   	push   %ebp
  800036:	89 e5                	mov    %esp,%ebp
  800038:	56                   	push   %esi
  800039:	53                   	push   %ebx
  80003a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80003d:	8b 75 0c             	mov    0xc(%ebp),%esi
  800040:	e8 01 01 00 00       	call   800146 <sys_getenvid>
  800045:	85 c0                	test   %eax,%eax
  800047:	78 12                	js     80005b <libmain+0x26>
  800049:	25 ff 03 00 00       	and    $0x3ff,%eax
  80004e:	c1 e0 07             	shl    $0x7,%eax
  800051:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800056:	a3 04 20 80 00       	mov    %eax,0x802004
  80005b:	85 db                	test   %ebx,%ebx
  80005d:	7e 07                	jle    800066 <libmain+0x31>
  80005f:	8b 06                	mov    (%esi),%eax
  800061:	a3 00 20 80 00       	mov    %eax,0x802000
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	56                   	push   %esi
  80006a:	53                   	push   %ebx
  80006b:	e8 c3 ff ff ff       	call   800033 <umain>
  800070:	e8 0a 00 00 00       	call   80007f <exit>
  800075:	83 c4 10             	add    $0x10,%esp
  800078:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80007b:	5b                   	pop    %ebx
  80007c:	5e                   	pop    %esi
  80007d:	5d                   	pop    %ebp
  80007e:	c3                   	ret

0080007f <exit>:
  80007f:	55                   	push   %ebp
  800080:	89 e5                	mov    %esp,%ebp
  800082:	83 ec 14             	sub    $0x14,%esp
  800085:	6a 00                	push   $0x0
  800087:	e8 98 00 00 00       	call   800124 <sys_env_destroy>
  80008c:	83 c4 10             	add    $0x10,%esp
  80008f:	c9                   	leave
  800090:	c3                   	ret

00800091 <syscall>:
  800091:	55                   	push   %ebp
  800092:	89 e5                	mov    %esp,%ebp
  800094:	57                   	push   %edi
  800095:	56                   	push   %esi
  800096:	53                   	push   %ebx
  800097:	83 ec 1c             	sub    $0x1c,%esp
  80009a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80009d:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000a0:	89 ca                	mov    %ecx,%edx
  8000a2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000a5:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000a8:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000ab:	8b 75 14             	mov    0x14(%ebp),%esi
  8000ae:	cd 30                	int    $0x30
  8000b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000b4:	74 04                	je     8000ba <syscall+0x29>
  8000b6:	85 c0                	test   %eax,%eax
  8000b8:	7f 08                	jg     8000c2 <syscall+0x31>
  8000ba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000bd:	5b                   	pop    %ebx
  8000be:	5e                   	pop    %esi
  8000bf:	5f                   	pop    %edi
  8000c0:	5d                   	pop    %ebp
  8000c1:	c3                   	ret
  8000c2:	83 ec 0c             	sub    $0xc,%esp
  8000c5:	50                   	push   %eax
  8000c6:	ff 75 e0             	push   -0x20(%ebp)
  8000c9:	68 ca 0e 80 00       	push   $0x800eca
  8000ce:	6a 1e                	push   $0x1e
  8000d0:	68 e7 0e 80 00       	push   $0x800ee7
  8000d5:	e8 f6 01 00 00       	call   8002d0 <_panic>

008000da <sys_cputs>:
  8000da:	55                   	push   %ebp
  8000db:	89 e5                	mov    %esp,%ebp
  8000dd:	83 ec 08             	sub    $0x8,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 00                	push   $0x0
  8000e4:	6a 00                	push   $0x0
  8000e6:	ff 75 0c             	push   0xc(%ebp)
  8000e9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8000f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8000f6:	e8 96 ff ff ff       	call   800091 <syscall>
  8000fb:	83 c4 10             	add    $0x10,%esp
  8000fe:	c9                   	leave
  8000ff:	c3                   	ret

00800100 <sys_cgetc>:
  800100:	55                   	push   %ebp
  800101:	89 e5                	mov    %esp,%ebp
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	6a 00                	push   $0x0
  800108:	6a 00                	push   $0x0
  80010a:	6a 00                	push   $0x0
  80010c:	6a 00                	push   $0x0
  80010e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800113:	ba 00 00 00 00       	mov    $0x0,%edx
  800118:	b8 01 00 00 00       	mov    $0x1,%eax
  80011d:	e8 6f ff ff ff       	call   800091 <syscall>
  800122:	c9                   	leave
  800123:	c3                   	ret

00800124 <sys_env_destroy>:
  800124:	55                   	push   %ebp
  800125:	89 e5                	mov    %esp,%ebp
  800127:	83 ec 08             	sub    $0x8,%esp
  80012a:	6a 00                	push   $0x0
  80012c:	6a 00                	push   $0x0
  80012e:	6a 00                	push   $0x0
  800130:	6a 00                	push   $0x0
  800132:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800135:	ba 01 00 00 00       	mov    $0x1,%edx
  80013a:	b8 03 00 00 00       	mov    $0x3,%eax
  80013f:	e8 4d ff ff ff       	call   800091 <syscall>
  800144:	c9                   	leave
  800145:	c3                   	ret

00800146 <sys_getenvid>:
  800146:	55                   	push   %ebp
  800147:	89 e5                	mov    %esp,%ebp
  800149:	83 ec 08             	sub    $0x8,%esp
  80014c:	6a 00                	push   $0x0
  80014e:	6a 00                	push   $0x0
  800150:	6a 00                	push   $0x0
  800152:	6a 00                	push   $0x0
  800154:	b9 00 00 00 00       	mov    $0x0,%ecx
  800159:	ba 00 00 00 00       	mov    $0x0,%edx
  80015e:	b8 02 00 00 00       	mov    $0x2,%eax
  800163:	e8 29 ff ff ff       	call   800091 <syscall>
  800168:	c9                   	leave
  800169:	c3                   	ret

0080016a <sys_yield>:
  80016a:	55                   	push   %ebp
  80016b:	89 e5                	mov    %esp,%ebp
  80016d:	83 ec 08             	sub    $0x8,%esp
  800170:	6a 00                	push   $0x0
  800172:	6a 00                	push   $0x0
  800174:	6a 00                	push   $0x0
  800176:	6a 00                	push   $0x0
  800178:	b9 00 00 00 00       	mov    $0x0,%ecx
  80017d:	ba 00 00 00 00       	mov    $0x0,%edx
  800182:	b8 0a 00 00 00       	mov    $0xa,%eax
  800187:	e8 05 ff ff ff       	call   800091 <syscall>
  80018c:	83 c4 10             	add    $0x10,%esp
  80018f:	c9                   	leave
  800190:	c3                   	ret

00800191 <sys_page_alloc>:
  800191:	55                   	push   %ebp
  800192:	89 e5                	mov    %esp,%ebp
  800194:	83 ec 08             	sub    $0x8,%esp
  800197:	6a 00                	push   $0x0
  800199:	6a 00                	push   $0x0
  80019b:	ff 75 10             	push   0x10(%ebp)
  80019e:	ff 75 0c             	push   0xc(%ebp)
  8001a1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001a4:	ba 01 00 00 00       	mov    $0x1,%edx
  8001a9:	b8 04 00 00 00       	mov    $0x4,%eax
  8001ae:	e8 de fe ff ff       	call   800091 <syscall>
  8001b3:	c9                   	leave
  8001b4:	c3                   	ret

008001b5 <sys_page_map>:
  8001b5:	55                   	push   %ebp
  8001b6:	89 e5                	mov    %esp,%ebp
  8001b8:	83 ec 08             	sub    $0x8,%esp
  8001bb:	ff 75 18             	push   0x18(%ebp)
  8001be:	ff 75 14             	push   0x14(%ebp)
  8001c1:	ff 75 10             	push   0x10(%ebp)
  8001c4:	ff 75 0c             	push   0xc(%ebp)
  8001c7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8001cf:	b8 05 00 00 00       	mov    $0x5,%eax
  8001d4:	e8 b8 fe ff ff       	call   800091 <syscall>
  8001d9:	c9                   	leave
  8001da:	c3                   	ret

008001db <sys_page_unmap>:
  8001db:	55                   	push   %ebp
  8001dc:	89 e5                	mov    %esp,%ebp
  8001de:	83 ec 08             	sub    $0x8,%esp
  8001e1:	6a 00                	push   $0x0
  8001e3:	6a 00                	push   $0x0
  8001e5:	6a 00                	push   $0x0
  8001e7:	ff 75 0c             	push   0xc(%ebp)
  8001ea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ed:	ba 01 00 00 00       	mov    $0x1,%edx
  8001f2:	b8 06 00 00 00       	mov    $0x6,%eax
  8001f7:	e8 95 fe ff ff       	call   800091 <syscall>
  8001fc:	c9                   	leave
  8001fd:	c3                   	ret

008001fe <sys_env_set_status>:
  8001fe:	55                   	push   %ebp
  8001ff:	89 e5                	mov    %esp,%ebp
  800201:	83 ec 08             	sub    $0x8,%esp
  800204:	6a 00                	push   $0x0
  800206:	6a 00                	push   $0x0
  800208:	6a 00                	push   $0x0
  80020a:	ff 75 0c             	push   0xc(%ebp)
  80020d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800210:	ba 01 00 00 00       	mov    $0x1,%edx
  800215:	b8 08 00 00 00       	mov    $0x8,%eax
  80021a:	e8 72 fe ff ff       	call   800091 <syscall>
  80021f:	c9                   	leave
  800220:	c3                   	ret

00800221 <sys_env_set_pgfault_upcall>:
  800221:	55                   	push   %ebp
  800222:	89 e5                	mov    %esp,%ebp
  800224:	83 ec 08             	sub    $0x8,%esp
  800227:	6a 00                	push   $0x0
  800229:	6a 00                	push   $0x0
  80022b:	6a 00                	push   $0x0
  80022d:	ff 75 0c             	push   0xc(%ebp)
  800230:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800233:	ba 01 00 00 00       	mov    $0x1,%edx
  800238:	b8 09 00 00 00       	mov    $0x9,%eax
  80023d:	e8 4f fe ff ff       	call   800091 <syscall>
  800242:	c9                   	leave
  800243:	c3                   	ret

00800244 <sys_ipc_try_send>:
  800244:	55                   	push   %ebp
  800245:	89 e5                	mov    %esp,%ebp
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	6a 00                	push   $0x0
  80024c:	ff 75 14             	push   0x14(%ebp)
  80024f:	ff 75 10             	push   0x10(%ebp)
  800252:	ff 75 0c             	push   0xc(%ebp)
  800255:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800258:	ba 00 00 00 00       	mov    $0x0,%edx
  80025d:	b8 0b 00 00 00       	mov    $0xb,%eax
  800262:	e8 2a fe ff ff       	call   800091 <syscall>
  800267:	c9                   	leave
  800268:	c3                   	ret

00800269 <sys_ipc_recv>:
  800269:	55                   	push   %ebp
  80026a:	89 e5                	mov    %esp,%ebp
  80026c:	83 ec 08             	sub    $0x8,%esp
  80026f:	6a 00                	push   $0x0
  800271:	6a 00                	push   $0x0
  800273:	6a 00                	push   $0x0
  800275:	6a 00                	push   $0x0
  800277:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80027a:	ba 01 00 00 00       	mov    $0x1,%edx
  80027f:	b8 0c 00 00 00       	mov    $0xc,%eax
  800284:	e8 08 fe ff ff       	call   800091 <syscall>
  800289:	c9                   	leave
  80028a:	c3                   	ret

0080028b <sys_env_get_priority>:
  80028b:	55                   	push   %ebp
  80028c:	89 e5                	mov    %esp,%ebp
  80028e:	83 ec 08             	sub    $0x8,%esp
  800291:	6a 00                	push   $0x0
  800293:	6a 00                	push   $0x0
  800295:	6a 00                	push   $0x0
  800297:	6a 00                	push   $0x0
  800299:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80029c:	ba 00 00 00 00       	mov    $0x0,%edx
  8002a1:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002a6:	e8 e6 fd ff ff       	call   800091 <syscall>
  8002ab:	c9                   	leave
  8002ac:	c3                   	ret

008002ad <sys_env_set_priority>:
  8002ad:	55                   	push   %ebp
  8002ae:	89 e5                	mov    %esp,%ebp
  8002b0:	83 ec 08             	sub    $0x8,%esp
  8002b3:	6a 00                	push   $0x0
  8002b5:	6a 00                	push   $0x0
  8002b7:	6a 00                	push   $0x0
  8002b9:	ff 75 0c             	push   0xc(%ebp)
  8002bc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c4:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002c9:	e8 c3 fd ff ff       	call   800091 <syscall>
  8002ce:	c9                   	leave
  8002cf:	c3                   	ret

008002d0 <_panic>:
  8002d0:	55                   	push   %ebp
  8002d1:	89 e5                	mov    %esp,%ebp
  8002d3:	56                   	push   %esi
  8002d4:	53                   	push   %ebx
  8002d5:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002d8:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002de:	e8 63 fe ff ff       	call   800146 <sys_getenvid>
  8002e3:	83 ec 0c             	sub    $0xc,%esp
  8002e6:	ff 75 0c             	push   0xc(%ebp)
  8002e9:	ff 75 08             	push   0x8(%ebp)
  8002ec:	56                   	push   %esi
  8002ed:	50                   	push   %eax
  8002ee:	68 b0 0f 80 00       	push   $0x800fb0
  8002f3:	e8 b3 00 00 00       	call   8003ab <cprintf>
  8002f8:	83 c4 18             	add    $0x18,%esp
  8002fb:	53                   	push   %ebx
  8002fc:	ff 75 10             	push   0x10(%ebp)
  8002ff:	e8 56 00 00 00       	call   80035a <vcprintf>
  800304:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  80030b:	e8 9b 00 00 00       	call   8003ab <cprintf>
  800310:	83 c4 10             	add    $0x10,%esp
  800313:	cc                   	int3
  800314:	eb fd                	jmp    800313 <_panic+0x43>

00800316 <putch>:
  800316:	55                   	push   %ebp
  800317:	89 e5                	mov    %esp,%ebp
  800319:	53                   	push   %ebx
  80031a:	83 ec 04             	sub    $0x4,%esp
  80031d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800320:	8b 13                	mov    (%ebx),%edx
  800322:	8d 42 01             	lea    0x1(%edx),%eax
  800325:	89 03                	mov    %eax,(%ebx)
  800327:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80032a:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80032e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800333:	74 09                	je     80033e <putch+0x28>
  800335:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800339:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80033c:	c9                   	leave
  80033d:	c3                   	ret
  80033e:	83 ec 08             	sub    $0x8,%esp
  800341:	68 ff 00 00 00       	push   $0xff
  800346:	8d 43 08             	lea    0x8(%ebx),%eax
  800349:	50                   	push   %eax
  80034a:	e8 8b fd ff ff       	call   8000da <sys_cputs>
  80034f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800355:	83 c4 10             	add    $0x10,%esp
  800358:	eb db                	jmp    800335 <putch+0x1f>

0080035a <vcprintf>:
  80035a:	55                   	push   %ebp
  80035b:	89 e5                	mov    %esp,%ebp
  80035d:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800363:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80036a:	00 00 00 
  80036d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800374:	00 00 00 
  800377:	ff 75 0c             	push   0xc(%ebp)
  80037a:	ff 75 08             	push   0x8(%ebp)
  80037d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800383:	50                   	push   %eax
  800384:	68 16 03 80 00       	push   $0x800316
  800389:	e8 74 01 00 00       	call   800502 <vprintfmt>
  80038e:	83 c4 08             	add    $0x8,%esp
  800391:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800397:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  80039d:	50                   	push   %eax
  80039e:	e8 37 fd ff ff       	call   8000da <sys_cputs>
  8003a3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003a9:	c9                   	leave
  8003aa:	c3                   	ret

008003ab <cprintf>:
  8003ab:	55                   	push   %ebp
  8003ac:	89 e5                	mov    %esp,%ebp
  8003ae:	83 ec 10             	sub    $0x10,%esp
  8003b1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003b4:	50                   	push   %eax
  8003b5:	ff 75 08             	push   0x8(%ebp)
  8003b8:	e8 9d ff ff ff       	call   80035a <vcprintf>
  8003bd:	c9                   	leave
  8003be:	c3                   	ret

008003bf <printnum>:
  8003bf:	55                   	push   %ebp
  8003c0:	89 e5                	mov    %esp,%ebp
  8003c2:	57                   	push   %edi
  8003c3:	56                   	push   %esi
  8003c4:	53                   	push   %ebx
  8003c5:	83 ec 1c             	sub    $0x1c,%esp
  8003c8:	89 c7                	mov    %eax,%edi
  8003ca:	89 d6                	mov    %edx,%esi
  8003cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d2:	89 d1                	mov    %edx,%ecx
  8003d4:	89 c2                	mov    %eax,%edx
  8003d6:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003d9:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8003df:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003e2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003e5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003ec:	39 c2                	cmp    %eax,%edx
  8003ee:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8003f1:	72 3e                	jb     800431 <printnum+0x72>
  8003f3:	83 ec 0c             	sub    $0xc,%esp
  8003f6:	ff 75 18             	push   0x18(%ebp)
  8003f9:	83 eb 01             	sub    $0x1,%ebx
  8003fc:	53                   	push   %ebx
  8003fd:	50                   	push   %eax
  8003fe:	83 ec 08             	sub    $0x8,%esp
  800401:	ff 75 e4             	push   -0x1c(%ebp)
  800404:	ff 75 e0             	push   -0x20(%ebp)
  800407:	ff 75 dc             	push   -0x24(%ebp)
  80040a:	ff 75 d8             	push   -0x28(%ebp)
  80040d:	e8 1e 08 00 00       	call   800c30 <__udivdi3>
  800412:	83 c4 18             	add    $0x18,%esp
  800415:	52                   	push   %edx
  800416:	50                   	push   %eax
  800417:	89 f2                	mov    %esi,%edx
  800419:	89 f8                	mov    %edi,%eax
  80041b:	e8 9f ff ff ff       	call   8003bf <printnum>
  800420:	83 c4 20             	add    $0x20,%esp
  800423:	eb 13                	jmp    800438 <printnum+0x79>
  800425:	83 ec 08             	sub    $0x8,%esp
  800428:	56                   	push   %esi
  800429:	ff 75 18             	push   0x18(%ebp)
  80042c:	ff d7                	call   *%edi
  80042e:	83 c4 10             	add    $0x10,%esp
  800431:	83 eb 01             	sub    $0x1,%ebx
  800434:	85 db                	test   %ebx,%ebx
  800436:	7f ed                	jg     800425 <printnum+0x66>
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	56                   	push   %esi
  80043c:	83 ec 04             	sub    $0x4,%esp
  80043f:	ff 75 e4             	push   -0x1c(%ebp)
  800442:	ff 75 e0             	push   -0x20(%ebp)
  800445:	ff 75 dc             	push   -0x24(%ebp)
  800448:	ff 75 d8             	push   -0x28(%ebp)
  80044b:	e8 10 09 00 00       	call   800d60 <__umoddi3>
  800450:	83 c4 14             	add    $0x14,%esp
  800453:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  80045a:	50                   	push   %eax
  80045b:	ff d7                	call   *%edi
  80045d:	83 c4 10             	add    $0x10,%esp
  800460:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800463:	5b                   	pop    %ebx
  800464:	5e                   	pop    %esi
  800465:	5f                   	pop    %edi
  800466:	5d                   	pop    %ebp
  800467:	c3                   	ret

00800468 <getuint>:
  800468:	83 fa 01             	cmp    $0x1,%edx
  80046b:	7f 13                	jg     800480 <getuint+0x18>
  80046d:	85 d2                	test   %edx,%edx
  80046f:	74 1c                	je     80048d <getuint+0x25>
  800471:	8b 10                	mov    (%eax),%edx
  800473:	8d 4a 04             	lea    0x4(%edx),%ecx
  800476:	89 08                	mov    %ecx,(%eax)
  800478:	8b 02                	mov    (%edx),%eax
  80047a:	ba 00 00 00 00       	mov    $0x0,%edx
  80047f:	c3                   	ret
  800480:	8b 10                	mov    (%eax),%edx
  800482:	8d 4a 08             	lea    0x8(%edx),%ecx
  800485:	89 08                	mov    %ecx,(%eax)
  800487:	8b 02                	mov    (%edx),%eax
  800489:	8b 52 04             	mov    0x4(%edx),%edx
  80048c:	c3                   	ret
  80048d:	8b 10                	mov    (%eax),%edx
  80048f:	8d 4a 04             	lea    0x4(%edx),%ecx
  800492:	89 08                	mov    %ecx,(%eax)
  800494:	8b 02                	mov    (%edx),%eax
  800496:	ba 00 00 00 00       	mov    $0x0,%edx
  80049b:	c3                   	ret

0080049c <getint>:
  80049c:	83 fa 01             	cmp    $0x1,%edx
  80049f:	7f 0f                	jg     8004b0 <getint+0x14>
  8004a1:	85 d2                	test   %edx,%edx
  8004a3:	74 18                	je     8004bd <getint+0x21>
  8004a5:	8b 10                	mov    (%eax),%edx
  8004a7:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004aa:	89 08                	mov    %ecx,(%eax)
  8004ac:	8b 02                	mov    (%edx),%eax
  8004ae:	99                   	cltd
  8004af:	c3                   	ret
  8004b0:	8b 10                	mov    (%eax),%edx
  8004b2:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004b5:	89 08                	mov    %ecx,(%eax)
  8004b7:	8b 02                	mov    (%edx),%eax
  8004b9:	8b 52 04             	mov    0x4(%edx),%edx
  8004bc:	c3                   	ret
  8004bd:	8b 10                	mov    (%eax),%edx
  8004bf:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004c2:	89 08                	mov    %ecx,(%eax)
  8004c4:	8b 02                	mov    (%edx),%eax
  8004c6:	99                   	cltd
  8004c7:	c3                   	ret

008004c8 <sprintputch>:
  8004c8:	55                   	push   %ebp
  8004c9:	89 e5                	mov    %esp,%ebp
  8004cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ce:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004d2:	8b 10                	mov    (%eax),%edx
  8004d4:	3b 50 04             	cmp    0x4(%eax),%edx
  8004d7:	73 0a                	jae    8004e3 <sprintputch+0x1b>
  8004d9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004dc:	89 08                	mov    %ecx,(%eax)
  8004de:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e1:	88 02                	mov    %al,(%edx)
  8004e3:	5d                   	pop    %ebp
  8004e4:	c3                   	ret

008004e5 <printfmt>:
  8004e5:	55                   	push   %ebp
  8004e6:	89 e5                	mov    %esp,%ebp
  8004e8:	83 ec 08             	sub    $0x8,%esp
  8004eb:	8d 45 14             	lea    0x14(%ebp),%eax
  8004ee:	50                   	push   %eax
  8004ef:	ff 75 10             	push   0x10(%ebp)
  8004f2:	ff 75 0c             	push   0xc(%ebp)
  8004f5:	ff 75 08             	push   0x8(%ebp)
  8004f8:	e8 05 00 00 00       	call   800502 <vprintfmt>
  8004fd:	83 c4 10             	add    $0x10,%esp
  800500:	c9                   	leave
  800501:	c3                   	ret

00800502 <vprintfmt>:
  800502:	55                   	push   %ebp
  800503:	89 e5                	mov    %esp,%ebp
  800505:	57                   	push   %edi
  800506:	56                   	push   %esi
  800507:	53                   	push   %ebx
  800508:	83 ec 2c             	sub    $0x2c,%esp
  80050b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80050e:	8b 75 0c             	mov    0xc(%ebp),%esi
  800511:	8b 7d 10             	mov    0x10(%ebp),%edi
  800514:	eb 0a                	jmp    800520 <vprintfmt+0x1e>
  800516:	83 ec 08             	sub    $0x8,%esp
  800519:	56                   	push   %esi
  80051a:	50                   	push   %eax
  80051b:	ff d3                	call   *%ebx
  80051d:	83 c4 10             	add    $0x10,%esp
  800520:	83 c7 01             	add    $0x1,%edi
  800523:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800527:	83 f8 25             	cmp    $0x25,%eax
  80052a:	74 0c                	je     800538 <vprintfmt+0x36>
  80052c:	85 c0                	test   %eax,%eax
  80052e:	75 e6                	jne    800516 <vprintfmt+0x14>
  800530:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800533:	5b                   	pop    %ebx
  800534:	5e                   	pop    %esi
  800535:	5f                   	pop    %edi
  800536:	5d                   	pop    %ebp
  800537:	c3                   	ret
  800538:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80053c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800543:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80054a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800551:	b9 00 00 00 00       	mov    $0x0,%ecx
  800556:	8d 47 01             	lea    0x1(%edi),%eax
  800559:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80055c:	0f b6 17             	movzbl (%edi),%edx
  80055f:	8d 42 dd             	lea    -0x23(%edx),%eax
  800562:	3c 55                	cmp    $0x55,%al
  800564:	0f 87 c3 02 00 00    	ja     80082d <vprintfmt+0x32b>
  80056a:	0f b6 c0             	movzbl %al,%eax
  80056d:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  800574:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800577:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80057b:	eb d9                	jmp    800556 <vprintfmt+0x54>
  80057d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800580:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800584:	eb d0                	jmp    800556 <vprintfmt+0x54>
  800586:	0f b6 d2             	movzbl %dl,%edx
  800589:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80058c:	b8 00 00 00 00       	mov    $0x0,%eax
  800591:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800594:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800597:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80059b:	0f be 17             	movsbl (%edi),%edx
  80059e:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005a1:	83 f9 09             	cmp    $0x9,%ecx
  8005a4:	77 52                	ja     8005f8 <vprintfmt+0xf6>
  8005a6:	83 c7 01             	add    $0x1,%edi
  8005a9:	eb e9                	jmp    800594 <vprintfmt+0x92>
  8005ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8005ae:	8d 50 04             	lea    0x4(%eax),%edx
  8005b1:	89 55 14             	mov    %edx,0x14(%ebp)
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005b9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005bc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005c0:	79 94                	jns    800556 <vprintfmt+0x54>
  8005c2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005c8:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005cf:	eb 85                	jmp    800556 <vprintfmt+0x54>
  8005d1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005d4:	85 d2                	test   %edx,%edx
  8005d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8005db:	0f 49 c2             	cmovns %edx,%eax
  8005de:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005e1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005e4:	e9 6d ff ff ff       	jmp    800556 <vprintfmt+0x54>
  8005e9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ec:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8005f3:	e9 5e ff ff ff       	jmp    800556 <vprintfmt+0x54>
  8005f8:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8005fb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005fe:	eb bc                	jmp    8005bc <vprintfmt+0xba>
  800600:	83 c1 01             	add    $0x1,%ecx
  800603:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800606:	e9 4b ff ff ff       	jmp    800556 <vprintfmt+0x54>
  80060b:	8b 45 14             	mov    0x14(%ebp),%eax
  80060e:	8d 50 04             	lea    0x4(%eax),%edx
  800611:	89 55 14             	mov    %edx,0x14(%ebp)
  800614:	83 ec 08             	sub    $0x8,%esp
  800617:	56                   	push   %esi
  800618:	ff 30                	push   (%eax)
  80061a:	ff d3                	call   *%ebx
  80061c:	83 c4 10             	add    $0x10,%esp
  80061f:	e9 a0 01 00 00       	jmp    8007c4 <vprintfmt+0x2c2>
  800624:	8b 45 14             	mov    0x14(%ebp),%eax
  800627:	8d 50 04             	lea    0x4(%eax),%edx
  80062a:	89 55 14             	mov    %edx,0x14(%ebp)
  80062d:	8b 10                	mov    (%eax),%edx
  80062f:	89 d0                	mov    %edx,%eax
  800631:	f7 d8                	neg    %eax
  800633:	0f 48 c2             	cmovs  %edx,%eax
  800636:	83 f8 08             	cmp    $0x8,%eax
  800639:	7f 20                	jg     80065b <vprintfmt+0x159>
  80063b:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  800642:	85 d2                	test   %edx,%edx
  800644:	74 15                	je     80065b <vprintfmt+0x159>
  800646:	52                   	push   %edx
  800647:	68 18 0f 80 00       	push   $0x800f18
  80064c:	56                   	push   %esi
  80064d:	53                   	push   %ebx
  80064e:	e8 92 fe ff ff       	call   8004e5 <printfmt>
  800653:	83 c4 10             	add    $0x10,%esp
  800656:	e9 69 01 00 00       	jmp    8007c4 <vprintfmt+0x2c2>
  80065b:	50                   	push   %eax
  80065c:	68 0f 0f 80 00       	push   $0x800f0f
  800661:	56                   	push   %esi
  800662:	53                   	push   %ebx
  800663:	e8 7d fe ff ff       	call   8004e5 <printfmt>
  800668:	83 c4 10             	add    $0x10,%esp
  80066b:	e9 54 01 00 00       	jmp    8007c4 <vprintfmt+0x2c2>
  800670:	8b 45 14             	mov    0x14(%ebp),%eax
  800673:	8d 50 04             	lea    0x4(%eax),%edx
  800676:	89 55 14             	mov    %edx,0x14(%ebp)
  800679:	8b 08                	mov    (%eax),%ecx
  80067b:	85 c9                	test   %ecx,%ecx
  80067d:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  800682:	0f 45 c1             	cmovne %ecx,%eax
  800685:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800688:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80068c:	7e 06                	jle    800694 <vprintfmt+0x192>
  80068e:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800692:	75 0b                	jne    80069f <vprintfmt+0x19d>
  800694:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800697:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80069a:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80069d:	eb 5c                	jmp    8006fb <vprintfmt+0x1f9>
  80069f:	83 ec 08             	sub    $0x8,%esp
  8006a2:	ff 75 d0             	push   -0x30(%ebp)
  8006a5:	ff 75 cc             	push   -0x34(%ebp)
  8006a8:	e8 20 02 00 00       	call   8008cd <strnlen>
  8006ad:	89 c2                	mov    %eax,%edx
  8006af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b2:	29 d0                	sub    %edx,%eax
  8006b4:	83 c4 10             	add    $0x10,%esp
  8006b7:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006be:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006c1:	89 c3                	mov    %eax,%ebx
  8006c3:	eb 0e                	jmp    8006d3 <vprintfmt+0x1d1>
  8006c5:	83 ec 08             	sub    $0x8,%esp
  8006c8:	56                   	push   %esi
  8006c9:	57                   	push   %edi
  8006ca:	ff 55 08             	call   *0x8(%ebp)
  8006cd:	83 eb 01             	sub    $0x1,%ebx
  8006d0:	83 c4 10             	add    $0x10,%esp
  8006d3:	85 db                	test   %ebx,%ebx
  8006d5:	7f ee                	jg     8006c5 <vprintfmt+0x1c3>
  8006d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006da:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006dd:	85 c0                	test   %eax,%eax
  8006df:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e4:	0f 49 d0             	cmovns %eax,%edx
  8006e7:	29 d0                	sub    %edx,%eax
  8006e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006ec:	eb a6                	jmp    800694 <vprintfmt+0x192>
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	56                   	push   %esi
  8006f2:	52                   	push   %edx
  8006f3:	ff 55 08             	call   *0x8(%ebp)
  8006f6:	83 c4 10             	add    $0x10,%esp
  8006f9:	89 d9                	mov    %ebx,%ecx
  8006fb:	8d 59 01             	lea    0x1(%ecx),%ebx
  8006fe:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800702:	0f be d0             	movsbl %al,%edx
  800705:	85 d2                	test   %edx,%edx
  800707:	74 28                	je     800731 <vprintfmt+0x22f>
  800709:	85 ff                	test   %edi,%edi
  80070b:	78 05                	js     800712 <vprintfmt+0x210>
  80070d:	83 ef 01             	sub    $0x1,%edi
  800710:	78 2e                	js     800740 <vprintfmt+0x23e>
  800712:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800716:	74 d6                	je     8006ee <vprintfmt+0x1ec>
  800718:	0f be c0             	movsbl %al,%eax
  80071b:	83 e8 20             	sub    $0x20,%eax
  80071e:	83 f8 5e             	cmp    $0x5e,%eax
  800721:	76 cb                	jbe    8006ee <vprintfmt+0x1ec>
  800723:	83 ec 08             	sub    $0x8,%esp
  800726:	56                   	push   %esi
  800727:	6a 3f                	push   $0x3f
  800729:	ff 55 08             	call   *0x8(%ebp)
  80072c:	83 c4 10             	add    $0x10,%esp
  80072f:	eb c8                	jmp    8006f9 <vprintfmt+0x1f7>
  800731:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800734:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800737:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073a:	01 c7                	add    %eax,%edi
  80073c:	29 cf                	sub    %ecx,%edi
  80073e:	eb 13                	jmp    800753 <vprintfmt+0x251>
  800740:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800743:	eb ef                	jmp    800734 <vprintfmt+0x232>
  800745:	83 ec 08             	sub    $0x8,%esp
  800748:	56                   	push   %esi
  800749:	6a 20                	push   $0x20
  80074b:	ff d3                	call   *%ebx
  80074d:	83 ef 01             	sub    $0x1,%edi
  800750:	83 c4 10             	add    $0x10,%esp
  800753:	85 ff                	test   %edi,%edi
  800755:	7f ee                	jg     800745 <vprintfmt+0x243>
  800757:	eb 6b                	jmp    8007c4 <vprintfmt+0x2c2>
  800759:	89 ca                	mov    %ecx,%edx
  80075b:	8d 45 14             	lea    0x14(%ebp),%eax
  80075e:	e8 39 fd ff ff       	call   80049c <getint>
  800763:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800766:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800769:	85 d2                	test   %edx,%edx
  80076b:	78 0b                	js     800778 <vprintfmt+0x276>
  80076d:	89 d1                	mov    %edx,%ecx
  80076f:	89 c2                	mov    %eax,%edx
  800771:	bf 0a 00 00 00       	mov    $0xa,%edi
  800776:	eb 32                	jmp    8007aa <vprintfmt+0x2a8>
  800778:	83 ec 08             	sub    $0x8,%esp
  80077b:	56                   	push   %esi
  80077c:	6a 2d                	push   $0x2d
  80077e:	ff d3                	call   *%ebx
  800780:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800783:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800786:	f7 da                	neg    %edx
  800788:	83 d1 00             	adc    $0x0,%ecx
  80078b:	f7 d9                	neg    %ecx
  80078d:	83 c4 10             	add    $0x10,%esp
  800790:	bf 0a 00 00 00       	mov    $0xa,%edi
  800795:	eb 13                	jmp    8007aa <vprintfmt+0x2a8>
  800797:	89 ca                	mov    %ecx,%edx
  800799:	8d 45 14             	lea    0x14(%ebp),%eax
  80079c:	e8 c7 fc ff ff       	call   800468 <getuint>
  8007a1:	89 d1                	mov    %edx,%ecx
  8007a3:	89 c2                	mov    %eax,%edx
  8007a5:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007b1:	50                   	push   %eax
  8007b2:	ff 75 e0             	push   -0x20(%ebp)
  8007b5:	57                   	push   %edi
  8007b6:	51                   	push   %ecx
  8007b7:	52                   	push   %edx
  8007b8:	89 f2                	mov    %esi,%edx
  8007ba:	89 d8                	mov    %ebx,%eax
  8007bc:	e8 fe fb ff ff       	call   8003bf <printnum>
  8007c1:	83 c4 20             	add    $0x20,%esp
  8007c4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007c7:	e9 54 fd ff ff       	jmp    800520 <vprintfmt+0x1e>
  8007cc:	89 ca                	mov    %ecx,%edx
  8007ce:	8d 45 14             	lea    0x14(%ebp),%eax
  8007d1:	e8 92 fc ff ff       	call   800468 <getuint>
  8007d6:	89 d1                	mov    %edx,%ecx
  8007d8:	89 c2                	mov    %eax,%edx
  8007da:	bf 08 00 00 00       	mov    $0x8,%edi
  8007df:	eb c9                	jmp    8007aa <vprintfmt+0x2a8>
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	56                   	push   %esi
  8007e5:	6a 30                	push   $0x30
  8007e7:	ff d3                	call   *%ebx
  8007e9:	83 c4 08             	add    $0x8,%esp
  8007ec:	56                   	push   %esi
  8007ed:	6a 78                	push   $0x78
  8007ef:	ff d3                	call   *%ebx
  8007f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f4:	8d 50 04             	lea    0x4(%eax),%edx
  8007f7:	89 55 14             	mov    %edx,0x14(%ebp)
  8007fa:	8b 10                	mov    (%eax),%edx
  8007fc:	b9 00 00 00 00       	mov    $0x0,%ecx
  800801:	83 c4 10             	add    $0x10,%esp
  800804:	bf 10 00 00 00       	mov    $0x10,%edi
  800809:	eb 9f                	jmp    8007aa <vprintfmt+0x2a8>
  80080b:	89 ca                	mov    %ecx,%edx
  80080d:	8d 45 14             	lea    0x14(%ebp),%eax
  800810:	e8 53 fc ff ff       	call   800468 <getuint>
  800815:	89 d1                	mov    %edx,%ecx
  800817:	89 c2                	mov    %eax,%edx
  800819:	bf 10 00 00 00       	mov    $0x10,%edi
  80081e:	eb 8a                	jmp    8007aa <vprintfmt+0x2a8>
  800820:	83 ec 08             	sub    $0x8,%esp
  800823:	56                   	push   %esi
  800824:	6a 25                	push   $0x25
  800826:	ff d3                	call   *%ebx
  800828:	83 c4 10             	add    $0x10,%esp
  80082b:	eb 97                	jmp    8007c4 <vprintfmt+0x2c2>
  80082d:	83 ec 08             	sub    $0x8,%esp
  800830:	56                   	push   %esi
  800831:	6a 25                	push   $0x25
  800833:	ff d3                	call   *%ebx
  800835:	83 c4 10             	add    $0x10,%esp
  800838:	89 f8                	mov    %edi,%eax
  80083a:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  80083e:	74 05                	je     800845 <vprintfmt+0x343>
  800840:	83 e8 01             	sub    $0x1,%eax
  800843:	eb f5                	jmp    80083a <vprintfmt+0x338>
  800845:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800848:	e9 77 ff ff ff       	jmp    8007c4 <vprintfmt+0x2c2>

0080084d <vsnprintf>:
  80084d:	55                   	push   %ebp
  80084e:	89 e5                	mov    %esp,%ebp
  800850:	83 ec 18             	sub    $0x18,%esp
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	8b 55 0c             	mov    0xc(%ebp),%edx
  800859:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80085c:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800860:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800863:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80086a:	85 c0                	test   %eax,%eax
  80086c:	74 26                	je     800894 <vsnprintf+0x47>
  80086e:	85 d2                	test   %edx,%edx
  800870:	7e 22                	jle    800894 <vsnprintf+0x47>
  800872:	ff 75 14             	push   0x14(%ebp)
  800875:	ff 75 10             	push   0x10(%ebp)
  800878:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80087b:	50                   	push   %eax
  80087c:	68 c8 04 80 00       	push   $0x8004c8
  800881:	e8 7c fc ff ff       	call   800502 <vprintfmt>
  800886:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800889:	c6 00 00             	movb   $0x0,(%eax)
  80088c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80088f:	83 c4 10             	add    $0x10,%esp
  800892:	c9                   	leave
  800893:	c3                   	ret
  800894:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800899:	eb f7                	jmp    800892 <vsnprintf+0x45>

0080089b <snprintf>:
  80089b:	55                   	push   %ebp
  80089c:	89 e5                	mov    %esp,%ebp
  80089e:	83 ec 08             	sub    $0x8,%esp
  8008a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a4:	50                   	push   %eax
  8008a5:	ff 75 10             	push   0x10(%ebp)
  8008a8:	ff 75 0c             	push   0xc(%ebp)
  8008ab:	ff 75 08             	push   0x8(%ebp)
  8008ae:	e8 9a ff ff ff       	call   80084d <vsnprintf>
  8008b3:	c9                   	leave
  8008b4:	c3                   	ret

008008b5 <strlen>:
  8008b5:	55                   	push   %ebp
  8008b6:	89 e5                	mov    %esp,%ebp
  8008b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8008bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c0:	eb 03                	jmp    8008c5 <strlen+0x10>
  8008c2:	83 c0 01             	add    $0x1,%eax
  8008c5:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008c9:	75 f7                	jne    8008c2 <strlen+0xd>
  8008cb:	5d                   	pop    %ebp
  8008cc:	c3                   	ret

008008cd <strnlen>:
  8008cd:	55                   	push   %ebp
  8008ce:	89 e5                	mov    %esp,%ebp
  8008d0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8008db:	eb 03                	jmp    8008e0 <strnlen+0x13>
  8008dd:	83 c0 01             	add    $0x1,%eax
  8008e0:	39 d0                	cmp    %edx,%eax
  8008e2:	74 08                	je     8008ec <strnlen+0x1f>
  8008e4:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008e8:	75 f3                	jne    8008dd <strnlen+0x10>
  8008ea:	89 c2                	mov    %eax,%edx
  8008ec:	89 d0                	mov    %edx,%eax
  8008ee:	5d                   	pop    %ebp
  8008ef:	c3                   	ret

008008f0 <strcpy>:
  8008f0:	55                   	push   %ebp
  8008f1:	89 e5                	mov    %esp,%ebp
  8008f3:	53                   	push   %ebx
  8008f4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008f7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8008ff:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800903:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800906:	83 c0 01             	add    $0x1,%eax
  800909:	84 d2                	test   %dl,%dl
  80090b:	75 f2                	jne    8008ff <strcpy+0xf>
  80090d:	89 c8                	mov    %ecx,%eax
  80090f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800912:	c9                   	leave
  800913:	c3                   	ret

00800914 <strcat>:
  800914:	55                   	push   %ebp
  800915:	89 e5                	mov    %esp,%ebp
  800917:	53                   	push   %ebx
  800918:	83 ec 10             	sub    $0x10,%esp
  80091b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80091e:	53                   	push   %ebx
  80091f:	e8 91 ff ff ff       	call   8008b5 <strlen>
  800924:	83 c4 08             	add    $0x8,%esp
  800927:	ff 75 0c             	push   0xc(%ebp)
  80092a:	01 d8                	add    %ebx,%eax
  80092c:	50                   	push   %eax
  80092d:	e8 be ff ff ff       	call   8008f0 <strcpy>
  800932:	89 d8                	mov    %ebx,%eax
  800934:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800937:	c9                   	leave
  800938:	c3                   	ret

00800939 <strncpy>:
  800939:	55                   	push   %ebp
  80093a:	89 e5                	mov    %esp,%ebp
  80093c:	56                   	push   %esi
  80093d:	53                   	push   %ebx
  80093e:	8b 75 08             	mov    0x8(%ebp),%esi
  800941:	8b 55 0c             	mov    0xc(%ebp),%edx
  800944:	89 f3                	mov    %esi,%ebx
  800946:	03 5d 10             	add    0x10(%ebp),%ebx
  800949:	89 f0                	mov    %esi,%eax
  80094b:	eb 0f                	jmp    80095c <strncpy+0x23>
  80094d:	83 c0 01             	add    $0x1,%eax
  800950:	0f b6 0a             	movzbl (%edx),%ecx
  800953:	88 48 ff             	mov    %cl,-0x1(%eax)
  800956:	80 f9 01             	cmp    $0x1,%cl
  800959:	83 da ff             	sbb    $0xffffffff,%edx
  80095c:	39 d8                	cmp    %ebx,%eax
  80095e:	75 ed                	jne    80094d <strncpy+0x14>
  800960:	89 f0                	mov    %esi,%eax
  800962:	5b                   	pop    %ebx
  800963:	5e                   	pop    %esi
  800964:	5d                   	pop    %ebp
  800965:	c3                   	ret

00800966 <strlcpy>:
  800966:	55                   	push   %ebp
  800967:	89 e5                	mov    %esp,%ebp
  800969:	56                   	push   %esi
  80096a:	53                   	push   %ebx
  80096b:	8b 75 08             	mov    0x8(%ebp),%esi
  80096e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800971:	8b 55 10             	mov    0x10(%ebp),%edx
  800974:	89 f0                	mov    %esi,%eax
  800976:	85 d2                	test   %edx,%edx
  800978:	74 21                	je     80099b <strlcpy+0x35>
  80097a:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  80097e:	89 f2                	mov    %esi,%edx
  800980:	eb 09                	jmp    80098b <strlcpy+0x25>
  800982:	83 c1 01             	add    $0x1,%ecx
  800985:	83 c2 01             	add    $0x1,%edx
  800988:	88 5a ff             	mov    %bl,-0x1(%edx)
  80098b:	39 c2                	cmp    %eax,%edx
  80098d:	74 09                	je     800998 <strlcpy+0x32>
  80098f:	0f b6 19             	movzbl (%ecx),%ebx
  800992:	84 db                	test   %bl,%bl
  800994:	75 ec                	jne    800982 <strlcpy+0x1c>
  800996:	89 d0                	mov    %edx,%eax
  800998:	c6 00 00             	movb   $0x0,(%eax)
  80099b:	29 f0                	sub    %esi,%eax
  80099d:	5b                   	pop    %ebx
  80099e:	5e                   	pop    %esi
  80099f:	5d                   	pop    %ebp
  8009a0:	c3                   	ret

008009a1 <strcmp>:
  8009a1:	55                   	push   %ebp
  8009a2:	89 e5                	mov    %esp,%ebp
  8009a4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009aa:	eb 06                	jmp    8009b2 <strcmp+0x11>
  8009ac:	83 c1 01             	add    $0x1,%ecx
  8009af:	83 c2 01             	add    $0x1,%edx
  8009b2:	0f b6 01             	movzbl (%ecx),%eax
  8009b5:	84 c0                	test   %al,%al
  8009b7:	74 04                	je     8009bd <strcmp+0x1c>
  8009b9:	3a 02                	cmp    (%edx),%al
  8009bb:	74 ef                	je     8009ac <strcmp+0xb>
  8009bd:	0f b6 c0             	movzbl %al,%eax
  8009c0:	0f b6 12             	movzbl (%edx),%edx
  8009c3:	29 d0                	sub    %edx,%eax
  8009c5:	5d                   	pop    %ebp
  8009c6:	c3                   	ret

008009c7 <strncmp>:
  8009c7:	55                   	push   %ebp
  8009c8:	89 e5                	mov    %esp,%ebp
  8009ca:	53                   	push   %ebx
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009d1:	8b 55 10             	mov    0x10(%ebp),%edx
  8009d4:	eb 09                	jmp    8009df <strncmp+0x18>
  8009d6:	83 ea 01             	sub    $0x1,%edx
  8009d9:	83 c0 01             	add    $0x1,%eax
  8009dc:	83 c1 01             	add    $0x1,%ecx
  8009df:	85 d2                	test   %edx,%edx
  8009e1:	74 18                	je     8009fb <strncmp+0x34>
  8009e3:	0f b6 18             	movzbl (%eax),%ebx
  8009e6:	84 db                	test   %bl,%bl
  8009e8:	74 04                	je     8009ee <strncmp+0x27>
  8009ea:	3a 19                	cmp    (%ecx),%bl
  8009ec:	74 e8                	je     8009d6 <strncmp+0xf>
  8009ee:	0f b6 00             	movzbl (%eax),%eax
  8009f1:	0f b6 11             	movzbl (%ecx),%edx
  8009f4:	29 d0                	sub    %edx,%eax
  8009f6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8009f9:	c9                   	leave
  8009fa:	c3                   	ret
  8009fb:	b8 00 00 00 00       	mov    $0x0,%eax
  800a00:	eb f4                	jmp    8009f6 <strncmp+0x2f>

00800a02 <strchr>:
  800a02:	55                   	push   %ebp
  800a03:	89 e5                	mov    %esp,%ebp
  800a05:	8b 45 08             	mov    0x8(%ebp),%eax
  800a08:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a0c:	eb 03                	jmp    800a11 <strchr+0xf>
  800a0e:	83 c0 01             	add    $0x1,%eax
  800a11:	0f b6 10             	movzbl (%eax),%edx
  800a14:	84 d2                	test   %dl,%dl
  800a16:	74 06                	je     800a1e <strchr+0x1c>
  800a18:	38 ca                	cmp    %cl,%dl
  800a1a:	75 f2                	jne    800a0e <strchr+0xc>
  800a1c:	eb 05                	jmp    800a23 <strchr+0x21>
  800a1e:	b8 00 00 00 00       	mov    $0x0,%eax
  800a23:	5d                   	pop    %ebp
  800a24:	c3                   	ret

00800a25 <strfind>:
  800a25:	55                   	push   %ebp
  800a26:	89 e5                	mov    %esp,%ebp
  800a28:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2b:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a2f:	0f b6 10             	movzbl (%eax),%edx
  800a32:	38 ca                	cmp    %cl,%dl
  800a34:	74 09                	je     800a3f <strfind+0x1a>
  800a36:	84 d2                	test   %dl,%dl
  800a38:	74 05                	je     800a3f <strfind+0x1a>
  800a3a:	83 c0 01             	add    $0x1,%eax
  800a3d:	eb f0                	jmp    800a2f <strfind+0xa>
  800a3f:	5d                   	pop    %ebp
  800a40:	c3                   	ret

00800a41 <memset>:
  800a41:	55                   	push   %ebp
  800a42:	89 e5                	mov    %esp,%ebp
  800a44:	57                   	push   %edi
  800a45:	8b 55 08             	mov    0x8(%ebp),%edx
  800a48:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a4b:	85 c9                	test   %ecx,%ecx
  800a4d:	74 24                	je     800a73 <memset+0x32>
  800a4f:	89 d0                	mov    %edx,%eax
  800a51:	09 c8                	or     %ecx,%eax
  800a53:	a8 03                	test   $0x3,%al
  800a55:	75 14                	jne    800a6b <memset+0x2a>
  800a57:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a5b:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a61:	c1 e9 02             	shr    $0x2,%ecx
  800a64:	89 d7                	mov    %edx,%edi
  800a66:	fc                   	cld
  800a67:	f3 ab                	rep stos %eax,%es:(%edi)
  800a69:	eb 08                	jmp    800a73 <memset+0x32>
  800a6b:	89 d7                	mov    %edx,%edi
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	fc                   	cld
  800a71:	f3 aa                	rep stos %al,%es:(%edi)
  800a73:	89 d0                	mov    %edx,%eax
  800a75:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a78:	c9                   	leave
  800a79:	c3                   	ret

00800a7a <memmove>:
  800a7a:	55                   	push   %ebp
  800a7b:	89 e5                	mov    %esp,%ebp
  800a7d:	57                   	push   %edi
  800a7e:	56                   	push   %esi
  800a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a82:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a85:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a88:	39 c6                	cmp    %eax,%esi
  800a8a:	73 32                	jae    800abe <memmove+0x44>
  800a8c:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800a8f:	39 d0                	cmp    %edx,%eax
  800a91:	73 2b                	jae    800abe <memmove+0x44>
  800a93:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800a96:	89 fe                	mov    %edi,%esi
  800a98:	09 ce                	or     %ecx,%esi
  800a9a:	09 d6                	or     %edx,%esi
  800a9c:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800aa2:	75 0e                	jne    800ab2 <memmove+0x38>
  800aa4:	83 ef 04             	sub    $0x4,%edi
  800aa7:	8d 72 fc             	lea    -0x4(%edx),%esi
  800aaa:	c1 e9 02             	shr    $0x2,%ecx
  800aad:	fd                   	std
  800aae:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ab0:	eb 09                	jmp    800abb <memmove+0x41>
  800ab2:	83 ef 01             	sub    $0x1,%edi
  800ab5:	8d 72 ff             	lea    -0x1(%edx),%esi
  800ab8:	fd                   	std
  800ab9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800abb:	fc                   	cld
  800abc:	eb 1a                	jmp    800ad8 <memmove+0x5e>
  800abe:	89 c2                	mov    %eax,%edx
  800ac0:	09 ca                	or     %ecx,%edx
  800ac2:	09 f2                	or     %esi,%edx
  800ac4:	f6 c2 03             	test   $0x3,%dl
  800ac7:	75 0a                	jne    800ad3 <memmove+0x59>
  800ac9:	c1 e9 02             	shr    $0x2,%ecx
  800acc:	89 c7                	mov    %eax,%edi
  800ace:	fc                   	cld
  800acf:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ad1:	eb 05                	jmp    800ad8 <memmove+0x5e>
  800ad3:	89 c7                	mov    %eax,%edi
  800ad5:	fc                   	cld
  800ad6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ad8:	5e                   	pop    %esi
  800ad9:	5f                   	pop    %edi
  800ada:	5d                   	pop    %ebp
  800adb:	c3                   	ret

00800adc <memcpy>:
  800adc:	55                   	push   %ebp
  800add:	89 e5                	mov    %esp,%ebp
  800adf:	83 ec 0c             	sub    $0xc,%esp
  800ae2:	ff 75 10             	push   0x10(%ebp)
  800ae5:	ff 75 0c             	push   0xc(%ebp)
  800ae8:	ff 75 08             	push   0x8(%ebp)
  800aeb:	e8 8a ff ff ff       	call   800a7a <memmove>
  800af0:	c9                   	leave
  800af1:	c3                   	ret

00800af2 <memcmp>:
  800af2:	55                   	push   %ebp
  800af3:	89 e5                	mov    %esp,%ebp
  800af5:	56                   	push   %esi
  800af6:	53                   	push   %ebx
  800af7:	8b 45 08             	mov    0x8(%ebp),%eax
  800afa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800afd:	89 c6                	mov    %eax,%esi
  800aff:	03 75 10             	add    0x10(%ebp),%esi
  800b02:	eb 06                	jmp    800b0a <memcmp+0x18>
  800b04:	83 c0 01             	add    $0x1,%eax
  800b07:	83 c2 01             	add    $0x1,%edx
  800b0a:	39 f0                	cmp    %esi,%eax
  800b0c:	74 14                	je     800b22 <memcmp+0x30>
  800b0e:	0f b6 08             	movzbl (%eax),%ecx
  800b11:	0f b6 1a             	movzbl (%edx),%ebx
  800b14:	38 d9                	cmp    %bl,%cl
  800b16:	74 ec                	je     800b04 <memcmp+0x12>
  800b18:	0f b6 c1             	movzbl %cl,%eax
  800b1b:	0f b6 db             	movzbl %bl,%ebx
  800b1e:	29 d8                	sub    %ebx,%eax
  800b20:	eb 05                	jmp    800b27 <memcmp+0x35>
  800b22:	b8 00 00 00 00       	mov    $0x0,%eax
  800b27:	5b                   	pop    %ebx
  800b28:	5e                   	pop    %esi
  800b29:	5d                   	pop    %ebp
  800b2a:	c3                   	ret

00800b2b <memfind>:
  800b2b:	55                   	push   %ebp
  800b2c:	89 e5                	mov    %esp,%ebp
  800b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b31:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b34:	89 c2                	mov    %eax,%edx
  800b36:	03 55 10             	add    0x10(%ebp),%edx
  800b39:	eb 03                	jmp    800b3e <memfind+0x13>
  800b3b:	83 c0 01             	add    $0x1,%eax
  800b3e:	39 d0                	cmp    %edx,%eax
  800b40:	73 04                	jae    800b46 <memfind+0x1b>
  800b42:	38 08                	cmp    %cl,(%eax)
  800b44:	75 f5                	jne    800b3b <memfind+0x10>
  800b46:	5d                   	pop    %ebp
  800b47:	c3                   	ret

00800b48 <strtol>:
  800b48:	55                   	push   %ebp
  800b49:	89 e5                	mov    %esp,%ebp
  800b4b:	57                   	push   %edi
  800b4c:	56                   	push   %esi
  800b4d:	53                   	push   %ebx
  800b4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800b51:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b54:	eb 03                	jmp    800b59 <strtol+0x11>
  800b56:	83 c2 01             	add    $0x1,%edx
  800b59:	0f b6 02             	movzbl (%edx),%eax
  800b5c:	3c 20                	cmp    $0x20,%al
  800b5e:	74 f6                	je     800b56 <strtol+0xe>
  800b60:	3c 09                	cmp    $0x9,%al
  800b62:	74 f2                	je     800b56 <strtol+0xe>
  800b64:	3c 2b                	cmp    $0x2b,%al
  800b66:	74 2a                	je     800b92 <strtol+0x4a>
  800b68:	bf 00 00 00 00       	mov    $0x0,%edi
  800b6d:	3c 2d                	cmp    $0x2d,%al
  800b6f:	74 2b                	je     800b9c <strtol+0x54>
  800b71:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b77:	75 0f                	jne    800b88 <strtol+0x40>
  800b79:	80 3a 30             	cmpb   $0x30,(%edx)
  800b7c:	74 28                	je     800ba6 <strtol+0x5e>
  800b7e:	85 db                	test   %ebx,%ebx
  800b80:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b85:	0f 44 d8             	cmove  %eax,%ebx
  800b88:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b8d:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800b90:	eb 46                	jmp    800bd8 <strtol+0x90>
  800b92:	83 c2 01             	add    $0x1,%edx
  800b95:	bf 00 00 00 00       	mov    $0x0,%edi
  800b9a:	eb d5                	jmp    800b71 <strtol+0x29>
  800b9c:	83 c2 01             	add    $0x1,%edx
  800b9f:	bf 01 00 00 00       	mov    $0x1,%edi
  800ba4:	eb cb                	jmp    800b71 <strtol+0x29>
  800ba6:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800baa:	74 0e                	je     800bba <strtol+0x72>
  800bac:	85 db                	test   %ebx,%ebx
  800bae:	75 d8                	jne    800b88 <strtol+0x40>
  800bb0:	83 c2 01             	add    $0x1,%edx
  800bb3:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bb8:	eb ce                	jmp    800b88 <strtol+0x40>
  800bba:	83 c2 02             	add    $0x2,%edx
  800bbd:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bc2:	eb c4                	jmp    800b88 <strtol+0x40>
  800bc4:	0f be c0             	movsbl %al,%eax
  800bc7:	83 e8 30             	sub    $0x30,%eax
  800bca:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bcd:	7d 3a                	jge    800c09 <strtol+0xc1>
  800bcf:	83 c2 01             	add    $0x1,%edx
  800bd2:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800bd6:	01 c1                	add    %eax,%ecx
  800bd8:	0f b6 02             	movzbl (%edx),%eax
  800bdb:	8d 70 d0             	lea    -0x30(%eax),%esi
  800bde:	89 f3                	mov    %esi,%ebx
  800be0:	80 fb 09             	cmp    $0x9,%bl
  800be3:	76 df                	jbe    800bc4 <strtol+0x7c>
  800be5:	8d 70 9f             	lea    -0x61(%eax),%esi
  800be8:	89 f3                	mov    %esi,%ebx
  800bea:	80 fb 19             	cmp    $0x19,%bl
  800bed:	77 08                	ja     800bf7 <strtol+0xaf>
  800bef:	0f be c0             	movsbl %al,%eax
  800bf2:	83 e8 57             	sub    $0x57,%eax
  800bf5:	eb d3                	jmp    800bca <strtol+0x82>
  800bf7:	8d 70 bf             	lea    -0x41(%eax),%esi
  800bfa:	89 f3                	mov    %esi,%ebx
  800bfc:	80 fb 19             	cmp    $0x19,%bl
  800bff:	77 08                	ja     800c09 <strtol+0xc1>
  800c01:	0f be c0             	movsbl %al,%eax
  800c04:	83 e8 37             	sub    $0x37,%eax
  800c07:	eb c1                	jmp    800bca <strtol+0x82>
  800c09:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c0d:	74 05                	je     800c14 <strtol+0xcc>
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	89 10                	mov    %edx,(%eax)
  800c14:	89 c8                	mov    %ecx,%eax
  800c16:	f7 d8                	neg    %eax
  800c18:	85 ff                	test   %edi,%edi
  800c1a:	0f 45 c8             	cmovne %eax,%ecx
  800c1d:	89 c8                	mov    %ecx,%eax
  800c1f:	5b                   	pop    %ebx
  800c20:	5e                   	pop    %esi
  800c21:	5f                   	pop    %edi
  800c22:	5d                   	pop    %ebp
  800c23:	c3                   	ret
  800c24:	66 90                	xchg   %ax,%ax
  800c26:	66 90                	xchg   %ax,%ax
  800c28:	66 90                	xchg   %ax,%ax
  800c2a:	66 90                	xchg   %ax,%ax
  800c2c:	66 90                	xchg   %ax,%ax
  800c2e:	66 90                	xchg   %ax,%ax

00800c30 <__udivdi3>:
  800c30:	f3 0f 1e fb          	endbr32
  800c34:	55                   	push   %ebp
  800c35:	89 e5                	mov    %esp,%ebp
  800c37:	57                   	push   %edi
  800c38:	56                   	push   %esi
  800c39:	53                   	push   %ebx
  800c3a:	83 ec 1c             	sub    $0x1c,%esp
  800c3d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c40:	8b 45 14             	mov    0x14(%ebp),%eax
  800c43:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c46:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c49:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c4c:	85 c0                	test   %eax,%eax
  800c4e:	75 20                	jne    800c70 <__udivdi3+0x40>
  800c50:	39 de                	cmp    %ebx,%esi
  800c52:	73 54                	jae    800ca8 <__udivdi3+0x78>
  800c54:	89 f8                	mov    %edi,%eax
  800c56:	31 ff                	xor    %edi,%edi
  800c58:	89 f2                	mov    %esi,%edx
  800c5a:	f7 f3                	div    %ebx
  800c5c:	89 fa                	mov    %edi,%edx
  800c5e:	83 c4 1c             	add    $0x1c,%esp
  800c61:	5b                   	pop    %ebx
  800c62:	5e                   	pop    %esi
  800c63:	5f                   	pop    %edi
  800c64:	5d                   	pop    %ebp
  800c65:	c3                   	ret
  800c66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c6d:	00 
  800c6e:	66 90                	xchg   %ax,%ax
  800c70:	39 c6                	cmp    %eax,%esi
  800c72:	73 14                	jae    800c88 <__udivdi3+0x58>
  800c74:	31 ff                	xor    %edi,%edi
  800c76:	31 c0                	xor    %eax,%eax
  800c78:	89 fa                	mov    %edi,%edx
  800c7a:	83 c4 1c             	add    $0x1c,%esp
  800c7d:	5b                   	pop    %ebx
  800c7e:	5e                   	pop    %esi
  800c7f:	5f                   	pop    %edi
  800c80:	5d                   	pop    %ebp
  800c81:	c3                   	ret
  800c82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800c88:	0f bd f8             	bsr    %eax,%edi
  800c8b:	83 f7 1f             	xor    $0x1f,%edi
  800c8e:	75 48                	jne    800cd8 <__udivdi3+0xa8>
  800c90:	39 f0                	cmp    %esi,%eax
  800c92:	72 07                	jb     800c9b <__udivdi3+0x6b>
  800c94:	31 c0                	xor    %eax,%eax
  800c96:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800c99:	72 dd                	jb     800c78 <__udivdi3+0x48>
  800c9b:	b8 01 00 00 00       	mov    $0x1,%eax
  800ca0:	eb d6                	jmp    800c78 <__udivdi3+0x48>
  800ca2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800ca8:	89 d9                	mov    %ebx,%ecx
  800caa:	85 db                	test   %ebx,%ebx
  800cac:	75 0b                	jne    800cb9 <__udivdi3+0x89>
  800cae:	b8 01 00 00 00       	mov    $0x1,%eax
  800cb3:	31 d2                	xor    %edx,%edx
  800cb5:	f7 f3                	div    %ebx
  800cb7:	89 c1                	mov    %eax,%ecx
  800cb9:	31 d2                	xor    %edx,%edx
  800cbb:	89 f0                	mov    %esi,%eax
  800cbd:	f7 f1                	div    %ecx
  800cbf:	89 c6                	mov    %eax,%esi
  800cc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800cc4:	89 f7                	mov    %esi,%edi
  800cc6:	f7 f1                	div    %ecx
  800cc8:	89 fa                	mov    %edi,%edx
  800cca:	83 c4 1c             	add    $0x1c,%esp
  800ccd:	5b                   	pop    %ebx
  800cce:	5e                   	pop    %esi
  800ccf:	5f                   	pop    %edi
  800cd0:	5d                   	pop    %ebp
  800cd1:	c3                   	ret
  800cd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cd8:	89 f9                	mov    %edi,%ecx
  800cda:	ba 20 00 00 00       	mov    $0x20,%edx
  800cdf:	29 fa                	sub    %edi,%edx
  800ce1:	d3 e0                	shl    %cl,%eax
  800ce3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800ce6:	89 d1                	mov    %edx,%ecx
  800ce8:	89 d8                	mov    %ebx,%eax
  800cea:	d3 e8                	shr    %cl,%eax
  800cec:	89 c1                	mov    %eax,%ecx
  800cee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800cf1:	09 c1                	or     %eax,%ecx
  800cf3:	89 f0                	mov    %esi,%eax
  800cf5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800cf8:	89 f9                	mov    %edi,%ecx
  800cfa:	d3 e3                	shl    %cl,%ebx
  800cfc:	89 d1                	mov    %edx,%ecx
  800cfe:	d3 e8                	shr    %cl,%eax
  800d00:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d03:	89 f9                	mov    %edi,%ecx
  800d05:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d08:	d3 e6                	shl    %cl,%esi
  800d0a:	89 d1                	mov    %edx,%ecx
  800d0c:	d3 eb                	shr    %cl,%ebx
  800d0e:	09 f3                	or     %esi,%ebx
  800d10:	89 c6                	mov    %eax,%esi
  800d12:	89 f2                	mov    %esi,%edx
  800d14:	89 d8                	mov    %ebx,%eax
  800d16:	f7 75 e0             	divl   -0x20(%ebp)
  800d19:	89 d6                	mov    %edx,%esi
  800d1b:	89 c3                	mov    %eax,%ebx
  800d1d:	f7 65 dc             	mull   -0x24(%ebp)
  800d20:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d23:	39 d6                	cmp    %edx,%esi
  800d25:	72 21                	jb     800d48 <__udivdi3+0x118>
  800d27:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d2a:	89 f9                	mov    %edi,%ecx
  800d2c:	d3 e2                	shl    %cl,%edx
  800d2e:	39 c2                	cmp    %eax,%edx
  800d30:	73 07                	jae    800d39 <__udivdi3+0x109>
  800d32:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d35:	39 d6                	cmp    %edx,%esi
  800d37:	74 0f                	je     800d48 <__udivdi3+0x118>
  800d39:	89 d8                	mov    %ebx,%eax
  800d3b:	31 ff                	xor    %edi,%edi
  800d3d:	e9 36 ff ff ff       	jmp    800c78 <__udivdi3+0x48>
  800d42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d48:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d4b:	31 ff                	xor    %edi,%edi
  800d4d:	e9 26 ff ff ff       	jmp    800c78 <__udivdi3+0x48>
  800d52:	66 90                	xchg   %ax,%ax
  800d54:	66 90                	xchg   %ax,%ax
  800d56:	66 90                	xchg   %ax,%ax
  800d58:	66 90                	xchg   %ax,%ax
  800d5a:	66 90                	xchg   %ax,%ax
  800d5c:	66 90                	xchg   %ax,%ax
  800d5e:	66 90                	xchg   %ax,%ax

00800d60 <__umoddi3>:
  800d60:	f3 0f 1e fb          	endbr32
  800d64:	55                   	push   %ebp
  800d65:	89 e5                	mov    %esp,%ebp
  800d67:	57                   	push   %edi
  800d68:	56                   	push   %esi
  800d69:	53                   	push   %ebx
  800d6a:	83 ec 2c             	sub    $0x2c,%esp
  800d6d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800d70:	8b 45 14             	mov    0x14(%ebp),%eax
  800d73:	8b 75 08             	mov    0x8(%ebp),%esi
  800d76:	8b 7d 10             	mov    0x10(%ebp),%edi
  800d79:	89 da                	mov    %ebx,%edx
  800d7b:	85 c0                	test   %eax,%eax
  800d7d:	75 19                	jne    800d98 <__umoddi3+0x38>
  800d7f:	39 fb                	cmp    %edi,%ebx
  800d81:	73 5d                	jae    800de0 <__umoddi3+0x80>
  800d83:	89 f0                	mov    %esi,%eax
  800d85:	f7 f7                	div    %edi
  800d87:	89 d0                	mov    %edx,%eax
  800d89:	31 d2                	xor    %edx,%edx
  800d8b:	83 c4 2c             	add    $0x2c,%esp
  800d8e:	5b                   	pop    %ebx
  800d8f:	5e                   	pop    %esi
  800d90:	5f                   	pop    %edi
  800d91:	5d                   	pop    %ebp
  800d92:	c3                   	ret
  800d93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800d98:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800d9b:	39 c3                	cmp    %eax,%ebx
  800d9d:	73 11                	jae    800db0 <__umoddi3+0x50>
  800d9f:	89 f0                	mov    %esi,%eax
  800da1:	83 c4 2c             	add    $0x2c,%esp
  800da4:	5b                   	pop    %ebx
  800da5:	5e                   	pop    %esi
  800da6:	5f                   	pop    %edi
  800da7:	5d                   	pop    %ebp
  800da8:	c3                   	ret
  800da9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800db0:	0f bd c8             	bsr    %eax,%ecx
  800db3:	83 f1 1f             	xor    $0x1f,%ecx
  800db6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800db9:	75 45                	jne    800e00 <__umoddi3+0xa0>
  800dbb:	39 d8                	cmp    %ebx,%eax
  800dbd:	0f 82 d5 00 00 00    	jb     800e98 <__umoddi3+0x138>
  800dc3:	39 fe                	cmp    %edi,%esi
  800dc5:	0f 83 cd 00 00 00    	jae    800e98 <__umoddi3+0x138>
  800dcb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dce:	83 c4 2c             	add    $0x2c,%esp
  800dd1:	5b                   	pop    %ebx
  800dd2:	5e                   	pop    %esi
  800dd3:	5f                   	pop    %edi
  800dd4:	5d                   	pop    %ebp
  800dd5:	c3                   	ret
  800dd6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ddd:	00 
  800dde:	66 90                	xchg   %ax,%ax
  800de0:	89 f9                	mov    %edi,%ecx
  800de2:	85 ff                	test   %edi,%edi
  800de4:	75 0b                	jne    800df1 <__umoddi3+0x91>
  800de6:	b8 01 00 00 00       	mov    $0x1,%eax
  800deb:	31 d2                	xor    %edx,%edx
  800ded:	f7 f7                	div    %edi
  800def:	89 c1                	mov    %eax,%ecx
  800df1:	89 d8                	mov    %ebx,%eax
  800df3:	31 d2                	xor    %edx,%edx
  800df5:	f7 f1                	div    %ecx
  800df7:	89 f0                	mov    %esi,%eax
  800df9:	f7 f1                	div    %ecx
  800dfb:	eb 8a                	jmp    800d87 <__umoddi3+0x27>
  800dfd:	8d 76 00             	lea    0x0(%esi),%esi
  800e00:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e03:	ba 20 00 00 00       	mov    $0x20,%edx
  800e08:	29 ca                	sub    %ecx,%edx
  800e0a:	d3 e0                	shl    %cl,%eax
  800e0c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e0f:	89 d1                	mov    %edx,%ecx
  800e11:	89 f8                	mov    %edi,%eax
  800e13:	d3 e8                	shr    %cl,%eax
  800e15:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e18:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e1c:	89 c2                	mov    %eax,%edx
  800e1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e21:	d3 e7                	shl    %cl,%edi
  800e23:	09 c2                	or     %eax,%edx
  800e25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e28:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e2b:	89 f7                	mov    %esi,%edi
  800e2d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e30:	89 da                	mov    %ebx,%edx
  800e32:	89 c1                	mov    %eax,%ecx
  800e34:	d3 ea                	shr    %cl,%edx
  800e36:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e3a:	d3 e3                	shl    %cl,%ebx
  800e3c:	89 c1                	mov    %eax,%ecx
  800e3e:	d3 ef                	shr    %cl,%edi
  800e40:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e44:	89 f8                	mov    %edi,%eax
  800e46:	d3 e6                	shl    %cl,%esi
  800e48:	09 d8                	or     %ebx,%eax
  800e4a:	f7 75 dc             	divl   -0x24(%ebp)
  800e4d:	89 d3                	mov    %edx,%ebx
  800e4f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e52:	89 f7                	mov    %esi,%edi
  800e54:	f7 65 d8             	mull   -0x28(%ebp)
  800e57:	89 c6                	mov    %eax,%esi
  800e59:	89 d1                	mov    %edx,%ecx
  800e5b:	39 d3                	cmp    %edx,%ebx
  800e5d:	72 06                	jb     800e65 <__umoddi3+0x105>
  800e5f:	75 0e                	jne    800e6f <__umoddi3+0x10f>
  800e61:	39 c7                	cmp    %eax,%edi
  800e63:	73 0a                	jae    800e6f <__umoddi3+0x10f>
  800e65:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e68:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e6b:	89 d1                	mov    %edx,%ecx
  800e6d:	89 c6                	mov    %eax,%esi
  800e6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800e72:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800e75:	29 f0                	sub    %esi,%eax
  800e77:	19 cb                	sbb    %ecx,%ebx
  800e79:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800e7d:	89 da                	mov    %ebx,%edx
  800e7f:	d3 e2                	shl    %cl,%edx
  800e81:	89 f9                	mov    %edi,%ecx
  800e83:	d3 e8                	shr    %cl,%eax
  800e85:	d3 eb                	shr    %cl,%ebx
  800e87:	09 d0                	or     %edx,%eax
  800e89:	89 da                	mov    %ebx,%edx
  800e8b:	83 c4 2c             	add    $0x2c,%esp
  800e8e:	5b                   	pop    %ebx
  800e8f:	5e                   	pop    %esi
  800e90:	5f                   	pop    %edi
  800e91:	5d                   	pop    %ebp
  800e92:	c3                   	ret
  800e93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e98:	89 da                	mov    %ebx,%edx
  800e9a:	29 fe                	sub    %edi,%esi
  800e9c:	19 c2                	sbb    %eax,%edx
  800e9e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800ea1:	e9 25 ff ff ff       	jmp    800dcb <__umoddi3+0x6b>
