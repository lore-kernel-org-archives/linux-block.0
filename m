Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091569;
	b=5SPuR+NpHAhTVsaOzfM/WfcIhPkSCZCh/0kAej/nZzdldCFKAw0mNFE5mmZVzwUM0vt8
	 HMM0TOxRLjBLP7qPWK+HlL3RN5u5GC4q5IU+nItLcihDpBDGr6DatAsy8QLa91COPwyDX
	 S/y+tuXP+7lF+pJpYEdQQMd89vDkeAD2RbMjsGosblKv4GEKDNHP71Bpgbsa4iLNgN7fg
	 Lf8bQPWTgpFRVCWBRd2CSFMZ6N5ppBLJn2OLOXsEBCsZTkF2cU49ovy1cLb5TpPCesxia
	 fy6fwCs14KpakJ1VULrmaFoxk+YxSDY/FWiuk0noO4DPzHhwYah2QlFoQasD8hCr37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091569;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RczXYXjhO1hSKvKojd8Zvf1CHar5XoK/hBUEr0P3qgw=;
	b=MbfzmZdfviMXqUxJm1z7XGdV2L79MWEeJe1noNQ8qX0cHP7DLHRowpRaziaTU0L2H4cd
	 bUIXDHoHKnuibLnkOrkiW1oOxM2qzeC7teCiqsDG/mJtBP2EC7Uj2GaNp7iY1i0ZCUP7M
	 /Rll+gy3+mODijid164I6g7C3zgLoFmIDzFxSYQL/w2thX9hTKL79+vKwvEmsUuTkwL6C
	 tBUfX3KDOF4fAgCOACwxKyfJ1T/7nSgAjqs5uHDwQT5aVJ209NgBrLANkZVZ04tm6SgZg
	 lgtJQsiowiv3bD0FwHGcWzADGAupequPghUB+gez3nrqiNkIOcs7xNfyTbvA7b/K+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="DGQGS/mz";
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F85606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 16:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=DGQGS/mz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797091566; x=1797350766;
	bh=RczXYXjhO1hSKvKojd8Zvf1CHar5XoK/hBUEr0P3qgw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DGQGS/mzuYYEjWvIbuK/VFsmnZj0UPl+Dh3hR90pO4nlIuB26OaelGWVXaPePUaAt
	 jpGSVoa/fHOa14A9dNiGf6QIue85kSYUZWzGJhW1or8HAmf3oecO9ZJhKCRplNc+ol
	 0jmPm0pRgMSRbD0mV3RTAXlg+3Swc7r0DbyD80mXEdOFCvygyl+yo8mIzsdhPjjQ3z
	 Vy436JKtJS4MymAwyP5okfnisyc1rNRwFvdOki4QGWMBWP8Fs29dwDOiUQnuM7JDGi
	 p+RdjJkkr5+3Brx2hwrk/Ks0Rgoiqng624/XsMeIGdTKmETTjQN2xi5mn166nro7/d
	 WbERJZ+lzCypw==
Date: Sat, 12 Dec 2026 16:05:59 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 2/2] xen-blkfront: do not connect a device again after an error
Message-ID: <179709153031.3608826.1499759960238440153@proton.me>
In-Reply-To: <179709153031.3608826.8683214719522128383@proton.me>
References: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 24b27c3683101cd65d38e0c2de74ddfe2e1aac57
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

blkif_interrupt() puts the device into BLKIF_STATE_ERROR when the
backend sends a response that cannot be valid, and the device is meant
to stay disabled. blkfront_connect() has no case for that state. When
the backend writes Connected once more, which it may do at any time to
announce a capacity change, the code falls through to the initial setup
of a device that is already set up: blkfront_setup_indirect() replaces
the shadow state of requests still in flight or hits
BUG_ON(!list_empty(&rinfo->indirect_pages)), and xlvbd_alloc_gendisk()
hits BUG_ON(info->gd !=3D NULL).

So a misbehaving backend that was supposed to be contained can still
crash the frontend with one more xenstore write. Return early for a
device in BLKIF_STATE_ERROR.

Fixes: b94e4b147fd1 ("xen/blkfront: don't trust the backend response data b=
lindly")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

Tested on the same Qubes OS 4.3.2 setup as patch 1. A small test module
in the storage guest moved the shared ring's rsp_prod 1000 entries ahead
and notified the frontend, then the storage guest wrote state 4 to its
backend node.

Frontend on c7e6e95444f8 (unpatched):

  xvdi: illegal number of responses 1000
  xvdi disabled for further use
  kernel BUG at drivers/block/xen-blkfront.c:1083!
  RIP: 0010:xlvbd_alloc_gendisk+0x487/0x710 [xen_blkfront]
  Call Trace:
   blkfront_connect+0x1a2/0x3a0 [xen_blkfront]
   xenwatch_thread+0x92/0x1c0
  Kernel panic - not syncing: Fatal exception

With this patch: the same first two lines, then nothing. The guest
keeps running, and the disk can be detached and a new one attached. The
backend was untrusted (bounce buffers), so the indirect_pages BUG_ON was
not reached; the gd BUG_ON was. Resume after save/restore was not
exercised. Commands, test module and logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/xen-blkfro=
nt-2/README.md


 drivers/block/xen-blkfront.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/block/xen-blkfront.c b/drivers/block/xen-blkfront.c
index 09adf65532a7..6f958053b5a1 100644
--- a/drivers/block/xen-blkfront.c
+++ b/drivers/block/xen-blkfront.c
@@ -2357,6 +2357,12 @@ static void blkfront_connect(struct blkfront_info *i=
nfo)
 =09=09 */
 =09=09blkif_recover(info);
 =09=09return;
+=09case BLKIF_STATE_ERROR:
+=09=09/*
+=09=09 * The device was disabled after a bogus response and stays
+=09=09 * that way: the setup below must not run a second time.
+=09=09 */
+=09=09return;
=20
 =09default:
 =09=09break;

