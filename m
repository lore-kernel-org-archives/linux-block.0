Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220834;
	b=0ompHcIjOOpMjPZTw/9mnQ1YgRQo7mhIS/Q+TAkymcKHnkzPBtMwqwsNZ1Uxi6if31V4
	 nSnEolH3K+gpF6fGxl2/XAmZxZDjCZSJc61EBR7or8sRwUxymMO2X4YfAb76sZ3YQi5t7
	 YaaH17x2vtDqVFj2p8BI7QKOfRvmtSOipHDfTfyQImDn+lSTJzojIPufxl+wGgTzWQwaW
	 RlH+1YElxIhgFqRGuFPC2kolG/xeQO7LWRmjjZwNtENikqBPaLXMRqv+8WgDOHNGuKBm0
	 aLDrQpZm2a7DHt3qWlEskKdcHRcghtv44WnEW3w9hF5AFUFYZ64kJ5Tt6w3hIiGNXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
	b=5h8z+a0Vs2whXcI2JrEoWafILNsIBJUcLBSSLQynueZRwZ8OQTkIZNNESu4HVlAC3VXO
	 xcJb+jdJ+E/vXZdXRd/cQkqXbsQHPt8exFR8EioKGRow2/F5dF+76tx6zyQCtfKvkz7qU
	 G0rfIeQbKaPG4sgCIEhkObLxiNKpX6HGagCDkqLEJacKQwN9nOU0hUazs4eELDExHjE1d
	 P3BFqYnCTD9BTiPLms2BXJibTbB1i0WaNSvQH5R1JGETB8YeZ5j3SJHUrj93vB51WEaMu
	 R/SlcW0YhmzlOz0kriGhOYptiQgQBbDqwT3FopAle8vTi4AaKrCdlVZS64G6Aq8X9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BE8606A32A
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BE8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2293304f8f.0
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220832; x=1798825632; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=BBMewTlizsaFMmb7WiJYDw9EI8xHHi3U5PUHzo9xg8lr5SeOfEJnwFpGQSGuFYKzzL
         4ZFDIWcLIgY/EzxcBx6Mch+x0yDikobBWYfHbGCR/BGuxqs3cPzQHCjBz+FDGGAl/Eh0
         NRCvkmWzsm7YAIAkfIqMXcC3dakZ7cy441K3nEC53wZqEIPgsCfyWgHUtt1gU0cRLqmi
         znnbCQv/tGvnFj67jutA2PqttWqYAoHIzP/Xb6C5cARnKHiRwqjTzoxe65UQrhUgwOtW
         RIRkjKKqIvRpYJNmwzEvHuVBNWXNoR1vcxmcax75zBg+oYW13ORTaN/9X9TA07Cr5may
         2rDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220832; x=1798825632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=jtPWneYyN79L6lrKRAwA4gHDvtTEd5zsEsU6wznZwVcGegbpoJ+fdMgxERwGIOia6m
         MHD/6cWu5TucNCrLQsbY6eDP+VQrSmkFlMynWNppuanyfPAkYgQZBBlg6qA7LRVZ3SLm
         eXGeONPtxHf+DxMvVqT90XhhUDrsVMKbqFfAiEbO0SUQge45SOcyok2/sysWb4c3l4u4
         nXjs5kKkZanFHiz3P+/xgoG1BBH8U/IadO7KwtafqErOn4xFfxCuMIAwsgb198mvnU2A
         YGTabETagRDa82+ZMRVDsOMoYRIhnI/l9Zxjhkkb3PQJUS5zKRv9vgpJ3/kuJXg4aXkC
         aaDw==
X-Gm-Message-State: AB4q+uGv7H4VMgLLxzz1WG2dSzHrmrSQ9AJdDDPudMZIGIOH3FZxU9PD
	qQA4Wz9IBTR0cke6xsSUL6McMVKLFl+AKX1aWGDC+mImDQ20JJ4CgSNcADWmh+D9fiVpteXPpCl
	4f4hfIxwvyncH
X-Gm-Gg: AZFdTZd2P5irsqRKbJWrp22oHGNdMgelid1JVgSkBO5ir1snxjqYFd56Jyp7j8ndmK3
	S+nc5j2U4cSESgS29D3pNdPO0W35xOBLXf1Vu+QLuZcb8a/gw44P9E6AlGwU3zkAY24yi8NGn4H
	/p6Wup9VKQfgAgP5Z/RV7sIX/ZOl20Yt5eHMR0XAPJHYp0IZ66CpmlFHnxLggO4aFshplP2jB+J
	5fla9TbDGRf43GQiaidDd4RfcActr+nKABVHdcdoACb8jRiLkJY3P4b/5fIBZaXI0biS8g6SXB0
	nqyG0+LpAqlhpmtxSpc2CA9l4k1huTfj0gMBnsuM4jq1njsA8yxRYjVhHn7+poEn+StAN3HbR+o
	AuztlZqt1gNCIGT1tRlSnLfjXN6qCL8v2IMentJG6/Lp1sI1idY5QC4tt/JRN3MxYIZhzqZ2QRE
	hg6QD9N00LiDcAk/ui4BOoz3tzqJfLCXhDdey14jbV6F4XlXH7WvrhYOW2L6O+Jsyn02Qy3oZgW
	gJ9Cy1+1nXSm/O8/aY6+g281+LSDuF29DgcyBGQnphLLgWpyvkyx5PRH/PPlkt+Gt8zO4jAS/6N
	iWCMMER2TOFdUMkG5ieWN/cCQ6JUnZoA1wTKVcX47+uIKrl+v48Tw6NwaFu/1jJCnV+WAdKR+wK
	C9AMY81k3VamI8xuxsh33v2JJY/xfZ+bPR/o2GFI9bW0=
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr220896025e9.26.1798220831604;
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm523576015e9.7.2026.12.25.09.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:10 +0100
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
Subject: [RFC PATCH 5/9] dm-zero: report the target as a hole with SEEK_DATA
 and SEEK_HOLE
Message-ID: <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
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

The zero target reads as zeroes and has no storage, but lseek() on a
device that contains it reports its range as data.

Implement ->seek_hole_data(): SEEK_DATA finds no data, and SEEK_HOLE
finds a hole at the given offset. Writes are dropped, so a range still
reads as zeroes after a completed write.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-zero.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-zero.c b/drivers/md/dm-zero.c
index 9a0bb623e823..edfd0b857468 100644
--- a/drivers/md/dm-zero.c
+++ b/drivers/md/dm-zero.c
@@ -59,6 +59,13 @@ static int zero_map(struct dm_target *ti, struct bio *bio)
 	return DM_MAPIO_SUBMITTED;
 }
 
+/* Reads return zeroes and nothing is stored: the whole target is a hole. */
+static loff_t zero_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	return whence == SEEK_DATA ? LLONG_MAX : offset;
+}
+
 static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 {
 	limits->max_hw_discard_sectors = UINT_MAX;
@@ -67,12 +74,13 @@ static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 
 static struct target_type zero_target = {
 	.name   = "zero",
-	.version = {1, 2, 0},
+	.version = {1, 3, 0},
 	.features = DM_TARGET_NOWAIT,
 	.module = THIS_MODULE,
 	.ctr    = zero_ctr,
 	.map    = zero_map,
 	.io_hints = zero_io_hints,
+	.seek_hole_data = zero_seek_hole_data,
 };
 module_dm(zero);
 
-- 
2.53.0

