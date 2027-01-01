Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766357;
	b=dKS3IzSZfsDQVzIZGf1cFhCtc8g/eCE5GRI/cMl3ZESMSrE+Ka2rYr79qw8E0WImZTlf
	 c/4601H/MTdARs0Zi22iBLPiDwh+/VeXtBVXfyTKYuOE3ajmOwsxovYCvwt3D86QLi4Iq
	 X6G0QsoHpdINwUyspyutmEHcgttn8hsrJfDD6Wt0kTDMUjs4bxmphEGHMQ65Vg2r5RNFP
	 gDEkmXyi6QHGW9gUS+++RNtPQBfcBrzaJVMLfSHN6vFmwpEc4CKTSEwUjYkgeCHMWvRHc
	 pqlblK9Gahkwv5hGshMvILDiPwwCvBCx015SKcFU4SDI5RYIoqkVve5wg0bqh7CowgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766357;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H/3Ko3TpUyTCNGZNgD+dWi0BxZki8k+BZSNuWKR9n78=;
	b=JEhsCZaT9GB9pNY9FCF+F4TkZFS3SogLWdeuIgJbMJxcV+8kOTaq4YSJHTtlo6Lb4Bwo
	 QlkGvN+eL/PLAN0Op7SztScOmu2qu9looQBDjd1cIf4AAhFxJ9UKvp0eSJsGf84L25zH5
	 fOjnrE6dDJcYKLsuHNtkHjCVoo//zVSj4UlP4vceRD1MkDeZCLczt+z6aNeu4vDrlxHz4
	 Okg9rUH+iwdz5rC8vHj2BFccThCZVfkNV7At3k2HotxpMVdx7b89iBQDzWN4Q28z4lfHS
	 E7COelqNkR/OrzEzN7rUu0IMG5yHZGjEcRa2FQpsXeW9D2EtixqZ+EnbrQX0dfMHyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u5iSrtKx;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33A4606A31F
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 01:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u5iSrtKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798766354; x=1799025554;
	bh=H/3Ko3TpUyTCNGZNgD+dWi0BxZki8k+BZSNuWKR9n78=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=u5iSrtKxDMZMbCuEE8eMOUz337+u0DkUc7qtB6VBexrdbsndjnEyHvF58SfKm42gO
	 JsG+xYImLMcCvXXlzel94jVP0BGo6GVN6ICR32SiYBuPHB9aa/b87iAOn0uqoCA58o
	 l5l6hauwTZMZuRfGiLO+NCfXAOD4aVNm3eqNvXXQo8Euj6ZTeLM+fRESi98F5I4q3u
	 f+DKIaAS1QlfH86mm8+N1rwjK5Z1F310KqrVm+A6zn/kH8eAIUGKqtQbCHKtaI9+64
	 hzK7BibJitkhYQJ6bZNbnxxrM0a7idh24MxzygVx5+1fF+6MljALEWvbAP4lHn2X4I
	 1HylQanH/LVaA==
Date: Fri, 01 Jan 2027 01:19:09 +0000
To: "axboe@kernel.dk" <axboe@kernel.dk>
From: Harrisoonn@proton.me
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: [PATCH] block: fix overflow in write zeroes unmap limit conversion
Message-ID: <GSr9GQ5F1AJbDo6E5FazvUA4DIVHHrQ2uux6-A5ZtyS-9lloeKJVJ6rDWU7-Gv2oK2UIO0Q-lYr4BJG2gMlHEaW9AmQHqIpMTfFDJ0FiDpM=@proton.me>
Feedback-ID: 215551648:user:proton
X-Pm-Message-ID: 5816ea45cc7c9ce1426e155f7c78d589fa5b684e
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

From 1849663cb32d2c44f922cfab839d80692e010ab2 Mon Sep 17 00:00:00 2001
From: Felipe Yorrison <Harrisoonn@proton.me>
Date: Thu, 31 Dec 2026 21:56:49 -0300
Subject: [PATCH] block: fix overflow in write zeroes unmap limit conversion

The hardware write zeroes unmap limit is stored in sectors,
but the sysfs interface exposes the value in bytes.

The shift is evaluated as an unsigned int expression, so the
result can overflow before it is assigned to unsigned long.

Use unsigned long long for the byte values and kstrtoull()
to parse the sysfs input, allowing the full hardware limit
to be represented and compared correctly.

Signed-off-by: Felipe Yorrison <Harrisoonn@proton.me>
---
 block/blk-sysfs.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 4f7103285621..3b18a3b48afd 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -296,14 +296,16 @@ static int queue_max_discard_sectors_store(struct gen=
disk *disk,
 static int queue_max_wzeroes_unmap_sectors_store(struct gendisk *disk,
 =09=09const char *page, size_t count, struct queue_limits *lim)
 {
-=09unsigned long max_zeroes_bytes, max_hw_zeroes_bytes;
-=09ssize_t ret;
+=09unsigned long long max_zeroes_bytes, max_hw_zeroes_bytes;
+=09int ret;
=20
-=09ret =3D queue_var_store(&max_zeroes_bytes, page, count);
-=09if (ret < 0)
+=09ret =3D kstrtoull(page, 10, &max_zeroes_bytes);
+=09if (ret)
 =09=09return ret;
=20
-=09max_hw_zeroes_bytes =3D lim->max_hw_wzeroes_unmap_sectors << SECTOR_SHI=
FT;
+=09max_hw_zeroes_bytes =3D
+=09=09(unsigned long long)lim->max_hw_wzeroes_unmap_sectors
+=09=09<< SECTOR_SHIFT;
 =09if (max_zeroes_bytes !=3D 0 && max_zeroes_bytes !=3D max_hw_zeroes_byte=
s)
 =09=09return -EINVAL;
=20
--=20
2.53.0

