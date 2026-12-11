Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976069;
	b=bJbt54ifCsP1GMzYotL36iR3kG32Cz+gP6Zd9vLQNVrGRhNPmgTT/SaFcPCEmhG4fRF3
	 NOsHqMsQtI4NrruwDGrpZuiYGfGgLkzBpmreUYj0FqdjODmKt3BgxzcoNCIfTwwhsJh/4
	 Gx+akgPRzP5h9l6FWh+r3zIFCcJoBhE1I2F2nFq93g43WxFNnwJFGUZojMr5qbp909DCd
	 xFSXdVrXtitOYWcwsfgntF2y8J3DGWP5W3bJvWH3fycQpURyJPhrWlqLhKu2okx2TPXq0
	 fbhdQweHsxNcBsbjOb8TQnFhAfI0p1TcQW0fEKSYD84QHDtaD85j9PALFjJvX4fa8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976069;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7/5j63y9tHoiOtq0q/A1ROY3eCYdC36+17YLBWkSgYw=;
	b=iautAo4m6rxQRWuCN3Df6vNtLEusC983kaVCtM2M2aTNVet751W4EK8iQztCfTFsYaUL
	 HvL6SmFdkV1BinXdJlGnm/87uJPVaekNw0d3UE9a4Ec5Km5jzInQydq/CgpV+pgy+1Dx4
	 05C6+rNFnwBu4wzL89zXPKcFdJXWRexpr+ZXP8PaZIjiu3xTUnO7ne3+HNgOEbDx97WUd
	 Lgy+6tO1zfT7ihD+byEQpZCUaA1KFuHiXihgdcFugSnuzPzczwZo1H7/eQtNshNopp2b5
	 vSHrLM5eOyq2NcLNKUW1dUiSyE654HP2jtIMI/lDEaqmFblOTZilvXN6yxrSMCdLwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cwt07QF9;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7CF606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cwt07QF9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796976056; x=1797235256;
	bh=7/5j63y9tHoiOtq0q/A1ROY3eCYdC36+17YLBWkSgYw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cwt07QF9gGfaDbPZKwh/AjO3HbxHrGw7HmstwQetnaPR6LLja7USeAGUdMfZIEaTW
	 J0kklbC4AX+oqTjStfZ3E/64P/gYNyqHkgkMQ7KllWc0KogyFtOop2WR6BMVAltwsP
	 vJo882bGfsSsDcTCYQfo5YhF2iIpKlZuYaF41PMDxoPXCBXDHsT6yfXGv5u7sYGcR8
	 NLO9/P7VW7z1KBWqI4VMdZIc0XnAyyquoRyHbVWKb8M4GASSxfov29j1KtdopReKVE
	 FHoAOewNu2yED7PgvKJSUN9tVOXYT2oBlfdKvII03hryl+SAYVLLhLu62dobvWnnmr
	 nr/usO1lzRLCA==
Date: Fri, 11 Dec 2026 08:00:45 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179697602708.1478284.8174483922264450108@proton.me>
In-Reply-To: <179697602708.1478284.7239849330416841768@proton.me>
References: <179697602708.1478284.7239849330416841768@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 884ef7c28531430b514fda6f459888c5b7afc9de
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

When a frontend publishes an impossible request producer index,
__do_block_io_op() logs "Frontend provided bogus ring requests ...
Halting ring processing" and the ring thread then waits on shutdown_wq
until the backend is disconnected.  The thread called set_freezable(),
but that wait is not freezable, so the freezer can neither freeze the
thread nor make it reach try_to_freeze(): suspend of the backend domain
fails with "Freezing remaining freezable tasks failed ... (1 tasks
refusing to freeze)" until the frontend reconnects or goes away.

Wait in a freezable state instead; kthread_stop() still ends the wait.

Found in an AI-assisted review of the driver. An AI coding assistant
wrote the patch and this text.

Fixes: a6e7af1288ee ("xen-blkback: clear PF_NOFREEZE for xen_blkif_schedule=
()")
---
Not signed off: see the cover letter.

 drivers/block/xen-blkback/blkback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/xen-blkback/blkback.c b/drivers/block/xen-blkbac=
k/blkback.c
index 88526e349ce1..af980407845c 100644
--- a/drivers/block/xen-blkback/blkback.c
+++ b/drivers/block/xen-blkback/blkback.c
@@ -593,8 +593,8 @@ int xen_blkif_schedule(void *arg)
 =09=09if (ret > 0)
 =09=09=09ring->waiting_reqs =3D 1;
 =09=09if (ret =3D=3D -EACCES)
-=09=09=09wait_event_interruptible(ring->shutdown_wq,
-=09=09=09=09=09=09 kthread_should_stop());
+=09=09=09wait_event_freezable(ring->shutdown_wq,
+=09=09=09=09=09     kthread_should_stop());
=20
 =09=09if (do_eoi && !ring->waiting_reqs) {
 =09=09=09xen_irq_lateeoi(ring->irq, eoi_flags);
--=20
2.43.0


