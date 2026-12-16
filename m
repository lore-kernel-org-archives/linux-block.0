Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395789;
	b=e2grmjQ1ZKfxPpS1iIxpm4SEac9EVVTjq7iu02GgexXOPEibwWayOpKgt01AC4jd1duH
	 hrV0gSWFYf+WWRJ15vloUKvHZOfN7vSueIt6ocZrKt6vbKWaabrcCwSpxv2DkfqYNULPM
	 Iha/a9e014PGCGGwfiFeiqJG2CTcJgoYgvdEd5PW0XOj3q82vWUATvNnTERtsRPHfPjjT
	 8zsZx0AKmsXlYRa7sy73dB+dc72Xp9aZC/NecD91L3jiqFmjPdQE3DC4HDFXvPgiV81A+
	 iNsnHzkAhQJcw+P1gxxp/f7PaO/95En0DCdokBL2B6gTApr5dKBGP486ifXFl/diUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
	b=mVI7bFjg55kXZA7TEXouzLoJ8i5UTfkcA1pgEZCgR2xXSJgMs/xrU+KE7trWTTl3xJQI
	 GoHhvamdNpzoG/3e57YEXw3Nq8y1cOvGXw+He+SwDBb4dobMQmEdGxvNfxgLsy6OjkNoK
	 CLyJhXDI/YbdCGYIS+7FU/CgsJ8iJS27BcKC47NoQJiMm5YO2zvvDf53KFsYSeaRk+mP1
	 fCLE3g1o8TfxYsZgW7Ut7PCHB19bivOhOURJcmSYMGv/E2OAm+7OpPZt3QWvH3nEjxzHL
	 KhfNMTDNz0/LXSEEPFKRJe6AnKdRo/LjfTcWuPJJZRq5XdTBC/AsXtBaHNZGdRHbz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xo3PNJ6O;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBD8606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 04:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xo3PNJ6O
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1181105b3a.1
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 20:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395788; x=1798000588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=Xo3PNJ6ONEMu92A+S9JYSuvnNmmaI6mAHNYVhygdI6soXGEzCq6vjARHmKllocc5sx
         hF8jzcb1T9Y9ErTP7whz2u++5vjCWpOAAUpFn8H+hhiwCdVZA/X44y/AzWfYTLP9gK/n
         EL8v/4a3r0fFY4e+kFRP/DOOnBYnNdyrdcs6mgRqWSRo7guPtAhkNCvNX1/Q15y7P+Vf
         gYPgFg3IeyQwfPNMTyno3hgTNgYrNDX07jWig8ysWXP6IXDP4jsb32nGKc50o1d0D2ZD
         aXa423C0/5Elw9/YPazaDy6UG5HUvuVm4x3smn9EFX8QrgGJGVKjIG4MkUWMNyyWZ0vc
         UINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395788; x=1798000588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=bMrCUewQSt1WC0yFoM/CcgYeIEdJCw3/u0ChHR5TbmhMVObAOWZcWEWZDKOcQH6B5j
         /n4LDBXtElhu+t33LjWiDAGE3S5UP8irL42/mKi2S4nf8ISzo3ArR5sMZB6/0JbAHg1C
         r0eGnA/AvDgAzqeT7i+5rqr9hb9rURNm9BYz4VUmdXikgQU9KcR20EU6NDoJTH5s83Jy
         4gru/BJnQsh9l+ndZjTV5sUri6ZC3/PgQ8gc7M3nDgVAWsJJAVonB65Ai0cp/VoHkIC0
         xRhJpWSEjP2qPdNPM93V2sxeJf61tSfa4nu66Ya8Dn50RrdYbaaRqZ3ezKeT8rnXIQWf
         4S4A==
X-Forwarded-Encrypted: i=1; AL+hErFG1SM/iSQNiJGnmfBv9tKo5HkLPPCSZQ2cifTR9dojuC/A3Kkh+ROI0l/rjY0Uxoz+7a49/pK56Z8QHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDwAmwYpSTFoghstXhA+kTTNMCN2bmzVkOLYYLiseW+1WdsnN7
	G4+wEj3x7Pyns7KtELDMagLT9JVr5RYSESGZkuqauT1DRfwg7ZOhP7LJ
X-Gm-Gg: AZFdTZfGHNy1CQf9YbVSmft9tvB1KMnrizcxukP9LLyQf6LBx0vnBiPvtL3IxqYS15m
	rTzd85seBMnJWufN0WRHzgVQyXbvnc6QnvM6v9jXbp7jXpBpMOLbzLKTDhzIQ7OclO2oH+UPV+o
	pgTiam9/o+jc8wY7qpj6I+IjYifPEBudj40SNC3c+zoEUu+KN70wYV8Xrys031SbnNPYr6Rrzgn
	pJjfHP1U2gux3H93ry/tlcZup9gPTrevrbdE4blNpWX4m4zZDHN/ZTPwMzHFL+ueaP0RUH33Noh
	WjKT/2yHaCs+846yUeCGwKb4MhrGyxTydgVfiGuS+NrIZXfQN9yHmmhMje3L9CznLfJ22HUeXUx
	+yi4x9aPhR+6ZYuX1Ttw7ikkhaWjAnlr3pQ1RXY8Mr/yhM5MdXL99mAi8EwuvjQcIWXRmfQtbX1
	kbYLomTtozaej32If0TxyO6sSTHDEpMDKP0kuNspKapfCyR++mcV+6fYIitCFL4oFfxsex1vphc
	KRjcfKoOQesoXEICeddHIWoq9MJx0QlYrDuKDGQza4i2k+r2rA+B47wRueMm7QQR/5MCFUzzeUX
	+jDWlqVfaA7VDehT0quNOfMFylDRyIXUf2Sa0gfSvU3HmMimDrum++uIrw6JWuepRFCDIpE=
X-Received: by 2002:a05:6a00:1896:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f0a287d32dmr918104b3a.23.1797395788109;
        Tue, 15 Dec 2026 20:36:28 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm3715343b3a.47.2026.12.15.20.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:36:27 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Wed, 16 Dec 2026 12:36:15 +0800
Message-ID: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
>
> Having reviewed both patchsets, I think the following three patches
> should go in first:
>
>   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
>   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
>   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
>
> Then, the remaining patches in Yosry's series:
>
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
>   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
>   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
>   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
>   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
>
> and Hongfeng's series:
>
>   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
>   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> swap_slot_free_notify()
>   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
>   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
>
> could be combined into a single series.

Hi Barry, Yosry,

I appreciate that. This plan works for me.

I will combine the rest of Yosry's series with mine into one series, on
top of the three zswap patches once Yosry resends them. Yosry's patches
keep his authorship.

> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.

Agreed. I will use Yosry's implementation for the overlapping part, and
move the prefetch into a separate patch with its own data.

> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.

I will collect data on Android phones and report back before deciding
on patch 9/10.

Thanks,
Hongfeng
