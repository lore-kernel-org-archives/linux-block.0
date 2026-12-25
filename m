Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224372;
	b=uz2LmOe0NvpcuDZonbVyTT9BVVrQfc3u4+mR/5YGgrHtaSROFJ9sZ92k0Kf9NhbFcj1b
	 F01F3daMXTNNB8Riy65gelyWxl9M4zvhE/PNf0oRx4pHBxBajR47nPij7CO+sApyJrvMr
	 pzI7988dl+DNOcFPyDBuoinxViwEtiBlr8KDRi4xYtBu8e9RxkRAfvQ8FF0AynOMkPER5
	 dwAc3RWlZ9NQWj8B+NNabnQbO1I2SZxgaewNy6r6ZAzUyIEqhvqxsy5+yYY1Tcw+jrx9H
	 yPxBPcroDAKN68r6M5top4Nd0THIassf7ETChZ733haS7hgum/fmP5Sb4hpIYT19gpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
	b=G0occEpvLZZSdpreIKwzbyc2c4J4Mio6hNLPfFTE+oo7lTKGVeXePCjr1If1gck9kqAB
	 jS5lnf9Njd/+OBFgM98DieRDFXK7gU8XtMxIGvPyIzd4c3/A9R+MYpaabGECUWYDTgZqw
	 sBOWpL0XvMskcRBpdbOQ0UKwREtvqn4zsQi/r86bJpLO9bLGGEI8v5ZIPXoV6s9ZLxsh2
	 sbVEkVuvit9iZnSbUVnX1/4KZ1PKq9+2C9xH35zW/apqCGddbp83Nj+ys45sWiSJ/km7R
	 oiKfFOYvRZUbOe+bBmD1P//rOKM4MW3t3WPplAFUkRf9ilyiF92PiUoNbm7rsTAX9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=E5gu5adf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32411606A31F
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 18:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32411606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=E5gu5adf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so22912325e9.2
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 10:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224370; x=1798829170; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
        b=E5gu5adfmTS2+YPCM5AQKCigRcrgt+ejNG7SyX7OqREIshtMoCQjFCFbVAisEFXBUX
         dN5VXL1+gwHyfEPA+4Aqh0v344qHmZeLriWRchykpVx8oIIQmvgA2z59SEMa6dyORbd1
         LXZsCok6xi3ZDEMuTX3cK6m5ZraZ8QuchmB8/FTqjJSx0p6nQoKlx6A42bocHO/x0XFo
         +RFXT7Z/KMyFYe+JGYlnDLtPfY26D2SieAgCxhbg/O56e3s1lOPddaWEptm6y6SgBMu+
         ZNP403polmmMTdXkYQLhv63uhgg6q5OQ08ZJtfYGzH/S9Zlwf8p8tkNAXqz7Vek6WtI7
         pyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224370; x=1798829170;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
        b=Ajv6tybPSCdgRaWA1CKCpO79Fcs3TbfGsCFFVADdx7lTjCfs7O2h8S580xayvFl22K
         93xFIrKXs2zpwvI3OWHcA5HvywB3aI4NyqFT8I9iMn4SxfUPGyXcpbM9szyXktzg9TnO
         GRrztgcWvbK7AfBo3Nq6FW7ly1CS2G3zZY9/9gNIzPYLwUHa9yz6BqDCZZiyhyJzwgjl
         t5USA0ZFiaBZC+mFHl+a+qWdxwuMvZEie48H16qOEDI62iFCnEaXaQMgRcNf4aC4CYzQ
         B1GPEUl6G91LrIXZQojABnmL2z4TP4oWUTyXRzsWS/eCEli8lUVmqJ8713H272p+bNsu
         YWXA==
X-Gm-Message-State: AB4q+uEVVNz2fR1OuMsxTfDh34Xij/NDQa7T7yAYVBopdbvCrzDaWHac
	ojtLI9LiNrJAcL4QGqpkNVkfVyBjMigQ1EH/NLCHPn2NGr+OfooasDzr0S1RojeG0mpWgHjzqvW
	JopASjR5hZTf4
X-Gm-Gg: AZFdTZfR+7Kv8qfkpm3+ftO8hAH4hy33qyDTPtJL/STfqSJBnjhjuvzjYbsnhwOiFLh
	d2nB3rh17bIwZT16Rn66t7ZzWhbDW/0GXRlTBEYEpcWJKg9fZ9UpKrjdM94frgrOFO3SmIk0LJ8
	T+i67E0alazTWmUtbL3nxbOa+OH14YjsQaGdb8ZSkE8dmJwpBPZhqm2hY6ROf43vYhuLt2qCuTG
	4hQC3ePYNmcg0IJlZ+YT61aEEh30V5UOUHSOmezfLbXADwE2sRdKORJDRRoqIkb/66rWOuiVc9e
	jCmz+xKZGA32ohad19ultOf69AxkTMWurRxAoZRCkP5Eng0OSnoIyFEuzZVmybPvCjprZkdG1Cv
	/yv5aj0hA+z8QJFwb1M9KGhF5kOik9xcyOTX5wXvsnc+s+R6jNpT44+qXDXbHwdftN0hkrp/uGs
	cTvPA4k9PdwpRrd4C29SiA6Enk/FYNKrK7ch/HtnagGlHHhAi0tBfn7LbmV5XpLiVAHDl8PoiU/
	Y9pu7h6SBd4NuC+1znt3kEilbjEXc6MLbW+DKDzO/C7ITudjvupcURQQpFV7IuTFiLyqX4GfAmx
	cgHLWwRFj1PRXM/ymNtBeYAHHRNhX8CtEN157ycN5dpJKvGFo3G8PYP/6fNwvgxFRYlB1FCQBlv
	Xp8WwQah8C/EBUP8nxinllFIBD+FH/uRqB3tTdPcKoW+/
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr225872975e9.19.1798224370608;
        Fri, 25 Dec 2026 10:46:10 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm418438565e9.2.2026.12.25.10.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:10 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:09 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 0/4] test SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <cover.1798222590.git.lars.ellenberg@linbit.com>
Mail-Followup-To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	dm-devel@lists.linux.dev
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

These tests cover the kernel series
"[RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block devices":
https://lore.kernel.org/all/cover.1798220518.git.lars.ellenberg@linbit.com/

The kernel series is not merged, and review may still change the
interface. I post the tests now so that reviewers of the kernel series
can use them. Please do not merge them before the kernel side is
settled.

1  loop/014: sparse backing file, offset and size limit, stacked loop
   devices, truncated backing file; a small helper program checks that
   the file offset of the backing file does not move
2  dm/004: linear, zero and error targets, stacking, table reload
3  dm/005: dm-thin with discard, snapshot and external origin
4  block/054: memory-backed null_blk with discard, bad blocks and
   write cache

On a kernel without SEEK_DATA support for the device, each test is
skipped.

Testing: all four pass on the kernel series and are skipped on an
unpatched kernel, in an x86_64 qemu guest with KASAN and lockdep
enabled. That guest kernel has no CONFIG_BLK_DEV_ZONED, so the check of
a zoned device in block/054 did not run. The expected output assumes
4 KiB pages; I did not test other page sizes. "make check-parallel"
reports nothing.

The tests and this text were written with Claude Code, an LLM coding
assistant.

Lars Ellenberg (4):
  loop/014: test SEEK_DATA and SEEK_HOLE on loop devices
  dm/004: test SEEK_DATA and SEEK_HOLE on device-mapper devices
  dm/005: test SEEK_DATA and SEEK_HOLE on dm-thin devices
  block/054: test SEEK_DATA and SEEK_HOLE on null_blk devices

 src/.gitignore       |   1 +
 src/Makefile         |   1 +
 src/loop-seek-fpos.c |  68 +++++++++++++++++++++++
 tests/block/054      | 127 ++++++++++++++++++++++++++++++++++++++++++
 tests/block/054.out  |  45 +++++++++++++++
 tests/dm/004         | 128 +++++++++++++++++++++++++++++++++++++++++++
 tests/dm/004.out     |  59 ++++++++++++++++++++
 tests/dm/005         | 104 +++++++++++++++++++++++++++++++++++
 tests/dm/005.out     |  49 +++++++++++++++++
 tests/loop/014       | 103 ++++++++++++++++++++++++++++++++++
 tests/loop/014.out   |  43 +++++++++++++++
 11 files changed, 728 insertions(+)
 create mode 100644 src/loop-seek-fpos.c
 create mode 100755 tests/block/054
 create mode 100644 tests/block/054.out
 create mode 100755 tests/dm/004
 create mode 100644 tests/dm/004.out
 create mode 100755 tests/dm/005
 create mode 100644 tests/dm/005.out
 create mode 100755 tests/loop/014
 create mode 100644 tests/loop/014.out


base-commit: bf3b597fb2a5e600044e2e8bccfeac84e29406a2
-- 
2.53.0

