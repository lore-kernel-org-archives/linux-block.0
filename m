Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645446;
	b=BNsEg0AyntwIu5ZdNHG9SYlzsY7TQ5iUPCsleQPeCkZPH/1xRCywdDu8RSFveEtJFT/E
	 We8U6LUiMHYQKa7cYcE+ZzxlKo10RwSqDJ5sqzAzgI95n4vycDu3brcm8zzMmtdtd7raj
	 ZEbAVKZzf+7CgHaTkrra6M7BhMdGeza3abBaCDd+0dBoxI33QSMFIdgcLxcixdcc73iCV
	 cN90xltNpbNSOsL/V/vOVRb6Dj7lv83XtGIPK93/PmBJzSCAY2D8vQJiflaHEc+Q9aWe0
	 AV+f8FhV9olIQ0eS0RYxCMbREe+IxNrOylX+OMwZxlw2gvRNLuzFcFkPXBAP7jkPzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4P/4jJfBEPaLbOnNdmTTr2yM/PdcoFoVnClbEeDfiE=;
	b=DzT0BbmvbK4+csgZ+6o/xVsHFg9s5EcJlh3V7gXndmZVUqescYmf8w6CFe4iCvCpp5/e
	 t+CC0ERIH0hPnd+E7EZ4w01NWEPWXvk3rRqOre9HyUf4No2jajP1/noSgsoljxtMpzzh3
	 Fc3g63TzzkzC4VnUvoTJRd2zsYzPKg1VrJCQ9xddbvUpG0WdRtb88CSIoIZ464nXaCJx+
	 gyxYDxiXwK5qMKMGbNCxZw2E8L3HkgEfn0FjtkVLwo7leJ5ILUTz5k2V01UDjyTWTK+lb
	 gnYec00k46Ezx7aJpvwYdJ5UZIaZhLc+Vjo6tk2fmacTcpIFhYmvUy7E9xeNICLPPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kr8qHAyz;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2243606A681
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 12:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2243606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kr8qHAyz
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 7D95424010D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 13:10:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796645442;
	bh=C4P/4jJfBEPaLbOnNdmTTr2yM/PdcoFoVnClbEeDfiE=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=kr8qHAyz+paPIDN2bOuytjfTKLNVaRjN1elf9XiRuxh9wDfdAH9BVbvsNF6ge5M8O
	 b9YUA6Xyr2FZV3+DgfzZo6eTQhw/Rtf1Uc2P1hN8UqR9rs3qty9X+8xwhe+AqmDxZH
	 v8pBLGGWPCbATKZw5X2LZHVLKGHBLLMOnsmrCdsA4No4TW/Gq6Rzcg68c+B3DwP1VI
	 hKCpDRXJHmQsSuDmhRqqZKQDPVkn824gE4245mLEv48K1hdtKTDmP9RZL0F4NapBls
	 IrinoXNokqp+8p07/coXYvxCb4jr1xAbaZFZDYf/WNHxktqWS3ulCGbdHkT0GU99jM
	 24pf2YG2fNQgg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jjgsq2llzz9rxF;
	Mon,  7 Dec 2026 13:10:39 +0100 (CET)
Date: Mon, 07 Dec 2026 12:10:41 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 70sp <70sp@protonmail.com>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Johnathan Chan <johnathanc@novasilicon.dev>
Subject: =?US-ASCII?Q?Re=3A_=5BREGRESSION=5D_DMAR_fault_?=
 =?US-ASCII?Q?by_Intel_H97_SATA_controller_?=
 =?US-ASCII?Q?since_=22block=3A_Increase_BLK=5FDE?=
 =?US-ASCII?Q?F=5FMAX=5FSECTORS=5FCAP=22_=286=2E17-rc1=29?=
In-Reply-To: <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <awSs5Cw3hFkf4O4T@ryzen> <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info> <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info> <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org> <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev> <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info> <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de> <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com> <8be5db5c24af59ff7f83a1b9de978953@posteo.de> <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
Message-ID: <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Am 06=2E12=2E2026 15:25 schrieb Laurence Oberman:
> On Sun, 2026-12-06 at 13:06 +0000, Tobias Laas wrote:
>> Am 04=2E12=2E2026 14:22 schrieb Laurence Oberman:
>> > On Fri, 2026-12-04 at 12:47 +0000, Tobias Laas wrote:
>> > > Am 4=2E Dezember 2026 09:51:41 MEZ schrieb Thorsten Leemhuis
>> > > <regressions@leemhuis=2Einfo>:
>> > > > On 12/1/26 10:04, Baolu Lu wrote:
>> > > > > I noticed that there is a similar fix here
>> > > > >
>> > > > > https://lore=2Ekernel=2Eorg/linux-iommu/20260929151832=2E80069-=
1-
>> > > > > johnathanc@novasilicon=2Edev/
>> > > >
>> > > > I might have missed something, but it looks like this is
>> > > > stalled
>> > > > again=2E
>> > > > And no wonder, even I feel uncertain here, as there are
>> > > > multiple
>> > > > threads
>> > > > and fixes (some of them similar) for the problem=2E Will likely
>> > > > be
>> > > > similar
>> > > > for maintainers, so I suspect none will take a closer look at
>> > > > those
>> > > > fixes unless someone re-submits one as the agreed on path
>> > > > forward
>> > > > freshly, containing all Reported-by and Links to earlier
>> > > > discussions
>> > > > (the one from Bart gets close already from what I see, unless I
>> > > > missed/misunderstood something, which is quite possible)=2E
>> > > >
>> > > > Baolu Lu, could you maybe take care of this, given that you
>> > > > authored the
>> > > > culprit, even if that was quite a while ago? Unless somebody
>> > > > has a
>> > > > better idea=2E
>> > > Hi Thorsten,
>> > >
>> > > I am afraid it is not clear yet whether superpages also need to
>> > > be
>> > > disabled when the iGFX is disabled=2E
>> > > Please bear with me=2E I would like to test this over the weekend=
=2E
>> > >
>> > > Best regards,
>> > > Tobias Laas
>> > >
>> > > > Ciao, Thorsten
>> >
>> > Hi Tobias,
>> >
>> > Thanks, that is a useful thing to settle, because Bart's
>> > generalized
>> > patch keys on the iGPU being present: with the iGPU disabled in
>> > BIOS,
>> > 00:02=2E0 normally disappears and the quirk does not trigger, so
>> > superpages stay enabled=2E
>> >
>> > A suggested test, so the result answers the question directly:
>> >
>> > =C2=A0 1=2E Disable the iGPU in BIOS, boot an unpatched kernel with
>> > =C2=A0=C2=A0=C2=A0=C2=A0 intel_iommu=3Don (no sp_off) and the default=
 4 MiB cap=2E
>> > =C2=A0 2=2E Capture:
>> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dmesg | grep -E 'DMAR: (DRHD|dma=
r[0-9])'
>> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 lspci -s 00:02=2E0
>> > =C2=A0=C2=A0=C2=A0=C2=A0 It would be interesting to see whether the B=
IOS then drops the
>> > =C2=A0=C2=A0=C2=A0=C2=A0 igfx DRHD entirely and/or changes CAP=2ESLLP=
S on the remaining
>> > unit=2E
>> Hi Laurence,
>>=20
>> with Bart's patch (v1) applied and the igfx enabled, dmesg | grep
>> DMAR
>> shows:
>> [=C2=A0=C2=A0=C2=A0 0=2E007882] ACPI: DMAR 0x00000000AD612860 0000B8 (v=
01 INTEL=C2=A0
>> BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
>> 00000001 INTL 00000001)
>> [=C2=A0=C2=A0=C2=A0 0=2E007894] ACPI: Reserving DMAR table memory at [m=
em
>> 0xad612860-0xad612917]
>> [=C2=A0=C2=A0=C2=A0 0=2E018342] DMAR: IOMMU enabled
>> [=C2=A0=C2=A0=C2=A0 0=2E060021] DMAR: Host address width 39
>> [=C2=A0=C2=A0=C2=A0 0=2E060023] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x0
>> [=C2=A0=C2=A0=C2=A0 0=2E060028] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
>> c0000020660462 ecap f0101a
>> [=C2=A0=C2=A0=C2=A0 0=2E060032] DMAR: DRHD base: 0x000000fed91000 flags=
: 0x1
>> [=C2=A0=C2=A0=C2=A0 0=2E060036] DMAR: dmar1: reg_base_addr fed91000 ver=
 1:0 cap
>> d2008c20660462 ecap f010da
>> [=C2=A0=C2=A0=C2=A0 0=2E060039] DMAR: RMRR base: 0x000000ade9f000 end:
>> 0x000000adeadfff
>> [=C2=A0=C2=A0=C2=A0 0=2E060042] DMAR: RMRR base: 0x000000af000000 end:
>> 0x000000bf1fffff
>> [=C2=A0=C2=A0=C2=A0 0=2E060045] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed91000 IOMMU
>> 1
>> [=C2=A0=C2=A0=C2=A0 0=2E060048] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d91000
>> [=C2=A0=C2=A0=C2=A0 0=2E060050] DMAR-IR: x2apic is disabled because BIO=
S sets x2apic
>> opt
>> out bit=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E060051] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to override
>> the
>> BIOS setting=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E060535] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
>> [=C2=A0=C2=A0=C2=A0 2=2E264853] DMAR: No ATSR found
>> [=C2=A0=C2=A0=C2=A0 2=2E264854] DMAR: No SATC found
>> [=C2=A0=C2=A0=C2=A0 2=2E264857] DMAR: Disabling superpages on Haswell w=
ith integrated
>> graphics
>> [=C2=A0=C2=A0=C2=A0 2=2E264859] DMAR: dmar0: Using Queued invalidation
>> [=C2=A0=C2=A0=C2=A0 2=2E264865] DMAR: dmar1: Using Queued invalidation
>> [=C2=A0=C2=A0=C2=A0 2=2E267816] DMAR: Intel(R) Virtualization Technolog=
y for Directed
>> I/O
>> [=C2=A0=C2=A0=C2=A0 7=2E969686] i915 0000:00:02=2E0: [drm] DMAR active,=
 disabling use of
>> stolen memory
>> and with the igfx disabled:
>> [=C2=A0=C2=A0=C2=A0 0=2E007714] ACPI: DMAR 0x00000000CE612860 000080 (v=
01 INTEL=C2=A0
>> BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
>> 00000001 INTL 00000001)
>> [=C2=A0=C2=A0=C2=A0 0=2E007725] ACPI: Reserving DMAR table memory at [m=
em
>> 0xce612860-0xce6128df]
>> [=C2=A0=C2=A0=C2=A0 0=2E018851] DMAR: IOMMU enabled
>> [=C2=A0=C2=A0=C2=A0 0=2E061424] DMAR: Host address width 39
>> [=C2=A0=C2=A0=C2=A0 0=2E061426] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x1
>> [=C2=A0=C2=A0=C2=A0 0=2E061432] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
>> d2008c20660462 ecap f010da
>> [=C2=A0=C2=A0=C2=A0 0=2E061435] DMAR: RMRR base: 0x000000cee9f000 end:
>> 0x000000ceeadfff
>> [=C2=A0=C2=A0=C2=A0 0=2E061439] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed90000 IOMMU
>> 0
>> [=C2=A0=C2=A0=C2=A0 0=2E061442] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d90000
>> [=C2=A0=C2=A0=C2=A0 0=2E061444] DMAR-IR: x2apic is disabled because BIO=
S sets x2apic
>> opt
>> out bit=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E061445] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to override
>> the
>> BIOS setting=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E061727] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
>> [=C2=A0=C2=A0=C2=A0 2=2E272842] DMAR: No ATSR found
>> [=C2=A0=C2=A0=C2=A0 2=2E272844] DMAR: No SATC found
>> [=C2=A0=C2=A0=C2=A0 2=2E272847] DMAR: dmar0: Using Queued invalidation
>> [=C2=A0=C2=A0=C2=A0 2=2E273427] DMAR: Intel(R) Virtualization Technolog=
y for Directed
>> I/O
>>=20
>> This means that when the igfx is disabled in the BIOS, it drops the
>> corresponding DMAR unit entirely, but the capabilities stay the same=2E
>>=20
>> > =C2=A0 3=2E Generate large I/O on the SATA SSD (normal boot plus a la=
rge
>> > =C2=A0=C2=A0=C2=A0=C2=A0 sequential read is enough; with hugepages, e=
=2Eg=2E
>> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fio --name=3Dsp --filename=3D/de=
v/sdX --direct=3D1 --readonly \
>> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --rw=3Dr=
ead --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 \
>> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --ioengi=
ne=3Dlibaio --runtime=3D30 --time_based
>> > =C2=A0=C2=A0=C2=A0=C2=A0 after echo 64 > /proc/sys/vm/nr_hugepages) a=
nd check for DMAR
>> > =C2=A0=C2=A0=C2=A0=C2=A0 fault reason 0x0c=2E
>> >
>> > If that is clean, the quirk only needs to apply while the iGPU is
>> > enabled, which matches the datasheet wording and Bart's v2=2E If it
>> > still faults, the quirk would need to key on the platform rather
>> > than
>> > on the presence of the iGPU=2E
>> Yes this is clean: the quirk only needs to apply with the igfx
>> enabled=2E
>> To be honest, among the proposed patches, I like Johnathan's approach
>> (
>> https://lore=2Ekernel=2Eorg/linux-iommu/20260929151832=2E80069-1-johnat=
hanc@novasilicon=2Edev/
>> =C2=A0
>> ) with the PCI fixup header best, because it runs earlier during boot
>> than =C5=A0imon and Bart's approach:
>> [=C2=A0=C2=A0=C2=A0 0=2E007754] ACPI: DMAR 0x00000000AD612860 0000B8 (v=
01 INTEL=C2=A0
>> BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
>> 00000001 INTL 00000001)
>> [=C2=A0=C2=A0=C2=A0 0=2E007766] ACPI: Reserving DMAR table memory at [m=
em
>> 0xad612860-0xad612917]
>> [=C2=A0=C2=A0=C2=A0 0=2E060655] DMAR: Host address width 39
>> [=C2=A0=C2=A0=C2=A0 0=2E060657] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x0
>> [=C2=A0=C2=A0=C2=A0 0=2E060662] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
>> c0000020660462 ecap f0101a
>> [=C2=A0=C2=A0=C2=A0 0=2E060666] DMAR: DRHD base: 0x000000fed91000 flags=
: 0x1
>> [=C2=A0=C2=A0=C2=A0 0=2E060670] DMAR: dmar1: reg_base_addr fed91000 ver=
 1:0 cap
>> d2008c20660462 ecap f010da
>> [=C2=A0=C2=A0=C2=A0 0=2E060673] DMAR: RMRR base: 0x000000ade9f000 end:
>> 0x000000adeadfff
>> [=C2=A0=C2=A0=C2=A0 0=2E060676] DMAR: RMRR base: 0x000000af000000 end:
>> 0x000000bf1fffff
>> [=C2=A0=C2=A0=C2=A0 0=2E060679] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed91000 IOMMU
>> 1
>> [=C2=A0=C2=A0=C2=A0 0=2E060682] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d91000
>> [=C2=A0=C2=A0=C2=A0 0=2E060684] DMAR-IR: x2apic is disabled because BIO=
S sets x2apic
>> opt
>> out bit=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E060685] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to override
>> the
>> BIOS setting=2E
>> [=C2=A0=C2=A0=C2=A0 0=2E061156] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
>> [=C2=A0=C2=A0=C2=A0 0=2E209289] pci 0000:00:02=2E0: DMAR: Disabling IOM=
MU superpages
>> [=C2=A0=C2=A0=C2=A0 2=2E268829] DMAR: No ATSR found
>> [=C2=A0=C2=A0=C2=A0 2=2E268830] DMAR: No SATC found
>> [=C2=A0=C2=A0=C2=A0 2=2E268832] DMAR: dmar0: Using Queued invalidation
>> [=C2=A0=C2=A0=C2=A0 2=2E268838] DMAR: dmar1: Using Queued invalidation
>> [=C2=A0=C2=A0=C2=A0 2=2E271780] DMAR: Intel(R) Virtualization Technolog=
y for Directed
>> I/O
>> [=C2=A0=C2=A0=C2=A0 7=2E012104] i915 0000:00:02=2E0: [drm] DMAR active,=
 disabling use of
>> stolen memory
>>=20
>> I have adapted it to match all Haswell igfx PCI IDs (see
>> https://elixir=2Ebootlin=2Ecom/linux/v7=2E4-rc2/source/include/drm/inte=
l/pciids=2Eh#L266
>> =C2=A0
>> ) rather than the host bridge IDs, see below=2E I'd appreciate any
>> feedback or suggestions for improvement=2E
>>=20
>> Best regards,
>> Tobias Laas
>>=20
>> diff --git a/drivers/iommu/intel/iommu=2Ec
>> b/drivers/iommu/intel/iommu=2Ec
>> index 5a2e705a2f2e=2E=2E28ead5dfa009 100644
>> --- a/drivers/iommu/intel/iommu=2Ec
>> +++ b/drivers/iommu/intel/iommu=2Ec
>> [=2E=2E=2E]
>> > I'm building Bart's generalized version now and will confirm it is
>> > a
>> > no-op on a non-affected platform (Coffee Lake, both DRHDs report
>> > SLLPS =3D 2M|1G), as I did for the first version=2E
>> >
>> > Regards,
>> > Laurence
>=20
>=20
> Hi Tobias, =C5=A0imon,
>=20
> Thanks Tobias, that settles the scope: with the iGPU disabled the
> BIOS drops the igfx DRHD, the remaining unit keeps the same SLLPS, and
> superpages work=2E So the quirk only needs to apply while the iGPU is
> enabled, which both Bart's versions already do=2E
>=20
> =C5=A0imon, regarding the datasheet paragraph appearing from Ivy Bridge =
to
> Rocket Lake: one possible explanation is that the requirement only
> matters when the igfx VT-d engine itself lacks superpage support, and
> that differs across generations=2E On Tobias's Haswell the igfx DRHD
> reports SLLPS =3D 0 (cap c0000020660462)=2E On my Coffee Lake (i7-8700)
> the igfx DRHD (dmar0, scope 0000:00:02=2E0 only) reports SLLPS =3D 2M|1G
> (cap 1c0000c40660462), and the platform is not affected=2E If that
> holds, only generations where the igfx engine lacks superpages and the
> BIOS left them enabled on the default engine would show the problem=2E
> dmar cap lines from an Ivy Bridge or Broadwell system with the iGPU
> enabled would confirm or refute this=2E
>=20
> That is also the case for Bart's v2 checking the capabilities rather
> than CPU or device IDs: it covers any generation with that combination
> and skips the rest=2E For what it's worth, I tested v2 on v7=2E4-rc5 on
> the Coffee Lake system: it does not trigger, superpages stay in use
> (2 MiB leaf PDEs confirmed via domain_translation_struct), and there
> are no DMAR or ATA errors=2E
>=20
> Tobias, on the PCI fixup approach: I don't think running earlier
> makes a functional difference, since intel_iommu_superpage is only
> consulted when paging domains are allocated, after intel_iommu_init()=2E
> The capability check also cannot run from a header fixup: the DRHD
> device scopes are populated by dmar_dev_scope_init(), which walks the
> PCI devices after enumeration, so they are not available while the
> header fixups run=2E The ID list is precise for Haswell, but would miss
> other generations if their igfx engines also report SLLPS =3D 0=2E Small
> thing: two lines in your diff end with a stray backslash after the
> comment (0x0A1B and 0x0A1E)=2E
Hi Laurent,

thank you very much for your support=2E By the way: I have also double che=
cked when the DMAR errors with fault reason 0x0c first appear, either mount=
ing the rootfs or running the test you suggested:
echo 64 > /proc/sys/vm/nr_hugepages
echo 8192 > /sys/block/sda/queue/max_sectors_kb
fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly --rw=3Dread =
--bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dlibaio --runtime=3D=
30 --time_based

The relevant commit log is:
c376a3456d8bef43ec556a98c0a04c35086c2737 iommu/vt-d: Remove domain_update_=
iommu_cap()
a98db518dde246e01ead53617dc0a30d6aaa3752 iommu/vt-d: Enhance compatibility=
 check for paging domain attach
9ecfcac1fe15e097cfd74663bcb8fbeaf3cc2910 iommu/vt-d: Remove unused domain_=
alloc callback
7c204426b81822ba768b3a5e5393b1489917fb84 iommu/vt-d: Add domain_alloc_pagi=
ng support
8e929cb546ee42c9a61d24fae60605e9e3192354 Linux 6=2E12-rc3v6=2E12-rc3

I can confirm =C5=A0imon's analysis ( see https://lore=2Ekernel=2Eorg/all/=
56ce85d5-e0b9-407c-9a86-708111a8a509@linux=2Eintel=2Ecom/ ) that this was i=
ntroduced in commits c376a3456d8b or a98db518dde2 =2E
Commit 9ecfcac1fe15e is fine, but at a98db518dde2 the kernel hangs, and c3=
76a3456d8b shows the familiar patterns with fault reason 0x0c=2E

Best regards,
Tobias Laas
> Lu, either approach fixes Tobias's system; it's your call which you
> prefer=2E
>=20
> Regards,
> Laurence
