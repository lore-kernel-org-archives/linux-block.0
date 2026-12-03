Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257965;
	b=haSGk2MLc8xxKj50jTsU7duGBAIyes5KEiUW+CRjkR/a627f+8iXrSm7lf1bYM6afTWS
	 K4LZB09z/aT0uzgGepktX+SMUISr5F+TiEQ4KPXwVZY3Llhq2mqy6nPZ5SnT3lpevi2Y+
	 p7UqLqbWpviO0FNr8Y/w5jK3MwJ/y6IbdCPYPwVIuX1bnLcMrqhnDm3jKPszAIwkw3bu0
	 FKo33hjY4GRMOl/DwLiwqhlsWB9KSTUMGK6O/5Yb581PZlN2dZzTvw54chLJq7fm4B0IR
	 6tiPe8vxauC5Q+Yi4xqYUvw4SatU/lqWcm+dFotcRuP9OEhPTFeDdBwHqra27k4S1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
	b=ODXLITBNLnSa9XdhsiHVVXROEbTYQfGV90YY1jrlO+6tDXLsCtu9xXBo0VoC2EvlEgr5
	 wmN0en1kehT31Xcc15RNB/2g7rLfG7088GTcSDqG+5JS3D/7Q42XF51Q2KwNfKzTq7377
	 fFT4fAMEDL5dwFBzG7+bl1vTd6a13ITVfk9kvoUcXvqf4XYygjHSZYyLwqQ0CLJVBhzKq
	 VEA0VjMBCpDdPP/PeIbmpsGYB7GlSbv2X1qY11owEWfhxaZsaw2xSu2PeJm3/pKeZzdMT
	 9XpNU4+9ZoOwoOdWdvp22VhhzTJAJjGJDIheh/hRMrx1LFbhenE4mj1shVSNX6q8I8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWnGgeH;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04167606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 00:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04167606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWnGgeH
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-844a8bf7e25so7692745a34.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 16:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257964; x=1796862764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
        b=QuWnGgeHDdyN6UKTv+BgDbkg5F/z/UqLkTSTWuG8B4s5OA5rX3xUtKeVPhWkB6708j
         J3BVLWg279quhelscTvYecXvzOJJDBUliDJjhT1MPfquPXDeAyVS/ZA73gHYIQvsFc0s
         5fZVEifL8Hhu1kzqxrW/kzod/y2bwI3Q4M7/SgnS/93oYvFTvdJDfd9P//5NArkQ8Jp4
         p1kBZkiUD/g7Y+TIxG70eQnUJHQRsaUInlm7g1zXDuE7JcAw1NkzZ8X1GeQR4lkSGXdZ
         mWQraZ+rHMaWQmTcViYK/YaTdgkhLB6Ctmqrg9tBoyLIiVnkFEqOc/rgkV/AdK2URtlq
         wAZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257964; x=1796862764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
        b=DT9m2CX0b2E+fNUAzj11wvuYFt5fhbul4NJLC5MSVPVmkiAkQjBiulJVP6bN2objiY
         R+uifiisFR/EFDXpfkgAk7vlsKjxDGhUQ2H8vYCvfvGqs16kW+TrGpNl3zZSOVGM2B/Q
         lHg5EYH15DRqD/d0Veq3oHlsQezP/Ign/R56r5A7nNVrTVPJcnG3jSsmbaUHZPftDt3d
         JSWYlbqlN5zfEMA57syWJNdpGzQ5KypycBDH9XJ7VftsPOVXDYCwhTBR6hgyEXOv7KEU
         BoCOFIhhuT6O+1uGPRTpEN6u5c70KKHUTJkk5GfkCoaN/5jgpieuOEAWwIUpfodh5fDp
         uorg==
X-Forwarded-Encrypted: i=1; AL+hErGyW9/Vd3cX3AFQx3/Tu5mNKNH+0Hml5JoWmdvJlhcjWRM7xcpltbVvouW0ZM/UGnawSC594uC71kh+Fg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FL9taUHJBwNOV1aySOvCT/Th3/ye9aTgd1pCqypoz9Xm+KB/s
	RRae6myI4VpO5OK3HMAzzFyRRpZ4D0di7Ka9vaRMZbkjvvEZUA516fte8kA7HG55eAs=
X-Gm-Gg: AZFdTZeWMpCtyVoF9FWAR2/UQWxmOj0+lScesRudwDFiV9jeXjOcX8vLigtSyekplf8
	aa1qz0jP2pw92a6CB3DIMOiCFTIGASxWcnmvsS6R8dfIRySLKimCuXMYbChhP5CwANtVJWCWRDH
	wOgVvD5wrrurlT6NjZ9zlm6RYomUt6ewjp10LRBlfWz1y6WBlva2P2vwvb5JsRoBZKesgrmNgUf
	04pWHqaJ6ZsEPtyx8fPsi5eJgU0zHoyxaCdKR/PWxQ9dNl0ymp+1Ds9zVnay6mWdxfm85bJnthU
	aqi4PmQZ2J1WYp4Xeoag9cAgl+nvHGVsZJYOua352TAbcDY6XGpXuAj/VyCkT46oIStHA+yhHR9
	O7bZFTKQkuHZvbdBaFFYenF70OjHV4QZnrmxix55tzUlF6hTUYi64b5ZYXncE74rXNfbA3HDiGq
	kY90KGyr5Pin5RaL6r5hAMMfSG/aemKUfxavkaGy3wOU6tX1S1yHySRVZhcaWcsxTAwRz/AOxvb
	0DVH8zgB+wsPV7x2C1RFee9Q7hbc1mEU84oX1Y0mR3jrFx6reSGt3vn13Q0mspgDl9AU7bg3Zdb
	BDi9DEdimyMY+inocMk4zYvG4p2rkhc1E1u8Nc8DIyJlOw8c21clmbUnLovGeQce3fT6xkK7nTD
	69Vge0Vj9WgUSw/Luk/tLD4zJ6nDXTpF7n4uEELzkFfXN7figjqZaO0lz/A==
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr24799106a34.27.1796257964136;
        Wed, 02 Dec 2026 16:32:44 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:43 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
Date: Wed,  2 Dec 2026 18:32:29 -0600
Message-ID: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

V4:
	- fail a zone append whose result is larger than the request too,
	  in patch 4 (Caleb Sander Mateos)
	- add ublk_req_is_rw() and ublk_short_rw_valid(), and check the
	  result of READ/WRITE after other requests are ended, in patches
	  2-4
	- narrow the scope of unmapped_bytes and fix the comment in patch 3
	- drop Tested-by from patches 2 and 3 since they are changed

V3:
	- avoid the goto by moving the copy back into the if block, and
	  reword the comment in patch 3 (Caleb Sander Mateos)
	- document why the short zone append check is needed in patch 4
	  (Caleb Sander Mateos)
	- add Reviewed-by and Tested-by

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

 drivers/block/ublk_drv.c                     |  85 ++++--
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 362 insertions(+), 23 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

