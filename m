Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091557;
	b=qScPSIWinklIthPcduzXSOrFbH4YAjmYHqvcFejJSuyjlSGJ3+B0Rs5JTAC7gfRNTv10
	 JfdtZORcpE/sn3uyQqFSyDL1Q0mQGRqVAmjCkOS5O0k0G8mt6aPNMNEtBBglJcrvGtv4G
	 8rsahvvgP8d3LNB+rCPNMhFfLskVxXVWIFqHZ+ZnvX29uvsHVtXzbdUt1GDZ8u+qkRrtr
	 G3FB+3rcGQ7rv39rNRBKLMdHDO/92ysF4M7UN8cX2RruOp3kGYXhJnEwDjGCrMhme4GLs
	 AyB83iXc0AIhphKW8BfCy829pB4fTNu8ebVuu8D5kftWU3lRpuRptcUm2pYSMqUbeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091557;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=T68PdJU77a0ZIj6CidsaUrxpUvzkjd9CUbZfGvuxvJc=;
	b=hofAQCCKAAaH4oLwnrou8mGHtD7sPH7DZwBf3AOY4ATdT5cKzAFoI71PokQiydR5mV7a
	 L9uGQ/nk/DixfD5rGy16WfLpWF/8lUBPlaezeuv0Y/dcVFIlRJ1o78lkv/h9JmIH/N0d1
	 FDHraOFyjb+Tx9D1FWs0+PowXfOBMY6+1LKcAq/IStEEcwEtMrl9Z/cNH6b5Yclcs5q03
	 iz7rMmhF6KwRYL7YUIUBwC/fkWUFOM05Z1axTLFY6CObWdvRXLAjDeBdiicxcAyITzAh/
	 JvF+Ni1cWsLKmGi180XUdXexJ+2r9nOoVuMIejT4kmE9FPm6Pznod0gDnB+X4/T0LPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=LdzuItlE;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7727C606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7727C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=LdzuItlE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797091554; x=1797350754;
	bh=T68PdJU77a0ZIj6CidsaUrxpUvzkjd9CUbZfGvuxvJc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LdzuItlEtdqyC9EL4VtrUv745P1UILDH4k+/RRa3xoccIFln9VaHed4m0QXPd0D0J
	 3K8eSUxZ0PoIVrdf0kZSLdthXOnfa3dobZ4BHEX4Ogx4NRDelFBWeTsubSiHWjmP5c
	 GZdNmLO/FSqTgjr/99cvKL3J4Gy0N2r/di/uhgPAryE7XbPR7GIPBJ+MuB1j+Rr6J0
	 ZwTczk7C3JjMzH7xefn+iVBPRqVacyvcvxCjZYA6QWu+QhXSCn5Vgj7UTz+qo6QFxe
	 Dq2ql2Xoc4Hb5fm61RhvN6wCI8ObFk8TfBLRUrXwh403FU0R8oIipeIpwEV/qfu44C
	 oUDJ7mOLlWUmg==
Date: Sat, 12 Dec 2026 16:05:49 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 1/2] xen-blkfront: do not set up the rings of a closed device again
Message-ID: <179709153031.3608826.18347299251790263926@proton.me>
In-Reply-To: <179709153031.3608826.8683214719522128383@proton.me>
References: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 8daa4686afa618c20579a38cdae9a2127c9103d6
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

When the backend switches to Closing or Closed, blkfront_closing()
marks the disk dead and moves the frontend to Closed, but the rings
stay allocated until the device is removed. If the backend then
switches to Connected again, blkback_changed() sees a frontend state
that is neither Initialised nor Connected and calls talk_to_blkback()
a second time, which hits BUG_ON(info->nr_rings) in negotiate_mq().

The backend writes its own state node, so a block backend running in
another guest can crash the frontend kernel with two xenstore writes.

Refuse to negotiate while the device still has rings. blkfront_resume()
and the error paths of an earlier attempt free them before
talk_to_blkback() runs, so nothing else changes.

Fixes: c31ecf6c126d ("xen/blkfront: Fix crash if backend doesn't follow the=
 right states.")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with two PVH guests:
a storage guest running xen-blkback on a 64 MiB loop device and a
frontend guest that gets it as xvdi. The misbehaving backend was
simulated by writing the backend's own state node from the storage
guest:

  xenstore-write backend/vbd/$FRONT/51840/state 5; sleep 1
  xenstore-write backend/vbd/$FRONT/51840/state 4

Frontend on c7e6e95444f8 (unpatched):

  kernel BUG at drivers/block/xen-blkfront.c:1903!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:negotiate_mq+0x352/0x570 [xen_blkfront]
  Call Trace:
   talk_to_blkback+0xa6/0x990 [xen_blkfront]
   blkback_changed+0x55/0x137 [xen_blkfront]
   xenwatch_thread+0x92/0x1c0
  Kernel panic - not syncing: Fatal exception

With this patch: no BUG or warning, the frontend state stays Closed and
the guest keeps running. After the backend wrote Closed again, the disk
detached and a new attach worked. A normal-use run (mkfs, 32 MiB
write/read with checksums, detach/re-attach, online grow and shrink,
guest restart with the disk attached) gave the same results with and
without the patch. Resume after save/restore was not exercised.
Commands and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/xen-blkfro=
nt-1/README.md


 drivers/block/xen-blkfront.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/block/xen-blkfront.c b/drivers/block/xen-blkfront.c
index 17d08c66d108..09adf65532a7 100644
--- a/drivers/block/xen-blkfront.c
+++ b/drivers/block/xen-blkfront.c
@@ -1782,6 +1782,14 @@ static int talk_to_blkback(struct xenbus_device *dev=
,
 =09if (!info)
 =09=09return -ENODEV;
=20
+=09/*
+=09 * A device that was closed keeps its rings until it is removed, and
+=09 * the backend can switch to Connected again at any time. Such a
+=09 * device is not set up a second time.
+=09 */
+=09if (info->nr_rings)
+=09=09return -EBUSY;
+
 =09/* Check if backend is trusted. */
 =09info->bounce =3D !xen_blkif_trusted ||
 =09=09       !xenbus_read_unsigned(dev->nodename, "trusted", 1);

