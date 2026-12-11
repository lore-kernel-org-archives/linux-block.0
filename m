Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973661;
	b=bHZMC69v2pZ3K/ruwArYNw0Q9tj6uBznkfQQHjYsJQHITKrHUG0RVrLJx403GzzT8p0f
	 wOSHuaNkMJjOeUQds9C5xivHXSF8tDYRATIi6AueEH0cT4TX1HjnE7jvCEz35/fFri5QW
	 can9PxDXbJQHqjlWois93EvAu45xk4n3cj5aNOk9W5eGqjojoBezMJ8ttX9o/a6v24oFf
	 /QkYZSUTgyd5tRqOTmI5Oby//MiBFIYy/dja2YWhIU7MHJSUm1T9/aRBeBL8Jj1GNz+le
	 Or8kOlXMXWnCgWmnz9F32kAS5C8vAIevPZhW9xqmMlJ2b+gNSVc55wv1XlCd2j4REag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
	b=EXx2hj6VKgm/OHwrAszCOHOG+ypIpPufMIwIEKSlMJw/lRQZwC+zDQ60WdlvK+ASKKXl
	 WL7QNF4zCtzUSW2hlwokvE4R0ely45k6GOgseqQsCh5Lf34f5p7u+XyVS3ipmrTriqNoP
	 oYAdSm1Y9O47YcG3paonkrTSrGcC4+PWiYtoGppi+QlImPUUTJ9cArZpNHcfvDZNXZGNE
	 BeNnFonnMlSJ+qgb6Xn6naCiFLjn2vK77dJV0sGCW0DblpvOfOJoczM30lVZ0fq2AVgzB
	 olM7fGUbSHWxLQl9Kp/V3dEDCmg5+/ljwgHNrp5QLc0Mtg4eXJNSGyyn75JAt2jvN+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j02lPBIR;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEAE606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j02lPBIR
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e07f81c279so303204b3a.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973660; x=1797578460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=j02lPBIRGSiEWOtyyZ+c/J29bLF6c5TwmdLr3TA841HSo14YYRDGcl6g2S2pHCbCN5
         hqIyTF4t0pzn7iPN711lRxgswDSoVm7Nnnz/ueAnMXMdRBHfELf/OmswFik4giSZDvjn
         f9x2tUtne8Mv+tRrNDSjIGSQB+1iptkayV1J4+UPog2QFVU/fWb9WRhuWxzdrduCby63
         VRykZFs/rZVHyPNSDSzFdUI9sQ5tyiZehnf7ncU9fVSMYSCVRYQr2t+DdFeMCaCffECa
         aQJIXgYUqotopVc2STycLuoEaI4utj35kOiBevvEW5L6VVaMwoSWxQSPQNIR12ILu23r
         XSGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973660; x=1797578460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=zMLS9aietwKVeJCHCsxkGbNoLX9FB7s+bdxMcQ6/Et3xk+KJHOcNRNKmpA1KbHoF1K
         B2TwFalHiO1I27uxM+4buUsJ6S3LscvWY1PCzUMaKp3wtUNJDgRdvgnqPVOod1hJJ3QD
         9MoChYdBfZuoJxVdR9+m64C7TT2ntO7q7uKyvP0t0t6eTOMhOxpy8vAY4JithBrq9120
         SDk1V1dQXWENO/15y4M/Bz4A21qcFAaoSP4Kp400T+lZFB9nrFrO9ch+ljLrN0PVcxTG
         rkogQxYkCMfCd/9cJcxGY0cwyj6zVPnahpOTsB3R6XeyAePfZf3IocKBBYOdjnQR32Ga
         r+nQ==
X-Forwarded-Encrypted: i=1; AL+hErFvgTnbTCcODujklHmD45ZirZbBo/oWWiyx+Obe9W7VoaEFsh3+DQToNta6fnwYv4GQYkyzJSzPYjzp9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUYLS1LF8fCmgUPhHvx/sI8Vat8TKQNVsItrQ5Z5UQuOjv+BXL
	BAsRhNkrOzfkwloA1l4C7X79vMhUpmms6woLHmD5CjVoApHgKdtLAko7
X-Gm-Gg: AZFdTZeQ2wO+eji0ydoJygKl1yYh+gY0Nv3Bv5fqerILaVpWD1uD6v3c18j+59YQ+ex
	wDSLi9uuG6SFAZUKf+13xhS4rUJd5FuaCsuzRjd69Q67a/wLGdSEDrNyAslf72XhP40HjRTNzSN
	PkG1EBcFMSujocHvs/Gzdgg2cavlJdD1IFSJ5UELsxQ5QxjdbcAbZ0ww9T5JXBJPmehwuyDyEqj
	yOA1WFtuDaRSZ7sy7F5Ay5HjvO/btu0DuJxl4zAv3P0c7OeB+IFJgzOQQ396nG7vv1qGU3e7fL+
	ZHPC6M79hC90fXUYiRzatv5JHrwJkyK8a5mPLbsu+prkgfWwiu99zJ9Bh9Ti75066PyoBgUjBm+
	qLQ7pBjd9wK47C32ZkRRdUkvnvChfbdBXvLw8andYFWwar76j4uTsjbnVfQU9cR8VvyGheZ5/BU
	t1t9Q6PEPz4Qek0vsDyW1xUOZemJCiyOt5M5f6yV0LpX+aV5OkqWkAu3x7vIfbd2j5KE4O9cQ3m
	y2mWOhY0cE/zasYCpFng8tAqe7QdZLOpM64m4aZ2FVm09ZB/vuwF/Sc3r8hi64FlFLTEnOoItXk
	oneEzI50fTweAo88xX3qimpr8d9iUo95wsEa+a4iQJt1pxJ3Pg==
X-Received: by 2002:a05:6a00:94d3:b0:8e2:a5ee:b3b8 with SMTP id d2e1a72fcca58-8e7c7f9cec8mr1978853b3a.22.1796973660154;
        Thu, 10 Dec 2026 23:21:00 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:20:59 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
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
Subject: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Fri, 11 Dec 2026 15:20:42 +0800
Message-ID: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

Freeing swap entries is expensive when unmapping a VMA that holds many of
them. swap_range_free() already has the freed slots as one contiguous
range, but it notifies zram one slot at a time, and zram calls zs_free()
for each slot. Every zs_free() takes the class lock, frees an emptied
zspage on its own, and updates pool->pages_allocated, and zram updates
its statistics per slot as well.

This series frees a range of slots together, so the unmapping path does
less work.

Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
handles in one call, frees the emptied zspages after the last class
lock is dropped, and updates pool->pages_allocated once.

Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
frees the handles of the range with zs_free_batch().

Patch3 makes zram update its statistics once per range instead of once
per slot.

Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
the tags of a range in one walk instead of one xa_erase() per slot.

Using the following microbenchmark:

#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#ifndef MADV_PAGEOUT
#define MADV_PAGEOUT 21
#endif

static void die(const char *what)
{
	perror(what);
	exit(1);
}

static double now_ms(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

/* About 2.8:1 under lzo-rle, objects in 16 size classes. */
static void fill_data(char *p, size_t bytes)
{
	size_t i, k, n;

	memset(p, 0, bytes);
	for (i = 0; i < bytes; i += 4096) {
		long *q = (long *)(p + i);

		n = 106 + i / 4096 % 16 * 8;
		for (k = 0; k < n; k++)
			q[k] = k * 8 * 2654435761UL;
	}
}

int main(int argc, char **argv)
{
	size_t bytes = (argc > 1 ? strtoul(argv[1], NULL, 10) : 256) << 20;
	volatile char *p;
	double t0, t1;
	size_t i, pages, holes = 0;

	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if (p == MAP_FAILED)
		die("mmap");
	fill_data((char *)p, bytes);
	if (madvise((void *)p, bytes, MADV_PAGEOUT))
		die("madvise");

	if (argc > 2) {
		pages = 1UL << strtoul(argv[2], NULL, 10);
		/* fault in one page after every 2^order pages */
		for (i = pages * 4096; i < bytes; i += (pages + 1) * 4096) {
			p[i] = 1;
			holes++;
		}
	}

	raise(SIGSTOP);	/* ready */
	t0 = now_ms();
	munmap((void *)p, bytes);
	t1 = now_ms();
	printf("%.6f %.6f %.6f holes=%zu runs=%zu\n", t0, t1, t1 - t0,
	       holes, holes + 1);
	return 0;
}

Performance results:

ROCK 5B+ (RK3588: 4x Cortex-A55 at 1.8GHz, 4x Cortex-A76 at 2.4GHz,
performance governor), single process munmap of 256MB on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0     177.84  177.85   1.00x  177.45   1.00x
  order 2     108.14  100.20   1.08x   96.00   1.13x
  order 4      68.97   55.34   1.25x   49.47   1.39x
  order 6      54.34   39.47   1.38x   33.57   1.62x
  full         47.92   33.53   1.43x   27.63   1.73x

1-4 process munmap of 256MB each on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           47.53   33.52   1.42x   27.30   1.74x
  2p           64.52   47.57   1.36x   41.53   1.55x
  3p           80.22   61.48   1.30x   55.29   1.45x
  4p           95.92   76.39   1.26x   69.69   1.38x

Same machine, single process munmap of 256MB on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      57.39   55.97   1.03x   57.22   1.00x
  order 2      39.59   37.57   1.05x   33.48   1.18x
  order 4      29.87   25.76   1.16x   21.09   1.42x
  order 6      25.08   19.95   1.26x   15.30   1.64x
  full         23.24   17.94   1.30x   13.05   1.78x

1-4 process munmap of 256MB each on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           23.05   17.95   1.28x   13.00   1.77x
  2p           28.18   23.00   1.23x   18.17   1.55x
  3p           33.92   28.49   1.19x   23.93   1.42x
  4p           40.15   34.69   1.16x   29.87   1.34x

x86 (Intel Core i7-14700HX, P-cores locked at 2.1GHz with turbo off),
single process munmap of 256MB:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      16.32   16.29   1.00x   16.26   1.00x
  order 2      13.46   12.21   1.10x   12.25   1.10x
  order 4      11.72   10.42   1.12x   10.55   1.11x
  order 6      10.87    9.58   1.13x    9.54   1.14x
  full         10.36    8.79   1.18x    8.84   1.17x

1-4 process munmap of 256MB each:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           10.34    8.78   1.18x    8.83   1.17x
  2p           18.05   15.09   1.20x   15.18   1.19x
  3p           24.50   21.96   1.12x   22.12   1.11x
  4p           30.42   27.80   1.09x   28.09   1.08x

The speedup drops with more processes because they contend on the
zsmalloc class locks.

I do not have a device with MTE, so patch 4 was measured in QEMU (TCG,
virt with mte=on) by counting the kernel instructions of a single
process munmap of 256MB:

  PROT_MTE, kernel instructions in millions
               P1-3  Patch1-4  change
  order 0    108.90    108.50   -0.4%
  order 2     91.96     86.65   -5.8%
  order 4     79.45     70.75  -11.0%
  order 6     75.45     65.21  -13.6%
  full        74.26     63.86  -14.0%

Hongfeng Chen (4):
  mm/zsmalloc: add zs_free_batch()
  mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
  zram: batch statistics updates when freeing slots
  mm/swap, arm64/mte: add arch_swap_invalidate_range()

 arch/arm64/include/asm/mte.h     |   1 +
 arch/arm64/include/asm/pgtable.h |   9 ++-
 arch/arm64/mm/mteswap.c          |  15 ++++
 drivers/block/zram/zram_drv.c    | 124 ++++++++++++++++++++++++-------
 include/linux/blkdev.h           |   3 +-
 include/linux/pgtable.h          |   3 +-
 include/linux/zsmalloc.h         |   4 +
 mm/swapfile.c                    |  13 ++--
 mm/zsmalloc.c                    |  96 ++++++++++++++++++++----
 9 files changed, 216 insertions(+), 52 deletions(-)


base-commit: 12a7412dbd244ebc4324469c231cf0153513c009
-- 
2.55.0

