Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867994;
	b=Ewrnc89GUHOyoI+Gdfs3BLgaVzKT5o4X+VlEgJNY53y/HIAAhsYTsdP/OQUyJsuN1YBg
	 e5dR4dG6R8iYunkGcvy4QTuH74JJ55iA9B8tr3WQlzzMzDpxg88IAC/K4WTAqml2OVnI8
	 RYxZGTeMqyS8SULJb5cmEKuLXYNAWILEo080ym0ENEoWpBvFV5M2QUW7Ea6SNcWyDFtRh
	 1o1tuTKqqjeeg+2YHdSPtpiZUVy+isPRxwYKh27BBNOMM9HBEPgHPtZrA84PKcNA2a4yS
	 ez51evMdgrT/FT0917/EW840tCuLChKtXyGY04gXGz8YN0a7iAcS/63Ple2GORWzvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
	b=EELVmMDJ2jcHyeuxjQ2RW/wnM6NCTf3NNRJ3qCIQ4MLiIejV9FCLCNAw7iTivMck9A+w
	 CjBOLuKYtbSUA5xevzPRdyMR4HwgNjzUmcy7wvp24xOAe3I8PTuWxRRmPp+ZMRlNkBThu
	 sGqlQnJ3jVjf+pYladudnBgbbUsk1nopc630ONffFKa0Hoj+apNA62VcAuuO/uM1J4YRD
	 iPAakp95+i4P1blw7QCYnCCEuG5DEUO5N/NWqkQYd/WTSh9S62Zg6SRqUc2ldud+VKqqW
	 2AoP6bhcI/FOatfFCmasjrINlS0+wy+j+fljjYW6Jkp459ayYC+i78lRrgmuawt/BTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP5JbuSy;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE36606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 01:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP5JbuSy
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so353096a91.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 17:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867993; x=1797472793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=XP5JbuSymmK3runMFMvNVCg0QpO8V3qH6xJ9ganylpLvuE/3gkCoAE7msOT3d0vGNW
         sDZHVP5krgs94Hh3m2vfUi2nQDNJFNu+ncRrv6GPqpHpAFlYN14lexnbXx2Tza4deXKQ
         i+3MGwxOFiymjRBxAZnW44sNT6hBoor4v8Fg/GK1sQ7pWB/Bkp04198V7ZPk4Qtrowt6
         m8MeP+7LUSg3yPhQivKOxVkD1OZoINTCC/zmD/9eZsGkaTtMMBwfolk/ajgL2tpW4U+M
         JPjEVe5Yj6tYBhZfT8a/E+Nh2Kfr1rsAgUHnEks9kT0VnOd6JSW4i7Nzp5RgPxO1J8tN
         2ggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867993; x=1797472793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=RXtpx2TnFWZJGOOWMIDCPfeZaHbLCFaFyF8mnNMeClnrxwM0w32GEgkb0p4Xl06WOS
         HI9Uopc/aiTjX/1Ina2fabe7SLcv6r2mMwHZ5+6wjSH3w4GxlpDQCcxKR6ZNf0VRclIn
         V7k7zVSzEzLzoHVUVd2gjEPryMpzaBzqEM5xII7PzWSwi3e5eITENUQLpWLMLbw2IkyT
         NPHYHUsRp5EPhOQ1TgfH72/8JAbQ84AqXx1t6X+M/Hq3WwN0wpVmm73NOqN88jlHDLsJ
         cdAbCxzU/SXwiMSgRBB9Ypq7ACvSKTtmP00GYALspStM2GnKK9+bzRf9lRuvxbh+2Jv9
         8uBg==
X-Forwarded-Encrypted: i=1; AL+hErH9grAJP5OcX0GtJPLbg9wYl2gzA1WlD9ciCTA6enB1yH3TTx0aBLPFqbaTq/asCsWbrVoYRk02jpjx3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKS0yD0ocNcqH/go5m7DCHK3noZZbD7YGenbkD+xgcgENO6VMk
	Jis29JGSDp3eUIRlTLQ4R3+A4jTYN4muym33X661ZBgNu81fCydfuPkw
X-Gm-Gg: AZFdTZfPF9uail94GAdWeE60ahtyZIRYwJKM3LQ1k+xgYnLNsIgJxqnJ3vS4PkKxzyk
	Ntqr2jyqKfj9oxoxurP2UveDWpz2sgqSoHUhBXd+aoTw+lBLgyaAWcze2f0wNmP5OF1GaEeDgWc
	uB8PX6PP4mtPu+3a8Wk7TvUvs2TLX8dUHr8ckJH2L4xXX92R9kR24MP4Fu6igkk0QvhRBXO3+nu
	SGDyzVaivBJjN3XICNd6Av0DU17Kp8n5FKFzcDezgiVmH63r1gSAh48tR7UBo9We0Y2WzN/BEf7
	XP41Ib/EISHjxKmMNwnVogrUogLDKZA93hTOFAt1bI9F+iGtAkCnzgqlilL5YA4h2sHqM9/DMGA
	AqRVzULKcIUhlhrUdgTUq+UpCcnq9altpdi3lURz5VMHamG+QNE+rbdtbIjOeajP9Ocj+VTCFRp
	c6OGchGPE4MTOFPjPHsIBtGboSasNFK9ZMsMZCEcwEh2/bUxszcSetn4eTKoXhT9qfYaM2My+PL
	rAtDLzsoCixh02dCLBpzhPIvnEuM7jrSWj4lYOUuHy2r/uMR1+pjGYswzY3H39BBe/8GhsGQyoB
	GB0RHId3VqfaqFfHiDGjBKnuMFcHq8IoW9WqaTjnFctXRIciS/4JbwNIcUr3s+JGFIw4r3i9CXY
	yovVT4JtpbBxgfA==
X-Received: by 2002:a17:90b:5744:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b86f8605e8mr4547919a91.66.1796867993201;
        Wed, 09 Dec 2026 17:59:53 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm1550575a91.3.2026.12.09.17.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:59:52 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Thu, 10 Dec 2026 09:59:46 +0800
Message-ID: <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axlgXxHq494C22-B@google.com>
References: <axlgXxHq494C22-B@google.com>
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

Hi Sergey,

Thanks for your quick reply!

It was not until Barry Song pointed out that emails from my 126 account were
consistently landing in spam folders that I realized this issue. Switching
to Gmail as the SMTP server finally did the trick -- glad it made it
through! :)

Those 20+ recovered emails were likely from when I was working on
"mTHP-friendly compression in zsmalloc and zram based on multi-pages",
which is currently still fighting with feedback from Sashiko...

> Hmm.  I see.
> So fixed timeout is not that bad.  We probably still can do something
> with the backoff, just need to think what.

From my stress test data, it looks like that. In real-world Android
workloads, we often see mixed scenarios: when memory is under low pressure
for long stretches, we probably do want the compaction work to stay backed
off to avoid unnecessary worker wakeups. When memory pressure spikes
suddenly, 5s might be also too slow to catch up with bursty fragmentation.

In the long run, we might still need a way to detect frequent zs_free()
activity or directly perceive the pool-wide fragmentation ratio at
zs_free() time, so we can wake up compaction in a much more targeted
manner. What do you think?

Thanks,
Nanzhe
