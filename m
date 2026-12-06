Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569619;
	b=cPV1zJcraNdIMrnA7QtKMxL1cJbbcNRYZPFSsGI+Ik5Igfcj22o7jVqeeNoD6CCqcat3
	 HBYlZUfNoV9Ufx7ZpOESVAFjXHOUMU8dQTI5zvBnvvX9vPcrkpx1COAnMtFOwgA9sV3rF
	 uz2t/XO8rPgti1+85y9g83LYsKDfC4lEyblw/tmfxGNK0VDJYnOoP8FKnSCftHPYk/ibV
	 U/LVra1CZ/Zv9zopm5NKMmr3kx+8V06kkV9M7XacaOkO8Tem+nJoDkaE6f3b5pykOs5L2
	 mzM1r4rcnv6lCVNczeQwTZdCKKL6KguFfjwY2qyQ5ZPsu4YGDVsKjrs2noXedutBcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569619;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XSXVCS6uJKtzkl7QzmbG/QCa3T6JgTWJ7a1DmW6P3T0=;
	b=0gskZBzPah/3EG3VtMioDPctzz901jJ8nalXyoYJDdolUNB4BzL73esRkWf5elDDXv5u
	 BsnsUOQaM/eU/dr3WCPvXcJ214G5DPeid8tQURTatwES+oMAzGmt+D9S7U+fsKiDCM8wO
	 3abxWUN7FWWYzEsYM6saDhI9dtky+1qVyqtrN60cToKox0h0BPmusNDdxzwHjEpKthODU
	 fJja9QOIvg9Rzo70WdXsnH07sxaQoiflzdToe4fKXyIcfUvJJOLIy3anMZQ/9QW+Z6i21
	 tnpvmU0N1GEOMKXzRFoNWChbx0f1OyYkWSB/mH9tkgn4Z8TrzHz/YS61pSZJyPV4S8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q14YN3yE;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFA9606A324;
	Sun,  6 Dec 2026 15:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFA9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q14YN3yE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796569615; x=1796828815;
	bh=XSXVCS6uJKtzkl7QzmbG/QCa3T6JgTWJ7a1DmW6P3T0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q14YN3yEj+T/i/lH+2YhXspntIvGd70G5FpA/NIPRKug9D6Z1zIxshbbRnkQrw9ia
	 +eXgtI9BoT2Jiy74DcIPoSNeudYiQoUSLpGjnEwTbOHzJw20dXcrARQFNuH72X7dJx
	 B+Gfmz5pMecHkCYZT5D4hmMNW0/zPq7U4nHiM10bq2vGddFjYQQSm/v9T/W/FBQu4a
	 lW/uFfUnpMY1o8sDggtclwBuA0iyZ4yMwfoN2LZmyJyC13MZwGw24I827zz3F6Kti8
	 sNj9SXiOz/FRt8njlvhha/E66qt9FI5guuzLkwD9JBYdYdVCF7CSpE5hy2sw07Fy3R
	 NYi6zbfT4NqEQ==
Date: Sun, 06 Dec 2026 15:06:49 +0000
To: Laurence Oberman <loberman@redhat.com>
From: 70sp <70sp@protonmail.com>
Cc: Tobias Laas <tobias.laas@posteo.de>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Johnathan Chan <johnathanc@novasilicon.dev>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <-BEhKIOJnG7bGM6taIjvSstdtZyw1Tp4dMnqk1Ty20XoPE0HjoXgquXF-P0Q7O79Lroa15yOIFrZoP-arqnVStBku4oaHh5gEdDpouUbUEM=@protonmail.com>
In-Reply-To: <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev> <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info> <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de> <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com> <8be5db5c24af59ff7f83a1b9de978953@posteo.de> <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: aee5c7eaaa14a43442e4d2db0cd2b0c27f9970ce
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 6th, 2026 at 3:25 PM, Laurence Oberman <loberman@redhat=
.com> wrote:
> Hi Tobias, =C5=A0imon,
>=20
> Thanks Tobias, that settles the scope: with the iGPU disabled the
> BIOS drops the igfx DRHD, the remaining unit keeps the same SLLPS, and
> superpages work. So the quirk only needs to apply while the iGPU is
> enabled, which both Bart's versions already do.
>=20
> =C5=A0imon, regarding the datasheet paragraph appearing from Ivy Bridge t=
o
> Rocket Lake: one possible explanation is that the requirement only
> matters when the igfx VT-d engine itself lacks superpage support, and
> that differs across generations. On Tobias's Haswell the igfx DRHD
> reports SLLPS =3D 0 (cap c0000020660462). On my Coffee Lake (i7-8700)
> the igfx DRHD (dmar0, scope 0000:00:02.0 only) reports SLLPS =3D 2M|1G
> (cap 1c0000c40660462), and the platform is not affected. If that
> holds, only generations where the igfx engine lacks superpages and the
> BIOS left them enabled on the default engine would show the problem.
> dmar cap lines from an Ivy Bridge or Broadwell system with the iGPU
> enabled would confirm or refute this.
>=20
> That is also the case for Bart's v2 checking the capabilities rather
> than CPU or device IDs: it covers any generation with that combination
> and skips the rest. For what it's worth, I tested v2 on v7.4-rc5 on
> the Coffee Lake system: it does not trigger, superpages stay in use
> (2 MiB leaf PDEs confirmed via domain_translation_struct), and there
> are no DMAR or ATA errors.
>=20
> Tobias, on the PCI fixup approach: I don't think running earlier
> makes a functional difference, since intel_iommu_superpage is only
> consulted when paging domains are allocated, after intel_iommu_init().
> The capability check also cannot run from a header fixup: the DRHD
> device scopes are populated by dmar_dev_scope_init(), which walks the
> PCI devices after enumeration, so they are not available while the
> header fixups run. The ID list is precise for Haswell, but would miss
> other generations if their igfx engines also report SLLPS =3D 0. Small
> thing: two lines in your diff end with a stray backslash after the
> comment (0x0A1B and 0x0A1E).
>=20
> Lu, either approach fixes Tobias's system; it's your call which you
> prefer.
>=20
> Regards,
> Laurence

Hello Tobias and Laurence,

I think the issue with the documentation is that they just copy-pasted it. =
The paragraph says "The processor supports the following added new Intel VT=
-d features", which is straight up wrong when the paragraph is the same for=
 10 years.

I like the solution from Tobias because it should contain (hopefully) all a=
ffected CPUs. From what I managed to find, it should be all types of Haswel=
l CPUs and it looks like Tobias listed them all. Otherwise it's very readab=
le and easily quirkable.

I found that all generations before Haswell (Ivy bridge and older) don't su=
pport superpages at all and generations newer than Haswell (Broadwell and n=
ewer) support superpages on both the iGPU VT-d unit and the default VT-d un=
it. Haswell seems to be the only special one.

I had a solution in mind that would be universal, since the code is current=
ly written in a way that doesn't work with different size superpages on dif=
ferent VT-d units. It would check SLLPS on all DMAR units and if their capa=
bilities wouldn't match, then it would disable superpages. I can't work on =
this issue fast enough so I'll just let it be. If anybody thinks this might=
 be better I can make it though.

Thanks to everybody.

Best regards,
=C5=A0imon Posp=C3=ADchal
