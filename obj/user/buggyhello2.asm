
obj/user/buggyhello2:     formato del fichero elf32-i386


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
  800039:	68 00 00 10 00       	push   $0x100000
  80003e:	ff 35 00 20 80 00    	push   0x802000
  800044:	e8 aa 00 00 00       	call   8000f3 <sys_cputs>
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
  800059:	e8 01 01 00 00       	call   80015f <sys_getenvid>
  80005e:	85 c0                	test   %eax,%eax
  800060:	78 12                	js     800074 <libmain+0x26>
  800062:	25 ff 03 00 00       	and    $0x3ff,%eax
  800067:	c1 e0 07             	shl    $0x7,%eax
  80006a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80006f:	a3 08 20 80 00       	mov    %eax,0x802008
  800074:	85 db                	test   %ebx,%ebx
  800076:	7e 07                	jle    80007f <libmain+0x31>
  800078:	8b 06                	mov    (%esi),%eax
  80007a:	a3 04 20 80 00       	mov    %eax,0x802004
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
  8000a0:	e8 98 00 00 00       	call   80013d <sys_env_destroy>
  8000a5:	83 c4 10             	add    $0x10,%esp
  8000a8:	c9                   	leave
  8000a9:	c3                   	ret

008000aa <syscall>:
  8000aa:	55                   	push   %ebp
  8000ab:	89 e5                	mov    %esp,%ebp
  8000ad:	57                   	push   %edi
  8000ae:	56                   	push   %esi
  8000af:	53                   	push   %ebx
  8000b0:	83 ec 1c             	sub    $0x1c,%esp
  8000b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000b6:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000b9:	89 ca                	mov    %ecx,%edx
  8000bb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000be:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000c1:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000c4:	8b 75 14             	mov    0x14(%ebp),%esi
  8000c7:	cd 30                	int    $0x30
  8000c9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000cd:	74 04                	je     8000d3 <syscall+0x29>
  8000cf:	85 c0                	test   %eax,%eax
  8000d1:	7f 08                	jg     8000db <syscall+0x31>
  8000d3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000d6:	5b                   	pop    %ebx
  8000d7:	5e                   	pop    %esi
  8000d8:	5f                   	pop    %edi
  8000d9:	5d                   	pop    %ebp
  8000da:	c3                   	ret
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	50                   	push   %eax
  8000df:	ff 75 e0             	push   -0x20(%ebp)
  8000e2:	68 d8 0e 80 00       	push   $0x800ed8
  8000e7:	6a 1e                	push   $0x1e
  8000e9:	68 f5 0e 80 00       	push   $0x800ef5
  8000ee:	e8 f6 01 00 00       	call   8002e9 <_panic>

008000f3 <sys_cputs>:
  8000f3:	55                   	push   %ebp
  8000f4:	89 e5                	mov    %esp,%ebp
  8000f6:	83 ec 08             	sub    $0x8,%esp
  8000f9:	6a 00                	push   $0x0
  8000fb:	6a 00                	push   $0x0
  8000fd:	6a 00                	push   $0x0
  8000ff:	ff 75 0c             	push   0xc(%ebp)
  800102:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800105:	ba 00 00 00 00       	mov    $0x0,%edx
  80010a:	b8 00 00 00 00       	mov    $0x0,%eax
  80010f:	e8 96 ff ff ff       	call   8000aa <syscall>
  800114:	83 c4 10             	add    $0x10,%esp
  800117:	c9                   	leave
  800118:	c3                   	ret

00800119 <sys_cgetc>:
  800119:	55                   	push   %ebp
  80011a:	89 e5                	mov    %esp,%ebp
  80011c:	83 ec 08             	sub    $0x8,%esp
  80011f:	6a 00                	push   $0x0
  800121:	6a 00                	push   $0x0
  800123:	6a 00                	push   $0x0
  800125:	6a 00                	push   $0x0
  800127:	b9 00 00 00 00       	mov    $0x0,%ecx
  80012c:	ba 00 00 00 00       	mov    $0x0,%edx
  800131:	b8 01 00 00 00       	mov    $0x1,%eax
  800136:	e8 6f ff ff ff       	call   8000aa <syscall>
  80013b:	c9                   	leave
  80013c:	c3                   	ret

0080013d <sys_env_destroy>:
  80013d:	55                   	push   %ebp
  80013e:	89 e5                	mov    %esp,%ebp
  800140:	83 ec 08             	sub    $0x8,%esp
  800143:	6a 00                	push   $0x0
  800145:	6a 00                	push   $0x0
  800147:	6a 00                	push   $0x0
  800149:	6a 00                	push   $0x0
  80014b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80014e:	ba 01 00 00 00       	mov    $0x1,%edx
  800153:	b8 03 00 00 00       	mov    $0x3,%eax
  800158:	e8 4d ff ff ff       	call   8000aa <syscall>
  80015d:	c9                   	leave
  80015e:	c3                   	ret

0080015f <sys_getenvid>:
  80015f:	55                   	push   %ebp
  800160:	89 e5                	mov    %esp,%ebp
  800162:	83 ec 08             	sub    $0x8,%esp
  800165:	6a 00                	push   $0x0
  800167:	6a 00                	push   $0x0
  800169:	6a 00                	push   $0x0
  80016b:	6a 00                	push   $0x0
  80016d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800172:	ba 00 00 00 00       	mov    $0x0,%edx
  800177:	b8 02 00 00 00       	mov    $0x2,%eax
  80017c:	e8 29 ff ff ff       	call   8000aa <syscall>
  800181:	c9                   	leave
  800182:	c3                   	ret

00800183 <sys_yield>:
  800183:	55                   	push   %ebp
  800184:	89 e5                	mov    %esp,%ebp
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	6a 00                	push   $0x0
  80018b:	6a 00                	push   $0x0
  80018d:	6a 00                	push   $0x0
  80018f:	6a 00                	push   $0x0
  800191:	b9 00 00 00 00       	mov    $0x0,%ecx
  800196:	ba 00 00 00 00       	mov    $0x0,%edx
  80019b:	b8 0a 00 00 00       	mov    $0xa,%eax
  8001a0:	e8 05 ff ff ff       	call   8000aa <syscall>
  8001a5:	83 c4 10             	add    $0x10,%esp
  8001a8:	c9                   	leave
  8001a9:	c3                   	ret

008001aa <sys_page_alloc>:
  8001aa:	55                   	push   %ebp
  8001ab:	89 e5                	mov    %esp,%ebp
  8001ad:	83 ec 08             	sub    $0x8,%esp
  8001b0:	6a 00                	push   $0x0
  8001b2:	6a 00                	push   $0x0
  8001b4:	ff 75 10             	push   0x10(%ebp)
  8001b7:	ff 75 0c             	push   0xc(%ebp)
  8001ba:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001bd:	ba 01 00 00 00       	mov    $0x1,%edx
  8001c2:	b8 04 00 00 00       	mov    $0x4,%eax
  8001c7:	e8 de fe ff ff       	call   8000aa <syscall>
  8001cc:	c9                   	leave
  8001cd:	c3                   	ret

008001ce <sys_page_map>:
  8001ce:	55                   	push   %ebp
  8001cf:	89 e5                	mov    %esp,%ebp
  8001d1:	83 ec 08             	sub    $0x8,%esp
  8001d4:	ff 75 18             	push   0x18(%ebp)
  8001d7:	ff 75 14             	push   0x14(%ebp)
  8001da:	ff 75 10             	push   0x10(%ebp)
  8001dd:	ff 75 0c             	push   0xc(%ebp)
  8001e0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001e3:	ba 01 00 00 00       	mov    $0x1,%edx
  8001e8:	b8 05 00 00 00       	mov    $0x5,%eax
  8001ed:	e8 b8 fe ff ff       	call   8000aa <syscall>
  8001f2:	c9                   	leave
  8001f3:	c3                   	ret

008001f4 <sys_page_unmap>:
  8001f4:	55                   	push   %ebp
  8001f5:	89 e5                	mov    %esp,%ebp
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	6a 00                	push   $0x0
  8001fc:	6a 00                	push   $0x0
  8001fe:	6a 00                	push   $0x0
  800200:	ff 75 0c             	push   0xc(%ebp)
  800203:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800206:	ba 01 00 00 00       	mov    $0x1,%edx
  80020b:	b8 06 00 00 00       	mov    $0x6,%eax
  800210:	e8 95 fe ff ff       	call   8000aa <syscall>
  800215:	c9                   	leave
  800216:	c3                   	ret

00800217 <sys_env_set_status>:
  800217:	55                   	push   %ebp
  800218:	89 e5                	mov    %esp,%ebp
  80021a:	83 ec 08             	sub    $0x8,%esp
  80021d:	6a 00                	push   $0x0
  80021f:	6a 00                	push   $0x0
  800221:	6a 00                	push   $0x0
  800223:	ff 75 0c             	push   0xc(%ebp)
  800226:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800229:	ba 01 00 00 00       	mov    $0x1,%edx
  80022e:	b8 08 00 00 00       	mov    $0x8,%eax
  800233:	e8 72 fe ff ff       	call   8000aa <syscall>
  800238:	c9                   	leave
  800239:	c3                   	ret

0080023a <sys_env_set_pgfault_upcall>:
  80023a:	55                   	push   %ebp
  80023b:	89 e5                	mov    %esp,%ebp
  80023d:	83 ec 08             	sub    $0x8,%esp
  800240:	6a 00                	push   $0x0
  800242:	6a 00                	push   $0x0
  800244:	6a 00                	push   $0x0
  800246:	ff 75 0c             	push   0xc(%ebp)
  800249:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80024c:	ba 01 00 00 00       	mov    $0x1,%edx
  800251:	b8 09 00 00 00       	mov    $0x9,%eax
  800256:	e8 4f fe ff ff       	call   8000aa <syscall>
  80025b:	c9                   	leave
  80025c:	c3                   	ret

0080025d <sys_ipc_try_send>:
  80025d:	55                   	push   %ebp
  80025e:	89 e5                	mov    %esp,%ebp
  800260:	83 ec 08             	sub    $0x8,%esp
  800263:	6a 00                	push   $0x0
  800265:	ff 75 14             	push   0x14(%ebp)
  800268:	ff 75 10             	push   0x10(%ebp)
  80026b:	ff 75 0c             	push   0xc(%ebp)
  80026e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800271:	ba 00 00 00 00       	mov    $0x0,%edx
  800276:	b8 0b 00 00 00       	mov    $0xb,%eax
  80027b:	e8 2a fe ff ff       	call   8000aa <syscall>
  800280:	c9                   	leave
  800281:	c3                   	ret

00800282 <sys_ipc_recv>:
  800282:	55                   	push   %ebp
  800283:	89 e5                	mov    %esp,%ebp
  800285:	83 ec 08             	sub    $0x8,%esp
  800288:	6a 00                	push   $0x0
  80028a:	6a 00                	push   $0x0
  80028c:	6a 00                	push   $0x0
  80028e:	6a 00                	push   $0x0
  800290:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800293:	ba 01 00 00 00       	mov    $0x1,%edx
  800298:	b8 0c 00 00 00       	mov    $0xc,%eax
  80029d:	e8 08 fe ff ff       	call   8000aa <syscall>
  8002a2:	c9                   	leave
  8002a3:	c3                   	ret

008002a4 <sys_env_get_priority>:
  8002a4:	55                   	push   %ebp
  8002a5:	89 e5                	mov    %esp,%ebp
  8002a7:	83 ec 08             	sub    $0x8,%esp
  8002aa:	6a 00                	push   $0x0
  8002ac:	6a 00                	push   $0x0
  8002ae:	6a 00                	push   $0x0
  8002b0:	6a 00                	push   $0x0
  8002b2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002b5:	ba 00 00 00 00       	mov    $0x0,%edx
  8002ba:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002bf:	e8 e6 fd ff ff       	call   8000aa <syscall>
  8002c4:	c9                   	leave
  8002c5:	c3                   	ret

008002c6 <sys_env_set_priority>:
  8002c6:	55                   	push   %ebp
  8002c7:	89 e5                	mov    %esp,%ebp
  8002c9:	83 ec 08             	sub    $0x8,%esp
  8002cc:	6a 00                	push   $0x0
  8002ce:	6a 00                	push   $0x0
  8002d0:	6a 00                	push   $0x0
  8002d2:	ff 75 0c             	push   0xc(%ebp)
  8002d5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002d8:	ba 00 00 00 00       	mov    $0x0,%edx
  8002dd:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002e2:	e8 c3 fd ff ff       	call   8000aa <syscall>
  8002e7:	c9                   	leave
  8002e8:	c3                   	ret

008002e9 <_panic>:
  8002e9:	55                   	push   %ebp
  8002ea:	89 e5                	mov    %esp,%ebp
  8002ec:	56                   	push   %esi
  8002ed:	53                   	push   %ebx
  8002ee:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002f1:	8b 35 04 20 80 00    	mov    0x802004,%esi
  8002f7:	e8 63 fe ff ff       	call   80015f <sys_getenvid>
  8002fc:	83 ec 0c             	sub    $0xc,%esp
  8002ff:	ff 75 0c             	push   0xc(%ebp)
  800302:	ff 75 08             	push   0x8(%ebp)
  800305:	56                   	push   %esi
  800306:	50                   	push   %eax
  800307:	68 bc 0f 80 00       	push   $0x800fbc
  80030c:	e8 b3 00 00 00       	call   8003c4 <cprintf>
  800311:	83 c4 18             	add    $0x18,%esp
  800314:	53                   	push   %ebx
  800315:	ff 75 10             	push   0x10(%ebp)
  800318:	e8 56 00 00 00       	call   800373 <vcprintf>
  80031d:	c7 04 24 cc 0e 80 00 	movl   $0x800ecc,(%esp)
  800324:	e8 9b 00 00 00       	call   8003c4 <cprintf>
  800329:	83 c4 10             	add    $0x10,%esp
  80032c:	cc                   	int3
  80032d:	eb fd                	jmp    80032c <_panic+0x43>

0080032f <putch>:
  80032f:	55                   	push   %ebp
  800330:	89 e5                	mov    %esp,%ebp
  800332:	53                   	push   %ebx
  800333:	83 ec 04             	sub    $0x4,%esp
  800336:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800339:	8b 13                	mov    (%ebx),%edx
  80033b:	8d 42 01             	lea    0x1(%edx),%eax
  80033e:	89 03                	mov    %eax,(%ebx)
  800340:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800343:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800347:	3d ff 00 00 00       	cmp    $0xff,%eax
  80034c:	74 09                	je     800357 <putch+0x28>
  80034e:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  800352:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800355:	c9                   	leave
  800356:	c3                   	ret
  800357:	83 ec 08             	sub    $0x8,%esp
  80035a:	68 ff 00 00 00       	push   $0xff
  80035f:	8d 43 08             	lea    0x8(%ebx),%eax
  800362:	50                   	push   %eax
  800363:	e8 8b fd ff ff       	call   8000f3 <sys_cputs>
  800368:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80036e:	83 c4 10             	add    $0x10,%esp
  800371:	eb db                	jmp    80034e <putch+0x1f>

00800373 <vcprintf>:
  800373:	55                   	push   %ebp
  800374:	89 e5                	mov    %esp,%ebp
  800376:	81 ec 18 01 00 00    	sub    $0x118,%esp
  80037c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800383:	00 00 00 
  800386:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80038d:	00 00 00 
  800390:	ff 75 0c             	push   0xc(%ebp)
  800393:	ff 75 08             	push   0x8(%ebp)
  800396:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80039c:	50                   	push   %eax
  80039d:	68 2f 03 80 00       	push   $0x80032f
  8003a2:	e8 74 01 00 00       	call   80051b <vprintfmt>
  8003a7:	83 c4 08             	add    $0x8,%esp
  8003aa:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003b0:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003b6:	50                   	push   %eax
  8003b7:	e8 37 fd ff ff       	call   8000f3 <sys_cputs>
  8003bc:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003c2:	c9                   	leave
  8003c3:	c3                   	ret

008003c4 <cprintf>:
  8003c4:	55                   	push   %ebp
  8003c5:	89 e5                	mov    %esp,%ebp
  8003c7:	83 ec 10             	sub    $0x10,%esp
  8003ca:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003cd:	50                   	push   %eax
  8003ce:	ff 75 08             	push   0x8(%ebp)
  8003d1:	e8 9d ff ff ff       	call   800373 <vcprintf>
  8003d6:	c9                   	leave
  8003d7:	c3                   	ret

008003d8 <printnum>:
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
  8003db:	57                   	push   %edi
  8003dc:	56                   	push   %esi
  8003dd:	53                   	push   %ebx
  8003de:	83 ec 1c             	sub    $0x1c,%esp
  8003e1:	89 c7                	mov    %eax,%edi
  8003e3:	89 d6                	mov    %edx,%esi
  8003e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003eb:	89 d1                	mov    %edx,%ecx
  8003ed:	89 c2                	mov    %eax,%edx
  8003ef:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003f2:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8003f8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003fb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003fe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800405:	39 c2                	cmp    %eax,%edx
  800407:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  80040a:	72 3e                	jb     80044a <printnum+0x72>
  80040c:	83 ec 0c             	sub    $0xc,%esp
  80040f:	ff 75 18             	push   0x18(%ebp)
  800412:	83 eb 01             	sub    $0x1,%ebx
  800415:	53                   	push   %ebx
  800416:	50                   	push   %eax
  800417:	83 ec 08             	sub    $0x8,%esp
  80041a:	ff 75 e4             	push   -0x1c(%ebp)
  80041d:	ff 75 e0             	push   -0x20(%ebp)
  800420:	ff 75 dc             	push   -0x24(%ebp)
  800423:	ff 75 d8             	push   -0x28(%ebp)
  800426:	e8 15 08 00 00       	call   800c40 <__udivdi3>
  80042b:	83 c4 18             	add    $0x18,%esp
  80042e:	52                   	push   %edx
  80042f:	50                   	push   %eax
  800430:	89 f2                	mov    %esi,%edx
  800432:	89 f8                	mov    %edi,%eax
  800434:	e8 9f ff ff ff       	call   8003d8 <printnum>
  800439:	83 c4 20             	add    $0x20,%esp
  80043c:	eb 13                	jmp    800451 <printnum+0x79>
  80043e:	83 ec 08             	sub    $0x8,%esp
  800441:	56                   	push   %esi
  800442:	ff 75 18             	push   0x18(%ebp)
  800445:	ff d7                	call   *%edi
  800447:	83 c4 10             	add    $0x10,%esp
  80044a:	83 eb 01             	sub    $0x1,%ebx
  80044d:	85 db                	test   %ebx,%ebx
  80044f:	7f ed                	jg     80043e <printnum+0x66>
  800451:	83 ec 08             	sub    $0x8,%esp
  800454:	56                   	push   %esi
  800455:	83 ec 04             	sub    $0x4,%esp
  800458:	ff 75 e4             	push   -0x1c(%ebp)
  80045b:	ff 75 e0             	push   -0x20(%ebp)
  80045e:	ff 75 dc             	push   -0x24(%ebp)
  800461:	ff 75 d8             	push   -0x28(%ebp)
  800464:	e8 07 09 00 00       	call   800d70 <__umoddi3>
  800469:	83 c4 14             	add    $0x14,%esp
  80046c:	0f be 80 03 0f 80 00 	movsbl 0x800f03(%eax),%eax
  800473:	50                   	push   %eax
  800474:	ff d7                	call   *%edi
  800476:	83 c4 10             	add    $0x10,%esp
  800479:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80047c:	5b                   	pop    %ebx
  80047d:	5e                   	pop    %esi
  80047e:	5f                   	pop    %edi
  80047f:	5d                   	pop    %ebp
  800480:	c3                   	ret

00800481 <getuint>:
  800481:	83 fa 01             	cmp    $0x1,%edx
  800484:	7f 13                	jg     800499 <getuint+0x18>
  800486:	85 d2                	test   %edx,%edx
  800488:	74 1c                	je     8004a6 <getuint+0x25>
  80048a:	8b 10                	mov    (%eax),%edx
  80048c:	8d 4a 04             	lea    0x4(%edx),%ecx
  80048f:	89 08                	mov    %ecx,(%eax)
  800491:	8b 02                	mov    (%edx),%eax
  800493:	ba 00 00 00 00       	mov    $0x0,%edx
  800498:	c3                   	ret
  800499:	8b 10                	mov    (%eax),%edx
  80049b:	8d 4a 08             	lea    0x8(%edx),%ecx
  80049e:	89 08                	mov    %ecx,(%eax)
  8004a0:	8b 02                	mov    (%edx),%eax
  8004a2:	8b 52 04             	mov    0x4(%edx),%edx
  8004a5:	c3                   	ret
  8004a6:	8b 10                	mov    (%eax),%edx
  8004a8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004ab:	89 08                	mov    %ecx,(%eax)
  8004ad:	8b 02                	mov    (%edx),%eax
  8004af:	ba 00 00 00 00       	mov    $0x0,%edx
  8004b4:	c3                   	ret

008004b5 <getint>:
  8004b5:	83 fa 01             	cmp    $0x1,%edx
  8004b8:	7f 0f                	jg     8004c9 <getint+0x14>
  8004ba:	85 d2                	test   %edx,%edx
  8004bc:	74 18                	je     8004d6 <getint+0x21>
  8004be:	8b 10                	mov    (%eax),%edx
  8004c0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004c3:	89 08                	mov    %ecx,(%eax)
  8004c5:	8b 02                	mov    (%edx),%eax
  8004c7:	99                   	cltd
  8004c8:	c3                   	ret
  8004c9:	8b 10                	mov    (%eax),%edx
  8004cb:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004ce:	89 08                	mov    %ecx,(%eax)
  8004d0:	8b 02                	mov    (%edx),%eax
  8004d2:	8b 52 04             	mov    0x4(%edx),%edx
  8004d5:	c3                   	ret
  8004d6:	8b 10                	mov    (%eax),%edx
  8004d8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004db:	89 08                	mov    %ecx,(%eax)
  8004dd:	8b 02                	mov    (%edx),%eax
  8004df:	99                   	cltd
  8004e0:	c3                   	ret

008004e1 <sprintputch>:
  8004e1:	55                   	push   %ebp
  8004e2:	89 e5                	mov    %esp,%ebp
  8004e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e7:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004eb:	8b 10                	mov    (%eax),%edx
  8004ed:	3b 50 04             	cmp    0x4(%eax),%edx
  8004f0:	73 0a                	jae    8004fc <sprintputch+0x1b>
  8004f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004f5:	89 08                	mov    %ecx,(%eax)
  8004f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fa:	88 02                	mov    %al,(%edx)
  8004fc:	5d                   	pop    %ebp
  8004fd:	c3                   	ret

008004fe <printfmt>:
  8004fe:	55                   	push   %ebp
  8004ff:	89 e5                	mov    %esp,%ebp
  800501:	83 ec 08             	sub    $0x8,%esp
  800504:	8d 45 14             	lea    0x14(%ebp),%eax
  800507:	50                   	push   %eax
  800508:	ff 75 10             	push   0x10(%ebp)
  80050b:	ff 75 0c             	push   0xc(%ebp)
  80050e:	ff 75 08             	push   0x8(%ebp)
  800511:	e8 05 00 00 00       	call   80051b <vprintfmt>
  800516:	83 c4 10             	add    $0x10,%esp
  800519:	c9                   	leave
  80051a:	c3                   	ret

0080051b <vprintfmt>:
  80051b:	55                   	push   %ebp
  80051c:	89 e5                	mov    %esp,%ebp
  80051e:	57                   	push   %edi
  80051f:	56                   	push   %esi
  800520:	53                   	push   %ebx
  800521:	83 ec 2c             	sub    $0x2c,%esp
  800524:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800527:	8b 75 0c             	mov    0xc(%ebp),%esi
  80052a:	8b 7d 10             	mov    0x10(%ebp),%edi
  80052d:	eb 0a                	jmp    800539 <vprintfmt+0x1e>
  80052f:	83 ec 08             	sub    $0x8,%esp
  800532:	56                   	push   %esi
  800533:	50                   	push   %eax
  800534:	ff d3                	call   *%ebx
  800536:	83 c4 10             	add    $0x10,%esp
  800539:	83 c7 01             	add    $0x1,%edi
  80053c:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800540:	83 f8 25             	cmp    $0x25,%eax
  800543:	74 0c                	je     800551 <vprintfmt+0x36>
  800545:	85 c0                	test   %eax,%eax
  800547:	75 e6                	jne    80052f <vprintfmt+0x14>
  800549:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80054c:	5b                   	pop    %ebx
  80054d:	5e                   	pop    %esi
  80054e:	5f                   	pop    %edi
  80054f:	5d                   	pop    %ebp
  800550:	c3                   	ret
  800551:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800555:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80055c:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  800563:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  80056a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80056f:	8d 47 01             	lea    0x1(%edi),%eax
  800572:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800575:	0f b6 17             	movzbl (%edi),%edx
  800578:	8d 42 dd             	lea    -0x23(%edx),%eax
  80057b:	3c 55                	cmp    $0x55,%al
  80057d:	0f 87 c3 02 00 00    	ja     800846 <vprintfmt+0x32b>
  800583:	0f b6 c0             	movzbl %al,%eax
  800586:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  80058d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800590:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800594:	eb d9                	jmp    80056f <vprintfmt+0x54>
  800596:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800599:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  80059d:	eb d0                	jmp    80056f <vprintfmt+0x54>
  80059f:	0f b6 d2             	movzbl %dl,%edx
  8005a2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8005aa:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8005ad:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005b0:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005b4:	0f be 17             	movsbl (%edi),%edx
  8005b7:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005ba:	83 f9 09             	cmp    $0x9,%ecx
  8005bd:	77 52                	ja     800611 <vprintfmt+0xf6>
  8005bf:	83 c7 01             	add    $0x1,%edi
  8005c2:	eb e9                	jmp    8005ad <vprintfmt+0x92>
  8005c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ca:	89 55 14             	mov    %edx,0x14(%ebp)
  8005cd:	8b 00                	mov    (%eax),%eax
  8005cf:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005d2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005d5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005d9:	79 94                	jns    80056f <vprintfmt+0x54>
  8005db:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005de:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005e1:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005e8:	eb 85                	jmp    80056f <vprintfmt+0x54>
  8005ea:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005ed:	85 d2                	test   %edx,%edx
  8005ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8005f4:	0f 49 c2             	cmovns %edx,%eax
  8005f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005fa:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005fd:	e9 6d ff ff ff       	jmp    80056f <vprintfmt+0x54>
  800602:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800605:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  80060c:	e9 5e ff ff ff       	jmp    80056f <vprintfmt+0x54>
  800611:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800614:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800617:	eb bc                	jmp    8005d5 <vprintfmt+0xba>
  800619:	83 c1 01             	add    $0x1,%ecx
  80061c:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80061f:	e9 4b ff ff ff       	jmp    80056f <vprintfmt+0x54>
  800624:	8b 45 14             	mov    0x14(%ebp),%eax
  800627:	8d 50 04             	lea    0x4(%eax),%edx
  80062a:	89 55 14             	mov    %edx,0x14(%ebp)
  80062d:	83 ec 08             	sub    $0x8,%esp
  800630:	56                   	push   %esi
  800631:	ff 30                	push   (%eax)
  800633:	ff d3                	call   *%ebx
  800635:	83 c4 10             	add    $0x10,%esp
  800638:	e9 a0 01 00 00       	jmp    8007dd <vprintfmt+0x2c2>
  80063d:	8b 45 14             	mov    0x14(%ebp),%eax
  800640:	8d 50 04             	lea    0x4(%eax),%edx
  800643:	89 55 14             	mov    %edx,0x14(%ebp)
  800646:	8b 10                	mov    (%eax),%edx
  800648:	89 d0                	mov    %edx,%eax
  80064a:	f7 d8                	neg    %eax
  80064c:	0f 48 c2             	cmovs  %edx,%eax
  80064f:	83 f8 08             	cmp    $0x8,%eax
  800652:	7f 20                	jg     800674 <vprintfmt+0x159>
  800654:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  80065b:	85 d2                	test   %edx,%edx
  80065d:	74 15                	je     800674 <vprintfmt+0x159>
  80065f:	52                   	push   %edx
  800660:	68 24 0f 80 00       	push   $0x800f24
  800665:	56                   	push   %esi
  800666:	53                   	push   %ebx
  800667:	e8 92 fe ff ff       	call   8004fe <printfmt>
  80066c:	83 c4 10             	add    $0x10,%esp
  80066f:	e9 69 01 00 00       	jmp    8007dd <vprintfmt+0x2c2>
  800674:	50                   	push   %eax
  800675:	68 1b 0f 80 00       	push   $0x800f1b
  80067a:	56                   	push   %esi
  80067b:	53                   	push   %ebx
  80067c:	e8 7d fe ff ff       	call   8004fe <printfmt>
  800681:	83 c4 10             	add    $0x10,%esp
  800684:	e9 54 01 00 00       	jmp    8007dd <vprintfmt+0x2c2>
  800689:	8b 45 14             	mov    0x14(%ebp),%eax
  80068c:	8d 50 04             	lea    0x4(%eax),%edx
  80068f:	89 55 14             	mov    %edx,0x14(%ebp)
  800692:	8b 08                	mov    (%eax),%ecx
  800694:	85 c9                	test   %ecx,%ecx
  800696:	b8 14 0f 80 00       	mov    $0x800f14,%eax
  80069b:	0f 45 c1             	cmovne %ecx,%eax
  80069e:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8006a1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006a5:	7e 06                	jle    8006ad <vprintfmt+0x192>
  8006a7:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8006ab:	75 0b                	jne    8006b8 <vprintfmt+0x19d>
  8006ad:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006b0:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006b3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006b6:	eb 5c                	jmp    800714 <vprintfmt+0x1f9>
  8006b8:	83 ec 08             	sub    $0x8,%esp
  8006bb:	ff 75 d0             	push   -0x30(%ebp)
  8006be:	ff 75 cc             	push   -0x34(%ebp)
  8006c1:	e8 20 02 00 00       	call   8008e6 <strnlen>
  8006c6:	89 c2                	mov    %eax,%edx
  8006c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006cb:	29 d0                	sub    %edx,%eax
  8006cd:	83 c4 10             	add    $0x10,%esp
  8006d0:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006d7:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006da:	89 c3                	mov    %eax,%ebx
  8006dc:	eb 0e                	jmp    8006ec <vprintfmt+0x1d1>
  8006de:	83 ec 08             	sub    $0x8,%esp
  8006e1:	56                   	push   %esi
  8006e2:	57                   	push   %edi
  8006e3:	ff 55 08             	call   *0x8(%ebp)
  8006e6:	83 eb 01             	sub    $0x1,%ebx
  8006e9:	83 c4 10             	add    $0x10,%esp
  8006ec:	85 db                	test   %ebx,%ebx
  8006ee:	7f ee                	jg     8006de <vprintfmt+0x1c3>
  8006f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006f3:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006f6:	85 c0                	test   %eax,%eax
  8006f8:	ba 00 00 00 00       	mov    $0x0,%edx
  8006fd:	0f 49 d0             	cmovns %eax,%edx
  800700:	29 d0                	sub    %edx,%eax
  800702:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800705:	eb a6                	jmp    8006ad <vprintfmt+0x192>
  800707:	83 ec 08             	sub    $0x8,%esp
  80070a:	56                   	push   %esi
  80070b:	52                   	push   %edx
  80070c:	ff 55 08             	call   *0x8(%ebp)
  80070f:	83 c4 10             	add    $0x10,%esp
  800712:	89 d9                	mov    %ebx,%ecx
  800714:	8d 59 01             	lea    0x1(%ecx),%ebx
  800717:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  80071b:	0f be d0             	movsbl %al,%edx
  80071e:	85 d2                	test   %edx,%edx
  800720:	74 28                	je     80074a <vprintfmt+0x22f>
  800722:	85 ff                	test   %edi,%edi
  800724:	78 05                	js     80072b <vprintfmt+0x210>
  800726:	83 ef 01             	sub    $0x1,%edi
  800729:	78 2e                	js     800759 <vprintfmt+0x23e>
  80072b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80072f:	74 d6                	je     800707 <vprintfmt+0x1ec>
  800731:	0f be c0             	movsbl %al,%eax
  800734:	83 e8 20             	sub    $0x20,%eax
  800737:	83 f8 5e             	cmp    $0x5e,%eax
  80073a:	76 cb                	jbe    800707 <vprintfmt+0x1ec>
  80073c:	83 ec 08             	sub    $0x8,%esp
  80073f:	56                   	push   %esi
  800740:	6a 3f                	push   $0x3f
  800742:	ff 55 08             	call   *0x8(%ebp)
  800745:	83 c4 10             	add    $0x10,%esp
  800748:	eb c8                	jmp    800712 <vprintfmt+0x1f7>
  80074a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80074d:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800750:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800753:	01 c7                	add    %eax,%edi
  800755:	29 cf                	sub    %ecx,%edi
  800757:	eb 13                	jmp    80076c <vprintfmt+0x251>
  800759:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80075c:	eb ef                	jmp    80074d <vprintfmt+0x232>
  80075e:	83 ec 08             	sub    $0x8,%esp
  800761:	56                   	push   %esi
  800762:	6a 20                	push   $0x20
  800764:	ff d3                	call   *%ebx
  800766:	83 ef 01             	sub    $0x1,%edi
  800769:	83 c4 10             	add    $0x10,%esp
  80076c:	85 ff                	test   %edi,%edi
  80076e:	7f ee                	jg     80075e <vprintfmt+0x243>
  800770:	eb 6b                	jmp    8007dd <vprintfmt+0x2c2>
  800772:	89 ca                	mov    %ecx,%edx
  800774:	8d 45 14             	lea    0x14(%ebp),%eax
  800777:	e8 39 fd ff ff       	call   8004b5 <getint>
  80077c:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80077f:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800782:	85 d2                	test   %edx,%edx
  800784:	78 0b                	js     800791 <vprintfmt+0x276>
  800786:	89 d1                	mov    %edx,%ecx
  800788:	89 c2                	mov    %eax,%edx
  80078a:	bf 0a 00 00 00       	mov    $0xa,%edi
  80078f:	eb 32                	jmp    8007c3 <vprintfmt+0x2a8>
  800791:	83 ec 08             	sub    $0x8,%esp
  800794:	56                   	push   %esi
  800795:	6a 2d                	push   $0x2d
  800797:	ff d3                	call   *%ebx
  800799:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80079c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80079f:	f7 da                	neg    %edx
  8007a1:	83 d1 00             	adc    $0x0,%ecx
  8007a4:	f7 d9                	neg    %ecx
  8007a6:	83 c4 10             	add    $0x10,%esp
  8007a9:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007ae:	eb 13                	jmp    8007c3 <vprintfmt+0x2a8>
  8007b0:	89 ca                	mov    %ecx,%edx
  8007b2:	8d 45 14             	lea    0x14(%ebp),%eax
  8007b5:	e8 c7 fc ff ff       	call   800481 <getuint>
  8007ba:	89 d1                	mov    %edx,%ecx
  8007bc:	89 c2                	mov    %eax,%edx
  8007be:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007c3:	83 ec 0c             	sub    $0xc,%esp
  8007c6:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007ca:	50                   	push   %eax
  8007cb:	ff 75 e0             	push   -0x20(%ebp)
  8007ce:	57                   	push   %edi
  8007cf:	51                   	push   %ecx
  8007d0:	52                   	push   %edx
  8007d1:	89 f2                	mov    %esi,%edx
  8007d3:	89 d8                	mov    %ebx,%eax
  8007d5:	e8 fe fb ff ff       	call   8003d8 <printnum>
  8007da:	83 c4 20             	add    $0x20,%esp
  8007dd:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007e0:	e9 54 fd ff ff       	jmp    800539 <vprintfmt+0x1e>
  8007e5:	89 ca                	mov    %ecx,%edx
  8007e7:	8d 45 14             	lea    0x14(%ebp),%eax
  8007ea:	e8 92 fc ff ff       	call   800481 <getuint>
  8007ef:	89 d1                	mov    %edx,%ecx
  8007f1:	89 c2                	mov    %eax,%edx
  8007f3:	bf 08 00 00 00       	mov    $0x8,%edi
  8007f8:	eb c9                	jmp    8007c3 <vprintfmt+0x2a8>
  8007fa:	83 ec 08             	sub    $0x8,%esp
  8007fd:	56                   	push   %esi
  8007fe:	6a 30                	push   $0x30
  800800:	ff d3                	call   *%ebx
  800802:	83 c4 08             	add    $0x8,%esp
  800805:	56                   	push   %esi
  800806:	6a 78                	push   $0x78
  800808:	ff d3                	call   *%ebx
  80080a:	8b 45 14             	mov    0x14(%ebp),%eax
  80080d:	8d 50 04             	lea    0x4(%eax),%edx
  800810:	89 55 14             	mov    %edx,0x14(%ebp)
  800813:	8b 10                	mov    (%eax),%edx
  800815:	b9 00 00 00 00       	mov    $0x0,%ecx
  80081a:	83 c4 10             	add    $0x10,%esp
  80081d:	bf 10 00 00 00       	mov    $0x10,%edi
  800822:	eb 9f                	jmp    8007c3 <vprintfmt+0x2a8>
  800824:	89 ca                	mov    %ecx,%edx
  800826:	8d 45 14             	lea    0x14(%ebp),%eax
  800829:	e8 53 fc ff ff       	call   800481 <getuint>
  80082e:	89 d1                	mov    %edx,%ecx
  800830:	89 c2                	mov    %eax,%edx
  800832:	bf 10 00 00 00       	mov    $0x10,%edi
  800837:	eb 8a                	jmp    8007c3 <vprintfmt+0x2a8>
  800839:	83 ec 08             	sub    $0x8,%esp
  80083c:	56                   	push   %esi
  80083d:	6a 25                	push   $0x25
  80083f:	ff d3                	call   *%ebx
  800841:	83 c4 10             	add    $0x10,%esp
  800844:	eb 97                	jmp    8007dd <vprintfmt+0x2c2>
  800846:	83 ec 08             	sub    $0x8,%esp
  800849:	56                   	push   %esi
  80084a:	6a 25                	push   $0x25
  80084c:	ff d3                	call   *%ebx
  80084e:	83 c4 10             	add    $0x10,%esp
  800851:	89 f8                	mov    %edi,%eax
  800853:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800857:	74 05                	je     80085e <vprintfmt+0x343>
  800859:	83 e8 01             	sub    $0x1,%eax
  80085c:	eb f5                	jmp    800853 <vprintfmt+0x338>
  80085e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800861:	e9 77 ff ff ff       	jmp    8007dd <vprintfmt+0x2c2>

00800866 <vsnprintf>:
  800866:	55                   	push   %ebp
  800867:	89 e5                	mov    %esp,%ebp
  800869:	83 ec 18             	sub    $0x18,%esp
  80086c:	8b 45 08             	mov    0x8(%ebp),%eax
  80086f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800872:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800875:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800879:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  80087c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800883:	85 c0                	test   %eax,%eax
  800885:	74 26                	je     8008ad <vsnprintf+0x47>
  800887:	85 d2                	test   %edx,%edx
  800889:	7e 22                	jle    8008ad <vsnprintf+0x47>
  80088b:	ff 75 14             	push   0x14(%ebp)
  80088e:	ff 75 10             	push   0x10(%ebp)
  800891:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800894:	50                   	push   %eax
  800895:	68 e1 04 80 00       	push   $0x8004e1
  80089a:	e8 7c fc ff ff       	call   80051b <vprintfmt>
  80089f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008a2:	c6 00 00             	movb   $0x0,(%eax)
  8008a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008a8:	83 c4 10             	add    $0x10,%esp
  8008ab:	c9                   	leave
  8008ac:	c3                   	ret
  8008ad:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008b2:	eb f7                	jmp    8008ab <vsnprintf+0x45>

008008b4 <snprintf>:
  8008b4:	55                   	push   %ebp
  8008b5:	89 e5                	mov    %esp,%ebp
  8008b7:	83 ec 08             	sub    $0x8,%esp
  8008ba:	8d 45 14             	lea    0x14(%ebp),%eax
  8008bd:	50                   	push   %eax
  8008be:	ff 75 10             	push   0x10(%ebp)
  8008c1:	ff 75 0c             	push   0xc(%ebp)
  8008c4:	ff 75 08             	push   0x8(%ebp)
  8008c7:	e8 9a ff ff ff       	call   800866 <vsnprintf>
  8008cc:	c9                   	leave
  8008cd:	c3                   	ret

008008ce <strlen>:
  8008ce:	55                   	push   %ebp
  8008cf:	89 e5                	mov    %esp,%ebp
  8008d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8008d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8008d9:	eb 03                	jmp    8008de <strlen+0x10>
  8008db:	83 c0 01             	add    $0x1,%eax
  8008de:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008e2:	75 f7                	jne    8008db <strlen+0xd>
  8008e4:	5d                   	pop    %ebp
  8008e5:	c3                   	ret

008008e6 <strnlen>:
  8008e6:	55                   	push   %ebp
  8008e7:	89 e5                	mov    %esp,%ebp
  8008e9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8008f4:	eb 03                	jmp    8008f9 <strnlen+0x13>
  8008f6:	83 c0 01             	add    $0x1,%eax
  8008f9:	39 d0                	cmp    %edx,%eax
  8008fb:	74 08                	je     800905 <strnlen+0x1f>
  8008fd:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800901:	75 f3                	jne    8008f6 <strnlen+0x10>
  800903:	89 c2                	mov    %eax,%edx
  800905:	89 d0                	mov    %edx,%eax
  800907:	5d                   	pop    %ebp
  800908:	c3                   	ret

00800909 <strcpy>:
  800909:	55                   	push   %ebp
  80090a:	89 e5                	mov    %esp,%ebp
  80090c:	53                   	push   %ebx
  80090d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800910:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800913:	b8 00 00 00 00       	mov    $0x0,%eax
  800918:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  80091c:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80091f:	83 c0 01             	add    $0x1,%eax
  800922:	84 d2                	test   %dl,%dl
  800924:	75 f2                	jne    800918 <strcpy+0xf>
  800926:	89 c8                	mov    %ecx,%eax
  800928:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80092b:	c9                   	leave
  80092c:	c3                   	ret

0080092d <strcat>:
  80092d:	55                   	push   %ebp
  80092e:	89 e5                	mov    %esp,%ebp
  800930:	53                   	push   %ebx
  800931:	83 ec 10             	sub    $0x10,%esp
  800934:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800937:	53                   	push   %ebx
  800938:	e8 91 ff ff ff       	call   8008ce <strlen>
  80093d:	83 c4 08             	add    $0x8,%esp
  800940:	ff 75 0c             	push   0xc(%ebp)
  800943:	01 d8                	add    %ebx,%eax
  800945:	50                   	push   %eax
  800946:	e8 be ff ff ff       	call   800909 <strcpy>
  80094b:	89 d8                	mov    %ebx,%eax
  80094d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800950:	c9                   	leave
  800951:	c3                   	ret

00800952 <strncpy>:
  800952:	55                   	push   %ebp
  800953:	89 e5                	mov    %esp,%ebp
  800955:	56                   	push   %esi
  800956:	53                   	push   %ebx
  800957:	8b 75 08             	mov    0x8(%ebp),%esi
  80095a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80095d:	89 f3                	mov    %esi,%ebx
  80095f:	03 5d 10             	add    0x10(%ebp),%ebx
  800962:	89 f0                	mov    %esi,%eax
  800964:	eb 0f                	jmp    800975 <strncpy+0x23>
  800966:	83 c0 01             	add    $0x1,%eax
  800969:	0f b6 0a             	movzbl (%edx),%ecx
  80096c:	88 48 ff             	mov    %cl,-0x1(%eax)
  80096f:	80 f9 01             	cmp    $0x1,%cl
  800972:	83 da ff             	sbb    $0xffffffff,%edx
  800975:	39 d8                	cmp    %ebx,%eax
  800977:	75 ed                	jne    800966 <strncpy+0x14>
  800979:	89 f0                	mov    %esi,%eax
  80097b:	5b                   	pop    %ebx
  80097c:	5e                   	pop    %esi
  80097d:	5d                   	pop    %ebp
  80097e:	c3                   	ret

0080097f <strlcpy>:
  80097f:	55                   	push   %ebp
  800980:	89 e5                	mov    %esp,%ebp
  800982:	56                   	push   %esi
  800983:	53                   	push   %ebx
  800984:	8b 75 08             	mov    0x8(%ebp),%esi
  800987:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80098a:	8b 55 10             	mov    0x10(%ebp),%edx
  80098d:	89 f0                	mov    %esi,%eax
  80098f:	85 d2                	test   %edx,%edx
  800991:	74 21                	je     8009b4 <strlcpy+0x35>
  800993:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800997:	89 f2                	mov    %esi,%edx
  800999:	eb 09                	jmp    8009a4 <strlcpy+0x25>
  80099b:	83 c1 01             	add    $0x1,%ecx
  80099e:	83 c2 01             	add    $0x1,%edx
  8009a1:	88 5a ff             	mov    %bl,-0x1(%edx)
  8009a4:	39 c2                	cmp    %eax,%edx
  8009a6:	74 09                	je     8009b1 <strlcpy+0x32>
  8009a8:	0f b6 19             	movzbl (%ecx),%ebx
  8009ab:	84 db                	test   %bl,%bl
  8009ad:	75 ec                	jne    80099b <strlcpy+0x1c>
  8009af:	89 d0                	mov    %edx,%eax
  8009b1:	c6 00 00             	movb   $0x0,(%eax)
  8009b4:	29 f0                	sub    %esi,%eax
  8009b6:	5b                   	pop    %ebx
  8009b7:	5e                   	pop    %esi
  8009b8:	5d                   	pop    %ebp
  8009b9:	c3                   	ret

008009ba <strcmp>:
  8009ba:	55                   	push   %ebp
  8009bb:	89 e5                	mov    %esp,%ebp
  8009bd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009c3:	eb 06                	jmp    8009cb <strcmp+0x11>
  8009c5:	83 c1 01             	add    $0x1,%ecx
  8009c8:	83 c2 01             	add    $0x1,%edx
  8009cb:	0f b6 01             	movzbl (%ecx),%eax
  8009ce:	84 c0                	test   %al,%al
  8009d0:	74 04                	je     8009d6 <strcmp+0x1c>
  8009d2:	3a 02                	cmp    (%edx),%al
  8009d4:	74 ef                	je     8009c5 <strcmp+0xb>
  8009d6:	0f b6 c0             	movzbl %al,%eax
  8009d9:	0f b6 12             	movzbl (%edx),%edx
  8009dc:	29 d0                	sub    %edx,%eax
  8009de:	5d                   	pop    %ebp
  8009df:	c3                   	ret

008009e0 <strncmp>:
  8009e0:	55                   	push   %ebp
  8009e1:	89 e5                	mov    %esp,%ebp
  8009e3:	53                   	push   %ebx
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009ea:	8b 55 10             	mov    0x10(%ebp),%edx
  8009ed:	eb 09                	jmp    8009f8 <strncmp+0x18>
  8009ef:	83 ea 01             	sub    $0x1,%edx
  8009f2:	83 c0 01             	add    $0x1,%eax
  8009f5:	83 c1 01             	add    $0x1,%ecx
  8009f8:	85 d2                	test   %edx,%edx
  8009fa:	74 18                	je     800a14 <strncmp+0x34>
  8009fc:	0f b6 18             	movzbl (%eax),%ebx
  8009ff:	84 db                	test   %bl,%bl
  800a01:	74 04                	je     800a07 <strncmp+0x27>
  800a03:	3a 19                	cmp    (%ecx),%bl
  800a05:	74 e8                	je     8009ef <strncmp+0xf>
  800a07:	0f b6 00             	movzbl (%eax),%eax
  800a0a:	0f b6 11             	movzbl (%ecx),%edx
  800a0d:	29 d0                	sub    %edx,%eax
  800a0f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a12:	c9                   	leave
  800a13:	c3                   	ret
  800a14:	b8 00 00 00 00       	mov    $0x0,%eax
  800a19:	eb f4                	jmp    800a0f <strncmp+0x2f>

00800a1b <strchr>:
  800a1b:	55                   	push   %ebp
  800a1c:	89 e5                	mov    %esp,%ebp
  800a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a21:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a25:	eb 03                	jmp    800a2a <strchr+0xf>
  800a27:	83 c0 01             	add    $0x1,%eax
  800a2a:	0f b6 10             	movzbl (%eax),%edx
  800a2d:	84 d2                	test   %dl,%dl
  800a2f:	74 06                	je     800a37 <strchr+0x1c>
  800a31:	38 ca                	cmp    %cl,%dl
  800a33:	75 f2                	jne    800a27 <strchr+0xc>
  800a35:	eb 05                	jmp    800a3c <strchr+0x21>
  800a37:	b8 00 00 00 00       	mov    $0x0,%eax
  800a3c:	5d                   	pop    %ebp
  800a3d:	c3                   	ret

00800a3e <strfind>:
  800a3e:	55                   	push   %ebp
  800a3f:	89 e5                	mov    %esp,%ebp
  800a41:	8b 45 08             	mov    0x8(%ebp),%eax
  800a44:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a48:	0f b6 10             	movzbl (%eax),%edx
  800a4b:	38 ca                	cmp    %cl,%dl
  800a4d:	74 09                	je     800a58 <strfind+0x1a>
  800a4f:	84 d2                	test   %dl,%dl
  800a51:	74 05                	je     800a58 <strfind+0x1a>
  800a53:	83 c0 01             	add    $0x1,%eax
  800a56:	eb f0                	jmp    800a48 <strfind+0xa>
  800a58:	5d                   	pop    %ebp
  800a59:	c3                   	ret

00800a5a <memset>:
  800a5a:	55                   	push   %ebp
  800a5b:	89 e5                	mov    %esp,%ebp
  800a5d:	57                   	push   %edi
  800a5e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a61:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a64:	85 c9                	test   %ecx,%ecx
  800a66:	74 24                	je     800a8c <memset+0x32>
  800a68:	89 d0                	mov    %edx,%eax
  800a6a:	09 c8                	or     %ecx,%eax
  800a6c:	a8 03                	test   $0x3,%al
  800a6e:	75 14                	jne    800a84 <memset+0x2a>
  800a70:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a74:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a7a:	c1 e9 02             	shr    $0x2,%ecx
  800a7d:	89 d7                	mov    %edx,%edi
  800a7f:	fc                   	cld
  800a80:	f3 ab                	rep stos %eax,%es:(%edi)
  800a82:	eb 08                	jmp    800a8c <memset+0x32>
  800a84:	89 d7                	mov    %edx,%edi
  800a86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a89:	fc                   	cld
  800a8a:	f3 aa                	rep stos %al,%es:(%edi)
  800a8c:	89 d0                	mov    %edx,%eax
  800a8e:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a91:	c9                   	leave
  800a92:	c3                   	ret

00800a93 <memmove>:
  800a93:	55                   	push   %ebp
  800a94:	89 e5                	mov    %esp,%ebp
  800a96:	57                   	push   %edi
  800a97:	56                   	push   %esi
  800a98:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9b:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a9e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800aa1:	39 c6                	cmp    %eax,%esi
  800aa3:	73 32                	jae    800ad7 <memmove+0x44>
  800aa5:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800aa8:	39 d0                	cmp    %edx,%eax
  800aaa:	73 2b                	jae    800ad7 <memmove+0x44>
  800aac:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800aaf:	89 fe                	mov    %edi,%esi
  800ab1:	09 ce                	or     %ecx,%esi
  800ab3:	09 d6                	or     %edx,%esi
  800ab5:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800abb:	75 0e                	jne    800acb <memmove+0x38>
  800abd:	83 ef 04             	sub    $0x4,%edi
  800ac0:	8d 72 fc             	lea    -0x4(%edx),%esi
  800ac3:	c1 e9 02             	shr    $0x2,%ecx
  800ac6:	fd                   	std
  800ac7:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ac9:	eb 09                	jmp    800ad4 <memmove+0x41>
  800acb:	83 ef 01             	sub    $0x1,%edi
  800ace:	8d 72 ff             	lea    -0x1(%edx),%esi
  800ad1:	fd                   	std
  800ad2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ad4:	fc                   	cld
  800ad5:	eb 1a                	jmp    800af1 <memmove+0x5e>
  800ad7:	89 c2                	mov    %eax,%edx
  800ad9:	09 ca                	or     %ecx,%edx
  800adb:	09 f2                	or     %esi,%edx
  800add:	f6 c2 03             	test   $0x3,%dl
  800ae0:	75 0a                	jne    800aec <memmove+0x59>
  800ae2:	c1 e9 02             	shr    $0x2,%ecx
  800ae5:	89 c7                	mov    %eax,%edi
  800ae7:	fc                   	cld
  800ae8:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800aea:	eb 05                	jmp    800af1 <memmove+0x5e>
  800aec:	89 c7                	mov    %eax,%edi
  800aee:	fc                   	cld
  800aef:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800af1:	5e                   	pop    %esi
  800af2:	5f                   	pop    %edi
  800af3:	5d                   	pop    %ebp
  800af4:	c3                   	ret

00800af5 <memcpy>:
  800af5:	55                   	push   %ebp
  800af6:	89 e5                	mov    %esp,%ebp
  800af8:	83 ec 0c             	sub    $0xc,%esp
  800afb:	ff 75 10             	push   0x10(%ebp)
  800afe:	ff 75 0c             	push   0xc(%ebp)
  800b01:	ff 75 08             	push   0x8(%ebp)
  800b04:	e8 8a ff ff ff       	call   800a93 <memmove>
  800b09:	c9                   	leave
  800b0a:	c3                   	ret

00800b0b <memcmp>:
  800b0b:	55                   	push   %ebp
  800b0c:	89 e5                	mov    %esp,%ebp
  800b0e:	56                   	push   %esi
  800b0f:	53                   	push   %ebx
  800b10:	8b 45 08             	mov    0x8(%ebp),%eax
  800b13:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b16:	89 c6                	mov    %eax,%esi
  800b18:	03 75 10             	add    0x10(%ebp),%esi
  800b1b:	eb 06                	jmp    800b23 <memcmp+0x18>
  800b1d:	83 c0 01             	add    $0x1,%eax
  800b20:	83 c2 01             	add    $0x1,%edx
  800b23:	39 f0                	cmp    %esi,%eax
  800b25:	74 14                	je     800b3b <memcmp+0x30>
  800b27:	0f b6 08             	movzbl (%eax),%ecx
  800b2a:	0f b6 1a             	movzbl (%edx),%ebx
  800b2d:	38 d9                	cmp    %bl,%cl
  800b2f:	74 ec                	je     800b1d <memcmp+0x12>
  800b31:	0f b6 c1             	movzbl %cl,%eax
  800b34:	0f b6 db             	movzbl %bl,%ebx
  800b37:	29 d8                	sub    %ebx,%eax
  800b39:	eb 05                	jmp    800b40 <memcmp+0x35>
  800b3b:	b8 00 00 00 00       	mov    $0x0,%eax
  800b40:	5b                   	pop    %ebx
  800b41:	5e                   	pop    %esi
  800b42:	5d                   	pop    %ebp
  800b43:	c3                   	ret

00800b44 <memfind>:
  800b44:	55                   	push   %ebp
  800b45:	89 e5                	mov    %esp,%ebp
  800b47:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b4d:	89 c2                	mov    %eax,%edx
  800b4f:	03 55 10             	add    0x10(%ebp),%edx
  800b52:	eb 03                	jmp    800b57 <memfind+0x13>
  800b54:	83 c0 01             	add    $0x1,%eax
  800b57:	39 d0                	cmp    %edx,%eax
  800b59:	73 04                	jae    800b5f <memfind+0x1b>
  800b5b:	38 08                	cmp    %cl,(%eax)
  800b5d:	75 f5                	jne    800b54 <memfind+0x10>
  800b5f:	5d                   	pop    %ebp
  800b60:	c3                   	ret

00800b61 <strtol>:
  800b61:	55                   	push   %ebp
  800b62:	89 e5                	mov    %esp,%ebp
  800b64:	57                   	push   %edi
  800b65:	56                   	push   %esi
  800b66:	53                   	push   %ebx
  800b67:	8b 55 08             	mov    0x8(%ebp),%edx
  800b6a:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b6d:	eb 03                	jmp    800b72 <strtol+0x11>
  800b6f:	83 c2 01             	add    $0x1,%edx
  800b72:	0f b6 02             	movzbl (%edx),%eax
  800b75:	3c 20                	cmp    $0x20,%al
  800b77:	74 f6                	je     800b6f <strtol+0xe>
  800b79:	3c 09                	cmp    $0x9,%al
  800b7b:	74 f2                	je     800b6f <strtol+0xe>
  800b7d:	3c 2b                	cmp    $0x2b,%al
  800b7f:	74 2a                	je     800bab <strtol+0x4a>
  800b81:	bf 00 00 00 00       	mov    $0x0,%edi
  800b86:	3c 2d                	cmp    $0x2d,%al
  800b88:	74 2b                	je     800bb5 <strtol+0x54>
  800b8a:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b90:	75 0f                	jne    800ba1 <strtol+0x40>
  800b92:	80 3a 30             	cmpb   $0x30,(%edx)
  800b95:	74 28                	je     800bbf <strtol+0x5e>
  800b97:	85 db                	test   %ebx,%ebx
  800b99:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b9e:	0f 44 d8             	cmove  %eax,%ebx
  800ba1:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ba6:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800ba9:	eb 46                	jmp    800bf1 <strtol+0x90>
  800bab:	83 c2 01             	add    $0x1,%edx
  800bae:	bf 00 00 00 00       	mov    $0x0,%edi
  800bb3:	eb d5                	jmp    800b8a <strtol+0x29>
  800bb5:	83 c2 01             	add    $0x1,%edx
  800bb8:	bf 01 00 00 00       	mov    $0x1,%edi
  800bbd:	eb cb                	jmp    800b8a <strtol+0x29>
  800bbf:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bc3:	74 0e                	je     800bd3 <strtol+0x72>
  800bc5:	85 db                	test   %ebx,%ebx
  800bc7:	75 d8                	jne    800ba1 <strtol+0x40>
  800bc9:	83 c2 01             	add    $0x1,%edx
  800bcc:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bd1:	eb ce                	jmp    800ba1 <strtol+0x40>
  800bd3:	83 c2 02             	add    $0x2,%edx
  800bd6:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bdb:	eb c4                	jmp    800ba1 <strtol+0x40>
  800bdd:	0f be c0             	movsbl %al,%eax
  800be0:	83 e8 30             	sub    $0x30,%eax
  800be3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800be6:	7d 3a                	jge    800c22 <strtol+0xc1>
  800be8:	83 c2 01             	add    $0x1,%edx
  800beb:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800bef:	01 c1                	add    %eax,%ecx
  800bf1:	0f b6 02             	movzbl (%edx),%eax
  800bf4:	8d 70 d0             	lea    -0x30(%eax),%esi
  800bf7:	89 f3                	mov    %esi,%ebx
  800bf9:	80 fb 09             	cmp    $0x9,%bl
  800bfc:	76 df                	jbe    800bdd <strtol+0x7c>
  800bfe:	8d 70 9f             	lea    -0x61(%eax),%esi
  800c01:	89 f3                	mov    %esi,%ebx
  800c03:	80 fb 19             	cmp    $0x19,%bl
  800c06:	77 08                	ja     800c10 <strtol+0xaf>
  800c08:	0f be c0             	movsbl %al,%eax
  800c0b:	83 e8 57             	sub    $0x57,%eax
  800c0e:	eb d3                	jmp    800be3 <strtol+0x82>
  800c10:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c13:	89 f3                	mov    %esi,%ebx
  800c15:	80 fb 19             	cmp    $0x19,%bl
  800c18:	77 08                	ja     800c22 <strtol+0xc1>
  800c1a:	0f be c0             	movsbl %al,%eax
  800c1d:	83 e8 37             	sub    $0x37,%eax
  800c20:	eb c1                	jmp    800be3 <strtol+0x82>
  800c22:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c26:	74 05                	je     800c2d <strtol+0xcc>
  800c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2b:	89 10                	mov    %edx,(%eax)
  800c2d:	89 c8                	mov    %ecx,%eax
  800c2f:	f7 d8                	neg    %eax
  800c31:	85 ff                	test   %edi,%edi
  800c33:	0f 45 c8             	cmovne %eax,%ecx
  800c36:	89 c8                	mov    %ecx,%eax
  800c38:	5b                   	pop    %ebx
  800c39:	5e                   	pop    %esi
  800c3a:	5f                   	pop    %edi
  800c3b:	5d                   	pop    %ebp
  800c3c:	c3                   	ret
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
