Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461130;
	b=xMSq4qYANntygzLtr7M7Ypq+pLUcmzOYgSztfjuwlyIdmn1y9awE5gQnTC2W1dGcE9Ha
	 Fw1sYwARwdESAb9vLzAhPW/yMbwZXa/8E0TzSIcg0pUzj3O2fm48VKHX30T44zg8VpVpT
	 PsVTO/XYDgu7lNKfcUVex/juVa/w6KmRd1NS1wRgOLVe1yPUkYarGY0GQAut5zT1iYQ0I
	 jw+DGoLCV0tJTlX1KH+TROcExjQuc/Q3hgi9YIpPLO7Amd5QebFLUbTeo0ZquMv7MEa43
	 RAHgHM/frztr4dxreTiFEyayb5sHCvQs2M5w5AESoJ0SGlundrDO8iRHgINOx/3Fpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=6rngEAvw+6snxrBxk62ZMY45mXV3i7SMOLc3ke9vnvQ=;
	b=j8zQRf7xVp8UApL7hd/r8TxJU80egSpeuBzvKngqn0BUF7zi1cDoN1R9W5Dh13gN/mVC
	 eOjsQD72/FnSty8EPL1zxNA4mLnLv/NRyd5AVxEgXoaUCnz1kiNGJ3zrmiGN1lbv+oU5p
	 B3wuJOC7znZo8w0RULAsnQXT9mUQaBvuzAo/1l+GCrIAmEWJkmwpz1rF+65/G2WEki1Gw
	 OsxrSsuTnNAiFT9IR4J4NqBHrrEZwrdYeAz3UbjWtFrPrfok5WTN7wrKQJAiSjMXiWP5M
	 6lsKsYpmQA3fudUlkwPbt0gr8+16GwEyFeNPDzpSjO9Jy1yS93jGtR5JmbeHq7xamNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=xiaomi.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="Fa/bBoEq";
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE15606A330;
	Sat,  5 Dec 2026 08:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE15606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Fa/bBoEq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=6rngEAvw+6snxrBxk62ZMY45mXV3i7SMOLc3ke9vnvQ=;
	b=Fa/bBoEq39IN/f1jg5otHbBpGCdoCTVBxVBMbigavUR+77TRrad8LNBrS4nXNi
	J3EglRb8bWpYn/7Zrgw/rFHi55mKEQdsS3I3Gpw+vM0qEDS0ILHzO/UYAOf70JxU
	zkb7oc/lKmFecXb8rXW7xSB9Z6oyeRwtzhhtf0GdtAYGY=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgD3X_wK0hNrFmXgEg--.34645S2;
	Sat, 05 Dec 2026 16:57:47 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred compaction
Date: Sat,  5 Dec 2026 16:57:45 +0800
Message-ID: <20261205085745.12736-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axI4Om3xVmMSG9R7@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org> <axI4Om3xVmMSG9R7@google.com>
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
X-CM-TRANSID:QCkvCgD3X_wK0hNrFmXgEg--.34645S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWktFW3Xr4xtr15CFyxGrg_yoW5Jr18pr
	Waqryqya98XF4xGr1UtF1xXF1fuFs7KF4Y9rn2yF4FyrW3CF1rtr17KFWUJFyUXws3X34F
	qFZ8XwnxAFn0qaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRm2N_UUUUU=
Sender: nzzhao@126.com
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQtWJmsT0gu98gAA3k

>	pages_to_free = zs_pool_can_compact(pool);
>	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
>		goto backoff;
...
>backoff:
>	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
>		WRITE_ONCE(pool->compact_defer_shift, shift + 1);

Is increasing the delay every time the threshold is not met a bit too
aggressive?

I tested this on Pixel 6 with a shorter workload. Sampling the wasted memory
(mem_used_total - compr_data_size) time series, the dynamic delay (5s-80s)
gave a median waste of ~33 MB and P90 of ~127 MB (P99 ~217 MB). With a fixed
5s delay, the median stayed at ~18 MB with a P90 of ~47 MB (P99 ~109 MB), and
with 1s it was ~15 MB with a P90 of ~31 MB.

What happened was that in about 62% of the executions, the work ran when pool
fragmentation was still below the 5% threshold, taking the backoff branch.
Because so many checks found the pool below threshold, the delay quickly
climbed to the 80s ceiling (about a quarter of all queues were at 40s-80s).
As a result of staying at 80s, waste above 100 MB lingered for 15.4% of the
run time on average (ranging 9% to 27%, lasting 14-71s). By contrast, under
fixed 5s waste above 100 MB only lasted 1.1% of the time (2-3s episodes), and
under 1s it was 0.3%.

Looking at the queueing side:

>static void maybe_schedule_compact(struct zs_pool *pool,
>				   struct size_class *class)
>{
>	if (!READ_ONCE(pool->compact_threshold))
>		return;
>	if (delayed_work_pending(&pool->compact_work))
>		return;
>	if (!zs_class_can_compact(class))
>		return;
>
>	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
>	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
>}

Could we also check the pool fragmentation threshold at queue time before
queueing the work, and only queue when the threshold is reached?

In our data, about 75% of the works were queued when pool-wide fragmentation
was actually below 5%. Under active churn, zs_class_can_compact(class) almost
always passes for some class. These premature queues are the direct source
of why the queued works repeatedly run, find the threshold not met, and
rapidly push the delay to 80s.

Perhaps we could consider a dual-watermark design? For example, check against
a lower watermark at queue time to avoid scheduling premature work, and check
against a higher watermark when the work runs before actually compacting.

What do you think?

Thanks,
Nanzhe

