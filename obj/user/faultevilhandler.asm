
obj/user/faultevilhandler:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 34 00 00 00       	call   800065 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 0c             	sub    $0xc,%esp
  800039:	6a 07                	push   $0x7
  80003b:	68 00 f0 bf ee       	push   $0xeebff000
  800040:	6a 00                	push   $0x0
  800042:	e8 7a 01 00 00       	call   8001c1 <sys_page_alloc>
  800047:	83 c4 08             	add    $0x8,%esp
  80004a:	68 20 00 10 f0       	push   $0xf0100020
  80004f:	6a 00                	push   $0x0
  800051:	e8 fb 01 00 00       	call   800251 <sys_env_set_pgfault_upcall>
  800056:	c7 05 00 00 00 00 00 	movl   $0x0,0x0
  80005d:	00 00 00 
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	c9                   	leave
  800064:	c3                   	ret

00800065 <libmain>:
  800065:	55                   	push   %ebp
  800066:	89 e5                	mov    %esp,%ebp
  800068:	56                   	push   %esi
  800069:	53                   	push   %ebx
  80006a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80006d:	8b 75 0c             	mov    0xc(%ebp),%esi
  800070:	e8 01 01 00 00       	call   800176 <sys_getenvid>
  800075:	85 c0                	test   %eax,%eax
  800077:	78 12                	js     80008b <libmain+0x26>
  800079:	25 ff 03 00 00       	and    $0x3ff,%eax
  80007e:	c1 e0 07             	shl    $0x7,%eax
  800081:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800086:	a3 04 20 80 00       	mov    %eax,0x802004
  80008b:	85 db                	test   %ebx,%ebx
  80008d:	7e 07                	jle    800096 <libmain+0x31>
  80008f:	8b 06                	mov    (%esi),%eax
  800091:	a3 00 20 80 00       	mov    %eax,0x802000
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	56                   	push   %esi
  80009a:	53                   	push   %ebx
  80009b:	e8 93 ff ff ff       	call   800033 <umain>
  8000a0:	e8 0a 00 00 00       	call   8000af <exit>
  8000a5:	83 c4 10             	add    $0x10,%esp
  8000a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000ab:	5b                   	pop    %ebx
  8000ac:	5e                   	pop    %esi
  8000ad:	5d                   	pop    %ebp
  8000ae:	c3                   	ret

008000af <exit>:
  8000af:	55                   	push   %ebp
  8000b0:	89 e5                	mov    %esp,%ebp
  8000b2:	83 ec 14             	sub    $0x14,%esp
  8000b5:	6a 00                	push   $0x0
  8000b7:	e8 98 00 00 00       	call   800154 <sys_env_destroy>
  8000bc:	83 c4 10             	add    $0x10,%esp
  8000bf:	c9                   	leave
  8000c0:	c3                   	ret

008000c1 <syscall>:
  8000c1:	55                   	push   %ebp
  8000c2:	89 e5                	mov    %esp,%ebp
  8000c4:	57                   	push   %edi
  8000c5:	56                   	push   %esi
  8000c6:	53                   	push   %ebx
  8000c7:	83 ec 1c             	sub    $0x1c,%esp
  8000ca:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000cd:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000d0:	89 ca                	mov    %ecx,%edx
  8000d2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000d5:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000d8:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000db:	8b 75 14             	mov    0x14(%ebp),%esi
  8000de:	cd 30                	int    $0x30
  8000e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000e4:	74 04                	je     8000ea <syscall+0x29>
  8000e6:	85 c0                	test   %eax,%eax
  8000e8:	7f 08                	jg     8000f2 <syscall+0x31>
  8000ea:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000ed:	5b                   	pop    %ebx
  8000ee:	5e                   	pop    %esi
  8000ef:	5f                   	pop    %edi
  8000f0:	5d                   	pop    %ebp
  8000f1:	c3                   	ret
  8000f2:	83 ec 0c             	sub    $0xc,%esp
  8000f5:	50                   	push   %eax
  8000f6:	ff 75 e0             	push   -0x20(%ebp)
  8000f9:	68 ea 0e 80 00       	push   $0x800eea
  8000fe:	6a 1e                	push   $0x1e
  800100:	68 07 0f 80 00       	push   $0x800f07
  800105:	e8 f6 01 00 00       	call   800300 <_panic>

0080010a <sys_cputs>:
  80010a:	55                   	push   %ebp
  80010b:	89 e5                	mov    %esp,%ebp
  80010d:	83 ec 08             	sub    $0x8,%esp
  800110:	6a 00                	push   $0x0
  800112:	6a 00                	push   $0x0
  800114:	6a 00                	push   $0x0
  800116:	ff 75 0c             	push   0xc(%ebp)
  800119:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80011c:	ba 00 00 00 00       	mov    $0x0,%edx
  800121:	b8 00 00 00 00       	mov    $0x0,%eax
  800126:	e8 96 ff ff ff       	call   8000c1 <syscall>
  80012b:	83 c4 10             	add    $0x10,%esp
  80012e:	c9                   	leave
  80012f:	c3                   	ret

00800130 <sys_cgetc>:
  800130:	55                   	push   %ebp
  800131:	89 e5                	mov    %esp,%ebp
  800133:	83 ec 08             	sub    $0x8,%esp
  800136:	6a 00                	push   $0x0
  800138:	6a 00                	push   $0x0
  80013a:	6a 00                	push   $0x0
  80013c:	6a 00                	push   $0x0
  80013e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800143:	ba 00 00 00 00       	mov    $0x0,%edx
  800148:	b8 01 00 00 00       	mov    $0x1,%eax
  80014d:	e8 6f ff ff ff       	call   8000c1 <syscall>
  800152:	c9                   	leave
  800153:	c3                   	ret

00800154 <sys_env_destroy>:
  800154:	55                   	push   %ebp
  800155:	89 e5                	mov    %esp,%ebp
  800157:	83 ec 08             	sub    $0x8,%esp
  80015a:	6a 00                	push   $0x0
  80015c:	6a 00                	push   $0x0
  80015e:	6a 00                	push   $0x0
  800160:	6a 00                	push   $0x0
  800162:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800165:	ba 01 00 00 00       	mov    $0x1,%edx
  80016a:	b8 03 00 00 00       	mov    $0x3,%eax
  80016f:	e8 4d ff ff ff       	call   8000c1 <syscall>
  800174:	c9                   	leave
  800175:	c3                   	ret

00800176 <sys_getenvid>:
  800176:	55                   	push   %ebp
  800177:	89 e5                	mov    %esp,%ebp
  800179:	83 ec 08             	sub    $0x8,%esp
  80017c:	6a 00                	push   $0x0
  80017e:	6a 00                	push   $0x0
  800180:	6a 00                	push   $0x0
  800182:	6a 00                	push   $0x0
  800184:	b9 00 00 00 00       	mov    $0x0,%ecx
  800189:	ba 00 00 00 00       	mov    $0x0,%edx
  80018e:	b8 02 00 00 00       	mov    $0x2,%eax
  800193:	e8 29 ff ff ff       	call   8000c1 <syscall>
  800198:	c9                   	leave
  800199:	c3                   	ret

0080019a <sys_yield>:
  80019a:	55                   	push   %ebp
  80019b:	89 e5                	mov    %esp,%ebp
  80019d:	83 ec 08             	sub    $0x8,%esp
  8001a0:	6a 00                	push   $0x0
  8001a2:	6a 00                	push   $0x0
  8001a4:	6a 00                	push   $0x0
  8001a6:	6a 00                	push   $0x0
  8001a8:	b9 00 00 00 00       	mov    $0x0,%ecx
  8001ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8001b2:	b8 0a 00 00 00       	mov    $0xa,%eax
  8001b7:	e8 05 ff ff ff       	call   8000c1 <syscall>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	c9                   	leave
  8001c0:	c3                   	ret

008001c1 <sys_page_alloc>:
  8001c1:	55                   	push   %ebp
  8001c2:	89 e5                	mov    %esp,%ebp
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	6a 00                	push   $0x0
  8001c9:	6a 00                	push   $0x0
  8001cb:	ff 75 10             	push   0x10(%ebp)
  8001ce:	ff 75 0c             	push   0xc(%ebp)
  8001d1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001d4:	ba 01 00 00 00       	mov    $0x1,%edx
  8001d9:	b8 04 00 00 00       	mov    $0x4,%eax
  8001de:	e8 de fe ff ff       	call   8000c1 <syscall>
  8001e3:	c9                   	leave
  8001e4:	c3                   	ret

008001e5 <sys_page_map>:
  8001e5:	55                   	push   %ebp
  8001e6:	89 e5                	mov    %esp,%ebp
  8001e8:	83 ec 08             	sub    $0x8,%esp
  8001eb:	ff 75 18             	push   0x18(%ebp)
  8001ee:	ff 75 14             	push   0x14(%ebp)
  8001f1:	ff 75 10             	push   0x10(%ebp)
  8001f4:	ff 75 0c             	push   0xc(%ebp)
  8001f7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001fa:	ba 01 00 00 00       	mov    $0x1,%edx
  8001ff:	b8 05 00 00 00       	mov    $0x5,%eax
  800204:	e8 b8 fe ff ff       	call   8000c1 <syscall>
  800209:	c9                   	leave
  80020a:	c3                   	ret

0080020b <sys_page_unmap>:
  80020b:	55                   	push   %ebp
  80020c:	89 e5                	mov    %esp,%ebp
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	6a 00                	push   $0x0
  800213:	6a 00                	push   $0x0
  800215:	6a 00                	push   $0x0
  800217:	ff 75 0c             	push   0xc(%ebp)
  80021a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80021d:	ba 01 00 00 00       	mov    $0x1,%edx
  800222:	b8 06 00 00 00       	mov    $0x6,%eax
  800227:	e8 95 fe ff ff       	call   8000c1 <syscall>
  80022c:	c9                   	leave
  80022d:	c3                   	ret

0080022e <sys_env_set_status>:
  80022e:	55                   	push   %ebp
  80022f:	89 e5                	mov    %esp,%ebp
  800231:	83 ec 08             	sub    $0x8,%esp
  800234:	6a 00                	push   $0x0
  800236:	6a 00                	push   $0x0
  800238:	6a 00                	push   $0x0
  80023a:	ff 75 0c             	push   0xc(%ebp)
  80023d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800240:	ba 01 00 00 00       	mov    $0x1,%edx
  800245:	b8 08 00 00 00       	mov    $0x8,%eax
  80024a:	e8 72 fe ff ff       	call   8000c1 <syscall>
  80024f:	c9                   	leave
  800250:	c3                   	ret

00800251 <sys_env_set_pgfault_upcall>:
  800251:	55                   	push   %ebp
  800252:	89 e5                	mov    %esp,%ebp
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	6a 00                	push   $0x0
  800259:	6a 00                	push   $0x0
  80025b:	6a 00                	push   $0x0
  80025d:	ff 75 0c             	push   0xc(%ebp)
  800260:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800263:	ba 01 00 00 00       	mov    $0x1,%edx
  800268:	b8 09 00 00 00       	mov    $0x9,%eax
  80026d:	e8 4f fe ff ff       	call   8000c1 <syscall>
  800272:	c9                   	leave
  800273:	c3                   	ret

00800274 <sys_ipc_try_send>:
  800274:	55                   	push   %ebp
  800275:	89 e5                	mov    %esp,%ebp
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	6a 00                	push   $0x0
  80027c:	ff 75 14             	push   0x14(%ebp)
  80027f:	ff 75 10             	push   0x10(%ebp)
  800282:	ff 75 0c             	push   0xc(%ebp)
  800285:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800288:	ba 00 00 00 00       	mov    $0x0,%edx
  80028d:	b8 0b 00 00 00       	mov    $0xb,%eax
  800292:	e8 2a fe ff ff       	call   8000c1 <syscall>
  800297:	c9                   	leave
  800298:	c3                   	ret

00800299 <sys_ipc_recv>:
  800299:	55                   	push   %ebp
  80029a:	89 e5                	mov    %esp,%ebp
  80029c:	83 ec 08             	sub    $0x8,%esp
  80029f:	6a 00                	push   $0x0
  8002a1:	6a 00                	push   $0x0
  8002a3:	6a 00                	push   $0x0
  8002a5:	6a 00                	push   $0x0
  8002a7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002aa:	ba 01 00 00 00       	mov    $0x1,%edx
  8002af:	b8 0c 00 00 00       	mov    $0xc,%eax
  8002b4:	e8 08 fe ff ff       	call   8000c1 <syscall>
  8002b9:	c9                   	leave
  8002ba:	c3                   	ret

008002bb <sys_env_get_priority>:
  8002bb:	55                   	push   %ebp
  8002bc:	89 e5                	mov    %esp,%ebp
  8002be:	83 ec 08             	sub    $0x8,%esp
  8002c1:	6a 00                	push   $0x0
  8002c3:	6a 00                	push   $0x0
  8002c5:	6a 00                	push   $0x0
  8002c7:	6a 00                	push   $0x0
  8002c9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8002d1:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002d6:	e8 e6 fd ff ff       	call   8000c1 <syscall>
  8002db:	c9                   	leave
  8002dc:	c3                   	ret

008002dd <sys_env_set_priority>:
  8002dd:	55                   	push   %ebp
  8002de:	89 e5                	mov    %esp,%ebp
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	6a 00                	push   $0x0
  8002e5:	6a 00                	push   $0x0
  8002e7:	6a 00                	push   $0x0
  8002e9:	ff 75 0c             	push   0xc(%ebp)
  8002ec:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8002f4:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002f9:	e8 c3 fd ff ff       	call   8000c1 <syscall>
  8002fe:	c9                   	leave
  8002ff:	c3                   	ret

00800300 <_panic>:
  800300:	55                   	push   %ebp
  800301:	89 e5                	mov    %esp,%ebp
  800303:	56                   	push   %esi
  800304:	53                   	push   %ebx
  800305:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800308:	8b 35 00 20 80 00    	mov    0x802000,%esi
  80030e:	e8 63 fe ff ff       	call   800176 <sys_getenvid>
  800313:	83 ec 0c             	sub    $0xc,%esp
  800316:	ff 75 0c             	push   0xc(%ebp)
  800319:	ff 75 08             	push   0x8(%ebp)
  80031c:	56                   	push   %esi
  80031d:	50                   	push   %eax
  80031e:	68 d0 0f 80 00       	push   $0x800fd0
  800323:	e8 b3 00 00 00       	call   8003db <cprintf>
  800328:	83 c4 18             	add    $0x18,%esp
  80032b:	53                   	push   %ebx
  80032c:	ff 75 10             	push   0x10(%ebp)
  80032f:	e8 56 00 00 00       	call   80038a <vcprintf>
  800334:	c7 04 24 15 0f 80 00 	movl   $0x800f15,(%esp)
  80033b:	e8 9b 00 00 00       	call   8003db <cprintf>
  800340:	83 c4 10             	add    $0x10,%esp
  800343:	cc                   	int3
  800344:	eb fd                	jmp    800343 <_panic+0x43>

00800346 <putch>:
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	53                   	push   %ebx
  80034a:	83 ec 04             	sub    $0x4,%esp
  80034d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800350:	8b 13                	mov    (%ebx),%edx
  800352:	8d 42 01             	lea    0x1(%edx),%eax
  800355:	89 03                	mov    %eax,(%ebx)
  800357:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80035a:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80035e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800363:	74 09                	je     80036e <putch+0x28>
  800365:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800369:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80036c:	c9                   	leave
  80036d:	c3                   	ret
  80036e:	83 ec 08             	sub    $0x8,%esp
  800371:	68 ff 00 00 00       	push   $0xff
  800376:	8d 43 08             	lea    0x8(%ebx),%eax
  800379:	50                   	push   %eax
  80037a:	e8 8b fd ff ff       	call   80010a <sys_cputs>
  80037f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800385:	83 c4 10             	add    $0x10,%esp
  800388:	eb db                	jmp    800365 <putch+0x1f>

0080038a <vcprintf>:
  80038a:	55                   	push   %ebp
  80038b:	89 e5                	mov    %esp,%ebp
  80038d:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800393:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80039a:	00 00 00 
  80039d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003a4:	00 00 00 
  8003a7:	ff 75 0c             	push   0xc(%ebp)
  8003aa:	ff 75 08             	push   0x8(%ebp)
  8003ad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003b3:	50                   	push   %eax
  8003b4:	68 46 03 80 00       	push   $0x800346
  8003b9:	e8 74 01 00 00       	call   800532 <vprintfmt>
  8003be:	83 c4 08             	add    $0x8,%esp
  8003c1:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003c7:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003cd:	50                   	push   %eax
  8003ce:	e8 37 fd ff ff       	call   80010a <sys_cputs>
  8003d3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003d9:	c9                   	leave
  8003da:	c3                   	ret

008003db <cprintf>:
  8003db:	55                   	push   %ebp
  8003dc:	89 e5                	mov    %esp,%ebp
  8003de:	83 ec 10             	sub    $0x10,%esp
  8003e1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003e4:	50                   	push   %eax
  8003e5:	ff 75 08             	push   0x8(%ebp)
  8003e8:	e8 9d ff ff ff       	call   80038a <vcprintf>
  8003ed:	c9                   	leave
  8003ee:	c3                   	ret

008003ef <printnum>:
  8003ef:	55                   	push   %ebp
  8003f0:	89 e5                	mov    %esp,%ebp
  8003f2:	57                   	push   %edi
  8003f3:	56                   	push   %esi
  8003f4:	53                   	push   %ebx
  8003f5:	83 ec 1c             	sub    $0x1c,%esp
  8003f8:	89 c7                	mov    %eax,%edi
  8003fa:	89 d6                	mov    %edx,%esi
  8003fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  800402:	89 d1                	mov    %edx,%ecx
  800404:	89 c2                	mov    %eax,%edx
  800406:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800409:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  80040c:	8b 45 10             	mov    0x10(%ebp),%eax
  80040f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800412:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800415:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80041c:	39 c2                	cmp    %eax,%edx
  80041e:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800421:	72 3e                	jb     800461 <printnum+0x72>
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	ff 75 18             	push   0x18(%ebp)
  800429:	83 eb 01             	sub    $0x1,%ebx
  80042c:	53                   	push   %ebx
  80042d:	50                   	push   %eax
  80042e:	83 ec 08             	sub    $0x8,%esp
  800431:	ff 75 e4             	push   -0x1c(%ebp)
  800434:	ff 75 e0             	push   -0x20(%ebp)
  800437:	ff 75 dc             	push   -0x24(%ebp)
  80043a:	ff 75 d8             	push   -0x28(%ebp)
  80043d:	e8 1e 08 00 00       	call   800c60 <__udivdi3>
  800442:	83 c4 18             	add    $0x18,%esp
  800445:	52                   	push   %edx
  800446:	50                   	push   %eax
  800447:	89 f2                	mov    %esi,%edx
  800449:	89 f8                	mov    %edi,%eax
  80044b:	e8 9f ff ff ff       	call   8003ef <printnum>
  800450:	83 c4 20             	add    $0x20,%esp
  800453:	eb 13                	jmp    800468 <printnum+0x79>
  800455:	83 ec 08             	sub    $0x8,%esp
  800458:	56                   	push   %esi
  800459:	ff 75 18             	push   0x18(%ebp)
  80045c:	ff d7                	call   *%edi
  80045e:	83 c4 10             	add    $0x10,%esp
  800461:	83 eb 01             	sub    $0x1,%ebx
  800464:	85 db                	test   %ebx,%ebx
  800466:	7f ed                	jg     800455 <printnum+0x66>
  800468:	83 ec 08             	sub    $0x8,%esp
  80046b:	56                   	push   %esi
  80046c:	83 ec 04             	sub    $0x4,%esp
  80046f:	ff 75 e4             	push   -0x1c(%ebp)
  800472:	ff 75 e0             	push   -0x20(%ebp)
  800475:	ff 75 dc             	push   -0x24(%ebp)
  800478:	ff 75 d8             	push   -0x28(%ebp)
  80047b:	e8 10 09 00 00       	call   800d90 <__umoddi3>
  800480:	83 c4 14             	add    $0x14,%esp
  800483:	0f be 80 17 0f 80 00 	movsbl 0x800f17(%eax),%eax
  80048a:	50                   	push   %eax
  80048b:	ff d7                	call   *%edi
  80048d:	83 c4 10             	add    $0x10,%esp
  800490:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800493:	5b                   	pop    %ebx
  800494:	5e                   	pop    %esi
  800495:	5f                   	pop    %edi
  800496:	5d                   	pop    %ebp
  800497:	c3                   	ret

00800498 <getuint>:
  800498:	83 fa 01             	cmp    $0x1,%edx
  80049b:	7f 13                	jg     8004b0 <getuint+0x18>
  80049d:	85 d2                	test   %edx,%edx
  80049f:	74 1c                	je     8004bd <getuint+0x25>
  8004a1:	8b 10                	mov    (%eax),%edx
  8004a3:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004a6:	89 08                	mov    %ecx,(%eax)
  8004a8:	8b 02                	mov    (%edx),%eax
  8004aa:	ba 00 00 00 00       	mov    $0x0,%edx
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
  8004c6:	ba 00 00 00 00       	mov    $0x0,%edx
  8004cb:	c3                   	ret

008004cc <getint>:
  8004cc:	83 fa 01             	cmp    $0x1,%edx
  8004cf:	7f 0f                	jg     8004e0 <getint+0x14>
  8004d1:	85 d2                	test   %edx,%edx
  8004d3:	74 18                	je     8004ed <getint+0x21>
  8004d5:	8b 10                	mov    (%eax),%edx
  8004d7:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004da:	89 08                	mov    %ecx,(%eax)
  8004dc:	8b 02                	mov    (%edx),%eax
  8004de:	99                   	cltd
  8004df:	c3                   	ret
  8004e0:	8b 10                	mov    (%eax),%edx
  8004e2:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004e5:	89 08                	mov    %ecx,(%eax)
  8004e7:	8b 02                	mov    (%edx),%eax
  8004e9:	8b 52 04             	mov    0x4(%edx),%edx
  8004ec:	c3                   	ret
  8004ed:	8b 10                	mov    (%eax),%edx
  8004ef:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004f2:	89 08                	mov    %ecx,(%eax)
  8004f4:	8b 02                	mov    (%edx),%eax
  8004f6:	99                   	cltd
  8004f7:	c3                   	ret

008004f8 <sprintputch>:
  8004f8:	55                   	push   %ebp
  8004f9:	89 e5                	mov    %esp,%ebp
  8004fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004fe:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800502:	8b 10                	mov    (%eax),%edx
  800504:	3b 50 04             	cmp    0x4(%eax),%edx
  800507:	73 0a                	jae    800513 <sprintputch+0x1b>
  800509:	8d 4a 01             	lea    0x1(%edx),%ecx
  80050c:	89 08                	mov    %ecx,(%eax)
  80050e:	8b 45 08             	mov    0x8(%ebp),%eax
  800511:	88 02                	mov    %al,(%edx)
  800513:	5d                   	pop    %ebp
  800514:	c3                   	ret

00800515 <printfmt>:
  800515:	55                   	push   %ebp
  800516:	89 e5                	mov    %esp,%ebp
  800518:	83 ec 08             	sub    $0x8,%esp
  80051b:	8d 45 14             	lea    0x14(%ebp),%eax
  80051e:	50                   	push   %eax
  80051f:	ff 75 10             	push   0x10(%ebp)
  800522:	ff 75 0c             	push   0xc(%ebp)
  800525:	ff 75 08             	push   0x8(%ebp)
  800528:	e8 05 00 00 00       	call   800532 <vprintfmt>
  80052d:	83 c4 10             	add    $0x10,%esp
  800530:	c9                   	leave
  800531:	c3                   	ret

00800532 <vprintfmt>:
  800532:	55                   	push   %ebp
  800533:	89 e5                	mov    %esp,%ebp
  800535:	57                   	push   %edi
  800536:	56                   	push   %esi
  800537:	53                   	push   %ebx
  800538:	83 ec 2c             	sub    $0x2c,%esp
  80053b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80053e:	8b 75 0c             	mov    0xc(%ebp),%esi
  800541:	8b 7d 10             	mov    0x10(%ebp),%edi
  800544:	eb 0a                	jmp    800550 <vprintfmt+0x1e>
  800546:	83 ec 08             	sub    $0x8,%esp
  800549:	56                   	push   %esi
  80054a:	50                   	push   %eax
  80054b:	ff d3                	call   *%ebx
  80054d:	83 c4 10             	add    $0x10,%esp
  800550:	83 c7 01             	add    $0x1,%edi
  800553:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800557:	83 f8 25             	cmp    $0x25,%eax
  80055a:	74 0c                	je     800568 <vprintfmt+0x36>
  80055c:	85 c0                	test   %eax,%eax
  80055e:	75 e6                	jne    800546 <vprintfmt+0x14>
  800560:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800563:	5b                   	pop    %ebx
  800564:	5e                   	pop    %esi
  800565:	5f                   	pop    %edi
  800566:	5d                   	pop    %ebp
  800567:	c3                   	ret
  800568:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80056c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800573:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80057a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800581:	b9 00 00 00 00       	mov    $0x0,%ecx
  800586:	8d 47 01             	lea    0x1(%edi),%eax
  800589:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80058c:	0f b6 17             	movzbl (%edi),%edx
  80058f:	8d 42 dd             	lea    -0x23(%edx),%eax
  800592:	3c 55                	cmp    $0x55,%al
  800594:	0f 87 c3 02 00 00    	ja     80085d <vprintfmt+0x32b>
  80059a:	0f b6 c0             	movzbl %al,%eax
  80059d:	ff 24 85 00 10 80 00 	jmp    *0x801000(,%eax,4)
  8005a4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005a7:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8005ab:	eb d9                	jmp    800586 <vprintfmt+0x54>
  8005ad:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005b0:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8005b4:	eb d0                	jmp    800586 <vprintfmt+0x54>
  8005b6:	0f b6 d2             	movzbl %dl,%edx
  8005b9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8005c1:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8005c4:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005c7:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005cb:	0f be 17             	movsbl (%edi),%edx
  8005ce:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005d1:	83 f9 09             	cmp    $0x9,%ecx
  8005d4:	77 52                	ja     800628 <vprintfmt+0xf6>
  8005d6:	83 c7 01             	add    $0x1,%edi
  8005d9:	eb e9                	jmp    8005c4 <vprintfmt+0x92>
  8005db:	8b 45 14             	mov    0x14(%ebp),%eax
  8005de:	8d 50 04             	lea    0x4(%eax),%edx
  8005e1:	89 55 14             	mov    %edx,0x14(%ebp)
  8005e4:	8b 00                	mov    (%eax),%eax
  8005e6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005e9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005f0:	79 94                	jns    800586 <vprintfmt+0x54>
  8005f2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005f5:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005f8:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005ff:	eb 85                	jmp    800586 <vprintfmt+0x54>
  800601:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800604:	85 d2                	test   %edx,%edx
  800606:	b8 00 00 00 00       	mov    $0x0,%eax
  80060b:	0f 49 c2             	cmovns %edx,%eax
  80060e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800611:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800614:	e9 6d ff ff ff       	jmp    800586 <vprintfmt+0x54>
  800619:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80061c:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800623:	e9 5e ff ff ff       	jmp    800586 <vprintfmt+0x54>
  800628:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80062b:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80062e:	eb bc                	jmp    8005ec <vprintfmt+0xba>
  800630:	83 c1 01             	add    $0x1,%ecx
  800633:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800636:	e9 4b ff ff ff       	jmp    800586 <vprintfmt+0x54>
  80063b:	8b 45 14             	mov    0x14(%ebp),%eax
  80063e:	8d 50 04             	lea    0x4(%eax),%edx
  800641:	89 55 14             	mov    %edx,0x14(%ebp)
  800644:	83 ec 08             	sub    $0x8,%esp
  800647:	56                   	push   %esi
  800648:	ff 30                	push   (%eax)
  80064a:	ff d3                	call   *%ebx
  80064c:	83 c4 10             	add    $0x10,%esp
  80064f:	e9 a0 01 00 00       	jmp    8007f4 <vprintfmt+0x2c2>
  800654:	8b 45 14             	mov    0x14(%ebp),%eax
  800657:	8d 50 04             	lea    0x4(%eax),%edx
  80065a:	89 55 14             	mov    %edx,0x14(%ebp)
  80065d:	8b 10                	mov    (%eax),%edx
  80065f:	89 d0                	mov    %edx,%eax
  800661:	f7 d8                	neg    %eax
  800663:	0f 48 c2             	cmovs  %edx,%eax
  800666:	83 f8 08             	cmp    $0x8,%eax
  800669:	7f 20                	jg     80068b <vprintfmt+0x159>
  80066b:	8b 14 85 60 11 80 00 	mov    0x801160(,%eax,4),%edx
  800672:	85 d2                	test   %edx,%edx
  800674:	74 15                	je     80068b <vprintfmt+0x159>
  800676:	52                   	push   %edx
  800677:	68 38 0f 80 00       	push   $0x800f38
  80067c:	56                   	push   %esi
  80067d:	53                   	push   %ebx
  80067e:	e8 92 fe ff ff       	call   800515 <printfmt>
  800683:	83 c4 10             	add    $0x10,%esp
  800686:	e9 69 01 00 00       	jmp    8007f4 <vprintfmt+0x2c2>
  80068b:	50                   	push   %eax
  80068c:	68 2f 0f 80 00       	push   $0x800f2f
  800691:	56                   	push   %esi
  800692:	53                   	push   %ebx
  800693:	e8 7d fe ff ff       	call   800515 <printfmt>
  800698:	83 c4 10             	add    $0x10,%esp
  80069b:	e9 54 01 00 00       	jmp    8007f4 <vprintfmt+0x2c2>
  8006a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a3:	8d 50 04             	lea    0x4(%eax),%edx
  8006a6:	89 55 14             	mov    %edx,0x14(%ebp)
  8006a9:	8b 08                	mov    (%eax),%ecx
  8006ab:	85 c9                	test   %ecx,%ecx
  8006ad:	b8 28 0f 80 00       	mov    $0x800f28,%eax
  8006b2:	0f 45 c1             	cmovne %ecx,%eax
  8006b5:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8006b8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006bc:	7e 06                	jle    8006c4 <vprintfmt+0x192>
  8006be:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8006c2:	75 0b                	jne    8006cf <vprintfmt+0x19d>
  8006c4:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006c7:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006ca:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006cd:	eb 5c                	jmp    80072b <vprintfmt+0x1f9>
  8006cf:	83 ec 08             	sub    $0x8,%esp
  8006d2:	ff 75 d0             	push   -0x30(%ebp)
  8006d5:	ff 75 cc             	push   -0x34(%ebp)
  8006d8:	e8 20 02 00 00       	call   8008fd <strnlen>
  8006dd:	89 c2                	mov    %eax,%edx
  8006df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006e2:	29 d0                	sub    %edx,%eax
  8006e4:	83 c4 10             	add    $0x10,%esp
  8006e7:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006ee:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006f1:	89 c3                	mov    %eax,%ebx
  8006f3:	eb 0e                	jmp    800703 <vprintfmt+0x1d1>
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	56                   	push   %esi
  8006f9:	57                   	push   %edi
  8006fa:	ff 55 08             	call   *0x8(%ebp)
  8006fd:	83 eb 01             	sub    $0x1,%ebx
  800700:	83 c4 10             	add    $0x10,%esp
  800703:	85 db                	test   %ebx,%ebx
  800705:	7f ee                	jg     8006f5 <vprintfmt+0x1c3>
  800707:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80070a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80070d:	85 c0                	test   %eax,%eax
  80070f:	ba 00 00 00 00       	mov    $0x0,%edx
  800714:	0f 49 d0             	cmovns %eax,%edx
  800717:	29 d0                	sub    %edx,%eax
  800719:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80071c:	eb a6                	jmp    8006c4 <vprintfmt+0x192>
  80071e:	83 ec 08             	sub    $0x8,%esp
  800721:	56                   	push   %esi
  800722:	52                   	push   %edx
  800723:	ff 55 08             	call   *0x8(%ebp)
  800726:	83 c4 10             	add    $0x10,%esp
  800729:	89 d9                	mov    %ebx,%ecx
  80072b:	8d 59 01             	lea    0x1(%ecx),%ebx
  80072e:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800732:	0f be d0             	movsbl %al,%edx
  800735:	85 d2                	test   %edx,%edx
  800737:	74 28                	je     800761 <vprintfmt+0x22f>
  800739:	85 ff                	test   %edi,%edi
  80073b:	78 05                	js     800742 <vprintfmt+0x210>
  80073d:	83 ef 01             	sub    $0x1,%edi
  800740:	78 2e                	js     800770 <vprintfmt+0x23e>
  800742:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800746:	74 d6                	je     80071e <vprintfmt+0x1ec>
  800748:	0f be c0             	movsbl %al,%eax
  80074b:	83 e8 20             	sub    $0x20,%eax
  80074e:	83 f8 5e             	cmp    $0x5e,%eax
  800751:	76 cb                	jbe    80071e <vprintfmt+0x1ec>
  800753:	83 ec 08             	sub    $0x8,%esp
  800756:	56                   	push   %esi
  800757:	6a 3f                	push   $0x3f
  800759:	ff 55 08             	call   *0x8(%ebp)
  80075c:	83 c4 10             	add    $0x10,%esp
  80075f:	eb c8                	jmp    800729 <vprintfmt+0x1f7>
  800761:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800764:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800767:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80076a:	01 c7                	add    %eax,%edi
  80076c:	29 cf                	sub    %ecx,%edi
  80076e:	eb 13                	jmp    800783 <vprintfmt+0x251>
  800770:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800773:	eb ef                	jmp    800764 <vprintfmt+0x232>
  800775:	83 ec 08             	sub    $0x8,%esp
  800778:	56                   	push   %esi
  800779:	6a 20                	push   $0x20
  80077b:	ff d3                	call   *%ebx
  80077d:	83 ef 01             	sub    $0x1,%edi
  800780:	83 c4 10             	add    $0x10,%esp
  800783:	85 ff                	test   %edi,%edi
  800785:	7f ee                	jg     800775 <vprintfmt+0x243>
  800787:	eb 6b                	jmp    8007f4 <vprintfmt+0x2c2>
  800789:	89 ca                	mov    %ecx,%edx
  80078b:	8d 45 14             	lea    0x14(%ebp),%eax
  80078e:	e8 39 fd ff ff       	call   8004cc <getint>
  800793:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800796:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800799:	85 d2                	test   %edx,%edx
  80079b:	78 0b                	js     8007a8 <vprintfmt+0x276>
  80079d:	89 d1                	mov    %edx,%ecx
  80079f:	89 c2                	mov    %eax,%edx
  8007a1:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007a6:	eb 32                	jmp    8007da <vprintfmt+0x2a8>
  8007a8:	83 ec 08             	sub    $0x8,%esp
  8007ab:	56                   	push   %esi
  8007ac:	6a 2d                	push   $0x2d
  8007ae:	ff d3                	call   *%ebx
  8007b0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8007b3:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8007b6:	f7 da                	neg    %edx
  8007b8:	83 d1 00             	adc    $0x0,%ecx
  8007bb:	f7 d9                	neg    %ecx
  8007bd:	83 c4 10             	add    $0x10,%esp
  8007c0:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007c5:	eb 13                	jmp    8007da <vprintfmt+0x2a8>
  8007c7:	89 ca                	mov    %ecx,%edx
  8007c9:	8d 45 14             	lea    0x14(%ebp),%eax
  8007cc:	e8 c7 fc ff ff       	call   800498 <getuint>
  8007d1:	89 d1                	mov    %edx,%ecx
  8007d3:	89 c2                	mov    %eax,%edx
  8007d5:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007da:	83 ec 0c             	sub    $0xc,%esp
  8007dd:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007e1:	50                   	push   %eax
  8007e2:	ff 75 e0             	push   -0x20(%ebp)
  8007e5:	57                   	push   %edi
  8007e6:	51                   	push   %ecx
  8007e7:	52                   	push   %edx
  8007e8:	89 f2                	mov    %esi,%edx
  8007ea:	89 d8                	mov    %ebx,%eax
  8007ec:	e8 fe fb ff ff       	call   8003ef <printnum>
  8007f1:	83 c4 20             	add    $0x20,%esp
  8007f4:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007f7:	e9 54 fd ff ff       	jmp    800550 <vprintfmt+0x1e>
  8007fc:	89 ca                	mov    %ecx,%edx
  8007fe:	8d 45 14             	lea    0x14(%ebp),%eax
  800801:	e8 92 fc ff ff       	call   800498 <getuint>
  800806:	89 d1                	mov    %edx,%ecx
  800808:	89 c2                	mov    %eax,%edx
  80080a:	bf 08 00 00 00       	mov    $0x8,%edi
  80080f:	eb c9                	jmp    8007da <vprintfmt+0x2a8>
  800811:	83 ec 08             	sub    $0x8,%esp
  800814:	56                   	push   %esi
  800815:	6a 30                	push   $0x30
  800817:	ff d3                	call   *%ebx
  800819:	83 c4 08             	add    $0x8,%esp
  80081c:	56                   	push   %esi
  80081d:	6a 78                	push   $0x78
  80081f:	ff d3                	call   *%ebx
  800821:	8b 45 14             	mov    0x14(%ebp),%eax
  800824:	8d 50 04             	lea    0x4(%eax),%edx
  800827:	89 55 14             	mov    %edx,0x14(%ebp)
  80082a:	8b 10                	mov    (%eax),%edx
  80082c:	b9 00 00 00 00       	mov    $0x0,%ecx
  800831:	83 c4 10             	add    $0x10,%esp
  800834:	bf 10 00 00 00       	mov    $0x10,%edi
  800839:	eb 9f                	jmp    8007da <vprintfmt+0x2a8>
  80083b:	89 ca                	mov    %ecx,%edx
  80083d:	8d 45 14             	lea    0x14(%ebp),%eax
  800840:	e8 53 fc ff ff       	call   800498 <getuint>
  800845:	89 d1                	mov    %edx,%ecx
  800847:	89 c2                	mov    %eax,%edx
  800849:	bf 10 00 00 00       	mov    $0x10,%edi
  80084e:	eb 8a                	jmp    8007da <vprintfmt+0x2a8>
  800850:	83 ec 08             	sub    $0x8,%esp
  800853:	56                   	push   %esi
  800854:	6a 25                	push   $0x25
  800856:	ff d3                	call   *%ebx
  800858:	83 c4 10             	add    $0x10,%esp
  80085b:	eb 97                	jmp    8007f4 <vprintfmt+0x2c2>
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	56                   	push   %esi
  800861:	6a 25                	push   $0x25
  800863:	ff d3                	call   *%ebx
  800865:	83 c4 10             	add    $0x10,%esp
  800868:	89 f8                	mov    %edi,%eax
  80086a:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  80086e:	74 05                	je     800875 <vprintfmt+0x343>
  800870:	83 e8 01             	sub    $0x1,%eax
  800873:	eb f5                	jmp    80086a <vprintfmt+0x338>
  800875:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800878:	e9 77 ff ff ff       	jmp    8007f4 <vprintfmt+0x2c2>

0080087d <vsnprintf>:
  80087d:	55                   	push   %ebp
  80087e:	89 e5                	mov    %esp,%ebp
  800880:	83 ec 18             	sub    $0x18,%esp
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	8b 55 0c             	mov    0xc(%ebp),%edx
  800889:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80088c:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800890:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800893:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80089a:	85 c0                	test   %eax,%eax
  80089c:	74 26                	je     8008c4 <vsnprintf+0x47>
  80089e:	85 d2                	test   %edx,%edx
  8008a0:	7e 22                	jle    8008c4 <vsnprintf+0x47>
  8008a2:	ff 75 14             	push   0x14(%ebp)
  8008a5:	ff 75 10             	push   0x10(%ebp)
  8008a8:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8008ab:	50                   	push   %eax
  8008ac:	68 f8 04 80 00       	push   $0x8004f8
  8008b1:	e8 7c fc ff ff       	call   800532 <vprintfmt>
  8008b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008b9:	c6 00 00             	movb   $0x0,(%eax)
  8008bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008bf:	83 c4 10             	add    $0x10,%esp
  8008c2:	c9                   	leave
  8008c3:	c3                   	ret
  8008c4:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008c9:	eb f7                	jmp    8008c2 <vsnprintf+0x45>

008008cb <snprintf>:
  8008cb:	55                   	push   %ebp
  8008cc:	89 e5                	mov    %esp,%ebp
  8008ce:	83 ec 08             	sub    $0x8,%esp
  8008d1:	8d 45 14             	lea    0x14(%ebp),%eax
  8008d4:	50                   	push   %eax
  8008d5:	ff 75 10             	push   0x10(%ebp)
  8008d8:	ff 75 0c             	push   0xc(%ebp)
  8008db:	ff 75 08             	push   0x8(%ebp)
  8008de:	e8 9a ff ff ff       	call   80087d <vsnprintf>
  8008e3:	c9                   	leave
  8008e4:	c3                   	ret

008008e5 <strlen>:
  8008e5:	55                   	push   %ebp
  8008e6:	89 e5                	mov    %esp,%ebp
  8008e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8008eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8008f0:	eb 03                	jmp    8008f5 <strlen+0x10>
  8008f2:	83 c0 01             	add    $0x1,%eax
  8008f5:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008f9:	75 f7                	jne    8008f2 <strlen+0xd>
  8008fb:	5d                   	pop    %ebp
  8008fc:	c3                   	ret

008008fd <strnlen>:
  8008fd:	55                   	push   %ebp
  8008fe:	89 e5                	mov    %esp,%ebp
  800900:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800903:	8b 55 0c             	mov    0xc(%ebp),%edx
  800906:	b8 00 00 00 00       	mov    $0x0,%eax
  80090b:	eb 03                	jmp    800910 <strnlen+0x13>
  80090d:	83 c0 01             	add    $0x1,%eax
  800910:	39 d0                	cmp    %edx,%eax
  800912:	74 08                	je     80091c <strnlen+0x1f>
  800914:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800918:	75 f3                	jne    80090d <strnlen+0x10>
  80091a:	89 c2                	mov    %eax,%edx
  80091c:	89 d0                	mov    %edx,%eax
  80091e:	5d                   	pop    %ebp
  80091f:	c3                   	ret

00800920 <strcpy>:
  800920:	55                   	push   %ebp
  800921:	89 e5                	mov    %esp,%ebp
  800923:	53                   	push   %ebx
  800924:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800927:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80092a:	b8 00 00 00 00       	mov    $0x0,%eax
  80092f:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800933:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800936:	83 c0 01             	add    $0x1,%eax
  800939:	84 d2                	test   %dl,%dl
  80093b:	75 f2                	jne    80092f <strcpy+0xf>
  80093d:	89 c8                	mov    %ecx,%eax
  80093f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800942:	c9                   	leave
  800943:	c3                   	ret

00800944 <strcat>:
  800944:	55                   	push   %ebp
  800945:	89 e5                	mov    %esp,%ebp
  800947:	53                   	push   %ebx
  800948:	83 ec 10             	sub    $0x10,%esp
  80094b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80094e:	53                   	push   %ebx
  80094f:	e8 91 ff ff ff       	call   8008e5 <strlen>
  800954:	83 c4 08             	add    $0x8,%esp
  800957:	ff 75 0c             	push   0xc(%ebp)
  80095a:	01 d8                	add    %ebx,%eax
  80095c:	50                   	push   %eax
  80095d:	e8 be ff ff ff       	call   800920 <strcpy>
  800962:	89 d8                	mov    %ebx,%eax
  800964:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800967:	c9                   	leave
  800968:	c3                   	ret

00800969 <strncpy>:
  800969:	55                   	push   %ebp
  80096a:	89 e5                	mov    %esp,%ebp
  80096c:	56                   	push   %esi
  80096d:	53                   	push   %ebx
  80096e:	8b 75 08             	mov    0x8(%ebp),%esi
  800971:	8b 55 0c             	mov    0xc(%ebp),%edx
  800974:	89 f3                	mov    %esi,%ebx
  800976:	03 5d 10             	add    0x10(%ebp),%ebx
  800979:	89 f0                	mov    %esi,%eax
  80097b:	eb 0f                	jmp    80098c <strncpy+0x23>
  80097d:	83 c0 01             	add    $0x1,%eax
  800980:	0f b6 0a             	movzbl (%edx),%ecx
  800983:	88 48 ff             	mov    %cl,-0x1(%eax)
  800986:	80 f9 01             	cmp    $0x1,%cl
  800989:	83 da ff             	sbb    $0xffffffff,%edx
  80098c:	39 d8                	cmp    %ebx,%eax
  80098e:	75 ed                	jne    80097d <strncpy+0x14>
  800990:	89 f0                	mov    %esi,%eax
  800992:	5b                   	pop    %ebx
  800993:	5e                   	pop    %esi
  800994:	5d                   	pop    %ebp
  800995:	c3                   	ret

00800996 <strlcpy>:
  800996:	55                   	push   %ebp
  800997:	89 e5                	mov    %esp,%ebp
  800999:	56                   	push   %esi
  80099a:	53                   	push   %ebx
  80099b:	8b 75 08             	mov    0x8(%ebp),%esi
  80099e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009a1:	8b 55 10             	mov    0x10(%ebp),%edx
  8009a4:	89 f0                	mov    %esi,%eax
  8009a6:	85 d2                	test   %edx,%edx
  8009a8:	74 21                	je     8009cb <strlcpy+0x35>
  8009aa:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8009ae:	89 f2                	mov    %esi,%edx
  8009b0:	eb 09                	jmp    8009bb <strlcpy+0x25>
  8009b2:	83 c1 01             	add    $0x1,%ecx
  8009b5:	83 c2 01             	add    $0x1,%edx
  8009b8:	88 5a ff             	mov    %bl,-0x1(%edx)
  8009bb:	39 c2                	cmp    %eax,%edx
  8009bd:	74 09                	je     8009c8 <strlcpy+0x32>
  8009bf:	0f b6 19             	movzbl (%ecx),%ebx
  8009c2:	84 db                	test   %bl,%bl
  8009c4:	75 ec                	jne    8009b2 <strlcpy+0x1c>
  8009c6:	89 d0                	mov    %edx,%eax
  8009c8:	c6 00 00             	movb   $0x0,(%eax)
  8009cb:	29 f0                	sub    %esi,%eax
  8009cd:	5b                   	pop    %ebx
  8009ce:	5e                   	pop    %esi
  8009cf:	5d                   	pop    %ebp
  8009d0:	c3                   	ret

008009d1 <strcmp>:
  8009d1:	55                   	push   %ebp
  8009d2:	89 e5                	mov    %esp,%ebp
  8009d4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009da:	eb 06                	jmp    8009e2 <strcmp+0x11>
  8009dc:	83 c1 01             	add    $0x1,%ecx
  8009df:	83 c2 01             	add    $0x1,%edx
  8009e2:	0f b6 01             	movzbl (%ecx),%eax
  8009e5:	84 c0                	test   %al,%al
  8009e7:	74 04                	je     8009ed <strcmp+0x1c>
  8009e9:	3a 02                	cmp    (%edx),%al
  8009eb:	74 ef                	je     8009dc <strcmp+0xb>
  8009ed:	0f b6 c0             	movzbl %al,%eax
  8009f0:	0f b6 12             	movzbl (%edx),%edx
  8009f3:	29 d0                	sub    %edx,%eax
  8009f5:	5d                   	pop    %ebp
  8009f6:	c3                   	ret

008009f7 <strncmp>:
  8009f7:	55                   	push   %ebp
  8009f8:	89 e5                	mov    %esp,%ebp
  8009fa:	53                   	push   %ebx
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a01:	8b 55 10             	mov    0x10(%ebp),%edx
  800a04:	eb 09                	jmp    800a0f <strncmp+0x18>
  800a06:	83 ea 01             	sub    $0x1,%edx
  800a09:	83 c0 01             	add    $0x1,%eax
  800a0c:	83 c1 01             	add    $0x1,%ecx
  800a0f:	85 d2                	test   %edx,%edx
  800a11:	74 18                	je     800a2b <strncmp+0x34>
  800a13:	0f b6 18             	movzbl (%eax),%ebx
  800a16:	84 db                	test   %bl,%bl
  800a18:	74 04                	je     800a1e <strncmp+0x27>
  800a1a:	3a 19                	cmp    (%ecx),%bl
  800a1c:	74 e8                	je     800a06 <strncmp+0xf>
  800a1e:	0f b6 00             	movzbl (%eax),%eax
  800a21:	0f b6 11             	movzbl (%ecx),%edx
  800a24:	29 d0                	sub    %edx,%eax
  800a26:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a29:	c9                   	leave
  800a2a:	c3                   	ret
  800a2b:	b8 00 00 00 00       	mov    $0x0,%eax
  800a30:	eb f4                	jmp    800a26 <strncmp+0x2f>

00800a32 <strchr>:
  800a32:	55                   	push   %ebp
  800a33:	89 e5                	mov    %esp,%ebp
  800a35:	8b 45 08             	mov    0x8(%ebp),%eax
  800a38:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a3c:	eb 03                	jmp    800a41 <strchr+0xf>
  800a3e:	83 c0 01             	add    $0x1,%eax
  800a41:	0f b6 10             	movzbl (%eax),%edx
  800a44:	84 d2                	test   %dl,%dl
  800a46:	74 06                	je     800a4e <strchr+0x1c>
  800a48:	38 ca                	cmp    %cl,%dl
  800a4a:	75 f2                	jne    800a3e <strchr+0xc>
  800a4c:	eb 05                	jmp    800a53 <strchr+0x21>
  800a4e:	b8 00 00 00 00       	mov    $0x0,%eax
  800a53:	5d                   	pop    %ebp
  800a54:	c3                   	ret

00800a55 <strfind>:
  800a55:	55                   	push   %ebp
  800a56:	89 e5                	mov    %esp,%ebp
  800a58:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5b:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a5f:	0f b6 10             	movzbl (%eax),%edx
  800a62:	38 ca                	cmp    %cl,%dl
  800a64:	74 09                	je     800a6f <strfind+0x1a>
  800a66:	84 d2                	test   %dl,%dl
  800a68:	74 05                	je     800a6f <strfind+0x1a>
  800a6a:	83 c0 01             	add    $0x1,%eax
  800a6d:	eb f0                	jmp    800a5f <strfind+0xa>
  800a6f:	5d                   	pop    %ebp
  800a70:	c3                   	ret

00800a71 <memset>:
  800a71:	55                   	push   %ebp
  800a72:	89 e5                	mov    %esp,%ebp
  800a74:	57                   	push   %edi
  800a75:	8b 55 08             	mov    0x8(%ebp),%edx
  800a78:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a7b:	85 c9                	test   %ecx,%ecx
  800a7d:	74 24                	je     800aa3 <memset+0x32>
  800a7f:	89 d0                	mov    %edx,%eax
  800a81:	09 c8                	or     %ecx,%eax
  800a83:	a8 03                	test   $0x3,%al
  800a85:	75 14                	jne    800a9b <memset+0x2a>
  800a87:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a8b:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a91:	c1 e9 02             	shr    $0x2,%ecx
  800a94:	89 d7                	mov    %edx,%edi
  800a96:	fc                   	cld
  800a97:	f3 ab                	rep stos %eax,%es:(%edi)
  800a99:	eb 08                	jmp    800aa3 <memset+0x32>
  800a9b:	89 d7                	mov    %edx,%edi
  800a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa0:	fc                   	cld
  800aa1:	f3 aa                	rep stos %al,%es:(%edi)
  800aa3:	89 d0                	mov    %edx,%eax
  800aa5:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800aa8:	c9                   	leave
  800aa9:	c3                   	ret

00800aaa <memmove>:
  800aaa:	55                   	push   %ebp
  800aab:	89 e5                	mov    %esp,%ebp
  800aad:	57                   	push   %edi
  800aae:	56                   	push   %esi
  800aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab2:	8b 75 0c             	mov    0xc(%ebp),%esi
  800ab5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800ab8:	39 c6                	cmp    %eax,%esi
  800aba:	73 32                	jae    800aee <memmove+0x44>
  800abc:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800abf:	39 d0                	cmp    %edx,%eax
  800ac1:	73 2b                	jae    800aee <memmove+0x44>
  800ac3:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800ac6:	89 fe                	mov    %edi,%esi
  800ac8:	09 ce                	or     %ecx,%esi
  800aca:	09 d6                	or     %edx,%esi
  800acc:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800ad2:	75 0e                	jne    800ae2 <memmove+0x38>
  800ad4:	83 ef 04             	sub    $0x4,%edi
  800ad7:	8d 72 fc             	lea    -0x4(%edx),%esi
  800ada:	c1 e9 02             	shr    $0x2,%ecx
  800add:	fd                   	std
  800ade:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ae0:	eb 09                	jmp    800aeb <memmove+0x41>
  800ae2:	83 ef 01             	sub    $0x1,%edi
  800ae5:	8d 72 ff             	lea    -0x1(%edx),%esi
  800ae8:	fd                   	std
  800ae9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aeb:	fc                   	cld
  800aec:	eb 1a                	jmp    800b08 <memmove+0x5e>
  800aee:	89 c2                	mov    %eax,%edx
  800af0:	09 ca                	or     %ecx,%edx
  800af2:	09 f2                	or     %esi,%edx
  800af4:	f6 c2 03             	test   $0x3,%dl
  800af7:	75 0a                	jne    800b03 <memmove+0x59>
  800af9:	c1 e9 02             	shr    $0x2,%ecx
  800afc:	89 c7                	mov    %eax,%edi
  800afe:	fc                   	cld
  800aff:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800b01:	eb 05                	jmp    800b08 <memmove+0x5e>
  800b03:	89 c7                	mov    %eax,%edi
  800b05:	fc                   	cld
  800b06:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b08:	5e                   	pop    %esi
  800b09:	5f                   	pop    %edi
  800b0a:	5d                   	pop    %ebp
  800b0b:	c3                   	ret

00800b0c <memcpy>:
  800b0c:	55                   	push   %ebp
  800b0d:	89 e5                	mov    %esp,%ebp
  800b0f:	83 ec 0c             	sub    $0xc,%esp
  800b12:	ff 75 10             	push   0x10(%ebp)
  800b15:	ff 75 0c             	push   0xc(%ebp)
  800b18:	ff 75 08             	push   0x8(%ebp)
  800b1b:	e8 8a ff ff ff       	call   800aaa <memmove>
  800b20:	c9                   	leave
  800b21:	c3                   	ret

00800b22 <memcmp>:
  800b22:	55                   	push   %ebp
  800b23:	89 e5                	mov    %esp,%ebp
  800b25:	56                   	push   %esi
  800b26:	53                   	push   %ebx
  800b27:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b2d:	89 c6                	mov    %eax,%esi
  800b2f:	03 75 10             	add    0x10(%ebp),%esi
  800b32:	eb 06                	jmp    800b3a <memcmp+0x18>
  800b34:	83 c0 01             	add    $0x1,%eax
  800b37:	83 c2 01             	add    $0x1,%edx
  800b3a:	39 f0                	cmp    %esi,%eax
  800b3c:	74 14                	je     800b52 <memcmp+0x30>
  800b3e:	0f b6 08             	movzbl (%eax),%ecx
  800b41:	0f b6 1a             	movzbl (%edx),%ebx
  800b44:	38 d9                	cmp    %bl,%cl
  800b46:	74 ec                	je     800b34 <memcmp+0x12>
  800b48:	0f b6 c1             	movzbl %cl,%eax
  800b4b:	0f b6 db             	movzbl %bl,%ebx
  800b4e:	29 d8                	sub    %ebx,%eax
  800b50:	eb 05                	jmp    800b57 <memcmp+0x35>
  800b52:	b8 00 00 00 00       	mov    $0x0,%eax
  800b57:	5b                   	pop    %ebx
  800b58:	5e                   	pop    %esi
  800b59:	5d                   	pop    %ebp
  800b5a:	c3                   	ret

00800b5b <memfind>:
  800b5b:	55                   	push   %ebp
  800b5c:	89 e5                	mov    %esp,%ebp
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b64:	89 c2                	mov    %eax,%edx
  800b66:	03 55 10             	add    0x10(%ebp),%edx
  800b69:	eb 03                	jmp    800b6e <memfind+0x13>
  800b6b:	83 c0 01             	add    $0x1,%eax
  800b6e:	39 d0                	cmp    %edx,%eax
  800b70:	73 04                	jae    800b76 <memfind+0x1b>
  800b72:	38 08                	cmp    %cl,(%eax)
  800b74:	75 f5                	jne    800b6b <memfind+0x10>
  800b76:	5d                   	pop    %ebp
  800b77:	c3                   	ret

00800b78 <strtol>:
  800b78:	55                   	push   %ebp
  800b79:	89 e5                	mov    %esp,%ebp
  800b7b:	57                   	push   %edi
  800b7c:	56                   	push   %esi
  800b7d:	53                   	push   %ebx
  800b7e:	8b 55 08             	mov    0x8(%ebp),%edx
  800b81:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b84:	eb 03                	jmp    800b89 <strtol+0x11>
  800b86:	83 c2 01             	add    $0x1,%edx
  800b89:	0f b6 02             	movzbl (%edx),%eax
  800b8c:	3c 20                	cmp    $0x20,%al
  800b8e:	74 f6                	je     800b86 <strtol+0xe>
  800b90:	3c 09                	cmp    $0x9,%al
  800b92:	74 f2                	je     800b86 <strtol+0xe>
  800b94:	3c 2b                	cmp    $0x2b,%al
  800b96:	74 2a                	je     800bc2 <strtol+0x4a>
  800b98:	bf 00 00 00 00       	mov    $0x0,%edi
  800b9d:	3c 2d                	cmp    $0x2d,%al
  800b9f:	74 2b                	je     800bcc <strtol+0x54>
  800ba1:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800ba7:	75 0f                	jne    800bb8 <strtol+0x40>
  800ba9:	80 3a 30             	cmpb   $0x30,(%edx)
  800bac:	74 28                	je     800bd6 <strtol+0x5e>
  800bae:	85 db                	test   %ebx,%ebx
  800bb0:	b8 0a 00 00 00       	mov    $0xa,%eax
  800bb5:	0f 44 d8             	cmove  %eax,%ebx
  800bb8:	b9 00 00 00 00       	mov    $0x0,%ecx
  800bbd:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800bc0:	eb 46                	jmp    800c08 <strtol+0x90>
  800bc2:	83 c2 01             	add    $0x1,%edx
  800bc5:	bf 00 00 00 00       	mov    $0x0,%edi
  800bca:	eb d5                	jmp    800ba1 <strtol+0x29>
  800bcc:	83 c2 01             	add    $0x1,%edx
  800bcf:	bf 01 00 00 00       	mov    $0x1,%edi
  800bd4:	eb cb                	jmp    800ba1 <strtol+0x29>
  800bd6:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bda:	74 0e                	je     800bea <strtol+0x72>
  800bdc:	85 db                	test   %ebx,%ebx
  800bde:	75 d8                	jne    800bb8 <strtol+0x40>
  800be0:	83 c2 01             	add    $0x1,%edx
  800be3:	bb 08 00 00 00       	mov    $0x8,%ebx
  800be8:	eb ce                	jmp    800bb8 <strtol+0x40>
  800bea:	83 c2 02             	add    $0x2,%edx
  800bed:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bf2:	eb c4                	jmp    800bb8 <strtol+0x40>
  800bf4:	0f be c0             	movsbl %al,%eax
  800bf7:	83 e8 30             	sub    $0x30,%eax
  800bfa:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bfd:	7d 3a                	jge    800c39 <strtol+0xc1>
  800bff:	83 c2 01             	add    $0x1,%edx
  800c02:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800c06:	01 c1                	add    %eax,%ecx
  800c08:	0f b6 02             	movzbl (%edx),%eax
  800c0b:	8d 70 d0             	lea    -0x30(%eax),%esi
  800c0e:	89 f3                	mov    %esi,%ebx
  800c10:	80 fb 09             	cmp    $0x9,%bl
  800c13:	76 df                	jbe    800bf4 <strtol+0x7c>
  800c15:	8d 70 9f             	lea    -0x61(%eax),%esi
  800c18:	89 f3                	mov    %esi,%ebx
  800c1a:	80 fb 19             	cmp    $0x19,%bl
  800c1d:	77 08                	ja     800c27 <strtol+0xaf>
  800c1f:	0f be c0             	movsbl %al,%eax
  800c22:	83 e8 57             	sub    $0x57,%eax
  800c25:	eb d3                	jmp    800bfa <strtol+0x82>
  800c27:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c2a:	89 f3                	mov    %esi,%ebx
  800c2c:	80 fb 19             	cmp    $0x19,%bl
  800c2f:	77 08                	ja     800c39 <strtol+0xc1>
  800c31:	0f be c0             	movsbl %al,%eax
  800c34:	83 e8 37             	sub    $0x37,%eax
  800c37:	eb c1                	jmp    800bfa <strtol+0x82>
  800c39:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c3d:	74 05                	je     800c44 <strtol+0xcc>
  800c3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c42:	89 10                	mov    %edx,(%eax)
  800c44:	89 c8                	mov    %ecx,%eax
  800c46:	f7 d8                	neg    %eax
  800c48:	85 ff                	test   %edi,%edi
  800c4a:	0f 45 c8             	cmovne %eax,%ecx
  800c4d:	89 c8                	mov    %ecx,%eax
  800c4f:	5b                   	pop    %ebx
  800c50:	5e                   	pop    %esi
  800c51:	5f                   	pop    %edi
  800c52:	5d                   	pop    %ebp
  800c53:	c3                   	ret
  800c54:	66 90                	xchg   %ax,%ax
  800c56:	66 90                	xchg   %ax,%ax
  800c58:	66 90                	xchg   %ax,%ax
  800c5a:	66 90                	xchg   %ax,%ax
  800c5c:	66 90                	xchg   %ax,%ax
  800c5e:	66 90                	xchg   %ax,%ax

00800c60 <__udivdi3>:
  800c60:	f3 0f 1e fb          	endbr32
  800c64:	55                   	push   %ebp
  800c65:	89 e5                	mov    %esp,%ebp
  800c67:	57                   	push   %edi
  800c68:	56                   	push   %esi
  800c69:	53                   	push   %ebx
  800c6a:	83 ec 1c             	sub    $0x1c,%esp
  800c6d:	8b 7d 08             	mov    0x8(%ebp),%edi
  800c70:	8b 45 14             	mov    0x14(%ebp),%eax
  800c73:	8b 75 0c             	mov    0xc(%ebp),%esi
  800c76:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800c79:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800c7c:	85 c0                	test   %eax,%eax
  800c7e:	75 20                	jne    800ca0 <__udivdi3+0x40>
  800c80:	39 de                	cmp    %ebx,%esi
  800c82:	73 54                	jae    800cd8 <__udivdi3+0x78>
  800c84:	89 f8                	mov    %edi,%eax
  800c86:	31 ff                	xor    %edi,%edi
  800c88:	89 f2                	mov    %esi,%edx
  800c8a:	f7 f3                	div    %ebx
  800c8c:	89 fa                	mov    %edi,%edx
  800c8e:	83 c4 1c             	add    $0x1c,%esp
  800c91:	5b                   	pop    %ebx
  800c92:	5e                   	pop    %esi
  800c93:	5f                   	pop    %edi
  800c94:	5d                   	pop    %ebp
  800c95:	c3                   	ret
  800c96:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800c9d:	00 
  800c9e:	66 90                	xchg   %ax,%ax
  800ca0:	39 c6                	cmp    %eax,%esi
  800ca2:	73 14                	jae    800cb8 <__udivdi3+0x58>
  800ca4:	31 ff                	xor    %edi,%edi
  800ca6:	31 c0                	xor    %eax,%eax
  800ca8:	89 fa                	mov    %edi,%edx
  800caa:	83 c4 1c             	add    $0x1c,%esp
  800cad:	5b                   	pop    %ebx
  800cae:	5e                   	pop    %esi
  800caf:	5f                   	pop    %edi
  800cb0:	5d                   	pop    %ebp
  800cb1:	c3                   	ret
  800cb2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cb8:	0f bd f8             	bsr    %eax,%edi
  800cbb:	83 f7 1f             	xor    $0x1f,%edi
  800cbe:	75 48                	jne    800d08 <__udivdi3+0xa8>
  800cc0:	39 f0                	cmp    %esi,%eax
  800cc2:	72 07                	jb     800ccb <__udivdi3+0x6b>
  800cc4:	31 c0                	xor    %eax,%eax
  800cc6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800cc9:	72 dd                	jb     800ca8 <__udivdi3+0x48>
  800ccb:	b8 01 00 00 00       	mov    $0x1,%eax
  800cd0:	eb d6                	jmp    800ca8 <__udivdi3+0x48>
  800cd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800cd8:	89 d9                	mov    %ebx,%ecx
  800cda:	85 db                	test   %ebx,%ebx
  800cdc:	75 0b                	jne    800ce9 <__udivdi3+0x89>
  800cde:	b8 01 00 00 00       	mov    $0x1,%eax
  800ce3:	31 d2                	xor    %edx,%edx
  800ce5:	f7 f3                	div    %ebx
  800ce7:	89 c1                	mov    %eax,%ecx
  800ce9:	31 d2                	xor    %edx,%edx
  800ceb:	89 f0                	mov    %esi,%eax
  800ced:	f7 f1                	div    %ecx
  800cef:	89 c6                	mov    %eax,%esi
  800cf1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800cf4:	89 f7                	mov    %esi,%edi
  800cf6:	f7 f1                	div    %ecx
  800cf8:	89 fa                	mov    %edi,%edx
  800cfa:	83 c4 1c             	add    $0x1c,%esp
  800cfd:	5b                   	pop    %ebx
  800cfe:	5e                   	pop    %esi
  800cff:	5f                   	pop    %edi
  800d00:	5d                   	pop    %ebp
  800d01:	c3                   	ret
  800d02:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d08:	89 f9                	mov    %edi,%ecx
  800d0a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d0f:	29 fa                	sub    %edi,%edx
  800d11:	d3 e0                	shl    %cl,%eax
  800d13:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d16:	89 d1                	mov    %edx,%ecx
  800d18:	89 d8                	mov    %ebx,%eax
  800d1a:	d3 e8                	shr    %cl,%eax
  800d1c:	89 c1                	mov    %eax,%ecx
  800d1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d21:	09 c1                	or     %eax,%ecx
  800d23:	89 f0                	mov    %esi,%eax
  800d25:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d28:	89 f9                	mov    %edi,%ecx
  800d2a:	d3 e3                	shl    %cl,%ebx
  800d2c:	89 d1                	mov    %edx,%ecx
  800d2e:	d3 e8                	shr    %cl,%eax
  800d30:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d33:	89 f9                	mov    %edi,%ecx
  800d35:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d38:	d3 e6                	shl    %cl,%esi
  800d3a:	89 d1                	mov    %edx,%ecx
  800d3c:	d3 eb                	shr    %cl,%ebx
  800d3e:	09 f3                	or     %esi,%ebx
  800d40:	89 c6                	mov    %eax,%esi
  800d42:	89 f2                	mov    %esi,%edx
  800d44:	89 d8                	mov    %ebx,%eax
  800d46:	f7 75 e0             	divl   -0x20(%ebp)
  800d49:	89 d6                	mov    %edx,%esi
  800d4b:	89 c3                	mov    %eax,%ebx
  800d4d:	f7 65 dc             	mull   -0x24(%ebp)
  800d50:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800d53:	39 d6                	cmp    %edx,%esi
  800d55:	72 21                	jb     800d78 <__udivdi3+0x118>
  800d57:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d5a:	89 f9                	mov    %edi,%ecx
  800d5c:	d3 e2                	shl    %cl,%edx
  800d5e:	39 c2                	cmp    %eax,%edx
  800d60:	73 07                	jae    800d69 <__udivdi3+0x109>
  800d62:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d65:	39 d6                	cmp    %edx,%esi
  800d67:	74 0f                	je     800d78 <__udivdi3+0x118>
  800d69:	89 d8                	mov    %ebx,%eax
  800d6b:	31 ff                	xor    %edi,%edi
  800d6d:	e9 36 ff ff ff       	jmp    800ca8 <__udivdi3+0x48>
  800d72:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800d7b:	31 ff                	xor    %edi,%edi
  800d7d:	e9 26 ff ff ff       	jmp    800ca8 <__udivdi3+0x48>
  800d82:	66 90                	xchg   %ax,%ax
  800d84:	66 90                	xchg   %ax,%ax
  800d86:	66 90                	xchg   %ax,%ax
  800d88:	66 90                	xchg   %ax,%ax
  800d8a:	66 90                	xchg   %ax,%ax
  800d8c:	66 90                	xchg   %ax,%ax
  800d8e:	66 90                	xchg   %ax,%ax

00800d90 <__umoddi3>:
  800d90:	f3 0f 1e fb          	endbr32
  800d94:	55                   	push   %ebp
  800d95:	89 e5                	mov    %esp,%ebp
  800d97:	57                   	push   %edi
  800d98:	56                   	push   %esi
  800d99:	53                   	push   %ebx
  800d9a:	83 ec 2c             	sub    $0x2c,%esp
  800d9d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800da0:	8b 45 14             	mov    0x14(%ebp),%eax
  800da3:	8b 75 08             	mov    0x8(%ebp),%esi
  800da6:	8b 7d 10             	mov    0x10(%ebp),%edi
  800da9:	89 da                	mov    %ebx,%edx
  800dab:	85 c0                	test   %eax,%eax
  800dad:	75 19                	jne    800dc8 <__umoddi3+0x38>
  800daf:	39 fb                	cmp    %edi,%ebx
  800db1:	73 5d                	jae    800e10 <__umoddi3+0x80>
  800db3:	89 f0                	mov    %esi,%eax
  800db5:	f7 f7                	div    %edi
  800db7:	89 d0                	mov    %edx,%eax
  800db9:	31 d2                	xor    %edx,%edx
  800dbb:	83 c4 2c             	add    $0x2c,%esp
  800dbe:	5b                   	pop    %ebx
  800dbf:	5e                   	pop    %esi
  800dc0:	5f                   	pop    %edi
  800dc1:	5d                   	pop    %ebp
  800dc2:	c3                   	ret
  800dc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800dc8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800dcb:	39 c3                	cmp    %eax,%ebx
  800dcd:	73 11                	jae    800de0 <__umoddi3+0x50>
  800dcf:	89 f0                	mov    %esi,%eax
  800dd1:	83 c4 2c             	add    $0x2c,%esp
  800dd4:	5b                   	pop    %ebx
  800dd5:	5e                   	pop    %esi
  800dd6:	5f                   	pop    %edi
  800dd7:	5d                   	pop    %ebp
  800dd8:	c3                   	ret
  800dd9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800de0:	0f bd c8             	bsr    %eax,%ecx
  800de3:	83 f1 1f             	xor    $0x1f,%ecx
  800de6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800de9:	75 45                	jne    800e30 <__umoddi3+0xa0>
  800deb:	39 d8                	cmp    %ebx,%eax
  800ded:	0f 82 d5 00 00 00    	jb     800ec8 <__umoddi3+0x138>
  800df3:	39 fe                	cmp    %edi,%esi
  800df5:	0f 83 cd 00 00 00    	jae    800ec8 <__umoddi3+0x138>
  800dfb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800dfe:	83 c4 2c             	add    $0x2c,%esp
  800e01:	5b                   	pop    %ebx
  800e02:	5e                   	pop    %esi
  800e03:	5f                   	pop    %edi
  800e04:	5d                   	pop    %ebp
  800e05:	c3                   	ret
  800e06:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e0d:	00 
  800e0e:	66 90                	xchg   %ax,%ax
  800e10:	89 f9                	mov    %edi,%ecx
  800e12:	85 ff                	test   %edi,%edi
  800e14:	75 0b                	jne    800e21 <__umoddi3+0x91>
  800e16:	b8 01 00 00 00       	mov    $0x1,%eax
  800e1b:	31 d2                	xor    %edx,%edx
  800e1d:	f7 f7                	div    %edi
  800e1f:	89 c1                	mov    %eax,%ecx
  800e21:	89 d8                	mov    %ebx,%eax
  800e23:	31 d2                	xor    %edx,%edx
  800e25:	f7 f1                	div    %ecx
  800e27:	89 f0                	mov    %esi,%eax
  800e29:	f7 f1                	div    %ecx
  800e2b:	eb 8a                	jmp    800db7 <__umoddi3+0x27>
  800e2d:	8d 76 00             	lea    0x0(%esi),%esi
  800e30:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e33:	ba 20 00 00 00       	mov    $0x20,%edx
  800e38:	29 ca                	sub    %ecx,%edx
  800e3a:	d3 e0                	shl    %cl,%eax
  800e3c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e3f:	89 d1                	mov    %edx,%ecx
  800e41:	89 f8                	mov    %edi,%eax
  800e43:	d3 e8                	shr    %cl,%eax
  800e45:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800e48:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e4c:	89 c2                	mov    %eax,%edx
  800e4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e51:	d3 e7                	shl    %cl,%edi
  800e53:	09 c2                	or     %eax,%edx
  800e55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e58:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800e5b:	89 f7                	mov    %esi,%edi
  800e5d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800e60:	89 da                	mov    %ebx,%edx
  800e62:	89 c1                	mov    %eax,%ecx
  800e64:	d3 ea                	shr    %cl,%edx
  800e66:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e6a:	d3 e3                	shl    %cl,%ebx
  800e6c:	89 c1                	mov    %eax,%ecx
  800e6e:	d3 ef                	shr    %cl,%edi
  800e70:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800e74:	89 f8                	mov    %edi,%eax
  800e76:	d3 e6                	shl    %cl,%esi
  800e78:	09 d8                	or     %ebx,%eax
  800e7a:	f7 75 dc             	divl   -0x24(%ebp)
  800e7d:	89 d3                	mov    %edx,%ebx
  800e7f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800e82:	89 f7                	mov    %esi,%edi
  800e84:	f7 65 d8             	mull   -0x28(%ebp)
  800e87:	89 c6                	mov    %eax,%esi
  800e89:	89 d1                	mov    %edx,%ecx
  800e8b:	39 d3                	cmp    %edx,%ebx
  800e8d:	72 06                	jb     800e95 <__umoddi3+0x105>
  800e8f:	75 0e                	jne    800e9f <__umoddi3+0x10f>
  800e91:	39 c7                	cmp    %eax,%edi
  800e93:	73 0a                	jae    800e9f <__umoddi3+0x10f>
  800e95:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800e98:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800e9b:	89 d1                	mov    %edx,%ecx
  800e9d:	89 c6                	mov    %eax,%esi
  800e9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800ea2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800ea5:	29 f0                	sub    %esi,%eax
  800ea7:	19 cb                	sbb    %ecx,%ebx
  800ea9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800ead:	89 da                	mov    %ebx,%edx
  800eaf:	d3 e2                	shl    %cl,%edx
  800eb1:	89 f9                	mov    %edi,%ecx
  800eb3:	d3 e8                	shr    %cl,%eax
  800eb5:	d3 eb                	shr    %cl,%ebx
  800eb7:	09 d0                	or     %edx,%eax
  800eb9:	89 da                	mov    %ebx,%edx
  800ebb:	83 c4 2c             	add    $0x2c,%esp
  800ebe:	5b                   	pop    %ebx
  800ebf:	5e                   	pop    %esi
  800ec0:	5f                   	pop    %edi
  800ec1:	5d                   	pop    %ebp
  800ec2:	c3                   	ret
  800ec3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800ec8:	89 da                	mov    %ebx,%edx
  800eca:	29 fe                	sub    %edi,%esi
  800ecc:	19 c2                	sbb    %eax,%edx
  800ece:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800ed1:	e9 25 ff ff ff       	jmp    800dfb <__umoddi3+0x6b>
