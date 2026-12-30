Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645632;
	b=oMH3UewaDzT/9uytUBpGu2j4gy4N4B9QAjuHyED1nGZ/ssJ0qpz2RGBdj6XcU8qPVIjB
	 ljsJcyYPISyZ9Nudf4RM+tLf9NI9rmGE8jy23Hgdsb2f4/CkVgPIcyMfmY9YcCATPkxfx
	 LXRbBH0H1H+hMMrBVEv79vUSqWFRUBSkkqBqzEdBrffB3TrHYakopOE+Jqpv+f01l1V6H
	 KTI3ogCM8gCjDj0RYHjX7vu51KUIBVYoFRU47eIsrd8B8j2Tz3ObyDsZ4a1u/WteXvOGM
	 Fy1BlxC4UzAZSaw3VukjR+uzIvDhtSvUpV1NgAQJKfJuoIKrdGGpACTEeG3r+vWMt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyDgaXMTU81WXuCB/cCzMUOY6UZ8JNLA//exxZoRJrE=;
	b=eZk6ZRsQg3g83Py2DedkgUNbEm4/WyrDeQP9aL2k9DaQMecHB5BgS9CAc+9D2vJFbqoO
	 Iivx3sxsIX/88naG+kTfyjt72hjAgYkz/lCeab0cx9LQ0/Amvurow6A38B6CMaJEothJZ
	 GhHVIrzeVbO1zxnXOA6b42i/KVxAncHEPf+vhFIN0/AsyFfDL4f8Ms3q1cItIHwaFtKLs
	 3vOnnvHDsk2ZsKLVOZj/vsxtSZ21Gy77fjszmaY8w41RLVUMZh1EJvX0yoHZ/62vexJqz
	 hq/WD1sApHzz5xjaIVFFhwYPmaUOpFN7H1ModVUndRe9jZYGNKh4gWkgfm3E/S1irlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd8BtpqT;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AA6606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd8BtpqT
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8ef7387257fso265438b3a.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645631; x=1799250431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyDgaXMTU81WXuCB/cCzMUOY6UZ8JNLA//exxZoRJrE=;
        b=dd8BtpqTH2l3v6lvxFPDhQTYOso5sya8VlE+EpkyjdWW+CgKFg5WHVLSxUgguU6fsA
         yofmP4EJcJD7LBSXmbbIsYoqlcYyzB0KFtjiOq8VQylWEJTl0vbbUYCiuUU9Y+LGChUw
         gK9wdJzLankUx9gp/Qi1VJyuaKg2BtEuah7LEbjA1LLvWRrmhTFFNIXIQAD0bG26gSdq
         Umw/hlCv8O+R+3R8ALZKDNzXdujc199J1nAC+MuQEMWsga+s2bzPDldEb5u8lRvx0p7o
         JmqxHJxnCL6jjBfRAJTpTTMYhKGCCtgdBdr9mfY0oFCggwnmNwGrZ83zWjbo3ncnq0TC
         2NOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645631; x=1799250431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyDgaXMTU81WXuCB/cCzMUOY6UZ8JNLA//exxZoRJrE=;
        b=UgwOBG4P64G2yus4fXSnGEvK886MsWdsCLvzHWAdovNBS38PhV0MVYZC7gaeWyKcNX
         ngBmn50SiiV7L8JyDGHhjU2pP6xCdnNNOywvtHC9qmumJUS9IQ3exuRu54s9B9qW6q5D
         QXrbfsFYZ41W2YLOa13QgmZJtOzyAe2/SiKWBQgmz2tUIKJcr6K6dQQlgpF7O8CIR1ew
         b0S3JWK39crLVwStpE1RYlhYg6tyigriTsBk2Pl0cyTjNU1bLUs2DXpSEh4im8hvdlMS
         Ps6r4O6Dp51CuWcyXxtby/FKP0JjQcbzRmMIZjQHRGNMDfFdpE3FikrvW2bjt7N1JAUb
         kMEw==
X-Forwarded-Encrypted: i=1; AL+hErHFaSmq2MGgg1AAVU5eBPmcTr4i7x/tWdv7TI9FR27NjXl+PWvJ6/juFiRdZmftxnBDwWKUfCrZmoPRsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTnaxihziJZgORmNy3TRpJnZ6bEAh43ocVw2Vk9KB7guMtxnsY
	HxEUq2YBV7hAcjZHKYuerm+Fw/NQk1Gve/zkqHyYJcvIg8TfXch9FfkP
X-Gm-Gg: AZFdTZdiXIty0EiYCPD9fEyJE2kvR6J6KtQqJYCY4k1YX9ZYr2n3bfsTWa50FXVrOdj
	6UE9V6Wb4kLik6dVjHVYCeWEjDU3futJTKu28RDU2oiIFTynqj6MvPf66DbeHNdk1jYRMhsXeE0
	/PKQ1O5stCpjKPJdKoMZv5csSmRmSvUUnGwQT6RcZZP0CfMan5dFZKP7nZz8BYIDHotLLutHV85
	kHhz+y3HXhnn/yXdgozHmXQ768mlrPmjcxxw5Kmh3q5chdf2ZjLyIu3M+FKtbB/jS2pUBJ8bVQQ
	q8h+EjPRW7R+NIDWZ+OCFP6JGt2Mn0D32k3hfFx+mfPJPWdE0bKPEAXFWhedyZexmdWPoZIw0YE
	r7r87MfPNkAhlqk09qzy7USo8XRGfsF6Y3R6IeSftP3X5e9O8k9oAtAoJNTjIc8s5lbHotjw9Qo
	D/F1ykR4/6azHkSVOyo5r8z3dRH9+e/mIiXuhaEZpVimTT6JZ9P02Zz1pNebqwCursJFVPnneIQ
	YsoXvGylQrbZ4nkO1Pg7+P5uLC5sKeDex7yxdfAxVscTP8z4wF9Ruplysj2CpehP63gwJtKzh5w
	a9FCXvuaRKdRVH4zkwxeFiyWVXHSIjLxxsunhKX7XaWmQjrKdMtX9AQV3Pjdyu593M7NP7XpwUs
	kTv4RPqGi9s47Xe7ow4ScpjdxtMT9MjurQFwHsgdHhHCyEtBH7sabY2ABWrFCuauF8DLXKlwCG4
	pJMCJh8wtBaiE=
X-Received: by 2002:a05:6a00:a50c:20b0:8f2:44ab:a6b1 with SMTP id d2e1a72fcca58-8f274df2a53mr26368450b3a.3.1798645631475;
        Wed, 30 Dec 2026 07:47:11 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:47:11 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 5/5] zloop: keep the zone error flag if the zone file size is invalid
Date: Wed, 30 Dec 2026 21:16:40 +0530
Message-ID: <20261230154640.59673-6-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261230154640.59673-1-namsingh419@gmail.com>
References: <20261230154640.59673-1-namsingh419@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

After a failed write, ZLOOP_ZONE_SEQ_ERROR is set so that the next
operation on the zone updates the write pointer from the zone file size.
The callers of zloop_update_seq_zone() clear the flag before the call. If
the file is too large, or its size is not aligned to the block size, the
function returns an error without setting the flag again. The next
operations then use the stale write pointer.

This was found by code inspection. It needs a zone file with an invalid
size, which was set by hand for the test: after a write that failed because
the file system was full, the zone file was truncated to 5000 bytes. Then
only the first zone report failed:

  # blkzone report -c 1 /dev/zloop0
  blkzone: /dev/zloop0: BLKREPORTZONE ioctl failed: Invalid argument
  # blkzone report -c 1 /dev/zloop0
    start: 0x000000000, len 0x002000, cap 0x002000, wptr 0x000c00 ...

Set the flag again in these cases, as is already done if getting the file
size fails. Until the zone is reset or finished, or the file is repaired,
operations on the zone now fail, and so do zone reports that include it.

zloop_rw() still clears the flag before it takes the zone lock, so a
request that runs at the same time as the update can use the old write
pointer. This patch does not change that.

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v3:
- Add the Reviewed-by tag, no code change.

Changes in v2:
- None.

 drivers/block/zloop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 0c5eb37..24d4f74 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -422,12 +422,14 @@ static int zloop_update_seq_zone(struct zloop_device *zlo, unsigned int zone_no)
 	if (file_sectors > zlo->zone_capacity) {
 		pr_err("zloop%u: Zone %u file too large (%llu sectors > %llu)\n",
 		       zlo->id, zone_no, file_sectors, zlo->zone_capacity);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
 	if (!IS_ALIGNED(stat.size, zlo->block_size)) {
 		pr_err("zloop%u: Zone %u file size (%llu) not aligned to block size %u\n",
 		       zlo->id, zone_no, stat.size, zlo->block_size);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
-- 
2.43.0.windows.1

