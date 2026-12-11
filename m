Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988351;
	b=MBJAS1hSOCEv4mp82lP09285mfb/1fRfsGnUHstAg+5bLwkSG9mk599Ij0Gycd2iMegm
	 UagVWIsquYYXcqSgDUMQ7xac5+OzpidGfUmG8lwU7KZSIYnUdNigMgAQ5E/06bBv4IkNp
	 NtZjX1iFTBVJkthlHQXBGV5aFQf41h5ua8e3fqp1bb8cCXd2LRi0/ttrWJaamBWhpOvO2
	 Fm38YaLZHR0ZvbBzdV+jMhfBSfS7y2pGxk1gvX/flqbEbmCo4035Kal7pYw11d5XVoPeA
	 p4QN2C0QSyYZ0a4Z93UoCP+9gWwdEzW2WA8TDVQzF9J0nfyn8kSCoZqXNNwafbKcUOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9ts792LwwEIbFgN0YCsOY0cj1Nz/XeJACVNf6YXq/I=;
	b=fefhgE2XxZgEEDHzHs/ztNm0Scjbwf0L9lxfWyua/u/A0Fl2t5cnXlexrM6dRunBu/O3
	 VuqerTHWQr/EGnCTM1TJHOqoLXT3i8THGXMslh3OMH43OJSYmgOyz9zzVpIiiJ54zrsDl
	 /1DtZVKWgkm40gLlDUToQs4Ad+QIZbEQM7mZXaLeNMVf67hl/s5IEnOMDlQuh6s+jlvZh
	 oj3ow6Eyi4zpXLR/OQ450ZXOxEOiJTdSwZuqFWMRDWZQAmS8f+/cvKydqoKNZOFMkMAlB
	 HmCXkcYgOqanhjzSchCRDfnd9qa3MDvKo+GnHEEJdinfAnNUaQy9/j0E57ftQBE9CaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ+I3mRl;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E6D606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 11:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ+I3mRl
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce13044ebbcso215710a12.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 03:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988350; x=1797593150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9ts792LwwEIbFgN0YCsOY0cj1Nz/XeJACVNf6YXq/I=;
        b=ZQ+I3mRlVjO9lXFUIRYUBmV/ObLmIRKkmwOXZVmardxKKzgOwOjCWnYyQDY2XS6HP4
         XufBXuAcG4alTpBzdK8fThpAGt1Hj1zIDlW/xMk3ZChpC9rYAQT47Wzn0m4QjeeSzqdR
         N3e0bRERCdv++7YUWfVU8yKa/HdC7g25Mk5QfbPhIJg9ul5o/P+67W4LYzSB0fAQteDz
         PAR/bX0BB4HfnZBW0btMBwvyhI7nCKcXTWtFBe+MA1R26ArE2ZI9DLrKsRXzY7R0X0Ao
         RnvSj0oRx9ACV5D/m6uYH1XUrTY1xn3Kvnlt8Qox9Ds3K6FFTdbpDpaTGDi94oDBZGtZ
         Ec+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988350; x=1797593150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9ts792LwwEIbFgN0YCsOY0cj1Nz/XeJACVNf6YXq/I=;
        b=N/pxb6fS0Um65XwhrIoHKMJpgKWUbiP0SAsNL7ylpKql+/1kf8ix13YV8TgEUs9oCN
         M9TwYY2tVgL7QeRGx8Fwmq0U+9CEMHozvpefRn+e2yzuIFDK5IpokKRTJdhebnqqbPoS
         yMBHOuzUjUTzrU11+Tehi4Pn+Y3RmfaL57FSCxadvoIoLiyx+2DxsjaEfFINyZr5Jd6H
         V8GgNUrTJsIocZl53PgdHt7wIco3d+SSkCX8SfiNIYvEsSPb05B8NEl5Gpc9B6yG19I+
         vrmyYTyulecpPR4QHL55SOaqyK5kBabaU+WkDvKJdHipWhnzINljy0x4GG3YnFRNBOyu
         HwAQ==
X-Forwarded-Encrypted: i=1; AL+hErGetqGCW3gQGvX7n0ZMAlpSB4geZLxg4SIYvT/Qv3lBHghZ+pQeM7W4f/eNgfl81oYoT1vOE+ZdUiW4RQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/CB8uJSuHq3CtOVi5cTq7CJCgg6Q5Pac9l1DIp3OTMEmLzEQpD
	3KmCV8qcKtTI+3XVg7008pljcPTZCXJSfgfgdB4ymeobDlzZYj0+MJbETnzqwI6pBfM+eQ==
X-Gm-Gg: AZFdTZfKZfO0+nY0LhJt3fvRIvsxzzrgtziO7Ju45ES9HSQTCND7JHvXK0FgpmwEKCt
	B6oP6Fm9pqQx+O2v46GdmTaL1VOH7RWAs4T8kaB/0H4QeEfpNuDj3kSVo0hefIfLe0K9pUnGpAi
	8ro9I1sch1jAaqV0/y6e6OBEMjYAr7As9Aug29uJkbzIo24QNRZgvafVsoF4T01mh4vcoiJ6OYl
	zAUd7PUU8cl1izig2wFhNNLsqOKXBoFbB9YoHoqh0rqhMMM6rJw333CaAqCaivt2KYKphGsasOW
	8qb7lX17d1CqKvccbFFY2g04ohwy4P3m84ZU8Hw5wdXGuQU8vOdvl//Gh0e0dS27WgzLhEDST8C
	bVhdOoND1Qx8dce/rE+8/u7xlfCDKVWinUYh7339H9pJCSrbHNGX4BDT1bRJFjk5jjL8sGjzi6P
	B/UsNda7OBFs7locvETAOwb++cFnL/wfbS9nwKCgw1CuZr+gnGDW4UUUgA+S4vFcmbXFItiZ16D
	LE7bdsc6KxbcgNffqgZxqHTXIQaHuRSSMIkkRh3+g6esdTz+YibBsEttLPZE255hEx1H5bw2044
	QaSuc2mK4WHVLWMYBaNEcJDsbRkf/BbnatYE9CLU
X-Received: by 2002:a05:6a21:9190:b0:3fa:43b:3b8e with SMTP id adf61e73a8af0-41f32a95a75mr2714237637.57.1796988350265;
        Fri, 11 Dec 2026 03:25:50 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm1313031a12.12.2026.12.11.03.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:25:49 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v2 0/2] null_blk: fix zone resource accounting with zone limits
Date: Fri, 11 Dec 2026 19:25:43 +0800
Message-ID: <20261211112545.962922-1-flashhhhha@gmail.com>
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

v1: https://lore.kernel.org/linux-block/20261209112945.125012-1-flashhhhha@gmail.com/

Tested on block for-next (88c23284f79), x86_64 QEMU with 4 vCPUs,
KCSAN and PROVE_LOCKING, for both memory_backed=0 and memory_backed=1.
The devices have 8 zones of 1 MiB, 2 of them conventional:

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

 drivers/block/null_blk/zoned.c | 59 +++++++++++++++++++++++++++++-----
 1 file changed, 51 insertions(+), 8 deletions(-)


base-commit: 88c23284f798947e5e8f3e7cbde930394a63c8e4
-- 
2.43.0

