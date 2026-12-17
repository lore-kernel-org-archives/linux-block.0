Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523200;
	b=U7lEPaqCbgf1li43b+xDFJBN6rUr5ufNXnKmSgv3gaTyAPVDNeQKxTsrdVGj1FzwX9FO
	 NWJoMo+uG+ljHMx1pDffGAm/eG27BMLYx78dU/D2C+XcvfMsMx+PPeh+tnInofiNpBlZb
	 BrQ9wplCCG3YyFyRIdgZPo03P2v1AHpS5+lLsEm1YQY2EjEfuG8eIODebzZnkygIeHArD
	 jAn3Za1K5Yi4OwxoxbGT7GGQYnblBPMOJiJHWdy+ryyozVFVD1LUqWHVtIeEC4ihILkYk
	 uHKPPXSuUdiMcnN3rFcicsvkFIuhGoAOmRdzYDeVd/JwCKA8RVNkGo2D/R+YkwWm/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYSkvtIpFvRfVdLhHJx3kI/LiVAyDCI83rqobK08wc8=;
	b=sQLoumiFOnzLOw+ev6IgvFT90s1UJ448ZzTUPTBF1zgden2jPmL30fAFjtQ4uid0Sbch
	 ua3O8GQLfHLIO4KMopkGXwxcczd5AmJ+i51ifdRZGHVVGxm9IWY0jxmQTZeTGBkIfvvBl
	 7W4UELvmnEUC71dSxvkAXeznZVaviBqbZMNyjMEWf5ksy8GVt8s87BYeYjW3aZQYpgwmX
	 J59JS59KSJVvvWqR2TnNkIaw4aamoXTj5Dwk4WnuWXbHA2YOtd9IT+6sis9jK7/mG2aTQ
	 XtikyFphOA0JoF5IJ6Oy+cg24zKsge58/AA2IXdvvQZo6GeStIixw6oXfuuwIUyhpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ur3nB6xO;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85FD606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ur3nB6xO
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso93541a91.3
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523199; x=1798127999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYSkvtIpFvRfVdLhHJx3kI/LiVAyDCI83rqobK08wc8=;
        b=ur3nB6xOl5L01b5nQj8013c/9m6qkHPq4a+TqOYz1VVJ8Va1YXMxKu0wbMTpvJOFJp
         e3h3rLMC7u3qFQpEV/VXJ692VeZmZU2l4Gr4VcDm7HxWpzru7sxT4RYBPHzvubq/ASGx
         Ow9SmZIQMfmKNgkJlsMGWZZq3TI3hKYzqz88jV8YDn5lXWo2TJeeGmkZNB3MVEC7qxCe
         7oQJCI8dgxKQr4BS25UjR56FTtsmgkHbdeHiKYdSa5j/3eJmVHXQMGD6Q4HAtTJ3dGyc
         1jInWLkhQ9OfyUrAnCzw7LzmF0IQnsIPGhGpHqrZqXnjsAVKdB0qFA2jNRiEqbKBgJpK
         bIQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523199; x=1798127999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xYSkvtIpFvRfVdLhHJx3kI/LiVAyDCI83rqobK08wc8=;
        b=GO/KRKf81Xt8VtdQMGHQgJV4uyWaVtsKa5mw/w8IKUG2/pFAdBVUVj96PPPGBnRBKw
         pzVLlQQ7GUje2Q9nBoe1/4TUePxbvbcvMCaV0F9e5EniOSVpRHymH0ZpOLbBXc84X9Om
         Vk4YtSykl3GsvBoe40CRYSgnGz9E9DeUnKiznbpewQw0wMJ/j8FyiV9+Lfo0uLafLbUT
         HtaDgfQtcbWNCx7japYbpYkLcLCTPyPNmN7GNEgQE+pUFZgkrDzpgaVSD7QCovQo5YNx
         O4TDhG4PsSRWpfj2LXDzDFiTBjZn3QtXFjV8VSxdZNf2Of9zQ/xuC0sSkicuEilNWqEr
         b1SA==
X-Gm-Message-State: AB4q+uHGL2igPvq2ZHn6cnM8iyRq3/5JAphNzoERTUtUVE/NBSFnKtMG
	/nIAoWypWaN4pjYXaiFJY/EZ7s/QQ4crZ+K1q5EcBGPkYScv1RCqbtRz
X-Gm-Gg: AZFdTZd8ecPzQ8cX4zkyaPvio6WMi5mBnCORUhRNW0EPLGlIJsJwaWgcsr/z7AdKSVy
	R2OBcVMva4h0j2sKOgMDxI8JrANwuZH1BEM52c9d5zKiqGNLSeQIs2qHFmyhoJlk0YgfRzpFUgo
	Z0xgjz3G6MkADf2boIqfvfJO/GJqVCdwzz7ydByn3KBbSpwuHgimWAlV1hPGuyJkh3Tk3HhF58q
	IDOl40AjmiowyyZUdJEkNgjqtgoPTsYTYbeG7a6Y9/XPmdX//dn2HF8hInP6PIToGjkO07v9rn2
	MoybJqaFguvT1oCKa4EomPfblPkxbFnDGbSbVWJA1Dxiz4uxwMcq/cwQUKzlaUOQFKQg759i0NA
	zCmmLufDmZz1ro8ZY83WcRRaaifX5wYyQ5wfRd1eaO28I+E4/2j6kErENxL0k05gjZZOEv3coct
	epIscINzbtV8mTrgAuJMW5UdxjD/JBLRgHRp1G1tkVjH/VsQ2qffmwmdaCJNu/BWl0z6eny93D2
	PwjYfG6nay5xdttW9H/Ie4u0ZldbPxZCoI3Jg8mdtc/In+pi/+4nvwyXpZlM7JAAGpVDdqzJidd
	V89uOmKflv/hanOiOb/ADnz8+H5l3mGB8LZwbffh8AE0nXgrbceYAdAPf9ZWzR/Waso5RKxSjH1
	4VHvmquOC2lZMRJlgPHycFc9b1racgsyG5Cor
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr3068997a91.0.1797523199032;
        Thu, 17 Dec 2026 07:59:59 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm17500717a91.15.2026.12.17.07.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:59:58 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>
Subject: [PATCH blktests 3/3] src/dio-offsets.c: read back with preadv(), not pwritev()
Date: Thu, 17 Dec 2026 23:58:59 +0800
Message-ID: <20261217155859.403492-4-zwwe1f@gmail.com>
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

test_invalid_dma_vector_length() reads back what it wrote with
pwritev(). That writes the zeroed in_buf to the device and leaves
in_buf zero, so the compare that follows would fail. Chaitanya pointed
this out in review, and Keith agreed it should have been preadv() [1].
No run has reached this code yet: it runs only when the device reports
a dma_alignment of 0, and blk_validate_limits() turns 0 into 511.

Read back with preadv().

[1] https://lore.kernel.org/r/aR5ZyoBaX-47tgNn@kbusch-mbp

Fixes: a37b49d85ac0 ("block: add test of direct io offsets")
Reported-by: Chaitanya Kulkarni <chaitanyak@nvidia.com>
Closes: https://lore.kernel.org/r/ddda3d01-b95e-4798-b21d-a0c526b5b5a8@nvidia.com
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 src/dio-offsets.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/dio-offsets.c b/src/dio-offsets.c
index b2f5a50..5098c81 100644
--- a/src/dio-offsets.c
+++ b/src/dio-offsets.c
@@ -698,7 +698,7 @@ static void test_invalid_dma_vector_length()
 	iov[3].iov_base = in_buf + max_bytes * 12;
 	iov[3].iov_len = max_bytes - max_bytes / 2;
 
-	ret = pwritev(test_fd, iov, vecs, 0);
+	ret = preadv(test_fd, iov, vecs, 0);
 	if (ret < 0)
 		err(EXIT_FAILURE, "%s: failed to read buf", __func__);
 
-- 
2.53.0

