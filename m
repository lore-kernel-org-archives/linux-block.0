Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466063;
	b=vK5W6ZAkr1xmw2hQKFAkN7WiX3g7A7lj/fmILCO3FiQDMP00sl7GbHbGscFoIePIr4gv
	 n1DIsR8O/5jG+urQQz2HZ6hHG9PKhvwzPE7RiEDU8Dh6xQ3bGa8vPdb0X7zfubY5Q6Ud2
	 UXa5d0zCqPklzgcFrDGr8wpQHwTQ+yfmI/b28fKWdvB+3CxRj4SPkO9MdS+2bHIdv/AC0
	 hRDBvTO9L7knDXU/Dmk67RvnyI/LHn+LaWGKBN3cKvwRrhcfLxqvRIfEndG4Wq3IIRdyk
	 YE/O4az0aEfAyYPTEJ28JYaV0yH19QynmdR5Rhv6iTSY7QcwpsbdHvDw4bAQWr3N2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
	b=cddd+nu540azUKoT/ybTF06mXARLsV6QAIun5OW+XQhmbe/7gYrCw2bBaCkyYfpGNvbp
	 w2ouNoiJ8KsCe4SPtHCMPRhWHmDN9BrL0+zXJa42fgvKEWBqfmhkwu30YK4CGGHlcjN5l
	 pyMnRD1n0D531+5agY5ZlD6Z9uQ5gVOFsgUJyvinWSAXSvOkZQk1Y0vpWSWeVooQWhPPa
	 ytvMbvCWdUwWIdBVNT9uuwWANu2J8Ml9VaKdRZoL6ScOvyF2KIfEkh9wF9xy3LpFRAMCP
	 RRmpYRdMhia2hrRfDLCMsFE8iJjaY5NrNbM2Z3Nzmo2JC2M4ZrxUK4DUkGm/ZlTXnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viHyfm08;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A661606A684
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A661606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viHyfm08
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5898b2665b2so2157891b6e.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466061; x=1799070861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
        b=viHyfm08gUz6qDz7DCrgUyCZGb0EYKZB8+p2uExv16BsMvPSdGmgyiSZ0abcoKNzVJ
         W4ViutT8w0DKx2iray3bvvlm4XECNrpWFKnKzBzdF0JD6LVIPNEU1Lno1FHR5hbTWOl1
         RCBbtkBMRK9tTH+GiGqSoghXJCRe2KVUIpsQEe9viiOHeUGDoS5yKQBO9SH789O6jrCz
         b8GVtlk6nydGAajQHEqoVxIkH7o3QwvrKgSdHWA1l30zOVRJ0yIiE4K8Gs7lC1kjeTOY
         uh+YK4OD2wvGcsAQMtulvkt57AOIXTjJDuXefeuo9VgYl2IyC4yJFltMUD1TFs0Gsrx2
         o0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466061; x=1799070861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wu5Qs88trVbDJ+0zmf1G0IqaZrkULRRCs95yCw5l8BU=;
        b=xeeEBicokAO4GQ9YK9fGIjZleSrVDU3YWjGdkFO07HMKuhrHkGH1wY6VKfRihHpQi7
         yNBPOXDNB6DJuu8yLd4Lw2uCYw//8qsXNJkpW2XH+OZyPXelgAnXOhiu9s0yJXCpEEzn
         JwHuvJiOQ+0eHY4u5kazSx3NNgFC4faBxchyIVVMHvYiFIIkTUulwqdGLbeJVfkXUsNd
         bsNTNPd6ZmA80T+aHqoJ2nYjabviyNvwk6V6YbeOD/p+gKOrrm6AcfUdEmKjTmyzePY4
         rH8QEOPvaOCnuiyl9ygfJ9OtofN9w5dhqZDQVKNgaMbrzFuHhJjSC1bP7nmu6+LUoUpX
         RnDg==
X-Forwarded-Encrypted: i=1; AL+hErFtLLh+d8s5v0tsLIcdVkcFUxaqit7BdSjX7i3CPUtptZik1izhny0NIln19/yW4V89OS3Rfm24/EtcvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1NkFdSNfYnVNtzUEUBZIJXmuEKmhA6BzpFXW8cAXyJ7dXi+A
	nWM2r+5zXZK0PSGeIKiQ6G9ftx/xyymin2kiNbiUKhKmJckwqFr4nXZ8SrXWphXjTJA=
X-Gm-Gg: AZFdTZcYlpPIgBYZswgOZ00Ea8VfHRME5vKkfusDKsP9W7VHRurTeHocXyEgW4xSzO0
	u8gRHcZjExRb0/A/njmi05614cn21h0LTj1vmo7v2WDSq6U+N8/kpjIFpsGdAPWkChGpi4kn2gJ
	SOZyE9eptWtz591y7sNuzrERAOLcYCSYyZd1lPFfJfxs7mrM/ekchW5c6nyd0KBjF6anTI6STPo
	hPTnI5hFqA+T3XzolfCDGMmnlmvXjC/E+fukPfSq3FtvRHQnW5+3Rdd4IRC72/4MtToMu3YgvwR
	3srrnOa1Pwybtany2sOfnxhMUZ041CEBjac7mrkik+xf28ohhTaPjIORJpPX19eb4dJgVnNrqz5
	sovEvm3R2ioDWZA4GDWBo/b2s83G//3Pkdi3tAGud85Evs3SjtapQGebd8RT9ZgpMPQ2rF52vne
	J9lDgdNYFQ/atSZhWVTpeTvby/jcIEQB8BMYG5EI51Bs8kK6FMSUaUMuTNT7xff1JdmjZnQfa1q
	O2E/3W+sCnF8C2044nSubl5up5p1RdIT/5/XT5qm+6nD16g/239MntlIQvdDeIuGfE5qkF6FQUh
	FzuwcQIcko8njj0qkPom0RN0LvyPs3rA+P1JJp21B92r5/FxOUi4pZSL9qU5fIeRpU5kWYM5b0N
	Azkabw3+cA0g9qmB0rEdcxH8s/a6PRjS1IZ6lHkC3larXRDi2q0HDvlb0XM7+hA60Fp8iPQih6U
	oe/qJvBcBmwDtgC6Cm9P2qyMr/+FiED86AXIhq+qU=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr15530755b6e.11.1798466061540;
        Mon, 28 Dec 2026 05:54:21 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:21 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 09/15] ublk: set canceling flag even when disk is not allocated
Date: Mon, 28 Dec 2026 21:53:17 +0800
Message-ID: <20261228135323.3014430-10-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit 1133b93fc7f63defaa2c07d5f49873c14bb74681 ]

ublk_start_cancel() previously bailed out early when ublk_get_disk()
returned NULL, treating it as "our disk has been dead".  That is correct
for the post-teardown case, but it also wrongly covers the pre-start
case: ublk_ctrl_start_dev() has not assigned ub->ub_disk yet, while
io_uring is already tearing down the daemon's uring_cmds via
ublk_uring_cmd_cancel_fn().

In that window, the cancel path skips ublk_set_canceling(), so
ubq->canceling stays false, even though ublk_cancel_cmd() goes on to
NULL out every io->cmd.  ublk_ctrl_start_dev() then proceeds to set
ub->ub_disk, call add_disk(), and schedule partition_scan_work.  When
ublk_partition_scan_work() runs bdev_disk_changed() and the resulting
read reaches ublk_queue_rq() -> ublk_queue_cmd(), the ubq->canceling
check passes and the code dereferences the NULL io->cmd:

  BUG: kernel NULL pointer dereference, address: 0000000000000018
  RIP: ublk_queue_cmd drivers/block/ublk_drv.c [inline]
  RIP: ublk_queue_rq+0x73/0x100
  Call Trace:
   blk_mq_dispatch_rq_list+0x1c5/0xca0
   ...
   bdev_disk_changed+0x3d4/0x5e0
   ublk_partition_scan_work+0x89/0xe0
   process_one_work+0x344/0x8a0

Fix it by always setting ub->canceling / ubq->canceling under
cancel_mutex.  When the disk is allocated, keep the existing
quiesce/unquiesce dance so the flag is observed across the
ublk_queue_rq() barrier.  When the disk is not yet allocated, there is
no request_queue and ublk_queue_rq() cannot be running concurrently, so
simply flipping the flag is sufficient: any subsequent I/O - including
the partition scan started by ublk_ctrl_start_dev() - will see
canceling set and be aborted via __ublk_queue_rq_common().

[ Ming: 6.12.y has no ublk_start_cancel(), cancel_mutex or
  ub->canceling: set the flag per queue in ublk_abort_requests(), under
  ub->lock. A cancel doesn't clear io->cmd in 6.12.y, so the bug there
  is a use of the completed command, not a NULL pointer dereference. ]

Fixes: 7fc4da6a304b ("ublk: scan partition in async way")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260527144042.2095194-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 244623fbad10..b4c558479948 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1568,9 +1568,11 @@ static bool ublk_abort_requests(struct ublk_device *ub, struct ublk_queue *ubq)
 	disk = ub->ub_disk;
 	if (disk)
 		get_device(disk_to_dev(disk));
+	else	/* no disk, so ublk_queue_rq() cannot be running */
+		ublk_mark_queue_canceling(ubq);
 	spin_unlock(&ub->lock);
 
-	/* Our disk has been dead */
+	/* Our disk has been dead, or isn't allocated yet */
 	if (!disk)
 		return false;
 
-- 
2.56.1

