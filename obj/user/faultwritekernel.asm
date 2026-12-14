
obj/user/faultwritekernel:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 0d 00 00 00       	call   80003e <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	c7 05 00 00 10 f0 00 	movl   $0x0,0xf0100000
  80003a:	00 00 00 
  80003d:	c3                   	ret

0080003e <libmain>:
  80003e:	55                   	push   %ebp
  80003f:	89 e5                	mov    %esp,%ebp
  800041:	56                   	push   %esi
  800042:	53                   	push   %ebx
  800043:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800046:	8b 75 0c             	mov    0xc(%ebp),%esi
  800049:	e8 01 01 00 00       	call   80014f <sys_getenvid>
  80004e:	85 c0                	test   %eax,%eax
  800050:	78 12                	js     800064 <libmain+0x26>
  800052:	25 ff 03 00 00       	and    $0x3ff,%eax
  800057:	c1 e0 07             	shl    $0x7,%eax
  80005a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80005f:	a3 04 20 80 00       	mov    %eax,0x802004
  800064:	85 db                	test   %ebx,%ebx
  800066:	7e 07                	jle    80006f <libmain+0x31>
  800068:	8b 06                	mov    (%esi),%eax
  80006a:	a3 00 20 80 00       	mov    %eax,0x802000
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	56                   	push   %esi
  800073:	53                   	push   %ebx
  800074:	e8 ba ff ff ff       	call   800033 <umain>
  800079:	e8 0a 00 00 00       	call   800088 <exit>
  80007e:	83 c4 10             	add    $0x10,%esp
  800081:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800084:	5b                   	pop    %ebx
  800085:	5e                   	pop    %esi
  800086:	5d                   	pop    %ebp
  800087:	c3                   	ret

00800088 <exit>:
  800088:	55                   	push   %ebp
  800089:	89 e5                	mov    %esp,%ebp
  80008b:	83 ec 14             	sub    $0x14,%esp
  80008e:	6a 00                	push   $0x0
  800090:	e8 98 00 00 00       	call   80012d <sys_env_destroy>
  800095:	83 c4 10             	add    $0x10,%esp
  800098:	c9                   	leave
  800099:	c3                   	ret

0080009a <syscall>:
  80009a:	55                   	push   %ebp
  80009b:	89 e5                	mov    %esp,%ebp
  80009d:	57                   	push   %edi
  80009e:	56                   	push   %esi
  80009f:	53                   	push   %ebx
  8000a0:	83 ec 1c             	sub    $0x1c,%esp
  8000a3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000a6:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000a9:	89 ca                	mov    %ecx,%edx
  8000ab:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000ae:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000b1:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000b4:	8b 75 14             	mov    0x14(%ebp),%esi
  8000b7:	cd 30                	int    $0x30
  8000b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000bd:	74 04                	je     8000c3 <syscall+0x29>
  8000bf:	85 c0                	test   %eax,%eax
  8000c1:	7f 08                	jg     8000cb <syscall+0x31>
  8000c3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000c6:	5b                   	pop    %ebx
  8000c7:	5e                   	pop    %esi
  8000c8:	5f                   	pop    %edi
  8000c9:	5d                   	pop    %ebp
  8000ca:	c3                   	ret
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	50                   	push   %eax
  8000cf:	ff 75 e0             	push   -0x20(%ebp)
  8000d2:	68 ca 0e 80 00       	push   $0x800eca
  8000d7:	6a 1e                	push   $0x1e
  8000d9:	68 e7 0e 80 00       	push   $0x800ee7
  8000de:	e8 f6 01 00 00       	call   8002d9 <_panic>

008000e3 <sys_cputs>:
  8000e3:	55                   	push   %ebp
  8000e4:	89 e5                	mov    %esp,%ebp
  8000e6:	83 ec 08             	sub    $0x8,%esp
  8000e9:	6a 00                	push   $0x0
  8000eb:	6a 00                	push   $0x0
  8000ed:	6a 00                	push   $0x0
  8000ef:	ff 75 0c             	push   0xc(%ebp)
  8000f2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000f5:	ba 00 00 00 00       	mov    $0x0,%edx
  8000fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8000ff:	e8 96 ff ff ff       	call   80009a <syscall>
  800104:	83 c4 10             	add    $0x10,%esp
  800107:	c9                   	leave
  800108:	c3                   	ret

00800109 <sys_cgetc>:
  800109:	55                   	push   %ebp
  80010a:	89 e5                	mov    %esp,%ebp
  80010c:	83 ec 08             	sub    $0x8,%esp
  80010f:	6a 00                	push   $0x0
  800111:	6a 00                	push   $0x0
  800113:	6a 00                	push   $0x0
  800115:	6a 00                	push   $0x0
  800117:	b9 00 00 00 00       	mov    $0x0,%ecx
  80011c:	ba 00 00 00 00       	mov    $0x0,%edx
  800121:	b8 01 00 00 00       	mov    $0x1,%eax
  800126:	e8 6f ff ff ff       	call   80009a <syscall>
  80012b:	c9                   	leave
  80012c:	c3                   	ret

0080012d <sys_env_destroy>:
  80012d:	55                   	push   %ebp
  80012e:	89 e5                	mov    %esp,%ebp
  800130:	83 ec 08             	sub    $0x8,%esp
  800133:	6a 00                	push   $0x0
  800135:	6a 00                	push   $0x0
  800137:	6a 00                	push   $0x0
  800139:	6a 00                	push   $0x0
  80013b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80013e:	ba 01 00 00 00       	mov    $0x1,%edx
  800143:	b8 03 00 00 00       	mov    $0x3,%eax
  800148:	e8 4d ff ff ff       	call   80009a <syscall>
  80014d:	c9                   	leave
  80014e:	c3                   	ret

0080014f <sys_getenvid>:
  80014f:	55                   	push   %ebp
  800150:	89 e5                	mov    %esp,%ebp
  800152:	83 ec 08             	sub    $0x8,%esp
  800155:	6a 00                	push   $0x0
  800157:	6a 00                	push   $0x0
  800159:	6a 00                	push   $0x0
  80015b:	6a 00                	push   $0x0
  80015d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800162:	ba 00 00 00 00       	mov    $0x0,%edx
  800167:	b8 02 00 00 00       	mov    $0x2,%eax
  80016c:	e8 29 ff ff ff       	call   80009a <syscall>
  800171:	c9                   	leave
  800172:	c3                   	ret

00800173 <sys_yield>:
  800173:	55                   	push   %ebp
  800174:	89 e5                	mov    %esp,%ebp
  800176:	83 ec 08             	sub    $0x8,%esp
  800179:	6a 00                	push   $0x0
  80017b:	6a 00                	push   $0x0
  80017d:	6a 00                	push   $0x0
  80017f:	6a 00                	push   $0x0
  800181:	b9 00 00 00 00       	mov    $0x0,%ecx
  800186:	ba 00 00 00 00       	mov    $0x0,%edx
  80018b:	b8 0a 00 00 00       	mov    $0xa,%eax
  800190:	e8 05 ff ff ff       	call   80009a <syscall>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	c9                   	leave
  800199:	c3                   	ret

0080019a <sys_page_alloc>:
  80019a:	55                   	push   %ebp
  80019b:	89 e5                	mov    %esp,%ebp
  80019d:	83 ec 08             	sub    $0x8,%esp
  8001a0:	6a 00                	push   $0x0
  8001a2:	6a 00                	push   $0x0
  8001a4:	ff 75 10             	push   0x10(%ebp)
  8001a7:	ff 75 0c             	push   0xc(%ebp)
  8001aa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ad:	ba 01 00 00 00       	mov    $0x1,%edx
  8001b2:	b8 04 00 00 00       	mov    $0x4,%eax
  8001b7:	e8 de fe ff ff       	call   80009a <syscall>
  8001bc:	c9                   	leave
  8001bd:	c3                   	ret

008001be <sys_page_map>:
  8001be:	55                   	push   %ebp
  8001bf:	89 e5                	mov    %esp,%ebp
  8001c1:	83 ec 08             	sub    $0x8,%esp
  8001c4:	ff 75 18             	push   0x18(%ebp)
  8001c7:	ff 75 14             	push   0x14(%ebp)
  8001ca:	ff 75 10             	push   0x10(%ebp)
  8001cd:	ff 75 0c             	push   0xc(%ebp)
  8001d0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001d3:	ba 01 00 00 00       	mov    $0x1,%edx
  8001d8:	b8 05 00 00 00       	mov    $0x5,%eax
  8001dd:	e8 b8 fe ff ff       	call   80009a <syscall>
  8001e2:	c9                   	leave
  8001e3:	c3                   	ret

008001e4 <sys_page_unmap>:
  8001e4:	55                   	push   %ebp
  8001e5:	89 e5                	mov    %esp,%ebp
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	6a 00                	push   $0x0
  8001ec:	6a 00                	push   $0x0
  8001ee:	6a 00                	push   $0x0
  8001f0:	ff 75 0c             	push   0xc(%ebp)
  8001f3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8001fb:	b8 06 00 00 00       	mov    $0x6,%eax
  800200:	e8 95 fe ff ff       	call   80009a <syscall>
  800205:	c9                   	leave
  800206:	c3                   	ret

00800207 <sys_env_set_status>:
  800207:	55                   	push   %ebp
  800208:	89 e5                	mov    %esp,%ebp
  80020a:	83 ec 08             	sub    $0x8,%esp
  80020d:	6a 00                	push   $0x0
  80020f:	6a 00                	push   $0x0
  800211:	6a 00                	push   $0x0
  800213:	ff 75 0c             	push   0xc(%ebp)
  800216:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800219:	ba 01 00 00 00       	mov    $0x1,%edx
  80021e:	b8 08 00 00 00       	mov    $0x8,%eax
  800223:	e8 72 fe ff ff       	call   80009a <syscall>
  800228:	c9                   	leave
  800229:	c3                   	ret

0080022a <sys_env_set_pgfault_upcall>:
  80022a:	55                   	push   %ebp
  80022b:	89 e5                	mov    %esp,%ebp
  80022d:	83 ec 08             	sub    $0x8,%esp
  800230:	6a 00                	push   $0x0
  800232:	6a 00                	push   $0x0
  800234:	6a 00                	push   $0x0
  800236:	ff 75 0c             	push   0xc(%ebp)
  800239:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80023c:	ba 01 00 00 00       	mov    $0x1,%edx
  800241:	b8 09 00 00 00       	mov    $0x9,%eax
  800246:	e8 4f fe ff ff       	call   80009a <syscall>
  80024b:	c9                   	leave
  80024c:	c3                   	ret

0080024d <sys_ipc_try_send>:
  80024d:	55                   	push   %ebp
  80024e:	89 e5                	mov    %esp,%ebp
  800250:	83 ec 08             	sub    $0x8,%esp
  800253:	6a 00                	push   $0x0
  800255:	ff 75 14             	push   0x14(%ebp)
  800258:	ff 75 10             	push   0x10(%ebp)
  80025b:	ff 75 0c             	push   0xc(%ebp)
  80025e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800261:	ba 00 00 00 00       	mov    $0x0,%edx
  800266:	b8 0b 00 00 00       	mov    $0xb,%eax
  80026b:	e8 2a fe ff ff       	call   80009a <syscall>
  800270:	c9                   	leave
  800271:	c3                   	ret

00800272 <sys_ipc_recv>:
  800272:	55                   	push   %ebp
  800273:	89 e5                	mov    %esp,%ebp
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	6a 00                	push   $0x0
  80027a:	6a 00                	push   $0x0
  80027c:	6a 00                	push   $0x0
  80027e:	6a 00                	push   $0x0
  800280:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800283:	ba 01 00 00 00       	mov    $0x1,%edx
  800288:	b8 0c 00 00 00       	mov    $0xc,%eax
  80028d:	e8 08 fe ff ff       	call   80009a <syscall>
  800292:	c9                   	leave
  800293:	c3                   	ret

00800294 <sys_env_get_priority>:
  800294:	55                   	push   %ebp
  800295:	89 e5                	mov    %esp,%ebp
  800297:	83 ec 08             	sub    $0x8,%esp
  80029a:	6a 00                	push   $0x0
  80029c:	6a 00                	push   $0x0
  80029e:	6a 00                	push   $0x0
  8002a0:	6a 00                	push   $0x0
  8002a2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8002aa:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002af:	e8 e6 fd ff ff       	call   80009a <syscall>
  8002b4:	c9                   	leave
  8002b5:	c3                   	ret

008002b6 <sys_env_set_priority>:
  8002b6:	55                   	push   %ebp
  8002b7:	89 e5                	mov    %esp,%ebp
  8002b9:	83 ec 08             	sub    $0x8,%esp
  8002bc:	6a 00                	push   $0x0
  8002be:	6a 00                	push   $0x0
  8002c0:	6a 00                	push   $0x0
  8002c2:	ff 75 0c             	push   0xc(%ebp)
  8002c5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8002cd:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002d2:	e8 c3 fd ff ff       	call   80009a <syscall>
  8002d7:	c9                   	leave
  8002d8:	c3                   	ret

008002d9 <_panic>:
  8002d9:	55                   	push   %ebp
  8002da:	89 e5                	mov    %esp,%ebp
  8002dc:	56                   	push   %esi
  8002dd:	53                   	push   %ebx
  8002de:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002e1:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002e7:	e8 63 fe ff ff       	call   80014f <sys_getenvid>
  8002ec:	83 ec 0c             	sub    $0xc,%esp
  8002ef:	ff 75 0c             	push   0xc(%ebp)
  8002f2:	ff 75 08             	push   0x8(%ebp)
  8002f5:	56                   	push   %esi
  8002f6:	50                   	push   %eax
  8002f7:	68 b0 0f 80 00       	push   $0x800fb0
  8002fc:	e8 b3 00 00 00       	call   8003b4 <cprintf>
  800301:	83 c4 18             	add    $0x18,%esp
  800304:	53                   	push   %ebx
  800305:	ff 75 10             	push   0x10(%ebp)
  800308:	e8 56 00 00 00       	call   800363 <vcprintf>
  80030d:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  800314:	e8 9b 00 00 00       	call   8003b4 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
  80031c:	cc                   	int3
  80031d:	eb fd                	jmp    80031c <_panic+0x43>

0080031f <putch>:
  80031f:	55                   	push   %ebp
  800320:	89 e5                	mov    %esp,%ebp
  800322:	53                   	push   %ebx
  800323:	83 ec 04             	sub    $0x4,%esp
  800326:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800329:	8b 13                	mov    (%ebx),%edx
  80032b:	8d 42 01             	lea    0x1(%edx),%eax
  80032e:	89 03                	mov    %eax,(%ebx)
  800330:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800333:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800337:	3d ff 00 00 00       	cmp    $0xff,%eax
  80033c:	74 09                	je     800347 <putch+0x28>
  80033e:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800342:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800345:	c9                   	leave
  800346:	c3                   	ret
  800347:	83 ec 08             	sub    $0x8,%esp
  80034a:	68 ff 00 00 00       	push   $0xff
  80034f:	8d 43 08             	lea    0x8(%ebx),%eax
  800352:	50                   	push   %eax
  800353:	e8 8b fd ff ff       	call   8000e3 <sys_cputs>
  800358:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80035e:	83 c4 10             	add    $0x10,%esp
  800361:	eb db                	jmp    80033e <putch+0x1f>

00800363 <vcprintf>:
  800363:	55                   	push   %ebp
  800364:	89 e5                	mov    %esp,%ebp
  800366:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80036c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800373:	00 00 00 
  800376:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80037d:	00 00 00 
  800380:	ff 75 0c             	push   0xc(%ebp)
  800383:	ff 75 08             	push   0x8(%ebp)
  800386:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80038c:	50                   	push   %eax
  80038d:	68 1f 03 80 00       	push   $0x80031f
  800392:	e8 74 01 00 00       	call   80050b <vprintfmt>
  800397:	83 c4 08             	add    $0x8,%esp
  80039a:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003a0:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003a6:	50                   	push   %eax
  8003a7:	e8 37 fd ff ff       	call   8000e3 <sys_cputs>
  8003ac:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003b2:	c9                   	leave
  8003b3:	c3                   	ret

008003b4 <cprintf>:
  8003b4:	55                   	push   %ebp
  8003b5:	89 e5                	mov    %esp,%ebp
  8003b7:	83 ec 10             	sub    $0x10,%esp
  8003ba:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003bd:	50                   	push   %eax
  8003be:	ff 75 08             	push   0x8(%ebp)
  8003c1:	e8 9d ff ff ff       	call   800363 <vcprintf>
  8003c6:	c9                   	leave
  8003c7:	c3                   	ret

008003c8 <printnum>:
  8003c8:	55                   	push   %ebp
  8003c9:	89 e5                	mov    %esp,%ebp
  8003cb:	57                   	push   %edi
  8003cc:	56                   	push   %esi
  8003cd:	53                   	push   %ebx
  8003ce:	83 ec 1c             	sub    $0x1c,%esp
  8003d1:	89 c7                	mov    %eax,%edi
  8003d3:	89 d6                	mov    %edx,%esi
  8003d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003db:	89 d1                	mov    %edx,%ecx
  8003dd:	89 c2                	mov    %eax,%edx
  8003df:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003e2:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003f5:	39 c2                	cmp    %eax,%edx
  8003f7:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8003fa:	72 3e                	jb     80043a <printnum+0x72>
  8003fc:	83 ec 0c             	sub    $0xc,%esp
  8003ff:	ff 75 18             	push   0x18(%ebp)
  800402:	83 eb 01             	sub    $0x1,%ebx
  800405:	53                   	push   %ebx
  800406:	50                   	push   %eax
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	ff 75 e4             	push   -0x1c(%ebp)
  80040d:	ff 75 e0             	push   -0x20(%ebp)
  800410:	ff 75 dc             	push   -0x24(%ebp)
  800413:	ff 75 d8             	push   -0x28(%ebp)
  800416:	e8 15 08 00 00       	call   800c30 <__udivdi3>
  80041b:	83 c4 18             	add    $0x18,%esp
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	89 f2                	mov    %esi,%edx
  800422:	89 f8                	mov    %edi,%eax
  800424:	e8 9f ff ff ff       	call   8003c8 <printnum>
  800429:	83 c4 20             	add    $0x20,%esp
  80042c:	eb 13                	jmp    800441 <printnum+0x79>
  80042e:	83 ec 08             	sub    $0x8,%esp
  800431:	56                   	push   %esi
  800432:	ff 75 18             	push   0x18(%ebp)
  800435:	ff d7                	call   *%edi
  800437:	83 c4 10             	add    $0x10,%esp
  80043a:	83 eb 01             	sub    $0x1,%ebx
  80043d:	85 db                	test   %ebx,%ebx
  80043f:	7f ed                	jg     80042e <printnum+0x66>
  800441:	83 ec 08             	sub    $0x8,%esp
  800444:	56                   	push   %esi
  800445:	83 ec 04             	sub    $0x4,%esp
  800448:	ff 75 e4             	push   -0x1c(%ebp)
  80044b:	ff 75 e0             	push   -0x20(%ebp)
  80044e:	ff 75 dc             	push   -0x24(%ebp)
  800451:	ff 75 d8             	push   -0x28(%ebp)
  800454:	e8 07 09 00 00       	call   800d60 <__umoddi3>
  800459:	83 c4 14             	add    $0x14,%esp
  80045c:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  800463:	50                   	push   %eax
  800464:	ff d7                	call   *%edi
  800466:	83 c4 10             	add    $0x10,%esp
  800469:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80046c:	5b                   	pop    %ebx
  80046d:	5e                   	pop    %esi
  80046e:	5f                   	pop    %edi
  80046f:	5d                   	pop    %ebp
  800470:	c3                   	ret

00800471 <getuint>:
  800471:	83 fa 01             	cmp    $0x1,%edx
  800474:	7f 13                	jg     800489 <getuint+0x18>
  800476:	85 d2                	test   %edx,%edx
  800478:	74 1c                	je     800496 <getuint+0x25>
  80047a:	8b 10                	mov    (%eax),%edx
  80047c:	8d 4a 04             	lea    0x4(%edx),%ecx
  80047f:	89 08                	mov    %ecx,(%eax)
  800481:	8b 02                	mov    (%edx),%eax
  800483:	ba 00 00 00 00       	mov    $0x0,%edx
  800488:	c3                   	ret
  800489:	8b 10                	mov    (%eax),%edx
  80048b:	8d 4a 08             	lea    0x8(%edx),%ecx
  80048e:	89 08                	mov    %ecx,(%eax)
  800490:	8b 02                	mov    (%edx),%eax
  800492:	8b 52 04             	mov    0x4(%edx),%edx
  800495:	c3                   	ret
  800496:	8b 10                	mov    (%eax),%edx
  800498:	8d 4a 04             	lea    0x4(%edx),%ecx
  80049b:	89 08                	mov    %ecx,(%eax)
  80049d:	8b 02                	mov    (%edx),%eax
  80049f:	ba 00 00 00 00       	mov    $0x0,%edx
  8004a4:	c3                   	ret

008004a5 <getint>:
  8004a5:	83 fa 01             	cmp    $0x1,%edx
  8004a8:	7f 0f                	jg     8004b9 <getint+0x14>
  8004aa:	85 d2                	test   %edx,%edx
  8004ac:	74 18                	je     8004c6 <getint+0x21>
  8004ae:	8b 10                	mov    (%eax),%edx
  8004b0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004b3:	89 08                	mov    %ecx,(%eax)
  8004b5:	8b 02                	mov    (%edx),%eax
  8004b7:	99                   	cltd
  8004b8:	c3                   	ret
  8004b9:	8b 10                	mov    (%eax),%edx
  8004bb:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004be:	89 08                	mov    %ecx,(%eax)
  8004c0:	8b 02                	mov    (%edx),%eax
  8004c2:	8b 52 04             	mov    0x4(%edx),%edx
  8004c5:	c3                   	ret
  8004c6:	8b 10                	mov    (%eax),%edx
  8004c8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004cb:	89 08                	mov    %ecx,(%eax)
  8004cd:	8b 02                	mov    (%edx),%eax
  8004cf:	99                   	cltd
  8004d0:	c3                   	ret

008004d1 <sprintputch>:
  8004d1:	55                   	push   %ebp
  8004d2:	89 e5                	mov    %esp,%ebp
  8004d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004d7:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004db:	8b 10                	mov    (%eax),%edx
  8004dd:	3b 50 04             	cmp    0x4(%eax),%edx
  8004e0:	73 0a                	jae    8004ec <sprintputch+0x1b>
  8004e2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004e5:	89 08                	mov    %ecx,(%eax)
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	88 02                	mov    %al,(%edx)
  8004ec:	5d                   	pop    %ebp
  8004ed:	c3                   	ret

008004ee <printfmt>:
  8004ee:	55                   	push   %ebp
  8004ef:	89 e5                	mov    %esp,%ebp
  8004f1:	83 ec 08             	sub    $0x8,%esp
  8004f4:	8d 45 14             	lea    0x14(%ebp),%eax
  8004f7:	50                   	push   %eax
  8004f8:	ff 75 10             	push   0x10(%ebp)
  8004fb:	ff 75 0c             	push   0xc(%ebp)
  8004fe:	ff 75 08             	push   0x8(%ebp)
  800501:	e8 05 00 00 00       	call   80050b <vprintfmt>
  800506:	83 c4 10             	add    $0x10,%esp
  800509:	c9                   	leave
  80050a:	c3                   	ret

0080050b <vprintfmt>:
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
  80050e:	57                   	push   %edi
  80050f:	56                   	push   %esi
  800510:	53                   	push   %ebx
  800511:	83 ec 2c             	sub    $0x2c,%esp
  800514:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800517:	8b 75 0c             	mov    0xc(%ebp),%esi
  80051a:	8b 7d 10             	mov    0x10(%ebp),%edi
  80051d:	eb 0a                	jmp    800529 <vprintfmt+0x1e>
  80051f:	83 ec 08             	sub    $0x8,%esp
  800522:	56                   	push   %esi
  800523:	50                   	push   %eax
  800524:	ff d3                	call   *%ebx
  800526:	83 c4 10             	add    $0x10,%esp
  800529:	83 c7 01             	add    $0x1,%edi
  80052c:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800530:	83 f8 25             	cmp    $0x25,%eax
  800533:	74 0c                	je     800541 <vprintfmt+0x36>
  800535:	85 c0                	test   %eax,%eax
  800537:	75 e6                	jne    80051f <vprintfmt+0x14>
  800539:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80053c:	5b                   	pop    %ebx
  80053d:	5e                   	pop    %esi
  80053e:	5f                   	pop    %edi
  80053f:	5d                   	pop    %ebp
  800540:	c3                   	ret
  800541:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800545:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80054c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800553:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80055a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80055f:	8d 47 01             	lea    0x1(%edi),%eax
  800562:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800565:	0f b6 17             	movzbl (%edi),%edx
  800568:	8d 42 dd             	lea    -0x23(%edx),%eax
  80056b:	3c 55                	cmp    $0x55,%al
  80056d:	0f 87 c3 02 00 00    	ja     800836 <vprintfmt+0x32b>
  800573:	0f b6 c0             	movzbl %al,%eax
  800576:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  80057d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800580:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800584:	eb d9                	jmp    80055f <vprintfmt+0x54>
  800586:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800589:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80058d:	eb d0                	jmp    80055f <vprintfmt+0x54>
  80058f:	0f b6 d2             	movzbl %dl,%edx
  800592:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800595:	b8 00 00 00 00       	mov    $0x0,%eax
  80059a:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  80059d:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005a0:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005a4:	0f be 17             	movsbl (%edi),%edx
  8005a7:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005aa:	83 f9 09             	cmp    $0x9,%ecx
  8005ad:	77 52                	ja     800601 <vprintfmt+0xf6>
  8005af:	83 c7 01             	add    $0x1,%edi
  8005b2:	eb e9                	jmp    80059d <vprintfmt+0x92>
  8005b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8005b7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ba:	89 55 14             	mov    %edx,0x14(%ebp)
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005c2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005c5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005c9:	79 94                	jns    80055f <vprintfmt+0x54>
  8005cb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005ce:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005d1:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005d8:	eb 85                	jmp    80055f <vprintfmt+0x54>
  8005da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005dd:	85 d2                	test   %edx,%edx
  8005df:	b8 00 00 00 00       	mov    $0x0,%eax
  8005e4:	0f 49 c2             	cmovns %edx,%eax
  8005e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005ea:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ed:	e9 6d ff ff ff       	jmp    80055f <vprintfmt+0x54>
  8005f2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005f5:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8005fc:	e9 5e ff ff ff       	jmp    80055f <vprintfmt+0x54>
  800601:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800604:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800607:	eb bc                	jmp    8005c5 <vprintfmt+0xba>
  800609:	83 c1 01             	add    $0x1,%ecx
  80060c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80060f:	e9 4b ff ff ff       	jmp    80055f <vprintfmt+0x54>
  800614:	8b 45 14             	mov    0x14(%ebp),%eax
  800617:	8d 50 04             	lea    0x4(%eax),%edx
  80061a:	89 55 14             	mov    %edx,0x14(%ebp)
  80061d:	83 ec 08             	sub    $0x8,%esp
  800620:	56                   	push   %esi
  800621:	ff 30                	push   (%eax)
  800623:	ff d3                	call   *%ebx
  800625:	83 c4 10             	add    $0x10,%esp
  800628:	e9 a0 01 00 00       	jmp    8007cd <vprintfmt+0x2c2>
  80062d:	8b 45 14             	mov    0x14(%ebp),%eax
  800630:	8d 50 04             	lea    0x4(%eax),%edx
  800633:	89 55 14             	mov    %edx,0x14(%ebp)
  800636:	8b 10                	mov    (%eax),%edx
  800638:	89 d0                	mov    %edx,%eax
  80063a:	f7 d8                	neg    %eax
  80063c:	0f 48 c2             	cmovs  %edx,%eax
  80063f:	83 f8 08             	cmp    $0x8,%eax
  800642:	7f 20                	jg     800664 <vprintfmt+0x159>
  800644:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  80064b:	85 d2                	test   %edx,%edx
  80064d:	74 15                	je     800664 <vprintfmt+0x159>
  80064f:	52                   	push   %edx
  800650:	68 18 0f 80 00       	push   $0x800f18
  800655:	56                   	push   %esi
  800656:	53                   	push   %ebx
  800657:	e8 92 fe ff ff       	call   8004ee <printfmt>
  80065c:	83 c4 10             	add    $0x10,%esp
  80065f:	e9 69 01 00 00       	jmp    8007cd <vprintfmt+0x2c2>
  800664:	50                   	push   %eax
  800665:	68 0f 0f 80 00       	push   $0x800f0f
  80066a:	56                   	push   %esi
  80066b:	53                   	push   %ebx
  80066c:	e8 7d fe ff ff       	call   8004ee <printfmt>
  800671:	83 c4 10             	add    $0x10,%esp
  800674:	e9 54 01 00 00       	jmp    8007cd <vprintfmt+0x2c2>
  800679:	8b 45 14             	mov    0x14(%ebp),%eax
  80067c:	8d 50 04             	lea    0x4(%eax),%edx
  80067f:	89 55 14             	mov    %edx,0x14(%ebp)
  800682:	8b 08                	mov    (%eax),%ecx
  800684:	85 c9                	test   %ecx,%ecx
  800686:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  80068b:	0f 45 c1             	cmovne %ecx,%eax
  80068e:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800691:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800695:	7e 06                	jle    80069d <vprintfmt+0x192>
  800697:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  80069b:	75 0b                	jne    8006a8 <vprintfmt+0x19d>
  80069d:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006a0:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006a3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006a6:	eb 5c                	jmp    800704 <vprintfmt+0x1f9>
  8006a8:	83 ec 08             	sub    $0x8,%esp
  8006ab:	ff 75 d0             	push   -0x30(%ebp)
  8006ae:	ff 75 cc             	push   -0x34(%ebp)
  8006b1:	e8 20 02 00 00       	call   8008d6 <strnlen>
  8006b6:	89 c2                	mov    %eax,%edx
  8006b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006bb:	29 d0                	sub    %edx,%eax
  8006bd:	83 c4 10             	add    $0x10,%esp
  8006c0:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006c7:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006ca:	89 c3                	mov    %eax,%ebx
  8006cc:	eb 0e                	jmp    8006dc <vprintfmt+0x1d1>
  8006ce:	83 ec 08             	sub    $0x8,%esp
  8006d1:	56                   	push   %esi
  8006d2:	57                   	push   %edi
  8006d3:	ff 55 08             	call   *0x8(%ebp)
  8006d6:	83 eb 01             	sub    $0x1,%ebx
  8006d9:	83 c4 10             	add    $0x10,%esp
  8006dc:	85 db                	test   %ebx,%ebx
  8006de:	7f ee                	jg     8006ce <vprintfmt+0x1c3>
  8006e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006e3:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006e6:	85 c0                	test   %eax,%eax
  8006e8:	ba 00 00 00 00       	mov    $0x0,%edx
  8006ed:	0f 49 d0             	cmovns %eax,%edx
  8006f0:	29 d0                	sub    %edx,%eax
  8006f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006f5:	eb a6                	jmp    80069d <vprintfmt+0x192>
  8006f7:	83 ec 08             	sub    $0x8,%esp
  8006fa:	56                   	push   %esi
  8006fb:	52                   	push   %edx
  8006fc:	ff 55 08             	call   *0x8(%ebp)
  8006ff:	83 c4 10             	add    $0x10,%esp
  800702:	89 d9                	mov    %ebx,%ecx
  800704:	8d 59 01             	lea    0x1(%ecx),%ebx
  800707:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80070b:	0f be d0             	movsbl %al,%edx
  80070e:	85 d2                	test   %edx,%edx
  800710:	74 28                	je     80073a <vprintfmt+0x22f>
  800712:	85 ff                	test   %edi,%edi
  800714:	78 05                	js     80071b <vprintfmt+0x210>
  800716:	83 ef 01             	sub    $0x1,%edi
  800719:	78 2e                	js     800749 <vprintfmt+0x23e>
  80071b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80071f:	74 d6                	je     8006f7 <vprintfmt+0x1ec>
  800721:	0f be c0             	movsbl %al,%eax
  800724:	83 e8 20             	sub    $0x20,%eax
  800727:	83 f8 5e             	cmp    $0x5e,%eax
  80072a:	76 cb                	jbe    8006f7 <vprintfmt+0x1ec>
  80072c:	83 ec 08             	sub    $0x8,%esp
  80072f:	56                   	push   %esi
  800730:	6a 3f                	push   $0x3f
  800732:	ff 55 08             	call   *0x8(%ebp)
  800735:	83 c4 10             	add    $0x10,%esp
  800738:	eb c8                	jmp    800702 <vprintfmt+0x1f7>
  80073a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80073d:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800740:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800743:	01 c7                	add    %eax,%edi
  800745:	29 cf                	sub    %ecx,%edi
  800747:	eb 13                	jmp    80075c <vprintfmt+0x251>
  800749:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80074c:	eb ef                	jmp    80073d <vprintfmt+0x232>
  80074e:	83 ec 08             	sub    $0x8,%esp
  800751:	56                   	push   %esi
  800752:	6a 20                	push   $0x20
  800754:	ff d3                	call   *%ebx
  800756:	83 ef 01             	sub    $0x1,%edi
  800759:	83 c4 10             	add    $0x10,%esp
  80075c:	85 ff                	test   %edi,%edi
  80075e:	7f ee                	jg     80074e <vprintfmt+0x243>
  800760:	eb 6b                	jmp    8007cd <vprintfmt+0x2c2>
  800762:	89 ca                	mov    %ecx,%edx
  800764:	8d 45 14             	lea    0x14(%ebp),%eax
  800767:	e8 39 fd ff ff       	call   8004a5 <getint>
  80076c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80076f:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800772:	85 d2                	test   %edx,%edx
  800774:	78 0b                	js     800781 <vprintfmt+0x276>
  800776:	89 d1                	mov    %edx,%ecx
  800778:	89 c2                	mov    %eax,%edx
  80077a:	bf 0a 00 00 00       	mov    $0xa,%edi
  80077f:	eb 32                	jmp    8007b3 <vprintfmt+0x2a8>
  800781:	83 ec 08             	sub    $0x8,%esp
  800784:	56                   	push   %esi
  800785:	6a 2d                	push   $0x2d
  800787:	ff d3                	call   *%ebx
  800789:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80078c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80078f:	f7 da                	neg    %edx
  800791:	83 d1 00             	adc    $0x0,%ecx
  800794:	f7 d9                	neg    %ecx
  800796:	83 c4 10             	add    $0x10,%esp
  800799:	bf 0a 00 00 00       	mov    $0xa,%edi
  80079e:	eb 13                	jmp    8007b3 <vprintfmt+0x2a8>
  8007a0:	89 ca                	mov    %ecx,%edx
  8007a2:	8d 45 14             	lea    0x14(%ebp),%eax
  8007a5:	e8 c7 fc ff ff       	call   800471 <getuint>
  8007aa:	89 d1                	mov    %edx,%ecx
  8007ac:	89 c2                	mov    %eax,%edx
  8007ae:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007b3:	83 ec 0c             	sub    $0xc,%esp
  8007b6:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007ba:	50                   	push   %eax
  8007bb:	ff 75 e0             	push   -0x20(%ebp)
  8007be:	57                   	push   %edi
  8007bf:	51                   	push   %ecx
  8007c0:	52                   	push   %edx
  8007c1:	89 f2                	mov    %esi,%edx
  8007c3:	89 d8                	mov    %ebx,%eax
  8007c5:	e8 fe fb ff ff       	call   8003c8 <printnum>
  8007ca:	83 c4 20             	add    $0x20,%esp
  8007cd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007d0:	e9 54 fd ff ff       	jmp    800529 <vprintfmt+0x1e>
  8007d5:	89 ca                	mov    %ecx,%edx
  8007d7:	8d 45 14             	lea    0x14(%ebp),%eax
  8007da:	e8 92 fc ff ff       	call   800471 <getuint>
  8007df:	89 d1                	mov    %edx,%ecx
  8007e1:	89 c2                	mov    %eax,%edx
  8007e3:	bf 08 00 00 00       	mov    $0x8,%edi
  8007e8:	eb c9                	jmp    8007b3 <vprintfmt+0x2a8>
  8007ea:	83 ec 08             	sub    $0x8,%esp
  8007ed:	56                   	push   %esi
  8007ee:	6a 30                	push   $0x30
  8007f0:	ff d3                	call   *%ebx
  8007f2:	83 c4 08             	add    $0x8,%esp
  8007f5:	56                   	push   %esi
  8007f6:	6a 78                	push   $0x78
  8007f8:	ff d3                	call   *%ebx
  8007fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8007fd:	8d 50 04             	lea    0x4(%eax),%edx
  800800:	89 55 14             	mov    %edx,0x14(%ebp)
  800803:	8b 10                	mov    (%eax),%edx
  800805:	b9 00 00 00 00       	mov    $0x0,%ecx
  80080a:	83 c4 10             	add    $0x10,%esp
  80080d:	bf 10 00 00 00       	mov    $0x10,%edi
  800812:	eb 9f                	jmp    8007b3 <vprintfmt+0x2a8>
  800814:	89 ca                	mov    %ecx,%edx
  800816:	8d 45 14             	lea    0x14(%ebp),%eax
  800819:	e8 53 fc ff ff       	call   800471 <getuint>
  80081e:	89 d1                	mov    %edx,%ecx
  800820:	89 c2                	mov    %eax,%edx
  800822:	bf 10 00 00 00       	mov    $0x10,%edi
  800827:	eb 8a                	jmp    8007b3 <vprintfmt+0x2a8>
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	56                   	push   %esi
  80082d:	6a 25                	push   $0x25
  80082f:	ff d3                	call   *%ebx
  800831:	83 c4 10             	add    $0x10,%esp
  800834:	eb 97                	jmp    8007cd <vprintfmt+0x2c2>
  800836:	83 ec 08             	sub    $0x8,%esp
  800839:	56                   	push   %esi
  80083a:	6a 25                	push   $0x25
  80083c:	ff d3                	call   *%ebx
  80083e:	83 c4 10             	add    $0x10,%esp
  800841:	89 f8                	mov    %edi,%eax
  800843:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800847:	74 05                	je     80084e <vprintfmt+0x343>
  800849:	83 e8 01             	sub    $0x1,%eax
  80084c:	eb f5                	jmp    800843 <vprintfmt+0x338>
  80084e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800851:	e9 77 ff ff ff       	jmp    8007cd <vprintfmt+0x2c2>

00800856 <vsnprintf>:
  800856:	55                   	push   %ebp
  800857:	89 e5                	mov    %esp,%ebp
  800859:	83 ec 18             	sub    $0x18,%esp
  80085c:	8b 45 08             	mov    0x8(%ebp),%eax
  80085f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800862:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800865:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800869:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80086c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800873:	85 c0                	test   %eax,%eax
  800875:	74 26                	je     80089d <vsnprintf+0x47>
  800877:	85 d2                	test   %edx,%edx
  800879:	7e 22                	jle    80089d <vsnprintf+0x47>
  80087b:	ff 75 14             	push   0x14(%ebp)
  80087e:	ff 75 10             	push   0x10(%ebp)
  800881:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800884:	50                   	push   %eax
  800885:	68 d1 04 80 00       	push   $0x8004d1
  80088a:	e8 7c fc ff ff       	call   80050b <vprintfmt>
  80088f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800892:	c6 00 00             	movb   $0x0,(%eax)
  800895:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800898:	83 c4 10             	add    $0x10,%esp
  80089b:	c9                   	leave
  80089c:	c3                   	ret
  80089d:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008a2:	eb f7                	jmp    80089b <vsnprintf+0x45>

008008a4 <snprintf>:
  8008a4:	55                   	push   %ebp
  8008a5:	89 e5                	mov    %esp,%ebp
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	8d 45 14             	lea    0x14(%ebp),%eax
  8008ad:	50                   	push   %eax
  8008ae:	ff 75 10             	push   0x10(%ebp)
  8008b1:	ff 75 0c             	push   0xc(%ebp)
  8008b4:	ff 75 08             	push   0x8(%ebp)
  8008b7:	e8 9a ff ff ff       	call   800856 <vsnprintf>
  8008bc:	c9                   	leave
  8008bd:	c3                   	ret

008008be <strlen>:
  8008be:	55                   	push   %ebp
  8008bf:	89 e5                	mov    %esp,%ebp
  8008c1:	8b 55 08             	mov    0x8(%ebp),%edx
  8008c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c9:	eb 03                	jmp    8008ce <strlen+0x10>
  8008cb:	83 c0 01             	add    $0x1,%eax
  8008ce:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008d2:	75 f7                	jne    8008cb <strlen+0xd>
  8008d4:	5d                   	pop    %ebp
  8008d5:	c3                   	ret

008008d6 <strnlen>:
  8008d6:	55                   	push   %ebp
  8008d7:	89 e5                	mov    %esp,%ebp
  8008d9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008df:	b8 00 00 00 00       	mov    $0x0,%eax
  8008e4:	eb 03                	jmp    8008e9 <strnlen+0x13>
  8008e6:	83 c0 01             	add    $0x1,%eax
  8008e9:	39 d0                	cmp    %edx,%eax
  8008eb:	74 08                	je     8008f5 <strnlen+0x1f>
  8008ed:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008f1:	75 f3                	jne    8008e6 <strnlen+0x10>
  8008f3:	89 c2                	mov    %eax,%edx
  8008f5:	89 d0                	mov    %edx,%eax
  8008f7:	5d                   	pop    %ebp
  8008f8:	c3                   	ret

008008f9 <strcpy>:
  8008f9:	55                   	push   %ebp
  8008fa:	89 e5                	mov    %esp,%ebp
  8008fc:	53                   	push   %ebx
  8008fd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800900:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800903:	b8 00 00 00 00       	mov    $0x0,%eax
  800908:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80090c:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80090f:	83 c0 01             	add    $0x1,%eax
  800912:	84 d2                	test   %dl,%dl
  800914:	75 f2                	jne    800908 <strcpy+0xf>
  800916:	89 c8                	mov    %ecx,%eax
  800918:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80091b:	c9                   	leave
  80091c:	c3                   	ret

0080091d <strcat>:
  80091d:	55                   	push   %ebp
  80091e:	89 e5                	mov    %esp,%ebp
  800920:	53                   	push   %ebx
  800921:	83 ec 10             	sub    $0x10,%esp
  800924:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800927:	53                   	push   %ebx
  800928:	e8 91 ff ff ff       	call   8008be <strlen>
  80092d:	83 c4 08             	add    $0x8,%esp
  800930:	ff 75 0c             	push   0xc(%ebp)
  800933:	01 d8                	add    %ebx,%eax
  800935:	50                   	push   %eax
  800936:	e8 be ff ff ff       	call   8008f9 <strcpy>
  80093b:	89 d8                	mov    %ebx,%eax
  80093d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800940:	c9                   	leave
  800941:	c3                   	ret

00800942 <strncpy>:
  800942:	55                   	push   %ebp
  800943:	89 e5                	mov    %esp,%ebp
  800945:	56                   	push   %esi
  800946:	53                   	push   %ebx
  800947:	8b 75 08             	mov    0x8(%ebp),%esi
  80094a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80094d:	89 f3                	mov    %esi,%ebx
  80094f:	03 5d 10             	add    0x10(%ebp),%ebx
  800952:	89 f0                	mov    %esi,%eax
  800954:	eb 0f                	jmp    800965 <strncpy+0x23>
  800956:	83 c0 01             	add    $0x1,%eax
  800959:	0f b6 0a             	movzbl (%edx),%ecx
  80095c:	88 48 ff             	mov    %cl,-0x1(%eax)
  80095f:	80 f9 01             	cmp    $0x1,%cl
  800962:	83 da ff             	sbb    $0xffffffff,%edx
  800965:	39 d8                	cmp    %ebx,%eax
  800967:	75 ed                	jne    800956 <strncpy+0x14>
  800969:	89 f0                	mov    %esi,%eax
  80096b:	5b                   	pop    %ebx
  80096c:	5e                   	pop    %esi
  80096d:	5d                   	pop    %ebp
  80096e:	c3                   	ret

0080096f <strlcpy>:
  80096f:	55                   	push   %ebp
  800970:	89 e5                	mov    %esp,%ebp
  800972:	56                   	push   %esi
  800973:	53                   	push   %ebx
  800974:	8b 75 08             	mov    0x8(%ebp),%esi
  800977:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80097a:	8b 55 10             	mov    0x10(%ebp),%edx
  80097d:	89 f0                	mov    %esi,%eax
  80097f:	85 d2                	test   %edx,%edx
  800981:	74 21                	je     8009a4 <strlcpy+0x35>
  800983:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800987:	89 f2                	mov    %esi,%edx
  800989:	eb 09                	jmp    800994 <strlcpy+0x25>
  80098b:	83 c1 01             	add    $0x1,%ecx
  80098e:	83 c2 01             	add    $0x1,%edx
  800991:	88 5a ff             	mov    %bl,-0x1(%edx)
  800994:	39 c2                	cmp    %eax,%edx
  800996:	74 09                	je     8009a1 <strlcpy+0x32>
  800998:	0f b6 19             	movzbl (%ecx),%ebx
  80099b:	84 db                	test   %bl,%bl
  80099d:	75 ec                	jne    80098b <strlcpy+0x1c>
  80099f:	89 d0                	mov    %edx,%eax
  8009a1:	c6 00 00             	movb   $0x0,(%eax)
  8009a4:	29 f0                	sub    %esi,%eax
  8009a6:	5b                   	pop    %ebx
  8009a7:	5e                   	pop    %esi
  8009a8:	5d                   	pop    %ebp
  8009a9:	c3                   	ret

008009aa <strcmp>:
  8009aa:	55                   	push   %ebp
  8009ab:	89 e5                	mov    %esp,%ebp
  8009ad:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009b3:	eb 06                	jmp    8009bb <strcmp+0x11>
  8009b5:	83 c1 01             	add    $0x1,%ecx
  8009b8:	83 c2 01             	add    $0x1,%edx
  8009bb:	0f b6 01             	movzbl (%ecx),%eax
  8009be:	84 c0                	test   %al,%al
  8009c0:	74 04                	je     8009c6 <strcmp+0x1c>
  8009c2:	3a 02                	cmp    (%edx),%al
  8009c4:	74 ef                	je     8009b5 <strcmp+0xb>
  8009c6:	0f b6 c0             	movzbl %al,%eax
  8009c9:	0f b6 12             	movzbl (%edx),%edx
  8009cc:	29 d0                	sub    %edx,%eax
  8009ce:	5d                   	pop    %ebp
  8009cf:	c3                   	ret

008009d0 <strncmp>:
  8009d0:	55                   	push   %ebp
  8009d1:	89 e5                	mov    %esp,%ebp
  8009d3:	53                   	push   %ebx
  8009d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009da:	8b 55 10             	mov    0x10(%ebp),%edx
  8009dd:	eb 09                	jmp    8009e8 <strncmp+0x18>
  8009df:	83 ea 01             	sub    $0x1,%edx
  8009e2:	83 c0 01             	add    $0x1,%eax
  8009e5:	83 c1 01             	add    $0x1,%ecx
  8009e8:	85 d2                	test   %edx,%edx
  8009ea:	74 18                	je     800a04 <strncmp+0x34>
  8009ec:	0f b6 18             	movzbl (%eax),%ebx
  8009ef:	84 db                	test   %bl,%bl
  8009f1:	74 04                	je     8009f7 <strncmp+0x27>
  8009f3:	3a 19                	cmp    (%ecx),%bl
  8009f5:	74 e8                	je     8009df <strncmp+0xf>
  8009f7:	0f b6 00             	movzbl (%eax),%eax
  8009fa:	0f b6 11             	movzbl (%ecx),%edx
  8009fd:	29 d0                	sub    %edx,%eax
  8009ff:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a02:	c9                   	leave
  800a03:	c3                   	ret
  800a04:	b8 00 00 00 00       	mov    $0x0,%eax
  800a09:	eb f4                	jmp    8009ff <strncmp+0x2f>

00800a0b <strchr>:
  800a0b:	55                   	push   %ebp
  800a0c:	89 e5                	mov    %esp,%ebp
  800a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a11:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a15:	eb 03                	jmp    800a1a <strchr+0xf>
  800a17:	83 c0 01             	add    $0x1,%eax
  800a1a:	0f b6 10             	movzbl (%eax),%edx
  800a1d:	84 d2                	test   %dl,%dl
  800a1f:	74 06                	je     800a27 <strchr+0x1c>
  800a21:	38 ca                	cmp    %cl,%dl
  800a23:	75 f2                	jne    800a17 <strchr+0xc>
  800a25:	eb 05                	jmp    800a2c <strchr+0x21>
  800a27:	b8 00 00 00 00       	mov    $0x0,%eax
  800a2c:	5d                   	pop    %ebp
  800a2d:	c3                   	ret

00800a2e <strfind>:
  800a2e:	55                   	push   %ebp
  800a2f:	89 e5                	mov    %esp,%ebp
  800a31:	8b 45 08             	mov    0x8(%ebp),%eax
  800a34:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a38:	0f b6 10             	movzbl (%eax),%edx
  800a3b:	38 ca                	cmp    %cl,%dl
  800a3d:	74 09                	je     800a48 <strfind+0x1a>
  800a3f:	84 d2                	test   %dl,%dl
  800a41:	74 05                	je     800a48 <strfind+0x1a>
  800a43:	83 c0 01             	add    $0x1,%eax
  800a46:	eb f0                	jmp    800a38 <strfind+0xa>
  800a48:	5d                   	pop    %ebp
  800a49:	c3                   	ret

00800a4a <memset>:
  800a4a:	55                   	push   %ebp
  800a4b:	89 e5                	mov    %esp,%ebp
  800a4d:	57                   	push   %edi
  800a4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a51:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a54:	85 c9                	test   %ecx,%ecx
  800a56:	74 24                	je     800a7c <memset+0x32>
  800a58:	89 d0                	mov    %edx,%eax
  800a5a:	09 c8                	or     %ecx,%eax
  800a5c:	a8 03                	test   $0x3,%al
  800a5e:	75 14                	jne    800a74 <memset+0x2a>
  800a60:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a64:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a6a:	c1 e9 02             	shr    $0x2,%ecx
  800a6d:	89 d7                	mov    %edx,%edi
  800a6f:	fc                   	cld
  800a70:	f3 ab                	rep stos %eax,%es:(%edi)
  800a72:	eb 08                	jmp    800a7c <memset+0x32>
  800a74:	89 d7                	mov    %edx,%edi
  800a76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a79:	fc                   	cld
  800a7a:	f3 aa                	rep stos %al,%es:(%edi)
  800a7c:	89 d0                	mov    %edx,%eax
  800a7e:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a81:	c9                   	leave
  800a82:	c3                   	ret

00800a83 <memmove>:
  800a83:	55                   	push   %ebp
  800a84:	89 e5                	mov    %esp,%ebp
  800a86:	57                   	push   %edi
  800a87:	56                   	push   %esi
  800a88:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8b:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a8e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a91:	39 c6                	cmp    %eax,%esi
  800a93:	73 32                	jae    800ac7 <memmove+0x44>
  800a95:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800a98:	39 d0                	cmp    %edx,%eax
  800a9a:	73 2b                	jae    800ac7 <memmove+0x44>
  800a9c:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800a9f:	89 fe                	mov    %edi,%esi
  800aa1:	09 ce                	or     %ecx,%esi
  800aa3:	09 d6                	or     %edx,%esi
  800aa5:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800aab:	75 0e                	jne    800abb <memmove+0x38>
  800aad:	83 ef 04             	sub    $0x4,%edi
  800ab0:	8d 72 fc             	lea    -0x4(%edx),%esi
  800ab3:	c1 e9 02             	shr    $0x2,%ecx
  800ab6:	fd                   	std
  800ab7:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ab9:	eb 09                	jmp    800ac4 <memmove+0x41>
  800abb:	83 ef 01             	sub    $0x1,%edi
  800abe:	8d 72 ff             	lea    -0x1(%edx),%esi
  800ac1:	fd                   	std
  800ac2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ac4:	fc                   	cld
  800ac5:	eb 1a                	jmp    800ae1 <memmove+0x5e>
  800ac7:	89 c2                	mov    %eax,%edx
  800ac9:	09 ca                	or     %ecx,%edx
  800acb:	09 f2                	or     %esi,%edx
  800acd:	f6 c2 03             	test   $0x3,%dl
  800ad0:	75 0a                	jne    800adc <memmove+0x59>
  800ad2:	c1 e9 02             	shr    $0x2,%ecx
  800ad5:	89 c7                	mov    %eax,%edi
  800ad7:	fc                   	cld
  800ad8:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ada:	eb 05                	jmp    800ae1 <memmove+0x5e>
  800adc:	89 c7                	mov    %eax,%edi
  800ade:	fc                   	cld
  800adf:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ae1:	5e                   	pop    %esi
  800ae2:	5f                   	pop    %edi
  800ae3:	5d                   	pop    %ebp
  800ae4:	c3                   	ret

00800ae5 <memcpy>:
  800ae5:	55                   	push   %ebp
  800ae6:	89 e5                	mov    %esp,%ebp
  800ae8:	83 ec 0c             	sub    $0xc,%esp
  800aeb:	ff 75 10             	push   0x10(%ebp)
  800aee:	ff 75 0c             	push   0xc(%ebp)
  800af1:	ff 75 08             	push   0x8(%ebp)
  800af4:	e8 8a ff ff ff       	call   800a83 <memmove>
  800af9:	c9                   	leave
  800afa:	c3                   	ret

00800afb <memcmp>:
  800afb:	55                   	push   %ebp
  800afc:	89 e5                	mov    %esp,%ebp
  800afe:	56                   	push   %esi
  800aff:	53                   	push   %ebx
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b06:	89 c6                	mov    %eax,%esi
  800b08:	03 75 10             	add    0x10(%ebp),%esi
  800b0b:	eb 06                	jmp    800b13 <memcmp+0x18>
  800b0d:	83 c0 01             	add    $0x1,%eax
  800b10:	83 c2 01             	add    $0x1,%edx
  800b13:	39 f0                	cmp    %esi,%eax
  800b15:	74 14                	je     800b2b <memcmp+0x30>
  800b17:	0f b6 08             	movzbl (%eax),%ecx
  800b1a:	0f b6 1a             	movzbl (%edx),%ebx
  800b1d:	38 d9                	cmp    %bl,%cl
  800b1f:	74 ec                	je     800b0d <memcmp+0x12>
  800b21:	0f b6 c1             	movzbl %cl,%eax
  800b24:	0f b6 db             	movzbl %bl,%ebx
  800b27:	29 d8                	sub    %ebx,%eax
  800b29:	eb 05                	jmp    800b30 <memcmp+0x35>
  800b2b:	b8 00 00 00 00       	mov    $0x0,%eax
  800b30:	5b                   	pop    %ebx
  800b31:	5e                   	pop    %esi
  800b32:	5d                   	pop    %ebp
  800b33:	c3                   	ret

00800b34 <memfind>:
  800b34:	55                   	push   %ebp
  800b35:	89 e5                	mov    %esp,%ebp
  800b37:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b3d:	89 c2                	mov    %eax,%edx
  800b3f:	03 55 10             	add    0x10(%ebp),%edx
  800b42:	eb 03                	jmp    800b47 <memfind+0x13>
  800b44:	83 c0 01             	add    $0x1,%eax
  800b47:	39 d0                	cmp    %edx,%eax
  800b49:	73 04                	jae    800b4f <memfind+0x1b>
  800b4b:	38 08                	cmp    %cl,(%eax)
  800b4d:	75 f5                	jne    800b44 <memfind+0x10>
  800b4f:	5d                   	pop    %ebp
  800b50:	c3                   	ret

00800b51 <strtol>:
  800b51:	55                   	push   %ebp
  800b52:	89 e5                	mov    %esp,%ebp
  800b54:	57                   	push   %edi
  800b55:	56                   	push   %esi
  800b56:	53                   	push   %ebx
  800b57:	8b 55 08             	mov    0x8(%ebp),%edx
  800b5a:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b5d:	eb 03                	jmp    800b62 <strtol+0x11>
  800b5f:	83 c2 01             	add    $0x1,%edx
  800b62:	0f b6 02             	movzbl (%edx),%eax
  800b65:	3c 20                	cmp    $0x20,%al
  800b67:	74 f6                	je     800b5f <strtol+0xe>
  800b69:	3c 09                	cmp    $0x9,%al
  800b6b:	74 f2                	je     800b5f <strtol+0xe>
  800b6d:	3c 2b                	cmp    $0x2b,%al
  800b6f:	74 2a                	je     800b9b <strtol+0x4a>
  800b71:	bf 00 00 00 00       	mov    $0x0,%edi
  800b76:	3c 2d                	cmp    $0x2d,%al
  800b78:	74 2b                	je     800ba5 <strtol+0x54>
  800b7a:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b80:	75 0f                	jne    800b91 <strtol+0x40>
  800b82:	80 3a 30             	cmpb   $0x30,(%edx)
  800b85:	74 28                	je     800baf <strtol+0x5e>
  800b87:	85 db                	test   %ebx,%ebx
  800b89:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b8e:	0f 44 d8             	cmove  %eax,%ebx
  800b91:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b96:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800b99:	eb 46                	jmp    800be1 <strtol+0x90>
  800b9b:	83 c2 01             	add    $0x1,%edx
  800b9e:	bf 00 00 00 00       	mov    $0x0,%edi
  800ba3:	eb d5                	jmp    800b7a <strtol+0x29>
  800ba5:	83 c2 01             	add    $0x1,%edx
  800ba8:	bf 01 00 00 00       	mov    $0x1,%edi
  800bad:	eb cb                	jmp    800b7a <strtol+0x29>
  800baf:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bb3:	74 0e                	je     800bc3 <strtol+0x72>
  800bb5:	85 db                	test   %ebx,%ebx
  800bb7:	75 d8                	jne    800b91 <strtol+0x40>
  800bb9:	83 c2 01             	add    $0x1,%edx
  800bbc:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bc1:	eb ce                	jmp    800b91 <strtol+0x40>
  800bc3:	83 c2 02             	add    $0x2,%edx
  800bc6:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bcb:	eb c4                	jmp    800b91 <strtol+0x40>
  800bcd:	0f be c0             	movsbl %al,%eax
  800bd0:	83 e8 30             	sub    $0x30,%eax
  800bd3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bd6:	7d 3a                	jge    800c12 <strtol+0xc1>
  800bd8:	83 c2 01             	add    $0x1,%edx
  800bdb:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800bdf:	01 c1                	add    %eax,%ecx
  800be1:	0f b6 02             	movzbl (%edx),%eax
  800be4:	8d 70 d0             	lea    -0x30(%eax),%esi
  800be7:	89 f3                	mov    %esi,%ebx
  800be9:	80 fb 09             	cmp    $0x9,%bl
  800bec:	76 df                	jbe    800bcd <strtol+0x7c>
  800bee:	8d 70 9f             	lea    -0x61(%eax),%esi
  800bf1:	89 f3                	mov    %esi,%ebx
  800bf3:	80 fb 19             	cmp    $0x19,%bl
  800bf6:	77 08                	ja     800c00 <strtol+0xaf>
  800bf8:	0f be c0             	movsbl %al,%eax
  800bfb:	83 e8 57             	sub    $0x57,%eax
  800bfe:	eb d3                	jmp    800bd3 <strtol+0x82>
  800c00:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c03:	89 f3                	mov    %esi,%ebx
  800c05:	80 fb 19             	cmp    $0x19,%bl
  800c08:	77 08                	ja     800c12 <strtol+0xc1>
  800c0a:	0f be c0             	movsbl %al,%eax
  800c0d:	83 e8 37             	sub    $0x37,%eax
  800c10:	eb c1                	jmp    800bd3 <strtol+0x82>
  800c12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c16:	74 05                	je     800c1d <strtol+0xcc>
  800c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1b:	89 10                	mov    %edx,(%eax)
  800c1d:	89 c8                	mov    %ecx,%eax
  800c1f:	f7 d8                	neg    %eax
  800c21:	85 ff                	test   %edi,%edi
  800c23:	0f 45 c8             	cmovne %eax,%ecx
  800c26:	89 c8                	mov    %ecx,%eax
  800c28:	5b                   	pop    %ebx
  800c29:	5e                   	pop    %esi
  800c2a:	5f                   	pop    %edi
  800c2b:	5d                   	pop    %ebp
  800c2c:	c3                   	ret
  800c2d:	66 90                	xchg   %ax,%ax
  800c2f:	90                   	nop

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
