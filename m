Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540049;
	b=F+tcOBR3v+5iscjtcjdq/KmNv5fiTd0bYX7u452VWVuVqoDYHOYJAIcRebgbhRcI+JMd
	 +nqemp3+j7v1cNzpkSMcmujuzVtuKSNjdSjF3XYpXbNJvN/F3haCCbHSZlxGSsD9YAu3Z
	 uPugHDQkCbS26nim2LRnsfAYUARJkOCD9UNxXQLdcAtMitmKszYpUrK5i5qUHku8cEf7v
	 ghmKzFv00nWG4akG8+up0IkPcThyY/aUmqmsm3ZDUa3YhbH60zG9Y3e3UwZx8NZsjZF2x
	 gUx0ms/e3gEcCHKp846KA3h+FO3TOYjF0wXXBXL6EjC3PItEpjVHOg1tdLLd+HNC7xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540049;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7uW1nsO+xX4olBWqFEWbpJ6M9U+h/YEE7ToE8rp8vGk=;
	b=NFgLQdMSpW5iOCh9UeTgTDl/USd9bMhbSfdBzBgbIQo7X4oQ4Tha2sDSWj0sNvm6G41B
	 lHgnHdghYnZFE7NDjgTc230oTeFhqfpcYHgZCWovrx3vbpt8zVPNt10lPHlqjQyg/BpkB
	 Qbei3gVO5xCXw9RCQy6SeK7ramVnQSrrbT5kfNhjKk9Chr4dlDCOzl2UtUSGTlhKzvSV9
	 +Noq6UDJeUEajRGjqqgAuwR5KTWUDOO4bcFJYGcqqzEGQKVUX6+vISvUjcLK81j6tep7j
	 iql7wXRoOcssntAFYSYcyyRYB4q1rg8fEnWYenSL+ZaPwh0X33fKdOMrCykSJsiPRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnciyjpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2FA606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 06:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnciyjpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6074A1F00A07
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 06:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796540044;
	bh=7uW1nsO+xX4olBWqFEWbpJ6M9U+h/YEE7ToE8rp8vGk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gnciyjpwdsGigMml4e7CVc6d/JJNDo7yuZgtY161+Sarjwk3i6l7Q8+iDwduMp8eQ
	 T2CjBhCbMOiJR1nlcjKGiQD4KODA39G7pPYtlC1NilhEijTfeIfGuacSWqqRixaAey
	 Ge+G9UPZRkl2oZ/qjHJdv+yhGSHLe+Tctr0pNjoNb/RSKRZ06QAzEjXKOUZATu3g1H
	 pCJc/KlOHg4ylz2yNgCozZ5QRKgMoDciHUUvBMDqX8WwxfIrz49eqgxrxf0vasdUNR
	 trbpsYYF0hiT8zNbJuxccdzXlVfDuSlNbc4DbcR/S9EhwBwbKsyjSCon8CQ1AQPvz8
	 CM6jdX/8BEL9g==
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d2f3d65dso25723886d6.2
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 22:54:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPLm2IY+1vMDMZ9bsGnP1ipIFOMyZkRsygRFqCtLo73Jj0uemQcniaLZG9Sft/YiCUS1IAcUYP14iNIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qtbH4ZHjDREgjGZpgwUaLRXt3/J7r98TBEw06pCEppYi8S/OR
	JYdIfU8Ah37wvtvbOATd/9Hqso6lA2sog0KDLlZQcPfPdm3TvBZUOSFI33jsa4wyVExMeTDUV2U
	aZ4AsLmET37/4KtBTAwRX5bmkh4ZqVP4=
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id
 af79cd13be357-94a82ae8372mr1050704185a.53.1796540043767; Sat, 05 Dec 2026
 22:54:03 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124001128.7408D1F000C6@smtp.kernel.org> <20261206052927.2499698-1-senozhatsky@chromium.org>
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 14:53:52 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
X-Gm-Features: Aa3M54rHisk4EqNItMHctQh0rJfUUh6DnNj5q3DQlyO72hfTSyjdlX_FGKETB2A
Message-ID: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 1:29=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
>
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
>
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chrom=
ium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaom=
i.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---

The patch looks good to me:

Reviewed-by: Barry Song <baohua@kernel.org>

One thing, though: the original patch was part of a series, but
only one patch has been updated this time. I suspect this might
have confused Sashiko, as it reports "Failed To Apply".

Also, I'm not sure how Andrew will update the changelog, as he
usually says things about the entire series.

>  drivers/block/zram/zram_drv.c | 116 ++++++++++++++++++++++++++--------
>  drivers/block/zram/zram_drv.h |  27 ++++++--
>  2 files changed, 110 insertions(+), 33 deletions(-)
>

[...]

> @@ -1962,20 +2004,20 @@ static ssize_t mm_stat_show(struct device *dev, s=
truct device_attribute *attr,
>                 zs_pool_stats(zram->mem_pool, &pool_stats);
>         }
>
> -       orig_size =3D atomic64_read(&zram->stats.pages_stored);
> +       orig_size =3D zram_stat_read(zram, ZRAM_STAT_PAGES_STORED);
>         max_used =3D atomic_long_read(&zram->stats.max_used_pages);
>
>         ret =3D sysfs_emit(buf,
>                         "%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8l=
lu\n",
>                         orig_size << PAGE_SHIFT,
> -                       (u64)atomic64_read(&zram->stats.compr_data_size),
> +                       zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
>                         mem_used << PAGE_SHIFT,
>                         zram->limit_pages << PAGE_SHIFT,
>                         max_used << PAGE_SHIFT,
> -                       (u64)atomic64_read(&zram->stats.same_pages),
> +                       zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
>                         atomic_long_read(&pool_stats.pages_compacted),
> -                       (u64)atomic64_read(&zram->stats.huge_pages),
> -                       (u64)atomic64_read(&zram->stats.huge_pages_since)=
);
> +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
> +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE))=
;
>

I'm wondering if batching multiple counter updates and reads would
help further, along the lines of what Hongfeng originally proposed
(with the code adapted to Sergey's new implementation, of course):

+     stats =3D get_cpu_ptr(zram->pcpu_stats);
+     u64_stats_update_begin(&stats->syncp);
+     WRITE_ONCE(stats->pages_stored, stats->pages_stored + pages);
+     WRITE_ONCE(stats->compr_data_size, stats->compr_data_size + bytes);
+     WRITE_ONCE(stats->same_pages, stats->same_pages + same);
+     WRITE_ONCE(stats->huge_pages, stats->huge_pages + huge);
+     u64_stats_update_end(&stats->syncp);
+     put_cpu_ptr(zram->pcpu_stats);

and

+static void zram_pcpu_sum(struct zram *zram, struct zram_stats_sum *sum)
+{
+ ...
+
+ stats =3D per_cpu_ptr(zram->pcpu_stats, cpu);
+ do {
+     start =3D u64_stats_fetch_begin(&stats->syncp);
+     pages =3D READ_ONCE(stats->pages_stored);
+     bytes =3D READ_ONCE(stats->compr_data_size);
+     same =3D READ_ONCE(stats->same_pages);
+     huge =3D READ_ONCE(stats->huge_pages);
+     notify =3D READ_ONCE(stats->notify_free);
+ } while (u64_stats_fetch_retry(&stats->syncp, start));
+
+ ...
+ }
+}

Hongfeng, do you have any performance data on this? If batching does
help, I guess we could address it in a follow-up patch. If the numbers
show no meaningful improvement, there's probably no need to add
extra complexity.

Thanks,
Barry
