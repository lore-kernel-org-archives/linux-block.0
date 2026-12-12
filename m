Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073580;
	b=a3ImcEt9o/V3fel/sVBIymaXfm2M4q3fY9jZjFsuWXY0krIA/NlQxp0L71CAa/6gADvS
	 6oMiydQ6lyl1grloQRi2Q79vy1mVzydwXRdhSc7Tn5bWScM7hRi1hHtK+j8JNhynpm8hi
	 dX1xqps5Xx0hQZh2GGBzEHpDaPtHrZhla1Dx17xObezBzDnCpt+sNjU41d3Vr9DkD3rRU
	 IInprMRq8YyQDNqBETjI8MUJn/GPgUzNi8GcKDtswAPE0c/jpHZ8m09mmC+FpHnKfA/v1
	 FMZKmnHb6NZFTyTcMlD5fcxZXPavUlaryWr8KC55+sQ2eSxrR1Rne1Cz21kcVumj1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
	b=rOEnfUCQ3DK46ofZIkSff0dRmMWBQtj/d7S/V50kI0wIMmr12qfKMx1EF3fRXmWOzTp+
	 l/EE8g+c1Ed7YQmU7lGXypcrsx+07k15hLTa3v654alXbQ3akHH2oTpzxSazBiTCGJwrP
	 LiLzGjyqvODS/ffQRdJJZpRllCv8x3/cKuCC85GItgu+moXIcEob8M2ehxRI2W5wr+8gF
	 6yAZ3r+2dO6mtCTE1lVcB1KRVXkwoy6iiqJ3YNPdtwSCV0xas5C1O+CsXiHOIrWg6rjeC
	 JlTWcqBA4vNHqWZbf5Bifjk3+q9bsZDAg9ACRTGJ5XBsXWmr+GIs4XuNPWohKRs5p6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/ZV4K/K";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B29D606A327
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 11:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B29D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/ZV4K/K
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso7885205ad.0
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 03:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073580; x=1797678380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=d/ZV4K/K4etsEmbqvWSe4Lk+mAW+WAvaCVF0juOvPsNe0df2K5UG849n2av2DOl9E8
         jSPn1aWYu+s2xjXQokD6hYnjFLK2oAHRgeP6w31UQVq8CcaVpHp8kZ1gFSmKbA2yL+Qk
         qaj6mbLbKIreuuOj/PhhP5Ke1my5Zhp3YivgmHwUNH2Twd9ZWucai+M6EUYa27+bMFXd
         zeJL+RiJrvHbr6PHGU0vAlSP8cmDfDxOt2PUg0FA0A2p2u3q71hv+mjJWfeGH8XDcuUT
         Rct+HtPnib3vOO0yFBzclCyD/XK6EYvenE9nyRXT9BEYDh2CqIH4HdPuYsV3ngrqGQlB
         2SwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073580; x=1797678380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=DOOLCTyde1sKZ+IaCThhWVZ/YOU3/OrKaBHrhiQO+4WrsN1exWbb7POEI2aOQcgCYE
         a5dFBtIluBf4vt0q2nr3Ztc+huMZQLZBjh/ldu0lzkhOnQWjQbeWSh6Hoz7FiBhvGWkr
         YPTl0fenWgMyy48TU1huAxj6nZh2mpDoQ4NiYFHQNo1XuBYKSD90W/Ollr2F6AhbO6En
         OYswMDIlGXtG0zRga69YT7hTqqIOLOnrbbmO5IHblDcLtDkTDgR/v+OK0xJ/ihBjDIdM
         wbxEWtQaSeZlPgVCivZhSYEkkK90d1ItyoKPGMJRouAZKh4NvLfLyKoqAigWrwY2ekvf
         jczQ==
X-Forwarded-Encrypted: i=1; AL+hErHzelUlZVEUgsneUuVmgPgJ0aesZGUUKugRFv9SahhxEkC9z7wK9lg2ZVHr3L/FJdNK7D2UKeuIxROI/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uETIZXFxhnCiDc0LDmceJlGpbFPKS34VzFc2XKew0ulG5MHQEdd
	6rehTN9kK8VlnfK4fG8yfO4UOD7ha0VO9y6AZeQ9om7Sdm5p7d+scctp
X-Gm-Gg: AZFdTZc3X/bWtx/oJkS+DLyiqWG/cQQXx02od59HcDi32jGyw5r3++GswcGb+C1WA3Q
	8QzaenJC2s7qbCc29JG6nL6pmszbwpW3WbfvYrF166Sl+m00wl7Pp6iAiuo24zpn2Xvx3ia0kHS
	OhK8RYv64JnSpDLeC8wZJG8x/ZXl8uPfn8Pirs+DBjStCihlK2ICXQeJEr3QdvaMi+aIH8/S2v4
	W0NgVqpKbvajSP7gv4ALTIlYu7g7p+ptV5KPYVDnURsZiSjmUoO/G9B18WOvDRaHMHMUzud6c55
	ZctuJeplwgc+bPHnsOKYZ4YabZKW80d43pQCYv4/Bnd/dapDeDTD3/Oj80YCD0DuRrHSxoow/k+
	9UQuPfET0AQHWifzVhoSQUy+zarSitZ+LD1j40Xm9EHMIGpfZZlWgWgV+fV7pBzdJaXyrteoaui
	uCXn2k82ZtWYDgtTd6YvoY2zpQPq+3QLPdRvtKpHBlbdrhNgAb1WrlobxqOPrMPN2BmAW2CTs8t
	MHuRjLinUAP8DMtJ1D4W1+qB/EVrpWOTlWBmZxOHanah25TDyjzDJ7Elil/i3ZS2JGUfdWppp85
	nPkz8J7lPtKl9Z78gEM8KH6Pxni6Nzyidv08THHJKujCwtJL8e7kG+wwU8RYrcEr8jGBv4usXa3
	I/kjvGManCjhR
X-Received: by 2002:a17:902:f606:b0:2ed:107a:4f5d with SMTP id d9443c01a7336-2f49f38de86mr10952905ad.1.1797073579683;
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 4/4] mm: swap: allow reclaim for synchronous multi-page swapin
Date: Sat, 12 Dec 2026 19:05:48 +0800
Message-ID: <20261212110548.2540976-5-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Synchronous swap devices such as zram complete swap I/O in the faulting
context. With multi-page compression enabled, a block of up to
PAGE_ALLOC_COSTLY_ORDER pages is stored and decompressed as a single
object.

For anonymous memory the swapin allocation inherits the VMA's THP gfp
mask, which drops __GFP_RECLAIM for VMAs without MADV_HUGEPAGE.
Under memory pressure, the allocation fails and falls back to order-0,
requiring the entire block to be decompressed just to swap in an order-0
page.

Allow reclaim for swapin allocations up to
PAGE_ALLOC_COSTLY_ORDER to improve the allocation success rate and avoid
partial reads. Shmem is left unchanged because this path only handles
anonymous memory.

Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 mm/swap_state.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..cc55089c59a9 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -462,6 +462,17 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (mpol || !vmf) {
 		folio = folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
 	} else {
+		/*
+		 * zsmalloc can store a compressed block in up to
+		 * PAGE_ALLOC_COSTLY_ORDER pages.  Allow reclaim for
+		 * those orders so the block is swapped in as a whole,
+		 * rather than falling back to a partial read.
+		 *
+		 * This only applies to anonymous memory.  Shmem keeps the
+		 * THP gfp mask and is left unchanged.
+		 */
+		if (order <= PAGE_ALLOC_COSTLY_ORDER)
+			gfp |= __GFP_RECLAIM;
 		address = round_down(vmf->address, PAGE_SIZE << order);
 		folio = vma_alloc_folio(gfp, order, vmf->vma, address);
 	}
