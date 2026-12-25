Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220827;
	b=ZsP5kVCH8HGaZGyP0ABdeY/N2Myk0VZoAolzDt07BDe4Mhl0MjSDLFLYQQeKTFP7H3Tc
	 Q0z9k+v4d7RkL+Yz7xGGtF+MXqonM80knECdc9rb0TrovlTmxTxcn6l6EOAAaY9dkUlFi
	 PqUdVIWKb2GTg/wwoZn+jldd3FJ/oCCW9IiC6BQ7yA0+DaONqG+Fql/IdEpRZ1PbUyYtX
	 QumI7AOUrTYuskBw/cXTUZkZZ/FuSxK7COodxqBtNVhvnzvw21I8BTwI2cXkmV90OdTRU
	 cU5dMmSUiGGaMvCExH3fNAH1xDjObeXUjK5kIkhhyJB6YFgnp2dQ4Pd1fEzzETdjW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
	b=d1aKseYGOY7afR3LceycgmdK4ERPaFTtYIG7yhCLkGAZWSB2OmFrVG0/j/Rqjq1UV8cW
	 42Xx3nh82P9Nw+yvK4NGAlWNZaAXr7UCLnabUmPdPusCdNf3qs9o32+chF+trIsx9b87Y
	 vL+WWf/3bggAebI9BqU+gsLgooqI9ba9ln61Bb/aP/a+/J3H7jEkPqeaTPMAA9oNY7rZe
	 62Kng9880FrALQ3kDQxzJ/Q0Hgn1YtKqDigtUhC4s5RhVRGfp+EG/ccPHtwjlW4ZdxDOd
	 CTUgzxgnxFOgL9Wja8LT1dOlUZj5Pr0YKYMMBdgVUKJTP5adPWtxQWUxiiExuH1Rn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D9C606A326
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D9C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so213233f8f.0
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220825; x=1798825625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=bD0FOaesi8UFJ78yUmWNxfGB7wQOBpIlMiKyc+hgYVjlpKqnNu+/zJyfp0TW2kXC21
         RqFoJ4KUz9QvSaDdTE9LRVlTcQ8QJB/VNe2putInt6LDRPcqaruDZmeDHRdxAa7VMeN2
         UhhDnFpYpgXSYfOZV3uaSgGQaljW66nKFsdTYXdUwLJKxzGiITSPC+LI8SNKMsbQm8hY
         icaH/K3K5mletKGkEyIyYjE4r2Vk1Gp7jdyzOeyEyzV3ODGPONJNrF/xEv90ihYZY7Ur
         STinRr3SgVAwHd3/aSa8jn4pQ9sdp9L0CvjvHwjRkwRV+nGmhhY+owUYuNrexFw0MkWK
         fSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220825; x=1798825625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=oo2zdpk+on9TLJ6+9dFiQztbARJCG99Q/wy0yb+XlxWxw3shko17PqgOPktkpZTtBj
         Ve+LQ3/H/UTb40pKmHrE6ogEmVwxbD48UWPiPAyIXkpEDGbCkfg2ef1tCL6OGh2EGI0f
         AtluTzcPIJWZYSYa8vRv2BGzrz5mIPwxrcY4x4yWKhgyKj27fLRBi+nPA5CkU5RVthHm
         S7vHxHxfluyW4rvtX7GdG86OjMV9jB88FFtXrA3UktEC8XHnbx7SxasLw22eVw78IBR+
         N7UGXnzvJnY8zxyolKpVXL9wMWmuD91ZPt18GGmNdVEb5v9/5M1vDUEQHxPltU0CkWEZ
         J1Tw==
X-Gm-Message-State: AB4q+uG+rbFnFlkL+yhHD352kd7TUcz2mXIoPclxLb60ieGKlQRnr66f
	1nQeqUAtnNISevFlgoxgvJMW3aCE9pKReuipwwcatksIFndRkhFv2qPs/LIduJ6n6+Y=
X-Gm-Gg: AZFdTZdq3wuaNwz8oxfI8MO4v6yfcNr1u2YA7yK8v9qyaqRDsjNHaey+PEfOecCgJJ7
	puJwc3a8AmE+Kep1OIVKL+Eed61UiZxqw6wdApzfpXP+rS1UPiNfE6dZ9xo6MmenoLNQXRekDGJ
	eu/oEQV91zJDskX+8pcaeOk1hIPUuRnUArZ5N4tYd5wIezQfkwMKTQ87QT6qH4Q1NjYHwM/mCiQ
	5EMGlG2xn9dWGaK16vgsJy+cu1+ZeBoj/4EYFeZ6mDXr41DAoSghbY/p7hP0EdbPJRUS004ZJXx
	saEDUtEGE/3F5XGmvbEKqIAgfUR/B7kTCiLUVGy5lYAShttyCHZPFDKtEHUwwrLKHcdj18KztzX
	w+BduAlSBO4LrU5S8HMJGlFq7cSxDJzVa2COrJ1xT9TVuciVh/MRrT/O86oKu9MH3VCe9V42xRO
	IPw6g/tnqHNlzdSZ4UnX61aZ+wbapRzA3f/24+a6l7qCCFE1TDiRQ3uQ+sXmrJw+F8ctP02t2Y4
	msZUL0ULJefXVKWN2xzktlwToXAeROOQq4BpDd/TrbndfBDQ71yCAEVWlYEFbex7aHDIi6KPqek
	6E4B/ZFf05+f7bGLiB2nrpRtSDRq1IgylVxXfJNDzs8B7Tr/k6Gb3Y+RfWzG04069RRdX5UjvB1
	fy+xVYszMXH4vK482LtJing==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr10553249f8f.32.1798220825206;
        Fri, 25 Dec 2026 09:47:05 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm18825495f8f.0.2026.12.25.09.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:04 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:03 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 4/9] dm-linear: report holes of the underlying device
Message-ID: <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A linear target over a loop device, a thin device or another dm device
reports all of its range as data.

Implement ->seek_hole_data() with dm_bdev_seek_hole_data() on the
underlying device, with the target's start offset applied. If the
underlying device does not support the query, the target is all data.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-linear.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-linear.c b/drivers/md/dm-linear.c
index 38c17846deb0..3dbd173a40f1 100644
--- a/drivers/md/dm-linear.c
+++ b/drivers/md/dm-linear.c
@@ -150,6 +150,19 @@ static int linear_report_zones(struct dm_target *ti,
 #define linear_report_zones NULL
 #endif
 
+static loff_t linear_seek_hole_data(struct dm_target *ti, loff_t offset,
+				    int whence)
+{
+	struct linear_c *lc = ti->private;
+	loff_t start = (loff_t)lc->start << SECTOR_SHIFT;
+	loff_t ret;
+
+	ret = dm_bdev_seek_hole_data(lc->dev->bdev, start + offset, whence);
+	if (ret < 0 || ret == LLONG_MAX)
+		return ret;
+	return ret - start;
+}
+
 static int linear_iterate_devices(struct dm_target *ti,
 				  iterate_devices_callout_fn fn, void *data)
 {
@@ -201,11 +214,12 @@ static size_t linear_dax_recovery_write(struct dm_target *ti, pgoff_t pgoff,
 
 static struct target_type linear_target = {
 	.name   = "linear",
-	.version = {1, 5, 0},
+	.version = {1, 6, 0},
 	.features = DM_TARGET_PASSES_INTEGRITY | DM_TARGET_NOWAIT |
 		    DM_TARGET_ZONED_HM | DM_TARGET_PASSES_CRYPTO |
 		    DM_TARGET_ATOMIC_WRITES,
 	.report_zones = linear_report_zones,
+	.seek_hole_data = linear_seek_hole_data,
 	.module = THIS_MODULE,
 	.ctr    = linear_ctr,
 	.dtr    = linear_dtr,
-- 
2.53.0

