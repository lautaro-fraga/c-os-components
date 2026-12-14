
obj/user/softint:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 05 00 00 00       	call   800036 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <umain>:
  800033:	cd 0e                	int    $0xe
  800035:	c3                   	ret

00800036 <libmain>:
  800036:	55                   	push   %ebp
  800037:	89 e5                	mov    %esp,%ebp
  800039:	56                   	push   %esi
  80003a:	53                   	push   %ebx
  80003b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80003e:	8b 75 0c             	mov    0xc(%ebp),%esi
  800041:	e8 01 01 00 00       	call   800147 <sys_getenvid>
  800046:	85 c0                	test   %eax,%eax
  800048:	78 12                	js     80005c <libmain+0x26>
  80004a:	25 ff 03 00 00       	and    $0x3ff,%eax
  80004f:	c1 e0 07             	shl    $0x7,%eax
  800052:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800057:	a3 04 20 80 00       	mov    %eax,0x802004
  80005c:	85 db                	test   %ebx,%ebx
  80005e:	7e 07                	jle    800067 <libmain+0x31>
  800060:	8b 06                	mov    (%esi),%eax
  800062:	a3 00 20 80 00       	mov    %eax,0x802000
  800067:	83 ec 08             	sub    $0x8,%esp
  80006a:	56                   	push   %esi
  80006b:	53                   	push   %ebx
  80006c:	e8 c2 ff ff ff       	call   800033 <umain>
  800071:	e8 0a 00 00 00       	call   800080 <exit>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80007c:	5b                   	pop    %ebx
  80007d:	5e                   	pop    %esi
  80007e:	5d                   	pop    %ebp
  80007f:	c3                   	ret

00800080 <exit>:
  800080:	55                   	push   %ebp
  800081:	89 e5                	mov    %esp,%ebp
  800083:	83 ec 14             	sub    $0x14,%esp
  800086:	6a 00                	push   $0x0
  800088:	e8 98 00 00 00       	call   800125 <sys_env_destroy>
  80008d:	83 c4 10             	add    $0x10,%esp
  800090:	c9                   	leave
  800091:	c3                   	ret

00800092 <syscall>:
  800092:	55                   	push   %ebp
  800093:	89 e5                	mov    %esp,%ebp
  800095:	57                   	push   %edi
  800096:	56                   	push   %esi
  800097:	53                   	push   %ebx
  800098:	83 ec 1c             	sub    $0x1c,%esp
  80009b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80009e:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  8000a1:	89 ca                	mov    %ecx,%edx
  8000a3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000a6:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8000a9:	8b 7d 10             	mov    0x10(%ebp),%edi
  8000ac:	8b 75 14             	mov    0x14(%ebp),%esi
  8000af:	cd 30                	int    $0x30
  8000b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8000b5:	74 04                	je     8000bb <syscall+0x29>
  8000b7:	85 c0                	test   %eax,%eax
  8000b9:	7f 08                	jg     8000c3 <syscall+0x31>
  8000bb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000be:	5b                   	pop    %ebx
  8000bf:	5e                   	pop    %esi
  8000c0:	5f                   	pop    %edi
  8000c1:	5d                   	pop    %ebp
  8000c2:	c3                   	ret
  8000c3:	83 ec 0c             	sub    $0xc,%esp
  8000c6:	50                   	push   %eax
  8000c7:	ff 75 e0             	push   -0x20(%ebp)
  8000ca:	68 ca 0e 80 00       	push   $0x800eca
  8000cf:	6a 1e                	push   $0x1e
  8000d1:	68 e7 0e 80 00       	push   $0x800ee7
  8000d6:	e8 f6 01 00 00       	call   8002d1 <_panic>

008000db <sys_cputs>:
  8000db:	55                   	push   %ebp
  8000dc:	89 e5                	mov    %esp,%ebp
  8000de:	83 ec 08             	sub    $0x8,%esp
  8000e1:	6a 00                	push   $0x0
  8000e3:	6a 00                	push   $0x0
  8000e5:	6a 00                	push   $0x0
  8000e7:	ff 75 0c             	push   0xc(%ebp)
  8000ea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8000ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8000f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8000f7:	e8 96 ff ff ff       	call   800092 <syscall>
  8000fc:	83 c4 10             	add    $0x10,%esp
  8000ff:	c9                   	leave
  800100:	c3                   	ret

00800101 <sys_cgetc>:
  800101:	55                   	push   %ebp
  800102:	89 e5                	mov    %esp,%ebp
  800104:	83 ec 08             	sub    $0x8,%esp
  800107:	6a 00                	push   $0x0
  800109:	6a 00                	push   $0x0
  80010b:	6a 00                	push   $0x0
  80010d:	6a 00                	push   $0x0
  80010f:	b9 00 00 00 00       	mov    $0x0,%ecx
  800114:	ba 00 00 00 00       	mov    $0x0,%edx
  800119:	b8 01 00 00 00       	mov    $0x1,%eax
  80011e:	e8 6f ff ff ff       	call   800092 <syscall>
  800123:	c9                   	leave
  800124:	c3                   	ret

00800125 <sys_env_destroy>:
  800125:	55                   	push   %ebp
  800126:	89 e5                	mov    %esp,%ebp
  800128:	83 ec 08             	sub    $0x8,%esp
  80012b:	6a 00                	push   $0x0
  80012d:	6a 00                	push   $0x0
  80012f:	6a 00                	push   $0x0
  800131:	6a 00                	push   $0x0
  800133:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800136:	ba 01 00 00 00       	mov    $0x1,%edx
  80013b:	b8 03 00 00 00       	mov    $0x3,%eax
  800140:	e8 4d ff ff ff       	call   800092 <syscall>
  800145:	c9                   	leave
  800146:	c3                   	ret

00800147 <sys_getenvid>:
  800147:	55                   	push   %ebp
  800148:	89 e5                	mov    %esp,%ebp
  80014a:	83 ec 08             	sub    $0x8,%esp
  80014d:	6a 00                	push   $0x0
  80014f:	6a 00                	push   $0x0
  800151:	6a 00                	push   $0x0
  800153:	6a 00                	push   $0x0
  800155:	b9 00 00 00 00       	mov    $0x0,%ecx
  80015a:	ba 00 00 00 00       	mov    $0x0,%edx
  80015f:	b8 02 00 00 00       	mov    $0x2,%eax
  800164:	e8 29 ff ff ff       	call   800092 <syscall>
  800169:	c9                   	leave
  80016a:	c3                   	ret

0080016b <sys_yield>:
  80016b:	55                   	push   %ebp
  80016c:	89 e5                	mov    %esp,%ebp
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	6a 00                	push   $0x0
  800173:	6a 00                	push   $0x0
  800175:	6a 00                	push   $0x0
  800177:	6a 00                	push   $0x0
  800179:	b9 00 00 00 00       	mov    $0x0,%ecx
  80017e:	ba 00 00 00 00       	mov    $0x0,%edx
  800183:	b8 0a 00 00 00       	mov    $0xa,%eax
  800188:	e8 05 ff ff ff       	call   800092 <syscall>
  80018d:	83 c4 10             	add    $0x10,%esp
  800190:	c9                   	leave
  800191:	c3                   	ret

00800192 <sys_page_alloc>:
  800192:	55                   	push   %ebp
  800193:	89 e5                	mov    %esp,%ebp
  800195:	83 ec 08             	sub    $0x8,%esp
  800198:	6a 00                	push   $0x0
  80019a:	6a 00                	push   $0x0
  80019c:	ff 75 10             	push   0x10(%ebp)
  80019f:	ff 75 0c             	push   0xc(%ebp)
  8001a2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8001aa:	b8 04 00 00 00       	mov    $0x4,%eax
  8001af:	e8 de fe ff ff       	call   800092 <syscall>
  8001b4:	c9                   	leave
  8001b5:	c3                   	ret

008001b6 <sys_page_map>:
  8001b6:	55                   	push   %ebp
  8001b7:	89 e5                	mov    %esp,%ebp
  8001b9:	83 ec 08             	sub    $0x8,%esp
  8001bc:	ff 75 18             	push   0x18(%ebp)
  8001bf:	ff 75 14             	push   0x14(%ebp)
  8001c2:	ff 75 10             	push   0x10(%ebp)
  8001c5:	ff 75 0c             	push   0xc(%ebp)
  8001c8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001cb:	ba 01 00 00 00       	mov    $0x1,%edx
  8001d0:	b8 05 00 00 00       	mov    $0x5,%eax
  8001d5:	e8 b8 fe ff ff       	call   800092 <syscall>
  8001da:	c9                   	leave
  8001db:	c3                   	ret

008001dc <sys_page_unmap>:
  8001dc:	55                   	push   %ebp
  8001dd:	89 e5                	mov    %esp,%ebp
  8001df:	83 ec 08             	sub    $0x8,%esp
  8001e2:	6a 00                	push   $0x0
  8001e4:	6a 00                	push   $0x0
  8001e6:	6a 00                	push   $0x0
  8001e8:	ff 75 0c             	push   0xc(%ebp)
  8001eb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8001ee:	ba 01 00 00 00       	mov    $0x1,%edx
  8001f3:	b8 06 00 00 00       	mov    $0x6,%eax
  8001f8:	e8 95 fe ff ff       	call   800092 <syscall>
  8001fd:	c9                   	leave
  8001fe:	c3                   	ret

008001ff <sys_env_set_status>:
  8001ff:	55                   	push   %ebp
  800200:	89 e5                	mov    %esp,%ebp
  800202:	83 ec 08             	sub    $0x8,%esp
  800205:	6a 00                	push   $0x0
  800207:	6a 00                	push   $0x0
  800209:	6a 00                	push   $0x0
  80020b:	ff 75 0c             	push   0xc(%ebp)
  80020e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800211:	ba 01 00 00 00       	mov    $0x1,%edx
  800216:	b8 08 00 00 00       	mov    $0x8,%eax
  80021b:	e8 72 fe ff ff       	call   800092 <syscall>
  800220:	c9                   	leave
  800221:	c3                   	ret

00800222 <sys_env_set_pgfault_upcall>:
  800222:	55                   	push   %ebp
  800223:	89 e5                	mov    %esp,%ebp
  800225:	83 ec 08             	sub    $0x8,%esp
  800228:	6a 00                	push   $0x0
  80022a:	6a 00                	push   $0x0
  80022c:	6a 00                	push   $0x0
  80022e:	ff 75 0c             	push   0xc(%ebp)
  800231:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800234:	ba 01 00 00 00       	mov    $0x1,%edx
  800239:	b8 09 00 00 00       	mov    $0x9,%eax
  80023e:	e8 4f fe ff ff       	call   800092 <syscall>
  800243:	c9                   	leave
  800244:	c3                   	ret

00800245 <sys_ipc_try_send>:
  800245:	55                   	push   %ebp
  800246:	89 e5                	mov    %esp,%ebp
  800248:	83 ec 08             	sub    $0x8,%esp
  80024b:	6a 00                	push   $0x0
  80024d:	ff 75 14             	push   0x14(%ebp)
  800250:	ff 75 10             	push   0x10(%ebp)
  800253:	ff 75 0c             	push   0xc(%ebp)
  800256:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800259:	ba 00 00 00 00       	mov    $0x0,%edx
  80025e:	b8 0b 00 00 00       	mov    $0xb,%eax
  800263:	e8 2a fe ff ff       	call   800092 <syscall>
  800268:	c9                   	leave
  800269:	c3                   	ret

0080026a <sys_ipc_recv>:
  80026a:	55                   	push   %ebp
  80026b:	89 e5                	mov    %esp,%ebp
  80026d:	83 ec 08             	sub    $0x8,%esp
  800270:	6a 00                	push   $0x0
  800272:	6a 00                	push   $0x0
  800274:	6a 00                	push   $0x0
  800276:	6a 00                	push   $0x0
  800278:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80027b:	ba 01 00 00 00       	mov    $0x1,%edx
  800280:	b8 0c 00 00 00       	mov    $0xc,%eax
  800285:	e8 08 fe ff ff       	call   800092 <syscall>
  80028a:	c9                   	leave
  80028b:	c3                   	ret

0080028c <sys_env_get_priority>:
  80028c:	55                   	push   %ebp
  80028d:	89 e5                	mov    %esp,%ebp
  80028f:	83 ec 08             	sub    $0x8,%esp
  800292:	6a 00                	push   $0x0
  800294:	6a 00                	push   $0x0
  800296:	6a 00                	push   $0x0
  800298:	6a 00                	push   $0x0
  80029a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80029d:	ba 00 00 00 00       	mov    $0x0,%edx
  8002a2:	b8 0d 00 00 00       	mov    $0xd,%eax
  8002a7:	e8 e6 fd ff ff       	call   800092 <syscall>
  8002ac:	c9                   	leave
  8002ad:	c3                   	ret

008002ae <sys_env_set_priority>:
  8002ae:	55                   	push   %ebp
  8002af:	89 e5                	mov    %esp,%ebp
  8002b1:	83 ec 08             	sub    $0x8,%esp
  8002b4:	6a 00                	push   $0x0
  8002b6:	6a 00                	push   $0x0
  8002b8:	6a 00                	push   $0x0
  8002ba:	ff 75 0c             	push   0xc(%ebp)
  8002bd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8002c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8002c5:	b8 0e 00 00 00       	mov    $0xe,%eax
  8002ca:	e8 c3 fd ff ff       	call   800092 <syscall>
  8002cf:	c9                   	leave
  8002d0:	c3                   	ret

008002d1 <_panic>:
  8002d1:	55                   	push   %ebp
  8002d2:	89 e5                	mov    %esp,%ebp
  8002d4:	56                   	push   %esi
  8002d5:	53                   	push   %ebx
  8002d6:	8d 5d 14             	lea    0x14(%ebp),%ebx
  8002d9:	8b 35 00 20 80 00    	mov    0x802000,%esi
  8002df:	e8 63 fe ff ff       	call   800147 <sys_getenvid>
  8002e4:	83 ec 0c             	sub    $0xc,%esp
  8002e7:	ff 75 0c             	push   0xc(%ebp)
  8002ea:	ff 75 08             	push   0x8(%ebp)
  8002ed:	56                   	push   %esi
  8002ee:	50                   	push   %eax
  8002ef:	68 b0 0f 80 00       	push   $0x800fb0
  8002f4:	e8 b3 00 00 00       	call   8003ac <cprintf>
  8002f9:	83 c4 18             	add    $0x18,%esp
  8002fc:	53                   	push   %ebx
  8002fd:	ff 75 10             	push   0x10(%ebp)
  800300:	e8 56 00 00 00       	call   80035b <vcprintf>
  800305:	c7 04 24 f5 0e 80 00 	movl   $0x800ef5,(%esp)
  80030c:	e8 9b 00 00 00       	call   8003ac <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
  800314:	cc                   	int3
  800315:	eb fd                	jmp    800314 <_panic+0x43>

00800317 <putch>:
  800317:	55                   	push   %ebp
  800318:	89 e5                	mov    %esp,%ebp
  80031a:	53                   	push   %ebx
  80031b:	83 ec 04             	sub    $0x4,%esp
  80031e:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800321:	8b 13                	mov    (%ebx),%edx
  800323:	8d 42 01             	lea    0x1(%edx),%eax
  800326:	89 03                	mov    %eax,(%ebx)
  800328:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80032b:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80032f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800334:	74 09                	je     80033f <putch+0x28>
  800336:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  80033a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80033d:	c9                   	leave
  80033e:	c3                   	ret
  80033f:	83 ec 08             	sub    $0x8,%esp
  800342:	68 ff 00 00 00       	push   $0xff
  800347:	8d 43 08             	lea    0x8(%ebx),%eax
  80034a:	50                   	push   %eax
  80034b:	e8 8b fd ff ff       	call   8000db <sys_cputs>
  800350:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  800356:	83 c4 10             	add    $0x10,%esp
  800359:	eb db                	jmp    800336 <putch+0x1f>

0080035b <vcprintf>:
  80035b:	55                   	push   %ebp
  80035c:	89 e5                	mov    %esp,%ebp
  80035e:	81 ec 18 01 00 00    	sub    $0x118,%esp
  800364:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80036b:	00 00 00 
  80036e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800375:	00 00 00 
  800378:	ff 75 0c             	push   0xc(%ebp)
  80037b:	ff 75 08             	push   0x8(%ebp)
  80037e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800384:	50                   	push   %eax
  800385:	68 17 03 80 00       	push   $0x800317
  80038a:	e8 74 01 00 00       	call   800503 <vprintfmt>
  80038f:	83 c4 08             	add    $0x8,%esp
  800392:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800398:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  80039e:	50                   	push   %eax
  80039f:	e8 37 fd ff ff       	call   8000db <sys_cputs>
  8003a4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  8003aa:	c9                   	leave
  8003ab:	c3                   	ret

008003ac <cprintf>:
  8003ac:	55                   	push   %ebp
  8003ad:	89 e5                	mov    %esp,%ebp
  8003af:	83 ec 10             	sub    $0x10,%esp
  8003b2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003b5:	50                   	push   %eax
  8003b6:	ff 75 08             	push   0x8(%ebp)
  8003b9:	e8 9d ff ff ff       	call   80035b <vcprintf>
  8003be:	c9                   	leave
  8003bf:	c3                   	ret

008003c0 <printnum>:
  8003c0:	55                   	push   %ebp
  8003c1:	89 e5                	mov    %esp,%ebp
  8003c3:	57                   	push   %edi
  8003c4:	56                   	push   %esi
  8003c5:	53                   	push   %ebx
  8003c6:	83 ec 1c             	sub    $0x1c,%esp
  8003c9:	89 c7                	mov    %eax,%edi
  8003cb:	89 d6                	mov    %edx,%esi
  8003cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d3:	89 d1                	mov    %edx,%ecx
  8003d5:	89 c2                	mov    %eax,%edx
  8003d7:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8003da:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  8003dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8003e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8003e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003ed:	39 c2                	cmp    %eax,%edx
  8003ef:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  8003f2:	72 3e                	jb     800432 <printnum+0x72>
  8003f4:	83 ec 0c             	sub    $0xc,%esp
  8003f7:	ff 75 18             	push   0x18(%ebp)
  8003fa:	83 eb 01             	sub    $0x1,%ebx
  8003fd:	53                   	push   %ebx
  8003fe:	50                   	push   %eax
  8003ff:	83 ec 08             	sub    $0x8,%esp
  800402:	ff 75 e4             	push   -0x1c(%ebp)
  800405:	ff 75 e0             	push   -0x20(%ebp)
  800408:	ff 75 dc             	push   -0x24(%ebp)
  80040b:	ff 75 d8             	push   -0x28(%ebp)
  80040e:	e8 1d 08 00 00       	call   800c30 <__udivdi3>
  800413:	83 c4 18             	add    $0x18,%esp
  800416:	52                   	push   %edx
  800417:	50                   	push   %eax
  800418:	89 f2                	mov    %esi,%edx
  80041a:	89 f8                	mov    %edi,%eax
  80041c:	e8 9f ff ff ff       	call   8003c0 <printnum>
  800421:	83 c4 20             	add    $0x20,%esp
  800424:	eb 13                	jmp    800439 <printnum+0x79>
  800426:	83 ec 08             	sub    $0x8,%esp
  800429:	56                   	push   %esi
  80042a:	ff 75 18             	push   0x18(%ebp)
  80042d:	ff d7                	call   *%edi
  80042f:	83 c4 10             	add    $0x10,%esp
  800432:	83 eb 01             	sub    $0x1,%ebx
  800435:	85 db                	test   %ebx,%ebx
  800437:	7f ed                	jg     800426 <printnum+0x66>
  800439:	83 ec 08             	sub    $0x8,%esp
  80043c:	56                   	push   %esi
  80043d:	83 ec 04             	sub    $0x4,%esp
  800440:	ff 75 e4             	push   -0x1c(%ebp)
  800443:	ff 75 e0             	push   -0x20(%ebp)
  800446:	ff 75 dc             	push   -0x24(%ebp)
  800449:	ff 75 d8             	push   -0x28(%ebp)
  80044c:	e8 0f 09 00 00       	call   800d60 <__umoddi3>
  800451:	83 c4 14             	add    $0x14,%esp
  800454:	0f be 80 f7 0e 80 00 	movsbl 0x800ef7(%eax),%eax
  80045b:	50                   	push   %eax
  80045c:	ff d7                	call   *%edi
  80045e:	83 c4 10             	add    $0x10,%esp
  800461:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800464:	5b                   	pop    %ebx
  800465:	5e                   	pop    %esi
  800466:	5f                   	pop    %edi
  800467:	5d                   	pop    %ebp
  800468:	c3                   	ret

00800469 <getuint>:
  800469:	83 fa 01             	cmp    $0x1,%edx
  80046c:	7f 13                	jg     800481 <getuint+0x18>
  80046e:	85 d2                	test   %edx,%edx
  800470:	74 1c                	je     80048e <getuint+0x25>
  800472:	8b 10                	mov    (%eax),%edx
  800474:	8d 4a 04             	lea    0x4(%edx),%ecx
  800477:	89 08                	mov    %ecx,(%eax)
  800479:	8b 02                	mov    (%edx),%eax
  80047b:	ba 00 00 00 00       	mov    $0x0,%edx
  800480:	c3                   	ret
  800481:	8b 10                	mov    (%eax),%edx
  800483:	8d 4a 08             	lea    0x8(%edx),%ecx
  800486:	89 08                	mov    %ecx,(%eax)
  800488:	8b 02                	mov    (%edx),%eax
  80048a:	8b 52 04             	mov    0x4(%edx),%edx
  80048d:	c3                   	ret
  80048e:	8b 10                	mov    (%eax),%edx
  800490:	8d 4a 04             	lea    0x4(%edx),%ecx
  800493:	89 08                	mov    %ecx,(%eax)
  800495:	8b 02                	mov    (%edx),%eax
  800497:	ba 00 00 00 00       	mov    $0x0,%edx
  80049c:	c3                   	ret

0080049d <getint>:
  80049d:	83 fa 01             	cmp    $0x1,%edx
  8004a0:	7f 0f                	jg     8004b1 <getint+0x14>
  8004a2:	85 d2                	test   %edx,%edx
  8004a4:	74 18                	je     8004be <getint+0x21>
  8004a6:	8b 10                	mov    (%eax),%edx
  8004a8:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004ab:	89 08                	mov    %ecx,(%eax)
  8004ad:	8b 02                	mov    (%edx),%eax
  8004af:	99                   	cltd
  8004b0:	c3                   	ret
  8004b1:	8b 10                	mov    (%eax),%edx
  8004b3:	8d 4a 08             	lea    0x8(%edx),%ecx
  8004b6:	89 08                	mov    %ecx,(%eax)
  8004b8:	8b 02                	mov    (%edx),%eax
  8004ba:	8b 52 04             	mov    0x4(%edx),%edx
  8004bd:	c3                   	ret
  8004be:	8b 10                	mov    (%eax),%edx
  8004c0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8004c3:	89 08                	mov    %ecx,(%eax)
  8004c5:	8b 02                	mov    (%edx),%eax
  8004c7:	99                   	cltd
  8004c8:	c3                   	ret

008004c9 <sprintputch>:
  8004c9:	55                   	push   %ebp
  8004ca:	89 e5                	mov    %esp,%ebp
  8004cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004cf:	83 40 08 01          	addl   $0x1,0x8(%eax)
  8004d3:	8b 10                	mov    (%eax),%edx
  8004d5:	3b 50 04             	cmp    0x4(%eax),%edx
  8004d8:	73 0a                	jae    8004e4 <sprintputch+0x1b>
  8004da:	8d 4a 01             	lea    0x1(%edx),%ecx
  8004dd:	89 08                	mov    %ecx,(%eax)
  8004df:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e2:	88 02                	mov    %al,(%edx)
  8004e4:	5d                   	pop    %ebp
  8004e5:	c3                   	ret

008004e6 <printfmt>:
  8004e6:	55                   	push   %ebp
  8004e7:	89 e5                	mov    %esp,%ebp
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	8d 45 14             	lea    0x14(%ebp),%eax
  8004ef:	50                   	push   %eax
  8004f0:	ff 75 10             	push   0x10(%ebp)
  8004f3:	ff 75 0c             	push   0xc(%ebp)
  8004f6:	ff 75 08             	push   0x8(%ebp)
  8004f9:	e8 05 00 00 00       	call   800503 <vprintfmt>
  8004fe:	83 c4 10             	add    $0x10,%esp
  800501:	c9                   	leave
  800502:	c3                   	ret

00800503 <vprintfmt>:
  800503:	55                   	push   %ebp
  800504:	89 e5                	mov    %esp,%ebp
  800506:	57                   	push   %edi
  800507:	56                   	push   %esi
  800508:	53                   	push   %ebx
  800509:	83 ec 2c             	sub    $0x2c,%esp
  80050c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80050f:	8b 75 0c             	mov    0xc(%ebp),%esi
  800512:	8b 7d 10             	mov    0x10(%ebp),%edi
  800515:	eb 0a                	jmp    800521 <vprintfmt+0x1e>
  800517:	83 ec 08             	sub    $0x8,%esp
  80051a:	56                   	push   %esi
  80051b:	50                   	push   %eax
  80051c:	ff d3                	call   *%ebx
  80051e:	83 c4 10             	add    $0x10,%esp
  800521:	83 c7 01             	add    $0x1,%edi
  800524:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800528:	83 f8 25             	cmp    $0x25,%eax
  80052b:	74 0c                	je     800539 <vprintfmt+0x36>
  80052d:	85 c0                	test   %eax,%eax
  80052f:	75 e6                	jne    800517 <vprintfmt+0x14>
  800531:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800534:	5b                   	pop    %ebx
  800535:	5e                   	pop    %esi
  800536:	5f                   	pop    %edi
  800537:	5d                   	pop    %ebp
  800538:	c3                   	ret
  800539:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  80053d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800544:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80054b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  800552:	b9 00 00 00 00       	mov    $0x0,%ecx
  800557:	8d 47 01             	lea    0x1(%edi),%eax
  80055a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80055d:	0f b6 17             	movzbl (%edi),%edx
  800560:	8d 42 dd             	lea    -0x23(%edx),%eax
  800563:	3c 55                	cmp    $0x55,%al
  800565:	0f 87 c3 02 00 00    	ja     80082e <vprintfmt+0x32b>
  80056b:	0f b6 c0             	movzbl %al,%eax
  80056e:	ff 24 85 e0 0f 80 00 	jmp    *0x800fe0(,%eax,4)
  800575:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800578:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  80057c:	eb d9                	jmp    800557 <vprintfmt+0x54>
  80057e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800581:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  800585:	eb d0                	jmp    800557 <vprintfmt+0x54>
  800587:	0f b6 d2             	movzbl %dl,%edx
  80058a:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  80058d:	b8 00 00 00 00       	mov    $0x0,%eax
  800592:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800595:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800598:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  80059c:	0f be 17             	movsbl (%edi),%edx
  80059f:	8d 4a d0             	lea    -0x30(%edx),%ecx
  8005a2:	83 f9 09             	cmp    $0x9,%ecx
  8005a5:	77 52                	ja     8005f9 <vprintfmt+0xf6>
  8005a7:	83 c7 01             	add    $0x1,%edi
  8005aa:	eb e9                	jmp    800595 <vprintfmt+0x92>
  8005ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8005af:	8d 50 04             	lea    0x4(%eax),%edx
  8005b2:	89 55 14             	mov    %edx,0x14(%ebp)
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005ba:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005bd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8005c1:	79 94                	jns    800557 <vprintfmt+0x54>
  8005c3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8005c6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005c9:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8005d0:	eb 85                	jmp    800557 <vprintfmt+0x54>
  8005d2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005d5:	85 d2                	test   %edx,%edx
  8005d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8005dc:	0f 49 c2             	cmovns %edx,%eax
  8005df:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8005e2:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005e5:	e9 6d ff ff ff       	jmp    800557 <vprintfmt+0x54>
  8005ea:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8005ed:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  8005f4:	e9 5e ff ff ff       	jmp    800557 <vprintfmt+0x54>
  8005f9:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  8005fc:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8005ff:	eb bc                	jmp    8005bd <vprintfmt+0xba>
  800601:	83 c1 01             	add    $0x1,%ecx
  800604:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800607:	e9 4b ff ff ff       	jmp    800557 <vprintfmt+0x54>
  80060c:	8b 45 14             	mov    0x14(%ebp),%eax
  80060f:	8d 50 04             	lea    0x4(%eax),%edx
  800612:	89 55 14             	mov    %edx,0x14(%ebp)
  800615:	83 ec 08             	sub    $0x8,%esp
  800618:	56                   	push   %esi
  800619:	ff 30                	push   (%eax)
  80061b:	ff d3                	call   *%ebx
  80061d:	83 c4 10             	add    $0x10,%esp
  800620:	e9 a0 01 00 00       	jmp    8007c5 <vprintfmt+0x2c2>
  800625:	8b 45 14             	mov    0x14(%ebp),%eax
  800628:	8d 50 04             	lea    0x4(%eax),%edx
  80062b:	89 55 14             	mov    %edx,0x14(%ebp)
  80062e:	8b 10                	mov    (%eax),%edx
  800630:	89 d0                	mov    %edx,%eax
  800632:	f7 d8                	neg    %eax
  800634:	0f 48 c2             	cmovs  %edx,%eax
  800637:	83 f8 08             	cmp    $0x8,%eax
  80063a:	7f 20                	jg     80065c <vprintfmt+0x159>
  80063c:	8b 14 85 40 11 80 00 	mov    0x801140(,%eax,4),%edx
  800643:	85 d2                	test   %edx,%edx
  800645:	74 15                	je     80065c <vprintfmt+0x159>
  800647:	52                   	push   %edx
  800648:	68 18 0f 80 00       	push   $0x800f18
  80064d:	56                   	push   %esi
  80064e:	53                   	push   %ebx
  80064f:	e8 92 fe ff ff       	call   8004e6 <printfmt>
  800654:	83 c4 10             	add    $0x10,%esp
  800657:	e9 69 01 00 00       	jmp    8007c5 <vprintfmt+0x2c2>
  80065c:	50                   	push   %eax
  80065d:	68 0f 0f 80 00       	push   $0x800f0f
  800662:	56                   	push   %esi
  800663:	53                   	push   %ebx
  800664:	e8 7d fe ff ff       	call   8004e6 <printfmt>
  800669:	83 c4 10             	add    $0x10,%esp
  80066c:	e9 54 01 00 00       	jmp    8007c5 <vprintfmt+0x2c2>
  800671:	8b 45 14             	mov    0x14(%ebp),%eax
  800674:	8d 50 04             	lea    0x4(%eax),%edx
  800677:	89 55 14             	mov    %edx,0x14(%ebp)
  80067a:	8b 08                	mov    (%eax),%ecx
  80067c:	85 c9                	test   %ecx,%ecx
  80067e:	b8 08 0f 80 00       	mov    $0x800f08,%eax
  800683:	0f 45 c1             	cmovne %ecx,%eax
  800686:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800689:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80068d:	7e 06                	jle    800695 <vprintfmt+0x192>
  80068f:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  800693:	75 0b                	jne    8006a0 <vprintfmt+0x19d>
  800695:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800698:	8b 7d d0             	mov    -0x30(%ebp),%edi
  80069b:	89 5d 08             	mov    %ebx,0x8(%ebp)
  80069e:	eb 5c                	jmp    8006fc <vprintfmt+0x1f9>
  8006a0:	83 ec 08             	sub    $0x8,%esp
  8006a3:	ff 75 d0             	push   -0x30(%ebp)
  8006a6:	ff 75 cc             	push   -0x34(%ebp)
  8006a9:	e8 20 02 00 00       	call   8008ce <strnlen>
  8006ae:	89 c2                	mov    %eax,%edx
  8006b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b3:	29 d0                	sub    %edx,%eax
  8006b5:	83 c4 10             	add    $0x10,%esp
  8006b8:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  8006bc:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006bf:	89 5d 08             	mov    %ebx,0x8(%ebp)
  8006c2:	89 c3                	mov    %eax,%ebx
  8006c4:	eb 0e                	jmp    8006d4 <vprintfmt+0x1d1>
  8006c6:	83 ec 08             	sub    $0x8,%esp
  8006c9:	56                   	push   %esi
  8006ca:	57                   	push   %edi
  8006cb:	ff 55 08             	call   *0x8(%ebp)
  8006ce:	83 eb 01             	sub    $0x1,%ebx
  8006d1:	83 c4 10             	add    $0x10,%esp
  8006d4:	85 db                	test   %ebx,%ebx
  8006d6:	7f ee                	jg     8006c6 <vprintfmt+0x1c3>
  8006d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006db:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8006de:	85 c0                	test   %eax,%eax
  8006e0:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e5:	0f 49 d0             	cmovns %eax,%edx
  8006e8:	29 d0                	sub    %edx,%eax
  8006ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8006ed:	eb a6                	jmp    800695 <vprintfmt+0x192>
  8006ef:	83 ec 08             	sub    $0x8,%esp
  8006f2:	56                   	push   %esi
  8006f3:	52                   	push   %edx
  8006f4:	ff 55 08             	call   *0x8(%ebp)
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	89 d9                	mov    %ebx,%ecx
  8006fc:	8d 59 01             	lea    0x1(%ecx),%ebx
  8006ff:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800703:	0f be d0             	movsbl %al,%edx
  800706:	85 d2                	test   %edx,%edx
  800708:	74 28                	je     800732 <vprintfmt+0x22f>
  80070a:	85 ff                	test   %edi,%edi
  80070c:	78 05                	js     800713 <vprintfmt+0x210>
  80070e:	83 ef 01             	sub    $0x1,%edi
  800711:	78 2e                	js     800741 <vprintfmt+0x23e>
  800713:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800717:	74 d6                	je     8006ef <vprintfmt+0x1ec>
  800719:	0f be c0             	movsbl %al,%eax
  80071c:	83 e8 20             	sub    $0x20,%eax
  80071f:	83 f8 5e             	cmp    $0x5e,%eax
  800722:	76 cb                	jbe    8006ef <vprintfmt+0x1ec>
  800724:	83 ec 08             	sub    $0x8,%esp
  800727:	56                   	push   %esi
  800728:	6a 3f                	push   $0x3f
  80072a:	ff 55 08             	call   *0x8(%ebp)
  80072d:	83 c4 10             	add    $0x10,%esp
  800730:	eb c8                	jmp    8006fa <vprintfmt+0x1f7>
  800732:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800735:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800738:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073b:	01 c7                	add    %eax,%edi
  80073d:	29 cf                	sub    %ecx,%edi
  80073f:	eb 13                	jmp    800754 <vprintfmt+0x251>
  800741:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800744:	eb ef                	jmp    800735 <vprintfmt+0x232>
  800746:	83 ec 08             	sub    $0x8,%esp
  800749:	56                   	push   %esi
  80074a:	6a 20                	push   $0x20
  80074c:	ff d3                	call   *%ebx
  80074e:	83 ef 01             	sub    $0x1,%edi
  800751:	83 c4 10             	add    $0x10,%esp
  800754:	85 ff                	test   %edi,%edi
  800756:	7f ee                	jg     800746 <vprintfmt+0x243>
  800758:	eb 6b                	jmp    8007c5 <vprintfmt+0x2c2>
  80075a:	89 ca                	mov    %ecx,%edx
  80075c:	8d 45 14             	lea    0x14(%ebp),%eax
  80075f:	e8 39 fd ff ff       	call   80049d <getint>
  800764:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800767:	89 55 dc             	mov    %edx,-0x24(%ebp)
  80076a:	85 d2                	test   %edx,%edx
  80076c:	78 0b                	js     800779 <vprintfmt+0x276>
  80076e:	89 d1                	mov    %edx,%ecx
  800770:	89 c2                	mov    %eax,%edx
  800772:	bf 0a 00 00 00       	mov    $0xa,%edi
  800777:	eb 32                	jmp    8007ab <vprintfmt+0x2a8>
  800779:	83 ec 08             	sub    $0x8,%esp
  80077c:	56                   	push   %esi
  80077d:	6a 2d                	push   $0x2d
  80077f:	ff d3                	call   *%ebx
  800781:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800784:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800787:	f7 da                	neg    %edx
  800789:	83 d1 00             	adc    $0x0,%ecx
  80078c:	f7 d9                	neg    %ecx
  80078e:	83 c4 10             	add    $0x10,%esp
  800791:	bf 0a 00 00 00       	mov    $0xa,%edi
  800796:	eb 13                	jmp    8007ab <vprintfmt+0x2a8>
  800798:	89 ca                	mov    %ecx,%edx
  80079a:	8d 45 14             	lea    0x14(%ebp),%eax
  80079d:	e8 c7 fc ff ff       	call   800469 <getuint>
  8007a2:	89 d1                	mov    %edx,%ecx
  8007a4:	89 c2                	mov    %eax,%edx
  8007a6:	bf 0a 00 00 00       	mov    $0xa,%edi
  8007ab:	83 ec 0c             	sub    $0xc,%esp
  8007ae:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  8007b2:	50                   	push   %eax
  8007b3:	ff 75 e0             	push   -0x20(%ebp)
  8007b6:	57                   	push   %edi
  8007b7:	51                   	push   %ecx
  8007b8:	52                   	push   %edx
  8007b9:	89 f2                	mov    %esi,%edx
  8007bb:	89 d8                	mov    %ebx,%eax
  8007bd:	e8 fe fb ff ff       	call   8003c0 <printnum>
  8007c2:	83 c4 20             	add    $0x20,%esp
  8007c5:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8007c8:	e9 54 fd ff ff       	jmp    800521 <vprintfmt+0x1e>
  8007cd:	89 ca                	mov    %ecx,%edx
  8007cf:	8d 45 14             	lea    0x14(%ebp),%eax
  8007d2:	e8 92 fc ff ff       	call   800469 <getuint>
  8007d7:	89 d1                	mov    %edx,%ecx
  8007d9:	89 c2                	mov    %eax,%edx
  8007db:	bf 08 00 00 00       	mov    $0x8,%edi
  8007e0:	eb c9                	jmp    8007ab <vprintfmt+0x2a8>
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	56                   	push   %esi
  8007e6:	6a 30                	push   $0x30
  8007e8:	ff d3                	call   *%ebx
  8007ea:	83 c4 08             	add    $0x8,%esp
  8007ed:	56                   	push   %esi
  8007ee:	6a 78                	push   $0x78
  8007f0:	ff d3                	call   *%ebx
  8007f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f5:	8d 50 04             	lea    0x4(%eax),%edx
  8007f8:	89 55 14             	mov    %edx,0x14(%ebp)
  8007fb:	8b 10                	mov    (%eax),%edx
  8007fd:	b9 00 00 00 00       	mov    $0x0,%ecx
  800802:	83 c4 10             	add    $0x10,%esp
  800805:	bf 10 00 00 00       	mov    $0x10,%edi
  80080a:	eb 9f                	jmp    8007ab <vprintfmt+0x2a8>
  80080c:	89 ca                	mov    %ecx,%edx
  80080e:	8d 45 14             	lea    0x14(%ebp),%eax
  800811:	e8 53 fc ff ff       	call   800469 <getuint>
  800816:	89 d1                	mov    %edx,%ecx
  800818:	89 c2                	mov    %eax,%edx
  80081a:	bf 10 00 00 00       	mov    $0x10,%edi
  80081f:	eb 8a                	jmp    8007ab <vprintfmt+0x2a8>
  800821:	83 ec 08             	sub    $0x8,%esp
  800824:	56                   	push   %esi
  800825:	6a 25                	push   $0x25
  800827:	ff d3                	call   *%ebx
  800829:	83 c4 10             	add    $0x10,%esp
  80082c:	eb 97                	jmp    8007c5 <vprintfmt+0x2c2>
  80082e:	83 ec 08             	sub    $0x8,%esp
  800831:	56                   	push   %esi
  800832:	6a 25                	push   $0x25
  800834:	ff d3                	call   *%ebx
  800836:	83 c4 10             	add    $0x10,%esp
  800839:	89 f8                	mov    %edi,%eax
  80083b:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  80083f:	74 05                	je     800846 <vprintfmt+0x343>
  800841:	83 e8 01             	sub    $0x1,%eax
  800844:	eb f5                	jmp    80083b <vprintfmt+0x338>
  800846:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800849:	e9 77 ff ff ff       	jmp    8007c5 <vprintfmt+0x2c2>

0080084e <vsnprintf>:
  80084e:	55                   	push   %ebp
  80084f:	89 e5                	mov    %esp,%ebp
  800851:	83 ec 18             	sub    $0x18,%esp
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	8b 55 0c             	mov    0xc(%ebp),%edx
  80085a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80085d:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800861:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800864:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80086b:	85 c0                	test   %eax,%eax
  80086d:	74 26                	je     800895 <vsnprintf+0x47>
  80086f:	85 d2                	test   %edx,%edx
  800871:	7e 22                	jle    800895 <vsnprintf+0x47>
  800873:	ff 75 14             	push   0x14(%ebp)
  800876:	ff 75 10             	push   0x10(%ebp)
  800879:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80087c:	50                   	push   %eax
  80087d:	68 c9 04 80 00       	push   $0x8004c9
  800882:	e8 7c fc ff ff       	call   800503 <vprintfmt>
  800887:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80088a:	c6 00 00             	movb   $0x0,(%eax)
  80088d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800890:	83 c4 10             	add    $0x10,%esp
  800893:	c9                   	leave
  800894:	c3                   	ret
  800895:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  80089a:	eb f7                	jmp    800893 <vsnprintf+0x45>

0080089c <snprintf>:
  80089c:	55                   	push   %ebp
  80089d:	89 e5                	mov    %esp,%ebp
  80089f:	83 ec 08             	sub    $0x8,%esp
  8008a2:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a5:	50                   	push   %eax
  8008a6:	ff 75 10             	push   0x10(%ebp)
  8008a9:	ff 75 0c             	push   0xc(%ebp)
  8008ac:	ff 75 08             	push   0x8(%ebp)
  8008af:	e8 9a ff ff ff       	call   80084e <vsnprintf>
  8008b4:	c9                   	leave
  8008b5:	c3                   	ret

008008b6 <strlen>:
  8008b6:	55                   	push   %ebp
  8008b7:	89 e5                	mov    %esp,%ebp
  8008b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8008bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8008c1:	eb 03                	jmp    8008c6 <strlen+0x10>
  8008c3:	83 c0 01             	add    $0x1,%eax
  8008c6:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  8008ca:	75 f7                	jne    8008c3 <strlen+0xd>
  8008cc:	5d                   	pop    %ebp
  8008cd:	c3                   	ret

008008ce <strnlen>:
  8008ce:	55                   	push   %ebp
  8008cf:	89 e5                	mov    %esp,%ebp
  8008d1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8008dc:	eb 03                	jmp    8008e1 <strnlen+0x13>
  8008de:	83 c0 01             	add    $0x1,%eax
  8008e1:	39 d0                	cmp    %edx,%eax
  8008e3:	74 08                	je     8008ed <strnlen+0x1f>
  8008e5:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  8008e9:	75 f3                	jne    8008de <strnlen+0x10>
  8008eb:	89 c2                	mov    %eax,%edx
  8008ed:	89 d0                	mov    %edx,%eax
  8008ef:	5d                   	pop    %ebp
  8008f0:	c3                   	ret

008008f1 <strcpy>:
  8008f1:	55                   	push   %ebp
  8008f2:	89 e5                	mov    %esp,%ebp
  8008f4:	53                   	push   %ebx
  8008f5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8008f8:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008fb:	b8 00 00 00 00       	mov    $0x0,%eax
  800900:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800904:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800907:	83 c0 01             	add    $0x1,%eax
  80090a:	84 d2                	test   %dl,%dl
  80090c:	75 f2                	jne    800900 <strcpy+0xf>
  80090e:	89 c8                	mov    %ecx,%eax
  800910:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800913:	c9                   	leave
  800914:	c3                   	ret

00800915 <strcat>:
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
  800918:	53                   	push   %ebx
  800919:	83 ec 10             	sub    $0x10,%esp
  80091c:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80091f:	53                   	push   %ebx
  800920:	e8 91 ff ff ff       	call   8008b6 <strlen>
  800925:	83 c4 08             	add    $0x8,%esp
  800928:	ff 75 0c             	push   0xc(%ebp)
  80092b:	01 d8                	add    %ebx,%eax
  80092d:	50                   	push   %eax
  80092e:	e8 be ff ff ff       	call   8008f1 <strcpy>
  800933:	89 d8                	mov    %ebx,%eax
  800935:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800938:	c9                   	leave
  800939:	c3                   	ret

0080093a <strncpy>:
  80093a:	55                   	push   %ebp
  80093b:	89 e5                	mov    %esp,%ebp
  80093d:	56                   	push   %esi
  80093e:	53                   	push   %ebx
  80093f:	8b 75 08             	mov    0x8(%ebp),%esi
  800942:	8b 55 0c             	mov    0xc(%ebp),%edx
  800945:	89 f3                	mov    %esi,%ebx
  800947:	03 5d 10             	add    0x10(%ebp),%ebx
  80094a:	89 f0                	mov    %esi,%eax
  80094c:	eb 0f                	jmp    80095d <strncpy+0x23>
  80094e:	83 c0 01             	add    $0x1,%eax
  800951:	0f b6 0a             	movzbl (%edx),%ecx
  800954:	88 48 ff             	mov    %cl,-0x1(%eax)
  800957:	80 f9 01             	cmp    $0x1,%cl
  80095a:	83 da ff             	sbb    $0xffffffff,%edx
  80095d:	39 d8                	cmp    %ebx,%eax
  80095f:	75 ed                	jne    80094e <strncpy+0x14>
  800961:	89 f0                	mov    %esi,%eax
  800963:	5b                   	pop    %ebx
  800964:	5e                   	pop    %esi
  800965:	5d                   	pop    %ebp
  800966:	c3                   	ret

00800967 <strlcpy>:
  800967:	55                   	push   %ebp
  800968:	89 e5                	mov    %esp,%ebp
  80096a:	56                   	push   %esi
  80096b:	53                   	push   %ebx
  80096c:	8b 75 08             	mov    0x8(%ebp),%esi
  80096f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800972:	8b 55 10             	mov    0x10(%ebp),%edx
  800975:	89 f0                	mov    %esi,%eax
  800977:	85 d2                	test   %edx,%edx
  800979:	74 21                	je     80099c <strlcpy+0x35>
  80097b:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  80097f:	89 f2                	mov    %esi,%edx
  800981:	eb 09                	jmp    80098c <strlcpy+0x25>
  800983:	83 c1 01             	add    $0x1,%ecx
  800986:	83 c2 01             	add    $0x1,%edx
  800989:	88 5a ff             	mov    %bl,-0x1(%edx)
  80098c:	39 c2                	cmp    %eax,%edx
  80098e:	74 09                	je     800999 <strlcpy+0x32>
  800990:	0f b6 19             	movzbl (%ecx),%ebx
  800993:	84 db                	test   %bl,%bl
  800995:	75 ec                	jne    800983 <strlcpy+0x1c>
  800997:	89 d0                	mov    %edx,%eax
  800999:	c6 00 00             	movb   $0x0,(%eax)
  80099c:	29 f0                	sub    %esi,%eax
  80099e:	5b                   	pop    %ebx
  80099f:	5e                   	pop    %esi
  8009a0:	5d                   	pop    %ebp
  8009a1:	c3                   	ret

008009a2 <strcmp>:
  8009a2:	55                   	push   %ebp
  8009a3:	89 e5                	mov    %esp,%ebp
  8009a5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8009a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009ab:	eb 06                	jmp    8009b3 <strcmp+0x11>
  8009ad:	83 c1 01             	add    $0x1,%ecx
  8009b0:	83 c2 01             	add    $0x1,%edx
  8009b3:	0f b6 01             	movzbl (%ecx),%eax
  8009b6:	84 c0                	test   %al,%al
  8009b8:	74 04                	je     8009be <strcmp+0x1c>
  8009ba:	3a 02                	cmp    (%edx),%al
  8009bc:	74 ef                	je     8009ad <strcmp+0xb>
  8009be:	0f b6 c0             	movzbl %al,%eax
  8009c1:	0f b6 12             	movzbl (%edx),%edx
  8009c4:	29 d0                	sub    %edx,%eax
  8009c6:	5d                   	pop    %ebp
  8009c7:	c3                   	ret

008009c8 <strncmp>:
  8009c8:	55                   	push   %ebp
  8009c9:	89 e5                	mov    %esp,%ebp
  8009cb:	53                   	push   %ebx
  8009cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8009d2:	8b 55 10             	mov    0x10(%ebp),%edx
  8009d5:	eb 09                	jmp    8009e0 <strncmp+0x18>
  8009d7:	83 ea 01             	sub    $0x1,%edx
  8009da:	83 c0 01             	add    $0x1,%eax
  8009dd:	83 c1 01             	add    $0x1,%ecx
  8009e0:	85 d2                	test   %edx,%edx
  8009e2:	74 18                	je     8009fc <strncmp+0x34>
  8009e4:	0f b6 18             	movzbl (%eax),%ebx
  8009e7:	84 db                	test   %bl,%bl
  8009e9:	74 04                	je     8009ef <strncmp+0x27>
  8009eb:	3a 19                	cmp    (%ecx),%bl
  8009ed:	74 e8                	je     8009d7 <strncmp+0xf>
  8009ef:	0f b6 00             	movzbl (%eax),%eax
  8009f2:	0f b6 11             	movzbl (%ecx),%edx
  8009f5:	29 d0                	sub    %edx,%eax
  8009f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8009fa:	c9                   	leave
  8009fb:	c3                   	ret
  8009fc:	b8 00 00 00 00       	mov    $0x0,%eax
  800a01:	eb f4                	jmp    8009f7 <strncmp+0x2f>

00800a03 <strchr>:
  800a03:	55                   	push   %ebp
  800a04:	89 e5                	mov    %esp,%ebp
  800a06:	8b 45 08             	mov    0x8(%ebp),%eax
  800a09:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a0d:	eb 03                	jmp    800a12 <strchr+0xf>
  800a0f:	83 c0 01             	add    $0x1,%eax
  800a12:	0f b6 10             	movzbl (%eax),%edx
  800a15:	84 d2                	test   %dl,%dl
  800a17:	74 06                	je     800a1f <strchr+0x1c>
  800a19:	38 ca                	cmp    %cl,%dl
  800a1b:	75 f2                	jne    800a0f <strchr+0xc>
  800a1d:	eb 05                	jmp    800a24 <strchr+0x21>
  800a1f:	b8 00 00 00 00       	mov    $0x0,%eax
  800a24:	5d                   	pop    %ebp
  800a25:	c3                   	ret

00800a26 <strfind>:
  800a26:	55                   	push   %ebp
  800a27:	89 e5                	mov    %esp,%ebp
  800a29:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2c:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800a30:	0f b6 10             	movzbl (%eax),%edx
  800a33:	38 ca                	cmp    %cl,%dl
  800a35:	74 09                	je     800a40 <strfind+0x1a>
  800a37:	84 d2                	test   %dl,%dl
  800a39:	74 05                	je     800a40 <strfind+0x1a>
  800a3b:	83 c0 01             	add    $0x1,%eax
  800a3e:	eb f0                	jmp    800a30 <strfind+0xa>
  800a40:	5d                   	pop    %ebp
  800a41:	c3                   	ret

00800a42 <memset>:
  800a42:	55                   	push   %ebp
  800a43:	89 e5                	mov    %esp,%ebp
  800a45:	57                   	push   %edi
  800a46:	8b 55 08             	mov    0x8(%ebp),%edx
  800a49:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a4c:	85 c9                	test   %ecx,%ecx
  800a4e:	74 24                	je     800a74 <memset+0x32>
  800a50:	89 d0                	mov    %edx,%eax
  800a52:	09 c8                	or     %ecx,%eax
  800a54:	a8 03                	test   $0x3,%al
  800a56:	75 14                	jne    800a6c <memset+0x2a>
  800a58:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800a5c:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800a62:	c1 e9 02             	shr    $0x2,%ecx
  800a65:	89 d7                	mov    %edx,%edi
  800a67:	fc                   	cld
  800a68:	f3 ab                	rep stos %eax,%es:(%edi)
  800a6a:	eb 08                	jmp    800a74 <memset+0x32>
  800a6c:	89 d7                	mov    %edx,%edi
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	fc                   	cld
  800a72:	f3 aa                	rep stos %al,%es:(%edi)
  800a74:	89 d0                	mov    %edx,%eax
  800a76:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800a79:	c9                   	leave
  800a7a:	c3                   	ret

00800a7b <memmove>:
  800a7b:	55                   	push   %ebp
  800a7c:	89 e5                	mov    %esp,%ebp
  800a7e:	57                   	push   %edi
  800a7f:	56                   	push   %esi
  800a80:	8b 45 08             	mov    0x8(%ebp),%eax
  800a83:	8b 75 0c             	mov    0xc(%ebp),%esi
  800a86:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a89:	39 c6                	cmp    %eax,%esi
  800a8b:	73 32                	jae    800abf <memmove+0x44>
  800a8d:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800a90:	39 d0                	cmp    %edx,%eax
  800a92:	73 2b                	jae    800abf <memmove+0x44>
  800a94:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800a97:	89 fe                	mov    %edi,%esi
  800a99:	09 ce                	or     %ecx,%esi
  800a9b:	09 d6                	or     %edx,%esi
  800a9d:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800aa3:	75 0e                	jne    800ab3 <memmove+0x38>
  800aa5:	83 ef 04             	sub    $0x4,%edi
  800aa8:	8d 72 fc             	lea    -0x4(%edx),%esi
  800aab:	c1 e9 02             	shr    $0x2,%ecx
  800aae:	fd                   	std
  800aaf:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ab1:	eb 09                	jmp    800abc <memmove+0x41>
  800ab3:	83 ef 01             	sub    $0x1,%edi
  800ab6:	8d 72 ff             	lea    -0x1(%edx),%esi
  800ab9:	fd                   	std
  800aba:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800abc:	fc                   	cld
  800abd:	eb 1a                	jmp    800ad9 <memmove+0x5e>
  800abf:	89 c2                	mov    %eax,%edx
  800ac1:	09 ca                	or     %ecx,%edx
  800ac3:	09 f2                	or     %esi,%edx
  800ac5:	f6 c2 03             	test   $0x3,%dl
  800ac8:	75 0a                	jne    800ad4 <memmove+0x59>
  800aca:	c1 e9 02             	shr    $0x2,%ecx
  800acd:	89 c7                	mov    %eax,%edi
  800acf:	fc                   	cld
  800ad0:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800ad2:	eb 05                	jmp    800ad9 <memmove+0x5e>
  800ad4:	89 c7                	mov    %eax,%edi
  800ad6:	fc                   	cld
  800ad7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800ad9:	5e                   	pop    %esi
  800ada:	5f                   	pop    %edi
  800adb:	5d                   	pop    %ebp
  800adc:	c3                   	ret

00800add <memcpy>:
  800add:	55                   	push   %ebp
  800ade:	89 e5                	mov    %esp,%ebp
  800ae0:	83 ec 0c             	sub    $0xc,%esp
  800ae3:	ff 75 10             	push   0x10(%ebp)
  800ae6:	ff 75 0c             	push   0xc(%ebp)
  800ae9:	ff 75 08             	push   0x8(%ebp)
  800aec:	e8 8a ff ff ff       	call   800a7b <memmove>
  800af1:	c9                   	leave
  800af2:	c3                   	ret

00800af3 <memcmp>:
  800af3:	55                   	push   %ebp
  800af4:	89 e5                	mov    %esp,%ebp
  800af6:	56                   	push   %esi
  800af7:	53                   	push   %ebx
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800afe:	89 c6                	mov    %eax,%esi
  800b00:	03 75 10             	add    0x10(%ebp),%esi
  800b03:	eb 06                	jmp    800b0b <memcmp+0x18>
  800b05:	83 c0 01             	add    $0x1,%eax
  800b08:	83 c2 01             	add    $0x1,%edx
  800b0b:	39 f0                	cmp    %esi,%eax
  800b0d:	74 14                	je     800b23 <memcmp+0x30>
  800b0f:	0f b6 08             	movzbl (%eax),%ecx
  800b12:	0f b6 1a             	movzbl (%edx),%ebx
  800b15:	38 d9                	cmp    %bl,%cl
  800b17:	74 ec                	je     800b05 <memcmp+0x12>
  800b19:	0f b6 c1             	movzbl %cl,%eax
  800b1c:	0f b6 db             	movzbl %bl,%ebx
  800b1f:	29 d8                	sub    %ebx,%eax
  800b21:	eb 05                	jmp    800b28 <memcmp+0x35>
  800b23:	b8 00 00 00 00       	mov    $0x0,%eax
  800b28:	5b                   	pop    %ebx
  800b29:	5e                   	pop    %esi
  800b2a:	5d                   	pop    %ebp
  800b2b:	c3                   	ret

00800b2c <memfind>:
  800b2c:	55                   	push   %ebp
  800b2d:	89 e5                	mov    %esp,%ebp
  800b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b32:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b35:	89 c2                	mov    %eax,%edx
  800b37:	03 55 10             	add    0x10(%ebp),%edx
  800b3a:	eb 03                	jmp    800b3f <memfind+0x13>
  800b3c:	83 c0 01             	add    $0x1,%eax
  800b3f:	39 d0                	cmp    %edx,%eax
  800b41:	73 04                	jae    800b47 <memfind+0x1b>
  800b43:	38 08                	cmp    %cl,(%eax)
  800b45:	75 f5                	jne    800b3c <memfind+0x10>
  800b47:	5d                   	pop    %ebp
  800b48:	c3                   	ret

00800b49 <strtol>:
  800b49:	55                   	push   %ebp
  800b4a:	89 e5                	mov    %esp,%ebp
  800b4c:	57                   	push   %edi
  800b4d:	56                   	push   %esi
  800b4e:	53                   	push   %ebx
  800b4f:	8b 55 08             	mov    0x8(%ebp),%edx
  800b52:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800b55:	eb 03                	jmp    800b5a <strtol+0x11>
  800b57:	83 c2 01             	add    $0x1,%edx
  800b5a:	0f b6 02             	movzbl (%edx),%eax
  800b5d:	3c 20                	cmp    $0x20,%al
  800b5f:	74 f6                	je     800b57 <strtol+0xe>
  800b61:	3c 09                	cmp    $0x9,%al
  800b63:	74 f2                	je     800b57 <strtol+0xe>
  800b65:	3c 2b                	cmp    $0x2b,%al
  800b67:	74 2a                	je     800b93 <strtol+0x4a>
  800b69:	bf 00 00 00 00       	mov    $0x0,%edi
  800b6e:	3c 2d                	cmp    $0x2d,%al
  800b70:	74 2b                	je     800b9d <strtol+0x54>
  800b72:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800b78:	75 0f                	jne    800b89 <strtol+0x40>
  800b7a:	80 3a 30             	cmpb   $0x30,(%edx)
  800b7d:	74 28                	je     800ba7 <strtol+0x5e>
  800b7f:	85 db                	test   %ebx,%ebx
  800b81:	b8 0a 00 00 00       	mov    $0xa,%eax
  800b86:	0f 44 d8             	cmove  %eax,%ebx
  800b89:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b8e:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800b91:	eb 46                	jmp    800bd9 <strtol+0x90>
  800b93:	83 c2 01             	add    $0x1,%edx
  800b96:	bf 00 00 00 00       	mov    $0x0,%edi
  800b9b:	eb d5                	jmp    800b72 <strtol+0x29>
  800b9d:	83 c2 01             	add    $0x1,%edx
  800ba0:	bf 01 00 00 00       	mov    $0x1,%edi
  800ba5:	eb cb                	jmp    800b72 <strtol+0x29>
  800ba7:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800bab:	74 0e                	je     800bbb <strtol+0x72>
  800bad:	85 db                	test   %ebx,%ebx
  800baf:	75 d8                	jne    800b89 <strtol+0x40>
  800bb1:	83 c2 01             	add    $0x1,%edx
  800bb4:	bb 08 00 00 00       	mov    $0x8,%ebx
  800bb9:	eb ce                	jmp    800b89 <strtol+0x40>
  800bbb:	83 c2 02             	add    $0x2,%edx
  800bbe:	bb 10 00 00 00       	mov    $0x10,%ebx
  800bc3:	eb c4                	jmp    800b89 <strtol+0x40>
  800bc5:	0f be c0             	movsbl %al,%eax
  800bc8:	83 e8 30             	sub    $0x30,%eax
  800bcb:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bce:	7d 3a                	jge    800c0a <strtol+0xc1>
  800bd0:	83 c2 01             	add    $0x1,%edx
  800bd3:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800bd7:	01 c1                	add    %eax,%ecx
  800bd9:	0f b6 02             	movzbl (%edx),%eax
  800bdc:	8d 70 d0             	lea    -0x30(%eax),%esi
  800bdf:	89 f3                	mov    %esi,%ebx
  800be1:	80 fb 09             	cmp    $0x9,%bl
  800be4:	76 df                	jbe    800bc5 <strtol+0x7c>
  800be6:	8d 70 9f             	lea    -0x61(%eax),%esi
  800be9:	89 f3                	mov    %esi,%ebx
  800beb:	80 fb 19             	cmp    $0x19,%bl
  800bee:	77 08                	ja     800bf8 <strtol+0xaf>
  800bf0:	0f be c0             	movsbl %al,%eax
  800bf3:	83 e8 57             	sub    $0x57,%eax
  800bf6:	eb d3                	jmp    800bcb <strtol+0x82>
  800bf8:	8d 70 bf             	lea    -0x41(%eax),%esi
  800bfb:	89 f3                	mov    %esi,%ebx
  800bfd:	80 fb 19             	cmp    $0x19,%bl
  800c00:	77 08                	ja     800c0a <strtol+0xc1>
  800c02:	0f be c0             	movsbl %al,%eax
  800c05:	83 e8 37             	sub    $0x37,%eax
  800c08:	eb c1                	jmp    800bcb <strtol+0x82>
  800c0a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c0e:	74 05                	je     800c15 <strtol+0xcc>
  800c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c13:	89 10                	mov    %edx,(%eax)
  800c15:	89 c8                	mov    %ecx,%eax
  800c17:	f7 d8                	neg    %eax
  800c19:	85 ff                	test   %edi,%edi
  800c1b:	0f 45 c8             	cmovne %eax,%ecx
  800c1e:	89 c8                	mov    %ecx,%eax
  800c20:	5b                   	pop    %ebx
  800c21:	5e                   	pop    %esi
  800c22:	5f                   	pop    %edi
  800c23:	5d                   	pop    %ebp
  800c24:	c3                   	ret
  800c25:	66 90                	xchg   %ax,%ax
  800c27:	66 90                	xchg   %ax,%ax
  800c29:	66 90                	xchg   %ax,%ax
  800c2b:	66 90                	xchg   %ax,%ax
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
