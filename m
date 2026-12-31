Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798711906;
	b=L81Vuaj3avZw6NjfIGLzkYIVTeAS2biY/STHcYo6bNWFUP7NlxfaBpXdz2YN/WrzchTL
	 ywvic1GQnI5dSiRlZ4VoxHxD95roKjOcX6GrtnFCWIvPGWhm39MN9Ut18dTrYCtI+KoE+
	 70sdsiMoofquMrRiyqZ0rl/lOW4BzwyuwKRwIGdKC2txWKin7qrmVmM230s0HlTDdHEd1
	 FnNirUS49M+os2SIXO++u9aLAumDUgwzY2oOQlIKAafRxk65tsRXKu0srU9/wisNzo46q
	 l8Xnmkdie0acdGG4h+RpnBlHLtrUCkRQats3iTdtmnzCcUIXpA75AsSE2Y+xIhVYrTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711906;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LYWbCySs1LqEy72KnLjMZk4Og3XELMEtdxZdVYyN3pE=;
	b=wHwMKyll5FUqGqY0U2gIzSLmQBNOLO+Uq5XPnMPfevVt/iFbFCEAvaJ6S+rEQEpXnOjx
	 voIV89tKlVI3bw8wRQR08bld3syvWaK6KqHS2FdvutrtQPjz+X8OFCY1jFNdFf4KpoI7e
	 nNhgyarMS2Dm95ZLZcsM5P1qWGMltuqmSs4DPSLxVzttA2aX/Fhwgyqhll+PRg2pHcb4J
	 j3fkx1mvZNoaXLOBX6a5nR51smQbb6Cu0OPCW5qyW25P8Jkl+thxcfggF90+/lBne/VPq
	 6rwPJhEfODybEB0a2r6HyruPDAihv93VIY+bYRrj7/vGKLAmYHmq6tysagW0NvwuCZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDlnLfgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C2C606A31F
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 10:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDlnLfgn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798711906;
	b=X7/mpiSVbETq1NK+K2RE5vEmlv/lAbzHhcncB6Gjwu6E5VXZ+Q0L+STyjxa8+Kb1SKay
	 6ZgtuMBat9lg9a+e6P2DkWnooQtREQIgTA3e0Jz/fpMYuLQdWXpNTbROJdm5J44e6Z6ld
	 7gjwdiGMJhbvjGz7Jed5DcLHeloGjdHF2jrmUDHj58IP9mbKKtAEXOGCEQszBfxr2fO4P
	 a0Tfh8dVBivOd7vAzM2C2CV2ZOE8c5/yhbUaN5zFAZmMU+KOCOd1W5DdPG7QhrcXLE/Yo
	 FyP1pecqdyme0LzK7lLTrL0+r2z7VvKhadGOOU2eJ2cf/g8Xkv4TpzASmskSMxyK8LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798711906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LYWbCySs1LqEy72KnLjMZk4Og3XELMEtdxZdVYyN3pE=;
	b=hz2SRSduYrnis2AiWJ7au7nicfDnLjpxI/BTwdPvgNlEN8kz5njjEaV9Z0j7JtnByEte
	 hVbjrKPv5RrbYNKfgFVnUOw9Yl7MPy3QAK8uOVgyi5MJsbgxS8y3Ea5YPVXOoJOTmKumO
	 uUtJcF6WTKQ60NHGJ3Wm0dFpf7u7ZiU5EQtTjH7+UTO+3N9oz8PPMMpPODgCias0gkTdC
	 KBT4FiO6VWOsZbJSs2cSVJB44N6WKWq3k93j1MvnWqT5CfItc793k0Mc/NXuwiuE/Oq0H
	 878CpqtcWEVuVld5HorbFx/sm7rOjQN6RDrktXFnqO0DarbIZLmCfAYwDL5KisLy8Zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 923731F000DA;
	Thu, 31 Dec 2026 10:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711906;
	bh=LYWbCySs1LqEy72KnLjMZk4Og3XELMEtdxZdVYyN3pE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XDlnLfgnsFuRZnq16KROHmagjeL8e5P7DCAYUX+G0+JuEEAunyK830YSlN/Qm+NU/
	 WaenSbPLCsY4mNfjp0stiqlQeMxe7DXZfO7sRbq4anhI2Xc4mwnTux+Et4iidFmjWz
	 YgdwcdeIiV4seOQ/xGXgBFilu5wXyvkVLkVlhaSQMIghKoiRnENY6l/s8sqxKbdTVH
	 U5OTABksD3uDPFqP9gfF/wqkTnAsJglzKGuWo2AQCEbvYvRlPnhAMdeRJz6Stdtx96
	 4xhMhAxEX9jBk97RrqA8dPz+7dAZ0NxBEngnZ6qbNpqH/9BOtysVFCU1E/vsWEJKu6
	 c5n7NGegLV6MA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E209858E50;
	Thu, 31 Dec 2026 10:11:44 +0000 (UTC)
From: Zeng Wenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Thu, 31 Dec 2026 18:11:42 +0800
Subject: [PATCH] null_blk: Reject out-of-range sectors when setting zone
 conditions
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
Message-Id: <20261231-nullblk-zone-range-v1-1-685bd66e80ac@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAF0qNmsC/yWMQQ6CMBBFr0Jm7SS0hEK8inHR1kFGazEdMEbC3
 Wlx+X7+eysIJSaBc7VCog8LTzGDOlXgRxvvhHzLDLrWRulGYVxCcOGJvykSpuPRd60xXtVNN/S
 QxXeigb9H9HL9syzuQX4upfJwVghdtv1YppflCNu2A80OCveNAAAA
X-Change-ID: 20261231-nullblk-zone-range-87566c1037f8
To: axboe@kernel.dk, linux-block@vger.kernel.org
Cc: shinichiro.kawasaki@wdc.com, dlemoal@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711903; l=1758;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=akBctQx2rPqZhBcjOcvJqXy0mMqBLI1uNaZMdNLdBPI=;
 b=wj2/dOjJD4k7uHoA0bJULSpXaapQQR0HFiXwKu4ZJMpk9g8XBHGGeiI+jL8AXSkZKW+X+f24I
 6seml919qP4BF3K4nvIo5yTNPrt8h37k463hvhaoksXNRqmhMZYL+mz
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>

Writing 6144 to zone_offline on a 3 MiB device with 2 MiB zones
takes the last zone offline even though the last sector is 6143.
The same problem affects zone_readonly.

zone_cond_store() checks only the zone number. When the last zone
is shorter than the zone size, sectors beyond the end of the device
can still map to that zone.

Check the sector against the device capacity as well, so that these
writes return -EINVAL without changing the zone condition.

Developed with assistance from OpenAI Codex.

Fixes: d3a5738849e0 ("null_blk: support read-only and offline zone conditions")
Signed-off-by: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
---
Tested in x86_64 and arm64 QEMU guests with 2 MiB zones. On a 3 MiB
device, writes of 6144 and 8191 to zone_readonly and zone_offline
now fail with EINVAL. BLKREPORTZONE confirmed that the zone condition
and write pointer stayed unchanged. Sector 6143 still worked, as did
sector 8191 on a 4 MiB device.
---
 drivers/block/null_blk/zoned.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 28689f15a01a..39856951141a 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -837,7 +837,7 @@ ssize_t zone_cond_store(struct nullb_device *dev, const char *page,
 		return ret;
 
 	zone_no = null_zone_no(dev, sector);
-	if (zone_no >= dev->nr_zones) {
+	if (zone_no >= dev->nr_zones || sector >= mb_to_sects(dev->size)) {
 		pr_err("Sector out of range\n");
 		return -EINVAL;
 	}

---
base-commit: 062843af5ed098ee4487524c0646c9d0257354f6
change-id: 20261231-nullblk-zone-range-87566c1037f8

Best regards,
--  
Zeng Wenzheng <zengwenzheng@ncti-gba.cn>


