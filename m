Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287361;
	b=TYu4NiagmVB4DzAAtgY/Wzozwj2JzKHsZeiv7NYEcZxP7fTVGWP8Rc9PwRzf4eOiS38a
	 46nfTOM63Gy6AxZJbCzBYOdbzUKk1cslDJng6r6bieTU2y35UV6gEOABCtXnQEJGap55u
	 Yj6nWPYboqnEEBQJ5q7nzgupfrQc3d1mZCryQW2FhdFbuGGepXGs3QdNKL+qKBte57TiY
	 ZTTSsyS8hf8MbXQTiq6BA9q/JDxWVSmwULs3JBiqKcURlTWyhrH4IUlfa5UGEAEm9JpUU
	 2Jsfkx8bdo3NxSG3pGYH5CzyIEZQoejwu5TRYRReoAgBiX7XeRtJdwLoF6MO373+ahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287361;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=;
	b=o6JPZvztF9gmksa4TUZJBmMS4Vcxrro1ZIiNsfOUu06UqRpKvsA7D5vg9Ln2iUpBaj/f
	 2x7hPcZOnaNNkujlmlxyLtGwVOHMqr9k6JvxRLV3ZIa7j8Z3Wq+xaZkdU7NlW4Y7cijIi
	 IDildHQ2gKdI/NYXZIBp9I/2Y71/pbkT5en2rwt9OAgnVSnc8qISsETHpf3OsbmmCDCyK
	 t0K+QVwWJbH5NhyNfCmOwJhKfv0Cka3/3EjIX9bWJpOy4ikgc2OU/MsX9jU3a47zT9QwM
	 VQomFqaytsnvv8XHxHi98syVexju0g5D/TLF+9HHbXSQQZoKR65dWf/l+ikSknfypyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxO6NNmd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691EA606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxO6NNmd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3B61F00936
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287361;
	bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UxO6NNmdka79On4Kty0FaMuxgukQV7v440T73I/qMqObQFz3MsnaWR3VqHrr3z9/4
	 Hm8RsO+v6WYQr9EHJe0JWCAibOx2ewIZXuq+NXWtmkc9VY/+AWHFsGeGQPVnB9JElF
	 MWOw6pOMMCsZQie36ulXRSoIK4LUmah2tbB3oswRWj8CmKkPlvAoIs7UEHlIXJeb+W
	 AwJBnZ1is4jhjEpJt4zOE7UwzK6VupNCdO2I4BZ5YeBJO6cfcFteAj/CCeQcba/1H0
	 Wxrr/Wpc8WL7l/ttK95B5F6f3LasdhqpWEGj7FLCbpjxsIkOrs0enh11YLXt7cqd53
	 Ll7z+zy74QQDw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso17753885a.0
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:29:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4JOCK6ubYT6yqulNrAAm4H8wjXD0Mb+zxaq7DqggYlhnJ8aij/nsxggXOB02I4j5ux7tB8sc4K+OSgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+338Lk0dAJIcbbtd68XOEikeWp2fPZ9S/PvD38CcRovgpx8QVH
	mkvwRD5NIvRBvGLg5wmntnUj30jhcoG8ajxssAUP6Ae2dxLUPP0ADxr5WYPCI9BNvCquDliTTvd
	tmQSf9HYEMRZozDPgPZ9owU3dEj/qztA=
X-Received: by 2002:a05:620a:2313:20b0:93c:c96c:a5a8 with SMTP id
 af79cd13be357-94caea1ffc9mr29725885a.53.1797287360474; Mon, 14 Dec 2026
 14:29:20 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 06:29:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Gm-Features: Aa3M54q7TRsB9ybuDw9p-NpfLrOiI2oE0FV4XE7ssExUSJrxN4Pbh0CoQD2Zr8k
Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Yosry Ahmed <yosry@kernel.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> When munmap() unmaps the swapped-out pages, their swap slots are freed
> as contiguous ranges:
>
>   zap_nonpresent_ptes()                /* contiguous swap PTEs */
>     swap_put_entries_direct()          /* contiguous slots */
>       swap_put_entries_cluster()       /* contiguous slots, one cluster *=
/
>         __swap_cluster_free_entries()  /* contiguous freeable slots */
>           swap_range_free()            /* (offset, nr) */
>
> swap_range_free() then notifies zram one slot at a time, and zram
> calls zs_free() for each slot.  Each zs_free() that empties a zspage
> frees it and updates pool->pages_allocated on its own.
>
> Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
> call.  Empty zspages are freed together after the last class lock is
> dropped, with one pool->pages_allocated update.
>
> Move freeing one object into __zs_free_one(), shared by zs_free() and
> zs_free_batch().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
[...]

> +#if ZS_OBJ_CLASS_BITS > 0
> +static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                           const struct zs_handle *handl=
e)
> +{
> +       unsigned long obj =3D handle_to_obj(handle);
> +       struct size_class *class =3D pool->size_class[obj_to_class_idx(ob=
j)];
> +       struct zpdesc *zpdesc;
> +       unsigned int idx;
> +
> +       obj_to_location(obj, &zpdesc, &idx);
> +       prefetch(zpdesc);
> +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> +                 offset_in_page(class->size * idx));
> +}
> +#else
> +static inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                  const struct zs_handle *handle) { }
> +#endif

Please avoid this kind of microarchitectural optimization unless you
have separate performance data to justify it. If it does provide a
measurable benefit, it should be a separate patch.

If we drop the prefetch optimization from this patch, does Yosry's
patchset [1] already cover all the remaining optimizations?

[1] https://lore.kernel.org/all/20261211163954.2782889-1-yosry@kernel.org/

Thanks,
Barry
