Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227190;
	b=ISqWUaVFF4va989Eo79Nvi3qz7k1xHgFEjRAOGVJ6Z3x1mEczfWEmjStX7Km/uIuGWKV
	 fnrHwXHP7R2nBtwlHx6ppWXnIP2PdbyjtNuS7Gk+A4/UmNjbU2b9Nbhm7RS9sOB40nAOe
	 3UHINoFNvzlEri4MfPavJ1ILdQBS7kfZ15e4m6FO8yxhIN2xL1Jbkdtv3UyYFfOoZDA+p
	 LtnqoxRF3Tshnhw8jSROdeyTFoACFKnvP3twXLuZl40wQ2gsatcLTjtRCE28S3QEOwsXu
	 RxQKURWIhdf2JvFRvHCaj8ylJT9kZuBe97SNDzWFLPlO8dPjllFwAmE/pLp8UwrKtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
	b=ISuxgHgpDZh5ZZ/l0fdQU1FNEuayfQEYELTr9n60DZ5gBvs80WjncLY7eTJ435sG+Ce6
	 /0McJmn7aRb0wqHbiYOmDux/Udl4zeKBRvzZoTR0WT4kL7ZyiSToHLTKm/kLyo2c4ZVEX
	 817ykUtouLaNgNwO376im20St/JdHgXQtNEzjiz0HpkY8CyPvgsBDHjgDGwUBgWQxPIMW
	 b9PsC6E7Wq8iMTGIcpsnWMjaFOoWZ+kGr2gRFO2HUHnlMarjgAl64R5G8XBepJ8VM9U7b
	 jLCrYEGN6xpMAhr7pzxajYUzFnhjo2CAW+KCk0SUuLzVbIYdfShpywwvJXxDoxDMAIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9190606A321
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 19:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9190606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4636593eec.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 11:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227189; x=1798831989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=d5SNZDgwXFCcrnQYYFwMDgIJhcXsANMOE6HvTDV8YDWj/bme+uZihF1izbADm6WMux
         beia+yFYKU2+qqlcXA3fQFpAzu6SOrk3ZYE4wLMniEt16sHQkpGaGSwXuY0d0gPApN5L
         dJLBPWiBqR6nbEfRrcDog0WbnycGev26vwVo5tl3dcy631xD0YP5PffKSf+tFJWkQYNK
         87W0LCXlF0VMfpEzMNVFG4zGnQlG0faYTKfrWapU7tsr+UNXGJaHBBIthpaFiXdQP/5J
         ngbPwgJ6Xn2zwxoKvmYKZ+5gqgpZL3+ly1zPpRJPOjMIoxYISw3fSKCZZ+HkSuhjKAvO
         7zfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227189; x=1798831989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=reTESP1xF/bpeSaC6tblH4ZHqTt0MBzJlmjgP4Iw+OK45fnekcpH2Dr/TU0dznxP0y
         M4qbRMXMjre/n+Efvu0R/gqIF0uhp8ZrYsGMGMZU8ECdDUvACVNuMV7R4gLH2MRMhuaQ
         xoMTNOeL8YevxqTRXaJr1NdP9W+Qu/6gVG/jt7WO6HyQriFD0+Yr+d2M0i+CcJp7rjPH
         L0HD2u4/Rw4SYZEsJkAR0PgbjaI1ToT7c+PaIUMtSS680P13TjKooqTKPxAwZV/2dT+C
         5Nz70lkxRfRn3Nm6Eaf9UAM8UgSIpNx2Koqjd/56NWj7D83mOMmGF2zKT1OaC6CLqKRH
         XdJQ==
X-Forwarded-Encrypted: i=1; AL+hErHRVlHuA7j7ChiMLZv4+FAELWUE36vEZidW3+hjC4RvH2JqbY3YAAbMs3Rt7VR6JqMtwCKbUJNq2ff96g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhOFI2xACkGcB+XCENsc0EMAfC5RZg33RY/WlrIp+8aWcN8X1O
	po0Xo4us6a/aDBtwnHU49TZMpQPg56gu3yZPFCapNKx31bKxi/pRLnI=
X-Gm-Gg: AZFdTZe90F8oEwZ51uZCFi7CZtFvz6vf4UoorhX8/5wLdTA5BVeS7pC6/rSCksoD0lG
	bHny+7Nacrehh0armP/MAth1zmoXUeRdh5wUBz5vNCX4bBlwWL16KDGO7SpYqb0SE8d9Rn366Gw
	4OCJ8qe2H2qP3wQRAOCFlU9u64PdSa56LxRDj13LWBGDqRq523S17g8ZKFGNEObc58iS2ue7/qt
	oMn0uI+2+q6oSGNLZLJMfbCS6U58nsrIkub09EVALP95FKsTGE4g/NKaqJ8mVsI/gXbYlcI6CQw
	KV/XZ4hx1KxwXnil8FD388EBDI7ojoZ1YcFOUCqHoArKLoCLmThLorBPjlJxWgcCs3k6kKj6Baw
	y8oPdyJKjNGRsTPL39HJjqlZ2DWGDMzgPvq+PNeYRbIFRsJRDFWVg3JwvBrDh2Zku+EvvNU1bx0
	EdDb9WaAYRFsw8FtipkeOb9CnyJGVjZ+8if0gKQ3E+a9oVwMLarDC6NLHQna3FnmxH3ezarlclR
	cAdFo0kqh7jt8SfGtm+j+E7Ton6N7PI7yYQ+f6OY1AR0nTqsw/oHkeetJ1nYyq4SiMZVychYvSY
	+uMn2OIn5Erm+u4Q0mmYLUz/Tr35SN5pJuGDkXBX4c6QnTABMUyJ1KzOcPOIGZkzlke52JhWGkz
	fjAYRs7U53QpF
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr17856755eec.24.1798227188892;
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm16488229eec.7.2026.12.25.11.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()
Date: Sat, 26 Dec 2026 04:33:03 +0900
Message-ID: <20261225193303.970026-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__map_depth() uses sb->map_nr to find the last word and returns
sb->depth - (index << sb->shift) for it. sbitmap_resize() updates the two
fields one after the other, and scsi_change_queue_depth() and kyber call
it while bits are being allocated. When the bitmap shrinks, __map_depth()
can see the old map_nr together with the new depth. The subtraction then
wraps and the callers treat the word as almost 4G bits long.

With a scsi_debug disk, root switching queue_depth between 192 and 1 and
uid 1000 reading device_busy from sysfs:

  BUG: KASAN: slab-out-of-bounds in __bitmap_weight+0xc1/0xe0
  Read of size 8 at addr ffff88810166d300 by task exploit/76
  Call Trace:
   __bitmap_weight+0xc1/0xe0
   __sbitmap_weight+0xa7/0x1d0
   sbitmap_weight+0x18/0x30
   sdev_show_device_busy+0x18/0x40

If the last word is full, sbitmap_get() can also return a bit behind the
end of the map, and freeing that bit writes out of bounds. With uid 1000
reading from the disk instead:

  BUG: KASAN: slab-out-of-bounds in scsi_device_unbusy+0x171/0x310
  Write of size 8 at addr ffff8881016bb340 by task exploit/113

The per-word depth that was removed in the commit below was never larger
than a word. Calculate the depth from sb->depth alone, limit it to the
size of a word and return 0 for words behind the end. Both tests run
without a report after this change. I have not tested kyber.

Found with an LLM-assisted code audit.

Fixes: 3301bc53358a ("lib/sbitmap: kill 'depth' from sbitmap_word")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 include/linux/sbitmap.h | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index c06c4bd..b3a7425 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -173,9 +173,16 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 /* sbitmap internal helper */
 static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 {
-	if (index == sb->map_nr - 1)
-		return sb->depth - (index << sb->shift);
-	return 1U << sb->shift;
+	unsigned int start = index << sb->shift;
+	unsigned int depth = READ_ONCE(sb->depth);
+
+	/*
+	 * sbitmap_resize() can run at the same time, so @index may already be
+	 * past the end of the bitmap.
+	 */
+	if (depth <= start)
+		return 0;
+	return min(depth - start, 1U << sb->shift);
 }
 
 /**
-- 
2.43.0

