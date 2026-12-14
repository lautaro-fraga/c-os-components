
obj/user/buggyhello:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 16 00 00 00       	call   800047 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 10             	sub    $0x10,%esp
  800039:	6a 01                	push   $0x1
  80003b:	6a 01                	push   $0x1
  80003d:	e8 aa 00 00 00       	call   8000ec <sys_cputs>
  800042:	83 c4 10             	add    $0x10,%esp
  800045:	c9                   	leave
  800046:	c3                   	ret

00800047 <libmain>:
  800047:	55                   	push   %ebp
  800048:	89 e5                	mov    %esp,%ebp
  80004a:	56                   	push   %esi
  80004b:	53                   	push   %ebx
  80004c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80004f:	8b 75 0c             	mov    0xc(%ebp),%esi
  800052:	e8 01 01 00 00       	call   800158 <sys_getenvid>
  800057:	85 c0                	test   %eax,%eax
  800059:	78 12                	js     80006d <libmain+0x26>
  80005b:	25 ff 03 00 00       	and    $0x3ff,%eax
  800060:	c1 e0 07             	shl    $0x7,%eax
  800063:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800068:	a3 04 20 80 00       	mov    %eax,0x802004
  80006d:	85 db                	test   %ebx,%ebx
  80006f:	7e 07                	jle    800078 <libmain+0x31>
  800071:	8b 06                	mov    (%esi),%eax
  800073:	a3 00 20 80 00       	mov    %eax,0x802000
  800078:	83 ec 08             	sub    $0x8,%esp
  80007b:	56                   	push   %esi
  80007c:	53                   	push   %ebx
  80007d:	e8 b1 ff ff ff       	call   800033 <umain>
  800082:	e8 0a 00 00 00       	call   800091 <exit>
  800087:	83 c4 10             	add    $0x10,%esp
  80008a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80008d:	5b                   	pop    %ebx
  80008e:	5e                   	pop    %esi
  80008f:	5d                   	pop    %ebp
  800090:	c3                   	ret

00800091 <exit>:
  800091:	55                   	push   %ebp
  800092:	89 e5                	mov    %esp,%ebp
  800094:	83 ec 14             	sub    $0x14,%esp
  800097:	6a 00                	push   $0x0
  800099:	e8 98 00 00 00       	call   800136 <sys_env_destroy>
  80009e:	83 c4 10             	add    $0x10,%esp
  8000a1:	c9                   	leave
  8000a2:	c3                   	ret

008000a3 <syscall>:
  8000a3:	55                   	push   %ebp
  8000a4:	89 e5                	mov    %esp,%ebp
  8000a6:	57                   	push   %edi
  8000a7:	56                   	push   %esi
  8000a8:	53                   	push   %ebx
  8000a9:	83 ec 1c             	sub    $0x1c,%esp
  8000ac:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000af:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000b2:	89 ca                	mov    %ecx,%edx
  8000b4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000b7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000ba:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000bd:	8b 75 14             	mov    0x14(%ebp),%esi
  8000c0:	cd 30                	int    $0x30
  8000c2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000c6:	74 04                	je     8000cc <syscall+0x29>
  8000c8:	85 c0                	test   %eax,%eax
  8000ca:	7f 08                	jg     8000d4 <syscall+0x31>
  8000cc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000cf:	5b                   	pop    %ebx
  8000d0:	5e                   	pop    %esi
  8000d1:	5f                   	pop    %edi
  8000d2:	5d                   	pop    %ebp
  8000d3:	c3                   	ret
  8000d4:	83 ec 0c             	sub    $0xc,%esp
  8000d7:	50                   	push   %eax
  8000d8:	ff 75 e0             	push   -0x20(%ebp)
  8000db:	68 ca 0e 80 00       	push   $0x800eca
  8000e0:	6a 1e                	push   $0x1e
  8000e2:	68 e7 0e 80 00       	push   $0x800ee7
  8000e7:	e8 f6 01 00 00       	call   8002e2 <_panic>

008000ec <sys_cputs>:
  8000ec:	55                   	push   %ebp
  8000ed:	89 e5                	mov    %esp,%ebp
  8000ef:	83 ec 08             	sub    $0x8,%esp
  8000f2:	6a 00                	push   $0x0
  8000f4:	6a 00                	push   $0x0
  8000f6:	6a 00                	push   $0x0
  8000f8:	ff 75 0c             	push   0xc(%ebp)
  8000fb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000fe:	ba 00 00 00 00       	mov    $0x0,%edx
  800103:	b8 00 00 00 00       	mov    $0x0,%eax
  800108:	e8 96 ff ff ff       	call   8000a3 <syscall>
  80010d:	83 c4 10             	add    $0x10,%esp
  800110:	c9                   	leave
  800111:	c3                   	ret

00800112 <sys_cgetc>:
  800112:	55                   	push   %ebp
  800113:	89 e5                	mov    %esp,%ebp
  800115:	83 ec 08             	sub    $0x8,%esp
  800118:	6a 00                	push   $0x0
  80011a:	6a 00                	push   $0x0
  80011c:	6a 00                	push   $0x0
  80011e:	6a 00                	push   $0x0
  800120:	b9 00 00 00 00       	mov    $0x0,%ecx
  800125:	ba 00 00 00 00       	mov    $0x0,%edx
  80012a:	b8 01 00 00 00       	mov    $0x1,%eax
  80012f:	e8 6f ff ff ff       	call   8000a3 <syscall>
  800134:	c9                   	leave
  800135:	c3                   	ret

00800136 <sys_env_destroy>:
  800136:	55                   	push   %ebp
  800137:	89 e5                	mov    %esp,%ebp
  800139:	83 ec 08             	sub    $0x8,%esp
  80013c:	6a 00                	push   $0x0
  80013e:	6a 00                	push   $0x0
  800140:	6a 00                	push   $0x0
  800142:	6a 00                	push   $0x0
  800144:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800147:	ba 01 00 00 00       	mov    $0x1,%edx
  80014c:	b8 03 00 00 00       	mov    $0x3,%eax
  800151:	e8 4d ff ff ff       	call   8000a3 <syscall>
  800156:	c9                   	leave
  800157:	c3                   	ret

00800158 <sys_getenvid>:
  800158:	55                   	push   %ebp
  800159:	89 e5                	mov    %esp,%ebp
  80015b:	83 ec 08             	sub    $0x8,%esp
  80015e:	6a 00                	push   $0x0
  800160:	6a 00                	push   $0x0
  800162:	6a 00                	push   $0x0
  800164:	6a 00                	push   $0x0
  800166:	b9 00 00 00 00       	mov    $0x0,%ecx
  80016b:	ba 00 00 00 00       	mov    $0x0,%edx
  800170:	b8 02 00 00 00       	mov    $0x2,%eax
  800175:	e8 29 ff ff ff       	call   8000a3 <syscall>
  80017a:	c9                   	leave
  80017b:	c3                   	ret

0080017c <sys_yield>:
  80017c:	55                   	push   %ebp
  80017d:	89 e5                	mov    %esp,%ebp
  80017f:	83 ec 08             	sub    $0x8,%esp
  800182:	6a 00                	push   $0x0
  800184:	6a 00                	push   $0x0
  800186:	6a 00                	push   $0x0
  800188:	6a 00                	push   $0x0
  80018a:	b9 00 00 00 00       	mov    $0x0,%ecx
  80018f:	ba 00 00 00 00       	mov    $0x0,%edx
  800194:	b8 0a 00 00 00       	mov    $0xa,%eax
  800199:	e8 05 ff ff ff       	call   8000a3 <syscall>
  80019e:	83 c4 10             	add    $0x10,%esp
  8001a1:	c9                   	leave
  8001a2:	c3                   	ret

008001a3 <sys_page_alloc>:
  8001a3:	55                   	push   %ebp
  8001a4:	89 e5                	mov    %esp,%ebp
  8001a6:	83 ec 08             	sub    $0x8,%esp
  8001a9:	6a 00                	push   $0x0
  8001ab:	6a 00                	push   $0x0
  8001ad:	ff 75 10             	push   0x10(%ebp)
  8001b0:	ff 75 0c             	push   0xc(%ebp)
  8001b3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001b6:	ba 01 00 00 00       	mov    $0x1,%edx
  8001bb:	b8 04 00 00 00       	mov    $0x4,%eax
  8001c0:	e8 de fe ff ff       	call   8000a3 <syscall>
  8001c5:	c9                   	leave
  8001c6:	c3                   	ret

008001c7 <sys_page_map>:
  8001c7:	55                   	push   %ebp
  8001c8:	89 e5                	mov    %esp,%ebp
  8001ca:	83 ec 08             	sub    $0x8,%esp
  8001cd:	ff 75 18             	push   0x18(%ebp)
  8001d0:	ff 75 14             	push   0x14(%ebp)
  8001d3:	ff 75 10             	push   0x10(%ebp)
  8001d6:	ff 75 0c             	push   0xc(%ebp)
  8001d9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001dc:	ba 01 00 00 00       	mov    $0x1,%edx
  8001e1:	b8 05 00 00 00       	mov    $0x5,%eax
  8001e6:	e8 b8 fe ff ff       	call   8000a3 <syscall>
  8001eb:	c9                   	leave
  8001ec:	c3                   	ret

008001ed <sys_page_unmap>:
  8001ed:	55                   	push   %ebp
  8001ee:	89 e5                	mov    %esp,%ebp
  8001f0:	83 ec 08             	sub    $0x8,%esp
  8001f3:	6a 00                	push   $0x0
  8001f5:	6a 00                	push   $0x0
  8001f7:	6a 00                	push   $0x0
  8001f9:	ff 75 0c             	push   0xc(%ebp)
  8001fc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ff:	ba 01 00 00 00       	mov    $0x1,%edx
  800204:	b8 06 00 00 00       	mov    $0x6,%eax
  800209:	e8 95 fe ff ff       	call   8000a3 <syscall>
  80020e:	c9                   	leave
  80020f:	c3                   	ret

00800210 <sys_env_set_status>:
  800210:	55                   	push   %ebp
  800211:	89 e5                	mov    %esp,%ebp
  800213:	83 ec 08             	sub    $0x8,%esp
  800216:	6a 00                	push   $0x0
  800218:	6a 00                	push   $0x0
  80021a:	6a 00                	push   $0x0
  80021c:	ff 75 0c             	push   0xc(%ebp)
  80021f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800222:	ba 01 00 00 00       	mov    $0x1,%edx
  800227:	b8 08 00 00 00       	mov    $0x8,%eax
  80022c:	e8 72 fe ff ff       	call   8000a3 <syscall>
  800231:	c9                   	leave
  800232:	c3                   	ret

00800233 <sys_env_set_pgfault_upcall>:
  800233:	55                   	push   %ebp
  800234:	89 e5                	mov    %esp,%ebp
  800236:	83 ec 08             	sub    $0x8,%esp
  800239:	6a 00                	push   $0x0
  80023b:	6a 00                	push   $0x0
  80023d:	6a 00                	push   $0x0
  80023f:	ff 75 0c             	push   0xc(%ebp)
  800242:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800245:	ba 01 00 00 00       	mov    $0x1,%edx
  80024a:	b8 09 00 00 00       	mov    $0x9,%eax
  80024f:	e8 4f fe ff ff       	call   8000a3 <syscall>
  800254:	c9                   	leave
  800255:	c3                   	ret

00800256 <sys_ipc_try_send>:
  800256:	55                   	push   %ebp
  800257:	89 e5                	mov    %esp,%ebp
  800259:	83 ec 08             	sub    $0x8,%esp
  80025c:	6a 00                	push   $0x0
  80025e:	ff 75 14             	push   0x14(%ebp)
  800261:	ff 75 10             	push   0x10(%ebp)
  800264:	ff 75 0c             	push   0xc(%ebp)
  800267:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80026a:	ba 00 00 00 00       	mov    $0x0,%edx
  80026f:	b8 0b 00 00 00       	mov    $0xb,%eax
  800274:	e8 2a fe ff ff       	call   8000a3 <syscall>
  800279:	c9                   	leave
  80027a:	c3                   	ret

0080027b <sys_ipc_recv>:
  80027b:	55                   	push   %ebp
  80027c:	89 e5                	mov    %esp,%ebp
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	6a 00                	push   $0x0
  800283:	6a 00                	push   $0x0
  800285:	6a 00                	push   $0x0
  800287:	6a 00                	push   $0x0
  800289:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80028c:	ba 01 00 00 00       	mov    $0x1,%edx
  800291:	b8 0c 00 00 00       	mov    $0xc,%eax
  800296:	e8 08 fe ff ff       	call   8000a3 <syscall>
  80029b:	c9                   	leave
  80029c:	c3                   	ret

0080029d <sys_env_get_priority>:
  80029d:	55                   	push   %ebp
  80029e:	89 e5                	mov    %esp,%ebp
  8002a0:	83 ec 08             	sub    $0x8,%esp
  8002a3:	6a 00                	push   $0x0
  8002a5:	6a 00                	push   $0x0
  8002a7:	6a 00                	push   $0x0
  8002a9:	6a 00                	push   $0x0
  8002ab:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8002b3:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002b8:	e8 e6 fd ff ff       	call   8000a3 <syscall>
  8002bd:	c9                   	leave
  8002be:	c3                   	ret

008002bf <sys_env_set_priority>:
  8002bf:	55                   	push   %ebp
  8002c0:	89 e5                	mov    %esp,%ebp
  8002c2:	83 ec 08             	sub    $0x8,%esp
  8002c5:	6a 00                	push   $0x0
  8002c7:	6a 00                	push   $0x0
  8002c9:	6a 00                	push   $0x0
  8002cb:	ff 75 0c             	push   0xc(%ebp)
  8002ce:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002d1:	ba 00 00 00 00       	mov    $0x0,%edx
  8002d6:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002db:	e8 c3 fd ff ff       	call   8000a3 <syscall>
  8002e0:	c9                   	leave
  8002e1:	c3                   	ret

008002e2 <_panic>:
  8002e2:	55                   	push   %ebp
  8002e3:	89 e5                	mov    %esp,%ebp
  8002e5:	56                   	push   %esi
  8002e6:	53                   	push   %ebx
  8002e7:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002ea:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002f0:	e8 63 fe ff ff       	call   800158 <sys_getenvid>
  8002f5:	83 ec 0c             	sub    $0xc,%esp
  8002f8:	ff 75 0c             	push   0xc(%ebp)
  8002fb:	ff 75 08             	push   0x8(%ebp)
  8002fe:	56                   	push   %esi
  8002ff:	50                   	push   %eax
  800300:	68 b0 0f 80 00       	push   $0x800fb0
  800305:	e8 b3 00 00 00       	call   8003bd <cprintf>
  80030a:	83 c4 18             	add    $0x18,%esp
  80030d:	53                   	push   %ebx
  80030e:	ff 75 10             	push   0x10(%ebp)
  800311:	e8 56 00 00 00       	call   80036c <vcprintf>
  800316:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  80031d:	e8 9b 00 00 00       	call   8003bd <cprintf>
  800322:	83 c4 10             	add    $0x10,%esp
  800325:	cc                   	int3
  800326:	eb fd                	jmp    800325 <_panic+0x43>

00800328 <putch>:
  800328:	55                   	push   %ebp
  800329:	89 e5                	mov    %esp,%ebp
  80032b:	53                   	push   %ebx
  80032c:	83 ec 04             	sub    $0x4,%esp
  80032f:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800332:	8b 13                	mov    (%ebx),%edx
  800334:	8d 42 01             	lea    0x1(%edx),%eax
  800337:	89 03                	mov    %eax,(%ebx)
  800339:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80033c:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800340:	3d ff 00 00 00       	cmp    $0xff,%eax
  800345:	74 09                	je     800350 <putch+0x28>
  800347:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80034b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80034e:	c9                   	leave
  80034f:	c3                   	ret
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	68 ff 00 00 00       	push   $0xff
  800358:	8d 43 08             	lea    0x8(%ebx),%eax
  80035b:	50                   	push   %eax
  80035c:	e8 8b fd ff ff       	call   8000ec <sys_cputs>
  800361:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800367:	83 c4 10             	add    $0x10,%esp
  80036a:	eb db                	jmp    800347 <putch+0x1f>

0080036c <vcprintf>:
  80036c:	55                   	push   %ebp
  80036d:	89 e5                	mov    %esp,%ebp
  80036f:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800375:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80037c:	00 00 00 
  80037f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800386:	00 00 00 
  800389:	ff 75 0c             	push   0xc(%ebp)
  80038c:	ff 75 08             	push   0x8(%ebp)
  80038f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800395:	50                   	push   %eax
  800396:	68 28 03 80 00       	push   $0x800328
  80039b:	e8 74 01 00 00       	call   800514 <vprintfmt>
  8003a0:	83 c4 08             	add    $0x8,%esp
  8003a3:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003a9:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003af:	50                   	push   %eax
  8003b0:	e8 37 fd ff ff       	call   8000ec <sys_cputs>
  8003b5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003bb:	c9                   	leave
  8003bc:	c3                   	ret

008003bd <cprintf>:
  8003bd:	55                   	push   %ebp
  8003be:	89 e5                	mov    %esp,%ebp
  8003c0:	83 ec 10             	sub    $0x10,%esp
  8003c3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c6:	50                   	push   %eax
  8003c7:	ff 75 08             	push   0x8(%ebp)
  8003ca:	e8 9d ff ff ff       	call   80036c <vcprintf>
  8003cf:	c9                   	leave
  8003d0:	c3                   	ret

008003d1 <printnum>:
  8003d1:	55                   	push   %ebp
  8003d2:	89 e5                	mov    %esp,%ebp
  8003d4:	57                   	push   %edi
  8003d5:	56                   	push   %esi
  8003d6:	53                   	push   %ebx
  8003d7:	83 ec 1c             	sub    $0x1c,%esp
  8003da:	89 c7                	mov    %eax,%edi
  8003dc:	89 d6                	mov    %edx,%esi
  8003de:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003e4:	89 d1                	mov    %edx,%ecx
  8003e6:	89 c2                	mov    %eax,%edx
  8003e8:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003eb:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8003f1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003f4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003f7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003fe:	39 c2                	cmp    %eax,%edx
  800400:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800403:	72 3e                	jb     800443 <printnum+0x72>
  800405:	83 ec 0c             	sub    $0xc,%esp
  800408:	ff 75 18             	push   0x18(%ebp)
  80040b:	83 eb 01             	sub    $0x1,%ebx
  80040e:	53                   	push   %ebx
  80040f:	50                   	push   %eax
  800410:	83 ec 08             	sub    $0x8,%esp
  800413:	ff 75 e4             	push   -0x1c(%ebp)
  800416:	ff 75 e0             	push   -0x20(%ebp)
  800419:	ff 75 dc             	push   -0x24(%ebp)
  80041c:	ff 75 d8             	push   -0x28(%ebp)
  80041f:	e8 1c 08 00 00       	call   800c40 <__udivdi3>
  800424:	83 c4 18             	add    $0x18,%esp
  800427:	52                   	push   %edx
  800428:	50                   	push   %eax
  800429:	89 f2                	mov    %esi,%edx
  80042b:	89 f8                	mov    %edi,%eax
  80042d:	e8 9f ff ff ff       	call   8003d1 <printnum>
  800432:	83 c4 20             	add    $0x20,%esp
  800435:	eb 13                	jmp    80044a <printnum+0x79>
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	56                   	push   %esi
  80043b:	ff 75 18             	push   0x18(%ebp)
  80043e:	ff d7                	call   *%edi
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	83 eb 01             	sub    $0x1,%ebx
  800446:	85 db                	test   %ebx,%ebx
  800448:	7f ed                	jg     800437 <printnum+0x66>
  80044a:	83 ec 08             	sub    $0x8,%esp
  80044d:	56                   	push   %esi
  80044e:	83 ec 04             	sub    $0x4,%esp
  800451:	ff 75 e4             	push   -0x1c(%ebp)
  800454:	ff 75 e0             	push   -0x20(%ebp)
  800457:	ff 75 dc             	push   -0x24(%ebp)
  80045a:	ff 75 d8             	push   -0x28(%ebp)
  80045d:	e8 0e 09 00 00       	call   800d70 <__umoddi3>
  800462:	83 c4 14             	add    $0x14,%esp
  800465:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  80046c:	50                   	push   %eax
  80046d:	ff d7                	call   *%edi
  80046f:	83 c4 10             	add    $0x10,%esp
  800472:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800475:	5b                   	pop    %ebx
  800476:	5e                   	pop    %esi
  800477:	5f                   	pop    %edi
  800478:	5d                   	pop    %ebp
  800479:	c3                   	ret

0080047a <getuint>:
  80047a:	83 fa 01             	cmp    $0x1,%edx
  80047d:	7f 13                	jg     800492 <getuint+0x18>
  80047f:	85 d2                	test   %edx,%edx
  800481:	74 1c                	je     80049f <getuint+0x25>
  800483:	8b 10                	mov    (%eax),%edx
  800485:	8d 4a 04             	lea    0x4(%edx),%ecx
  800488:	89 08                	mov    %ecx,(%eax)
  80048a:	8b 02                	mov    (%edx),%eax
  80048c:	ba 00 00 00 00       	mov    $0x0,%edx
  800491:	c3                   	ret
  800492:	8b 10                	mov    (%eax),%edx
  800494:	8d 4a 08             	lea    0x8(%edx),%ecx
  800497:	89 08                	mov    %ecx,(%eax)
  800499:	8b 02                	mov    (%edx),%eax
  80049b:	8b 52 04             	mov    0x4(%edx),%edx
  80049e:	c3                   	ret
  80049f:	8b 10                	mov    (%eax),%edx
  8004a1:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004a4:	89 08                	mov    %ecx,(%eax)
  8004a6:	8b 02                	mov    (%edx),%eax
  8004a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ad:	c3                   	ret

008004ae <getint>:
  8004ae:	83 fa 01             	cmp    $0x1,%edx
  8004b1:	7f 0f                	jg     8004c2 <getint+0x14>
  8004b3:	85 d2                	test   %edx,%edx
  8004b5:	74 18                	je     8004cf <getint+0x21>
  8004b7:	8b 10                	mov    (%eax),%edx
  8004b9:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004bc:	89 08                	mov    %ecx,(%eax)
  8004be:	8b 02                	mov    (%edx),%eax
  8004c0:	99                   	cltd
  8004c1:	c3                   	ret
  8004c2:	8b 10                	mov    (%eax),%edx
  8004c4:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004c7:	89 08                	mov    %ecx,(%eax)
  8004c9:	8b 02                	mov    (%edx),%eax
  8004cb:	8b 52 04             	mov    0x4(%edx),%edx
  8004ce:	c3                   	ret
  8004cf:	8b 10                	mov    (%eax),%edx
  8004d1:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004d4:	89 08                	mov    %ecx,(%eax)
  8004d6:	8b 02                	mov    (%edx),%eax
  8004d8:	99                   	cltd
  8004d9:	c3                   	ret

008004da <sprintputch>:
  8004da:	55                   	push   %ebp
  8004db:	89 e5                	mov    %esp,%ebp
  8004dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e0:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004e4:	8b 10                	mov    (%eax),%edx
  8004e6:	3b 50 04             	cmp    0x4(%eax),%edx
  8004e9:	73 0a                	jae    8004f5 <sprintputch+0x1b>
  8004eb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004ee:	89 08                	mov    %ecx,(%eax)
  8004f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f3:	88 02                	mov    %al,(%edx)
  8004f5:	5d                   	pop    %ebp
  8004f6:	c3                   	ret

008004f7 <printfmt>:
  8004f7:	55                   	push   %ebp
  8004f8:	89 e5                	mov    %esp,%ebp
  8004fa:	83 ec 08             	sub    $0x8,%esp
  8004fd:	8d 45 14             	lea    0x14(%ebp),%eax
  800500:	50                   	push   %eax
  800501:	ff 75 10             	push   0x10(%ebp)
  800504:	ff 75 0c             	push   0xc(%ebp)
  800507:	ff 75 08             	push   0x8(%ebp)
  80050a:	e8 05 00 00 00       	call   800514 <vprintfmt>
  80050f:	83 c4 10             	add    $0x10,%esp
  800512:	c9                   	leave
  800513:	c3                   	ret

00800514 <vprintfmt>:
  800514:	55                   	push   %ebp
  800515:	89 e5                	mov    %esp,%ebp
  800517:	57                   	push   %edi
  800518:	56                   	push   %esi
  800519:	53                   	push   %ebx
  80051a:	83 ec 2c             	sub    $0x2c,%esp
  80051d:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800520:	8b 75 0c             	mov    0xc(%ebp),%esi
  800523:	8b 7d 10             	mov    0x10(%ebp),%edi
  800526:	eb 0a                	jmp    800532 <vprintfmt+0x1e>
  800528:	83 ec 08             	sub    $0x8,%esp
  80052b:	56                   	push   %esi
  80052c:	50                   	push   %eax
  80052d:	ff d3                	call   *%ebx
  80052f:	83 c4 10             	add    $0x10,%esp
  800532:	83 c7 01             	add    $0x1,%edi
  800535:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800539:	83 f8 25             	cmp    $0x25,%eax
  80053c:	74 0c                	je     80054a <vprintfmt+0x36>
  80053e:	85 c0                	test   %eax,%eax
  800540:	75 e6                	jne    800528 <vprintfmt+0x14>
  800542:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800545:	5b                   	pop    %ebx
  800546:	5e                   	pop    %esi
  800547:	5f                   	pop    %edi
  800548:	5d                   	pop    %ebp
  800549:	c3                   	ret
  80054a:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80054e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800555:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80055c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800563:	b9 00 00 00 00       	mov    $0x0,%ecx
  800568:	8d 47 01             	lea    0x1(%edi),%eax
  80056b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80056e:	0f b6 17             	movzbl (%edi),%edx
  800571:	8d 42 dd             	lea    -0x23(%edx),%eax
  800574:	3c 55                	cmp    $0x55,%al
  800576:	0f 87 c3 02 00 00    	ja     80083f <vprintfmt+0x32b>
  80057c:	0f b6 c0             	movzbl %al,%eax
  80057f:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  800586:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800589:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80058d:	eb d9                	jmp    800568 <vprintfmt+0x54>
  80058f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800592:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800596:	eb d0                	jmp    800568 <vprintfmt+0x54>
  800598:	0f b6 d2             	movzbl %dl,%edx
  80059b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80059e:	b8 00 00 00 00       	mov    $0x0,%eax
  8005a3:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8005a6:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005a9:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005ad:	0f be 17             	movsbl (%edi),%edx
  8005b0:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005b3:	83 f9 09             	cmp    $0x9,%ecx
  8005b6:	77 52                	ja     80060a <vprintfmt+0xf6>
  8005b8:	83 c7 01             	add    $0x1,%edi
  8005bb:	eb e9                	jmp    8005a6 <vprintfmt+0x92>
  8005bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c0:	8d 50 04             	lea    0x4(%eax),%edx
  8005c3:	89 55 14             	mov    %edx,0x14(%ebp)
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005cb:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ce:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005d2:	79 94                	jns    800568 <vprintfmt+0x54>
  8005d4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005d7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005da:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005e1:	eb 85                	jmp    800568 <vprintfmt+0x54>
  8005e3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005e6:	85 d2                	test   %edx,%edx
  8005e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8005ed:	0f 49 c2             	cmovns %edx,%eax
  8005f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005f3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005f6:	e9 6d ff ff ff       	jmp    800568 <vprintfmt+0x54>
  8005fb:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005fe:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800605:	e9 5e ff ff ff       	jmp    800568 <vprintfmt+0x54>
  80060a:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80060d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800610:	eb bc                	jmp    8005ce <vprintfmt+0xba>
  800612:	83 c1 01             	add    $0x1,%ecx
  800615:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800618:	e9 4b ff ff ff       	jmp    800568 <vprintfmt+0x54>
  80061d:	8b 45 14             	mov    0x14(%ebp),%eax
  800620:	8d 50 04             	lea    0x4(%eax),%edx
  800623:	89 55 14             	mov    %edx,0x14(%ebp)
  800626:	83 ec 08             	sub    $0x8,%esp
  800629:	56                   	push   %esi
  80062a:	ff 30                	push   (%eax)
  80062c:	ff d3                	call   *%ebx
  80062e:	83 c4 10             	add    $0x10,%esp
  800631:	e9 a0 01 00 00       	jmp    8007d6 <vprintfmt+0x2c2>
  800636:	8b 45 14             	mov    0x14(%ebp),%eax
  800639:	8d 50 04             	lea    0x4(%eax),%edx
  80063c:	89 55 14             	mov    %edx,0x14(%ebp)
  80063f:	8b 10                	mov    (%eax),%edx
  800641:	89 d0                	mov    %edx,%eax
  800643:	f7 d8                	neg    %eax
  800645:	0f 48 c2             	cmovs  %edx,%eax
  800648:	83 f8 08             	cmp    $0x8,%eax
  80064b:	7f 20                	jg     80066d <vprintfmt+0x159>
  80064d:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  800654:	85 d2                	test   %edx,%edx
  800656:	74 15                	je     80066d <vprintfmt+0x159>
  800658:	52                   	push   %edx
  800659:	68 18 0f 80 00       	push   $0x800f18
  80065e:	56                   	push   %esi
  80065f:	53                   	push   %ebx
  800660:	e8 92 fe ff ff       	call   8004f7 <printfmt>
  800665:	83 c4 10             	add    $0x10,%esp
  800668:	e9 69 01 00 00       	jmp    8007d6 <vprintfmt+0x2c2>
  80066d:	50                   	push   %eax
  80066e:	68 0f 0f 80 00       	push   $0x800f0f
  800673:	56                   	push   %esi
  800674:	53                   	push   %ebx
  800675:	e8 7d fe ff ff       	call   8004f7 <printfmt>
  80067a:	83 c4 10             	add    $0x10,%esp
  80067d:	e9 54 01 00 00       	jmp    8007d6 <vprintfmt+0x2c2>
  800682:	8b 45 14             	mov    0x14(%ebp),%eax
  800685:	8d 50 04             	lea    0x4(%eax),%edx
  800688:	89 55 14             	mov    %edx,0x14(%ebp)
  80068b:	8b 08                	mov    (%eax),%ecx
  80068d:	85 c9                	test   %ecx,%ecx
  80068f:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  800694:	0f 45 c1             	cmovne %ecx,%eax
  800697:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80069a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80069e:	7e 06                	jle    8006a6 <vprintfmt+0x192>
  8006a0:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8006a4:	75 0b                	jne    8006b1 <vprintfmt+0x19d>
  8006a6:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006a9:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006ac:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006af:	eb 5c                	jmp    80070d <vprintfmt+0x1f9>
  8006b1:	83 ec 08             	sub    $0x8,%esp
  8006b4:	ff 75 d0             	push   -0x30(%ebp)
  8006b7:	ff 75 cc             	push   -0x34(%ebp)
  8006ba:	e8 20 02 00 00       	call   8008df <strnlen>
  8006bf:	89 c2                	mov    %eax,%edx
  8006c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c4:	29 d0                	sub    %edx,%eax
  8006c6:	83 c4 10             	add    $0x10,%esp
  8006c9:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006cd:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006d0:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006d3:	89 c3                	mov    %eax,%ebx
  8006d5:	eb 0e                	jmp    8006e5 <vprintfmt+0x1d1>
  8006d7:	83 ec 08             	sub    $0x8,%esp
  8006da:	56                   	push   %esi
  8006db:	57                   	push   %edi
  8006dc:	ff 55 08             	call   *0x8(%ebp)
  8006df:	83 eb 01             	sub    $0x1,%ebx
  8006e2:	83 c4 10             	add    $0x10,%esp
  8006e5:	85 db                	test   %ebx,%ebx
  8006e7:	7f ee                	jg     8006d7 <vprintfmt+0x1c3>
  8006e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ec:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006ef:	85 c0                	test   %eax,%eax
  8006f1:	ba 00 00 00 00       	mov    $0x0,%edx
  8006f6:	0f 49 d0             	cmovns %eax,%edx
  8006f9:	29 d0                	sub    %edx,%eax
  8006fb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006fe:	eb a6                	jmp    8006a6 <vprintfmt+0x192>
  800700:	83 ec 08             	sub    $0x8,%esp
  800703:	56                   	push   %esi
  800704:	52                   	push   %edx
  800705:	ff 55 08             	call   *0x8(%ebp)
  800708:	83 c4 10             	add    $0x10,%esp
  80070b:	89 d9                	mov    %ebx,%ecx
  80070d:	8d 59 01             	lea    0x1(%ecx),%ebx
  800710:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800714:	0f be d0             	movsbl %al,%edx
  800717:	85 d2                	test   %edx,%edx
  800719:	74 28                	je     800743 <vprintfmt+0x22f>
  80071b:	85 ff                	test   %edi,%edi
  80071d:	78 05                	js     800724 <vprintfmt+0x210>
  80071f:	83 ef 01             	sub    $0x1,%edi
  800722:	78 2e                	js     800752 <vprintfmt+0x23e>
  800724:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800728:	74 d6                	je     800700 <vprintfmt+0x1ec>
  80072a:	0f be c0             	movsbl %al,%eax
  80072d:	83 e8 20             	sub    $0x20,%eax
  800730:	83 f8 5e             	cmp    $0x5e,%eax
  800733:	76 cb                	jbe    800700 <vprintfmt+0x1ec>
  800735:	83 ec 08             	sub    $0x8,%esp
  800738:	56                   	push   %esi
  800739:	6a 3f                	push   $0x3f
  80073b:	ff 55 08             	call   *0x8(%ebp)
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb c8                	jmp    80070b <vprintfmt+0x1f7>
  800743:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800746:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800749:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80074c:	01 c7                	add    %eax,%edi
  80074e:	29 cf                	sub    %ecx,%edi
  800750:	eb 13                	jmp    800765 <vprintfmt+0x251>
  800752:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800755:	eb ef                	jmp    800746 <vprintfmt+0x232>
  800757:	83 ec 08             	sub    $0x8,%esp
  80075a:	56                   	push   %esi
  80075b:	6a 20                	push   $0x20
  80075d:	ff d3                	call   *%ebx
  80075f:	83 ef 01             	sub    $0x1,%edi
  800762:	83 c4 10             	add    $0x10,%esp
  800765:	85 ff                	test   %edi,%edi
  800767:	7f ee                	jg     800757 <vprintfmt+0x243>
  800769:	eb 6b                	jmp    8007d6 <vprintfmt+0x2c2>
  80076b:	89 ca                	mov    %ecx,%edx
  80076d:	8d 45 14             	lea    0x14(%ebp),%eax
  800770:	e8 39 fd ff ff       	call   8004ae <getint>
  800775:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800778:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80077b:	85 d2                	test   %edx,%edx
  80077d:	78 0b                	js     80078a <vprintfmt+0x276>
  80077f:	89 d1                	mov    %edx,%ecx
  800781:	89 c2                	mov    %eax,%edx
  800783:	bf 0a 00 00 00       	mov    $0xa,%edi
  800788:	eb 32                	jmp    8007bc <vprintfmt+0x2a8>
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	56                   	push   %esi
  80078e:	6a 2d                	push   $0x2d
  800790:	ff d3                	call   *%ebx
  800792:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800795:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800798:	f7 da                	neg    %edx
  80079a:	83 d1 00             	adc    $0x0,%ecx
  80079d:	f7 d9                	neg    %ecx
  80079f:	83 c4 10             	add    $0x10,%esp
  8007a2:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007a7:	eb 13                	jmp    8007bc <vprintfmt+0x2a8>
  8007a9:	89 ca                	mov    %ecx,%edx
  8007ab:	8d 45 14             	lea    0x14(%ebp),%eax
  8007ae:	e8 c7 fc ff ff       	call   80047a <getuint>
  8007b3:	89 d1                	mov    %edx,%ecx
  8007b5:	89 c2                	mov    %eax,%edx
  8007b7:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007bc:	83 ec 0c             	sub    $0xc,%esp
  8007bf:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007c3:	50                   	push   %eax
  8007c4:	ff 75 e0             	push   -0x20(%ebp)
  8007c7:	57                   	push   %edi
  8007c8:	51                   	push   %ecx
  8007c9:	52                   	push   %edx
  8007ca:	89 f2                	mov    %esi,%edx
  8007cc:	89 d8                	mov    %ebx,%eax
  8007ce:	e8 fe fb ff ff       	call   8003d1 <printnum>
  8007d3:	83 c4 20             	add    $0x20,%esp
  8007d6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007d9:	e9 54 fd ff ff       	jmp    800532 <vprintfmt+0x1e>
  8007de:	89 ca                	mov    %ecx,%edx
  8007e0:	8d 45 14             	lea    0x14(%ebp),%eax
  8007e3:	e8 92 fc ff ff       	call   80047a <getuint>
  8007e8:	89 d1                	mov    %edx,%ecx
  8007ea:	89 c2                	mov    %eax,%edx
  8007ec:	bf 08 00 00 00       	mov    $0x8,%edi
  8007f1:	eb c9                	jmp    8007bc <vprintfmt+0x2a8>
  8007f3:	83 ec 08             	sub    $0x8,%esp
  8007f6:	56                   	push   %esi
  8007f7:	6a 30                	push   $0x30
  8007f9:	ff d3                	call   *%ebx
  8007fb:	83 c4 08             	add    $0x8,%esp
  8007fe:	56                   	push   %esi
  8007ff:	6a 78                	push   $0x78
  800801:	ff d3                	call   *%ebx
  800803:	8b 45 14             	mov    0x14(%ebp),%eax
  800806:	8d 50 04             	lea    0x4(%eax),%edx
  800809:	89 55 14             	mov    %edx,0x14(%ebp)
  80080c:	8b 10                	mov    (%eax),%edx
  80080e:	b9 00 00 00 00       	mov    $0x0,%ecx
  800813:	83 c4 10             	add    $0x10,%esp
  800816:	bf 10 00 00 00       	mov    $0x10,%edi
  80081b:	eb 9f                	jmp    8007bc <vprintfmt+0x2a8>
  80081d:	89 ca                	mov    %ecx,%edx
  80081f:	8d 45 14             	lea    0x14(%ebp),%eax
  800822:	e8 53 fc ff ff       	call   80047a <getuint>
  800827:	89 d1                	mov    %edx,%ecx
  800829:	89 c2                	mov    %eax,%edx
  80082b:	bf 10 00 00 00       	mov    $0x10,%edi
  800830:	eb 8a                	jmp    8007bc <vprintfmt+0x2a8>
  800832:	83 ec 08             	sub    $0x8,%esp
  800835:	56                   	push   %esi
  800836:	6a 25                	push   $0x25
  800838:	ff d3                	call   *%ebx
  80083a:	83 c4 10             	add    $0x10,%esp
  80083d:	eb 97                	jmp    8007d6 <vprintfmt+0x2c2>
  80083f:	83 ec 08             	sub    $0x8,%esp
  800842:	56                   	push   %esi
  800843:	6a 25                	push   $0x25
  800845:	ff d3                	call   *%ebx
  800847:	83 c4 10             	add    $0x10,%esp
  80084a:	89 f8                	mov    %edi,%eax
  80084c:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800850:	74 05                	je     800857 <vprintfmt+0x343>
  800852:	83 e8 01             	sub    $0x1,%eax
  800855:	eb f5                	jmp    80084c <vprintfmt+0x338>
  800857:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80085a:	e9 77 ff ff ff       	jmp    8007d6 <vprintfmt+0x2c2>

0080085f <vsnprintf>:
  80085f:	55                   	push   %ebp
  800860:	89 e5                	mov    %esp,%ebp
  800862:	83 ec 18             	sub    $0x18,%esp
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	8b 55 0c             	mov    0xc(%ebp),%edx
  80086b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80086e:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800872:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800875:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80087c:	85 c0                	test   %eax,%eax
  80087e:	74 26                	je     8008a6 <vsnprintf+0x47>
  800880:	85 d2                	test   %edx,%edx
  800882:	7e 22                	jle    8008a6 <vsnprintf+0x47>
  800884:	ff 75 14             	push   0x14(%ebp)
  800887:	ff 75 10             	push   0x10(%ebp)
  80088a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80088d:	50                   	push   %eax
  80088e:	68 da 04 80 00       	push   $0x8004da
  800893:	e8 7c fc ff ff       	call   800514 <vprintfmt>
  800898:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80089b:	c6 00 00             	movb   $0x0,(%eax)
  80089e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008a1:	83 c4 10             	add    $0x10,%esp
  8008a4:	c9                   	leave
  8008a5:	c3                   	ret
  8008a6:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008ab:	eb f7                	jmp    8008a4 <vsnprintf+0x45>

008008ad <snprintf>:
  8008ad:	55                   	push   %ebp
  8008ae:	89 e5                	mov    %esp,%ebp
  8008b0:	83 ec 08             	sub    $0x8,%esp
  8008b3:	8d 45 14             	lea    0x14(%ebp),%eax
  8008b6:	50                   	push   %eax
  8008b7:	ff 75 10             	push   0x10(%ebp)
  8008ba:	ff 75 0c             	push   0xc(%ebp)
  8008bd:	ff 75 08             	push   0x8(%ebp)
  8008c0:	e8 9a ff ff ff       	call   80085f <vsnprintf>
  8008c5:	c9                   	leave
  8008c6:	c3                   	ret

008008c7 <strlen>:
  8008c7:	55                   	push   %ebp
  8008c8:	89 e5                	mov    %esp,%ebp
  8008ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8008cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8008d2:	eb 03                	jmp    8008d7 <strlen+0x10>
  8008d4:	83 c0 01             	add    $0x1,%eax
  8008d7:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008db:	75 f7                	jne    8008d4 <strlen+0xd>
  8008dd:	5d                   	pop    %ebp
  8008de:	c3                   	ret

008008df <strnlen>:
  8008df:	55                   	push   %ebp
  8008e0:	89 e5                	mov    %esp,%ebp
  8008e2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8008ed:	eb 03                	jmp    8008f2 <strnlen+0x13>
  8008ef:	83 c0 01             	add    $0x1,%eax
  8008f2:	39 d0                	cmp    %edx,%eax
  8008f4:	74 08                	je     8008fe <strnlen+0x1f>
  8008f6:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008fa:	75 f3                	jne    8008ef <strnlen+0x10>
  8008fc:	89 c2                	mov    %eax,%edx
  8008fe:	89 d0                	mov    %edx,%eax
  800900:	5d                   	pop    %ebp
  800901:	c3                   	ret

00800902 <strcpy>:
  800902:	55                   	push   %ebp
  800903:	89 e5                	mov    %esp,%ebp
  800905:	53                   	push   %ebx
  800906:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800909:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80090c:	b8 00 00 00 00       	mov    $0x0,%eax
  800911:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800915:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800918:	83 c0 01             	add    $0x1,%eax
  80091b:	84 d2                	test   %dl,%dl
  80091d:	75 f2                	jne    800911 <strcpy+0xf>
  80091f:	89 c8                	mov    %ecx,%eax
  800921:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800924:	c9                   	leave
  800925:	c3                   	ret

00800926 <strcat>:
  800926:	55                   	push   %ebp
  800927:	89 e5                	mov    %esp,%ebp
  800929:	53                   	push   %ebx
  80092a:	83 ec 10             	sub    $0x10,%esp
  80092d:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800930:	53                   	push   %ebx
  800931:	e8 91 ff ff ff       	call   8008c7 <strlen>
  800936:	83 c4 08             	add    $0x8,%esp
  800939:	ff 75 0c             	push   0xc(%ebp)
  80093c:	01 d8                	add    %ebx,%eax
  80093e:	50                   	push   %eax
  80093f:	e8 be ff ff ff       	call   800902 <strcpy>
  800944:	89 d8                	mov    %ebx,%eax
  800946:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800949:	c9                   	leave
  80094a:	c3                   	ret

0080094b <strncpy>:
  80094b:	55                   	push   %ebp
  80094c:	89 e5                	mov    %esp,%ebp
  80094e:	56                   	push   %esi
  80094f:	53                   	push   %ebx
  800950:	8b 75 08             	mov    0x8(%ebp),%esi
  800953:	8b 55 0c             	mov    0xc(%ebp),%edx
  800956:	89 f3                	mov    %esi,%ebx
  800958:	03 5d 10             	add    0x10(%ebp),%ebx
  80095b:	89 f0                	mov    %esi,%eax
  80095d:	eb 0f                	jmp    80096e <strncpy+0x23>
  80095f:	83 c0 01             	add    $0x1,%eax
  800962:	0f b6 0a             	movzbl (%edx),%ecx
  800965:	88 48 ff             	mov    %cl,-0x1(%eax)
  800968:	80 f9 01             	cmp    $0x1,%cl
  80096b:	83 da ff             	sbb    $0xffffffff,%edx
  80096e:	39 d8                	cmp    %ebx,%eax
  800970:	75 ed                	jne    80095f <strncpy+0x14>
  800972:	89 f0                	mov    %esi,%eax
  800974:	5b                   	pop    %ebx
  800975:	5e                   	pop    %esi
  800976:	5d                   	pop    %ebp
  800977:	c3                   	ret

00800978 <strlcpy>:
  800978:	55                   	push   %ebp
  800979:	89 e5                	mov    %esp,%ebp
  80097b:	56                   	push   %esi
  80097c:	53                   	push   %ebx
  80097d:	8b 75 08             	mov    0x8(%ebp),%esi
  800980:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800983:	8b 55 10             	mov    0x10(%ebp),%edx
  800986:	89 f0                	mov    %esi,%eax
  800988:	85 d2                	test   %edx,%edx
  80098a:	74 21                	je     8009ad <strlcpy+0x35>
  80098c:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800990:	89 f2                	mov    %esi,%edx
  800992:	eb 09                	jmp    80099d <strlcpy+0x25>
  800994:	83 c1 01             	add    $0x1,%ecx
  800997:	83 c2 01             	add    $0x1,%edx
  80099a:	88 5a ff             	mov    %bl,-0x1(%edx)
  80099d:	39 c2                	cmp    %eax,%edx
  80099f:	74 09                	je     8009aa <strlcpy+0x32>
  8009a1:	0f b6 19             	movzbl (%ecx),%ebx
  8009a4:	84 db                	test   %bl,%bl
  8009a6:	75 ec                	jne    800994 <strlcpy+0x1c>
  8009a8:	89 d0                	mov    %edx,%eax
  8009aa:	c6 00 00             	movb   $0x0,(%eax)
  8009ad:	29 f0                	sub    %esi,%eax
  8009af:	5b                   	pop    %ebx
  8009b0:	5e                   	pop    %esi
  8009b1:	5d                   	pop    %ebp
  8009b2:	c3                   	ret

008009b3 <strcmp>:
  8009b3:	55                   	push   %ebp
  8009b4:	89 e5                	mov    %esp,%ebp
  8009b6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009bc:	eb 06                	jmp    8009c4 <strcmp+0x11>
  8009be:	83 c1 01             	add    $0x1,%ecx
  8009c1:	83 c2 01             	add    $0x1,%edx
  8009c4:	0f b6 01             	movzbl (%ecx),%eax
  8009c7:	84 c0                	test   %al,%al
  8009c9:	74 04                	je     8009cf <strcmp+0x1c>
  8009cb:	3a 02                	cmp    (%edx),%al
  8009cd:	74 ef                	je     8009be <strcmp+0xb>
  8009cf:	0f b6 c0             	movzbl %al,%eax
  8009d2:	0f b6 12             	movzbl (%edx),%edx
  8009d5:	29 d0                	sub    %edx,%eax
  8009d7:	5d                   	pop    %ebp
  8009d8:	c3                   	ret

008009d9 <strncmp>:
  8009d9:	55                   	push   %ebp
  8009da:	89 e5                	mov    %esp,%ebp
  8009dc:	53                   	push   %ebx
  8009dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009e3:	8b 55 10             	mov    0x10(%ebp),%edx
  8009e6:	eb 09                	jmp    8009f1 <strncmp+0x18>
  8009e8:	83 ea 01             	sub    $0x1,%edx
  8009eb:	83 c0 01             	add    $0x1,%eax
  8009ee:	83 c1 01             	add    $0x1,%ecx
  8009f1:	85 d2                	test   %edx,%edx
  8009f3:	74 18                	je     800a0d <strncmp+0x34>
  8009f5:	0f b6 18             	movzbl (%eax),%ebx
  8009f8:	84 db                	test   %bl,%bl
  8009fa:	74 04                	je     800a00 <strncmp+0x27>
  8009fc:	3a 19                	cmp    (%ecx),%bl
  8009fe:	74 e8                	je     8009e8 <strncmp+0xf>
  800a00:	0f b6 00             	movzbl (%eax),%eax
  800a03:	0f b6 11             	movzbl (%ecx),%edx
  800a06:	29 d0                	sub    %edx,%eax
  800a08:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a0b:	c9                   	leave
  800a0c:	c3                   	ret
  800a0d:	b8 00 00 00 00       	mov    $0x0,%eax
  800a12:	eb f4                	jmp    800a08 <strncmp+0x2f>

00800a14 <strchr>:
  800a14:	55                   	push   %ebp
  800a15:	89 e5                	mov    %esp,%ebp
  800a17:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1a:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a1e:	eb 03                	jmp    800a23 <strchr+0xf>
  800a20:	83 c0 01             	add    $0x1,%eax
  800a23:	0f b6 10             	movzbl (%eax),%edx
  800a26:	84 d2                	test   %dl,%dl
  800a28:	74 06                	je     800a30 <strchr+0x1c>
  800a2a:	38 ca                	cmp    %cl,%dl
  800a2c:	75 f2                	jne    800a20 <strchr+0xc>
  800a2e:	eb 05                	jmp    800a35 <strchr+0x21>
  800a30:	b8 00 00 00 00       	mov    $0x0,%eax
  800a35:	5d                   	pop    %ebp
  800a36:	c3                   	ret

00800a37 <strfind>:
  800a37:	55                   	push   %ebp
  800a38:	89 e5                	mov    %esp,%ebp
  800a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3d:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a41:	0f b6 10             	movzbl (%eax),%edx
  800a44:	38 ca                	cmp    %cl,%dl
  800a46:	74 09                	je     800a51 <strfind+0x1a>
  800a48:	84 d2                	test   %dl,%dl
  800a4a:	74 05                	je     800a51 <strfind+0x1a>
  800a4c:	83 c0 01             	add    $0x1,%eax
  800a4f:	eb f0                	jmp    800a41 <strfind+0xa>
  800a51:	5d                   	pop    %ebp
  800a52:	c3                   	ret

00800a53 <memset>:
  800a53:	55                   	push   %ebp
  800a54:	89 e5                	mov    %esp,%ebp
  800a56:	57                   	push   %edi
  800a57:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a5d:	85 c9                	test   %ecx,%ecx
  800a5f:	74 24                	je     800a85 <memset+0x32>
  800a61:	89 d0                	mov    %edx,%eax
  800a63:	09 c8                	or     %ecx,%eax
  800a65:	a8 03                	test   $0x3,%al
  800a67:	75 14                	jne    800a7d <memset+0x2a>
  800a69:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a6d:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a73:	c1 e9 02             	shr    $0x2,%ecx
  800a76:	89 d7                	mov    %edx,%edi
  800a78:	fc                   	cld
  800a79:	f3 ab                	rep stos %eax,%es:(%edi)
  800a7b:	eb 08                	jmp    800a85 <memset+0x32>
  800a7d:	89 d7                	mov    %edx,%edi
  800a7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a82:	fc                   	cld
  800a83:	f3 aa                	rep stos %al,%es:(%edi)
  800a85:	89 d0                	mov    %edx,%eax
  800a87:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a8a:	c9                   	leave
  800a8b:	c3                   	ret

00800a8c <memmove>:
  800a8c:	55                   	push   %ebp
  800a8d:	89 e5                	mov    %esp,%ebp
  800a8f:	57                   	push   %edi
  800a90:	56                   	push   %esi
  800a91:	8b 45 08             	mov    0x8(%ebp),%eax
  800a94:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a97:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a9a:	39 c6                	cmp    %eax,%esi
  800a9c:	73 32                	jae    800ad0 <memmove+0x44>
  800a9e:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800aa1:	39 d0                	cmp    %edx,%eax
  800aa3:	73 2b                	jae    800ad0 <memmove+0x44>
  800aa5:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800aa8:	89 fe                	mov    %edi,%esi
  800aaa:	09 ce                	or     %ecx,%esi
  800aac:	09 d6                	or     %edx,%esi
  800aae:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800ab4:	75 0e                	jne    800ac4 <memmove+0x38>
  800ab6:	83 ef 04             	sub    $0x4,%edi
  800ab9:	8d 72 fc             	lea    -0x4(%edx),%esi
  800abc:	c1 e9 02             	shr    $0x2,%ecx
  800abf:	fd                   	std
  800ac0:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ac2:	eb 09                	jmp    800acd <memmove+0x41>
  800ac4:	83 ef 01             	sub    $0x1,%edi
  800ac7:	8d 72 ff             	lea    -0x1(%edx),%esi
  800aca:	fd                   	std
  800acb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800acd:	fc                   	cld
  800ace:	eb 1a                	jmp    800aea <memmove+0x5e>
  800ad0:	89 c2                	mov    %eax,%edx
  800ad2:	09 ca                	or     %ecx,%edx
  800ad4:	09 f2                	or     %esi,%edx
  800ad6:	f6 c2 03             	test   $0x3,%dl
  800ad9:	75 0a                	jne    800ae5 <memmove+0x59>
  800adb:	c1 e9 02             	shr    $0x2,%ecx
  800ade:	89 c7                	mov    %eax,%edi
  800ae0:	fc                   	cld
  800ae1:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ae3:	eb 05                	jmp    800aea <memmove+0x5e>
  800ae5:	89 c7                	mov    %eax,%edi
  800ae7:	fc                   	cld
  800ae8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aea:	5e                   	pop    %esi
  800aeb:	5f                   	pop    %edi
  800aec:	5d                   	pop    %ebp
  800aed:	c3                   	ret

00800aee <memcpy>:
  800aee:	55                   	push   %ebp
  800aef:	89 e5                	mov    %esp,%ebp
  800af1:	83 ec 0c             	sub    $0xc,%esp
  800af4:	ff 75 10             	push   0x10(%ebp)
  800af7:	ff 75 0c             	push   0xc(%ebp)
  800afa:	ff 75 08             	push   0x8(%ebp)
  800afd:	e8 8a ff ff ff       	call   800a8c <memmove>
  800b02:	c9                   	leave
  800b03:	c3                   	ret

00800b04 <memcmp>:
  800b04:	55                   	push   %ebp
  800b05:	89 e5                	mov    %esp,%ebp
  800b07:	56                   	push   %esi
  800b08:	53                   	push   %ebx
  800b09:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b0f:	89 c6                	mov    %eax,%esi
  800b11:	03 75 10             	add    0x10(%ebp),%esi
  800b14:	eb 06                	jmp    800b1c <memcmp+0x18>
  800b16:	83 c0 01             	add    $0x1,%eax
  800b19:	83 c2 01             	add    $0x1,%edx
  800b1c:	39 f0                	cmp    %esi,%eax
  800b1e:	74 14                	je     800b34 <memcmp+0x30>
  800b20:	0f b6 08             	movzbl (%eax),%ecx
  800b23:	0f b6 1a             	movzbl (%edx),%ebx
  800b26:	38 d9                	cmp    %bl,%cl
  800b28:	74 ec                	je     800b16 <memcmp+0x12>
  800b2a:	0f b6 c1             	movzbl %cl,%eax
  800b2d:	0f b6 db             	movzbl %bl,%ebx
  800b30:	29 d8                	sub    %ebx,%eax
  800b32:	eb 05                	jmp    800b39 <memcmp+0x35>
  800b34:	b8 00 00 00 00       	mov    $0x0,%eax
  800b39:	5b                   	pop    %ebx
  800b3a:	5e                   	pop    %esi
  800b3b:	5d                   	pop    %ebp
  800b3c:	c3                   	ret

00800b3d <memfind>:
  800b3d:	55                   	push   %ebp
  800b3e:	89 e5                	mov    %esp,%ebp
  800b40:	8b 45 08             	mov    0x8(%ebp),%eax
  800b43:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b46:	89 c2                	mov    %eax,%edx
  800b48:	03 55 10             	add    0x10(%ebp),%edx
  800b4b:	eb 03                	jmp    800b50 <memfind+0x13>
  800b4d:	83 c0 01             	add    $0x1,%eax
  800b50:	39 d0                	cmp    %edx,%eax
  800b52:	73 04                	jae    800b58 <memfind+0x1b>
  800b54:	38 08                	cmp    %cl,(%eax)
  800b56:	75 f5                	jne    800b4d <memfind+0x10>
  800b58:	5d                   	pop    %ebp
  800b59:	c3                   	ret

00800b5a <strtol>:
  800b5a:	55                   	push   %ebp
  800b5b:	89 e5                	mov    %esp,%ebp
  800b5d:	57                   	push   %edi
  800b5e:	56                   	push   %esi
  800b5f:	53                   	push   %ebx
  800b60:	8b 55 08             	mov    0x8(%ebp),%edx
  800b63:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b66:	eb 03                	jmp    800b6b <strtol+0x11>
  800b68:	83 c2 01             	add    $0x1,%edx
  800b6b:	0f b6 02             	movzbl (%edx),%eax
  800b6e:	3c 20                	cmp    $0x20,%al
  800b70:	74 f6                	je     800b68 <strtol+0xe>
  800b72:	3c 09                	cmp    $0x9,%al
  800b74:	74 f2                	je     800b68 <strtol+0xe>
  800b76:	3c 2b                	cmp    $0x2b,%al
  800b78:	74 2a                	je     800ba4 <strtol+0x4a>
  800b7a:	bf 00 00 00 00       	mov    $0x0,%edi
  800b7f:	3c 2d                	cmp    $0x2d,%al
  800b81:	74 2b                	je     800bae <strtol+0x54>
  800b83:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b89:	75 0f                	jne    800b9a <strtol+0x40>
  800b8b:	80 3a 30             	cmpb   $0x30,(%edx)
  800b8e:	74 28                	je     800bb8 <strtol+0x5e>
  800b90:	85 db                	test   %ebx,%ebx
  800b92:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b97:	0f 44 d8             	cmove  %eax,%ebx
  800b9a:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b9f:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800ba2:	eb 46                	jmp    800bea <strtol+0x90>
  800ba4:	83 c2 01             	add    $0x1,%edx
  800ba7:	bf 00 00 00 00       	mov    $0x0,%edi
  800bac:	eb d5                	jmp    800b83 <strtol+0x29>
  800bae:	83 c2 01             	add    $0x1,%edx
  800bb1:	bf 01 00 00 00       	mov    $0x1,%edi
  800bb6:	eb cb                	jmp    800b83 <strtol+0x29>
  800bb8:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bbc:	74 0e                	je     800bcc <strtol+0x72>
  800bbe:	85 db                	test   %ebx,%ebx
  800bc0:	75 d8                	jne    800b9a <strtol+0x40>
  800bc2:	83 c2 01             	add    $0x1,%edx
  800bc5:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bca:	eb ce                	jmp    800b9a <strtol+0x40>
  800bcc:	83 c2 02             	add    $0x2,%edx
  800bcf:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bd4:	eb c4                	jmp    800b9a <strtol+0x40>
  800bd6:	0f be c0             	movsbl %al,%eax
  800bd9:	83 e8 30             	sub    $0x30,%eax
  800bdc:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bdf:	7d 3a                	jge    800c1b <strtol+0xc1>
  800be1:	83 c2 01             	add    $0x1,%edx
  800be4:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800be8:	01 c1                	add    %eax,%ecx
  800bea:	0f b6 02             	movzbl (%edx),%eax
  800bed:	8d 70 d0             	lea    -0x30(%eax),%esi
  800bf0:	89 f3                	mov    %esi,%ebx
  800bf2:	80 fb 09             	cmp    $0x9,%bl
  800bf5:	76 df                	jbe    800bd6 <strtol+0x7c>
  800bf7:	8d 70 9f             	lea    -0x61(%eax),%esi
  800bfa:	89 f3                	mov    %esi,%ebx
  800bfc:	80 fb 19             	cmp    $0x19,%bl
  800bff:	77 08                	ja     800c09 <strtol+0xaf>
  800c01:	0f be c0             	movsbl %al,%eax
  800c04:	83 e8 57             	sub    $0x57,%eax
  800c07:	eb d3                	jmp    800bdc <strtol+0x82>
  800c09:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c0c:	89 f3                	mov    %esi,%ebx
  800c0e:	80 fb 19             	cmp    $0x19,%bl
  800c11:	77 08                	ja     800c1b <strtol+0xc1>
  800c13:	0f be c0             	movsbl %al,%eax
  800c16:	83 e8 37             	sub    $0x37,%eax
  800c19:	eb c1                	jmp    800bdc <strtol+0x82>
  800c1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c1f:	74 05                	je     800c26 <strtol+0xcc>
  800c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c24:	89 10                	mov    %edx,(%eax)
  800c26:	89 c8                	mov    %ecx,%eax
  800c28:	f7 d8                	neg    %eax
  800c2a:	85 ff                	test   %edi,%edi
  800c2c:	0f 45 c8             	cmovne %eax,%ecx
  800c2f:	89 c8                	mov    %ecx,%eax
  800c31:	5b                   	pop    %ebx
  800c32:	5e                   	pop    %esi
  800c33:	5f                   	pop    %edi
  800c34:	5d                   	pop    %ebp
  800c35:	c3                   	ret
  800c36:	66 90                	xchg   %ax,%ax
  800c38:	66 90                	xchg   %ax,%ax
  800c3a:	66 90                	xchg   %ax,%ax
  800c3c:	66 90                	xchg   %ax,%ax
  800c3e:	66 90                	xchg   %ax,%ax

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
