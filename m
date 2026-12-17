Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523196;
	b=CcfYFhibfPJpAm6tZktq86pxG9x3EBI+6inPVhd1RUWaQEbtXkRzw+6cLgN+Cg5NZ0Wm
	 59NIc5O5G+UeXA0ZfMs7J1ZNXOOZMN2hA1QbvJg308pvU1xjZ/F1i2Ye0Qw8Kj1P+MgnG
	 nt2p2u9HTnICh/YmZnrRzD7fyNz8IApVT4swmhkg5+R/CFirrB6Jlj9yvfjhEGEh2f+Ie
	 r+8QKf5zOLWsOeKsU/mkJ0/DsVKO6oZo/KtCvu0LTrWMneLYsj4MSyPkxClnMtpz/SrOR
	 ujkELY5qk+y+4siRmgb7JG4eg0Iej6ItrY4cRn/JeCsCFiO290ZnpSHe8mntltWozjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/f3dsY8TOYE93eKaZ4iy1TleDf7VtnLvrXeDz9dwkqY=;
	b=A0DccybNhxeLSJDQnt6Q0XlWvS68yt0JMIDfCz5p6O4Niv+v5A401X7PLMUKk6qRupCQ
	 ciaTsdtRqn7dmLhP7n6gxyp7iunm65wYhUHDA4eKKp5k70WLtikArf7njKPkTW8sH3yNg
	 U1cwH3CKYBEU9acrxGjUWZAZ6ObdUwupbH5FxvI3VtyufCxIBmknCWqQPK/gpieBhASve
	 0Y5Jt+Wx5RKAgOrm6vLordWFQlp4g5JaJA+sgcYNwloBkK+Me8KphU4DmPw4YQdOKPoHt
	 vCw9oCC2geDlWjFT7Sxt5bmEz3heKQFTaZF1z+PKnPO8gLHmLp5cmZmudp6cdutdmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R2Ylip/f";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22338606A683
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22338606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2Ylip/f
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so183918a91.2
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523195; x=1798127995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/f3dsY8TOYE93eKaZ4iy1TleDf7VtnLvrXeDz9dwkqY=;
        b=R2Ylip/fONzPUD7GPiY+gEgIdy42YEK/kBwcvIy3jDavPLpeNOXOzU0Ru4YPJiA1T8
         h81R9oB2QJfGN8+Iiw9po671xrwoI6RAMMf+u5/KpT1yB5pzCbJDKB/lQd2GoLW+s5PS
         Dpf3dHxBJDYTpAIfc8MCJupl150q9OjCyCn0mUZX28TnmsmBI7zw170HSODluaVHN8WZ
         lK2dKrV7DLNB70kez72BtNYQV1SK3xww6mUQkueWLEDV3wReaFZI4UIWKRTtHRDjCnrq
         RGwnHA8bVu3LzevUHPDwgTW/bQBzPMbfSYkidt4L0hS/r/142qBFot4g+Av7CcWN5sA6
         mWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523195; x=1798127995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/f3dsY8TOYE93eKaZ4iy1TleDf7VtnLvrXeDz9dwkqY=;
        b=GLYFy40Tv36J8fm89N6Rg/np8j9xfapXOES32JkK+BuWVrbxa2/KkCShBtHO2O+Qm1
         U7VWm0gDCceqT0Wgitw8HwKSIs8PD1tTO3U4dk6DhaaEXjXGeTaFwOVO+yj1NY6ypU1N
         jmebuQj12BkvYNzVENP+4k/eC6UvRHyTaRPfD8BoSjfHQ/BQVGnszoM/gShXKuprcHCe
         PxeHSbhF+5tYes6osXnz+eo/P+VuGSymrNd0VUPlkQHHdcrh1gEmQSHNmps/F5H83SNA
         xgh8vGsN9sS/DypTNWSaw5LxS7pGo91l+ZQVqudg70n3/qDuVQ32WYZApUJ9AZCVo/Bz
         OpiA==
X-Gm-Message-State: AB4q+uG0I/NNSMtBvmAkX65pUUJslM4KzRk/aDO6zrh26VuAvkN64Tsd
	FMGLU934zSzS/3i07fa5xm2lzZJSdFJNIGDtg+KFe9J3u+8QaYR0N9um
X-Gm-Gg: AZFdTZdwzKp5O86r3HttJhFrczYzqEu3DsetjW0i4inHmo1cIfhV7ckYnC0K28dFmcB
	jKWmTg+L6yWrN573w5eE+DatudIjgGGDxtYpbU16grzjFxOwME04ocmTNsSEs7H1RIMsnxOBXSf
	b0kBxCeP6JHh4TCgU2yv5JOTHDqvRWwH38JIQJeyQIaJQ1TipPyHFk5T0Gf4FcmxVhM7YhaXtEc
	szNTJ/40ipFyHvqWMORBTyiAIZFzhJlkb/AczCzbXlZWI0Vs45oHp47g3Myesg9LbB+8MtXZQdr
	Nl6KzmXIgY88Xk7b3ORVFB5uisKfy8krLI0+moqZoPpeQgZNV3HwI8ZuDZGRzyAmf2vxq7jsNI6
	bxrzirE+nnxC1gelmxNzCLAjXXNx2JH2NDp6xrm+xwdw1wa9YjppMN+C5EH5pSxRzd6W1tgFccJ
	OT4OEEfaa9NUY6eTSiNO03kV11m2kZO15quq2pFkNIMb7qhHjI+j7ux4PhQV4phsxsNYs2QgjuL
	kUFUVo3BNwygLd85YagNSKQeunPBQaObyfRtaiZMYC28PE/z8W5yvCYtdpzvnASUGdDSO/7WLaG
	kNo78fkKPK9X4syL4AxpQcbIJGzO3VAfkAZfa1fnsRRf3KUTqPIGPbgZe5vd72v5U+vQI6lhOov
	Q7riTkElWRNjg1jo5nqXgYzORpl/bB6rboaodl4c=
X-Received: by 2002:a17:90b:1c04:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b96f199216mr3395560a91.0.1797523195301;
        Thu, 17 Dec 2026 07:59:55 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm17500717a91.15.2026.12.17.07.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:59:54 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>
Subject: [PATCH blktests 2/3] src/dio-offsets.c: expect a write of whole-block vectors to succeed
Date: Thu, 17 Dec 2026 23:58:58 +0800
Message-ID: <20261217155859.403492-3-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217155859.403492-1-zwwe1f@gmail.com>
References: <20261217155859.403492-1-zwwe1f@gmail.com>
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

test_max_vector_limits() writes 320 vectors of logical_block_size /
iovpb bytes. When they are smaller than the virt_boundary, it expects
the write to fail: the block layer splits it at each vector, and the
pieces are not whole logical blocks. But when the DMA alignment is
the logical block size, iovpb is 1 and each vector is a whole logical
block. Each piece is then a valid I/O, the write succeeds, and the test
fails:

  dio-offsets: test_max_vector_limits: write buf unexpectedly succeeded with excess vectors ret:163840: Operation not supported

This happens on nvme-loop namespaces backed by brd or by a loop device
with direct I/O, with "nvme-loop: set dma_alignment from the namespace
backend" [1]: 512-byte logical blocks, dma_alignment 511 in sysfs and
the virt_boundary of NVMe, 4096. The data reads back the same, and the
same write to brd itself succeeds.

Expect the write to succeed when each vector is a whole logical block.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com

Fixes: a37b49d85ac0 ("block: add test of direct io offsets")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 src/dio-offsets.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/src/dio-offsets.c b/src/dio-offsets.c
index 34a267a..b2f5a50 100644
--- a/src/dio-offsets.c
+++ b/src/dio-offsets.c
@@ -570,8 +570,12 @@ static void test_max_vector_limits()
 	iovpb = logical_block_size / dma_alignment;
 	iov_size = logical_block_size / iovpb;
 
+	/*
+	 * A vector of a whole logical block is a valid I/O on its own, even
+	 * when the virt_boundary splits the write at each vector.
+	 */
 	if ((pagesize  / iov_size) < 256 &&
-	    iov_size >= virt_boundary)
+	    (iov_size >= virt_boundary || iovpb == 1))
 		should_fail = false;
 
 	for (i = 0; i < vecs; i++) {
-- 
2.53.0

