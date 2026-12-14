
obj/user/faultregs:     formato del fichero elf32-i386


Desensamblado de la sección .text:

00800020 <_start>:
  800020:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
  800026:	75 04                	jne    80002c <args_exist>
  800028:	6a 00                	push   $0x0
  80002a:	6a 00                	push   $0x0

0080002c <args_exist>:
  80002c:	e8 b0 05 00 00       	call   8005e1 <libmain>
  800031:	eb fe                	jmp    800031 <args_exist+0x5>

00800033 <check_regs>:
  800033:	55                   	push   %ebp
  800034:	89 e5                	mov    %esp,%ebp
  800036:	57                   	push   %edi
  800037:	56                   	push   %esi
  800038:	53                   	push   %ebx
  800039:	83 ec 0c             	sub    $0xc,%esp
  80003c:	89 c6                	mov    %eax,%esi
  80003e:	89 cb                	mov    %ecx,%ebx
  800040:	ff 75 08             	push   0x8(%ebp)
  800043:	52                   	push   %edx
  800044:	68 f1 14 80 00       	push   $0x8014f1
  800049:	68 c0 14 80 00       	push   $0x8014c0
  80004e:	e8 c5 06 00 00       	call   800718 <cprintf>
  800053:	ff 33                	push   (%ebx)
  800055:	ff 36                	push   (%esi)
  800057:	68 d0 14 80 00       	push   $0x8014d0
  80005c:	68 d4 14 80 00       	push   $0x8014d4
  800061:	e8 b2 06 00 00       	call   800718 <cprintf>
  800066:	83 c4 20             	add    $0x20,%esp
  800069:	8b 03                	mov    (%ebx),%eax
  80006b:	39 06                	cmp    %eax,(%esi)
  80006d:	0f 84 2e 02 00 00    	je     8002a1 <check_regs+0x26e>
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 e8 14 80 00       	push   $0x8014e8
  80007b:	e8 98 06 00 00       	call   800718 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
  800083:	bf 01 00 00 00       	mov    $0x1,%edi
  800088:	ff 73 04             	push   0x4(%ebx)
  80008b:	ff 76 04             	push   0x4(%esi)
  80008e:	68 f2 14 80 00       	push   $0x8014f2
  800093:	68 d4 14 80 00       	push   $0x8014d4
  800098:	e8 7b 06 00 00       	call   800718 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
  8000a0:	8b 43 04             	mov    0x4(%ebx),%eax
  8000a3:	39 46 04             	cmp    %eax,0x4(%esi)
  8000a6:	0f 84 0f 02 00 00    	je     8002bb <check_regs+0x288>
  8000ac:	83 ec 0c             	sub    $0xc,%esp
  8000af:	68 e8 14 80 00       	push   $0x8014e8
  8000b4:	e8 5f 06 00 00       	call   800718 <cprintf>
  8000b9:	83 c4 10             	add    $0x10,%esp
  8000bc:	bf 01 00 00 00       	mov    $0x1,%edi
  8000c1:	ff 73 08             	push   0x8(%ebx)
  8000c4:	ff 76 08             	push   0x8(%esi)
  8000c7:	68 f6 14 80 00       	push   $0x8014f6
  8000cc:	68 d4 14 80 00       	push   $0x8014d4
  8000d1:	e8 42 06 00 00       	call   800718 <cprintf>
  8000d6:	83 c4 10             	add    $0x10,%esp
  8000d9:	8b 43 08             	mov    0x8(%ebx),%eax
  8000dc:	39 46 08             	cmp    %eax,0x8(%esi)
  8000df:	0f 84 eb 01 00 00    	je     8002d0 <check_regs+0x29d>
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 e8 14 80 00       	push   $0x8014e8
  8000ed:	e8 26 06 00 00       	call   800718 <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
  8000f5:	bf 01 00 00 00       	mov    $0x1,%edi
  8000fa:	ff 73 10             	push   0x10(%ebx)
  8000fd:	ff 76 10             	push   0x10(%esi)
  800100:	68 fa 14 80 00       	push   $0x8014fa
  800105:	68 d4 14 80 00       	push   $0x8014d4
  80010a:	e8 09 06 00 00       	call   800718 <cprintf>
  80010f:	83 c4 10             	add    $0x10,%esp
  800112:	8b 43 10             	mov    0x10(%ebx),%eax
  800115:	39 46 10             	cmp    %eax,0x10(%esi)
  800118:	0f 84 c7 01 00 00    	je     8002e5 <check_regs+0x2b2>
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	68 e8 14 80 00       	push   $0x8014e8
  800126:	e8 ed 05 00 00       	call   800718 <cprintf>
  80012b:	83 c4 10             	add    $0x10,%esp
  80012e:	bf 01 00 00 00       	mov    $0x1,%edi
  800133:	ff 73 14             	push   0x14(%ebx)
  800136:	ff 76 14             	push   0x14(%esi)
  800139:	68 fe 14 80 00       	push   $0x8014fe
  80013e:	68 d4 14 80 00       	push   $0x8014d4
  800143:	e8 d0 05 00 00       	call   800718 <cprintf>
  800148:	83 c4 10             	add    $0x10,%esp
  80014b:	8b 43 14             	mov    0x14(%ebx),%eax
  80014e:	39 46 14             	cmp    %eax,0x14(%esi)
  800151:	0f 84 a3 01 00 00    	je     8002fa <check_regs+0x2c7>
  800157:	83 ec 0c             	sub    $0xc,%esp
  80015a:	68 e8 14 80 00       	push   $0x8014e8
  80015f:	e8 b4 05 00 00       	call   800718 <cprintf>
  800164:	83 c4 10             	add    $0x10,%esp
  800167:	bf 01 00 00 00       	mov    $0x1,%edi
  80016c:	ff 73 18             	push   0x18(%ebx)
  80016f:	ff 76 18             	push   0x18(%esi)
  800172:	68 02 15 80 00       	push   $0x801502
  800177:	68 d4 14 80 00       	push   $0x8014d4
  80017c:	e8 97 05 00 00       	call   800718 <cprintf>
  800181:	83 c4 10             	add    $0x10,%esp
  800184:	8b 43 18             	mov    0x18(%ebx),%eax
  800187:	39 46 18             	cmp    %eax,0x18(%esi)
  80018a:	0f 84 7f 01 00 00    	je     80030f <check_regs+0x2dc>
  800190:	83 ec 0c             	sub    $0xc,%esp
  800193:	68 e8 14 80 00       	push   $0x8014e8
  800198:	e8 7b 05 00 00       	call   800718 <cprintf>
  80019d:	83 c4 10             	add    $0x10,%esp
  8001a0:	bf 01 00 00 00       	mov    $0x1,%edi
  8001a5:	ff 73 1c             	push   0x1c(%ebx)
  8001a8:	ff 76 1c             	push   0x1c(%esi)
  8001ab:	68 06 15 80 00       	push   $0x801506
  8001b0:	68 d4 14 80 00       	push   $0x8014d4
  8001b5:	e8 5e 05 00 00       	call   800718 <cprintf>
  8001ba:	83 c4 10             	add    $0x10,%esp
  8001bd:	8b 43 1c             	mov    0x1c(%ebx),%eax
  8001c0:	39 46 1c             	cmp    %eax,0x1c(%esi)
  8001c3:	0f 84 5b 01 00 00    	je     800324 <check_regs+0x2f1>
  8001c9:	83 ec 0c             	sub    $0xc,%esp
  8001cc:	68 e8 14 80 00       	push   $0x8014e8
  8001d1:	e8 42 05 00 00       	call   800718 <cprintf>
  8001d6:	83 c4 10             	add    $0x10,%esp
  8001d9:	bf 01 00 00 00       	mov    $0x1,%edi
  8001de:	ff 73 20             	push   0x20(%ebx)
  8001e1:	ff 76 20             	push   0x20(%esi)
  8001e4:	68 0a 15 80 00       	push   $0x80150a
  8001e9:	68 d4 14 80 00       	push   $0x8014d4
  8001ee:	e8 25 05 00 00       	call   800718 <cprintf>
  8001f3:	83 c4 10             	add    $0x10,%esp
  8001f6:	8b 43 20             	mov    0x20(%ebx),%eax
  8001f9:	39 46 20             	cmp    %eax,0x20(%esi)
  8001fc:	0f 84 37 01 00 00    	je     800339 <check_regs+0x306>
  800202:	83 ec 0c             	sub    $0xc,%esp
  800205:	68 e8 14 80 00       	push   $0x8014e8
  80020a:	e8 09 05 00 00       	call   800718 <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	bf 01 00 00 00       	mov    $0x1,%edi
  800217:	ff 73 24             	push   0x24(%ebx)
  80021a:	ff 76 24             	push   0x24(%esi)
  80021d:	68 0e 15 80 00       	push   $0x80150e
  800222:	68 d4 14 80 00       	push   $0x8014d4
  800227:	e8 ec 04 00 00       	call   800718 <cprintf>
  80022c:	83 c4 10             	add    $0x10,%esp
  80022f:	8b 43 24             	mov    0x24(%ebx),%eax
  800232:	39 46 24             	cmp    %eax,0x24(%esi)
  800235:	0f 84 13 01 00 00    	je     80034e <check_regs+0x31b>
  80023b:	83 ec 0c             	sub    $0xc,%esp
  80023e:	68 e8 14 80 00       	push   $0x8014e8
  800243:	e8 d0 04 00 00       	call   800718 <cprintf>
  800248:	ff 73 28             	push   0x28(%ebx)
  80024b:	ff 76 28             	push   0x28(%esi)
  80024e:	68 15 15 80 00       	push   $0x801515
  800253:	68 d4 14 80 00       	push   $0x8014d4
  800258:	e8 bb 04 00 00       	call   800718 <cprintf>
  80025d:	83 c4 20             	add    $0x20,%esp
  800260:	8b 43 28             	mov    0x28(%ebx),%eax
  800263:	39 46 28             	cmp    %eax,0x28(%esi)
  800266:	0f 84 53 01 00 00    	je     8003bf <check_regs+0x38c>
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	68 e8 14 80 00       	push   $0x8014e8
  800274:	e8 9f 04 00 00       	call   800718 <cprintf>
  800279:	83 c4 08             	add    $0x8,%esp
  80027c:	ff 75 0c             	push   0xc(%ebp)
  80027f:	68 19 15 80 00       	push   $0x801519
  800284:	e8 8f 04 00 00       	call   800718 <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	68 e8 14 80 00       	push   $0x8014e8
  800294:	e8 7f 04 00 00       	call   800718 <cprintf>
  800299:	83 c4 10             	add    $0x10,%esp
  80029c:	e9 16 01 00 00       	jmp    8003b7 <check_regs+0x384>
  8002a1:	83 ec 0c             	sub    $0xc,%esp
  8002a4:	68 e4 14 80 00       	push   $0x8014e4
  8002a9:	e8 6a 04 00 00       	call   800718 <cprintf>
  8002ae:	83 c4 10             	add    $0x10,%esp
  8002b1:	bf 00 00 00 00       	mov    $0x0,%edi
  8002b6:	e9 cd fd ff ff       	jmp    800088 <check_regs+0x55>
  8002bb:	83 ec 0c             	sub    $0xc,%esp
  8002be:	68 e4 14 80 00       	push   $0x8014e4
  8002c3:	e8 50 04 00 00       	call   800718 <cprintf>
  8002c8:	83 c4 10             	add    $0x10,%esp
  8002cb:	e9 f1 fd ff ff       	jmp    8000c1 <check_regs+0x8e>
  8002d0:	83 ec 0c             	sub    $0xc,%esp
  8002d3:	68 e4 14 80 00       	push   $0x8014e4
  8002d8:	e8 3b 04 00 00       	call   800718 <cprintf>
  8002dd:	83 c4 10             	add    $0x10,%esp
  8002e0:	e9 15 fe ff ff       	jmp    8000fa <check_regs+0xc7>
  8002e5:	83 ec 0c             	sub    $0xc,%esp
  8002e8:	68 e4 14 80 00       	push   $0x8014e4
  8002ed:	e8 26 04 00 00       	call   800718 <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
  8002f5:	e9 39 fe ff ff       	jmp    800133 <check_regs+0x100>
  8002fa:	83 ec 0c             	sub    $0xc,%esp
  8002fd:	68 e4 14 80 00       	push   $0x8014e4
  800302:	e8 11 04 00 00       	call   800718 <cprintf>
  800307:	83 c4 10             	add    $0x10,%esp
  80030a:	e9 5d fe ff ff       	jmp    80016c <check_regs+0x139>
  80030f:	83 ec 0c             	sub    $0xc,%esp
  800312:	68 e4 14 80 00       	push   $0x8014e4
  800317:	e8 fc 03 00 00       	call   800718 <cprintf>
  80031c:	83 c4 10             	add    $0x10,%esp
  80031f:	e9 81 fe ff ff       	jmp    8001a5 <check_regs+0x172>
  800324:	83 ec 0c             	sub    $0xc,%esp
  800327:	68 e4 14 80 00       	push   $0x8014e4
  80032c:	e8 e7 03 00 00       	call   800718 <cprintf>
  800331:	83 c4 10             	add    $0x10,%esp
  800334:	e9 a5 fe ff ff       	jmp    8001de <check_regs+0x1ab>
  800339:	83 ec 0c             	sub    $0xc,%esp
  80033c:	68 e4 14 80 00       	push   $0x8014e4
  800341:	e8 d2 03 00 00       	call   800718 <cprintf>
  800346:	83 c4 10             	add    $0x10,%esp
  800349:	e9 c9 fe ff ff       	jmp    800217 <check_regs+0x1e4>
  80034e:	83 ec 0c             	sub    $0xc,%esp
  800351:	68 e4 14 80 00       	push   $0x8014e4
  800356:	e8 bd 03 00 00       	call   800718 <cprintf>
  80035b:	ff 73 28             	push   0x28(%ebx)
  80035e:	ff 76 28             	push   0x28(%esi)
  800361:	68 15 15 80 00       	push   $0x801515
  800366:	68 d4 14 80 00       	push   $0x8014d4
  80036b:	e8 a8 03 00 00       	call   800718 <cprintf>
  800370:	83 c4 20             	add    $0x20,%esp
  800373:	8b 43 28             	mov    0x28(%ebx),%eax
  800376:	39 46 28             	cmp    %eax,0x28(%esi)
  800379:	0f 85 ed fe ff ff    	jne    80026c <check_regs+0x239>
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 e4 14 80 00       	push   $0x8014e4
  800387:	e8 8c 03 00 00       	call   800718 <cprintf>
  80038c:	83 c4 08             	add    $0x8,%esp
  80038f:	ff 75 0c             	push   0xc(%ebp)
  800392:	68 19 15 80 00       	push   $0x801519
  800397:	e8 7c 03 00 00       	call   800718 <cprintf>
  80039c:	83 c4 10             	add    $0x10,%esp
  80039f:	85 ff                	test   %edi,%edi
  8003a1:	0f 85 e5 fe ff ff    	jne    80028c <check_regs+0x259>
  8003a7:	83 ec 0c             	sub    $0xc,%esp
  8003aa:	68 e4 14 80 00       	push   $0x8014e4
  8003af:	e8 64 03 00 00       	call   800718 <cprintf>
  8003b4:	83 c4 10             	add    $0x10,%esp
  8003b7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ba:	5b                   	pop    %ebx
  8003bb:	5e                   	pop    %esi
  8003bc:	5f                   	pop    %edi
  8003bd:	5d                   	pop    %ebp
  8003be:	c3                   	ret
  8003bf:	83 ec 0c             	sub    $0xc,%esp
  8003c2:	68 e4 14 80 00       	push   $0x8014e4
  8003c7:	e8 4c 03 00 00       	call   800718 <cprintf>
  8003cc:	83 c4 08             	add    $0x8,%esp
  8003cf:	ff 75 0c             	push   0xc(%ebp)
  8003d2:	68 19 15 80 00       	push   $0x801519
  8003d7:	e8 3c 03 00 00       	call   800718 <cprintf>
  8003dc:	83 c4 10             	add    $0x10,%esp
  8003df:	e9 a8 fe ff ff       	jmp    80028c <check_regs+0x259>

008003e4 <pgfault>:
  8003e4:	55                   	push   %ebp
  8003e5:	89 e5                	mov    %esp,%ebp
  8003e7:	83 ec 08             	sub    $0x8,%esp
  8003ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ed:	8b 10                	mov    (%eax),%edx
  8003ef:	81 fa 00 00 40 00    	cmp    $0x400000,%edx
  8003f5:	0f 85 a3 00 00 00    	jne    80049e <pgfault+0xba>
  8003fb:	8b 50 08             	mov    0x8(%eax),%edx
  8003fe:	89 15 60 20 80 00    	mov    %edx,0x802060
  800404:	8b 50 0c             	mov    0xc(%eax),%edx
  800407:	89 15 64 20 80 00    	mov    %edx,0x802064
  80040d:	8b 50 10             	mov    0x10(%eax),%edx
  800410:	89 15 68 20 80 00    	mov    %edx,0x802068
  800416:	8b 50 14             	mov    0x14(%eax),%edx
  800419:	89 15 6c 20 80 00    	mov    %edx,0x80206c
  80041f:	8b 50 18             	mov    0x18(%eax),%edx
  800422:	89 15 70 20 80 00    	mov    %edx,0x802070
  800428:	8b 50 1c             	mov    0x1c(%eax),%edx
  80042b:	89 15 74 20 80 00    	mov    %edx,0x802074
  800431:	8b 50 20             	mov    0x20(%eax),%edx
  800434:	89 15 78 20 80 00    	mov    %edx,0x802078
  80043a:	8b 50 24             	mov    0x24(%eax),%edx
  80043d:	89 15 7c 20 80 00    	mov    %edx,0x80207c
  800443:	8b 50 28             	mov    0x28(%eax),%edx
  800446:	89 15 80 20 80 00    	mov    %edx,0x802080
  80044c:	8b 50 2c             	mov    0x2c(%eax),%edx
  80044f:	81 e2 ff ff fe ff    	and    $0xfffeffff,%edx
  800455:	89 15 84 20 80 00    	mov    %edx,0x802084
  80045b:	8b 40 30             	mov    0x30(%eax),%eax
  80045e:	a3 88 20 80 00       	mov    %eax,0x802088
  800463:	83 ec 08             	sub    $0x8,%esp
  800466:	68 3f 15 80 00       	push   $0x80153f
  80046b:	68 4d 15 80 00       	push   $0x80154d
  800470:	b9 60 20 80 00       	mov    $0x802060,%ecx
  800475:	ba 38 15 80 00       	mov    $0x801538,%edx
  80047a:	b8 a0 20 80 00       	mov    $0x8020a0,%eax
  80047f:	e8 af fb ff ff       	call   800033 <check_regs>
  800484:	83 c4 0c             	add    $0xc,%esp
  800487:	6a 07                	push   $0x7
  800489:	68 00 00 40 00       	push   $0x400000
  80048e:	6a 00                	push   $0x0
  800490:	e8 fc 0b 00 00       	call   801091 <sys_page_alloc>
  800495:	83 c4 10             	add    $0x10,%esp
  800498:	85 c0                	test   %eax,%eax
  80049a:	78 1a                	js     8004b6 <pgfault+0xd2>
  80049c:	c9                   	leave
  80049d:	c3                   	ret
  80049e:	83 ec 0c             	sub    $0xc,%esp
  8004a1:	ff 70 28             	push   0x28(%eax)
  8004a4:	52                   	push   %edx
  8004a5:	68 6c 16 80 00       	push   $0x80166c
  8004aa:	6a 52                	push   $0x52
  8004ac:	68 27 15 80 00       	push   $0x801527
  8004b1:	e8 87 01 00 00       	call   80063d <_panic>
  8004b6:	50                   	push   %eax
  8004b7:	68 54 15 80 00       	push   $0x801554
  8004bc:	6a 5f                	push   $0x5f
  8004be:	68 27 15 80 00       	push   $0x801527
  8004c3:	e8 75 01 00 00       	call   80063d <_panic>

008004c8 <umain>:
  8004c8:	55                   	push   %ebp
  8004c9:	89 e5                	mov    %esp,%ebp
  8004cb:	83 ec 14             	sub    $0x14,%esp
  8004ce:	68 e4 03 80 00       	push   $0x8003e4
  8004d3:	e8 f8 0c 00 00       	call   8011d0 <set_pgfault_handler>
  8004d8:	50                   	push   %eax
  8004d9:	9c                   	pushf
  8004da:	58                   	pop    %eax
  8004db:	0d d5 08 00 00       	or     $0x8d5,%eax
  8004e0:	50                   	push   %eax
  8004e1:	9d                   	popf
  8004e2:	a3 c4 20 80 00       	mov    %eax,0x8020c4
  8004e7:	8d 05 22 05 80 00    	lea    0x800522,%eax
  8004ed:	a3 c0 20 80 00       	mov    %eax,0x8020c0
  8004f2:	58                   	pop    %eax
  8004f3:	89 3d a0 20 80 00    	mov    %edi,0x8020a0
  8004f9:	89 35 a4 20 80 00    	mov    %esi,0x8020a4
  8004ff:	89 2d a8 20 80 00    	mov    %ebp,0x8020a8
  800505:	89 1d b0 20 80 00    	mov    %ebx,0x8020b0
  80050b:	89 15 b4 20 80 00    	mov    %edx,0x8020b4
  800511:	89 0d b8 20 80 00    	mov    %ecx,0x8020b8
  800517:	a3 bc 20 80 00       	mov    %eax,0x8020bc
  80051c:	89 25 c8 20 80 00    	mov    %esp,0x8020c8
  800522:	c7 05 00 00 40 00 2a 	movl   $0x2a,0x400000
  800529:	00 00 00 
  80052c:	89 3d 20 20 80 00    	mov    %edi,0x802020
  800532:	89 35 24 20 80 00    	mov    %esi,0x802024
  800538:	89 2d 28 20 80 00    	mov    %ebp,0x802028
  80053e:	89 1d 30 20 80 00    	mov    %ebx,0x802030
  800544:	89 15 34 20 80 00    	mov    %edx,0x802034
  80054a:	89 0d 38 20 80 00    	mov    %ecx,0x802038
  800550:	a3 3c 20 80 00       	mov    %eax,0x80203c
  800555:	89 25 48 20 80 00    	mov    %esp,0x802048
  80055b:	8b 3d a0 20 80 00    	mov    0x8020a0,%edi
  800561:	8b 35 a4 20 80 00    	mov    0x8020a4,%esi
  800567:	8b 2d a8 20 80 00    	mov    0x8020a8,%ebp
  80056d:	8b 1d b0 20 80 00    	mov    0x8020b0,%ebx
  800573:	8b 15 b4 20 80 00    	mov    0x8020b4,%edx
  800579:	8b 0d b8 20 80 00    	mov    0x8020b8,%ecx
  80057f:	a1 bc 20 80 00       	mov    0x8020bc,%eax
  800584:	8b 25 c8 20 80 00    	mov    0x8020c8,%esp
  80058a:	50                   	push   %eax
  80058b:	9c                   	pushf
  80058c:	58                   	pop    %eax
  80058d:	a3 44 20 80 00       	mov    %eax,0x802044
  800592:	58                   	pop    %eax
  800593:	83 c4 10             	add    $0x10,%esp
  800596:	83 3d 00 00 40 00 2a 	cmpl   $0x2a,0x400000
  80059d:	75 30                	jne    8005cf <umain+0x107>
  80059f:	a1 c0 20 80 00       	mov    0x8020c0,%eax
  8005a4:	a3 40 20 80 00       	mov    %eax,0x802040
  8005a9:	83 ec 08             	sub    $0x8,%esp
  8005ac:	68 67 15 80 00       	push   $0x801567
  8005b1:	68 78 15 80 00       	push   $0x801578
  8005b6:	b9 20 20 80 00       	mov    $0x802020,%ecx
  8005bb:	ba 38 15 80 00       	mov    $0x801538,%edx
  8005c0:	b8 a0 20 80 00       	mov    $0x8020a0,%eax
  8005c5:	e8 69 fa ff ff       	call   800033 <check_regs>
  8005ca:	83 c4 10             	add    $0x10,%esp
  8005cd:	c9                   	leave
  8005ce:	c3                   	ret
  8005cf:	83 ec 0c             	sub    $0xc,%esp
  8005d2:	68 a0 16 80 00       	push   $0x8016a0
  8005d7:	e8 3c 01 00 00       	call   800718 <cprintf>
  8005dc:	83 c4 10             	add    $0x10,%esp
  8005df:	eb be                	jmp    80059f <umain+0xd7>

008005e1 <libmain>:
  8005e1:	55                   	push   %ebp
  8005e2:	89 e5                	mov    %esp,%ebp
  8005e4:	56                   	push   %esi
  8005e5:	53                   	push   %ebx
  8005e6:	8b 5d 08             	mov    0x8(%ebp),%ebx
  8005e9:	8b 75 0c             	mov    0xc(%ebp),%esi
  8005ec:	e8 55 0a 00 00       	call   801046 <sys_getenvid>
  8005f1:	85 c0                	test   %eax,%eax
  8005f3:	78 12                	js     800607 <libmain+0x26>
  8005f5:	25 ff 03 00 00       	and    $0x3ff,%eax
  8005fa:	c1 e0 07             	shl    $0x7,%eax
  8005fd:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800602:	a3 cc 20 80 00       	mov    %eax,0x8020cc
  800607:	85 db                	test   %ebx,%ebx
  800609:	7e 07                	jle    800612 <libmain+0x31>
  80060b:	8b 06                	mov    (%esi),%eax
  80060d:	a3 00 20 80 00       	mov    %eax,0x802000
  800612:	83 ec 08             	sub    $0x8,%esp
  800615:	56                   	push   %esi
  800616:	53                   	push   %ebx
  800617:	e8 ac fe ff ff       	call   8004c8 <umain>
  80061c:	e8 0a 00 00 00       	call   80062b <exit>
  800621:	83 c4 10             	add    $0x10,%esp
  800624:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800627:	5b                   	pop    %ebx
  800628:	5e                   	pop    %esi
  800629:	5d                   	pop    %ebp
  80062a:	c3                   	ret

0080062b <exit>:
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	83 ec 14             	sub    $0x14,%esp
  800631:	6a 00                	push   $0x0
  800633:	e8 ec 09 00 00       	call   801024 <sys_env_destroy>
  800638:	83 c4 10             	add    $0x10,%esp
  80063b:	c9                   	leave
  80063c:	c3                   	ret

0080063d <_panic>:
  80063d:	55                   	push   %ebp
  80063e:	89 e5                	mov    %esp,%ebp
  800640:	56                   	push   %esi
  800641:	53                   	push   %ebx
  800642:	8d 5d 14             	lea    0x14(%ebp),%ebx
  800645:	8b 35 00 20 80 00    	mov    0x802000,%esi
  80064b:	e8 f6 09 00 00       	call   801046 <sys_getenvid>
  800650:	83 ec 0c             	sub    $0xc,%esp
  800653:	ff 75 0c             	push   0xc(%ebp)
  800656:	ff 75 08             	push   0x8(%ebp)
  800659:	56                   	push   %esi
  80065a:	50                   	push   %eax
  80065b:	68 c0 16 80 00       	push   $0x8016c0
  800660:	e8 b3 00 00 00       	call   800718 <cprintf>
  800665:	83 c4 18             	add    $0x18,%esp
  800668:	53                   	push   %ebx
  800669:	ff 75 10             	push   0x10(%ebp)
  80066c:	e8 56 00 00 00       	call   8006c7 <vcprintf>
  800671:	c7 04 24 f0 14 80 00 	movl   $0x8014f0,(%esp)
  800678:	e8 9b 00 00 00       	call   800718 <cprintf>
  80067d:	83 c4 10             	add    $0x10,%esp
  800680:	cc                   	int3
  800681:	eb fd                	jmp    800680 <_panic+0x43>

00800683 <putch>:
  800683:	55                   	push   %ebp
  800684:	89 e5                	mov    %esp,%ebp
  800686:	53                   	push   %ebx
  800687:	83 ec 04             	sub    $0x4,%esp
  80068a:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  80068d:	8b 13                	mov    (%ebx),%edx
  80068f:	8d 42 01             	lea    0x1(%edx),%eax
  800692:	89 03                	mov    %eax,(%ebx)
  800694:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800697:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
  80069b:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006a0:	74 09                	je     8006ab <putch+0x28>
  8006a2:	83 43 04 01          	addl   $0x1,0x4(%ebx)
  8006a6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006a9:	c9                   	leave
  8006aa:	c3                   	ret
  8006ab:	83 ec 08             	sub    $0x8,%esp
  8006ae:	68 ff 00 00 00       	push   $0xff
  8006b3:	8d 43 08             	lea    0x8(%ebx),%eax
  8006b6:	50                   	push   %eax
  8006b7:	e8 1e 09 00 00       	call   800fda <sys_cputs>
  8006bc:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  8006c2:	83 c4 10             	add    $0x10,%esp
  8006c5:	eb db                	jmp    8006a2 <putch+0x1f>

008006c7 <vcprintf>:
  8006c7:	55                   	push   %ebp
  8006c8:	89 e5                	mov    %esp,%ebp
  8006ca:	81 ec 18 01 00 00    	sub    $0x118,%esp
  8006d0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006d7:	00 00 00 
  8006da:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006e1:	00 00 00 
  8006e4:	ff 75 0c             	push   0xc(%ebp)
  8006e7:	ff 75 08             	push   0x8(%ebp)
  8006ea:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006f0:	50                   	push   %eax
  8006f1:	68 83 06 80 00       	push   $0x800683
  8006f6:	e8 74 01 00 00       	call   80086f <vprintfmt>
  8006fb:	83 c4 08             	add    $0x8,%esp
  8006fe:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
  800704:	8d 85 f8 fe ff ff    	lea    -0x108(%ebp),%eax
  80070a:	50                   	push   %eax
  80070b:	e8 ca 08 00 00       	call   800fda <sys_cputs>
  800710:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
  800716:	c9                   	leave
  800717:	c3                   	ret

00800718 <cprintf>:
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	83 ec 10             	sub    $0x10,%esp
  80071e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800721:	50                   	push   %eax
  800722:	ff 75 08             	push   0x8(%ebp)
  800725:	e8 9d ff ff ff       	call   8006c7 <vcprintf>
  80072a:	c9                   	leave
  80072b:	c3                   	ret

0080072c <printnum>:
  80072c:	55                   	push   %ebp
  80072d:	89 e5                	mov    %esp,%ebp
  80072f:	57                   	push   %edi
  800730:	56                   	push   %esi
  800731:	53                   	push   %ebx
  800732:	83 ec 1c             	sub    $0x1c,%esp
  800735:	89 c7                	mov    %eax,%edi
  800737:	89 d6                	mov    %edx,%esi
  800739:	8b 45 08             	mov    0x8(%ebp),%eax
  80073c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80073f:	89 d1                	mov    %edx,%ecx
  800741:	89 c2                	mov    %eax,%edx
  800743:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800746:	89 4d dc             	mov    %ecx,-0x24(%ebp)
  800749:	8b 45 10             	mov    0x10(%ebp),%eax
  80074c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80074f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800752:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800759:	39 c2                	cmp    %eax,%edx
  80075b:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
  80075e:	72 3e                	jb     80079e <printnum+0x72>
  800760:	83 ec 0c             	sub    $0xc,%esp
  800763:	ff 75 18             	push   0x18(%ebp)
  800766:	83 eb 01             	sub    $0x1,%ebx
  800769:	53                   	push   %ebx
  80076a:	50                   	push   %eax
  80076b:	83 ec 08             	sub    $0x8,%esp
  80076e:	ff 75 e4             	push   -0x1c(%ebp)
  800771:	ff 75 e0             	push   -0x20(%ebp)
  800774:	ff 75 dc             	push   -0x24(%ebp)
  800777:	ff 75 d8             	push   -0x28(%ebp)
  80077a:	e8 c1 0a 00 00       	call   801240 <__udivdi3>
  80077f:	83 c4 18             	add    $0x18,%esp
  800782:	52                   	push   %edx
  800783:	50                   	push   %eax
  800784:	89 f2                	mov    %esi,%edx
  800786:	89 f8                	mov    %edi,%eax
  800788:	e8 9f ff ff ff       	call   80072c <printnum>
  80078d:	83 c4 20             	add    $0x20,%esp
  800790:	eb 13                	jmp    8007a5 <printnum+0x79>
  800792:	83 ec 08             	sub    $0x8,%esp
  800795:	56                   	push   %esi
  800796:	ff 75 18             	push   0x18(%ebp)
  800799:	ff d7                	call   *%edi
  80079b:	83 c4 10             	add    $0x10,%esp
  80079e:	83 eb 01             	sub    $0x1,%ebx
  8007a1:	85 db                	test   %ebx,%ebx
  8007a3:	7f ed                	jg     800792 <printnum+0x66>
  8007a5:	83 ec 08             	sub    $0x8,%esp
  8007a8:	56                   	push   %esi
  8007a9:	83 ec 04             	sub    $0x4,%esp
  8007ac:	ff 75 e4             	push   -0x1c(%ebp)
  8007af:	ff 75 e0             	push   -0x20(%ebp)
  8007b2:	ff 75 dc             	push   -0x24(%ebp)
  8007b5:	ff 75 d8             	push   -0x28(%ebp)
  8007b8:	e8 b3 0b 00 00       	call   801370 <__umoddi3>
  8007bd:	83 c4 14             	add    $0x14,%esp
  8007c0:	0f be 80 88 15 80 00 	movsbl 0x801588(%eax),%eax
  8007c7:	50                   	push   %eax
  8007c8:	ff d7                	call   *%edi
  8007ca:	83 c4 10             	add    $0x10,%esp
  8007cd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8007d0:	5b                   	pop    %ebx
  8007d1:	5e                   	pop    %esi
  8007d2:	5f                   	pop    %edi
  8007d3:	5d                   	pop    %ebp
  8007d4:	c3                   	ret

008007d5 <getuint>:
  8007d5:	83 fa 01             	cmp    $0x1,%edx
  8007d8:	7f 13                	jg     8007ed <getuint+0x18>
  8007da:	85 d2                	test   %edx,%edx
  8007dc:	74 1c                	je     8007fa <getuint+0x25>
  8007de:	8b 10                	mov    (%eax),%edx
  8007e0:	8d 4a 04             	lea    0x4(%edx),%ecx
  8007e3:	89 08                	mov    %ecx,(%eax)
  8007e5:	8b 02                	mov    (%edx),%eax
  8007e7:	ba 00 00 00 00       	mov    $0x0,%edx
  8007ec:	c3                   	ret
  8007ed:	8b 10                	mov    (%eax),%edx
  8007ef:	8d 4a 08             	lea    0x8(%edx),%ecx
  8007f2:	89 08                	mov    %ecx,(%eax)
  8007f4:	8b 02                	mov    (%edx),%eax
  8007f6:	8b 52 04             	mov    0x4(%edx),%edx
  8007f9:	c3                   	ret
  8007fa:	8b 10                	mov    (%eax),%edx
  8007fc:	8d 4a 04             	lea    0x4(%edx),%ecx
  8007ff:	89 08                	mov    %ecx,(%eax)
  800801:	8b 02                	mov    (%edx),%eax
  800803:	ba 00 00 00 00       	mov    $0x0,%edx
  800808:	c3                   	ret

00800809 <getint>:
  800809:	83 fa 01             	cmp    $0x1,%edx
  80080c:	7f 0f                	jg     80081d <getint+0x14>
  80080e:	85 d2                	test   %edx,%edx
  800810:	74 18                	je     80082a <getint+0x21>
  800812:	8b 10                	mov    (%eax),%edx
  800814:	8d 4a 04             	lea    0x4(%edx),%ecx
  800817:	89 08                	mov    %ecx,(%eax)
  800819:	8b 02                	mov    (%edx),%eax
  80081b:	99                   	cltd
  80081c:	c3                   	ret
  80081d:	8b 10                	mov    (%eax),%edx
  80081f:	8d 4a 08             	lea    0x8(%edx),%ecx
  800822:	89 08                	mov    %ecx,(%eax)
  800824:	8b 02                	mov    (%edx),%eax
  800826:	8b 52 04             	mov    0x4(%edx),%edx
  800829:	c3                   	ret
  80082a:	8b 10                	mov    (%eax),%edx
  80082c:	8d 4a 04             	lea    0x4(%edx),%ecx
  80082f:	89 08                	mov    %ecx,(%eax)
  800831:	8b 02                	mov    (%edx),%eax
  800833:	99                   	cltd
  800834:	c3                   	ret

00800835 <sprintputch>:
  800835:	55                   	push   %ebp
  800836:	89 e5                	mov    %esp,%ebp
  800838:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083b:	83 40 08 01          	addl   $0x1,0x8(%eax)
  80083f:	8b 10                	mov    (%eax),%edx
  800841:	3b 50 04             	cmp    0x4(%eax),%edx
  800844:	73 0a                	jae    800850 <sprintputch+0x1b>
  800846:	8d 4a 01             	lea    0x1(%edx),%ecx
  800849:	89 08                	mov    %ecx,(%eax)
  80084b:	8b 45 08             	mov    0x8(%ebp),%eax
  80084e:	88 02                	mov    %al,(%edx)
  800850:	5d                   	pop    %ebp
  800851:	c3                   	ret

00800852 <printfmt>:
  800852:	55                   	push   %ebp
  800853:	89 e5                	mov    %esp,%ebp
  800855:	83 ec 08             	sub    $0x8,%esp
  800858:	8d 45 14             	lea    0x14(%ebp),%eax
  80085b:	50                   	push   %eax
  80085c:	ff 75 10             	push   0x10(%ebp)
  80085f:	ff 75 0c             	push   0xc(%ebp)
  800862:	ff 75 08             	push   0x8(%ebp)
  800865:	e8 05 00 00 00       	call   80086f <vprintfmt>
  80086a:	83 c4 10             	add    $0x10,%esp
  80086d:	c9                   	leave
  80086e:	c3                   	ret

0080086f <vprintfmt>:
  80086f:	55                   	push   %ebp
  800870:	89 e5                	mov    %esp,%ebp
  800872:	57                   	push   %edi
  800873:	56                   	push   %esi
  800874:	53                   	push   %ebx
  800875:	83 ec 2c             	sub    $0x2c,%esp
  800878:	8b 5d 08             	mov    0x8(%ebp),%ebx
  80087b:	8b 75 0c             	mov    0xc(%ebp),%esi
  80087e:	8b 7d 10             	mov    0x10(%ebp),%edi
  800881:	eb 0a                	jmp    80088d <vprintfmt+0x1e>
  800883:	83 ec 08             	sub    $0x8,%esp
  800886:	56                   	push   %esi
  800887:	50                   	push   %eax
  800888:	ff d3                	call   *%ebx
  80088a:	83 c4 10             	add    $0x10,%esp
  80088d:	83 c7 01             	add    $0x1,%edi
  800890:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
  800894:	83 f8 25             	cmp    $0x25,%eax
  800897:	74 0c                	je     8008a5 <vprintfmt+0x36>
  800899:	85 c0                	test   %eax,%eax
  80089b:	75 e6                	jne    800883 <vprintfmt+0x14>
  80089d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8008a0:	5b                   	pop    %ebx
  8008a1:	5e                   	pop    %esi
  8008a2:	5f                   	pop    %edi
  8008a3:	5d                   	pop    %ebp
  8008a4:	c3                   	ret
  8008a5:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
  8008a9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  8008b0:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  8008b7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
  8008be:	b9 00 00 00 00       	mov    $0x0,%ecx
  8008c3:	8d 47 01             	lea    0x1(%edi),%eax
  8008c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008c9:	0f b6 17             	movzbl (%edi),%edx
  8008cc:	8d 42 dd             	lea    -0x23(%edx),%eax
  8008cf:	3c 55                	cmp    $0x55,%al
  8008d1:	0f 87 c3 02 00 00    	ja     800b9a <vprintfmt+0x32b>
  8008d7:	0f b6 c0             	movzbl %al,%eax
  8008da:	ff 24 85 00 17 80 00 	jmp    *0x801700(,%eax,4)
  8008e1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8008e4:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
  8008e8:	eb d9                	jmp    8008c3 <vprintfmt+0x54>
  8008ea:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8008ed:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
  8008f1:	eb d0                	jmp    8008c3 <vprintfmt+0x54>
  8008f3:	0f b6 d2             	movzbl %dl,%edx
  8008f6:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  8008f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8008fe:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  800901:	8d 04 80             	lea    (%eax,%eax,4),%eax
  800904:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
  800908:	0f be 17             	movsbl (%edi),%edx
  80090b:	8d 4a d0             	lea    -0x30(%edx),%ecx
  80090e:	83 f9 09             	cmp    $0x9,%ecx
  800911:	77 52                	ja     800965 <vprintfmt+0xf6>
  800913:	83 c7 01             	add    $0x1,%edi
  800916:	eb e9                	jmp    800901 <vprintfmt+0x92>
  800918:	8b 45 14             	mov    0x14(%ebp),%eax
  80091b:	8d 50 04             	lea    0x4(%eax),%edx
  80091e:	89 55 14             	mov    %edx,0x14(%ebp)
  800921:	8b 00                	mov    (%eax),%eax
  800923:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800926:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800929:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80092d:	79 94                	jns    8008c3 <vprintfmt+0x54>
  80092f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800932:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800935:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
  80093c:	eb 85                	jmp    8008c3 <vprintfmt+0x54>
  80093e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800941:	85 d2                	test   %edx,%edx
  800943:	b8 00 00 00 00       	mov    $0x0,%eax
  800948:	0f 49 c2             	cmovns %edx,%eax
  80094b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80094e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800951:	e9 6d ff ff ff       	jmp    8008c3 <vprintfmt+0x54>
  800956:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800959:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
  800960:	e9 5e ff ff ff       	jmp    8008c3 <vprintfmt+0x54>
  800965:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  800968:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80096b:	eb bc                	jmp    800929 <vprintfmt+0xba>
  80096d:	83 c1 01             	add    $0x1,%ecx
  800970:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800973:	e9 4b ff ff ff       	jmp    8008c3 <vprintfmt+0x54>
  800978:	8b 45 14             	mov    0x14(%ebp),%eax
  80097b:	8d 50 04             	lea    0x4(%eax),%edx
  80097e:	89 55 14             	mov    %edx,0x14(%ebp)
  800981:	83 ec 08             	sub    $0x8,%esp
  800984:	56                   	push   %esi
  800985:	ff 30                	push   (%eax)
  800987:	ff d3                	call   *%ebx
  800989:	83 c4 10             	add    $0x10,%esp
  80098c:	e9 a0 01 00 00       	jmp    800b31 <vprintfmt+0x2c2>
  800991:	8b 45 14             	mov    0x14(%ebp),%eax
  800994:	8d 50 04             	lea    0x4(%eax),%edx
  800997:	89 55 14             	mov    %edx,0x14(%ebp)
  80099a:	8b 10                	mov    (%eax),%edx
  80099c:	89 d0                	mov    %edx,%eax
  80099e:	f7 d8                	neg    %eax
  8009a0:	0f 48 c2             	cmovs  %edx,%eax
  8009a3:	83 f8 08             	cmp    $0x8,%eax
  8009a6:	7f 20                	jg     8009c8 <vprintfmt+0x159>
  8009a8:	8b 14 85 60 18 80 00 	mov    0x801860(,%eax,4),%edx
  8009af:	85 d2                	test   %edx,%edx
  8009b1:	74 15                	je     8009c8 <vprintfmt+0x159>
  8009b3:	52                   	push   %edx
  8009b4:	68 a9 15 80 00       	push   $0x8015a9
  8009b9:	56                   	push   %esi
  8009ba:	53                   	push   %ebx
  8009bb:	e8 92 fe ff ff       	call   800852 <printfmt>
  8009c0:	83 c4 10             	add    $0x10,%esp
  8009c3:	e9 69 01 00 00       	jmp    800b31 <vprintfmt+0x2c2>
  8009c8:	50                   	push   %eax
  8009c9:	68 a0 15 80 00       	push   $0x8015a0
  8009ce:	56                   	push   %esi
  8009cf:	53                   	push   %ebx
  8009d0:	e8 7d fe ff ff       	call   800852 <printfmt>
  8009d5:	83 c4 10             	add    $0x10,%esp
  8009d8:	e9 54 01 00 00       	jmp    800b31 <vprintfmt+0x2c2>
  8009dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e0:	8d 50 04             	lea    0x4(%eax),%edx
  8009e3:	89 55 14             	mov    %edx,0x14(%ebp)
  8009e6:	8b 08                	mov    (%eax),%ecx
  8009e8:	85 c9                	test   %ecx,%ecx
  8009ea:	b8 99 15 80 00       	mov    $0x801599,%eax
  8009ef:	0f 45 c1             	cmovne %ecx,%eax
  8009f2:	89 45 cc             	mov    %eax,-0x34(%ebp)
  8009f5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009f9:	7e 06                	jle    800a01 <vprintfmt+0x192>
  8009fb:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
  8009ff:	75 0b                	jne    800a0c <vprintfmt+0x19d>
  800a01:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  800a04:	8b 7d d0             	mov    -0x30(%ebp),%edi
  800a07:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800a0a:	eb 5c                	jmp    800a68 <vprintfmt+0x1f9>
  800a0c:	83 ec 08             	sub    $0x8,%esp
  800a0f:	ff 75 d0             	push   -0x30(%ebp)
  800a12:	ff 75 cc             	push   -0x34(%ebp)
  800a15:	e8 20 02 00 00       	call   800c3a <strnlen>
  800a1a:	89 c2                	mov    %eax,%edx
  800a1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a1f:	29 d0                	sub    %edx,%eax
  800a21:	83 c4 10             	add    $0x10,%esp
  800a24:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
  800a28:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a2b:	89 5d 08             	mov    %ebx,0x8(%ebp)
  800a2e:	89 c3                	mov    %eax,%ebx
  800a30:	eb 0e                	jmp    800a40 <vprintfmt+0x1d1>
  800a32:	83 ec 08             	sub    $0x8,%esp
  800a35:	56                   	push   %esi
  800a36:	57                   	push   %edi
  800a37:	ff 55 08             	call   *0x8(%ebp)
  800a3a:	83 eb 01             	sub    $0x1,%ebx
  800a3d:	83 c4 10             	add    $0x10,%esp
  800a40:	85 db                	test   %ebx,%ebx
  800a42:	7f ee                	jg     800a32 <vprintfmt+0x1c3>
  800a44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a47:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800a4a:	85 c0                	test   %eax,%eax
  800a4c:	ba 00 00 00 00       	mov    $0x0,%edx
  800a51:	0f 49 d0             	cmovns %eax,%edx
  800a54:	29 d0                	sub    %edx,%eax
  800a56:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800a59:	eb a6                	jmp    800a01 <vprintfmt+0x192>
  800a5b:	83 ec 08             	sub    $0x8,%esp
  800a5e:	56                   	push   %esi
  800a5f:	52                   	push   %edx
  800a60:	ff 55 08             	call   *0x8(%ebp)
  800a63:	83 c4 10             	add    $0x10,%esp
  800a66:	89 d9                	mov    %ebx,%ecx
  800a68:	8d 59 01             	lea    0x1(%ecx),%ebx
  800a6b:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  800a6f:	0f be d0             	movsbl %al,%edx
  800a72:	85 d2                	test   %edx,%edx
  800a74:	74 28                	je     800a9e <vprintfmt+0x22f>
  800a76:	85 ff                	test   %edi,%edi
  800a78:	78 05                	js     800a7f <vprintfmt+0x210>
  800a7a:	83 ef 01             	sub    $0x1,%edi
  800a7d:	78 2e                	js     800aad <vprintfmt+0x23e>
  800a7f:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  800a83:	74 d6                	je     800a5b <vprintfmt+0x1ec>
  800a85:	0f be c0             	movsbl %al,%eax
  800a88:	83 e8 20             	sub    $0x20,%eax
  800a8b:	83 f8 5e             	cmp    $0x5e,%eax
  800a8e:	76 cb                	jbe    800a5b <vprintfmt+0x1ec>
  800a90:	83 ec 08             	sub    $0x8,%esp
  800a93:	56                   	push   %esi
  800a94:	6a 3f                	push   $0x3f
  800a96:	ff 55 08             	call   *0x8(%ebp)
  800a99:	83 c4 10             	add    $0x10,%esp
  800a9c:	eb c8                	jmp    800a66 <vprintfmt+0x1f7>
  800a9e:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800aa1:	8b 7d cc             	mov    -0x34(%ebp),%edi
  800aa4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aa7:	01 c7                	add    %eax,%edi
  800aa9:	29 cf                	sub    %ecx,%edi
  800aab:	eb 13                	jmp    800ac0 <vprintfmt+0x251>
  800aad:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800ab0:	eb ef                	jmp    800aa1 <vprintfmt+0x232>
  800ab2:	83 ec 08             	sub    $0x8,%esp
  800ab5:	56                   	push   %esi
  800ab6:	6a 20                	push   $0x20
  800ab8:	ff d3                	call   *%ebx
  800aba:	83 ef 01             	sub    $0x1,%edi
  800abd:	83 c4 10             	add    $0x10,%esp
  800ac0:	85 ff                	test   %edi,%edi
  800ac2:	7f ee                	jg     800ab2 <vprintfmt+0x243>
  800ac4:	eb 6b                	jmp    800b31 <vprintfmt+0x2c2>
  800ac6:	89 ca                	mov    %ecx,%edx
  800ac8:	8d 45 14             	lea    0x14(%ebp),%eax
  800acb:	e8 39 fd ff ff       	call   800809 <getint>
  800ad0:	89 45 d8             	mov    %eax,-0x28(%ebp)
  800ad3:	89 55 dc             	mov    %edx,-0x24(%ebp)
  800ad6:	85 d2                	test   %edx,%edx
  800ad8:	78 0b                	js     800ae5 <vprintfmt+0x276>
  800ada:	89 d1                	mov    %edx,%ecx
  800adc:	89 c2                	mov    %eax,%edx
  800ade:	bf 0a 00 00 00       	mov    $0xa,%edi
  800ae3:	eb 32                	jmp    800b17 <vprintfmt+0x2a8>
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	56                   	push   %esi
  800ae9:	6a 2d                	push   $0x2d
  800aeb:	ff d3                	call   *%ebx
  800aed:	8b 55 d8             	mov    -0x28(%ebp),%edx
  800af0:	8b 4d dc             	mov    -0x24(%ebp),%ecx
  800af3:	f7 da                	neg    %edx
  800af5:	83 d1 00             	adc    $0x0,%ecx
  800af8:	f7 d9                	neg    %ecx
  800afa:	83 c4 10             	add    $0x10,%esp
  800afd:	bf 0a 00 00 00       	mov    $0xa,%edi
  800b02:	eb 13                	jmp    800b17 <vprintfmt+0x2a8>
  800b04:	89 ca                	mov    %ecx,%edx
  800b06:	8d 45 14             	lea    0x14(%ebp),%eax
  800b09:	e8 c7 fc ff ff       	call   8007d5 <getuint>
  800b0e:	89 d1                	mov    %edx,%ecx
  800b10:	89 c2                	mov    %eax,%edx
  800b12:	bf 0a 00 00 00       	mov    $0xa,%edi
  800b17:	83 ec 0c             	sub    $0xc,%esp
  800b1a:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
  800b1e:	50                   	push   %eax
  800b1f:	ff 75 e0             	push   -0x20(%ebp)
  800b22:	57                   	push   %edi
  800b23:	51                   	push   %ecx
  800b24:	52                   	push   %edx
  800b25:	89 f2                	mov    %esi,%edx
  800b27:	89 d8                	mov    %ebx,%eax
  800b29:	e8 fe fb ff ff       	call   80072c <printnum>
  800b2e:	83 c4 20             	add    $0x20,%esp
  800b31:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  800b34:	e9 54 fd ff ff       	jmp    80088d <vprintfmt+0x1e>
  800b39:	89 ca                	mov    %ecx,%edx
  800b3b:	8d 45 14             	lea    0x14(%ebp),%eax
  800b3e:	e8 92 fc ff ff       	call   8007d5 <getuint>
  800b43:	89 d1                	mov    %edx,%ecx
  800b45:	89 c2                	mov    %eax,%edx
  800b47:	bf 08 00 00 00       	mov    $0x8,%edi
  800b4c:	eb c9                	jmp    800b17 <vprintfmt+0x2a8>
  800b4e:	83 ec 08             	sub    $0x8,%esp
  800b51:	56                   	push   %esi
  800b52:	6a 30                	push   $0x30
  800b54:	ff d3                	call   *%ebx
  800b56:	83 c4 08             	add    $0x8,%esp
  800b59:	56                   	push   %esi
  800b5a:	6a 78                	push   $0x78
  800b5c:	ff d3                	call   *%ebx
  800b5e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b61:	8d 50 04             	lea    0x4(%eax),%edx
  800b64:	89 55 14             	mov    %edx,0x14(%ebp)
  800b67:	8b 10                	mov    (%eax),%edx
  800b69:	b9 00 00 00 00       	mov    $0x0,%ecx
  800b6e:	83 c4 10             	add    $0x10,%esp
  800b71:	bf 10 00 00 00       	mov    $0x10,%edi
  800b76:	eb 9f                	jmp    800b17 <vprintfmt+0x2a8>
  800b78:	89 ca                	mov    %ecx,%edx
  800b7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800b7d:	e8 53 fc ff ff       	call   8007d5 <getuint>
  800b82:	89 d1                	mov    %edx,%ecx
  800b84:	89 c2                	mov    %eax,%edx
  800b86:	bf 10 00 00 00       	mov    $0x10,%edi
  800b8b:	eb 8a                	jmp    800b17 <vprintfmt+0x2a8>
  800b8d:	83 ec 08             	sub    $0x8,%esp
  800b90:	56                   	push   %esi
  800b91:	6a 25                	push   $0x25
  800b93:	ff d3                	call   *%ebx
  800b95:	83 c4 10             	add    $0x10,%esp
  800b98:	eb 97                	jmp    800b31 <vprintfmt+0x2c2>
  800b9a:	83 ec 08             	sub    $0x8,%esp
  800b9d:	56                   	push   %esi
  800b9e:	6a 25                	push   $0x25
  800ba0:	ff d3                	call   *%ebx
  800ba2:	83 c4 10             	add    $0x10,%esp
  800ba5:	89 f8                	mov    %edi,%eax
  800ba7:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
  800bab:	74 05                	je     800bb2 <vprintfmt+0x343>
  800bad:	83 e8 01             	sub    $0x1,%eax
  800bb0:	eb f5                	jmp    800ba7 <vprintfmt+0x338>
  800bb2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800bb5:	e9 77 ff ff ff       	jmp    800b31 <vprintfmt+0x2c2>

00800bba <vsnprintf>:
  800bba:	55                   	push   %ebp
  800bbb:	89 e5                	mov    %esp,%ebp
  800bbd:	83 ec 18             	sub    $0x18,%esp
  800bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800bc9:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  800bcd:	89 4d f0             	mov    %ecx,-0x10(%ebp)
  800bd0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800bd7:	85 c0                	test   %eax,%eax
  800bd9:	74 26                	je     800c01 <vsnprintf+0x47>
  800bdb:	85 d2                	test   %edx,%edx
  800bdd:	7e 22                	jle    800c01 <vsnprintf+0x47>
  800bdf:	ff 75 14             	push   0x14(%ebp)
  800be2:	ff 75 10             	push   0x10(%ebp)
  800be5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800be8:	50                   	push   %eax
  800be9:	68 35 08 80 00       	push   $0x800835
  800bee:	e8 7c fc ff ff       	call   80086f <vprintfmt>
  800bf3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bf6:	c6 00 00             	movb   $0x0,(%eax)
  800bf9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bfc:	83 c4 10             	add    $0x10,%esp
  800bff:	c9                   	leave
  800c00:	c3                   	ret
  800c01:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
  800c06:	eb f7                	jmp    800bff <vsnprintf+0x45>

00800c08 <snprintf>:
  800c08:	55                   	push   %ebp
  800c09:	89 e5                	mov    %esp,%ebp
  800c0b:	83 ec 08             	sub    $0x8,%esp
  800c0e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c11:	50                   	push   %eax
  800c12:	ff 75 10             	push   0x10(%ebp)
  800c15:	ff 75 0c             	push   0xc(%ebp)
  800c18:	ff 75 08             	push   0x8(%ebp)
  800c1b:	e8 9a ff ff ff       	call   800bba <vsnprintf>
  800c20:	c9                   	leave
  800c21:	c3                   	ret

00800c22 <strlen>:
  800c22:	55                   	push   %ebp
  800c23:	89 e5                	mov    %esp,%ebp
  800c25:	8b 55 08             	mov    0x8(%ebp),%edx
  800c28:	b8 00 00 00 00       	mov    $0x0,%eax
  800c2d:	eb 03                	jmp    800c32 <strlen+0x10>
  800c2f:	83 c0 01             	add    $0x1,%eax
  800c32:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
  800c36:	75 f7                	jne    800c2f <strlen+0xd>
  800c38:	5d                   	pop    %ebp
  800c39:	c3                   	ret

00800c3a <strnlen>:
  800c3a:	55                   	push   %ebp
  800c3b:	89 e5                	mov    %esp,%ebp
  800c3d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c43:	b8 00 00 00 00       	mov    $0x0,%eax
  800c48:	eb 03                	jmp    800c4d <strnlen+0x13>
  800c4a:	83 c0 01             	add    $0x1,%eax
  800c4d:	39 d0                	cmp    %edx,%eax
  800c4f:	74 08                	je     800c59 <strnlen+0x1f>
  800c51:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  800c55:	75 f3                	jne    800c4a <strnlen+0x10>
  800c57:	89 c2                	mov    %eax,%edx
  800c59:	89 d0                	mov    %edx,%eax
  800c5b:	5d                   	pop    %ebp
  800c5c:	c3                   	ret

00800c5d <strcpy>:
  800c5d:	55                   	push   %ebp
  800c5e:	89 e5                	mov    %esp,%ebp
  800c60:	53                   	push   %ebx
  800c61:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800c64:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800c67:	b8 00 00 00 00       	mov    $0x0,%eax
  800c6c:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
  800c70:	88 14 01             	mov    %dl,(%ecx,%eax,1)
  800c73:	83 c0 01             	add    $0x1,%eax
  800c76:	84 d2                	test   %dl,%dl
  800c78:	75 f2                	jne    800c6c <strcpy+0xf>
  800c7a:	89 c8                	mov    %ecx,%eax
  800c7c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c7f:	c9                   	leave
  800c80:	c3                   	ret

00800c81 <strcat>:
  800c81:	55                   	push   %ebp
  800c82:	89 e5                	mov    %esp,%ebp
  800c84:	53                   	push   %ebx
  800c85:	83 ec 10             	sub    $0x10,%esp
  800c88:	8b 5d 08             	mov    0x8(%ebp),%ebx
  800c8b:	53                   	push   %ebx
  800c8c:	e8 91 ff ff ff       	call   800c22 <strlen>
  800c91:	83 c4 08             	add    $0x8,%esp
  800c94:	ff 75 0c             	push   0xc(%ebp)
  800c97:	01 d8                	add    %ebx,%eax
  800c99:	50                   	push   %eax
  800c9a:	e8 be ff ff ff       	call   800c5d <strcpy>
  800c9f:	89 d8                	mov    %ebx,%eax
  800ca1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca4:	c9                   	leave
  800ca5:	c3                   	ret

00800ca6 <strncpy>:
  800ca6:	55                   	push   %ebp
  800ca7:	89 e5                	mov    %esp,%ebp
  800ca9:	56                   	push   %esi
  800caa:	53                   	push   %ebx
  800cab:	8b 75 08             	mov    0x8(%ebp),%esi
  800cae:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb1:	89 f3                	mov    %esi,%ebx
  800cb3:	03 5d 10             	add    0x10(%ebp),%ebx
  800cb6:	89 f0                	mov    %esi,%eax
  800cb8:	eb 0f                	jmp    800cc9 <strncpy+0x23>
  800cba:	83 c0 01             	add    $0x1,%eax
  800cbd:	0f b6 0a             	movzbl (%edx),%ecx
  800cc0:	88 48 ff             	mov    %cl,-0x1(%eax)
  800cc3:	80 f9 01             	cmp    $0x1,%cl
  800cc6:	83 da ff             	sbb    $0xffffffff,%edx
  800cc9:	39 d8                	cmp    %ebx,%eax
  800ccb:	75 ed                	jne    800cba <strncpy+0x14>
  800ccd:	89 f0                	mov    %esi,%eax
  800ccf:	5b                   	pop    %ebx
  800cd0:	5e                   	pop    %esi
  800cd1:	5d                   	pop    %ebp
  800cd2:	c3                   	ret

00800cd3 <strlcpy>:
  800cd3:	55                   	push   %ebp
  800cd4:	89 e5                	mov    %esp,%ebp
  800cd6:	56                   	push   %esi
  800cd7:	53                   	push   %ebx
  800cd8:	8b 75 08             	mov    0x8(%ebp),%esi
  800cdb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cde:	8b 55 10             	mov    0x10(%ebp),%edx
  800ce1:	89 f0                	mov    %esi,%eax
  800ce3:	85 d2                	test   %edx,%edx
  800ce5:	74 21                	je     800d08 <strlcpy+0x35>
  800ce7:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
  800ceb:	89 f2                	mov    %esi,%edx
  800ced:	eb 09                	jmp    800cf8 <strlcpy+0x25>
  800cef:	83 c1 01             	add    $0x1,%ecx
  800cf2:	83 c2 01             	add    $0x1,%edx
  800cf5:	88 5a ff             	mov    %bl,-0x1(%edx)
  800cf8:	39 c2                	cmp    %eax,%edx
  800cfa:	74 09                	je     800d05 <strlcpy+0x32>
  800cfc:	0f b6 19             	movzbl (%ecx),%ebx
  800cff:	84 db                	test   %bl,%bl
  800d01:	75 ec                	jne    800cef <strlcpy+0x1c>
  800d03:	89 d0                	mov    %edx,%eax
  800d05:	c6 00 00             	movb   $0x0,(%eax)
  800d08:	29 f0                	sub    %esi,%eax
  800d0a:	5b                   	pop    %ebx
  800d0b:	5e                   	pop    %esi
  800d0c:	5d                   	pop    %ebp
  800d0d:	c3                   	ret

00800d0e <strcmp>:
  800d0e:	55                   	push   %ebp
  800d0f:	89 e5                	mov    %esp,%ebp
  800d11:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800d14:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d17:	eb 06                	jmp    800d1f <strcmp+0x11>
  800d19:	83 c1 01             	add    $0x1,%ecx
  800d1c:	83 c2 01             	add    $0x1,%edx
  800d1f:	0f b6 01             	movzbl (%ecx),%eax
  800d22:	84 c0                	test   %al,%al
  800d24:	74 04                	je     800d2a <strcmp+0x1c>
  800d26:	3a 02                	cmp    (%edx),%al
  800d28:	74 ef                	je     800d19 <strcmp+0xb>
  800d2a:	0f b6 c0             	movzbl %al,%eax
  800d2d:	0f b6 12             	movzbl (%edx),%edx
  800d30:	29 d0                	sub    %edx,%eax
  800d32:	5d                   	pop    %ebp
  800d33:	c3                   	ret

00800d34 <strncmp>:
  800d34:	55                   	push   %ebp
  800d35:	89 e5                	mov    %esp,%ebp
  800d37:	53                   	push   %ebx
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800d3e:	8b 55 10             	mov    0x10(%ebp),%edx
  800d41:	eb 09                	jmp    800d4c <strncmp+0x18>
  800d43:	83 ea 01             	sub    $0x1,%edx
  800d46:	83 c0 01             	add    $0x1,%eax
  800d49:	83 c1 01             	add    $0x1,%ecx
  800d4c:	85 d2                	test   %edx,%edx
  800d4e:	74 18                	je     800d68 <strncmp+0x34>
  800d50:	0f b6 18             	movzbl (%eax),%ebx
  800d53:	84 db                	test   %bl,%bl
  800d55:	74 04                	je     800d5b <strncmp+0x27>
  800d57:	3a 19                	cmp    (%ecx),%bl
  800d59:	74 e8                	je     800d43 <strncmp+0xf>
  800d5b:	0f b6 00             	movzbl (%eax),%eax
  800d5e:	0f b6 11             	movzbl (%ecx),%edx
  800d61:	29 d0                	sub    %edx,%eax
  800d63:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d66:	c9                   	leave
  800d67:	c3                   	ret
  800d68:	b8 00 00 00 00       	mov    $0x0,%eax
  800d6d:	eb f4                	jmp    800d63 <strncmp+0x2f>

00800d6f <strchr>:
  800d6f:	55                   	push   %ebp
  800d70:	89 e5                	mov    %esp,%ebp
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
  800d75:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800d79:	eb 03                	jmp    800d7e <strchr+0xf>
  800d7b:	83 c0 01             	add    $0x1,%eax
  800d7e:	0f b6 10             	movzbl (%eax),%edx
  800d81:	84 d2                	test   %dl,%dl
  800d83:	74 06                	je     800d8b <strchr+0x1c>
  800d85:	38 ca                	cmp    %cl,%dl
  800d87:	75 f2                	jne    800d7b <strchr+0xc>
  800d89:	eb 05                	jmp    800d90 <strchr+0x21>
  800d8b:	b8 00 00 00 00       	mov    $0x0,%eax
  800d90:	5d                   	pop    %ebp
  800d91:	c3                   	ret

00800d92 <strfind>:
  800d92:	55                   	push   %ebp
  800d93:	89 e5                	mov    %esp,%ebp
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  800d9c:	0f b6 10             	movzbl (%eax),%edx
  800d9f:	38 ca                	cmp    %cl,%dl
  800da1:	74 09                	je     800dac <strfind+0x1a>
  800da3:	84 d2                	test   %dl,%dl
  800da5:	74 05                	je     800dac <strfind+0x1a>
  800da7:	83 c0 01             	add    $0x1,%eax
  800daa:	eb f0                	jmp    800d9c <strfind+0xa>
  800dac:	5d                   	pop    %ebp
  800dad:	c3                   	ret

00800dae <memset>:
  800dae:	55                   	push   %ebp
  800daf:	89 e5                	mov    %esp,%ebp
  800db1:	57                   	push   %edi
  800db2:	8b 55 08             	mov    0x8(%ebp),%edx
  800db5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800db8:	85 c9                	test   %ecx,%ecx
  800dba:	74 24                	je     800de0 <memset+0x32>
  800dbc:	89 d0                	mov    %edx,%eax
  800dbe:	09 c8                	or     %ecx,%eax
  800dc0:	a8 03                	test   $0x3,%al
  800dc2:	75 14                	jne    800dd8 <memset+0x2a>
  800dc4:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
  800dc8:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  800dce:	c1 e9 02             	shr    $0x2,%ecx
  800dd1:	89 d7                	mov    %edx,%edi
  800dd3:	fc                   	cld
  800dd4:	f3 ab                	rep stos %eax,%es:(%edi)
  800dd6:	eb 08                	jmp    800de0 <memset+0x32>
  800dd8:	89 d7                	mov    %edx,%edi
  800dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddd:	fc                   	cld
  800dde:	f3 aa                	rep stos %al,%es:(%edi)
  800de0:	89 d0                	mov    %edx,%eax
  800de2:	8b 7d fc             	mov    -0x4(%ebp),%edi
  800de5:	c9                   	leave
  800de6:	c3                   	ret

00800de7 <memmove>:
  800de7:	55                   	push   %ebp
  800de8:	89 e5                	mov    %esp,%ebp
  800dea:	57                   	push   %edi
  800deb:	56                   	push   %esi
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8b 75 0c             	mov    0xc(%ebp),%esi
  800df2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800df5:	39 c6                	cmp    %eax,%esi
  800df7:	73 32                	jae    800e2b <memmove+0x44>
  800df9:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
  800dfc:	39 d0                	cmp    %edx,%eax
  800dfe:	73 2b                	jae    800e2b <memmove+0x44>
  800e00:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
  800e03:	89 fe                	mov    %edi,%esi
  800e05:	09 ce                	or     %ecx,%esi
  800e07:	09 d6                	or     %edx,%esi
  800e09:	f7 c6 03 00 00 00    	test   $0x3,%esi
  800e0f:	75 0e                	jne    800e1f <memmove+0x38>
  800e11:	83 ef 04             	sub    $0x4,%edi
  800e14:	8d 72 fc             	lea    -0x4(%edx),%esi
  800e17:	c1 e9 02             	shr    $0x2,%ecx
  800e1a:	fd                   	std
  800e1b:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800e1d:	eb 09                	jmp    800e28 <memmove+0x41>
  800e1f:	83 ef 01             	sub    $0x1,%edi
  800e22:	8d 72 ff             	lea    -0x1(%edx),%esi
  800e25:	fd                   	std
  800e26:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800e28:	fc                   	cld
  800e29:	eb 1a                	jmp    800e45 <memmove+0x5e>
  800e2b:	89 c2                	mov    %eax,%edx
  800e2d:	09 ca                	or     %ecx,%edx
  800e2f:	09 f2                	or     %esi,%edx
  800e31:	f6 c2 03             	test   $0x3,%dl
  800e34:	75 0a                	jne    800e40 <memmove+0x59>
  800e36:	c1 e9 02             	shr    $0x2,%ecx
  800e39:	89 c7                	mov    %eax,%edi
  800e3b:	fc                   	cld
  800e3c:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  800e3e:	eb 05                	jmp    800e45 <memmove+0x5e>
  800e40:	89 c7                	mov    %eax,%edi
  800e42:	fc                   	cld
  800e43:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800e45:	5e                   	pop    %esi
  800e46:	5f                   	pop    %edi
  800e47:	5d                   	pop    %ebp
  800e48:	c3                   	ret

00800e49 <memcpy>:
  800e49:	55                   	push   %ebp
  800e4a:	89 e5                	mov    %esp,%ebp
  800e4c:	83 ec 0c             	sub    $0xc,%esp
  800e4f:	ff 75 10             	push   0x10(%ebp)
  800e52:	ff 75 0c             	push   0xc(%ebp)
  800e55:	ff 75 08             	push   0x8(%ebp)
  800e58:	e8 8a ff ff ff       	call   800de7 <memmove>
  800e5d:	c9                   	leave
  800e5e:	c3                   	ret

00800e5f <memcmp>:
  800e5f:	55                   	push   %ebp
  800e60:	89 e5                	mov    %esp,%ebp
  800e62:	56                   	push   %esi
  800e63:	53                   	push   %ebx
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6a:	89 c6                	mov    %eax,%esi
  800e6c:	03 75 10             	add    0x10(%ebp),%esi
  800e6f:	eb 06                	jmp    800e77 <memcmp+0x18>
  800e71:	83 c0 01             	add    $0x1,%eax
  800e74:	83 c2 01             	add    $0x1,%edx
  800e77:	39 f0                	cmp    %esi,%eax
  800e79:	74 14                	je     800e8f <memcmp+0x30>
  800e7b:	0f b6 08             	movzbl (%eax),%ecx
  800e7e:	0f b6 1a             	movzbl (%edx),%ebx
  800e81:	38 d9                	cmp    %bl,%cl
  800e83:	74 ec                	je     800e71 <memcmp+0x12>
  800e85:	0f b6 c1             	movzbl %cl,%eax
  800e88:	0f b6 db             	movzbl %bl,%ebx
  800e8b:	29 d8                	sub    %ebx,%eax
  800e8d:	eb 05                	jmp    800e94 <memcmp+0x35>
  800e8f:	b8 00 00 00 00       	mov    $0x0,%eax
  800e94:	5b                   	pop    %ebx
  800e95:	5e                   	pop    %esi
  800e96:	5d                   	pop    %ebp
  800e97:	c3                   	ret

00800e98 <memfind>:
  800e98:	55                   	push   %ebp
  800e99:	89 e5                	mov    %esp,%ebp
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ea1:	89 c2                	mov    %eax,%edx
  800ea3:	03 55 10             	add    0x10(%ebp),%edx
  800ea6:	eb 03                	jmp    800eab <memfind+0x13>
  800ea8:	83 c0 01             	add    $0x1,%eax
  800eab:	39 d0                	cmp    %edx,%eax
  800ead:	73 04                	jae    800eb3 <memfind+0x1b>
  800eaf:	38 08                	cmp    %cl,(%eax)
  800eb1:	75 f5                	jne    800ea8 <memfind+0x10>
  800eb3:	5d                   	pop    %ebp
  800eb4:	c3                   	ret

00800eb5 <strtol>:
  800eb5:	55                   	push   %ebp
  800eb6:	89 e5                	mov    %esp,%ebp
  800eb8:	57                   	push   %edi
  800eb9:	56                   	push   %esi
  800eba:	53                   	push   %ebx
  800ebb:	8b 55 08             	mov    0x8(%ebp),%edx
  800ebe:	8b 5d 10             	mov    0x10(%ebp),%ebx
  800ec1:	eb 03                	jmp    800ec6 <strtol+0x11>
  800ec3:	83 c2 01             	add    $0x1,%edx
  800ec6:	0f b6 02             	movzbl (%edx),%eax
  800ec9:	3c 20                	cmp    $0x20,%al
  800ecb:	74 f6                	je     800ec3 <strtol+0xe>
  800ecd:	3c 09                	cmp    $0x9,%al
  800ecf:	74 f2                	je     800ec3 <strtol+0xe>
  800ed1:	3c 2b                	cmp    $0x2b,%al
  800ed3:	74 2a                	je     800eff <strtol+0x4a>
  800ed5:	bf 00 00 00 00       	mov    $0x0,%edi
  800eda:	3c 2d                	cmp    $0x2d,%al
  800edc:	74 2b                	je     800f09 <strtol+0x54>
  800ede:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
  800ee4:	75 0f                	jne    800ef5 <strtol+0x40>
  800ee6:	80 3a 30             	cmpb   $0x30,(%edx)
  800ee9:	74 28                	je     800f13 <strtol+0x5e>
  800eeb:	85 db                	test   %ebx,%ebx
  800eed:	b8 0a 00 00 00       	mov    $0xa,%eax
  800ef2:	0f 44 d8             	cmove  %eax,%ebx
  800ef5:	b9 00 00 00 00       	mov    $0x0,%ecx
  800efa:	89 5d 10             	mov    %ebx,0x10(%ebp)
  800efd:	eb 46                	jmp    800f45 <strtol+0x90>
  800eff:	83 c2 01             	add    $0x1,%edx
  800f02:	bf 00 00 00 00       	mov    $0x0,%edi
  800f07:	eb d5                	jmp    800ede <strtol+0x29>
  800f09:	83 c2 01             	add    $0x1,%edx
  800f0c:	bf 01 00 00 00       	mov    $0x1,%edi
  800f11:	eb cb                	jmp    800ede <strtol+0x29>
  800f13:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
  800f17:	74 0e                	je     800f27 <strtol+0x72>
  800f19:	85 db                	test   %ebx,%ebx
  800f1b:	75 d8                	jne    800ef5 <strtol+0x40>
  800f1d:	83 c2 01             	add    $0x1,%edx
  800f20:	bb 08 00 00 00       	mov    $0x8,%ebx
  800f25:	eb ce                	jmp    800ef5 <strtol+0x40>
  800f27:	83 c2 02             	add    $0x2,%edx
  800f2a:	bb 10 00 00 00       	mov    $0x10,%ebx
  800f2f:	eb c4                	jmp    800ef5 <strtol+0x40>
  800f31:	0f be c0             	movsbl %al,%eax
  800f34:	83 e8 30             	sub    $0x30,%eax
  800f37:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f3a:	7d 3a                	jge    800f76 <strtol+0xc1>
  800f3c:	83 c2 01             	add    $0x1,%edx
  800f3f:	0f af 4d 10          	imul   0x10(%ebp),%ecx
  800f43:	01 c1                	add    %eax,%ecx
  800f45:	0f b6 02             	movzbl (%edx),%eax
  800f48:	8d 70 d0             	lea    -0x30(%eax),%esi
  800f4b:	89 f3                	mov    %esi,%ebx
  800f4d:	80 fb 09             	cmp    $0x9,%bl
  800f50:	76 df                	jbe    800f31 <strtol+0x7c>
  800f52:	8d 70 9f             	lea    -0x61(%eax),%esi
  800f55:	89 f3                	mov    %esi,%ebx
  800f57:	80 fb 19             	cmp    $0x19,%bl
  800f5a:	77 08                	ja     800f64 <strtol+0xaf>
  800f5c:	0f be c0             	movsbl %al,%eax
  800f5f:	83 e8 57             	sub    $0x57,%eax
  800f62:	eb d3                	jmp    800f37 <strtol+0x82>
  800f64:	8d 70 bf             	lea    -0x41(%eax),%esi
  800f67:	89 f3                	mov    %esi,%ebx
  800f69:	80 fb 19             	cmp    $0x19,%bl
  800f6c:	77 08                	ja     800f76 <strtol+0xc1>
  800f6e:	0f be c0             	movsbl %al,%eax
  800f71:	83 e8 37             	sub    $0x37,%eax
  800f74:	eb c1                	jmp    800f37 <strtol+0x82>
  800f76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f7a:	74 05                	je     800f81 <strtol+0xcc>
  800f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7f:	89 10                	mov    %edx,(%eax)
  800f81:	89 c8                	mov    %ecx,%eax
  800f83:	f7 d8                	neg    %eax
  800f85:	85 ff                	test   %edi,%edi
  800f87:	0f 45 c8             	cmovne %eax,%ecx
  800f8a:	89 c8                	mov    %ecx,%eax
  800f8c:	5b                   	pop    %ebx
  800f8d:	5e                   	pop    %esi
  800f8e:	5f                   	pop    %edi
  800f8f:	5d                   	pop    %ebp
  800f90:	c3                   	ret

00800f91 <syscall>:
  800f91:	55                   	push   %ebp
  800f92:	89 e5                	mov    %esp,%ebp
  800f94:	57                   	push   %edi
  800f95:	56                   	push   %esi
  800f96:	53                   	push   %ebx
  800f97:	83 ec 1c             	sub    $0x1c,%esp
  800f9a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  800f9d:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  800fa0:	89 ca                	mov    %ecx,%edx
  800fa2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800fa5:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  800fa8:	8b 7d 10             	mov    0x10(%ebp),%edi
  800fab:	8b 75 14             	mov    0x14(%ebp),%esi
  800fae:	cd 30                	int    $0x30
  800fb0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fb4:	74 04                	je     800fba <syscall+0x29>
  800fb6:	85 c0                	test   %eax,%eax
  800fb8:	7f 08                	jg     800fc2 <syscall+0x31>
  800fba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800fbd:	5b                   	pop    %ebx
  800fbe:	5e                   	pop    %esi
  800fbf:	5f                   	pop    %edi
  800fc0:	5d                   	pop    %ebp
  800fc1:	c3                   	ret
  800fc2:	83 ec 0c             	sub    $0xc,%esp
  800fc5:	50                   	push   %eax
  800fc6:	ff 75 e0             	push   -0x20(%ebp)
  800fc9:	68 3f 16 80 00       	push   $0x80163f
  800fce:	6a 1e                	push   $0x1e
  800fd0:	68 5c 16 80 00       	push   $0x80165c
  800fd5:	e8 63 f6 ff ff       	call   80063d <_panic>

00800fda <sys_cputs>:
  800fda:	55                   	push   %ebp
  800fdb:	89 e5                	mov    %esp,%ebp
  800fdd:	83 ec 08             	sub    $0x8,%esp
  800fe0:	6a 00                	push   $0x0
  800fe2:	6a 00                	push   $0x0
  800fe4:	6a 00                	push   $0x0
  800fe6:	ff 75 0c             	push   0xc(%ebp)
  800fe9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800fec:	ba 00 00 00 00       	mov    $0x0,%edx
  800ff1:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff6:	e8 96 ff ff ff       	call   800f91 <syscall>
  800ffb:	83 c4 10             	add    $0x10,%esp
  800ffe:	c9                   	leave
  800fff:	c3                   	ret

00801000 <sys_cgetc>:
  801000:	55                   	push   %ebp
  801001:	89 e5                	mov    %esp,%ebp
  801003:	83 ec 08             	sub    $0x8,%esp
  801006:	6a 00                	push   $0x0
  801008:	6a 00                	push   $0x0
  80100a:	6a 00                	push   $0x0
  80100c:	6a 00                	push   $0x0
  80100e:	b9 00 00 00 00       	mov    $0x0,%ecx
  801013:	ba 00 00 00 00       	mov    $0x0,%edx
  801018:	b8 01 00 00 00       	mov    $0x1,%eax
  80101d:	e8 6f ff ff ff       	call   800f91 <syscall>
  801022:	c9                   	leave
  801023:	c3                   	ret

00801024 <sys_env_destroy>:
  801024:	55                   	push   %ebp
  801025:	89 e5                	mov    %esp,%ebp
  801027:	83 ec 08             	sub    $0x8,%esp
  80102a:	6a 00                	push   $0x0
  80102c:	6a 00                	push   $0x0
  80102e:	6a 00                	push   $0x0
  801030:	6a 00                	push   $0x0
  801032:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801035:	ba 01 00 00 00       	mov    $0x1,%edx
  80103a:	b8 03 00 00 00       	mov    $0x3,%eax
  80103f:	e8 4d ff ff ff       	call   800f91 <syscall>
  801044:	c9                   	leave
  801045:	c3                   	ret

00801046 <sys_getenvid>:
  801046:	55                   	push   %ebp
  801047:	89 e5                	mov    %esp,%ebp
  801049:	83 ec 08             	sub    $0x8,%esp
  80104c:	6a 00                	push   $0x0
  80104e:	6a 00                	push   $0x0
  801050:	6a 00                	push   $0x0
  801052:	6a 00                	push   $0x0
  801054:	b9 00 00 00 00       	mov    $0x0,%ecx
  801059:	ba 00 00 00 00       	mov    $0x0,%edx
  80105e:	b8 02 00 00 00       	mov    $0x2,%eax
  801063:	e8 29 ff ff ff       	call   800f91 <syscall>
  801068:	c9                   	leave
  801069:	c3                   	ret

0080106a <sys_yield>:
  80106a:	55                   	push   %ebp
  80106b:	89 e5                	mov    %esp,%ebp
  80106d:	83 ec 08             	sub    $0x8,%esp
  801070:	6a 00                	push   $0x0
  801072:	6a 00                	push   $0x0
  801074:	6a 00                	push   $0x0
  801076:	6a 00                	push   $0x0
  801078:	b9 00 00 00 00       	mov    $0x0,%ecx
  80107d:	ba 00 00 00 00       	mov    $0x0,%edx
  801082:	b8 0a 00 00 00       	mov    $0xa,%eax
  801087:	e8 05 ff ff ff       	call   800f91 <syscall>
  80108c:	83 c4 10             	add    $0x10,%esp
  80108f:	c9                   	leave
  801090:	c3                   	ret

00801091 <sys_page_alloc>:
  801091:	55                   	push   %ebp
  801092:	89 e5                	mov    %esp,%ebp
  801094:	83 ec 08             	sub    $0x8,%esp
  801097:	6a 00                	push   $0x0
  801099:	6a 00                	push   $0x0
  80109b:	ff 75 10             	push   0x10(%ebp)
  80109e:	ff 75 0c             	push   0xc(%ebp)
  8010a1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010a4:	ba 01 00 00 00       	mov    $0x1,%edx
  8010a9:	b8 04 00 00 00       	mov    $0x4,%eax
  8010ae:	e8 de fe ff ff       	call   800f91 <syscall>
  8010b3:	c9                   	leave
  8010b4:	c3                   	ret

008010b5 <sys_page_map>:
  8010b5:	55                   	push   %ebp
  8010b6:	89 e5                	mov    %esp,%ebp
  8010b8:	83 ec 08             	sub    $0x8,%esp
  8010bb:	ff 75 18             	push   0x18(%ebp)
  8010be:	ff 75 14             	push   0x14(%ebp)
  8010c1:	ff 75 10             	push   0x10(%ebp)
  8010c4:	ff 75 0c             	push   0xc(%ebp)
  8010c7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8010cf:	b8 05 00 00 00       	mov    $0x5,%eax
  8010d4:	e8 b8 fe ff ff       	call   800f91 <syscall>
  8010d9:	c9                   	leave
  8010da:	c3                   	ret

008010db <sys_page_unmap>:
  8010db:	55                   	push   %ebp
  8010dc:	89 e5                	mov    %esp,%ebp
  8010de:	83 ec 08             	sub    $0x8,%esp
  8010e1:	6a 00                	push   $0x0
  8010e3:	6a 00                	push   $0x0
  8010e5:	6a 00                	push   $0x0
  8010e7:	ff 75 0c             	push   0xc(%ebp)
  8010ea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ed:	ba 01 00 00 00       	mov    $0x1,%edx
  8010f2:	b8 06 00 00 00       	mov    $0x6,%eax
  8010f7:	e8 95 fe ff ff       	call   800f91 <syscall>
  8010fc:	c9                   	leave
  8010fd:	c3                   	ret

008010fe <sys_env_set_status>:
  8010fe:	55                   	push   %ebp
  8010ff:	89 e5                	mov    %esp,%ebp
  801101:	83 ec 08             	sub    $0x8,%esp
  801104:	6a 00                	push   $0x0
  801106:	6a 00                	push   $0x0
  801108:	6a 00                	push   $0x0
  80110a:	ff 75 0c             	push   0xc(%ebp)
  80110d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801110:	ba 01 00 00 00       	mov    $0x1,%edx
  801115:	b8 08 00 00 00       	mov    $0x8,%eax
  80111a:	e8 72 fe ff ff       	call   800f91 <syscall>
  80111f:	c9                   	leave
  801120:	c3                   	ret

00801121 <sys_env_set_pgfault_upcall>:
  801121:	55                   	push   %ebp
  801122:	89 e5                	mov    %esp,%ebp
  801124:	83 ec 08             	sub    $0x8,%esp
  801127:	6a 00                	push   $0x0
  801129:	6a 00                	push   $0x0
  80112b:	6a 00                	push   $0x0
  80112d:	ff 75 0c             	push   0xc(%ebp)
  801130:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801133:	ba 01 00 00 00       	mov    $0x1,%edx
  801138:	b8 09 00 00 00       	mov    $0x9,%eax
  80113d:	e8 4f fe ff ff       	call   800f91 <syscall>
  801142:	c9                   	leave
  801143:	c3                   	ret

00801144 <sys_ipc_try_send>:
  801144:	55                   	push   %ebp
  801145:	89 e5                	mov    %esp,%ebp
  801147:	83 ec 08             	sub    $0x8,%esp
  80114a:	6a 00                	push   $0x0
  80114c:	ff 75 14             	push   0x14(%ebp)
  80114f:	ff 75 10             	push   0x10(%ebp)
  801152:	ff 75 0c             	push   0xc(%ebp)
  801155:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801158:	ba 00 00 00 00       	mov    $0x0,%edx
  80115d:	b8 0b 00 00 00       	mov    $0xb,%eax
  801162:	e8 2a fe ff ff       	call   800f91 <syscall>
  801167:	c9                   	leave
  801168:	c3                   	ret

00801169 <sys_ipc_recv>:
  801169:	55                   	push   %ebp
  80116a:	89 e5                	mov    %esp,%ebp
  80116c:	83 ec 08             	sub    $0x8,%esp
  80116f:	6a 00                	push   $0x0
  801171:	6a 00                	push   $0x0
  801173:	6a 00                	push   $0x0
  801175:	6a 00                	push   $0x0
  801177:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80117a:	ba 01 00 00 00       	mov    $0x1,%edx
  80117f:	b8 0c 00 00 00       	mov    $0xc,%eax
  801184:	e8 08 fe ff ff       	call   800f91 <syscall>
  801189:	c9                   	leave
  80118a:	c3                   	ret

0080118b <sys_env_get_priority>:
  80118b:	55                   	push   %ebp
  80118c:	89 e5                	mov    %esp,%ebp
  80118e:	83 ec 08             	sub    $0x8,%esp
  801191:	6a 00                	push   $0x0
  801193:	6a 00                	push   $0x0
  801195:	6a 00                	push   $0x0
  801197:	6a 00                	push   $0x0
  801199:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80119c:	ba 00 00 00 00       	mov    $0x0,%edx
  8011a1:	b8 0d 00 00 00       	mov    $0xd,%eax
  8011a6:	e8 e6 fd ff ff       	call   800f91 <syscall>
  8011ab:	c9                   	leave
  8011ac:	c3                   	ret

008011ad <sys_env_set_priority>:
  8011ad:	55                   	push   %ebp
  8011ae:	89 e5                	mov    %esp,%ebp
  8011b0:	83 ec 08             	sub    $0x8,%esp
  8011b3:	6a 00                	push   $0x0
  8011b5:	6a 00                	push   $0x0
  8011b7:	6a 00                	push   $0x0
  8011b9:	ff 75 0c             	push   0xc(%ebp)
  8011bc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8011bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8011c4:	b8 0e 00 00 00       	mov    $0xe,%eax
  8011c9:	e8 c3 fd ff ff       	call   800f91 <syscall>
  8011ce:	c9                   	leave
  8011cf:	c3                   	ret

008011d0 <set_pgfault_handler>:
  8011d0:	55                   	push   %ebp
  8011d1:	89 e5                	mov    %esp,%ebp
  8011d3:	83 ec 08             	sub    $0x8,%esp
  8011d6:	83 3d d0 20 80 00 00 	cmpl   $0x0,0x8020d0
  8011dd:	74 0a                	je     8011e9 <set_pgfault_handler+0x19>
  8011df:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e2:	a3 d0 20 80 00       	mov    %eax,0x8020d0
  8011e7:	c9                   	leave
  8011e8:	c3                   	ret
  8011e9:	83 ec 04             	sub    $0x4,%esp
  8011ec:	6a 07                	push   $0x7
  8011ee:	68 00 f0 bf ee       	push   $0xeebff000
  8011f3:	6a 00                	push   $0x0
  8011f5:	e8 97 fe ff ff       	call   801091 <sys_page_alloc>
  8011fa:	83 c4 10             	add    $0x10,%esp
  8011fd:	85 c0                	test   %eax,%eax
  8011ff:	78 e6                	js     8011e7 <set_pgfault_handler+0x17>
  801201:	83 ec 08             	sub    $0x8,%esp
  801204:	68 19 12 80 00       	push   $0x801219
  801209:	6a 00                	push   $0x0
  80120b:	e8 11 ff ff ff       	call   801121 <sys_env_set_pgfault_upcall>
  801210:	83 c4 10             	add    $0x10,%esp
  801213:	85 c0                	test   %eax,%eax
  801215:	79 c8                	jns    8011df <set_pgfault_handler+0xf>
  801217:	eb ce                	jmp    8011e7 <set_pgfault_handler+0x17>

00801219 <_pgfault_upcall>:
  801219:	54                   	push   %esp
  80121a:	a1 d0 20 80 00       	mov    0x8020d0,%eax
  80121f:	ff d0                	call   *%eax
  801221:	83 c4 04             	add    $0x4,%esp
  801224:	8b 44 24 28          	mov    0x28(%esp),%eax
  801228:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80122c:	83 eb 04             	sub    $0x4,%ebx
  80122f:	89 03                	mov    %eax,(%ebx)
  801231:	89 5c 24 30          	mov    %ebx,0x30(%esp)
  801235:	58                   	pop    %eax
  801236:	58                   	pop    %eax
  801237:	61                   	popa
  801238:	83 c4 04             	add    $0x4,%esp
  80123b:	9d                   	popf
  80123c:	5c                   	pop    %esp
  80123d:	c3                   	ret
  80123e:	66 90                	xchg   %ax,%ax

00801240 <__udivdi3>:
  801240:	f3 0f 1e fb          	endbr32
  801244:	55                   	push   %ebp
  801245:	89 e5                	mov    %esp,%ebp
  801247:	57                   	push   %edi
  801248:	56                   	push   %esi
  801249:	53                   	push   %ebx
  80124a:	83 ec 1c             	sub    $0x1c,%esp
  80124d:	8b 7d 08             	mov    0x8(%ebp),%edi
  801250:	8b 45 14             	mov    0x14(%ebp),%eax
  801253:	8b 75 0c             	mov    0xc(%ebp),%esi
  801256:	8b 5d 10             	mov    0x10(%ebp),%ebx
  801259:	89 7d e4             	mov    %edi,-0x1c(%ebp)
  80125c:	85 c0                	test   %eax,%eax
  80125e:	75 20                	jne    801280 <__udivdi3+0x40>
  801260:	39 de                	cmp    %ebx,%esi
  801262:	73 54                	jae    8012b8 <__udivdi3+0x78>
  801264:	89 f8                	mov    %edi,%eax
  801266:	31 ff                	xor    %edi,%edi
  801268:	89 f2                	mov    %esi,%edx
  80126a:	f7 f3                	div    %ebx
  80126c:	89 fa                	mov    %edi,%edx
  80126e:	83 c4 1c             	add    $0x1c,%esp
  801271:	5b                   	pop    %ebx
  801272:	5e                   	pop    %esi
  801273:	5f                   	pop    %edi
  801274:	5d                   	pop    %ebp
  801275:	c3                   	ret
  801276:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  80127d:	00 
  80127e:	66 90                	xchg   %ax,%ax
  801280:	39 c6                	cmp    %eax,%esi
  801282:	73 14                	jae    801298 <__udivdi3+0x58>
  801284:	31 ff                	xor    %edi,%edi
  801286:	31 c0                	xor    %eax,%eax
  801288:	89 fa                	mov    %edi,%edx
  80128a:	83 c4 1c             	add    $0x1c,%esp
  80128d:	5b                   	pop    %ebx
  80128e:	5e                   	pop    %esi
  80128f:	5f                   	pop    %edi
  801290:	5d                   	pop    %ebp
  801291:	c3                   	ret
  801292:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801298:	0f bd f8             	bsr    %eax,%edi
  80129b:	83 f7 1f             	xor    $0x1f,%edi
  80129e:	75 48                	jne    8012e8 <__udivdi3+0xa8>
  8012a0:	39 f0                	cmp    %esi,%eax
  8012a2:	72 07                	jb     8012ab <__udivdi3+0x6b>
  8012a4:	31 c0                	xor    %eax,%eax
  8012a6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
  8012a9:	72 dd                	jb     801288 <__udivdi3+0x48>
  8012ab:	b8 01 00 00 00       	mov    $0x1,%eax
  8012b0:	eb d6                	jmp    801288 <__udivdi3+0x48>
  8012b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012b8:	89 d9                	mov    %ebx,%ecx
  8012ba:	85 db                	test   %ebx,%ebx
  8012bc:	75 0b                	jne    8012c9 <__udivdi3+0x89>
  8012be:	b8 01 00 00 00       	mov    $0x1,%eax
  8012c3:	31 d2                	xor    %edx,%edx
  8012c5:	f7 f3                	div    %ebx
  8012c7:	89 c1                	mov    %eax,%ecx
  8012c9:	31 d2                	xor    %edx,%edx
  8012cb:	89 f0                	mov    %esi,%eax
  8012cd:	f7 f1                	div    %ecx
  8012cf:	89 c6                	mov    %eax,%esi
  8012d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8012d4:	89 f7                	mov    %esi,%edi
  8012d6:	f7 f1                	div    %ecx
  8012d8:	89 fa                	mov    %edi,%edx
  8012da:	83 c4 1c             	add    $0x1c,%esp
  8012dd:	5b                   	pop    %ebx
  8012de:	5e                   	pop    %esi
  8012df:	5f                   	pop    %edi
  8012e0:	5d                   	pop    %ebp
  8012e1:	c3                   	ret
  8012e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  8012e8:	89 f9                	mov    %edi,%ecx
  8012ea:	ba 20 00 00 00       	mov    $0x20,%edx
  8012ef:	29 fa                	sub    %edi,%edx
  8012f1:	d3 e0                	shl    %cl,%eax
  8012f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8012f6:	89 d1                	mov    %edx,%ecx
  8012f8:	89 d8                	mov    %ebx,%eax
  8012fa:	d3 e8                	shr    %cl,%eax
  8012fc:	89 c1                	mov    %eax,%ecx
  8012fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801301:	09 c1                	or     %eax,%ecx
  801303:	89 f0                	mov    %esi,%eax
  801305:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  801308:	89 f9                	mov    %edi,%ecx
  80130a:	d3 e3                	shl    %cl,%ebx
  80130c:	89 d1                	mov    %edx,%ecx
  80130e:	d3 e8                	shr    %cl,%eax
  801310:	89 5d dc             	mov    %ebx,-0x24(%ebp)
  801313:	89 f9                	mov    %edi,%ecx
  801315:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801318:	d3 e6                	shl    %cl,%esi
  80131a:	89 d1                	mov    %edx,%ecx
  80131c:	d3 eb                	shr    %cl,%ebx
  80131e:	09 f3                	or     %esi,%ebx
  801320:	89 c6                	mov    %eax,%esi
  801322:	89 f2                	mov    %esi,%edx
  801324:	89 d8                	mov    %ebx,%eax
  801326:	f7 75 e0             	divl   -0x20(%ebp)
  801329:	89 d6                	mov    %edx,%esi
  80132b:	89 c3                	mov    %eax,%ebx
  80132d:	f7 65 dc             	mull   -0x24(%ebp)
  801330:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801333:	39 d6                	cmp    %edx,%esi
  801335:	72 21                	jb     801358 <__udivdi3+0x118>
  801337:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80133a:	89 f9                	mov    %edi,%ecx
  80133c:	d3 e2                	shl    %cl,%edx
  80133e:	39 c2                	cmp    %eax,%edx
  801340:	73 07                	jae    801349 <__udivdi3+0x109>
  801342:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801345:	39 d6                	cmp    %edx,%esi
  801347:	74 0f                	je     801358 <__udivdi3+0x118>
  801349:	89 d8                	mov    %ebx,%eax
  80134b:	31 ff                	xor    %edi,%edi
  80134d:	e9 36 ff ff ff       	jmp    801288 <__udivdi3+0x48>
  801352:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  801358:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80135b:	31 ff                	xor    %edi,%edi
  80135d:	e9 26 ff ff ff       	jmp    801288 <__udivdi3+0x48>
  801362:	66 90                	xchg   %ax,%ax
  801364:	66 90                	xchg   %ax,%ax
  801366:	66 90                	xchg   %ax,%ax
  801368:	66 90                	xchg   %ax,%ax
  80136a:	66 90                	xchg   %ax,%ax
  80136c:	66 90                	xchg   %ax,%ax
  80136e:	66 90                	xchg   %ax,%ax

00801370 <__umoddi3>:
  801370:	f3 0f 1e fb          	endbr32
  801374:	55                   	push   %ebp
  801375:	89 e5                	mov    %esp,%ebp
  801377:	57                   	push   %edi
  801378:	56                   	push   %esi
  801379:	53                   	push   %ebx
  80137a:	83 ec 2c             	sub    $0x2c,%esp
  80137d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  801380:	8b 45 14             	mov    0x14(%ebp),%eax
  801383:	8b 75 08             	mov    0x8(%ebp),%esi
  801386:	8b 7d 10             	mov    0x10(%ebp),%edi
  801389:	89 da                	mov    %ebx,%edx
  80138b:	85 c0                	test   %eax,%eax
  80138d:	75 19                	jne    8013a8 <__umoddi3+0x38>
  80138f:	39 fb                	cmp    %edi,%ebx
  801391:	73 5d                	jae    8013f0 <__umoddi3+0x80>
  801393:	89 f0                	mov    %esi,%eax
  801395:	f7 f7                	div    %edi
  801397:	89 d0                	mov    %edx,%eax
  801399:	31 d2                	xor    %edx,%edx
  80139b:	83 c4 2c             	add    $0x2c,%esp
  80139e:	5b                   	pop    %ebx
  80139f:	5e                   	pop    %esi
  8013a0:	5f                   	pop    %edi
  8013a1:	5d                   	pop    %ebp
  8013a2:	c3                   	ret
  8013a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8013a8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  8013ab:	39 c3                	cmp    %eax,%ebx
  8013ad:	73 11                	jae    8013c0 <__umoddi3+0x50>
  8013af:	89 f0                	mov    %esi,%eax
  8013b1:	83 c4 2c             	add    $0x2c,%esp
  8013b4:	5b                   	pop    %ebx
  8013b5:	5e                   	pop    %esi
  8013b6:	5f                   	pop    %edi
  8013b7:	5d                   	pop    %ebp
  8013b8:	c3                   	ret
  8013b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  8013c0:	0f bd c8             	bsr    %eax,%ecx
  8013c3:	83 f1 1f             	xor    $0x1f,%ecx
  8013c6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  8013c9:	75 45                	jne    801410 <__umoddi3+0xa0>
  8013cb:	39 d8                	cmp    %ebx,%eax
  8013cd:	0f 82 d5 00 00 00    	jb     8014a8 <__umoddi3+0x138>
  8013d3:	39 fe                	cmp    %edi,%esi
  8013d5:	0f 83 cd 00 00 00    	jae    8014a8 <__umoddi3+0x138>
  8013db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013de:	83 c4 2c             	add    $0x2c,%esp
  8013e1:	5b                   	pop    %ebx
  8013e2:	5e                   	pop    %esi
  8013e3:	5f                   	pop    %edi
  8013e4:	5d                   	pop    %ebp
  8013e5:	c3                   	ret
  8013e6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  8013ed:	00 
  8013ee:	66 90                	xchg   %ax,%ax
  8013f0:	89 f9                	mov    %edi,%ecx
  8013f2:	85 ff                	test   %edi,%edi
  8013f4:	75 0b                	jne    801401 <__umoddi3+0x91>
  8013f6:	b8 01 00 00 00       	mov    $0x1,%eax
  8013fb:	31 d2                	xor    %edx,%edx
  8013fd:	f7 f7                	div    %edi
  8013ff:	89 c1                	mov    %eax,%ecx
  801401:	89 d8                	mov    %ebx,%eax
  801403:	31 d2                	xor    %edx,%edx
  801405:	f7 f1                	div    %ecx
  801407:	89 f0                	mov    %esi,%eax
  801409:	f7 f1                	div    %ecx
  80140b:	eb 8a                	jmp    801397 <__umoddi3+0x27>
  80140d:	8d 76 00             	lea    0x0(%esi),%esi
  801410:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  801413:	ba 20 00 00 00       	mov    $0x20,%edx
  801418:	29 ca                	sub    %ecx,%edx
  80141a:	d3 e0                	shl    %cl,%eax
  80141c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80141f:	89 d1                	mov    %edx,%ecx
  801421:	89 f8                	mov    %edi,%eax
  801423:	d3 e8                	shr    %cl,%eax
  801425:	89 55 e0             	mov    %edx,-0x20(%ebp)
  801428:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80142c:	89 c2                	mov    %eax,%edx
  80142e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801431:	d3 e7                	shl    %cl,%edi
  801433:	09 c2                	or     %eax,%edx
  801435:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801438:	89 7d d8             	mov    %edi,-0x28(%ebp)
  80143b:	89 f7                	mov    %esi,%edi
  80143d:	89 55 dc             	mov    %edx,-0x24(%ebp)
  801440:	89 da                	mov    %ebx,%edx
  801442:	89 c1                	mov    %eax,%ecx
  801444:	d3 ea                	shr    %cl,%edx
  801446:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  80144a:	d3 e3                	shl    %cl,%ebx
  80144c:	89 c1                	mov    %eax,%ecx
  80144e:	d3 ef                	shr    %cl,%edi
  801450:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  801454:	89 f8                	mov    %edi,%eax
  801456:	d3 e6                	shl    %cl,%esi
  801458:	09 d8                	or     %ebx,%eax
  80145a:	f7 75 dc             	divl   -0x24(%ebp)
  80145d:	89 d3                	mov    %edx,%ebx
  80145f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  801462:	89 f7                	mov    %esi,%edi
  801464:	f7 65 d8             	mull   -0x28(%ebp)
  801467:	89 c6                	mov    %eax,%esi
  801469:	89 d1                	mov    %edx,%ecx
  80146b:	39 d3                	cmp    %edx,%ebx
  80146d:	72 06                	jb     801475 <__umoddi3+0x105>
  80146f:	75 0e                	jne    80147f <__umoddi3+0x10f>
  801471:	39 c7                	cmp    %eax,%edi
  801473:	73 0a                	jae    80147f <__umoddi3+0x10f>
  801475:	2b 45 d8             	sub    -0x28(%ebp),%eax
  801478:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  80147b:	89 d1                	mov    %edx,%ecx
  80147d:	89 c6                	mov    %eax,%esi
  80147f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801482:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  801485:	29 f0                	sub    %esi,%eax
  801487:	19 cb                	sbb    %ecx,%ebx
  801489:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  80148d:	89 da                	mov    %ebx,%edx
  80148f:	d3 e2                	shl    %cl,%edx
  801491:	89 f9                	mov    %edi,%ecx
  801493:	d3 e8                	shr    %cl,%eax
  801495:	d3 eb                	shr    %cl,%ebx
  801497:	09 d0                	or     %edx,%eax
  801499:	89 da                	mov    %ebx,%edx
  80149b:	83 c4 2c             	add    $0x2c,%esp
  80149e:	5b                   	pop    %ebx
  80149f:	5e                   	pop    %esi
  8014a0:	5f                   	pop    %edi
  8014a1:	5d                   	pop    %ebp
  8014a2:	c3                   	ret
  8014a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  8014a8:	89 da                	mov    %ebx,%edx
  8014aa:	29 fe                	sub    %edi,%esi
  8014ac:	19 c2                	sbb    %eax,%edx
  8014ae:	89 75 e0             	mov    %esi,-0x20(%ebp)
  8014b1:	e9 25 ff ff ff       	jmp    8013db <__umoddi3+0x6b>
