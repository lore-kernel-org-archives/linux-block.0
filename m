Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004515;
	b=F1M5FwmpjNamh+EetL3jTi5+eQnNPXPrdRe0NYDEht5xKrE0RM+bTgkx9CreBsY1rGsf
	 58gVyUdg38w/P63cTX2nF5ccdzrWOOazYpohQaRfVU+HZUAS7gkHq+mWFLfGSnrJMePbj
	 pONx1nckHZLibLqxYezphw12+Jj/DRNfi8aA1G03v+uSLZwLPcmBb6riXDu9pKiMU+yoa
	 R8UH6ovY9u/dO9xHbqrcFzSies0wXKLarqb0cnKBBP+Z4fTAStjVwCHoN9iuXecMC4uFn
	 80FiyYI56DAuvZvOqe500Ut7LyAPzpmPlcUSxVvphbj0i7T6Ziptt0vm92In4y63OeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004515;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	b=BwhCsNGv1NniyzeHSTKY+00NNaS1PleKUN7W5NM49MCVIv9BCZfQiuR4AUPT+BgytyrK
	 7wQJLLBODajruBvqD0wo5pJ0gVLM6g9k4McGtt7KBOUen0K2UbIijaD3NOgqOUeHnl/FS
	 YwfdaEg+zyDqW6fN6AhNXfwbrC84y354qs1Fb0dXcOpPcLUiPdoHl5b047lCUYWxNeMa2
	 ITvBR8kMg912lgPyHdYmymU2wjDYRRApxq61u3E5Zv31cxW230B+zCQc4CULwuDW4dCM7
	 utHix0kaBuMFzvTkjPeq1YuVHn6o4x7GLLeYxh9dZrLVWapas1Y1eOIfGtkoAf2i8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dPquxiE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDB7606A334
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPquxiE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1FE1F0156E
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004515;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dPquxiE/CpAmE1mFttc09L55eKkgrjAUhyXKMV8lOWkDEQ6aB8UrY/5TVbSMa1Gr+
	 Ryc7JgDQhxciJfsYms6pitj/sd7+rtSkgpsXPjPLO8iTaKyiEajlUyiWDVXlz1Cj+l
	 hloPMVPJOCJOnePiqhpwhp6HYee38ESwmdutD3+RAGdM9JyFDNTU8x2uHWkWA95goJ
	 aTcXvtdF/1o6/o2tIDHO7PPdkbdTctJ6jGM8O0VqkxUZ3PI6Ci5AEqqRQb6i0mgbsF
	 hCn2kZAWV3+Zvl8aM4GF8YH13fBV7nLnkGAN6npnNAKjklinvw3lEHktC6/KdzPfAS
	 SSM4KqdEc5Vow==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so134555466b.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:55:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTt6w616dpzJ8FUL2E+zqZjbR8t/22LFT8duZkuGseOUpgHEKug+wOtKfRSmRF0Ga+aopu5OR+I7565Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWbRt8etLiJvt11XUVC8sD7j9jHMhQs13XH0fviHIU4CaMTgYU
	rMOParIro5VixcZGju2LyOnAW1H4pUJ1/qDLvvNlFLM8P2vxxRLjpam+Al3AUHyzaVrLlcwEvmf
	M/C3c1K8r1h0L/uWqlRueh8kHCuGYSZA=
X-Received: by 2002:a17:907:3f28:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c55d10f84cemr232914566b.16.1797004514013; Fri, 11 Dec 2026
 07:55:14 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 07:55:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
X-Gm-Features: Aa3M54ptjuLp7k0dAZK40Wq9CcYleD7NxH2ngWEuIvybDxhOa0ff3SnvXBwaQEw
Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> Freeing swap entries is expensive when unmapping a VMA that holds many of
> them. swap_range_free() already has the freed slots as one contiguous
> range, but it notifies zram one slot at a time, and zram calls zs_free()
> for each slot. Every zs_free() takes the class lock, frees an emptied
> zspage on its own, and updates pool->pages_allocated, and zram updates
> its statistics per slot as well.
>
> This series frees a range of slots together, so the unmapping path does
> less work.
>
> Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> handles in one call, frees the emptied zspages after the last class
> lock is dropped, and updates pool->pages_allocated once.

Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
that I am getting ready to send out. It does a few optimizations (also
batching) on the zswap side, followed by something very similar to
zs_free_batch() on the zsmalloc side. I also try to batch class lock
holding on top. I was hoping to send it out earlier this week, but
life happens, I will try to send it out today or early next week.

I think our series can be combined. Your patches 2-4 (and any
remaining part of 1) on top of my series would basically give you the
zsmalloc batching as well class lock batching.

If you're interested, I can send the RFC and we can go from there,
either land them on top of one another or combine into one large
series. WDYT?

>
> Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
> frees the handles of the range with zs_free_batch().
>
> Patch3 makes zram update its statistics once per range instead of once
> per slot.
>
> Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
> the tags of a range in one walk instead of one xa_erase() per slot.
