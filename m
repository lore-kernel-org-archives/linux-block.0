Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247740;
	b=BLMBCvB7/RfWkNN4TIrIJhMrBFBAkBR/eyS00tJTlBUOUubb4sr1bQHrOQmpEJBculPu
	 juYDUxZmfLvpSRlWBi3wW/SasRASTr81ROxIofvxooiEZh/SBKyipFregvgktyTgWqPJB
	 aP8pWWCBUIoJ94FVd1+3kCPY6X3ycWXfVGidYT7he+NP9l8ZTCRsNAB7X5/+1g4K5PFu8
	 SjF1YQfDNKVAeI6YYW1ZjWRIjc/8hnf/ABif/bP5Y4lrm1V+n2GI9fQU/2pdCNQRH5tvg
	 Phl/VnaBAQec1MneR8Rbow1aoPppMariFeIZWHUKd/B8wFXKxnzvyc/v0M3DeqfywkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247740;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=qR+OwLstarqTpHkR4wL/rDMqy5q4tOHMzf99hr9h3H4=;
	b=tajB5lYAk94F2moqTtkWWaiEKb6LUjYwkaS1FnzCWjD/ycBYX42Ld3UVBzW5r4LRtEAM
	 J1bZd0o2DxFEaV8wNZEzHCjPLyyjsLfio7dwegS9MkuFpYotGdCBCnxacIuGysyWoDbJ3
	 bpLw5U0HWShp1vs5fCgIqBQd5N8Nf9jEYrWbEX3y8mvTkOaQEU16k5uXRxgPGHE+j8rw2
	 llEhbX1t+voyuuLrJYohDhmmpnOKJfr4T5H1k/hxFcLOyBnf/J0twIlxAfno7X/710JcJ
	 zfYNZISv8ewpatk6iBIpxE9jbCVM1AT3X85a9PCLml7Q78+iHPZkeA68iPfusgc3xUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RKNRvOK7;
	arc=none smtp.remote-ip=95.215.58.43
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C69606A695
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C69606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RKNRvOK7
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2Vw+FDQBInEeEMmZLcRK9GP+HjOlQS8ar4hxaFfgM34=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797247736; v=1; x=1797852536;
 b=RKNRvOK7Lp3fqAbIOul3yI9/rwDpWdj7KhAxezB971p9rhcYEX8kevsE8yaWsORNQDN5bQE1
 Q5lKtpltuviMOPCj1Ha21jl0r0qRDAsCAu+NIqCoopVEdjCmkjy53SWnp3KIE7BZ2BNqDQpfH1y
 YvF9lsb41sdzFIApC97gg5kM=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b5bb27797532cb1d;
	Mon, 14 Dec 2026 11:28:56 +0000
X-Mizu-Trace-ID: b5bb27797532cb1d
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 06:28:49 -0500
Subject: [PATCH] block: keep bio slab caches after their last bio_set exits
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
X-B4-Tracking: v=1; b=H4sIAPDSH2sC/x3MQQqEMBAF0atIr21IogSZqwyz6OiPNg4qiYgg3
 t3g8i2qLspIikyf6qKEQ7OuS4GtK+onWUawDsXkjPPW2ZYjZOegK+e/BJ6BjZtBvI+CrjeGSrg
 lRD3f6fd33w9haJl6ZAAAAA==
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

bio_find_or_create_slab() shares one slab cache among all bio_sets with
the same bio size, and bio_put_slab() destroys the cache once the last
of them exits. dm sizes the front pad of its bio_sets from the per-bio
data of the targets in a table, so creating and removing a dm-delay or
snapshot device usually creates and destroys a bio slab cache of its
own.

The bio slab is SLAB_TYPESAFE_BY_RCU, and kmem_cache_destroy() runs
rcu_barrier() before tearing down any cache and again after shutting
down a SLAB_TYPESAFE_BY_RCU one. Removing such a dm device thus waits
for several RCU barriers, with bio_slab_lock held across them.

Leave the cache in bio_slabs when its reference count drops to zero, so
that the next bio_set of the same size reuses it. Only a few distinct
sizes are in use, each costing one empty cache.

On a 32-vCPU VM, booting each kernel three times alternately, median of
the per-boot medians of 21 create and remove cycles on a loop device,
range of the per-boot medians in parentheses:

  operation          before (ms)             after (ms)              change
  dm-delay           78.03 (77.86-78.61)     46.11 (44.04-47.17)       -41%
  LVM snapshot      296.50 (292.62-309.00)  265.80 (265.58-270.00)     -10%
  dm-linear          45.80 (43.12-45.81)     45.28 (43.77-47.94)        -1%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 block/bio.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index 0bf72f7b9f4dc..8f1b583a2898b 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -154,15 +154,7 @@ static void bio_put_slab(struct bio_set *bs)
 	WARN_ON_ONCE(bslab->slab != bs->bio_slab);
 
 	WARN_ON(!bslab->slab_ref);
-
-	if (--bslab->slab_ref)
-		goto out;
-
-	xa_erase(&bio_slabs, slab_size);
-
-	kmem_cache_destroy(bslab->slab);
-	kfree(bslab);
-
+	bslab->slab_ref--;
 out:
 	mutex_unlock(&bio_slab_lock);
 }

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-bio-slab-keep-3da66fae8c00

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

