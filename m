Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941516;
	b=sfK7oD0pfn52/Oexc7D3MqTZkVMQtoTqJSxuu4LYnuhwkrluGgjXFeU3yyhhqlEP8zrQ
	 QflxrNYI4+0yk1T4fNTMOcUWzKcdJMZvFmCUebnLczQs7I+nmO59MvJEHr3ga5uvTM8UY
	 sPkgrUDuENCN9kXtySpkeClONhMn64lZmbGoEesHdCnfdW2bvY6i5Se+WR0oG4b4O38i9
	 bDT5d7VfV3JuZymYcaPtgUQ9gIUBn6ANVYxvXwmPGksSqfYGeSN7rOxHFixLUj56wdRtx
	 HI5ipFLhaNlzDGY+9Ux80jsPBktQ1yyeMnzuJ9tQ5gvfYqLmQ6Fa5FFrgvuq3dh7Nyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
	b=zKBorpE8dxcztvRbVjJgsSYXJ7yGZ9FRiq3JYb5f1naFKkl6odncRvHDtgNGu3jszyPs
	 2f6ETR5qKxkBQGfVh5FwTwjnVEsMuwnCFr7mYmgQoUaJiaGvK0QFE92KA6ZCWFjG5hYSB
	 I6QEprhFuay2k6FQsjgQHdUudD4V2sJNlXdPaKvapztDjHiIWfH12wGyBxCJ/456/1C3W
	 OBJBjyGMjtwkd5huYpgBloBuh02cvak+UObH2Xr3L1MCA/YnF04XlESry/198ZP+unGPI
	 wXJa/uAH2bhbuRzynGM81ujiDVIoCXxqtyoeQwQUgdLfi77QTFDuWmQHrUmjGHkszcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A46E606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 12:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A46E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so500608b3a.3
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 04:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941515; x=1798546315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=o5LakoMn+w8eCDcLE0Ldhv0WsMsK9rV7/8EYUwF7ZlT8LmToFz421f3XOzPsK/ZaCR
         UeFNSHSj7XIUKFfJXrIJH7lmOYbf7SLLoBbr9ZwR/Se4MPBmXBJjGu4lyQENBTcMnG8Y
         KFiwrjdyuoH+sHYHQr+Gru4a759Zkl3ElXPRRjY55Xj7nPlRiim+mrIzPSnZk/12+aDa
         c1bHw19VmbkFeB2iFFNwwnIGGjkOOOKThyNqlqjzDvlbEMhw0afDaqPlTsiP7NJl6LT8
         QqrF65NLxGi78oBv+6ZwvifyKqMkC/pQ7jFVQ/yeoiaEQKHt5MwC40co+xcFY70ImTW5
         xNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941515; x=1798546315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=hNgQjPi+5qi29cTwI3KCk9otbeX4w8bfImKXuZiNf/NLwzDSjfLunjZqU7Vm87+snz
         U4CEVOYBzp4O17hH7piLcQoBMCGhJBSkTKdDIu0e5PG1PpGr40LjEpNZnmEgJbNexDBY
         ESBqVB4oivUAlHHEJ+1474pV6TAXu9nlvF4YiImLzqwT2vYcurKkfo97N4CZKwqOzm3P
         s2YMus9jPupKlCVGh/xp88Ku+vf2QowhVCcZTJ+9mfEaai8uQardfmYA3ke4uyAgySFt
         6nZ8fjknXJCijGdP+MQxi2LxRX5lfrM5Sadv0E4Y1gMyKSme+PywmudmqD96vfVxtIWI
         b0pA==
X-Forwarded-Encrypted: i=1; AL+hErEX9/jYx+inDFl5j9Iqt2eTSGEbbeh3RUTFpCDJRxIRaNr1GSMaLN7AdXCS3Kp8tbeE40vlZD4wI20sOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfuK4FZ94sUUtoZvOH/6lbpV1dOfHGcGwvx61HkUsboJwEUb9
	qRKI88t1wmFRM0r6V0ozJFRO/kK2LYkUSKyFXP8dS9cG6LAIhaIr+aho
X-Gm-Gg: AZFdTZfT5qUVko4RjXuAE9jMv2U/d31ryVObVCs+Y9PhDruTZTtjd+Y+yeP3xQxyo1m
	3COE8qpMAIWsxUm1cAgpwok3T1x9X3etJfq4FvdtCO+xlYkLqC83/A/NuAQ06IY2Bp0zBJdvPNS
	gnPEF5P+JUAMy3ZmvylcbMYGcC7hD8Bme7vojjijt4RNpDSXhr9OYa5VjyJbCPqLeoo//UxW1Gl
	FDK6on2Bnc03jbsXaGRVJTJL13nCTTULyiPxDzY4dHQvXIeFKW/iXU+gEQIctW5LEQEjsNkD3dQ
	ER6vx5i4IvZxhNGR4pQUag8xQ9xxE/wCQKVcDpdkWOK+f6aTNAd95tbfcmGhfnNO7QwZwD/WDdZ
	bp368X+sgX1DHSAHoyc7Iuq2AlX2J2nqEf/ZnpimMgtMQ2joLwXaAZXthtxvlV/luNT0EodJQNN
	IGLRTjgxkoE5Tvgm31mmVow3gRGNzlwAGGPr5/pbRPcB+dZsfrDLSWswcQajKi4Pex9+wX4Z0ir
	IG8WG4rXhmHkOx9YmV1gVkIA5sizFcnHqMy0hsk2iZCtcejXOsznTabdFC8iI81g1Hwc9qpu8UW
	Z6k+XqKdFaSWI+53BCXmksPa6ObKTWVPM/kisrqvK2ikLjM6Wo084vxs2pLVdeMf9+NBQeUKop2
	NoUYCTpCNVLEOysk5nV0z
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr1662521b3a.19.1797941515170;
        Tue, 22 Dec 2026 04:11:55 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:54 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:44 +0800
Message-ID: <20261222121146.209419-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This RFC series prevents hibernation from selecting non-persistent
block devices such as zram and brd as the hibernation image target. It
is based on akpm/mm-new (14b95caa9960).

Currently, find_first_swap() and __find_hibernation_swap_type() accept
any active swap area with a non-NULL sis->bdev. If a RAM-backed block
device such as zram is active before a persistent swap device (or is the
only active swap device), hibernation writes the snapshot image into
RAM. The write can fail under memory pressure, or finish and lose the
image after power off.

- Patch 1 adds BLK_FEAT_NON_PERSISTENT and bdev_non_persistent() in the
  block layer, inherits it across stacked devices, and sets it on zram,
  brd, and null_blk.
- Patch 2 skips bdev_non_persistent() swap areas in find_first_swap()
  and __find_hibernation_swap_type(). Active zram swap devices remain
  usable as normal swap while hibernation targets a persistent swap
  device.

Tested in QEMU with zram, brd, and virtio-blk (/dev/vda):
- zram only: automatic test_resume and SNAPSHOT_SET_SWAP_AREA both fail
  cleanly with -ENODEV.
- zram before /dev/vda: automatic test_resume skips zram0 (zram0 mm_stat
  unchanged) and writes/restores the image on /dev/vda.
- zram before /dev/vda: SNAPSHOT_SET_SWAP_AREA on /dev/vda succeeds.
- brd (/dev/ram0) only: automatic test_resume fails cleanly with
  -ENODEV.

Feedback is especially welcome on:
1. Whether BLK_FEAT_NON_PERSISTENT is the right block-layer abstraction
   for devices that lose data across power loss.
2. Whether explicit resume=/SNAPSHOT_SET_SWAP_AREA selection should also
   reject non-persistent devices, or only automatic find_first_swap()
   should skip them (e.g., for test_resume).

Jianyue Wu (2):
  block: add BLK_FEAT_NON_PERSISTENT feature flag
  mm/swap: skip non-persistent block devices for hibernation

 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 mm/swapfile.c                 |  6 ++++--
 5 files changed, 18 insertions(+), 5 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.43.0

