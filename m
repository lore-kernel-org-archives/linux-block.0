Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091548;
	b=TPS6pUZtRF7YyZ2pYtpNHFM+t8LHCAIBXoDdJn31LscS7P+IYAuS1meggHPZs9nrFUTm
	 aai9PjWRWIEAZk7VdTPGofbcjVnnVuL4EVDcmxjP8XYUEqmgk3G+pPb9IZRHmGnP0PvFl
	 bMQxhxFZAK7USQZDJUL48n7IPgKxQtW7pSi3PcJwtBkNmJKlgcrD3ENwsCnLJLumOS4CW
	 wMud8cD3VgaAGXgDsurCNWBdF5tVG+0P3h3mmwaYChTXq0s5G19PE9kiqsR9s5dsJB4cl
	 IUq/x7V1J4d9E1KRX57xmDBqLMUNyoY0E11JAmsI8LTVHGLkd5qeqx8Rf7xOPi+h06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091548;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OcuZKAjTASFIWApBHTj1D5csxcrnwNGszv986HvL61g=;
	b=DAqHNuc72f1iJfjwCHXCwgp4eqKQAvEGRbplG0NVM+OOEUhuamZCe6WLNAIW3PmbmEnU
	 s4JLOOckMj2tWgGXrdPDwLU2qZSCnzCN5sxvz8heF5Y44G4Mil1p+OgSfYVs64MqoRiKc
	 26vc00osJb0xRcLVVmK/gHN55MaUmroOsqA85WdeEiAsLRZdqTRMlu5vmYP8GkiRAW2Zd
	 RReh3nA0f9UqGAnjQsgTlj06ax5DhIY0KCg2EX1D4JTQVOC61hkoh86oaXx5qWlWx6ERP
	 PBK62hBnfOpq0TIckch/AJAU9VoRRL8U8nKIpLvtsoC9qOg2z61vVOe48AXOhPERzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=sptbmi5ylvetxiqawu63mivcge.protonmail2 header.b=pL0N2Xzm;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196C2606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 16:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=sptbmi5ylvetxiqawu63mivcge.protonmail2 header.b=pL0N2Xzm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=sptbmi5ylvetxiqawu63mivcge.protonmail2; t=1797091544;
	x=1797350744; bh=OcuZKAjTASFIWApBHTj1D5csxcrnwNGszv986HvL61g=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pL0N2XzmPNxbRAd9R1OX7C7lMfQkEjd0FMsdbrXmQcfOC5IZk4h08oIHWptXDh3VO
	 maQM7YOnIF8udqSRRZBfLe0naHgDK1yVDwpyXZ6lf9AZ0cwr0Vpp70R07GxrD6QLM4
	 m8AW41sD2R2UNmKG+c5yE/8vXlzfquHYwVG10QCGiWFCC7vIEocpFXOHFP8v4gdo3H
	 hIWsZJFOr01AcuKIOGKMP60fUHfo6qWcBM2Yq9IXPOwEOWeh4118JQ1j3bwq0UBDQs
	 t9wSqLmRzmziMmjqKwgRQXe/+vtfDJlwA6fX5D8aN14e5FLs30CSBpNRS7toE8fIVr
	 aJ+NBKUum+iCQ==
Date: Sat, 12 Dec 2026 16:05:39 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 0/2] xen-blkfront: survive a misbehaving backend
Message-ID: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 84eb4f5d71241b27acd69d498a87fc661a7232f7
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

Two small fixes that stop a block backend running in another guest from
crashing the frontend kernel with a BUG_ON() just by writing its xenbus
state again: after the device was closed (patch 1), and after the device
was disabled because of a bogus response (patch 2).

The backend-in-another-guest case is common in Qubes OS, where a USB or
storage qube exports block devices to other qubes with qvm-block.

Both crashes and both fixes were checked on Qubes OS 4.3.2 (Xen 4.19.6,
bare metal) with PVH guests running c7e6e95444f8 with and without the
series. The backend side was simulated from a throwaway storage guest:
xenstore-write on its own backend nodes, plus a small test module for
the bogus response in patch 2.

Unpatched, the frontend panics at xen-blkfront.c:1903 (patch 1) and
xen-blkfront.c:1083 (patch 2). Patched, it keeps running. The crash of
patch 1 also reproduces on the 6.18 kernel Qubes ships today. Normal
use (mkfs, write/read with checksums, detach/re-attach, online resize,
guest restart with the disk attached) was the same with and without the
series. The patched test kernel also carried four unrelated Xen driver
fixes in other files. Each patch has the key output below its "---".
Commands, kernel config and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/README.md

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The series was written with AI
assistance.

faycalbaklouti (2):
  xen-blkfront: do not set up the rings of a closed device again
  xen-blkfront: do not connect a device again after an error

 drivers/block/xen-blkfront.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

