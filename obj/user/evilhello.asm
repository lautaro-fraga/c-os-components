
obj/user/evilhello:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 19 00 00 00       	call   80004a <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	83 ec 10             	sub    $0x10,%esp
  800039:	6a 64                	push   $0x64
  80003b:	68 0c 00 10 f0       	push   $0xf010000c
  800040:	e8 aa 00 00 00       	call   8000ef <sys_cputs>
  800045:	83 c4 10             	add    $0x10,%esp
  800048:	c9                   	leave
  800049:	c3                   	ret

0080004a <libmain>:
  80004a:	55                   	push   %ebp
  80004b:	89 e5                	mov    %esp,%ebp
  80004d:	56                   	push   %esi
  80004e:	53                   	push   %ebx
  80004f:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800052:	8b 75 0c             	mov    0xc(%ebp),%esi
  800055:	e8 01 01 00 00       	call   80015b <sys_getenvid>
  80005a:	85 c0                	test   %eax,%eax
  80005c:	78 12                	js     800070 <libmain+0x26>
  80005e:	25 ff 03 00 00       	and    $0x3ff,%eax
  800063:	c1 e0 07             	shl    $0x7,%eax
  800066:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80006b:	a3 04 20 80 00       	mov    %eax,0x802004
  800070:	85 db                	test   %ebx,%ebx
  800072:	7e 07                	jle    80007b <libmain+0x31>
  800074:	8b 06                	mov    (%esi),%eax
  800076:	a3 00 20 80 00       	mov    %eax,0x802000
  80007b:	83 ec 08             	sub    $0x8,%esp
  80007e:	56                   	push   %esi
  80007f:	53                   	push   %ebx
  800080:	e8 ae ff ff ff       	call   800033 <umain>
  800085:	e8 0a 00 00 00       	call   800094 <exit>
  80008a:	83 c4 10             	add    $0x10,%esp
  80008d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800090:	5b                   	pop    %ebx
  800091:	5e                   	pop    %esi
  800092:	5d                   	pop    %ebp
  800093:	c3                   	ret

00800094 <exit>:
  800094:	55                   	push   %ebp
  800095:	89 e5                	mov    %esp,%ebp
  800097:	83 ec 14             	sub    $0x14,%esp
  80009a:	6a 00                	push   $0x0
  80009c:	e8 98 00 00 00       	call   800139 <sys_env_destroy>
  8000a1:	83 c4 10             	add    $0x10,%esp
  8000a4:	c9                   	leave
  8000a5:	c3                   	ret

008000a6 <syscall>:
  8000a6:	55                   	push   %ebp
  8000a7:	89 e5                	mov    %esp,%ebp
  8000a9:	57                   	push   %edi
  8000aa:	56                   	push   %esi
  8000ab:	53                   	push   %ebx
  8000ac:	83 ec 1c             	sub    $0x1c,%esp
  8000af:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000b2:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000b5:	89 ca                	mov    %ecx,%edx
  8000b7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000ba:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000bd:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000c0:	8b 75 14             	mov    0x14(%ebp),%esi
  8000c3:	cd 30                	int    $0x30
  8000c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000c9:	74 04                	je     8000cf <syscall+0x29>
  8000cb:	85 c0                	test   %eax,%eax
  8000cd:	7f 08                	jg     8000d7 <syscall+0x31>
  8000cf:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000d2:	5b                   	pop    %ebx
  8000d3:	5e                   	pop    %esi
  8000d4:	5f                   	pop    %edi
  8000d5:	5d                   	pop    %ebp
  8000d6:	c3                   	ret
  8000d7:	83 ec 0c             	sub    $0xc,%esp
  8000da:	50                   	push   %eax
  8000db:	ff 75 e0             	push   -0x20(%ebp)
  8000de:	68 ca 0e 80 00       	push   $0x800eca
  8000e3:	6a 1e                	push   $0x1e
  8000e5:	68 e7 0e 80 00       	push   $0x800ee7
  8000ea:	e8 f6 01 00 00       	call   8002e5 <_panic>

008000ef <sys_cputs>:
  8000ef:	55                   	push   %ebp
  8000f0:	89 e5                	mov    %esp,%ebp
  8000f2:	83 ec 08             	sub    $0x8,%esp
  8000f5:	6a 00                	push   $0x0
  8000f7:	6a 00                	push   $0x0
  8000f9:	6a 00                	push   $0x0
  8000fb:	ff 75 0c             	push   0xc(%ebp)
  8000fe:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800101:	ba 00 00 00 00       	mov    $0x0,%edx
  800106:	b8 00 00 00 00       	mov    $0x0,%eax
  80010b:	e8 96 ff ff ff       	call   8000a6 <syscall>
  800110:	83 c4 10             	add    $0x10,%esp
  800113:	c9                   	leave
  800114:	c3                   	ret

00800115 <sys_cgetc>:
  800115:	55                   	push   %ebp
  800116:	89 e5                	mov    %esp,%ebp
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	6a 00                	push   $0x0
  80011d:	6a 00                	push   $0x0
  80011f:	6a 00                	push   $0x0
  800121:	6a 00                	push   $0x0
  800123:	b9 00 00 00 00       	mov    $0x0,%ecx
  800128:	ba 00 00 00 00       	mov    $0x0,%edx
  80012d:	b8 01 00 00 00       	mov    $0x1,%eax
  800132:	e8 6f ff ff ff       	call   8000a6 <syscall>
  800137:	c9                   	leave
  800138:	c3                   	ret

00800139 <sys_env_destroy>:
  800139:	55                   	push   %ebp
  80013a:	89 e5                	mov    %esp,%ebp
  80013c:	83 ec 08             	sub    $0x8,%esp
  80013f:	6a 00                	push   $0x0
  800141:	6a 00                	push   $0x0
  800143:	6a 00                	push   $0x0
  800145:	6a 00                	push   $0x0
  800147:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80014a:	ba 01 00 00 00       	mov    $0x1,%edx
  80014f:	b8 03 00 00 00       	mov    $0x3,%eax
  800154:	e8 4d ff ff ff       	call   8000a6 <syscall>
  800159:	c9                   	leave
  80015a:	c3                   	ret

0080015b <sys_getenvid>:
  80015b:	55                   	push   %ebp
  80015c:	89 e5                	mov    %esp,%ebp
  80015e:	83 ec 08             	sub    $0x8,%esp
  800161:	6a 00                	push   $0x0
  800163:	6a 00                	push   $0x0
  800165:	6a 00                	push   $0x0
  800167:	6a 00                	push   $0x0
  800169:	b9 00 00 00 00       	mov    $0x0,%ecx
  80016e:	ba 00 00 00 00       	mov    $0x0,%edx
  800173:	b8 02 00 00 00       	mov    $0x2,%eax
  800178:	e8 29 ff ff ff       	call   8000a6 <syscall>
  80017d:	c9                   	leave
  80017e:	c3                   	ret

0080017f <sys_yield>:
  80017f:	55                   	push   %ebp
  800180:	89 e5                	mov    %esp,%ebp
  800182:	83 ec 08             	sub    $0x8,%esp
  800185:	6a 00                	push   $0x0
  800187:	6a 00                	push   $0x0
  800189:	6a 00                	push   $0x0
  80018b:	6a 00                	push   $0x0
  80018d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800192:	ba 00 00 00 00       	mov    $0x0,%edx
  800197:	b8 0a 00 00 00       	mov    $0xa,%eax
  80019c:	e8 05 ff ff ff       	call   8000a6 <syscall>
  8001a1:	83 c4 10             	add    $0x10,%esp
  8001a4:	c9                   	leave
  8001a5:	c3                   	ret

008001a6 <sys_page_alloc>:
  8001a6:	55                   	push   %ebp
  8001a7:	89 e5                	mov    %esp,%ebp
  8001a9:	83 ec 08             	sub    $0x8,%esp
  8001ac:	6a 00                	push   $0x0
  8001ae:	6a 00                	push   $0x0
  8001b0:	ff 75 10             	push   0x10(%ebp)
  8001b3:	ff 75 0c             	push   0xc(%ebp)
  8001b6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001b9:	ba 01 00 00 00       	mov    $0x1,%edx
  8001be:	b8 04 00 00 00       	mov    $0x4,%eax
  8001c3:	e8 de fe ff ff       	call   8000a6 <syscall>
  8001c8:	c9                   	leave
  8001c9:	c3                   	ret

008001ca <sys_page_map>:
  8001ca:	55                   	push   %ebp
  8001cb:	89 e5                	mov    %esp,%ebp
  8001cd:	83 ec 08             	sub    $0x8,%esp
  8001d0:	ff 75 18             	push   0x18(%ebp)
  8001d3:	ff 75 14             	push   0x14(%ebp)
  8001d6:	ff 75 10             	push   0x10(%ebp)
  8001d9:	ff 75 0c             	push   0xc(%ebp)
  8001dc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001df:	ba 01 00 00 00       	mov    $0x1,%edx
  8001e4:	b8 05 00 00 00       	mov    $0x5,%eax
  8001e9:	e8 b8 fe ff ff       	call   8000a6 <syscall>
  8001ee:	c9                   	leave
  8001ef:	c3                   	ret

008001f0 <sys_page_unmap>:
  8001f0:	55                   	push   %ebp
  8001f1:	89 e5                	mov    %esp,%ebp
  8001f3:	83 ec 08             	sub    $0x8,%esp
  8001f6:	6a 00                	push   $0x0
  8001f8:	6a 00                	push   $0x0
  8001fa:	6a 00                	push   $0x0
  8001fc:	ff 75 0c             	push   0xc(%ebp)
  8001ff:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800202:	ba 01 00 00 00       	mov    $0x1,%edx
  800207:	b8 06 00 00 00       	mov    $0x6,%eax
  80020c:	e8 95 fe ff ff       	call   8000a6 <syscall>
  800211:	c9                   	leave
  800212:	c3                   	ret

00800213 <sys_env_set_status>:
  800213:	55                   	push   %ebp
  800214:	89 e5                	mov    %esp,%ebp
  800216:	83 ec 08             	sub    $0x8,%esp
  800219:	6a 00                	push   $0x0
  80021b:	6a 00                	push   $0x0
  80021d:	6a 00                	push   $0x0
  80021f:	ff 75 0c             	push   0xc(%ebp)
  800222:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800225:	ba 01 00 00 00       	mov    $0x1,%edx
  80022a:	b8 08 00 00 00       	mov    $0x8,%eax
  80022f:	e8 72 fe ff ff       	call   8000a6 <syscall>
  800234:	c9                   	leave
  800235:	c3                   	ret

00800236 <sys_env_set_pgfault_upcall>:
  800236:	55                   	push   %ebp
  800237:	89 e5                	mov    %esp,%ebp
  800239:	83 ec 08             	sub    $0x8,%esp
  80023c:	6a 00                	push   $0x0
  80023e:	6a 00                	push   $0x0
  800240:	6a 00                	push   $0x0
  800242:	ff 75 0c             	push   0xc(%ebp)
  800245:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800248:	ba 01 00 00 00       	mov    $0x1,%edx
  80024d:	b8 09 00 00 00       	mov    $0x9,%eax
  800252:	e8 4f fe ff ff       	call   8000a6 <syscall>
  800257:	c9                   	leave
  800258:	c3                   	ret

00800259 <sys_ipc_try_send>:
  800259:	55                   	push   %ebp
  80025a:	89 e5                	mov    %esp,%ebp
  80025c:	83 ec 08             	sub    $0x8,%esp
  80025f:	6a 00                	push   $0x0
  800261:	ff 75 14             	push   0x14(%ebp)
  800264:	ff 75 10             	push   0x10(%ebp)
  800267:	ff 75 0c             	push   0xc(%ebp)
  80026a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80026d:	ba 00 00 00 00       	mov    $0x0,%edx
  800272:	b8 0b 00 00 00       	mov    $0xb,%eax
  800277:	e8 2a fe ff ff       	call   8000a6 <syscall>
  80027c:	c9                   	leave
  80027d:	c3                   	ret

0080027e <sys_ipc_recv>:
  80027e:	55                   	push   %ebp
  80027f:	89 e5                	mov    %esp,%ebp
  800281:	83 ec 08             	sub    $0x8,%esp
  800284:	6a 00                	push   $0x0
  800286:	6a 00                	push   $0x0
  800288:	6a 00                	push   $0x0
  80028a:	6a 00                	push   $0x0
  80028c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80028f:	ba 01 00 00 00       	mov    $0x1,%edx
  800294:	b8 0c 00 00 00       	mov    $0xc,%eax
  800299:	e8 08 fe ff ff       	call   8000a6 <syscall>
  80029e:	c9                   	leave
  80029f:	c3                   	ret

008002a0 <sys_env_get_priority>:
  8002a0:	55                   	push   %ebp
  8002a1:	89 e5                	mov    %esp,%ebp
  8002a3:	83 ec 08             	sub    $0x8,%esp
  8002a6:	6a 00                	push   $0x0
  8002a8:	6a 00                	push   $0x0
  8002aa:	6a 00                	push   $0x0
  8002ac:	6a 00                	push   $0x0
  8002ae:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8002b6:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002bb:	e8 e6 fd ff ff       	call   8000a6 <syscall>
  8002c0:	c9                   	leave
  8002c1:	c3                   	ret

008002c2 <sys_env_set_priority>:
  8002c2:	55                   	push   %ebp
  8002c3:	89 e5                	mov    %esp,%ebp
  8002c5:	83 ec 08             	sub    $0x8,%esp
  8002c8:	6a 00                	push   $0x0
  8002ca:	6a 00                	push   $0x0
  8002cc:	6a 00                	push   $0x0
  8002ce:	ff 75 0c             	push   0xc(%ebp)
  8002d1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8002d9:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002de:	e8 c3 fd ff ff       	call   8000a6 <syscall>
  8002e3:	c9                   	leave
  8002e4:	c3                   	ret

008002e5 <_panic>:
  8002e5:	55                   	push   %ebp
  8002e6:	89 e5                	mov    %esp,%ebp
  8002e8:	56                   	push   %esi
  8002e9:	53                   	push   %ebx
  8002ea:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002ed:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002f3:	e8 63 fe ff ff       	call   80015b <sys_getenvid>
  8002f8:	83 ec 0c             	sub    $0xc,%esp
  8002fb:	ff 75 0c             	push   0xc(%ebp)
  8002fe:	ff 75 08             	push   0x8(%ebp)
  800301:	56                   	push   %esi
  800302:	50                   	push   %eax
  800303:	68 b0 0f 80 00       	push   $0x800fb0
  800308:	e8 b3 00 00 00       	call   8003c0 <cprintf>
  80030d:	83 c4 18             	add    $0x18,%esp
  800310:	53                   	push   %ebx
  800311:	ff 75 10             	push   0x10(%ebp)
  800314:	e8 56 00 00 00       	call   80036f <vcprintf>
  800319:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  800320:	e8 9b 00 00 00       	call   8003c0 <cprintf>
  800325:	83 c4 10             	add    $0x10,%esp
  800328:	cc                   	int3
  800329:	eb fd                	jmp    800328 <_panic+0x43>

0080032b <putch>:
  80032b:	55                   	push   %ebp
  80032c:	89 e5                	mov    %esp,%ebp
  80032e:	53                   	push   %ebx
  80032f:	83 ec 04             	sub    $0x4,%esp
  800332:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800335:	8b 13                	mov    (%ebx),%edx
  800337:	8d 42 01             	lea    0x1(%edx),%eax
  80033a:	89 03                	mov    %eax,(%ebx)
  80033c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80033f:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  800343:	3d ff 00 00 00       	cmp    $0xff,%eax
  800348:	74 09                	je     800353 <putch+0x28>
  80034a:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80034e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800351:	c9                   	leave
  800352:	c3                   	ret
  800353:	83 ec 08             	sub    $0x8,%esp
  800356:	68 ff 00 00 00       	push   $0xff
  80035b:	8d 43 08             	lea    0x8(%ebx),%eax
  80035e:	50                   	push   %eax
  80035f:	e8 8b fd ff ff       	call   8000ef <sys_cputs>
  800364:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  80036a:	83 c4 10             	add    $0x10,%esp
  80036d:	eb db                	jmp    80034a <putch+0x1f>

0080036f <vcprintf>:
  80036f:	55                   	push   %ebp
  800370:	89 e5                	mov    %esp,%ebp
  800372:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800378:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80037f:	00 00 00 
  800382:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800389:	00 00 00 
  80038c:	ff 75 0c             	push   0xc(%ebp)
  80038f:	ff 75 08             	push   0x8(%ebp)
  800392:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800398:	50                   	push   %eax
  800399:	68 2b 03 80 00       	push   $0x80032b
  80039e:	e8 74 01 00 00       	call   800517 <vprintfmt>
  8003a3:	83 c4 08             	add    $0x8,%esp
  8003a6:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  8003ac:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  8003b2:	50                   	push   %eax
  8003b3:	e8 37 fd ff ff       	call   8000ef <sys_cputs>
  8003b8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003be:	c9                   	leave
  8003bf:	c3                   	ret

008003c0 <cprintf>:
  8003c0:	55                   	push   %ebp
  8003c1:	89 e5                	mov    %esp,%ebp
  8003c3:	83 ec 10             	sub    $0x10,%esp
  8003c6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c9:	50                   	push   %eax
  8003ca:	ff 75 08             	push   0x8(%ebp)
  8003cd:	e8 9d ff ff ff       	call   80036f <vcprintf>
  8003d2:	c9                   	leave
  8003d3:	c3                   	ret

008003d4 <printnum>:
  8003d4:	55                   	push   %ebp
  8003d5:	89 e5                	mov    %esp,%ebp
  8003d7:	57                   	push   %edi
  8003d8:	56                   	push   %esi
  8003d9:	53                   	push   %ebx
  8003da:	83 ec 1c             	sub    $0x1c,%esp
  8003dd:	89 c7                	mov    %eax,%edi
  8003df:	89 d6                	mov    %edx,%esi
  8003e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003e7:	89 d1                	mov    %edx,%ecx
  8003e9:	89 c2                	mov    %eax,%edx
  8003eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003ee:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8003f4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003fa:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800401:	39 c2                	cmp    %eax,%edx
  800403:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  800406:	72 3e                	jb     800446 <printnum+0x72>
  800408:	83 ec 0c             	sub    $0xc,%esp
  80040b:	ff 75 18             	push   0x18(%ebp)
  80040e:	83 eb 01             	sub    $0x1,%ebx
  800411:	53                   	push   %ebx
  800412:	50                   	push   %eax
  800413:	83 ec 08             	sub    $0x8,%esp
  800416:	ff 75 e4             	push   -0x1c(%ebp)
  800419:	ff 75 e0             	push   -0x20(%ebp)
  80041c:	ff 75 dc             	push   -0x24(%ebp)
  80041f:	ff 75 d8             	push   -0x28(%ebp)
  800422:	e8 19 08 00 00       	call   800c40 <__udivdi3>
  800427:	83 c4 18             	add    $0x18,%esp
  80042a:	52                   	push   %edx
  80042b:	50                   	push   %eax
  80042c:	89 f2                	mov    %esi,%edx
  80042e:	89 f8                	mov    %edi,%eax
  800430:	e8 9f ff ff ff       	call   8003d4 <printnum>
  800435:	83 c4 20             	add    $0x20,%esp
  800438:	eb 13                	jmp    80044d <printnum+0x79>
  80043a:	83 ec 08             	sub    $0x8,%esp
  80043d:	56                   	push   %esi
  80043e:	ff 75 18             	push   0x18(%ebp)
  800441:	ff d7                	call   *%edi
  800443:	83 c4 10             	add    $0x10,%esp
  800446:	83 eb 01             	sub    $0x1,%ebx
  800449:	85 db                	test   %ebx,%ebx
  80044b:	7f ed                	jg     80043a <printnum+0x66>
  80044d:	83 ec 08             	sub    $0x8,%esp
  800450:	56                   	push   %esi
  800451:	83 ec 04             	sub    $0x4,%esp
  800454:	ff 75 e4             	push   -0x1c(%ebp)
  800457:	ff 75 e0             	push   -0x20(%ebp)
  80045a:	ff 75 dc             	push   -0x24(%ebp)
  80045d:	ff 75 d8             	push   -0x28(%ebp)
  800460:	e8 0b 09 00 00       	call   800d70 <__umoddi3>
  800465:	83 c4 14             	add    $0x14,%esp
  800468:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  80046f:	50                   	push   %eax
  800470:	ff d7                	call   *%edi
  800472:	83 c4 10             	add    $0x10,%esp
  800475:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800478:	5b                   	pop    %ebx
  800479:	5e                   	pop    %esi
  80047a:	5f                   	pop    %edi
  80047b:	5d                   	pop    %ebp
  80047c:	c3                   	ret

0080047d <getuint>:
  80047d:	83 fa 01             	cmp    $0x1,%edx
  800480:	7f 13                	jg     800495 <getuint+0x18>
  800482:	85 d2                	test   %edx,%edx
  800484:	74 1c                	je     8004a2 <getuint+0x25>
  800486:	8b 10                	mov    (%eax),%edx
  800488:	8d 4a 04             	lea    0x4(%edx),%ecx
  80048b:	89 08                	mov    %ecx,(%eax)
  80048d:	8b 02                	mov    (%edx),%eax
  80048f:	ba 00 00 00 00       	mov    $0x0,%edx
  800494:	c3                   	ret
  800495:	8b 10                	mov    (%eax),%edx
  800497:	8d 4a 08             	lea    0x8(%edx),%ecx
  80049a:	89 08                	mov    %ecx,(%eax)
  80049c:	8b 02                	mov    (%edx),%eax
  80049e:	8b 52 04             	mov    0x4(%edx),%edx
  8004a1:	c3                   	ret
  8004a2:	8b 10                	mov    (%eax),%edx
  8004a4:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004a7:	89 08                	mov    %ecx,(%eax)
  8004a9:	8b 02                	mov    (%edx),%eax
  8004ab:	ba 00 00 00 00       	mov    $0x0,%edx
  8004b0:	c3                   	ret

008004b1 <getint>:
  8004b1:	83 fa 01             	cmp    $0x1,%edx
  8004b4:	7f 0f                	jg     8004c5 <getint+0x14>
  8004b6:	85 d2                	test   %edx,%edx
  8004b8:	74 18                	je     8004d2 <getint+0x21>
  8004ba:	8b 10                	mov    (%eax),%edx
  8004bc:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004bf:	89 08                	mov    %ecx,(%eax)
  8004c1:	8b 02                	mov    (%edx),%eax
  8004c3:	99                   	cltd
  8004c4:	c3                   	ret
  8004c5:	8b 10                	mov    (%eax),%edx
  8004c7:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004ca:	89 08                	mov    %ecx,(%eax)
  8004cc:	8b 02                	mov    (%edx),%eax
  8004ce:	8b 52 04             	mov    0x4(%edx),%edx
  8004d1:	c3                   	ret
  8004d2:	8b 10                	mov    (%eax),%edx
  8004d4:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004d7:	89 08                	mov    %ecx,(%eax)
  8004d9:	8b 02                	mov    (%edx),%eax
  8004db:	99                   	cltd
  8004dc:	c3                   	ret

008004dd <sprintputch>:
  8004dd:	55                   	push   %ebp
  8004de:	89 e5                	mov    %esp,%ebp
  8004e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e3:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004e7:	8b 10                	mov    (%eax),%edx
  8004e9:	3b 50 04             	cmp    0x4(%eax),%edx
  8004ec:	73 0a                	jae    8004f8 <sprintputch+0x1b>
  8004ee:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004f1:	89 08                	mov    %ecx,(%eax)
  8004f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f6:	88 02                	mov    %al,(%edx)
  8004f8:	5d                   	pop    %ebp
  8004f9:	c3                   	ret

008004fa <printfmt>:
  8004fa:	55                   	push   %ebp
  8004fb:	89 e5                	mov    %esp,%ebp
  8004fd:	83 ec 08             	sub    $0x8,%esp
  800500:	8d 45 14             	lea    0x14(%ebp),%eax
  800503:	50                   	push   %eax
  800504:	ff 75 10             	push   0x10(%ebp)
  800507:	ff 75 0c             	push   0xc(%ebp)
  80050a:	ff 75 08             	push   0x8(%ebp)
  80050d:	e8 05 00 00 00       	call   800517 <vprintfmt>
  800512:	83 c4 10             	add    $0x10,%esp
  800515:	c9                   	leave
  800516:	c3                   	ret

00800517 <vprintfmt>:
  800517:	55                   	push   %ebp
  800518:	89 e5                	mov    %esp,%ebp
  80051a:	57                   	push   %edi
  80051b:	56                   	push   %esi
  80051c:	53                   	push   %ebx
  80051d:	83 ec 2c             	sub    $0x2c,%esp
  800520:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800523:	8b 75 0c             	mov    0xc(%ebp),%esi
  800526:	8b 7d 10             	mov    0x10(%ebp),%edi
  800529:	eb 0a                	jmp    800535 <vprintfmt+0x1e>
  80052b:	83 ec 08             	sub    $0x8,%esp
  80052e:	56                   	push   %esi
  80052f:	50                   	push   %eax
  800530:	ff d3                	call   *%ebx
  800532:	83 c4 10             	add    $0x10,%esp
  800535:	83 c7 01             	add    $0x1,%edi
  800538:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  80053c:	83 f8 25             	cmp    $0x25,%eax
  80053f:	74 0c                	je     80054d <vprintfmt+0x36>
  800541:	85 c0                	test   %eax,%eax
  800543:	75 e6                	jne    80052b <vprintfmt+0x14>
  800545:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800548:	5b                   	pop    %ebx
  800549:	5e                   	pop    %esi
  80054a:	5f                   	pop    %edi
  80054b:	5d                   	pop    %ebp
  80054c:	c3                   	ret
  80054d:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  800551:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800558:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80055f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800566:	b9 00 00 00 00       	mov    $0x0,%ecx
  80056b:	8d 47 01             	lea    0x1(%edi),%eax
  80056e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800571:	0f b6 17             	movzbl (%edi),%edx
  800574:	8d 42 dd             	lea    -0x23(%edx),%eax
  800577:	3c 55                	cmp    $0x55,%al
  800579:	0f 87 c3 02 00 00    	ja     800842 <vprintfmt+0x32b>
  80057f:	0f b6 c0             	movzbl %al,%eax
  800582:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  800589:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80058c:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  800590:	eb d9                	jmp    80056b <vprintfmt+0x54>
  800592:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800595:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800599:	eb d0                	jmp    80056b <vprintfmt+0x54>
  80059b:	0f b6 d2             	movzbl %dl,%edx
  80059e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8005a6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8005a9:	8d 04 80             	lea    (%eax,%eax,4),%eax
  8005ac:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  8005b0:	0f be 17             	movsbl (%edi),%edx
  8005b3:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005b6:	83 f9 09             	cmp    $0x9,%ecx
  8005b9:	77 52                	ja     80060d <vprintfmt+0xf6>
  8005bb:	83 c7 01             	add    $0x1,%edi
  8005be:	eb e9                	jmp    8005a9 <vprintfmt+0x92>
  8005c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c3:	8d 50 04             	lea    0x4(%eax),%edx
  8005c6:	89 55 14             	mov    %edx,0x14(%ebp)
  8005c9:	8b 00                	mov    (%eax),%eax
  8005cb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005ce:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005d1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005d5:	79 94                	jns    80056b <vprintfmt+0x54>
  8005d7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005da:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005dd:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005e4:	eb 85                	jmp    80056b <vprintfmt+0x54>
  8005e6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005e9:	85 d2                	test   %edx,%edx
  8005eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8005f0:	0f 49 c2             	cmovns %edx,%eax
  8005f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005f6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005f9:	e9 6d ff ff ff       	jmp    80056b <vprintfmt+0x54>
  8005fe:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800601:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800608:	e9 5e ff ff ff       	jmp    80056b <vprintfmt+0x54>
  80060d:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800610:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800613:	eb bc                	jmp    8005d1 <vprintfmt+0xba>
  800615:	83 c1 01             	add    $0x1,%ecx
  800618:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80061b:	e9 4b ff ff ff       	jmp    80056b <vprintfmt+0x54>
  800620:	8b 45 14             	mov    0x14(%ebp),%eax
  800623:	8d 50 04             	lea    0x4(%eax),%edx
  800626:	89 55 14             	mov    %edx,0x14(%ebp)
  800629:	83 ec 08             	sub    $0x8,%esp
  80062c:	56                   	push   %esi
  80062d:	ff 30                	push   (%eax)
  80062f:	ff d3                	call   *%ebx
  800631:	83 c4 10             	add    $0x10,%esp
  800634:	e9 a0 01 00 00       	jmp    8007d9 <vprintfmt+0x2c2>
  800639:	8b 45 14             	mov    0x14(%ebp),%eax
  80063c:	8d 50 04             	lea    0x4(%eax),%edx
  80063f:	89 55 14             	mov    %edx,0x14(%ebp)
  800642:	8b 10                	mov    (%eax),%edx
  800644:	89 d0                	mov    %edx,%eax
  800646:	f7 d8                	neg    %eax
  800648:	0f 48 c2             	cmovs  %edx,%eax
  80064b:	83 f8 08             	cmp    $0x8,%eax
  80064e:	7f 20                	jg     800670 <vprintfmt+0x159>
  800650:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  800657:	85 d2                	test   %edx,%edx
  800659:	74 15                	je     800670 <vprintfmt+0x159>
  80065b:	52                   	push   %edx
  80065c:	68 18 0f 80 00       	push   $0x800f18
  800661:	56                   	push   %esi
  800662:	53                   	push   %ebx
  800663:	e8 92 fe ff ff       	call   8004fa <printfmt>
  800668:	83 c4 10             	add    $0x10,%esp
  80066b:	e9 69 01 00 00       	jmp    8007d9 <vprintfmt+0x2c2>
  800670:	50                   	push   %eax
  800671:	68 0f 0f 80 00       	push   $0x800f0f
  800676:	56                   	push   %esi
  800677:	53                   	push   %ebx
  800678:	e8 7d fe ff ff       	call   8004fa <printfmt>
  80067d:	83 c4 10             	add    $0x10,%esp
  800680:	e9 54 01 00 00       	jmp    8007d9 <vprintfmt+0x2c2>
  800685:	8b 45 14             	mov    0x14(%ebp),%eax
  800688:	8d 50 04             	lea    0x4(%eax),%edx
  80068b:	89 55 14             	mov    %edx,0x14(%ebp)
  80068e:	8b 08                	mov    (%eax),%ecx
  800690:	85 c9                	test   %ecx,%ecx
  800692:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  800697:	0f 45 c1             	cmovne %ecx,%eax
  80069a:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80069d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006a1:	7e 06                	jle    8006a9 <vprintfmt+0x192>
  8006a3:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8006a7:	75 0b                	jne    8006b4 <vprintfmt+0x19d>
  8006a9:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  8006ac:	8b 7d d0             	mov    -0x30(%ebp),%edi
  8006af:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006b2:	eb 5c                	jmp    800710 <vprintfmt+0x1f9>
  8006b4:	83 ec 08             	sub    $0x8,%esp
  8006b7:	ff 75 d0             	push   -0x30(%ebp)
  8006ba:	ff 75 cc             	push   -0x34(%ebp)
  8006bd:	e8 20 02 00 00       	call   8008e2 <strnlen>
  8006c2:	89 c2                	mov    %eax,%edx
  8006c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c7:	29 d0                	sub    %edx,%eax
  8006c9:	83 c4 10             	add    $0x10,%esp
  8006cc:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006d3:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006d6:	89 c3                	mov    %eax,%ebx
  8006d8:	eb 0e                	jmp    8006e8 <vprintfmt+0x1d1>
  8006da:	83 ec 08             	sub    $0x8,%esp
  8006dd:	56                   	push   %esi
  8006de:	57                   	push   %edi
  8006df:	ff 55 08             	call   *0x8(%ebp)
  8006e2:	83 eb 01             	sub    $0x1,%ebx
  8006e5:	83 c4 10             	add    $0x10,%esp
  8006e8:	85 db                	test   %ebx,%ebx
  8006ea:	7f ee                	jg     8006da <vprintfmt+0x1c3>
  8006ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ef:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006f2:	85 c0                	test   %eax,%eax
  8006f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006f9:	0f 49 d0             	cmovns %eax,%edx
  8006fc:	29 d0                	sub    %edx,%eax
  8006fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800701:	eb a6                	jmp    8006a9 <vprintfmt+0x192>
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	56                   	push   %esi
  800707:	52                   	push   %edx
  800708:	ff 55 08             	call   *0x8(%ebp)
  80070b:	83 c4 10             	add    $0x10,%esp
  80070e:	89 d9                	mov    %ebx,%ecx
  800710:	8d 59 01             	lea    0x1(%ecx),%ebx
  800713:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800717:	0f be d0             	movsbl %al,%edx
  80071a:	85 d2                	test   %edx,%edx
  80071c:	74 28                	je     800746 <vprintfmt+0x22f>
  80071e:	85 ff                	test   %edi,%edi
  800720:	78 05                	js     800727 <vprintfmt+0x210>
  800722:	83 ef 01             	sub    $0x1,%edi
  800725:	78 2e                	js     800755 <vprintfmt+0x23e>
  800727:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80072b:	74 d6                	je     800703 <vprintfmt+0x1ec>
  80072d:	0f be c0             	movsbl %al,%eax
  800730:	83 e8 20             	sub    $0x20,%eax
  800733:	83 f8 5e             	cmp    $0x5e,%eax
  800736:	76 cb                	jbe    800703 <vprintfmt+0x1ec>
  800738:	83 ec 08             	sub    $0x8,%esp
  80073b:	56                   	push   %esi
  80073c:	6a 3f                	push   $0x3f
  80073e:	ff 55 08             	call   *0x8(%ebp)
  800741:	83 c4 10             	add    $0x10,%esp
  800744:	eb c8                	jmp    80070e <vprintfmt+0x1f7>
  800746:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800749:	8b 7d cc             	mov    -0x34(%ebp),%edi
  80074c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80074f:	01 c7                	add    %eax,%edi
  800751:	29 cf                	sub    %ecx,%edi
  800753:	eb 13                	jmp    800768 <vprintfmt+0x251>
  800755:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800758:	eb ef                	jmp    800749 <vprintfmt+0x232>
  80075a:	83 ec 08             	sub    $0x8,%esp
  80075d:	56                   	push   %esi
  80075e:	6a 20                	push   $0x20
  800760:	ff d3                	call   *%ebx
  800762:	83 ef 01             	sub    $0x1,%edi
  800765:	83 c4 10             	add    $0x10,%esp
  800768:	85 ff                	test   %edi,%edi
  80076a:	7f ee                	jg     80075a <vprintfmt+0x243>
  80076c:	eb 6b                	jmp    8007d9 <vprintfmt+0x2c2>
  80076e:	89 ca                	mov    %ecx,%edx
  800770:	8d 45 14             	lea    0x14(%ebp),%eax
  800773:	e8 39 fd ff ff       	call   8004b1 <getint>
  800778:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80077b:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80077e:	85 d2                	test   %edx,%edx
  800780:	78 0b                	js     80078d <vprintfmt+0x276>
  800782:	89 d1                	mov    %edx,%ecx
  800784:	89 c2                	mov    %eax,%edx
  800786:	bf 0a 00 00 00       	mov    $0xa,%edi
  80078b:	eb 32                	jmp    8007bf <vprintfmt+0x2a8>
  80078d:	83 ec 08             	sub    $0x8,%esp
  800790:	56                   	push   %esi
  800791:	6a 2d                	push   $0x2d
  800793:	ff d3                	call   *%ebx
  800795:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800798:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  80079b:	f7 da                	neg    %edx
  80079d:	83 d1 00             	adc    $0x0,%ecx
  8007a0:	f7 d9                	neg    %ecx
  8007a2:	83 c4 10             	add    $0x10,%esp
  8007a5:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007aa:	eb 13                	jmp    8007bf <vprintfmt+0x2a8>
  8007ac:	89 ca                	mov    %ecx,%edx
  8007ae:	8d 45 14             	lea    0x14(%ebp),%eax
  8007b1:	e8 c7 fc ff ff       	call   80047d <getuint>
  8007b6:	89 d1                	mov    %edx,%ecx
  8007b8:	89 c2                	mov    %eax,%edx
  8007ba:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007bf:	83 ec 0c             	sub    $0xc,%esp
  8007c2:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007c6:	50                   	push   %eax
  8007c7:	ff 75 e0             	push   -0x20(%ebp)
  8007ca:	57                   	push   %edi
  8007cb:	51                   	push   %ecx
  8007cc:	52                   	push   %edx
  8007cd:	89 f2                	mov    %esi,%edx
  8007cf:	89 d8                	mov    %ebx,%eax
  8007d1:	e8 fe fb ff ff       	call   8003d4 <printnum>
  8007d6:	83 c4 20             	add    $0x20,%esp
  8007d9:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007dc:	e9 54 fd ff ff       	jmp    800535 <vprintfmt+0x1e>
  8007e1:	89 ca                	mov    %ecx,%edx
  8007e3:	8d 45 14             	lea    0x14(%ebp),%eax
  8007e6:	e8 92 fc ff ff       	call   80047d <getuint>
  8007eb:	89 d1                	mov    %edx,%ecx
  8007ed:	89 c2                	mov    %eax,%edx
  8007ef:	bf 08 00 00 00       	mov    $0x8,%edi
  8007f4:	eb c9                	jmp    8007bf <vprintfmt+0x2a8>
  8007f6:	83 ec 08             	sub    $0x8,%esp
  8007f9:	56                   	push   %esi
  8007fa:	6a 30                	push   $0x30
  8007fc:	ff d3                	call   *%ebx
  8007fe:	83 c4 08             	add    $0x8,%esp
  800801:	56                   	push   %esi
  800802:	6a 78                	push   $0x78
  800804:	ff d3                	call   *%ebx
  800806:	8b 45 14             	mov    0x14(%ebp),%eax
  800809:	8d 50 04             	lea    0x4(%eax),%edx
  80080c:	89 55 14             	mov    %edx,0x14(%ebp)
  80080f:	8b 10                	mov    (%eax),%edx
  800811:	b9 00 00 00 00       	mov    $0x0,%ecx
  800816:	83 c4 10             	add    $0x10,%esp
  800819:	bf 10 00 00 00       	mov    $0x10,%edi
  80081e:	eb 9f                	jmp    8007bf <vprintfmt+0x2a8>
  800820:	89 ca                	mov    %ecx,%edx
  800822:	8d 45 14             	lea    0x14(%ebp),%eax
  800825:	e8 53 fc ff ff       	call   80047d <getuint>
  80082a:	89 d1                	mov    %edx,%ecx
  80082c:	89 c2                	mov    %eax,%edx
  80082e:	bf 10 00 00 00       	mov    $0x10,%edi
  800833:	eb 8a                	jmp    8007bf <vprintfmt+0x2a8>
  800835:	83 ec 08             	sub    $0x8,%esp
  800838:	56                   	push   %esi
  800839:	6a 25                	push   $0x25
  80083b:	ff d3                	call   *%ebx
  80083d:	83 c4 10             	add    $0x10,%esp
  800840:	eb 97                	jmp    8007d9 <vprintfmt+0x2c2>
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	56                   	push   %esi
  800846:	6a 25                	push   $0x25
  800848:	ff d3                	call   *%ebx
  80084a:	83 c4 10             	add    $0x10,%esp
  80084d:	89 f8                	mov    %edi,%eax
  80084f:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800853:	74 05                	je     80085a <vprintfmt+0x343>
  800855:	83 e8 01             	sub    $0x1,%eax
  800858:	eb f5                	jmp    80084f <vprintfmt+0x338>
  80085a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80085d:	e9 77 ff ff ff       	jmp    8007d9 <vprintfmt+0x2c2>

00800862 <vsnprintf>:
  800862:	55                   	push   %ebp
  800863:	89 e5                	mov    %esp,%ebp
  800865:	83 ec 18             	sub    $0x18,%esp
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80086e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800871:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800875:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800878:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80087f:	85 c0                	test   %eax,%eax
  800881:	74 26                	je     8008a9 <vsnprintf+0x47>
  800883:	85 d2                	test   %edx,%edx
  800885:	7e 22                	jle    8008a9 <vsnprintf+0x47>
  800887:	ff 75 14             	push   0x14(%ebp)
  80088a:	ff 75 10             	push   0x10(%ebp)
  80088d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800890:	50                   	push   %eax
  800891:	68 dd 04 80 00       	push   $0x8004dd
  800896:	e8 7c fc ff ff       	call   800517 <vprintfmt>
  80089b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80089e:	c6 00 00             	movb   $0x0,(%eax)
  8008a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008a4:	83 c4 10             	add    $0x10,%esp
  8008a7:	c9                   	leave
  8008a8:	c3                   	ret
  8008a9:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  8008ae:	eb f7                	jmp    8008a7 <vsnprintf+0x45>

008008b0 <snprintf>:
  8008b0:	55                   	push   %ebp
  8008b1:	89 e5                	mov    %esp,%ebp
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	8d 45 14             	lea    0x14(%ebp),%eax
  8008b9:	50                   	push   %eax
  8008ba:	ff 75 10             	push   0x10(%ebp)
  8008bd:	ff 75 0c             	push   0xc(%ebp)
  8008c0:	ff 75 08             	push   0x8(%ebp)
  8008c3:	e8 9a ff ff ff       	call   800862 <vsnprintf>
  8008c8:	c9                   	leave
  8008c9:	c3                   	ret

008008ca <strlen>:
  8008ca:	55                   	push   %ebp
  8008cb:	89 e5                	mov    %esp,%ebp
  8008cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8008d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8008d5:	eb 03                	jmp    8008da <strlen+0x10>
  8008d7:	83 c0 01             	add    $0x1,%eax
  8008da:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008de:	75 f7                	jne    8008d7 <strlen+0xd>
  8008e0:	5d                   	pop    %ebp
  8008e1:	c3                   	ret

008008e2 <strnlen>:
  8008e2:	55                   	push   %ebp
  8008e3:	89 e5                	mov    %esp,%ebp
  8008e5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8008f0:	eb 03                	jmp    8008f5 <strnlen+0x13>
  8008f2:	83 c0 01             	add    $0x1,%eax
  8008f5:	39 d0                	cmp    %edx,%eax
  8008f7:	74 08                	je     800901 <strnlen+0x1f>
  8008f9:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008fd:	75 f3                	jne    8008f2 <strnlen+0x10>
  8008ff:	89 c2                	mov    %eax,%edx
  800901:	89 d0                	mov    %edx,%eax
  800903:	5d                   	pop    %ebp
  800904:	c3                   	ret

00800905 <strcpy>:
  800905:	55                   	push   %ebp
  800906:	89 e5                	mov    %esp,%ebp
  800908:	53                   	push   %ebx
  800909:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80090c:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80090f:	b8 00 00 00 00       	mov    $0x0,%eax
  800914:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800918:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  80091b:	83 c0 01             	add    $0x1,%eax
  80091e:	84 d2                	test   %dl,%dl
  800920:	75 f2                	jne    800914 <strcpy+0xf>
  800922:	89 c8                	mov    %ecx,%eax
  800924:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800927:	c9                   	leave
  800928:	c3                   	ret

00800929 <strcat>:
  800929:	55                   	push   %ebp
  80092a:	89 e5                	mov    %esp,%ebp
  80092c:	53                   	push   %ebx
  80092d:	83 ec 10             	sub    $0x10,%esp
  800930:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800933:	53                   	push   %ebx
  800934:	e8 91 ff ff ff       	call   8008ca <strlen>
  800939:	83 c4 08             	add    $0x8,%esp
  80093c:	ff 75 0c             	push   0xc(%ebp)
  80093f:	01 d8                	add    %ebx,%eax
  800941:	50                   	push   %eax
  800942:	e8 be ff ff ff       	call   800905 <strcpy>
  800947:	89 d8                	mov    %ebx,%eax
  800949:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80094c:	c9                   	leave
  80094d:	c3                   	ret

0080094e <strncpy>:
  80094e:	55                   	push   %ebp
  80094f:	89 e5                	mov    %esp,%ebp
  800951:	56                   	push   %esi
  800952:	53                   	push   %ebx
  800953:	8b 75 08             	mov    0x8(%ebp),%esi
  800956:	8b 55 0c             	mov    0xc(%ebp),%edx
  800959:	89 f3                	mov    %esi,%ebx
  80095b:	03 5d 10             	add    0x10(%ebp),%ebx
  80095e:	89 f0                	mov    %esi,%eax
  800960:	eb 0f                	jmp    800971 <strncpy+0x23>
  800962:	83 c0 01             	add    $0x1,%eax
  800965:	0f b6 0a             	movzbl (%edx),%ecx
  800968:	88 48 ff             	mov    %cl,-0x1(%eax)
  80096b:	80 f9 01             	cmp    $0x1,%cl
  80096e:	83 da ff             	sbb    $0xffffffff,%edx
  800971:	39 d8                	cmp    %ebx,%eax
  800973:	75 ed                	jne    800962 <strncpy+0x14>
  800975:	89 f0                	mov    %esi,%eax
  800977:	5b                   	pop    %ebx
  800978:	5e                   	pop    %esi
  800979:	5d                   	pop    %ebp
  80097a:	c3                   	ret

0080097b <strlcpy>:
  80097b:	55                   	push   %ebp
  80097c:	89 e5                	mov    %esp,%ebp
  80097e:	56                   	push   %esi
  80097f:	53                   	push   %ebx
  800980:	8b 75 08             	mov    0x8(%ebp),%esi
  800983:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800986:	8b 55 10             	mov    0x10(%ebp),%edx
  800989:	89 f0                	mov    %esi,%eax
  80098b:	85 d2                	test   %edx,%edx
  80098d:	74 21                	je     8009b0 <strlcpy+0x35>
  80098f:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800993:	89 f2                	mov    %esi,%edx
  800995:	eb 09                	jmp    8009a0 <strlcpy+0x25>
  800997:	83 c1 01             	add    $0x1,%ecx
  80099a:	83 c2 01             	add    $0x1,%edx
  80099d:	88 5a ff             	mov    %bl,-0x1(%edx)
  8009a0:	39 c2                	cmp    %eax,%edx
  8009a2:	74 09                	je     8009ad <strlcpy+0x32>
  8009a4:	0f b6 19             	movzbl (%ecx),%ebx
  8009a7:	84 db                	test   %bl,%bl
  8009a9:	75 ec                	jne    800997 <strlcpy+0x1c>
  8009ab:	89 d0                	mov    %edx,%eax
  8009ad:	c6 00 00             	movb   $0x0,(%eax)
  8009b0:	29 f0                	sub    %esi,%eax
  8009b2:	5b                   	pop    %ebx
  8009b3:	5e                   	pop    %esi
  8009b4:	5d                   	pop    %ebp
  8009b5:	c3                   	ret

008009b6 <strcmp>:
  8009b6:	55                   	push   %ebp
  8009b7:	89 e5                	mov    %esp,%ebp
  8009b9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009bf:	eb 06                	jmp    8009c7 <strcmp+0x11>
  8009c1:	83 c1 01             	add    $0x1,%ecx
  8009c4:	83 c2 01             	add    $0x1,%edx
  8009c7:	0f b6 01             	movzbl (%ecx),%eax
  8009ca:	84 c0                	test   %al,%al
  8009cc:	74 04                	je     8009d2 <strcmp+0x1c>
  8009ce:	3a 02                	cmp    (%edx),%al
  8009d0:	74 ef                	je     8009c1 <strcmp+0xb>
  8009d2:	0f b6 c0             	movzbl %al,%eax
  8009d5:	0f b6 12             	movzbl (%edx),%edx
  8009d8:	29 d0                	sub    %edx,%eax
  8009da:	5d                   	pop    %ebp
  8009db:	c3                   	ret

008009dc <strncmp>:
  8009dc:	55                   	push   %ebp
  8009dd:	89 e5                	mov    %esp,%ebp
  8009df:	53                   	push   %ebx
  8009e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009e6:	8b 55 10             	mov    0x10(%ebp),%edx
  8009e9:	eb 09                	jmp    8009f4 <strncmp+0x18>
  8009eb:	83 ea 01             	sub    $0x1,%edx
  8009ee:	83 c0 01             	add    $0x1,%eax
  8009f1:	83 c1 01             	add    $0x1,%ecx
  8009f4:	85 d2                	test   %edx,%edx
  8009f6:	74 18                	je     800a10 <strncmp+0x34>
  8009f8:	0f b6 18             	movzbl (%eax),%ebx
  8009fb:	84 db                	test   %bl,%bl
  8009fd:	74 04                	je     800a03 <strncmp+0x27>
  8009ff:	3a 19                	cmp    (%ecx),%bl
  800a01:	74 e8                	je     8009eb <strncmp+0xf>
  800a03:	0f b6 00             	movzbl (%eax),%eax
  800a06:	0f b6 11             	movzbl (%ecx),%edx
  800a09:	29 d0                	sub    %edx,%eax
  800a0b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a0e:	c9                   	leave
  800a0f:	c3                   	ret
  800a10:	b8 00 00 00 00       	mov    $0x0,%eax
  800a15:	eb f4                	jmp    800a0b <strncmp+0x2f>

00800a17 <strchr>:
  800a17:	55                   	push   %ebp
  800a18:	89 e5                	mov    %esp,%ebp
  800a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1d:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a21:	eb 03                	jmp    800a26 <strchr+0xf>
  800a23:	83 c0 01             	add    $0x1,%eax
  800a26:	0f b6 10             	movzbl (%eax),%edx
  800a29:	84 d2                	test   %dl,%dl
  800a2b:	74 06                	je     800a33 <strchr+0x1c>
  800a2d:	38 ca                	cmp    %cl,%dl
  800a2f:	75 f2                	jne    800a23 <strchr+0xc>
  800a31:	eb 05                	jmp    800a38 <strchr+0x21>
  800a33:	b8 00 00 00 00       	mov    $0x0,%eax
  800a38:	5d                   	pop    %ebp
  800a39:	c3                   	ret

00800a3a <strfind>:
  800a3a:	55                   	push   %ebp
  800a3b:	89 e5                	mov    %esp,%ebp
  800a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a40:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a44:	0f b6 10             	movzbl (%eax),%edx
  800a47:	38 ca                	cmp    %cl,%dl
  800a49:	74 09                	je     800a54 <strfind+0x1a>
  800a4b:	84 d2                	test   %dl,%dl
  800a4d:	74 05                	je     800a54 <strfind+0x1a>
  800a4f:	83 c0 01             	add    $0x1,%eax
  800a52:	eb f0                	jmp    800a44 <strfind+0xa>
  800a54:	5d                   	pop    %ebp
  800a55:	c3                   	ret

00800a56 <memset>:
  800a56:	55                   	push   %ebp
  800a57:	89 e5                	mov    %esp,%ebp
  800a59:	57                   	push   %edi
  800a5a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a60:	85 c9                	test   %ecx,%ecx
  800a62:	74 24                	je     800a88 <memset+0x32>
  800a64:	89 d0                	mov    %edx,%eax
  800a66:	09 c8                	or     %ecx,%eax
  800a68:	a8 03                	test   $0x3,%al
  800a6a:	75 14                	jne    800a80 <memset+0x2a>
  800a6c:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a70:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a76:	c1 e9 02             	shr    $0x2,%ecx
  800a79:	89 d7                	mov    %edx,%edi
  800a7b:	fc                   	cld
  800a7c:	f3 ab                	rep stos %eax,%es:(%edi)
  800a7e:	eb 08                	jmp    800a88 <memset+0x32>
  800a80:	89 d7                	mov    %edx,%edi
  800a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a85:	fc                   	cld
  800a86:	f3 aa                	rep stos %al,%es:(%edi)
  800a88:	89 d0                	mov    %edx,%eax
  800a8a:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a8d:	c9                   	leave
  800a8e:	c3                   	ret

00800a8f <memmove>:
  800a8f:	55                   	push   %ebp
  800a90:	89 e5                	mov    %esp,%ebp
  800a92:	57                   	push   %edi
  800a93:	56                   	push   %esi
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a9a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a9d:	39 c6                	cmp    %eax,%esi
  800a9f:	73 32                	jae    800ad3 <memmove+0x44>
  800aa1:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800aa4:	39 d0                	cmp    %edx,%eax
  800aa6:	73 2b                	jae    800ad3 <memmove+0x44>
  800aa8:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800aab:	89 fe                	mov    %edi,%esi
  800aad:	09 ce                	or     %ecx,%esi
  800aaf:	09 d6                	or     %edx,%esi
  800ab1:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800ab7:	75 0e                	jne    800ac7 <memmove+0x38>
  800ab9:	83 ef 04             	sub    $0x4,%edi
  800abc:	8d 72 fc             	lea    -0x4(%edx),%esi
  800abf:	c1 e9 02             	shr    $0x2,%ecx
  800ac2:	fd                   	std
  800ac3:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ac5:	eb 09                	jmp    800ad0 <memmove+0x41>
  800ac7:	83 ef 01             	sub    $0x1,%edi
  800aca:	8d 72 ff             	lea    -0x1(%edx),%esi
  800acd:	fd                   	std
  800ace:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ad0:	fc                   	cld
  800ad1:	eb 1a                	jmp    800aed <memmove+0x5e>
  800ad3:	89 c2                	mov    %eax,%edx
  800ad5:	09 ca                	or     %ecx,%edx
  800ad7:	09 f2                	or     %esi,%edx
  800ad9:	f6 c2 03             	test   $0x3,%dl
  800adc:	75 0a                	jne    800ae8 <memmove+0x59>
  800ade:	c1 e9 02             	shr    $0x2,%ecx
  800ae1:	89 c7                	mov    %eax,%edi
  800ae3:	fc                   	cld
  800ae4:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ae6:	eb 05                	jmp    800aed <memmove+0x5e>
  800ae8:	89 c7                	mov    %eax,%edi
  800aea:	fc                   	cld
  800aeb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aed:	5e                   	pop    %esi
  800aee:	5f                   	pop    %edi
  800aef:	5d                   	pop    %ebp
  800af0:	c3                   	ret

00800af1 <memcpy>:
  800af1:	55                   	push   %ebp
  800af2:	89 e5                	mov    %esp,%ebp
  800af4:	83 ec 0c             	sub    $0xc,%esp
  800af7:	ff 75 10             	push   0x10(%ebp)
  800afa:	ff 75 0c             	push   0xc(%ebp)
  800afd:	ff 75 08             	push   0x8(%ebp)
  800b00:	e8 8a ff ff ff       	call   800a8f <memmove>
  800b05:	c9                   	leave
  800b06:	c3                   	ret

00800b07 <memcmp>:
  800b07:	55                   	push   %ebp
  800b08:	89 e5                	mov    %esp,%ebp
  800b0a:	56                   	push   %esi
  800b0b:	53                   	push   %ebx
  800b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b12:	89 c6                	mov    %eax,%esi
  800b14:	03 75 10             	add    0x10(%ebp),%esi
  800b17:	eb 06                	jmp    800b1f <memcmp+0x18>
  800b19:	83 c0 01             	add    $0x1,%eax
  800b1c:	83 c2 01             	add    $0x1,%edx
  800b1f:	39 f0                	cmp    %esi,%eax
  800b21:	74 14                	je     800b37 <memcmp+0x30>
  800b23:	0f b6 08             	movzbl (%eax),%ecx
  800b26:	0f b6 1a             	movzbl (%edx),%ebx
  800b29:	38 d9                	cmp    %bl,%cl
  800b2b:	74 ec                	je     800b19 <memcmp+0x12>
  800b2d:	0f b6 c1             	movzbl %cl,%eax
  800b30:	0f b6 db             	movzbl %bl,%ebx
  800b33:	29 d8                	sub    %ebx,%eax
  800b35:	eb 05                	jmp    800b3c <memcmp+0x35>
  800b37:	b8 00 00 00 00       	mov    $0x0,%eax
  800b3c:	5b                   	pop    %ebx
  800b3d:	5e                   	pop    %esi
  800b3e:	5d                   	pop    %ebp
  800b3f:	c3                   	ret

00800b40 <memfind>:
  800b40:	55                   	push   %ebp
  800b41:	89 e5                	mov    %esp,%ebp
  800b43:	8b 45 08             	mov    0x8(%ebp),%eax
  800b46:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b49:	89 c2                	mov    %eax,%edx
  800b4b:	03 55 10             	add    0x10(%ebp),%edx
  800b4e:	eb 03                	jmp    800b53 <memfind+0x13>
  800b50:	83 c0 01             	add    $0x1,%eax
  800b53:	39 d0                	cmp    %edx,%eax
  800b55:	73 04                	jae    800b5b <memfind+0x1b>
  800b57:	38 08                	cmp    %cl,(%eax)
  800b59:	75 f5                	jne    800b50 <memfind+0x10>
  800b5b:	5d                   	pop    %ebp
  800b5c:	c3                   	ret

00800b5d <strtol>:
  800b5d:	55                   	push   %ebp
  800b5e:	89 e5                	mov    %esp,%ebp
  800b60:	57                   	push   %edi
  800b61:	56                   	push   %esi
  800b62:	53                   	push   %ebx
  800b63:	8b 55 08             	mov    0x8(%ebp),%edx
  800b66:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b69:	eb 03                	jmp    800b6e <strtol+0x11>
  800b6b:	83 c2 01             	add    $0x1,%edx
  800b6e:	0f b6 02             	movzbl (%edx),%eax
  800b71:	3c 20                	cmp    $0x20,%al
  800b73:	74 f6                	je     800b6b <strtol+0xe>
  800b75:	3c 09                	cmp    $0x9,%al
  800b77:	74 f2                	je     800b6b <strtol+0xe>
  800b79:	3c 2b                	cmp    $0x2b,%al
  800b7b:	74 2a                	je     800ba7 <strtol+0x4a>
  800b7d:	bf 00 00 00 00       	mov    $0x0,%edi
  800b82:	3c 2d                	cmp    $0x2d,%al
  800b84:	74 2b                	je     800bb1 <strtol+0x54>
  800b86:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b8c:	75 0f                	jne    800b9d <strtol+0x40>
  800b8e:	80 3a 30             	cmpb   $0x30,(%edx)
  800b91:	74 28                	je     800bbb <strtol+0x5e>
  800b93:	85 db                	test   %ebx,%ebx
  800b95:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b9a:	0f 44 d8             	cmove  %eax,%ebx
  800b9d:	b9 00 00 00 00       	mov    $0x0,%ecx
  800ba2:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800ba5:	eb 46                	jmp    800bed <strtol+0x90>
  800ba7:	83 c2 01             	add    $0x1,%edx
  800baa:	bf 00 00 00 00       	mov    $0x0,%edi
  800baf:	eb d5                	jmp    800b86 <strtol+0x29>
  800bb1:	83 c2 01             	add    $0x1,%edx
  800bb4:	bf 01 00 00 00       	mov    $0x1,%edi
  800bb9:	eb cb                	jmp    800b86 <strtol+0x29>
  800bbb:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bbf:	74 0e                	je     800bcf <strtol+0x72>
  800bc1:	85 db                	test   %ebx,%ebx
  800bc3:	75 d8                	jne    800b9d <strtol+0x40>
  800bc5:	83 c2 01             	add    $0x1,%edx
  800bc8:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bcd:	eb ce                	jmp    800b9d <strtol+0x40>
  800bcf:	83 c2 02             	add    $0x2,%edx
  800bd2:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bd7:	eb c4                	jmp    800b9d <strtol+0x40>
  800bd9:	0f be c0             	movsbl %al,%eax
  800bdc:	83 e8 30             	sub    $0x30,%eax
  800bdf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800be2:	7d 3a                	jge    800c1e <strtol+0xc1>
  800be4:	83 c2 01             	add    $0x1,%edx
  800be7:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800beb:	01 c1                	add    %eax,%ecx
  800bed:	0f b6 02             	movzbl (%edx),%eax
  800bf0:	8d 70 d0             	lea    -0x30(%eax),%esi
  800bf3:	89 f3                	mov    %esi,%ebx
  800bf5:	80 fb 09             	cmp    $0x9,%bl
  800bf8:	76 df                	jbe    800bd9 <strtol+0x7c>
  800bfa:	8d 70 9f             	lea    -0x61(%eax),%esi
  800bfd:	89 f3                	mov    %esi,%ebx
  800bff:	80 fb 19             	cmp    $0x19,%bl
  800c02:	77 08                	ja     800c0c <strtol+0xaf>
  800c04:	0f be c0             	movsbl %al,%eax
  800c07:	83 e8 57             	sub    $0x57,%eax
  800c0a:	eb d3                	jmp    800bdf <strtol+0x82>
  800c0c:	8d 70 bf             	lea    -0x41(%eax),%esi
  800c0f:	89 f3                	mov    %esi,%ebx
  800c11:	80 fb 19             	cmp    $0x19,%bl
  800c14:	77 08                	ja     800c1e <strtol+0xc1>
  800c16:	0f be c0             	movsbl %al,%eax
  800c19:	83 e8 37             	sub    $0x37,%eax
  800c1c:	eb c1                	jmp    800bdf <strtol+0x82>
  800c1e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c22:	74 05                	je     800c29 <strtol+0xcc>
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	89 10                	mov    %edx,(%eax)
  800c29:	89 c8                	mov    %ecx,%eax
  800c2b:	f7 d8                	neg    %eax
  800c2d:	85 ff                	test   %edi,%edi
  800c2f:	0f 45 c8             	cmovne %eax,%ecx
  800c32:	89 c8                	mov    %ecx,%eax
  800c34:	5b                   	pop    %ebx
  800c35:	5e                   	pop    %esi
  800c36:	5f                   	pop    %edi
  800c37:	5d                   	pop    %ebp
  800c38:	c3                   	ret
  800c39:	66 90                	xchg   %ax,%ax
  800c3b:	66 90                	xchg   %ax,%ax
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
