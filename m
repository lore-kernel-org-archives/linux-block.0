Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455256;
	b=Il5F0nvnDcWekXWnvFHVEWexQzVzdPVvHm3h4dCFJG/Yd1vKmRzyxKxTMY50gYez8NQq
	 fiJYdothrTkLu6VmHmULNLpz7wYRLlp0Wm2CgiMI9d7Wkasi8Yh/cvGZ4nV1+pLJHnihw
	 A9IRmltH74vU5UYEAxl7x/cylvYqE+Uc//tfqxyEjz+loUYQbFhyrmepeCycvk+KJmFS/
	 XtneQvfNeNoPs7/JKlEgTYNjGYhVltmmEF/vVIKvQWrp93NtLLumhfC/BK+I1LXu7EDmb
	 UjXEa3Uztcxg3cG6pLVWQmEjG6EYzW2cSJsWA1wr1AZwiXxx9ArTOqi/hLDNgg1wYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qUaTgNPUGrXHesewsmWAJKXF3DXq5cFwYYAQuycYIhk=;
	b=p4CjB5VDvOuuXyXGmh2ivEAnNlkLdi+T6cqDjdizOXSILRSbna6uHr9xerGIQUPz45lj
	 1SBCsx3MXDxaSJhF0O9OHnkPzlho8WxaC5Xp1+AJIr6ZQd7szSqG3q3cDbZaejoXSJYuY
	 OgBXc/gcYX6yhrMEDjX+QFZNuCKPilbCcmyXnj6+hRxwsdmXrIHPb42LymjPx7ilwIPTq
	 C6ST90E/sXX6kFyRVvHlem60rGR/hJGzqaZ4+izNgqjBHCiPlt4UFo6jvbVgtpzzgQswb
	 b4o1y5On8T94JK8fQmo/i5C/E+MkUYtuFfgFwM9XbsjcjjH8SzHyUu1EyZ89z0vFebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVTEzSnI;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69489606A68D
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69489606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVTEzSnI
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so386686b3a.2
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455256; x=1799060056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUaTgNPUGrXHesewsmWAJKXF3DXq5cFwYYAQuycYIhk=;
        b=eVTEzSnIx+hM+NTFchwVo47rrwSHROUzgu6D9xFsk+j1FPvRvKXhRR3Yl5fLkt8n2G
         9ZCA4ddgrOuulSlMfixG3+TP845GZ3UVboy4VSaieAu7qIYPyLq6kqcznh7BWTa9M4UW
         js0lmD34FZffbqPQj4TXca4OxFwJNuSb9bV31/kPumYZPWP2NuPAD2Dn912kPzYajRMg
         IUeGUN5NMRcVPLS66l6WBsFRNfVzZKw8794l2XV/aMyzUirCPIS+EiwrchWj8kyFtOKM
         zVL1zljOWhNkdUKgNpRkFVCciWJfnNIhDTvGbW/APxC8vyZ8P5M8DedKPmGyX/bkr+N5
         5aPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455256; x=1799060056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUaTgNPUGrXHesewsmWAJKXF3DXq5cFwYYAQuycYIhk=;
        b=B2gvFS23fYVz+unU5ynY3KN+DbxsEV7cu/nO+XgA0Lr/LVzTolpZspcrVyzsXSSpuR
         dARqhBXzFCCFUJO3H9sBMSbf0dQu7/3YagTjXfEnPJLWhxmmtkCCA3BNNbiW7jxY9TnD
         rJ/7DudsIkJrO35YUEdy5UzN1LtgXV70MlMPWzEoF65qofIFMQxRAtoNnvOoxz1sbh3S
         zktUBhX+zVDSRh6EpIHLBFffGMLPWXgWChjmQ1PSvqjlPhwTDP+skiAKlASQrgg0gXT6
         JF5F6/ahsfD/cTw3oNpWaslQiofeFKWrz/i2/cTEBzoWbE557uPhJNIv3/EM/FPCYQuf
         Dizw==
X-Forwarded-Encrypted: i=1; AL+hErGONz7Ej96Ic9VHeYfzBEkZ4dPoiOu8h/ysa1PFii8W76CYtRorpYe13l2lZ7GiYMUqjZljesuGpHrl2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQMU1zTTD6+zF/ALxw+JhTi6inaJWtoME/nYrbZ4BrQvgh4OJn
	3AZWcme0GJfNMvhmQG3JwMTsxxiRczU4xQRuOSnJYEyxIkcDNLwvJfKT
X-Gm-Gg: AZFdTZcvaqDkHrOtYiuwrmGbCA0FkURzT5y3ZLezadcgoiejuZc8E3idoIvqtgSDvZD
	Ke7+wyU5+eAdSHupovOs9NGqK2EOsxe2C2UXx7zMI7DKq4HgcRL8efAaxJN/X7h1elfaW2MxLGF
	gDLKKwedaIci83Hbgj6drNVMzgqzbjO89k3roK2bXMhz97PPvWLpj/iLe8dKwTpYdK6RMKofpJT
	q56dtwtdMKEexa1hijVykIbGWETHxdMfJbe0eyYH01QVUG6vlpZptSW/B7rZEJv3Ij2HtIrDxWE
	D83myQ4j+v3GESqKhcTzcmLRdTC19prGe9Y9Hk7l7Liuz1TXf5/15svvy0WOrq9TEIksxYGctjo
	ypPW6aO3MjDWvZoRnNhXj9nws3WlQdjBB6hyOtaCqf611WZTOcAcJyjBD5BybPCwaXDsswZw7pL
	tEhBYEXV//VxWa4KKl7XrG7kfiGH3KFCCWXaJG6m/hpC5jETABpzMD+4CpiPYTpzlRkafP01ogB
	Mjvq51iaj5Wpdz/rqEpt4bzRIcx3ueuatK/n2LzPCyDkSaIZzUkzX8QV1vJMiWz8YmhL6CZi2pL
	Tidaaxu+Aw/H3hBwCYgc0SNjH/6uU/oH7IW3i2YW1TJ/Qj2sm/M21Y/cVjP1tt4FI3dVzV+Zlj6
	MdIJgp/MIgfvV0WIiip2J0RmbT36HiTSmZYZyhDE50SDgJraknf0TCULNRGU5zPtVFrzQVtdEhT
	EMkiy+BrHUI/0=
X-Received: by 2002:a05:6a00:6604:b0:8a0:8863:4427 with SMTP id d2e1a72fcca58-8f274dc8b42mr17440951b3a.3.1798455255688;
        Mon, 28 Dec 2026 02:54:15 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm20183086b3a.22.2026.12.28.02.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:15 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH 4/4] zloop: keep the zone error flag if the zone file size is invalid
Date: Mon, 28 Dec 2026 16:23:50 +0530
Message-ID: <20261228105350.45173-5-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261228105350.45173-1-namsingh419@gmail.com>
References: <20261228105350.45173-1-namsingh419@gmail.com>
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

After a failed write, ZLOOP_ZONE_SEQ_ERROR is set so that the next
operation on the zone updates the write pointer from the zone file size.
The callers of zloop_update_seq_zone() clear the flag before the call. If
the file is too large, or its size is not aligned to the block size, the
function returns an error without setting the flag again. The next
operations then use the stale write pointer.

This was found by code inspection. It needs a zone file with an invalid
size, which was set by hand for the test: after a write that failed because
the file system was full, the zone file was truncated to 5000 bytes. Then
only the first zone report failed:

  # blkzone report -c 1 /dev/zloop0
  blkzone: /dev/zloop0: BLKREPORTZONE ioctl failed: Invalid argument
  # blkzone report -c 1 /dev/zloop0
    start: 0x000000000, len 0x002000, cap 0x002000, wptr 0x000c00 ...

Set the flag again in these cases, as is already done if getting the file
size fails. Until the zone is reset or finished, or the file is repaired,
operations on the zone now fail, and so do zone reports that include it.

zloop_rw() still clears the flag before it takes the zone lock, so a
request that runs at the same time as the update can use the old write
pointer. This patch does not change that.

The bug was found, and the fix written and tested, with the help of an AI
coding assistant (Claude Code).

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
 drivers/block/zloop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index afd16846f..8d8470f8a 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -412,12 +412,14 @@ static int zloop_update_seq_zone(struct zloop_device *zlo, unsigned int zone_no)
 	if (file_sectors > zlo->zone_capacity) {
 		pr_err("zloop%u: Zone %u file too large (%llu sectors > %llu)\n",
 		       zlo->id, zone_no, file_sectors, zlo->zone_capacity);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
 	if (!IS_ALIGNED(stat.size, zlo->block_size)) {
 		pr_err("zloop%u: Zone %u file size (%llu) not aligned to block size %u\n",
 		       zlo->id, zone_no, stat.size, zlo->block_size);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
-- 
2.43.0

