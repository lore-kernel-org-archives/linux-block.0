Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236409;
	b=gu0m/VxMoXSfGATzOqW7z9ouUR9nInYe0U7Z46uE4mkRNSa4vT3Jm/e81AzaSXoW48Uy
	 lMBr2a1Si3c6Ih5rLfzErMqoPlYfaE09I+sOOGY9zLL5Fs0wTo3HQJHqG4cFAGRnoAxzf
	 X5x8xl2r7xzPpHQgtjXxGQzaxa0uaT+zr9pl99bFStVHgc0/7oVaMGMmKOW2659Mqi5Bo
	 4NDuQgiZP1Uhc++69ZO0215xzj6PoERd8t+pzAVqZlguu5P7w7VZRWVKkrNt7wzU4A9f3
	 Q6pvi5422CSvKX6gunuoqWyxkFS1rnbk47ijmgI4NN3jT/bjx/w+DaIuVesACKxMYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=36MY6tN9IwI1XoWeP/lsxVZJzVkXQAlwDimyK9GBtG8=;
	b=m2zGBqK9++H/2AmtVSmYn9u6N9pet1SWPMXLwjQPrXnbnRJoG+fDEj2+peDpOSkIHWqO
	 xrpJ/QO1Nf4geXEiuffOSo8VcDnLCmq9im/u+kqfZm0InxeGlmkrpIZmg1WhkIZALBwI9
	 HN+32VrelNEwp5+ttuq18r0HQkTzhcbhnfD61Tp4U+wuQ7Z/zV1nMGOeTYekypvEa16WS
	 u6LbF1CVuEz+vZ0+Y+MNpT4/mb74SnCcYVAz7C5ssUeyqb0cmJWN+pyvdzA1rJm1Zmm2+
	 fImHg3lCtIsmxSCaNSeqD/0BHFDWCSpByd4WjrsPevqBf5yiNibAG6YpaK7vnOiGWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8AVeVzI;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68367606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 08:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8AVeVzI
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so1109663eec.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 00:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236408; x=1797841208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=36MY6tN9IwI1XoWeP/lsxVZJzVkXQAlwDimyK9GBtG8=;
        b=w8AVeVzIRuhAV1/5Yg1zexgA6l7mPmcT5kFg5Z0X+08kfdIdOp3BMyTDO2sd6MFWaG
         MTdANGFKp2RA+K1Vg6MRn8cePi1UdSWA/ynp9EHl9XQKvK64E1vroBZl9cFLWSucb0md
         bcHOHVMy5ysx98410vcWOKh/fSxoLK2gvzgkzviBb+aCv4B2uPDvK7CVVwk0/yCsDdLu
         uS0/DBO8Ytzw2yycWh8VnUcDJzQvrZpwDCRfYMq+DuJqyoJG1wdAqtl7urVzPWogQcM0
         N00M9I0gy0/q2i3AnO3a6iEdtpnjxAgT0YpalzQsBHt2I7GN3KKSTAmHPxVIjkA/+2Is
         tKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236408; x=1797841208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36MY6tN9IwI1XoWeP/lsxVZJzVkXQAlwDimyK9GBtG8=;
        b=mRm3izVlJkscIYmLRIslJs0FG0jLRpiRLwYFuvgu+ER5t/MHDHrleJWUrRKkirDxtE
         KB3Lmv/JbH+3FL5gTKgqAZU3B29Mtprsn2znNprXKt1VSI0AuzKQF6JRNYKj9S3upXqN
         rZgDrdfahLN2BKHiELSHuX403An4kfoP6NYx2U6p1e6H6c+dj44ZRd4rLDp02+1L9hg4
         ftzV+69OFidKH+rk4eSZwzdTyx+CdCBBYY0lzSjfqHx+OMESvE7gEi8suvGsG/AJqUFA
         Ep+MvRlf349y5UZ3z6tM1RhTv2tS81mTUYWkUBpUSQfkuJB8alTCB59vsatZD9JmOMPo
         SPYQ==
X-Forwarded-Encrypted: i=1; AL+hErFHQc+6QOnkBqPE7vJJ5VzmvCZgn+lUGUlSQVLnBCSfJ2NZypd0qyjuFMbjxYUQSfcwaHUwcJlbUhVFBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z86jLNDCgk7PekZ4E9YA2dN97sLK8638LbvglXEeOFAmFZW3QKa
	xvxYknVdjF6NTfqxm+U2bbY0OdEY2LfZ3Cjytd1AKuUJWgJ19rSPonvy
X-Gm-Gg: AZFdTZcBD/83kWQNNXj4CTN+Nl7KOerA1PU8m/sargQuFyvPBlCft67jUbXmXiudgQB
	aSrENW022ZZRMY0MiIo1awwDAiGgm0dfrCfa4nqmBEEx/tiKGwvf3QbIxc9Svk51EpplV5DBvFg
	yBA9sj1pf6yen6qK0E86yK5vsihALcTaaNN3b0AQClsLxo4GkwseeUMEz7z3OfcXW56o/UAXVoW
	PW+GVhgFJkUEO6GUXQ1rjqnZMeoswZuCSWSZHoah4qlAQySdogFtNCpMY+gcDbCyy+zJvt7Q+DK
	LAWzsZaDREaRTOuLgoRx/NZ/oNx7WSEznnOjgDCR8A78WTbTGnhJvdThVVA9ELqMRkdl6iCsQP5
	L36LN1MX48zN8mbuxfsAsmx8u7C3UFLjy1WeVQ7n3HwdyemZZYEIJUoOArOQzvC3/bcE3kXNIxZ
	duDKB9GLAgXeCLEbutK3dkBWKAwuL1BeiiOng2LJcQtLXkxOYmTNeEX1hL+hIT2yZPmr4AKX5Yl
	v/yFOsU8ub9hfhKyOaKb5iBfrCcPbUBy5PDyN9QvKTtVGuFR49kFCVvS+EileasgmoWS5w76R62
	Pgsy1zw5gLLXSnyL0c3LzmWSO6Tjj+ZoVD6lVvfRJw==
X-Received: by 2002:a05:7301:1e8a:b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389f6393ca0mr6993575eec.6.1797236408253;
        Mon, 14 Dec 2026 00:20:08 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm43349397eec.18.2026.12.14.00.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:07 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v3 0/2] null_blk: fix zone resource accounting with zone limits
Date: Mon, 14 Dec 2026 16:20:00 +0800
Message-ID: <20261214082002.2819302-1-flashhhhha@gmail.com>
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

When zone_max_open or zone_max_active is set, null_blk counts the
implicitly open, explicitly open and closed zones of a zoned device. These
patches fix two ways in which the counters stop matching the zone
conditions. Once they do, writes to empty zones can keep failing with
BLK_STS_ZONE_ACTIVE_RESOURCE until the device is removed.

Patch 1 resets the counters when the device is powered on again.

Patch 2 fixes a race in the implicit closing of zones:
null_close_imp_open_zone() changes the condition of a zone without
holding that zone's lock. It now tries to lock the zone it closes and
skips the zones it cannot lock. If no implicitly open zone can be closed,
the command now fails with BLK_STS_ZONE_OPEN_RESOURCE instead of
exceeding the open zone limit, so patch 2 should not be applied without
patch 1.

Changes in v3:
- Patch 2: renamed null_trylock_other_zone() and null_unlock_other_zone()
  to null_trylock_imp_open_zone() and null_unlock_imp_open_zone(). Their
  comment now says that they must be used only in
  null_close_imp_open_zone(), and that a zone locked with
  null_trylock_imp_open_zone() must be unlocked with
  null_unlock_imp_open_zone() (Damien). No functional change: the code
  generated for zoned.c is the same as with v2 (gcc 13, x86_64).
- Patch 2: added Damien's Reviewed-by.

Changes in v2:
- Patch 2: as suggested by Damien, try to lock the zone to close in
  null_close_imp_open_zone() and fail the command if no implicitly open
  zone can be closed, instead of unlocking the zone of the command and
  retrying. Zones that cannot be locked are skipped rather than failing
  on the first one, since reads also lock zones. The zone of the command
  is skipped as it is already locked. spin_trylock() is used instead of
  spin_trylock_irq(), as interrupts are already disabled by the lock of
  the zone of the command.
- Patch 1: added Reviewed-by tags.
- Rebased on block for-next.

v2: https://lore.kernel.org/linux-block/20261211112545.962922-1-flashhhhha@gmail.com/
v1: https://lore.kernel.org/linux-block/20261209112945.125012-1-flashhhhha@gmail.com/

The following tests were run with v2 on block for-next (88c23284f79),
x86_64 QEMU with 4 vCPUs, KCSAN and PROVE_LOCKING, for both
memory_backed=0 and memory_backed=1. The devices have 8 zones of 1 MiB,
2 of them conventional:

- Power cycle (zone_max_open=1, zone_max_active=2): write zones 2 and 3,
  power off and on, write zones 2 and 3 again. Without the patches, both
  writes fail with -EOVERFLOW. With the patches, both succeed.

- Race (zone_max_open=1, zone_max_active=2, 20 s): one thread resets
  zone 2 and writes 4 KiB and then the rest of the zone, while another
  resets zone 3 and writes 4 KiB to it, implicitly closing zone 2. Then
  all zones are reset and zones 2 and 3 are written again.
  - Without the patches: during the run, 8902 (memory_backed=1) and
    142152 (memory_backed=0) writes fail with -EOVERFLOW. After the
    reset, the write to zone 3 still fails with -EOVERFLOW.
  - With the patches: no write fails with -EOVERFLOW, and after the
    reset zone 2 is CLOSED and zone 3 implicitly open, as expected.
    Writes that need to close the other zone while it is being written
    now fail with -ETOOMANYREFS: 7877 of 9628 writes with
    memory_backed=1 and 3829 of 298867 with memory_backed=0 (none with
    v1, which waited for the lock of the other zone).
  The same test with a third thread opening and closing zone 5 also
  passes with the patches.

- Random (zone_max_open=2, zone_max_active=4, 20 s): 6 threads issue
  random writes, resets, opens, closes and finishes to the 6 sequential
  zones. Then all zones are reset and 4 zones are written. Without the
  patches, the writes to the third and fourth zones fail with
  -EOVERFLOW. With the patches, they succeed.

- Single-threaded checks of implicit zone close from writes and from
  open and finish commands, and of the open limit with an explicitly
  open zone. These give the same results with and without the patches.

- KCSAN, 60 s of a similar race with no active limit (memory_backed=1),
  followed by the race and random tests for 60 s each: without the
  patches, KCSAN reports the race on zone->cond in
  null_close_imp_open_zone(). With the patches, it does not. In all the
  runs, the only null_blk report left is for the read of zone->cond for
  trace_nullb_zone_op() at the top of null_zone_write(), which is done
  before locking the zone and is not changed by this series.

- With a debug check, not part of this series, that compares the
  counters with the zone conditions when the zones are freed, every
  power cycle, race and random test shows a mismatch without the
  patches, and none with them.

- !SMP with DEBUG_SPINLOCK and PROVE_LOCKING, without KCSAN: the power
  cycle, race, random and single-threaded tests pass. Without skipping
  the zone of the command, spin_trylock() on it triggers "BUG: spinlock
  trylock failure on UP".

No lockdep reports.

Yingjie Wang (2):
  null_blk: reset zone resource counters before device setup
  null_blk: lock zones before closing them implicitly

 drivers/block/null_blk/zoned.c | 63 +++++++++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 8 deletions(-)


base-commit: 88c23284f798947e5e8f3e7cbde930394a63c8e4
-- 
2.43.0

