Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368183;
	b=p9ef8ejkamvLmPEuw2jqshCBXArovRgng1O27ZnYITOswikWZJqFWH1Nrl9I4czLxBPl
	 9YMgGVCwTphVb2yGi5QO4kO0F3hjeYR/mdZ28d8wQvYS9rv41IIKMjMQBmq42o3Zfgi/H
	 STaK87Tnrgea6txa7EJiv5Ybqr7HlevXzebfAQVrYz32Smvmx6L+LqSIgo9CI+B1MY5Se
	 gDWnYwOgzicix5pyFfvgh8tn/l3AkvSGxxDICIuyE1DywvzQhh+x7B5zjltbFtwjCJusp
	 y3AZ0kqkb4vOsJRb9MZ+/B7D6Q0WX/Ken3fMMEy1zgF86u1/Rs3WJQ1z+CqrqW7XQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368183;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CdtVB8R30OIojJwUurO8E+Jw/XrNBVuj895CoP8qO4Q=;
	b=1J3FQDbytqqPmhCbavuc51lMPT+lBECoiYS3AcN9U34RFzE67xcJ656vc7eh/vtMoHbF
	 4pHlQCyyjjvaEyGWBI2u9MtA35zACNKs7SlfteC23rgnzU5xv/NdZ/EWQDMkUfdXIo/Ed
	 vxmPpDAwFCzAXHKwt+wFEAa7ewWxB4jJHZRtMakUjcfo9XwqC0roT7I67UjPniOgxXKTT
	 oQxTJVX5t6fwSN7KR4OYjk5hhrGZZQ1uJzWW0ZxZ0znigLxWXo0GHijwtsBKydh8F+s94
	 vL1ebxE+6DExVhAMexxTn71eIZp4AeypGnVIGTheqkslpu+sn1uN689O8xEnVsBsDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyP931W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F874606A334
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 20:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyP931W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07C31F01569
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 20:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368182;
	bh=CdtVB8R30OIojJwUurO8E+Jw/XrNBVuj895CoP8qO4Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TJyP931WsDH1UmZc6vTOpPX7XuR6CMXx4UPxxrIb+btp9LEArNUJMDwmNx54TKC8R
	 0OtpDts7tsr0kpFhbHdJd2GaEc7DWnfQ8X2Gd1MSaJXJNWyjj6FVSIlK7sFDe1MxH3
	 VYoUe1VF+zUkW0TtdDpO/I/qboIGa9SdbvtnRyIIu9txfxkOVRDKrRuJyzvJCXIC+p
	 hd/2KjcOqOl8v+VzMY61GtSekN+z5ZCV5x72dCmMKex4/5x7lJfqhJgV4bwBj8tA2Q
	 AuvAWS9O07RoTINWEcTuQTxFwy1gzQQ9I58IerwMAXaTyUkWZWwemHvuLcHrSTgcEw
	 8M4rJB4xW+uxw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554563b826so252032366b.1
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 12:56:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHgLTB/+e7Kc4gjNhPYm4mM38snU/CUCf6GkqPoevyUTePlNcAQ1dAxGifAs6pP3YO4SIw4Edzkc0dw9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmn1MbcOKxl0pDCxlgpf0LCZAx8HPpn+y1GsIDqScOxjA5InIH
	RBcKdwhdD7flLkdq1CkUeqArUtnnoI4nygZ6E+H4wGEsoNhfYpzzWazD7chHFpeoWgC5n98sYHN
	2iWesfQyqk/8dzPGM9RVlP/rcF1WTduI=
X-Received: by 2002:a17:907:3f09:b0:c52:7255:54b5 with SMTP id
 a640c23a62f3a-c56752d731bmr2221566b.9.1797368181519; Tue, 15 Dec 2026
 12:56:21 -0800 (PST)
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
 <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 12:56:09 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP_ukoRgA0tjAxq3zW7+wOMyHL0Lz=zjXvbGroj3oSWWQ@mail.gmail.com>
X-Gm-Features: Aa3M54qCWFH6qmD0HpEgs33VIUVarsZA-LPbw6SRht6kMQVwwTGr85lm_4sIcVo
Message-ID: <CAO9r8zP_ukoRgA0tjAxq3zW7+wOMyHL0Lz=zjXvbGroj3oSWWQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Tue, Dec 15, 2026 at 12:51=E2=80=AFPM Barry Song <baohua@kernel.org> wro=
te:
>
> On Fri, Dec 11, 2026 at 11:55=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> > <chenhongfeng0212@gmail.com> wrote:
> > >
> > > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> > >
> > > Freeing swap entries is expensive when unmapping a VMA that holds man=
y of
> > > them. swap_range_free() already has the freed slots as one contiguous
> > > range, but it notifies zram one slot at a time, and zram calls zs_fre=
e()
> > > for each slot. Every zs_free() takes the class lock, frees an emptied
> > > zspage on its own, and updates pool->pages_allocated, and zram update=
s
> > > its statistics per slot as well.
> > >
> > > This series frees a range of slots together, so the unmapping path do=
es
> > > less work.
> > >
> > > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > > handles in one call, frees the emptied zspages after the last class
> > > lock is dropped, and updates pool->pages_allocated once.
> >
> > Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> > that I am getting ready to send out. It does a few optimizations (also
> > batching) on the zswap side, followed by something very similar to
> > zs_free_batch() on the zsmalloc side. I also try to batch class lock
> > holding on top. I was hoping to send it out earlier this week, but
> > life happens, I will try to send it out today or early next week.
> >
> > I think our series can be combined. Your patches 2-4 (and any
> > remaining part of 1) on top of my series would basically give you the
> > zsmalloc batching as well class lock batching.
> >
> > If you're interested, I can send the RFC and we can go from there,
> > either land them on top of one another or combine into one large
> > series. WDYT?
>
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
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->l=
ock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution hel=
per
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
>
> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.
>
> Hongfeng's patch also includes a prefetch optimization. If it
> does provide a measurable benefit, it should be a separate patch
> with its own performance data.
>
> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.
>
> Does this approach make sense to both of you, Yosry and Hongfeng?

I am fine with whatever. I can resend the first 3 patches separately,
and Hongfeng can take over the rest of my series if he is okay with
it, and update tags/authorship as appropriate.

I imagine patch 1 in Hongfeng's series can be dropped and any missing
parts added separately, I share your concern about the prefetch
optimization. I also think Hongfen will be able to get better
measurements about whether class->lock batching makes sense or not.
