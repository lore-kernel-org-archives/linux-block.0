Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568522;
	b=c2MDZYdEl0asMjtj/9PXSepMddl39VHtXF9dBR8FO657q6fTqxpB3j+nj4IzHvucP76a
	 JbdYNmMTzTuNMaa5kfx/x1WfOjwsDhzPwpvupY6P3Ijm9Eq4EYVwAkXXYYxzxA5I6p/+p
	 NtnmjMDdTvzEBT0gufGstCvwS7kJUUbbNbPCj+VHJgmOafOkSx/VXMF6WvZOH7hcXYmOu
	 OSjEKHfsDQkLR/sx6YvrU7bFW6h9a15Yf63jGwU4dYivCDC2/7PqzJGNfO3J0aIuudon0
	 FhcBYJEkOJcoJq8XhkC5CuOPfUTIeXo5cX4zlclPIVoS17pFNjFebvKU0RFucuXYtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Y+3RLYsn3Y4+19ptnGRXUSixyW1kKDRddeKC2y1R2M=;
	b=b6VWmb3ZAYciTYuCVb4a7+AfNVmgqTzRuf95vvrEkPJIUbTJ/QG+iW5thfhpElgNsl5L
	 xM/GzQS1X13D0+32i6DAJY38y5byCFJZtQKOFe0CGEFqdmgWx6pZEc64nDZ1rrAiFDTet
	 CMXmbQWKifdnIZuvwZQfIX3Fne9p7CqqGprO+x6nvaBhvYvUo63upxZ1ZXUEc2goZYHUi
	 rp82qSUPnnlWgp2iBMvnizNTzz8dh2vAm5NDVu6JCmGORdCDizpHSCLt6/rxXIdkTE40g
	 yL2+0SQGScqlTcdGlqIyjp0MdJej/Rjjjvwr3gXubcj+CgxsdIXA35NX2faX7/yh9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV5iB8o6;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0931606A31D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0931606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV5iB8o6
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-580417d2c44so925170b6e.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568520; x=1798173320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Y+3RLYsn3Y4+19ptnGRXUSixyW1kKDRddeKC2y1R2M=;
        b=RV5iB8o6btJbrM/4MjQfoh9Te3rqWZnw/P6lHJz41SbQHtlMnM/B+6rdoQwkzMz3Vp
         XCugikLprppRQ2UWCR2gmnM/B48enL67FINTaLuw7Dhg2yeCx2G2n8pBQ0dtnHPAy/8i
         +wylMZ/B5Y32kOZRlREtqHJTcHD+7DgPjSI86gM4euDvnmythhH8d9cevlSmImlIDx4+
         2TMxRHtJ8JZqXhkPmLTGrzYwgUouFB5dEhXuWzEabRktg9QLBck1LQELWIyZkP0yX0GO
         84+1yHntIWd99oyRvxAueL9hcttIwQTZ9fF/7K+NiOw5Cu9mrxX8+wC3Zk1cQkHh4NNQ
         VQug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568520; x=1798173320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Y+3RLYsn3Y4+19ptnGRXUSixyW1kKDRddeKC2y1R2M=;
        b=d9tF2GCsHyVrM+Yeb0YELYxYMEshyYexgtsEYMIuG5hAvNTnf2DU31kdm1vDh1BmMU
         W5Gj01VaAaxIVnwVL8bMHW6NZ6tfHAWwkqm42QzxAWqZDbAxBw9hJoVOjzid/Ka9DOX4
         nNCkyL18MpaIE30SgbffvQ9Ao5vFjQQecBTNQ4YC6w4tqusSjF4+cpacf6FcQUwTYNlg
         LRgD5e+NkUoGxBiBGYs6e0P97pCMNqcrGsmCM+GQvZuKNWhRaecdqKiN/Vx9TS3Guhez
         0Ik+WTo3W2bjwkVSUQxogkrCeIoEPA59GXJ274l3QW2/3V1tecNZKGkr3GcdA1uBrXKR
         5kDw==
X-Forwarded-Encrypted: i=1; AL+hErGnL+NI4b43dauyfPt5fLR4WSmF6AxTLC1At0Y0j4YB+MliMSfg4h5gWNrMUwqYwkDw+DWbpISkWf1F0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/AOdYNNc5FKARr5/J7GkKz881GeGBhp0BJTTpv0AuzybiI9Lg
	ueYrl+9oC9q9CbUpk5bnHdA2KyRzxuUK7yi8KkoNfTs/XkTQl6lSE1wn
X-Gm-Gg: AZFdTZdxYCtwjkXMM7OODStEdEo4fiZA/gZkTPSN3/agVWTmXnbnGAc6osKyyCGa9nQ
	7XCGB3rmTikOoLnOlEwymHBLHxqWbbJMs9I5jRcgSr5MrSS5VHACmvFo5C3lhBTdOkOuNA5CLak
	/XczBHq+u2XOp7Fd+NnTDD3D2iZrdUErsoRiICWxEOFrvAs9QqJbJQ6HNdd1tIAkBdjbitctp23
	jwXp+MLtQGK6MSPDWgEIe2r1CTUu/tAfr/cdsmkwfFYO0tCohoc1Q7ByNXgh1Pwg22UKTWbejf1
	+m/zcbV4Qo5EsbZUKp77CNftNwnOAcU06+41ZqAFjNoqNiRJHbcyOq+dX3xSsHVJXx5sa19EAcd
	Kky8PFGAPOPsQlM83HVG1OgjFj/UkIzJp1ZWcYRIdnpMgGP2S22zd3co3M1p94m79sUTy6LXhNf
	9XIyudu/eyzhvivOdoPKD1m6GO0F2OniAEQwMGFOAU6wZdREA8Nn/9iBGBI17WhjYU2crW5dN2s
	g5SeEx5vYpdN3hkTYOxhU3NmBAR80BxRlGQGBGsbOpGAt3Kg/CLxDyXIjqmDqQb/cse4FQZqfZR
	xnUIy/HJIMxVB9QfBaEASn3BTDInkzWPmlk/gMt3Um4kfFACpq2N26do+toMT+9OVH+6C+0z3Qr
	Yjlfc7lOib8vVT3SgZOxNPJLY+h+pJJlaYj6N8csCrto4Rii6o+mpRNZk8mDCnFAHsGCHBttj8a
	Qv8+0k0W4fZU8ls+CZBSMIc0QRtmSSUG/tPxaPuGN0
X-Received: by 2002:a05:6808:1985:b0:564:3fe1:2f95 with SMTP id 5614622812f47-58273ce3394mr3304076b6e.56.1797568520491;
        Thu, 17 Dec 2026 20:35:20 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:20 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>
Subject: [PATCH 0/6] ublk: make QUIESCE_DEV and STOP_DEV wait for the right requests
Date: Fri, 18 Dec 2026 05:35:05 +0100
Message-ID: <cover.1797567835.git.tom.leiming@gmail.com>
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

- patch 3-4 make QUIESCE_DEV wait until no request is in flight, then
  cancel every command with one scan. The io path isn't touched.
  QUIESCE_DEV now needs ublk server to complete all the requests it
  owns within the timeout; one idle command per queue was enough before.

- patch 5-6 add selftests: test_recover_05 for the quiesce cases, and
  test_recover_06 from Josef's reproducer

The series is against for-7.5/block. All ublk selftests pass, and Josef's
reproducer passes 10/10 for STOP_DEV and QUIESCE_DEV. Without the
series, test_recover_06 hangs STOP_DEV.

[1] https://lore.kernel.org/linux-block/202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn/
[2] https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/

Ming Lei (5):
  ublk: pin ublk char device over the quiesce cancel
  ublk: don't wait for a completed flush data request in STOP_DEV
  ublk: let the cancel helpers take a drained flag
  ublk: drain the requests owned by ublk server before quiesce cancels
  selftests: ublk: test STOP_DEV and QUIESCE_DEV with emulated FUA
    writes

Shao Mingyin (1):
  selftests: ublk: test that QUIESCE_DEV drains ublk server's requests

 drivers/block/ublk_drv.c                      | 132 +++--
 include/uapi/linux/ublk_cmd.h                 |  10 +-
 tools/testing/selftests/ublk/Makefile         |   2 +
 .../testing/selftests/ublk/test_recover_05.sh |  83 ++++
 .../testing/selftests/ublk/test_recover_06.sh | 116 +++++
 .../selftests/ublk/ublk_cancel_ready.c        | 462 +++++++++++++++++-
 6 files changed, 733 insertions(+), 72 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_recover_05.sh
 create mode 100755 tools/testing/selftests/ublk/test_recover_06.sh


base-commit: e4e0c57b3ba9268862cf8feab23247bc02ef1f75
-- 
2.56.1

