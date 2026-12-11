Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011528;
	b=NOnbbI6NwpvINlbmSuG8NnCYJhpsMnfTeiyJJVMcn0ETXkIgHDQG2tIPZOr1iYiz7/gE
	 xdWmDI+d9yWzi1cvXtXkbuiHETMeTCkf7dI52D9lDTI31vyNwJLIYmT+IQAaAwBzLCg4W
	 9QpRhUcG1HGBT6bmYSXrtik3abq9ls75K4d1cECapJbS1gSOWycJPcVAuszdSl9b6q34O
	 PytOLCTkR0dWDlJToXJDq/TYAkT6297+UVFJzYTF4CQfd82rnSKHiRallIV9gN9prpu3J
	 xWlMwquAM7kaZddstNpHu92cpeW2igfRod9v6KCXPJd4ipF3h61iFfyWMuN2VpB2xWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
	b=TQgyFvz+s/qK2VDJ3jcvrSWhTiUxSkuxaDdKWOxN2NZbsvACcy8Xq+n6A9VE4++3mzfp
	 jHS7QOrWa+IB0pNwfxLMc8J5k3a6v+iYKdbeyJ0Kj97ZCxLQ3R/T1kEWowabbDRPi/8Sh
	 c8bOMYQi1MffTKZuojWkj1P3aDoWOca3zVkIN8bzDmW+zVERiUdTw2pBE1yhIcZFe6nnL
	 gT3SVoWiPhgzlelKfFZxm5ZIYVjawbbwqdzb+CfIwzWBqx6/DTSwxSRY4gnDn+jRXtShq
	 EHbrMXpH4EbWgK6fd6YpzOg4R6KoRMmPIoNDaZtsWLwnC7Nwnx4ES5qEu9AxqlCHrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B565060A2619
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B565060A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9439085e9.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011526; x=1797616326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=y0kimCzuioMdvQ46utAwzAhqG17ozp3ID9e0TxsOZeh3A4mAvAg6BhcWFsxgRnKP3y
         LpTpl0SIUmyQ6g6JpJ3U8+Ol3WDofla8nkmEJQhzt5DCGqL6KepOJx1SWD8T91eHb70M
         7n+1VRzkWd3CDYrAGy+UagHfwVG32xJVwxJMUxYYQ6DtxzthTbQX343dJlel5kDeOvm4
         fUqRZQrBpMRo9cSmAMvlwwGGu4jcBHUcrqMLXogIM63XMh+bZEDpn+jKcA7Yyf1y+BCU
         BRVHMPkpRkwOdTdFTCdds+4YGPgMVW8KnZ9HpmzKi4c6V//tiPXXHk1k6fx25D5PX9Qo
         BOmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011526; x=1797616326;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=2YB2RkCRWWiL+URZS2Rk9DwSKMXK2UWbCEejRqbWHZoXSHvlWpgy7TlGBXTBrWHWMq
         jIIE9R2jpP6BsuUJTO5IyCTTxKwCjmD/NbThEhUy1ogSnm0a5OdQfh+LRr13cRxBzj+6
         PK9W7Jt4S/eG5o5XGzMDCvhEdgWTwacg9huezCT8Wt7nHawoEloBuNiJLEJKwXPEa18k
         w4sRaCkLzqwhfm+laYQ/so2Wx005RHePTG6yN6KIsSfsFzcYBBqhARhSM7oHtYWdveA+
         Vum6Esm9uv5Ng+KSur0iJSgwky5JrxuCwaD0IhqpZD9yKZnV+VAG4duFstcECsY5f0bF
         IyYA==
X-Forwarded-Encrypted: i=1; AL+hErGzNDcNCvVk/6baNaIeS2KfpqUl/61Vt8xD6526zrJpI+O5v+0iMXHQ2RlSLfaTg1y5t2nRi4xUNEDOCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+atmAv8pKNG5y5NPZfIMgdYWXs+Pj7u2tyvC8YGbRf7uU5f9Ae
	DhgRd94pr+rZ86ZMcM9xbPUmphLMN8wHPUGhnIb7S/Euhk7Wb06ibtwfP//Hd3gzzQM=
X-Gm-Gg: AZFdTZcxeG05c0an7wzMmbSwJmfqEUPlxR/YwjyyYz4dXZQj3f+79lOph7u2gF8xaZP
	sg5C8Zs8oxW4zx1jP02g23bMuukagH27kXtD43636DgJ2wpznYwL08Hz/roTdmYAV7SS8dUFcKa
	q+laW1YUFigY07hH6+QztaK0Hns80FQo60YtT4mvXK7N6nHXn6AXAqk5QXNSLHrABP8AR89SECO
	Ob4W6+SMkKog+ZRix5bRm2eHZ66LjLKnFCINAXIinILAhBLQSlARLB2brMnF0hpocXWnnoaTA7t
	LAcOMk4TyxtSPu7wBfKpNpkK3hkEhf0hTrYwkeS9O2bI06xEIFxUiadieFChXnsMANA1PAESX9l
	ccKeTpHQNTKfOZdV69NDL+o+cDsGVf94aN2olOXhiF02oY3qsdfQ/zrstHibzLELBcHG8X14nE+
	woQqn6foftiKhWxAVIHF61iGXptHiS1XoLcFdHdOZiW321aIaiLg91VPVcntEEH8P0x5BrqwG4E
	lTvgs5MF0RONrYv/hHo7dmfu26VIzCFvHPVj56akNNvn7K0RBsbXjmKm3mvxV3GxXShoedkGqxb
	En2OxrDoJA4Ypf/084CJe/SuGvUcl5BPhQYLC8XqGgqVrFKL3bm7iaUEN5VDK4eNp/uk9UClbQ=
	=
X-Received: by 2002:a05:600c:34c3:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc27b82c12mr63695795e9.23.1797011526178;
        Fri, 11 Dec 2026 09:52:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v6 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Fri, 11 Dec 2026 18:51:31 +0100
Message-ID: <20261211175147.688458-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-7-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

