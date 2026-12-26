Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317987;
	b=wFI8clk2jd0Z/fFwTkGn6Nll49CknZakqg/K9rtSi2vSSYQcDGc3XU8i7iNoqsVXInUb
	 JNRFMR2k6onRU+hushrb6y3nchNGwuRWRu1Al7B1qOkKLvVzigpa1teflJ+YkjibSy6nJ
	 2BoYgZ3s9wnhueBH1/5P9pWCmXYNUAqtvmABXTphrrMCAkrWzGU7XwCyxipiN276atUoP
	 g6+RRc92V/KbKKC/tDvjWeVSYclclti2ZyfArlULWLLGfSAM+91b2/KYMdpAaDqErhFaH
	 kdcyR/3QusyxBj4/Hpjvj9TzcYtwhAbutB3SRq4Usg92QZsxyGy8NdaNXe8yXFI8nOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
	b=MYxvE/4JUtnLkKmmcHpyGEtvGsFIwP+SehnovcfiMSzwk29hpEwGvXphTIC5n9gjgI8j
	 6vElS2UTdwiXw42G1ATP6dIbiLdBcVJxYX2K5RyWJlkuU7mERmBIu4WASiNnUBuktJm7O
	 6Z+zB7lKmt2FHqj8JtxEWgGIRyavMGa5ZCusRr8blubtq+Lf4BZ/bk3q8WnG00JBqyA7Q
	 +AIEtGs4bUW9bWTyyxyw3GfY+fdLSFQtCGgsKiQw+1NQqX/IUkuybkxGLSMyxQhehrcUu
	 IOsS6jt/fowaKPVNRww/4CGger9T1I947CACIXSMgee6zbmLgUQi5CE0Wjc+KwNp2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySHZFxXn;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF4D606A337
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 20:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF4D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySHZFxXn
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b92f9a2d8dso21606817b3.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317985; x=1798922785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
        b=ySHZFxXnMJXWltp6vDPvI+5YYXubWOH5HK8MoRa8oYr3GG+o/GUR0EUzVFUfUqcoWH
         GbeYoql0DLGU4f4+K4dOW1Jlritl4SZVfqph5/9sVapvadW4oW/Yc5eFuOgqOr9Y51EL
         NkdUVa7at5PydUgAYKusLs1VCx4muMLa+m4a0ax8CCXMaR8kxIolcy6r5EIR6jNDJZjn
         pGGgIKQ9TJ43z8l3zI+OG402LPs35kFpEF/0sD/juzfaeVcQdJoT+E46Gh9j1DqcfuXg
         jT1gH/Q6Wv8acgPiS6mO9TbmN3DWUrQZGxHO0hnSQl/u+Bg170AR2Vy7U+Q9e3OZh7IE
         xOng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317985; x=1798922785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
        b=Og7dyT3Y6IDRpAtc5GsJi+pi3UrMNGtVnsr99lUdD2C+syMeJAVWJCNraUHbnn7fj4
         sVqOMLQnpk5jNFmb+AZqYnL51areZf+Ar8m3DqkwY+kZzK6CWE93f8ERk7r2POFsDvxQ
         jgBoURLp4fJHZAGn1IqCyJMUhIWuutq1vNK1VFfnhpWELwg0XmCVvIk++KEJ1TRi7xn9
         sBq5X7mOuzcBAqYgvnOBT5rBx7FxFzpLlPjzUoR+LHh/pSngwhkYe1bvqx6woGkslY3U
         S6M+AUOODaWbHx1nQX7GqZcTNNPB7le7/V6A0CiG9CfdnvbjdaUz0XS2nMp8I87EXgSX
         1M6Q==
X-Gm-Message-State: AB4q+uGnvgMIUJX1RVzSfa833/8iApYbbjXlPshAZy+Dqy6BJIxrNAZg
	rECHdaKdDHtS7T+vLCQxWmMIUvokcwBMhOdTTsL7EJMR/Dl4u1BxM5ey2e6/KU4Rbc77Pw==
X-Gm-Gg: AZFdTZeLF+xNGp8kbNZntVVzdM0VWMEnbSyP89IMmzS8RhAZ+0egsNiC6oaR0mChKpT
	b9xfWStr5mk5GuJIyS4fukKLuMgeEePGBKrT4iNdv+PzUU2zD8Wf8pe1a21d/vpB1f108ijzC2o
	Mv7sLqqUu/hbUcUJWQLECsk27T6dbmP7F8H4fV85b93U5WCqetuBzhXowC9IFLcfyVwnEY7vgUR
	6bqaqdxoRGdCd8oFyrxmx7Sm0AXwbrGM2isStLpM+OdAT9xdrvShEca1NXS9DMLyXM4KiZcjPqQ
	4X64mn4kGBh7sx6OwhXk2rJALJf+FW3qrmAdR8PdxQh1M8DMCecHKlbHhmTDaHFfYRz4Zk8hokk
	2fgOlXEuEF+xJR9l5lf7SX7y5VWorujzxbnRqBDzL2g+GEA9YQEn8AisUGCYmuCD5ixDul7Cl9T
	iZDjp8aG4F3WpymG4/xuNzf9ksqoACTuPg9B5NWt4eVJ1YymHadKmWeCGQ5Ntnv7b9HpWkaumdq
	KQBEHGmlX1rCE85f0SZYX0B/Nfc/sUqdBuvHe3TcPbsvz7hUafTTsmAUTBdeHkRCKbhKbz9WfEc
	z3xh/S1jWDNkEi/pLdymAICXuWc6RPjAI58LcPC4XJE2
X-Received: by 2002:a05:690c:3012:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b911a3d3efmr63812207b3.14.1798317985488;
        Sat, 26 Dec 2026 12:46:25 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:25 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] aoe: limit data frames to MAX_SKB_FRAGS sectors
Date: Sat, 26 Dec 2026 17:46:09 -0300
Message-ID: <20261226204609.1336984-3-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204609.1336984-1-qwe.aldo@gmail.com>
References: <20261226204609.1336984-1-qwe.aldo@gmail.com>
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

skb_fillup() adds one page fragment for every segment of the bio range
that a write frame covers, without checking the number of fragments.

The frame size comes from the sector count in the config query response
and from the interface MTU. With an MTU of 9252 bytes or more a frame
can carry 18 or more sectors. A direct write made of 512-byte iovecs,
each in its own page, then needs more than MAX_SKB_FRAGS fragments and
skb_fill_page_desc() writes past the end of skb_shared_info:

  BUG: KASAN: slab-out-of-bounds in ata_rw_frameinit+0x108e/0x1620
  Write of size 8 at addr ffff888007fbcc80 by task kworker/0:0H/11

The queue has the default DMA alignment of 511, so every segment is at
least 512 bytes long. Cap the number of sectors per frame at
MAX_SKB_FRAGS. Frame sizes for MTUs up to 9000 do not change with the
default MAX_SKB_FRAGS of 17; with a larger MTU a frame now carries at
most MAX_SKB_FRAGS sectors.

Fixes: 3d5b06051cd5 ("aoe: for performance support larger packet payloads")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
Testing (QEMU, base a79543c10b20, KASAN; veth pair with MTU 65535 and a
user space AoE target that advertises 255 sectors):
 - unmodified kernel: one O_DIRECT pwritev() of 18 iovecs of 512 bytes,
   each in its own page, gives the KASAN report above.
 - with this patch: the device uses 8704 byte data frames, and writes
   of 16, 17, 18, 32, 64 and 127 such iovecs and a read of 127 complete
   without a report.
Not tested: real hardware or a real AoE target.

 drivers/block/aoe/aoecmd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/aoe/aoecmd.c b/drivers/block/aoe/aoecmd.c
index c7f7621..401160f 100644
--- a/drivers/block/aoe/aoecmd.c
+++ b/drivers/block/aoe/aoecmd.c
@@ -1599,6 +1599,9 @@ aoecmd_cfg_rsp(struct sk_buff *skb)
 	n /= 512;
 	if (n > ch->scnt)
 		n = ch->scnt;
+	/* skb_fillup() may need one frag per 512-byte segment of the bio */
+	if (n > MAX_SKB_FRAGS)
+		n = MAX_SKB_FRAGS;
 	n = n ? n * 512 : DEFAULTBCNT;
 	setifbcnt(t, skb->dev, n);
 
-- 
2.53.0

