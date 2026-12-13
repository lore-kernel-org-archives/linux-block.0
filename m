Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177165;
	b=hFhiIDV+MoiUIQBSzPTbLjN7VDTpa9t9s5vHREJmIKl8xpjcDwvkqoDTFWAZZMCU6BPl
	 l4d+V2pIz1Di6kEzdD22Jo4tDzVc4Up9HP+IAoK9LEc2LHFVjJkFYjANympphjfj+tHln
	 jI88Yoo47/IdXnsnAH9L4jkkkuX5ZvsmTAhjw1NUzw3LigaZMQ+do1IJPE7mwCtJQkHDY
	 N3U7udmY+AmVDtSyIkOqyyjX/J6QvYhWZuIxhSMxNOibIKPz9CKhqNmiFGvUXMyYEndDf
	 syRfjSoVq4T2mUdHiQkqlbGPY1aZmJnyD8BjMiqWmHSv9qcsHTwiP9TnZymkRvPj0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
	b=h1OqIdLs4id5Xbu4aPyp7F+UdnDkpaOtnSwHnBZ6tG5IS59xxfWzNLZbIZDWXxJmY4el
	 +06ohclALZg3nQOaha/MF+WwSlMGS4LnPSW8F5icxwjKLB4HduU1jWc7vxPMowMzNlEnR
	 DMMX8GclPxu7EzIUrCH3zE8cMsWLsGjTyByTPhhwkSzDA5Pi5bixVO0o1VnaxWZMHg9E4
	 tkSr19e+PyaIdDsW8yK4bjoO/2ywi00jqaftnetT+DSuJtwGvzkp6AEb7vMk2PkFYPgPG
	 5g8yvhIuAKekNt+MF4CtChcVXGrwT8gp2yUMHrzOgNNSGS5mqf/OWuJihCCs1CS9sqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342D2606A32C
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 15:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342D2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d59aa5d2so16910986d6.0
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 07:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177164; x=1797781964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=S6ZRJuVbr3RA6A/YDhqgfq7K8iYCqO0CEXL+j3JDFrADLbt7PQHXLdQu+naC8Ks6bp
         caJFgBnIIY40VPpkmXnHXzFZn2/+Licbi+3OvvgiiLmY8ALXluk4HR/KDW93c+Ro1SrR
         v2WgGcKC0jOXeCfhNl2Ud+5Rit8kSjZsM1/ZHstE1pRBaFNsk26vNT0BEM+XHxbnfZi3
         56UHuthgTAhhzg8jkK3vLxZjTYD+teDXz8WS53GIxFml9aIJxng6fTSdiefGOQGWOrrr
         WviP40++IW8hEE+AQNIGogxYIVfBtRF97cXYtBuiHg7F65Lajsksn6mnySz9FZmpqlBt
         wLyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177164; x=1797781964;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=I/YALmBzNFMd4x0kuWLZuLk682pAykvEIjxJ6l0+TAlIcG5sJrbvuxWZDcXSLBA8zl
         kzfzXGp4uObJfMaOVRd0uCbETSpoVNgplOpyt5bKfqQOE8MR/Pu4oA6Dso6xI6fh3iTJ
         Q3sMCNwHzRNSbpAy6zGen3Dqs/EPXUtzqaJfE0ktxohDoNI0WhBdZ1igJoFHXHVgJqaY
         lD2PSZsXkNeGI33kyv/s5tUleeNRGPJdqBOH0mVKdcAMu2mgQ1n0ge7ph97QCLULXNkx
         wGc6ksSxkMmHXN5z+UbOpHZHvPowfqkUPm9SIcYUmFkbx4lKkKnMGA0ZUUlLervG+SXS
         YCsg==
X-Forwarded-Encrypted: i=1; AL+hErE2kOxILP3sSkSH/64xtRmcLlUQmsm4rQA6dBCqdKAAvsN2UcuvmyEu02fH99mOKlA6EMHg/c2oHllfiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGObVQpxfCy7TkwmUb4/s2zIj9hi7vDK3SvObOsVx9y09C4zIy9
	EHdypKAFnPqYiGo9Kneq3A86GHRMPQYyVgwEyrWhFSWukv/cVeRD3D0o
X-Gm-Gg: AZFdTZdKOtyKvKq6JOqLZ5YG1p0GhfmUC/z0RxklwWEfD73P52hHg+kQg8HyA0sQ2eB
	+NBxZpd9RVqPPdTNwuv7s5pKj+JrcwVJbT4xpesQEIuc8+z1tSrnyqA0I0FZx4VTMCMBiPgHV6Z
	ChxmoPhdKYSfyElF1WgFCU4ufR00CPuWkE+xICqcEQHmtSVc8Ifwznh6UKVaaLreqzzkFfW1T0t
	mGgLqOV27l/axWzl/bA/Wr76U2ZRG3ICbTXqlbcrdeslqR3cfdy5beGWDQmUxYlWmy0JgQAKhha
	iaT80v2ZMlgrmuLW9lN9PD0b6dLLz+5W13BkA7f8DnTl+UHpsTm5ZbENnpb8ABoyxfNfnf+5FXz
	SR694j1sIQE5rPcI0y1ws9NZN+Ua9YuZQgGWsHtPJWr/W8f0V9MMxsCzUb7F6boSTuFRz7R9lli
	8Oj1WnE5D0esacfoC7R0IeIjlCw6nOsIMvnTs/zxE2zYU7yeroHB2sipQ7uXla1jxNgBTFDT+3W
	l8ApgLRkFAIXlHhH53dwoZpdzWThS2sji6QWl/USxCAq5/AACQNfnmFUe15+SJlOeVnMC8m4vq7
	S0V74ClALc9gjFaVRYC6p1ZqfWFco4n9ljA=
X-Received: by 2002:a05:6214:4a09:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-923fc14d81emr67944756d6.50.1797177164157;
        Sun, 13 Dec 2026 07:52:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c9fceasm15977826d6.42.2026.12.13.07.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

Changes in v3:
- Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
- Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
  echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).

v2: https://lore.kernel.org/linux-block/20261213140524.2c30e5e4cc5ee07f@gmail.com/
v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/

Tested on axboe/for-next (c75841263e0c) in arm64 QEMU with LOCKDEP:
test_shmemzc_01/02/04/05.sh pass and skip-path cleanup exits cleanly.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                    |   4 +
 drivers/block/ublk_drv.c                        |   2 +-
 tools/testing/selftests/ublk/Makefile           |   1 +
 tools/testing/selftests/ublk/test_common.sh     |   4 +
 tools/testing/selftests/ublk/test_shmemzc_05.sh | 132 ++++++++++++++++++++++++
 5 files changed, 142 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.53.0
