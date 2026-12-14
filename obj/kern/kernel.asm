
obj/kern/kernel:     formato del fichero elf32-i386


Desensamblado de la sección .text:

f0100000 <_start+0xeffffff4>:
f0100000:	02 b0 ad 1b 00 00    	add    0x1bad(%eax),%dh
f0100006:	00 00                	add    %al,(%eax)
f0100008:	fe 4f 52             	decb   0x52(%edi)
f010000b:	e4                   	.byte 0xe4

f010000c <entry>:
f010000c:	66 c7 05 72 04 00 00 	movw   $0x1234,0x472
f0100013:	34 12 
f0100015:	b8 00 10 11 00       	mov    $0x111000,%eax
f010001a:	0f 22 d8             	mov    %eax,%cr3
f010001d:	0f 20 e0             	mov    %cr4,%eax
f0100020:	83 c8 10             	or     $0x10,%eax
f0100023:	0f 22 e0             	mov    %eax,%cr4
f0100026:	0f 20 c0             	mov    %cr0,%eax
f0100029:	0d 01 00 01 80       	or     $0x80010001,%eax
f010002e:	0f 22 c0             	mov    %eax,%cr0
f0100031:	b8 38 00 10 f0       	mov    $0xf0100038,%eax
f0100036:	ff e0                	jmp    *%eax

f0100038 <relocated>:
f0100038:	bd 00 00 00 00       	mov    $0x0,%ebp
f010003d:	bc 00 10 11 f0       	mov    $0xf0111000,%esp
f0100042:	e8 82 01 00 00       	call   f01001c9 <i386_init>

f0100047 <spin>:
f0100047:	eb fe                	jmp    f0100047 <spin>

f0100049 <lcr3>:
f0100049:	0f 22 d8             	mov    %eax,%cr3
f010004c:	c3                   	ret

f010004d <xchg>:
f010004d:	89 c1                	mov    %eax,%ecx
f010004f:	89 d0                	mov    %edx,%eax
f0100051:	f0 87 01             	lock xchg %eax,(%ecx)
f0100054:	c3                   	ret

f0100055 <lock_kernel>:
f0100055:	55                   	push   %ebp
f0100056:	89 e5                	mov    %esp,%ebp
f0100058:	83 ec 14             	sub    $0x14,%esp
f010005b:	68 c0 23 11 f0       	push   $0xf01123c0
f0100060:	e8 97 60 00 00       	call   f01060fc <spin_lock>
f0100065:	83 c4 10             	add    $0x10,%esp
f0100068:	c9                   	leave
f0100069:	c3                   	ret

f010006a <_panic>:
f010006a:	55                   	push   %ebp
f010006b:	89 e5                	mov    %esp,%ebp
f010006d:	53                   	push   %ebx
f010006e:	83 ec 04             	sub    $0x4,%esp
f0100071:	83 3d 00 10 19 f0 00 	cmpl   $0x0,0xf0191000
f0100078:	74 0f                	je     f0100089 <_panic+0x1f>
f010007a:	83 ec 0c             	sub    $0xc,%esp
f010007d:	6a 00                	push   $0x0
f010007f:	e8 76 0a 00 00       	call   f0100afa <monitor>
f0100084:	83 c4 10             	add    $0x10,%esp
f0100087:	eb f1                	jmp    f010007a <_panic+0x10>
f0100089:	8b 45 10             	mov    0x10(%ebp),%eax
f010008c:	a3 00 10 19 f0       	mov    %eax,0xf0191000
f0100091:	fa                   	cli
f0100092:	fc                   	cld
f0100093:	8d 5d 14             	lea    0x14(%ebp),%ebx
f0100096:	e8 69 5d 00 00       	call   f0105e04 <cpunum>
f010009b:	ff 75 0c             	push   0xc(%ebp)
f010009e:	ff 75 08             	push   0x8(%ebp)
f01000a1:	50                   	push   %eax
f01000a2:	68 e0 64 10 f0       	push   $0xf01064e0
f01000a7:	e8 25 37 00 00       	call   f01037d1 <cprintf>
f01000ac:	83 c4 08             	add    $0x8,%esp
f01000af:	53                   	push   %ebx
f01000b0:	ff 75 10             	push   0x10(%ebp)
f01000b3:	e8 f3 36 00 00       	call   f01037ab <vcprintf>
f01000b8:	c7 04 24 86 73 10 f0 	movl   $0xf0107386,(%esp)
f01000bf:	e8 0d 37 00 00       	call   f01037d1 <cprintf>
f01000c4:	83 c4 10             	add    $0x10,%esp
f01000c7:	eb b1                	jmp    f010007a <_panic+0x10>

f01000c9 <_kaddr>:
f01000c9:	55                   	push   %ebp
f01000ca:	89 e5                	mov    %esp,%ebp
f01000cc:	53                   	push   %ebx
f01000cd:	83 ec 04             	sub    $0x4,%esp
f01000d0:	89 cb                	mov    %ecx,%ebx
f01000d2:	c1 eb 0c             	shr    $0xc,%ebx
f01000d5:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f01000db:	73 0b                	jae    f01000e8 <_kaddr+0x1f>
f01000dd:	8d 81 00 00 00 f0    	lea    -0x10000000(%ecx),%eax
f01000e3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01000e6:	c9                   	leave
f01000e7:	c3                   	ret
f01000e8:	51                   	push   %ecx
f01000e9:	68 0c 65 10 f0       	push   $0xf010650c
f01000ee:	52                   	push   %edx
f01000ef:	50                   	push   %eax
f01000f0:	e8 75 ff ff ff       	call   f010006a <_panic>

f01000f5 <_paddr>:
f01000f5:	81 f9 ff ff ff ef    	cmp    $0xefffffff,%ecx
f01000fb:	76 07                	jbe    f0100104 <_paddr+0xf>
f01000fd:	8d 81 00 00 00 10    	lea    0x10000000(%ecx),%eax
f0100103:	c3                   	ret
f0100104:	55                   	push   %ebp
f0100105:	89 e5                	mov    %esp,%ebp
f0100107:	83 ec 08             	sub    $0x8,%esp
f010010a:	51                   	push   %ecx
f010010b:	68 30 65 10 f0       	push   $0xf0106530
f0100110:	52                   	push   %edx
f0100111:	50                   	push   %eax
f0100112:	e8 53 ff ff ff       	call   f010006a <_panic>

f0100117 <boot_aps>:
f0100117:	55                   	push   %ebp
f0100118:	89 e5                	mov    %esp,%ebp
f010011a:	56                   	push   %esi
f010011b:	53                   	push   %ebx
f010011c:	b9 00 70 00 00       	mov    $0x7000,%ecx
f0100121:	ba 5e 00 00 00       	mov    $0x5e,%edx
f0100126:	b8 8c 73 10 f0       	mov    $0xf010738c,%eax
f010012b:	e8 99 ff ff ff       	call   f01000c9 <_kaddr>
f0100130:	89 c6                	mov    %eax,%esi
f0100132:	83 ec 04             	sub    $0x4,%esp
f0100135:	b8 06 5a 10 f0       	mov    $0xf0105a06,%eax
f010013a:	2d 84 59 10 f0       	sub    $0xf0105984,%eax
f010013f:	50                   	push   %eax
f0100140:	68 84 59 10 f0       	push   $0xf0105984
f0100145:	56                   	push   %esi
f0100146:	e8 8e 56 00 00       	call   f01057d9 <memmove>
f010014b:	83 c4 10             	add    $0x10,%esp
f010014e:	bb 20 20 1d f0       	mov    $0xf01d2020,%ebx
f0100153:	eb 03                	jmp    f0100158 <boot_aps+0x41>
f0100155:	83 c3 74             	add    $0x74,%ebx
f0100158:	6b 05 00 20 1d f0 74 	imul   $0x74,0xf01d2000,%eax
f010015f:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f0100164:	39 c3                	cmp    %eax,%ebx
f0100166:	73 5a                	jae    f01001c2 <boot_aps+0xab>
f0100168:	e8 97 5c 00 00       	call   f0105e04 <cpunum>
f010016d:	6b c0 74             	imul   $0x74,%eax,%eax
f0100170:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f0100175:	39 c3                	cmp    %eax,%ebx
f0100177:	74 dc                	je     f0100155 <boot_aps+0x3e>
f0100179:	89 d8                	mov    %ebx,%eax
f010017b:	2d 20 20 1d f0       	sub    $0xf01d2020,%eax
f0100180:	c1 f8 02             	sar    $0x2,%eax
f0100183:	69 c0 35 c2 72 4f    	imul   $0x4f72c235,%eax,%eax
f0100189:	c1 e0 0f             	shl    $0xf,%eax
f010018c:	8d 80 00 a0 19 f0    	lea    -0xfe66000(%eax),%eax
f0100192:	a3 04 10 19 f0       	mov    %eax,0xf0191004
f0100197:	89 f1                	mov    %esi,%ecx
f0100199:	ba 69 00 00 00       	mov    $0x69,%edx
f010019e:	b8 8c 73 10 f0       	mov    $0xf010738c,%eax
f01001a3:	e8 4d ff ff ff       	call   f01000f5 <_paddr>
f01001a8:	83 ec 08             	sub    $0x8,%esp
f01001ab:	50                   	push   %eax
f01001ac:	0f b6 03             	movzbl (%ebx),%eax
f01001af:	50                   	push   %eax
f01001b0:	e8 b7 5d 00 00       	call   f0105f6c <lapic_startap>
f01001b5:	83 c4 10             	add    $0x10,%esp
f01001b8:	8b 43 04             	mov    0x4(%ebx),%eax
f01001bb:	83 f8 01             	cmp    $0x1,%eax
f01001be:	75 f8                	jne    f01001b8 <boot_aps+0xa1>
f01001c0:	eb 93                	jmp    f0100155 <boot_aps+0x3e>
f01001c2:	8d 65 f8             	lea    -0x8(%ebp),%esp
f01001c5:	5b                   	pop    %ebx
f01001c6:	5e                   	pop    %esi
f01001c7:	5d                   	pop    %ebp
f01001c8:	c3                   	ret

f01001c9 <i386_init>:
f01001c9:	55                   	push   %ebp
f01001ca:	89 e5                	mov    %esp,%ebp
f01001cc:	83 ec 0c             	sub    $0xc,%esp
f01001cf:	b8 c8 23 1d f0       	mov    $0xf01d23c8,%eax
f01001d4:	2d 00 10 19 f0       	sub    $0xf0191000,%eax
f01001d9:	50                   	push   %eax
f01001da:	6a 00                	push   $0x0
f01001dc:	68 00 10 19 f0       	push   $0xf0191000
f01001e1:	e8 ba 55 00 00       	call   f01057a0 <memset>
f01001e6:	e8 bc 06 00 00       	call   f01008a7 <cons_init>
f01001eb:	83 c4 08             	add    $0x8,%esp
f01001ee:	68 ac 1a 00 00       	push   $0x1aac
f01001f3:	68 98 73 10 f0       	push   $0xf0107398
f01001f8:	e8 d4 35 00 00       	call   f01037d1 <cprintf>
f01001fd:	e8 a8 29 00 00       	call   f0102baa <mem_init>
f0100202:	e8 80 2f 00 00       	call   f0103187 <env_init>
f0100207:	e8 dc 36 00 00       	call   f01038e8 <trap_init>
f010020c:	e8 3a 5a 00 00       	call   f0105c4b <mp_init>
f0100211:	e8 04 5c 00 00       	call   f0105e1a <lapic_init>
f0100216:	e8 74 34 00 00       	call   f010368f <pic_init>
f010021b:	e8 35 fe ff ff       	call   f0100055 <lock_kernel>
f0100220:	e8 f2 fe ff ff       	call   f0100117 <boot_aps>
f0100225:	83 c4 08             	add    $0x8,%esp
f0100228:	6a 00                	push   $0x0
f010022a:	68 40 83 16 f0       	push   $0xf0168340
f010022f:	e8 9f 30 00 00       	call   f01032d3 <env_create>
f0100234:	e8 42 42 00 00       	call   f010447b <sched_yield>

f0100239 <mp_main>:
f0100239:	55                   	push   %ebp
f010023a:	89 e5                	mov    %esp,%ebp
f010023c:	83 ec 08             	sub    $0x8,%esp
f010023f:	8b 0d 5c 12 19 f0    	mov    0xf019125c,%ecx
f0100245:	ba 75 00 00 00       	mov    $0x75,%edx
f010024a:	b8 8c 73 10 f0       	mov    $0xf010738c,%eax
f010024f:	e8 a1 fe ff ff       	call   f01000f5 <_paddr>
f0100254:	e8 f0 fd ff ff       	call   f0100049 <lcr3>
f0100259:	e8 a6 5b 00 00       	call   f0105e04 <cpunum>
f010025e:	83 ec 08             	sub    $0x8,%esp
f0100261:	50                   	push   %eax
f0100262:	68 b3 73 10 f0       	push   $0xf01073b3
f0100267:	e8 65 35 00 00       	call   f01037d1 <cprintf>
f010026c:	e8 a9 5b 00 00       	call   f0105e1a <lapic_init>
f0100271:	e8 da 2e 00 00       	call   f0103150 <env_init_percpu>
f0100276:	e8 c4 35 00 00       	call   f010383f <trap_init_percpu>
f010027b:	e8 84 5b 00 00       	call   f0105e04 <cpunum>
f0100280:	6b c0 74             	imul   $0x74,%eax,%eax
f0100283:	05 24 20 1d f0       	add    $0xf01d2024,%eax
f0100288:	ba 01 00 00 00       	mov    $0x1,%edx
f010028d:	e8 bb fd ff ff       	call   f010004d <xchg>
f0100292:	e8 be fd ff ff       	call   f0100055 <lock_kernel>
f0100297:	e8 df 41 00 00       	call   f010447b <sched_yield>

f010029c <_warn>:
f010029c:	55                   	push   %ebp
f010029d:	89 e5                	mov    %esp,%ebp
f010029f:	53                   	push   %ebx
f01002a0:	83 ec 08             	sub    $0x8,%esp
f01002a3:	8d 5d 14             	lea    0x14(%ebp),%ebx
f01002a6:	ff 75 0c             	push   0xc(%ebp)
f01002a9:	ff 75 08             	push   0x8(%ebp)
f01002ac:	68 c9 73 10 f0       	push   $0xf01073c9
f01002b1:	e8 1b 35 00 00       	call   f01037d1 <cprintf>
f01002b6:	83 c4 08             	add    $0x8,%esp
f01002b9:	53                   	push   %ebx
f01002ba:	ff 75 10             	push   0x10(%ebp)
f01002bd:	e8 e9 34 00 00       	call   f01037ab <vcprintf>
f01002c2:	c7 04 24 6d 77 10 f0 	movl   $0xf010776d,(%esp)
f01002c9:	e8 03 35 00 00       	call   f01037d1 <cprintf>
f01002ce:	83 c4 10             	add    $0x10,%esp
f01002d1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01002d4:	c9                   	leave
f01002d5:	c3                   	ret

f01002d6 <inb>:
f01002d6:	89 c2                	mov    %eax,%edx
f01002d8:	ec                   	in     (%dx),%al
f01002d9:	c3                   	ret

f01002da <outb>:
f01002da:	89 c1                	mov    %eax,%ecx
f01002dc:	89 d0                	mov    %edx,%eax
f01002de:	89 ca                	mov    %ecx,%edx
f01002e0:	ee                   	out    %al,(%dx)
f01002e1:	c3                   	ret

f01002e2 <delay>:
f01002e2:	55                   	push   %ebp
f01002e3:	89 e5                	mov    %esp,%ebp
f01002e5:	83 ec 08             	sub    $0x8,%esp
f01002e8:	b8 84 00 00 00       	mov    $0x84,%eax
f01002ed:	e8 e4 ff ff ff       	call   f01002d6 <inb>
f01002f2:	b8 84 00 00 00       	mov    $0x84,%eax
f01002f7:	e8 da ff ff ff       	call   f01002d6 <inb>
f01002fc:	b8 84 00 00 00       	mov    $0x84,%eax
f0100301:	e8 d0 ff ff ff       	call   f01002d6 <inb>
f0100306:	b8 84 00 00 00       	mov    $0x84,%eax
f010030b:	e8 c6 ff ff ff       	call   f01002d6 <inb>
f0100310:	c9                   	leave
f0100311:	c3                   	ret

f0100312 <serial_proc_data>:
f0100312:	55                   	push   %ebp
f0100313:	89 e5                	mov    %esp,%ebp
f0100315:	83 ec 08             	sub    $0x8,%esp
f0100318:	b8 fd 03 00 00       	mov    $0x3fd,%eax
f010031d:	e8 b4 ff ff ff       	call   f01002d6 <inb>
f0100322:	a8 01                	test   $0x1,%al
f0100324:	74 0f                	je     f0100335 <serial_proc_data+0x23>
f0100326:	b8 f8 03 00 00       	mov    $0x3f8,%eax
f010032b:	e8 a6 ff ff ff       	call   f01002d6 <inb>
f0100330:	0f b6 c0             	movzbl %al,%eax
f0100333:	c9                   	leave
f0100334:	c3                   	ret
f0100335:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f010033a:	eb f7                	jmp    f0100333 <serial_proc_data+0x21>

f010033c <serial_putc>:
f010033c:	55                   	push   %ebp
f010033d:	89 e5                	mov    %esp,%ebp
f010033f:	56                   	push   %esi
f0100340:	53                   	push   %ebx
f0100341:	89 c6                	mov    %eax,%esi
f0100343:	bb 00 00 00 00       	mov    $0x0,%ebx
f0100348:	b8 fd 03 00 00       	mov    $0x3fd,%eax
f010034d:	e8 84 ff ff ff       	call   f01002d6 <inb>
f0100352:	a8 20                	test   $0x20,%al
f0100354:	75 12                	jne    f0100368 <serial_putc+0x2c>
f0100356:	81 fb ff 31 00 00    	cmp    $0x31ff,%ebx
f010035c:	7f 0a                	jg     f0100368 <serial_putc+0x2c>
f010035e:	e8 7f ff ff ff       	call   f01002e2 <delay>
f0100363:	83 c3 01             	add    $0x1,%ebx
f0100366:	eb e0                	jmp    f0100348 <serial_putc+0xc>
f0100368:	89 f0                	mov    %esi,%eax
f010036a:	0f b6 d0             	movzbl %al,%edx
f010036d:	b8 f8 03 00 00       	mov    $0x3f8,%eax
f0100372:	e8 63 ff ff ff       	call   f01002da <outb>
f0100377:	5b                   	pop    %ebx
f0100378:	5e                   	pop    %esi
f0100379:	5d                   	pop    %ebp
f010037a:	c3                   	ret

f010037b <serial_init>:
f010037b:	55                   	push   %ebp
f010037c:	89 e5                	mov    %esp,%ebp
f010037e:	83 ec 08             	sub    $0x8,%esp
f0100381:	ba 00 00 00 00       	mov    $0x0,%edx
f0100386:	b8 fa 03 00 00       	mov    $0x3fa,%eax
f010038b:	e8 4a ff ff ff       	call   f01002da <outb>
f0100390:	ba 80 00 00 00       	mov    $0x80,%edx
f0100395:	b8 fb 03 00 00       	mov    $0x3fb,%eax
f010039a:	e8 3b ff ff ff       	call   f01002da <outb>
f010039f:	ba 0c 00 00 00       	mov    $0xc,%edx
f01003a4:	b8 f8 03 00 00       	mov    $0x3f8,%eax
f01003a9:	e8 2c ff ff ff       	call   f01002da <outb>
f01003ae:	ba 00 00 00 00       	mov    $0x0,%edx
f01003b3:	b8 f9 03 00 00       	mov    $0x3f9,%eax
f01003b8:	e8 1d ff ff ff       	call   f01002da <outb>
f01003bd:	ba 03 00 00 00       	mov    $0x3,%edx
f01003c2:	b8 fb 03 00 00       	mov    $0x3fb,%eax
f01003c7:	e8 0e ff ff ff       	call   f01002da <outb>
f01003cc:	ba 00 00 00 00       	mov    $0x0,%edx
f01003d1:	b8 fc 03 00 00       	mov    $0x3fc,%eax
f01003d6:	e8 ff fe ff ff       	call   f01002da <outb>
f01003db:	ba 01 00 00 00       	mov    $0x1,%edx
f01003e0:	b8 f9 03 00 00       	mov    $0x3f9,%eax
f01003e5:	e8 f0 fe ff ff       	call   f01002da <outb>
f01003ea:	b8 fd 03 00 00       	mov    $0x3fd,%eax
f01003ef:	e8 e2 fe ff ff       	call   f01002d6 <inb>
f01003f4:	3c ff                	cmp    $0xff,%al
f01003f6:	0f 95 05 54 12 19 f0 	setne  0xf0191254
f01003fd:	b8 fa 03 00 00       	mov    $0x3fa,%eax
f0100402:	e8 cf fe ff ff       	call   f01002d6 <inb>
f0100407:	b8 f8 03 00 00       	mov    $0x3f8,%eax
f010040c:	e8 c5 fe ff ff       	call   f01002d6 <inb>
f0100411:	c9                   	leave
f0100412:	c3                   	ret

f0100413 <lpt_putc>:
f0100413:	55                   	push   %ebp
f0100414:	89 e5                	mov    %esp,%ebp
f0100416:	56                   	push   %esi
f0100417:	53                   	push   %ebx
f0100418:	89 c6                	mov    %eax,%esi
f010041a:	bb 00 00 00 00       	mov    $0x0,%ebx
f010041f:	b8 79 03 00 00       	mov    $0x379,%eax
f0100424:	e8 ad fe ff ff       	call   f01002d6 <inb>
f0100429:	81 fb ff 31 00 00    	cmp    $0x31ff,%ebx
f010042f:	7f 0e                	jg     f010043f <lpt_putc+0x2c>
f0100431:	84 c0                	test   %al,%al
f0100433:	78 0a                	js     f010043f <lpt_putc+0x2c>
f0100435:	e8 a8 fe ff ff       	call   f01002e2 <delay>
f010043a:	83 c3 01             	add    $0x1,%ebx
f010043d:	eb e0                	jmp    f010041f <lpt_putc+0xc>
f010043f:	89 f0                	mov    %esi,%eax
f0100441:	0f b6 d0             	movzbl %al,%edx
f0100444:	b8 78 03 00 00       	mov    $0x378,%eax
f0100449:	e8 8c fe ff ff       	call   f01002da <outb>
f010044e:	ba 0d 00 00 00       	mov    $0xd,%edx
f0100453:	b8 7a 03 00 00       	mov    $0x37a,%eax
f0100458:	e8 7d fe ff ff       	call   f01002da <outb>
f010045d:	ba 08 00 00 00       	mov    $0x8,%edx
f0100462:	b8 7a 03 00 00       	mov    $0x37a,%eax
f0100467:	e8 6e fe ff ff       	call   f01002da <outb>
f010046c:	5b                   	pop    %ebx
f010046d:	5e                   	pop    %esi
f010046e:	5d                   	pop    %ebp
f010046f:	c3                   	ret

f0100470 <cga_init>:
f0100470:	55                   	push   %ebp
f0100471:	89 e5                	mov    %esp,%ebp
f0100473:	57                   	push   %edi
f0100474:	56                   	push   %esi
f0100475:	53                   	push   %ebx
f0100476:	83 ec 1c             	sub    $0x1c,%esp
f0100479:	0f b7 15 00 80 0b f0 	movzwl 0xf00b8000,%edx
f0100480:	66 c7 05 00 80 0b f0 	movw   $0xa55a,0xf00b8000
f0100487:	5a a5 
f0100489:	0f b7 05 00 80 0b f0 	movzwl 0xf00b8000,%eax
f0100490:	be b4 03 00 00       	mov    $0x3b4,%esi
f0100495:	c7 45 e4 00 00 0b f0 	movl   $0xf00b0000,-0x1c(%ebp)
f010049c:	66 3d 5a a5          	cmp    $0xa55a,%ax
f01004a0:	74 51                	je     f01004f3 <cga_init+0x83>
f01004a2:	89 35 50 12 19 f0    	mov    %esi,0xf0191250
f01004a8:	ba 0e 00 00 00       	mov    $0xe,%edx
f01004ad:	89 f0                	mov    %esi,%eax
f01004af:	e8 26 fe ff ff       	call   f01002da <outb>
f01004b4:	8d 7e 01             	lea    0x1(%esi),%edi
f01004b7:	89 f8                	mov    %edi,%eax
f01004b9:	e8 18 fe ff ff       	call   f01002d6 <inb>
f01004be:	0f b6 d8             	movzbl %al,%ebx
f01004c1:	c1 e3 08             	shl    $0x8,%ebx
f01004c4:	ba 0f 00 00 00       	mov    $0xf,%edx
f01004c9:	89 f0                	mov    %esi,%eax
f01004cb:	e8 0a fe ff ff       	call   f01002da <outb>
f01004d0:	89 f8                	mov    %edi,%eax
f01004d2:	e8 ff fd ff ff       	call   f01002d6 <inb>
f01004d7:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f01004da:	89 0d 4c 12 19 f0    	mov    %ecx,0xf019124c
f01004e0:	0f b6 c0             	movzbl %al,%eax
f01004e3:	09 d8                	or     %ebx,%eax
f01004e5:	66 a3 48 12 19 f0    	mov    %ax,0xf0191248
f01004eb:	83 c4 1c             	add    $0x1c,%esp
f01004ee:	5b                   	pop    %ebx
f01004ef:	5e                   	pop    %esi
f01004f0:	5f                   	pop    %edi
f01004f1:	5d                   	pop    %ebp
f01004f2:	c3                   	ret
f01004f3:	66 89 15 00 80 0b f0 	mov    %dx,0xf00b8000
f01004fa:	be d4 03 00 00       	mov    $0x3d4,%esi
f01004ff:	c7 45 e4 00 80 0b f0 	movl   $0xf00b8000,-0x1c(%ebp)
f0100506:	eb 9a                	jmp    f01004a2 <cga_init+0x32>

f0100508 <cons_intr>:
f0100508:	55                   	push   %ebp
f0100509:	89 e5                	mov    %esp,%ebp
f010050b:	53                   	push   %ebx
f010050c:	83 ec 04             	sub    $0x4,%esp
f010050f:	89 c3                	mov    %eax,%ebx
f0100511:	eb 23                	jmp    f0100536 <cons_intr+0x2e>
f0100513:	8b 0d 44 12 19 f0    	mov    0xf0191244,%ecx
f0100519:	8d 51 01             	lea    0x1(%ecx),%edx
f010051c:	88 81 40 10 19 f0    	mov    %al,-0xfe6efc0(%ecx)
f0100522:	81 fa 00 02 00 00    	cmp    $0x200,%edx
f0100528:	b8 00 00 00 00       	mov    $0x0,%eax
f010052d:	0f 44 d0             	cmove  %eax,%edx
f0100530:	89 15 44 12 19 f0    	mov    %edx,0xf0191244
f0100536:	ff d3                	call   *%ebx
f0100538:	83 f8 ff             	cmp    $0xffffffff,%eax
f010053b:	74 06                	je     f0100543 <cons_intr+0x3b>
f010053d:	85 c0                	test   %eax,%eax
f010053f:	75 d2                	jne    f0100513 <cons_intr+0xb>
f0100541:	eb f3                	jmp    f0100536 <cons_intr+0x2e>
f0100543:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100546:	c9                   	leave
f0100547:	c3                   	ret

f0100548 <kbd_proc_data>:
f0100548:	55                   	push   %ebp
f0100549:	89 e5                	mov    %esp,%ebp
f010054b:	53                   	push   %ebx
f010054c:	83 ec 04             	sub    $0x4,%esp
f010054f:	b8 64 00 00 00       	mov    $0x64,%eax
f0100554:	e8 7d fd ff ff       	call   f01002d6 <inb>
f0100559:	a8 01                	test   $0x1,%al
f010055b:	0f 84 f7 00 00 00    	je     f0100658 <kbd_proc_data+0x110>
f0100561:	a8 20                	test   $0x20,%al
f0100563:	0f 85 f6 00 00 00    	jne    f010065f <kbd_proc_data+0x117>
f0100569:	b8 60 00 00 00       	mov    $0x60,%eax
f010056e:	e8 63 fd ff ff       	call   f01002d6 <inb>
f0100573:	3c e0                	cmp    $0xe0,%al
f0100575:	74 61                	je     f01005d8 <kbd_proc_data+0x90>
f0100577:	84 c0                	test   %al,%al
f0100579:	78 70                	js     f01005eb <kbd_proc_data+0xa3>
f010057b:	8b 15 20 10 19 f0    	mov    0xf0191020,%edx
f0100581:	f6 c2 40             	test   $0x40,%dl
f0100584:	74 0c                	je     f0100592 <kbd_proc_data+0x4a>
f0100586:	83 c8 80             	or     $0xffffff80,%eax
f0100589:	83 e2 bf             	and    $0xffffffbf,%edx
f010058c:	89 15 20 10 19 f0    	mov    %edx,0xf0191020
f0100592:	0f b6 c0             	movzbl %al,%eax
f0100595:	0f b6 90 60 7e 10 f0 	movzbl -0xfef81a0(%eax),%edx
f010059c:	0b 15 20 10 19 f0    	or     0xf0191020,%edx
f01005a2:	0f b6 88 60 7d 10 f0 	movzbl -0xfef82a0(%eax),%ecx
f01005a9:	31 ca                	xor    %ecx,%edx
f01005ab:	89 15 20 10 19 f0    	mov    %edx,0xf0191020
f01005b1:	89 d1                	mov    %edx,%ecx
f01005b3:	83 e1 03             	and    $0x3,%ecx
f01005b6:	8b 0c 8d 40 7d 10 f0 	mov    -0xfef82c0(,%ecx,4),%ecx
f01005bd:	0f b6 04 01          	movzbl (%ecx,%eax,1),%eax
f01005c1:	0f b6 d8             	movzbl %al,%ebx
f01005c4:	f6 c2 08             	test   $0x8,%dl
f01005c7:	74 5f                	je     f0100628 <kbd_proc_data+0xe0>
f01005c9:	89 d8                	mov    %ebx,%eax
f01005cb:	8d 4b 9f             	lea    -0x61(%ebx),%ecx
f01005ce:	83 f9 19             	cmp    $0x19,%ecx
f01005d1:	77 49                	ja     f010061c <kbd_proc_data+0xd4>
f01005d3:	83 eb 20             	sub    $0x20,%ebx
f01005d6:	eb 0c                	jmp    f01005e4 <kbd_proc_data+0x9c>
f01005d8:	83 0d 20 10 19 f0 40 	orl    $0x40,0xf0191020
f01005df:	bb 00 00 00 00       	mov    $0x0,%ebx
f01005e4:	89 d8                	mov    %ebx,%eax
f01005e6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01005e9:	c9                   	leave
f01005ea:	c3                   	ret
f01005eb:	8b 15 20 10 19 f0    	mov    0xf0191020,%edx
f01005f1:	89 c1                	mov    %eax,%ecx
f01005f3:	83 e1 7f             	and    $0x7f,%ecx
f01005f6:	f6 c2 40             	test   $0x40,%dl
f01005f9:	0f 44 c1             	cmove  %ecx,%eax
f01005fc:	0f b6 c0             	movzbl %al,%eax
f01005ff:	0f b6 80 60 7e 10 f0 	movzbl -0xfef81a0(%eax),%eax
f0100606:	83 c8 40             	or     $0x40,%eax
f0100609:	0f b6 c0             	movzbl %al,%eax
f010060c:	f7 d0                	not    %eax
f010060e:	21 d0                	and    %edx,%eax
f0100610:	a3 20 10 19 f0       	mov    %eax,0xf0191020
f0100615:	bb 00 00 00 00       	mov    $0x0,%ebx
f010061a:	eb c8                	jmp    f01005e4 <kbd_proc_data+0x9c>
f010061c:	83 e8 41             	sub    $0x41,%eax
f010061f:	8d 4b 20             	lea    0x20(%ebx),%ecx
f0100622:	83 f8 1a             	cmp    $0x1a,%eax
f0100625:	0f 42 d9             	cmovb  %ecx,%ebx
f0100628:	f7 d2                	not    %edx
f010062a:	f6 c2 06             	test   $0x6,%dl
f010062d:	75 b5                	jne    f01005e4 <kbd_proc_data+0x9c>
f010062f:	81 fb e9 00 00 00    	cmp    $0xe9,%ebx
f0100635:	75 ad                	jne    f01005e4 <kbd_proc_data+0x9c>
f0100637:	83 ec 0c             	sub    $0xc,%esp
f010063a:	68 e3 73 10 f0       	push   $0xf01073e3
f010063f:	e8 8d 31 00 00       	call   f01037d1 <cprintf>
f0100644:	ba 03 00 00 00       	mov    $0x3,%edx
f0100649:	b8 92 00 00 00       	mov    $0x92,%eax
f010064e:	e8 87 fc ff ff       	call   f01002da <outb>
f0100653:	83 c4 10             	add    $0x10,%esp
f0100656:	eb 8c                	jmp    f01005e4 <kbd_proc_data+0x9c>
f0100658:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
f010065d:	eb 85                	jmp    f01005e4 <kbd_proc_data+0x9c>
f010065f:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
f0100664:	e9 7b ff ff ff       	jmp    f01005e4 <kbd_proc_data+0x9c>

f0100669 <cga_putc>:
f0100669:	55                   	push   %ebp
f010066a:	89 e5                	mov    %esp,%ebp
f010066c:	57                   	push   %edi
f010066d:	56                   	push   %esi
f010066e:	53                   	push   %ebx
f010066f:	83 ec 0c             	sub    $0xc,%esp
f0100672:	89 c2                	mov    %eax,%edx
f0100674:	80 ce 07             	or     $0x7,%dh
f0100677:	3d 00 01 00 00       	cmp    $0x100,%eax
f010067c:	0f 42 c2             	cmovb  %edx,%eax
f010067f:	3c 0a                	cmp    $0xa,%al
f0100681:	0f 84 f0 00 00 00    	je     f0100777 <cga_putc+0x10e>
f0100687:	0f b6 d0             	movzbl %al,%edx
f010068a:	83 fa 0a             	cmp    $0xa,%edx
f010068d:	7f 46                	jg     f01006d5 <cga_putc+0x6c>
f010068f:	83 fa 08             	cmp    $0x8,%edx
f0100692:	0f 84 b5 00 00 00    	je     f010074d <cga_putc+0xe4>
f0100698:	83 fa 09             	cmp    $0x9,%edx
f010069b:	0f 85 e3 00 00 00    	jne    f0100784 <cga_putc+0x11b>
f01006a1:	b8 20 00 00 00       	mov    $0x20,%eax
f01006a6:	e8 46 01 00 00       	call   f01007f1 <cons_putc>
f01006ab:	b8 20 00 00 00       	mov    $0x20,%eax
f01006b0:	e8 3c 01 00 00       	call   f01007f1 <cons_putc>
f01006b5:	b8 20 00 00 00       	mov    $0x20,%eax
f01006ba:	e8 32 01 00 00       	call   f01007f1 <cons_putc>
f01006bf:	b8 20 00 00 00       	mov    $0x20,%eax
f01006c4:	e8 28 01 00 00       	call   f01007f1 <cons_putc>
f01006c9:	b8 20 00 00 00       	mov    $0x20,%eax
f01006ce:	e8 1e 01 00 00       	call   f01007f1 <cons_putc>
f01006d3:	eb 25                	jmp    f01006fa <cga_putc+0x91>
f01006d5:	83 fa 0d             	cmp    $0xd,%edx
f01006d8:	0f 85 a6 00 00 00    	jne    f0100784 <cga_putc+0x11b>
f01006de:	0f b7 05 48 12 19 f0 	movzwl 0xf0191248,%eax
f01006e5:	69 c0 cd cc 00 00    	imul   $0xcccd,%eax,%eax
f01006eb:	c1 e8 16             	shr    $0x16,%eax
f01006ee:	8d 04 80             	lea    (%eax,%eax,4),%eax
f01006f1:	c1 e0 04             	shl    $0x4,%eax
f01006f4:	66 a3 48 12 19 f0    	mov    %ax,0xf0191248
f01006fa:	66 81 3d 48 12 19 f0 	cmpw   $0x7cf,0xf0191248
f0100701:	cf 07 
f0100703:	0f 87 9e 00 00 00    	ja     f01007a7 <cga_putc+0x13e>
f0100709:	8b 3d 50 12 19 f0    	mov    0xf0191250,%edi
f010070f:	ba 0e 00 00 00       	mov    $0xe,%edx
f0100714:	89 f8                	mov    %edi,%eax
f0100716:	e8 bf fb ff ff       	call   f01002da <outb>
f010071b:	0f b7 1d 48 12 19 f0 	movzwl 0xf0191248,%ebx
f0100722:	8d 77 01             	lea    0x1(%edi),%esi
f0100725:	0f b6 d7             	movzbl %bh,%edx
f0100728:	89 f0                	mov    %esi,%eax
f010072a:	e8 ab fb ff ff       	call   f01002da <outb>
f010072f:	ba 0f 00 00 00       	mov    $0xf,%edx
f0100734:	89 f8                	mov    %edi,%eax
f0100736:	e8 9f fb ff ff       	call   f01002da <outb>
f010073b:	0f b6 d3             	movzbl %bl,%edx
f010073e:	89 f0                	mov    %esi,%eax
f0100740:	e8 95 fb ff ff       	call   f01002da <outb>
f0100745:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0100748:	5b                   	pop    %ebx
f0100749:	5e                   	pop    %esi
f010074a:	5f                   	pop    %edi
f010074b:	5d                   	pop    %ebp
f010074c:	c3                   	ret
f010074d:	0f b7 15 48 12 19 f0 	movzwl 0xf0191248,%edx
f0100754:	66 85 d2             	test   %dx,%dx
f0100757:	74 b0                	je     f0100709 <cga_putc+0xa0>
f0100759:	83 ea 01             	sub    $0x1,%edx
f010075c:	66 89 15 48 12 19 f0 	mov    %dx,0xf0191248
f0100763:	0f b7 d2             	movzwl %dx,%edx
f0100766:	b0 00                	mov    $0x0,%al
f0100768:	83 c8 20             	or     $0x20,%eax
f010076b:	8b 0d 4c 12 19 f0    	mov    0xf019124c,%ecx
f0100771:	66 89 04 51          	mov    %ax,(%ecx,%edx,2)
f0100775:	eb 83                	jmp    f01006fa <cga_putc+0x91>
f0100777:	66 83 05 48 12 19 f0 	addw   $0x50,0xf0191248
f010077e:	50 
f010077f:	e9 5a ff ff ff       	jmp    f01006de <cga_putc+0x75>
f0100784:	0f b7 15 48 12 19 f0 	movzwl 0xf0191248,%edx
f010078b:	8d 4a 01             	lea    0x1(%edx),%ecx
f010078e:	66 89 0d 48 12 19 f0 	mov    %cx,0xf0191248
f0100795:	0f b7 d2             	movzwl %dx,%edx
f0100798:	8b 0d 4c 12 19 f0    	mov    0xf019124c,%ecx
f010079e:	66 89 04 51          	mov    %ax,(%ecx,%edx,2)
f01007a2:	e9 53 ff ff ff       	jmp    f01006fa <cga_putc+0x91>
f01007a7:	a1 4c 12 19 f0       	mov    0xf019124c,%eax
f01007ac:	83 ec 04             	sub    $0x4,%esp
f01007af:	68 00 0f 00 00       	push   $0xf00
f01007b4:	8d 90 a0 00 00 00    	lea    0xa0(%eax),%edx
f01007ba:	52                   	push   %edx
f01007bb:	50                   	push   %eax
f01007bc:	e8 18 50 00 00       	call   f01057d9 <memmove>
f01007c1:	8b 15 4c 12 19 f0    	mov    0xf019124c,%edx
f01007c7:	8d 82 00 0f 00 00    	lea    0xf00(%edx),%eax
f01007cd:	81 c2 a0 0f 00 00    	add    $0xfa0,%edx
f01007d3:	83 c4 10             	add    $0x10,%esp
f01007d6:	eb 08                	jmp    f01007e0 <cga_putc+0x177>
f01007d8:	66 c7 00 20 07       	movw   $0x720,(%eax)
f01007dd:	83 c0 02             	add    $0x2,%eax
f01007e0:	39 d0                	cmp    %edx,%eax
f01007e2:	75 f4                	jne    f01007d8 <cga_putc+0x16f>
f01007e4:	66 83 2d 48 12 19 f0 	subw   $0x50,0xf0191248
f01007eb:	50 
f01007ec:	e9 18 ff ff ff       	jmp    f0100709 <cga_putc+0xa0>

f01007f1 <cons_putc>:
f01007f1:	55                   	push   %ebp
f01007f2:	89 e5                	mov    %esp,%ebp
f01007f4:	53                   	push   %ebx
f01007f5:	83 ec 04             	sub    $0x4,%esp
f01007f8:	89 c3                	mov    %eax,%ebx
f01007fa:	e8 3d fb ff ff       	call   f010033c <serial_putc>
f01007ff:	89 d8                	mov    %ebx,%eax
f0100801:	e8 0d fc ff ff       	call   f0100413 <lpt_putc>
f0100806:	89 d8                	mov    %ebx,%eax
f0100808:	e8 5c fe ff ff       	call   f0100669 <cga_putc>
f010080d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100810:	c9                   	leave
f0100811:	c3                   	ret

f0100812 <serial_intr>:
f0100812:	80 3d 54 12 19 f0 00 	cmpb   $0x0,0xf0191254
f0100819:	75 01                	jne    f010081c <serial_intr+0xa>
f010081b:	c3                   	ret
f010081c:	55                   	push   %ebp
f010081d:	89 e5                	mov    %esp,%ebp
f010081f:	83 ec 08             	sub    $0x8,%esp
f0100822:	b8 12 03 10 f0       	mov    $0xf0100312,%eax
f0100827:	e8 dc fc ff ff       	call   f0100508 <cons_intr>
f010082c:	c9                   	leave
f010082d:	c3                   	ret

f010082e <kbd_intr>:
f010082e:	55                   	push   %ebp
f010082f:	89 e5                	mov    %esp,%ebp
f0100831:	83 ec 08             	sub    $0x8,%esp
f0100834:	b8 48 05 10 f0       	mov    $0xf0100548,%eax
f0100839:	e8 ca fc ff ff       	call   f0100508 <cons_intr>
f010083e:	c9                   	leave
f010083f:	c3                   	ret

f0100840 <kbd_init>:
f0100840:	55                   	push   %ebp
f0100841:	89 e5                	mov    %esp,%ebp
f0100843:	83 ec 08             	sub    $0x8,%esp
f0100846:	e8 e3 ff ff ff       	call   f010082e <kbd_intr>
f010084b:	83 ec 0c             	sub    $0xc,%esp
f010084e:	0f b7 05 a8 23 11 f0 	movzwl 0xf01123a8,%eax
f0100855:	25 fd ff 00 00       	and    $0xfffd,%eax
f010085a:	50                   	push   %eax
f010085b:	e8 a6 2d 00 00       	call   f0103606 <irq_setmask_8259A>
f0100860:	83 c4 10             	add    $0x10,%esp
f0100863:	c9                   	leave
f0100864:	c3                   	ret

f0100865 <cons_getc>:
f0100865:	55                   	push   %ebp
f0100866:	89 e5                	mov    %esp,%ebp
f0100868:	83 ec 08             	sub    $0x8,%esp
f010086b:	e8 a2 ff ff ff       	call   f0100812 <serial_intr>
f0100870:	e8 b9 ff ff ff       	call   f010082e <kbd_intr>
f0100875:	a1 40 12 19 f0       	mov    0xf0191240,%eax
f010087a:	ba 00 00 00 00       	mov    $0x0,%edx
f010087f:	3b 05 44 12 19 f0    	cmp    0xf0191244,%eax
f0100885:	74 1c                	je     f01008a3 <cons_getc+0x3e>
f0100887:	8d 48 01             	lea    0x1(%eax),%ecx
f010088a:	0f b6 90 40 10 19 f0 	movzbl -0xfe6efc0(%eax),%edx
f0100891:	3d ff 01 00 00       	cmp    $0x1ff,%eax
f0100896:	b8 00 00 00 00       	mov    $0x0,%eax
f010089b:	0f 45 c1             	cmovne %ecx,%eax
f010089e:	a3 40 12 19 f0       	mov    %eax,0xf0191240
f01008a3:	89 d0                	mov    %edx,%eax
f01008a5:	c9                   	leave
f01008a6:	c3                   	ret

f01008a7 <cons_init>:
f01008a7:	55                   	push   %ebp
f01008a8:	89 e5                	mov    %esp,%ebp
f01008aa:	83 ec 08             	sub    $0x8,%esp
f01008ad:	e8 be fb ff ff       	call   f0100470 <cga_init>
f01008b2:	e8 89 ff ff ff       	call   f0100840 <kbd_init>
f01008b7:	e8 bf fa ff ff       	call   f010037b <serial_init>
f01008bc:	80 3d 54 12 19 f0 00 	cmpb   $0x0,0xf0191254
f01008c3:	74 02                	je     f01008c7 <cons_init+0x20>
f01008c5:	c9                   	leave
f01008c6:	c3                   	ret
f01008c7:	83 ec 0c             	sub    $0xc,%esp
f01008ca:	68 ef 73 10 f0       	push   $0xf01073ef
f01008cf:	e8 fd 2e 00 00       	call   f01037d1 <cprintf>
f01008d4:	83 c4 10             	add    $0x10,%esp
f01008d7:	eb ec                	jmp    f01008c5 <cons_init+0x1e>

f01008d9 <cputchar>:
f01008d9:	55                   	push   %ebp
f01008da:	89 e5                	mov    %esp,%ebp
f01008dc:	83 ec 08             	sub    $0x8,%esp
f01008df:	8b 45 08             	mov    0x8(%ebp),%eax
f01008e2:	e8 0a ff ff ff       	call   f01007f1 <cons_putc>
f01008e7:	c9                   	leave
f01008e8:	c3                   	ret

f01008e9 <getchar>:
f01008e9:	55                   	push   %ebp
f01008ea:	89 e5                	mov    %esp,%ebp
f01008ec:	83 ec 08             	sub    $0x8,%esp
f01008ef:	e8 71 ff ff ff       	call   f0100865 <cons_getc>
f01008f4:	85 c0                	test   %eax,%eax
f01008f6:	74 f7                	je     f01008ef <getchar+0x6>
f01008f8:	c9                   	leave
f01008f9:	c3                   	ret

f01008fa <iscons>:
f01008fa:	b8 01 00 00 00       	mov    $0x1,%eax
f01008ff:	c3                   	ret

f0100900 <mon_help>:
f0100900:	55                   	push   %ebp
f0100901:	89 e5                	mov    %esp,%ebp
f0100903:	83 ec 0c             	sub    $0xc,%esp
f0100906:	68 0c 74 10 f0       	push   $0xf010740c
f010090b:	68 2a 74 10 f0       	push   $0xf010742a
f0100910:	68 2f 74 10 f0       	push   $0xf010742f
f0100915:	e8 b7 2e 00 00       	call   f01037d1 <cprintf>
f010091a:	83 c4 0c             	add    $0xc,%esp
f010091d:	68 54 65 10 f0       	push   $0xf0106554
f0100922:	68 38 74 10 f0       	push   $0xf0107438
f0100927:	68 2f 74 10 f0       	push   $0xf010742f
f010092c:	e8 a0 2e 00 00       	call   f01037d1 <cprintf>
f0100931:	b8 00 00 00 00       	mov    $0x0,%eax
f0100936:	c9                   	leave
f0100937:	c3                   	ret

f0100938 <mon_kerninfo>:
f0100938:	55                   	push   %ebp
f0100939:	89 e5                	mov    %esp,%ebp
f010093b:	83 ec 14             	sub    $0x14,%esp
f010093e:	68 41 74 10 f0       	push   $0xf0107441
f0100943:	e8 89 2e 00 00       	call   f01037d1 <cprintf>
f0100948:	83 c4 08             	add    $0x8,%esp
f010094b:	68 0c 00 10 00       	push   $0x10000c
f0100950:	68 7c 65 10 f0       	push   $0xf010657c
f0100955:	e8 77 2e 00 00       	call   f01037d1 <cprintf>
f010095a:	83 c4 0c             	add    $0xc,%esp
f010095d:	68 0c 00 10 00       	push   $0x10000c
f0100962:	68 0c 00 10 f0       	push   $0xf010000c
f0100967:	68 a4 65 10 f0       	push   $0xf01065a4
f010096c:	e8 60 2e 00 00       	call   f01037d1 <cprintf>
f0100971:	83 c4 0c             	add    $0xc,%esp
f0100974:	68 c6 64 10 00       	push   $0x1064c6
f0100979:	68 c6 64 10 f0       	push   $0xf01064c6
f010097e:	68 c8 65 10 f0       	push   $0xf01065c8
f0100983:	e8 49 2e 00 00       	call   f01037d1 <cprintf>
f0100988:	83 c4 0c             	add    $0xc,%esp
f010098b:	68 f4 01 19 00       	push   $0x1901f4
f0100990:	68 f4 01 19 f0       	push   $0xf01901f4
f0100995:	68 ec 65 10 f0       	push   $0xf01065ec
f010099a:	e8 32 2e 00 00       	call   f01037d1 <cprintf>
f010099f:	83 c4 0c             	add    $0xc,%esp
f01009a2:	68 c8 23 1d 00       	push   $0x1d23c8
f01009a7:	68 c8 23 1d f0       	push   $0xf01d23c8
f01009ac:	68 10 66 10 f0       	push   $0xf0106610
f01009b1:	e8 1b 2e 00 00       	call   f01037d1 <cprintf>
f01009b6:	83 c4 08             	add    $0x8,%esp
f01009b9:	b8 c8 23 1d f0       	mov    $0xf01d23c8,%eax
f01009be:	2d 0d fc 0f f0       	sub    $0xf00ffc0d,%eax
f01009c3:	c1 f8 0a             	sar    $0xa,%eax
f01009c6:	50                   	push   %eax
f01009c7:	68 34 66 10 f0       	push   $0xf0106634
f01009cc:	e8 00 2e 00 00       	call   f01037d1 <cprintf>
f01009d1:	b8 00 00 00 00       	mov    $0x0,%eax
f01009d6:	c9                   	leave
f01009d7:	c3                   	ret

f01009d8 <runcmd>:
f01009d8:	55                   	push   %ebp
f01009d9:	89 e5                	mov    %esp,%ebp
f01009db:	57                   	push   %edi
f01009dc:	56                   	push   %esi
f01009dd:	53                   	push   %ebx
f01009de:	83 ec 5c             	sub    $0x5c,%esp
f01009e1:	89 c3                	mov    %eax,%ebx
f01009e3:	89 55 a4             	mov    %edx,-0x5c(%ebp)
f01009e6:	c7 45 a8 00 00 00 00 	movl   $0x0,-0x58(%ebp)
f01009ed:	be 00 00 00 00       	mov    $0x0,%esi
f01009f2:	eb 7a                	jmp    f0100a6e <runcmd+0x96>
f01009f4:	83 ec 08             	sub    $0x8,%esp
f01009f7:	0f be c0             	movsbl %al,%eax
f01009fa:	50                   	push   %eax
f01009fb:	68 5a 74 10 f0       	push   $0xf010745a
f0100a00:	e8 5c 4d 00 00       	call   f0105761 <strchr>
f0100a05:	83 c4 10             	add    $0x10,%esp
f0100a08:	85 c0                	test   %eax,%eax
f0100a0a:	74 0a                	je     f0100a16 <runcmd+0x3e>
f0100a0c:	c6 03 00             	movb   $0x0,(%ebx)
f0100a0f:	89 f7                	mov    %esi,%edi
f0100a11:	8d 5b 01             	lea    0x1(%ebx),%ebx
f0100a14:	eb 56                	jmp    f0100a6c <runcmd+0x94>
f0100a16:	80 3b 00             	cmpb   $0x0,(%ebx)
f0100a19:	74 5e                	je     f0100a79 <runcmd+0xa1>
f0100a1b:	83 fe 0f             	cmp    $0xf,%esi
f0100a1e:	74 09                	je     f0100a29 <runcmd+0x51>
f0100a20:	8d 7e 01             	lea    0x1(%esi),%edi
f0100a23:	89 5c b5 a8          	mov    %ebx,-0x58(%ebp,%esi,4)
f0100a27:	eb 24                	jmp    f0100a4d <runcmd+0x75>
f0100a29:	83 ec 08             	sub    $0x8,%esp
f0100a2c:	6a 10                	push   $0x10
f0100a2e:	68 5f 74 10 f0       	push   $0xf010745f
f0100a33:	e8 99 2d 00 00       	call   f01037d1 <cprintf>
f0100a38:	83 c4 10             	add    $0x10,%esp
f0100a3b:	be 00 00 00 00       	mov    $0x0,%esi
f0100a40:	89 f0                	mov    %esi,%eax
f0100a42:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0100a45:	5b                   	pop    %ebx
f0100a46:	5e                   	pop    %esi
f0100a47:	5f                   	pop    %edi
f0100a48:	5d                   	pop    %ebp
f0100a49:	c3                   	ret
f0100a4a:	83 c3 01             	add    $0x1,%ebx
f0100a4d:	0f b6 03             	movzbl (%ebx),%eax
f0100a50:	84 c0                	test   %al,%al
f0100a52:	74 18                	je     f0100a6c <runcmd+0x94>
f0100a54:	83 ec 08             	sub    $0x8,%esp
f0100a57:	0f be c0             	movsbl %al,%eax
f0100a5a:	50                   	push   %eax
f0100a5b:	68 5a 74 10 f0       	push   $0xf010745a
f0100a60:	e8 fc 4c 00 00       	call   f0105761 <strchr>
f0100a65:	83 c4 10             	add    $0x10,%esp
f0100a68:	85 c0                	test   %eax,%eax
f0100a6a:	74 de                	je     f0100a4a <runcmd+0x72>
f0100a6c:	89 fe                	mov    %edi,%esi
f0100a6e:	0f b6 03             	movzbl (%ebx),%eax
f0100a71:	84 c0                	test   %al,%al
f0100a73:	0f 85 7b ff ff ff    	jne    f01009f4 <runcmd+0x1c>
f0100a79:	c7 44 b5 a8 00 00 00 	movl   $0x0,-0x58(%ebp,%esi,4)
f0100a80:	00 
f0100a81:	85 f6                	test   %esi,%esi
f0100a83:	74 bb                	je     f0100a40 <runcmd+0x68>
f0100a85:	83 ec 08             	sub    $0x8,%esp
f0100a88:	68 2a 74 10 f0       	push   $0xf010742a
f0100a8d:	ff 75 a8             	push   -0x58(%ebp)
f0100a90:	e8 6b 4c 00 00       	call   f0105700 <strcmp>
f0100a95:	83 c4 10             	add    $0x10,%esp
f0100a98:	85 c0                	test   %eax,%eax
f0100a9a:	74 39                	je     f0100ad5 <runcmd+0xfd>
f0100a9c:	83 ec 08             	sub    $0x8,%esp
f0100a9f:	68 38 74 10 f0       	push   $0xf0107438
f0100aa4:	ff 75 a8             	push   -0x58(%ebp)
f0100aa7:	e8 54 4c 00 00       	call   f0105700 <strcmp>
f0100aac:	83 c4 10             	add    $0x10,%esp
f0100aaf:	85 c0                	test   %eax,%eax
f0100ab1:	74 1d                	je     f0100ad0 <runcmd+0xf8>
f0100ab3:	83 ec 08             	sub    $0x8,%esp
f0100ab6:	ff 75 a8             	push   -0x58(%ebp)
f0100ab9:	68 7c 74 10 f0       	push   $0xf010747c
f0100abe:	e8 0e 2d 00 00       	call   f01037d1 <cprintf>
f0100ac3:	83 c4 10             	add    $0x10,%esp
f0100ac6:	be 00 00 00 00       	mov    $0x0,%esi
f0100acb:	e9 70 ff ff ff       	jmp    f0100a40 <runcmd+0x68>
f0100ad0:	b8 01 00 00 00       	mov    $0x1,%eax
f0100ad5:	83 ec 04             	sub    $0x4,%esp
f0100ad8:	8d 04 40             	lea    (%eax,%eax,2),%eax
f0100adb:	ff 75 a4             	push   -0x5c(%ebp)
f0100ade:	8d 55 a8             	lea    -0x58(%ebp),%edx
f0100ae1:	52                   	push   %edx
f0100ae2:	56                   	push   %esi
f0100ae3:	ff 14 85 68 7f 10 f0 	call   *-0xfef8098(,%eax,4)
f0100aea:	89 c6                	mov    %eax,%esi
f0100aec:	83 c4 10             	add    $0x10,%esp
f0100aef:	e9 4c ff ff ff       	jmp    f0100a40 <runcmd+0x68>

f0100af4 <mon_backtrace>:
f0100af4:	b8 00 00 00 00       	mov    $0x0,%eax
f0100af9:	c3                   	ret

f0100afa <monitor>:
f0100afa:	55                   	push   %ebp
f0100afb:	89 e5                	mov    %esp,%ebp
f0100afd:	53                   	push   %ebx
f0100afe:	83 ec 10             	sub    $0x10,%esp
f0100b01:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0100b04:	68 60 66 10 f0       	push   $0xf0106660
f0100b09:	e8 c3 2c 00 00       	call   f01037d1 <cprintf>
f0100b0e:	c7 04 24 84 66 10 f0 	movl   $0xf0106684,(%esp)
f0100b15:	e8 b7 2c 00 00       	call   f01037d1 <cprintf>
f0100b1a:	83 c4 10             	add    $0x10,%esp
f0100b1d:	85 db                	test   %ebx,%ebx
f0100b1f:	74 0c                	je     f0100b2d <monitor+0x33>
f0100b21:	83 ec 0c             	sub    $0xc,%esp
f0100b24:	53                   	push   %ebx
f0100b25:	e8 b5 31 00 00       	call   f0103cdf <print_trapframe>
f0100b2a:	83 c4 10             	add    $0x10,%esp
f0100b2d:	83 ec 0c             	sub    $0xc,%esp
f0100b30:	68 92 74 10 f0       	push   $0xf0107492
f0100b35:	e8 f8 49 00 00       	call   f0105532 <readline>
f0100b3a:	83 c4 10             	add    $0x10,%esp
f0100b3d:	85 c0                	test   %eax,%eax
f0100b3f:	74 ec                	je     f0100b2d <monitor+0x33>
f0100b41:	89 da                	mov    %ebx,%edx
f0100b43:	e8 90 fe ff ff       	call   f01009d8 <runcmd>
f0100b48:	85 c0                	test   %eax,%eax
f0100b4a:	79 e1                	jns    f0100b2d <monitor+0x33>
f0100b4c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100b4f:	c9                   	leave
f0100b50:	c3                   	ret

f0100b51 <invlpg>:
f0100b51:	0f 01 38             	invlpg (%eax)
f0100b54:	c3                   	ret

f0100b55 <lcr0>:
f0100b55:	0f 22 c0             	mov    %eax,%cr0
f0100b58:	c3                   	ret

f0100b59 <rcr0>:
f0100b59:	0f 20 c0             	mov    %cr0,%eax
f0100b5c:	c3                   	ret

f0100b5d <lcr3>:
f0100b5d:	0f 22 d8             	mov    %eax,%cr3
f0100b60:	c3                   	ret

f0100b61 <page2pa>:
f0100b61:	2b 05 58 12 19 f0    	sub    0xf0191258,%eax
f0100b67:	c1 f8 03             	sar    $0x3,%eax
f0100b6a:	c1 e0 0c             	shl    $0xc,%eax
f0100b6d:	c3                   	ret

f0100b6e <nvram_read>:
f0100b6e:	55                   	push   %ebp
f0100b6f:	89 e5                	mov    %esp,%ebp
f0100b71:	56                   	push   %esi
f0100b72:	53                   	push   %ebx
f0100b73:	89 c3                	mov    %eax,%ebx
f0100b75:	83 ec 0c             	sub    $0xc,%esp
f0100b78:	50                   	push   %eax
f0100b79:	e8 39 2a 00 00       	call   f01035b7 <mc146818_read>
f0100b7e:	89 c6                	mov    %eax,%esi
f0100b80:	83 c3 01             	add    $0x1,%ebx
f0100b83:	89 1c 24             	mov    %ebx,(%esp)
f0100b86:	e8 2c 2a 00 00       	call   f01035b7 <mc146818_read>
f0100b8b:	c1 e0 08             	shl    $0x8,%eax
f0100b8e:	09 f0                	or     %esi,%eax
f0100b90:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0100b93:	5b                   	pop    %ebx
f0100b94:	5e                   	pop    %esi
f0100b95:	5d                   	pop    %ebp
f0100b96:	c3                   	ret

f0100b97 <i386_detect_memory>:
f0100b97:	55                   	push   %ebp
f0100b98:	89 e5                	mov    %esp,%ebp
f0100b9a:	56                   	push   %esi
f0100b9b:	53                   	push   %ebx
f0100b9c:	b8 15 00 00 00       	mov    $0x15,%eax
f0100ba1:	e8 c8 ff ff ff       	call   f0100b6e <nvram_read>
f0100ba6:	89 c3                	mov    %eax,%ebx
f0100ba8:	b8 17 00 00 00       	mov    $0x17,%eax
f0100bad:	e8 bc ff ff ff       	call   f0100b6e <nvram_read>
f0100bb2:	89 c6                	mov    %eax,%esi
f0100bb4:	b8 34 00 00 00       	mov    $0x34,%eax
f0100bb9:	e8 b0 ff ff ff       	call   f0100b6e <nvram_read>
f0100bbe:	c1 e0 06             	shl    $0x6,%eax
f0100bc1:	74 2b                	je     f0100bee <i386_detect_memory+0x57>
f0100bc3:	05 00 40 00 00       	add    $0x4000,%eax
f0100bc8:	89 c2                	mov    %eax,%edx
f0100bca:	c1 ea 02             	shr    $0x2,%edx
f0100bcd:	89 15 60 12 19 f0    	mov    %edx,0xf0191260
f0100bd3:	89 c2                	mov    %eax,%edx
f0100bd5:	29 da                	sub    %ebx,%edx
f0100bd7:	52                   	push   %edx
f0100bd8:	53                   	push   %ebx
f0100bd9:	50                   	push   %eax
f0100bda:	68 ac 66 10 f0       	push   $0xf01066ac
f0100bdf:	e8 ed 2b 00 00       	call   f01037d1 <cprintf>
f0100be4:	83 c4 10             	add    $0x10,%esp
f0100be7:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0100bea:	5b                   	pop    %ebx
f0100beb:	5e                   	pop    %esi
f0100bec:	5d                   	pop    %ebp
f0100bed:	c3                   	ret
f0100bee:	8d 86 00 04 00 00    	lea    0x400(%esi),%eax
f0100bf4:	85 f6                	test   %esi,%esi
f0100bf6:	0f 44 c3             	cmove  %ebx,%eax
f0100bf9:	eb cd                	jmp    f0100bc8 <i386_detect_memory+0x31>

f0100bfb <_kaddr>:
f0100bfb:	55                   	push   %ebp
f0100bfc:	89 e5                	mov    %esp,%ebp
f0100bfe:	53                   	push   %ebx
f0100bff:	83 ec 04             	sub    $0x4,%esp
f0100c02:	89 cb                	mov    %ecx,%ebx
f0100c04:	c1 eb 0c             	shr    $0xc,%ebx
f0100c07:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f0100c0d:	73 0b                	jae    f0100c1a <_kaddr+0x1f>
f0100c0f:	8d 81 00 00 00 f0    	lea    -0x10000000(%ecx),%eax
f0100c15:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100c18:	c9                   	leave
f0100c19:	c3                   	ret
f0100c1a:	51                   	push   %ecx
f0100c1b:	68 0c 65 10 f0       	push   $0xf010650c
f0100c20:	52                   	push   %edx
f0100c21:	50                   	push   %eax
f0100c22:	e8 43 f4 ff ff       	call   f010006a <_panic>

f0100c27 <page2kva>:
f0100c27:	55                   	push   %ebp
f0100c28:	89 e5                	mov    %esp,%ebp
f0100c2a:	83 ec 08             	sub    $0x8,%esp
f0100c2d:	e8 2f ff ff ff       	call   f0100b61 <page2pa>
f0100c32:	89 c1                	mov    %eax,%ecx
f0100c34:	ba 58 00 00 00       	mov    $0x58,%edx
f0100c39:	b8 96 74 10 f0       	mov    $0xf0107496,%eax
f0100c3e:	e8 b8 ff ff ff       	call   f0100bfb <_kaddr>
f0100c43:	c9                   	leave
f0100c44:	c3                   	ret

f0100c45 <check_va2pa>:
f0100c45:	55                   	push   %ebp
f0100c46:	89 e5                	mov    %esp,%ebp
f0100c48:	53                   	push   %ebx
f0100c49:	83 ec 04             	sub    $0x4,%esp
f0100c4c:	89 d3                	mov    %edx,%ebx
f0100c4e:	c1 ea 16             	shr    $0x16,%edx
f0100c51:	8b 0c 90             	mov    (%eax,%edx,4),%ecx
f0100c54:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f0100c59:	f6 c1 01             	test   $0x1,%cl
f0100c5c:	74 15                	je     f0100c73 <check_va2pa+0x2e>
f0100c5e:	f6 c1 80             	test   $0x80,%cl
f0100c61:	74 15                	je     f0100c78 <check_va2pa+0x33>
f0100c63:	81 e1 00 00 c0 ff    	and    $0xffc00000,%ecx
f0100c69:	81 e3 ff ff 3f 00    	and    $0x3fffff,%ebx
f0100c6f:	89 c8                	mov    %ecx,%eax
f0100c71:	09 d8                	or     %ebx,%eax
f0100c73:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100c76:	c9                   	leave
f0100c77:	c3                   	ret
f0100c78:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
f0100c7e:	ba 95 03 00 00       	mov    $0x395,%edx
f0100c83:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100c88:	e8 6e ff ff ff       	call   f0100bfb <_kaddr>
f0100c8d:	c1 eb 0c             	shr    $0xc,%ebx
f0100c90:	81 e3 ff 03 00 00    	and    $0x3ff,%ebx
f0100c96:	8b 14 98             	mov    (%eax,%ebx,4),%edx
f0100c99:	89 d0                	mov    %edx,%eax
f0100c9b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0100ca0:	f6 c2 01             	test   $0x1,%dl
f0100ca3:	ba ff ff ff ff       	mov    $0xffffffff,%edx
f0100ca8:	0f 44 c2             	cmove  %edx,%eax
f0100cab:	eb c6                	jmp    f0100c73 <check_va2pa+0x2e>

f0100cad <_paddr>:
f0100cad:	81 f9 ff ff ff ef    	cmp    $0xefffffff,%ecx
f0100cb3:	76 07                	jbe    f0100cbc <_paddr+0xf>
f0100cb5:	8d 81 00 00 00 10    	lea    0x10000000(%ecx),%eax
f0100cbb:	c3                   	ret
f0100cbc:	55                   	push   %ebp
f0100cbd:	89 e5                	mov    %esp,%ebp
f0100cbf:	83 ec 08             	sub    $0x8,%esp
f0100cc2:	51                   	push   %ecx
f0100cc3:	68 30 65 10 f0       	push   $0xf0106530
f0100cc8:	52                   	push   %edx
f0100cc9:	50                   	push   %eax
f0100cca:	e8 9b f3 ff ff       	call   f010006a <_panic>

f0100ccf <boot_alloc>:
f0100ccf:	55                   	push   %ebp
f0100cd0:	89 e5                	mov    %esp,%ebp
f0100cd2:	53                   	push   %ebx
f0100cd3:	83 ec 04             	sub    $0x4,%esp
f0100cd6:	83 3d 64 12 19 f0 00 	cmpl   $0x0,0xf0191264
f0100cdd:	74 4b                	je     f0100d2a <boot_alloc+0x5b>
f0100cdf:	8b 1d 64 12 19 f0    	mov    0xf0191264,%ebx
f0100ce5:	8d 0c 03             	lea    (%ebx,%eax,1),%ecx
f0100ce8:	ba 6d 00 00 00       	mov    $0x6d,%edx
f0100ced:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100cf2:	e8 b6 ff ff ff       	call   f0100cad <_paddr>
f0100cf7:	89 c1                	mov    %eax,%ecx
f0100cf9:	a1 60 12 19 f0       	mov    0xf0191260,%eax
f0100cfe:	c1 e0 0c             	shl    $0xc,%eax
f0100d01:	39 c1                	cmp    %eax,%ecx
f0100d03:	73 38                	jae    f0100d3d <boot_alloc+0x6e>
f0100d05:	ba 73 00 00 00       	mov    $0x73,%edx
f0100d0a:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100d0f:	e8 e7 fe ff ff       	call   f0100bfb <_kaddr>
f0100d14:	05 ff 0f 00 00       	add    $0xfff,%eax
f0100d19:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0100d1e:	a3 64 12 19 f0       	mov    %eax,0xf0191264
f0100d23:	89 d8                	mov    %ebx,%eax
f0100d25:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0100d28:	c9                   	leave
f0100d29:	c3                   	ret
f0100d2a:	ba c7 33 1d f0       	mov    $0xf01d33c7,%edx
f0100d2f:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
f0100d35:	89 15 64 12 19 f0    	mov    %edx,0xf0191264
f0100d3b:	eb a2                	jmp    f0100cdf <boot_alloc+0x10>
f0100d3d:	83 ec 04             	sub    $0x4,%esp
f0100d40:	68 e8 66 10 f0       	push   $0xf01066e8
f0100d45:	6a 6f                	push   $0x6f
f0100d47:	68 a4 74 10 f0       	push   $0xf01074a4
f0100d4c:	e8 19 f3 ff ff       	call   f010006a <_panic>

f0100d51 <check_kern_pgdir>:
f0100d51:	55                   	push   %ebp
f0100d52:	89 e5                	mov    %esp,%ebp
f0100d54:	57                   	push   %edi
f0100d55:	56                   	push   %esi
f0100d56:	53                   	push   %ebx
f0100d57:	83 ec 2c             	sub    $0x2c,%esp
f0100d5a:	8b 3d 5c 12 19 f0    	mov    0xf019125c,%edi
f0100d60:	a1 60 12 19 f0       	mov    0xf0191260,%eax
f0100d65:	89 45 dc             	mov    %eax,-0x24(%ebp)
f0100d68:	8d 04 c5 ff 0f 00 00 	lea    0xfff(,%eax,8),%eax
f0100d6f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0100d74:	89 c6                	mov    %eax,%esi
f0100d76:	a1 58 12 19 f0       	mov    0xf0191258,%eax
f0100d7b:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0100d7e:	bb 00 00 00 00       	mov    $0x0,%ebx
f0100d83:	89 7d e4             	mov    %edi,-0x1c(%ebp)
f0100d86:	eb 06                	jmp    f0100d8e <check_kern_pgdir+0x3d>
f0100d88:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0100d8e:	39 f3                	cmp    %esi,%ebx
f0100d90:	73 41                	jae    f0100dd3 <check_kern_pgdir+0x82>
f0100d92:	8d 93 00 00 00 ef    	lea    -0x11000000(%ebx),%edx
f0100d98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0100d9b:	e8 a5 fe ff ff       	call   f0100c45 <check_va2pa>
f0100da0:	89 c7                	mov    %eax,%edi
f0100da2:	8b 4d e0             	mov    -0x20(%ebp),%ecx
f0100da5:	ba 52 03 00 00       	mov    $0x352,%edx
f0100daa:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100daf:	e8 f9 fe ff ff       	call   f0100cad <_paddr>
f0100db4:	01 d8                	add    %ebx,%eax
f0100db6:	39 c7                	cmp    %eax,%edi
f0100db8:	74 ce                	je     f0100d88 <check_kern_pgdir+0x37>
f0100dba:	68 08 67 10 f0       	push   $0xf0106708
f0100dbf:	68 b0 74 10 f0       	push   $0xf01074b0
f0100dc4:	68 52 03 00 00       	push   $0x352
f0100dc9:	68 a4 74 10 f0       	push   $0xf01074a4
f0100dce:	e8 97 f2 ff ff       	call   f010006a <_panic>
f0100dd3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0100dd6:	8b 35 70 12 19 f0    	mov    0xf0191270,%esi
f0100ddc:	bb 00 00 00 00       	mov    $0x0,%ebx
f0100de1:	89 75 e4             	mov    %esi,-0x1c(%ebp)
f0100de4:	8d 93 00 00 c0 ee    	lea    -0x11400000(%ebx),%edx
f0100dea:	89 f8                	mov    %edi,%eax
f0100dec:	e8 54 fe ff ff       	call   f0100c45 <check_va2pa>
f0100df1:	89 c6                	mov    %eax,%esi
f0100df3:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0100df6:	ba 57 03 00 00       	mov    $0x357,%edx
f0100dfb:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100e00:	e8 a8 fe ff ff       	call   f0100cad <_paddr>
f0100e05:	01 d8                	add    %ebx,%eax
f0100e07:	39 c6                	cmp    %eax,%esi
f0100e09:	75 36                	jne    f0100e41 <check_kern_pgdir+0xf0>
f0100e0b:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0100e11:	81 fb 00 00 02 00    	cmp    $0x20000,%ebx
f0100e17:	75 cb                	jne    f0100de4 <check_kern_pgdir+0x93>
f0100e19:	8b 75 dc             	mov    -0x24(%ebp),%esi
f0100e1c:	c1 e6 0c             	shl    $0xc,%esi
f0100e1f:	bb 00 00 00 00       	mov    $0x0,%ebx
f0100e24:	39 de                	cmp    %ebx,%esi
f0100e26:	74 4b                	je     f0100e73 <check_kern_pgdir+0x122>
f0100e28:	8d 93 00 00 00 f0    	lea    -0x10000000(%ebx),%edx
f0100e2e:	89 f8                	mov    %edi,%eax
f0100e30:	e8 10 fe ff ff       	call   f0100c45 <check_va2pa>
f0100e35:	39 d8                	cmp    %ebx,%eax
f0100e37:	75 21                	jne    f0100e5a <check_kern_pgdir+0x109>
f0100e39:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0100e3f:	eb e3                	jmp    f0100e24 <check_kern_pgdir+0xd3>
f0100e41:	68 3c 67 10 f0       	push   $0xf010673c
f0100e46:	68 b0 74 10 f0       	push   $0xf01074b0
f0100e4b:	68 57 03 00 00       	push   $0x357
f0100e50:	68 a4 74 10 f0       	push   $0xf01074a4
f0100e55:	e8 10 f2 ff ff       	call   f010006a <_panic>
f0100e5a:	68 70 67 10 f0       	push   $0xf0106770
f0100e5f:	68 b0 74 10 f0       	push   $0xf01074b0
f0100e64:	68 5b 03 00 00       	push   $0x35b
f0100e69:	68 a4 74 10 f0       	push   $0xf01074a4
f0100e6e:	e8 f7 f1 ff ff       	call   f010006a <_panic>
f0100e73:	c7 45 dc 00 20 19 f0 	movl   $0xf0192000,-0x24(%ebp)
f0100e7a:	be 00 80 ff ef       	mov    $0xefff8000,%esi
f0100e7f:	b9 00 00 ff ef       	mov    $0xefff0000,%ecx
f0100e84:	eb 3b                	jmp    f0100ec1 <check_kern_pgdir+0x170>
f0100e86:	68 98 67 10 f0       	push   $0xf0106798
f0100e8b:	68 b0 74 10 f0       	push   $0xf01074b0
f0100e90:	68 61 03 00 00       	push   $0x361
f0100e95:	68 a4 74 10 f0       	push   $0xf01074a4
f0100e9a:	e8 cb f1 ff ff       	call   f010006a <_panic>
f0100e9f:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0100ea2:	81 e9 00 00 01 00    	sub    $0x10000,%ecx
f0100ea8:	81 ee 00 00 01 00    	sub    $0x10000,%esi
f0100eae:	81 45 dc 00 80 00 00 	addl   $0x8000,-0x24(%ebp)
f0100eb5:	81 f9 00 00 f7 ef    	cmp    $0xeff70000,%ecx
f0100ebb:	0f 84 8b 00 00 00    	je     f0100f4c <check_kern_pgdir+0x1fb>
f0100ec1:	8b 45 dc             	mov    -0x24(%ebp),%eax
f0100ec4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0100ec7:	bb 00 00 00 00       	mov    $0x0,%ebx
f0100ecc:	8d 81 00 80 00 00    	lea    0x8000(%ecx),%eax
f0100ed2:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0100ed5:	89 4d d8             	mov    %ecx,-0x28(%ebp)
f0100ed8:	89 75 d4             	mov    %esi,-0x2c(%ebp)
f0100edb:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0100ede:	8d 14 18             	lea    (%eax,%ebx,1),%edx
f0100ee1:	89 f8                	mov    %edi,%eax
f0100ee3:	e8 5d fd ff ff       	call   f0100c45 <check_va2pa>
f0100ee8:	89 c6                	mov    %eax,%esi
f0100eea:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0100eed:	ba 62 03 00 00       	mov    $0x362,%edx
f0100ef2:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0100ef7:	e8 b1 fd ff ff       	call   f0100cad <_paddr>
f0100efc:	01 d8                	add    %ebx,%eax
f0100efe:	39 c6                	cmp    %eax,%esi
f0100f00:	75 84                	jne    f0100e86 <check_kern_pgdir+0x135>
f0100f02:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0100f08:	81 fb 00 80 00 00    	cmp    $0x8000,%ebx
f0100f0e:	75 cb                	jne    f0100edb <check_kern_pgdir+0x18a>
f0100f10:	8b 4d d8             	mov    -0x28(%ebp),%ecx
f0100f13:	8b 75 d4             	mov    -0x2c(%ebp),%esi
f0100f16:	89 cb                	mov    %ecx,%ebx
f0100f18:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
f0100f1b:	39 de                	cmp    %ebx,%esi
f0100f1d:	74 80                	je     f0100e9f <check_kern_pgdir+0x14e>
f0100f1f:	89 da                	mov    %ebx,%edx
f0100f21:	89 f8                	mov    %edi,%eax
f0100f23:	e8 1d fd ff ff       	call   f0100c45 <check_va2pa>
f0100f28:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0100f2e:	83 f8 ff             	cmp    $0xffffffff,%eax
f0100f31:	74 e8                	je     f0100f1b <check_kern_pgdir+0x1ca>
f0100f33:	68 e0 67 10 f0       	push   $0xf01067e0
f0100f38:	68 b0 74 10 f0       	push   $0xf01074b0
f0100f3d:	68 64 03 00 00       	push   $0x364
f0100f42:	68 a4 74 10 f0       	push   $0xf01074a4
f0100f47:	e8 1e f1 ff ff       	call   f010006a <_panic>
f0100f4c:	b8 00 00 00 00       	mov    $0x0,%eax
f0100f51:	eb 36                	jmp    f0100f89 <check_kern_pgdir+0x238>
f0100f53:	f6 04 87 01          	testb  $0x1,(%edi,%eax,4)
f0100f57:	75 26                	jne    f0100f7f <check_kern_pgdir+0x22e>
f0100f59:	68 c5 74 10 f0       	push   $0xf01074c5
f0100f5e:	68 b0 74 10 f0       	push   $0xf01074b0
f0100f63:	68 6f 03 00 00       	push   $0x36f
f0100f68:	68 a4 74 10 f0       	push   $0xf01074a4
f0100f6d:	e8 f8 f0 ff ff       	call   f010006a <_panic>
f0100f72:	8b 14 87             	mov    (%edi,%eax,4),%edx
f0100f75:	f6 c2 01             	test   $0x1,%dl
f0100f78:	74 40                	je     f0100fba <check_kern_pgdir+0x269>
f0100f7a:	f6 c2 02             	test   $0x2,%dl
f0100f7d:	74 54                	je     f0100fd3 <check_kern_pgdir+0x282>
f0100f7f:	83 c0 01             	add    $0x1,%eax
f0100f82:	3d 00 04 00 00       	cmp    $0x400,%eax
f0100f87:	74 63                	je     f0100fec <check_kern_pgdir+0x29b>
f0100f89:	8d 90 45 fc ff ff    	lea    -0x3bb(%eax),%edx
f0100f8f:	83 fa 04             	cmp    $0x4,%edx
f0100f92:	76 bf                	jbe    f0100f53 <check_kern_pgdir+0x202>
f0100f94:	3d bf 03 00 00       	cmp    $0x3bf,%eax
f0100f99:	77 d7                	ja     f0100f72 <check_kern_pgdir+0x221>
f0100f9b:	83 3c 87 00          	cmpl   $0x0,(%edi,%eax,4)
f0100f9f:	74 de                	je     f0100f7f <check_kern_pgdir+0x22e>
f0100fa1:	68 e7 74 10 f0       	push   $0xf01074e7
f0100fa6:	68 b0 74 10 f0       	push   $0xf01074b0
f0100fab:	68 76 03 00 00       	push   $0x376
f0100fb0:	68 a4 74 10 f0       	push   $0xf01074a4
f0100fb5:	e8 b0 f0 ff ff       	call   f010006a <_panic>
f0100fba:	68 c5 74 10 f0       	push   $0xf01074c5
f0100fbf:	68 b0 74 10 f0       	push   $0xf01074b0
f0100fc4:	68 73 03 00 00       	push   $0x373
f0100fc9:	68 a4 74 10 f0       	push   $0xf01074a4
f0100fce:	e8 97 f0 ff ff       	call   f010006a <_panic>
f0100fd3:	68 d6 74 10 f0       	push   $0xf01074d6
f0100fd8:	68 b0 74 10 f0       	push   $0xf01074b0
f0100fdd:	68 74 03 00 00       	push   $0x374
f0100fe2:	68 a4 74 10 f0       	push   $0xf01074a4
f0100fe7:	e8 7e f0 ff ff       	call   f010006a <_panic>
f0100fec:	83 ec 0c             	sub    $0xc,%esp
f0100fef:	68 04 68 10 f0       	push   $0xf0106804
f0100ff4:	e8 d8 27 00 00       	call   f01037d1 <cprintf>
f0100ff9:	83 c4 10             	add    $0x10,%esp
f0100ffc:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0100fff:	5b                   	pop    %ebx
f0101000:	5e                   	pop    %esi
f0101001:	5f                   	pop    %edi
f0101002:	5d                   	pop    %ebp
f0101003:	c3                   	ret

f0101004 <check_page_free_list>:
f0101004:	55                   	push   %ebp
f0101005:	89 e5                	mov    %esp,%ebp
f0101007:	57                   	push   %edi
f0101008:	56                   	push   %esi
f0101009:	53                   	push   %ebx
f010100a:	83 ec 2c             	sub    $0x2c,%esp
f010100d:	84 c0                	test   %al,%al
f010100f:	0f 85 3b 02 00 00    	jne    f0101250 <check_page_free_list+0x24c>
f0101015:	83 3d 6c 12 19 f0 00 	cmpl   $0x0,0xf019126c
f010101c:	74 0a                	je     f0101028 <check_page_free_list+0x24>
f010101e:	be 00 04 00 00       	mov    $0x400,%esi
f0101023:	e9 80 02 00 00       	jmp    f01012a8 <check_page_free_list+0x2a4>
f0101028:	83 ec 04             	sub    $0x4,%esp
f010102b:	68 24 68 10 f0       	push   $0xf0106824
f0101030:	68 be 02 00 00       	push   $0x2be
f0101035:	68 a4 74 10 f0       	push   $0xf01074a4
f010103a:	e8 2b f0 ff ff       	call   f010006a <_panic>
f010103f:	8b 1b                	mov    (%ebx),%ebx
f0101041:	85 db                	test   %ebx,%ebx
f0101043:	74 2d                	je     f0101072 <check_page_free_list+0x6e>
f0101045:	89 d8                	mov    %ebx,%eax
f0101047:	e8 15 fb ff ff       	call   f0100b61 <page2pa>
f010104c:	c1 e8 16             	shr    $0x16,%eax
f010104f:	39 f0                	cmp    %esi,%eax
f0101051:	73 ec                	jae    f010103f <check_page_free_list+0x3b>
f0101053:	89 d8                	mov    %ebx,%eax
f0101055:	e8 cd fb ff ff       	call   f0100c27 <page2kva>
f010105a:	83 ec 04             	sub    $0x4,%esp
f010105d:	68 80 00 00 00       	push   $0x80
f0101062:	68 97 00 00 00       	push   $0x97
f0101067:	50                   	push   %eax
f0101068:	e8 33 47 00 00       	call   f01057a0 <memset>
f010106d:	83 c4 10             	add    $0x10,%esp
f0101070:	eb cd                	jmp    f010103f <check_page_free_list+0x3b>
f0101072:	b8 00 00 00 00       	mov    $0x0,%eax
f0101077:	e8 53 fc ff ff       	call   f0100ccf <boot_alloc>
f010107c:	89 45 cc             	mov    %eax,-0x34(%ebp)
f010107f:	8b 1d 6c 12 19 f0    	mov    0xf019126c,%ebx
f0101085:	8b 35 58 12 19 f0    	mov    0xf0191258,%esi
f010108b:	a1 60 12 19 f0       	mov    0xf0191260,%eax
f0101090:	8d 3c c6             	lea    (%esi,%eax,8),%edi
f0101093:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
f010109a:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
f01010a1:	e9 c1 00 00 00       	jmp    f0101167 <check_page_free_list+0x163>
f01010a6:	68 f5 74 10 f0       	push   $0xf01074f5
f01010ab:	68 b0 74 10 f0       	push   $0xf01074b0
f01010b0:	68 d8 02 00 00       	push   $0x2d8
f01010b5:	68 a4 74 10 f0       	push   $0xf01074a4
f01010ba:	e8 ab ef ff ff       	call   f010006a <_panic>
f01010bf:	68 01 75 10 f0       	push   $0xf0107501
f01010c4:	68 b0 74 10 f0       	push   $0xf01074b0
f01010c9:	68 d9 02 00 00       	push   $0x2d9
f01010ce:	68 a4 74 10 f0       	push   $0xf01074a4
f01010d3:	e8 92 ef ff ff       	call   f010006a <_panic>
f01010d8:	68 48 68 10 f0       	push   $0xf0106848
f01010dd:	68 b0 74 10 f0       	push   $0xf01074b0
f01010e2:	68 da 02 00 00       	push   $0x2da
f01010e7:	68 a4 74 10 f0       	push   $0xf01074a4
f01010ec:	e8 79 ef ff ff       	call   f010006a <_panic>
f01010f1:	68 15 75 10 f0       	push   $0xf0107515
f01010f6:	68 b0 74 10 f0       	push   $0xf01074b0
f01010fb:	68 dd 02 00 00       	push   $0x2dd
f0101100:	68 a4 74 10 f0       	push   $0xf01074a4
f0101105:	e8 60 ef ff ff       	call   f010006a <_panic>
f010110a:	68 26 75 10 f0       	push   $0xf0107526
f010110f:	68 b0 74 10 f0       	push   $0xf01074b0
f0101114:	68 de 02 00 00       	push   $0x2de
f0101119:	68 a4 74 10 f0       	push   $0xf01074a4
f010111e:	e8 47 ef ff ff       	call   f010006a <_panic>
f0101123:	68 7c 68 10 f0       	push   $0xf010687c
f0101128:	68 b0 74 10 f0       	push   $0xf01074b0
f010112d:	68 df 02 00 00       	push   $0x2df
f0101132:	68 a4 74 10 f0       	push   $0xf01074a4
f0101137:	e8 2e ef ff ff       	call   f010006a <_panic>
f010113c:	68 3f 75 10 f0       	push   $0xf010753f
f0101141:	68 b0 74 10 f0       	push   $0xf01074b0
f0101146:	68 e0 02 00 00       	push   $0x2e0
f010114b:	68 a4 74 10 f0       	push   $0xf01074a4
f0101150:	e8 15 ef ff ff       	call   f010006a <_panic>
f0101155:	89 d8                	mov    %ebx,%eax
f0101157:	e8 cb fa ff ff       	call   f0100c27 <page2kva>
f010115c:	39 45 cc             	cmp    %eax,-0x34(%ebp)
f010115f:	77 6a                	ja     f01011cb <check_page_free_list+0x1c7>
f0101161:	83 45 d0 01          	addl   $0x1,-0x30(%ebp)
f0101165:	8b 1b                	mov    (%ebx),%ebx
f0101167:	85 db                	test   %ebx,%ebx
f0101169:	0f 84 8e 00 00 00    	je     f01011fd <check_page_free_list+0x1f9>
f010116f:	39 f3                	cmp    %esi,%ebx
f0101171:	0f 82 2f ff ff ff    	jb     f01010a6 <check_page_free_list+0xa2>
f0101177:	39 fb                	cmp    %edi,%ebx
f0101179:	0f 83 40 ff ff ff    	jae    f01010bf <check_page_free_list+0xbb>
f010117f:	89 d8                	mov    %ebx,%eax
f0101181:	29 f0                	sub    %esi,%eax
f0101183:	a8 07                	test   $0x7,%al
f0101185:	0f 85 4d ff ff ff    	jne    f01010d8 <check_page_free_list+0xd4>
f010118b:	89 d8                	mov    %ebx,%eax
f010118d:	e8 cf f9 ff ff       	call   f0100b61 <page2pa>
f0101192:	85 c0                	test   %eax,%eax
f0101194:	0f 84 57 ff ff ff    	je     f01010f1 <check_page_free_list+0xed>
f010119a:	3d 00 00 0a 00       	cmp    $0xa0000,%eax
f010119f:	0f 84 65 ff ff ff    	je     f010110a <check_page_free_list+0x106>
f01011a5:	3d 00 f0 0f 00       	cmp    $0xff000,%eax
f01011aa:	0f 84 73 ff ff ff    	je     f0101123 <check_page_free_list+0x11f>
f01011b0:	3d 00 00 10 00       	cmp    $0x100000,%eax
f01011b5:	74 85                	je     f010113c <check_page_free_list+0x138>
f01011b7:	3d ff ff 0f 00       	cmp    $0xfffff,%eax
f01011bc:	77 97                	ja     f0101155 <check_page_free_list+0x151>
f01011be:	3d 00 70 00 00       	cmp    $0x7000,%eax
f01011c3:	74 1f                	je     f01011e4 <check_page_free_list+0x1e0>
f01011c5:	83 45 d4 01          	addl   $0x1,-0x2c(%ebp)
f01011c9:	eb 9a                	jmp    f0101165 <check_page_free_list+0x161>
f01011cb:	68 a0 68 10 f0       	push   $0xf01068a0
f01011d0:	68 b0 74 10 f0       	push   $0xf01074b0
f01011d5:	68 e1 02 00 00       	push   $0x2e1
f01011da:	68 a4 74 10 f0       	push   $0xf01074a4
f01011df:	e8 86 ee ff ff       	call   f010006a <_panic>
f01011e4:	68 59 75 10 f0       	push   $0xf0107559
f01011e9:	68 b0 74 10 f0       	push   $0xf01074b0
f01011ee:	68 e3 02 00 00       	push   $0x2e3
f01011f3:	68 a4 74 10 f0       	push   $0xf01074a4
f01011f8:	e8 6d ee ff ff       	call   f010006a <_panic>
f01011fd:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
f0101201:	7e 1b                	jle    f010121e <check_page_free_list+0x21a>
f0101203:	83 7d d0 00          	cmpl   $0x0,-0x30(%ebp)
f0101207:	7e 2e                	jle    f0101237 <check_page_free_list+0x233>
f0101209:	83 ec 0c             	sub    $0xc,%esp
f010120c:	68 e8 68 10 f0       	push   $0xf01068e8
f0101211:	e8 bb 25 00 00       	call   f01037d1 <cprintf>
f0101216:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0101219:	5b                   	pop    %ebx
f010121a:	5e                   	pop    %esi
f010121b:	5f                   	pop    %edi
f010121c:	5d                   	pop    %ebp
f010121d:	c3                   	ret
f010121e:	68 76 75 10 f0       	push   $0xf0107576
f0101223:	68 b0 74 10 f0       	push   $0xf01074b0
f0101228:	68 eb 02 00 00       	push   $0x2eb
f010122d:	68 a4 74 10 f0       	push   $0xf01074a4
f0101232:	e8 33 ee ff ff       	call   f010006a <_panic>
f0101237:	68 88 75 10 f0       	push   $0xf0107588
f010123c:	68 b0 74 10 f0       	push   $0xf01074b0
f0101241:	68 ec 02 00 00       	push   $0x2ec
f0101246:	68 a4 74 10 f0       	push   $0xf01074a4
f010124b:	e8 1a ee ff ff       	call   f010006a <_panic>
f0101250:	8b 1d 6c 12 19 f0    	mov    0xf019126c,%ebx
f0101256:	85 db                	test   %ebx,%ebx
f0101258:	0f 84 ca fd ff ff    	je     f0101028 <check_page_free_list+0x24>
f010125e:	8d 45 d8             	lea    -0x28(%ebp),%eax
f0101261:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0101264:	8d 45 dc             	lea    -0x24(%ebp),%eax
f0101267:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f010126a:	89 d8                	mov    %ebx,%eax
f010126c:	e8 f0 f8 ff ff       	call   f0100b61 <page2pa>
f0101271:	c1 e8 16             	shr    $0x16,%eax
f0101274:	0f 95 c0             	setne  %al
f0101277:	0f b6 c0             	movzbl %al,%eax
f010127a:	8b 54 85 e0          	mov    -0x20(%ebp,%eax,4),%edx
f010127e:	89 1a                	mov    %ebx,(%edx)
f0101280:	89 5c 85 e0          	mov    %ebx,-0x20(%ebp,%eax,4)
f0101284:	8b 1b                	mov    (%ebx),%ebx
f0101286:	85 db                	test   %ebx,%ebx
f0101288:	75 e0                	jne    f010126a <check_page_free_list+0x266>
f010128a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f010128d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f0101293:	8b 55 dc             	mov    -0x24(%ebp),%edx
f0101296:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0101299:	89 10                	mov    %edx,(%eax)
f010129b:	8b 45 d8             	mov    -0x28(%ebp),%eax
f010129e:	a3 6c 12 19 f0       	mov    %eax,0xf019126c
f01012a3:	be 01 00 00 00       	mov    $0x1,%esi
f01012a8:	8b 1d 6c 12 19 f0    	mov    0xf019126c,%ebx
f01012ae:	e9 8e fd ff ff       	jmp    f0101041 <check_page_free_list+0x3d>

f01012b3 <pa2page>:
f01012b3:	c1 e8 0c             	shr    $0xc,%eax
f01012b6:	3b 05 60 12 19 f0    	cmp    0xf0191260,%eax
f01012bc:	73 0a                	jae    f01012c8 <pa2page+0x15>
f01012be:	8b 15 58 12 19 f0    	mov    0xf0191258,%edx
f01012c4:	8d 04 c2             	lea    (%edx,%eax,8),%eax
f01012c7:	c3                   	ret
f01012c8:	55                   	push   %ebp
f01012c9:	89 e5                	mov    %esp,%ebp
f01012cb:	83 ec 0c             	sub    $0xc,%esp
f01012ce:	68 0c 69 10 f0       	push   $0xf010690c
f01012d3:	6a 51                	push   $0x51
f01012d5:	68 96 74 10 f0       	push   $0xf0107496
f01012da:	e8 8b ed ff ff       	call   f010006a <_panic>

f01012df <page_init>:
f01012df:	55                   	push   %ebp
f01012e0:	89 e5                	mov    %esp,%ebp
f01012e2:	56                   	push   %esi
f01012e3:	53                   	push   %ebx
f01012e4:	bb 00 00 00 00       	mov    $0x0,%ebx
f01012e9:	eb 23                	jmp    f010130e <page_init+0x2f>
f01012eb:	a1 58 12 19 f0       	mov    0xf0191258,%eax
f01012f0:	8b 15 6c 12 19 f0    	mov    0xf019126c,%edx
f01012f6:	89 14 30             	mov    %edx,(%eax,%esi,1)
f01012f9:	03 35 58 12 19 f0    	add    0xf0191258,%esi
f01012ff:	66 c7 46 04 00 00    	movw   $0x0,0x4(%esi)
f0101305:	89 35 6c 12 19 f0    	mov    %esi,0xf019126c
f010130b:	83 c3 01             	add    $0x1,%ebx
f010130e:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f0101314:	73 53                	jae    f0101369 <page_init+0x8a>
f0101316:	8d 34 dd 00 00 00 00 	lea    0x0(,%ebx,8),%esi
f010131d:	a1 58 12 19 f0       	mov    0xf0191258,%eax
f0101322:	c7 04 d8 00 00 00 00 	movl   $0x0,(%eax,%ebx,8)
f0101329:	83 fb 07             	cmp    $0x7,%ebx
f010132c:	74 dd                	je     f010130b <page_init+0x2c>
f010132e:	85 db                	test   %ebx,%ebx
f0101330:	74 d9                	je     f010130b <page_init+0x2c>
f0101332:	8d 83 60 ff ff ff    	lea    -0xa0(%ebx),%eax
f0101338:	83 f8 5f             	cmp    $0x5f,%eax
f010133b:	76 ce                	jbe    f010130b <page_init+0x2c>
f010133d:	81 fb ff 00 00 00    	cmp    $0xff,%ebx
f0101343:	76 a6                	jbe    f01012eb <page_init+0xc>
f0101345:	b8 00 00 00 00       	mov    $0x0,%eax
f010134a:	e8 80 f9 ff ff       	call   f0100ccf <boot_alloc>
f010134f:	89 c1                	mov    %eax,%ecx
f0101351:	ba 45 01 00 00       	mov    $0x145,%edx
f0101356:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f010135b:	e8 4d f9 ff ff       	call   f0100cad <_paddr>
f0101360:	c1 e8 0c             	shr    $0xc,%eax
f0101363:	39 c3                	cmp    %eax,%ebx
f0101365:	73 84                	jae    f01012eb <page_init+0xc>
f0101367:	eb a2                	jmp    f010130b <page_init+0x2c>
f0101369:	5b                   	pop    %ebx
f010136a:	5e                   	pop    %esi
f010136b:	5d                   	pop    %ebp
f010136c:	c3                   	ret

f010136d <page_alloc>:
f010136d:	55                   	push   %ebp
f010136e:	89 e5                	mov    %esp,%ebp
f0101370:	53                   	push   %ebx
f0101371:	83 ec 04             	sub    $0x4,%esp
f0101374:	8b 1d 6c 12 19 f0    	mov    0xf019126c,%ebx
f010137a:	85 db                	test   %ebx,%ebx
f010137c:	74 13                	je     f0101391 <page_alloc+0x24>
f010137e:	8b 03                	mov    (%ebx),%eax
f0101380:	a3 6c 12 19 f0       	mov    %eax,0xf019126c
f0101385:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
f010138b:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
f010138f:	75 07                	jne    f0101398 <page_alloc+0x2b>
f0101391:	89 d8                	mov    %ebx,%eax
f0101393:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0101396:	c9                   	leave
f0101397:	c3                   	ret
f0101398:	89 d8                	mov    %ebx,%eax
f010139a:	e8 88 f8 ff ff       	call   f0100c27 <page2kva>
f010139f:	83 ec 04             	sub    $0x4,%esp
f01013a2:	68 00 10 00 00       	push   $0x1000
f01013a7:	6a 00                	push   $0x0
f01013a9:	50                   	push   %eax
f01013aa:	e8 f1 43 00 00       	call   f01057a0 <memset>
f01013af:	83 c4 10             	add    $0x10,%esp
f01013b2:	eb dd                	jmp    f0101391 <page_alloc+0x24>

f01013b4 <page_free>:
f01013b4:	55                   	push   %ebp
f01013b5:	89 e5                	mov    %esp,%ebp
f01013b7:	83 ec 08             	sub    $0x8,%esp
f01013ba:	8b 45 08             	mov    0x8(%ebp),%eax
f01013bd:	66 83 78 04 00       	cmpw   $0x0,0x4(%eax)
f01013c2:	75 14                	jne    f01013d8 <page_free+0x24>
f01013c4:	83 38 00             	cmpl   $0x0,(%eax)
f01013c7:	75 26                	jne    f01013ef <page_free+0x3b>
f01013c9:	8b 15 6c 12 19 f0    	mov    0xf019126c,%edx
f01013cf:	89 10                	mov    %edx,(%eax)
f01013d1:	a3 6c 12 19 f0       	mov    %eax,0xf019126c
f01013d6:	c9                   	leave
f01013d7:	c3                   	ret
f01013d8:	83 ec 04             	sub    $0x4,%esp
f01013db:	68 99 75 10 f0       	push   $0xf0107599
f01013e0:	68 74 01 00 00       	push   $0x174
f01013e5:	68 a4 74 10 f0       	push   $0xf01074a4
f01013ea:	e8 7b ec ff ff       	call   f010006a <_panic>
f01013ef:	83 ec 04             	sub    $0x4,%esp
f01013f2:	68 2c 69 10 f0       	push   $0xf010692c
f01013f7:	68 76 01 00 00       	push   $0x176
f01013fc:	68 a4 74 10 f0       	push   $0xf01074a4
f0101401:	e8 64 ec ff ff       	call   f010006a <_panic>

f0101406 <check_page_alloc>:
f0101406:	55                   	push   %ebp
f0101407:	89 e5                	mov    %esp,%ebp
f0101409:	57                   	push   %edi
f010140a:	56                   	push   %esi
f010140b:	53                   	push   %ebx
f010140c:	83 ec 1c             	sub    $0x1c,%esp
f010140f:	83 3d 58 12 19 f0 00 	cmpl   $0x0,0xf0191258
f0101416:	74 0c                	je     f0101424 <check_page_alloc+0x1e>
f0101418:	a1 6c 12 19 f0       	mov    0xf019126c,%eax
f010141d:	bf 00 00 00 00       	mov    $0x0,%edi
f0101422:	eb 1c                	jmp    f0101440 <check_page_alloc+0x3a>
f0101424:	83 ec 04             	sub    $0x4,%esp
f0101427:	68 b7 75 10 f0       	push   $0xf01075b7
f010142c:	68 ff 02 00 00       	push   $0x2ff
f0101431:	68 a4 74 10 f0       	push   $0xf01074a4
f0101436:	e8 2f ec ff ff       	call   f010006a <_panic>
f010143b:	83 c7 01             	add    $0x1,%edi
f010143e:	8b 00                	mov    (%eax),%eax
f0101440:	85 c0                	test   %eax,%eax
f0101442:	75 f7                	jne    f010143b <check_page_alloc+0x35>
f0101444:	83 ec 0c             	sub    $0xc,%esp
f0101447:	6a 00                	push   $0x0
f0101449:	e8 1f ff ff ff       	call   f010136d <page_alloc>
f010144e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0101451:	83 c4 10             	add    $0x10,%esp
f0101454:	85 c0                	test   %eax,%eax
f0101456:	0f 84 ce 01 00 00    	je     f010162a <check_page_alloc+0x224>
f010145c:	83 ec 0c             	sub    $0xc,%esp
f010145f:	6a 00                	push   $0x0
f0101461:	e8 07 ff ff ff       	call   f010136d <page_alloc>
f0101466:	89 c6                	mov    %eax,%esi
f0101468:	83 c4 10             	add    $0x10,%esp
f010146b:	85 c0                	test   %eax,%eax
f010146d:	0f 84 d0 01 00 00    	je     f0101643 <check_page_alloc+0x23d>
f0101473:	83 ec 0c             	sub    $0xc,%esp
f0101476:	6a 00                	push   $0x0
f0101478:	e8 f0 fe ff ff       	call   f010136d <page_alloc>
f010147d:	89 c3                	mov    %eax,%ebx
f010147f:	83 c4 10             	add    $0x10,%esp
f0101482:	85 c0                	test   %eax,%eax
f0101484:	0f 84 d2 01 00 00    	je     f010165c <check_page_alloc+0x256>
f010148a:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
f010148d:	0f 84 e2 01 00 00    	je     f0101675 <check_page_alloc+0x26f>
f0101493:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
f0101496:	0f 84 f2 01 00 00    	je     f010168e <check_page_alloc+0x288>
f010149c:	39 c6                	cmp    %eax,%esi
f010149e:	0f 84 ea 01 00 00    	je     f010168e <check_page_alloc+0x288>
f01014a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f01014a7:	e8 b5 f6 ff ff       	call   f0100b61 <page2pa>
f01014ac:	8b 0d 60 12 19 f0    	mov    0xf0191260,%ecx
f01014b2:	c1 e1 0c             	shl    $0xc,%ecx
f01014b5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
f01014b8:	39 c8                	cmp    %ecx,%eax
f01014ba:	0f 83 e7 01 00 00    	jae    f01016a7 <check_page_alloc+0x2a1>
f01014c0:	89 f0                	mov    %esi,%eax
f01014c2:	e8 9a f6 ff ff       	call   f0100b61 <page2pa>
f01014c7:	8b 4d e0             	mov    -0x20(%ebp),%ecx
f01014ca:	39 c8                	cmp    %ecx,%eax
f01014cc:	0f 83 ee 01 00 00    	jae    f01016c0 <check_page_alloc+0x2ba>
f01014d2:	89 d8                	mov    %ebx,%eax
f01014d4:	e8 88 f6 ff ff       	call   f0100b61 <page2pa>
f01014d9:	8b 4d e0             	mov    -0x20(%ebp),%ecx
f01014dc:	39 c8                	cmp    %ecx,%eax
f01014de:	0f 83 f5 01 00 00    	jae    f01016d9 <check_page_alloc+0x2d3>
f01014e4:	a1 6c 12 19 f0       	mov    0xf019126c,%eax
f01014e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
f01014ec:	c7 05 6c 12 19 f0 00 	movl   $0x0,0xf019126c
f01014f3:	00 00 00 
f01014f6:	83 ec 0c             	sub    $0xc,%esp
f01014f9:	6a 00                	push   $0x0
f01014fb:	e8 6d fe ff ff       	call   f010136d <page_alloc>
f0101500:	83 c4 10             	add    $0x10,%esp
f0101503:	85 c0                	test   %eax,%eax
f0101505:	0f 85 e7 01 00 00    	jne    f01016f2 <check_page_alloc+0x2ec>
f010150b:	83 ec 0c             	sub    $0xc,%esp
f010150e:	ff 75 e4             	push   -0x1c(%ebp)
f0101511:	e8 9e fe ff ff       	call   f01013b4 <page_free>
f0101516:	89 34 24             	mov    %esi,(%esp)
f0101519:	e8 96 fe ff ff       	call   f01013b4 <page_free>
f010151e:	89 1c 24             	mov    %ebx,(%esp)
f0101521:	e8 8e fe ff ff       	call   f01013b4 <page_free>
f0101526:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
f010152d:	e8 3b fe ff ff       	call   f010136d <page_alloc>
f0101532:	89 c3                	mov    %eax,%ebx
f0101534:	83 c4 10             	add    $0x10,%esp
f0101537:	85 c0                	test   %eax,%eax
f0101539:	0f 84 cc 01 00 00    	je     f010170b <check_page_alloc+0x305>
f010153f:	83 ec 0c             	sub    $0xc,%esp
f0101542:	6a 00                	push   $0x0
f0101544:	e8 24 fe ff ff       	call   f010136d <page_alloc>
f0101549:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f010154c:	83 c4 10             	add    $0x10,%esp
f010154f:	85 c0                	test   %eax,%eax
f0101551:	0f 84 cd 01 00 00    	je     f0101724 <check_page_alloc+0x31e>
f0101557:	83 ec 0c             	sub    $0xc,%esp
f010155a:	6a 00                	push   $0x0
f010155c:	e8 0c fe ff ff       	call   f010136d <page_alloc>
f0101561:	89 c6                	mov    %eax,%esi
f0101563:	83 c4 10             	add    $0x10,%esp
f0101566:	85 c0                	test   %eax,%eax
f0101568:	0f 84 cf 01 00 00    	je     f010173d <check_page_alloc+0x337>
f010156e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0101571:	39 c3                	cmp    %eax,%ebx
f0101573:	0f 84 dd 01 00 00    	je     f0101756 <check_page_alloc+0x350>
f0101579:	39 f3                	cmp    %esi,%ebx
f010157b:	0f 84 ee 01 00 00    	je     f010176f <check_page_alloc+0x369>
f0101581:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
f0101584:	0f 84 e5 01 00 00    	je     f010176f <check_page_alloc+0x369>
f010158a:	83 ec 0c             	sub    $0xc,%esp
f010158d:	6a 00                	push   $0x0
f010158f:	e8 d9 fd ff ff       	call   f010136d <page_alloc>
f0101594:	83 c4 10             	add    $0x10,%esp
f0101597:	85 c0                	test   %eax,%eax
f0101599:	0f 85 e9 01 00 00    	jne    f0101788 <check_page_alloc+0x382>
f010159f:	89 d8                	mov    %ebx,%eax
f01015a1:	e8 81 f6 ff ff       	call   f0100c27 <page2kva>
f01015a6:	83 ec 04             	sub    $0x4,%esp
f01015a9:	68 00 10 00 00       	push   $0x1000
f01015ae:	6a 01                	push   $0x1
f01015b0:	50                   	push   %eax
f01015b1:	e8 ea 41 00 00       	call   f01057a0 <memset>
f01015b6:	89 1c 24             	mov    %ebx,(%esp)
f01015b9:	e8 f6 fd ff ff       	call   f01013b4 <page_free>
f01015be:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
f01015c5:	e8 a3 fd ff ff       	call   f010136d <page_alloc>
f01015ca:	83 c4 10             	add    $0x10,%esp
f01015cd:	85 c0                	test   %eax,%eax
f01015cf:	0f 84 cc 01 00 00    	je     f01017a1 <check_page_alloc+0x39b>
f01015d5:	39 c3                	cmp    %eax,%ebx
f01015d7:	0f 85 dd 01 00 00    	jne    f01017ba <check_page_alloc+0x3b4>
f01015dd:	e8 45 f6 ff ff       	call   f0100c27 <page2kva>
f01015e2:	8d 90 00 10 00 00    	lea    0x1000(%eax),%edx
f01015e8:	83 c0 01             	add    $0x1,%eax
f01015eb:	80 78 ff 00          	cmpb   $0x0,-0x1(%eax)
f01015ef:	0f 85 de 01 00 00    	jne    f01017d3 <check_page_alloc+0x3cd>
f01015f5:	39 d0                	cmp    %edx,%eax
f01015f7:	75 ef                	jne    f01015e8 <check_page_alloc+0x1e2>
f01015f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
f01015fc:	a3 6c 12 19 f0       	mov    %eax,0xf019126c
f0101601:	83 ec 0c             	sub    $0xc,%esp
f0101604:	53                   	push   %ebx
f0101605:	e8 aa fd ff ff       	call   f01013b4 <page_free>
f010160a:	83 c4 04             	add    $0x4,%esp
f010160d:	ff 75 e4             	push   -0x1c(%ebp)
f0101610:	e8 9f fd ff ff       	call   f01013b4 <page_free>
f0101615:	89 34 24             	mov    %esi,(%esp)
f0101618:	e8 97 fd ff ff       	call   f01013b4 <page_free>
f010161d:	a1 6c 12 19 f0       	mov    0xf019126c,%eax
f0101622:	83 c4 10             	add    $0x10,%esp
f0101625:	e9 c7 01 00 00       	jmp    f01017f1 <check_page_alloc+0x3eb>
f010162a:	68 d2 75 10 f0       	push   $0xf01075d2
f010162f:	68 b0 74 10 f0       	push   $0xf01074b0
f0101634:	68 07 03 00 00       	push   $0x307
f0101639:	68 a4 74 10 f0       	push   $0xf01074a4
f010163e:	e8 27 ea ff ff       	call   f010006a <_panic>
f0101643:	68 e8 75 10 f0       	push   $0xf01075e8
f0101648:	68 b0 74 10 f0       	push   $0xf01074b0
f010164d:	68 08 03 00 00       	push   $0x308
f0101652:	68 a4 74 10 f0       	push   $0xf01074a4
f0101657:	e8 0e ea ff ff       	call   f010006a <_panic>
f010165c:	68 fe 75 10 f0       	push   $0xf01075fe
f0101661:	68 b0 74 10 f0       	push   $0xf01074b0
f0101666:	68 09 03 00 00       	push   $0x309
f010166b:	68 a4 74 10 f0       	push   $0xf01074a4
f0101670:	e8 f5 e9 ff ff       	call   f010006a <_panic>
f0101675:	68 14 76 10 f0       	push   $0xf0107614
f010167a:	68 b0 74 10 f0       	push   $0xf01074b0
f010167f:	68 0c 03 00 00       	push   $0x30c
f0101684:	68 a4 74 10 f0       	push   $0xf01074a4
f0101689:	e8 dc e9 ff ff       	call   f010006a <_panic>
f010168e:	68 4c 69 10 f0       	push   $0xf010694c
f0101693:	68 b0 74 10 f0       	push   $0xf01074b0
f0101698:	68 0d 03 00 00       	push   $0x30d
f010169d:	68 a4 74 10 f0       	push   $0xf01074a4
f01016a2:	e8 c3 e9 ff ff       	call   f010006a <_panic>
f01016a7:	68 6c 69 10 f0       	push   $0xf010696c
f01016ac:	68 b0 74 10 f0       	push   $0xf01074b0
f01016b1:	68 0e 03 00 00       	push   $0x30e
f01016b6:	68 a4 74 10 f0       	push   $0xf01074a4
f01016bb:	e8 aa e9 ff ff       	call   f010006a <_panic>
f01016c0:	68 8c 69 10 f0       	push   $0xf010698c
f01016c5:	68 b0 74 10 f0       	push   $0xf01074b0
f01016ca:	68 0f 03 00 00       	push   $0x30f
f01016cf:	68 a4 74 10 f0       	push   $0xf01074a4
f01016d4:	e8 91 e9 ff ff       	call   f010006a <_panic>
f01016d9:	68 ac 69 10 f0       	push   $0xf01069ac
f01016de:	68 b0 74 10 f0       	push   $0xf01074b0
f01016e3:	68 10 03 00 00       	push   $0x310
f01016e8:	68 a4 74 10 f0       	push   $0xf01074a4
f01016ed:	e8 78 e9 ff ff       	call   f010006a <_panic>
f01016f2:	68 26 76 10 f0       	push   $0xf0107626
f01016f7:	68 b0 74 10 f0       	push   $0xf01074b0
f01016fc:	68 17 03 00 00       	push   $0x317
f0101701:	68 a4 74 10 f0       	push   $0xf01074a4
f0101706:	e8 5f e9 ff ff       	call   f010006a <_panic>
f010170b:	68 d2 75 10 f0       	push   $0xf01075d2
f0101710:	68 b0 74 10 f0       	push   $0xf01074b0
f0101715:	68 1e 03 00 00       	push   $0x31e
f010171a:	68 a4 74 10 f0       	push   $0xf01074a4
f010171f:	e8 46 e9 ff ff       	call   f010006a <_panic>
f0101724:	68 e8 75 10 f0       	push   $0xf01075e8
f0101729:	68 b0 74 10 f0       	push   $0xf01074b0
f010172e:	68 1f 03 00 00       	push   $0x31f
f0101733:	68 a4 74 10 f0       	push   $0xf01074a4
f0101738:	e8 2d e9 ff ff       	call   f010006a <_panic>
f010173d:	68 fe 75 10 f0       	push   $0xf01075fe
f0101742:	68 b0 74 10 f0       	push   $0xf01074b0
f0101747:	68 20 03 00 00       	push   $0x320
f010174c:	68 a4 74 10 f0       	push   $0xf01074a4
f0101751:	e8 14 e9 ff ff       	call   f010006a <_panic>
f0101756:	68 14 76 10 f0       	push   $0xf0107614
f010175b:	68 b0 74 10 f0       	push   $0xf01074b0
f0101760:	68 22 03 00 00       	push   $0x322
f0101765:	68 a4 74 10 f0       	push   $0xf01074a4
f010176a:	e8 fb e8 ff ff       	call   f010006a <_panic>
f010176f:	68 4c 69 10 f0       	push   $0xf010694c
f0101774:	68 b0 74 10 f0       	push   $0xf01074b0
f0101779:	68 23 03 00 00       	push   $0x323
f010177e:	68 a4 74 10 f0       	push   $0xf01074a4
f0101783:	e8 e2 e8 ff ff       	call   f010006a <_panic>
f0101788:	68 26 76 10 f0       	push   $0xf0107626
f010178d:	68 b0 74 10 f0       	push   $0xf01074b0
f0101792:	68 24 03 00 00       	push   $0x324
f0101797:	68 a4 74 10 f0       	push   $0xf01074a4
f010179c:	e8 c9 e8 ff ff       	call   f010006a <_panic>
f01017a1:	68 35 76 10 f0       	push   $0xf0107635
f01017a6:	68 b0 74 10 f0       	push   $0xf01074b0
f01017ab:	68 29 03 00 00       	push   $0x329
f01017b0:	68 a4 74 10 f0       	push   $0xf01074a4
f01017b5:	e8 b0 e8 ff ff       	call   f010006a <_panic>
f01017ba:	68 53 76 10 f0       	push   $0xf0107653
f01017bf:	68 b0 74 10 f0       	push   $0xf01074b0
f01017c4:	68 2a 03 00 00       	push   $0x32a
f01017c9:	68 a4 74 10 f0       	push   $0xf01074a4
f01017ce:	e8 97 e8 ff ff       	call   f010006a <_panic>
f01017d3:	68 63 76 10 f0       	push   $0xf0107663
f01017d8:	68 b0 74 10 f0       	push   $0xf01074b0
f01017dd:	68 2d 03 00 00       	push   $0x32d
f01017e2:	68 a4 74 10 f0       	push   $0xf01074a4
f01017e7:	e8 7e e8 ff ff       	call   f010006a <_panic>
f01017ec:	83 ef 01             	sub    $0x1,%edi
f01017ef:	8b 00                	mov    (%eax),%eax
f01017f1:	85 c0                	test   %eax,%eax
f01017f3:	75 f7                	jne    f01017ec <check_page_alloc+0x3e6>
f01017f5:	85 ff                	test   %edi,%edi
f01017f7:	75 18                	jne    f0101811 <check_page_alloc+0x40b>
f01017f9:	83 ec 0c             	sub    $0xc,%esp
f01017fc:	68 cc 69 10 f0       	push   $0xf01069cc
f0101801:	e8 cb 1f 00 00       	call   f01037d1 <cprintf>
f0101806:	83 c4 10             	add    $0x10,%esp
f0101809:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010180c:	5b                   	pop    %ebx
f010180d:	5e                   	pop    %esi
f010180e:	5f                   	pop    %edi
f010180f:	5d                   	pop    %ebp
f0101810:	c3                   	ret
f0101811:	68 6d 76 10 f0       	push   $0xf010766d
f0101816:	68 b0 74 10 f0       	push   $0xf01074b0
f010181b:	68 3a 03 00 00       	push   $0x33a
f0101820:	68 a4 74 10 f0       	push   $0xf01074a4
f0101825:	e8 40 e8 ff ff       	call   f010006a <_panic>

f010182a <page_decref>:
f010182a:	55                   	push   %ebp
f010182b:	89 e5                	mov    %esp,%ebp
f010182d:	83 ec 08             	sub    $0x8,%esp
f0101830:	8b 55 08             	mov    0x8(%ebp),%edx
f0101833:	0f b7 42 04          	movzwl 0x4(%edx),%eax
f0101837:	83 e8 01             	sub    $0x1,%eax
f010183a:	66 89 42 04          	mov    %ax,0x4(%edx)
f010183e:	66 85 c0             	test   %ax,%ax
f0101841:	74 02                	je     f0101845 <page_decref+0x1b>
f0101843:	c9                   	leave
f0101844:	c3                   	ret
f0101845:	83 ec 0c             	sub    $0xc,%esp
f0101848:	52                   	push   %edx
f0101849:	e8 66 fb ff ff       	call   f01013b4 <page_free>
f010184e:	83 c4 10             	add    $0x10,%esp
f0101851:	eb f0                	jmp    f0101843 <page_decref+0x19>

f0101853 <pgdir_walk>:
f0101853:	55                   	push   %ebp
f0101854:	89 e5                	mov    %esp,%ebp
f0101856:	56                   	push   %esi
f0101857:	53                   	push   %ebx
f0101858:	8b 75 0c             	mov    0xc(%ebp),%esi
f010185b:	89 f3                	mov    %esi,%ebx
f010185d:	c1 eb 16             	shr    $0x16,%ebx
f0101860:	c1 e3 02             	shl    $0x2,%ebx
f0101863:	03 5d 08             	add    0x8(%ebp),%ebx
f0101866:	83 3b 00             	cmpl   $0x0,(%ebx)
f0101869:	75 06                	jne    f0101871 <pgdir_walk+0x1e>
f010186b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
f010186f:	75 12                	jne    f0101883 <pgdir_walk+0x30>
f0101871:	8b 0b                	mov    (%ebx),%ecx
f0101873:	b8 00 00 00 00       	mov    $0x0,%eax
f0101878:	85 c9                	test   %ecx,%ecx
f010187a:	75 29                	jne    f01018a5 <pgdir_walk+0x52>
f010187c:	8d 65 f8             	lea    -0x8(%ebp),%esp
f010187f:	5b                   	pop    %ebx
f0101880:	5e                   	pop    %esi
f0101881:	5d                   	pop    %ebp
f0101882:	c3                   	ret
f0101883:	83 ec 0c             	sub    $0xc,%esp
f0101886:	6a 01                	push   $0x1
f0101888:	e8 e0 fa ff ff       	call   f010136d <page_alloc>
f010188d:	83 c4 10             	add    $0x10,%esp
f0101890:	85 c0                	test   %eax,%eax
f0101892:	74 dd                	je     f0101871 <pgdir_walk+0x1e>
f0101894:	66 83 40 04 01       	addw   $0x1,0x4(%eax)
f0101899:	e8 c3 f2 ff ff       	call   f0100b61 <page2pa>
f010189e:	83 c8 07             	or     $0x7,%eax
f01018a1:	89 c1                	mov    %eax,%ecx
f01018a3:	89 03                	mov    %eax,(%ebx)
f01018a5:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
f01018ab:	ba a8 01 00 00       	mov    $0x1a8,%edx
f01018b0:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f01018b5:	e8 41 f3 ff ff       	call   f0100bfb <_kaddr>
f01018ba:	c1 ee 0a             	shr    $0xa,%esi
f01018bd:	81 e6 fc 0f 00 00    	and    $0xffc,%esi
f01018c3:	01 f0                	add    %esi,%eax
f01018c5:	eb b5                	jmp    f010187c <pgdir_walk+0x29>

f01018c7 <page_lookup>:
f01018c7:	55                   	push   %ebp
f01018c8:	89 e5                	mov    %esp,%ebp
f01018ca:	53                   	push   %ebx
f01018cb:	83 ec 08             	sub    $0x8,%esp
f01018ce:	8b 5d 10             	mov    0x10(%ebp),%ebx
f01018d1:	6a 00                	push   $0x0
f01018d3:	ff 75 0c             	push   0xc(%ebp)
f01018d6:	ff 75 08             	push   0x8(%ebp)
f01018d9:	e8 75 ff ff ff       	call   f0101853 <pgdir_walk>
f01018de:	83 c4 10             	add    $0x10,%esp
f01018e1:	85 c0                	test   %eax,%eax
f01018e3:	74 17                	je     f01018fc <page_lookup+0x35>
f01018e5:	83 38 00             	cmpl   $0x0,(%eax)
f01018e8:	74 17                	je     f0101901 <page_lookup+0x3a>
f01018ea:	85 db                	test   %ebx,%ebx
f01018ec:	74 02                	je     f01018f0 <page_lookup+0x29>
f01018ee:	89 03                	mov    %eax,(%ebx)
f01018f0:	8b 00                	mov    (%eax),%eax
f01018f2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f01018f7:	e8 b7 f9 ff ff       	call   f01012b3 <pa2page>
f01018fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01018ff:	c9                   	leave
f0101900:	c3                   	ret
f0101901:	b8 00 00 00 00       	mov    $0x0,%eax
f0101906:	eb f4                	jmp    f01018fc <page_lookup+0x35>

f0101908 <tlb_invalidate>:
f0101908:	55                   	push   %ebp
f0101909:	89 e5                	mov    %esp,%ebp
f010190b:	83 ec 08             	sub    $0x8,%esp
f010190e:	e8 f1 44 00 00       	call   f0105e04 <cpunum>
f0101913:	6b c0 74             	imul   $0x74,%eax,%eax
f0101916:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f010191d:	74 16                	je     f0101935 <tlb_invalidate+0x2d>
f010191f:	e8 e0 44 00 00       	call   f0105e04 <cpunum>
f0101924:	6b c0 74             	imul   $0x74,%eax,%eax
f0101927:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f010192d:	8b 55 08             	mov    0x8(%ebp),%edx
f0101930:	39 50 60             	cmp    %edx,0x60(%eax)
f0101933:	75 08                	jne    f010193d <tlb_invalidate+0x35>
f0101935:	8b 45 0c             	mov    0xc(%ebp),%eax
f0101938:	e8 14 f2 ff ff       	call   f0100b51 <invlpg>
f010193d:	c9                   	leave
f010193e:	c3                   	ret

f010193f <page_remove>:
f010193f:	55                   	push   %ebp
f0101940:	89 e5                	mov    %esp,%ebp
f0101942:	57                   	push   %edi
f0101943:	56                   	push   %esi
f0101944:	53                   	push   %ebx
f0101945:	83 ec 20             	sub    $0x20,%esp
f0101948:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010194b:	8b 75 0c             	mov    0xc(%ebp),%esi
f010194e:	6a 00                	push   $0x0
f0101950:	56                   	push   %esi
f0101951:	53                   	push   %ebx
f0101952:	e8 fc fe ff ff       	call   f0101853 <pgdir_walk>
f0101957:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f010195a:	83 c4 0c             	add    $0xc,%esp
f010195d:	8d 45 e4             	lea    -0x1c(%ebp),%eax
f0101960:	50                   	push   %eax
f0101961:	56                   	push   %esi
f0101962:	53                   	push   %ebx
f0101963:	e8 5f ff ff ff       	call   f01018c7 <page_lookup>
f0101968:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f010196b:	83 c4 10             	add    $0x10,%esp
f010196e:	85 ff                	test   %edi,%edi
f0101970:	74 05                	je     f0101977 <page_remove+0x38>
f0101972:	83 3f 00             	cmpl   $0x0,(%edi)
f0101975:	75 08                	jne    f010197f <page_remove+0x40>
f0101977:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010197a:	5b                   	pop    %ebx
f010197b:	5e                   	pop    %esi
f010197c:	5f                   	pop    %edi
f010197d:	5d                   	pop    %ebp
f010197e:	c3                   	ret
f010197f:	83 ec 0c             	sub    $0xc,%esp
f0101982:	50                   	push   %eax
f0101983:	e8 a2 fe ff ff       	call   f010182a <page_decref>
f0101988:	c7 07 00 00 00 00    	movl   $0x0,(%edi)
f010198e:	83 c4 08             	add    $0x8,%esp
f0101991:	56                   	push   %esi
f0101992:	53                   	push   %ebx
f0101993:	e8 70 ff ff ff       	call   f0101908 <tlb_invalidate>
f0101998:	83 c4 10             	add    $0x10,%esp
f010199b:	eb da                	jmp    f0101977 <page_remove+0x38>

f010199d <boot_map_region>:
f010199d:	55                   	push   %ebp
f010199e:	89 e5                	mov    %esp,%ebp
f01019a0:	57                   	push   %edi
f01019a1:	56                   	push   %esi
f01019a2:	53                   	push   %ebx
f01019a3:	83 ec 1c             	sub    $0x1c,%esp
f01019a6:	89 c6                	mov    %eax,%esi
f01019a8:	89 55 dc             	mov    %edx,-0x24(%ebp)
f01019ab:	89 4d e0             	mov    %ecx,-0x20(%ebp)
f01019ae:	bb 00 00 00 00       	mov    $0x0,%ebx
f01019b3:	eb 38                	jmp    f01019ed <boot_map_region+0x50>
f01019b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
f01019b8:	8d 3c 03             	lea    (%ebx,%eax,1),%edi
f01019bb:	83 ec 04             	sub    $0x4,%esp
f01019be:	6a 01                	push   $0x1
f01019c0:	57                   	push   %edi
f01019c1:	56                   	push   %esi
f01019c2:	e8 8c fe ff ff       	call   f0101853 <pgdir_walk>
f01019c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f01019ca:	83 c4 08             	add    $0x8,%esp
f01019cd:	57                   	push   %edi
f01019ce:	56                   	push   %esi
f01019cf:	e8 6b ff ff ff       	call   f010193f <page_remove>
f01019d4:	89 d8                	mov    %ebx,%eax
f01019d6:	03 45 08             	add    0x8(%ebp),%eax
f01019d9:	0b 45 0c             	or     0xc(%ebp),%eax
f01019dc:	83 c8 01             	or     $0x1,%eax
f01019df:	8b 55 e4             	mov    -0x1c(%ebp),%edx
f01019e2:	89 02                	mov    %eax,(%edx)
f01019e4:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f01019ea:	83 c4 10             	add    $0x10,%esp
f01019ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
f01019f0:	39 c3                	cmp    %eax,%ebx
f01019f2:	72 c1                	jb     f01019b5 <boot_map_region+0x18>
f01019f4:	8d 65 f4             	lea    -0xc(%ebp),%esp
f01019f7:	5b                   	pop    %ebx
f01019f8:	5e                   	pop    %esi
f01019f9:	5f                   	pop    %edi
f01019fa:	5d                   	pop    %ebp
f01019fb:	c3                   	ret

f01019fc <mem_init_mp>:
f01019fc:	55                   	push   %ebp
f01019fd:	89 e5                	mov    %esp,%ebp
f01019ff:	57                   	push   %edi
f0101a00:	56                   	push   %esi
f0101a01:	53                   	push   %ebx
f0101a02:	83 ec 0c             	sub    $0xc,%esp
f0101a05:	bb 00 20 19 f0       	mov    $0xf0192000,%ebx
f0101a0a:	bf 00 20 1d f0       	mov    $0xf01d2000,%edi
f0101a0f:	be 00 80 ff ef       	mov    $0xefff8000,%esi
f0101a14:	89 d9                	mov    %ebx,%ecx
f0101a16:	ba 12 01 00 00       	mov    $0x112,%edx
f0101a1b:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0101a20:	e8 88 f2 ff ff       	call   f0100cad <_paddr>
f0101a25:	83 ec 08             	sub    $0x8,%esp
f0101a28:	6a 03                	push   $0x3
f0101a2a:	50                   	push   %eax
f0101a2b:	b9 00 80 00 00       	mov    $0x8000,%ecx
f0101a30:	89 f2                	mov    %esi,%edx
f0101a32:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0101a37:	e8 61 ff ff ff       	call   f010199d <boot_map_region>
f0101a3c:	81 c3 00 80 00 00    	add    $0x8000,%ebx
f0101a42:	81 ee 00 00 01 00    	sub    $0x10000,%esi
f0101a48:	83 c4 10             	add    $0x10,%esp
f0101a4b:	39 fb                	cmp    %edi,%ebx
f0101a4d:	75 c5                	jne    f0101a14 <mem_init_mp+0x18>
f0101a4f:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0101a52:	5b                   	pop    %ebx
f0101a53:	5e                   	pop    %esi
f0101a54:	5f                   	pop    %edi
f0101a55:	5d                   	pop    %ebp
f0101a56:	c3                   	ret

f0101a57 <page_insert>:
f0101a57:	55                   	push   %ebp
f0101a58:	89 e5                	mov    %esp,%ebp
f0101a5a:	57                   	push   %edi
f0101a5b:	56                   	push   %esi
f0101a5c:	53                   	push   %ebx
f0101a5d:	83 ec 10             	sub    $0x10,%esp
f0101a60:	8b 75 0c             	mov    0xc(%ebp),%esi
f0101a63:	8b 7d 10             	mov    0x10(%ebp),%edi
f0101a66:	6a 01                	push   $0x1
f0101a68:	57                   	push   %edi
f0101a69:	ff 75 08             	push   0x8(%ebp)
f0101a6c:	e8 e2 fd ff ff       	call   f0101853 <pgdir_walk>
f0101a71:	83 c4 10             	add    $0x10,%esp
f0101a74:	85 c0                	test   %eax,%eax
f0101a76:	74 32                	je     f0101aaa <page_insert+0x53>
f0101a78:	89 c3                	mov    %eax,%ebx
f0101a7a:	66 83 46 04 01       	addw   $0x1,0x4(%esi)
f0101a7f:	83 ec 08             	sub    $0x8,%esp
f0101a82:	57                   	push   %edi
f0101a83:	ff 75 08             	push   0x8(%ebp)
f0101a86:	e8 b4 fe ff ff       	call   f010193f <page_remove>
f0101a8b:	89 f0                	mov    %esi,%eax
f0101a8d:	e8 cf f0 ff ff       	call   f0100b61 <page2pa>
f0101a92:	0b 45 14             	or     0x14(%ebp),%eax
f0101a95:	83 c8 01             	or     $0x1,%eax
f0101a98:	89 03                	mov    %eax,(%ebx)
f0101a9a:	83 c4 10             	add    $0x10,%esp
f0101a9d:	b8 00 00 00 00       	mov    $0x0,%eax
f0101aa2:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0101aa5:	5b                   	pop    %ebx
f0101aa6:	5e                   	pop    %esi
f0101aa7:	5f                   	pop    %edi
f0101aa8:	5d                   	pop    %ebp
f0101aa9:	c3                   	ret
f0101aaa:	b8 fc ff ff ff       	mov    $0xfffffffc,%eax
f0101aaf:	eb f1                	jmp    f0101aa2 <page_insert+0x4b>

f0101ab1 <check_page_installed_pgdir>:
f0101ab1:	55                   	push   %ebp
f0101ab2:	89 e5                	mov    %esp,%ebp
f0101ab4:	57                   	push   %edi
f0101ab5:	56                   	push   %esi
f0101ab6:	53                   	push   %ebx
f0101ab7:	83 ec 18             	sub    $0x18,%esp
f0101aba:	6a 00                	push   $0x0
f0101abc:	e8 ac f8 ff ff       	call   f010136d <page_alloc>
f0101ac1:	83 c4 10             	add    $0x10,%esp
f0101ac4:	85 c0                	test   %eax,%eax
f0101ac6:	0f 84 67 01 00 00    	je     f0101c33 <check_page_installed_pgdir+0x182>
f0101acc:	89 c6                	mov    %eax,%esi
f0101ace:	83 ec 0c             	sub    $0xc,%esp
f0101ad1:	6a 00                	push   $0x0
f0101ad3:	e8 95 f8 ff ff       	call   f010136d <page_alloc>
f0101ad8:	89 c7                	mov    %eax,%edi
f0101ada:	83 c4 10             	add    $0x10,%esp
f0101add:	85 c0                	test   %eax,%eax
f0101adf:	0f 84 67 01 00 00    	je     f0101c4c <check_page_installed_pgdir+0x19b>
f0101ae5:	83 ec 0c             	sub    $0xc,%esp
f0101ae8:	6a 00                	push   $0x0
f0101aea:	e8 7e f8 ff ff       	call   f010136d <page_alloc>
f0101aef:	89 c3                	mov    %eax,%ebx
f0101af1:	83 c4 10             	add    $0x10,%esp
f0101af4:	85 c0                	test   %eax,%eax
f0101af6:	0f 84 69 01 00 00    	je     f0101c65 <check_page_installed_pgdir+0x1b4>
f0101afc:	83 ec 0c             	sub    $0xc,%esp
f0101aff:	56                   	push   %esi
f0101b00:	e8 af f8 ff ff       	call   f01013b4 <page_free>
f0101b05:	89 f8                	mov    %edi,%eax
f0101b07:	e8 1b f1 ff ff       	call   f0100c27 <page2kva>
f0101b0c:	83 c4 0c             	add    $0xc,%esp
f0101b0f:	68 00 10 00 00       	push   $0x1000
f0101b14:	6a 01                	push   $0x1
f0101b16:	50                   	push   %eax
f0101b17:	e8 84 3c 00 00       	call   f01057a0 <memset>
f0101b1c:	89 d8                	mov    %ebx,%eax
f0101b1e:	e8 04 f1 ff ff       	call   f0100c27 <page2kva>
f0101b23:	83 c4 0c             	add    $0xc,%esp
f0101b26:	68 00 10 00 00       	push   $0x1000
f0101b2b:	6a 02                	push   $0x2
f0101b2d:	50                   	push   %eax
f0101b2e:	e8 6d 3c 00 00       	call   f01057a0 <memset>
f0101b33:	6a 02                	push   $0x2
f0101b35:	68 00 10 00 00       	push   $0x1000
f0101b3a:	57                   	push   %edi
f0101b3b:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101b41:	e8 11 ff ff ff       	call   f0101a57 <page_insert>
f0101b46:	83 c4 20             	add    $0x20,%esp
f0101b49:	66 83 7f 04 01       	cmpw   $0x1,0x4(%edi)
f0101b4e:	0f 85 2a 01 00 00    	jne    f0101c7e <check_page_installed_pgdir+0x1cd>
f0101b54:	81 3d 00 10 00 00 01 	cmpl   $0x1010101,0x1000
f0101b5b:	01 01 01 
f0101b5e:	0f 85 33 01 00 00    	jne    f0101c97 <check_page_installed_pgdir+0x1e6>
f0101b64:	6a 02                	push   $0x2
f0101b66:	68 00 10 00 00       	push   $0x1000
f0101b6b:	53                   	push   %ebx
f0101b6c:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101b72:	e8 e0 fe ff ff       	call   f0101a57 <page_insert>
f0101b77:	83 c4 10             	add    $0x10,%esp
f0101b7a:	81 3d 00 10 00 00 02 	cmpl   $0x2020202,0x1000
f0101b81:	02 02 02 
f0101b84:	0f 85 26 01 00 00    	jne    f0101cb0 <check_page_installed_pgdir+0x1ff>
f0101b8a:	66 83 7b 04 01       	cmpw   $0x1,0x4(%ebx)
f0101b8f:	0f 85 34 01 00 00    	jne    f0101cc9 <check_page_installed_pgdir+0x218>
f0101b95:	66 83 7f 04 00       	cmpw   $0x0,0x4(%edi)
f0101b9a:	0f 85 42 01 00 00    	jne    f0101ce2 <check_page_installed_pgdir+0x231>
f0101ba0:	c7 05 00 10 00 00 03 	movl   $0x3030303,0x1000
f0101ba7:	03 03 03 
f0101baa:	89 d8                	mov    %ebx,%eax
f0101bac:	e8 76 f0 ff ff       	call   f0100c27 <page2kva>
f0101bb1:	81 38 03 03 03 03    	cmpl   $0x3030303,(%eax)
f0101bb7:	0f 85 3e 01 00 00    	jne    f0101cfb <check_page_installed_pgdir+0x24a>
f0101bbd:	83 ec 08             	sub    $0x8,%esp
f0101bc0:	68 00 10 00 00       	push   $0x1000
f0101bc5:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101bcb:	e8 6f fd ff ff       	call   f010193f <page_remove>
f0101bd0:	83 c4 10             	add    $0x10,%esp
f0101bd3:	66 83 7b 04 00       	cmpw   $0x0,0x4(%ebx)
f0101bd8:	0f 85 36 01 00 00    	jne    f0101d14 <check_page_installed_pgdir+0x263>
f0101bde:	8b 1d 5c 12 19 f0    	mov    0xf019125c,%ebx
f0101be4:	89 f0                	mov    %esi,%eax
f0101be6:	e8 76 ef ff ff       	call   f0100b61 <page2pa>
f0101beb:	89 c2                	mov    %eax,%edx
f0101bed:	8b 03                	mov    (%ebx),%eax
f0101bef:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0101bf4:	39 d0                	cmp    %edx,%eax
f0101bf6:	0f 85 31 01 00 00    	jne    f0101d2d <check_page_installed_pgdir+0x27c>
f0101bfc:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
f0101c02:	66 83 7e 04 01       	cmpw   $0x1,0x4(%esi)
f0101c07:	0f 85 39 01 00 00    	jne    f0101d46 <check_page_installed_pgdir+0x295>
f0101c0d:	66 c7 46 04 00 00    	movw   $0x0,0x4(%esi)
f0101c13:	83 ec 0c             	sub    $0xc,%esp
f0101c16:	56                   	push   %esi
f0101c17:	e8 98 f7 ff ff       	call   f01013b4 <page_free>
f0101c1c:	c7 04 24 88 6a 10 f0 	movl   $0xf0106a88,(%esp)
f0101c23:	e8 a9 1b 00 00       	call   f01037d1 <cprintf>
f0101c28:	83 c4 10             	add    $0x10,%esp
f0101c2b:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0101c2e:	5b                   	pop    %ebx
f0101c2f:	5e                   	pop    %esi
f0101c30:	5f                   	pop    %edi
f0101c31:	5d                   	pop    %ebp
f0101c32:	c3                   	ret
f0101c33:	68 d2 75 10 f0       	push   $0xf01075d2
f0101c38:	68 b0 74 10 f0       	push   $0xf01074b0
f0101c3d:	68 5c 04 00 00       	push   $0x45c
f0101c42:	68 a4 74 10 f0       	push   $0xf01074a4
f0101c47:	e8 1e e4 ff ff       	call   f010006a <_panic>
f0101c4c:	68 e8 75 10 f0       	push   $0xf01075e8
f0101c51:	68 b0 74 10 f0       	push   $0xf01074b0
f0101c56:	68 5d 04 00 00       	push   $0x45d
f0101c5b:	68 a4 74 10 f0       	push   $0xf01074a4
f0101c60:	e8 05 e4 ff ff       	call   f010006a <_panic>
f0101c65:	68 fe 75 10 f0       	push   $0xf01075fe
f0101c6a:	68 b0 74 10 f0       	push   $0xf01074b0
f0101c6f:	68 5e 04 00 00       	push   $0x45e
f0101c74:	68 a4 74 10 f0       	push   $0xf01074a4
f0101c79:	e8 ec e3 ff ff       	call   f010006a <_panic>
f0101c7e:	68 78 76 10 f0       	push   $0xf0107678
f0101c83:	68 b0 74 10 f0       	push   $0xf01074b0
f0101c88:	68 63 04 00 00       	push   $0x463
f0101c8d:	68 a4 74 10 f0       	push   $0xf01074a4
f0101c92:	e8 d3 e3 ff ff       	call   f010006a <_panic>
f0101c97:	68 ec 69 10 f0       	push   $0xf01069ec
f0101c9c:	68 b0 74 10 f0       	push   $0xf01074b0
f0101ca1:	68 64 04 00 00       	push   $0x464
f0101ca6:	68 a4 74 10 f0       	push   $0xf01074a4
f0101cab:	e8 ba e3 ff ff       	call   f010006a <_panic>
f0101cb0:	68 10 6a 10 f0       	push   $0xf0106a10
f0101cb5:	68 b0 74 10 f0       	push   $0xf01074b0
f0101cba:	68 66 04 00 00       	push   $0x466
f0101cbf:	68 a4 74 10 f0       	push   $0xf01074a4
f0101cc4:	e8 a1 e3 ff ff       	call   f010006a <_panic>
f0101cc9:	68 89 76 10 f0       	push   $0xf0107689
f0101cce:	68 b0 74 10 f0       	push   $0xf01074b0
f0101cd3:	68 67 04 00 00       	push   $0x467
f0101cd8:	68 a4 74 10 f0       	push   $0xf01074a4
f0101cdd:	e8 88 e3 ff ff       	call   f010006a <_panic>
f0101ce2:	68 9a 76 10 f0       	push   $0xf010769a
f0101ce7:	68 b0 74 10 f0       	push   $0xf01074b0
f0101cec:	68 68 04 00 00       	push   $0x468
f0101cf1:	68 a4 74 10 f0       	push   $0xf01074a4
f0101cf6:	e8 6f e3 ff ff       	call   f010006a <_panic>
f0101cfb:	68 34 6a 10 f0       	push   $0xf0106a34
f0101d00:	68 b0 74 10 f0       	push   $0xf01074b0
f0101d05:	68 6a 04 00 00       	push   $0x46a
f0101d0a:	68 a4 74 10 f0       	push   $0xf01074a4
f0101d0f:	e8 56 e3 ff ff       	call   f010006a <_panic>
f0101d14:	68 ab 76 10 f0       	push   $0xf01076ab
f0101d19:	68 b0 74 10 f0       	push   $0xf01074b0
f0101d1e:	68 6c 04 00 00       	push   $0x46c
f0101d23:	68 a4 74 10 f0       	push   $0xf01074a4
f0101d28:	e8 3d e3 ff ff       	call   f010006a <_panic>
f0101d2d:	68 60 6a 10 f0       	push   $0xf0106a60
f0101d32:	68 b0 74 10 f0       	push   $0xf01074b0
f0101d37:	68 6f 04 00 00       	push   $0x46f
f0101d3c:	68 a4 74 10 f0       	push   $0xf01074a4
f0101d41:	e8 24 e3 ff ff       	call   f010006a <_panic>
f0101d46:	68 bc 76 10 f0       	push   $0xf01076bc
f0101d4b:	68 b0 74 10 f0       	push   $0xf01074b0
f0101d50:	68 71 04 00 00       	push   $0x471
f0101d55:	68 a4 74 10 f0       	push   $0xf01074a4
f0101d5a:	e8 0b e3 ff ff       	call   f010006a <_panic>

f0101d5f <mmio_map_region>:
f0101d5f:	55                   	push   %ebp
f0101d60:	89 e5                	mov    %esp,%ebp
f0101d62:	53                   	push   %ebx
f0101d63:	83 ec 04             	sub    $0x4,%esp
f0101d66:	8b 45 08             	mov    0x8(%ebp),%eax
f0101d69:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0101d6e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f0101d71:	8d 99 ff 0f 00 00    	lea    0xfff(%ecx),%ebx
f0101d77:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
f0101d7d:	8b 15 00 23 11 f0    	mov    0xf0112300,%edx
f0101d83:	8d 0c 1a             	lea    (%edx,%ebx,1),%ecx
f0101d86:	81 f9 ff ff bf ef    	cmp    $0xefbfffff,%ecx
f0101d8c:	77 24                	ja     f0101db2 <mmio_map_region+0x53>
f0101d8e:	83 ec 08             	sub    $0x8,%esp
f0101d91:	6a 1b                	push   $0x1b
f0101d93:	50                   	push   %eax
f0101d94:	89 d9                	mov    %ebx,%ecx
f0101d96:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0101d9b:	e8 fd fb ff ff       	call   f010199d <boot_map_region>
f0101da0:	a1 00 23 11 f0       	mov    0xf0112300,%eax
f0101da5:	01 c3                	add    %eax,%ebx
f0101da7:	89 1d 00 23 11 f0    	mov    %ebx,0xf0112300
f0101dad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0101db0:	c9                   	leave
f0101db1:	c3                   	ret
f0101db2:	83 ec 04             	sub    $0x4,%esp
f0101db5:	68 b4 6a 10 f0       	push   $0xf0106ab4
f0101dba:	68 69 02 00 00       	push   $0x269
f0101dbf:	68 a4 74 10 f0       	push   $0xf01074a4
f0101dc4:	e8 a1 e2 ff ff       	call   f010006a <_panic>

f0101dc9 <check_page>:
f0101dc9:	55                   	push   %ebp
f0101dca:	89 e5                	mov    %esp,%ebp
f0101dcc:	57                   	push   %edi
f0101dcd:	56                   	push   %esi
f0101dce:	53                   	push   %ebx
f0101dcf:	83 ec 38             	sub    $0x38,%esp
f0101dd2:	6a 00                	push   $0x0
f0101dd4:	e8 94 f5 ff ff       	call   f010136d <page_alloc>
f0101dd9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
f0101ddc:	83 c4 10             	add    $0x10,%esp
f0101ddf:	85 c0                	test   %eax,%eax
f0101de1:	0f 84 6a 07 00 00    	je     f0102551 <check_page+0x788>
f0101de7:	83 ec 0c             	sub    $0xc,%esp
f0101dea:	6a 00                	push   $0x0
f0101dec:	e8 7c f5 ff ff       	call   f010136d <page_alloc>
f0101df1:	89 c7                	mov    %eax,%edi
f0101df3:	83 c4 10             	add    $0x10,%esp
f0101df6:	85 c0                	test   %eax,%eax
f0101df8:	0f 84 6c 07 00 00    	je     f010256a <check_page+0x7a1>
f0101dfe:	83 ec 0c             	sub    $0xc,%esp
f0101e01:	6a 00                	push   $0x0
f0101e03:	e8 65 f5 ff ff       	call   f010136d <page_alloc>
f0101e08:	89 c3                	mov    %eax,%ebx
f0101e0a:	83 c4 10             	add    $0x10,%esp
f0101e0d:	85 c0                	test   %eax,%eax
f0101e0f:	0f 84 6e 07 00 00    	je     f0102583 <check_page+0x7ba>
f0101e15:	39 7d d4             	cmp    %edi,-0x2c(%ebp)
f0101e18:	0f 84 7e 07 00 00    	je     f010259c <check_page+0x7d3>
f0101e1e:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
f0101e21:	0f 84 8e 07 00 00    	je     f01025b5 <check_page+0x7ec>
f0101e27:	39 c7                	cmp    %eax,%edi
f0101e29:	0f 84 86 07 00 00    	je     f01025b5 <check_page+0x7ec>
f0101e2f:	a1 6c 12 19 f0       	mov    0xf019126c,%eax
f0101e34:	89 45 c8             	mov    %eax,-0x38(%ebp)
f0101e37:	c7 05 6c 12 19 f0 00 	movl   $0x0,0xf019126c
f0101e3e:	00 00 00 
f0101e41:	83 ec 0c             	sub    $0xc,%esp
f0101e44:	6a 00                	push   $0x0
f0101e46:	e8 22 f5 ff ff       	call   f010136d <page_alloc>
f0101e4b:	83 c4 10             	add    $0x10,%esp
f0101e4e:	85 c0                	test   %eax,%eax
f0101e50:	0f 85 78 07 00 00    	jne    f01025ce <check_page+0x805>
f0101e56:	83 ec 04             	sub    $0x4,%esp
f0101e59:	8d 45 e4             	lea    -0x1c(%ebp),%eax
f0101e5c:	50                   	push   %eax
f0101e5d:	6a 00                	push   $0x0
f0101e5f:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101e65:	e8 5d fa ff ff       	call   f01018c7 <page_lookup>
f0101e6a:	83 c4 10             	add    $0x10,%esp
f0101e6d:	85 c0                	test   %eax,%eax
f0101e6f:	0f 85 72 07 00 00    	jne    f01025e7 <check_page+0x81e>
f0101e75:	6a 02                	push   $0x2
f0101e77:	6a 00                	push   $0x0
f0101e79:	57                   	push   %edi
f0101e7a:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101e80:	e8 d2 fb ff ff       	call   f0101a57 <page_insert>
f0101e85:	83 c4 10             	add    $0x10,%esp
f0101e88:	85 c0                	test   %eax,%eax
f0101e8a:	0f 89 70 07 00 00    	jns    f0102600 <check_page+0x837>
f0101e90:	83 ec 0c             	sub    $0xc,%esp
f0101e93:	ff 75 d4             	push   -0x2c(%ebp)
f0101e96:	e8 19 f5 ff ff       	call   f01013b4 <page_free>
f0101e9b:	6a 02                	push   $0x2
f0101e9d:	6a 00                	push   $0x0
f0101e9f:	57                   	push   %edi
f0101ea0:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101ea6:	e8 ac fb ff ff       	call   f0101a57 <page_insert>
f0101eab:	83 c4 20             	add    $0x20,%esp
f0101eae:	85 c0                	test   %eax,%eax
f0101eb0:	0f 85 63 07 00 00    	jne    f0102619 <check_page+0x850>
f0101eb6:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f0101ebc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f0101ebf:	e8 9d ec ff ff       	call   f0100b61 <page2pa>
f0101ec4:	89 c2                	mov    %eax,%edx
f0101ec6:	8b 06                	mov    (%esi),%eax
f0101ec8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0101ecd:	39 d0                	cmp    %edx,%eax
f0101ecf:	0f 85 5d 07 00 00    	jne    f0102632 <check_page+0x869>
f0101ed5:	ba 00 00 00 00       	mov    $0x0,%edx
f0101eda:	89 f0                	mov    %esi,%eax
f0101edc:	e8 64 ed ff ff       	call   f0100c45 <check_va2pa>
f0101ee1:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0101ee4:	89 f8                	mov    %edi,%eax
f0101ee6:	e8 76 ec ff ff       	call   f0100b61 <page2pa>
f0101eeb:	39 45 d0             	cmp    %eax,-0x30(%ebp)
f0101eee:	0f 85 57 07 00 00    	jne    f010264b <check_page+0x882>
f0101ef4:	66 83 7f 04 01       	cmpw   $0x1,0x4(%edi)
f0101ef9:	0f 85 65 07 00 00    	jne    f0102664 <check_page+0x89b>
f0101eff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f0101f02:	66 83 78 04 01       	cmpw   $0x1,0x4(%eax)
f0101f07:	0f 85 70 07 00 00    	jne    f010267d <check_page+0x8b4>
f0101f0d:	6a 02                	push   $0x2
f0101f0f:	68 00 10 00 00       	push   $0x1000
f0101f14:	53                   	push   %ebx
f0101f15:	56                   	push   %esi
f0101f16:	e8 3c fb ff ff       	call   f0101a57 <page_insert>
f0101f1b:	83 c4 10             	add    $0x10,%esp
f0101f1e:	85 c0                	test   %eax,%eax
f0101f20:	0f 85 70 07 00 00    	jne    f0102696 <check_page+0x8cd>
f0101f26:	ba 00 10 00 00       	mov    $0x1000,%edx
f0101f2b:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0101f30:	e8 10 ed ff ff       	call   f0100c45 <check_va2pa>
f0101f35:	89 c6                	mov    %eax,%esi
f0101f37:	89 d8                	mov    %ebx,%eax
f0101f39:	e8 23 ec ff ff       	call   f0100b61 <page2pa>
f0101f3e:	39 c6                	cmp    %eax,%esi
f0101f40:	0f 85 69 07 00 00    	jne    f01026af <check_page+0x8e6>
f0101f46:	66 83 7b 04 01       	cmpw   $0x1,0x4(%ebx)
f0101f4b:	0f 85 77 07 00 00    	jne    f01026c8 <check_page+0x8ff>
f0101f51:	83 ec 0c             	sub    $0xc,%esp
f0101f54:	6a 00                	push   $0x0
f0101f56:	e8 12 f4 ff ff       	call   f010136d <page_alloc>
f0101f5b:	83 c4 10             	add    $0x10,%esp
f0101f5e:	85 c0                	test   %eax,%eax
f0101f60:	0f 85 7b 07 00 00    	jne    f01026e1 <check_page+0x918>
f0101f66:	6a 02                	push   $0x2
f0101f68:	68 00 10 00 00       	push   $0x1000
f0101f6d:	53                   	push   %ebx
f0101f6e:	ff 35 5c 12 19 f0    	push   0xf019125c
f0101f74:	e8 de fa ff ff       	call   f0101a57 <page_insert>
f0101f79:	83 c4 10             	add    $0x10,%esp
f0101f7c:	85 c0                	test   %eax,%eax
f0101f7e:	0f 85 76 07 00 00    	jne    f01026fa <check_page+0x931>
f0101f84:	ba 00 10 00 00       	mov    $0x1000,%edx
f0101f89:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0101f8e:	e8 b2 ec ff ff       	call   f0100c45 <check_va2pa>
f0101f93:	89 c6                	mov    %eax,%esi
f0101f95:	89 d8                	mov    %ebx,%eax
f0101f97:	e8 c5 eb ff ff       	call   f0100b61 <page2pa>
f0101f9c:	39 c6                	cmp    %eax,%esi
f0101f9e:	0f 85 6f 07 00 00    	jne    f0102713 <check_page+0x94a>
f0101fa4:	66 83 7b 04 01       	cmpw   $0x1,0x4(%ebx)
f0101fa9:	0f 85 7d 07 00 00    	jne    f010272c <check_page+0x963>
f0101faf:	83 ec 0c             	sub    $0xc,%esp
f0101fb2:	6a 00                	push   $0x0
f0101fb4:	e8 b4 f3 ff ff       	call   f010136d <page_alloc>
f0101fb9:	83 c4 10             	add    $0x10,%esp
f0101fbc:	85 c0                	test   %eax,%eax
f0101fbe:	0f 85 81 07 00 00    	jne    f0102745 <check_page+0x97c>
f0101fc4:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f0101fca:	8b 0e                	mov    (%esi),%ecx
f0101fcc:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
f0101fd2:	ba da 03 00 00       	mov    $0x3da,%edx
f0101fd7:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0101fdc:	e8 1a ec ff ff       	call   f0100bfb <_kaddr>
f0101fe1:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0101fe4:	83 ec 04             	sub    $0x4,%esp
f0101fe7:	6a 00                	push   $0x0
f0101fe9:	68 00 10 00 00       	push   $0x1000
f0101fee:	56                   	push   %esi
f0101fef:	e8 5f f8 ff ff       	call   f0101853 <pgdir_walk>
f0101ff4:	8b 75 d0             	mov    -0x30(%ebp),%esi
f0101ff7:	83 c6 04             	add    $0x4,%esi
f0101ffa:	83 c4 10             	add    $0x10,%esp
f0101ffd:	39 c6                	cmp    %eax,%esi
f0101fff:	0f 85 59 07 00 00    	jne    f010275e <check_page+0x995>
f0102005:	6a 06                	push   $0x6
f0102007:	68 00 10 00 00       	push   $0x1000
f010200c:	53                   	push   %ebx
f010200d:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102013:	e8 3f fa ff ff       	call   f0101a57 <page_insert>
f0102018:	83 c4 10             	add    $0x10,%esp
f010201b:	85 c0                	test   %eax,%eax
f010201d:	0f 85 54 07 00 00    	jne    f0102777 <check_page+0x9ae>
f0102023:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f0102029:	ba 00 10 00 00       	mov    $0x1000,%edx
f010202e:	89 f0                	mov    %esi,%eax
f0102030:	e8 10 ec ff ff       	call   f0100c45 <check_va2pa>
f0102035:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0102038:	89 d8                	mov    %ebx,%eax
f010203a:	e8 22 eb ff ff       	call   f0100b61 <page2pa>
f010203f:	39 45 d0             	cmp    %eax,-0x30(%ebp)
f0102042:	0f 85 48 07 00 00    	jne    f0102790 <check_page+0x9c7>
f0102048:	66 83 7b 04 01       	cmpw   $0x1,0x4(%ebx)
f010204d:	0f 85 56 07 00 00    	jne    f01027a9 <check_page+0x9e0>
f0102053:	83 ec 04             	sub    $0x4,%esp
f0102056:	6a 00                	push   $0x0
f0102058:	68 00 10 00 00       	push   $0x1000
f010205d:	56                   	push   %esi
f010205e:	e8 f0 f7 ff ff       	call   f0101853 <pgdir_walk>
f0102063:	83 c4 10             	add    $0x10,%esp
f0102066:	f6 00 04             	testb  $0x4,(%eax)
f0102069:	0f 84 53 07 00 00    	je     f01027c2 <check_page+0x9f9>
f010206f:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0102074:	f6 00 04             	testb  $0x4,(%eax)
f0102077:	0f 84 5e 07 00 00    	je     f01027db <check_page+0xa12>
f010207d:	6a 02                	push   $0x2
f010207f:	68 00 10 00 00       	push   $0x1000
f0102084:	53                   	push   %ebx
f0102085:	50                   	push   %eax
f0102086:	e8 cc f9 ff ff       	call   f0101a57 <page_insert>
f010208b:	83 c4 10             	add    $0x10,%esp
f010208e:	85 c0                	test   %eax,%eax
f0102090:	0f 85 5e 07 00 00    	jne    f01027f4 <check_page+0xa2b>
f0102096:	83 ec 04             	sub    $0x4,%esp
f0102099:	6a 00                	push   $0x0
f010209b:	68 00 10 00 00       	push   $0x1000
f01020a0:	ff 35 5c 12 19 f0    	push   0xf019125c
f01020a6:	e8 a8 f7 ff ff       	call   f0101853 <pgdir_walk>
f01020ab:	83 c4 10             	add    $0x10,%esp
f01020ae:	f6 00 02             	testb  $0x2,(%eax)
f01020b1:	0f 84 56 07 00 00    	je     f010280d <check_page+0xa44>
f01020b7:	83 ec 04             	sub    $0x4,%esp
f01020ba:	6a 00                	push   $0x0
f01020bc:	68 00 10 00 00       	push   $0x1000
f01020c1:	ff 35 5c 12 19 f0    	push   0xf019125c
f01020c7:	e8 87 f7 ff ff       	call   f0101853 <pgdir_walk>
f01020cc:	83 c4 10             	add    $0x10,%esp
f01020cf:	f6 00 04             	testb  $0x4,(%eax)
f01020d2:	0f 85 4e 07 00 00    	jne    f0102826 <check_page+0xa5d>
f01020d8:	6a 02                	push   $0x2
f01020da:	68 00 00 40 00       	push   $0x400000
f01020df:	ff 75 d4             	push   -0x2c(%ebp)
f01020e2:	ff 35 5c 12 19 f0    	push   0xf019125c
f01020e8:	e8 6a f9 ff ff       	call   f0101a57 <page_insert>
f01020ed:	83 c4 10             	add    $0x10,%esp
f01020f0:	85 c0                	test   %eax,%eax
f01020f2:	0f 89 47 07 00 00    	jns    f010283f <check_page+0xa76>
f01020f8:	6a 02                	push   $0x2
f01020fa:	68 00 10 00 00       	push   $0x1000
f01020ff:	57                   	push   %edi
f0102100:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102106:	e8 4c f9 ff ff       	call   f0101a57 <page_insert>
f010210b:	83 c4 10             	add    $0x10,%esp
f010210e:	85 c0                	test   %eax,%eax
f0102110:	0f 85 42 07 00 00    	jne    f0102858 <check_page+0xa8f>
f0102116:	83 ec 04             	sub    $0x4,%esp
f0102119:	6a 00                	push   $0x0
f010211b:	68 00 10 00 00       	push   $0x1000
f0102120:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102126:	e8 28 f7 ff ff       	call   f0101853 <pgdir_walk>
f010212b:	83 c4 10             	add    $0x10,%esp
f010212e:	f6 00 04             	testb  $0x4,(%eax)
f0102131:	0f 85 3a 07 00 00    	jne    f0102871 <check_page+0xaa8>
f0102137:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f010213d:	ba 00 00 00 00       	mov    $0x0,%edx
f0102142:	89 f0                	mov    %esi,%eax
f0102144:	e8 fc ea ff ff       	call   f0100c45 <check_va2pa>
f0102149:	89 45 d0             	mov    %eax,-0x30(%ebp)
f010214c:	89 f8                	mov    %edi,%eax
f010214e:	e8 0e ea ff ff       	call   f0100b61 <page2pa>
f0102153:	89 45 cc             	mov    %eax,-0x34(%ebp)
f0102156:	39 45 d0             	cmp    %eax,-0x30(%ebp)
f0102159:	0f 85 2b 07 00 00    	jne    f010288a <check_page+0xac1>
f010215f:	ba 00 10 00 00       	mov    $0x1000,%edx
f0102164:	89 f0                	mov    %esi,%eax
f0102166:	e8 da ea ff ff       	call   f0100c45 <check_va2pa>
f010216b:	39 45 cc             	cmp    %eax,-0x34(%ebp)
f010216e:	0f 85 2f 07 00 00    	jne    f01028a3 <check_page+0xada>
f0102174:	66 83 7f 04 02       	cmpw   $0x2,0x4(%edi)
f0102179:	0f 85 3d 07 00 00    	jne    f01028bc <check_page+0xaf3>
f010217f:	66 83 7b 04 00       	cmpw   $0x0,0x4(%ebx)
f0102184:	0f 85 4b 07 00 00    	jne    f01028d5 <check_page+0xb0c>
f010218a:	83 ec 0c             	sub    $0xc,%esp
f010218d:	6a 00                	push   $0x0
f010218f:	e8 d9 f1 ff ff       	call   f010136d <page_alloc>
f0102194:	83 c4 10             	add    $0x10,%esp
f0102197:	39 c3                	cmp    %eax,%ebx
f0102199:	0f 85 4f 07 00 00    	jne    f01028ee <check_page+0xb25>
f010219f:	85 c0                	test   %eax,%eax
f01021a1:	0f 84 47 07 00 00    	je     f01028ee <check_page+0xb25>
f01021a7:	83 ec 08             	sub    $0x8,%esp
f01021aa:	6a 00                	push   $0x0
f01021ac:	ff 35 5c 12 19 f0    	push   0xf019125c
f01021b2:	e8 88 f7 ff ff       	call   f010193f <page_remove>
f01021b7:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f01021bd:	ba 00 00 00 00       	mov    $0x0,%edx
f01021c2:	89 f0                	mov    %esi,%eax
f01021c4:	e8 7c ea ff ff       	call   f0100c45 <check_va2pa>
f01021c9:	83 c4 10             	add    $0x10,%esp
f01021cc:	83 f8 ff             	cmp    $0xffffffff,%eax
f01021cf:	0f 85 32 07 00 00    	jne    f0102907 <check_page+0xb3e>
f01021d5:	ba 00 10 00 00       	mov    $0x1000,%edx
f01021da:	89 f0                	mov    %esi,%eax
f01021dc:	e8 64 ea ff ff       	call   f0100c45 <check_va2pa>
f01021e1:	89 45 d0             	mov    %eax,-0x30(%ebp)
f01021e4:	89 f8                	mov    %edi,%eax
f01021e6:	e8 76 e9 ff ff       	call   f0100b61 <page2pa>
f01021eb:	39 45 d0             	cmp    %eax,-0x30(%ebp)
f01021ee:	0f 85 2c 07 00 00    	jne    f0102920 <check_page+0xb57>
f01021f4:	66 83 7f 04 01       	cmpw   $0x1,0x4(%edi)
f01021f9:	0f 85 3a 07 00 00    	jne    f0102939 <check_page+0xb70>
f01021ff:	66 83 7b 04 00       	cmpw   $0x0,0x4(%ebx)
f0102204:	0f 85 48 07 00 00    	jne    f0102952 <check_page+0xb89>
f010220a:	6a 00                	push   $0x0
f010220c:	68 00 10 00 00       	push   $0x1000
f0102211:	57                   	push   %edi
f0102212:	56                   	push   %esi
f0102213:	e8 3f f8 ff ff       	call   f0101a57 <page_insert>
f0102218:	83 c4 10             	add    $0x10,%esp
f010221b:	85 c0                	test   %eax,%eax
f010221d:	0f 85 48 07 00 00    	jne    f010296b <check_page+0xba2>
f0102223:	66 83 7f 04 00       	cmpw   $0x0,0x4(%edi)
f0102228:	0f 84 56 07 00 00    	je     f0102984 <check_page+0xbbb>
f010222e:	83 3f 00             	cmpl   $0x0,(%edi)
f0102231:	0f 85 66 07 00 00    	jne    f010299d <check_page+0xbd4>
f0102237:	83 ec 08             	sub    $0x8,%esp
f010223a:	68 00 10 00 00       	push   $0x1000
f010223f:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102245:	e8 f5 f6 ff ff       	call   f010193f <page_remove>
f010224a:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f0102250:	ba 00 00 00 00       	mov    $0x0,%edx
f0102255:	89 f0                	mov    %esi,%eax
f0102257:	e8 e9 e9 ff ff       	call   f0100c45 <check_va2pa>
f010225c:	83 c4 10             	add    $0x10,%esp
f010225f:	83 f8 ff             	cmp    $0xffffffff,%eax
f0102262:	0f 85 4e 07 00 00    	jne    f01029b6 <check_page+0xbed>
f0102268:	ba 00 10 00 00       	mov    $0x1000,%edx
f010226d:	89 f0                	mov    %esi,%eax
f010226f:	e8 d1 e9 ff ff       	call   f0100c45 <check_va2pa>
f0102274:	83 f8 ff             	cmp    $0xffffffff,%eax
f0102277:	0f 85 52 07 00 00    	jne    f01029cf <check_page+0xc06>
f010227d:	66 83 7f 04 00       	cmpw   $0x0,0x4(%edi)
f0102282:	0f 85 60 07 00 00    	jne    f01029e8 <check_page+0xc1f>
f0102288:	66 83 7b 04 00       	cmpw   $0x0,0x4(%ebx)
f010228d:	0f 85 6e 07 00 00    	jne    f0102a01 <check_page+0xc38>
f0102293:	83 ec 0c             	sub    $0xc,%esp
f0102296:	6a 00                	push   $0x0
f0102298:	e8 d0 f0 ff ff       	call   f010136d <page_alloc>
f010229d:	83 c4 10             	add    $0x10,%esp
f01022a0:	39 c7                	cmp    %eax,%edi
f01022a2:	0f 85 72 07 00 00    	jne    f0102a1a <check_page+0xc51>
f01022a8:	85 c0                	test   %eax,%eax
f01022aa:	0f 84 6a 07 00 00    	je     f0102a1a <check_page+0xc51>
f01022b0:	83 ec 0c             	sub    $0xc,%esp
f01022b3:	6a 00                	push   $0x0
f01022b5:	e8 b3 f0 ff ff       	call   f010136d <page_alloc>
f01022ba:	83 c4 10             	add    $0x10,%esp
f01022bd:	85 c0                	test   %eax,%eax
f01022bf:	0f 85 6e 07 00 00    	jne    f0102a33 <check_page+0xc6a>
f01022c5:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f01022cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f01022ce:	e8 8e e8 ff ff       	call   f0100b61 <page2pa>
f01022d3:	89 c2                	mov    %eax,%edx
f01022d5:	8b 06                	mov    (%esi),%eax
f01022d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f01022dc:	39 d0                	cmp    %edx,%eax
f01022de:	0f 85 68 07 00 00    	jne    f0102a4c <check_page+0xc83>
f01022e4:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
f01022ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f01022ed:	66 83 78 04 01       	cmpw   $0x1,0x4(%eax)
f01022f2:	0f 85 6d 07 00 00    	jne    f0102a65 <check_page+0xc9c>
f01022f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f01022fb:	66 c7 40 04 00 00    	movw   $0x0,0x4(%eax)
f0102301:	83 ec 0c             	sub    $0xc,%esp
f0102304:	50                   	push   %eax
f0102305:	e8 aa f0 ff ff       	call   f01013b4 <page_free>
f010230a:	83 c4 0c             	add    $0xc,%esp
f010230d:	6a 01                	push   $0x1
f010230f:	68 00 10 40 00       	push   $0x401000
f0102314:	ff 35 5c 12 19 f0    	push   0xf019125c
f010231a:	e8 34 f5 ff ff       	call   f0101853 <pgdir_walk>
f010231f:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0102322:	8b 35 5c 12 19 f0    	mov    0xf019125c,%esi
f0102328:	8b 4e 04             	mov    0x4(%esi),%ecx
f010232b:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
f0102331:	ba 1e 04 00 00       	mov    $0x41e,%edx
f0102336:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f010233b:	e8 bb e8 ff ff       	call   f0100bfb <_kaddr>
f0102340:	83 c0 04             	add    $0x4,%eax
f0102343:	83 c4 10             	add    $0x10,%esp
f0102346:	39 45 d0             	cmp    %eax,-0x30(%ebp)
f0102349:	0f 85 2f 07 00 00    	jne    f0102a7e <check_page+0xcb5>
f010234f:	c7 46 04 00 00 00 00 	movl   $0x0,0x4(%esi)
f0102356:	8b 75 d4             	mov    -0x2c(%ebp),%esi
f0102359:	89 f0                	mov    %esi,%eax
f010235b:	66 c7 46 04 00 00    	movw   $0x0,0x4(%esi)
f0102361:	e8 c1 e8 ff ff       	call   f0100c27 <page2kva>
f0102366:	83 ec 04             	sub    $0x4,%esp
f0102369:	68 00 10 00 00       	push   $0x1000
f010236e:	68 ff 00 00 00       	push   $0xff
f0102373:	50                   	push   %eax
f0102374:	e8 27 34 00 00       	call   f01057a0 <memset>
f0102379:	89 34 24             	mov    %esi,(%esp)
f010237c:	e8 33 f0 ff ff       	call   f01013b4 <page_free>
f0102381:	83 c4 0c             	add    $0xc,%esp
f0102384:	6a 01                	push   $0x1
f0102386:	6a 00                	push   $0x0
f0102388:	ff 35 5c 12 19 f0    	push   0xf019125c
f010238e:	e8 c0 f4 ff ff       	call   f0101853 <pgdir_walk>
f0102393:	89 f0                	mov    %esi,%eax
f0102395:	e8 8d e8 ff ff       	call   f0100c27 <page2kva>
f010239a:	8d 88 00 10 00 00    	lea    0x1000(%eax),%ecx
f01023a0:	83 c4 10             	add    $0x10,%esp
f01023a3:	8b 10                	mov    (%eax),%edx
f01023a5:	83 c0 04             	add    $0x4,%eax
f01023a8:	f6 c2 01             	test   $0x1,%dl
f01023ab:	0f 85 e6 06 00 00    	jne    f0102a97 <check_page+0xcce>
f01023b1:	39 c8                	cmp    %ecx,%eax
f01023b3:	75 ee                	jne    f01023a3 <check_page+0x5da>
f01023b5:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f01023ba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f01023c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f01023c3:	66 c7 40 04 00 00    	movw   $0x0,0x4(%eax)
f01023c9:	8b 75 c8             	mov    -0x38(%ebp),%esi
f01023cc:	89 35 6c 12 19 f0    	mov    %esi,0xf019126c
f01023d2:	83 ec 0c             	sub    $0xc,%esp
f01023d5:	50                   	push   %eax
f01023d6:	e8 d9 ef ff ff       	call   f01013b4 <page_free>
f01023db:	89 3c 24             	mov    %edi,(%esp)
f01023de:	e8 d1 ef ff ff       	call   f01013b4 <page_free>
f01023e3:	89 1c 24             	mov    %ebx,(%esp)
f01023e6:	e8 c9 ef ff ff       	call   f01013b4 <page_free>
f01023eb:	83 c4 08             	add    $0x8,%esp
f01023ee:	68 01 10 00 00       	push   $0x1001
f01023f3:	6a 00                	push   $0x0
f01023f5:	e8 65 f9 ff ff       	call   f0101d5f <mmio_map_region>
f01023fa:	89 c3                	mov    %eax,%ebx
f01023fc:	83 c4 08             	add    $0x8,%esp
f01023ff:	68 00 10 00 00       	push   $0x1000
f0102404:	6a 00                	push   $0x0
f0102406:	e8 54 f9 ff ff       	call   f0101d5f <mmio_map_region>
f010240b:	89 c6                	mov    %eax,%esi
f010240d:	8d 83 a0 1f 00 00    	lea    0x1fa0(%ebx),%eax
f0102413:	83 c4 10             	add    $0x10,%esp
f0102416:	81 fb ff ff 7f ef    	cmp    $0xef7fffff,%ebx
f010241c:	0f 86 8e 06 00 00    	jbe    f0102ab0 <check_page+0xce7>
f0102422:	3d ff ff bf ef       	cmp    $0xefbfffff,%eax
f0102427:	0f 87 83 06 00 00    	ja     f0102ab0 <check_page+0xce7>
f010242d:	8d 96 a0 1f 00 00    	lea    0x1fa0(%esi),%edx
f0102433:	81 fa ff ff bf ef    	cmp    $0xefbfffff,%edx
f0102439:	0f 87 8a 06 00 00    	ja     f0102ac9 <check_page+0xd00>
f010243f:	81 fe ff ff 7f ef    	cmp    $0xef7fffff,%esi
f0102445:	0f 86 7e 06 00 00    	jbe    f0102ac9 <check_page+0xd00>
f010244b:	89 da                	mov    %ebx,%edx
f010244d:	09 f2                	or     %esi,%edx
f010244f:	f7 c2 ff 0f 00 00    	test   $0xfff,%edx
f0102455:	0f 85 87 06 00 00    	jne    f0102ae2 <check_page+0xd19>
f010245b:	39 c6                	cmp    %eax,%esi
f010245d:	0f 82 98 06 00 00    	jb     f0102afb <check_page+0xd32>
f0102463:	8b 3d 5c 12 19 f0    	mov    0xf019125c,%edi
f0102469:	89 da                	mov    %ebx,%edx
f010246b:	89 f8                	mov    %edi,%eax
f010246d:	e8 d3 e7 ff ff       	call   f0100c45 <check_va2pa>
f0102472:	85 c0                	test   %eax,%eax
f0102474:	0f 85 9a 06 00 00    	jne    f0102b14 <check_page+0xd4b>
f010247a:	8d 83 00 10 00 00    	lea    0x1000(%ebx),%eax
f0102480:	89 45 d4             	mov    %eax,-0x2c(%ebp)
f0102483:	89 c2                	mov    %eax,%edx
f0102485:	89 f8                	mov    %edi,%eax
f0102487:	e8 b9 e7 ff ff       	call   f0100c45 <check_va2pa>
f010248c:	3d 00 10 00 00       	cmp    $0x1000,%eax
f0102491:	0f 85 96 06 00 00    	jne    f0102b2d <check_page+0xd64>
f0102497:	89 f2                	mov    %esi,%edx
f0102499:	89 f8                	mov    %edi,%eax
f010249b:	e8 a5 e7 ff ff       	call   f0100c45 <check_va2pa>
f01024a0:	85 c0                	test   %eax,%eax
f01024a2:	0f 85 9e 06 00 00    	jne    f0102b46 <check_page+0xd7d>
f01024a8:	8d 96 00 10 00 00    	lea    0x1000(%esi),%edx
f01024ae:	89 f8                	mov    %edi,%eax
f01024b0:	e8 90 e7 ff ff       	call   f0100c45 <check_va2pa>
f01024b5:	83 f8 ff             	cmp    $0xffffffff,%eax
f01024b8:	0f 85 a1 06 00 00    	jne    f0102b5f <check_page+0xd96>
f01024be:	83 ec 04             	sub    $0x4,%esp
f01024c1:	6a 00                	push   $0x0
f01024c3:	53                   	push   %ebx
f01024c4:	57                   	push   %edi
f01024c5:	e8 89 f3 ff ff       	call   f0101853 <pgdir_walk>
f01024ca:	83 c4 10             	add    $0x10,%esp
f01024cd:	f6 00 1a             	testb  $0x1a,(%eax)
f01024d0:	0f 84 a2 06 00 00    	je     f0102b78 <check_page+0xdaf>
f01024d6:	83 ec 04             	sub    $0x4,%esp
f01024d9:	6a 00                	push   $0x0
f01024db:	53                   	push   %ebx
f01024dc:	ff 35 5c 12 19 f0    	push   0xf019125c
f01024e2:	e8 6c f3 ff ff       	call   f0101853 <pgdir_walk>
f01024e7:	83 c4 10             	add    $0x10,%esp
f01024ea:	f6 00 04             	testb  $0x4,(%eax)
f01024ed:	0f 85 9e 06 00 00    	jne    f0102b91 <check_page+0xdc8>
f01024f3:	83 ec 04             	sub    $0x4,%esp
f01024f6:	6a 00                	push   $0x0
f01024f8:	53                   	push   %ebx
f01024f9:	ff 35 5c 12 19 f0    	push   0xf019125c
f01024ff:	e8 4f f3 ff ff       	call   f0101853 <pgdir_walk>
f0102504:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f010250a:	83 c4 0c             	add    $0xc,%esp
f010250d:	6a 00                	push   $0x0
f010250f:	ff 75 d4             	push   -0x2c(%ebp)
f0102512:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102518:	e8 36 f3 ff ff       	call   f0101853 <pgdir_walk>
f010251d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f0102523:	83 c4 0c             	add    $0xc,%esp
f0102526:	6a 00                	push   $0x0
f0102528:	56                   	push   %esi
f0102529:	ff 35 5c 12 19 f0    	push   0xf019125c
f010252f:	e8 1f f3 ff ff       	call   f0101853 <pgdir_walk>
f0102534:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f010253a:	c7 04 24 56 77 10 f0 	movl   $0xf0107756,(%esp)
f0102541:	e8 8b 12 00 00       	call   f01037d1 <cprintf>
f0102546:	83 c4 10             	add    $0x10,%esp
f0102549:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010254c:	5b                   	pop    %ebx
f010254d:	5e                   	pop    %esi
f010254e:	5f                   	pop    %edi
f010254f:	5d                   	pop    %ebp
f0102550:	c3                   	ret
f0102551:	68 d2 75 10 f0       	push   $0xf01075d2
f0102556:	68 b0 74 10 f0       	push   $0xf01074b0
f010255b:	68 aa 03 00 00       	push   $0x3aa
f0102560:	68 a4 74 10 f0       	push   $0xf01074a4
f0102565:	e8 00 db ff ff       	call   f010006a <_panic>
f010256a:	68 e8 75 10 f0       	push   $0xf01075e8
f010256f:	68 b0 74 10 f0       	push   $0xf01074b0
f0102574:	68 ab 03 00 00       	push   $0x3ab
f0102579:	68 a4 74 10 f0       	push   $0xf01074a4
f010257e:	e8 e7 da ff ff       	call   f010006a <_panic>
f0102583:	68 fe 75 10 f0       	push   $0xf01075fe
f0102588:	68 b0 74 10 f0       	push   $0xf01074b0
f010258d:	68 ac 03 00 00       	push   $0x3ac
f0102592:	68 a4 74 10 f0       	push   $0xf01074a4
f0102597:	e8 ce da ff ff       	call   f010006a <_panic>
f010259c:	68 14 76 10 f0       	push   $0xf0107614
f01025a1:	68 b0 74 10 f0       	push   $0xf01074b0
f01025a6:	68 af 03 00 00       	push   $0x3af
f01025ab:	68 a4 74 10 f0       	push   $0xf01074a4
f01025b0:	e8 b5 da ff ff       	call   f010006a <_panic>
f01025b5:	68 4c 69 10 f0       	push   $0xf010694c
f01025ba:	68 b0 74 10 f0       	push   $0xf01074b0
f01025bf:	68 b0 03 00 00       	push   $0x3b0
f01025c4:	68 a4 74 10 f0       	push   $0xf01074a4
f01025c9:	e8 9c da ff ff       	call   f010006a <_panic>
f01025ce:	68 26 76 10 f0       	push   $0xf0107626
f01025d3:	68 b0 74 10 f0       	push   $0xf01074b0
f01025d8:	68 b7 03 00 00       	push   $0x3b7
f01025dd:	68 a4 74 10 f0       	push   $0xf01074a4
f01025e2:	e8 83 da ff ff       	call   f010006a <_panic>
f01025e7:	68 d8 6a 10 f0       	push   $0xf0106ad8
f01025ec:	68 b0 74 10 f0       	push   $0xf01074b0
f01025f1:	68 ba 03 00 00       	push   $0x3ba
f01025f6:	68 a4 74 10 f0       	push   $0xf01074a4
f01025fb:	e8 6a da ff ff       	call   f010006a <_panic>
f0102600:	68 10 6b 10 f0       	push   $0xf0106b10
f0102605:	68 b0 74 10 f0       	push   $0xf01074b0
f010260a:	68 bd 03 00 00       	push   $0x3bd
f010260f:	68 a4 74 10 f0       	push   $0xf01074a4
f0102614:	e8 51 da ff ff       	call   f010006a <_panic>
f0102619:	68 40 6b 10 f0       	push   $0xf0106b40
f010261e:	68 b0 74 10 f0       	push   $0xf01074b0
f0102623:	68 c1 03 00 00       	push   $0x3c1
f0102628:	68 a4 74 10 f0       	push   $0xf01074a4
f010262d:	e8 38 da ff ff       	call   f010006a <_panic>
f0102632:	68 60 6a 10 f0       	push   $0xf0106a60
f0102637:	68 b0 74 10 f0       	push   $0xf01074b0
f010263c:	68 c2 03 00 00       	push   $0x3c2
f0102641:	68 a4 74 10 f0       	push   $0xf01074a4
f0102646:	e8 1f da ff ff       	call   f010006a <_panic>
f010264b:	68 70 6b 10 f0       	push   $0xf0106b70
f0102650:	68 b0 74 10 f0       	push   $0xf01074b0
f0102655:	68 c3 03 00 00       	push   $0x3c3
f010265a:	68 a4 74 10 f0       	push   $0xf01074a4
f010265f:	e8 06 da ff ff       	call   f010006a <_panic>
f0102664:	68 78 76 10 f0       	push   $0xf0107678
f0102669:	68 b0 74 10 f0       	push   $0xf01074b0
f010266e:	68 c4 03 00 00       	push   $0x3c4
f0102673:	68 a4 74 10 f0       	push   $0xf01074a4
f0102678:	e8 ed d9 ff ff       	call   f010006a <_panic>
f010267d:	68 bc 76 10 f0       	push   $0xf01076bc
f0102682:	68 b0 74 10 f0       	push   $0xf01074b0
f0102687:	68 c5 03 00 00       	push   $0x3c5
f010268c:	68 a4 74 10 f0       	push   $0xf01074a4
f0102691:	e8 d4 d9 ff ff       	call   f010006a <_panic>
f0102696:	68 a0 6b 10 f0       	push   $0xf0106ba0
f010269b:	68 b0 74 10 f0       	push   $0xf01074b0
f01026a0:	68 c9 03 00 00       	push   $0x3c9
f01026a5:	68 a4 74 10 f0       	push   $0xf01074a4
f01026aa:	e8 bb d9 ff ff       	call   f010006a <_panic>
f01026af:	68 dc 6b 10 f0       	push   $0xf0106bdc
f01026b4:	68 b0 74 10 f0       	push   $0xf01074b0
f01026b9:	68 ca 03 00 00       	push   $0x3ca
f01026be:	68 a4 74 10 f0       	push   $0xf01074a4
f01026c3:	e8 a2 d9 ff ff       	call   f010006a <_panic>
f01026c8:	68 89 76 10 f0       	push   $0xf0107689
f01026cd:	68 b0 74 10 f0       	push   $0xf01074b0
f01026d2:	68 cb 03 00 00       	push   $0x3cb
f01026d7:	68 a4 74 10 f0       	push   $0xf01074a4
f01026dc:	e8 89 d9 ff ff       	call   f010006a <_panic>
f01026e1:	68 26 76 10 f0       	push   $0xf0107626
f01026e6:	68 b0 74 10 f0       	push   $0xf01074b0
f01026eb:	68 ce 03 00 00       	push   $0x3ce
f01026f0:	68 a4 74 10 f0       	push   $0xf01074a4
f01026f5:	e8 70 d9 ff ff       	call   f010006a <_panic>
f01026fa:	68 a0 6b 10 f0       	push   $0xf0106ba0
f01026ff:	68 b0 74 10 f0       	push   $0xf01074b0
f0102704:	68 d1 03 00 00       	push   $0x3d1
f0102709:	68 a4 74 10 f0       	push   $0xf01074a4
f010270e:	e8 57 d9 ff ff       	call   f010006a <_panic>
f0102713:	68 dc 6b 10 f0       	push   $0xf0106bdc
f0102718:	68 b0 74 10 f0       	push   $0xf01074b0
f010271d:	68 d2 03 00 00       	push   $0x3d2
f0102722:	68 a4 74 10 f0       	push   $0xf01074a4
f0102727:	e8 3e d9 ff ff       	call   f010006a <_panic>
f010272c:	68 89 76 10 f0       	push   $0xf0107689
f0102731:	68 b0 74 10 f0       	push   $0xf01074b0
f0102736:	68 d3 03 00 00       	push   $0x3d3
f010273b:	68 a4 74 10 f0       	push   $0xf01074a4
f0102740:	e8 25 d9 ff ff       	call   f010006a <_panic>
f0102745:	68 26 76 10 f0       	push   $0xf0107626
f010274a:	68 b0 74 10 f0       	push   $0xf01074b0
f010274f:	68 d7 03 00 00       	push   $0x3d7
f0102754:	68 a4 74 10 f0       	push   $0xf01074a4
f0102759:	e8 0c d9 ff ff       	call   f010006a <_panic>
f010275e:	68 0c 6c 10 f0       	push   $0xf0106c0c
f0102763:	68 b0 74 10 f0       	push   $0xf01074b0
f0102768:	68 db 03 00 00       	push   $0x3db
f010276d:	68 a4 74 10 f0       	push   $0xf01074a4
f0102772:	e8 f3 d8 ff ff       	call   f010006a <_panic>
f0102777:	68 50 6c 10 f0       	push   $0xf0106c50
f010277c:	68 b0 74 10 f0       	push   $0xf01074b0
f0102781:	68 de 03 00 00       	push   $0x3de
f0102786:	68 a4 74 10 f0       	push   $0xf01074a4
f010278b:	e8 da d8 ff ff       	call   f010006a <_panic>
f0102790:	68 dc 6b 10 f0       	push   $0xf0106bdc
f0102795:	68 b0 74 10 f0       	push   $0xf01074b0
f010279a:	68 df 03 00 00       	push   $0x3df
f010279f:	68 a4 74 10 f0       	push   $0xf01074a4
f01027a4:	e8 c1 d8 ff ff       	call   f010006a <_panic>
f01027a9:	68 89 76 10 f0       	push   $0xf0107689
f01027ae:	68 b0 74 10 f0       	push   $0xf01074b0
f01027b3:	68 e0 03 00 00       	push   $0x3e0
f01027b8:	68 a4 74 10 f0       	push   $0xf01074a4
f01027bd:	e8 a8 d8 ff ff       	call   f010006a <_panic>
f01027c2:	68 94 6c 10 f0       	push   $0xf0106c94
f01027c7:	68 b0 74 10 f0       	push   $0xf01074b0
f01027cc:	68 e1 03 00 00       	push   $0x3e1
f01027d1:	68 a4 74 10 f0       	push   $0xf01074a4
f01027d6:	e8 8f d8 ff ff       	call   f010006a <_panic>
f01027db:	68 cd 76 10 f0       	push   $0xf01076cd
f01027e0:	68 b0 74 10 f0       	push   $0xf01074b0
f01027e5:	68 e2 03 00 00       	push   $0x3e2
f01027ea:	68 a4 74 10 f0       	push   $0xf01074a4
f01027ef:	e8 76 d8 ff ff       	call   f010006a <_panic>
f01027f4:	68 a0 6b 10 f0       	push   $0xf0106ba0
f01027f9:	68 b0 74 10 f0       	push   $0xf01074b0
f01027fe:	68 e5 03 00 00       	push   $0x3e5
f0102803:	68 a4 74 10 f0       	push   $0xf01074a4
f0102808:	e8 5d d8 ff ff       	call   f010006a <_panic>
f010280d:	68 c8 6c 10 f0       	push   $0xf0106cc8
f0102812:	68 b0 74 10 f0       	push   $0xf01074b0
f0102817:	68 e6 03 00 00       	push   $0x3e6
f010281c:	68 a4 74 10 f0       	push   $0xf01074a4
f0102821:	e8 44 d8 ff ff       	call   f010006a <_panic>
f0102826:	68 fc 6c 10 f0       	push   $0xf0106cfc
f010282b:	68 b0 74 10 f0       	push   $0xf01074b0
f0102830:	68 e7 03 00 00       	push   $0x3e7
f0102835:	68 a4 74 10 f0       	push   $0xf01074a4
f010283a:	e8 2b d8 ff ff       	call   f010006a <_panic>
f010283f:	68 34 6d 10 f0       	push   $0xf0106d34
f0102844:	68 b0 74 10 f0       	push   $0xf01074b0
f0102849:	68 eb 03 00 00       	push   $0x3eb
f010284e:	68 a4 74 10 f0       	push   $0xf01074a4
f0102853:	e8 12 d8 ff ff       	call   f010006a <_panic>
f0102858:	68 70 6d 10 f0       	push   $0xf0106d70
f010285d:	68 b0 74 10 f0       	push   $0xf01074b0
f0102862:	68 ee 03 00 00       	push   $0x3ee
f0102867:	68 a4 74 10 f0       	push   $0xf01074a4
f010286c:	e8 f9 d7 ff ff       	call   f010006a <_panic>
f0102871:	68 fc 6c 10 f0       	push   $0xf0106cfc
f0102876:	68 b0 74 10 f0       	push   $0xf01074b0
f010287b:	68 ef 03 00 00       	push   $0x3ef
f0102880:	68 a4 74 10 f0       	push   $0xf01074a4
f0102885:	e8 e0 d7 ff ff       	call   f010006a <_panic>
f010288a:	68 ac 6d 10 f0       	push   $0xf0106dac
f010288f:	68 b0 74 10 f0       	push   $0xf01074b0
f0102894:	68 f2 03 00 00       	push   $0x3f2
f0102899:	68 a4 74 10 f0       	push   $0xf01074a4
f010289e:	e8 c7 d7 ff ff       	call   f010006a <_panic>
f01028a3:	68 d8 6d 10 f0       	push   $0xf0106dd8
f01028a8:	68 b0 74 10 f0       	push   $0xf01074b0
f01028ad:	68 f3 03 00 00       	push   $0x3f3
f01028b2:	68 a4 74 10 f0       	push   $0xf01074a4
f01028b7:	e8 ae d7 ff ff       	call   f010006a <_panic>
f01028bc:	68 e3 76 10 f0       	push   $0xf01076e3
f01028c1:	68 b0 74 10 f0       	push   $0xf01074b0
f01028c6:	68 f5 03 00 00       	push   $0x3f5
f01028cb:	68 a4 74 10 f0       	push   $0xf01074a4
f01028d0:	e8 95 d7 ff ff       	call   f010006a <_panic>
f01028d5:	68 ab 76 10 f0       	push   $0xf01076ab
f01028da:	68 b0 74 10 f0       	push   $0xf01074b0
f01028df:	68 f6 03 00 00       	push   $0x3f6
f01028e4:	68 a4 74 10 f0       	push   $0xf01074a4
f01028e9:	e8 7c d7 ff ff       	call   f010006a <_panic>
f01028ee:	68 08 6e 10 f0       	push   $0xf0106e08
f01028f3:	68 b0 74 10 f0       	push   $0xf01074b0
f01028f8:	68 f9 03 00 00       	push   $0x3f9
f01028fd:	68 a4 74 10 f0       	push   $0xf01074a4
f0102902:	e8 63 d7 ff ff       	call   f010006a <_panic>
f0102907:	68 2c 6e 10 f0       	push   $0xf0106e2c
f010290c:	68 b0 74 10 f0       	push   $0xf01074b0
f0102911:	68 fd 03 00 00       	push   $0x3fd
f0102916:	68 a4 74 10 f0       	push   $0xf01074a4
f010291b:	e8 4a d7 ff ff       	call   f010006a <_panic>
f0102920:	68 d8 6d 10 f0       	push   $0xf0106dd8
f0102925:	68 b0 74 10 f0       	push   $0xf01074b0
f010292a:	68 fe 03 00 00       	push   $0x3fe
f010292f:	68 a4 74 10 f0       	push   $0xf01074a4
f0102934:	e8 31 d7 ff ff       	call   f010006a <_panic>
f0102939:	68 78 76 10 f0       	push   $0xf0107678
f010293e:	68 b0 74 10 f0       	push   $0xf01074b0
f0102943:	68 ff 03 00 00       	push   $0x3ff
f0102948:	68 a4 74 10 f0       	push   $0xf01074a4
f010294d:	e8 18 d7 ff ff       	call   f010006a <_panic>
f0102952:	68 ab 76 10 f0       	push   $0xf01076ab
f0102957:	68 b0 74 10 f0       	push   $0xf01074b0
f010295c:	68 00 04 00 00       	push   $0x400
f0102961:	68 a4 74 10 f0       	push   $0xf01074a4
f0102966:	e8 ff d6 ff ff       	call   f010006a <_panic>
f010296b:	68 50 6e 10 f0       	push   $0xf0106e50
f0102970:	68 b0 74 10 f0       	push   $0xf01074b0
f0102975:	68 03 04 00 00       	push   $0x403
f010297a:	68 a4 74 10 f0       	push   $0xf01074a4
f010297f:	e8 e6 d6 ff ff       	call   f010006a <_panic>
f0102984:	68 f4 76 10 f0       	push   $0xf01076f4
f0102989:	68 b0 74 10 f0       	push   $0xf01074b0
f010298e:	68 04 04 00 00       	push   $0x404
f0102993:	68 a4 74 10 f0       	push   $0xf01074a4
f0102998:	e8 cd d6 ff ff       	call   f010006a <_panic>
f010299d:	68 00 77 10 f0       	push   $0xf0107700
f01029a2:	68 b0 74 10 f0       	push   $0xf01074b0
f01029a7:	68 05 04 00 00       	push   $0x405
f01029ac:	68 a4 74 10 f0       	push   $0xf01074a4
f01029b1:	e8 b4 d6 ff ff       	call   f010006a <_panic>
f01029b6:	68 2c 6e 10 f0       	push   $0xf0106e2c
f01029bb:	68 b0 74 10 f0       	push   $0xf01074b0
f01029c0:	68 09 04 00 00       	push   $0x409
f01029c5:	68 a4 74 10 f0       	push   $0xf01074a4
f01029ca:	e8 9b d6 ff ff       	call   f010006a <_panic>
f01029cf:	68 88 6e 10 f0       	push   $0xf0106e88
f01029d4:	68 b0 74 10 f0       	push   $0xf01074b0
f01029d9:	68 0a 04 00 00       	push   $0x40a
f01029de:	68 a4 74 10 f0       	push   $0xf01074a4
f01029e3:	e8 82 d6 ff ff       	call   f010006a <_panic>
f01029e8:	68 9a 76 10 f0       	push   $0xf010769a
f01029ed:	68 b0 74 10 f0       	push   $0xf01074b0
f01029f2:	68 0b 04 00 00       	push   $0x40b
f01029f7:	68 a4 74 10 f0       	push   $0xf01074a4
f01029fc:	e8 69 d6 ff ff       	call   f010006a <_panic>
f0102a01:	68 ab 76 10 f0       	push   $0xf01076ab
f0102a06:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a0b:	68 0c 04 00 00       	push   $0x40c
f0102a10:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a15:	e8 50 d6 ff ff       	call   f010006a <_panic>
f0102a1a:	68 b0 6e 10 f0       	push   $0xf0106eb0
f0102a1f:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a24:	68 0f 04 00 00       	push   $0x40f
f0102a29:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a2e:	e8 37 d6 ff ff       	call   f010006a <_panic>
f0102a33:	68 26 76 10 f0       	push   $0xf0107626
f0102a38:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a3d:	68 12 04 00 00       	push   $0x412
f0102a42:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a47:	e8 1e d6 ff ff       	call   f010006a <_panic>
f0102a4c:	68 60 6a 10 f0       	push   $0xf0106a60
f0102a51:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a56:	68 15 04 00 00       	push   $0x415
f0102a5b:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a60:	e8 05 d6 ff ff       	call   f010006a <_panic>
f0102a65:	68 bc 76 10 f0       	push   $0xf01076bc
f0102a6a:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a6f:	68 17 04 00 00       	push   $0x417
f0102a74:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a79:	e8 ec d5 ff ff       	call   f010006a <_panic>
f0102a7e:	68 15 77 10 f0       	push   $0xf0107715
f0102a83:	68 b0 74 10 f0       	push   $0xf01074b0
f0102a88:	68 1f 04 00 00       	push   $0x41f
f0102a8d:	68 a4 74 10 f0       	push   $0xf01074a4
f0102a92:	e8 d3 d5 ff ff       	call   f010006a <_panic>
f0102a97:	68 2d 77 10 f0       	push   $0xf010772d
f0102a9c:	68 b0 74 10 f0       	push   $0xf01074b0
f0102aa1:	68 29 04 00 00       	push   $0x429
f0102aa6:	68 a4 74 10 f0       	push   $0xf01074a4
f0102aab:	e8 ba d5 ff ff       	call   f010006a <_panic>
f0102ab0:	68 d4 6e 10 f0       	push   $0xf0106ed4
f0102ab5:	68 b0 74 10 f0       	push   $0xf01074b0
f0102aba:	68 39 04 00 00       	push   $0x439
f0102abf:	68 a4 74 10 f0       	push   $0xf01074a4
f0102ac4:	e8 a1 d5 ff ff       	call   f010006a <_panic>
f0102ac9:	68 fc 6e 10 f0       	push   $0xf0106efc
f0102ace:	68 b0 74 10 f0       	push   $0xf01074b0
f0102ad3:	68 3a 04 00 00       	push   $0x43a
f0102ad8:	68 a4 74 10 f0       	push   $0xf01074a4
f0102add:	e8 88 d5 ff ff       	call   f010006a <_panic>
f0102ae2:	68 24 6f 10 f0       	push   $0xf0106f24
f0102ae7:	68 b0 74 10 f0       	push   $0xf01074b0
f0102aec:	68 3c 04 00 00       	push   $0x43c
f0102af1:	68 a4 74 10 f0       	push   $0xf01074a4
f0102af6:	e8 6f d5 ff ff       	call   f010006a <_panic>
f0102afb:	68 44 77 10 f0       	push   $0xf0107744
f0102b00:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b05:	68 3e 04 00 00       	push   $0x43e
f0102b0a:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b0f:	e8 56 d5 ff ff       	call   f010006a <_panic>
f0102b14:	68 4c 6f 10 f0       	push   $0xf0106f4c
f0102b19:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b1e:	68 40 04 00 00       	push   $0x440
f0102b23:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b28:	e8 3d d5 ff ff       	call   f010006a <_panic>
f0102b2d:	68 70 6f 10 f0       	push   $0xf0106f70
f0102b32:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b37:	68 41 04 00 00       	push   $0x441
f0102b3c:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b41:	e8 24 d5 ff ff       	call   f010006a <_panic>
f0102b46:	68 a0 6f 10 f0       	push   $0xf0106fa0
f0102b4b:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b50:	68 42 04 00 00       	push   $0x442
f0102b55:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b5a:	e8 0b d5 ff ff       	call   f010006a <_panic>
f0102b5f:	68 c4 6f 10 f0       	push   $0xf0106fc4
f0102b64:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b69:	68 43 04 00 00       	push   $0x443
f0102b6e:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b73:	e8 f2 d4 ff ff       	call   f010006a <_panic>
f0102b78:	68 f0 6f 10 f0       	push   $0xf0106ff0
f0102b7d:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b82:	68 45 04 00 00       	push   $0x445
f0102b87:	68 a4 74 10 f0       	push   $0xf01074a4
f0102b8c:	e8 d9 d4 ff ff       	call   f010006a <_panic>
f0102b91:	68 38 70 10 f0       	push   $0xf0107038
f0102b96:	68 b0 74 10 f0       	push   $0xf01074b0
f0102b9b:	68 47 04 00 00       	push   $0x447
f0102ba0:	68 a4 74 10 f0       	push   $0xf01074a4
f0102ba5:	e8 c0 d4 ff ff       	call   f010006a <_panic>

f0102baa <mem_init>:
f0102baa:	55                   	push   %ebp
f0102bab:	89 e5                	mov    %esp,%ebp
f0102bad:	53                   	push   %ebx
f0102bae:	83 ec 04             	sub    $0x4,%esp
f0102bb1:	e8 e1 df ff ff       	call   f0100b97 <i386_detect_memory>
f0102bb6:	b8 00 10 00 00       	mov    $0x1000,%eax
f0102bbb:	e8 0f e1 ff ff       	call   f0100ccf <boot_alloc>
f0102bc0:	a3 5c 12 19 f0       	mov    %eax,0xf019125c
f0102bc5:	83 ec 04             	sub    $0x4,%esp
f0102bc8:	68 00 10 00 00       	push   $0x1000
f0102bcd:	6a 00                	push   $0x0
f0102bcf:	50                   	push   %eax
f0102bd0:	e8 cb 2b 00 00       	call   f01057a0 <memset>
f0102bd5:	8b 1d 5c 12 19 f0    	mov    0xf019125c,%ebx
f0102bdb:	89 d9                	mov    %ebx,%ecx
f0102bdd:	ba 95 00 00 00       	mov    $0x95,%edx
f0102be2:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0102be7:	e8 c1 e0 ff ff       	call   f0100cad <_paddr>
f0102bec:	83 c8 05             	or     $0x5,%eax
f0102bef:	89 83 f4 0e 00 00    	mov    %eax,0xef4(%ebx)
f0102bf5:	a1 60 12 19 f0       	mov    0xf0191260,%eax
f0102bfa:	8d 1c c5 00 00 00 00 	lea    0x0(,%eax,8),%ebx
f0102c01:	89 d8                	mov    %ebx,%eax
f0102c03:	e8 c7 e0 ff ff       	call   f0100ccf <boot_alloc>
f0102c08:	a3 58 12 19 f0       	mov    %eax,0xf0191258
f0102c0d:	83 c4 0c             	add    $0xc,%esp
f0102c10:	53                   	push   %ebx
f0102c11:	6a 00                	push   $0x0
f0102c13:	50                   	push   %eax
f0102c14:	e8 87 2b 00 00       	call   f01057a0 <memset>
f0102c19:	b8 00 00 02 00       	mov    $0x20000,%eax
f0102c1e:	e8 ac e0 ff ff       	call   f0100ccf <boot_alloc>
f0102c23:	a3 70 12 19 f0       	mov    %eax,0xf0191270
f0102c28:	83 c4 0c             	add    $0xc,%esp
f0102c2b:	68 00 00 02 00       	push   $0x20000
f0102c30:	6a 00                	push   $0x0
f0102c32:	50                   	push   %eax
f0102c33:	e8 68 2b 00 00       	call   f01057a0 <memset>
f0102c38:	e8 a2 e6 ff ff       	call   f01012df <page_init>
f0102c3d:	b8 01 00 00 00       	mov    $0x1,%eax
f0102c42:	e8 bd e3 ff ff       	call   f0101004 <check_page_free_list>
f0102c47:	e8 ba e7 ff ff       	call   f0101406 <check_page_alloc>
f0102c4c:	e8 78 f1 ff ff       	call   f0101dc9 <check_page>
f0102c51:	8b 0d 58 12 19 f0    	mov    0xf0191258,%ecx
f0102c57:	ba bf 00 00 00       	mov    $0xbf,%edx
f0102c5c:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0102c61:	e8 47 e0 ff ff       	call   f0100cad <_paddr>
f0102c66:	8d 8b ff 0f 00 00    	lea    0xfff(%ebx),%ecx
f0102c6c:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
f0102c72:	83 c4 08             	add    $0x8,%esp
f0102c75:	6a 05                	push   $0x5
f0102c77:	50                   	push   %eax
f0102c78:	ba 00 00 00 ef       	mov    $0xef000000,%edx
f0102c7d:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0102c82:	e8 16 ed ff ff       	call   f010199d <boot_map_region>
f0102c87:	8b 0d 70 12 19 f0    	mov    0xf0191270,%ecx
f0102c8d:	ba cb 00 00 00       	mov    $0xcb,%edx
f0102c92:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0102c97:	e8 11 e0 ff ff       	call   f0100cad <_paddr>
f0102c9c:	83 c4 08             	add    $0x8,%esp
f0102c9f:	6a 05                	push   $0x5
f0102ca1:	50                   	push   %eax
f0102ca2:	b9 00 00 02 00       	mov    $0x20000,%ecx
f0102ca7:	ba 00 00 c0 ee       	mov    $0xeec00000,%edx
f0102cac:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0102cb1:	e8 e7 ec ff ff       	call   f010199d <boot_map_region>
f0102cb6:	83 c4 08             	add    $0x8,%esp
f0102cb9:	6a 03                	push   $0x3
f0102cbb:	6a 00                	push   $0x0
f0102cbd:	b9 00 00 00 10       	mov    $0x10000000,%ecx
f0102cc2:	ba 00 00 00 f0       	mov    $0xf0000000,%edx
f0102cc7:	a1 5c 12 19 f0       	mov    0xf019125c,%eax
f0102ccc:	e8 cc ec ff ff       	call   f010199d <boot_map_region>
f0102cd1:	e8 26 ed ff ff       	call   f01019fc <mem_init_mp>
f0102cd6:	e8 76 e0 ff ff       	call   f0100d51 <check_kern_pgdir>
f0102cdb:	8b 0d 5c 12 19 f0    	mov    0xf019125c,%ecx
f0102ce1:	ba e8 00 00 00       	mov    $0xe8,%edx
f0102ce6:	b8 a4 74 10 f0       	mov    $0xf01074a4,%eax
f0102ceb:	e8 bd df ff ff       	call   f0100cad <_paddr>
f0102cf0:	e8 68 de ff ff       	call   f0100b5d <lcr3>
f0102cf5:	b8 00 00 00 00       	mov    $0x0,%eax
f0102cfa:	e8 05 e3 ff ff       	call   f0101004 <check_page_free_list>
f0102cff:	e8 55 de ff ff       	call   f0100b59 <rcr0>
f0102d04:	83 e0 f3             	and    $0xfffffff3,%eax
f0102d07:	0d 23 00 05 80       	or     $0x80050023,%eax
f0102d0c:	e8 44 de ff ff       	call   f0100b55 <lcr0>
f0102d11:	e8 9b ed ff ff       	call   f0101ab1 <check_page_installed_pgdir>
f0102d16:	83 c4 10             	add    $0x10,%esp
f0102d19:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0102d1c:	c9                   	leave
f0102d1d:	c3                   	ret

f0102d1e <user_mem_check>:
f0102d1e:	55                   	push   %ebp
f0102d1f:	89 e5                	mov    %esp,%ebp
f0102d21:	57                   	push   %edi
f0102d22:	56                   	push   %esi
f0102d23:	53                   	push   %ebx
f0102d24:	83 ec 0c             	sub    $0xc,%esp
f0102d27:	8b 45 10             	mov    0x10(%ebp),%eax
f0102d2a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f0102d2d:	8d bc 01 ff 0f 00 00 	lea    0xfff(%ecx,%eax,1),%edi
f0102d34:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
f0102d3a:	81 ff 00 00 c0 ee    	cmp    $0xeec00000,%edi
f0102d40:	77 3b                	ja     f0102d7d <user_mem_check+0x5f>
f0102d42:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0102d45:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
f0102d4b:	8b 75 14             	mov    0x14(%ebp),%esi
f0102d4e:	83 ce 01             	or     $0x1,%esi
f0102d51:	39 fb                	cmp    %edi,%ebx
f0102d53:	73 50                	jae    f0102da5 <user_mem_check+0x87>
f0102d55:	83 ec 04             	sub    $0x4,%esp
f0102d58:	6a 00                	push   $0x0
f0102d5a:	53                   	push   %ebx
f0102d5b:	8b 45 08             	mov    0x8(%ebp),%eax
f0102d5e:	ff 70 60             	push   0x60(%eax)
f0102d61:	e8 ed ea ff ff       	call   f0101853 <pgdir_walk>
f0102d66:	83 c4 10             	add    $0x10,%esp
f0102d69:	85 c0                	test   %eax,%eax
f0102d6b:	74 1d                	je     f0102d8a <user_mem_check+0x6c>
f0102d6d:	89 f2                	mov    %esi,%edx
f0102d6f:	23 10                	and    (%eax),%edx
f0102d71:	39 d6                	cmp    %edx,%esi
f0102d73:	75 15                	jne    f0102d8a <user_mem_check+0x6c>
f0102d75:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0102d7b:	eb d4                	jmp    f0102d51 <user_mem_check+0x33>
f0102d7d:	89 0d 68 12 19 f0    	mov    %ecx,0xf0191268
f0102d83:	b8 fa ff ff ff       	mov    $0xfffffffa,%eax
f0102d88:	eb 13                	jmp    f0102d9d <user_mem_check+0x7f>
f0102d8a:	39 5d 0c             	cmp    %ebx,0xc(%ebp)
f0102d8d:	89 d8                	mov    %ebx,%eax
f0102d8f:	0f 43 45 0c          	cmovae 0xc(%ebp),%eax
f0102d93:	a3 68 12 19 f0       	mov    %eax,0xf0191268
f0102d98:	b8 fa ff ff ff       	mov    $0xfffffffa,%eax
f0102d9d:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0102da0:	5b                   	pop    %ebx
f0102da1:	5e                   	pop    %esi
f0102da2:	5f                   	pop    %edi
f0102da3:	5d                   	pop    %ebp
f0102da4:	c3                   	ret
f0102da5:	b8 00 00 00 00       	mov    $0x0,%eax
f0102daa:	eb f1                	jmp    f0102d9d <user_mem_check+0x7f>

f0102dac <user_mem_assert>:
f0102dac:	55                   	push   %ebp
f0102dad:	89 e5                	mov    %esp,%ebp
f0102daf:	53                   	push   %ebx
f0102db0:	83 ec 04             	sub    $0x4,%esp
f0102db3:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0102db6:	8b 45 14             	mov    0x14(%ebp),%eax
f0102db9:	83 c8 04             	or     $0x4,%eax
f0102dbc:	50                   	push   %eax
f0102dbd:	ff 75 10             	push   0x10(%ebp)
f0102dc0:	ff 75 0c             	push   0xc(%ebp)
f0102dc3:	53                   	push   %ebx
f0102dc4:	e8 55 ff ff ff       	call   f0102d1e <user_mem_check>
f0102dc9:	83 c4 10             	add    $0x10,%esp
f0102dcc:	85 c0                	test   %eax,%eax
f0102dce:	78 05                	js     f0102dd5 <user_mem_assert+0x29>
f0102dd0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0102dd3:	c9                   	leave
f0102dd4:	c3                   	ret
f0102dd5:	83 ec 04             	sub    $0x4,%esp
f0102dd8:	ff 35 68 12 19 f0    	push   0xf0191268
f0102dde:	ff 73 48             	push   0x48(%ebx)
f0102de1:	68 6c 70 10 f0       	push   $0xf010706c
f0102de6:	e8 e6 09 00 00       	call   f01037d1 <cprintf>
f0102deb:	89 1c 24             	mov    %ebx,(%esp)
f0102dee:	e8 80 06 00 00       	call   f0103473 <env_destroy>
f0102df3:	83 c4 10             	add    $0x10,%esp
f0102df6:	eb d8                	jmp    f0102dd0 <user_mem_assert+0x24>

f0102df8 <lgdt>:
f0102df8:	0f 01 10             	lgdtl  (%eax)
f0102dfb:	c3                   	ret

f0102dfc <lldt>:
f0102dfc:	0f 00 d0             	lldt   %eax
f0102dff:	c3                   	ret

f0102e00 <lcr3>:
f0102e00:	0f 22 d8             	mov    %eax,%cr3
f0102e03:	c3                   	ret

f0102e04 <page2pa>:
f0102e04:	2b 05 58 12 19 f0    	sub    0xf0191258,%eax
f0102e0a:	c1 f8 03             	sar    $0x3,%eax
f0102e0d:	c1 e0 0c             	shl    $0xc,%eax
f0102e10:	c3                   	ret

f0102e11 <_kaddr>:
f0102e11:	55                   	push   %ebp
f0102e12:	89 e5                	mov    %esp,%ebp
f0102e14:	53                   	push   %ebx
f0102e15:	83 ec 04             	sub    $0x4,%esp
f0102e18:	89 cb                	mov    %ecx,%ebx
f0102e1a:	c1 eb 0c             	shr    $0xc,%ebx
f0102e1d:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f0102e23:	73 0b                	jae    f0102e30 <_kaddr+0x1f>
f0102e25:	8d 81 00 00 00 f0    	lea    -0x10000000(%ecx),%eax
f0102e2b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0102e2e:	c9                   	leave
f0102e2f:	c3                   	ret
f0102e30:	51                   	push   %ecx
f0102e31:	68 0c 65 10 f0       	push   $0xf010650c
f0102e36:	52                   	push   %edx
f0102e37:	50                   	push   %eax
f0102e38:	e8 2d d2 ff ff       	call   f010006a <_panic>

f0102e3d <page2kva>:
f0102e3d:	55                   	push   %ebp
f0102e3e:	89 e5                	mov    %esp,%ebp
f0102e40:	83 ec 08             	sub    $0x8,%esp
f0102e43:	e8 bc ff ff ff       	call   f0102e04 <page2pa>
f0102e48:	89 c1                	mov    %eax,%ecx
f0102e4a:	ba 58 00 00 00       	mov    $0x58,%edx
f0102e4f:	b8 96 74 10 f0       	mov    $0xf0107496,%eax
f0102e54:	e8 b8 ff ff ff       	call   f0102e11 <_kaddr>
f0102e59:	c9                   	leave
f0102e5a:	c3                   	ret

f0102e5b <_paddr>:
f0102e5b:	81 f9 ff ff ff ef    	cmp    $0xefffffff,%ecx
f0102e61:	76 07                	jbe    f0102e6a <_paddr+0xf>
f0102e63:	8d 81 00 00 00 10    	lea    0x10000000(%ecx),%eax
f0102e69:	c3                   	ret
f0102e6a:	55                   	push   %ebp
f0102e6b:	89 e5                	mov    %esp,%ebp
f0102e6d:	83 ec 08             	sub    $0x8,%esp
f0102e70:	51                   	push   %ecx
f0102e71:	68 30 65 10 f0       	push   $0xf0106530
f0102e76:	52                   	push   %edx
f0102e77:	50                   	push   %eax
f0102e78:	e8 ed d1 ff ff       	call   f010006a <_panic>

f0102e7d <env_setup_vm>:
f0102e7d:	55                   	push   %ebp
f0102e7e:	89 e5                	mov    %esp,%ebp
f0102e80:	56                   	push   %esi
f0102e81:	53                   	push   %ebx
f0102e82:	89 c6                	mov    %eax,%esi
f0102e84:	83 ec 0c             	sub    $0xc,%esp
f0102e87:	6a 01                	push   $0x1
f0102e89:	e8 df e4 ff ff       	call   f010136d <page_alloc>
f0102e8e:	83 c4 10             	add    $0x10,%esp
f0102e91:	85 c0                	test   %eax,%eax
f0102e93:	74 4f                	je     f0102ee4 <env_setup_vm+0x67>
f0102e95:	89 c3                	mov    %eax,%ebx
f0102e97:	e8 a1 ff ff ff       	call   f0102e3d <page2kva>
f0102e9c:	89 46 60             	mov    %eax,0x60(%esi)
f0102e9f:	83 ec 04             	sub    $0x4,%esp
f0102ea2:	68 00 10 00 00       	push   $0x1000
f0102ea7:	ff 35 5c 12 19 f0    	push   0xf019125c
f0102ead:	50                   	push   %eax
f0102eae:	e8 88 29 00 00       	call   f010583b <memcpy>
f0102eb3:	66 83 43 04 01       	addw   $0x1,0x4(%ebx)
f0102eb8:	8b 5e 60             	mov    0x60(%esi),%ebx
f0102ebb:	89 d9                	mov    %ebx,%ecx
f0102ebd:	ba c1 00 00 00       	mov    $0xc1,%edx
f0102ec2:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f0102ec7:	e8 8f ff ff ff       	call   f0102e5b <_paddr>
f0102ecc:	83 c8 05             	or     $0x5,%eax
f0102ecf:	89 83 f4 0e 00 00    	mov    %eax,0xef4(%ebx)
f0102ed5:	83 c4 10             	add    $0x10,%esp
f0102ed8:	b8 00 00 00 00       	mov    $0x0,%eax
f0102edd:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0102ee0:	5b                   	pop    %ebx
f0102ee1:	5e                   	pop    %esi
f0102ee2:	5d                   	pop    %ebp
f0102ee3:	c3                   	ret
f0102ee4:	b8 fc ff ff ff       	mov    $0xfffffffc,%eax
f0102ee9:	eb f2                	jmp    f0102edd <env_setup_vm+0x60>

f0102eeb <pa2page>:
f0102eeb:	c1 e8 0c             	shr    $0xc,%eax
f0102eee:	3b 05 60 12 19 f0    	cmp    0xf0191260,%eax
f0102ef4:	73 0a                	jae    f0102f00 <pa2page+0x15>
f0102ef6:	8b 15 58 12 19 f0    	mov    0xf0191258,%edx
f0102efc:	8d 04 c2             	lea    (%edx,%eax,8),%eax
f0102eff:	c3                   	ret
f0102f00:	55                   	push   %ebp
f0102f01:	89 e5                	mov    %esp,%ebp
f0102f03:	83 ec 0c             	sub    $0xc,%esp
f0102f06:	68 0c 69 10 f0       	push   $0xf010690c
f0102f0b:	6a 51                	push   $0x51
f0102f0d:	68 96 74 10 f0       	push   $0xf0107496
f0102f12:	e8 53 d1 ff ff       	call   f010006a <_panic>

f0102f17 <region_alloc>:
f0102f17:	55                   	push   %ebp
f0102f18:	89 e5                	mov    %esp,%ebp
f0102f1a:	57                   	push   %edi
f0102f1b:	56                   	push   %esi
f0102f1c:	53                   	push   %ebx
f0102f1d:	83 ec 0c             	sub    $0xc,%esp
f0102f20:	89 c7                	mov    %eax,%edi
f0102f22:	89 d3                	mov    %edx,%ebx
f0102f24:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
f0102f2a:	8d b4 0a ff 0f 00 00 	lea    0xfff(%edx,%ecx,1),%esi
f0102f31:	81 e6 00 f0 ff ff    	and    $0xfffff000,%esi
f0102f37:	81 fe 00 00 c0 ee    	cmp    $0xeec00000,%esi
f0102f3d:	77 30                	ja     f0102f6f <region_alloc+0x58>
f0102f3f:	39 f3                	cmp    %esi,%ebx
f0102f41:	73 71                	jae    f0102fb4 <region_alloc+0x9d>
f0102f43:	83 ec 0c             	sub    $0xc,%esp
f0102f46:	6a 00                	push   $0x0
f0102f48:	e8 20 e4 ff ff       	call   f010136d <page_alloc>
f0102f4d:	83 c4 10             	add    $0x10,%esp
f0102f50:	85 c0                	test   %eax,%eax
f0102f52:	74 32                	je     f0102f86 <region_alloc+0x6f>
f0102f54:	6a 06                	push   $0x6
f0102f56:	53                   	push   %ebx
f0102f57:	50                   	push   %eax
f0102f58:	ff 77 60             	push   0x60(%edi)
f0102f5b:	e8 f7 ea ff ff       	call   f0101a57 <page_insert>
f0102f60:	83 c4 10             	add    $0x10,%esp
f0102f63:	85 c0                	test   %eax,%eax
f0102f65:	75 36                	jne    f0102f9d <region_alloc+0x86>
f0102f67:	81 c3 00 10 00 00    	add    $0x1000,%ebx
f0102f6d:	eb d0                	jmp    f0102f3f <region_alloc+0x28>
f0102f6f:	83 ec 04             	sub    $0x4,%esp
f0102f72:	68 a4 70 10 f0       	push   $0xf01070a4
f0102f77:	68 19 01 00 00       	push   $0x119
f0102f7c:	68 6f 77 10 f0       	push   $0xf010776f
f0102f81:	e8 e4 d0 ff ff       	call   f010006a <_panic>
f0102f86:	83 ec 04             	sub    $0x4,%esp
f0102f89:	68 cc 70 10 f0       	push   $0xf01070cc
f0102f8e:	68 1e 01 00 00       	push   $0x11e
f0102f93:	68 6f 77 10 f0       	push   $0xf010776f
f0102f98:	e8 cd d0 ff ff       	call   f010006a <_panic>
f0102f9d:	83 ec 04             	sub    $0x4,%esp
f0102fa0:	68 f0 70 10 f0       	push   $0xf01070f0
f0102fa5:	68 20 01 00 00       	push   $0x120
f0102faa:	68 6f 77 10 f0       	push   $0xf010776f
f0102faf:	e8 b6 d0 ff ff       	call   f010006a <_panic>
f0102fb4:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0102fb7:	5b                   	pop    %ebx
f0102fb8:	5e                   	pop    %esi
f0102fb9:	5f                   	pop    %edi
f0102fba:	5d                   	pop    %ebp
f0102fbb:	c3                   	ret

f0102fbc <load_icode>:
f0102fbc:	55                   	push   %ebp
f0102fbd:	89 e5                	mov    %esp,%ebp
f0102fbf:	57                   	push   %edi
f0102fc0:	56                   	push   %esi
f0102fc1:	53                   	push   %ebx
f0102fc2:	83 ec 24             	sub    $0x24,%esp
f0102fc5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0102fc8:	89 d7                	mov    %edx,%edi
f0102fca:	52                   	push   %edx
f0102fcb:	68 7a 77 10 f0       	push   $0xf010777a
f0102fd0:	e8 fc 07 00 00       	call   f01037d1 <cprintf>
f0102fd5:	83 c4 10             	add    $0x10,%esp
f0102fd8:	81 3f 7f 45 4c 46    	cmpl   $0x464c457f,(%edi)
f0102fde:	75 2a                	jne    f010300a <load_icode+0x4e>
f0102fe0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0102fe3:	8b 48 60             	mov    0x60(%eax),%ecx
f0102fe6:	ba 62 01 00 00       	mov    $0x162,%edx
f0102feb:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f0102ff0:	e8 66 fe ff ff       	call   f0102e5b <_paddr>
f0102ff5:	e8 06 fe ff ff       	call   f0102e00 <lcr3>
f0102ffa:	89 fb                	mov    %edi,%ebx
f0102ffc:	03 5f 1c             	add    0x1c(%edi),%ebx
f0102fff:	0f b7 77 2c          	movzwl 0x2c(%edi),%esi
f0103003:	c1 e6 05             	shl    $0x5,%esi
f0103006:	01 de                	add    %ebx,%esi
f0103008:	eb 1a                	jmp    f0103024 <load_icode+0x68>
f010300a:	83 ec 04             	sub    $0x4,%esp
f010300d:	68 7e 77 10 f0       	push   $0xf010777e
f0103012:	68 60 01 00 00       	push   $0x160
f0103017:	68 6f 77 10 f0       	push   $0xf010776f
f010301c:	e8 49 d0 ff ff       	call   f010006a <_panic>
f0103021:	83 c3 20             	add    $0x20,%ebx
f0103024:	39 f3                	cmp    %esi,%ebx
f0103026:	73 3c                	jae    f0103064 <load_icode+0xa8>
f0103028:	83 3b 01             	cmpl   $0x1,(%ebx)
f010302b:	75 f4                	jne    f0103021 <load_icode+0x65>
f010302d:	8b 4b 14             	mov    0x14(%ebx),%ecx
f0103030:	8b 53 08             	mov    0x8(%ebx),%edx
f0103033:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0103036:	e8 dc fe ff ff       	call   f0102f17 <region_alloc>
f010303b:	83 ec 04             	sub    $0x4,%esp
f010303e:	ff 73 14             	push   0x14(%ebx)
f0103041:	6a 00                	push   $0x0
f0103043:	ff 73 08             	push   0x8(%ebx)
f0103046:	e8 55 27 00 00       	call   f01057a0 <memset>
f010304b:	83 c4 0c             	add    $0xc,%esp
f010304e:	ff 73 10             	push   0x10(%ebx)
f0103051:	89 f8                	mov    %edi,%eax
f0103053:	03 43 04             	add    0x4(%ebx),%eax
f0103056:	50                   	push   %eax
f0103057:	ff 73 08             	push   0x8(%ebx)
f010305a:	e8 dc 27 00 00       	call   f010583b <memcpy>
f010305f:	83 c4 10             	add    $0x10,%esp
f0103062:	eb bd                	jmp    f0103021 <load_icode+0x65>
f0103064:	b9 00 10 00 00       	mov    $0x1000,%ecx
f0103069:	ba 00 d0 bf ee       	mov    $0xeebfd000,%edx
f010306e:	8b 75 e4             	mov    -0x1c(%ebp),%esi
f0103071:	89 f0                	mov    %esi,%eax
f0103073:	e8 9f fe ff ff       	call   f0102f17 <region_alloc>
f0103078:	8b 47 18             	mov    0x18(%edi),%eax
f010307b:	89 46 30             	mov    %eax,0x30(%esi)
f010307e:	8b 0d 5c 12 19 f0    	mov    0xf019125c,%ecx
f0103084:	ba 7c 01 00 00       	mov    $0x17c,%edx
f0103089:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f010308e:	e8 c8 fd ff ff       	call   f0102e5b <_paddr>
f0103093:	e8 68 fd ff ff       	call   f0102e00 <lcr3>
f0103098:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010309b:	5b                   	pop    %ebx
f010309c:	5e                   	pop    %esi
f010309d:	5f                   	pop    %edi
f010309e:	5d                   	pop    %ebp
f010309f:	c3                   	ret

f01030a0 <unlock_kernel>:
f01030a0:	55                   	push   %ebp
f01030a1:	89 e5                	mov    %esp,%ebp
f01030a3:	83 ec 14             	sub    $0x14,%esp
f01030a6:	68 c0 23 11 f0       	push   $0xf01123c0
f01030ab:	e8 ae 30 00 00       	call   f010615e <spin_unlock>
f01030b0:	f3 90                	pause
f01030b2:	83 c4 10             	add    $0x10,%esp
f01030b5:	c9                   	leave
f01030b6:	c3                   	ret

f01030b7 <envid2env>:
f01030b7:	55                   	push   %ebp
f01030b8:	89 e5                	mov    %esp,%ebp
f01030ba:	56                   	push   %esi
f01030bb:	53                   	push   %ebx
f01030bc:	8b 75 08             	mov    0x8(%ebp),%esi
f01030bf:	8b 45 10             	mov    0x10(%ebp),%eax
f01030c2:	85 f6                	test   %esi,%esi
f01030c4:	74 2e                	je     f01030f4 <envid2env+0x3d>
f01030c6:	89 f3                	mov    %esi,%ebx
f01030c8:	81 e3 ff 03 00 00    	and    $0x3ff,%ebx
f01030ce:	c1 e3 07             	shl    $0x7,%ebx
f01030d1:	03 1d 70 12 19 f0    	add    0xf0191270,%ebx
f01030d7:	83 7b 54 00          	cmpl   $0x0,0x54(%ebx)
f01030db:	74 5b                	je     f0103138 <envid2env+0x81>
f01030dd:	39 73 48             	cmp    %esi,0x48(%ebx)
f01030e0:	75 62                	jne    f0103144 <envid2env+0x8d>
f01030e2:	84 c0                	test   %al,%al
f01030e4:	75 20                	jne    f0103106 <envid2env+0x4f>
f01030e6:	b8 00 00 00 00       	mov    $0x0,%eax
f01030eb:	8b 55 0c             	mov    0xc(%ebp),%edx
f01030ee:	89 1a                	mov    %ebx,(%edx)
f01030f0:	5b                   	pop    %ebx
f01030f1:	5e                   	pop    %esi
f01030f2:	5d                   	pop    %ebp
f01030f3:	c3                   	ret
f01030f4:	e8 0b 2d 00 00       	call   f0105e04 <cpunum>
f01030f9:	6b c0 74             	imul   $0x74,%eax,%eax
f01030fc:	8b 98 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%ebx
f0103102:	89 f0                	mov    %esi,%eax
f0103104:	eb e5                	jmp    f01030eb <envid2env+0x34>
f0103106:	e8 f9 2c 00 00       	call   f0105e04 <cpunum>
f010310b:	6b c0 74             	imul   $0x74,%eax,%eax
f010310e:	39 98 28 20 1d f0    	cmp    %ebx,-0xfe2dfd8(%eax)
f0103114:	74 d0                	je     f01030e6 <envid2env+0x2f>
f0103116:	8b 73 4c             	mov    0x4c(%ebx),%esi
f0103119:	e8 e6 2c 00 00       	call   f0105e04 <cpunum>
f010311e:	6b c0 74             	imul   $0x74,%eax,%eax
f0103121:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0103127:	3b 70 48             	cmp    0x48(%eax),%esi
f010312a:	74 ba                	je     f01030e6 <envid2env+0x2f>
f010312c:	bb 00 00 00 00       	mov    $0x0,%ebx
f0103131:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
f0103136:	eb b3                	jmp    f01030eb <envid2env+0x34>
f0103138:	bb 00 00 00 00       	mov    $0x0,%ebx
f010313d:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
f0103142:	eb a7                	jmp    f01030eb <envid2env+0x34>
f0103144:	bb 00 00 00 00       	mov    $0x0,%ebx
f0103149:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
f010314e:	eb 9b                	jmp    f01030eb <envid2env+0x34>

f0103150 <env_init_percpu>:
f0103150:	55                   	push   %ebp
f0103151:	89 e5                	mov    %esp,%ebp
f0103153:	83 ec 08             	sub    $0x8,%esp
f0103156:	b8 20 23 11 f0       	mov    $0xf0112320,%eax
f010315b:	e8 98 fc ff ff       	call   f0102df8 <lgdt>
f0103160:	b8 23 00 00 00       	mov    $0x23,%eax
f0103165:	8e e8                	mov    %eax,%gs
f0103167:	8e e0                	mov    %eax,%fs
f0103169:	b8 10 00 00 00       	mov    $0x10,%eax
f010316e:	8e c0                	mov    %eax,%es
f0103170:	8e d8                	mov    %eax,%ds
f0103172:	8e d0                	mov    %eax,%ss
f0103174:	ea 7b 31 10 f0 08 00 	ljmp   $0x8,$0xf010317b
f010317b:	b8 00 00 00 00       	mov    $0x0,%eax
f0103180:	e8 77 fc ff ff       	call   f0102dfc <lldt>
f0103185:	c9                   	leave
f0103186:	c3                   	ret

f0103187 <env_init>:
f0103187:	55                   	push   %ebp
f0103188:	89 e5                	mov    %esp,%ebp
f010318a:	83 ec 08             	sub    $0x8,%esp
f010318d:	a1 70 12 19 f0       	mov    0xf0191270,%eax
f0103192:	8d 90 80 00 02 00    	lea    0x20080(%eax),%edx
f0103198:	eb 11                	jmp    f01031ab <env_init+0x24>
f010319a:	c7 40 c8 00 00 00 00 	movl   $0x0,-0x38(%eax)
f01031a1:	c7 40 d4 00 00 00 00 	movl   $0x0,-0x2c(%eax)
f01031a8:	89 40 c4             	mov    %eax,-0x3c(%eax)
f01031ab:	83 e8 80             	sub    $0xffffff80,%eax
f01031ae:	39 d0                	cmp    %edx,%eax
f01031b0:	75 e8                	jne    f010319a <env_init+0x13>
f01031b2:	a1 70 12 19 f0       	mov    0xf0191270,%eax
f01031b7:	c7 80 c4 ff 01 00 00 	movl   $0x0,0x1ffc4(%eax)
f01031be:	00 00 00 
f01031c1:	a3 74 12 19 f0       	mov    %eax,0xf0191274
f01031c6:	e8 85 ff ff ff       	call   f0103150 <env_init_percpu>
f01031cb:	c9                   	leave
f01031cc:	c3                   	ret

f01031cd <env_alloc>:
f01031cd:	55                   	push   %ebp
f01031ce:	89 e5                	mov    %esp,%ebp
f01031d0:	53                   	push   %ebx
f01031d1:	83 ec 04             	sub    $0x4,%esp
f01031d4:	8b 1d 74 12 19 f0    	mov    0xf0191274,%ebx
f01031da:	85 db                	test   %ebx,%ebx
f01031dc:	0f 84 ea 00 00 00    	je     f01032cc <env_alloc+0xff>
f01031e2:	89 d8                	mov    %ebx,%eax
f01031e4:	e8 94 fc ff ff       	call   f0102e7d <env_setup_vm>
f01031e9:	85 c0                	test   %eax,%eax
f01031eb:	0f 88 d6 00 00 00    	js     f01032c7 <env_alloc+0xfa>
f01031f1:	8b 43 48             	mov    0x48(%ebx),%eax
f01031f4:	05 00 10 00 00       	add    $0x1000,%eax
f01031f9:	25 00 fc ff ff       	and    $0xfffffc00,%eax
f01031fe:	ba 00 10 00 00       	mov    $0x1000,%edx
f0103203:	0f 4e c2             	cmovle %edx,%eax
f0103206:	89 da                	mov    %ebx,%edx
f0103208:	2b 15 70 12 19 f0    	sub    0xf0191270,%edx
f010320e:	c1 fa 07             	sar    $0x7,%edx
f0103211:	09 d0                	or     %edx,%eax
f0103213:	89 43 48             	mov    %eax,0x48(%ebx)
f0103216:	8b 45 0c             	mov    0xc(%ebp),%eax
f0103219:	89 43 4c             	mov    %eax,0x4c(%ebx)
f010321c:	c7 43 50 00 00 00 00 	movl   $0x0,0x50(%ebx)
f0103223:	c7 43 54 02 00 00 00 	movl   $0x2,0x54(%ebx)
f010322a:	c7 43 58 00 00 00 00 	movl   $0x0,0x58(%ebx)
f0103231:	83 ec 04             	sub    $0x4,%esp
f0103234:	6a 44                	push   $0x44
f0103236:	6a 00                	push   $0x0
f0103238:	53                   	push   %ebx
f0103239:	e8 62 25 00 00       	call   f01057a0 <memset>
f010323e:	66 c7 43 24 23 00    	movw   $0x23,0x24(%ebx)
f0103244:	66 c7 43 20 23 00    	movw   $0x23,0x20(%ebx)
f010324a:	66 c7 43 40 23 00    	movw   $0x23,0x40(%ebx)
f0103250:	c7 43 3c 00 e0 bf ee 	movl   $0xeebfe000,0x3c(%ebx)
f0103257:	66 c7 43 34 1b 00    	movw   $0x1b,0x34(%ebx)
f010325d:	81 4b 38 00 02 00 00 	orl    $0x200,0x38(%ebx)
f0103264:	c7 43 64 00 00 00 00 	movl   $0x0,0x64(%ebx)
f010326b:	c6 43 68 00          	movb   $0x0,0x68(%ebx)
f010326f:	8b 43 44             	mov    0x44(%ebx),%eax
f0103272:	a3 74 12 19 f0       	mov    %eax,0xf0191274
f0103277:	8b 45 08             	mov    0x8(%ebp),%eax
f010327a:	89 18                	mov    %ebx,(%eax)
f010327c:	c7 43 7c 00 00 00 00 	movl   $0x0,0x7c(%ebx)
f0103283:	8b 5b 48             	mov    0x48(%ebx),%ebx
f0103286:	e8 79 2b 00 00       	call   f0105e04 <cpunum>
f010328b:	6b c0 74             	imul   $0x74,%eax,%eax
f010328e:	83 c4 10             	add    $0x10,%esp
f0103291:	ba 00 00 00 00       	mov    $0x0,%edx
f0103296:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f010329d:	74 11                	je     f01032b0 <env_alloc+0xe3>
f010329f:	e8 60 2b 00 00       	call   f0105e04 <cpunum>
f01032a4:	6b c0 74             	imul   $0x74,%eax,%eax
f01032a7:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01032ad:	8b 50 48             	mov    0x48(%eax),%edx
f01032b0:	83 ec 04             	sub    $0x4,%esp
f01032b3:	53                   	push   %ebx
f01032b4:	52                   	push   %edx
f01032b5:	68 9b 77 10 f0       	push   $0xf010779b
f01032ba:	e8 12 05 00 00       	call   f01037d1 <cprintf>
f01032bf:	83 c4 10             	add    $0x10,%esp
f01032c2:	b8 00 00 00 00       	mov    $0x0,%eax
f01032c7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01032ca:	c9                   	leave
f01032cb:	c3                   	ret
f01032cc:	b8 fb ff ff ff       	mov    $0xfffffffb,%eax
f01032d1:	eb f4                	jmp    f01032c7 <env_alloc+0xfa>

f01032d3 <env_create>:
f01032d3:	55                   	push   %ebp
f01032d4:	89 e5                	mov    %esp,%ebp
f01032d6:	53                   	push   %ebx
f01032d7:	83 ec 1c             	sub    $0x1c,%esp
f01032da:	6a 00                	push   $0x0
f01032dc:	8d 45 f4             	lea    -0xc(%ebp),%eax
f01032df:	50                   	push   %eax
f01032e0:	e8 e8 fe ff ff       	call   f01031cd <env_alloc>
f01032e5:	83 c4 10             	add    $0x10,%esp
f01032e8:	85 c0                	test   %eax,%eax
f01032ea:	78 18                	js     f0103304 <env_create+0x31>
f01032ec:	8b 5d f4             	mov    -0xc(%ebp),%ebx
f01032ef:	8b 55 08             	mov    0x8(%ebp),%edx
f01032f2:	89 d8                	mov    %ebx,%eax
f01032f4:	e8 c3 fc ff ff       	call   f0102fbc <load_icode>
f01032f9:	8b 45 0c             	mov    0xc(%ebp),%eax
f01032fc:	89 43 50             	mov    %eax,0x50(%ebx)
f01032ff:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0103302:	c9                   	leave
f0103303:	c3                   	ret
f0103304:	50                   	push   %eax
f0103305:	68 b0 77 10 f0       	push   $0xf01077b0
f010330a:	68 8c 01 00 00       	push   $0x18c
f010330f:	68 6f 77 10 f0       	push   $0xf010776f
f0103314:	e8 51 cd ff ff       	call   f010006a <_panic>

f0103319 <env_free>:
f0103319:	55                   	push   %ebp
f010331a:	89 e5                	mov    %esp,%ebp
f010331c:	57                   	push   %edi
f010331d:	56                   	push   %esi
f010331e:	53                   	push   %ebx
f010331f:	83 ec 1c             	sub    $0x1c,%esp
f0103322:	8b 7d 08             	mov    0x8(%ebp),%edi
f0103325:	e8 da 2a 00 00       	call   f0105e04 <cpunum>
f010332a:	6b c0 74             	imul   $0x74,%eax,%eax
f010332d:	39 b8 28 20 1d f0    	cmp    %edi,-0xfe2dfd8(%eax)
f0103333:	74 45                	je     f010337a <env_free+0x61>
f0103335:	8b 5f 48             	mov    0x48(%edi),%ebx
f0103338:	e8 c7 2a 00 00       	call   f0105e04 <cpunum>
f010333d:	6b c0 74             	imul   $0x74,%eax,%eax
f0103340:	ba 00 00 00 00       	mov    $0x0,%edx
f0103345:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f010334c:	74 11                	je     f010335f <env_free+0x46>
f010334e:	e8 b1 2a 00 00       	call   f0105e04 <cpunum>
f0103353:	6b c0 74             	imul   $0x74,%eax,%eax
f0103356:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f010335c:	8b 50 48             	mov    0x48(%eax),%edx
f010335f:	83 ec 04             	sub    $0x4,%esp
f0103362:	53                   	push   %ebx
f0103363:	52                   	push   %edx
f0103364:	68 c0 77 10 f0       	push   $0xf01077c0
f0103369:	e8 63 04 00 00       	call   f01037d1 <cprintf>
f010336e:	83 c4 10             	add    $0x10,%esp
f0103371:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
f0103378:	eb 77                	jmp    f01033f1 <env_free+0xd8>
f010337a:	8b 0d 5c 12 19 f0    	mov    0xf019125c,%ecx
f0103380:	ba a0 01 00 00       	mov    $0x1a0,%edx
f0103385:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f010338a:	e8 cc fa ff ff       	call   f0102e5b <_paddr>
f010338f:	e8 6c fa ff ff       	call   f0102e00 <lcr3>
f0103394:	eb 9f                	jmp    f0103335 <env_free+0x1c>
f0103396:	83 c3 01             	add    $0x1,%ebx
f0103399:	81 fb 00 04 00 00    	cmp    $0x400,%ebx
f010339f:	74 21                	je     f01033c2 <env_free+0xa9>
f01033a1:	f6 04 9e 01          	testb  $0x1,(%esi,%ebx,4)
f01033a5:	74 ef                	je     f0103396 <env_free+0x7d>
f01033a7:	83 ec 08             	sub    $0x8,%esp
f01033aa:	89 d8                	mov    %ebx,%eax
f01033ac:	c1 e0 0c             	shl    $0xc,%eax
f01033af:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f01033b2:	09 c8                	or     %ecx,%eax
f01033b4:	50                   	push   %eax
f01033b5:	ff 77 60             	push   0x60(%edi)
f01033b8:	e8 82 e5 ff ff       	call   f010193f <page_remove>
f01033bd:	83 c4 10             	add    $0x10,%esp
f01033c0:	eb d4                	jmp    f0103396 <env_free+0x7d>
f01033c2:	8b 47 60             	mov    0x60(%edi),%eax
f01033c5:	8b 55 e0             	mov    -0x20(%ebp),%edx
f01033c8:	c7 04 10 00 00 00 00 	movl   $0x0,(%eax,%edx,1)
f01033cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
f01033d2:	e8 14 fb ff ff       	call   f0102eeb <pa2page>
f01033d7:	83 ec 0c             	sub    $0xc,%esp
f01033da:	50                   	push   %eax
f01033db:	e8 4a e4 ff ff       	call   f010182a <page_decref>
f01033e0:	83 c4 10             	add    $0x10,%esp
f01033e3:	83 45 e0 04          	addl   $0x4,-0x20(%ebp)
f01033e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
f01033ea:	3d ec 0e 00 00       	cmp    $0xeec,%eax
f01033ef:	74 3b                	je     f010342c <env_free+0x113>
f01033f1:	8b 47 60             	mov    0x60(%edi),%eax
f01033f4:	8b 55 e0             	mov    -0x20(%ebp),%edx
f01033f7:	8b 04 10             	mov    (%eax,%edx,1),%eax
f01033fa:	a8 01                	test   $0x1,%al
f01033fc:	74 e5                	je     f01033e3 <env_free+0xca>
f01033fe:	25 00 f0 ff ff       	and    $0xfffff000,%eax
f0103403:	89 45 dc             	mov    %eax,-0x24(%ebp)
f0103406:	89 c1                	mov    %eax,%ecx
f0103408:	ba ae 01 00 00       	mov    $0x1ae,%edx
f010340d:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f0103412:	e8 fa f9 ff ff       	call   f0102e11 <_kaddr>
f0103417:	89 c6                	mov    %eax,%esi
f0103419:	8b 45 e0             	mov    -0x20(%ebp),%eax
f010341c:	c1 e0 14             	shl    $0x14,%eax
f010341f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0103422:	bb 00 00 00 00       	mov    $0x0,%ebx
f0103427:	e9 75 ff ff ff       	jmp    f01033a1 <env_free+0x88>
f010342c:	8b 4f 60             	mov    0x60(%edi),%ecx
f010342f:	ba bc 01 00 00       	mov    $0x1bc,%edx
f0103434:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f0103439:	e8 1d fa ff ff       	call   f0102e5b <_paddr>
f010343e:	c7 47 60 00 00 00 00 	movl   $0x0,0x60(%edi)
f0103445:	e8 a1 fa ff ff       	call   f0102eeb <pa2page>
f010344a:	83 ec 0c             	sub    $0xc,%esp
f010344d:	50                   	push   %eax
f010344e:	e8 d7 e3 ff ff       	call   f010182a <page_decref>
f0103453:	c7 47 54 00 00 00 00 	movl   $0x0,0x54(%edi)
f010345a:	a1 74 12 19 f0       	mov    0xf0191274,%eax
f010345f:	89 47 44             	mov    %eax,0x44(%edi)
f0103462:	89 3d 74 12 19 f0    	mov    %edi,0xf0191274
f0103468:	83 c4 10             	add    $0x10,%esp
f010346b:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010346e:	5b                   	pop    %ebx
f010346f:	5e                   	pop    %esi
f0103470:	5f                   	pop    %edi
f0103471:	5d                   	pop    %ebp
f0103472:	c3                   	ret

f0103473 <env_destroy>:
f0103473:	55                   	push   %ebp
f0103474:	89 e5                	mov    %esp,%ebp
f0103476:	53                   	push   %ebx
f0103477:	83 ec 04             	sub    $0x4,%esp
f010347a:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010347d:	83 7b 54 03          	cmpl   $0x3,0x54(%ebx)
f0103481:	74 21                	je     f01034a4 <env_destroy+0x31>
f0103483:	83 ec 0c             	sub    $0xc,%esp
f0103486:	53                   	push   %ebx
f0103487:	e8 8d fe ff ff       	call   f0103319 <env_free>
f010348c:	e8 73 29 00 00       	call   f0105e04 <cpunum>
f0103491:	6b c0 74             	imul   $0x74,%eax,%eax
f0103494:	83 c4 10             	add    $0x10,%esp
f0103497:	39 98 28 20 1d f0    	cmp    %ebx,-0xfe2dfd8(%eax)
f010349d:	74 1e                	je     f01034bd <env_destroy+0x4a>
f010349f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01034a2:	c9                   	leave
f01034a3:	c3                   	ret
f01034a4:	e8 5b 29 00 00       	call   f0105e04 <cpunum>
f01034a9:	6b c0 74             	imul   $0x74,%eax,%eax
f01034ac:	39 98 28 20 1d f0    	cmp    %ebx,-0xfe2dfd8(%eax)
f01034b2:	74 cf                	je     f0103483 <env_destroy+0x10>
f01034b4:	c7 43 54 01 00 00 00 	movl   $0x1,0x54(%ebx)
f01034bb:	eb e2                	jmp    f010349f <env_destroy+0x2c>
f01034bd:	e8 42 29 00 00       	call   f0105e04 <cpunum>
f01034c2:	6b c0 74             	imul   $0x74,%eax,%eax
f01034c5:	c7 80 28 20 1d f0 00 	movl   $0x0,-0xfe2dfd8(%eax)
f01034cc:	00 00 00 
f01034cf:	e8 a7 0f 00 00       	call   f010447b <sched_yield>

f01034d4 <env_load_pgdir>:
f01034d4:	55                   	push   %ebp
f01034d5:	89 e5                	mov    %esp,%ebp
f01034d7:	83 ec 08             	sub    $0x8,%esp
f01034da:	8b 45 08             	mov    0x8(%ebp),%eax
f01034dd:	8b 48 60             	mov    0x60(%eax),%ecx
f01034e0:	ba e4 01 00 00       	mov    $0x1e4,%edx
f01034e5:	b8 6f 77 10 f0       	mov    $0xf010776f,%eax
f01034ea:	e8 6c f9 ff ff       	call   f0102e5b <_paddr>
f01034ef:	e8 0c f9 ff ff       	call   f0102e00 <lcr3>
f01034f4:	c9                   	leave
f01034f5:	c3                   	ret

f01034f6 <env_run>:
f01034f6:	55                   	push   %ebp
f01034f7:	89 e5                	mov    %esp,%ebp
f01034f9:	56                   	push   %esi
f01034fa:	53                   	push   %ebx
f01034fb:	8b 5d 08             	mov    0x8(%ebp),%ebx
f01034fe:	e8 01 29 00 00       	call   f0105e04 <cpunum>
f0103503:	6b c0 74             	imul   $0x74,%eax,%eax
f0103506:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f010350d:	74 14                	je     f0103523 <env_run+0x2d>
f010350f:	e8 f0 28 00 00       	call   f0105e04 <cpunum>
f0103514:	6b c0 74             	imul   $0x74,%eax,%eax
f0103517:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f010351d:	83 78 54 03          	cmpl   $0x3,0x54(%eax)
f0103521:	74 6e                	je     f0103591 <env_run+0x9b>
f0103523:	e8 dc 28 00 00       	call   f0105e04 <cpunum>
f0103528:	6b c0 74             	imul   $0x74,%eax,%eax
f010352b:	89 98 28 20 1d f0    	mov    %ebx,-0xfe2dfd8(%eax)
f0103531:	e8 ce 28 00 00       	call   f0105e04 <cpunum>
f0103536:	6b c0 74             	imul   $0x74,%eax,%eax
f0103539:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f010353f:	c7 40 54 03 00 00 00 	movl   $0x3,0x54(%eax)
f0103546:	e8 b9 28 00 00       	call   f0105e04 <cpunum>
f010354b:	6b c0 74             	imul   $0x74,%eax,%eax
f010354e:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0103554:	83 40 58 01          	addl   $0x1,0x58(%eax)
f0103558:	e8 a7 28 00 00       	call   f0105e04 <cpunum>
f010355d:	83 ec 0c             	sub    $0xc,%esp
f0103560:	6b c0 74             	imul   $0x74,%eax,%eax
f0103563:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0103569:	e8 66 ff ff ff       	call   f01034d4 <env_load_pgdir>
f010356e:	e8 2d fb ff ff       	call   f01030a0 <unlock_kernel>
f0103573:	e8 8c 28 00 00       	call   f0105e04 <cpunum>
f0103578:	6b c0 74             	imul   $0x74,%eax,%eax
f010357b:	8b b0 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%esi
f0103581:	e8 7e 28 00 00       	call   f0105e04 <cpunum>
f0103586:	89 46 5c             	mov    %eax,0x5c(%esi)
f0103589:	89 1c 24             	mov    %ebx,(%esp)
f010358c:	e8 6f 0d 00 00       	call   f0104300 <context_switch>
f0103591:	e8 6e 28 00 00       	call   f0105e04 <cpunum>
f0103596:	6b c0 74             	imul   $0x74,%eax,%eax
f0103599:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f010359f:	c7 40 54 02 00 00 00 	movl   $0x2,0x54(%eax)
f01035a6:	e9 78 ff ff ff       	jmp    f0103523 <env_run+0x2d>

f01035ab <inb>:
f01035ab:	89 c2                	mov    %eax,%edx
f01035ad:	ec                   	in     (%dx),%al
f01035ae:	c3                   	ret

f01035af <outb>:
f01035af:	89 c1                	mov    %eax,%ecx
f01035b1:	89 d0                	mov    %edx,%eax
f01035b3:	89 ca                	mov    %ecx,%edx
f01035b5:	ee                   	out    %al,(%dx)
f01035b6:	c3                   	ret

f01035b7 <mc146818_read>:
f01035b7:	55                   	push   %ebp
f01035b8:	89 e5                	mov    %esp,%ebp
f01035ba:	83 ec 08             	sub    $0x8,%esp
f01035bd:	0f b6 55 08          	movzbl 0x8(%ebp),%edx
f01035c1:	b8 70 00 00 00       	mov    $0x70,%eax
f01035c6:	e8 e4 ff ff ff       	call   f01035af <outb>
f01035cb:	b8 71 00 00 00       	mov    $0x71,%eax
f01035d0:	e8 d6 ff ff ff       	call   f01035ab <inb>
f01035d5:	0f b6 c0             	movzbl %al,%eax
f01035d8:	c9                   	leave
f01035d9:	c3                   	ret

f01035da <mc146818_write>:
f01035da:	55                   	push   %ebp
f01035db:	89 e5                	mov    %esp,%ebp
f01035dd:	83 ec 08             	sub    $0x8,%esp
f01035e0:	0f b6 55 08          	movzbl 0x8(%ebp),%edx
f01035e4:	b8 70 00 00 00       	mov    $0x70,%eax
f01035e9:	e8 c1 ff ff ff       	call   f01035af <outb>
f01035ee:	0f b6 55 0c          	movzbl 0xc(%ebp),%edx
f01035f2:	b8 71 00 00 00       	mov    $0x71,%eax
f01035f7:	e8 b3 ff ff ff       	call   f01035af <outb>
f01035fc:	c9                   	leave
f01035fd:	c3                   	ret

f01035fe <outb>:
f01035fe:	89 c1                	mov    %eax,%ecx
f0103600:	89 d0                	mov    %edx,%eax
f0103602:	89 ca                	mov    %ecx,%edx
f0103604:	ee                   	out    %al,(%dx)
f0103605:	c3                   	ret

f0103606 <irq_setmask_8259A>:
f0103606:	55                   	push   %ebp
f0103607:	89 e5                	mov    %esp,%ebp
f0103609:	56                   	push   %esi
f010360a:	53                   	push   %ebx
f010360b:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010360e:	66 89 1d a8 23 11 f0 	mov    %bx,0xf01123a8
f0103615:	80 3d 78 12 19 f0 00 	cmpb   $0x0,0xf0191278
f010361c:	75 07                	jne    f0103625 <irq_setmask_8259A+0x1f>
f010361e:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0103621:	5b                   	pop    %ebx
f0103622:	5e                   	pop    %esi
f0103623:	5d                   	pop    %ebp
f0103624:	c3                   	ret
f0103625:	89 de                	mov    %ebx,%esi
f0103627:	0f b6 d3             	movzbl %bl,%edx
f010362a:	b8 21 00 00 00       	mov    $0x21,%eax
f010362f:	e8 ca ff ff ff       	call   f01035fe <outb>
f0103634:	0f b6 d7             	movzbl %bh,%edx
f0103637:	b8 a1 00 00 00       	mov    $0xa1,%eax
f010363c:	e8 bd ff ff ff       	call   f01035fe <outb>
f0103641:	83 ec 0c             	sub    $0xc,%esp
f0103644:	68 d6 77 10 f0       	push   $0xf01077d6
f0103649:	e8 83 01 00 00       	call   f01037d1 <cprintf>
f010364e:	83 c4 10             	add    $0x10,%esp
f0103651:	bb 00 00 00 00       	mov    $0x0,%ebx
f0103656:	0f b7 f6             	movzwl %si,%esi
f0103659:	f7 d6                	not    %esi
f010365b:	eb 08                	jmp    f0103665 <irq_setmask_8259A+0x5f>
f010365d:	83 c3 01             	add    $0x1,%ebx
f0103660:	83 fb 10             	cmp    $0x10,%ebx
f0103663:	74 18                	je     f010367d <irq_setmask_8259A+0x77>
f0103665:	0f a3 de             	bt     %ebx,%esi
f0103668:	73 f3                	jae    f010365d <irq_setmask_8259A+0x57>
f010366a:	83 ec 08             	sub    $0x8,%esp
f010366d:	53                   	push   %ebx
f010366e:	68 5d 7b 10 f0       	push   $0xf0107b5d
f0103673:	e8 59 01 00 00       	call   f01037d1 <cprintf>
f0103678:	83 c4 10             	add    $0x10,%esp
f010367b:	eb e0                	jmp    f010365d <irq_setmask_8259A+0x57>
f010367d:	83 ec 0c             	sub    $0xc,%esp
f0103680:	68 6d 77 10 f0       	push   $0xf010776d
f0103685:	e8 47 01 00 00       	call   f01037d1 <cprintf>
f010368a:	83 c4 10             	add    $0x10,%esp
f010368d:	eb 8f                	jmp    f010361e <irq_setmask_8259A+0x18>

f010368f <pic_init>:
f010368f:	55                   	push   %ebp
f0103690:	89 e5                	mov    %esp,%ebp
f0103692:	83 ec 08             	sub    $0x8,%esp
f0103695:	c6 05 78 12 19 f0 01 	movb   $0x1,0xf0191278
f010369c:	ba ff 00 00 00       	mov    $0xff,%edx
f01036a1:	b8 21 00 00 00       	mov    $0x21,%eax
f01036a6:	e8 53 ff ff ff       	call   f01035fe <outb>
f01036ab:	ba ff 00 00 00       	mov    $0xff,%edx
f01036b0:	b8 a1 00 00 00       	mov    $0xa1,%eax
f01036b5:	e8 44 ff ff ff       	call   f01035fe <outb>
f01036ba:	ba 11 00 00 00       	mov    $0x11,%edx
f01036bf:	b8 20 00 00 00       	mov    $0x20,%eax
f01036c4:	e8 35 ff ff ff       	call   f01035fe <outb>
f01036c9:	ba 20 00 00 00       	mov    $0x20,%edx
f01036ce:	b8 21 00 00 00       	mov    $0x21,%eax
f01036d3:	e8 26 ff ff ff       	call   f01035fe <outb>
f01036d8:	ba 04 00 00 00       	mov    $0x4,%edx
f01036dd:	b8 21 00 00 00       	mov    $0x21,%eax
f01036e2:	e8 17 ff ff ff       	call   f01035fe <outb>
f01036e7:	ba 03 00 00 00       	mov    $0x3,%edx
f01036ec:	b8 21 00 00 00       	mov    $0x21,%eax
f01036f1:	e8 08 ff ff ff       	call   f01035fe <outb>
f01036f6:	ba 11 00 00 00       	mov    $0x11,%edx
f01036fb:	b8 a0 00 00 00       	mov    $0xa0,%eax
f0103700:	e8 f9 fe ff ff       	call   f01035fe <outb>
f0103705:	ba 28 00 00 00       	mov    $0x28,%edx
f010370a:	b8 a1 00 00 00       	mov    $0xa1,%eax
f010370f:	e8 ea fe ff ff       	call   f01035fe <outb>
f0103714:	ba 02 00 00 00       	mov    $0x2,%edx
f0103719:	b8 a1 00 00 00       	mov    $0xa1,%eax
f010371e:	e8 db fe ff ff       	call   f01035fe <outb>
f0103723:	ba 01 00 00 00       	mov    $0x1,%edx
f0103728:	b8 a1 00 00 00       	mov    $0xa1,%eax
f010372d:	e8 cc fe ff ff       	call   f01035fe <outb>
f0103732:	ba 68 00 00 00       	mov    $0x68,%edx
f0103737:	b8 20 00 00 00       	mov    $0x20,%eax
f010373c:	e8 bd fe ff ff       	call   f01035fe <outb>
f0103741:	ba 0a 00 00 00       	mov    $0xa,%edx
f0103746:	b8 20 00 00 00       	mov    $0x20,%eax
f010374b:	e8 ae fe ff ff       	call   f01035fe <outb>
f0103750:	ba 68 00 00 00       	mov    $0x68,%edx
f0103755:	b8 a0 00 00 00       	mov    $0xa0,%eax
f010375a:	e8 9f fe ff ff       	call   f01035fe <outb>
f010375f:	ba 0a 00 00 00       	mov    $0xa,%edx
f0103764:	b8 a0 00 00 00       	mov    $0xa0,%eax
f0103769:	e8 90 fe ff ff       	call   f01035fe <outb>
f010376e:	0f b7 05 a8 23 11 f0 	movzwl 0xf01123a8,%eax
f0103775:	66 83 f8 ff          	cmp    $0xffff,%ax
f0103779:	75 02                	jne    f010377d <pic_init+0xee>
f010377b:	c9                   	leave
f010377c:	c3                   	ret
f010377d:	83 ec 0c             	sub    $0xc,%esp
f0103780:	0f b7 c0             	movzwl %ax,%eax
f0103783:	50                   	push   %eax
f0103784:	e8 7d fe ff ff       	call   f0103606 <irq_setmask_8259A>
f0103789:	83 c4 10             	add    $0x10,%esp
f010378c:	eb ed                	jmp    f010377b <pic_init+0xec>

f010378e <putch>:
f010378e:	55                   	push   %ebp
f010378f:	89 e5                	mov    %esp,%ebp
f0103791:	53                   	push   %ebx
f0103792:	83 ec 10             	sub    $0x10,%esp
f0103795:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0103798:	ff 75 08             	push   0x8(%ebp)
f010379b:	e8 39 d1 ff ff       	call   f01008d9 <cputchar>
f01037a0:	83 03 01             	addl   $0x1,(%ebx)
f01037a3:	83 c4 10             	add    $0x10,%esp
f01037a6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01037a9:	c9                   	leave
f01037aa:	c3                   	ret

f01037ab <vcprintf>:
f01037ab:	55                   	push   %ebp
f01037ac:	89 e5                	mov    %esp,%ebp
f01037ae:	83 ec 18             	sub    $0x18,%esp
f01037b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
f01037b8:	ff 75 0c             	push   0xc(%ebp)
f01037bb:	ff 75 08             	push   0x8(%ebp)
f01037be:	8d 45 f4             	lea    -0xc(%ebp),%eax
f01037c1:	50                   	push   %eax
f01037c2:	68 8e 37 10 f0       	push   $0xf010378e
f01037c7:	e8 b3 19 00 00       	call   f010517f <vprintfmt>
f01037cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
f01037cf:	c9                   	leave
f01037d0:	c3                   	ret

f01037d1 <cprintf>:
f01037d1:	55                   	push   %ebp
f01037d2:	89 e5                	mov    %esp,%ebp
f01037d4:	83 ec 10             	sub    $0x10,%esp
f01037d7:	8d 45 0c             	lea    0xc(%ebp),%eax
f01037da:	50                   	push   %eax
f01037db:	ff 75 08             	push   0x8(%ebp)
f01037de:	e8 c8 ff ff ff       	call   f01037ab <vcprintf>
f01037e3:	c9                   	leave
f01037e4:	c3                   	ret

f01037e5 <lidt>:
f01037e5:	0f 01 18             	lidtl  (%eax)
f01037e8:	c3                   	ret

f01037e9 <ltr>:
f01037e9:	0f 00 d8             	ltr    %eax
f01037ec:	c3                   	ret

f01037ed <rcr2>:
f01037ed:	0f 20 d0             	mov    %cr2,%eax
f01037f0:	c3                   	ret

f01037f1 <read_eflags>:
f01037f1:	9c                   	pushf
f01037f2:	58                   	pop    %eax
f01037f3:	c3                   	ret

f01037f4 <xchg>:
f01037f4:	89 c1                	mov    %eax,%ecx
f01037f6:	89 d0                	mov    %edx,%eax
f01037f8:	f0 87 01             	lock xchg %eax,(%ecx)
f01037fb:	c3                   	ret

f01037fc <trapname>:
f01037fc:	83 f8 13             	cmp    $0x13,%eax
f01037ff:	76 20                	jbe    f0103821 <trapname+0x25>
f0103801:	ba ea 77 10 f0       	mov    $0xf01077ea,%edx
f0103806:	83 f8 30             	cmp    $0x30,%eax
f0103809:	74 13                	je     f010381e <trapname+0x22>
f010380b:	83 e8 20             	sub    $0x20,%eax
f010380e:	83 f8 10             	cmp    $0x10,%eax
f0103811:	ba f6 77 10 f0       	mov    $0xf01077f6,%edx
f0103816:	b8 09 78 10 f0       	mov    $0xf0107809,%eax
f010381b:	0f 43 d0             	cmovae %eax,%edx
f010381e:	89 d0                	mov    %edx,%eax
f0103820:	c3                   	ret
f0103821:	8b 14 85 80 7f 10 f0 	mov    -0xfef8080(,%eax,4),%edx
f0103828:	eb f4                	jmp    f010381e <trapname+0x22>

f010382a <lock_kernel>:
f010382a:	55                   	push   %ebp
f010382b:	89 e5                	mov    %esp,%ebp
f010382d:	83 ec 14             	sub    $0x14,%esp
f0103830:	68 c0 23 11 f0       	push   $0xf01123c0
f0103835:	e8 c2 28 00 00       	call   f01060fc <spin_lock>
f010383a:	83 c4 10             	add    $0x10,%esp
f010383d:	c9                   	leave
f010383e:	c3                   	ret

f010383f <trap_init_percpu>:
f010383f:	55                   	push   %ebp
f0103840:	89 e5                	mov    %esp,%ebp
f0103842:	57                   	push   %edi
f0103843:	56                   	push   %esi
f0103844:	53                   	push   %ebx
f0103845:	83 ec 0c             	sub    $0xc,%esp
f0103848:	e8 b7 25 00 00       	call   f0105e04 <cpunum>
f010384d:	6b f0 74             	imul   $0x74,%eax,%esi
f0103850:	8d 9e 2c 20 1d f0    	lea    -0xfe2dfd4(%esi),%ebx
f0103856:	e8 a9 25 00 00       	call   f0105e04 <cpunum>
f010385b:	6b c0 74             	imul   $0x74,%eax,%eax
f010385e:	0f b6 90 20 20 1d f0 	movzbl -0xfe2dfe0(%eax),%edx
f0103865:	0f b6 c2             	movzbl %dl,%eax
f0103868:	89 c7                	mov    %eax,%edi
f010386a:	c1 e7 10             	shl    $0x10,%edi
f010386d:	b9 00 00 00 f0       	mov    $0xf0000000,%ecx
f0103872:	29 f9                	sub    %edi,%ecx
f0103874:	89 8e 30 20 1d f0    	mov    %ecx,-0xfe2dfd0(%esi)
f010387a:	66 c7 86 34 20 1d f0 	movw   $0x10,-0xfe2dfcc(%esi)
f0103881:	10 00 
f0103883:	66 c7 86 92 20 1d f0 	movw   $0x68,-0xfe2df6e(%esi)
f010388a:	68 00 
f010388c:	83 c0 05             	add    $0x5,%eax
f010388f:	66 c7 04 c5 40 23 11 	movw   $0x67,-0xfeedcc0(,%eax,8)
f0103896:	f0 67 00 
f0103899:	66 89 1c c5 42 23 11 	mov    %bx,-0xfeedcbe(,%eax,8)
f01038a0:	f0 
f01038a1:	89 d9                	mov    %ebx,%ecx
f01038a3:	c1 e9 10             	shr    $0x10,%ecx
f01038a6:	88 0c c5 44 23 11 f0 	mov    %cl,-0xfeedcbc(,%eax,8)
f01038ad:	c6 04 c5 46 23 11 f0 	movb   $0x40,-0xfeedcba(,%eax,8)
f01038b4:	40 
f01038b5:	c1 eb 18             	shr    $0x18,%ebx
f01038b8:	88 1c c5 47 23 11 f0 	mov    %bl,-0xfeedcb9(,%eax,8)
f01038bf:	c6 04 c5 45 23 11 f0 	movb   $0x89,-0xfeedcbb(,%eax,8)
f01038c6:	89 
f01038c7:	0f b6 d2             	movzbl %dl,%edx
f01038ca:	8d 04 d5 28 00 00 00 	lea    0x28(,%edx,8),%eax
f01038d1:	e8 13 ff ff ff       	call   f01037e9 <ltr>
f01038d6:	b8 ac 23 11 f0       	mov    $0xf01123ac,%eax
f01038db:	e8 05 ff ff ff       	call   f01037e5 <lidt>
f01038e0:	83 c4 0c             	add    $0xc,%esp
f01038e3:	5b                   	pop    %ebx
f01038e4:	5e                   	pop    %esi
f01038e5:	5f                   	pop    %edi
f01038e6:	5d                   	pop    %ebp
f01038e7:	c3                   	ret

f01038e8 <trap_init>:
f01038e8:	55                   	push   %ebp
f01038e9:	89 e5                	mov    %esp,%ebp
f01038eb:	83 ec 08             	sub    $0x8,%esp
f01038ee:	b8 76 42 10 f0       	mov    $0xf0104276,%eax
f01038f3:	66 a3 80 12 19 f0    	mov    %ax,0xf0191280
f01038f9:	66 c7 05 82 12 19 f0 	movw   $0x8,0xf0191282
f0103900:	08 00 
f0103902:	c6 05 84 12 19 f0 00 	movb   $0x0,0xf0191284
f0103909:	c6 05 85 12 19 f0 8e 	movb   $0x8e,0xf0191285
f0103910:	c1 e8 10             	shr    $0x10,%eax
f0103913:	66 a3 86 12 19 f0    	mov    %ax,0xf0191286
f0103919:	b8 7c 42 10 f0       	mov    $0xf010427c,%eax
f010391e:	66 a3 88 12 19 f0    	mov    %ax,0xf0191288
f0103924:	66 c7 05 8a 12 19 f0 	movw   $0x8,0xf019128a
f010392b:	08 00 
f010392d:	c6 05 8c 12 19 f0 00 	movb   $0x0,0xf019128c
f0103934:	c6 05 8d 12 19 f0 8e 	movb   $0x8e,0xf019128d
f010393b:	c1 e8 10             	shr    $0x10,%eax
f010393e:	66 a3 8e 12 19 f0    	mov    %ax,0xf019128e
f0103944:	b8 82 42 10 f0       	mov    $0xf0104282,%eax
f0103949:	66 a3 90 12 19 f0    	mov    %ax,0xf0191290
f010394f:	66 c7 05 92 12 19 f0 	movw   $0x8,0xf0191292
f0103956:	08 00 
f0103958:	c6 05 94 12 19 f0 00 	movb   $0x0,0xf0191294
f010395f:	c6 05 95 12 19 f0 8e 	movb   $0x8e,0xf0191295
f0103966:	c1 e8 10             	shr    $0x10,%eax
f0103969:	66 a3 96 12 19 f0    	mov    %ax,0xf0191296
f010396f:	b8 88 42 10 f0       	mov    $0xf0104288,%eax
f0103974:	66 a3 98 12 19 f0    	mov    %ax,0xf0191298
f010397a:	66 c7 05 9a 12 19 f0 	movw   $0x8,0xf019129a
f0103981:	08 00 
f0103983:	c6 05 9c 12 19 f0 00 	movb   $0x0,0xf019129c
f010398a:	c6 05 9d 12 19 f0 ee 	movb   $0xee,0xf019129d
f0103991:	c1 e8 10             	shr    $0x10,%eax
f0103994:	66 a3 9e 12 19 f0    	mov    %ax,0xf019129e
f010399a:	b8 8e 42 10 f0       	mov    $0xf010428e,%eax
f010399f:	66 a3 a0 12 19 f0    	mov    %ax,0xf01912a0
f01039a5:	66 c7 05 a2 12 19 f0 	movw   $0x8,0xf01912a2
f01039ac:	08 00 
f01039ae:	c6 05 a4 12 19 f0 00 	movb   $0x0,0xf01912a4
f01039b5:	c6 05 a5 12 19 f0 8e 	movb   $0x8e,0xf01912a5
f01039bc:	c1 e8 10             	shr    $0x10,%eax
f01039bf:	66 a3 a6 12 19 f0    	mov    %ax,0xf01912a6
f01039c5:	b8 94 42 10 f0       	mov    $0xf0104294,%eax
f01039ca:	66 a3 a8 12 19 f0    	mov    %ax,0xf01912a8
f01039d0:	66 c7 05 aa 12 19 f0 	movw   $0x8,0xf01912aa
f01039d7:	08 00 
f01039d9:	c6 05 ac 12 19 f0 00 	movb   $0x0,0xf01912ac
f01039e0:	c6 05 ad 12 19 f0 8e 	movb   $0x8e,0xf01912ad
f01039e7:	c1 e8 10             	shr    $0x10,%eax
f01039ea:	66 a3 ae 12 19 f0    	mov    %ax,0xf01912ae
f01039f0:	b8 9a 42 10 f0       	mov    $0xf010429a,%eax
f01039f5:	66 a3 b0 12 19 f0    	mov    %ax,0xf01912b0
f01039fb:	66 c7 05 b2 12 19 f0 	movw   $0x8,0xf01912b2
f0103a02:	08 00 
f0103a04:	c6 05 b4 12 19 f0 00 	movb   $0x0,0xf01912b4
f0103a0b:	c6 05 b5 12 19 f0 8e 	movb   $0x8e,0xf01912b5
f0103a12:	c1 e8 10             	shr    $0x10,%eax
f0103a15:	66 a3 b6 12 19 f0    	mov    %ax,0xf01912b6
f0103a1b:	b8 a0 42 10 f0       	mov    $0xf01042a0,%eax
f0103a20:	66 a3 b8 12 19 f0    	mov    %ax,0xf01912b8
f0103a26:	66 c7 05 ba 12 19 f0 	movw   $0x8,0xf01912ba
f0103a2d:	08 00 
f0103a2f:	c6 05 bc 12 19 f0 00 	movb   $0x0,0xf01912bc
f0103a36:	c6 05 bd 12 19 f0 8e 	movb   $0x8e,0xf01912bd
f0103a3d:	c1 e8 10             	shr    $0x10,%eax
f0103a40:	66 a3 be 12 19 f0    	mov    %ax,0xf01912be
f0103a46:	b8 a6 42 10 f0       	mov    $0xf01042a6,%eax
f0103a4b:	66 a3 c0 12 19 f0    	mov    %ax,0xf01912c0
f0103a51:	66 c7 05 c2 12 19 f0 	movw   $0x8,0xf01912c2
f0103a58:	08 00 
f0103a5a:	c6 05 c4 12 19 f0 00 	movb   $0x0,0xf01912c4
f0103a61:	c6 05 c5 12 19 f0 8e 	movb   $0x8e,0xf01912c5
f0103a68:	c1 e8 10             	shr    $0x10,%eax
f0103a6b:	66 a3 c6 12 19 f0    	mov    %ax,0xf01912c6
f0103a71:	b8 b0 42 10 f0       	mov    $0xf01042b0,%eax
f0103a76:	66 a3 d0 12 19 f0    	mov    %ax,0xf01912d0
f0103a7c:	66 c7 05 d2 12 19 f0 	movw   $0x8,0xf01912d2
f0103a83:	08 00 
f0103a85:	c6 05 d4 12 19 f0 00 	movb   $0x0,0xf01912d4
f0103a8c:	c6 05 d5 12 19 f0 8e 	movb   $0x8e,0xf01912d5
f0103a93:	c1 e8 10             	shr    $0x10,%eax
f0103a96:	66 a3 d6 12 19 f0    	mov    %ax,0xf01912d6
f0103a9c:	b8 b4 42 10 f0       	mov    $0xf01042b4,%eax
f0103aa1:	66 a3 d8 12 19 f0    	mov    %ax,0xf01912d8
f0103aa7:	66 c7 05 da 12 19 f0 	movw   $0x8,0xf01912da
f0103aae:	08 00 
f0103ab0:	c6 05 dc 12 19 f0 00 	movb   $0x0,0xf01912dc
f0103ab7:	c6 05 dd 12 19 f0 8e 	movb   $0x8e,0xf01912dd
f0103abe:	c1 e8 10             	shr    $0x10,%eax
f0103ac1:	66 a3 de 12 19 f0    	mov    %ax,0xf01912de
f0103ac7:	b8 b8 42 10 f0       	mov    $0xf01042b8,%eax
f0103acc:	66 a3 e0 12 19 f0    	mov    %ax,0xf01912e0
f0103ad2:	66 c7 05 e2 12 19 f0 	movw   $0x8,0xf01912e2
f0103ad9:	08 00 
f0103adb:	c6 05 e4 12 19 f0 00 	movb   $0x0,0xf01912e4
f0103ae2:	c6 05 e5 12 19 f0 8e 	movb   $0x8e,0xf01912e5
f0103ae9:	c1 e8 10             	shr    $0x10,%eax
f0103aec:	66 a3 e6 12 19 f0    	mov    %ax,0xf01912e6
f0103af2:	b8 bc 42 10 f0       	mov    $0xf01042bc,%eax
f0103af7:	66 a3 e8 12 19 f0    	mov    %ax,0xf01912e8
f0103afd:	66 c7 05 ea 12 19 f0 	movw   $0x8,0xf01912ea
f0103b04:	08 00 
f0103b06:	c6 05 ec 12 19 f0 00 	movb   $0x0,0xf01912ec
f0103b0d:	c6 05 ed 12 19 f0 8e 	movb   $0x8e,0xf01912ed
f0103b14:	c1 e8 10             	shr    $0x10,%eax
f0103b17:	66 a3 ee 12 19 f0    	mov    %ax,0xf01912ee
f0103b1d:	b8 c0 42 10 f0       	mov    $0xf01042c0,%eax
f0103b22:	66 a3 f0 12 19 f0    	mov    %ax,0xf01912f0
f0103b28:	66 c7 05 f2 12 19 f0 	movw   $0x8,0xf01912f2
f0103b2f:	08 00 
f0103b31:	c6 05 f4 12 19 f0 00 	movb   $0x0,0xf01912f4
f0103b38:	c6 05 f5 12 19 f0 8e 	movb   $0x8e,0xf01912f5
f0103b3f:	c1 e8 10             	shr    $0x10,%eax
f0103b42:	66 a3 f6 12 19 f0    	mov    %ax,0xf01912f6
f0103b48:	b8 ca 42 10 f0       	mov    $0xf01042ca,%eax
f0103b4d:	66 a3 00 13 19 f0    	mov    %ax,0xf0191300
f0103b53:	66 c7 05 02 13 19 f0 	movw   $0x8,0xf0191302
f0103b5a:	08 00 
f0103b5c:	c6 05 04 13 19 f0 00 	movb   $0x0,0xf0191304
f0103b63:	c6 05 05 13 19 f0 8e 	movb   $0x8e,0xf0191305
f0103b6a:	c1 e8 10             	shr    $0x10,%eax
f0103b6d:	66 a3 06 13 19 f0    	mov    %ax,0xf0191306
f0103b73:	b8 d0 42 10 f0       	mov    $0xf01042d0,%eax
f0103b78:	66 a3 08 13 19 f0    	mov    %ax,0xf0191308
f0103b7e:	66 c7 05 0a 13 19 f0 	movw   $0x8,0xf019130a
f0103b85:	08 00 
f0103b87:	c6 05 0c 13 19 f0 00 	movb   $0x0,0xf019130c
f0103b8e:	c6 05 0d 13 19 f0 8e 	movb   $0x8e,0xf019130d
f0103b95:	c1 e8 10             	shr    $0x10,%eax
f0103b98:	66 a3 0e 13 19 f0    	mov    %ax,0xf019130e
f0103b9e:	b8 d4 42 10 f0       	mov    $0xf01042d4,%eax
f0103ba3:	66 a3 10 13 19 f0    	mov    %ax,0xf0191310
f0103ba9:	66 c7 05 12 13 19 f0 	movw   $0x8,0xf0191312
f0103bb0:	08 00 
f0103bb2:	c6 05 14 13 19 f0 00 	movb   $0x0,0xf0191314
f0103bb9:	c6 05 15 13 19 f0 8e 	movb   $0x8e,0xf0191315
f0103bc0:	c1 e8 10             	shr    $0x10,%eax
f0103bc3:	66 a3 16 13 19 f0    	mov    %ax,0xf0191316
f0103bc9:	b8 da 42 10 f0       	mov    $0xf01042da,%eax
f0103bce:	66 a3 18 13 19 f0    	mov    %ax,0xf0191318
f0103bd4:	66 c7 05 1a 13 19 f0 	movw   $0x8,0xf019131a
f0103bdb:	08 00 
f0103bdd:	c6 05 1c 13 19 f0 00 	movb   $0x0,0xf019131c
f0103be4:	c6 05 1d 13 19 f0 8e 	movb   $0x8e,0xf019131d
f0103beb:	c1 e8 10             	shr    $0x10,%eax
f0103bee:	66 a3 1e 13 19 f0    	mov    %ax,0xf019131e
f0103bf4:	b8 e6 42 10 f0       	mov    $0xf01042e6,%eax
f0103bf9:	66 a3 00 14 19 f0    	mov    %ax,0xf0191400
f0103bff:	66 c7 05 02 14 19 f0 	movw   $0x8,0xf0191402
f0103c06:	08 00 
f0103c08:	c6 05 04 14 19 f0 00 	movb   $0x0,0xf0191404
f0103c0f:	c6 05 05 14 19 f0 ee 	movb   $0xee,0xf0191405
f0103c16:	c1 e8 10             	shr    $0x10,%eax
f0103c19:	66 a3 06 14 19 f0    	mov    %ax,0xf0191406
f0103c1f:	b8 e0 42 10 f0       	mov    $0xf01042e0,%eax
f0103c24:	66 a3 80 13 19 f0    	mov    %ax,0xf0191380
f0103c2a:	66 c7 05 82 13 19 f0 	movw   $0x8,0xf0191382
f0103c31:	08 00 
f0103c33:	c6 05 84 13 19 f0 00 	movb   $0x0,0xf0191384
f0103c3a:	c6 05 85 13 19 f0 8e 	movb   $0x8e,0xf0191385
f0103c41:	c1 e8 10             	shr    $0x10,%eax
f0103c44:	66 a3 86 13 19 f0    	mov    %ax,0xf0191386
f0103c4a:	e8 f0 fb ff ff       	call   f010383f <trap_init_percpu>
f0103c4f:	c9                   	leave
f0103c50:	c3                   	ret

f0103c51 <print_regs>:
f0103c51:	55                   	push   %ebp
f0103c52:	89 e5                	mov    %esp,%ebp
f0103c54:	53                   	push   %ebx
f0103c55:	83 ec 0c             	sub    $0xc,%esp
f0103c58:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0103c5b:	ff 33                	push   (%ebx)
f0103c5d:	68 18 78 10 f0       	push   $0xf0107818
f0103c62:	e8 6a fb ff ff       	call   f01037d1 <cprintf>
f0103c67:	83 c4 08             	add    $0x8,%esp
f0103c6a:	ff 73 04             	push   0x4(%ebx)
f0103c6d:	68 27 78 10 f0       	push   $0xf0107827
f0103c72:	e8 5a fb ff ff       	call   f01037d1 <cprintf>
f0103c77:	83 c4 08             	add    $0x8,%esp
f0103c7a:	ff 73 08             	push   0x8(%ebx)
f0103c7d:	68 36 78 10 f0       	push   $0xf0107836
f0103c82:	e8 4a fb ff ff       	call   f01037d1 <cprintf>
f0103c87:	83 c4 08             	add    $0x8,%esp
f0103c8a:	ff 73 0c             	push   0xc(%ebx)
f0103c8d:	68 45 78 10 f0       	push   $0xf0107845
f0103c92:	e8 3a fb ff ff       	call   f01037d1 <cprintf>
f0103c97:	83 c4 08             	add    $0x8,%esp
f0103c9a:	ff 73 10             	push   0x10(%ebx)
f0103c9d:	68 54 78 10 f0       	push   $0xf0107854
f0103ca2:	e8 2a fb ff ff       	call   f01037d1 <cprintf>
f0103ca7:	83 c4 08             	add    $0x8,%esp
f0103caa:	ff 73 14             	push   0x14(%ebx)
f0103cad:	68 63 78 10 f0       	push   $0xf0107863
f0103cb2:	e8 1a fb ff ff       	call   f01037d1 <cprintf>
f0103cb7:	83 c4 08             	add    $0x8,%esp
f0103cba:	ff 73 18             	push   0x18(%ebx)
f0103cbd:	68 72 78 10 f0       	push   $0xf0107872
f0103cc2:	e8 0a fb ff ff       	call   f01037d1 <cprintf>
f0103cc7:	83 c4 08             	add    $0x8,%esp
f0103cca:	ff 73 1c             	push   0x1c(%ebx)
f0103ccd:	68 81 78 10 f0       	push   $0xf0107881
f0103cd2:	e8 fa fa ff ff       	call   f01037d1 <cprintf>
f0103cd7:	83 c4 10             	add    $0x10,%esp
f0103cda:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0103cdd:	c9                   	leave
f0103cde:	c3                   	ret

f0103cdf <print_trapframe>:
f0103cdf:	55                   	push   %ebp
f0103ce0:	89 e5                	mov    %esp,%ebp
f0103ce2:	56                   	push   %esi
f0103ce3:	53                   	push   %ebx
f0103ce4:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0103ce7:	e8 18 21 00 00       	call   f0105e04 <cpunum>
f0103cec:	83 ec 04             	sub    $0x4,%esp
f0103cef:	50                   	push   %eax
f0103cf0:	53                   	push   %ebx
f0103cf1:	68 b7 78 10 f0       	push   $0xf01078b7
f0103cf6:	e8 d6 fa ff ff       	call   f01037d1 <cprintf>
f0103cfb:	89 1c 24             	mov    %ebx,(%esp)
f0103cfe:	e8 4e ff ff ff       	call   f0103c51 <print_regs>
f0103d03:	83 c4 08             	add    $0x8,%esp
f0103d06:	0f b7 43 20          	movzwl 0x20(%ebx),%eax
f0103d0a:	50                   	push   %eax
f0103d0b:	68 d5 78 10 f0       	push   $0xf01078d5
f0103d10:	e8 bc fa ff ff       	call   f01037d1 <cprintf>
f0103d15:	83 c4 08             	add    $0x8,%esp
f0103d18:	0f b7 43 24          	movzwl 0x24(%ebx),%eax
f0103d1c:	50                   	push   %eax
f0103d1d:	68 e8 78 10 f0       	push   $0xf01078e8
f0103d22:	e8 aa fa ff ff       	call   f01037d1 <cprintf>
f0103d27:	8b 73 28             	mov    0x28(%ebx),%esi
f0103d2a:	89 f0                	mov    %esi,%eax
f0103d2c:	e8 cb fa ff ff       	call   f01037fc <trapname>
f0103d31:	83 c4 0c             	add    $0xc,%esp
f0103d34:	50                   	push   %eax
f0103d35:	56                   	push   %esi
f0103d36:	68 fb 78 10 f0       	push   $0xf01078fb
f0103d3b:	e8 91 fa ff ff       	call   f01037d1 <cprintf>
f0103d40:	83 c4 10             	add    $0x10,%esp
f0103d43:	39 1d 80 1a 19 f0    	cmp    %ebx,0xf0191a80
f0103d49:	0f 84 9f 00 00 00    	je     f0103dee <print_trapframe+0x10f>
f0103d4f:	83 ec 08             	sub    $0x8,%esp
f0103d52:	ff 73 2c             	push   0x2c(%ebx)
f0103d55:	68 1c 79 10 f0       	push   $0xf010791c
f0103d5a:	e8 72 fa ff ff       	call   f01037d1 <cprintf>
f0103d5f:	83 c4 10             	add    $0x10,%esp
f0103d62:	83 7b 28 0e          	cmpl   $0xe,0x28(%ebx)
f0103d66:	0f 85 a7 00 00 00    	jne    f0103e13 <print_trapframe+0x134>
f0103d6c:	8b 43 2c             	mov    0x2c(%ebx),%eax
f0103d6f:	a8 01                	test   $0x1,%al
f0103d71:	b9 9b 78 10 f0       	mov    $0xf010789b,%ecx
f0103d76:	ba 90 78 10 f0       	mov    $0xf0107890,%edx
f0103d7b:	0f 45 ca             	cmovne %edx,%ecx
f0103d7e:	a8 02                	test   $0x2,%al
f0103d80:	ba ad 78 10 f0       	mov    $0xf01078ad,%edx
f0103d85:	be a7 78 10 f0       	mov    $0xf01078a7,%esi
f0103d8a:	0f 45 d6             	cmovne %esi,%edx
f0103d8d:	a8 04                	test   $0x4,%al
f0103d8f:	b8 e2 79 10 f0       	mov    $0xf01079e2,%eax
f0103d94:	be b2 78 10 f0       	mov    $0xf01078b2,%esi
f0103d99:	0f 45 c6             	cmovne %esi,%eax
f0103d9c:	51                   	push   %ecx
f0103d9d:	52                   	push   %edx
f0103d9e:	50                   	push   %eax
f0103d9f:	68 2a 79 10 f0       	push   $0xf010792a
f0103da4:	e8 28 fa ff ff       	call   f01037d1 <cprintf>
f0103da9:	83 c4 10             	add    $0x10,%esp
f0103dac:	83 ec 08             	sub    $0x8,%esp
f0103daf:	ff 73 30             	push   0x30(%ebx)
f0103db2:	68 39 79 10 f0       	push   $0xf0107939
f0103db7:	e8 15 fa ff ff       	call   f01037d1 <cprintf>
f0103dbc:	83 c4 08             	add    $0x8,%esp
f0103dbf:	0f b7 43 34          	movzwl 0x34(%ebx),%eax
f0103dc3:	50                   	push   %eax
f0103dc4:	68 48 79 10 f0       	push   $0xf0107948
f0103dc9:	e8 03 fa ff ff       	call   f01037d1 <cprintf>
f0103dce:	83 c4 08             	add    $0x8,%esp
f0103dd1:	ff 73 38             	push   0x38(%ebx)
f0103dd4:	68 5b 79 10 f0       	push   $0xf010795b
f0103dd9:	e8 f3 f9 ff ff       	call   f01037d1 <cprintf>
f0103dde:	83 c4 10             	add    $0x10,%esp
f0103de1:	f6 43 34 03          	testb  $0x3,0x34(%ebx)
f0103de5:	75 3e                	jne    f0103e25 <print_trapframe+0x146>
f0103de7:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0103dea:	5b                   	pop    %ebx
f0103deb:	5e                   	pop    %esi
f0103dec:	5d                   	pop    %ebp
f0103ded:	c3                   	ret
f0103dee:	83 7b 28 0e          	cmpl   $0xe,0x28(%ebx)
f0103df2:	0f 85 57 ff ff ff    	jne    f0103d4f <print_trapframe+0x70>
f0103df8:	e8 f0 f9 ff ff       	call   f01037ed <rcr2>
f0103dfd:	83 ec 08             	sub    $0x8,%esp
f0103e00:	50                   	push   %eax
f0103e01:	68 0d 79 10 f0       	push   $0xf010790d
f0103e06:	e8 c6 f9 ff ff       	call   f01037d1 <cprintf>
f0103e0b:	83 c4 10             	add    $0x10,%esp
f0103e0e:	e9 3c ff ff ff       	jmp    f0103d4f <print_trapframe+0x70>
f0103e13:	83 ec 0c             	sub    $0xc,%esp
f0103e16:	68 6d 77 10 f0       	push   $0xf010776d
f0103e1b:	e8 b1 f9 ff ff       	call   f01037d1 <cprintf>
f0103e20:	83 c4 10             	add    $0x10,%esp
f0103e23:	eb 87                	jmp    f0103dac <print_trapframe+0xcd>
f0103e25:	83 ec 08             	sub    $0x8,%esp
f0103e28:	ff 73 3c             	push   0x3c(%ebx)
f0103e2b:	68 6a 79 10 f0       	push   $0xf010796a
f0103e30:	e8 9c f9 ff ff       	call   f01037d1 <cprintf>
f0103e35:	83 c4 08             	add    $0x8,%esp
f0103e38:	0f b7 43 40          	movzwl 0x40(%ebx),%eax
f0103e3c:	50                   	push   %eax
f0103e3d:	68 79 79 10 f0       	push   $0xf0107979
f0103e42:	e8 8a f9 ff ff       	call   f01037d1 <cprintf>
f0103e47:	83 c4 10             	add    $0x10,%esp
f0103e4a:	eb 9b                	jmp    f0103de7 <print_trapframe+0x108>

f0103e4c <page_fault_handler>:
f0103e4c:	55                   	push   %ebp
f0103e4d:	89 e5                	mov    %esp,%ebp
f0103e4f:	57                   	push   %edi
f0103e50:	56                   	push   %esi
f0103e51:	53                   	push   %ebx
f0103e52:	83 ec 3c             	sub    $0x3c,%esp
f0103e55:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0103e58:	e8 90 f9 ff ff       	call   f01037ed <rcr2>
f0103e5d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0103e60:	f6 43 34 03          	testb  $0x3,0x34(%ebx)
f0103e64:	0f 84 1d 01 00 00    	je     f0103f87 <page_fault_handler+0x13b>
f0103e6a:	e8 95 1f 00 00       	call   f0105e04 <cpunum>
f0103e6f:	6b c0 74             	imul   $0x74,%eax,%eax
f0103e72:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0103e78:	83 78 64 00          	cmpl   $0x0,0x64(%eax)
f0103e7c:	0f 84 8d 01 00 00    	je     f010400f <page_fault_handler+0x1c3>
f0103e82:	e8 7d 1f 00 00       	call   f0105e04 <cpunum>
f0103e87:	6a 06                	push   $0x6
f0103e89:	68 00 10 00 00       	push   $0x1000
f0103e8e:	68 00 f0 bf ee       	push   $0xeebff000
f0103e93:	6b c0 74             	imul   $0x74,%eax,%eax
f0103e96:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0103e9c:	e8 0b ef ff ff       	call   f0102dac <user_mem_assert>
f0103ea1:	8b 7b 2c             	mov    0x2c(%ebx),%edi
f0103ea4:	8b 03                	mov    (%ebx),%eax
f0103ea6:	89 45 dc             	mov    %eax,-0x24(%ebp)
f0103ea9:	8b 43 04             	mov    0x4(%ebx),%eax
f0103eac:	89 45 d8             	mov    %eax,-0x28(%ebp)
f0103eaf:	8b 43 08             	mov    0x8(%ebx),%eax
f0103eb2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
f0103eb5:	8b 43 0c             	mov    0xc(%ebx),%eax
f0103eb8:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0103ebb:	8b 43 10             	mov    0x10(%ebx),%eax
f0103ebe:	89 45 cc             	mov    %eax,-0x34(%ebp)
f0103ec1:	8b 43 14             	mov    0x14(%ebx),%eax
f0103ec4:	89 45 c8             	mov    %eax,-0x38(%ebp)
f0103ec7:	8b 43 18             	mov    0x18(%ebx),%eax
f0103eca:	89 45 c4             	mov    %eax,-0x3c(%ebp)
f0103ecd:	8b 43 1c             	mov    0x1c(%ebx),%eax
f0103ed0:	89 45 c0             	mov    %eax,-0x40(%ebp)
f0103ed3:	8b 43 30             	mov    0x30(%ebx),%eax
f0103ed6:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0103ed9:	8b 73 38             	mov    0x38(%ebx),%esi
f0103edc:	8b 53 3c             	mov    0x3c(%ebx),%edx
f0103edf:	8d 82 00 10 40 11    	lea    0x11401000(%edx),%eax
f0103ee5:	83 c4 10             	add    $0x10,%esp
f0103ee8:	3d ff 0f 00 00       	cmp    $0xfff,%eax
f0103eed:	0f 86 ab 00 00 00    	jbe    f0103f9e <page_fault_handler+0x152>
f0103ef3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0103ef6:	a3 cb ff bf ee       	mov    %eax,0xeebfffcb
f0103efb:	89 3d cf ff bf ee    	mov    %edi,0xeebfffcf
f0103f01:	8b 45 dc             	mov    -0x24(%ebp),%eax
f0103f04:	a3 d3 ff bf ee       	mov    %eax,0xeebfffd3
f0103f09:	8b 45 d8             	mov    -0x28(%ebp),%eax
f0103f0c:	a3 d7 ff bf ee       	mov    %eax,0xeebfffd7
f0103f11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f0103f14:	a3 db ff bf ee       	mov    %eax,0xeebfffdb
f0103f19:	8b 45 d0             	mov    -0x30(%ebp),%eax
f0103f1c:	a3 df ff bf ee       	mov    %eax,0xeebfffdf
f0103f21:	8b 45 cc             	mov    -0x34(%ebp),%eax
f0103f24:	a3 e3 ff bf ee       	mov    %eax,0xeebfffe3
f0103f29:	8b 45 c8             	mov    -0x38(%ebp),%eax
f0103f2c:	a3 e7 ff bf ee       	mov    %eax,0xeebfffe7
f0103f31:	8b 45 c4             	mov    -0x3c(%ebp),%eax
f0103f34:	a3 eb ff bf ee       	mov    %eax,0xeebfffeb
f0103f39:	8b 45 c0             	mov    -0x40(%ebp),%eax
f0103f3c:	a3 ef ff bf ee       	mov    %eax,0xeebfffef
f0103f41:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0103f44:	a3 f3 ff bf ee       	mov    %eax,0xeebffff3
f0103f49:	89 35 f7 ff bf ee    	mov    %esi,0xeebffff7
f0103f4f:	89 15 fb ff bf ee    	mov    %edx,0xeebffffb
f0103f55:	b8 cb ff bf ee       	mov    $0xeebfffcb,%eax
f0103f5a:	89 43 3c             	mov    %eax,0x3c(%ebx)
f0103f5d:	e8 a2 1e 00 00       	call   f0105e04 <cpunum>
f0103f62:	6b c0 74             	imul   $0x74,%eax,%eax
f0103f65:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0103f6b:	8b 40 64             	mov    0x64(%eax),%eax
f0103f6e:	89 43 30             	mov    %eax,0x30(%ebx)
f0103f71:	e8 8e 1e 00 00       	call   f0105e04 <cpunum>
f0103f76:	83 ec 0c             	sub    $0xc,%esp
f0103f79:	6b c0 74             	imul   $0x74,%eax,%eax
f0103f7c:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0103f82:	e8 6f f5 ff ff       	call   f01034f6 <env_run>
f0103f87:	83 ec 04             	sub    $0x4,%esp
f0103f8a:	68 8c 79 10 f0       	push   $0xf010798c
f0103f8f:	68 3a 01 00 00       	push   $0x13a
f0103f94:	68 a7 79 10 f0       	push   $0xf01079a7
f0103f99:	e8 cc c0 ff ff       	call   f010006a <_panic>
f0103f9e:	c7 42 fc 00 00 00 00 	movl   $0x0,-0x4(%edx)
f0103fa5:	8d 42 c8             	lea    -0x38(%edx),%eax
f0103fa8:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0103fab:	89 4a c8             	mov    %ecx,-0x38(%edx)
f0103fae:	89 78 04             	mov    %edi,0x4(%eax)
f0103fb1:	8b 7d dc             	mov    -0x24(%ebp),%edi
f0103fb4:	89 78 08             	mov    %edi,0x8(%eax)
f0103fb7:	8b 4d d8             	mov    -0x28(%ebp),%ecx
f0103fba:	89 48 0c             	mov    %ecx,0xc(%eax)
f0103fbd:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
f0103fc0:	89 48 10             	mov    %ecx,0x10(%eax)
f0103fc3:	8b 7d d0             	mov    -0x30(%ebp),%edi
f0103fc6:	89 78 14             	mov    %edi,0x14(%eax)
f0103fc9:	8b 4d cc             	mov    -0x34(%ebp),%ecx
f0103fcc:	89 48 18             	mov    %ecx,0x18(%eax)
f0103fcf:	8b 7d c8             	mov    -0x38(%ebp),%edi
f0103fd2:	89 78 1c             	mov    %edi,0x1c(%eax)
f0103fd5:	8b 4d c4             	mov    -0x3c(%ebp),%ecx
f0103fd8:	89 48 20             	mov    %ecx,0x20(%eax)
f0103fdb:	8b 7d c0             	mov    -0x40(%ebp),%edi
f0103fde:	89 78 24             	mov    %edi,0x24(%eax)
f0103fe1:	8b 4d e0             	mov    -0x20(%ebp),%ecx
f0103fe4:	89 48 28             	mov    %ecx,0x28(%eax)
f0103fe7:	89 70 2c             	mov    %esi,0x2c(%eax)
f0103fea:	89 50 30             	mov    %edx,0x30(%eax)
f0103fed:	3d ff ef bf ee       	cmp    $0xeebfefff,%eax
f0103ff2:	0f 87 62 ff ff ff    	ja     f0103f5a <page_fault_handler+0x10e>
f0103ff8:	83 ec 04             	sub    $0x4,%esp
f0103ffb:	68 14 71 10 f0       	push   $0xf0107114
f0104000:	68 75 01 00 00       	push   $0x175
f0104005:	68 a7 79 10 f0       	push   $0xf01079a7
f010400a:	e8 5b c0 ff ff       	call   f010006a <_panic>
f010400f:	8b 7b 30             	mov    0x30(%ebx),%edi
f0104012:	e8 ed 1d 00 00       	call   f0105e04 <cpunum>
f0104017:	57                   	push   %edi
f0104018:	ff 75 e4             	push   -0x1c(%ebp)
f010401b:	6b c0 74             	imul   $0x74,%eax,%eax
f010401e:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104024:	ff 70 48             	push   0x48(%eax)
f0104027:	68 44 71 10 f0       	push   $0xf0107144
f010402c:	e8 a0 f7 ff ff       	call   f01037d1 <cprintf>
f0104031:	89 1c 24             	mov    %ebx,(%esp)
f0104034:	e8 a6 fc ff ff       	call   f0103cdf <print_trapframe>
f0104039:	e8 c6 1d 00 00       	call   f0105e04 <cpunum>
f010403e:	83 c4 04             	add    $0x4,%esp
f0104041:	6b c0 74             	imul   $0x74,%eax,%eax
f0104044:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f010404a:	e8 24 f4 ff ff       	call   f0103473 <env_destroy>
f010404f:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0104052:	5b                   	pop    %ebx
f0104053:	5e                   	pop    %esi
f0104054:	5f                   	pop    %edi
f0104055:	5d                   	pop    %ebp
f0104056:	c3                   	ret

f0104057 <trap_dispatch>:
f0104057:	55                   	push   %ebp
f0104058:	89 e5                	mov    %esp,%ebp
f010405a:	53                   	push   %ebx
f010405b:	83 ec 04             	sub    $0x4,%esp
f010405e:	89 c3                	mov    %eax,%ebx
f0104060:	8b 40 28             	mov    0x28(%eax),%eax
f0104063:	83 f8 0e             	cmp    $0xe,%eax
f0104066:	74 1b                	je     f0104083 <trap_dispatch+0x2c>
f0104068:	83 f8 30             	cmp    $0x30,%eax
f010406b:	74 24                	je     f0104091 <trap_dispatch+0x3a>
f010406d:	83 f8 03             	cmp    $0x3,%eax
f0104070:	75 40                	jne    f01040b2 <trap_dispatch+0x5b>
f0104072:	83 ec 0c             	sub    $0xc,%esp
f0104075:	53                   	push   %ebx
f0104076:	e8 7f ca ff ff       	call   f0100afa <monitor>
f010407b:	83 c4 10             	add    $0x10,%esp
f010407e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0104081:	c9                   	leave
f0104082:	c3                   	ret
f0104083:	83 ec 0c             	sub    $0xc,%esp
f0104086:	53                   	push   %ebx
f0104087:	e8 c0 fd ff ff       	call   f0103e4c <page_fault_handler>
f010408c:	83 c4 10             	add    $0x10,%esp
f010408f:	eb ed                	jmp    f010407e <trap_dispatch+0x27>
f0104091:	83 ec 08             	sub    $0x8,%esp
f0104094:	ff 73 04             	push   0x4(%ebx)
f0104097:	ff 33                	push   (%ebx)
f0104099:	ff 73 10             	push   0x10(%ebx)
f010409c:	ff 73 18             	push   0x18(%ebx)
f010409f:	ff 73 14             	push   0x14(%ebx)
f01040a2:	ff 73 1c             	push   0x1c(%ebx)
f01040a5:	e8 bc 0a 00 00       	call   f0104b66 <syscall>
f01040aa:	89 43 1c             	mov    %eax,0x1c(%ebx)
f01040ad:	83 c4 20             	add    $0x20,%esp
f01040b0:	eb cc                	jmp    f010407e <trap_dispatch+0x27>
f01040b2:	83 f8 27             	cmp    $0x27,%eax
f01040b5:	74 33                	je     f01040ea <trap_dispatch+0x93>
f01040b7:	83 f8 20             	cmp    $0x20,%eax
f01040ba:	74 4b                	je     f0104107 <trap_dispatch+0xb0>
f01040bc:	83 ec 0c             	sub    $0xc,%esp
f01040bf:	53                   	push   %ebx
f01040c0:	e8 1a fc ff ff       	call   f0103cdf <print_trapframe>
f01040c5:	83 c4 10             	add    $0x10,%esp
f01040c8:	66 83 7b 34 08       	cmpw   $0x8,0x34(%ebx)
f01040cd:	74 42                	je     f0104111 <trap_dispatch+0xba>
f01040cf:	e8 30 1d 00 00       	call   f0105e04 <cpunum>
f01040d4:	83 ec 0c             	sub    $0xc,%esp
f01040d7:	6b c0 74             	imul   $0x74,%eax,%eax
f01040da:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f01040e0:	e8 8e f3 ff ff       	call   f0103473 <env_destroy>
f01040e5:	83 c4 10             	add    $0x10,%esp
f01040e8:	eb 94                	jmp    f010407e <trap_dispatch+0x27>
f01040ea:	83 ec 0c             	sub    $0xc,%esp
f01040ed:	68 b3 79 10 f0       	push   $0xf01079b3
f01040f2:	e8 da f6 ff ff       	call   f01037d1 <cprintf>
f01040f7:	89 1c 24             	mov    %ebx,(%esp)
f01040fa:	e8 e0 fb ff ff       	call   f0103cdf <print_trapframe>
f01040ff:	83 c4 10             	add    $0x10,%esp
f0104102:	e9 77 ff ff ff       	jmp    f010407e <trap_dispatch+0x27>
f0104107:	e8 3f 1e 00 00       	call   f0105f4b <lapic_eoi>
f010410c:	e8 6a 03 00 00       	call   f010447b <sched_yield>
f0104111:	83 ec 04             	sub    $0x4,%esp
f0104114:	68 d0 79 10 f0       	push   $0xf01079d0
f0104119:	68 ed 00 00 00       	push   $0xed
f010411e:	68 a7 79 10 f0       	push   $0xf01079a7
f0104123:	e8 42 bf ff ff       	call   f010006a <_panic>

f0104128 <trap>:
f0104128:	55                   	push   %ebp
f0104129:	89 e5                	mov    %esp,%ebp
f010412b:	57                   	push   %edi
f010412c:	56                   	push   %esi
f010412d:	8b 75 08             	mov    0x8(%ebp),%esi
f0104130:	fc                   	cld
f0104131:	83 3d 00 10 19 f0 00 	cmpl   $0x0,0xf0191000
f0104138:	74 01                	je     f010413b <trap+0x13>
f010413a:	f4                   	hlt
f010413b:	e8 c4 1c 00 00       	call   f0105e04 <cpunum>
f0104140:	6b c0 74             	imul   $0x74,%eax,%eax
f0104143:	05 24 20 1d f0       	add    $0xf01d2024,%eax
f0104148:	ba 01 00 00 00       	mov    $0x1,%edx
f010414d:	e8 a2 f6 ff ff       	call   f01037f4 <xchg>
f0104152:	83 f8 02             	cmp    $0x2,%eax
f0104155:	74 4f                	je     f01041a6 <trap+0x7e>
f0104157:	e8 95 f6 ff ff       	call   f01037f1 <read_eflags>
f010415c:	f6 c4 02             	test   $0x2,%ah
f010415f:	75 4c                	jne    f01041ad <trap+0x85>
f0104161:	0f b7 46 34          	movzwl 0x34(%esi),%eax
f0104165:	f7 d0                	not    %eax
f0104167:	a8 03                	test   $0x3,%al
f0104169:	74 5b                	je     f01041c6 <trap+0x9e>
f010416b:	89 35 80 1a 19 f0    	mov    %esi,0xf0191a80
f0104171:	89 f0                	mov    %esi,%eax
f0104173:	e8 df fe ff ff       	call   f0104057 <trap_dispatch>
f0104178:	e8 87 1c 00 00       	call   f0105e04 <cpunum>
f010417d:	6b c0 74             	imul   $0x74,%eax,%eax
f0104180:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f0104187:	74 18                	je     f01041a1 <trap+0x79>
f0104189:	e8 76 1c 00 00       	call   f0105e04 <cpunum>
f010418e:	6b c0 74             	imul   $0x74,%eax,%eax
f0104191:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104197:	83 78 54 03          	cmpl   $0x3,0x54(%eax)
f010419b:	0f 84 bf 00 00 00    	je     f0104260 <trap+0x138>
f01041a1:	e8 d5 02 00 00       	call   f010447b <sched_yield>
f01041a6:	e8 7f f6 ff ff       	call   f010382a <lock_kernel>
f01041ab:	eb aa                	jmp    f0104157 <trap+0x2f>
f01041ad:	68 e9 79 10 f0       	push   $0xf01079e9
f01041b2:	68 b0 74 10 f0       	push   $0xf01074b0
f01041b7:	68 07 01 00 00       	push   $0x107
f01041bc:	68 a7 79 10 f0       	push   $0xf01079a7
f01041c1:	e8 a4 be ff ff       	call   f010006a <_panic>
f01041c6:	e8 5f f6 ff ff       	call   f010382a <lock_kernel>
f01041cb:	e8 34 1c 00 00       	call   f0105e04 <cpunum>
f01041d0:	6b c0 74             	imul   $0x74,%eax,%eax
f01041d3:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f01041da:	74 3e                	je     f010421a <trap+0xf2>
f01041dc:	e8 23 1c 00 00       	call   f0105e04 <cpunum>
f01041e1:	6b c0 74             	imul   $0x74,%eax,%eax
f01041e4:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01041ea:	83 78 54 01          	cmpl   $0x1,0x54(%eax)
f01041ee:	74 43                	je     f0104233 <trap+0x10b>
f01041f0:	e8 0f 1c 00 00       	call   f0105e04 <cpunum>
f01041f5:	6b c0 74             	imul   $0x74,%eax,%eax
f01041f8:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01041fe:	b9 11 00 00 00       	mov    $0x11,%ecx
f0104203:	89 c7                	mov    %eax,%edi
f0104205:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
f0104207:	e8 f8 1b 00 00       	call   f0105e04 <cpunum>
f010420c:	6b c0 74             	imul   $0x74,%eax,%eax
f010420f:	8b b0 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%esi
f0104215:	e9 51 ff ff ff       	jmp    f010416b <trap+0x43>
f010421a:	68 02 7a 10 f0       	push   $0xf0107a02
f010421f:	68 b0 74 10 f0       	push   $0xf01074b0
f0104224:	68 0e 01 00 00       	push   $0x10e
f0104229:	68 a7 79 10 f0       	push   $0xf01079a7
f010422e:	e8 37 be ff ff       	call   f010006a <_panic>
f0104233:	e8 cc 1b 00 00       	call   f0105e04 <cpunum>
f0104238:	83 ec 0c             	sub    $0xc,%esp
f010423b:	6b c0 74             	imul   $0x74,%eax,%eax
f010423e:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104244:	e8 d0 f0 ff ff       	call   f0103319 <env_free>
f0104249:	e8 b6 1b 00 00       	call   f0105e04 <cpunum>
f010424e:	6b c0 74             	imul   $0x74,%eax,%eax
f0104251:	c7 80 28 20 1d f0 00 	movl   $0x0,-0xfe2dfd8(%eax)
f0104258:	00 00 00 
f010425b:	e8 1b 02 00 00       	call   f010447b <sched_yield>
f0104260:	e8 9f 1b 00 00       	call   f0105e04 <cpunum>
f0104265:	83 ec 0c             	sub    $0xc,%esp
f0104268:	6b c0 74             	imul   $0x74,%eax,%eax
f010426b:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104271:	e8 80 f2 ff ff       	call   f01034f6 <env_run>

f0104276 <trap0>:
f0104276:	6a 00                	push   $0x0
f0104278:	6a 00                	push   $0x0
f010427a:	eb 70                	jmp    f01042ec <_alltraps>

f010427c <trap1>:
f010427c:	6a 00                	push   $0x0
f010427e:	6a 01                	push   $0x1
f0104280:	eb 6a                	jmp    f01042ec <_alltraps>

f0104282 <trap2>:
f0104282:	6a 00                	push   $0x0
f0104284:	6a 02                	push   $0x2
f0104286:	eb 64                	jmp    f01042ec <_alltraps>

f0104288 <trap3>:
f0104288:	6a 00                	push   $0x0
f010428a:	6a 03                	push   $0x3
f010428c:	eb 5e                	jmp    f01042ec <_alltraps>

f010428e <trap4>:
f010428e:	6a 00                	push   $0x0
f0104290:	6a 04                	push   $0x4
f0104292:	eb 58                	jmp    f01042ec <_alltraps>

f0104294 <trap5>:
f0104294:	6a 00                	push   $0x0
f0104296:	6a 05                	push   $0x5
f0104298:	eb 52                	jmp    f01042ec <_alltraps>

f010429a <trap6>:
f010429a:	6a 00                	push   $0x0
f010429c:	6a 06                	push   $0x6
f010429e:	eb 4c                	jmp    f01042ec <_alltraps>

f01042a0 <trap7>:
f01042a0:	6a 00                	push   $0x0
f01042a2:	6a 07                	push   $0x7
f01042a4:	eb 46                	jmp    f01042ec <_alltraps>

f01042a6 <trap8>:
f01042a6:	6a 08                	push   $0x8
f01042a8:	eb 42                	jmp    f01042ec <_alltraps>

f01042aa <trap9>:
f01042aa:	6a 00                	push   $0x0
f01042ac:	6a 09                	push   $0x9
f01042ae:	eb 3c                	jmp    f01042ec <_alltraps>

f01042b0 <trap10>:
f01042b0:	6a 0a                	push   $0xa
f01042b2:	eb 38                	jmp    f01042ec <_alltraps>

f01042b4 <trap11>:
f01042b4:	6a 0b                	push   $0xb
f01042b6:	eb 34                	jmp    f01042ec <_alltraps>

f01042b8 <trap12>:
f01042b8:	6a 0c                	push   $0xc
f01042ba:	eb 30                	jmp    f01042ec <_alltraps>

f01042bc <trap13>:
f01042bc:	6a 0d                	push   $0xd
f01042be:	eb 2c                	jmp    f01042ec <_alltraps>

f01042c0 <trap14>:
f01042c0:	6a 0e                	push   $0xe
f01042c2:	eb 28                	jmp    f01042ec <_alltraps>

f01042c4 <trap15>:
f01042c4:	6a 00                	push   $0x0
f01042c6:	6a 0f                	push   $0xf
f01042c8:	eb 22                	jmp    f01042ec <_alltraps>

f01042ca <trap16>:
f01042ca:	6a 00                	push   $0x0
f01042cc:	6a 10                	push   $0x10
f01042ce:	eb 1c                	jmp    f01042ec <_alltraps>

f01042d0 <trap17>:
f01042d0:	6a 11                	push   $0x11
f01042d2:	eb 18                	jmp    f01042ec <_alltraps>

f01042d4 <trap18>:
f01042d4:	6a 00                	push   $0x0
f01042d6:	6a 12                	push   $0x12
f01042d8:	eb 12                	jmp    f01042ec <_alltraps>

f01042da <trap19>:
f01042da:	6a 00                	push   $0x0
f01042dc:	6a 13                	push   $0x13
f01042de:	eb 0c                	jmp    f01042ec <_alltraps>

f01042e0 <trap32>:
f01042e0:	6a 00                	push   $0x0
f01042e2:	6a 20                	push   $0x20
f01042e4:	eb 06                	jmp    f01042ec <_alltraps>

f01042e6 <trap48>:
f01042e6:	6a 00                	push   $0x0
f01042e8:	6a 30                	push   $0x30
f01042ea:	eb 00                	jmp    f01042ec <_alltraps>

f01042ec <_alltraps>:
f01042ec:	1e                   	push   %ds
f01042ed:	06                   	push   %es
f01042ee:	60                   	pusha
f01042ef:	66 b8 10 00          	mov    $0x10,%ax
f01042f3:	8e d8                	mov    %eax,%ds
f01042f5:	8e c0                	mov    %eax,%es
f01042f7:	54                   	push   %esp
f01042f8:	e8 2b fe ff ff       	call   f0104128 <trap>
f01042fd:	83 c4 04             	add    $0x4,%esp

f0104300 <context_switch>:
f0104300:	8b 64 24 04          	mov    0x4(%esp),%esp
f0104304:	61                   	popa
f0104305:	07                   	pop    %es
f0104306:	1f                   	pop    %ds
f0104307:	83 c4 08             	add    $0x8,%esp
f010430a:	cf                   	iret

f010430b <spin>:
f010430b:	eb fe                	jmp    f010430b <spin>

f010430d <lcr3>:
f010430d:	0f 22 d8             	mov    %eax,%cr3
f0104310:	c3                   	ret

f0104311 <xchg>:
f0104311:	89 c1                	mov    %eax,%ecx
f0104313:	89 d0                	mov    %edx,%eax
f0104315:	f0 87 01             	lock xchg %eax,(%ecx)
f0104318:	c3                   	ret

f0104319 <_paddr>:
f0104319:	81 f9 ff ff ff ef    	cmp    $0xefffffff,%ecx
f010431f:	76 07                	jbe    f0104328 <_paddr+0xf>
f0104321:	8d 81 00 00 00 10    	lea    0x10000000(%ecx),%eax
f0104327:	c3                   	ret
f0104328:	55                   	push   %ebp
f0104329:	89 e5                	mov    %esp,%ebp
f010432b:	83 ec 08             	sub    $0x8,%esp
f010432e:	51                   	push   %ecx
f010432f:	68 30 65 10 f0       	push   $0xf0106530
f0104334:	52                   	push   %edx
f0104335:	50                   	push   %eax
f0104336:	e8 2f bd ff ff       	call   f010006a <_panic>

f010433b <unlock_kernel>:
f010433b:	55                   	push   %ebp
f010433c:	89 e5                	mov    %esp,%ebp
f010433e:	83 ec 14             	sub    $0x14,%esp
f0104341:	68 c0 23 11 f0       	push   $0xf01123c0
f0104346:	e8 13 1e 00 00       	call   f010615e <spin_unlock>
f010434b:	f3 90                	pause
f010434d:	83 c4 10             	add    $0x10,%esp
f0104350:	c9                   	leave
f0104351:	c3                   	ret

f0104352 <sched_halt>:
f0104352:	55                   	push   %ebp
f0104353:	89 e5                	mov    %esp,%ebp
f0104355:	53                   	push   %ebx
f0104356:	83 ec 04             	sub    $0x4,%esp
f0104359:	8b 0d 70 12 19 f0    	mov    0xf0191270,%ecx
f010435f:	ba 00 00 00 00       	mov    $0x0,%edx
f0104364:	89 d0                	mov    %edx,%eax
f0104366:	c1 e0 07             	shl    $0x7,%eax
f0104369:	8b 44 01 54          	mov    0x54(%ecx,%eax,1),%eax
f010436d:	83 e8 01             	sub    $0x1,%eax
f0104370:	83 f8 02             	cmp    $0x2,%eax
f0104373:	0f 86 98 00 00 00    	jbe    f0104411 <sched_halt+0xbf>
f0104379:	83 c2 01             	add    $0x1,%edx
f010437c:	81 fa 00 04 00 00    	cmp    $0x400,%edx
f0104382:	75 e0                	jne    f0104364 <sched_halt+0x12>
f0104384:	83 ec 0c             	sub    $0xc,%esp
f0104387:	68 68 71 10 f0       	push   $0xf0107168
f010438c:	e8 40 f4 ff ff       	call   f01037d1 <cprintf>
f0104391:	c7 04 24 61 7b 10 f0 	movl   $0xf0107b61,(%esp)
f0104398:	e8 34 f4 ff ff       	call   f01037d1 <cprintf>
f010439d:	83 c4 08             	add    $0x8,%esp
f01043a0:	ff 35 84 1a 19 f0    	push   0xf0191a84
f01043a6:	68 69 7b 10 f0       	push   $0xf0107b69
f01043ab:	e8 21 f4 ff ff       	call   f01037d1 <cprintf>
f01043b0:	c7 04 24 7e 7b 10 f0 	movl   $0xf0107b7e,(%esp)
f01043b7:	e8 15 f4 ff ff       	call   f01037d1 <cprintf>
f01043bc:	83 c4 10             	add    $0x10,%esp
f01043bf:	bb 00 00 00 00       	mov    $0x0,%ebx
f01043c4:	eb 0b                	jmp    f01043d1 <sched_halt+0x7f>
f01043c6:	83 eb 80             	sub    $0xffffff80,%ebx
f01043c9:	81 fb 00 00 02 00    	cmp    $0x20000,%ebx
f01043cf:	74 31                	je     f0104402 <sched_halt+0xb0>
f01043d1:	89 d8                	mov    %ebx,%eax
f01043d3:	03 05 70 12 19 f0    	add    0xf0191270,%eax
f01043d9:	8b 50 58             	mov    0x58(%eax),%edx
f01043dc:	85 d2                	test   %edx,%edx
f01043de:	74 e6                	je     f01043c6 <sched_halt+0x74>
f01043e0:	83 ec 04             	sub    $0x4,%esp
f01043e3:	52                   	push   %edx
f01043e4:	ff 70 48             	push   0x48(%eax)
f01043e7:	68 4c 7b 10 f0       	push   $0xf0107b4c
f01043ec:	e8 e0 f3 ff ff       	call   f01037d1 <cprintf>
f01043f1:	c7 04 24 6d 77 10 f0 	movl   $0xf010776d,(%esp)
f01043f8:	e8 d4 f3 ff ff       	call   f01037d1 <cprintf>
f01043fd:	83 c4 10             	add    $0x10,%esp
f0104400:	eb c4                	jmp    f01043c6 <sched_halt+0x74>
f0104402:	83 ec 0c             	sub    $0xc,%esp
f0104405:	6a 00                	push   $0x0
f0104407:	e8 ee c6 ff ff       	call   f0100afa <monitor>
f010440c:	83 c4 10             	add    $0x10,%esp
f010440f:	eb f1                	jmp    f0104402 <sched_halt+0xb0>
f0104411:	e8 ee 19 00 00       	call   f0105e04 <cpunum>
f0104416:	6b c0 74             	imul   $0x74,%eax,%eax
f0104419:	c7 80 28 20 1d f0 00 	movl   $0x0,-0xfe2dfd8(%eax)
f0104420:	00 00 00 
f0104423:	8b 0d 5c 12 19 f0    	mov    0xf019125c,%ecx
f0104429:	ba 90 00 00 00       	mov    $0x90,%edx
f010442e:	b8 89 7b 10 f0       	mov    $0xf0107b89,%eax
f0104433:	e8 e1 fe ff ff       	call   f0104319 <_paddr>
f0104438:	e8 d0 fe ff ff       	call   f010430d <lcr3>
f010443d:	e8 c2 19 00 00       	call   f0105e04 <cpunum>
f0104442:	6b c0 74             	imul   $0x74,%eax,%eax
f0104445:	05 24 20 1d f0       	add    $0xf01d2024,%eax
f010444a:	ba 02 00 00 00       	mov    $0x2,%edx
f010444f:	e8 bd fe ff ff       	call   f0104311 <xchg>
f0104454:	e8 e2 fe ff ff       	call   f010433b <unlock_kernel>
f0104459:	e8 a6 19 00 00       	call   f0105e04 <cpunum>
f010445e:	6b c0 74             	imul   $0x74,%eax,%eax
f0104461:	8b 80 30 20 1d f0    	mov    -0xfe2dfd0(%eax),%eax
f0104467:	bd 00 00 00 00       	mov    $0x0,%ebp
f010446c:	89 c4                	mov    %eax,%esp
f010446e:	6a 00                	push   $0x0
f0104470:	6a 00                	push   $0x0
f0104472:	fb                   	sti
f0104473:	f4                   	hlt
f0104474:	eb fd                	jmp    f0104473 <sched_halt+0x121>
f0104476:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0104479:	c9                   	leave
f010447a:	c3                   	ret

f010447b <sched_yield>:
f010447b:	55                   	push   %ebp
f010447c:	89 e5                	mov    %esp,%ebp
f010447e:	56                   	push   %esi
f010447f:	53                   	push   %ebx
f0104480:	83 05 84 1a 19 f0 01 	addl   $0x1,0xf0191a84
f0104487:	e8 78 19 00 00       	call   f0105e04 <cpunum>
f010448c:	6b c0 74             	imul   $0x74,%eax,%eax
f010448f:	b9 00 00 00 00       	mov    $0x0,%ecx
f0104494:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f010449b:	74 1a                	je     f01044b7 <sched_yield+0x3c>
f010449d:	e8 62 19 00 00       	call   f0105e04 <cpunum>
f01044a2:	6b c0 74             	imul   $0x74,%eax,%eax
f01044a5:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01044ab:	8b 48 48             	mov    0x48(%eax),%ecx
f01044ae:	81 e1 ff 03 00 00    	and    $0x3ff,%ecx
f01044b4:	83 c1 01             	add    $0x1,%ecx
f01044b7:	8b 1d 70 12 19 f0    	mov    0xf0191270,%ebx
f01044bd:	89 ca                	mov    %ecx,%edx
f01044bf:	81 c1 00 04 00 00    	add    $0x400,%ecx
f01044c5:	89 d6                	mov    %edx,%esi
f01044c7:	c1 fe 1f             	sar    $0x1f,%esi
f01044ca:	c1 ee 16             	shr    $0x16,%esi
f01044cd:	8d 04 32             	lea    (%edx,%esi,1),%eax
f01044d0:	25 ff 03 00 00       	and    $0x3ff,%eax
f01044d5:	29 f0                	sub    %esi,%eax
f01044d7:	c1 e0 07             	shl    $0x7,%eax
f01044da:	01 d8                	add    %ebx,%eax
f01044dc:	83 c2 01             	add    $0x1,%edx
f01044df:	83 78 54 02          	cmpl   $0x2,0x54(%eax)
f01044e3:	74 35                	je     f010451a <sched_yield+0x9f>
f01044e5:	39 ca                	cmp    %ecx,%edx
f01044e7:	75 dc                	jne    f01044c5 <sched_yield+0x4a>
f01044e9:	e8 16 19 00 00       	call   f0105e04 <cpunum>
f01044ee:	6b c0 74             	imul   $0x74,%eax,%eax
f01044f1:	83 b8 28 20 1d f0 00 	cmpl   $0x0,-0xfe2dfd8(%eax)
f01044f8:	74 14                	je     f010450e <sched_yield+0x93>
f01044fa:	e8 05 19 00 00       	call   f0105e04 <cpunum>
f01044ff:	6b c0 74             	imul   $0x74,%eax,%eax
f0104502:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104508:	83 78 54 03          	cmpl   $0x3,0x54(%eax)
f010450c:	74 15                	je     f0104523 <sched_yield+0xa8>
f010450e:	e8 3f fe ff ff       	call   f0104352 <sched_halt>
f0104513:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0104516:	5b                   	pop    %ebx
f0104517:	5e                   	pop    %esi
f0104518:	5d                   	pop    %ebp
f0104519:	c3                   	ret
f010451a:	83 ec 0c             	sub    $0xc,%esp
f010451d:	50                   	push   %eax
f010451e:	e8 d3 ef ff ff       	call   f01034f6 <env_run>
f0104523:	e8 dc 18 00 00       	call   f0105e04 <cpunum>
f0104528:	83 ec 0c             	sub    $0xc,%esp
f010452b:	6b c0 74             	imul   $0x74,%eax,%eax
f010452e:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104534:	e8 bd ef ff ff       	call   f01034f6 <env_run>

f0104539 <check_perm>:
f0104539:	89 c1                	mov    %eax,%ecx
f010453b:	81 e1 f8 f1 ff ff    	and    $0xfffff1f8,%ecx
f0104541:	75 2e                	jne    f0104571 <check_perm+0x38>
f0104543:	55                   	push   %ebp
f0104544:	89 e5                	mov    %esp,%ebp
f0104546:	53                   	push   %ebx
f0104547:	89 c3                	mov    %eax,%ebx
f0104549:	f7 d3                	not    %ebx
f010454b:	f6 c3 05             	test   $0x5,%bl
f010454e:	75 29                	jne    f0104579 <check_perm+0x40>
f0104550:	85 d2                	test   %edx,%edx
f0104552:	74 35                	je     f0104589 <check_perm+0x50>
f0104554:	8b 12                	mov    (%edx),%edx
f0104556:	85 d2                	test   %edx,%edx
f0104558:	74 05                	je     f010455f <check_perm+0x26>
f010455a:	f6 c2 01             	test   $0x1,%dl
f010455d:	74 21                	je     f0104580 <check_perm+0x47>
f010455f:	83 e0 02             	and    $0x2,%eax
f0104562:	74 23                	je     f0104587 <check_perm+0x4e>
f0104564:	f6 c2 02             	test   $0x2,%dl
f0104567:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f010456c:	0f 44 c8             	cmove  %eax,%ecx
f010456f:	eb 18                	jmp    f0104589 <check_perm+0x50>
f0104571:	b9 fd ff ff ff       	mov    $0xfffffffd,%ecx
f0104576:	89 c8                	mov    %ecx,%eax
f0104578:	c3                   	ret
f0104579:	b9 fd ff ff ff       	mov    $0xfffffffd,%ecx
f010457e:	eb 09                	jmp    f0104589 <check_perm+0x50>
f0104580:	b9 fd ff ff ff       	mov    $0xfffffffd,%ecx
f0104585:	eb 02                	jmp    f0104589 <check_perm+0x50>
f0104587:	89 c1                	mov    %eax,%ecx
f0104589:	89 c8                	mov    %ecx,%eax
f010458b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f010458e:	c9                   	leave
f010458f:	c3                   	ret

f0104590 <sys_env_set_status>:
f0104590:	55                   	push   %ebp
f0104591:	89 e5                	mov    %esp,%ebp
f0104593:	53                   	push   %ebx
f0104594:	83 ec 14             	sub    $0x14,%esp
f0104597:	89 d3                	mov    %edx,%ebx
f0104599:	8d 52 fe             	lea    -0x2(%edx),%edx
f010459c:	f7 c2 fd ff ff ff    	test   $0xfffffffd,%edx
f01045a2:	75 21                	jne    f01045c5 <sys_env_set_status+0x35>
f01045a4:	83 ec 04             	sub    $0x4,%esp
f01045a7:	6a 01                	push   $0x1
f01045a9:	8d 55 f4             	lea    -0xc(%ebp),%edx
f01045ac:	52                   	push   %edx
f01045ad:	50                   	push   %eax
f01045ae:	e8 04 eb ff ff       	call   f01030b7 <envid2env>
f01045b3:	83 c4 10             	add    $0x10,%esp
f01045b6:	85 c0                	test   %eax,%eax
f01045b8:	75 06                	jne    f01045c0 <sys_env_set_status+0x30>
f01045ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
f01045bd:	89 5a 54             	mov    %ebx,0x54(%edx)
f01045c0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01045c3:	c9                   	leave
f01045c4:	c3                   	ret
f01045c5:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01045ca:	eb f4                	jmp    f01045c0 <sys_env_set_status+0x30>

f01045cc <sys_getenvid>:
f01045cc:	55                   	push   %ebp
f01045cd:	89 e5                	mov    %esp,%ebp
f01045cf:	83 ec 08             	sub    $0x8,%esp
f01045d2:	e8 2d 18 00 00       	call   f0105e04 <cpunum>
f01045d7:	6b c0 74             	imul   $0x74,%eax,%eax
f01045da:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01045e0:	8b 40 48             	mov    0x48(%eax),%eax
f01045e3:	c9                   	leave
f01045e4:	c3                   	ret

f01045e5 <sys_env_set_pgfault_upcall>:
f01045e5:	55                   	push   %ebp
f01045e6:	89 e5                	mov    %esp,%ebp
f01045e8:	56                   	push   %esi
f01045e9:	53                   	push   %ebx
f01045ea:	83 ec 14             	sub    $0x14,%esp
f01045ed:	89 d6                	mov    %edx,%esi
f01045ef:	6a 01                	push   $0x1
f01045f1:	8d 55 f4             	lea    -0xc(%ebp),%edx
f01045f4:	52                   	push   %edx
f01045f5:	50                   	push   %eax
f01045f6:	e8 bc ea ff ff       	call   f01030b7 <envid2env>
f01045fb:	89 c3                	mov    %eax,%ebx
f01045fd:	83 c4 10             	add    $0x10,%esp
f0104600:	85 c0                	test   %eax,%eax
f0104602:	74 09                	je     f010460d <sys_env_set_pgfault_upcall+0x28>
f0104604:	89 d8                	mov    %ebx,%eax
f0104606:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0104609:	5b                   	pop    %ebx
f010460a:	5e                   	pop    %esi
f010460b:	5d                   	pop    %ebp
f010460c:	c3                   	ret
f010460d:	6a 05                	push   $0x5
f010460f:	68 00 10 00 00       	push   $0x1000
f0104614:	56                   	push   %esi
f0104615:	ff 75 f4             	push   -0xc(%ebp)
f0104618:	e8 8f e7 ff ff       	call   f0102dac <user_mem_assert>
f010461d:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104620:	89 70 64             	mov    %esi,0x64(%eax)
f0104623:	83 c4 10             	add    $0x10,%esp
f0104626:	eb dc                	jmp    f0104604 <sys_env_set_pgfault_upcall+0x1f>

f0104628 <sys_cputs>:
f0104628:	55                   	push   %ebp
f0104629:	89 e5                	mov    %esp,%ebp
f010462b:	56                   	push   %esi
f010462c:	53                   	push   %ebx
f010462d:	89 c6                	mov    %eax,%esi
f010462f:	89 d3                	mov    %edx,%ebx
f0104631:	e8 ce 17 00 00       	call   f0105e04 <cpunum>
f0104636:	6a 07                	push   $0x7
f0104638:	53                   	push   %ebx
f0104639:	56                   	push   %esi
f010463a:	6b c0 74             	imul   $0x74,%eax,%eax
f010463d:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104643:	e8 64 e7 ff ff       	call   f0102dac <user_mem_assert>
f0104648:	83 c4 0c             	add    $0xc,%esp
f010464b:	56                   	push   %esi
f010464c:	53                   	push   %ebx
f010464d:	68 96 7b 10 f0       	push   $0xf0107b96
f0104652:	e8 7a f1 ff ff       	call   f01037d1 <cprintf>
f0104657:	83 c4 10             	add    $0x10,%esp
f010465a:	8d 65 f8             	lea    -0x8(%ebp),%esp
f010465d:	5b                   	pop    %ebx
f010465e:	5e                   	pop    %esi
f010465f:	5d                   	pop    %ebp
f0104660:	c3                   	ret

f0104661 <sys_env_destroy>:
f0104661:	55                   	push   %ebp
f0104662:	89 e5                	mov    %esp,%ebp
f0104664:	53                   	push   %ebx
f0104665:	83 ec 18             	sub    $0x18,%esp
f0104668:	6a 01                	push   $0x1
f010466a:	8d 55 f4             	lea    -0xc(%ebp),%edx
f010466d:	52                   	push   %edx
f010466e:	50                   	push   %eax
f010466f:	e8 43 ea ff ff       	call   f01030b7 <envid2env>
f0104674:	83 c4 10             	add    $0x10,%esp
f0104677:	85 c0                	test   %eax,%eax
f0104679:	78 4b                	js     f01046c6 <sys_env_destroy+0x65>
f010467b:	e8 84 17 00 00       	call   f0105e04 <cpunum>
f0104680:	8b 55 f4             	mov    -0xc(%ebp),%edx
f0104683:	6b c0 74             	imul   $0x74,%eax,%eax
f0104686:	39 90 28 20 1d f0    	cmp    %edx,-0xfe2dfd8(%eax)
f010468c:	74 3d                	je     f01046cb <sys_env_destroy+0x6a>
f010468e:	8b 5a 48             	mov    0x48(%edx),%ebx
f0104691:	e8 6e 17 00 00       	call   f0105e04 <cpunum>
f0104696:	83 ec 04             	sub    $0x4,%esp
f0104699:	53                   	push   %ebx
f010469a:	6b c0 74             	imul   $0x74,%eax,%eax
f010469d:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01046a3:	ff 70 48             	push   0x48(%eax)
f01046a6:	68 b6 7b 10 f0       	push   $0xf0107bb6
f01046ab:	e8 21 f1 ff ff       	call   f01037d1 <cprintf>
f01046b0:	83 c4 10             	add    $0x10,%esp
f01046b3:	83 ec 0c             	sub    $0xc,%esp
f01046b6:	ff 75 f4             	push   -0xc(%ebp)
f01046b9:	e8 b5 ed ff ff       	call   f0103473 <env_destroy>
f01046be:	83 c4 10             	add    $0x10,%esp
f01046c1:	b8 00 00 00 00       	mov    $0x0,%eax
f01046c6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01046c9:	c9                   	leave
f01046ca:	c3                   	ret
f01046cb:	e8 34 17 00 00       	call   f0105e04 <cpunum>
f01046d0:	83 ec 08             	sub    $0x8,%esp
f01046d3:	6b c0 74             	imul   $0x74,%eax,%eax
f01046d6:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f01046dc:	ff 70 48             	push   0x48(%eax)
f01046df:	68 9b 7b 10 f0       	push   $0xf0107b9b
f01046e4:	e8 e8 f0 ff ff       	call   f01037d1 <cprintf>
f01046e9:	83 c4 10             	add    $0x10,%esp
f01046ec:	eb c5                	jmp    f01046b3 <sys_env_destroy+0x52>

f01046ee <sys_cgetc>:
f01046ee:	55                   	push   %ebp
f01046ef:	89 e5                	mov    %esp,%ebp
f01046f1:	83 ec 08             	sub    $0x8,%esp
f01046f4:	e8 6c c1 ff ff       	call   f0100865 <cons_getc>
f01046f9:	c9                   	leave
f01046fa:	c3                   	ret

f01046fb <sys_exofork>:
f01046fb:	55                   	push   %ebp
f01046fc:	89 e5                	mov    %esp,%ebp
f01046fe:	57                   	push   %edi
f01046ff:	56                   	push   %esi
f0104700:	83 ec 10             	sub    $0x10,%esp
f0104703:	e8 fc 16 00 00       	call   f0105e04 <cpunum>
f0104708:	83 ec 08             	sub    $0x8,%esp
f010470b:	6b c0 74             	imul   $0x74,%eax,%eax
f010470e:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104714:	ff 70 48             	push   0x48(%eax)
f0104717:	8d 45 f4             	lea    -0xc(%ebp),%eax
f010471a:	50                   	push   %eax
f010471b:	e8 ad ea ff ff       	call   f01031cd <env_alloc>
f0104720:	83 c4 10             	add    $0x10,%esp
f0104723:	85 c0                	test   %eax,%eax
f0104725:	74 07                	je     f010472e <sys_exofork+0x33>
f0104727:	8d 65 f8             	lea    -0x8(%ebp),%esp
f010472a:	5e                   	pop    %esi
f010472b:	5f                   	pop    %edi
f010472c:	5d                   	pop    %ebp
f010472d:	c3                   	ret
f010472e:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104731:	c7 40 54 04 00 00 00 	movl   $0x4,0x54(%eax)
f0104738:	e8 c7 16 00 00       	call   f0105e04 <cpunum>
f010473d:	6b c0 74             	imul   $0x74,%eax,%eax
f0104740:	8b b0 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%esi
f0104746:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104749:	b9 11 00 00 00       	mov    $0x11,%ecx
f010474e:	89 c7                	mov    %eax,%edi
f0104750:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
f0104752:	c7 40 1c 00 00 00 00 	movl   $0x0,0x1c(%eax)
f0104759:	8b 40 48             	mov    0x48(%eax),%eax
f010475c:	eb c9                	jmp    f0104727 <sys_exofork+0x2c>

f010475e <env_page_alloc>:
f010475e:	55                   	push   %ebp
f010475f:	89 e5                	mov    %esp,%ebp
f0104761:	57                   	push   %edi
f0104762:	56                   	push   %esi
f0104763:	53                   	push   %ebx
f0104764:	83 ec 0c             	sub    $0xc,%esp
f0104767:	89 c6                	mov    %eax,%esi
f0104769:	89 d7                	mov    %edx,%edi
f010476b:	89 cb                	mov    %ecx,%ebx
f010476d:	ba 00 00 00 00       	mov    $0x0,%edx
f0104772:	89 c8                	mov    %ecx,%eax
f0104774:	e8 c0 fd ff ff       	call   f0104539 <check_perm>
f0104779:	85 c0                	test   %eax,%eax
f010477b:	78 1f                	js     f010479c <env_page_alloc+0x3e>
f010477d:	83 ec 0c             	sub    $0xc,%esp
f0104780:	6a 01                	push   $0x1
f0104782:	e8 e6 cb ff ff       	call   f010136d <page_alloc>
f0104787:	83 c4 10             	add    $0x10,%esp
f010478a:	85 c0                	test   %eax,%eax
f010478c:	74 16                	je     f01047a4 <env_page_alloc+0x46>
f010478e:	53                   	push   %ebx
f010478f:	57                   	push   %edi
f0104790:	50                   	push   %eax
f0104791:	ff 76 60             	push   0x60(%esi)
f0104794:	e8 be d2 ff ff       	call   f0101a57 <page_insert>
f0104799:	83 c4 10             	add    $0x10,%esp
f010479c:	8d 65 f4             	lea    -0xc(%ebp),%esp
f010479f:	5b                   	pop    %ebx
f01047a0:	5e                   	pop    %esi
f01047a1:	5f                   	pop    %edi
f01047a2:	5d                   	pop    %ebp
f01047a3:	c3                   	ret
f01047a4:	b8 fc ff ff ff       	mov    $0xfffffffc,%eax
f01047a9:	eb f1                	jmp    f010479c <env_page_alloc+0x3e>

f01047ab <sys_page_alloc>:
f01047ab:	81 fa ff ff bf ee    	cmp    $0xeebfffff,%edx
f01047b1:	77 42                	ja     f01047f5 <sys_page_alloc+0x4a>
f01047b3:	55                   	push   %ebp
f01047b4:	89 e5                	mov    %esp,%ebp
f01047b6:	56                   	push   %esi
f01047b7:	53                   	push   %ebx
f01047b8:	83 ec 10             	sub    $0x10,%esp
f01047bb:	89 d3                	mov    %edx,%ebx
f01047bd:	89 ce                	mov    %ecx,%esi
f01047bf:	f7 c2 ff 0f 00 00    	test   $0xfff,%edx
f01047c5:	75 34                	jne    f01047fb <sys_page_alloc+0x50>
f01047c7:	83 ec 04             	sub    $0x4,%esp
f01047ca:	6a 01                	push   $0x1
f01047cc:	8d 55 f4             	lea    -0xc(%ebp),%edx
f01047cf:	52                   	push   %edx
f01047d0:	50                   	push   %eax
f01047d1:	e8 e1 e8 ff ff       	call   f01030b7 <envid2env>
f01047d6:	83 c4 10             	add    $0x10,%esp
f01047d9:	85 c0                	test   %eax,%eax
f01047db:	74 07                	je     f01047e4 <sys_page_alloc+0x39>
f01047dd:	8d 65 f8             	lea    -0x8(%ebp),%esp
f01047e0:	5b                   	pop    %ebx
f01047e1:	5e                   	pop    %esi
f01047e2:	5d                   	pop    %ebp
f01047e3:	c3                   	ret
f01047e4:	83 ce 05             	or     $0x5,%esi
f01047e7:	89 f1                	mov    %esi,%ecx
f01047e9:	89 da                	mov    %ebx,%edx
f01047eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
f01047ee:	e8 6b ff ff ff       	call   f010475e <env_page_alloc>
f01047f3:	eb e8                	jmp    f01047dd <sys_page_alloc+0x32>
f01047f5:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01047fa:	c3                   	ret
f01047fb:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104800:	eb db                	jmp    f01047dd <sys_page_alloc+0x32>

f0104802 <env_page_map>:
f0104802:	55                   	push   %ebp
f0104803:	89 e5                	mov    %esp,%ebp
f0104805:	56                   	push   %esi
f0104806:	53                   	push   %ebx
f0104807:	83 ec 14             	sub    $0x14,%esp
f010480a:	89 cb                	mov    %ecx,%ebx
f010480c:	8b 75 0c             	mov    0xc(%ebp),%esi
f010480f:	8d 4d f4             	lea    -0xc(%ebp),%ecx
f0104812:	51                   	push   %ecx
f0104813:	52                   	push   %edx
f0104814:	ff 70 60             	push   0x60(%eax)
f0104817:	e8 ab d0 ff ff       	call   f01018c7 <page_lookup>
f010481c:	83 c4 10             	add    $0x10,%esp
f010481f:	85 c0                	test   %eax,%eax
f0104821:	74 29                	je     f010484c <env_page_map+0x4a>
f0104823:	89 c2                	mov    %eax,%edx
f0104825:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104828:	8b 00                	mov    (%eax),%eax
f010482a:	83 e0 02             	and    $0x2,%eax
f010482d:	f7 d0                	not    %eax
f010482f:	21 f0                	and    %esi,%eax
f0104831:	a8 02                	test   $0x2,%al
f0104833:	75 1e                	jne    f0104853 <env_page_map+0x51>
f0104835:	56                   	push   %esi
f0104836:	ff 75 08             	push   0x8(%ebp)
f0104839:	52                   	push   %edx
f010483a:	ff 73 60             	push   0x60(%ebx)
f010483d:	e8 15 d2 ff ff       	call   f0101a57 <page_insert>
f0104842:	83 c4 10             	add    $0x10,%esp
f0104845:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0104848:	5b                   	pop    %ebx
f0104849:	5e                   	pop    %esi
f010484a:	5d                   	pop    %ebp
f010484b:	c3                   	ret
f010484c:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104851:	eb f2                	jmp    f0104845 <env_page_map+0x43>
f0104853:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104858:	eb eb                	jmp    f0104845 <env_page_map+0x43>

f010485a <sys_page_map>:
f010485a:	55                   	push   %ebp
f010485b:	89 e5                	mov    %esp,%ebp
f010485d:	57                   	push   %edi
f010485e:	56                   	push   %esi
f010485f:	53                   	push   %ebx
f0104860:	83 ec 1c             	sub    $0x1c,%esp
f0104863:	8b 7d 08             	mov    0x8(%ebp),%edi
f0104866:	81 fa ff ff bf ee    	cmp    $0xeebfffff,%edx
f010486c:	77 6d                	ja     f01048db <sys_page_map+0x81>
f010486e:	89 d3                	mov    %edx,%ebx
f0104870:	89 ce                	mov    %ecx,%esi
f0104872:	f7 c2 ff 0f 00 00    	test   $0xfff,%edx
f0104878:	75 68                	jne    f01048e2 <sys_page_map+0x88>
f010487a:	81 ff ff ff bf ee    	cmp    $0xeebfffff,%edi
f0104880:	77 67                	ja     f01048e9 <sys_page_map+0x8f>
f0104882:	f7 c7 ff 0f 00 00    	test   $0xfff,%edi
f0104888:	75 66                	jne    f01048f0 <sys_page_map+0x96>
f010488a:	83 ec 04             	sub    $0x4,%esp
f010488d:	6a 01                	push   $0x1
f010488f:	8d 55 e4             	lea    -0x1c(%ebp),%edx
f0104892:	52                   	push   %edx
f0104893:	50                   	push   %eax
f0104894:	e8 1e e8 ff ff       	call   f01030b7 <envid2env>
f0104899:	83 c4 10             	add    $0x10,%esp
f010489c:	85 c0                	test   %eax,%eax
f010489e:	74 08                	je     f01048a8 <sys_page_map+0x4e>
f01048a0:	8d 65 f4             	lea    -0xc(%ebp),%esp
f01048a3:	5b                   	pop    %ebx
f01048a4:	5e                   	pop    %esi
f01048a5:	5f                   	pop    %edi
f01048a6:	5d                   	pop    %ebp
f01048a7:	c3                   	ret
f01048a8:	83 ec 04             	sub    $0x4,%esp
f01048ab:	6a 01                	push   $0x1
f01048ad:	8d 45 e0             	lea    -0x20(%ebp),%eax
f01048b0:	50                   	push   %eax
f01048b1:	56                   	push   %esi
f01048b2:	e8 00 e8 ff ff       	call   f01030b7 <envid2env>
f01048b7:	83 c4 10             	add    $0x10,%esp
f01048ba:	85 c0                	test   %eax,%eax
f01048bc:	75 e2                	jne    f01048a0 <sys_page_map+0x46>
f01048be:	83 ec 08             	sub    $0x8,%esp
f01048c1:	8b 45 0c             	mov    0xc(%ebp),%eax
f01048c4:	83 c8 05             	or     $0x5,%eax
f01048c7:	50                   	push   %eax
f01048c8:	57                   	push   %edi
f01048c9:	8b 4d e0             	mov    -0x20(%ebp),%ecx
f01048cc:	89 da                	mov    %ebx,%edx
f01048ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f01048d1:	e8 2c ff ff ff       	call   f0104802 <env_page_map>
f01048d6:	83 c4 10             	add    $0x10,%esp
f01048d9:	eb c5                	jmp    f01048a0 <sys_page_map+0x46>
f01048db:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01048e0:	eb be                	jmp    f01048a0 <sys_page_map+0x46>
f01048e2:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01048e7:	eb b7                	jmp    f01048a0 <sys_page_map+0x46>
f01048e9:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01048ee:	eb b0                	jmp    f01048a0 <sys_page_map+0x46>
f01048f0:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f01048f5:	eb a9                	jmp    f01048a0 <sys_page_map+0x46>

f01048f7 <sys_ipc_try_send>:
f01048f7:	55                   	push   %ebp
f01048f8:	89 e5                	mov    %esp,%ebp
f01048fa:	57                   	push   %edi
f01048fb:	56                   	push   %esi
f01048fc:	53                   	push   %ebx
f01048fd:	83 ec 30             	sub    $0x30,%esp
f0104900:	89 d7                	mov    %edx,%edi
f0104902:	89 ce                	mov    %ecx,%esi
f0104904:	6a 00                	push   $0x0
f0104906:	8d 55 e4             	lea    -0x1c(%ebp),%edx
f0104909:	52                   	push   %edx
f010490a:	50                   	push   %eax
f010490b:	e8 a7 e7 ff ff       	call   f01030b7 <envid2env>
f0104910:	89 c3                	mov    %eax,%ebx
f0104912:	83 c4 10             	add    $0x10,%esp
f0104915:	85 c0                	test   %eax,%eax
f0104917:	0f 85 93 00 00 00    	jne    f01049b0 <sys_ipc_try_send+0xb9>
f010491d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0104920:	80 78 68 00          	cmpb   $0x0,0x68(%eax)
f0104924:	0f 84 90 00 00 00    	je     f01049ba <sys_ipc_try_send+0xc3>
f010492a:	81 fe ff ff bf ee    	cmp    $0xeebfffff,%esi
f0104930:	77 4b                	ja     f010497d <sys_ipc_try_send+0x86>
f0104932:	f7 c6 ff 0f 00 00    	test   $0xfff,%esi
f0104938:	0f 85 83 00 00 00    	jne    f01049c1 <sys_ipc_try_send+0xca>
f010493e:	e8 c1 14 00 00       	call   f0105e04 <cpunum>
f0104943:	83 ec 04             	sub    $0x4,%esp
f0104946:	8d 55 e0             	lea    -0x20(%ebp),%edx
f0104949:	52                   	push   %edx
f010494a:	56                   	push   %esi
f010494b:	6b c0 74             	imul   $0x74,%eax,%eax
f010494e:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104954:	ff 70 60             	push   0x60(%eax)
f0104957:	e8 6b cf ff ff       	call   f01018c7 <page_lookup>
f010495c:	8b 45 e0             	mov    -0x20(%ebp),%eax
f010495f:	8b 00                	mov    (%eax),%eax
f0104961:	83 c4 10             	add    $0x10,%esp
f0104964:	85 c0                	test   %eax,%eax
f0104966:	74 76                	je     f01049de <sys_ipc_try_send+0xe7>
f0104968:	a8 01                	test   $0x1,%al
f010496a:	74 5c                	je     f01049c8 <sys_ipc_try_send+0xd1>
f010496c:	f6 45 08 02          	testb  $0x2,0x8(%ebp)
f0104970:	74 72                	je     f01049e4 <sys_ipc_try_send+0xed>
f0104972:	a8 02                	test   $0x2,%al
f0104974:	75 6e                	jne    f01049e4 <sys_ipc_try_send+0xed>
f0104976:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
f010497b:	eb 33                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f010497d:	c7 40 78 00 00 00 00 	movl   $0x0,0x78(%eax)
f0104984:	e8 7b 14 00 00       	call   f0105e04 <cpunum>
f0104989:	8b 55 e4             	mov    -0x1c(%ebp),%edx
f010498c:	6b c0 74             	imul   $0x74,%eax,%eax
f010498f:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104995:	8b 40 48             	mov    0x48(%eax),%eax
f0104998:	89 42 74             	mov    %eax,0x74(%edx)
f010499b:	c6 42 68 00          	movb   $0x0,0x68(%edx)
f010499f:	89 7a 70             	mov    %edi,0x70(%edx)
f01049a2:	c7 42 1c 00 00 00 00 	movl   $0x0,0x1c(%edx)
f01049a9:	c7 42 54 02 00 00 00 	movl   $0x2,0x54(%edx)
f01049b0:	89 d8                	mov    %ebx,%eax
f01049b2:	8d 65 f4             	lea    -0xc(%ebp),%esp
f01049b5:	5b                   	pop    %ebx
f01049b6:	5e                   	pop    %esi
f01049b7:	5f                   	pop    %edi
f01049b8:	5d                   	pop    %ebp
f01049b9:	c3                   	ret
f01049ba:	bb f9 ff ff ff       	mov    $0xfffffff9,%ebx
f01049bf:	eb ef                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049c1:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
f01049c6:	eb e8                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049c8:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
f01049cd:	eb e1                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049cf:	89 c3                	mov    %eax,%ebx
f01049d1:	eb dd                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049d3:	89 c3                	mov    %eax,%ebx
f01049d5:	eb d9                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049d7:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
f01049dc:	eb d2                	jmp    f01049b0 <sys_ipc_try_send+0xb9>
f01049de:	f6 45 08 02          	testb  $0x2,0x8(%ebp)
f01049e2:	75 f3                	jne    f01049d7 <sys_ipc_try_send+0xe0>
f01049e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f01049e7:	8b 50 6c             	mov    0x6c(%eax),%edx
f01049ea:	85 d2                	test   %edx,%edx
f01049ec:	74 96                	je     f0104984 <sys_ipc_try_send+0x8d>
f01049ee:	8b 4d 08             	mov    0x8(%ebp),%ecx
f01049f1:	83 c9 05             	or     $0x5,%ecx
f01049f4:	89 4d d4             	mov    %ecx,-0x2c(%ebp)
f01049f7:	e8 62 fd ff ff       	call   f010475e <env_page_alloc>
f01049fc:	85 c0                	test   %eax,%eax
f01049fe:	78 cf                	js     f01049cf <sys_ipc_try_send+0xd8>
f0104a00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0104a03:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0104a06:	8b 50 6c             	mov    0x6c(%eax),%edx
f0104a09:	89 55 cc             	mov    %edx,-0x34(%ebp)
f0104a0c:	e8 f3 13 00 00       	call   f0105e04 <cpunum>
f0104a11:	6b c0 74             	imul   $0x74,%eax,%eax
f0104a14:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104a1a:	83 ec 08             	sub    $0x8,%esp
f0104a1d:	ff 75 d4             	push   -0x2c(%ebp)
f0104a20:	ff 75 cc             	push   -0x34(%ebp)
f0104a23:	8b 4d d0             	mov    -0x30(%ebp),%ecx
f0104a26:	89 f2                	mov    %esi,%edx
f0104a28:	e8 d5 fd ff ff       	call   f0104802 <env_page_map>
f0104a2d:	83 c4 10             	add    $0x10,%esp
f0104a30:	85 c0                	test   %eax,%eax
f0104a32:	78 9f                	js     f01049d3 <sys_ipc_try_send+0xdc>
f0104a34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0104a37:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
f0104a3a:	89 48 78             	mov    %ecx,0x78(%eax)
f0104a3d:	e9 42 ff ff ff       	jmp    f0104984 <sys_ipc_try_send+0x8d>

f0104a42 <sys_page_unmap>:
f0104a42:	55                   	push   %ebp
f0104a43:	89 e5                	mov    %esp,%ebp
f0104a45:	56                   	push   %esi
f0104a46:	53                   	push   %ebx
f0104a47:	83 ec 10             	sub    $0x10,%esp
f0104a4a:	81 fa ff ff bf ee    	cmp    $0xeebfffff,%edx
f0104a50:	77 3f                	ja     f0104a91 <sys_page_unmap+0x4f>
f0104a52:	89 d3                	mov    %edx,%ebx
f0104a54:	f7 c2 ff 0f 00 00    	test   $0xfff,%edx
f0104a5a:	75 3c                	jne    f0104a98 <sys_page_unmap+0x56>
f0104a5c:	83 ec 04             	sub    $0x4,%esp
f0104a5f:	6a 01                	push   $0x1
f0104a61:	8d 55 f4             	lea    -0xc(%ebp),%edx
f0104a64:	52                   	push   %edx
f0104a65:	50                   	push   %eax
f0104a66:	e8 4c e6 ff ff       	call   f01030b7 <envid2env>
f0104a6b:	89 c6                	mov    %eax,%esi
f0104a6d:	83 c4 10             	add    $0x10,%esp
f0104a70:	85 c0                	test   %eax,%eax
f0104a72:	74 09                	je     f0104a7d <sys_page_unmap+0x3b>
f0104a74:	89 f0                	mov    %esi,%eax
f0104a76:	8d 65 f8             	lea    -0x8(%ebp),%esp
f0104a79:	5b                   	pop    %ebx
f0104a7a:	5e                   	pop    %esi
f0104a7b:	5d                   	pop    %ebp
f0104a7c:	c3                   	ret
f0104a7d:	83 ec 08             	sub    $0x8,%esp
f0104a80:	53                   	push   %ebx
f0104a81:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104a84:	ff 70 60             	push   0x60(%eax)
f0104a87:	e8 b3 ce ff ff       	call   f010193f <page_remove>
f0104a8c:	83 c4 10             	add    $0x10,%esp
f0104a8f:	eb e3                	jmp    f0104a74 <sys_page_unmap+0x32>
f0104a91:	be fd ff ff ff       	mov    $0xfffffffd,%esi
f0104a96:	eb dc                	jmp    f0104a74 <sys_page_unmap+0x32>
f0104a98:	be fd ff ff ff       	mov    $0xfffffffd,%esi
f0104a9d:	eb d5                	jmp    f0104a74 <sys_page_unmap+0x32>

f0104a9f <sys_yield>:
f0104a9f:	55                   	push   %ebp
f0104aa0:	89 e5                	mov    %esp,%ebp
f0104aa2:	83 ec 08             	sub    $0x8,%esp
f0104aa5:	e8 d1 f9 ff ff       	call   f010447b <sched_yield>

f0104aaa <sys_ipc_recv>:
f0104aaa:	55                   	push   %ebp
f0104aab:	89 e5                	mov    %esp,%ebp
f0104aad:	53                   	push   %ebx
f0104aae:	83 ec 04             	sub    $0x4,%esp
f0104ab1:	89 c3                	mov    %eax,%ebx
f0104ab3:	e8 4c 13 00 00       	call   f0105e04 <cpunum>
f0104ab8:	6b c0 74             	imul   $0x74,%eax,%eax
f0104abb:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104ac1:	c6 40 68 01          	movb   $0x1,0x68(%eax)
f0104ac5:	81 fb ff ff bf ee    	cmp    $0xeebfffff,%ebx
f0104acb:	77 08                	ja     f0104ad5 <sys_ipc_recv+0x2b>
f0104acd:	f7 c3 ff 0f 00 00    	test   $0xfff,%ebx
f0104ad3:	74 0a                	je     f0104adf <sys_ipc_recv+0x35>
f0104ad5:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104ada:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0104add:	c9                   	leave
f0104ade:	c3                   	ret
f0104adf:	e8 20 13 00 00       	call   f0105e04 <cpunum>
f0104ae4:	6b c0 74             	imul   $0x74,%eax,%eax
f0104ae7:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104aed:	89 58 6c             	mov    %ebx,0x6c(%eax)
f0104af0:	e8 0f 13 00 00       	call   f0105e04 <cpunum>
f0104af5:	6b c0 74             	imul   $0x74,%eax,%eax
f0104af8:	8b 80 28 20 1d f0    	mov    -0xfe2dfd8(%eax),%eax
f0104afe:	c7 40 54 04 00 00 00 	movl   $0x4,0x54(%eax)
f0104b05:	e8 95 ff ff ff       	call   f0104a9f <sys_yield>

f0104b0a <sys_env_get_priority>:
f0104b0a:	55                   	push   %ebp
f0104b0b:	89 e5                	mov    %esp,%ebp
f0104b0d:	83 ec 1c             	sub    $0x1c,%esp
f0104b10:	6a 01                	push   $0x1
f0104b12:	8d 45 f4             	lea    -0xc(%ebp),%eax
f0104b15:	50                   	push   %eax
f0104b16:	ff 75 08             	push   0x8(%ebp)
f0104b19:	e8 99 e5 ff ff       	call   f01030b7 <envid2env>
f0104b1e:	83 c4 10             	add    $0x10,%esp
f0104b21:	85 c0                	test   %eax,%eax
f0104b23:	75 06                	jne    f0104b2b <sys_env_get_priority+0x21>
f0104b25:	8b 45 f4             	mov    -0xc(%ebp),%eax
f0104b28:	8b 40 7c             	mov    0x7c(%eax),%eax
f0104b2b:	c9                   	leave
f0104b2c:	c3                   	ret

f0104b2d <sys_env_set_priority>:
f0104b2d:	55                   	push   %ebp
f0104b2e:	89 e5                	mov    %esp,%ebp
f0104b30:	53                   	push   %ebx
f0104b31:	83 ec 18             	sub    $0x18,%esp
f0104b34:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0104b37:	6a 01                	push   $0x1
f0104b39:	8d 45 f4             	lea    -0xc(%ebp),%eax
f0104b3c:	50                   	push   %eax
f0104b3d:	ff 75 08             	push   0x8(%ebp)
f0104b40:	e8 72 e5 ff ff       	call   f01030b7 <envid2env>
f0104b45:	83 c4 10             	add    $0x10,%esp
f0104b48:	85 c0                	test   %eax,%eax
f0104b4a:	75 15                	jne    f0104b61 <sys_env_set_priority+0x34>
f0104b4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
f0104b4f:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104b54:	3b 5a 7c             	cmp    0x7c(%edx),%ebx
f0104b57:	72 08                	jb     f0104b61 <sys_env_set_priority+0x34>
f0104b59:	89 5a 7c             	mov    %ebx,0x7c(%edx)
f0104b5c:	b8 00 00 00 00       	mov    $0x0,%eax
f0104b61:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0104b64:	c9                   	leave
f0104b65:	c3                   	ret

f0104b66 <syscall>:
f0104b66:	55                   	push   %ebp
f0104b67:	89 e5                	mov    %esp,%ebp
f0104b69:	83 ec 08             	sub    $0x8,%esp
f0104b6c:	8b 45 08             	mov    0x8(%ebp),%eax
f0104b6f:	83 f8 0e             	cmp    $0xe,%eax
f0104b72:	0f 87 e2 00 00 00    	ja     f0104c5a <syscall+0xf4>
f0104b78:	ff 24 85 d0 7f 10 f0 	jmp    *-0xfef8030(,%eax,4)
f0104b7f:	8b 55 10             	mov    0x10(%ebp),%edx
f0104b82:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104b85:	e8 9e fa ff ff       	call   f0104628 <sys_cputs>
f0104b8a:	b8 00 00 00 00       	mov    $0x0,%eax
f0104b8f:	c9                   	leave
f0104b90:	c3                   	ret
f0104b91:	e8 36 fa ff ff       	call   f01045cc <sys_getenvid>
f0104b96:	eb f7                	jmp    f0104b8f <syscall+0x29>
f0104b98:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104b9b:	e8 c1 fa ff ff       	call   f0104661 <sys_env_destroy>
f0104ba0:	eb ed                	jmp    f0104b8f <syscall+0x29>
f0104ba2:	e8 47 fb ff ff       	call   f01046ee <sys_cgetc>
f0104ba7:	eb e6                	jmp    f0104b8f <syscall+0x29>
f0104ba9:	e8 4d fb ff ff       	call   f01046fb <sys_exofork>
f0104bae:	eb df                	jmp    f0104b8f <syscall+0x29>
f0104bb0:	8b 55 10             	mov    0x10(%ebp),%edx
f0104bb3:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104bb6:	e8 d5 f9 ff ff       	call   f0104590 <sys_env_set_status>
f0104bbb:	eb d2                	jmp    f0104b8f <syscall+0x29>
f0104bbd:	8b 4d 14             	mov    0x14(%ebp),%ecx
f0104bc0:	8b 55 10             	mov    0x10(%ebp),%edx
f0104bc3:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104bc6:	e8 e0 fb ff ff       	call   f01047ab <sys_page_alloc>
f0104bcb:	eb c2                	jmp    f0104b8f <syscall+0x29>
f0104bcd:	83 ec 08             	sub    $0x8,%esp
f0104bd0:	ff 75 1c             	push   0x1c(%ebp)
f0104bd3:	ff 75 18             	push   0x18(%ebp)
f0104bd6:	8b 4d 14             	mov    0x14(%ebp),%ecx
f0104bd9:	8b 55 10             	mov    0x10(%ebp),%edx
f0104bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104bdf:	e8 76 fc ff ff       	call   f010485a <sys_page_map>
f0104be4:	83 c4 10             	add    $0x10,%esp
f0104be7:	eb a6                	jmp    f0104b8f <syscall+0x29>
f0104be9:	8b 55 10             	mov    0x10(%ebp),%edx
f0104bec:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104bef:	e8 4e fe ff ff       	call   f0104a42 <sys_page_unmap>
f0104bf4:	eb 99                	jmp    f0104b8f <syscall+0x29>
f0104bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104bf9:	e8 ac fe ff ff       	call   f0104aaa <sys_ipc_recv>
f0104bfe:	eb 8f                	jmp    f0104b8f <syscall+0x29>
f0104c00:	83 ec 0c             	sub    $0xc,%esp
f0104c03:	ff 75 18             	push   0x18(%ebp)
f0104c06:	8b 4d 14             	mov    0x14(%ebp),%ecx
f0104c09:	8b 55 10             	mov    0x10(%ebp),%edx
f0104c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104c0f:	e8 e3 fc ff ff       	call   f01048f7 <sys_ipc_try_send>
f0104c14:	83 c4 10             	add    $0x10,%esp
f0104c17:	e9 73 ff ff ff       	jmp    f0104b8f <syscall+0x29>
f0104c1c:	8b 55 10             	mov    0x10(%ebp),%edx
f0104c1f:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104c22:	e8 be f9 ff ff       	call   f01045e5 <sys_env_set_pgfault_upcall>
f0104c27:	e9 63 ff ff ff       	jmp    f0104b8f <syscall+0x29>
f0104c2c:	83 ec 0c             	sub    $0xc,%esp
f0104c2f:	ff 75 0c             	push   0xc(%ebp)
f0104c32:	e8 d3 fe ff ff       	call   f0104b0a <sys_env_get_priority>
f0104c37:	83 c4 10             	add    $0x10,%esp
f0104c3a:	e9 50 ff ff ff       	jmp    f0104b8f <syscall+0x29>
f0104c3f:	83 ec 08             	sub    $0x8,%esp
f0104c42:	ff 75 10             	push   0x10(%ebp)
f0104c45:	ff 75 0c             	push   0xc(%ebp)
f0104c48:	e8 e0 fe ff ff       	call   f0104b2d <sys_env_set_priority>
f0104c4d:	83 c4 10             	add    $0x10,%esp
f0104c50:	e9 3a ff ff ff       	jmp    f0104b8f <syscall+0x29>
f0104c55:	e8 45 fe ff ff       	call   f0104a9f <sys_yield>
f0104c5a:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0104c5f:	e9 2b ff ff ff       	jmp    f0104b8f <syscall+0x29>

f0104c64 <stab_binsearch>:
f0104c64:	55                   	push   %ebp
f0104c65:	89 e5                	mov    %esp,%ebp
f0104c67:	57                   	push   %edi
f0104c68:	56                   	push   %esi
f0104c69:	53                   	push   %ebx
f0104c6a:	83 ec 14             	sub    $0x14,%esp
f0104c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
f0104c70:	89 55 e4             	mov    %edx,-0x1c(%ebp)
f0104c73:	89 4d e0             	mov    %ecx,-0x20(%ebp)
f0104c76:	8b 1a                	mov    (%edx),%ebx
f0104c78:	8b 09                	mov    (%ecx),%ecx
f0104c7a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
f0104c81:	eb 4f                	jmp    f0104cd2 <stab_binsearch+0x6e>
f0104c83:	83 e8 01             	sub    $0x1,%eax
f0104c86:	39 c3                	cmp    %eax,%ebx
f0104c88:	0f 8f cc 00 00 00    	jg     f0104d5a <stab_binsearch+0xf6>
f0104c8e:	0f b6 0a             	movzbl (%edx),%ecx
f0104c91:	83 ea 0c             	sub    $0xc,%edx
f0104c94:	39 f1                	cmp    %esi,%ecx
f0104c96:	75 eb                	jne    f0104c83 <stab_binsearch+0x1f>
f0104c98:	8b 4d ec             	mov    -0x14(%ebp),%ecx
f0104c9b:	89 75 08             	mov    %esi,0x8(%ebp)
f0104c9e:	8d 14 40             	lea    (%eax,%eax,2),%edx
f0104ca1:	8b 75 f0             	mov    -0x10(%ebp),%esi
f0104ca4:	8b 54 96 08          	mov    0x8(%esi,%edx,4),%edx
f0104ca8:	3b 55 0c             	cmp    0xc(%ebp),%edx
f0104cab:	72 16                	jb     f0104cc3 <stab_binsearch+0x5f>
f0104cad:	39 55 0c             	cmp    %edx,0xc(%ebp)
f0104cb0:	73 48                	jae    f0104cfa <stab_binsearch+0x96>
f0104cb2:	8d 48 ff             	lea    -0x1(%eax),%ecx
f0104cb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0104cb8:	89 08                	mov    %ecx,(%eax)
f0104cba:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
f0104cc1:	eb 0f                	jmp    f0104cd2 <stab_binsearch+0x6e>
f0104cc3:	8b 75 e4             	mov    -0x1c(%ebp),%esi
f0104cc6:	89 06                	mov    %eax,(%esi)
f0104cc8:	8d 5f 01             	lea    0x1(%edi),%ebx
f0104ccb:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
f0104cd2:	39 cb                	cmp    %ecx,%ebx
f0104cd4:	7f 38                	jg     f0104d0e <stab_binsearch+0xaa>
f0104cd6:	8d 04 0b             	lea    (%ebx,%ecx,1),%eax
f0104cd9:	89 c2                	mov    %eax,%edx
f0104cdb:	c1 ea 1f             	shr    $0x1f,%edx
f0104cde:	01 d0                	add    %edx,%eax
f0104ce0:	89 c7                	mov    %eax,%edi
f0104ce2:	d1 ff                	sar    $1,%edi
f0104ce4:	83 e0 fe             	and    $0xfffffffe,%eax
f0104ce7:	01 f8                	add    %edi,%eax
f0104ce9:	8b 55 f0             	mov    -0x10(%ebp),%edx
f0104cec:	8d 54 82 04          	lea    0x4(%edx,%eax,4),%edx
f0104cf0:	89 f8                	mov    %edi,%eax
f0104cf2:	89 4d ec             	mov    %ecx,-0x14(%ebp)
f0104cf5:	8b 75 08             	mov    0x8(%ebp),%esi
f0104cf8:	eb 8c                	jmp    f0104c86 <stab_binsearch+0x22>
f0104cfa:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0104cfd:	89 07                	mov    %eax,(%edi)
f0104cff:	83 45 0c 01          	addl   $0x1,0xc(%ebp)
f0104d03:	89 c3                	mov    %eax,%ebx
f0104d05:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
f0104d0c:	eb c4                	jmp    f0104cd2 <stab_binsearch+0x6e>
f0104d0e:	8b 75 08             	mov    0x8(%ebp),%esi
f0104d11:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
f0104d15:	75 15                	jne    f0104d2c <stab_binsearch+0xc8>
f0104d17:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0104d1a:	8b 00                	mov    (%eax),%eax
f0104d1c:	83 e8 01             	sub    $0x1,%eax
f0104d1f:	8b 7d e0             	mov    -0x20(%ebp),%edi
f0104d22:	89 07                	mov    %eax,(%edi)
f0104d24:	83 c4 14             	add    $0x14,%esp
f0104d27:	5b                   	pop    %ebx
f0104d28:	5e                   	pop    %esi
f0104d29:	5f                   	pop    %edi
f0104d2a:	5d                   	pop    %ebp
f0104d2b:	c3                   	ret
f0104d2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0104d2f:	8b 00                	mov    (%eax),%eax
f0104d31:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0104d34:	8b 0f                	mov    (%edi),%ecx
f0104d36:	8d 14 40             	lea    (%eax,%eax,2),%edx
f0104d39:	8b 7d f0             	mov    -0x10(%ebp),%edi
f0104d3c:	8d 54 97 04          	lea    0x4(%edi,%edx,4),%edx
f0104d40:	39 c1                	cmp    %eax,%ecx
f0104d42:	7d 0f                	jge    f0104d53 <stab_binsearch+0xef>
f0104d44:	0f b6 1a             	movzbl (%edx),%ebx
f0104d47:	83 ea 0c             	sub    $0xc,%edx
f0104d4a:	39 f3                	cmp    %esi,%ebx
f0104d4c:	74 05                	je     f0104d53 <stab_binsearch+0xef>
f0104d4e:	83 e8 01             	sub    $0x1,%eax
f0104d51:	eb ed                	jmp    f0104d40 <stab_binsearch+0xdc>
f0104d53:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0104d56:	89 07                	mov    %eax,(%edi)
f0104d58:	eb ca                	jmp    f0104d24 <stab_binsearch+0xc0>
f0104d5a:	8b 4d ec             	mov    -0x14(%ebp),%ecx
f0104d5d:	89 75 08             	mov    %esi,0x8(%ebp)
f0104d60:	8d 5f 01             	lea    0x1(%edi),%ebx
f0104d63:	e9 6a ff ff ff       	jmp    f0104cd2 <stab_binsearch+0x6e>

f0104d68 <debuginfo_eip>:
f0104d68:	55                   	push   %ebp
f0104d69:	89 e5                	mov    %esp,%ebp
f0104d6b:	57                   	push   %edi
f0104d6c:	56                   	push   %esi
f0104d6d:	53                   	push   %ebx
f0104d6e:	83 ec 3c             	sub    $0x3c,%esp
f0104d71:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104d74:	c7 00 ce 7b 10 f0    	movl   $0xf0107bce,(%eax)
f0104d7a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
f0104d81:	c7 40 08 ce 7b 10 f0 	movl   $0xf0107bce,0x8(%eax)
f0104d88:	c7 40 0c 09 00 00 00 	movl   $0x9,0xc(%eax)
f0104d8f:	8b 7d 08             	mov    0x8(%ebp),%edi
f0104d92:	89 78 10             	mov    %edi,0x10(%eax)
f0104d95:	c7 40 14 00 00 00 00 	movl   $0x0,0x14(%eax)
f0104d9c:	81 ff ff ff 7f ef    	cmp    $0xef7fffff,%edi
f0104da2:	0f 86 35 01 00 00    	jbe    f0104edd <debuginfo_eip+0x175>
f0104da8:	c7 45 c0 a5 81 10 f0 	movl   $0xf01081a5,-0x40(%ebp)
f0104daf:	c7 45 bc a5 81 10 f0 	movl   $0xf01081a5,-0x44(%ebp)
f0104db6:	be a4 81 10 f0       	mov    $0xf01081a4,%esi
f0104dbb:	c7 45 c4 a4 81 10 f0 	movl   $0xf01081a4,-0x3c(%ebp)
f0104dc2:	8b 4d c0             	mov    -0x40(%ebp),%ecx
f0104dc5:	39 4d bc             	cmp    %ecx,-0x44(%ebp)
f0104dc8:	0f 83 4c 02 00 00    	jae    f010501a <debuginfo_eip+0x2b2>
f0104dce:	80 79 ff 00          	cmpb   $0x0,-0x1(%ecx)
f0104dd2:	0f 85 49 02 00 00    	jne    f0105021 <debuginfo_eip+0x2b9>
f0104dd8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
f0104ddf:	8b 7d c4             	mov    -0x3c(%ebp),%edi
f0104de2:	29 fe                	sub    %edi,%esi
f0104de4:	c1 fe 02             	sar    $0x2,%esi
f0104de7:	69 c6 ab aa aa aa    	imul   $0xaaaaaaab,%esi,%eax
f0104ded:	83 e8 01             	sub    $0x1,%eax
f0104df0:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0104df3:	83 ec 08             	sub    $0x8,%esp
f0104df6:	ff 75 08             	push   0x8(%ebp)
f0104df9:	6a 64                	push   $0x64
f0104dfb:	8d 45 e0             	lea    -0x20(%ebp),%eax
f0104dfe:	89 c1                	mov    %eax,%ecx
f0104e00:	8d 55 e4             	lea    -0x1c(%ebp),%edx
f0104e03:	89 f8                	mov    %edi,%eax
f0104e05:	e8 5a fe ff ff       	call   f0104c64 <stab_binsearch>
f0104e0a:	8b 75 e4             	mov    -0x1c(%ebp),%esi
f0104e0d:	83 c4 10             	add    $0x10,%esp
f0104e10:	85 f6                	test   %esi,%esi
f0104e12:	0f 84 10 02 00 00    	je     f0105028 <debuginfo_eip+0x2c0>
f0104e18:	89 75 dc             	mov    %esi,-0x24(%ebp)
f0104e1b:	8b 5d e0             	mov    -0x20(%ebp),%ebx
f0104e1e:	89 5d d8             	mov    %ebx,-0x28(%ebp)
f0104e21:	83 ec 08             	sub    $0x8,%esp
f0104e24:	ff 75 08             	push   0x8(%ebp)
f0104e27:	6a 24                	push   $0x24
f0104e29:	8d 45 d8             	lea    -0x28(%ebp),%eax
f0104e2c:	89 c1                	mov    %eax,%ecx
f0104e2e:	8d 55 dc             	lea    -0x24(%ebp),%edx
f0104e31:	89 7d c4             	mov    %edi,-0x3c(%ebp)
f0104e34:	89 f8                	mov    %edi,%eax
f0104e36:	e8 29 fe ff ff       	call   f0104c64 <stab_binsearch>
f0104e3b:	8b 55 dc             	mov    -0x24(%ebp),%edx
f0104e3e:	89 55 b8             	mov    %edx,-0x48(%ebp)
f0104e41:	8b 7d d8             	mov    -0x28(%ebp),%edi
f0104e44:	83 c4 10             	add    $0x10,%esp
f0104e47:	39 fa                	cmp    %edi,%edx
f0104e49:	0f 8f 38 01 00 00    	jg     f0104f87 <debuginfo_eip+0x21f>
f0104e4f:	8d 04 52             	lea    (%edx,%edx,2),%eax
f0104e52:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
f0104e55:	8d 14 83             	lea    (%ebx,%eax,4),%edx
f0104e58:	8b 02                	mov    (%edx),%eax
f0104e5a:	8b 4d c0             	mov    -0x40(%ebp),%ecx
f0104e5d:	8b 5d bc             	mov    -0x44(%ebp),%ebx
f0104e60:	29 d9                	sub    %ebx,%ecx
f0104e62:	39 c8                	cmp    %ecx,%eax
f0104e64:	73 08                	jae    f0104e6e <debuginfo_eip+0x106>
f0104e66:	01 d8                	add    %ebx,%eax
f0104e68:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0104e6b:	89 43 08             	mov    %eax,0x8(%ebx)
f0104e6e:	8b 42 08             	mov    0x8(%edx),%eax
f0104e71:	29 45 08             	sub    %eax,0x8(%ebp)
f0104e74:	8b 55 b8             	mov    -0x48(%ebp),%edx
f0104e77:	89 fb                	mov    %edi,%ebx
f0104e79:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f0104e7c:	89 41 10             	mov    %eax,0x10(%ecx)
f0104e7f:	89 55 d4             	mov    %edx,-0x2c(%ebp)
f0104e82:	89 5d d0             	mov    %ebx,-0x30(%ebp)
f0104e85:	83 ec 08             	sub    $0x8,%esp
f0104e88:	6a 3a                	push   $0x3a
f0104e8a:	ff 71 08             	push   0x8(%ecx)
f0104e8d:	e8 f2 08 00 00       	call   f0105784 <strfind>
f0104e92:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0104e95:	2b 43 08             	sub    0x8(%ebx),%eax
f0104e98:	89 43 0c             	mov    %eax,0xc(%ebx)
f0104e9b:	83 c4 08             	add    $0x8,%esp
f0104e9e:	ff 75 08             	push   0x8(%ebp)
f0104ea1:	6a 44                	push   $0x44
f0104ea3:	8d 4d d0             	lea    -0x30(%ebp),%ecx
f0104ea6:	8d 55 d4             	lea    -0x2c(%ebp),%edx
f0104ea9:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
f0104eac:	89 d8                	mov    %ebx,%eax
f0104eae:	e8 b1 fd ff ff       	call   f0104c64 <stab_binsearch>
f0104eb3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f0104eb6:	83 c4 10             	add    $0x10,%esp
f0104eb9:	3b 45 d0             	cmp    -0x30(%ebp),%eax
f0104ebc:	7f 0e                	jg     f0104ecc <debuginfo_eip+0x164>
f0104ebe:	8d 14 40             	lea    (%eax,%eax,2),%edx
f0104ec1:	0f b7 54 93 06       	movzwl 0x6(%ebx,%edx,4),%edx
f0104ec6:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0104ec9:	89 53 04             	mov    %edx,0x4(%ebx)
f0104ecc:	89 c2                	mov    %eax,%edx
f0104ece:	8d 04 40             	lea    (%eax,%eax,2),%eax
f0104ed1:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
f0104ed4:	8d 44 83 04          	lea    0x4(%ebx,%eax,4),%eax
f0104ed8:	e9 ba 00 00 00       	jmp    f0104f97 <debuginfo_eip+0x22f>
f0104edd:	e8 22 0f 00 00       	call   f0105e04 <cpunum>
f0104ee2:	6a 00                	push   $0x0
f0104ee4:	6a 10                	push   $0x10
f0104ee6:	68 00 00 20 00       	push   $0x200000
f0104eeb:	6b c0 74             	imul   $0x74,%eax,%eax
f0104eee:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104ef4:	e8 25 de ff ff       	call   f0102d1e <user_mem_check>
f0104ef9:	83 c4 10             	add    $0x10,%esp
f0104efc:	85 c0                	test   %eax,%eax
f0104efe:	0f 85 08 01 00 00    	jne    f010500c <debuginfo_eip+0x2a4>
f0104f04:	8b 3d 00 00 20 00    	mov    0x200000,%edi
f0104f0a:	89 7d c4             	mov    %edi,-0x3c(%ebp)
f0104f0d:	8b 35 04 00 20 00    	mov    0x200004,%esi
f0104f13:	8b 1d 08 00 20 00    	mov    0x200008,%ebx
f0104f19:	89 5d bc             	mov    %ebx,-0x44(%ebp)
f0104f1c:	8b 15 0c 00 20 00    	mov    0x20000c,%edx
f0104f22:	89 55 c0             	mov    %edx,-0x40(%ebp)
f0104f25:	e8 da 0e 00 00       	call   f0105e04 <cpunum>
f0104f2a:	89 c2                	mov    %eax,%edx
f0104f2c:	6a 00                	push   $0x0
f0104f2e:	89 f0                	mov    %esi,%eax
f0104f30:	29 f8                	sub    %edi,%eax
f0104f32:	c1 f8 02             	sar    $0x2,%eax
f0104f35:	69 c0 ab aa aa aa    	imul   $0xaaaaaaab,%eax,%eax
f0104f3b:	50                   	push   %eax
f0104f3c:	57                   	push   %edi
f0104f3d:	6b d2 74             	imul   $0x74,%edx,%edx
f0104f40:	ff b2 28 20 1d f0    	push   -0xfe2dfd8(%edx)
f0104f46:	e8 d3 dd ff ff       	call   f0102d1e <user_mem_check>
f0104f4b:	83 c4 10             	add    $0x10,%esp
f0104f4e:	85 c0                	test   %eax,%eax
f0104f50:	0f 85 bd 00 00 00    	jne    f0105013 <debuginfo_eip+0x2ab>
f0104f56:	e8 a9 0e 00 00       	call   f0105e04 <cpunum>
f0104f5b:	6a 00                	push   $0x0
f0104f5d:	8b 55 c0             	mov    -0x40(%ebp),%edx
f0104f60:	29 da                	sub    %ebx,%edx
f0104f62:	52                   	push   %edx
f0104f63:	53                   	push   %ebx
f0104f64:	6b c0 74             	imul   $0x74,%eax,%eax
f0104f67:	ff b0 28 20 1d f0    	push   -0xfe2dfd8(%eax)
f0104f6d:	e8 ac dd ff ff       	call   f0102d1e <user_mem_check>
f0104f72:	83 c4 10             	add    $0x10,%esp
f0104f75:	85 c0                	test   %eax,%eax
f0104f77:	0f 84 45 fe ff ff    	je     f0104dc2 <debuginfo_eip+0x5a>
f0104f7d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f0104f82:	e9 ad 00 00 00       	jmp    f0105034 <debuginfo_eip+0x2cc>
f0104f87:	8b 45 08             	mov    0x8(%ebp),%eax
f0104f8a:	89 f2                	mov    %esi,%edx
f0104f8c:	e9 e8 fe ff ff       	jmp    f0104e79 <debuginfo_eip+0x111>
f0104f91:	83 ea 01             	sub    $0x1,%edx
f0104f94:	83 e8 0c             	sub    $0xc,%eax
f0104f97:	39 d6                	cmp    %edx,%esi
f0104f99:	7f 34                	jg     f0104fcf <debuginfo_eip+0x267>
f0104f9b:	0f b6 08             	movzbl (%eax),%ecx
f0104f9e:	80 f9 84             	cmp    $0x84,%cl
f0104fa1:	74 0b                	je     f0104fae <debuginfo_eip+0x246>
f0104fa3:	80 f9 64             	cmp    $0x64,%cl
f0104fa6:	75 e9                	jne    f0104f91 <debuginfo_eip+0x229>
f0104fa8:	83 78 04 00          	cmpl   $0x0,0x4(%eax)
f0104fac:	74 e3                	je     f0104f91 <debuginfo_eip+0x229>
f0104fae:	8d 04 52             	lea    (%edx,%edx,2),%eax
f0104fb1:	8b 75 c4             	mov    -0x3c(%ebp),%esi
f0104fb4:	8b 14 86             	mov    (%esi,%eax,4),%edx
f0104fb7:	8b 45 c0             	mov    -0x40(%ebp),%eax
f0104fba:	8b 75 bc             	mov    -0x44(%ebp),%esi
f0104fbd:	29 f0                	sub    %esi,%eax
f0104fbf:	39 c2                	cmp    %eax,%edx
f0104fc1:	73 0c                	jae    f0104fcf <debuginfo_eip+0x267>
f0104fc3:	8b 45 bc             	mov    -0x44(%ebp),%eax
f0104fc6:	01 d0                	add    %edx,%eax
f0104fc8:	89 c2                	mov    %eax,%edx
f0104fca:	8b 45 0c             	mov    0xc(%ebp),%eax
f0104fcd:	89 10                	mov    %edx,(%eax)
f0104fcf:	b8 00 00 00 00       	mov    $0x0,%eax
f0104fd4:	8b 75 b8             	mov    -0x48(%ebp),%esi
f0104fd7:	39 fe                	cmp    %edi,%esi
f0104fd9:	7d 59                	jge    f0105034 <debuginfo_eip+0x2cc>
f0104fdb:	89 f0                	mov    %esi,%eax
f0104fdd:	83 c0 01             	add    $0x1,%eax
f0104fe0:	8d 14 40             	lea    (%eax,%eax,2),%edx
f0104fe3:	8b 75 c4             	mov    -0x3c(%ebp),%esi
f0104fe6:	8d 54 96 04          	lea    0x4(%esi,%edx,4),%edx
f0104fea:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0104fed:	eb 04                	jmp    f0104ff3 <debuginfo_eip+0x28b>
f0104fef:	83 43 14 01          	addl   $0x1,0x14(%ebx)
f0104ff3:	39 c7                	cmp    %eax,%edi
f0104ff5:	7e 38                	jle    f010502f <debuginfo_eip+0x2c7>
f0104ff7:	0f b6 0a             	movzbl (%edx),%ecx
f0104ffa:	83 c0 01             	add    $0x1,%eax
f0104ffd:	83 c2 0c             	add    $0xc,%edx
f0105000:	80 f9 a0             	cmp    $0xa0,%cl
f0105003:	74 ea                	je     f0104fef <debuginfo_eip+0x287>
f0105005:	b8 00 00 00 00       	mov    $0x0,%eax
f010500a:	eb 28                	jmp    f0105034 <debuginfo_eip+0x2cc>
f010500c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f0105011:	eb 21                	jmp    f0105034 <debuginfo_eip+0x2cc>
f0105013:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f0105018:	eb 1a                	jmp    f0105034 <debuginfo_eip+0x2cc>
f010501a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f010501f:	eb 13                	jmp    f0105034 <debuginfo_eip+0x2cc>
f0105021:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f0105026:	eb 0c                	jmp    f0105034 <debuginfo_eip+0x2cc>
f0105028:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
f010502d:	eb 05                	jmp    f0105034 <debuginfo_eip+0x2cc>
f010502f:	b8 00 00 00 00       	mov    $0x0,%eax
f0105034:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0105037:	5b                   	pop    %ebx
f0105038:	5e                   	pop    %esi
f0105039:	5f                   	pop    %edi
f010503a:	5d                   	pop    %ebp
f010503b:	c3                   	ret

f010503c <printnum>:
f010503c:	55                   	push   %ebp
f010503d:	89 e5                	mov    %esp,%ebp
f010503f:	57                   	push   %edi
f0105040:	56                   	push   %esi
f0105041:	53                   	push   %ebx
f0105042:	83 ec 1c             	sub    $0x1c,%esp
f0105045:	89 c7                	mov    %eax,%edi
f0105047:	89 d6                	mov    %edx,%esi
f0105049:	8b 45 08             	mov    0x8(%ebp),%eax
f010504c:	8b 55 0c             	mov    0xc(%ebp),%edx
f010504f:	89 d1                	mov    %edx,%ecx
f0105051:	89 c2                	mov    %eax,%edx
f0105053:	89 45 d8             	mov    %eax,-0x28(%ebp)
f0105056:	89 4d dc             	mov    %ecx,-0x24(%ebp)
f0105059:	8b 45 10             	mov    0x10(%ebp),%eax
f010505c:	8b 5d 14             	mov    0x14(%ebp),%ebx
f010505f:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0105062:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
f0105069:	39 c2                	cmp    %eax,%edx
f010506b:	1b 4d e4             	sbb    -0x1c(%ebp),%ecx
f010506e:	72 3e                	jb     f01050ae <printnum+0x72>
f0105070:	83 ec 0c             	sub    $0xc,%esp
f0105073:	ff 75 18             	push   0x18(%ebp)
f0105076:	83 eb 01             	sub    $0x1,%ebx
f0105079:	53                   	push   %ebx
f010507a:	50                   	push   %eax
f010507b:	83 ec 08             	sub    $0x8,%esp
f010507e:	ff 75 e4             	push   -0x1c(%ebp)
f0105081:	ff 75 e0             	push   -0x20(%ebp)
f0105084:	ff 75 dc             	push   -0x24(%ebp)
f0105087:	ff 75 d8             	push   -0x28(%ebp)
f010508a:	e8 c1 11 00 00       	call   f0106250 <__udivdi3>
f010508f:	83 c4 18             	add    $0x18,%esp
f0105092:	52                   	push   %edx
f0105093:	50                   	push   %eax
f0105094:	89 f2                	mov    %esi,%edx
f0105096:	89 f8                	mov    %edi,%eax
f0105098:	e8 9f ff ff ff       	call   f010503c <printnum>
f010509d:	83 c4 20             	add    $0x20,%esp
f01050a0:	eb 13                	jmp    f01050b5 <printnum+0x79>
f01050a2:	83 ec 08             	sub    $0x8,%esp
f01050a5:	56                   	push   %esi
f01050a6:	ff 75 18             	push   0x18(%ebp)
f01050a9:	ff d7                	call   *%edi
f01050ab:	83 c4 10             	add    $0x10,%esp
f01050ae:	83 eb 01             	sub    $0x1,%ebx
f01050b1:	85 db                	test   %ebx,%ebx
f01050b3:	7f ed                	jg     f01050a2 <printnum+0x66>
f01050b5:	83 ec 08             	sub    $0x8,%esp
f01050b8:	56                   	push   %esi
f01050b9:	83 ec 04             	sub    $0x4,%esp
f01050bc:	ff 75 e4             	push   -0x1c(%ebp)
f01050bf:	ff 75 e0             	push   -0x20(%ebp)
f01050c2:	ff 75 dc             	push   -0x24(%ebp)
f01050c5:	ff 75 d8             	push   -0x28(%ebp)
f01050c8:	e8 b3 12 00 00       	call   f0106380 <__umoddi3>
f01050cd:	83 c4 14             	add    $0x14,%esp
f01050d0:	0f be 80 d8 7b 10 f0 	movsbl -0xfef8428(%eax),%eax
f01050d7:	50                   	push   %eax
f01050d8:	ff d7                	call   *%edi
f01050da:	83 c4 10             	add    $0x10,%esp
f01050dd:	8d 65 f4             	lea    -0xc(%ebp),%esp
f01050e0:	5b                   	pop    %ebx
f01050e1:	5e                   	pop    %esi
f01050e2:	5f                   	pop    %edi
f01050e3:	5d                   	pop    %ebp
f01050e4:	c3                   	ret

f01050e5 <getuint>:
f01050e5:	83 fa 01             	cmp    $0x1,%edx
f01050e8:	7f 13                	jg     f01050fd <getuint+0x18>
f01050ea:	85 d2                	test   %edx,%edx
f01050ec:	74 1c                	je     f010510a <getuint+0x25>
f01050ee:	8b 10                	mov    (%eax),%edx
f01050f0:	8d 4a 04             	lea    0x4(%edx),%ecx
f01050f3:	89 08                	mov    %ecx,(%eax)
f01050f5:	8b 02                	mov    (%edx),%eax
f01050f7:	ba 00 00 00 00       	mov    $0x0,%edx
f01050fc:	c3                   	ret
f01050fd:	8b 10                	mov    (%eax),%edx
f01050ff:	8d 4a 08             	lea    0x8(%edx),%ecx
f0105102:	89 08                	mov    %ecx,(%eax)
f0105104:	8b 02                	mov    (%edx),%eax
f0105106:	8b 52 04             	mov    0x4(%edx),%edx
f0105109:	c3                   	ret
f010510a:	8b 10                	mov    (%eax),%edx
f010510c:	8d 4a 04             	lea    0x4(%edx),%ecx
f010510f:	89 08                	mov    %ecx,(%eax)
f0105111:	8b 02                	mov    (%edx),%eax
f0105113:	ba 00 00 00 00       	mov    $0x0,%edx
f0105118:	c3                   	ret

f0105119 <getint>:
f0105119:	83 fa 01             	cmp    $0x1,%edx
f010511c:	7f 0f                	jg     f010512d <getint+0x14>
f010511e:	85 d2                	test   %edx,%edx
f0105120:	74 18                	je     f010513a <getint+0x21>
f0105122:	8b 10                	mov    (%eax),%edx
f0105124:	8d 4a 04             	lea    0x4(%edx),%ecx
f0105127:	89 08                	mov    %ecx,(%eax)
f0105129:	8b 02                	mov    (%edx),%eax
f010512b:	99                   	cltd
f010512c:	c3                   	ret
f010512d:	8b 10                	mov    (%eax),%edx
f010512f:	8d 4a 08             	lea    0x8(%edx),%ecx
f0105132:	89 08                	mov    %ecx,(%eax)
f0105134:	8b 02                	mov    (%edx),%eax
f0105136:	8b 52 04             	mov    0x4(%edx),%edx
f0105139:	c3                   	ret
f010513a:	8b 10                	mov    (%eax),%edx
f010513c:	8d 4a 04             	lea    0x4(%edx),%ecx
f010513f:	89 08                	mov    %ecx,(%eax)
f0105141:	8b 02                	mov    (%edx),%eax
f0105143:	99                   	cltd
f0105144:	c3                   	ret

f0105145 <sprintputch>:
f0105145:	55                   	push   %ebp
f0105146:	89 e5                	mov    %esp,%ebp
f0105148:	8b 45 0c             	mov    0xc(%ebp),%eax
f010514b:	83 40 08 01          	addl   $0x1,0x8(%eax)
f010514f:	8b 10                	mov    (%eax),%edx
f0105151:	3b 50 04             	cmp    0x4(%eax),%edx
f0105154:	73 0a                	jae    f0105160 <sprintputch+0x1b>
f0105156:	8d 4a 01             	lea    0x1(%edx),%ecx
f0105159:	89 08                	mov    %ecx,(%eax)
f010515b:	8b 45 08             	mov    0x8(%ebp),%eax
f010515e:	88 02                	mov    %al,(%edx)
f0105160:	5d                   	pop    %ebp
f0105161:	c3                   	ret

f0105162 <printfmt>:
f0105162:	55                   	push   %ebp
f0105163:	89 e5                	mov    %esp,%ebp
f0105165:	83 ec 08             	sub    $0x8,%esp
f0105168:	8d 45 14             	lea    0x14(%ebp),%eax
f010516b:	50                   	push   %eax
f010516c:	ff 75 10             	push   0x10(%ebp)
f010516f:	ff 75 0c             	push   0xc(%ebp)
f0105172:	ff 75 08             	push   0x8(%ebp)
f0105175:	e8 05 00 00 00       	call   f010517f <vprintfmt>
f010517a:	83 c4 10             	add    $0x10,%esp
f010517d:	c9                   	leave
f010517e:	c3                   	ret

f010517f <vprintfmt>:
f010517f:	55                   	push   %ebp
f0105180:	89 e5                	mov    %esp,%ebp
f0105182:	57                   	push   %edi
f0105183:	56                   	push   %esi
f0105184:	53                   	push   %ebx
f0105185:	83 ec 2c             	sub    $0x2c,%esp
f0105188:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010518b:	8b 75 0c             	mov    0xc(%ebp),%esi
f010518e:	8b 7d 10             	mov    0x10(%ebp),%edi
f0105191:	eb 0a                	jmp    f010519d <vprintfmt+0x1e>
f0105193:	83 ec 08             	sub    $0x8,%esp
f0105196:	56                   	push   %esi
f0105197:	50                   	push   %eax
f0105198:	ff d3                	call   *%ebx
f010519a:	83 c4 10             	add    $0x10,%esp
f010519d:	83 c7 01             	add    $0x1,%edi
f01051a0:	0f b6 47 ff          	movzbl -0x1(%edi),%eax
f01051a4:	83 f8 25             	cmp    $0x25,%eax
f01051a7:	74 0c                	je     f01051b5 <vprintfmt+0x36>
f01051a9:	85 c0                	test   %eax,%eax
f01051ab:	75 e6                	jne    f0105193 <vprintfmt+0x14>
f01051ad:	8d 65 f4             	lea    -0xc(%ebp),%esp
f01051b0:	5b                   	pop    %ebx
f01051b1:	5e                   	pop    %esi
f01051b2:	5f                   	pop    %edi
f01051b3:	5d                   	pop    %ebp
f01051b4:	c3                   	ret
f01051b5:	c6 45 d7 20          	movb   $0x20,-0x29(%ebp)
f01051b9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
f01051c0:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
f01051c7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
f01051ce:	b9 00 00 00 00       	mov    $0x0,%ecx
f01051d3:	8d 47 01             	lea    0x1(%edi),%eax
f01051d6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f01051d9:	0f b6 17             	movzbl (%edi),%edx
f01051dc:	8d 42 dd             	lea    -0x23(%edx),%eax
f01051df:	3c 55                	cmp    $0x55,%al
f01051e1:	0f 87 c3 02 00 00    	ja     f01054aa <vprintfmt+0x32b>
f01051e7:	0f b6 c0             	movzbl %al,%eax
f01051ea:	ff 24 85 20 80 10 f0 	jmp    *-0xfef7fe0(,%eax,4)
f01051f1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f01051f4:	c6 45 d7 2d          	movb   $0x2d,-0x29(%ebp)
f01051f8:	eb d9                	jmp    f01051d3 <vprintfmt+0x54>
f01051fa:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f01051fd:	c6 45 d7 30          	movb   $0x30,-0x29(%ebp)
f0105201:	eb d0                	jmp    f01051d3 <vprintfmt+0x54>
f0105203:	0f b6 d2             	movzbl %dl,%edx
f0105206:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105209:	b8 00 00 00 00       	mov    $0x0,%eax
f010520e:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
f0105211:	8d 04 80             	lea    (%eax,%eax,4),%eax
f0105214:	8d 44 42 d0          	lea    -0x30(%edx,%eax,2),%eax
f0105218:	0f be 17             	movsbl (%edi),%edx
f010521b:	8d 4a d0             	lea    -0x30(%edx),%ecx
f010521e:	83 f9 09             	cmp    $0x9,%ecx
f0105221:	77 52                	ja     f0105275 <vprintfmt+0xf6>
f0105223:	83 c7 01             	add    $0x1,%edi
f0105226:	eb e9                	jmp    f0105211 <vprintfmt+0x92>
f0105228:	8b 45 14             	mov    0x14(%ebp),%eax
f010522b:	8d 50 04             	lea    0x4(%eax),%edx
f010522e:	89 55 14             	mov    %edx,0x14(%ebp)
f0105231:	8b 00                	mov    (%eax),%eax
f0105233:	89 45 d0             	mov    %eax,-0x30(%ebp)
f0105236:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105239:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
f010523d:	79 94                	jns    f01051d3 <vprintfmt+0x54>
f010523f:	8b 45 d0             	mov    -0x30(%ebp),%eax
f0105242:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0105245:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%ebp)
f010524c:	eb 85                	jmp    f01051d3 <vprintfmt+0x54>
f010524e:	8b 55 e0             	mov    -0x20(%ebp),%edx
f0105251:	85 d2                	test   %edx,%edx
f0105253:	b8 00 00 00 00       	mov    $0x0,%eax
f0105258:	0f 49 c2             	cmovns %edx,%eax
f010525b:	89 45 e0             	mov    %eax,-0x20(%ebp)
f010525e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105261:	e9 6d ff ff ff       	jmp    f01051d3 <vprintfmt+0x54>
f0105266:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105269:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
f0105270:	e9 5e ff ff ff       	jmp    f01051d3 <vprintfmt+0x54>
f0105275:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0105278:	89 45 d0             	mov    %eax,-0x30(%ebp)
f010527b:	eb bc                	jmp    f0105239 <vprintfmt+0xba>
f010527d:	83 c1 01             	add    $0x1,%ecx
f0105280:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105283:	e9 4b ff ff ff       	jmp    f01051d3 <vprintfmt+0x54>
f0105288:	8b 45 14             	mov    0x14(%ebp),%eax
f010528b:	8d 50 04             	lea    0x4(%eax),%edx
f010528e:	89 55 14             	mov    %edx,0x14(%ebp)
f0105291:	83 ec 08             	sub    $0x8,%esp
f0105294:	56                   	push   %esi
f0105295:	ff 30                	push   (%eax)
f0105297:	ff d3                	call   *%ebx
f0105299:	83 c4 10             	add    $0x10,%esp
f010529c:	e9 a0 01 00 00       	jmp    f0105441 <vprintfmt+0x2c2>
f01052a1:	8b 45 14             	mov    0x14(%ebp),%eax
f01052a4:	8d 50 04             	lea    0x4(%eax),%edx
f01052a7:	89 55 14             	mov    %edx,0x14(%ebp)
f01052aa:	8b 10                	mov    (%eax),%edx
f01052ac:	89 d0                	mov    %edx,%eax
f01052ae:	f7 d8                	neg    %eax
f01052b0:	0f 48 c2             	cmovs  %edx,%eax
f01052b3:	83 f8 08             	cmp    $0x8,%eax
f01052b6:	7f 20                	jg     f01052d8 <vprintfmt+0x159>
f01052b8:	8b 14 85 80 81 10 f0 	mov    -0xfef7e80(,%eax,4),%edx
f01052bf:	85 d2                	test   %edx,%edx
f01052c1:	74 15                	je     f01052d8 <vprintfmt+0x159>
f01052c3:	52                   	push   %edx
f01052c4:	68 c2 74 10 f0       	push   $0xf01074c2
f01052c9:	56                   	push   %esi
f01052ca:	53                   	push   %ebx
f01052cb:	e8 92 fe ff ff       	call   f0105162 <printfmt>
f01052d0:	83 c4 10             	add    $0x10,%esp
f01052d3:	e9 69 01 00 00       	jmp    f0105441 <vprintfmt+0x2c2>
f01052d8:	50                   	push   %eax
f01052d9:	68 f0 7b 10 f0       	push   $0xf0107bf0
f01052de:	56                   	push   %esi
f01052df:	53                   	push   %ebx
f01052e0:	e8 7d fe ff ff       	call   f0105162 <printfmt>
f01052e5:	83 c4 10             	add    $0x10,%esp
f01052e8:	e9 54 01 00 00       	jmp    f0105441 <vprintfmt+0x2c2>
f01052ed:	8b 45 14             	mov    0x14(%ebp),%eax
f01052f0:	8d 50 04             	lea    0x4(%eax),%edx
f01052f3:	89 55 14             	mov    %edx,0x14(%ebp)
f01052f6:	8b 08                	mov    (%eax),%ecx
f01052f8:	85 c9                	test   %ecx,%ecx
f01052fa:	b8 e9 7b 10 f0       	mov    $0xf0107be9,%eax
f01052ff:	0f 45 c1             	cmovne %ecx,%eax
f0105302:	89 45 cc             	mov    %eax,-0x34(%ebp)
f0105305:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
f0105309:	7e 06                	jle    f0105311 <vprintfmt+0x192>
f010530b:	80 7d d7 2d          	cmpb   $0x2d,-0x29(%ebp)
f010530f:	75 0b                	jne    f010531c <vprintfmt+0x19d>
f0105311:	8b 4d cc             	mov    -0x34(%ebp),%ecx
f0105314:	8b 7d d0             	mov    -0x30(%ebp),%edi
f0105317:	89 5d 08             	mov    %ebx,0x8(%ebp)
f010531a:	eb 5c                	jmp    f0105378 <vprintfmt+0x1f9>
f010531c:	83 ec 08             	sub    $0x8,%esp
f010531f:	ff 75 d0             	push   -0x30(%ebp)
f0105322:	ff 75 cc             	push   -0x34(%ebp)
f0105325:	e8 02 03 00 00       	call   f010562c <strnlen>
f010532a:	89 c2                	mov    %eax,%edx
f010532c:	8b 45 e0             	mov    -0x20(%ebp),%eax
f010532f:	29 d0                	sub    %edx,%eax
f0105331:	83 c4 10             	add    $0x10,%esp
f0105334:	0f be 7d d7          	movsbl -0x29(%ebp),%edi
f0105338:	89 45 e0             	mov    %eax,-0x20(%ebp)
f010533b:	89 5d 08             	mov    %ebx,0x8(%ebp)
f010533e:	89 c3                	mov    %eax,%ebx
f0105340:	eb 0e                	jmp    f0105350 <vprintfmt+0x1d1>
f0105342:	83 ec 08             	sub    $0x8,%esp
f0105345:	56                   	push   %esi
f0105346:	57                   	push   %edi
f0105347:	ff 55 08             	call   *0x8(%ebp)
f010534a:	83 eb 01             	sub    $0x1,%ebx
f010534d:	83 c4 10             	add    $0x10,%esp
f0105350:	85 db                	test   %ebx,%ebx
f0105352:	7f ee                	jg     f0105342 <vprintfmt+0x1c3>
f0105354:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0105357:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010535a:	85 c0                	test   %eax,%eax
f010535c:	ba 00 00 00 00       	mov    $0x0,%edx
f0105361:	0f 49 d0             	cmovns %eax,%edx
f0105364:	29 d0                	sub    %edx,%eax
f0105366:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0105369:	eb a6                	jmp    f0105311 <vprintfmt+0x192>
f010536b:	83 ec 08             	sub    $0x8,%esp
f010536e:	56                   	push   %esi
f010536f:	52                   	push   %edx
f0105370:	ff 55 08             	call   *0x8(%ebp)
f0105373:	83 c4 10             	add    $0x10,%esp
f0105376:	89 d9                	mov    %ebx,%ecx
f0105378:	8d 59 01             	lea    0x1(%ecx),%ebx
f010537b:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
f010537f:	0f be d0             	movsbl %al,%edx
f0105382:	85 d2                	test   %edx,%edx
f0105384:	74 28                	je     f01053ae <vprintfmt+0x22f>
f0105386:	85 ff                	test   %edi,%edi
f0105388:	78 05                	js     f010538f <vprintfmt+0x210>
f010538a:	83 ef 01             	sub    $0x1,%edi
f010538d:	78 2e                	js     f01053bd <vprintfmt+0x23e>
f010538f:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
f0105393:	74 d6                	je     f010536b <vprintfmt+0x1ec>
f0105395:	0f be c0             	movsbl %al,%eax
f0105398:	83 e8 20             	sub    $0x20,%eax
f010539b:	83 f8 5e             	cmp    $0x5e,%eax
f010539e:	76 cb                	jbe    f010536b <vprintfmt+0x1ec>
f01053a0:	83 ec 08             	sub    $0x8,%esp
f01053a3:	56                   	push   %esi
f01053a4:	6a 3f                	push   $0x3f
f01053a6:	ff 55 08             	call   *0x8(%ebp)
f01053a9:	83 c4 10             	add    $0x10,%esp
f01053ac:	eb c8                	jmp    f0105376 <vprintfmt+0x1f7>
f01053ae:	8b 5d 08             	mov    0x8(%ebp),%ebx
f01053b1:	8b 7d cc             	mov    -0x34(%ebp),%edi
f01053b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
f01053b7:	01 c7                	add    %eax,%edi
f01053b9:	29 cf                	sub    %ecx,%edi
f01053bb:	eb 13                	jmp    f01053d0 <vprintfmt+0x251>
f01053bd:	8b 5d 08             	mov    0x8(%ebp),%ebx
f01053c0:	eb ef                	jmp    f01053b1 <vprintfmt+0x232>
f01053c2:	83 ec 08             	sub    $0x8,%esp
f01053c5:	56                   	push   %esi
f01053c6:	6a 20                	push   $0x20
f01053c8:	ff d3                	call   *%ebx
f01053ca:	83 ef 01             	sub    $0x1,%edi
f01053cd:	83 c4 10             	add    $0x10,%esp
f01053d0:	85 ff                	test   %edi,%edi
f01053d2:	7f ee                	jg     f01053c2 <vprintfmt+0x243>
f01053d4:	eb 6b                	jmp    f0105441 <vprintfmt+0x2c2>
f01053d6:	89 ca                	mov    %ecx,%edx
f01053d8:	8d 45 14             	lea    0x14(%ebp),%eax
f01053db:	e8 39 fd ff ff       	call   f0105119 <getint>
f01053e0:	89 45 d8             	mov    %eax,-0x28(%ebp)
f01053e3:	89 55 dc             	mov    %edx,-0x24(%ebp)
f01053e6:	85 d2                	test   %edx,%edx
f01053e8:	78 0b                	js     f01053f5 <vprintfmt+0x276>
f01053ea:	89 d1                	mov    %edx,%ecx
f01053ec:	89 c2                	mov    %eax,%edx
f01053ee:	bf 0a 00 00 00       	mov    $0xa,%edi
f01053f3:	eb 32                	jmp    f0105427 <vprintfmt+0x2a8>
f01053f5:	83 ec 08             	sub    $0x8,%esp
f01053f8:	56                   	push   %esi
f01053f9:	6a 2d                	push   $0x2d
f01053fb:	ff d3                	call   *%ebx
f01053fd:	8b 55 d8             	mov    -0x28(%ebp),%edx
f0105400:	8b 4d dc             	mov    -0x24(%ebp),%ecx
f0105403:	f7 da                	neg    %edx
f0105405:	83 d1 00             	adc    $0x0,%ecx
f0105408:	f7 d9                	neg    %ecx
f010540a:	83 c4 10             	add    $0x10,%esp
f010540d:	bf 0a 00 00 00       	mov    $0xa,%edi
f0105412:	eb 13                	jmp    f0105427 <vprintfmt+0x2a8>
f0105414:	89 ca                	mov    %ecx,%edx
f0105416:	8d 45 14             	lea    0x14(%ebp),%eax
f0105419:	e8 c7 fc ff ff       	call   f01050e5 <getuint>
f010541e:	89 d1                	mov    %edx,%ecx
f0105420:	89 c2                	mov    %eax,%edx
f0105422:	bf 0a 00 00 00       	mov    $0xa,%edi
f0105427:	83 ec 0c             	sub    $0xc,%esp
f010542a:	0f be 45 d7          	movsbl -0x29(%ebp),%eax
f010542e:	50                   	push   %eax
f010542f:	ff 75 e0             	push   -0x20(%ebp)
f0105432:	57                   	push   %edi
f0105433:	51                   	push   %ecx
f0105434:	52                   	push   %edx
f0105435:	89 f2                	mov    %esi,%edx
f0105437:	89 d8                	mov    %ebx,%eax
f0105439:	e8 fe fb ff ff       	call   f010503c <printnum>
f010543e:	83 c4 20             	add    $0x20,%esp
f0105441:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0105444:	e9 54 fd ff ff       	jmp    f010519d <vprintfmt+0x1e>
f0105449:	89 ca                	mov    %ecx,%edx
f010544b:	8d 45 14             	lea    0x14(%ebp),%eax
f010544e:	e8 92 fc ff ff       	call   f01050e5 <getuint>
f0105453:	89 d1                	mov    %edx,%ecx
f0105455:	89 c2                	mov    %eax,%edx
f0105457:	bf 08 00 00 00       	mov    $0x8,%edi
f010545c:	eb c9                	jmp    f0105427 <vprintfmt+0x2a8>
f010545e:	83 ec 08             	sub    $0x8,%esp
f0105461:	56                   	push   %esi
f0105462:	6a 30                	push   $0x30
f0105464:	ff d3                	call   *%ebx
f0105466:	83 c4 08             	add    $0x8,%esp
f0105469:	56                   	push   %esi
f010546a:	6a 78                	push   $0x78
f010546c:	ff d3                	call   *%ebx
f010546e:	8b 45 14             	mov    0x14(%ebp),%eax
f0105471:	8d 50 04             	lea    0x4(%eax),%edx
f0105474:	89 55 14             	mov    %edx,0x14(%ebp)
f0105477:	8b 10                	mov    (%eax),%edx
f0105479:	b9 00 00 00 00       	mov    $0x0,%ecx
f010547e:	83 c4 10             	add    $0x10,%esp
f0105481:	bf 10 00 00 00       	mov    $0x10,%edi
f0105486:	eb 9f                	jmp    f0105427 <vprintfmt+0x2a8>
f0105488:	89 ca                	mov    %ecx,%edx
f010548a:	8d 45 14             	lea    0x14(%ebp),%eax
f010548d:	e8 53 fc ff ff       	call   f01050e5 <getuint>
f0105492:	89 d1                	mov    %edx,%ecx
f0105494:	89 c2                	mov    %eax,%edx
f0105496:	bf 10 00 00 00       	mov    $0x10,%edi
f010549b:	eb 8a                	jmp    f0105427 <vprintfmt+0x2a8>
f010549d:	83 ec 08             	sub    $0x8,%esp
f01054a0:	56                   	push   %esi
f01054a1:	6a 25                	push   $0x25
f01054a3:	ff d3                	call   *%ebx
f01054a5:	83 c4 10             	add    $0x10,%esp
f01054a8:	eb 97                	jmp    f0105441 <vprintfmt+0x2c2>
f01054aa:	83 ec 08             	sub    $0x8,%esp
f01054ad:	56                   	push   %esi
f01054ae:	6a 25                	push   $0x25
f01054b0:	ff d3                	call   *%ebx
f01054b2:	83 c4 10             	add    $0x10,%esp
f01054b5:	89 f8                	mov    %edi,%eax
f01054b7:	80 78 ff 25          	cmpb   $0x25,-0x1(%eax)
f01054bb:	74 05                	je     f01054c2 <vprintfmt+0x343>
f01054bd:	83 e8 01             	sub    $0x1,%eax
f01054c0:	eb f5                	jmp    f01054b7 <vprintfmt+0x338>
f01054c2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f01054c5:	e9 77 ff ff ff       	jmp    f0105441 <vprintfmt+0x2c2>

f01054ca <vsnprintf>:
f01054ca:	55                   	push   %ebp
f01054cb:	89 e5                	mov    %esp,%ebp
f01054cd:	83 ec 18             	sub    $0x18,%esp
f01054d0:	8b 45 08             	mov    0x8(%ebp),%eax
f01054d3:	8b 55 0c             	mov    0xc(%ebp),%edx
f01054d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
f01054d9:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
f01054dd:	89 4d f0             	mov    %ecx,-0x10(%ebp)
f01054e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
f01054e7:	85 c0                	test   %eax,%eax
f01054e9:	74 26                	je     f0105511 <vsnprintf+0x47>
f01054eb:	85 d2                	test   %edx,%edx
f01054ed:	7e 22                	jle    f0105511 <vsnprintf+0x47>
f01054ef:	ff 75 14             	push   0x14(%ebp)
f01054f2:	ff 75 10             	push   0x10(%ebp)
f01054f5:	8d 45 ec             	lea    -0x14(%ebp),%eax
f01054f8:	50                   	push   %eax
f01054f9:	68 45 51 10 f0       	push   $0xf0105145
f01054fe:	e8 7c fc ff ff       	call   f010517f <vprintfmt>
f0105503:	8b 45 ec             	mov    -0x14(%ebp),%eax
f0105506:	c6 00 00             	movb   $0x0,(%eax)
f0105509:	8b 45 f4             	mov    -0xc(%ebp),%eax
f010550c:	83 c4 10             	add    $0x10,%esp
f010550f:	c9                   	leave
f0105510:	c3                   	ret
f0105511:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
f0105516:	eb f7                	jmp    f010550f <vsnprintf+0x45>

f0105518 <snprintf>:
f0105518:	55                   	push   %ebp
f0105519:	89 e5                	mov    %esp,%ebp
f010551b:	83 ec 08             	sub    $0x8,%esp
f010551e:	8d 45 14             	lea    0x14(%ebp),%eax
f0105521:	50                   	push   %eax
f0105522:	ff 75 10             	push   0x10(%ebp)
f0105525:	ff 75 0c             	push   0xc(%ebp)
f0105528:	ff 75 08             	push   0x8(%ebp)
f010552b:	e8 9a ff ff ff       	call   f01054ca <vsnprintf>
f0105530:	c9                   	leave
f0105531:	c3                   	ret

f0105532 <readline>:
f0105532:	55                   	push   %ebp
f0105533:	89 e5                	mov    %esp,%ebp
f0105535:	57                   	push   %edi
f0105536:	56                   	push   %esi
f0105537:	53                   	push   %ebx
f0105538:	83 ec 0c             	sub    $0xc,%esp
f010553b:	8b 45 08             	mov    0x8(%ebp),%eax
f010553e:	85 c0                	test   %eax,%eax
f0105540:	74 11                	je     f0105553 <readline+0x21>
f0105542:	83 ec 08             	sub    $0x8,%esp
f0105545:	50                   	push   %eax
f0105546:	68 c2 74 10 f0       	push   $0xf01074c2
f010554b:	e8 81 e2 ff ff       	call   f01037d1 <cprintf>
f0105550:	83 c4 10             	add    $0x10,%esp
f0105553:	83 ec 0c             	sub    $0xc,%esp
f0105556:	6a 00                	push   $0x0
f0105558:	e8 9d b3 ff ff       	call   f01008fa <iscons>
f010555d:	89 c7                	mov    %eax,%edi
f010555f:	83 c4 10             	add    $0x10,%esp
f0105562:	be 00 00 00 00       	mov    $0x0,%esi
f0105567:	eb 3f                	jmp    f01055a8 <readline+0x76>
f0105569:	83 ec 08             	sub    $0x8,%esp
f010556c:	50                   	push   %eax
f010556d:	68 8c 7c 10 f0       	push   $0xf0107c8c
f0105572:	e8 5a e2 ff ff       	call   f01037d1 <cprintf>
f0105577:	83 c4 10             	add    $0x10,%esp
f010557a:	b8 00 00 00 00       	mov    $0x0,%eax
f010557f:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0105582:	5b                   	pop    %ebx
f0105583:	5e                   	pop    %esi
f0105584:	5f                   	pop    %edi
f0105585:	5d                   	pop    %ebp
f0105586:	c3                   	ret
f0105587:	85 ff                	test   %edi,%edi
f0105589:	75 05                	jne    f0105590 <readline+0x5e>
f010558b:	83 ee 01             	sub    $0x1,%esi
f010558e:	eb 18                	jmp    f01055a8 <readline+0x76>
f0105590:	83 ec 0c             	sub    $0xc,%esp
f0105593:	6a 08                	push   $0x8
f0105595:	e8 3f b3 ff ff       	call   f01008d9 <cputchar>
f010559a:	83 c4 10             	add    $0x10,%esp
f010559d:	eb ec                	jmp    f010558b <readline+0x59>
f010559f:	88 9e a0 1a 19 f0    	mov    %bl,-0xfe6e560(%esi)
f01055a5:	8d 76 01             	lea    0x1(%esi),%esi
f01055a8:	e8 3c b3 ff ff       	call   f01008e9 <getchar>
f01055ad:	89 c3                	mov    %eax,%ebx
f01055af:	85 c0                	test   %eax,%eax
f01055b1:	78 b6                	js     f0105569 <readline+0x37>
f01055b3:	83 f8 08             	cmp    $0x8,%eax
f01055b6:	0f 94 c0             	sete   %al
f01055b9:	83 fb 7f             	cmp    $0x7f,%ebx
f01055bc:	0f 94 c2             	sete   %dl
f01055bf:	08 d0                	or     %dl,%al
f01055c1:	74 04                	je     f01055c7 <readline+0x95>
f01055c3:	85 f6                	test   %esi,%esi
f01055c5:	7f c0                	jg     f0105587 <readline+0x55>
f01055c7:	83 fb 1f             	cmp    $0x1f,%ebx
f01055ca:	7e 1a                	jle    f01055e6 <readline+0xb4>
f01055cc:	81 fe fe 03 00 00    	cmp    $0x3fe,%esi
f01055d2:	7f 12                	jg     f01055e6 <readline+0xb4>
f01055d4:	85 ff                	test   %edi,%edi
f01055d6:	74 c7                	je     f010559f <readline+0x6d>
f01055d8:	83 ec 0c             	sub    $0xc,%esp
f01055db:	53                   	push   %ebx
f01055dc:	e8 f8 b2 ff ff       	call   f01008d9 <cputchar>
f01055e1:	83 c4 10             	add    $0x10,%esp
f01055e4:	eb b9                	jmp    f010559f <readline+0x6d>
f01055e6:	83 fb 0a             	cmp    $0xa,%ebx
f01055e9:	74 05                	je     f01055f0 <readline+0xbe>
f01055eb:	83 fb 0d             	cmp    $0xd,%ebx
f01055ee:	75 b8                	jne    f01055a8 <readline+0x76>
f01055f0:	85 ff                	test   %edi,%edi
f01055f2:	75 11                	jne    f0105605 <readline+0xd3>
f01055f4:	c6 86 a0 1a 19 f0 00 	movb   $0x0,-0xfe6e560(%esi)
f01055fb:	b8 a0 1a 19 f0       	mov    $0xf0191aa0,%eax
f0105600:	e9 7a ff ff ff       	jmp    f010557f <readline+0x4d>
f0105605:	83 ec 0c             	sub    $0xc,%esp
f0105608:	6a 0a                	push   $0xa
f010560a:	e8 ca b2 ff ff       	call   f01008d9 <cputchar>
f010560f:	83 c4 10             	add    $0x10,%esp
f0105612:	eb e0                	jmp    f01055f4 <readline+0xc2>

f0105614 <strlen>:
f0105614:	55                   	push   %ebp
f0105615:	89 e5                	mov    %esp,%ebp
f0105617:	8b 55 08             	mov    0x8(%ebp),%edx
f010561a:	b8 00 00 00 00       	mov    $0x0,%eax
f010561f:	eb 03                	jmp    f0105624 <strlen+0x10>
f0105621:	83 c0 01             	add    $0x1,%eax
f0105624:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
f0105628:	75 f7                	jne    f0105621 <strlen+0xd>
f010562a:	5d                   	pop    %ebp
f010562b:	c3                   	ret

f010562c <strnlen>:
f010562c:	55                   	push   %ebp
f010562d:	89 e5                	mov    %esp,%ebp
f010562f:	8b 4d 08             	mov    0x8(%ebp),%ecx
f0105632:	8b 55 0c             	mov    0xc(%ebp),%edx
f0105635:	b8 00 00 00 00       	mov    $0x0,%eax
f010563a:	eb 03                	jmp    f010563f <strnlen+0x13>
f010563c:	83 c0 01             	add    $0x1,%eax
f010563f:	39 d0                	cmp    %edx,%eax
f0105641:	74 08                	je     f010564b <strnlen+0x1f>
f0105643:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
f0105647:	75 f3                	jne    f010563c <strnlen+0x10>
f0105649:	89 c2                	mov    %eax,%edx
f010564b:	89 d0                	mov    %edx,%eax
f010564d:	5d                   	pop    %ebp
f010564e:	c3                   	ret

f010564f <strcpy>:
f010564f:	55                   	push   %ebp
f0105650:	89 e5                	mov    %esp,%ebp
f0105652:	53                   	push   %ebx
f0105653:	8b 4d 08             	mov    0x8(%ebp),%ecx
f0105656:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0105659:	b8 00 00 00 00       	mov    $0x0,%eax
f010565e:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
f0105662:	88 14 01             	mov    %dl,(%ecx,%eax,1)
f0105665:	83 c0 01             	add    $0x1,%eax
f0105668:	84 d2                	test   %dl,%dl
f010566a:	75 f2                	jne    f010565e <strcpy+0xf>
f010566c:	89 c8                	mov    %ecx,%eax
f010566e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0105671:	c9                   	leave
f0105672:	c3                   	ret

f0105673 <strcat>:
f0105673:	55                   	push   %ebp
f0105674:	89 e5                	mov    %esp,%ebp
f0105676:	53                   	push   %ebx
f0105677:	83 ec 10             	sub    $0x10,%esp
f010567a:	8b 5d 08             	mov    0x8(%ebp),%ebx
f010567d:	53                   	push   %ebx
f010567e:	e8 91 ff ff ff       	call   f0105614 <strlen>
f0105683:	83 c4 08             	add    $0x8,%esp
f0105686:	ff 75 0c             	push   0xc(%ebp)
f0105689:	01 d8                	add    %ebx,%eax
f010568b:	50                   	push   %eax
f010568c:	e8 be ff ff ff       	call   f010564f <strcpy>
f0105691:	89 d8                	mov    %ebx,%eax
f0105693:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0105696:	c9                   	leave
f0105697:	c3                   	ret

f0105698 <strncpy>:
f0105698:	55                   	push   %ebp
f0105699:	89 e5                	mov    %esp,%ebp
f010569b:	56                   	push   %esi
f010569c:	53                   	push   %ebx
f010569d:	8b 75 08             	mov    0x8(%ebp),%esi
f01056a0:	8b 55 0c             	mov    0xc(%ebp),%edx
f01056a3:	89 f3                	mov    %esi,%ebx
f01056a5:	03 5d 10             	add    0x10(%ebp),%ebx
f01056a8:	89 f0                	mov    %esi,%eax
f01056aa:	eb 0f                	jmp    f01056bb <strncpy+0x23>
f01056ac:	83 c0 01             	add    $0x1,%eax
f01056af:	0f b6 0a             	movzbl (%edx),%ecx
f01056b2:	88 48 ff             	mov    %cl,-0x1(%eax)
f01056b5:	80 f9 01             	cmp    $0x1,%cl
f01056b8:	83 da ff             	sbb    $0xffffffff,%edx
f01056bb:	39 d8                	cmp    %ebx,%eax
f01056bd:	75 ed                	jne    f01056ac <strncpy+0x14>
f01056bf:	89 f0                	mov    %esi,%eax
f01056c1:	5b                   	pop    %ebx
f01056c2:	5e                   	pop    %esi
f01056c3:	5d                   	pop    %ebp
f01056c4:	c3                   	ret

f01056c5 <strlcpy>:
f01056c5:	55                   	push   %ebp
f01056c6:	89 e5                	mov    %esp,%ebp
f01056c8:	56                   	push   %esi
f01056c9:	53                   	push   %ebx
f01056ca:	8b 75 08             	mov    0x8(%ebp),%esi
f01056cd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f01056d0:	8b 55 10             	mov    0x10(%ebp),%edx
f01056d3:	89 f0                	mov    %esi,%eax
f01056d5:	85 d2                	test   %edx,%edx
f01056d7:	74 21                	je     f01056fa <strlcpy+0x35>
f01056d9:	8d 44 16 ff          	lea    -0x1(%esi,%edx,1),%eax
f01056dd:	89 f2                	mov    %esi,%edx
f01056df:	eb 09                	jmp    f01056ea <strlcpy+0x25>
f01056e1:	83 c1 01             	add    $0x1,%ecx
f01056e4:	83 c2 01             	add    $0x1,%edx
f01056e7:	88 5a ff             	mov    %bl,-0x1(%edx)
f01056ea:	39 c2                	cmp    %eax,%edx
f01056ec:	74 09                	je     f01056f7 <strlcpy+0x32>
f01056ee:	0f b6 19             	movzbl (%ecx),%ebx
f01056f1:	84 db                	test   %bl,%bl
f01056f3:	75 ec                	jne    f01056e1 <strlcpy+0x1c>
f01056f5:	89 d0                	mov    %edx,%eax
f01056f7:	c6 00 00             	movb   $0x0,(%eax)
f01056fa:	29 f0                	sub    %esi,%eax
f01056fc:	5b                   	pop    %ebx
f01056fd:	5e                   	pop    %esi
f01056fe:	5d                   	pop    %ebp
f01056ff:	c3                   	ret

f0105700 <strcmp>:
f0105700:	55                   	push   %ebp
f0105701:	89 e5                	mov    %esp,%ebp
f0105703:	8b 4d 08             	mov    0x8(%ebp),%ecx
f0105706:	8b 55 0c             	mov    0xc(%ebp),%edx
f0105709:	eb 06                	jmp    f0105711 <strcmp+0x11>
f010570b:	83 c1 01             	add    $0x1,%ecx
f010570e:	83 c2 01             	add    $0x1,%edx
f0105711:	0f b6 01             	movzbl (%ecx),%eax
f0105714:	84 c0                	test   %al,%al
f0105716:	74 04                	je     f010571c <strcmp+0x1c>
f0105718:	3a 02                	cmp    (%edx),%al
f010571a:	74 ef                	je     f010570b <strcmp+0xb>
f010571c:	0f b6 c0             	movzbl %al,%eax
f010571f:	0f b6 12             	movzbl (%edx),%edx
f0105722:	29 d0                	sub    %edx,%eax
f0105724:	5d                   	pop    %ebp
f0105725:	c3                   	ret

f0105726 <strncmp>:
f0105726:	55                   	push   %ebp
f0105727:	89 e5                	mov    %esp,%ebp
f0105729:	53                   	push   %ebx
f010572a:	8b 45 08             	mov    0x8(%ebp),%eax
f010572d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f0105730:	8b 55 10             	mov    0x10(%ebp),%edx
f0105733:	eb 09                	jmp    f010573e <strncmp+0x18>
f0105735:	83 ea 01             	sub    $0x1,%edx
f0105738:	83 c0 01             	add    $0x1,%eax
f010573b:	83 c1 01             	add    $0x1,%ecx
f010573e:	85 d2                	test   %edx,%edx
f0105740:	74 18                	je     f010575a <strncmp+0x34>
f0105742:	0f b6 18             	movzbl (%eax),%ebx
f0105745:	84 db                	test   %bl,%bl
f0105747:	74 04                	je     f010574d <strncmp+0x27>
f0105749:	3a 19                	cmp    (%ecx),%bl
f010574b:	74 e8                	je     f0105735 <strncmp+0xf>
f010574d:	0f b6 00             	movzbl (%eax),%eax
f0105750:	0f b6 11             	movzbl (%ecx),%edx
f0105753:	29 d0                	sub    %edx,%eax
f0105755:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0105758:	c9                   	leave
f0105759:	c3                   	ret
f010575a:	b8 00 00 00 00       	mov    $0x0,%eax
f010575f:	eb f4                	jmp    f0105755 <strncmp+0x2f>

f0105761 <strchr>:
f0105761:	55                   	push   %ebp
f0105762:	89 e5                	mov    %esp,%ebp
f0105764:	8b 45 08             	mov    0x8(%ebp),%eax
f0105767:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
f010576b:	eb 03                	jmp    f0105770 <strchr+0xf>
f010576d:	83 c0 01             	add    $0x1,%eax
f0105770:	0f b6 10             	movzbl (%eax),%edx
f0105773:	84 d2                	test   %dl,%dl
f0105775:	74 06                	je     f010577d <strchr+0x1c>
f0105777:	38 ca                	cmp    %cl,%dl
f0105779:	75 f2                	jne    f010576d <strchr+0xc>
f010577b:	eb 05                	jmp    f0105782 <strchr+0x21>
f010577d:	b8 00 00 00 00       	mov    $0x0,%eax
f0105782:	5d                   	pop    %ebp
f0105783:	c3                   	ret

f0105784 <strfind>:
f0105784:	55                   	push   %ebp
f0105785:	89 e5                	mov    %esp,%ebp
f0105787:	8b 45 08             	mov    0x8(%ebp),%eax
f010578a:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
f010578e:	0f b6 10             	movzbl (%eax),%edx
f0105791:	38 ca                	cmp    %cl,%dl
f0105793:	74 09                	je     f010579e <strfind+0x1a>
f0105795:	84 d2                	test   %dl,%dl
f0105797:	74 05                	je     f010579e <strfind+0x1a>
f0105799:	83 c0 01             	add    $0x1,%eax
f010579c:	eb f0                	jmp    f010578e <strfind+0xa>
f010579e:	5d                   	pop    %ebp
f010579f:	c3                   	ret

f01057a0 <memset>:
f01057a0:	55                   	push   %ebp
f01057a1:	89 e5                	mov    %esp,%ebp
f01057a3:	57                   	push   %edi
f01057a4:	8b 55 08             	mov    0x8(%ebp),%edx
f01057a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
f01057aa:	85 c9                	test   %ecx,%ecx
f01057ac:	74 24                	je     f01057d2 <memset+0x32>
f01057ae:	89 d0                	mov    %edx,%eax
f01057b0:	09 c8                	or     %ecx,%eax
f01057b2:	a8 03                	test   $0x3,%al
f01057b4:	75 14                	jne    f01057ca <memset+0x2a>
f01057b6:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
f01057ba:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
f01057c0:	c1 e9 02             	shr    $0x2,%ecx
f01057c3:	89 d7                	mov    %edx,%edi
f01057c5:	fc                   	cld
f01057c6:	f3 ab                	rep stos %eax,%es:(%edi)
f01057c8:	eb 08                	jmp    f01057d2 <memset+0x32>
f01057ca:	89 d7                	mov    %edx,%edi
f01057cc:	8b 45 0c             	mov    0xc(%ebp),%eax
f01057cf:	fc                   	cld
f01057d0:	f3 aa                	rep stos %al,%es:(%edi)
f01057d2:	89 d0                	mov    %edx,%eax
f01057d4:	8b 7d fc             	mov    -0x4(%ebp),%edi
f01057d7:	c9                   	leave
f01057d8:	c3                   	ret

f01057d9 <memmove>:
f01057d9:	55                   	push   %ebp
f01057da:	89 e5                	mov    %esp,%ebp
f01057dc:	57                   	push   %edi
f01057dd:	56                   	push   %esi
f01057de:	8b 45 08             	mov    0x8(%ebp),%eax
f01057e1:	8b 75 0c             	mov    0xc(%ebp),%esi
f01057e4:	8b 4d 10             	mov    0x10(%ebp),%ecx
f01057e7:	39 c6                	cmp    %eax,%esi
f01057e9:	73 32                	jae    f010581d <memmove+0x44>
f01057eb:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
f01057ee:	39 d0                	cmp    %edx,%eax
f01057f0:	73 2b                	jae    f010581d <memmove+0x44>
f01057f2:	8d 3c 08             	lea    (%eax,%ecx,1),%edi
f01057f5:	89 fe                	mov    %edi,%esi
f01057f7:	09 ce                	or     %ecx,%esi
f01057f9:	09 d6                	or     %edx,%esi
f01057fb:	f7 c6 03 00 00 00    	test   $0x3,%esi
f0105801:	75 0e                	jne    f0105811 <memmove+0x38>
f0105803:	83 ef 04             	sub    $0x4,%edi
f0105806:	8d 72 fc             	lea    -0x4(%edx),%esi
f0105809:	c1 e9 02             	shr    $0x2,%ecx
f010580c:	fd                   	std
f010580d:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
f010580f:	eb 09                	jmp    f010581a <memmove+0x41>
f0105811:	83 ef 01             	sub    $0x1,%edi
f0105814:	8d 72 ff             	lea    -0x1(%edx),%esi
f0105817:	fd                   	std
f0105818:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
f010581a:	fc                   	cld
f010581b:	eb 1a                	jmp    f0105837 <memmove+0x5e>
f010581d:	89 c2                	mov    %eax,%edx
f010581f:	09 ca                	or     %ecx,%edx
f0105821:	09 f2                	or     %esi,%edx
f0105823:	f6 c2 03             	test   $0x3,%dl
f0105826:	75 0a                	jne    f0105832 <memmove+0x59>
f0105828:	c1 e9 02             	shr    $0x2,%ecx
f010582b:	89 c7                	mov    %eax,%edi
f010582d:	fc                   	cld
f010582e:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
f0105830:	eb 05                	jmp    f0105837 <memmove+0x5e>
f0105832:	89 c7                	mov    %eax,%edi
f0105834:	fc                   	cld
f0105835:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
f0105837:	5e                   	pop    %esi
f0105838:	5f                   	pop    %edi
f0105839:	5d                   	pop    %ebp
f010583a:	c3                   	ret

f010583b <memcpy>:
f010583b:	55                   	push   %ebp
f010583c:	89 e5                	mov    %esp,%ebp
f010583e:	83 ec 0c             	sub    $0xc,%esp
f0105841:	ff 75 10             	push   0x10(%ebp)
f0105844:	ff 75 0c             	push   0xc(%ebp)
f0105847:	ff 75 08             	push   0x8(%ebp)
f010584a:	e8 8a ff ff ff       	call   f01057d9 <memmove>
f010584f:	c9                   	leave
f0105850:	c3                   	ret

f0105851 <memcmp>:
f0105851:	55                   	push   %ebp
f0105852:	89 e5                	mov    %esp,%ebp
f0105854:	56                   	push   %esi
f0105855:	53                   	push   %ebx
f0105856:	8b 45 08             	mov    0x8(%ebp),%eax
f0105859:	8b 55 0c             	mov    0xc(%ebp),%edx
f010585c:	89 c6                	mov    %eax,%esi
f010585e:	03 75 10             	add    0x10(%ebp),%esi
f0105861:	eb 06                	jmp    f0105869 <memcmp+0x18>
f0105863:	83 c0 01             	add    $0x1,%eax
f0105866:	83 c2 01             	add    $0x1,%edx
f0105869:	39 f0                	cmp    %esi,%eax
f010586b:	74 14                	je     f0105881 <memcmp+0x30>
f010586d:	0f b6 08             	movzbl (%eax),%ecx
f0105870:	0f b6 1a             	movzbl (%edx),%ebx
f0105873:	38 d9                	cmp    %bl,%cl
f0105875:	74 ec                	je     f0105863 <memcmp+0x12>
f0105877:	0f b6 c1             	movzbl %cl,%eax
f010587a:	0f b6 db             	movzbl %bl,%ebx
f010587d:	29 d8                	sub    %ebx,%eax
f010587f:	eb 05                	jmp    f0105886 <memcmp+0x35>
f0105881:	b8 00 00 00 00       	mov    $0x0,%eax
f0105886:	5b                   	pop    %ebx
f0105887:	5e                   	pop    %esi
f0105888:	5d                   	pop    %ebp
f0105889:	c3                   	ret

f010588a <memfind>:
f010588a:	55                   	push   %ebp
f010588b:	89 e5                	mov    %esp,%ebp
f010588d:	8b 45 08             	mov    0x8(%ebp),%eax
f0105890:	8b 4d 0c             	mov    0xc(%ebp),%ecx
f0105893:	89 c2                	mov    %eax,%edx
f0105895:	03 55 10             	add    0x10(%ebp),%edx
f0105898:	eb 03                	jmp    f010589d <memfind+0x13>
f010589a:	83 c0 01             	add    $0x1,%eax
f010589d:	39 d0                	cmp    %edx,%eax
f010589f:	73 04                	jae    f01058a5 <memfind+0x1b>
f01058a1:	38 08                	cmp    %cl,(%eax)
f01058a3:	75 f5                	jne    f010589a <memfind+0x10>
f01058a5:	5d                   	pop    %ebp
f01058a6:	c3                   	ret

f01058a7 <strtol>:
f01058a7:	55                   	push   %ebp
f01058a8:	89 e5                	mov    %esp,%ebp
f01058aa:	57                   	push   %edi
f01058ab:	56                   	push   %esi
f01058ac:	53                   	push   %ebx
f01058ad:	8b 55 08             	mov    0x8(%ebp),%edx
f01058b0:	8b 5d 10             	mov    0x10(%ebp),%ebx
f01058b3:	eb 03                	jmp    f01058b8 <strtol+0x11>
f01058b5:	83 c2 01             	add    $0x1,%edx
f01058b8:	0f b6 02             	movzbl (%edx),%eax
f01058bb:	3c 20                	cmp    $0x20,%al
f01058bd:	74 f6                	je     f01058b5 <strtol+0xe>
f01058bf:	3c 09                	cmp    $0x9,%al
f01058c1:	74 f2                	je     f01058b5 <strtol+0xe>
f01058c3:	3c 2b                	cmp    $0x2b,%al
f01058c5:	74 2a                	je     f01058f1 <strtol+0x4a>
f01058c7:	bf 00 00 00 00       	mov    $0x0,%edi
f01058cc:	3c 2d                	cmp    $0x2d,%al
f01058ce:	74 2b                	je     f01058fb <strtol+0x54>
f01058d0:	f7 c3 ef ff ff ff    	test   $0xffffffef,%ebx
f01058d6:	75 0f                	jne    f01058e7 <strtol+0x40>
f01058d8:	80 3a 30             	cmpb   $0x30,(%edx)
f01058db:	74 28                	je     f0105905 <strtol+0x5e>
f01058dd:	85 db                	test   %ebx,%ebx
f01058df:	b8 0a 00 00 00       	mov    $0xa,%eax
f01058e4:	0f 44 d8             	cmove  %eax,%ebx
f01058e7:	b9 00 00 00 00       	mov    $0x0,%ecx
f01058ec:	89 5d 10             	mov    %ebx,0x10(%ebp)
f01058ef:	eb 46                	jmp    f0105937 <strtol+0x90>
f01058f1:	83 c2 01             	add    $0x1,%edx
f01058f4:	bf 00 00 00 00       	mov    $0x0,%edi
f01058f9:	eb d5                	jmp    f01058d0 <strtol+0x29>
f01058fb:	83 c2 01             	add    $0x1,%edx
f01058fe:	bf 01 00 00 00       	mov    $0x1,%edi
f0105903:	eb cb                	jmp    f01058d0 <strtol+0x29>
f0105905:	80 7a 01 78          	cmpb   $0x78,0x1(%edx)
f0105909:	74 0e                	je     f0105919 <strtol+0x72>
f010590b:	85 db                	test   %ebx,%ebx
f010590d:	75 d8                	jne    f01058e7 <strtol+0x40>
f010590f:	83 c2 01             	add    $0x1,%edx
f0105912:	bb 08 00 00 00       	mov    $0x8,%ebx
f0105917:	eb ce                	jmp    f01058e7 <strtol+0x40>
f0105919:	83 c2 02             	add    $0x2,%edx
f010591c:	bb 10 00 00 00       	mov    $0x10,%ebx
f0105921:	eb c4                	jmp    f01058e7 <strtol+0x40>
f0105923:	0f be c0             	movsbl %al,%eax
f0105926:	83 e8 30             	sub    $0x30,%eax
f0105929:	3b 45 10             	cmp    0x10(%ebp),%eax
f010592c:	7d 3a                	jge    f0105968 <strtol+0xc1>
f010592e:	83 c2 01             	add    $0x1,%edx
f0105931:	0f af 4d 10          	imul   0x10(%ebp),%ecx
f0105935:	01 c1                	add    %eax,%ecx
f0105937:	0f b6 02             	movzbl (%edx),%eax
f010593a:	8d 70 d0             	lea    -0x30(%eax),%esi
f010593d:	89 f3                	mov    %esi,%ebx
f010593f:	80 fb 09             	cmp    $0x9,%bl
f0105942:	76 df                	jbe    f0105923 <strtol+0x7c>
f0105944:	8d 70 9f             	lea    -0x61(%eax),%esi
f0105947:	89 f3                	mov    %esi,%ebx
f0105949:	80 fb 19             	cmp    $0x19,%bl
f010594c:	77 08                	ja     f0105956 <strtol+0xaf>
f010594e:	0f be c0             	movsbl %al,%eax
f0105951:	83 e8 57             	sub    $0x57,%eax
f0105954:	eb d3                	jmp    f0105929 <strtol+0x82>
f0105956:	8d 70 bf             	lea    -0x41(%eax),%esi
f0105959:	89 f3                	mov    %esi,%ebx
f010595b:	80 fb 19             	cmp    $0x19,%bl
f010595e:	77 08                	ja     f0105968 <strtol+0xc1>
f0105960:	0f be c0             	movsbl %al,%eax
f0105963:	83 e8 37             	sub    $0x37,%eax
f0105966:	eb c1                	jmp    f0105929 <strtol+0x82>
f0105968:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
f010596c:	74 05                	je     f0105973 <strtol+0xcc>
f010596e:	8b 45 0c             	mov    0xc(%ebp),%eax
f0105971:	89 10                	mov    %edx,(%eax)
f0105973:	89 c8                	mov    %ecx,%eax
f0105975:	f7 d8                	neg    %eax
f0105977:	85 ff                	test   %edi,%edi
f0105979:	0f 45 c8             	cmovne %eax,%ecx
f010597c:	89 c8                	mov    %ecx,%eax
f010597e:	5b                   	pop    %ebx
f010597f:	5e                   	pop    %esi
f0105980:	5f                   	pop    %edi
f0105981:	5d                   	pop    %ebp
f0105982:	c3                   	ret
f0105983:	90                   	nop

f0105984 <mpentry_start>:
f0105984:	fa                   	cli
f0105985:	31 c0                	xor    %eax,%eax
f0105987:	8e d8                	mov    %eax,%ds
f0105989:	8e c0                	mov    %eax,%es
f010598b:	8e d0                	mov    %eax,%ss
f010598d:	0f 01 16             	lgdtl  (%esi)
f0105990:	7c 70                	jl     f0105a02 <gdtdesc+0x2>
f0105992:	0f 20 c0             	mov    %cr0,%eax
f0105995:	66 83 c8 01          	or     $0x1,%ax
f0105999:	0f 22 c0             	mov    %eax,%cr0
f010599c:	66 ea 20 70 00 00    	ljmpw  $0x0,$0x7020
f01059a2:	08 00                	or     %al,(%eax)

f01059a4 <start32>:
f01059a4:	66 b8 10 00          	mov    $0x10,%ax
f01059a8:	8e d8                	mov    %eax,%ds
f01059aa:	8e c0                	mov    %eax,%es
f01059ac:	8e d0                	mov    %eax,%ss
f01059ae:	66 b8 00 00          	mov    $0x0,%ax
f01059b2:	8e e0                	mov    %eax,%fs
f01059b4:	8e e8                	mov    %eax,%gs
f01059b6:	b8 00 10 11 00       	mov    $0x111000,%eax
f01059bb:	0f 22 d8             	mov    %eax,%cr3
f01059be:	0f 20 e0             	mov    %cr4,%eax
f01059c1:	83 c8 10             	or     $0x10,%eax
f01059c4:	0f 22 e0             	mov    %eax,%cr4
f01059c7:	0f 20 c0             	mov    %cr0,%eax
f01059ca:	0d 01 00 01 80       	or     $0x80010001,%eax
f01059cf:	0f 22 c0             	mov    %eax,%cr0
f01059d2:	8b 25 04 10 19 f0    	mov    0xf0191004,%esp
f01059d8:	bd 00 00 00 00       	mov    $0x0,%ebp
f01059dd:	b8 39 02 10 f0       	mov    $0xf0100239,%eax
f01059e2:	ff d0                	call   *%eax

f01059e4 <spin>:
f01059e4:	eb fe                	jmp    f01059e4 <spin>
f01059e6:	66 90                	xchg   %ax,%ax

f01059e8 <gdt>:
	...
f01059f0:	ff                   	(bad)
f01059f1:	ff 00                	incl   (%eax)
f01059f3:	00 00                	add    %al,(%eax)
f01059f5:	9a cf 00 ff ff 00 00 	lcall  $0x0,$0xffff00cf
f01059fc:	00                   	.byte 0
f01059fd:	92                   	xchg   %eax,%edx
f01059fe:	cf                   	iret
	...

f0105a00 <gdtdesc>:
f0105a00:	17                   	pop    %ss
f0105a01:	00 64 70 00          	add    %ah,0x0(%eax,%esi,2)
	...

f0105a06 <mpentry_end>:
f0105a06:	90                   	nop

f0105a07 <inb>:
f0105a07:	89 c2                	mov    %eax,%edx
f0105a09:	ec                   	in     (%dx),%al
f0105a0a:	c3                   	ret

f0105a0b <outb>:
f0105a0b:	89 c1                	mov    %eax,%ecx
f0105a0d:	89 d0                	mov    %edx,%eax
f0105a0f:	89 ca                	mov    %ecx,%edx
f0105a11:	ee                   	out    %al,(%dx)
f0105a12:	c3                   	ret

f0105a13 <sum>:
f0105a13:	55                   	push   %ebp
f0105a14:	89 e5                	mov    %esp,%ebp
f0105a16:	56                   	push   %esi
f0105a17:	53                   	push   %ebx
f0105a18:	89 c6                	mov    %eax,%esi
f0105a1a:	b8 00 00 00 00       	mov    $0x0,%eax
f0105a1f:	b9 00 00 00 00       	mov    $0x0,%ecx
f0105a24:	eb 09                	jmp    f0105a2f <sum+0x1c>
f0105a26:	0f b6 1c 0e          	movzbl (%esi,%ecx,1),%ebx
f0105a2a:	01 d8                	add    %ebx,%eax
f0105a2c:	83 c1 01             	add    $0x1,%ecx
f0105a2f:	39 d1                	cmp    %edx,%ecx
f0105a31:	7c f3                	jl     f0105a26 <sum+0x13>
f0105a33:	5b                   	pop    %ebx
f0105a34:	5e                   	pop    %esi
f0105a35:	5d                   	pop    %ebp
f0105a36:	c3                   	ret

f0105a37 <_kaddr>:
f0105a37:	55                   	push   %ebp
f0105a38:	89 e5                	mov    %esp,%ebp
f0105a3a:	53                   	push   %ebx
f0105a3b:	83 ec 04             	sub    $0x4,%esp
f0105a3e:	89 cb                	mov    %ecx,%ebx
f0105a40:	c1 eb 0c             	shr    $0xc,%ebx
f0105a43:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f0105a49:	73 0b                	jae    f0105a56 <_kaddr+0x1f>
f0105a4b:	8d 81 00 00 00 f0    	lea    -0x10000000(%ecx),%eax
f0105a51:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0105a54:	c9                   	leave
f0105a55:	c3                   	ret
f0105a56:	51                   	push   %ecx
f0105a57:	68 0c 65 10 f0       	push   $0xf010650c
f0105a5c:	52                   	push   %edx
f0105a5d:	50                   	push   %eax
f0105a5e:	e8 07 a6 ff ff       	call   f010006a <_panic>

f0105a63 <mpsearch1>:
f0105a63:	55                   	push   %ebp
f0105a64:	89 e5                	mov    %esp,%ebp
f0105a66:	57                   	push   %edi
f0105a67:	56                   	push   %esi
f0105a68:	53                   	push   %ebx
f0105a69:	83 ec 0c             	sub    $0xc,%esp
f0105a6c:	89 c7                	mov    %eax,%edi
f0105a6e:	89 d6                	mov    %edx,%esi
f0105a70:	89 c1                	mov    %eax,%ecx
f0105a72:	ba 56 00 00 00       	mov    $0x56,%edx
f0105a77:	b8 9c 7c 10 f0       	mov    $0xf0107c9c,%eax
f0105a7c:	e8 b6 ff ff ff       	call   f0105a37 <_kaddr>
f0105a81:	89 c3                	mov    %eax,%ebx
f0105a83:	8d 0c 3e             	lea    (%esi,%edi,1),%ecx
f0105a86:	ba 56 00 00 00       	mov    $0x56,%edx
f0105a8b:	b8 9c 7c 10 f0       	mov    $0xf0107c9c,%eax
f0105a90:	e8 a2 ff ff ff       	call   f0105a37 <_kaddr>
f0105a95:	89 c6                	mov    %eax,%esi
f0105a97:	eb 03                	jmp    f0105a9c <mpsearch1+0x39>
f0105a99:	83 c3 10             	add    $0x10,%ebx
f0105a9c:	39 f3                	cmp    %esi,%ebx
f0105a9e:	73 29                	jae    f0105ac9 <mpsearch1+0x66>
f0105aa0:	83 ec 04             	sub    $0x4,%esp
f0105aa3:	6a 04                	push   $0x4
f0105aa5:	68 ac 7c 10 f0       	push   $0xf0107cac
f0105aaa:	53                   	push   %ebx
f0105aab:	e8 a1 fd ff ff       	call   f0105851 <memcmp>
f0105ab0:	83 c4 10             	add    $0x10,%esp
f0105ab3:	85 c0                	test   %eax,%eax
f0105ab5:	75 e2                	jne    f0105a99 <mpsearch1+0x36>
f0105ab7:	ba 10 00 00 00       	mov    $0x10,%edx
f0105abc:	89 d8                	mov    %ebx,%eax
f0105abe:	e8 50 ff ff ff       	call   f0105a13 <sum>
f0105ac3:	84 c0                	test   %al,%al
f0105ac5:	75 d2                	jne    f0105a99 <mpsearch1+0x36>
f0105ac7:	eb 05                	jmp    f0105ace <mpsearch1+0x6b>
f0105ac9:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105ace:	89 d8                	mov    %ebx,%eax
f0105ad0:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0105ad3:	5b                   	pop    %ebx
f0105ad4:	5e                   	pop    %esi
f0105ad5:	5f                   	pop    %edi
f0105ad6:	5d                   	pop    %ebp
f0105ad7:	c3                   	ret

f0105ad8 <mpsearch>:
f0105ad8:	55                   	push   %ebp
f0105ad9:	89 e5                	mov    %esp,%ebp
f0105adb:	83 ec 08             	sub    $0x8,%esp
f0105ade:	b9 00 04 00 00       	mov    $0x400,%ecx
f0105ae3:	ba 6e 00 00 00       	mov    $0x6e,%edx
f0105ae8:	b8 9c 7c 10 f0       	mov    $0xf0107c9c,%eax
f0105aed:	e8 45 ff ff ff       	call   f0105a37 <_kaddr>
f0105af2:	0f b7 50 0e          	movzwl 0xe(%eax),%edx
f0105af6:	85 d2                	test   %edx,%edx
f0105af8:	74 24                	je     f0105b1e <mpsearch+0x46>
f0105afa:	89 d0                	mov    %edx,%eax
f0105afc:	c1 e0 04             	shl    $0x4,%eax
f0105aff:	ba 00 04 00 00       	mov    $0x400,%edx
f0105b04:	e8 5a ff ff ff       	call   f0105a63 <mpsearch1>
f0105b09:	85 c0                	test   %eax,%eax
f0105b0b:	75 0f                	jne    f0105b1c <mpsearch+0x44>
f0105b0d:	ba 00 00 01 00       	mov    $0x10000,%edx
f0105b12:	b8 00 00 0f 00       	mov    $0xf0000,%eax
f0105b17:	e8 47 ff ff ff       	call   f0105a63 <mpsearch1>
f0105b1c:	c9                   	leave
f0105b1d:	c3                   	ret
f0105b1e:	0f b7 40 13          	movzwl 0x13(%eax),%eax
f0105b22:	c1 e0 0a             	shl    $0xa,%eax
f0105b25:	2d 00 04 00 00       	sub    $0x400,%eax
f0105b2a:	ba 00 04 00 00       	mov    $0x400,%edx
f0105b2f:	e8 2f ff ff ff       	call   f0105a63 <mpsearch1>
f0105b34:	85 c0                	test   %eax,%eax
f0105b36:	75 e4                	jne    f0105b1c <mpsearch+0x44>
f0105b38:	eb d3                	jmp    f0105b0d <mpsearch+0x35>

f0105b3a <mpconfig>:
f0105b3a:	55                   	push   %ebp
f0105b3b:	89 e5                	mov    %esp,%ebp
f0105b3d:	57                   	push   %edi
f0105b3e:	56                   	push   %esi
f0105b3f:	53                   	push   %ebx
f0105b40:	83 ec 1c             	sub    $0x1c,%esp
f0105b43:	89 45 e4             	mov    %eax,-0x1c(%ebp)
f0105b46:	e8 8d ff ff ff       	call   f0105ad8 <mpsearch>
f0105b4b:	89 c6                	mov    %eax,%esi
f0105b4d:	85 c0                	test   %eax,%eax
f0105b4f:	0f 84 ef 00 00 00    	je     f0105c44 <mpconfig+0x10a>
f0105b55:	8b 48 04             	mov    0x4(%eax),%ecx
f0105b58:	85 c9                	test   %ecx,%ecx
f0105b5a:	74 6e                	je     f0105bca <mpconfig+0x90>
f0105b5c:	80 78 0b 00          	cmpb   $0x0,0xb(%eax)
f0105b60:	75 68                	jne    f0105bca <mpconfig+0x90>
f0105b62:	ba 8f 00 00 00       	mov    $0x8f,%edx
f0105b67:	b8 9c 7c 10 f0       	mov    $0xf0107c9c,%eax
f0105b6c:	e8 c6 fe ff ff       	call   f0105a37 <_kaddr>
f0105b71:	89 c3                	mov    %eax,%ebx
f0105b73:	83 ec 04             	sub    $0x4,%esp
f0105b76:	6a 04                	push   $0x4
f0105b78:	68 b1 7c 10 f0       	push   $0xf0107cb1
f0105b7d:	50                   	push   %eax
f0105b7e:	e8 ce fc ff ff       	call   f0105851 <memcmp>
f0105b83:	83 c4 10             	add    $0x10,%esp
f0105b86:	85 c0                	test   %eax,%eax
f0105b88:	75 57                	jne    f0105be1 <mpconfig+0xa7>
f0105b8a:	0f b7 7b 04          	movzwl 0x4(%ebx),%edi
f0105b8e:	0f b7 d7             	movzwl %di,%edx
f0105b91:	89 d8                	mov    %ebx,%eax
f0105b93:	e8 7b fe ff ff       	call   f0105a13 <sum>
f0105b98:	84 c0                	test   %al,%al
f0105b9a:	75 5c                	jne    f0105bf8 <mpconfig+0xbe>
f0105b9c:	0f b6 43 06          	movzbl 0x6(%ebx),%eax
f0105ba0:	3c 01                	cmp    $0x1,%al
f0105ba2:	74 04                	je     f0105ba8 <mpconfig+0x6e>
f0105ba4:	3c 04                	cmp    $0x4,%al
f0105ba6:	75 67                	jne    f0105c0f <mpconfig+0xd5>
f0105ba8:	0f b7 53 28          	movzwl 0x28(%ebx),%edx
f0105bac:	0f b7 c7             	movzwl %di,%eax
f0105baf:	01 d8                	add    %ebx,%eax
f0105bb1:	e8 5d fe ff ff       	call   f0105a13 <sum>
f0105bb6:	02 43 2a             	add    0x2a(%ebx),%al
f0105bb9:	75 6f                	jne    f0105c2a <mpconfig+0xf0>
f0105bbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0105bbe:	89 30                	mov    %esi,(%eax)
f0105bc0:	89 d8                	mov    %ebx,%eax
f0105bc2:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0105bc5:	5b                   	pop    %ebx
f0105bc6:	5e                   	pop    %esi
f0105bc7:	5f                   	pop    %edi
f0105bc8:	5d                   	pop    %ebp
f0105bc9:	c3                   	ret
f0105bca:	83 ec 0c             	sub    $0xc,%esp
f0105bcd:	68 94 71 10 f0       	push   $0xf0107194
f0105bd2:	e8 fa db ff ff       	call   f01037d1 <cprintf>
f0105bd7:	83 c4 10             	add    $0x10,%esp
f0105bda:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105bdf:	eb df                	jmp    f0105bc0 <mpconfig+0x86>
f0105be1:	83 ec 0c             	sub    $0xc,%esp
f0105be4:	68 c4 71 10 f0       	push   $0xf01071c4
f0105be9:	e8 e3 db ff ff       	call   f01037d1 <cprintf>
f0105bee:	83 c4 10             	add    $0x10,%esp
f0105bf1:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105bf6:	eb c8                	jmp    f0105bc0 <mpconfig+0x86>
f0105bf8:	83 ec 0c             	sub    $0xc,%esp
f0105bfb:	68 f8 71 10 f0       	push   $0xf01071f8
f0105c00:	e8 cc db ff ff       	call   f01037d1 <cprintf>
f0105c05:	83 c4 10             	add    $0x10,%esp
f0105c08:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105c0d:	eb b1                	jmp    f0105bc0 <mpconfig+0x86>
f0105c0f:	83 ec 08             	sub    $0x8,%esp
f0105c12:	0f b6 c0             	movzbl %al,%eax
f0105c15:	50                   	push   %eax
f0105c16:	68 1c 72 10 f0       	push   $0xf010721c
f0105c1b:	e8 b1 db ff ff       	call   f01037d1 <cprintf>
f0105c20:	83 c4 10             	add    $0x10,%esp
f0105c23:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105c28:	eb 96                	jmp    f0105bc0 <mpconfig+0x86>
f0105c2a:	83 ec 0c             	sub    $0xc,%esp
f0105c2d:	68 3c 72 10 f0       	push   $0xf010723c
f0105c32:	e8 9a db ff ff       	call   f01037d1 <cprintf>
f0105c37:	83 c4 10             	add    $0x10,%esp
f0105c3a:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105c3f:	e9 7c ff ff ff       	jmp    f0105bc0 <mpconfig+0x86>
f0105c44:	89 c3                	mov    %eax,%ebx
f0105c46:	e9 75 ff ff ff       	jmp    f0105bc0 <mpconfig+0x86>

f0105c4b <mp_init>:
f0105c4b:	55                   	push   %ebp
f0105c4c:	89 e5                	mov    %esp,%ebp
f0105c4e:	57                   	push   %edi
f0105c4f:	56                   	push   %esi
f0105c50:	53                   	push   %ebx
f0105c51:	83 ec 1c             	sub    $0x1c,%esp
f0105c54:	c7 05 08 20 1d f0 20 	movl   $0xf01d2020,0xf01d2008
f0105c5b:	20 1d f0 
f0105c5e:	8d 45 e4             	lea    -0x1c(%ebp),%eax
f0105c61:	e8 d4 fe ff ff       	call   f0105b3a <mpconfig>
f0105c66:	85 c0                	test   %eax,%eax
f0105c68:	0f 84 e5 00 00 00    	je     f0105d53 <mp_init+0x108>
f0105c6e:	89 c7                	mov    %eax,%edi
f0105c70:	c7 05 04 20 1d f0 01 	movl   $0x1,0xf01d2004
f0105c77:	00 00 00 
f0105c7a:	8b 40 24             	mov    0x24(%eax),%eax
f0105c7d:	a3 c4 23 1d f0       	mov    %eax,0xf01d23c4
f0105c82:	8d 77 2c             	lea    0x2c(%edi),%esi
f0105c85:	bb 00 00 00 00       	mov    $0x0,%ebx
f0105c8a:	eb 38                	jmp    f0105cc4 <mp_init+0x79>
f0105c8c:	f6 46 03 02          	testb  $0x2,0x3(%esi)
f0105c90:	74 11                	je     f0105ca3 <mp_init+0x58>
f0105c92:	6b 05 00 20 1d f0 74 	imul   $0x74,0xf01d2000,%eax
f0105c99:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f0105c9e:	a3 08 20 1d f0       	mov    %eax,0xf01d2008
f0105ca3:	a1 00 20 1d f0       	mov    0xf01d2000,%eax
f0105ca8:	83 f8 07             	cmp    $0x7,%eax
f0105cab:	7f 33                	jg     f0105ce0 <mp_init+0x95>
f0105cad:	6b d0 74             	imul   $0x74,%eax,%edx
f0105cb0:	88 82 20 20 1d f0    	mov    %al,-0xfe2dfe0(%edx)
f0105cb6:	83 c0 01             	add    $0x1,%eax
f0105cb9:	a3 00 20 1d f0       	mov    %eax,0xf01d2000
f0105cbe:	83 c6 14             	add    $0x14,%esi
f0105cc1:	83 c3 01             	add    $0x1,%ebx
f0105cc4:	0f b7 47 22          	movzwl 0x22(%edi),%eax
f0105cc8:	39 c3                	cmp    %eax,%ebx
f0105cca:	73 4f                	jae    f0105d1b <mp_init+0xd0>
f0105ccc:	0f b6 06             	movzbl (%esi),%eax
f0105ccf:	84 c0                	test   %al,%al
f0105cd1:	74 b9                	je     f0105c8c <mp_init+0x41>
f0105cd3:	8d 50 ff             	lea    -0x1(%eax),%edx
f0105cd6:	80 fa 03             	cmp    $0x3,%dl
f0105cd9:	77 1c                	ja     f0105cf7 <mp_init+0xac>
f0105cdb:	83 c6 08             	add    $0x8,%esi
f0105cde:	eb e1                	jmp    f0105cc1 <mp_init+0x76>
f0105ce0:	83 ec 08             	sub    $0x8,%esp
f0105ce3:	0f b6 46 01          	movzbl 0x1(%esi),%eax
f0105ce7:	50                   	push   %eax
f0105ce8:	68 6c 72 10 f0       	push   $0xf010726c
f0105ced:	e8 df da ff ff       	call   f01037d1 <cprintf>
f0105cf2:	83 c4 10             	add    $0x10,%esp
f0105cf5:	eb c7                	jmp    f0105cbe <mp_init+0x73>
f0105cf7:	83 ec 08             	sub    $0x8,%esp
f0105cfa:	0f b6 c0             	movzbl %al,%eax
f0105cfd:	50                   	push   %eax
f0105cfe:	68 94 72 10 f0       	push   $0xf0107294
f0105d03:	e8 c9 da ff ff       	call   f01037d1 <cprintf>
f0105d08:	c7 05 04 20 1d f0 00 	movl   $0x0,0xf01d2004
f0105d0f:	00 00 00 
f0105d12:	0f b7 5f 22          	movzwl 0x22(%edi),%ebx
f0105d16:	83 c4 10             	add    $0x10,%esp
f0105d19:	eb a6                	jmp    f0105cc1 <mp_init+0x76>
f0105d1b:	a1 08 20 1d f0       	mov    0xf01d2008,%eax
f0105d20:	c7 40 04 01 00 00 00 	movl   $0x1,0x4(%eax)
f0105d27:	83 3d 04 20 1d f0 00 	cmpl   $0x0,0xf01d2004
f0105d2e:	74 2b                	je     f0105d5b <mp_init+0x110>
f0105d30:	83 ec 04             	sub    $0x4,%esp
f0105d33:	ff 35 00 20 1d f0    	push   0xf01d2000
f0105d39:	0f b6 00             	movzbl (%eax),%eax
f0105d3c:	50                   	push   %eax
f0105d3d:	68 b6 7c 10 f0       	push   $0xf0107cb6
f0105d42:	e8 8a da ff ff       	call   f01037d1 <cprintf>
f0105d47:	83 c4 10             	add    $0x10,%esp
f0105d4a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f0105d4d:	80 78 0c 00          	cmpb   $0x0,0xc(%eax)
f0105d51:	75 2e                	jne    f0105d81 <mp_init+0x136>
f0105d53:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0105d56:	5b                   	pop    %ebx
f0105d57:	5e                   	pop    %esi
f0105d58:	5f                   	pop    %edi
f0105d59:	5d                   	pop    %ebp
f0105d5a:	c3                   	ret
f0105d5b:	c7 05 00 20 1d f0 01 	movl   $0x1,0xf01d2000
f0105d62:	00 00 00 
f0105d65:	c7 05 c4 23 1d f0 00 	movl   $0x0,0xf01d23c4
f0105d6c:	00 00 00 
f0105d6f:	83 ec 0c             	sub    $0xc,%esp
f0105d72:	68 b4 72 10 f0       	push   $0xf01072b4
f0105d77:	e8 55 da ff ff       	call   f01037d1 <cprintf>
f0105d7c:	83 c4 10             	add    $0x10,%esp
f0105d7f:	eb d2                	jmp    f0105d53 <mp_init+0x108>
f0105d81:	83 ec 0c             	sub    $0xc,%esp
f0105d84:	68 e0 72 10 f0       	push   $0xf01072e0
f0105d89:	e8 43 da ff ff       	call   f01037d1 <cprintf>
f0105d8e:	ba 70 00 00 00       	mov    $0x70,%edx
f0105d93:	b8 22 00 00 00       	mov    $0x22,%eax
f0105d98:	e8 6e fc ff ff       	call   f0105a0b <outb>
f0105d9d:	b8 23 00 00 00       	mov    $0x23,%eax
f0105da2:	e8 60 fc ff ff       	call   f0105a07 <inb>
f0105da7:	83 c8 01             	or     $0x1,%eax
f0105daa:	0f b6 d0             	movzbl %al,%edx
f0105dad:	b8 23 00 00 00       	mov    $0x23,%eax
f0105db2:	e8 54 fc ff ff       	call   f0105a0b <outb>
f0105db7:	83 c4 10             	add    $0x10,%esp
f0105dba:	eb 97                	jmp    f0105d53 <mp_init+0x108>

f0105dbc <outb>:
f0105dbc:	89 c1                	mov    %eax,%ecx
f0105dbe:	89 d0                	mov    %edx,%eax
f0105dc0:	89 ca                	mov    %ecx,%edx
f0105dc2:	ee                   	out    %al,(%dx)
f0105dc3:	c3                   	ret

f0105dc4 <lapicw>:
f0105dc4:	8b 0d c0 23 1d f0    	mov    0xf01d23c0,%ecx
f0105dca:	8d 04 81             	lea    (%ecx,%eax,4),%eax
f0105dcd:	89 10                	mov    %edx,(%eax)
f0105dcf:	a1 c0 23 1d f0       	mov    0xf01d23c0,%eax
f0105dd4:	8b 40 20             	mov    0x20(%eax),%eax
f0105dd7:	c3                   	ret

f0105dd8 <_kaddr>:
f0105dd8:	55                   	push   %ebp
f0105dd9:	89 e5                	mov    %esp,%ebp
f0105ddb:	53                   	push   %ebx
f0105ddc:	83 ec 04             	sub    $0x4,%esp
f0105ddf:	89 cb                	mov    %ecx,%ebx
f0105de1:	c1 eb 0c             	shr    $0xc,%ebx
f0105de4:	3b 1d 60 12 19 f0    	cmp    0xf0191260,%ebx
f0105dea:	73 0b                	jae    f0105df7 <_kaddr+0x1f>
f0105dec:	8d 81 00 00 00 f0    	lea    -0x10000000(%ecx),%eax
f0105df2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f0105df5:	c9                   	leave
f0105df6:	c3                   	ret
f0105df7:	51                   	push   %ecx
f0105df8:	68 0c 65 10 f0       	push   $0xf010650c
f0105dfd:	52                   	push   %edx
f0105dfe:	50                   	push   %eax
f0105dff:	e8 66 a2 ff ff       	call   f010006a <_panic>

f0105e04 <cpunum>:
f0105e04:	8b 15 c0 23 1d f0    	mov    0xf01d23c0,%edx
f0105e0a:	b8 00 00 00 00       	mov    $0x0,%eax
f0105e0f:	85 d2                	test   %edx,%edx
f0105e11:	74 06                	je     f0105e19 <cpunum+0x15>
f0105e13:	8b 42 20             	mov    0x20(%edx),%eax
f0105e16:	c1 e8 18             	shr    $0x18,%eax
f0105e19:	c3                   	ret

f0105e1a <lapic_init>:
f0105e1a:	a1 c4 23 1d f0       	mov    0xf01d23c4,%eax
f0105e1f:	85 c0                	test   %eax,%eax
f0105e21:	75 01                	jne    f0105e24 <lapic_init+0xa>
f0105e23:	c3                   	ret
f0105e24:	55                   	push   %ebp
f0105e25:	89 e5                	mov    %esp,%ebp
f0105e27:	83 ec 10             	sub    $0x10,%esp
f0105e2a:	68 00 10 00 00       	push   $0x1000
f0105e2f:	50                   	push   %eax
f0105e30:	e8 2a bf ff ff       	call   f0101d5f <mmio_map_region>
f0105e35:	a3 c0 23 1d f0       	mov    %eax,0xf01d23c0
f0105e3a:	ba 27 01 00 00       	mov    $0x127,%edx
f0105e3f:	b8 3c 00 00 00       	mov    $0x3c,%eax
f0105e44:	e8 7b ff ff ff       	call   f0105dc4 <lapicw>
f0105e49:	ba 0b 00 00 00       	mov    $0xb,%edx
f0105e4e:	b8 f8 00 00 00       	mov    $0xf8,%eax
f0105e53:	e8 6c ff ff ff       	call   f0105dc4 <lapicw>
f0105e58:	ba 20 00 02 00       	mov    $0x20020,%edx
f0105e5d:	b8 c8 00 00 00       	mov    $0xc8,%eax
f0105e62:	e8 5d ff ff ff       	call   f0105dc4 <lapicw>
f0105e67:	ba 80 96 98 00       	mov    $0x989680,%edx
f0105e6c:	b8 e0 00 00 00       	mov    $0xe0,%eax
f0105e71:	e8 4e ff ff ff       	call   f0105dc4 <lapicw>
f0105e76:	e8 89 ff ff ff       	call   f0105e04 <cpunum>
f0105e7b:	6b c0 74             	imul   $0x74,%eax,%eax
f0105e7e:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f0105e83:	83 c4 10             	add    $0x10,%esp
f0105e86:	39 05 08 20 1d f0    	cmp    %eax,0xf01d2008
f0105e8c:	74 0f                	je     f0105e9d <lapic_init+0x83>
f0105e8e:	ba 00 00 01 00       	mov    $0x10000,%edx
f0105e93:	b8 d4 00 00 00       	mov    $0xd4,%eax
f0105e98:	e8 27 ff ff ff       	call   f0105dc4 <lapicw>
f0105e9d:	ba 00 00 01 00       	mov    $0x10000,%edx
f0105ea2:	b8 d8 00 00 00       	mov    $0xd8,%eax
f0105ea7:	e8 18 ff ff ff       	call   f0105dc4 <lapicw>
f0105eac:	a1 c0 23 1d f0       	mov    0xf01d23c0,%eax
f0105eb1:	8b 40 30             	mov    0x30(%eax),%eax
f0105eb4:	a9 00 00 fc 00       	test   $0xfc0000,%eax
f0105eb9:	75 7c                	jne    f0105f37 <lapic_init+0x11d>
f0105ebb:	ba 33 00 00 00       	mov    $0x33,%edx
f0105ec0:	b8 dc 00 00 00       	mov    $0xdc,%eax
f0105ec5:	e8 fa fe ff ff       	call   f0105dc4 <lapicw>
f0105eca:	ba 00 00 00 00       	mov    $0x0,%edx
f0105ecf:	b8 a0 00 00 00       	mov    $0xa0,%eax
f0105ed4:	e8 eb fe ff ff       	call   f0105dc4 <lapicw>
f0105ed9:	ba 00 00 00 00       	mov    $0x0,%edx
f0105ede:	b8 a0 00 00 00       	mov    $0xa0,%eax
f0105ee3:	e8 dc fe ff ff       	call   f0105dc4 <lapicw>
f0105ee8:	ba 00 00 00 00       	mov    $0x0,%edx
f0105eed:	b8 2c 00 00 00       	mov    $0x2c,%eax
f0105ef2:	e8 cd fe ff ff       	call   f0105dc4 <lapicw>
f0105ef7:	ba 00 00 00 00       	mov    $0x0,%edx
f0105efc:	b8 c4 00 00 00       	mov    $0xc4,%eax
f0105f01:	e8 be fe ff ff       	call   f0105dc4 <lapicw>
f0105f06:	ba 00 85 08 00       	mov    $0x88500,%edx
f0105f0b:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0105f10:	e8 af fe ff ff       	call   f0105dc4 <lapicw>
f0105f15:	8b 15 c0 23 1d f0    	mov    0xf01d23c0,%edx
f0105f1b:	8b 82 00 03 00 00    	mov    0x300(%edx),%eax
f0105f21:	f6 c4 10             	test   $0x10,%ah
f0105f24:	75 f5                	jne    f0105f1b <lapic_init+0x101>
f0105f26:	ba 00 00 00 00       	mov    $0x0,%edx
f0105f2b:	b8 20 00 00 00       	mov    $0x20,%eax
f0105f30:	e8 8f fe ff ff       	call   f0105dc4 <lapicw>
f0105f35:	c9                   	leave
f0105f36:	c3                   	ret
f0105f37:	ba 00 00 01 00       	mov    $0x10000,%edx
f0105f3c:	b8 d0 00 00 00       	mov    $0xd0,%eax
f0105f41:	e8 7e fe ff ff       	call   f0105dc4 <lapicw>
f0105f46:	e9 70 ff ff ff       	jmp    f0105ebb <lapic_init+0xa1>

f0105f4b <lapic_eoi>:
f0105f4b:	83 3d c0 23 1d f0 00 	cmpl   $0x0,0xf01d23c0
f0105f52:	74 17                	je     f0105f6b <lapic_eoi+0x20>
f0105f54:	55                   	push   %ebp
f0105f55:	89 e5                	mov    %esp,%ebp
f0105f57:	83 ec 08             	sub    $0x8,%esp
f0105f5a:	ba 00 00 00 00       	mov    $0x0,%edx
f0105f5f:	b8 2c 00 00 00       	mov    $0x2c,%eax
f0105f64:	e8 5b fe ff ff       	call   f0105dc4 <lapicw>
f0105f69:	c9                   	leave
f0105f6a:	c3                   	ret
f0105f6b:	c3                   	ret

f0105f6c <lapic_startap>:
f0105f6c:	55                   	push   %ebp
f0105f6d:	89 e5                	mov    %esp,%ebp
f0105f6f:	56                   	push   %esi
f0105f70:	53                   	push   %ebx
f0105f71:	8b 75 08             	mov    0x8(%ebp),%esi
f0105f74:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0105f77:	ba 0f 00 00 00       	mov    $0xf,%edx
f0105f7c:	b8 70 00 00 00       	mov    $0x70,%eax
f0105f81:	e8 36 fe ff ff       	call   f0105dbc <outb>
f0105f86:	ba 0a 00 00 00       	mov    $0xa,%edx
f0105f8b:	b8 71 00 00 00       	mov    $0x71,%eax
f0105f90:	e8 27 fe ff ff       	call   f0105dbc <outb>
f0105f95:	b9 67 04 00 00       	mov    $0x467,%ecx
f0105f9a:	ba 98 00 00 00       	mov    $0x98,%edx
f0105f9f:	b8 d3 7c 10 f0       	mov    $0xf0107cd3,%eax
f0105fa4:	e8 2f fe ff ff       	call   f0105dd8 <_kaddr>
f0105fa9:	66 c7 00 00 00       	movw   $0x0,(%eax)
f0105fae:	89 da                	mov    %ebx,%edx
f0105fb0:	c1 ea 04             	shr    $0x4,%edx
f0105fb3:	66 89 50 02          	mov    %dx,0x2(%eax)
f0105fb7:	c1 e6 18             	shl    $0x18,%esi
f0105fba:	89 f2                	mov    %esi,%edx
f0105fbc:	b8 c4 00 00 00       	mov    $0xc4,%eax
f0105fc1:	e8 fe fd ff ff       	call   f0105dc4 <lapicw>
f0105fc6:	ba 00 c5 00 00       	mov    $0xc500,%edx
f0105fcb:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0105fd0:	e8 ef fd ff ff       	call   f0105dc4 <lapicw>
f0105fd5:	ba 00 85 00 00       	mov    $0x8500,%edx
f0105fda:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0105fdf:	e8 e0 fd ff ff       	call   f0105dc4 <lapicw>
f0105fe4:	c1 eb 0c             	shr    $0xc,%ebx
f0105fe7:	80 cf 06             	or     $0x6,%bh
f0105fea:	89 f2                	mov    %esi,%edx
f0105fec:	b8 c4 00 00 00       	mov    $0xc4,%eax
f0105ff1:	e8 ce fd ff ff       	call   f0105dc4 <lapicw>
f0105ff6:	89 da                	mov    %ebx,%edx
f0105ff8:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0105ffd:	e8 c2 fd ff ff       	call   f0105dc4 <lapicw>
f0106002:	89 f2                	mov    %esi,%edx
f0106004:	b8 c4 00 00 00       	mov    $0xc4,%eax
f0106009:	e8 b6 fd ff ff       	call   f0105dc4 <lapicw>
f010600e:	89 da                	mov    %ebx,%edx
f0106010:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0106015:	e8 aa fd ff ff       	call   f0105dc4 <lapicw>
f010601a:	5b                   	pop    %ebx
f010601b:	5e                   	pop    %esi
f010601c:	5d                   	pop    %ebp
f010601d:	c3                   	ret

f010601e <lapic_ipi>:
f010601e:	55                   	push   %ebp
f010601f:	89 e5                	mov    %esp,%ebp
f0106021:	83 ec 08             	sub    $0x8,%esp
f0106024:	8b 55 08             	mov    0x8(%ebp),%edx
f0106027:	81 ca 00 00 0c 00    	or     $0xc0000,%edx
f010602d:	b8 c0 00 00 00       	mov    $0xc0,%eax
f0106032:	e8 8d fd ff ff       	call   f0105dc4 <lapicw>
f0106037:	8b 15 c0 23 1d f0    	mov    0xf01d23c0,%edx
f010603d:	8b 82 00 03 00 00    	mov    0x300(%edx),%eax
f0106043:	f6 c4 10             	test   $0x10,%ah
f0106046:	75 f5                	jne    f010603d <lapic_ipi+0x1f>
f0106048:	c9                   	leave
f0106049:	c3                   	ret

f010604a <xchg>:
f010604a:	89 c1                	mov    %eax,%ecx
f010604c:	89 d0                	mov    %edx,%eax
f010604e:	f0 87 01             	lock xchg %eax,(%ecx)
f0106051:	c3                   	ret

f0106052 <get_caller_pcs>:
f0106052:	89 ea                	mov    %ebp,%edx
f0106054:	b9 00 00 00 00       	mov    $0x0,%ecx
f0106059:	81 fa ff ff 7f ef    	cmp    $0xef7fffff,%edx
f010605f:	76 3b                	jbe    f010609c <get_caller_pcs+0x4a>
f0106061:	83 f9 09             	cmp    $0x9,%ecx
f0106064:	7f 36                	jg     f010609c <get_caller_pcs+0x4a>
f0106066:	55                   	push   %ebp
f0106067:	89 e5                	mov    %esp,%ebp
f0106069:	53                   	push   %ebx
f010606a:	8b 5a 04             	mov    0x4(%edx),%ebx
f010606d:	89 1c 88             	mov    %ebx,(%eax,%ecx,4)
f0106070:	8b 12                	mov    (%edx),%edx
f0106072:	83 c1 01             	add    $0x1,%ecx
f0106075:	81 fa ff ff 7f ef    	cmp    $0xef7fffff,%edx
f010607b:	76 05                	jbe    f0106082 <get_caller_pcs+0x30>
f010607d:	83 f9 09             	cmp    $0x9,%ecx
f0106080:	7e e8                	jle    f010606a <get_caller_pcs+0x18>
f0106082:	8d 14 88             	lea    (%eax,%ecx,4),%edx
f0106085:	83 c0 28             	add    $0x28,%eax
f0106088:	eb 09                	jmp    f0106093 <get_caller_pcs+0x41>
f010608a:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
f0106090:	83 c2 04             	add    $0x4,%edx
f0106093:	39 c2                	cmp    %eax,%edx
f0106095:	75 f3                	jne    f010608a <get_caller_pcs+0x38>
f0106097:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f010609a:	c9                   	leave
f010609b:	c3                   	ret
f010609c:	8d 14 88             	lea    (%eax,%ecx,4),%edx
f010609f:	83 c0 28             	add    $0x28,%eax
f01060a2:	eb 09                	jmp    f01060ad <get_caller_pcs+0x5b>
f01060a4:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
f01060aa:	83 c2 04             	add    $0x4,%edx
f01060ad:	39 c2                	cmp    %eax,%edx
f01060af:	75 f3                	jne    f01060a4 <get_caller_pcs+0x52>
f01060b1:	c3                   	ret

f01060b2 <holding>:
f01060b2:	83 38 00             	cmpl   $0x0,(%eax)
f01060b5:	75 06                	jne    f01060bd <holding+0xb>
f01060b7:	b8 00 00 00 00       	mov    $0x0,%eax
f01060bc:	c3                   	ret
f01060bd:	55                   	push   %ebp
f01060be:	89 e5                	mov    %esp,%ebp
f01060c0:	53                   	push   %ebx
f01060c1:	83 ec 04             	sub    $0x4,%esp
f01060c4:	8b 58 08             	mov    0x8(%eax),%ebx
f01060c7:	e8 38 fd ff ff       	call   f0105e04 <cpunum>
f01060cc:	6b c0 74             	imul   $0x74,%eax,%eax
f01060cf:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f01060d4:	39 c3                	cmp    %eax,%ebx
f01060d6:	0f 94 c0             	sete   %al
f01060d9:	0f b6 c0             	movzbl %al,%eax
f01060dc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f01060df:	c9                   	leave
f01060e0:	c3                   	ret

f01060e1 <__spin_initlock>:
f01060e1:	55                   	push   %ebp
f01060e2:	89 e5                	mov    %esp,%ebp
f01060e4:	8b 45 08             	mov    0x8(%ebp),%eax
f01060e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
f01060ed:	8b 55 0c             	mov    0xc(%ebp),%edx
f01060f0:	89 50 04             	mov    %edx,0x4(%eax)
f01060f3:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
f01060fa:	5d                   	pop    %ebp
f01060fb:	c3                   	ret

f01060fc <spin_lock>:
f01060fc:	55                   	push   %ebp
f01060fd:	89 e5                	mov    %esp,%ebp
f01060ff:	53                   	push   %ebx
f0106100:	83 ec 04             	sub    $0x4,%esp
f0106103:	8b 5d 08             	mov    0x8(%ebp),%ebx
f0106106:	89 d8                	mov    %ebx,%eax
f0106108:	e8 a5 ff ff ff       	call   f01060b2 <holding>
f010610d:	85 c0                	test   %eax,%eax
f010610f:	74 20                	je     f0106131 <spin_lock+0x35>
f0106111:	8b 5b 04             	mov    0x4(%ebx),%ebx
f0106114:	e8 eb fc ff ff       	call   f0105e04 <cpunum>
f0106119:	83 ec 0c             	sub    $0xc,%esp
f010611c:	53                   	push   %ebx
f010611d:	50                   	push   %eax
f010611e:	68 24 73 10 f0       	push   $0xf0107324
f0106123:	6a 41                	push   $0x41
f0106125:	68 e0 7c 10 f0       	push   $0xf0107ce0
f010612a:	e8 3b 9f ff ff       	call   f010006a <_panic>
f010612f:	f3 90                	pause
f0106131:	ba 01 00 00 00       	mov    $0x1,%edx
f0106136:	89 d8                	mov    %ebx,%eax
f0106138:	e8 0d ff ff ff       	call   f010604a <xchg>
f010613d:	85 c0                	test   %eax,%eax
f010613f:	75 ee                	jne    f010612f <spin_lock+0x33>
f0106141:	e8 be fc ff ff       	call   f0105e04 <cpunum>
f0106146:	6b c0 74             	imul   $0x74,%eax,%eax
f0106149:	05 20 20 1d f0       	add    $0xf01d2020,%eax
f010614e:	89 43 08             	mov    %eax,0x8(%ebx)
f0106151:	8d 43 0c             	lea    0xc(%ebx),%eax
f0106154:	e8 f9 fe ff ff       	call   f0106052 <get_caller_pcs>
f0106159:	8b 5d fc             	mov    -0x4(%ebp),%ebx
f010615c:	c9                   	leave
f010615d:	c3                   	ret

f010615e <spin_unlock>:
f010615e:	55                   	push   %ebp
f010615f:	89 e5                	mov    %esp,%ebp
f0106161:	57                   	push   %edi
f0106162:	56                   	push   %esi
f0106163:	53                   	push   %ebx
f0106164:	83 ec 5c             	sub    $0x5c,%esp
f0106167:	8b 75 08             	mov    0x8(%ebp),%esi
f010616a:	89 f0                	mov    %esi,%eax
f010616c:	e8 41 ff ff ff       	call   f01060b2 <holding>
f0106171:	85 c0                	test   %eax,%eax
f0106173:	74 22                	je     f0106197 <spin_unlock+0x39>
f0106175:	c7 46 0c 00 00 00 00 	movl   $0x0,0xc(%esi)
f010617c:	c7 46 08 00 00 00 00 	movl   $0x0,0x8(%esi)
f0106183:	ba 00 00 00 00       	mov    $0x0,%edx
f0106188:	89 f0                	mov    %esi,%eax
f010618a:	e8 bb fe ff ff       	call   f010604a <xchg>
f010618f:	8d 65 f4             	lea    -0xc(%ebp),%esp
f0106192:	5b                   	pop    %ebx
f0106193:	5e                   	pop    %esi
f0106194:	5f                   	pop    %edi
f0106195:	5d                   	pop    %ebp
f0106196:	c3                   	ret
f0106197:	83 ec 04             	sub    $0x4,%esp
f010619a:	6a 28                	push   $0x28
f010619c:	8d 46 0c             	lea    0xc(%esi),%eax
f010619f:	50                   	push   %eax
f01061a0:	8d 5d c0             	lea    -0x40(%ebp),%ebx
f01061a3:	53                   	push   %ebx
f01061a4:	e8 30 f6 ff ff       	call   f01057d9 <memmove>
f01061a9:	8b 46 08             	mov    0x8(%esi),%eax
f01061ac:	0f b6 38             	movzbl (%eax),%edi
f01061af:	8b 76 04             	mov    0x4(%esi),%esi
f01061b2:	e8 4d fc ff ff       	call   f0105e04 <cpunum>
f01061b7:	57                   	push   %edi
f01061b8:	56                   	push   %esi
f01061b9:	50                   	push   %eax
f01061ba:	68 50 73 10 f0       	push   $0xf0107350
f01061bf:	e8 0d d6 ff ff       	call   f01037d1 <cprintf>
f01061c4:	8d 7d e8             	lea    -0x18(%ebp),%edi
f01061c7:	83 c4 20             	add    $0x20,%esp
f01061ca:	8d 75 a8             	lea    -0x58(%ebp),%esi
f01061cd:	eb 1c                	jmp    f01061eb <spin_unlock+0x8d>
f01061cf:	83 ec 08             	sub    $0x8,%esp
f01061d2:	8b 45 a4             	mov    -0x5c(%ebp),%eax
f01061d5:	ff 30                	push   (%eax)
f01061d7:	68 07 7d 10 f0       	push   $0xf0107d07
f01061dc:	e8 f0 d5 ff ff       	call   f01037d1 <cprintf>
f01061e1:	83 c4 10             	add    $0x10,%esp
f01061e4:	83 c3 04             	add    $0x4,%ebx
f01061e7:	39 fb                	cmp    %edi,%ebx
f01061e9:	74 44                	je     f010622f <spin_unlock+0xd1>
f01061eb:	89 5d a4             	mov    %ebx,-0x5c(%ebp)
f01061ee:	8b 03                	mov    (%ebx),%eax
f01061f0:	85 c0                	test   %eax,%eax
f01061f2:	74 3b                	je     f010622f <spin_unlock+0xd1>
f01061f4:	83 ec 08             	sub    $0x8,%esp
f01061f7:	56                   	push   %esi
f01061f8:	50                   	push   %eax
f01061f9:	e8 6a eb ff ff       	call   f0104d68 <debuginfo_eip>
f01061fe:	83 c4 10             	add    $0x10,%esp
f0106201:	85 c0                	test   %eax,%eax
f0106203:	78 ca                	js     f01061cf <spin_unlock+0x71>
f0106205:	8b 45 a4             	mov    -0x5c(%ebp),%eax
f0106208:	8b 00                	mov    (%eax),%eax
f010620a:	83 ec 04             	sub    $0x4,%esp
f010620d:	89 c2                	mov    %eax,%edx
f010620f:	2b 55 b8             	sub    -0x48(%ebp),%edx
f0106212:	52                   	push   %edx
f0106213:	ff 75 b0             	push   -0x50(%ebp)
f0106216:	ff 75 b4             	push   -0x4c(%ebp)
f0106219:	ff 75 ac             	push   -0x54(%ebp)
f010621c:	ff 75 a8             	push   -0x58(%ebp)
f010621f:	50                   	push   %eax
f0106220:	68 f0 7c 10 f0       	push   $0xf0107cf0
f0106225:	e8 a7 d5 ff ff       	call   f01037d1 <cprintf>
f010622a:	83 c4 20             	add    $0x20,%esp
f010622d:	eb b5                	jmp    f01061e4 <spin_unlock+0x86>
f010622f:	83 ec 04             	sub    $0x4,%esp
f0106232:	68 0f 7d 10 f0       	push   $0xf0107d0f
f0106237:	6a 6f                	push   $0x6f
f0106239:	68 e0 7c 10 f0       	push   $0xf0107ce0
f010623e:	e8 27 9e ff ff       	call   f010006a <_panic>
f0106243:	66 90                	xchg   %ax,%ax
f0106245:	66 90                	xchg   %ax,%ax
f0106247:	66 90                	xchg   %ax,%ax
f0106249:	66 90                	xchg   %ax,%ax
f010624b:	66 90                	xchg   %ax,%ax
f010624d:	66 90                	xchg   %ax,%ax
f010624f:	90                   	nop

f0106250 <__udivdi3>:
f0106250:	f3 0f 1e fb          	endbr32
f0106254:	55                   	push   %ebp
f0106255:	89 e5                	mov    %esp,%ebp
f0106257:	57                   	push   %edi
f0106258:	56                   	push   %esi
f0106259:	53                   	push   %ebx
f010625a:	83 ec 1c             	sub    $0x1c,%esp
f010625d:	8b 7d 08             	mov    0x8(%ebp),%edi
f0106260:	8b 45 14             	mov    0x14(%ebp),%eax
f0106263:	8b 75 0c             	mov    0xc(%ebp),%esi
f0106266:	8b 5d 10             	mov    0x10(%ebp),%ebx
f0106269:	89 7d e4             	mov    %edi,-0x1c(%ebp)
f010626c:	85 c0                	test   %eax,%eax
f010626e:	75 20                	jne    f0106290 <__udivdi3+0x40>
f0106270:	39 de                	cmp    %ebx,%esi
f0106272:	73 54                	jae    f01062c8 <__udivdi3+0x78>
f0106274:	89 f8                	mov    %edi,%eax
f0106276:	31 ff                	xor    %edi,%edi
f0106278:	89 f2                	mov    %esi,%edx
f010627a:	f7 f3                	div    %ebx
f010627c:	89 fa                	mov    %edi,%edx
f010627e:	83 c4 1c             	add    $0x1c,%esp
f0106281:	5b                   	pop    %ebx
f0106282:	5e                   	pop    %esi
f0106283:	5f                   	pop    %edi
f0106284:	5d                   	pop    %ebp
f0106285:	c3                   	ret
f0106286:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
f010628d:	00 
f010628e:	66 90                	xchg   %ax,%ax
f0106290:	39 c6                	cmp    %eax,%esi
f0106292:	73 14                	jae    f01062a8 <__udivdi3+0x58>
f0106294:	31 ff                	xor    %edi,%edi
f0106296:	31 c0                	xor    %eax,%eax
f0106298:	89 fa                	mov    %edi,%edx
f010629a:	83 c4 1c             	add    $0x1c,%esp
f010629d:	5b                   	pop    %ebx
f010629e:	5e                   	pop    %esi
f010629f:	5f                   	pop    %edi
f01062a0:	5d                   	pop    %ebp
f01062a1:	c3                   	ret
f01062a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
f01062a8:	0f bd f8             	bsr    %eax,%edi
f01062ab:	83 f7 1f             	xor    $0x1f,%edi
f01062ae:	75 48                	jne    f01062f8 <__udivdi3+0xa8>
f01062b0:	39 f0                	cmp    %esi,%eax
f01062b2:	72 07                	jb     f01062bb <__udivdi3+0x6b>
f01062b4:	31 c0                	xor    %eax,%eax
f01062b6:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
f01062b9:	72 dd                	jb     f0106298 <__udivdi3+0x48>
f01062bb:	b8 01 00 00 00       	mov    $0x1,%eax
f01062c0:	eb d6                	jmp    f0106298 <__udivdi3+0x48>
f01062c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
f01062c8:	89 d9                	mov    %ebx,%ecx
f01062ca:	85 db                	test   %ebx,%ebx
f01062cc:	75 0b                	jne    f01062d9 <__udivdi3+0x89>
f01062ce:	b8 01 00 00 00       	mov    $0x1,%eax
f01062d3:	31 d2                	xor    %edx,%edx
f01062d5:	f7 f3                	div    %ebx
f01062d7:	89 c1                	mov    %eax,%ecx
f01062d9:	31 d2                	xor    %edx,%edx
f01062db:	89 f0                	mov    %esi,%eax
f01062dd:	f7 f1                	div    %ecx
f01062df:	89 c6                	mov    %eax,%esi
f01062e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
f01062e4:	89 f7                	mov    %esi,%edi
f01062e6:	f7 f1                	div    %ecx
f01062e8:	89 fa                	mov    %edi,%edx
f01062ea:	83 c4 1c             	add    $0x1c,%esp
f01062ed:	5b                   	pop    %ebx
f01062ee:	5e                   	pop    %esi
f01062ef:	5f                   	pop    %edi
f01062f0:	5d                   	pop    %ebp
f01062f1:	c3                   	ret
f01062f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
f01062f8:	89 f9                	mov    %edi,%ecx
f01062fa:	ba 20 00 00 00       	mov    $0x20,%edx
f01062ff:	29 fa                	sub    %edi,%edx
f0106301:	d3 e0                	shl    %cl,%eax
f0106303:	89 45 e0             	mov    %eax,-0x20(%ebp)
f0106306:	89 d1                	mov    %edx,%ecx
f0106308:	89 d8                	mov    %ebx,%eax
f010630a:	d3 e8                	shr    %cl,%eax
f010630c:	89 c1                	mov    %eax,%ecx
f010630e:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0106311:	09 c1                	or     %eax,%ecx
f0106313:	89 f0                	mov    %esi,%eax
f0106315:	89 4d e0             	mov    %ecx,-0x20(%ebp)
f0106318:	89 f9                	mov    %edi,%ecx
f010631a:	d3 e3                	shl    %cl,%ebx
f010631c:	89 d1                	mov    %edx,%ecx
f010631e:	d3 e8                	shr    %cl,%eax
f0106320:	89 5d dc             	mov    %ebx,-0x24(%ebp)
f0106323:	89 f9                	mov    %edi,%ecx
f0106325:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
f0106328:	d3 e6                	shl    %cl,%esi
f010632a:	89 d1                	mov    %edx,%ecx
f010632c:	d3 eb                	shr    %cl,%ebx
f010632e:	09 f3                	or     %esi,%ebx
f0106330:	89 c6                	mov    %eax,%esi
f0106332:	89 f2                	mov    %esi,%edx
f0106334:	89 d8                	mov    %ebx,%eax
f0106336:	f7 75 e0             	divl   -0x20(%ebp)
f0106339:	89 d6                	mov    %edx,%esi
f010633b:	89 c3                	mov    %eax,%ebx
f010633d:	f7 65 dc             	mull   -0x24(%ebp)
f0106340:	89 55 e0             	mov    %edx,-0x20(%ebp)
f0106343:	39 d6                	cmp    %edx,%esi
f0106345:	72 21                	jb     f0106368 <__udivdi3+0x118>
f0106347:	8b 55 e4             	mov    -0x1c(%ebp),%edx
f010634a:	89 f9                	mov    %edi,%ecx
f010634c:	d3 e2                	shl    %cl,%edx
f010634e:	39 c2                	cmp    %eax,%edx
f0106350:	73 07                	jae    f0106359 <__udivdi3+0x109>
f0106352:	8b 55 e0             	mov    -0x20(%ebp),%edx
f0106355:	39 d6                	cmp    %edx,%esi
f0106357:	74 0f                	je     f0106368 <__udivdi3+0x118>
f0106359:	89 d8                	mov    %ebx,%eax
f010635b:	31 ff                	xor    %edi,%edi
f010635d:	e9 36 ff ff ff       	jmp    f0106298 <__udivdi3+0x48>
f0106362:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
f0106368:	8d 43 ff             	lea    -0x1(%ebx),%eax
f010636b:	31 ff                	xor    %edi,%edi
f010636d:	e9 26 ff ff ff       	jmp    f0106298 <__udivdi3+0x48>
f0106372:	66 90                	xchg   %ax,%ax
f0106374:	66 90                	xchg   %ax,%ax
f0106376:	66 90                	xchg   %ax,%ax
f0106378:	66 90                	xchg   %ax,%ax
f010637a:	66 90                	xchg   %ax,%ax
f010637c:	66 90                	xchg   %ax,%ax
f010637e:	66 90                	xchg   %ax,%ax

f0106380 <__umoddi3>:
f0106380:	f3 0f 1e fb          	endbr32
f0106384:	55                   	push   %ebp
f0106385:	89 e5                	mov    %esp,%ebp
f0106387:	57                   	push   %edi
f0106388:	56                   	push   %esi
f0106389:	53                   	push   %ebx
f010638a:	83 ec 2c             	sub    $0x2c,%esp
f010638d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
f0106390:	8b 45 14             	mov    0x14(%ebp),%eax
f0106393:	8b 75 08             	mov    0x8(%ebp),%esi
f0106396:	8b 7d 10             	mov    0x10(%ebp),%edi
f0106399:	89 da                	mov    %ebx,%edx
f010639b:	85 c0                	test   %eax,%eax
f010639d:	75 19                	jne    f01063b8 <__umoddi3+0x38>
f010639f:	39 fb                	cmp    %edi,%ebx
f01063a1:	73 5d                	jae    f0106400 <__umoddi3+0x80>
f01063a3:	89 f0                	mov    %esi,%eax
f01063a5:	f7 f7                	div    %edi
f01063a7:	89 d0                	mov    %edx,%eax
f01063a9:	31 d2                	xor    %edx,%edx
f01063ab:	83 c4 2c             	add    $0x2c,%esp
f01063ae:	5b                   	pop    %ebx
f01063af:	5e                   	pop    %esi
f01063b0:	5f                   	pop    %edi
f01063b1:	5d                   	pop    %ebp
f01063b2:	c3                   	ret
f01063b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
f01063b8:	89 75 e0             	mov    %esi,-0x20(%ebp)
f01063bb:	39 c3                	cmp    %eax,%ebx
f01063bd:	73 11                	jae    f01063d0 <__umoddi3+0x50>
f01063bf:	89 f0                	mov    %esi,%eax
f01063c1:	83 c4 2c             	add    $0x2c,%esp
f01063c4:	5b                   	pop    %ebx
f01063c5:	5e                   	pop    %esi
f01063c6:	5f                   	pop    %edi
f01063c7:	5d                   	pop    %ebp
f01063c8:	c3                   	ret
f01063c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
f01063d0:	0f bd c8             	bsr    %eax,%ecx
f01063d3:	83 f1 1f             	xor    $0x1f,%ecx
f01063d6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
f01063d9:	75 45                	jne    f0106420 <__umoddi3+0xa0>
f01063db:	39 d8                	cmp    %ebx,%eax
f01063dd:	0f 82 d5 00 00 00    	jb     f01064b8 <__umoddi3+0x138>
f01063e3:	39 fe                	cmp    %edi,%esi
f01063e5:	0f 83 cd 00 00 00    	jae    f01064b8 <__umoddi3+0x138>
f01063eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
f01063ee:	83 c4 2c             	add    $0x2c,%esp
f01063f1:	5b                   	pop    %ebx
f01063f2:	5e                   	pop    %esi
f01063f3:	5f                   	pop    %edi
f01063f4:	5d                   	pop    %ebp
f01063f5:	c3                   	ret
f01063f6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
f01063fd:	00 
f01063fe:	66 90                	xchg   %ax,%ax
f0106400:	89 f9                	mov    %edi,%ecx
f0106402:	85 ff                	test   %edi,%edi
f0106404:	75 0b                	jne    f0106411 <__umoddi3+0x91>
f0106406:	b8 01 00 00 00       	mov    $0x1,%eax
f010640b:	31 d2                	xor    %edx,%edx
f010640d:	f7 f7                	div    %edi
f010640f:	89 c1                	mov    %eax,%ecx
f0106411:	89 d8                	mov    %ebx,%eax
f0106413:	31 d2                	xor    %edx,%edx
f0106415:	f7 f1                	div    %ecx
f0106417:	89 f0                	mov    %esi,%eax
f0106419:	f7 f1                	div    %ecx
f010641b:	eb 8a                	jmp    f01063a7 <__umoddi3+0x27>
f010641d:	8d 76 00             	lea    0x0(%esi),%esi
f0106420:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
f0106423:	ba 20 00 00 00       	mov    $0x20,%edx
f0106428:	29 ca                	sub    %ecx,%edx
f010642a:	d3 e0                	shl    %cl,%eax
f010642c:	89 45 dc             	mov    %eax,-0x24(%ebp)
f010642f:	89 d1                	mov    %edx,%ecx
f0106431:	89 f8                	mov    %edi,%eax
f0106433:	d3 e8                	shr    %cl,%eax
f0106435:	89 55 e0             	mov    %edx,-0x20(%ebp)
f0106438:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
f010643c:	89 c2                	mov    %eax,%edx
f010643e:	8b 45 dc             	mov    -0x24(%ebp),%eax
f0106441:	d3 e7                	shl    %cl,%edi
f0106443:	09 c2                	or     %eax,%edx
f0106445:	8b 45 e0             	mov    -0x20(%ebp),%eax
f0106448:	89 7d d8             	mov    %edi,-0x28(%ebp)
f010644b:	89 f7                	mov    %esi,%edi
f010644d:	89 55 dc             	mov    %edx,-0x24(%ebp)
f0106450:	89 da                	mov    %ebx,%edx
f0106452:	89 c1                	mov    %eax,%ecx
f0106454:	d3 ea                	shr    %cl,%edx
f0106456:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
f010645a:	d3 e3                	shl    %cl,%ebx
f010645c:	89 c1                	mov    %eax,%ecx
f010645e:	d3 ef                	shr    %cl,%edi
f0106460:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
f0106464:	89 f8                	mov    %edi,%eax
f0106466:	d3 e6                	shl    %cl,%esi
f0106468:	09 d8                	or     %ebx,%eax
f010646a:	f7 75 dc             	divl   -0x24(%ebp)
f010646d:	89 d3                	mov    %edx,%ebx
f010646f:	89 75 d4             	mov    %esi,-0x2c(%ebp)
f0106472:	89 f7                	mov    %esi,%edi
f0106474:	f7 65 d8             	mull   -0x28(%ebp)
f0106477:	89 c6                	mov    %eax,%esi
f0106479:	89 d1                	mov    %edx,%ecx
f010647b:	39 d3                	cmp    %edx,%ebx
f010647d:	72 06                	jb     f0106485 <__umoddi3+0x105>
f010647f:	75 0e                	jne    f010648f <__umoddi3+0x10f>
f0106481:	39 c7                	cmp    %eax,%edi
f0106483:	73 0a                	jae    f010648f <__umoddi3+0x10f>
f0106485:	2b 45 d8             	sub    -0x28(%ebp),%eax
f0106488:	1b 55 dc             	sbb    -0x24(%ebp),%edx
f010648b:	89 d1                	mov    %edx,%ecx
f010648d:	89 c6                	mov    %eax,%esi
f010648f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
f0106492:	8b 7d e4             	mov    -0x1c(%ebp),%edi
f0106495:	29 f0                	sub    %esi,%eax
f0106497:	19 cb                	sbb    %ecx,%ebx
f0106499:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
f010649d:	89 da                	mov    %ebx,%edx
f010649f:	d3 e2                	shl    %cl,%edx
f01064a1:	89 f9                	mov    %edi,%ecx
f01064a3:	d3 e8                	shr    %cl,%eax
f01064a5:	d3 eb                	shr    %cl,%ebx
f01064a7:	09 d0                	or     %edx,%eax
f01064a9:	89 da                	mov    %ebx,%edx
f01064ab:	83 c4 2c             	add    $0x2c,%esp
f01064ae:	5b                   	pop    %ebx
f01064af:	5e                   	pop    %esi
f01064b0:	5f                   	pop    %edi
f01064b1:	5d                   	pop    %ebp
f01064b2:	c3                   	ret
f01064b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
f01064b8:	89 da                	mov    %ebx,%edx
f01064ba:	29 fe                	sub    %edi,%esi
f01064bc:	19 c2                	sbb    %eax,%edx
f01064be:	89 75 e0             	mov    %esi,-0x20(%ebp)
f01064c1:	e9 25 ff ff ff       	jmp    f01063eb <__umoddi3+0x6b>
