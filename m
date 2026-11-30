Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006389;
	b=BIOvpRVOe3khm+87l8IltnTgRqu4tE4uJbFHqTL06mf1RcqXNGa7qUU44OyyziStUc/J
	 XuvO7Kmx2Enruz21Tzh7GwF//pqHPLskaCtNWfeyx6x+jm80Wzgz4MPKJmqRCFTkZMG+N
	 RojI0T2KKDe3GH8TzT6HJU/ScL5YH5uYDnPmAyRG/cG31l1b8SM48vbwM//Zu/5hN7Uqs
	 nq/609R2CK/dMtVvmhXkfJgrztUL5oI7zVHOBbJKfDFDoH56/qvAnFOmR9pKFb4HVCRqP
	 Ov1FB+tBAaKcTlgI6CGDGbP/iyyFMuyH3K0A1wnXR3gA7TDey1PD6yhZeOFF8m+ageg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
	b=Ekhh8r07O7zfeON/iodvVsrM8Zml4eHrox3Jml74YOnS4zMMB9AW8TiD9jCCGu65qNxK
	 CD6GfJAbGhqkjXetQAqpBSZySFo7LzwNes5J35dZq5jVQYwqr5IEV+ucgcHFZu0wdX0cG
	 GpAqM+lD8d0/IIb/vopEk0prMYR2koB4MRvzjp1De/NQP8p7hrTCsT/c9w8UQ250BxWre
	 U6LgKdtOl4uGRWPQYbnF6XxiUo3YOMQt3biWYDM4C7kBmEwZsgPkq5XPvzF5F3WKNOVK9
	 DO5VvLznc06rYHsyxkwY/MPcCmB+P35fOgRKP2Jz1Ph/p0Q75TJ2SWc6R1FfZ1rm9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQTgTDwx;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11A6606A325
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 02:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQTgTDwx
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862df509ccbso4999468a34.2
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 18:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006388; x=1796611188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
        b=vQTgTDwxAy0m7x/KdAAxgDryY4eoytMXas4ps+V9/U8aQRO4+V1wo/d3/45V8C7NE5
         UE/0Y/aPLjHJ8ExWqSk6RdJmTWlnaawjXEbL4F6TZHRfbcGj5wEyGwpmi92t7KpKAvl+
         rX/eLW5Io7KqIV069qEzWPApZ7UdUCs72g+rWTyHHcIwOR5tCYAXgJfKW7p9PQu8w9Js
         yYNPLdcFC+P4Q7rBBrVwKEe712fcxC6fiDCGDoBf187bHcwhEhLpudxXVZcmjGlX1TD9
         N2esof0y8poJvRYHqIT6UYMm7DHlcHLuhkELUSFCjq5Kr90gAAs0SMVQgHSj8uzAUkNM
         jDhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006388; x=1796611188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/CU4MVu4r9WRkZuvbO+1YCCz+jKMqJ/Zrz355EdN3M=;
        b=2fiE5dTooOhBvS+V4xFmHOhAQIAbYCTJMGvBeXO5yuFvm9X+Rg9uWsTlqGonfmIKST
         mgFwDoZxIIwSvIAi/4WaUuKhVBEaD93bZ9x5Q1OXq9ZcxMjznc3M0iNtzSSFbc3EeJaO
         3r1HLOp5JI5kWRX7Qx2klxE2xVk3MBkmWxURPs1DSF/RTrMVpiJhvcpI/ihNqph2Z4ep
         tL8n4qYJ7ax4/so1MstI2L4chV/3/EBk1ADtwBaRq1Kai4Y1rV7BNig8qbPwkaYK3na2
         3DJeBzqDZfYSyRJzsZKd8+Z3TNuA67kr8Odclujh584RTTvdCZ9RkG2DmmBSQN9MJglu
         ffDw==
X-Forwarded-Encrypted: i=1; AL+hErE5kAHe161ZFwv1XViWVC++1McG4hayWWr48x6mG+qKWAkYRufFgg5AZY8j9H5gIlVTYf3sCHTYb5XU3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/U+By7BK/W3HB2F88Qra/tZUNCIRKJ2x3tFdjATXjrjozgMxp
	07n6Zipef2H+PVfp18cPtlQsMJMjU1Xs3leUpuvYh55OzcYTdZ1eL9dCRm+T6W7g
X-Gm-Gg: AZFdTZfxNOqwzmn8lwJBVlvoHWUK3Fu5EeYfWY4kxPua/oYjCGdT1/aehgI+uYTQJCw
	14K36spagd+FDhTqfVZTaIMjF9QBBNhawJ+MnLgs8liWIYMmcxDv4R4ZSSmY90Qa3NL5iFR25EK
	DdJ5fFlmo1LDx01mOTlzLk93xufirZkNItEuKtm6GxuepfnRq9iTET4IBYlb0T5oeMkraKB0gLa
	/xdc8zW/uPkaBAxDeNXNeOFW/ZgIZyyBSqqxvihVNXatD0xS05PsKQm/bPhBcPCnqmIDl6uHMDN
	RZmWP+bB++z05xdsi/Eic2pnwgyx8cVtV87QN16/XpsQUq2THkYq76ym61hIW6gSQTJiXuhnjMF
	Kt640lyEkvnjc0eq5eOVGu52P1T02bnNfd44qwuSsjhN7sCKEdUr6CcX2tBk4zxOUwNn876PhtV
	lbgDaYVqtoFe4rXeW5GavlKKY/L7HgoswF/ZOFn8fwGHu1eWY3coJqg9ImeI07OMFxwatV+446O
	9RbdYiwJw6FKJqpie0K1yVVdn6eEsm1S6yfKEWoIZR5uTMzMnigI1EhNJZ1JP1jEOg6CsTzOh/e
	n2mx0CBBwldmxr63VKmA1iiGhRnrxpNRbmaSbvo2BOyooz/npw7MkVWgaJJwDTV4bSVCf0YUYWn
	xxiZtqcyf+NAiuDeKGSWhwJxDpRczOKyXx8g2YebYIv6uO1+lGJeeyZfoFhC3f45izr1eLpJ7LC
	yvmdU=
X-Received: by 2002:a05:6830:4429:b0:862:bb04:b554 with SMTP id 46e09a7af769-863158d000amr35129035a34.14.1796006387855;
        Sun, 29 Nov 2026 18:39:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:39:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/5] ublk: fix completion of short READ/WRITE
Date: Sun, 29 Nov 2026 20:39:25 -0600
Message-ID: <20261130023937.606428-1-tom.leiming@gmail.com>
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

Patch 1 fails READ/WRITE with an invalid result, so that partial
completion is safe.

Patch 2 fixes the kublk stripe target to commit the full length.

Patch 3 completes a short READ/WRITE by io->res again and requeues the
rest.

Patch 4 fails a short zone append.

Patch 5 adds a selftest covering short write and short read.

Thanks,
Ming

Ming Lei (5):
  ublk: fail READ/WRITE if the result from the server is invalid
  selftests: ublk: complete a striped request with its full length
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

