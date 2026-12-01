Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118724;
	b=ntmTMBLLRZ7mpXqZHv+9qhdq0thJFfYAxHuVFOzgCU4B5Ko1J7DVBeNA2DVYodNN/lMq
	 wtQI9k6g+QMcjeZazQT5pzTkHxqCiKUkGa3uzti0jcn76pFsu0Mp5pLixkokUc9YkQj4T
	 fryaRpF3PLYMJIoI1C5vYISp4ZXytTAjlLTZRyNy0XrQhybWNBwsXN9BPDNLUOzrZRZzG
	 Cww2k50doHOjVmAvklwid3MkIoobRs+E3BzFaKMm9NBKX7LTjzajOVKnCiZM0PAzUYsy7
	 IC/1Z9tc2Tm+eUf/u8dGf30oSWPlOiF3il6sRpEBbnaZMqPn28wpIKkuTeJem/FLPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
	b=W9EP/QIEQ9y/p62NBjuL8gdB/0Mtfr1Fn0fapr8M4wcuULmsgPIF+D39vaZJQJf3UAgZ
	 DW5Bnr6hq9wpvIQYonMjAKg4KeNSFps8Iq1WtAl/8GTn47rddvtRhISdbUpFOWjtsMq8g
	 FD4Xs7b+ZejWnGIJrvdql4ye58nH1xMpgq1lk/ygjq9tBZHbLGm9pTf1dK2Z5lM3VHZb1
	 mV4XuxwyEFxkurqcBuBiGFgbvaVXdhXTVCcLFJ5P/4RF816H6djpHhwSBG5Y5/vYiV1aj
	 qgiz+EbUh3UC1uvigj4TTS9vti3IeMaga8xyxRQAl1Ve69b71voBy5SnqgzwFxq6LNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZBFQD4I;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2939606A33C
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2939606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZBFQD4I
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8633b750a12so5200272a34.2
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118721; x=1796723521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
        b=dZBFQD4IRA9ueY8wPluoRGEsCUZsIdUSoi9A46f9KzjFdOWs3fNN8oYsLesB3fNjvv
         08A6NZmY8cn7ljwn8G2buoXnTMlNLDY/XDw/UiNAMTNPegzmCAezj/ptQbPDNO0buTi6
         wIv2IXaeUfP0BmiplF02admlnLKzatbrvZN0gP2jh/PGs9pa5X+nGm0TnZVvwmlMm5z+
         3mio0RcasDwCFwuJ3+KAft9WsnYrMaUMnbSl9UcVl8RcQNheLaUuAi7C1O6n9AVDIUqY
         HEV2QchBHFpvWFx8I4vfoNj7qj4JiyP4Ey/Fx19Olur9ID8PXHQkF04cl+E1qeTnkabo
         NdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118721; x=1796723521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
        b=tXrbkHeShpnfAVHO+zRCn6CeqhyO+mBZdWt/gYIbv8Toy9NsEPpESs2C/catjseZwD
         EoghCyxEMmWs3yg4retJWqFVg9owBFjeEnbtnuVYncfv+RsrmhulqoWM/2I7QFR2Zbbf
         jwp7UYmvF/LknLF882cS4BWhFuhmj/5VBBjbOeECEAyVCBxCpD6Z+/ohMjQokYwki32n
         DV1TtXJ9Q/xT+Ml4JAMya5l32kc2r3TcVokGb7xsL0VED6oAxJGZgbGOF2tjFsnxgwLd
         BXEfCtu5riaJyN5faNrNRyzGec09t+WOD/huN0gQJOSHTQndr5jUdhAqog0tWxC/p6Tn
         242Q==
X-Forwarded-Encrypted: i=1; AL+hErG0jVRF2rAw10GGtMeDemar8r7uQyF6RQsbWcBc6sPzZ6RY73BrhNbmJJzSOzrAke5ecMBf15pB3TAz5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jRi4rNZA55sxA+dxyexmZIT/Rr7MfvRxI7dhg4AVehSghbBdu
	6ZaaRGHMHZhObR3dSDK8Uf/t4rVzMrsFSdyUMyj77iDLUKvheHbBGRc8
X-Gm-Gg: AZFdTZcjmXNuWTUC0M05Fn3cMGQyd8f0Z9mw9hUEjvglVSnPpIuc2rjObFhlTVPv2Yf
	OD7TOopZpowxnCZyiEJzVzS2T1MWC/p9V4sGIApFnsjTzDxykDLcI7jFb+xGhfnbkMotvfJrDUj
	8KBEsVo8gHYwEuAWNBmHVLIvem42tpPpMlSINn74prpNZI0yMc1HYPMmXt5zOzcymna4GWKRHbq
	1se5W+dqDpi21zWs2WL0L6GoeyB2ZMeOGrIA071oc3uX9ahP2Hrt/YuN1+8w2lwnXeUNqGCzrhh
	pW3+6I9fetTwxZ3H2ma+Wn1gxvuBQFVU2aJCk+evjFOFQpI6reoV2eBdMLwga5YLscOsYCPB2bx
	53T7h8dIY1PumzcfyjtYnRLs8B6/D04klDzO6bPwL0uLLGqcFF0K4f4BlSGpF876Hzti+/Vk3t3
	dpiQorQVE81Iqx0MwrK7PNsZ5mPsN4ynrvMjFIgIAbu2s3Qgn90Fne2dJC5mLCxNRnjMtHn1lWT
	7yNzLlopsN0owESCui61m52DWg9e6YGZYTrJYqG819y/cHj+j9YriZ9Jq40TvjVG69UUJwYj6St
	Td4z2k1zRYMuPvkwrU2IwUZgyzuwNJdsobFn0Y6Bxt4VpjmaLHVXSeHIfgmtQF24T4L88yo22hz
	PwxpzIusC3zSBp1ksRzjscEHVfTU0zB/jbGTYs5+C6YmLcJji3nLDlqPgo07qiALW6BBmPHY1b/
	Kozpw=
X-Received: by 2002:a05:6820:1c81:b0:719:1ad8:a34a with SMTP id 006d021491bc7-71b39554e4emr29492873eaf.67.1796118721565;
        Tue, 01 Dec 2026 01:52:01 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380b6f82sm22698287eaf.10.2026.12.01.01.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:52:01 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/5] ublk: fix completion of short READ/WRITE
Date: Tue,  1 Dec 2026 03:51:46 -0600
Message-ID: <20261201095153.1012606-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Jens,

Since commit a8a79eba22dc ("ublk: lift checks out of
ublk_{,un}map_io()"), a short result from the ublk server is ignored for
WRITE, and for READ on user copy, zero copy, auto buffer registration
and shmem zero copy devices: the request is completed in full.

Patch 1 fixes the kublk stripe target to commit the full length.

Patch 2 fails READ/WRITE with an invalid result, so that partial
completion is safe.

Patch 3 completes a short READ/WRITE by io->res again and requeues the
rest.

Patch 4 fails a short zone append.

Patch 5 adds a selftest covering short write and short read.

V2:
	- move the stripe selftest fix to the front (Caleb Sander Mateos)
	- check the unlikely short result first in patch 2 (Caleb Sander
	  Mateos)
	- add Reviewed-by

Thanks,
Ming

Ming Lei (5):
  selftests: ublk: complete a striped request with its full length
  ublk: fail READ/WRITE if the result from the server is invalid
  ublk: don't complete a short request in full
  ublk: fail a short zone append
  selftests: ublk: test that a short request isn't completed in full

 drivers/block/ublk_drv.c                     |  43 ++-
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 334 insertions(+), 9 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

