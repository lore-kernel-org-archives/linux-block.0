Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007654;
	b=b4yBaw8MwnLU6qorPBfqhXPunhQEG/1yxBQYupz2/v62RIkt1PDMTpBqkTxJ34uVMFSi
	 TCgTlhTmlKBiEX15+85DjhMHCRthf+OH+cdqH9GN7wq49wj4dWyRN1mLnf37IB1SYdkaD
	 h6fs9ToG6jlkO6YKyfx2gtFS3toZMfpXEdB0A+NzvWvo/y4DWoUIcgG/bVkV65eH5Ssef
	 8lH5JaFnYtf02THWmxRrNStUic9OgQDjdKu9ZA0axv9TzPOZHPuYskbtV5HbMeY2kdZRy
	 dEpP2/6Ru+SRntFmAapzLUWJSH4UHQyUiWZjRZ3yMM0jQStIvPO6bZYkw4LrYcTGVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007654;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	b=KPrNtjJ6FRpPoU7s6JvosKu+K7w65iVoZO8FSMecBxi5yvvE5UW27oE8yii6pgVpmwen
	 xban453dpeoLNmukHmzeYXNdbfl7MvrlAQDtny1BpJMsN/CxH0by5oggCoYzbO9dgAf3w
	 dO4GMo+Uowh0zRUAP5Bc+8T1jJJxxLk2HxaOqM2dp2xjb2UyzoXzX023bqY4Pxyei2GyZ
	 Nv1ETgZCFGZd6PcAa6JDuD49Tgt5i/MTMwSBjIOwXRc7R/q+i+xtVIrVWcDLoA8VGV/JT
	 6/4wmACikNfdQrEq9b6mOteBQb1X/KPNwHxqltNGjrJgBPvSpfxYQ+siQJSGBT2KvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ijA/geTc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B7F606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijA/geTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7230F1F01566
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007654;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ijA/geTcSkAz+PmNGl4h2LXLdtlaHZpR+seCM2alNT6kbzXDxxAb4hRePg+Bc/IYU
	 ZC/dmZnjk97s/8vqqCjH+jkuwo3IU5pIPPCeKByc9uHc7F0vL7CIWU5qVlGwyDYfrf
	 DQQHg+ljMmlg8eJw1kf42xqaf22JX+oyXXuxl1Y9OEGIr1USUVREgpMVjsKKzSbwBL
	 4dL32/rjTlDKXlAQr5Ni2hlnONWs9oAlfaVEPfM8oB7GVsRCioY1MrE8VgQo82qjqD
	 6+CK8o+uSqwuqBdc2bGrxLXz1Cjw12wgMyBfbmB+pT4MwX9aLlWaKUgP+CLJBpiCRR
	 3FuXQ9UI71LWA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52748f6330so166699466b.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHocNzLwjaNarVUySrGi+X3cL3wrcOSapZmyc4HGjwV4ib2vVm9MtzpPSH8dnKERa+7YqeT4PLXlBrNNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEa9W+o7IlVbS16+BLUv4CKoAvGBaUxRuWAvbAZscwQnyGM3vX/
	SNGMFLdohG83aibKyNM0E/91IqQGCfPe/4sQg4ZIX5f2lXcjxtA7M8fOaYTu+AC8QDHbDwTBFip
	lAHZVmgfdYJNyJyGrWx0TF1+9j+eJZBg=
X-Received: by 2002:a17:907:2d93:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c55d10de1a8mr235331966b.16.1797007653387; Fri, 11 Dec 2026
 08:47:33 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 08:47:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw3yzgfjPRru0y40aUNnmpM38LZjWlPzNaLKoyoheicVHkpHZyHccgxT8
Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 7:55=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?

I sent it out, it's a bit rough around the edges but should give you a
good idea of what I had in mind:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/=
.

It probably makes sense for the first 3 zswap patches to go in
separately, and we can figure out what to do about the rest of the
patches and your series. Let me know what you think.
