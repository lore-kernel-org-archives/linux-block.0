Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555366;
	b=OHm0XXWdIPV+B9zZlmNae3sdIKo+Y7g3vyGbxlTl50acTN1E32kpjxFxTmvWL8byW7R0
	 NReje5Gzmlsv+DjLdrfc9g1nOOUUQSNVx5lY3AhaT4A8K0peHsJ48yqOHvsfYqsavq/pI
	 rH3jRI8u795K7e1lHsGcQM1DxLhW+TFycCj3jPlfcRjJnD8qZ863XyfD6gvSzbijJIfEd
	 0MY7XLIqmDVMkNxSdu3R4c9Atwy/urggfSE1MbIoGmZpCFKh3jNts4Hk/O9uoYyLHiNyI
	 709QmyRndRLXBDDy9latuCVCl6kusWfn5R29Q61HOuJJG6re5Vze1efN/qMKk/wN5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O1ZdgFg4hSzGcI+G1c5adjPvd87cqSkh2AxDRUnbYvo=;
	b=RqNoWc1ClpiZFGoOQwIawNJ12ZIQF/QoKzTmR7SnIPgcu5KLod+e2JjkeRBytwYUoAku
	 SnfZKfxs0km2XCqiZuYD2PWXB3hw6SQTG432nHeQ7nwBb7fczj0HIu6/7/5mM1k8zl8gq
	 TbBh6TZk+b8k1J5ETYKZ2qjBTktVBc7Glq08z7+CO3Wnh7sK6jcwbVJ989trBiSUEtO5C
	 JYbHGCnhrXtLgfbB5mzkz9sd5uMjbGCMKztsSmRSuDWutqLyU8d0kDLWsIgFhNRpSSymX
	 l/4qfzIoXLbCK2ZxSwih6rv1TD4af8YvpYHg9qj5S1rqtJDdr44KEhurRkvCczA7lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1Y2VAjt;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC22A606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC22A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1Y2VAjt
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b53c453402so849279a91.3
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 06:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555365; x=1799160165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1ZdgFg4hSzGcI+G1c5adjPvd87cqSkh2AxDRUnbYvo=;
        b=J1Y2VAjtqpUYc77syGnqnyMY//J+12Bhv8BEsVMichjqg9Q9LEvIsR93keqLudYRN7
         OIr1SRLxX6I+oAKdoIu6GmjjZFiPvfMgnpjgr6KI8DqxoltfZ8CaJyaeIs0he+I0rN6w
         RY0ZXQthdJeMXCV4grLRl+BWQS6RZ8oQMQcGg8hAlSbNdyfM52+rbuC2YTShzFBuZTXx
         kB9UMW4Cg+t9PRxzShAb1CDpxSuOFLnaSm0yG/58lqvoLOc2Cm2sreY8halxAVPPhUXw
         3x8j5RHqAhIo2ibvtc3Q+VqP3TniuEJNFIN3dihfSaoX6g/uEBP9ircvmpXvFFYZ2Uhq
         gvXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555365; x=1799160165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1ZdgFg4hSzGcI+G1c5adjPvd87cqSkh2AxDRUnbYvo=;
        b=dZu+OFw7pGRK15vJZAeimyX7TZeVKhE5IwrcwcGp5tmt8bcMseIpqF0Ui9y0Tmg5cK
         ZbWJmgU0DsRl70t2Ll1RIiHdCTHzoXHt4n8+sRg9LQ6y9DbQdjexHjWwZHzWbb8cg5ik
         +caqHQJ0dlkTVrWuo7OVs6segsXgPGmMS1b0aMAtJFW/KlqT1ny4ucr89lx66rAhvYDl
         SzI5B7UeXWqjROgnXPGAsNh+t9bj5CXhip+mTYxzKD2Nwe4OzQvRk8m4k9sZLolCKP+L
         jo47nThz7ZRo2pe8+EtiWlt4vqgSEe3T7NS49+M6Bls+wy7TDIHyKg8OcHlTxFdfXVL3
         9GkQ==
X-Forwarded-Encrypted: i=1; AL+hErGMfMmERwDWt2l1/KYAEfSf7gORJukbpj43+4JbJVX+jyS5ncpplORzG1o8G0qsf94pMK3sRSvogjoSeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0XXEkhF/VvbHr8g60YAI4x6VxyxqeyuGZHdEIq4hNLbVIyDx/
	Lwp5dVHgVHkjf440e8Ye8zzeta7GGlIhX1qKCEIJ6gDWywwBKwCTcQMu
X-Gm-Gg: AZFdTZdHdcMPOeu9pD5ah2L6oKPAuDfE6iVT/ZnFqyBCscRq8cly9k7tbkX8Xga3Y9N
	mXQ+IdvaRSmjIg/PxtsGvcYgwfwLF1Xdv90ltuLbtIzveru6Hhmy51ICyXw2NNWx1nz1kDonW+F
	JyCBMUE+HPHtS0jip1+KpMs77hHMg0eqK651rVVWA0E8i0Y0ox87VzGPY4Buz2j7/3f9UMiAk1h
	a5wfcCU6z+3DwoIgkOHwJfvs9ADnVBwwml3IVSbTZiQkOAYpnl+WDRKD90v88nba4Iay0+9K3Wj
	ntCxPCOgDvJue5DCP1JqQcCC47mKbCQKnLvl+JFKPjI7kIUmEW3k7Q0cHgH3CAaG4yksyr22w2y
	/eMzSKR2tSA3vieu5Qug/jcAW9ha4XCCe0qjfGLfMYm1v2dTN/Rpdc2rxiIzKRsFAyvzPH+9M19
	rx/kp9x3g1luazZtcJpnNwgXhXe1NHkyg95s8jYg+yn4e1ixBivmGVnF/qgExrWoEopzGZMDToD
	Xl/QhxmfZixt5e/wbV2BMi7ujGpLgD+aZ4QtgDVXQkEDK1xib3TC6pGJvjo4BV60yWU7cPoJK8n
	MpC69GT7BxjH0pIjlnC0p95nf6Z6IxVzQdn16tOxVvrXeXynFQ+omXbBgvLjCGomq8X2rTpB6Fs
	O+da55pb0NDgmSYVLmXIQgQO38VZwaJMUx2yeiX4oirUipLfHCPEn9hbcyVg6FsXugvkOM+gX+J
	ZQAI4kLhsao+k=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr32164437a91.1.1798555364876;
        Tue, 29 Dec 2026 06:42:44 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27478331a91.3.2026.12.29.06.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:42:44 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v2 0/4] zloop: fix write cache emulation, zone accounting and error handling
Date: Tue, 29 Dec 2026 20:12:24 +0530
Message-ID: <20261229144228.43177-1-namsingh419@gmail.com>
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

Patch 2 removes the restore of a gfp mask that was never saved.

Patch 3 fixes a race in the accounting of open zones, used with the
max_open_zones option. It corrupts the list of open zones.

Patch 4 keeps the zone error flag if the zone file has an invalid size, so
that not only the first operation on the zone fails.

Changes in v2:
- Patch 1: A zone finish is not undone anymore (Damien).
- Patch 2: Add the Reviewed-by tag.
- Patch 3: Without a limit, do not take the lock and do not track the open
  zones (Damien). I did not use the proposed trylock, the reason is in the
  notes of the patch. The bug can be reproduced without a delay.
- Remove the lines about the AI assistant from the patches (Damien, Jens),
  and keep them in the cover letter only.

v1: https://lore.kernel.org/linux-block/20261228105350.45173-1-namsingh419@gmail.com/

How this version was tested, in a virtual machine with 4 CPUs, with KASAN,
lockdep and CONFIG_DEBUG_LIST enabled:

- Patch 1: zone files on tmpfs and ext4. Unflushed data is dropped, flushed
  data and finished zones are kept.
- Patch 3: 3 and 8 threads that write to one zone each, with
  max_open_zones=2, 4 and no limit. Without the patch, the writes hang with
  3 threads and max_open_zones=2. With it, no write fails in any of these
  tests.
- Patch 4: the invalid file size was set by hand.
- blktests zbd/002 to zbd/006 pass with and without the series. zbd/001 and
  zbd/007 were not run.
- A new blktests test for patch 1 will be sent separately. It fails without
  the series and passes with it.

Patch 2 was tested for v1 and is unchanged. The series was not tested on real
hardware or with a file system on top of zloop.

An AI coding assistant (Claude Code) helped to find the bugs and to write the
fixes, the tests and the descriptions.

Naman Singh (4):
  zloop: fix the emulation of a volatile write cache
  zloop: do not clear the gfp mask of the zone files on removal
  zloop: check the zone condition under open_zones_lock
  zloop: keep the zone error flag if the zone file size is invalid

 drivers/block/zloop.c | 236 ++++++++++++++++++------------------------
 1 file changed, 99 insertions(+), 137 deletions(-)

base-commit: 8671fbc7b872f0f1c7d3c450b58a0fd61b6c427c
