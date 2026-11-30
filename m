Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014463;
	b=lULmirbptwEnEpmtSaMcojzeuSaK5xf2izBO0uEz0V5KRByIhn2fYHe5Sr/4z7oGhN64
	 sKszo7861Xw+g8SMX9T252jYLJmV0bx1DMpYRbzGIj+Wt/3jllNrWp4yNcXq1v3Q4fA4B
	 eHpU2ZewC2w2ZgPcN0eyiqbXzZUSGpnmHTdfrZot9kwXM9CPpblpROhb7OP5c6CTmJKIX
	 r2/uff4ZzS98cf5NwLXTTYL5RIrQfzDM0b4f3uscODLr10gj3fkC4VRDhmG04mwuYXDW3
	 d3YaGbOgHeOvj/UaSHmecmN7Ysnnd+uZ0gVODKQjRI1BYKHSv/7KwHmaRJEBXN7K7nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
	b=xpHXWlc79d4VOYN2N7HKIK/PaHUwxMyWJHvBXhcpYZsXRbu6WWM+cko+t4A0NQXz7rxk
	 AOfyMxL5o0JyorhHFuxHTzlM7O6+glVZatATfTDUWjtjpZLUhJaL0LWsyqbNg8Rdlxx0H
	 4jhCHYAg+eGWrGaGIHWm2JelN3P1sOCxnzhbWda4rtwBeQw2LxHyJtISep8WIpYdOxGDz
	 uiR0a7vVxKoOH7JjxkQj2UxLP/Ejvz8tjejuSUN7gVlxyxFbKvq+HilWiF73PmOQefqYX
	 Zv5/Oy07NkOxo7bofnnfV/gBzKrd53ghoLLTchIKLoIWml7DDdR3mLC90I7ZUk1+rGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Tu4dq3tR;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF17606A330
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 04:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF17606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Tu4dq3tR
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so440465a91.0
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 20:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014462; x=1796619262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=Tu4dq3tRoEdhp2GeyHeXG7WvN7AkJv88PP9e8ZMEyG6upinysQBGsH9TH95HEPqcxL
         outcibRtbXD37ymMmwPvUbHRnWrIAzArPseqP3bCZiP5dmxUZrEmycRu7esugosuxpGq
         GqAd/B/zTb8AAsE/QNWaUU3u8XfQKAHiDvils=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014462; x=1796619262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=2L/cKGfS8EhGxHI6CNd7hzYUu0fe/d0SqxtIs116H/hBfd3YQE2NhYmiebcvxdiwvx
         ZPC2AL7dplxWPZkHb4iex0FRlEoydK1t1q0rSHCVOqKB2JvqHJtrSZFbPiXC/yqXUbNv
         0vgiJ2vhqFiErvRV8kibvX3ujr+0AHNAeEfmUsnBFBn/AIpgx1JAg8R8bGikV3bCbNEd
         7zE3iI+B5B6FI41yiM/0+3cily/QtfpRKBtjElt2NaVXSVL8elJZSOS8Uuq/GtgzC6Dt
         BZYdUiolUt1umbktJsRsJ4hGGkfZ8Py+fHRGK8NPaSphiWT/otyFFVQlsU/WIRFAea1a
         yG0g==
X-Forwarded-Encrypted: i=1; AL+hErGU3kZEb5iol3s+PACYOSSFtYnp9UhMT9qTScfMmh1LwCGGqriBqae3/9BkHXiu6nDPKE40S2t5ifU4ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z+d3CVAF8019DT55+64uEjTQ8aVfQHEvnXy71KUlrAr565MP2ul
	pynMKvxj//bdB58cPSOMT38h++gA8z7MU8NJEUyKHIlB4FkEDcqvRA8csnH11Kx7zQ==
X-Gm-Gg: AZFdTZdws7HZFSz9l+DUe0spCRv48sbNpec4MU4RBj3yMtGa/YHK586pvyDCW37tM3k
	e99+leeEeI70k2ZI4HgQn2uumsDBe8+8Ulvzp8i1CukG63n+3gJT+Pu74xVgjg8GKyKhgMea1Ed
	KHINaznhx9LmyjEia3zP8AHSqrmkufx85ggTM0y9VWYxohcnBhNjUsRlebxDdRS0+V4z8We5bsE
	ip/UwBDXhN2KY6ohmSA/qeRX/kzlGzWV6T3JpTNLgLPAWkxN3eM7PjWsFhRd9eIWtELmLMTICkZ
	1dLaHPPmiABFS2TnH8IjuFgHnMvN+mOlJ9WMR8vEM8dHRoeEomhHVQjdxxH9YRfSOXzhRjj0cgi
	l+67aUcGTbMfWWd95c+T5nwgTsELLkU5cFSa7Nrh0BbpSsztGbIFmQbxXflbwTan9z7DVyTdWJd
	DMK5RdlowOarmoicxdZQerAMfJHdP5EaKKQhH+sVu6WQ05nIL5x0daGTOx5lK5QhoRy/EQvrGa+
	talGXazFZBQE9hVH5yLgr3LswB2GyxFS3ql1UTINke61Wsra5VqV9W0rONmPTpsVv/gmtMo8l3j
	a3y8KnYjprS3n7nfQV6cZ+ajQu1Oo2YyvghbX0akLvIUFRm6OGomjF4pH/610TTFvIbJ+RXe6cK
	AqCWBeeMVfpbwodf2uvi0TB1zE58XmL27NT//h6Q=
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b4fd8969ffmr15992795a91.33.1796014462473;
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/2] zram: fix pCPU stream access vs CPU-hotplug races
Date: Mon, 30 Nov 2026 13:43:37 +0900
Message-ID: <20261130045410.68479-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Suren Baghdasaryan ran an internal model on zram and found a couple
of pre-existing issues with per-CPU stream access in zram.  Both
are very low risk, related to preemption and CPU-hotplug races,
and have existed since v6.15.  Because zcomp has been redesigned
since v6.15 (split into separate R/W streams), these patches do
not apply to stable trees as-is, thus stable+noautosel tag.

Sergey Senozhatsky (2):
  zram: avoid rollback UAF in zcomp_cpu_up_prepare()
  zram: publish streams under lock in zcomp_cpu_up_prepare()

 drivers/block/zram/zcomp.c | 109 ++++++++++++++++++++++++++-----------
 drivers/block/zram/zcomp.h |   4 +-
 2 files changed, 80 insertions(+), 33 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

