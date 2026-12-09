Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816017;
	b=bohFiC419tIukJkcdQSHUpdY8nT47VuRQ9D70D+GPC8mKH5lXIagjPVdBDavmld0484A
	 XqD11xBTHqOCcgrS8PrcYWsl3gC3YiUky/FwRnXZsBmx7ipBT3t+eeiAQxpTwY+gZLxUi
	 jP4gULOnjlShp+ijoBAH0yfp42cudeHVMnaPaRYCXV1frjVMKctwlY2nhpESHd9AT8glL
	 LzdSMje3rFA6eD4Ap/DalCWdLrJRqIW2rSn+MFffp72r2vhxXA1CNXYK/loqIx8mrcTFV
	 As04DH34/tpzyB2hesTZ+/KjgBitiowi6lZW5lVyNXkTlOm7oBhrVj+bbNzzSnwEe0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
	b=PXMmYUP6BM0f53QVjMTR3Qx8zYrrjZMpI6PUUSpLqW68QNl2JhBNuGljecDzNN8REAUK
	 avyqD5bNHIfxuK4FHEH5ulTXS33+xlC+VJoQJ4VpzZEU7xP/430pVAoUnbRZU7eYkMGXX
	 bST2NoBjUCBYsNLESJig49iPEEmVLXEgkPqpuPBteS5PzDfl1J55RqncrR25hPqL0ahOt
	 TE9RlrQlAkXZvrqd3B0BQRLL5TE9NRau+e9U0l9WChZT4vVUOqzRF+lqrcz0z0bwHcCfZ
	 oBrOWU7i2ILLCyncMslRGbw6+QGaQiZrD2v2d+G+k5pl7wvvH2AURSEWR6XjOKn0r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BuAfCdsC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A19606A335
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A19606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BuAfCdsC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso5030855e9.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816015; x=1797420815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=BuAfCdsCswIk7TuO8VcsFllzr24dcd+Ix43YKV0zQUyclVCqY6XlJVILBaF1mS8GxY
         iTDLNEq5gBymhYA3u/PuHo2xow6nMhBrFDu1B7yKLsdpaMK79ypckcv18i5J415CtMXs
         gKSmBETcqC8yuN9WUwv9738DOZHq9ok32cp2DYNykkCuBQGZv5AnQDbByPGdbAS6kXIh
         3RcV8B2ET955wshmFpVkY+D7uJgY9dmeOsAsobCvYipReuO+NrOiAcx8X20++PLQycsL
         LjxFpY2BaKci43n9bogbm2aohG9UgJCK3M6lqEIdyvtQaXL7ZqusXB+IbOzSF396ExKw
         IItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816015; x=1797420815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=EHfF4snQWl+54SSlJO+EoflCkyWkBrRXhDMlk7l80BWGHEWvU2L9xO4Ks2DwFK2PCx
         tE7+q1z66rfrVBvlG0nkDhO7e1OI03opm6BESYRXUjxBde2kKEBoWNse4WQR8ZH36GuH
         IJ49NJpuBsB6BAGUHFwkgq0UugQYFhsZQUo+kOV8zKLGwrvq9risXHNDncnzb/Y4hwUk
         txTPGETw4iphdnPb6S3YldfGpAoKrgwuTs30OSQQgPkTmDChowrWwweD3J+Qm7o/oPH6
         5YTcdWnlUtqcpwFD+KcOlkiAO+QHa1GJaOIHcuBK8AlevXqh2L5m/8BvsJPOtRZauxbH
         p4mw==
X-Forwarded-Encrypted: i=1; AL+hErFc/FrnFk9xtth8y52YBFH1NxvQj/hM4bR8nDOm1v8CFi8twL7plPtdFSzY/rFuDk+Tb203GX+iACR1mA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0vMtL4Rqqb1nrjiSQynLPosmEbYTwDXAgAR/DeoJz0ceqYehw
	S3CY1LarxnpSt18iJ9wDWFbx3F6fIcHW0gVLBC1sAcwvaujKE1T9fKEBII2/gqwJXx8=
X-Gm-Gg: AZFdTZf3DzLB65XCXhVuAJKmksicl9AGSDqDO8EfzLtCgDj5S1p9inXNHVHUMU1/Zw1
	5E6XFwr8EFer4VJeMNIpM2HqVLmxvtWed37gD0XjdYyv+P7F/OL/4XWu52zZ7qO/axtSkOAV5hZ
	dpXiZakKGGr2g9mXRWKvxA6yM+ifwFCpG6x2st+mHcTaEJW/HeRnx1Fo8Z+lOoS8faiv7XRnyVt
	xhseBuNJTdGUKLzUswhUJ4DRxtmopsYkrGczm0z8LEDZYus6XSWQwbzFXdEU3mfGIUAaFZ5DI3K
	LQ+T6lJiJhKEWTK3CbWh9vguUGCYlZggKNdw3rD71+fdr4i/x5QTPFYfJQPBXumRcm1E96bGZrF
	FaBbdCpLTURX+6ZuBgoh3UgrZtOSAYBbbxOoKqlzkM7cl/YZ3XFOcWVT9rEnNpWqqyUtVtY4hq9
	OgP62RZZNni6UirbwJAoKJs3/wJZaq30WgD6KWcj4+HXwddOjvOqWPSttqwVYdp0Ifkq84gMFqv
	mn1YNS/FzMidyhqt8mbpssrqwdYe752hJmPMHg9yGIE5puJjIOJwsNeAvDqvpnkIHImDmpCI2Mx
	4ATmNiEMdgYI/Jho7/RX3eau1yqk9RfqykBDgpeQKRM6884r/Qlra4cr5U5OcYY8qcIYB/yrKg=
	=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr47417875e9.29.1796816014992;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 1/4] drbd: remove the unused page chain helpers
Date: Wed,  9 Dec 2026 12:33:28 +0100
Message-ID: <20261209113331.1837009-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

struct drbd_page_chain and its accessors in drbd_transport.h have no
users in the kernel. On 32-bit configurations with a page size above
64 KiB (hexagon or 44x with 256 KiB pages) the struct still breaks the
build of every file that includes the header:

  drivers/block/drbd/drbd_transport.h:477:2: error: "won't work."

Remove the struct, its build-time size check and the accessors.

Fixes: 0139097a9837 ("drbd: add transport layer abstraction")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 1 file changed, 79 deletions(-)

diff --git a/drivers/block/drbd/drbd_transport.h b/drivers/block/drbd/drbd_transport.h
index 99a070a5f5f2..6a3e4ae42d08 100644
--- a/drivers/block/drbd/drbd_transport.h
+++ b/drivers/block/drbd/drbd_transport.h
@@ -435,85 +435,6 @@ void drbd_control_data_ready(struct drbd_transport *transport,
 void drbd_control_event(struct drbd_transport *transport,
 			enum drbd_tr_event event);
 
-/*
- * Some helper functions to deal with our page chains.
- */
-/* Our transports may sometimes need to only partially use a page.
- * We need to express that somehow.  Use this struct, and "graft" it into
- * struct page at page->lru.
- *
- * According to include/linux/mm.h:
- *  | A page may be used by anyone else who does a __get_free_page().
- *  | In this case, page_count still tracks the references, and should only
- *  | be used through the normal accessor functions. The top bits of page->flags
- *  | and page->virtual store page management information, but all other fields
- *  | are unused and could be used privately, carefully. The management of this
- *  | page is the responsibility of the one who allocated it, and those who have
- *  | subsequently been given references to it.
- * (we do alloc_page(), that is equivalent).
- *
- * Red Hat struct page is different from upstream (layout and members) :(
- * So I am not too sure about the "all other fields", and it is not as easy to
- * find a place where sizeof(struct drbd_page_chain) would fit on all archs and
- * distribution-changed layouts.
- *
- * But (upstream) struct page also says:
- *  | struct list_head lru;   * ...
- *  |       * Can be used as a generic list
- *  |       * by the page owner.
- *
- * On 32bit, use unsigned short for offset and size,
- * to still fit in sizeof(page->lru).
- */
-
-/* grafted over struct page.lru */
-struct drbd_page_chain {
-	struct page *next;	/* next page in chain, if any */
-#ifdef CONFIG_64BIT
-	unsigned int offset;	/* start offset of data within this page */
-	unsigned int size;	/* number of data bytes within this page */
-#else
-#if PAGE_SIZE > (1U<<16)
-#error "won't work."
-#endif
-	unsigned short offset;	/* start offset of data within this page */
-	unsigned short size;	/* number of data bytes within this page */
-#endif
-};
-
-static inline void dummy_for_buildbug(void)
-{
-	struct page *dummy;
-
-	BUILD_BUG_ON(sizeof(struct drbd_page_chain) > sizeof(dummy->lru));
-}
-
-#define page_chain_next(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->next)
-#define page_chain_size(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->size)
-#define page_chain_offset(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset)
-#define set_page_chain_next(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->next = (v))
-#define set_page_chain_size(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->size = (v))
-#define set_page_chain_offset(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset = (v))
-#define set_page_chain_next_offset_size(page, n, o, s)			\
-	(*((struct drbd_page_chain *)&(page)->lru) =			\
-		((struct drbd_page_chain){				\
-			.next = (n),					\
-			.offset = (o),					\
-			.size = (s),					\
-		}))
-
-#define page_chain_for_each(page) \
-	for (; page && ({ prefetch(page_chain_next(page)); 1; }); \
-			page = page_chain_next(page))
-#define page_chain_for_each_safe(page, n) \
-	for (; page && ({ n = page_chain_next(page); 1; }); page = n)
-
 #ifndef SK_CAN_REUSE
 /*
  * This constant was introduced by Pavel Emelyanov <xemul@parallels.com> on
-- 
2.56.0

