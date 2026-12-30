Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623717;
	b=nRaWS03JsRq4Vt8bpAPInPhJrA9NM9nxRnO9ILZqx5tYSzqjIDjtr61UyUVGb9UL9VoI
	 r2EzsXlM6IBpLJoU25URC9SiLiNU8EttggmAEbb1wwdfpFLnCDjzn0uBQb0flxkOZQWbM
	 VnUb3BSoEPU4DPNzI7cng7pbYeuFXIalBiuTbC2yEme+jA0QFxm53t9wCjar68Gr8R4Tw
	 AOXWbkhoGEvZwy1z9vs6AjeifJHxfQcUs8Jf2pBlC7gtjA7F3lFeqNTTIgOxvrBvo5god
	 jYwZHUtOcrC+hCBR7f/T2eGfIFoZgag3idpeX5lAk/yx9xz6J0j7K+pPO+ZXEibsFPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623717;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1vmOhIQF8j4l5SO0IQzC3+3eqyfa3NJBOmhJKzEyOck=;
	b=N1po7kaFPZbx3h9F4laLEBpe9XE5zUHcBPPlOZDm3b+p7PsaMKWLOhDm6+ayATbRC3yW
	 DTwkcU5BzBtsj9BTUXfCFv+rPjL2ms2EAIfTQtyJvVC0PV8Ii/qlxEFqf3PAggWXIWMaB
	 sCcUuoFaOzQJ2CEUp/alTiivITylCTqecigyAsATaoX+u3+l6XybiH/3zIX8IWZpq89RM
	 96Ni5O/GXNWFOTtJy9OdNP9UiblgyTkTJC6DQOTxPnI6UJVND21jCUABT1H55BgAXgEHn
	 ++1dojlyEpIo1YgRCNNLNNv79PhcecvZ18U6t/mGUc8a5J+SrJXiXu3GYhKuzBEMK3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0r3S6kg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA17606A683;
	Wed, 30 Dec 2026 09:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0r3S6kg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798623717;
	b=htKQjSU8YiG0Eq9sihizCDVoVszkxDD4xflzBiKLzla1vxV/WPh6i/YPoHxWG9qmgBSu
	 Ol15Lv+go0oigu34/3L3fCZqlEstmtf6ivLuJEGCnXoacUaQzEPFc17K2nx20zO1S3Z8j
	 SgiO4QVj8w4xOcZ21eKeFEI67oRQOdCtXPYg08jkzWzUlwxl6VKJfeYPANsrCYx+0atQt
	 c+xlCpkmJHTKDKx0I5IUq0anuCOHKNefN9bWNhZo1UNJCUJFf2ThZ/2pHzc5nerV7ZV6E
	 OYy+QuZsWSvizTbiKPuB6eieFG23Y1YlV18F5ODaotD42MRtkbgmSm2nAUZP3RNh7Zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798623717;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1vmOhIQF8j4l5SO0IQzC3+3eqyfa3NJBOmhJKzEyOck=;
	b=mYowOwUOi753tCMcMjb+Pero5+dLJtM2jk5qhrQm/QxwGPvXHBMmD3MU3c8H6Pq11wDN
	 IkRsbHc+EhtY+L4xJXyeFLyWRPNpyaEDBGrM7LdGxMGGcwH4rXwb0tBfSxkSnp4q0uJU3
	 cALwnjjZV0CmUPHbs1WA4ioK5ge5bsC6FTvdptroUsAUL9B9T0OaDwiETIn+l0/rmjThP
	 Bb7IThJ7CExe/9zYrFoG1o8Nb+3actbk7TTBIa/+PYQN79sQJeId3/U8H8UmF7pkfQgz+
	 w0PXjw/N+ydHB3xYTJzPOWPrRU9yHKY5lIQskAXgdUCfhBOrpvDe6jyohd3db43ElrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E640D1F000DC;
	Wed, 30 Dec 2026 09:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623717;
	bh=1vmOhIQF8j4l5SO0IQzC3+3eqyfa3NJBOmhJKzEyOck=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U0r3S6kgyG+i9bDRyU1dcMuIolNDYdV6QCkkKCHvIKdjND49WEYZjy7UCwCjpndrl
	 AIDafBaKxpvfFjwLRJ/Y9wh5CtvHgULY7SNZrrjedZgLHIPh+LugVKLMX9fQWNNhjy
	 u7QDEh8x0PpZ7yK3yHXGjGFanbJm6qHB+1pHJrLSQtGm5mEw/UnKZHtJvToccYcdLd
	 PXhbM/ck1JfJ+uC+PvCPhGFfGOdsmJyZoGoI02IXYXNcofpq30m2wt3BRWpXAz/3Yi
	 u/lN5a2S4sP3nUbkgxQD2WzpE1ayQKR+Lr9KjWT9jXeelafMjKvRJjBmsS5CiAW0z1
	 GF9o0HsEcrIjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 389CC58A85;
	Wed, 30 Dec 2026 09:41:56 +0000 (UTC)
From: zengwenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Wed, 30 Dec 2026 17:41:51 +0800
Subject: [PATCH] null_blk: Reject max_sectors smaller than a page or
 logical block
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
Message-Id: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAN7RNGsC/yWMQQ6CMBBFr0JmbRNokRivYlzMlEFGSzUdMCaEu
 9Pi8v3891ZQTsIK12qFxF9ReccMzakCP2J8sJE+M9jado11tYlLCBReJsgks5pz13tHl3ZwLUK
 WPokH+R3B2/3PutCT/Vwq5UGobChh9GOZJpQI27YDAs0zPIkAAAA=
X-Change-ID: 20261230-nullblk-limits-56dc3b84f34a
To: axboe@kernel.dk, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, 8209240404@csu.edu.cn, hch@lst.de
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623715; l=2289;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=mxjXaTbCV53Sj/fNZosIQdj112CaslsR0xvA3J8Eybw=;
 b=BVWjOgQCzqefWfUNKzJjfDdNG3RFzr6pIndUIbAmQHjRKbFzD6NK69rzfX+v6gBVqWoaER/4j
 6nIqrYoz9zOBcTaeEajtf6rPe10nur5j7zpc351g/bpimW0S/McZD66
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: zengwenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: zengwenzheng <zengwenzheng@ncti-gba.cn>

Powering on a null_blk device with max_sectors set to 1 via configfs
triggers a warning in blk_validate_limits(). The old
blk_queue_max_hw_sectors() setter raised small limits to one page.
Since null_blk started passing queue limits to blk_mq_alloc_disk(),
the block layer sees the user-supplied value directly.

A limit large enough for a page can still be too small for a logical
block. For example, on a system with 4 KiB pages, an 8 KiB block size
and a limit of 8 sectors trigger a second warning in the same function.

Reject both cases in null_validate_conf() before allocating the disk.
Keep returning -EINVAL on activation and leave zero to select the
block layer default.

Developed with assistance from OpenAI Codex.

Fixes: e440626b1caf ("null_blk: pass queue_limits to blk_mq_alloc_disk")
Reported-by: Kong lingchen <8209240404@csu.edu.cn>
Closes: https://lore.kernel.org/r/3b84ea5e.112cc.1a2b631fd07.Coremail.8209240404@csu.edu.cn/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
I tested ten configurations before and after the change in x86_64
QEMU with 4 KiB pages and logical block sizes of 512 and 8192 bytes.
The four invalid configurations still returned -EINVAL on activation,
without the two warnings in blk_validate_limits(). The six valid
configurations retained their queue limits, including max_sectors=0.
---
 drivers/block/null_blk/main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..5d9fd0ff6337 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1888,6 +1888,13 @@ static int null_validate_conf(struct nullb_device *dev)
 		return -EINVAL;
 	}
 
+	if (dev->max_sectors &&
+	    (dev->max_sectors < PAGE_SECTORS ||
+	     dev->max_sectors < (dev->blocksize >> SECTOR_SHIFT))) {
+		pr_err("max_sectors is too small\n");
+		return -EINVAL;
+	}
+
 	if (dev->home_node != NUMA_NO_NODE &&
 	    (dev->home_node >= nr_node_ids || !node_online(dev->home_node))) {
 		pr_err("invalid home_node value\n");

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-nullblk-limits-56dc3b84f34a

Best regards,
--  
zengwenzheng <zengwenzheng@ncti-gba.cn>


