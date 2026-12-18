Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606996;
	b=H5YwSe/Y8XvwPJ/Xm0oofS1lDPHTh2Sa+MwIgoIXZCHasx3YgWKyXUMwizTnQaBeMkQr
	 q4A/PrqjfGHFnuKIRNYEE/Xd5VEOfZGnkcikPSfVxe5vaK1gHxxb8PR5AdqjnLQ4ia6h7
	 ZCUYLIEA/F6ZzZfXSIbvIVaWKn7ixOdrvZEU0mSIm9AzmJ5Byg+iHp/uM9SqrddHQ+ugz
	 hms/sVBwItNN2CCQpHaGtx8iD9ZsEU6KIzfq6+femFaLQuaK4esm4iiukTm6NNNomFCZ3
	 CELM7pHGwRtpufw6NOWnyfiBFD7+qQwrCZoBtvnx3HMFgRVaTUhYagsvfgRZUn2iOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGT0zTBIN4KxbRDGaqgxqdxGtjQGAqX11mknYkGoaiM=;
	b=g92ZAZFa/ESABcyqSYn/3nyqMgNaeEl8ep2ietZauvdGXKPboeHRUY6tCF3EoQAp0+8b
	 3wM2SFGHxM4nx/NB3PTSCzfTsFA+Zi92DxmBdEK6KAODM56sQgezJsvkyxVcgWviWxH+H
	 jsbAhn1FkI9ijkjZPGhTe5CeYRfi6qQdVc5Q9Rl3gaUcacsUHs2p7wKk2lqNp9ubN/2Qv
	 Wm765jU/9eD+tppZk3Mrk3SoHURpxasgtnLaB+xKXbBqwgD78cCuTEFqVDssUFxbve0lS
	 9+uC8dz8R8bcsvEW210GZdvyZ5Pg95OEJcNhh0zNgAe2NClWAyK4Q5ftJwLOcs3ClIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k62vig+R;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7936F606A6B2
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7936F606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k62vig+R
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86611ce2fabso1236022a34.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606977; x=1798211777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGT0zTBIN4KxbRDGaqgxqdxGtjQGAqX11mknYkGoaiM=;
        b=k62vig+Rg8EwjFHEC9yOLP3frQuueVa6WS/otX7z/9rifnp280b7/K3LZK2KBmmMWF
         Q68dWHPR0xMh0eCfQ895E7it6e3bxoRaK8Y21+2GfLw54W7NoMh6R2LNBkdSOMmqZzS0
         Mx4XKgs2bdcQG3D5ytN7zD063Iy5Eo+qLSDNnwPT8VTfFxff/I64GW2OWZeYDUlzaNrg
         DMoly7eHDHziOPSho9zPa12d/4iVGVcTqSZ23TmsE6pPTqpU2+gU1XCSLA2qSGyY5A9X
         jmy2BMkkZWo/53VVh1vz5u1aCZMuFAgtwTd8wTvnry6eT9ciuMqnFalXBoXFwBVBW/hR
         nD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606977; x=1798211777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGT0zTBIN4KxbRDGaqgxqdxGtjQGAqX11mknYkGoaiM=;
        b=tMb4JdtlXR5QzXwt0X0Obdm/T+L6eX2IlQieQBnPgsX3yuROtSaa/D8XRQClAGLiX8
         Y49NetNdiVc8rhIldBXLyRCcQ/tonB7NoJ9D9bTL3XuMWVkOWXOU5veIBL9PPFVZF3lH
         94hwyJKz+EE/wjyH6YSMJjG5D++jKdswxgtw6H4btTh/Gn+zIXXvIaueC8Wu1KhQAe22
         W+w648Nkb08ozFrXF5eP94LIrI4HaAVIcNdwPIqxT66RFDz8l2OMdAsJxqUw/RS3K+bh
         fG88G6+x6THf7+dFbXYLf6/UW5Bn7ZM66VHaR85bGFsEcUi2CugdlHFth0cWWWS0BWPx
         WJbg==
X-Forwarded-Encrypted: i=1; AL+hErG5NNdaTLDITVfGGAVXQ4rWsLq7IyxmSdYXemP+xO4A32ypR2L8yiQQO5XraEgUAEwPbAsXJ8GpoF2PGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOEZ4A67kAkIjCGdPgzK3oI46ocT9S7VDWsjE+/e5x2Q6KL3cg
	BA5GEMA+XAeZWo/sGpJaPSely68w+g+DnnXXytNrFHIabFetEo+8vCEO
X-Gm-Gg: AZFdTZdevZ3k4Aq/3a6lsqIZXlAYB338lUGbrMUyAl3YolO7KKkGLBAqcYcQ/sPmwhw
	AFCczrrHBLzr11b3WQ0TALX59vfaWPSdtW3A0Z6tah4A2nJLN1ZxUC+PEUjRG0b6rAylqDk2sdr
	H5aTltjb6EuTjF8Twh4mwXipSh89aXPyyZgZ2/Lk1Ib8UTGxCq14Xr4csfkm/GbUIIOLIlkwPtV
	DySluu/Z7mQw24KQGov2Wzx9ybYOwnP3/XulYxI7+RMMcDqDbOVMZCAeo+P+bGb3ktBcLUQyqx6
	9P34hojOdFrxHq7i0covCMs7e1jzJbx2on046MHwTeos4d/Q5bYiPz4lBz/C97R/WZ3ihz3eqXR
	2f4j/qiLNWeK6iTJ+1pQTUzORl8O+G3OC66UPYs/XehXR6yJJs1dkmaUjL3/XhJedgFAfESoskr
	gCGRFxGNBQm90DV4bIIDhIxCIWBCxS12kY2u09Sp2vGk7JgYUKDxSGIDWZyVy50cgWsTkw0s4c/
	goyqBnTt7zBGESs/IR12TAjQIAyW1N+SccPnq1CZhuOvzizGVCgy1ZSPTTufot31cw1vLD4VolK
	1hVV+jQjdPKHCRlHQp7lQQ+NlfEKBYfSB+X9kGXpMj6l66nfad6C+DuLaDbhTPP5z7XOoWClhfA
	IzuKMpv12Qp5ZHrUDk221LCQZJ9GRtW7Qd27pJC6qfH3sWnDAs6cqRTUBcXizYL14Hit3tOWYjX
	ie+3z1uq8W/MYikodfR0lkS/Jfi6zY8cOcas5wOl8=
X-Received: by 2002:a05:6830:2696:b0:864:9d4:8397 with SMTP id 46e09a7af769-866304954f0mr4532882a34.7.1797606977274;
        Fri, 18 Dec 2026 07:16:17 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:16 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>
Subject: [PATCH v2 0/7] ublk: make QUIESCE_DEV and STOP_DEV wait for the right requests
Date: Fri, 18 Dec 2026 16:24:31 +0100
Message-ID: <cover.1797605771.git.tom.leiming@gmail.com>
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

QUIESCE_DEV cancels the io commands of ublk server with one scan, and
ublk_wait_for_idle_io() is meant to run before it. It never waits, so a
command which comes back after the scan is left pending, and the device
doesn't get QUIESCED. After b79225a8965f, Shao Mingyin found two more
of these cases [1].

Josef Bacik found that a FUA write waiting for its post-flush stays in
flight after ublk ends it: STOP_DEV of a recoverable device hangs for
ever, and QUIESCE_DEV fails with -EBUSY [2]. He also found that the
quiesce cancel can take away the commands of a new server.

- patch 1 pins ublk char device over the quiesce cancel, so it only
  meets the commands of the server it was issued for

- patch 2 marks a request complete before ending it, as
  blk_mq_complete_request() does, and makes STOP_DEV wait only for the
  requests in flight

- patch 3 lets the cancel callback cancel the command of a tag whose
  FUA write waits for its post-flush, so killing ublk server doesn't
  hang (found by the LLM review Jens forwarded [3])

- patch 4-5 make QUIESCE_DEV wait until no request is in flight, then
  cancel every command with one scan. The io path isn't touched.
  QUIESCE_DEV now needs ublk server to complete all the requests it
  owns within the timeout; one idle command per queue was enough before.

- patch 6-7 add selftests: test_recover_05 for the quiesce cases, and
  test_recover_06 from Josef's reproducer, which also kills the server

The series is against for-7.5/block. All ublk selftests pass, and Josef's
reproducer passes 10/10 for STOP_DEV and QUIESCE_DEV. Without the
series, test_recover_06 hangs STOP_DEV.

V2:
	- add patch 3, and a kill mode to test_recover_06 (Jens)
	- 'drained' only covers the request heading to __ublk_abort_rq()
	  now: update the comment and logs of patch 4 and 5

[1] https://lore.kernel.org/linux-block/202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn/
[2] https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
[3] https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/

Ming Lei (6):
  ublk: pin ublk char device over the quiesce cancel
  ublk: don't wait for a completed flush data request in STOP_DEV
  ublk: don't skip a completed flush data request in ublk_cancel_cmd()
  ublk: let the cancel helpers take a drained flag
  ublk: drain the requests owned by ublk server before quiesce cancels
  selftests: ublk: test STOP_DEV, QUIESCE_DEV and kill with emulated FUA
    writes

Shao Mingyin (1):
  selftests: ublk: test that QUIESCE_DEV drains ublk server's requests

 drivers/block/ublk_drv.c                      | 141 +++---
 include/uapi/linux/ublk_cmd.h                 |  10 +-
 tools/testing/selftests/ublk/Makefile         |   2 +
 .../testing/selftests/ublk/test_recover_05.sh |  83 ++++
 .../testing/selftests/ublk/test_recover_06.sh | 128 +++++
 .../selftests/ublk/ublk_cancel_ready.c        | 462 +++++++++++++++++-
 6 files changed, 751 insertions(+), 75 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_recover_05.sh
 create mode 100755 tools/testing/selftests/ublk/test_recover_06.sh


base-commit: e4e0c57b3ba9268862cf8feab23247bc02ef1f75
-- 
2.56.1

