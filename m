Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725439;
	b=L9PMPC3mc4eTwWJwrRQjmsRPH3RGLWprV/uUJkdQY1DwhOPGRE14JMh6pbv19qcYHIV8
	 Oozc6VuBa/YuGAcKXJ9TZKU6DFJzL+i0qgHofjij2Ou1pyfI+Qg46tmkEKpZaflJAFcei
	 D6XukZJpzXmSk+srbDw3RdHwY+CSIFUQUqI3KJ2Y9iAw5anjY22AdfkgfXdYLSZ5wk1GD
	 exmCRw0Z/3OEGI6Bi9j/uFp3VAIQ5kJNta3Yn6I7XNtfK7ySFI82hrfdt+k5iPtX8VONB
	 ij5UCqAhuHLPaC06fPYcMlFC/Hz88eiUl0w/sAKrER3pPd0PrIQkcq2lGCsZUCXjntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
	b=QvjW7Kqju9yhjx8VwQAoHjZw49VkcQ6Ov99wl3Dqrpl/xHDJaC1+T6eA4rj43LmP33m4
	 kyCeRxjVMulkRvNr3v0gEmn0BGbciJCL3RiMUrFKEEWex7orMMECnWiUAGwy/3x9DBPX/
	 PkLmyAMRElmh95zTbJmPrjkhT4VTHm1qu5T/GbmqGqvnh+w1U+yNgoV89NklUKUZ82V/f
	 IrTcDYQjtdc9kGzxMfl2GXnlXvqI975EFZ91QEdOvt88EBe4DtcRdxkccVaKe0pH0RnfD
	 Mho4kiwnlZM4z3gMMOYW6Bn480VkUwWAlzIWrwMGlsrh73pUfTEU7A1FJJ70u8lKp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efc3uV2j;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084C4606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 10:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efc3uV2j
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-451a49abd8aso3985177fac.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 02:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725437; x=1797330237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
        b=efc3uV2j6gy/ThQm2ME3vB1E9Gy01/PMQuG5hYeQQlUdOMFkj2jgYiFYeEuZCvUtzd
         7Glr7jAPDaElZxBUguhLXutBsOP7sOzRVX7WOL6uJMXJXotR0+39rQyqIteZN/uclK2N
         ntabEohXbU5dSgUuWN7196OQd4Cc0iK1mkLsdi85rEp83GFYTdklcRPlMBQ0DRfOrnBT
         jHKQaqjHFDN6D8piN5JWVlB8PZJkxGH3e41CGAvGEZ9kDbZSDQkF3vETcuqYpe6qgd6F
         RXb58epN2eSRQ2KuWDFlybk5U9nhE40u4kVGoiOuDMFHfdTD+ljT4a1GJK6kY+F16lf9
         P0TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725437; x=1797330237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
        b=hJSgfA8Ll7BkwfGgVvfNfl3id/Vjyzw3gcSembeKPrWMETWzVmE6abbEHLTKS3hOxg
         pXQ6p6QNv+t+1SfxRikGLKvn2iIPG7Zj37/hgZaWcgLOtbDX0HAa6Ji31cnDVptMrAbJ
         fFwhoJE12NHfIJy3usQQ+RPqfG6H2k2+oSJA262ANKCSa4Sq5vbtRSF5ORiCQWjv+bvO
         qZXWtnGGq2pUBo44FDNxf4ekW/D40SdK7nQTuUVd9jLn519ldtvJ4nMpjpZ1fblxNhCC
         yynIaJw5k+K5IlCGNoW+eMILIFkS3HAmgA7ztQHAhZ/wpmEd4i4Lr29iE/xWGyV9ZZAH
         x2uw==
X-Forwarded-Encrypted: i=1; AL+hErEg11ES3f9gsKAl6SV2z8Vh0YLER8QHfBMurp3bjmq0ptqhPHPBgUEokXsEZqLZvqMVlhpk7VgAePSpwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMpJMT4qFIHm9E2Dv0lx01qrEQWVpcE2Z3SJrGLRr2DMF0fYYC
	M+KqdzrS/hKj1VCYNwzIxsb3SVeUBSR/hswpDCJfpYsFh5cmsdGymTWV
X-Gm-Gg: AZFdTZenR1DKZBb/DuLkWX1qS8I8bVyeq3LSMJ3E4DgBg2f8GTeZjkl+TSH4SBfF+C7
	WRoKtvcL9dBZ6u0uuYwbPAmOWCrLHBIJGmiSOKDG5dYU1iXXC8UK0UUYGFfNSFbIQgbyeA7SmHK
	AD8xpYDagunTgpkovvoVngeZJYEeXKWkZSc3Qg45UNAWybMmdQVirnDkaNz9/CkeyZrO8sMEpun
	aqpV32cCRQJxsaiAHhtxJZNVCoZmUD5IfXJa8j+ayzPUudhw39PQRBPHcTlkyPmSjZJXG19mzSh
	e+qi++BgauoBAdhD8jdqixa1ITV120GSAvkAtW9GxKv2cltCtmBtUfsYRbYgNXrqpbyei/K0/nC
	NjP/Vuqtk6oIiXOHbhp8n2600CHucy8bB91kynXLFZWBEJTc9swammpPP0NDHA5rCQN53tXb35w
	9qW0lE82uSSR+BzjiM1GlETgRifpNnNS64piBaKou+MJbM//BkzxMiHc0dkNnsVR1MAEAxM+8/9
	zSikThTD2wEEIwpLScm7VuyIZ7dFOWEuif/5xyd6YiTzZPc20a5LJRbS0oQFvQWWjDsIDaqpvLC
	l+PSm1krzBZQmMh1GrghWcK3w93NpQ1qM/JCXmGqQbt41IHYOvt/AsDS2852d1WVZTrAq9rtqQG
	x6P1Vq9Wjh0YKGJ3oIduAWornTpWcxravLs2lzWOiDRMWWP2VEv45csAmmA==
X-Received: by 2002:a05:6870:179e:b0:4a8:26f9:d217 with SMTP id 586e51a60fabf-4e3d1834490mr10923681fac.1.1796725437597;
        Tue, 08 Dec 2026 02:23:57 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm9221935fac.12.2026.12.08.02.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:57 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] ublk: support logical block size bigger than PAGE_SIZE
Date: Tue,  8 Dec 2026 11:23:46 +0100
Message-ID: <20261208102350.744321-1-tom.leiming@gmail.com>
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

The block layer has supported logical block size bigger than PAGE_SIZE
since v6.15, up to 64K if the kernel is built with transparent hugepage,
but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Patch 1 follows the block layer limit, makes sure that one logical block
fits in a request, and adds the read-only feature flag
UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the limit is
followed before setting parameters.

Patch 2 covers the logical block size limits in the SET_PARAMS selftest,
and teaches 'kublk features' about the new flag.

Thanks,
Ming

Ming Lei (2):
  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
  selftests: ublk: cover logical block size limits in SET_PARAMS

 drivers/block/ublk_drv.c                      | 19 ++++++++++++---
 include/uapi/linux/ublk_cmd.h                 | 10 ++++++++
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 23 +++++++++++++++++++
 4 files changed, 50 insertions(+), 3 deletions(-)


base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
-- 
2.56.1

