Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335461;
	b=a+JxmDgbOUJA/qrm+dwioNBhOtyKi96B3bDsiff2TFDjFHIRjoWQxeTVjfEML6kxXWkV
	 yC4GvJdxHApBsYWDuJNu9br9Ni2exme2wk4GzvvP/fcloPhoVGJLiJu8kaYMuCmiW1vM8
	 Ece165A8+3CPiUUrilyUyU/n+H0g3uutjyUsOQf4yGxQVRoK0FzR0F2B48p5LeYVmjY40
	 x7K1//LkUAtpPioSGMPfbY/+6uRkt28r+0RTe66IqLyFsvNZF76hVEey+gc1qwKIn22uv
	 BaC4m9vwEVy0dqqY3MC7TjgEg/v9pJxDg+Qgp7/7YvAg6jYkE1QaosYejmXPNHGY2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
	b=HLnpRtQl/PSFAzX6DYVi+QXPBozuWj8XxFtBdOAHo9i5vER49QPIWvA1M0WDWrLEfXQp
	 5lj/h7/WfKbacr8hMnjl83avmo/AC6uFybD+WkCY5LcCsdXxXueS9GbVl8z8WvW7C8rTE
	 D+hDVaAQvxvO1bI8BlMIdQRNC3kKmQyZ3Gyi09jkHIagFoU6GMexKwAaKTdfHaMQHJr02
	 SALLi7K2XAEJBscQ4nYnhVUkLInRNM75G7KuYdP1Mx4hgWA6BVa1aUbnaB1w5xbUIQG/U
	 2yJtLWn6yNDWWcLdzfzt6NeVU/iFmApKkSrxP5uOr9rUXJYZsViRrjhNSeMtsNhYuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdsNqIlN;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7F3606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 01:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdsNqIlN
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so4227677b3a.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 17:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798335461; x=1798940261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=JdsNqIlNq6Hu1xvsnaYACYT/M/9CFVhGD7PvsHMPQCsVc0mgmRxwwpf1rlTIe6LNE7
         MoFLcQFUfJ/OXWsmm90/b3rTJTAL4VCQ33Aja/6ZuSOCltQaJx451u7eFJ79z0lH+CEx
         h3ttwr4ebwN7P6dD5LyBGYtVSTrkjnI4okAvZNqY3F/QauPbelrdnmMm6/PmRMTVSH0G
         ky8iDjlfxt4vLRHPs1EsnakJQcS1squmlVzshIFkTmLfv/l7I+dYQTiOFYQ7pKljy6bT
         9LYxo89LlNbPkB0Sxf70uNpHu+Puyj7MAb7JrUG6TUwbbKKrGhFmOqqLrmOHt2ucNeH3
         KPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335461; x=1798940261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=RISZaiUszPguDsvTMli0FZsh8UufBp7sgHE4mwKcQ09/kJ/lprJCnOY7SX5OESCms3
         Byp1jM06uBWs7Wcrdxq3ZI5nzi/hEeL38egtiI1nMwxoMUKPD4n+rxABpqNBP7IAyDT4
         /BMq2Jr/tBfG6jNmOfrBLHawQ+vulgEkdHp2m/DcpQjtE3Y/n866edmLUOtcSRZY2suZ
         dFeAEYX6qhxpYehfmsS5iqFVspjWd0zVxO3ZLzBhcYp7fOfnBTRkLbURXWVox+M9PAx2
         p1UD9Ak8J3gq7XuwK2OUrIOgZfs+2a4aGTk/EES8FjeYdrfThIVYh3f7oYrN7P8+Z+0m
         Z8Sw==
X-Forwarded-Encrypted: i=1; AL+hErEp4AQwwqncjBWnceooQTXr9p6ftnrggWeo84MxkTmlDMpjxO16x9VQGW46uE99bMLtPlXuW5xfs2QDnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/8ofEKzNSkm2U6wgaCmtnwgMevL/n8JLtdIfwVwNU+W5Q5Wli
	9vPQza1B3hRo1rwSpWyLLFCqxHN1HNX9ITb7pwqZ1/NOKbgN9tqYUTeg
X-Gm-Gg: AZFdTZcOvSJygSTHJt7TXizES1G9py7H96FTU5IkbdXpc1k37KSpclqJaICodEYsOyE
	YVibkxwQaRn//N5SQ6HLDf/3+b1jJTzMUiYgn6kGO/JpMlhxe47ETURDgjpRlts0EOCe4WxMWxA
	s+xv8tzYIZLd/KPXBvqRzDucMBklAXZEbWocmwvxEUrGGLTfat6V2mFL92BL9wE7bLMdA684dz8
	VoQhROOANsGmzpVrHshfZKctsVpm3d+sF9kQFLg7bpu3xXfeFcv8TcTbpzV5rNWCzbgPm+yHngI
	Y0VSLqGiB40RbCbs5Qy9pqAWLLux9FqHFf1wgthcbltFJiNPNfV6hMWbOhRxGdPkjt0OsZoViav
	0m+nZjs+Ei2veTJPVZ44vM0jNyVKzDdN5OD1BR1Fw1DMxUmDNbk3Zhn30084snXE6INZhCAp1Ij
	SadxOHxyoGp2DsOVOyaHLIdDc/7GU4TbcuezISSUzdL4E/8nFaWp1diNzrOvrpD+66g/cYJ3F+m
	/JYNSftkQqpNpl0SbOKKT5HaHV4g2qVr3kU/m3+AtD4fvbzRnOdaC+iQzabogdjNjgzPIG50eQF
	AlCjimWaaf5LLGiZq3x0ER5MG4zcmKEuAX09S6tFxEevZ2Anv2LFRM/7/cnrImQQR9UU1/w=
X-Received: by 2002:a05:6a00:3cc6:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f274c099f9mr12130228b3a.6.1798335460717;
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm17204222b3a.1.2026.12.26.17.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Li <chrisl@google.com>,
	Kairui Song <kasong@tencent.com>,
	Lian Wang <lianux.mm@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sun, 27 Dec 2026 09:37:25 +0800
Message-ID: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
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

Hi Yosry, Barry, Sergey, Lian,

Sorry for the late reply.

The test uses 662.35 MiB of anonymous pages captured from Douyin (the
Chinese version of TikTok, a real-world workload). It copies them into a
fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The test
program is:

  // SPDX-License-Identifier: GPL-2.0
  #include <fcntl.h>
  #include <signal.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/mman.h>
  #include <sys/stat.h>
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

  static double now_ms(clockid_t clock)
  {
  	struct timespec ts;

  	clock_gettime(clock, &ts);
  	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
  }

  static void read_full(int fd, char *p, size_t bytes)
  {
  	while (bytes) {
  		ssize_t n = read(fd, p, bytes);

  		if (n < 0)
  			die("read");
  		if (!n) {
  			fprintf(stderr, "short input\n");
  			exit(1);
  		}
  		p += n;
  		bytes -= n;
  	}
  }

  int main(int argc, char **argv)
  {
  	struct stat st;
  	char *p;
  	unsigned char *vec;
  	size_t bytes, resident = 0, i;
  	int fd;
  	double t0, t1, c0, c1;

  	if (argc != 2) {
  		fprintf(stderr, "usage: %s <pages-file>\n", argv[0]);
  		return 1;
  	}

  	fd = open(argv[1], O_RDONLY | O_CLOEXEC);
  	if (fd < 0)
  		die("open");
  	if (fstat(fd, &st))
  		die("fstat");
  	if (st.st_size <= 0 || st.st_size % 4096) {
  		fprintf(stderr, "input is not a 4 KiB page corpus\n");
  		return 1;
  	}
  	bytes = st.st_size;

  	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
  		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  	if (p == MAP_FAILED)
  		die("mmap");
  	read_full(fd, p, bytes);
  	posix_fadvise(fd, 0, bytes, POSIX_FADV_DONTNEED);
  	close(fd);

  	if (madvise(p, bytes, MADV_PAGEOUT))
  		die("madvise(MADV_PAGEOUT)");

  	raise(SIGSTOP);
  	t0 = now_ms(CLOCK_MONOTONIC);
  	c0 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	munmap(p, bytes);
  	c1 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	t1 = now_ms(CLOCK_MONOTONIC);
  	printf("%.6f %.6f %.6f %zu\n", t0, t1, c1 - c0, resident);
  	return 0;
  }


The kernel patch combines these two series:

  [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
  https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@gmail.com/

  [RFC PATCH 00/10] mm: zswap: batch entry freeing
  https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/

Only after combining the two series can zram call zs_free() with multiple
handles.

The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.

Test results:

  16 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1     132.563 ms   144.425 ms    0.918x
     2     166.806 ms   178.430 ms    0.935x
     3     201.675 ms   210.344 ms    0.959x
     4     230.460 ms   244.270 ms    0.943x

  16 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      51.749 ms    56.273 ms    0.920x
     2      67.671 ms    71.372 ms    0.948x
     3      76.370 ms    77.853 ms    0.981x
     4      86.570 ms    89.550 ms    0.967x

  64 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1      93.516 ms   108.696 ms    0.860x
     2     128.179 ms   143.041 ms    0.896x
     3     162.247 ms   177.160 ms    0.916x
     4     193.361 ms   204.946 ms    0.943x

  64 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      39.240 ms    45.066 ms    0.871x
     2      52.877 ms    58.139 ms    0.909x
     3      61.929 ms    66.584 ms    0.930x
     4      75.471 ms    81.044 ms    0.931x

  2 MiB mTHP, A55

  process     base      with-patch9  speed-up
     1      79.622 ms    97.110 ms    0.820x
     2     108.788 ms   124.620 ms    0.873x
     3     142.355 ms   158.969 ms    0.895x
     4     169.331 ms   186.760 ms    0.907x

  2 MiB mTHP, A76

  process     base      with-patch9  speed-up
     1      34.751 ms    41.953 ms    0.828x
     2      46.205 ms    51.839 ms    0.891x
     3      55.735 ms    62.377 ms    0.894x
     4      66.787 ms    73.708 ms    0.906x


Class group distribution before and after sorting:

  16 KiB mTHP

  objects/class  before sort  after sort
        1          88.66%       83.62%
        2           7.33%       10.91%
       3-4          4.00%        5.46%
       5-8          0.00%        0.00%
      9-16          0.00%        0.00%
      17-32         0.00%        0.00%

  64 KiB mTHP

  objects/class  before sort  after sort
        1          88.51%       70.43%
        2           8.05%       16.63%
       3-4          2.13%        8.48%
       5-8          0.76%        2.98%
      9-16          0.56%        1.48%
      17-32         0.00%        0.00%

  2 MiB mTHP

  objects/class  before sort  after sort
        1          88.50%       63.14%
        2           8.14%       18.48%
       3-4          2.14%       11.01%
       5-8          0.70%        4.88%
      9-16          0.35%        1.70%
      17-32         0.17%        0.79%

After sorting, over 81% of class groups contain only one or two objects.
The results above show that the sorting cost exceeds the class lock reduction
for this workload.

Leaving patch 9 out of the combined series for now may therefore be
preferable.

Hongfeng
