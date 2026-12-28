Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455247;
	b=xPJkvCjs82YnvIS/hQ3hedI0sUupRHoRPtZt5q4QX8f0oBCgN/5tey1r0ZM/KAkDcKpP
	 kVRVRu3XiHcOM519Ga+fAu54U+a/LUN4m3rdOeVP1lZEbPuNtjhMsNogGFfSZAA5T9ta4
	 EId4W6KMeUUqXsE9cufHwI0LgGKdP3GtqQL6u1cOdGN2Jg0cf3Q/7mxTNdIbzrLlboFiQ
	 5tg2rjnF/ioFfHykPT+psVGCbbJR7iPuR7Eji5sMkG9rwL4gMri0tkyoWO6JRMd9ke7VK
	 uq0/s+Bou0NKsgV/Avx2PA+PtWjf3ka35DddlKN9VdL7qSXgbggApP/FFL2qU9/S8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sOi6G7eCtZJGhE6HmHNCSN1TbOZtZdd4LU1T5yBhKe4=;
	b=3FT45HLpxEu9yy91O9S4uMrdKD8vIxGllId4P++2iOi59CEIc1WgKEQiGAtzCrboVo/0
	 7KXHHTDwuT9sR9vL9BWx4SzL18jx3efblynPoEn29CWHK8vCdFGztQwUNLnl8J6YCsC38
	 /cRKeBiXUgyH4PGHlKqhKST2OAKUG0WDk64M7iRTbU0mya0esh+WVr6Fr/pUzVJTs1ykS
	 uG63epXvyHhcZdSft6r+nRR+i8eU4qchNvgY/1KdXVtt1Cl6l2j4s62g7Vjwgo8Z6JliO
	 lG4ihyRMye7bsudCpS+ZBusVYPPxR2mG2F/o4bY50yo28zNsV71kDBqJoB1BLv/WaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/nGD/Kr";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85BF606A68C
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85BF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/nGD/Kr
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f24b5503e2so350195b3a.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455246; x=1799060046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOi6G7eCtZJGhE6HmHNCSN1TbOZtZdd4LU1T5yBhKe4=;
        b=v/nGD/KrBXgIzlRyH2LkoEdfrhXngmJ8eQznfb3I05urk0WCokPNxNWcDD0ru1VLi3
         tR/DBzzrTQevAK/oEkqiERW1N+b+eFCuoTDjxfphEpSPyVh/Qiq6ULJapTs5pW0BF411
         oAtK3rJ4dYhJ+iw3G+WToZS7tVkjRQl5V4npbAg0GtjsBhh+OwiS/WGGFtT/ufIG0LTp
         EZg5K2wzPPitNNKBZ0ckXiIYYHNe1eWgyUsMxmaLI/lFYr1aAUHrzhsyvd3rSb5UxD1q
         UJA2QADs9vO56Ob+lur9iwJCblaTH3vA0vPFrZlr+b4Na84qHYj7ontheb9/n1SgE8Gk
         cWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455246; x=1799060046;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOi6G7eCtZJGhE6HmHNCSN1TbOZtZdd4LU1T5yBhKe4=;
        b=ppqNg28F7pRqP8L6Qwg2qWI0Ht0mmusknJtx+Xk2vu9sBaZHa1WIT78i/cebt6qIrV
         YYtpcDNV+s9cBxDaPZAxa3GoxuO94D8Nq0yLRqQn4ond3Ti8blyitX89Nn2ukQtmQZyy
         sJOrBd/DQjUCAmuLSr9RO5ETPR7sHox5ETkNMIFH7R43ZI7DM9hS9qZ0b4xIadF99ZkC
         4OhFW+xzefi372KTT1EpSUjlG2y9qbRqlu5x2juSGyKmJwphnGydVv1SewwJm5pHQ3HC
         tmEREhpNvrLX+u6KeKzZ4ON/T29me9v8uKrm3U21fQIFHUArgGwU2ayhVWJGT0JIVrKp
         Pt+g==
X-Forwarded-Encrypted: i=1; AL+hErGN8tdsbmRicrBV2xVoXh4Er/1zxl75ydqn/eeGIWjBFnGecVGGKd7spKDEeZ4fkmA6WwFq+a2ASa/oEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsF2zkuD5ncFTtcpviEbv2mzj3wHH0QWZOGTXItiDJD9LfRQv
	P43i5BZDVRgMq5BUnBhCVtpnejiIww+LsEXidx6cj2dY0ukq909cKvgY
X-Gm-Gg: AZFdTZeaewSR5k7FsYQahhA/8gXR3/Zw1QUWyQREKGcafV6noSzSBxQo87vOuw2rB+G
	baHyWZ/wLAwYJZ191QdTThs0rVvvGtrelhRTfFLAFPRSGDgYDcI79Fm/ZwVSQzittt+7tXAb9eP
	DsTdzQZmxIxqCpg4AARHi/K3hyVqiBKju5y4NjoZ9P/DLamCi/i730FKvZXSvTSRPQbMHKrum8f
	n929i3Z7rYj2UG0HJcNFk7fr/4hdCaai8tsVRNIho697qpSVdErEHVW8HrMQg55hGkA3B8ZkdeG
	jYo/ZeAkAqB70gyZyVQeCplb3NxirlbXyd6gE7Mby82aVfAxnF9iJaX5HKumfbvm7Iq3S6fO7/P
	GI6uOz6LDHFVzR/n+U622PYRHg3daSvvrhtAhPHi3kLrayvy97UUuVbi9XQvJ0yGtrw8iXahBdy
	9DKoiC4MqgtQeveSxQc23fcT5LtJqonuikg4EczP5ahHudqXnsV2IRfHtIDPVd+O7IkjROyls47
	zRRzT7B1XRDb9cZT0ag7p1hR1Ytzn+sbjqcjdTsoj+LI1hIUXKZeSRYirt6c+hAPP1lkpUIuo08
	ZP4YAYMeSKP9fakrzPs3Mk40DHyjgajCnkGp6h61wPTt8rKGqiaPgWTT5lbA4zL7tqmWZ7gt4Du
	dVK+puOxqOK8WzxEuMmiceWSMqDOvlDsa6ahHv/WBzPU53FHU+x1wizqGzAOcS2DWdQZZlmxTS0
	tjvEttWohIF5Y=
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr25178267b3a.3.1798455245852;
        Mon, 28 Dec 2026 02:54:05 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm20183086b3a.22.2026.12.28.02.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:05 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH 0/4] zloop: fix write cache emulation, zone accounting and error handling
Date: Mon, 28 Dec 2026 16:23:46 +0530
Message-ID: <20261228105350.45173-1-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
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

This series fixes four bugs in the zoned loop driver.

Patch 1 fixes discard_write_cache. Today, data that was never flushed can
survive the removal of the device, and data that was already there when the
device was added can be dropped. The patch stores the flushed size of each
zone in memory instead of in an extended attribute.

Patch 2 removes the restore of a gfp mask that was never saved. After
removing a device, the page cache mappings of its zone files are left
with a gfp mask of 0.

Patch 3 fixes a race in the accounting of open zones, used with the
max_open_zones option.

Patch 4 keeps the zone error flag if the zone file has an invalid size, so
that not only the first operation on the zone fails.

How this was tested, all with user mode Linux on x86_64, with KASAN and
lockdep enabled:

- For each patch, the bug was reproduced without it and is gone with it,
  with these limits:
  - Patch 3: the first case only showed up with an added udelay(200). The
    second case was found by reading the code and not reproduced.
  - Patch 4: the invalid file size was set by hand.
- Patch 1 was tested with buffered and direct I/O to zone files on tmpfs,
  and with direct I/O on ext4.
- The tests of the blktests zbd group that can run on a zloop device
  (002 to 006) pass with and without the series. zbd/001 and zbd/007 were
  not run.
- A new blktests test for patch 1 will be sent separately. It fails
  without the patch and passes with it.

It was not tested on real hardware or with a file system on top of zloop.

The bugs were found by reading the driver with the help of an AI coding
assistant (Claude Code). It was also used to write the fixes, the tests
and the patch descriptions.

Naman Singh (4):
  zloop: fix the emulation of a volatile write cache
  zloop: do not clear the gfp mask of the zone files on removal
  zloop: check the zone condition under open_zones_lock
  zloop: keep the zone error flag if the zone file size is invalid

 drivers/block/zloop.c | 139 +++++++++++++++---------------------------
 1 file changed, 49 insertions(+), 90 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

