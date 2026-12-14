
obj/user/faultnostack:     formato del fichero elf32-i386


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
  800039:	68 ef 02 80 00       	push   $0x8002ef
  80003e:	6a 00                	push   $0x0
  800040:	e8 fb 01 00 00       	call   800240 <sys_env_set_pgfault_upcall>
  800045:	c7 05 00 00 00 00 00 	movl   $0x0,0x0
  80004c:	00 00 00 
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
  80005f:	e8 01 01 00 00       	call   800165 <sys_getenvid>
  800064:	85 c0                	test   %eax,%eax
  800066:	78 12                	js     80007a <libmain+0x26>
  800068:	25 ff 03 00 00       	and    $0x3ff,%eax
  80006d:	c1 e0 07             	shl    $0x7,%eax
  800070:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800075:	a3 04 20 80 00       	mov    %eax,0x802004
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
  8000a6:	e8 98 00 00 00       	call   800143 <sys_env_destroy>
  8000ab:	83 c4 10             	add    $0x10,%esp
  8000ae:	c9                   	leave
  8000af:	c3                   	ret

008000b0 <syscall>:
  8000b0:	55                   	push   %ebp
  8000b1:	89 e5                	mov    %esp,%ebp
  8000b3:	57                   	push   %edi
  8000b4:	56                   	push   %esi
  8000b5:	53                   	push   %ebx
  8000b6:	83 ec 1c             	sub    $0x1c,%esp
  8000b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000bc:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000bf:	89 ca                	mov    %ecx,%edx
  8000c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000c4:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000c7:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000ca:	8b 75 14             	mov    0x14(%ebp),%esi
  8000cd:	cd 30                	int    $0x30
  8000cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000d3:	74 04                	je     8000d9 <syscall+0x29>
  8000d5:	85 c0                	test   %eax,%eax
  8000d7:	7f 08                	jg     8000e1 <syscall+0x31>
  8000d9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000dc:	5b                   	pop    %ebx
  8000dd:	5e                   	pop    %esi
  8000de:	5f                   	pop    %edi
  8000df:	5d                   	pop    %ebp
  8000e0:	c3                   	ret
  8000e1:	83 ec 0c             	sub    $0xc,%esp
  8000e4:	50                   	push   %eax
  8000e5:	ff 75 e0             	push   -0x20(%ebp)
  8000e8:	68 4a 0f 80 00       	push   $0x800f4a
  8000ed:	6a 1e                	push   $0x1e
  8000ef:	68 67 0f 80 00       	push   $0x800f67
  8000f4:	e8 1b 02 00 00       	call   800314 <_panic>

008000f9 <sys_cputs>:
  8000f9:	55                   	push   %ebp
  8000fa:	89 e5                	mov    %esp,%ebp
  8000fc:	83 ec 08             	sub    $0x8,%esp
  8000ff:	6a 00                	push   $0x0
  800101:	6a 00                	push   $0x0
  800103:	6a 00                	push   $0x0
  800105:	ff 75 0c             	push   0xc(%ebp)
  800108:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80010b:	ba 00 00 00 00       	mov    $0x0,%edx
  800110:	b8 00 00 00 00       	mov    $0x0,%eax
  800115:	e8 96 ff ff ff       	call   8000b0 <syscall>
  80011a:	83 c4 10             	add    $0x10,%esp
  80011d:	c9                   	leave
  80011e:	c3                   	ret

0080011f <sys_cgetc>:
  80011f:	55                   	push   %ebp
  800120:	89 e5                	mov    %esp,%ebp
  800122:	83 ec 08             	sub    $0x8,%esp
  800125:	6a 00                	push   $0x0
  800127:	6a 00                	push   $0x0
  800129:	6a 00                	push   $0x0
  80012b:	6a 00                	push   $0x0
  80012d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800132:	ba 00 00 00 00       	mov    $0x0,%edx
  800137:	b8 01 00 00 00       	mov    $0x1,%eax
  80013c:	e8 6f ff ff ff       	call   8000b0 <syscall>
  800141:	c9                   	leave
  800142:	c3                   	ret

00800143 <sys_env_destroy>:
  800143:	55                   	push   %ebp
  800144:	89 e5                	mov    %esp,%ebp
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	6a 00                	push   $0x0
  80014b:	6a 00                	push   $0x0
  80014d:	6a 00                	push   $0x0
  80014f:	6a 00                	push   $0x0
  800151:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800154:	ba 01 00 00 00       	mov    $0x1,%edx
  800159:	b8 03 00 00 00       	mov    $0x3,%eax
  80015e:	e8 4d ff ff ff       	call   8000b0 <syscall>
  800163:	c9                   	leave
  800164:	c3                   	ret

00800165 <sys_getenvid>:
  800165:	55                   	push   %ebp
  800166:	89 e5                	mov    %esp,%ebp
  800168:	83 ec 08             	sub    $0x8,%esp
  80016b:	6a 00                	push   $0x0
  80016d:	6a 00                	push   $0x0
  80016f:	6a 00                	push   $0x0
  800171:	6a 00                	push   $0x0
  800173:	b9 00 00 00 00       	mov    $0x0,%ecx
  800178:	ba 00 00 00 00       	mov    $0x0,%edx
  80017d:	b8 02 00 00 00       	mov    $0x2,%eax
  800182:	e8 29 ff ff ff       	call   8000b0 <syscall>
  800187:	c9                   	leave
  800188:	c3                   	ret

00800189 <sys_yield>:
  800189:	55                   	push   %ebp
  80018a:	89 e5                	mov    %esp,%ebp
  80018c:	83 ec 08             	sub    $0x8,%esp
  80018f:	6a 00                	push   $0x0
  800191:	6a 00                	push   $0x0
  800193:	6a 00                	push   $0x0
  800195:	6a 00                	push   $0x0
  800197:	b9 00 00 00 00       	mov    $0x0,%ecx
  80019c:	ba 00 00 00 00       	mov    $0x0,%edx
  8001a1:	b8 0a 00 00 00       	mov    $0xa,%eax
  8001a6:	e8 05 ff ff ff       	call   8000b0 <syscall>
  8001ab:	83 c4 10             	add    $0x10,%esp
  8001ae:	c9                   	leave
  8001af:	c3                   	ret

008001b0 <sys_page_alloc>:
  8001b0:	55                   	push   %ebp
  8001b1:	89 e5                	mov    %esp,%ebp
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	6a 00                	push   $0x0
  8001b8:	6a 00                	push   $0x0
  8001ba:	ff 75 10             	push   0x10(%ebp)
  8001bd:	ff 75 0c             	push   0xc(%ebp)
  8001c0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001c3:	ba 01 00 00 00       	mov    $0x1,%edx
  8001c8:	b8 04 00 00 00       	mov    $0x4,%eax
  8001cd:	e8 de fe ff ff       	call   8000b0 <syscall>
  8001d2:	c9                   	leave
  8001d3:	c3                   	ret

008001d4 <sys_page_map>:
  8001d4:	55                   	push   %ebp
  8001d5:	89 e5                	mov    %esp,%ebp
  8001d7:	83 ec 08             	sub    $0x8,%esp
  8001da:	ff 75 18             	push   0x18(%ebp)
  8001dd:	ff 75 14             	push   0x14(%ebp)
  8001e0:	ff 75 10             	push   0x10(%ebp)
  8001e3:	ff 75 0c             	push   0xc(%ebp)
  8001e6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001e9:	ba 01 00 00 00       	mov    $0x1,%edx
  8001ee:	b8 05 00 00 00       	mov    $0x5,%eax
  8001f3:	e8 b8 fe ff ff       	call   8000b0 <syscall>
  8001f8:	c9                   	leave
  8001f9:	c3                   	ret

008001fa <sys_page_unmap>:
  8001fa:	55                   	push   %ebp
  8001fb:	89 e5                	mov    %esp,%ebp
  8001fd:	83 ec 08             	sub    $0x8,%esp
  800200:	6a 00                	push   $0x0
  800202:	6a 00                	push   $0x0
  800204:	6a 00                	push   $0x0
  800206:	ff 75 0c             	push   0xc(%ebp)
  800209:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80020c:	ba 01 00 00 00       	mov    $0x1,%edx
  800211:	b8 06 00 00 00       	mov    $0x6,%eax
  800216:	e8 95 fe ff ff       	call   8000b0 <syscall>
  80021b:	c9                   	leave
  80021c:	c3                   	ret

0080021d <sys_env_set_status>:
  80021d:	55                   	push   %ebp
  80021e:	89 e5                	mov    %esp,%ebp
  800220:	83 ec 08             	sub    $0x8,%esp
  800223:	6a 00                	push   $0x0
  800225:	6a 00                	push   $0x0
  800227:	6a 00                	push   $0x0
  800229:	ff 75 0c             	push   0xc(%ebp)
  80022c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80022f:	ba 01 00 00 00       	mov    $0x1,%edx
  800234:	b8 08 00 00 00       	mov    $0x8,%eax
  800239:	e8 72 fe ff ff       	call   8000b0 <syscall>
  80023e:	c9                   	leave
  80023f:	c3                   	ret

00800240 <sys_env_set_pgfault_upcall>:
  800240:	55                   	push   %ebp
  800241:	89 e5                	mov    %esp,%ebp
  800243:	83 ec 08             	sub    $0x8,%esp
  800246:	6a 00                	push   $0x0
  800248:	6a 00                	push   $0x0
  80024a:	6a 00                	push   $0x0
  80024c:	ff 75 0c             	push   0xc(%ebp)
  80024f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800252:	ba 01 00 00 00       	mov    $0x1,%edx
  800257:	b8 09 00 00 00       	mov    $0x9,%eax
  80025c:	e8 4f fe ff ff       	call   8000b0 <syscall>
  800261:	c9                   	leave
  800262:	c3                   	ret

00800263 <sys_ipc_try_send>:
  800263:	55                   	push   %ebp
  800264:	89 e5                	mov    %esp,%ebp
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	6a 00                	push   $0x0
  80026b:	ff 75 14             	push   0x14(%ebp)
  80026e:	ff 75 10             	push   0x10(%ebp)
  800271:	ff 75 0c             	push   0xc(%ebp)
  800274:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800277:	ba 00 00 00 00       	mov    $0x0,%edx
  80027c:	b8 0b 00 00 00       	mov    $0xb,%eax
  800281:	e8 2a fe ff ff       	call   8000b0 <syscall>
  800286:	c9                   	leave
  800287:	c3                   	ret

00800288 <sys_ipc_recv>:
  800288:	55                   	push   %ebp
  800289:	89 e5                	mov    %esp,%ebp
  80028b:	83 ec 08             	sub    $0x8,%esp
  80028e:	6a 00                	push   $0x0
  800290:	6a 00                	push   $0x0
  800292:	6a 00                	push   $0x0
  800294:	6a 00                	push   $0x0
  800296:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800299:	ba 01 00 00 00       	mov    $0x1,%edx
  80029e:	b8 0c 00 00 00       	mov    $0xc,%eax
  8002a3:	e8 08 fe ff ff       	call   8000b0 <syscall>
  8002a8:	c9                   	leave
  8002a9:	c3                   	ret

008002aa <sys_env_get_priority>:
  8002aa:	55                   	push   %ebp
  8002ab:	89 e5                	mov    %esp,%ebp
  8002ad:	83 ec 08             	sub    $0x8,%esp
  8002b0:	6a 00                	push   $0x0
  8002b2:	6a 00                	push   $0x0
  8002b4:	6a 00                	push   $0x0
  8002b6:	6a 00                	push   $0x0
  8002b8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002bb:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c0:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002c5:	e8 e6 fd ff ff       	call   8000b0 <syscall>
  8002ca:	c9                   	leave
  8002cb:	c3                   	ret

008002cc <sys_env_set_priority>:
  8002cc:	55                   	push   %ebp
  8002cd:	89 e5                	mov    %esp,%ebp
  8002cf:	83 ec 08             	sub    $0x8,%esp
  8002d2:	6a 00                	push   $0x0
  8002d4:	6a 00                	push   $0x0
  8002d6:	6a 00                	push   $0x0
  8002d8:	ff 75 0c             	push   0xc(%ebp)
  8002db:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002de:	ba 00 00 00 00       	mov    $0x0,%edx
  8002e3:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002e8:	e8 c3 fd ff ff       	call   8000b0 <syscall>
  8002ed:	c9                   	leave
  8002ee:	c3                   	ret

008002ef <_pgfault_upcall>:
  8002ef:	54                   	push   %esp
  8002f0:	a1 08 20 80 00       	mov    0x802008,%eax
  8002f5:	ff d0                	call   *%eax
  8002f7:	83 c4 04             	add    $0x4,%esp
  8002fa:	8b 44 24 28          	mov    0x28(%esp),%eax
  8002fe:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  800302:	83 eb 04             	sub    $0x4,%ebx
  800305:	89 03                	mov    %eax,(%ebx)
  800307:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  80030b:	58                   	pop    %eax
  80030c:	58                   	pop    %eax
  80030d:	61                   	popa
  80030e:	83 c4 04             	add    $0x4,%esp
  800311:	9d                   	popf
  800312:	5c                   	pop    %esp
  800313:	c3                   	ret

00800314 <_panic>:
  800314:	55                   	push   %ebp
  800315:	89 e5                	mov    %esp,%ebp
  800317:	56                   	push   %esi
  800318:	53                   	push   %ebx
  800319:	8d 5d 14             	lea    0x14(%ebp),%ebx
  80031c:	8b 35 00 20 80 00    	mov    0x802000,%esi
  800322:	e8 3e fe ff ff       	call   800165 <sys_getenvid>
  800327:	83 ec 0c             	sub    $0xc,%esp
  80032a:	ff 75 0c             	push   0xc(%ebp)
  80032d:	ff 75 08             	push   0x8(%ebp)
  800330:	56                   	push   %esi
  800331:	50                   	push   %eax
  800332:	68 30 10 80 00       	push   $0x801030
  800337:	e8 b3 00 00 00       	call   8003ef <cprintf>
  80033c:	83 c4 18             	add    $0x18,%esp
  80033f:	53                   	push   %ebx
  800340:	ff 75 10             	push   0x10(%ebp)
  800343:	e8 56 00 00 00       	call   80039e <vcprintf>
  800348:	c7 04 24 75 0f 80 00 	movl   $0x800f75,(%esp)
  80034f:	e8 9b 00 00 00       	call   8003ef <cprintf>
  800354:	83 c4 10             	add    $0x10,%esp
  800357:	cc                   	int3
  800358:	eb fd                	jmp    800357 <_panic+0x43>

0080035a <putch>:
  80035a:	55                   	push   %ebp
  80035b:	89 e5                	mov    %esp,%ebp
  80035d:	53                   	push   %ebx
  80035e:	83 ec 04             	sub    $0x4,%esp
  800361:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800364:	8b 13                	mov    (%ebx),%edx
  800366:	8d 42 01             	lea    0x1(%edx),%eax
  800369:	89 03                	mov    %eax,(%ebx)
  80036b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80036e:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800372:	3d ff 00 00 00       	cmp    $0xff,%eax
  800377:	74 09                	je     800382 <putch+0x28>
  800379:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80037d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800380:	c9                   	leave
  800381:	c3                   	ret
  800382:	83 ec 08             	sub    $0x8,%esp
  800385:	68 ff 00 00 00       	push   $0xff
  80038a:	8d 43 08             	lea    0x8(%ebx),%eax
  80038d:	50                   	push   %eax
  80038e:	e8 66 fd ff ff       	call   8000f9 <sys_cputs>
  800393:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800399:	83 c4 10             	add    $0x10,%esp
  80039c:	eb db                	jmp    800379 <putch+0x1f>

0080039e <vcprintf>:
  80039e:	55                   	push   %ebp
  80039f:	89 e5                	mov    %esp,%ebp
  8003a1:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8003a7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003ae:	00 00 00 
  8003b1:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003b8:	00 00 00 
  8003bb:	ff 75 0c             	push   0xc(%ebp)
  8003be:	ff 75 08             	push   0x8(%ebp)
  8003c1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c7:	50                   	push   %eax
  8003c8:	68 5a 03 80 00       	push   $0x80035a
  8003cd:	e8 74 01 00 00       	call   800546 <vprintfmt>
  8003d2:	83 c4 08             	add    $0x8,%esp
  8003d5:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003db:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003e1:	50                   	push   %eax
  8003e2:	e8 12 fd ff ff       	call   8000f9 <sys_cputs>
  8003e7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003ed:	c9                   	leave
  8003ee:	c3                   	ret

008003ef <cprintf>:
  8003ef:	55                   	push   %ebp
  8003f0:	89 e5                	mov    %esp,%ebp
  8003f2:	83 ec 10             	sub    $0x10,%esp
  8003f5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003f8:	50                   	push   %eax
  8003f9:	ff 75 08             	push   0x8(%ebp)
  8003fc:	e8 9d ff ff ff       	call   80039e <vcprintf>
  800401:	c9                   	leave
  800402:	c3                   	ret

00800403 <printnum>:
  800403:	55                   	push   %ebp
  800404:	89 e5                	mov    %esp,%ebp
  800406:	57                   	push   %edi
  800407:	56                   	push   %esi
  800408:	53                   	push   %ebx
  800409:	83 ec 1c             	sub    $0x1c,%esp
  80040c:	89 c7                	mov    %eax,%edi
  80040e:	89 d6                	mov    %edx,%esi
  800410:	8b 45 08             	mov    0x8(%ebp),%eax
  800413:	8b 55 0c             	mov    0xc(%ebp),%edx
  800416:	89 d1                	mov    %edx,%ecx
  800418:	89 c2                	mov    %eax,%edx
  80041a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80041d:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800420:	8b 45 10             	mov    0x10(%ebp),%eax
  800423:	8b 5d 14             	mov    0x14(%ebp),%ebx
  800426:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800429:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800430:	39 c2                	cmp    %eax,%edx
  800432:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800435:	72 3e                	jb     800475 <printnum+0x72>
  800437:	83 ec 0c             	sub    $0xc,%esp
  80043a:	ff 75 18             	push   0x18(%ebp)
  80043d:	83 eb 01             	sub    $0x1,%ebx
  800440:	53                   	push   %ebx
  800441:	50                   	push   %eax
  800442:	83 ec 08             	sub    $0x8,%esp
  800445:	ff 75 e4             	push   -0x1c(%ebp)
  800448:	ff 75 e0             	push   -0x20(%ebp)
  80044b:	ff 75 dc             	push   -0x24(%ebp)
  80044e:	ff 75 d8             	push   -0x28(%ebp)
  800451:	e8 6a 08 00 00       	call   800cc0 <__udivdi3>
  800456:	83 c4 18             	add    $0x18,%esp
  800459:	52                   	push   %edx
  80045a:	50                   	push   %eax
  80045b:	89 f2                	mov    %esi,%edx
  80045d:	89 f8                	mov    %edi,%eax
  80045f:	e8 9f ff ff ff       	call   800403 <printnum>
  800464:	83 c4 20             	add    $0x20,%esp
  800467:	eb 13                	jmp    80047c <printnum+0x79>
  800469:	83 ec 08             	sub    $0x8,%esp
  80046c:	56                   	push   %esi
  80046d:	ff 75 18             	push   0x18(%ebp)
  800470:	ff d7                	call   *%edi
  800472:	83 c4 10             	add    $0x10,%esp
  800475:	83 eb 01             	sub    $0x1,%ebx
  800478:	85 db                	test   %ebx,%ebx
  80047a:	7f ed                	jg     800469 <printnum+0x66>
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	56                   	push   %esi
  800480:	83 ec 04             	sub    $0x4,%esp
  800483:	ff 75 e4             	push   -0x1c(%ebp)
  800486:	ff 75 e0             	push   -0x20(%ebp)
  800489:	ff 75 dc             	push   -0x24(%ebp)
  80048c:	ff 75 d8             	push   -0x28(%ebp)
  80048f:	e8 5c 09 00 00       	call   800df0 <__umoddi3>
  800494:	83 c4 14             	add    $0x14,%esp
  800497:	0f be 80 77 0f 80 00 	movsbl 0x800f77(%eax),%eax
  80049e:	50                   	push   %eax
  80049f:	ff d7                	call   *%edi
  8004a1:	83 c4 10             	add    $0x10,%esp
  8004a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004a7:	5b                   	pop    %ebx
  8004a8:	5e                   	pop    %esi
  8004a9:	5f                   	pop    %edi
  8004aa:	5d                   	pop    %ebp
  8004ab:	c3                   	ret

008004ac <getuint>:
  8004ac:	83 fa 01             	cmp    $0x1,%edx
  8004af:	7f 13                	jg     8004c4 <getuint+0x18>
  8004b1:	85 d2                	test   %edx,%edx
  8004b3:	74 1c                	je     8004d1 <getuint+0x25>
  8004b5:	8b 10                	mov    (%eax),%edx
  8004b7:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004ba:	89 08                	mov    %ecx,(%eax)
  8004bc:	8b 02                	mov    (%edx),%eax
  8004be:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c3:	c3                   	ret
  8004c4:	8b 10                	mov    (%eax),%edx
  8004c6:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004c9:	89 08                	mov    %ecx,(%eax)
  8004cb:	8b 02                	mov    (%edx),%eax
  8004cd:	8b 52 04             	mov    0x4(%edx),%edx
  8004d0:	c3                   	ret
  8004d1:	8b 10                	mov    (%eax),%edx
  8004d3:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004d6:	89 08                	mov    %ecx,(%eax)
  8004d8:	8b 02                	mov    (%edx),%eax
  8004da:	ba 00 00 00 00       	mov    $0x0,%edx
  8004df:	c3                   	ret

008004e0 <getint>:
  8004e0:	83 fa 01             	cmp    $0x1,%edx
  8004e3:	7f 0f                	jg     8004f4 <getint+0x14>
  8004e5:	85 d2                	test   %edx,%edx
  8004e7:	74 18                	je     800501 <getint+0x21>
  8004e9:	8b 10                	mov    (%eax),%edx
  8004eb:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004ee:	89 08                	mov    %ecx,(%eax)
  8004f0:	8b 02                	mov    (%edx),%eax
  8004f2:	99                   	cltd
  8004f3:	c3                   	ret
  8004f4:	8b 10                	mov    (%eax),%edx
  8004f6:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004f9:	89 08                	mov    %ecx,(%eax)
  8004fb:	8b 02                	mov    (%edx),%eax
  8004fd:	8b 52 04             	mov    0x4(%edx),%edx
  800500:	c3                   	ret
  800501:	8b 10                	mov    (%eax),%edx
  800503:	8d 4a 04             	lea    0x4(%edx),%ecx
  800506:	89 08                	mov    %ecx,(%eax)
  800508:	8b 02                	mov    (%edx),%eax
  80050a:	99                   	cltd
  80050b:	c3                   	ret

0080050c <sprintputch>:
  80050c:	55                   	push   %ebp
  80050d:	89 e5                	mov    %esp,%ebp
  80050f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800512:	83 40 08 01          	addl   $0x1,0x8(%eax)
  800516:	8b 10                	mov    (%eax),%edx
  800518:	3b 50 04             	cmp    0x4(%eax),%edx
  80051b:	73 0a                	jae    800527 <sprintputch+0x1b>
  80051d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800520:	89 08                	mov    %ecx,(%eax)
  800522:	8b 45 08             	mov    0x8(%ebp),%eax
  800525:	88 02                	mov    %al,(%edx)
  800527:	5d                   	pop    %ebp
  800528:	c3                   	ret

00800529 <printfmt>:
  800529:	55                   	push   %ebp
  80052a:	89 e5                	mov    %esp,%ebp
  80052c:	83 ec 08             	sub    $0x8,%esp
  80052f:	8d 45 14             	lea    0x14(%ebp),%eax
  800532:	50                   	push   %eax
  800533:	ff 75 10             	push   0x10(%ebp)
  800536:	ff 75 0c             	push   0xc(%ebp)
  800539:	ff 75 08             	push   0x8(%ebp)
  80053c:	e8 05 00 00 00       	call   800546 <vprintfmt>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	c9                   	leave
  800545:	c3                   	ret

00800546 <vprintfmt>:
  800546:	55                   	push   %ebp
  800547:	89 e5                	mov    %esp,%ebp
  800549:	57                   	push   %edi
  80054a:	56                   	push   %esi
  80054b:	53                   	push   %ebx
  80054c:	83 ec 2c             	sub    $0x2c,%esp
  80054f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800552:	8b 75 0c             	mov    0xc(%ebp),%esi
  800555:	8b 7d 10             	mov    0x10(%ebp),%edi
  800558:	eb 0a                	jmp    800564 <vprintfmt+0x1e>
  80055a:	83 ec 08             	sub    $0x8,%esp
  80055d:	56                   	push   %esi
  80055e:	50                   	push   %eax
  80055f:	ff d3                	call   *%ebx
  800561:	83 c4 10             	add    $0x10,%esp
  800564:	83 c7 01             	add    $0x1,%edi
  800567:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80056b:	83 f8 25             	cmp    $0x25,%eax
  80056e:	74 0c                	je     80057c <vprintfmt+0x36>
  800570:	85 c0                	test   %eax,%eax
  800572:	75 e6                	jne    80055a <vprintfmt+0x14>
  800574:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800577:	5b                   	pop    %ebx
  800578:	5e                   	pop    %esi
  800579:	5f                   	pop    %edi
  80057a:	5d                   	pop    %ebp
  80057b:	c3                   	ret
  80057c:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800580:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800587:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80058e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800595:	b9 00 00 00 00       	mov    $0x0,%ecx
  80059a:	8d 47 01             	lea    0x1(%edi),%eax
  80059d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005a0:	0f b6 17             	movzbl (%edi),%edx
  8005a3:	8d 42 dd             	lea    -0x23(%edx),%eax
  8005a6:	3c 55                	cmp    $0x55,%al
  8005a8:	0f 87 c3 02 00 00    	ja     800871 <vprintfmt+0x32b>
  8005ae:	0f b6 c0             	movzbl %al,%eax
  8005b1:	ff 24 85 60 10 80 00 	jmp    *0x801060(,%eax,4)
  8005b8:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005bb:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8005bf:	eb d9                	jmp    80059a <vprintfmt+0x54>
  8005c1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005c4:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8005c8:	eb d0                	jmp    80059a <vprintfmt+0x54>
  8005ca:	0f b6 d2             	movzbl %dl,%edx
  8005cd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8005d5:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8005d8:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005db:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005df:	0f be 17             	movsbl (%edi),%edx
  8005e2:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005e5:	83 f9 09             	cmp    $0x9,%ecx
  8005e8:	77 52                	ja     80063c <vprintfmt+0xf6>
  8005ea:	83 c7 01             	add    $0x1,%edi
  8005ed:	eb e9                	jmp    8005d8 <vprintfmt+0x92>
  8005ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8005f2:	8d 50 04             	lea    0x4(%eax),%edx
  8005f5:	89 55 14             	mov    %edx,0x14(%ebp)
  8005f8:	8b 00                	mov    (%eax),%eax
  8005fa:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005fd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800600:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800604:	79 94                	jns    80059a <vprintfmt+0x54>
  800606:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800609:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80060c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800613:	eb 85                	jmp    80059a <vprintfmt+0x54>
  800615:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800618:	85 d2                	test   %edx,%edx
  80061a:	b8 00 00 00 00       	mov    $0x0,%eax
  80061f:	0f 49 c2             	cmovns %edx,%eax
  800622:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800625:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800628:	e9 6d ff ff ff       	jmp    80059a <vprintfmt+0x54>
  80062d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800630:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800637:	e9 5e ff ff ff       	jmp    80059a <vprintfmt+0x54>
  80063c:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80063f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800642:	eb bc                	jmp    800600 <vprintfmt+0xba>
  800644:	83 c1 01             	add    $0x1,%ecx
  800647:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80064a:	e9 4b ff ff ff       	jmp    80059a <vprintfmt+0x54>
  80064f:	8b 45 14             	mov    0x14(%ebp),%eax
  800652:	8d 50 04             	lea    0x4(%eax),%edx
  800655:	89 55 14             	mov    %edx,0x14(%ebp)
  800658:	83 ec 08             	sub    $0x8,%esp
  80065b:	56                   	push   %esi
  80065c:	ff 30                	push   (%eax)
  80065e:	ff d3                	call   *%ebx
  800660:	83 c4 10             	add    $0x10,%esp
  800663:	e9 a0 01 00 00       	jmp    800808 <vprintfmt+0x2c2>
  800668:	8b 45 14             	mov    0x14(%ebp),%eax
  80066b:	8d 50 04             	lea    0x4(%eax),%edx
  80066e:	89 55 14             	mov    %edx,0x14(%ebp)
  800671:	8b 10                	mov    (%eax),%edx
  800673:	89 d0                	mov    %edx,%eax
  800675:	f7 d8                	neg    %eax
  800677:	0f 48 c2             	cmovs  %edx,%eax
  80067a:	83 f8 08             	cmp    $0x8,%eax
  80067d:	7f 20                	jg     80069f <vprintfmt+0x159>
  80067f:	8b 14 85 c0 11 80 00 	mov    0x8011c0(,%eax,4),%edx
  800686:	85 d2                	test   %edx,%edx
  800688:	74 15                	je     80069f <vprintfmt+0x159>
  80068a:	52                   	push   %edx
  80068b:	68 98 0f 80 00       	push   $0x800f98
  800690:	56                   	push   %esi
  800691:	53                   	push   %ebx
  800692:	e8 92 fe ff ff       	call   800529 <printfmt>
  800697:	83 c4 10             	add    $0x10,%esp
  80069a:	e9 69 01 00 00       	jmp    800808 <vprintfmt+0x2c2>
  80069f:	50                   	push   %eax
  8006a0:	68 8f 0f 80 00       	push   $0x800f8f
  8006a5:	56                   	push   %esi
  8006a6:	53                   	push   %ebx
  8006a7:	e8 7d fe ff ff       	call   800529 <printfmt>
  8006ac:	83 c4 10             	add    $0x10,%esp
  8006af:	e9 54 01 00 00       	jmp    800808 <vprintfmt+0x2c2>
  8006b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b7:	8d 50 04             	lea    0x4(%eax),%edx
  8006ba:	89 55 14             	mov    %edx,0x14(%ebp)
  8006bd:	8b 08                	mov    (%eax),%ecx
  8006bf:	85 c9                	test   %ecx,%ecx
  8006c1:	b8 88 0f 80 00       	mov    $0x800f88,%eax
  8006c6:	0f 45 c1             	cmovne %ecx,%eax
  8006c9:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8006cc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006d0:	7e 06                	jle    8006d8 <vprintfmt+0x192>
  8006d2:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8006d6:	75 0b                	jne    8006e3 <vprintfmt+0x19d>
  8006d8:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006db:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006de:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006e1:	eb 5c                	jmp    80073f <vprintfmt+0x1f9>
  8006e3:	83 ec 08             	sub    $0x8,%esp
  8006e6:	ff 75 d0             	push   -0x30(%ebp)
  8006e9:	ff 75 cc             	push   -0x34(%ebp)
  8006ec:	e8 20 02 00 00       	call   800911 <strnlen>
  8006f1:	89 c2                	mov    %eax,%edx
  8006f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006f6:	29 d0                	sub    %edx,%eax
  8006f8:	83 c4 10             	add    $0x10,%esp
  8006fb:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006ff:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800702:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800705:	89 c3                	mov    %eax,%ebx
  800707:	eb 0e                	jmp    800717 <vprintfmt+0x1d1>
  800709:	83 ec 08             	sub    $0x8,%esp
  80070c:	56                   	push   %esi
  80070d:	57                   	push   %edi
  80070e:	ff 55 08             	call   *0x8(%ebp)
  800711:	83 eb 01             	sub    $0x1,%ebx
  800714:	83 c4 10             	add    $0x10,%esp
  800717:	85 db                	test   %ebx,%ebx
  800719:	7f ee                	jg     800709 <vprintfmt+0x1c3>
  80071b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80071e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800721:	85 c0                	test   %eax,%eax
  800723:	ba 00 00 00 00       	mov    $0x0,%edx
  800728:	0f 49 d0             	cmovns %eax,%edx
  80072b:	29 d0                	sub    %edx,%eax
  80072d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800730:	eb a6                	jmp    8006d8 <vprintfmt+0x192>
  800732:	83 ec 08             	sub    $0x8,%esp
  800735:	56                   	push   %esi
  800736:	52                   	push   %edx
  800737:	ff 55 08             	call   *0x8(%ebp)
  80073a:	83 c4 10             	add    $0x10,%esp
  80073d:	89 d9                	mov    %ebx,%ecx
  80073f:	8d 59 01             	lea    0x1(%ecx),%ebx
  800742:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800746:	0f be d0             	movsbl %al,%edx
  800749:	85 d2                	test   %edx,%edx
  80074b:	74 28                	je     800775 <vprintfmt+0x22f>
  80074d:	85 ff                	test   %edi,%edi
  80074f:	78 05                	js     800756 <vprintfmt+0x210>
  800751:	83 ef 01             	sub    $0x1,%edi
  800754:	78 2e                	js     800784 <vprintfmt+0x23e>
  800756:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80075a:	74 d6                	je     800732 <vprintfmt+0x1ec>
  80075c:	0f be c0             	movsbl %al,%eax
  80075f:	83 e8 20             	sub    $0x20,%eax
  800762:	83 f8 5e             	cmp    $0x5e,%eax
  800765:	76 cb                	jbe    800732 <vprintfmt+0x1ec>
  800767:	83 ec 08             	sub    $0x8,%esp
  80076a:	56                   	push   %esi
  80076b:	6a 3f                	push   $0x3f
  80076d:	ff 55 08             	call   *0x8(%ebp)
  800770:	83 c4 10             	add    $0x10,%esp
  800773:	eb c8                	jmp    80073d <vprintfmt+0x1f7>
  800775:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800778:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80077b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80077e:	01 c7                	add    %eax,%edi
  800780:	29 cf                	sub    %ecx,%edi
  800782:	eb 13                	jmp    800797 <vprintfmt+0x251>
  800784:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800787:	eb ef                	jmp    800778 <vprintfmt+0x232>
  800789:	83 ec 08             	sub    $0x8,%esp
  80078c:	56                   	push   %esi
  80078d:	6a 20                	push   $0x20
  80078f:	ff d3                	call   *%ebx
  800791:	83 ef 01             	sub    $0x1,%edi
  800794:	83 c4 10             	add    $0x10,%esp
  800797:	85 ff                	test   %edi,%edi
  800799:	7f ee                	jg     800789 <vprintfmt+0x243>
  80079b:	eb 6b                	jmp    800808 <vprintfmt+0x2c2>
  80079d:	89 ca                	mov    %ecx,%edx
  80079f:	8d 45 14             	lea    0x14(%ebp),%eax
  8007a2:	e8 39 fd ff ff       	call   8004e0 <getint>
  8007a7:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8007aa:	89 55 dc             	mov    %edx,-0x24(%ebp)
  8007ad:	85 d2                	test   %edx,%edx
  8007af:	78 0b                	js     8007bc <vprintfmt+0x276>
  8007b1:	89 d1                	mov    %edx,%ecx
  8007b3:	89 c2                	mov    %eax,%edx
  8007b5:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007ba:	eb 32                	jmp    8007ee <vprintfmt+0x2a8>
  8007bc:	83 ec 08             	sub    $0x8,%esp
  8007bf:	56                   	push   %esi
  8007c0:	6a 2d                	push   $0x2d
  8007c2:	ff d3                	call   *%ebx
  8007c4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8007c7:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  8007ca:	f7 da                	neg    %edx
  8007cc:	83 d1 00             	adc    $0x0,%ecx
  8007cf:	f7 d9                	neg    %ecx
  8007d1:	83 c4 10             	add    $0x10,%esp
  8007d4:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007d9:	eb 13                	jmp    8007ee <vprintfmt+0x2a8>
  8007db:	89 ca                	mov    %ecx,%edx
  8007dd:	8d 45 14             	lea    0x14(%ebp),%eax
  8007e0:	e8 c7 fc ff ff       	call   8004ac <getuint>
  8007e5:	89 d1                	mov    %edx,%ecx
  8007e7:	89 c2                	mov    %eax,%edx
  8007e9:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007ee:	83 ec 0c             	sub    $0xc,%esp
  8007f1:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007f5:	50                   	push   %eax
  8007f6:	ff 75 e0             	push   -0x20(%ebp)
  8007f9:	57                   	push   %edi
  8007fa:	51                   	push   %ecx
  8007fb:	52                   	push   %edx
  8007fc:	89 f2                	mov    %esi,%edx
  8007fe:	89 d8                	mov    %ebx,%eax
  800800:	e8 fe fb ff ff       	call   800403 <printnum>
  800805:	83 c4 20             	add    $0x20,%esp
  800808:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80080b:	e9 54 fd ff ff       	jmp    800564 <vprintfmt+0x1e>
  800810:	89 ca                	mov    %ecx,%edx
  800812:	8d 45 14             	lea    0x14(%ebp),%eax
  800815:	e8 92 fc ff ff       	call   8004ac <getuint>
  80081a:	89 d1                	mov    %edx,%ecx
  80081c:	89 c2                	mov    %eax,%edx
  80081e:	bf 08 00 00 00       	mov    $0x8,%edi
  800823:	eb c9                	jmp    8007ee <vprintfmt+0x2a8>
  800825:	83 ec 08             	sub    $0x8,%esp
  800828:	56                   	push   %esi
  800829:	6a 30                	push   $0x30
  80082b:	ff d3                	call   *%ebx
  80082d:	83 c4 08             	add    $0x8,%esp
  800830:	56                   	push   %esi
  800831:	6a 78                	push   $0x78
  800833:	ff d3                	call   *%ebx
  800835:	8b 45 14             	mov    0x14(%ebp),%eax
  800838:	8d 50 04             	lea    0x4(%eax),%edx
  80083b:	89 55 14             	mov    %edx,0x14(%ebp)
  80083e:	8b 10                	mov    (%eax),%edx
  800840:	b9 00 00 00 00       	mov    $0x0,%ecx
  800845:	83 c4 10             	add    $0x10,%esp
  800848:	bf 10 00 00 00       	mov    $0x10,%edi
  80084d:	eb 9f                	jmp    8007ee <vprintfmt+0x2a8>
  80084f:	89 ca                	mov    %ecx,%edx
  800851:	8d 45 14             	lea    0x14(%ebp),%eax
  800854:	e8 53 fc ff ff       	call   8004ac <getuint>
  800859:	89 d1                	mov    %edx,%ecx
  80085b:	89 c2                	mov    %eax,%edx
  80085d:	bf 10 00 00 00       	mov    $0x10,%edi
  800862:	eb 8a                	jmp    8007ee <vprintfmt+0x2a8>
  800864:	83 ec 08             	sub    $0x8,%esp
  800867:	56                   	push   %esi
  800868:	6a 25                	push   $0x25
  80086a:	ff d3                	call   *%ebx
  80086c:	83 c4 10             	add    $0x10,%esp
  80086f:	eb 97                	jmp    800808 <vprintfmt+0x2c2>
  800871:	83 ec 08             	sub    $0x8,%esp
  800874:	56                   	push   %esi
  800875:	6a 25                	push   $0x25
  800877:	ff d3                	call   *%ebx
  800879:	83 c4 10             	add    $0x10,%esp
  80087c:	89 f8                	mov    %edi,%eax
  80087e:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800882:	74 05                	je     800889 <vprintfmt+0x343>
  800884:	83 e8 01             	sub    $0x1,%eax
  800887:	eb f5                	jmp    80087e <vprintfmt+0x338>
  800889:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80088c:	e9 77 ff ff ff       	jmp    800808 <vprintfmt+0x2c2>

00800891 <vsnprintf>:
  800891:	55                   	push   %ebp
  800892:	89 e5                	mov    %esp,%ebp
  800894:	83 ec 18             	sub    $0x18,%esp
  800897:	8b 45 08             	mov    0x8(%ebp),%eax
  80089a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80089d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008a0:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  8008a4:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  8008a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008ae:	85 c0                	test   %eax,%eax
  8008b0:	74 26                	je     8008d8 <vsnprintf+0x47>
  8008b2:	85 d2                	test   %edx,%edx
  8008b4:	7e 22                	jle    8008d8 <vsnprintf+0x47>
  8008b6:	ff 75 14             	push   0x14(%ebp)
  8008b9:	ff 75 10             	push   0x10(%ebp)
  8008bc:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8008bf:	50                   	push   %eax
  8008c0:	68 0c 05 80 00       	push   $0x80050c
  8008c5:	e8 7c fc ff ff       	call   800546 <vprintfmt>
  8008ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008cd:	c6 00 00             	movb   $0x0,(%eax)
  8008d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008d3:	83 c4 10             	add    $0x10,%esp
  8008d6:	c9                   	leave
  8008d7:	c3                   	ret
  8008d8:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008dd:	eb f7                	jmp    8008d6 <vsnprintf+0x45>

008008df <snprintf>:
  8008df:	55                   	push   %ebp
  8008e0:	89 e5                	mov    %esp,%ebp
  8008e2:	83 ec 08             	sub    $0x8,%esp
  8008e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8008e8:	50                   	push   %eax
  8008e9:	ff 75 10             	push   0x10(%ebp)
  8008ec:	ff 75 0c             	push   0xc(%ebp)
  8008ef:	ff 75 08             	push   0x8(%ebp)
  8008f2:	e8 9a ff ff ff       	call   800891 <vsnprintf>
  8008f7:	c9                   	leave
  8008f8:	c3                   	ret

008008f9 <strlen>:
  8008f9:	55                   	push   %ebp
  8008fa:	89 e5                	mov    %esp,%ebp
  8008fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8008ff:	b8 00 00 00 00       	mov    $0x0,%eax
  800904:	eb 03                	jmp    800909 <strlen+0x10>
  800906:	83 c0 01             	add    $0x1,%eax
  800909:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  80090d:	75 f7                	jne    800906 <strlen+0xd>
  80090f:	5d                   	pop    %ebp
  800910:	c3                   	ret

00800911 <strnlen>:
  800911:	55                   	push   %ebp
  800912:	89 e5                	mov    %esp,%ebp
  800914:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800917:	8b 55 0c             	mov    0xc(%ebp),%edx
  80091a:	b8 00 00 00 00       	mov    $0x0,%eax
  80091f:	eb 03                	jmp    800924 <strnlen+0x13>
  800921:	83 c0 01             	add    $0x1,%eax
  800924:	39 d0                	cmp    %edx,%eax
  800926:	74 08                	je     800930 <strnlen+0x1f>
  800928:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  80092c:	75 f3                	jne    800921 <strnlen+0x10>
  80092e:	89 c2                	mov    %eax,%edx
  800930:	89 d0                	mov    %edx,%eax
  800932:	5d                   	pop    %ebp
  800933:	c3                   	ret

00800934 <strcpy>:
  800934:	55                   	push   %ebp
  800935:	89 e5                	mov    %esp,%ebp
  800937:	53                   	push   %ebx
  800938:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80093b:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80093e:	b8 00 00 00 00       	mov    $0x0,%eax
  800943:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800947:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80094a:	83 c0 01             	add    $0x1,%eax
  80094d:	84 d2                	test   %dl,%dl
  80094f:	75 f2                	jne    800943 <strcpy+0xf>
  800951:	89 c8                	mov    %ecx,%eax
  800953:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800956:	c9                   	leave
  800957:	c3                   	ret

00800958 <strcat>:
  800958:	55                   	push   %ebp
  800959:	89 e5                	mov    %esp,%ebp
  80095b:	53                   	push   %ebx
  80095c:	83 ec 10             	sub    $0x10,%esp
  80095f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800962:	53                   	push   %ebx
  800963:	e8 91 ff ff ff       	call   8008f9 <strlen>
  800968:	83 c4 08             	add    $0x8,%esp
  80096b:	ff 75 0c             	push   0xc(%ebp)
  80096e:	01 d8                	add    %ebx,%eax
  800970:	50                   	push   %eax
  800971:	e8 be ff ff ff       	call   800934 <strcpy>
  800976:	89 d8                	mov    %ebx,%eax
  800978:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80097b:	c9                   	leave
  80097c:	c3                   	ret

0080097d <strncpy>:
  80097d:	55                   	push   %ebp
  80097e:	89 e5                	mov    %esp,%ebp
  800980:	56                   	push   %esi
  800981:	53                   	push   %ebx
  800982:	8b 75 08             	mov    0x8(%ebp),%esi
  800985:	8b 55 0c             	mov    0xc(%ebp),%edx
  800988:	89 f3                	mov    %esi,%ebx
  80098a:	03 5d 10             	add    0x10(%ebp),%ebx
  80098d:	89 f0                	mov    %esi,%eax
  80098f:	eb 0f                	jmp    8009a0 <strncpy+0x23>
  800991:	83 c0 01             	add    $0x1,%eax
  800994:	0f b6 0a             	movzbl (%edx),%ecx
  800997:	88 48 ff             	mov    %cl,-0x1(%eax)
  80099a:	80 f9 01             	cmp    $0x1,%cl
  80099d:	83 da ff             	sbb    $0xffffffff,%edx
  8009a0:	39 d8                	cmp    %ebx,%eax
  8009a2:	75 ed                	jne    800991 <strncpy+0x14>
  8009a4:	89 f0                	mov    %esi,%eax
  8009a6:	5b                   	pop    %ebx
  8009a7:	5e                   	pop    %esi
  8009a8:	5d                   	pop    %ebp
  8009a9:	c3                   	ret

008009aa <strlcpy>:
  8009aa:	55                   	push   %ebp
  8009ab:	89 e5                	mov    %esp,%ebp
  8009ad:	56                   	push   %esi
  8009ae:	53                   	push   %ebx
  8009af:	8b 75 08             	mov    0x8(%ebp),%esi
  8009b2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009b5:	8b 55 10             	mov    0x10(%ebp),%edx
  8009b8:	89 f0                	mov    %esi,%eax
  8009ba:	85 d2                	test   %edx,%edx
  8009bc:	74 21                	je     8009df <strlcpy+0x35>
  8009be:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  8009c2:	89 f2                	mov    %esi,%edx
  8009c4:	eb 09                	jmp    8009cf <strlcpy+0x25>
  8009c6:	83 c1 01             	add    $0x1,%ecx
  8009c9:	83 c2 01             	add    $0x1,%edx
  8009cc:	88 5a ff             	mov    %bl,-0x1(%edx)
  8009cf:	39 c2                	cmp    %eax,%edx
  8009d1:	74 09                	je     8009dc <strlcpy+0x32>
  8009d3:	0f b6 19             	movzbl (%ecx),%ebx
  8009d6:	84 db                	test   %bl,%bl
  8009d8:	75 ec                	jne    8009c6 <strlcpy+0x1c>
  8009da:	89 d0                	mov    %edx,%eax
  8009dc:	c6 00 00             	movb   $0x0,(%eax)
  8009df:	29 f0                	sub    %esi,%eax
  8009e1:	5b                   	pop    %ebx
  8009e2:	5e                   	pop    %esi
  8009e3:	5d                   	pop    %ebp
  8009e4:	c3                   	ret

008009e5 <strcmp>:
  8009e5:	55                   	push   %ebp
  8009e6:	89 e5                	mov    %esp,%ebp
  8009e8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009ee:	eb 06                	jmp    8009f6 <strcmp+0x11>
  8009f0:	83 c1 01             	add    $0x1,%ecx
  8009f3:	83 c2 01             	add    $0x1,%edx
  8009f6:	0f b6 01             	movzbl (%ecx),%eax
  8009f9:	84 c0                	test   %al,%al
  8009fb:	74 04                	je     800a01 <strcmp+0x1c>
  8009fd:	3a 02                	cmp    (%edx),%al
  8009ff:	74 ef                	je     8009f0 <strcmp+0xb>
  800a01:	0f b6 c0             	movzbl %al,%eax
  800a04:	0f b6 12             	movzbl (%edx),%edx
  800a07:	29 d0                	sub    %edx,%eax
  800a09:	5d                   	pop    %ebp
  800a0a:	c3                   	ret

00800a0b <strncmp>:
  800a0b:	55                   	push   %ebp
  800a0c:	89 e5                	mov    %esp,%ebp
  800a0e:	53                   	push   %ebx
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a15:	8b 55 10             	mov    0x10(%ebp),%edx
  800a18:	eb 09                	jmp    800a23 <strncmp+0x18>
  800a1a:	83 ea 01             	sub    $0x1,%edx
  800a1d:	83 c0 01             	add    $0x1,%eax
  800a20:	83 c1 01             	add    $0x1,%ecx
  800a23:	85 d2                	test   %edx,%edx
  800a25:	74 18                	je     800a3f <strncmp+0x34>
  800a27:	0f b6 18             	movzbl (%eax),%ebx
  800a2a:	84 db                	test   %bl,%bl
  800a2c:	74 04                	je     800a32 <strncmp+0x27>
  800a2e:	3a 19                	cmp    (%ecx),%bl
  800a30:	74 e8                	je     800a1a <strncmp+0xf>
  800a32:	0f b6 00             	movzbl (%eax),%eax
  800a35:	0f b6 11             	movzbl (%ecx),%edx
  800a38:	29 d0                	sub    %edx,%eax
  800a3a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a3d:	c9                   	leave
  800a3e:	c3                   	ret
  800a3f:	b8 00 00 00 00       	mov    $0x0,%eax
  800a44:	eb f4                	jmp    800a3a <strncmp+0x2f>

00800a46 <strchr>:
  800a46:	55                   	push   %ebp
  800a47:	89 e5                	mov    %esp,%ebp
  800a49:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4c:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a50:	eb 03                	jmp    800a55 <strchr+0xf>
  800a52:	83 c0 01             	add    $0x1,%eax
  800a55:	0f b6 10             	movzbl (%eax),%edx
  800a58:	84 d2                	test   %dl,%dl
  800a5a:	74 06                	je     800a62 <strchr+0x1c>
  800a5c:	38 ca                	cmp    %cl,%dl
  800a5e:	75 f2                	jne    800a52 <strchr+0xc>
  800a60:	eb 05                	jmp    800a67 <strchr+0x21>
  800a62:	b8 00 00 00 00       	mov    $0x0,%eax
  800a67:	5d                   	pop    %ebp
  800a68:	c3                   	ret

00800a69 <strfind>:
  800a69:	55                   	push   %ebp
  800a6a:	89 e5                	mov    %esp,%ebp
  800a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6f:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a73:	0f b6 10             	movzbl (%eax),%edx
  800a76:	38 ca                	cmp    %cl,%dl
  800a78:	74 09                	je     800a83 <strfind+0x1a>
  800a7a:	84 d2                	test   %dl,%dl
  800a7c:	74 05                	je     800a83 <strfind+0x1a>
  800a7e:	83 c0 01             	add    $0x1,%eax
  800a81:	eb f0                	jmp    800a73 <strfind+0xa>
  800a83:	5d                   	pop    %ebp
  800a84:	c3                   	ret

00800a85 <memset>:
  800a85:	55                   	push   %ebp
  800a86:	89 e5                	mov    %esp,%ebp
  800a88:	57                   	push   %edi
  800a89:	8b 55 08             	mov    0x8(%ebp),%edx
  800a8c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a8f:	85 c9                	test   %ecx,%ecx
  800a91:	74 24                	je     800ab7 <memset+0x32>
  800a93:	89 d0                	mov    %edx,%eax
  800a95:	09 c8                	or     %ecx,%eax
  800a97:	a8 03                	test   $0x3,%al
  800a99:	75 14                	jne    800aaf <memset+0x2a>
  800a9b:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a9f:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800aa5:	c1 e9 02             	shr    $0x2,%ecx
  800aa8:	89 d7                	mov    %edx,%edi
  800aaa:	fc                   	cld
  800aab:	f3 ab                	rep stos %eax,%es:(%edi)
  800aad:	eb 08                	jmp    800ab7 <memset+0x32>
  800aaf:	89 d7                	mov    %edx,%edi
  800ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab4:	fc                   	cld
  800ab5:	f3 aa                	rep stos %al,%es:(%edi)
  800ab7:	89 d0                	mov    %edx,%eax
  800ab9:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800abc:	c9                   	leave
  800abd:	c3                   	ret

00800abe <memmove>:
  800abe:	55                   	push   %ebp
  800abf:	89 e5                	mov    %esp,%ebp
  800ac1:	57                   	push   %edi
  800ac2:	56                   	push   %esi
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	8b 75 0c             	mov    0xc(%ebp),%esi
  800ac9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800acc:	39 c6                	cmp    %eax,%esi
  800ace:	73 32                	jae    800b02 <memmove+0x44>
  800ad0:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800ad3:	39 d0                	cmp    %edx,%eax
  800ad5:	73 2b                	jae    800b02 <memmove+0x44>
  800ad7:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800ada:	89 fe                	mov    %edi,%esi
  800adc:	09 ce                	or     %ecx,%esi
  800ade:	09 d6                	or     %edx,%esi
  800ae0:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800ae6:	75 0e                	jne    800af6 <memmove+0x38>
  800ae8:	83 ef 04             	sub    $0x4,%edi
  800aeb:	8d 72 fc             	lea    -0x4(%edx),%esi
  800aee:	c1 e9 02             	shr    $0x2,%ecx
  800af1:	fd                   	std
  800af2:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800af4:	eb 09                	jmp    800aff <memmove+0x41>
  800af6:	83 ef 01             	sub    $0x1,%edi
  800af9:	8d 72 ff             	lea    -0x1(%edx),%esi
  800afc:	fd                   	std
  800afd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aff:	fc                   	cld
  800b00:	eb 1a                	jmp    800b1c <memmove+0x5e>
  800b02:	89 c2                	mov    %eax,%edx
  800b04:	09 ca                	or     %ecx,%edx
  800b06:	09 f2                	or     %esi,%edx
  800b08:	f6 c2 03             	test   $0x3,%dl
  800b0b:	75 0a                	jne    800b17 <memmove+0x59>
  800b0d:	c1 e9 02             	shr    $0x2,%ecx
  800b10:	89 c7                	mov    %eax,%edi
  800b12:	fc                   	cld
  800b13:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800b15:	eb 05                	jmp    800b1c <memmove+0x5e>
  800b17:	89 c7                	mov    %eax,%edi
  800b19:	fc                   	cld
  800b1a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b1c:	5e                   	pop    %esi
  800b1d:	5f                   	pop    %edi
  800b1e:	5d                   	pop    %ebp
  800b1f:	c3                   	ret

00800b20 <memcpy>:
  800b20:	55                   	push   %ebp
  800b21:	89 e5                	mov    %esp,%ebp
  800b23:	83 ec 0c             	sub    $0xc,%esp
  800b26:	ff 75 10             	push   0x10(%ebp)
  800b29:	ff 75 0c             	push   0xc(%ebp)
  800b2c:	ff 75 08             	push   0x8(%ebp)
  800b2f:	e8 8a ff ff ff       	call   800abe <memmove>
  800b34:	c9                   	leave
  800b35:	c3                   	ret

00800b36 <memcmp>:
  800b36:	55                   	push   %ebp
  800b37:	89 e5                	mov    %esp,%ebp
  800b39:	56                   	push   %esi
  800b3a:	53                   	push   %ebx
  800b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b41:	89 c6                	mov    %eax,%esi
  800b43:	03 75 10             	add    0x10(%ebp),%esi
  800b46:	eb 06                	jmp    800b4e <memcmp+0x18>
  800b48:	83 c0 01             	add    $0x1,%eax
  800b4b:	83 c2 01             	add    $0x1,%edx
  800b4e:	39 f0                	cmp    %esi,%eax
  800b50:	74 14                	je     800b66 <memcmp+0x30>
  800b52:	0f b6 08             	movzbl (%eax),%ecx
  800b55:	0f b6 1a             	movzbl (%edx),%ebx
  800b58:	38 d9                	cmp    %bl,%cl
  800b5a:	74 ec                	je     800b48 <memcmp+0x12>
  800b5c:	0f b6 c1             	movzbl %cl,%eax
  800b5f:	0f b6 db             	movzbl %bl,%ebx
  800b62:	29 d8                	sub    %ebx,%eax
  800b64:	eb 05                	jmp    800b6b <memcmp+0x35>
  800b66:	b8 00 00 00 00       	mov    $0x0,%eax
  800b6b:	5b                   	pop    %ebx
  800b6c:	5e                   	pop    %esi
  800b6d:	5d                   	pop    %ebp
  800b6e:	c3                   	ret

00800b6f <memfind>:
  800b6f:	55                   	push   %ebp
  800b70:	89 e5                	mov    %esp,%ebp
  800b72:	8b 45 08             	mov    0x8(%ebp),%eax
  800b75:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b78:	89 c2                	mov    %eax,%edx
  800b7a:	03 55 10             	add    0x10(%ebp),%edx
  800b7d:	eb 03                	jmp    800b82 <memfind+0x13>
  800b7f:	83 c0 01             	add    $0x1,%eax
  800b82:	39 d0                	cmp    %edx,%eax
  800b84:	73 04                	jae    800b8a <memfind+0x1b>
  800b86:	38 08                	cmp    %cl,(%eax)
  800b88:	75 f5                	jne    800b7f <memfind+0x10>
  800b8a:	5d                   	pop    %ebp
  800b8b:	c3                   	ret

00800b8c <strtol>:
  800b8c:	55                   	push   %ebp
  800b8d:	89 e5                	mov    %esp,%ebp
  800b8f:	57                   	push   %edi
  800b90:	56                   	push   %esi
  800b91:	53                   	push   %ebx
  800b92:	8b 55 08             	mov    0x8(%ebp),%edx
  800b95:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b98:	eb 03                	jmp    800b9d <strtol+0x11>
  800b9a:	83 c2 01             	add    $0x1,%edx
  800b9d:	0f b6 02             	movzbl (%edx),%eax
  800ba0:	3c 20                	cmp    $0x20,%al
  800ba2:	74 f6                	je     800b9a <strtol+0xe>
  800ba4:	3c 09                	cmp    $0x9,%al
  800ba6:	74 f2                	je     800b9a <strtol+0xe>
  800ba8:	3c 2b                	cmp    $0x2b,%al
  800baa:	74 2a                	je     800bd6 <strtol+0x4a>
  800bac:	bf 00 00 00 00       	mov    $0x0,%edi
  800bb1:	3c 2d                	cmp    $0x2d,%al
  800bb3:	74 2b                	je     800be0 <strtol+0x54>
  800bb5:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800bbb:	75 0f                	jne    800bcc <strtol+0x40>
  800bbd:	80 3a 30             	cmpb   $0x30,(%edx)
  800bc0:	74 28                	je     800bea <strtol+0x5e>
  800bc2:	85 db                	test   %ebx,%ebx
  800bc4:	b8 0a 00 00 00       	mov    $0xa,%eax
  800bc9:	0f 44 d8             	cmove  %eax,%ebx
  800bcc:	b9 00 00 00 00       	mov    $0x0,%ecx
  800bd1:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800bd4:	eb 46                	jmp    800c1c <strtol+0x90>
  800bd6:	83 c2 01             	add    $0x1,%edx
  800bd9:	bf 00 00 00 00       	mov    $0x0,%edi
  800bde:	eb d5                	jmp    800bb5 <strtol+0x29>
  800be0:	83 c2 01             	add    $0x1,%edx
  800be3:	bf 01 00 00 00       	mov    $0x1,%edi
  800be8:	eb cb                	jmp    800bb5 <strtol+0x29>
  800bea:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bee:	74 0e                	je     800bfe <strtol+0x72>
  800bf0:	85 db                	test   %ebx,%ebx
  800bf2:	75 d8                	jne    800bcc <strtol+0x40>
  800bf4:	83 c2 01             	add    $0x1,%edx
  800bf7:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bfc:	eb ce                	jmp    800bcc <strtol+0x40>
  800bfe:	83 c2 02             	add    $0x2,%edx
  800c01:	bb 10 00 00 00       	mov    $0x10,%ebx
  800c06:	eb c4                	jmp    800bcc <strtol+0x40>
  800c08:	0f be c0             	movsbl %al,%eax
  800c0b:	83 e8 30             	sub    $0x30,%eax
  800c0e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c11:	7d 3a                	jge    800c4d <strtol+0xc1>
  800c13:	83 c2 01             	add    $0x1,%edx
  800c16:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800c1a:	01 c1                	add    %eax,%ecx
  800c1c:	0f b6 02             	movzbl (%edx),%eax
  800c1f:	8d 70 d0             	lea    -0x30(%eax),%esi
  800c22:	89 f3                	mov    %esi,%ebx
  800c24:	80 fb 09             	cmp    $0x9,%bl
  800c27:	76 df                	jbe    800c08 <strtol+0x7c>
  800c29:	8d 70 9f             	lea    -0x61(%eax),%esi
  800c2c:	89 f3                	mov    %esi,%ebx
  800c2e:	80 fb 19             	cmp    $0x19,%bl
  800c31:	77 08                	ja     800c3b <strtol+0xaf>
  800c33:	0f be c0             	movsbl %al,%eax
  800c36:	83 e8 57             	sub    $0x57,%eax
  800c39:	eb d3                	jmp    800c0e <strtol+0x82>
  800c3b:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c3e:	89 f3                	mov    %esi,%ebx
  800c40:	80 fb 19             	cmp    $0x19,%bl
  800c43:	77 08                	ja     800c4d <strtol+0xc1>
  800c45:	0f be c0             	movsbl %al,%eax
  800c48:	83 e8 37             	sub    $0x37,%eax
  800c4b:	eb c1                	jmp    800c0e <strtol+0x82>
  800c4d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c51:	74 05                	je     800c58 <strtol+0xcc>
  800c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c56:	89 10                	mov    %edx,(%eax)
  800c58:	89 c8                	mov    %ecx,%eax
  800c5a:	f7 d8                	neg    %eax
  800c5c:	85 ff                	test   %edi,%edi
  800c5e:	0f 45 c8             	cmovne %eax,%ecx
  800c61:	89 c8                	mov    %ecx,%eax
  800c63:	5b                   	pop    %ebx
  800c64:	5e                   	pop    %esi
  800c65:	5f                   	pop    %edi
  800c66:	5d                   	pop    %ebp
  800c67:	c3                   	ret

00800c68 <set_pgfault_handler>:
  800c68:	55                   	push   %ebp
  800c69:	89 e5                	mov    %esp,%ebp
  800c6b:	83 ec 08             	sub    $0x8,%esp
  800c6e:	83 3d 08 20 80 00 00 	cmpl   $0x0,0x802008
  800c75:	74 0a                	je     800c81 <set_pgfault_handler+0x19>
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7a:	a3 08 20 80 00       	mov    %eax,0x802008
  800c7f:	c9                   	leave
  800c80:	c3                   	ret
  800c81:	83 ec 04             	sub    $0x4,%esp
  800c84:	6a 07                	push   $0x7
  800c86:	68 00 f0 bf ee       	push   $0xeebff000
  800c8b:	6a 00                	push   $0x0
  800c8d:	e8 1e f5 ff ff       	call   8001b0 <sys_page_alloc>
  800c92:	83 c4 10             	add    $0x10,%esp
  800c95:	85 c0                	test   %eax,%eax
  800c97:	78 e6                	js     800c7f <set_pgfault_handler+0x17>
  800c99:	83 ec 08             	sub    $0x8,%esp
  800c9c:	68 ef 02 80 00       	push   $0x8002ef
  800ca1:	6a 00                	push   $0x0
  800ca3:	e8 98 f5 ff ff       	call   800240 <sys_env_set_pgfault_upcall>
  800ca8:	83 c4 10             	add    $0x10,%esp
  800cab:	85 c0                	test   %eax,%eax
  800cad:	79 c8                	jns    800c77 <set_pgfault_handler+0xf>
  800caf:	eb ce                	jmp    800c7f <set_pgfault_handler+0x17>
  800cb1:	66 90                	xchg   %ax,%ax
  800cb3:	66 90                	xchg   %ax,%ax
  800cb5:	66 90                	xchg   %ax,%ax
  800cb7:	66 90                	xchg   %ax,%ax
  800cb9:	66 90                	xchg   %ax,%ax
  800cbb:	66 90                	xchg   %ax,%ax
  800cbd:	66 90                	xchg   %ax,%ax
  800cbf:	90                   	nop

00800cc0 <__udivdi3>:
  800cc0:	f3 0f 1e fb          	endbr32
  800cc4:	55                   	push   %ebp
  800cc5:	89 e5                	mov    %esp,%ebp
  800cc7:	57                   	push   %edi
  800cc8:	56                   	push   %esi
  800cc9:	53                   	push   %ebx
  800cca:	83 ec 1c             	sub    $0x1c,%esp
  800ccd:	8b 7d 08             	mov    0x8(%ebp),%edi
  800cd0:	8b 45 14             	mov    0x14(%ebp),%eax
  800cd3:	8b 75 0c             	mov    0xc(%ebp),%esi
  800cd6:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800cd9:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  800cdc:	85 c0                	test   %eax,%eax
  800cde:	75 20                	jne    800d00 <__udivdi3+0x40>
  800ce0:	39 de                	cmp    %ebx,%esi
  800ce2:	73 54                	jae    800d38 <__udivdi3+0x78>
  800ce4:	89 f8                	mov    %edi,%eax
  800ce6:	31 ff                	xor    %edi,%edi
  800ce8:	89 f2                	mov    %esi,%edx
  800cea:	f7 f3                	div    %ebx
  800cec:	89 fa                	mov    %edi,%edx
  800cee:	83 c4 1c             	add    $0x1c,%esp
  800cf1:	5b                   	pop    %ebx
  800cf2:	5e                   	pop    %esi
  800cf3:	5f                   	pop    %edi
  800cf4:	5d                   	pop    %ebp
  800cf5:	c3                   	ret
  800cf6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800cfd:	00 
  800cfe:	66 90                	xchg   %ax,%ax
  800d00:	39 c6                	cmp    %eax,%esi
  800d02:	73 14                	jae    800d18 <__udivdi3+0x58>
  800d04:	31 ff                	xor    %edi,%edi
  800d06:	31 c0                	xor    %eax,%eax
  800d08:	89 fa                	mov    %edi,%edx
  800d0a:	83 c4 1c             	add    $0x1c,%esp
  800d0d:	5b                   	pop    %ebx
  800d0e:	5e                   	pop    %esi
  800d0f:	5f                   	pop    %edi
  800d10:	5d                   	pop    %ebp
  800d11:	c3                   	ret
  800d12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d18:	0f bd f8             	bsr    %eax,%edi
  800d1b:	83 f7 1f             	xor    $0x1f,%edi
  800d1e:	75 48                	jne    800d68 <__udivdi3+0xa8>
  800d20:	39 f0                	cmp    %esi,%eax
  800d22:	72 07                	jb     800d2b <__udivdi3+0x6b>
  800d24:	31 c0                	xor    %eax,%eax
  800d26:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  800d29:	72 dd                	jb     800d08 <__udivdi3+0x48>
  800d2b:	b8 01 00 00 00       	mov    $0x1,%eax
  800d30:	eb d6                	jmp    800d08 <__udivdi3+0x48>
  800d32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d38:	89 d9                	mov    %ebx,%ecx
  800d3a:	85 db                	test   %ebx,%ebx
  800d3c:	75 0b                	jne    800d49 <__udivdi3+0x89>
  800d3e:	b8 01 00 00 00       	mov    $0x1,%eax
  800d43:	31 d2                	xor    %edx,%edx
  800d45:	f7 f3                	div    %ebx
  800d47:	89 c1                	mov    %eax,%ecx
  800d49:	31 d2                	xor    %edx,%edx
  800d4b:	89 f0                	mov    %esi,%eax
  800d4d:	f7 f1                	div    %ecx
  800d4f:	89 c6                	mov    %eax,%esi
  800d51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800d54:	89 f7                	mov    %esi,%edi
  800d56:	f7 f1                	div    %ecx
  800d58:	89 fa                	mov    %edi,%edx
  800d5a:	83 c4 1c             	add    $0x1c,%esp
  800d5d:	5b                   	pop    %ebx
  800d5e:	5e                   	pop    %esi
  800d5f:	5f                   	pop    %edi
  800d60:	5d                   	pop    %ebp
  800d61:	c3                   	ret
  800d62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800d68:	89 f9                	mov    %edi,%ecx
  800d6a:	ba 20 00 00 00       	mov    $0x20,%edx
  800d6f:	29 fa                	sub    %edi,%edx
  800d71:	d3 e0                	shl    %cl,%eax
  800d73:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800d76:	89 d1                	mov    %edx,%ecx
  800d78:	89 d8                	mov    %ebx,%eax
  800d7a:	d3 e8                	shr    %cl,%eax
  800d7c:	89 c1                	mov    %eax,%ecx
  800d7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800d81:	09 c1                	or     %eax,%ecx
  800d83:	89 f0                	mov    %esi,%eax
  800d85:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  800d88:	89 f9                	mov    %edi,%ecx
  800d8a:	d3 e3                	shl    %cl,%ebx
  800d8c:	89 d1                	mov    %edx,%ecx
  800d8e:	d3 e8                	shr    %cl,%eax
  800d90:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  800d93:	89 f9                	mov    %edi,%ecx
  800d95:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  800d98:	d3 e6                	shl    %cl,%esi
  800d9a:	89 d1                	mov    %edx,%ecx
  800d9c:	d3 eb                	shr    %cl,%ebx
  800d9e:	09 f3                	or     %esi,%ebx
  800da0:	89 c6                	mov    %eax,%esi
  800da2:	89 f2                	mov    %esi,%edx
  800da4:	89 d8                	mov    %ebx,%eax
  800da6:	f7 75 e0             	divl   -0x20(%ebp)
  800da9:	89 d6                	mov    %edx,%esi
  800dab:	89 c3                	mov    %eax,%ebx
  800dad:	f7 65 dc             	mull   -0x24(%ebp)
  800db0:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800db3:	39 d6                	cmp    %edx,%esi
  800db5:	72 21                	jb     800dd8 <__udivdi3+0x118>
  800db7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800dba:	89 f9                	mov    %edi,%ecx
  800dbc:	d3 e2                	shl    %cl,%edx
  800dbe:	39 c2                	cmp    %eax,%edx
  800dc0:	73 07                	jae    800dc9 <__udivdi3+0x109>
  800dc2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dc5:	39 d6                	cmp    %edx,%esi
  800dc7:	74 0f                	je     800dd8 <__udivdi3+0x118>
  800dc9:	89 d8                	mov    %ebx,%eax
  800dcb:	31 ff                	xor    %edi,%edi
  800dcd:	e9 36 ff ff ff       	jmp    800d08 <__udivdi3+0x48>
  800dd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  800dd8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  800ddb:	31 ff                	xor    %edi,%edi
  800ddd:	e9 26 ff ff ff       	jmp    800d08 <__udivdi3+0x48>
  800de2:	66 90                	xchg   %ax,%ax
  800de4:	66 90                	xchg   %ax,%ax
  800de6:	66 90                	xchg   %ax,%ax
  800de8:	66 90                	xchg   %ax,%ax
  800dea:	66 90                	xchg   %ax,%ax
  800dec:	66 90                	xchg   %ax,%ax
  800dee:	66 90                	xchg   %ax,%ax

00800df0 <__umoddi3>:
  800df0:	f3 0f 1e fb          	endbr32
  800df4:	55                   	push   %ebp
  800df5:	89 e5                	mov    %esp,%ebp
  800df7:	57                   	push   %edi
  800df8:	56                   	push   %esi
  800df9:	53                   	push   %ebx
  800dfa:	83 ec 2c             	sub    $0x2c,%esp
  800dfd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800e00:	8b 45 14             	mov    0x14(%ebp),%eax
  800e03:	8b 75 08             	mov    0x8(%ebp),%esi
  800e06:	8b 7d 10             	mov    0x10(%ebp),%edi
  800e09:	89 da                	mov    %ebx,%edx
  800e0b:	85 c0                	test   %eax,%eax
  800e0d:	75 19                	jne    800e28 <__umoddi3+0x38>
  800e0f:	39 fb                	cmp    %edi,%ebx
  800e11:	73 5d                	jae    800e70 <__umoddi3+0x80>
  800e13:	89 f0                	mov    %esi,%eax
  800e15:	f7 f7                	div    %edi
  800e17:	89 d0                	mov    %edx,%eax
  800e19:	31 d2                	xor    %edx,%edx
  800e1b:	83 c4 2c             	add    $0x2c,%esp
  800e1e:	5b                   	pop    %ebx
  800e1f:	5e                   	pop    %esi
  800e20:	5f                   	pop    %edi
  800e21:	5d                   	pop    %ebp
  800e22:	c3                   	ret
  800e23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e28:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800e2b:	39 c3                	cmp    %eax,%ebx
  800e2d:	73 11                	jae    800e40 <__umoddi3+0x50>
  800e2f:	89 f0                	mov    %esi,%eax
  800e31:	83 c4 2c             	add    $0x2c,%esp
  800e34:	5b                   	pop    %ebx
  800e35:	5e                   	pop    %esi
  800e36:	5f                   	pop    %edi
  800e37:	5d                   	pop    %ebp
  800e38:	c3                   	ret
  800e39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  800e40:	0f bd c8             	bsr    %eax,%ecx
  800e43:	83 f1 1f             	xor    $0x1f,%ecx
  800e46:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800e49:	75 45                	jne    800e90 <__umoddi3+0xa0>
  800e4b:	39 d8                	cmp    %ebx,%eax
  800e4d:	0f 82 d5 00 00 00    	jb     800f28 <__umoddi3+0x138>
  800e53:	39 fe                	cmp    %edi,%esi
  800e55:	0f 83 cd 00 00 00    	jae    800f28 <__umoddi3+0x138>
  800e5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e5e:	83 c4 2c             	add    $0x2c,%esp
  800e61:	5b                   	pop    %ebx
  800e62:	5e                   	pop    %esi
  800e63:	5f                   	pop    %edi
  800e64:	5d                   	pop    %ebp
  800e65:	c3                   	ret
  800e66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  800e6d:	00 
  800e6e:	66 90                	xchg   %ax,%ax
  800e70:	89 f9                	mov    %edi,%ecx
  800e72:	85 ff                	test   %edi,%edi
  800e74:	75 0b                	jne    800e81 <__umoddi3+0x91>
  800e76:	b8 01 00 00 00       	mov    $0x1,%eax
  800e7b:	31 d2                	xor    %edx,%edx
  800e7d:	f7 f7                	div    %edi
  800e7f:	89 c1                	mov    %eax,%ecx
  800e81:	89 d8                	mov    %ebx,%eax
  800e83:	31 d2                	xor    %edx,%edx
  800e85:	f7 f1                	div    %ecx
  800e87:	89 f0                	mov    %esi,%eax
  800e89:	f7 f1                	div    %ecx
  800e8b:	eb 8a                	jmp    800e17 <__umoddi3+0x27>
  800e8d:	8d 76 00             	lea    0x0(%esi),%esi
  800e90:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800e93:	ba 20 00 00 00       	mov    $0x20,%edx
  800e98:	29 ca                	sub    %ecx,%edx
  800e9a:	d3 e0                	shl    %cl,%eax
  800e9c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e9f:	89 d1                	mov    %edx,%ecx
  800ea1:	89 f8                	mov    %edi,%eax
  800ea3:	d3 e8                	shr    %cl,%eax
  800ea5:	89 55 e0             	mov    %edx,-0x20(%ebp)
  800ea8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eac:	89 c2                	mov    %eax,%edx
  800eae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800eb1:	d3 e7                	shl    %cl,%edi
  800eb3:	09 c2                	or     %eax,%edx
  800eb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800eb8:	89 7d d8             	mov    %edi,-0x28(%ebp)
  800ebb:	89 f7                	mov    %esi,%edi
  800ebd:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800ec0:	89 da                	mov    %ebx,%edx
  800ec2:	89 c1                	mov    %eax,%ecx
  800ec4:	d3 ea                	shr    %cl,%edx
  800ec6:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800eca:	d3 e3                	shl    %cl,%ebx
  800ecc:	89 c1                	mov    %eax,%ecx
  800ece:	d3 ef                	shr    %cl,%edi
  800ed0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  800ed4:	89 f8                	mov    %edi,%eax
  800ed6:	d3 e6                	shl    %cl,%esi
  800ed8:	09 d8                	or     %ebx,%eax
  800eda:	f7 75 dc             	divl   -0x24(%ebp)
  800edd:	89 d3                	mov    %edx,%ebx
  800edf:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  800ee2:	89 f7                	mov    %esi,%edi
  800ee4:	f7 65 d8             	mull   -0x28(%ebp)
  800ee7:	89 c6                	mov    %eax,%esi
  800ee9:	89 d1                	mov    %edx,%ecx
  800eeb:	39 d3                	cmp    %edx,%ebx
  800eed:	72 06                	jb     800ef5 <__umoddi3+0x105>
  800eef:	75 0e                	jne    800eff <__umoddi3+0x10f>
  800ef1:	39 c7                	cmp    %eax,%edi
  800ef3:	73 0a                	jae    800eff <__umoddi3+0x10f>
  800ef5:	2b 45 d8             	sub    -0x28(%ebp),%eax
  800ef8:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  800efb:	89 d1                	mov    %edx,%ecx
  800efd:	89 c6                	mov    %eax,%esi
  800eff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800f02:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800f05:	29 f0                	sub    %esi,%eax
  800f07:	19 cb                	sbb    %ecx,%ebx
  800f09:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  800f0d:	89 da                	mov    %ebx,%edx
  800f0f:	d3 e2                	shl    %cl,%edx
  800f11:	89 f9                	mov    %edi,%ecx
  800f13:	d3 e8                	shr    %cl,%eax
  800f15:	d3 eb                	shr    %cl,%ebx
  800f17:	09 d0                	or     %edx,%eax
  800f19:	89 da                	mov    %ebx,%edx
  800f1b:	83 c4 2c             	add    $0x2c,%esp
  800f1e:	5b                   	pop    %ebx
  800f1f:	5e                   	pop    %esi
  800f20:	5f                   	pop    %edi
  800f21:	5d                   	pop    %ebp
  800f22:	c3                   	ret
  800f23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  800f28:	89 da                	mov    %ebx,%edx
  800f2a:	29 fe                	sub    %edi,%esi
  800f2c:	19 c2                	sbb    %eax,%edx
  800f2e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  800f31:	e9 25 ff ff ff       	jmp    800e5b <__umoddi3+0x6b>
