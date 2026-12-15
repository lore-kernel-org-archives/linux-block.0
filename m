Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304703;
	b=2tK0o9uPU+//0IYmE4v1G48fLa+i9rFurkBrAuucrpPWmIn0BpSM5e/XeQUjpwXMieFG
	 82Sq/LYk8lMMdemnFosugdmit84BhnrK7IcQiSIqoF6SuFU5U0oUhV0SfvWdvxKo9+wOo
	 UUDtUBc/XblqnK0eDLU5VZ2LEOEHW1jElcUVPGTv+kGtS56pvOl/h0p9QwDoMfnsFtNe/
	 X9KQqQPdBbPhrMOGhmp19tJ3zPuKrr1uCggQAF0HRO11P+p4T8Jxb2OOka5uA+lumMrUo
	 Td4nCuB+0v8PkZhFdtS90hz01WEQYuTEOW82EKzXb75SdgxN8a6LW9YVXqtTDf2pnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304703;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=;
	b=b0oT9C5b2AO5a/psuiuPLV6IXNGeOb3iX60B1sfrOQV0JTRlxtw09pFpUrZiEH4SL9jA
	 8bCRjCO2QqQbUJSkPd/A1CEzYXRRw3eBDPoK7MtDyAqwhHhc/Jw1XmLATd0UNhhnilUYN
	 uOTV3j0Fn2sPnzrUBDrh6ey7zaor0/2eyvmTS4A+Z1i3JwD8jW83/GYbLRk/dcMg+8hvl
	 ikl5FT9lB0/tMmJTr1wtJYVqsdmUWbyGL4M8tkPOJ15qagCmt1YhgETFuAix3NjwMGxHE
	 ow1IRv+OtHpXe3eqSEaZRcvf82hRwBQh0Bszdf0QVuzvd2Omp6JISehBfz1simVyg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ9Dmi0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DDE606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ9Dmi0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729CE1F01576
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304703;
	bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kJ9Dmi0+KpYRu6HbHQaqq5JjUeVOnvMunDnQSSLXD3kCd+rl6cZZ8k3EfvLJSebcX
	 8JebGYZ6lJeTDHvEMbF4poE0Y39uQcUEckXV/qFi2t1rerQR0FwzfPf8u4XCx4bueZ
	 hOzbvb1taJ6u4REYcGt4yi3sAIrL7fUY0r7kOPoJMVUBWbafKNABTBNLmtljNNMhtA
	 TA8opJRy3SEJE2EozCk9IigUpaepkBPbh68Qy/Sd4L/yjsybOqZ0eQmsyC9nML46NF
	 K4ytCde20249ZVjvTPqXI/JozW2wH9t+iqoYSt2WyRoewl4szidRIjwZlNQo9p0QJ6
	 rqUduFpNCkrPg==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94965745d92so29061585a.2
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 19:18:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0zIXkcSwOq8PlUyifY7BdQg6EY2Ty6BBihO/N3UbHkVfyLzgllDp3wA2AnqyxcfGPtWzkyWtNDKSQgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z82Xnck46SfSemNqVBUEPck05cMm7+f2ep2VrR+wMeZ//cdvVtn
	78zMwNufCpsArUslIEYvSwFz8SQFydtcuVWIlknGSKs99hEN4LfPkcf/gwZqCAGiwihSKBXltOp
	tcy4Rv8Nr+U6aOtxBozYImoiwXYopg+c=
X-Received: by 2002:a05:620a:4552:b0:94a:9c0:c337 with SMTP id
 af79cd13be357-94caea7d0d3mr164322485a.46.1797304702605; Mon, 14 Dec 2026
 19:18:22 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:18:11 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
X-Gm-Features: Aa3M54opustLunxUvGt4PpI_k8yJlHK3ZrMPspbUzsk3adfiMn2TK-DUzvLUFqs
Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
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
> swap_range_free() already has the freed slots as one contiguous range,
> so pass the whole range to swap_slot_free_notify() instead of calling
> it for each slot.
>
> zram_slot_free_notify() still clears each slot under its slot lock.
> Instead of freeing each handle right away, it collects the handles and
> frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
>  include/linux/blkdev.h        |  3 +-
>  mm/swapfile.c                 |  7 +++--
>  3 files changed, 59 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.=
c
> index 6e1d25f51da6..3413ed45fcc4 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 =
disksize)
>         return true;
>  }
>
> -static void slot_free(struct zram *zram, unsigned long index)
> +static __always_inline struct zs_handle *
> +__slot_free(struct zram *zram, unsigned long index)
>  {
>         struct zs_handle *handle;
>
> @@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned=
 long index)
>
>         handle =3D &zram->table[index].handle;
>         if (!zs_handle_is_allocated(handle))
> -               return;
> -
> -       zs_free(zram->mem_pool, handle);
> +               return NULL;
>
>         zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
>                       get_slot_size(zram, index));
> +       zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
> +       set_slot_size(zram, index, 0);
> +       return handle;
>  out:
>         zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
>         zram->table[index].element =3D 0;
>         set_slot_size(zram, index, 0);
> +       return NULL;
> +}
> +
> +static void slot_free(struct zram *zram, unsigned long index)
> +{
> +       struct zs_handle *handle =3D __slot_free(zram, index);
> +
> +       if (handle)
> +               zs_free(zram->mem_pool, handle);
>  }
>
>  static int read_same_filled_page(struct zram *zram, struct page *page,
> @@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
>         }
>  }
>
> +static noinline void zram_slot_free_range(struct zram *zram,
> +                                         unsigned long offset, unsigned =
int nr)
> +{
> +       struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> +       unsigned int i, n =3D 0;
> +
> +       zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> +       for (i =3D 0; i < nr; i++) {
> +               unsigned long index =3D offset + i;
> +               struct zs_handle *handle;
> +
> +               if (!slot_trylock(zram, index)) {
> +                       atomic64_inc(&zram->stats.miss_free);
> +                       continue;
> +               }
> +
> +               handle =3D __slot_free(zram, index);
> +               slot_unlock(zram, index);
> +               if (!handle)
> +                       continue;
> +               handles[n++] =3D handle;
> +               if (n =3D=3D ZS_FREE_BATCH_MAX) {
> +                       zs_free_batch(zram->mem_pool, handles, n);
> +                       n =3D 0;
> +               }
> +       }
> +       if (n =3D=3D 1)
> +               zs_free(zram->mem_pool, handles[0]);
> +       else if (n)
> +               zs_free_batch(zram->mem_pool, handles, n);
> +}

Please, no. We don't want a separate `zs_free_batch()` API alongside
`zs_free()`. If `nr =3D=3D 1` really needs special handling, just provide
a fast path within `zs_free()` itself. Yosry has already shown a good
example of how to do this:

https://lore.kernel.org/all/20261211163954.2782889-11-yosry@kernel.org/

We can simply do:
zs_free(zram->mem_pool, handles, nr);

And if `nr =3D=3D 1` really needs a fast path, please implement it
within `zs_free()` rather than providing two separate APIs.


For the below Sashiko issue:

- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

Also, you're calling `zs_free()` outside the slot locks, but we
still need to hold those locks while freeing the objects.

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

In `lock_batch()`, we could use `slot_trylock()` to acquire the
locks one by one. If any attempt fails, simply stop and return
the number of slot locks successfully acquired so far.

We have quite a few similar batching patterns in MM. For example,
take a look at folio_referenced_one(), where we do:

nr =3D folio_pte_batch(folio, pvmw.pte, pteval, max_nr);

> +
>  static void zram_slot_free_notify(struct block_device *bdev,
> -                               unsigned long index)
> +                                 unsigned long index, unsigned int nr)
>  {
>         struct zram *zram;
>
>         zram =3D bdev->bd_disk->private_data;
>
> +       if (nr > 1) {
> +               zram_slot_free_range(zram, index, nr);
> +               return;
> +       }

Again, I'd prefer not to have separate functions for the range
and single-slot cases. Having both feels rather awkward.

If `nr =3D=3D 1` really needs a fast path, please handle it internally
within `zram_slot_free_range(zram, index, nr)`, or whatever we
choose to call the unified function.

> +
>         zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
>         if (!slot_trylock(zram, index)) {
>                 atomic64_inc(&zram->stats.miss_free);
> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef..6e00ad2f2477 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1589,7 +1589,8 @@ struct block_device_operations {
>         int (*set_read_only)(struct block_device *bdev, bool ro);
>         void (*free_disk)(struct gendisk *disk);
>         /* this callback is with swap_lock and sometimes page table lock =
held */
> -       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng);
> +       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng,
> +                                      unsigned int);

I'd prefer a separate preparatory patch that just adds the `nr`
argument to `swap_slot_free_notify()` and passes 1 at all call sites,
with no functional change.

You can also update the documentation in the same patch to address
Sashiko's comment:

- [Low] docs: stale swap_slot_free_notify() prototype in locking.rst

>         int (*report_zones)(struct gendisk *, sector_t sector,
>                             unsigned int nr_zones,
>                             struct blk_report_zones_args *args);
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc..fae4be6da633 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct=
 *si, unsigned long offset,
>                             unsigned int nr_entries)
>  {
>         unsigned long end =3D offset + nr_entries - 1;
> -       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g);
> +       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g,
> +                                     unsigned int);
>
>         zswap_invalidate(si->type, offset, nr_entries);
>
> @@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_stru=
ct *si, unsigned long offset,
>                         si->bdev->bd_disk->fops->swap_slot_free_notify;
>         else
>                 swap_slot_free_notify =3D NULL;
> +       if (swap_slot_free_notify)
> +               swap_slot_free_notify(si->bdev, offset, nr_entries);
>         while (offset <=3D end) {
>                 arch_swap_invalidate_page(si->type, offset);
> -               if (swap_slot_free_notify)
> -                       swap_slot_free_notify(si->bdev, offset);
>                 offset++;
>         }
>
> --
> 2.55.0
>

Thanks,
Barry
