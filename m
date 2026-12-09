Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815798;
	b=ewurYA6L4mEtSbNHCC2rZnW41roq94Q9dve8CjuFjs0fg4DH9yDGmYS10gPPIjRPb/bF
	 cImN3ndCXxYI72UEppm9ksUGjVuwWtpXcUUlFr0JKIFFITagev7XIvGs+9o9+WEOGTnab
	 HrW5qCw3bqIzxt1fXp7hg0qG0mVSQbEy8HfdXSQUD+EI+4excHdEr24RjWuNQlckDCViz
	 5AxMmjOn1O2qRS3JXE8v2svRdJuZ4Q50L3KxSkrPliQWlI5FEsOH3rPpfZdT/BU1Xvb3N
	 jYAzrI+NQcEPhC2WQDhRzEZXvOV5RRdbK3XthJSj86VEkMZfrlGSMDPQ7HIKQ/IdMrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rUdMto5OKv9sLRkEzRZBHZdBsMcW/EkumzKStaISsGI=;
	b=VE/QE7j8m/zDrvwAoAP9aQmUYPi02hgjvIcQuIb/cFeFK6zZwaHoeW6TzRGU9vsE9lb6
	 tSdJyiOa7cDpmOx9WhymEcDZwAIFEMV+vd9tcH8Numg6gvezNK4UZaOQObyQjn8r0HpTO
	 41ykEsJmLOAJuTH9a4lpcGJ/hAW/5yfFkIRKd1TH2rMXApZcRGK8XvucXzQzGVFXA+OBn
	 8DhqeSKdde9Gw6eWBDjm2Aq4ckEw33uQasFVbRuGwm0u/5XVme/e4npf1pO+VWcDhCD3j
	 LQ/kg60x5gjJoPYAxQAeCeukbu3wcKazJ26qITPWG6rA5IsoAmjYaVuErWLe0wid/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pg/2gycd";
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BBD606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pg/2gycd
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce13044ebbcso185590a12.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815797; x=1797420597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUdMto5OKv9sLRkEzRZBHZdBsMcW/EkumzKStaISsGI=;
        b=Pg/2gycd6nzRnN551dGxWZc6dX63WZgXBpuzhQX+H0UdBvryyUtduE4Z/V8vzBlwUf
         EG2HXJyvh7MutajHa90EKOkArsEqKEHiuyfdSgh+LAKLjkbCoLLqUXBbyu1/bD9mxqZM
         +zvbkzKsdjv7UM1tS+WsNuWnmPD/ngkqEBdiw5DGGPFyrierTCpVF0iJIhH0xe80Btzf
         52ZUYK6dg8/G/HYyyKBzpaKOXMeM9JEwI+N0neTHxcVerhfp6WS5dsLHB5Z/JKza0F1K
         JxiXx5LWUeMkfpbKPPbd+MtCUCTsMIiYhzGg9ibC7c5NbIgtZtO+6y80hhZse9R0vIjD
         8qRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815797; x=1797420597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUdMto5OKv9sLRkEzRZBHZdBsMcW/EkumzKStaISsGI=;
        b=0mbwMB1DPEd4k09mVuKs8cIoShUy6lP8tgH9xxH9Jgp6Bur2f6am9a/m6aQtJMTPbf
         LjRmMNZdkEVhuKxRpZdRJ5ybwb90N47g+sIkWuTta0Zet6/A0T5lqwxFWM4a00LB3ELl
         /tahNzGHHTdLLntIaejwVCHy/0xnSxXiu5FBn5PdocZa1IPKY5y5HBapYlEJo+MrwoMc
         40Six+MpLEMkYb5dD1B/ly1rnHTFE+OHfT/+9AHQCwaidczFnBLslQg5X/TaD3Ws183x
         xuVYjiXtFcddLDHSUE/AFqLHKfCXeBZzGT2x3ZOCiMcIiUkgKyQ4OP7ykuyqf1Zqv9hb
         qBaQ==
X-Forwarded-Encrypted: i=1; AL+hErHRIlT0CkRlNTjX1SenXc4Py4Y11l79JARx39yQ1n2cwmnTXHzSp9jnvgKb0drHS164/ggqC4PhwS4jww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfbkLlws4UNnetvitv4IgtICjx3dnmgrBaZwF5z83yNuernv8/
	NPpbMMIvm8j4jqqdSy82OBsrBssGuhT9gLJGc6aiyFdOvpGrlCDyU29JEfXILlO8AkFuxVyE
X-Gm-Gg: AZFdTZeG8akcr367KKXrIZQQ7F/nUj71d+SHtfCtbtBz7x9vq/L7CUq2gIwfDyLO7q4
	fViuoO3xU+UCBFMEFHm8G+B5zW08BIgtUqtz1v1VDmj0++rAN/weyCAYpjs1M9khMDSFB66kk6N
	IPSuMOKF1NHcdkcq1IVZpStJehd4hDXm6cVnAWW9iilnWWmjsAPdw6K1Ex4QbFJ23jg3TpcrnKc
	wibDJZYydKIW0VA/gzynvm7Wg60yokvl+HNU/lyuyVWf/KT4jmC0aDZmYrDHqK798uygoU/OQ8m
	rEE6KXMs8aft6Z8X2tv1OSmb8vw0qh1ZmlWgan3otzusDAlAoxa1p4Dq/ZVDPTbowAyy2sld+YV
	gYw+0H+Lt2qvw5YTdrPNil3YzL8nchakXXWJo9npu+GbDDZK6qXvQ/enwvNyM2WUtR9h4MNrAk5
	Tw/emg2UleImFjkdKAAyEmMJBHUM4thGWabn5iwfAqrNPxoSWE08Aty6A0nVLQlN/1Awc3JlJuY
	PkSI9kSvmv5UUAR9Eu/n+p/Cslswy6xLhRMY6P1WBxgPMspTGerL0c+ZDdiPasDZ1A1onaRPVuY
	bKSzusBBSBDnuo4nGI4n5y7XGhS0S0UfKOIPEnL+
X-Received: by 2002:a05:6a00:440b:b0:8e3:8263:7cd0 with SMTP id d2e1a72fcca58-8e4fef06d51mr3028862b3a.14.1796815797231;
        Wed, 09 Dec 2026 03:29:57 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm1521173b3a.0.2026.12.09.03.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:56 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH 0/2] null_blk: fix zone resource accounting with zone limits
Date: Wed,  9 Dec 2026 19:29:43 +0800
Message-ID: <20261209112945.125012-1-flashhhhha@gmail.com>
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
holding that zone's lock. It now locks the zone it closes, which requires
the caller to unlock its own zone first and retry. If no implicitly open
zone can be found although one is counted, the command now fails instead
of exceeding the open zone limit, so patch 2 should not be applied
without patch 1.

Tested on block for-next (ed3cc66a238), x86_64 QEMU with 4 vCPUs,
KCSAN and PROVE_LOCKING, for both memory_backed=0 and memory_backed=1.
The devices have 8 zones of 1 MiB, 2 of them conventional:

- Power cycle (zone_max_open=1, zone_max_active=2): write zones 2 and 3,
  power off and on, write zones 2 and 3 again. Without patch 1, both
  writes fail with -EOVERFLOW. With patch 1, both succeed.

- Race (zone_max_open=1, zone_max_active=2, 20 s): one thread resets
  zone 2 and writes 4 KiB and then the rest of the zone, while another
  resets zone 3 and writes 4 KiB to it, implicitly closing zone 2. Then
  all zones are reset and zones 2 and 3 are written again.
  - Without the patches: during the run, 22053 (memory_backed=1) and
    77396 (memory_backed=0) writes fail with -EOVERFLOW. After the
    reset, the write to zone 3 still fails with -EOVERFLOW. The results
    are the same with patch 1 alone.
  - With patch 2: no write fails, and zone 2 ends up CLOSED and zone 3
    implicitly open, as expected.
  The same test with a third thread opening and closing zone 5 also
  passes with patch 2.

- Single-threaded checks of implicit zone close from writes and from
  open and finish commands, and of the open limit with an explicitly open
  zone. These give the same results with and without the patches.

- KCSAN, 60 s of a similar race with no active limit (memory_backed=1).
  - Without the patches: 11 reports on zone->wp and zone->cond, in
    null_close_imp_open_zone() against null_zone_write() and
    null_zone_mgmt().
  - With the patches: none of these. The only null_blk report left, in
    this and in the tests above, is for the read of zone->cond for
    trace_nullb_zone_op() at the top of null_zone_write(), which is
    done before locking the zone and is not changed by this series.

No lockdep reports.

Yingjie Wang (2):
  null_blk: reset zone resource counters before device setup
  null_blk: lock zones before closing them implicitly

 drivers/block/null_blk/zoned.c | 139 ++++++++++++++++++++++++---------
 1 file changed, 102 insertions(+), 37 deletions(-)


base-commit: ed3cc66a238644041ecf34699ea11ec9aa27a42b
-- 
2.43.0

