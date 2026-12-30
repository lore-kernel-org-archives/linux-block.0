Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645618;
	b=ScL3gDKu9ZqBd5HkzTYMwdE3PEALYR5ktbmXALkG8b/nVghxbgLAqz+2RIhYkMjVlwFv
	 N8Gdt/payLqDFRJkS3w2g9jd6sohdbJyma16QwCHTy4LFONOi73F4g/YDOhNfOazAg0LC
	 Cm4jxaQYuyentVBo8n16/Ip72G0qXUcp52Z409+B7xgfhRhmWUnvG9H9e8CL5l9UP1PPw
	 KaYV5mGkToCbpMHBPG0ef73O9wmwCc9tjFmRvsr6zj/DwjEh4r4XyhhTUbjiUhZHcV186
	 6/aeI1DfRHO4CIPm0llXuZqNuDnf822QgTJo6WDPqsd1PVQyOEAb4Vmyf7tLGAXFZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WT4Smyx7971feWJBhY/9/wAebQ6C+mrSMVPoPq0hXTA=;
	b=XLaNPMIsUZBIV9SnCj8zA2HEGARqFgR+Aw3u8Hlr6+SQJ4cRiivA48+dJO6PL7i1pQqC
	 DVwEwP46ZqWUsS106rQQ716HJxX5PM89bXR3ZcZEbASzqaVckCNlhCZmN2EDyp+yXc9u8
	 YLo2TLGGF/fvp4TGrAv3EFLX7DXZk617kb1nLaNAIRmApx37RjzyVz4onEsFbQ2gJoJDh
	 NtWTvRXmDag26Su7UoV0pF+PEtPU0qCFIayKSkLLge2TzpiLSpOdPM8IF91zAowig5uqH
	 Tg1nYERuCBSZ7yUgAMh0YaYpiIvhWfYpcIJtQQeBSOXLn1/cygaFbn64zooLeMgSXQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwOp9rEU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96571606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwOp9rEU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59b2ae0f8so8966885ad.2
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645617; x=1799250417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WT4Smyx7971feWJBhY/9/wAebQ6C+mrSMVPoPq0hXTA=;
        b=FwOp9rEUnSEawTCtdTl8Rlk0FCblCYVzbN/LTJauO92DpXm/qsv7IZ8o0c98e7V2ws
         RobKqY7u8WFJ2w5appyitA99mZxRAs80HzztgFx/8/LGlnYM4uM4fTu6MegyDTE1h2v0
         ROmm+rFeaAKEFFbd0w4PmbVNhRpfcxpsXbBbC+dT36eCsjFwTztiBuOF9mOhoBYHu6hd
         zS6V0Q2YOfhnr0MxkhGAe6sznZ+QGp5/73k85hv/ot/wnid4vwBUWVJKQTTEDBELrq8J
         xcdyriq06nq0hBMxndJ/uy2hvsN0UIbbfCW3+fFWNdBtvk61Xcdds8v/+t3N7rC46b+U
         89hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645617; x=1799250417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WT4Smyx7971feWJBhY/9/wAebQ6C+mrSMVPoPq0hXTA=;
        b=EocBw7If9mWRrDyiangX9/s/iEiHMms8tPRrJWVA2y9Efm1EJTNRhZHqjX6aPXUh/G
         BlFzrWANXJLd2MH3jmci82bNvK/gzK5pSGqkbUL2T4YlpPKJqWIVJp/aI0A/Ge7W5CdV
         /ZsgtcOq8Hng5yncluyKMppSg5wvLKdGUeo6pqEOm8U1g82gmEGraiWyfLrqixYaGjnD
         wu78ejkzRgcFtIP91E/t2JsC4NBmnGxNvPPMN1Q+BFODPcvgCMik0vMqMH5JyBMxjkdJ
         PgjXhqXbObvgvSOVfsKh8fN1kfsT4o9hKZ2T1QEU38imcXoPcvgVXvKf1/BWx6WNSQxq
         2fgg==
X-Forwarded-Encrypted: i=1; AL+hErE8+2UsEAFQQGt7v4SPdDXViPGrOLH5vp40WcF9WMRUWbSLqFnS6V6RoSWL3rqoTj1M5GbQO3qL72Ld/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6mpX8pfyNocig7RFF2diCHZrkwtlkAq5B70sSdizJmFen54Lx
	Mt31sbu1yX7dp1NdfrcwtgCv6VzK9zXBwRdcZdhE+2RjqCJw9GLPAC6rCaCadFPAkGUkig==
X-Gm-Gg: AZFdTZfl+gBO+TturjuYDjzc8xTP7Py1YtpmhsA6Rsk8NWX1n/nKk0/J8EzS0+sF6r4
	NvI+8IczBDt16ISnAxb9b1+z0a4BjGebxuSNvlH//YbcUeRD6nb2w5q2yspDRiAgiylb2Ch/HGm
	CYSOyL3958+S/Z786adE8xiSAZ9+kPM2Hqoj0sjMlzsR8P08bVQmFI+cf6YJ3fE6OpHUztZshfR
	+DAcA3/HndqYZUKVqUUt4/XEXP9ZsiHkuTt/70dYAb5oWUhxdjAyRA+jd79/9K3qW+ZJjRF1bM4
	kZPkJd3HLbY9+jm4Js0QwxmZUAnTC5eDwM7m0yXx1rUMPyfbXGGkV21IdlQKXKhvnx2CI9RApUR
	UajhX52f5bBOOWyQVq4r7XpgADJ3pKtM1ePaarGxWc6VlJ7teSogOc9aedTXE8xuxOvFTxI4EmC
	H5PSFBDody2l4wzpX69gh0P1979W6hQE2fGIqB8JKiQmebGYDSXNidStGNc9kOKq+bgffDyb+pf
	kqjqugP7Fhr+a89XG+MvyxT+kdEx8WLVQdl9XikIXRB8I8gblXammbtCw9lw/J2RdPQEWPi/vKa
	Ws31Fd4n0QaNRKsWhToQNxiMkzGIljjAVHuKfpyDBHMzm8TYac4DocHzUz4g5isB73K9kIecGVe
	cL2my7m+QIbsh3vglqm+1zAyvMNWmR1C+19ipnnR7pKL4Y5qeHopbfO0+z+OZVtWxxxXfgdUxDd
	xlJNNMKbXtMOA=
X-Received: by 2002:a17:902:e746:b0:2f7:395c:56f6 with SMTP id d9443c01a7336-2f772300127mr364948445ad.2.1798645616762;
        Wed, 30 Dec 2026 07:46:56 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:46:56 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 0/5] zloop: fix write cache emulation, zone accounting and error handling
Date: Wed, 30 Dec 2026 21:16:35 +0530
Message-ID: <20261230154640.59673-1-namsingh419@gmail.com>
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

This series fixes five bugs in the zoned loop driver.

Patch 1 fixes discard_write_cache. Today, data that was never flushed can
survive the removal of the device, and data that was already there when the
device was added can be dropped. The patch stores the flushed size of each
zone in memory instead of in an extended attribute.

Patch 2 removes the restore of a gfp mask that was never saved.

Patch 3 fixes a race in the accounting of open zones, used with the
max_open_zones option. It corrupts the list of open zones.

Patch 4 is new. It does not let zloop implicitly close a zone while a write
to it is running.

Patch 5 keeps the zone error flag if the zone file has an invalid size, so
that not only the first operation on the zone fails.

Changes in v3:
- Patch 4: New, count the running writes of a zone (Damien). It is a separate
  patch because it fixes a different problem than patch 3: the check in
  patch 3 is still needed for zones without running writes, when such a zone
  is closed, reset or written to while it is implicitly closed.
- Patches 1 and 5 (was 4): Add the Reviewed-by tags. No code change in
  patches 1, 2, 3 and 5.

Changes in v2:
- Patch 1: A zone finish is not undone anymore (Damien).
- Patch 2: Add the Reviewed-by tag.
- Patch 3: Without a limit, do not take the lock and do not track the open
  zones (Damien). The bug can be reproduced without a delay.
- Remove the lines about the AI assistant from the patches (Damien, Jens),
  and keep them in the cover letter only.

v2: https://lore.kernel.org/linux-block/20261229144228.43177-1-namsingh419@gmail.com/
v1: https://lore.kernel.org/linux-block/20261228105350.45173-1-namsingh419@gmail.com/

How this version was tested, in a virtual machine with 4 CPUs, with KASAN,
lockdep and CONFIG_DEBUG_LIST enabled:

- Patch 1: zone files on tmpfs and ext4. Unflushed data is dropped, flushed
  data and finished zones are kept.
- Patches 3 and 4: 1 to 8 threads with max_open_zones=2, 4 and no limit,
  that write to one zone each, move between zones, or write, close and reset
  their zone. No list corruption, and the counter of open zones is right at
  the end. Writes fail only if there are more writing threads than allowed
  open zones, see the notes of patch 4.
- Patch 5: the invalid file size was set by hand.
- blktests zbd/002 to zbd/006 pass. zbd/001 and zbd/007 were not run.
- A new blktests test for patch 1 will be sent separately. It passes with
  the series.

Patch 2 was tested for v1 and is unchanged. The series was not tested on real
hardware or with a file system on top of zloop.

An AI coding assistant (Claude Code) helped to find the bugs and to write the
fixes, the tests and the descriptions.

Naman Singh (5):
  zloop: fix the emulation of a volatile write cache
  zloop: do not clear the gfp mask of the zone files on removal
  zloop: check the zone condition under open_zones_lock
  zloop: do not implicitly close a zone with running writes
  zloop: keep the zone error flag if the zone file size is invalid

 drivers/block/zloop.c | 259 +++++++++++++++++++-----------------------
 1 file changed, 120 insertions(+), 139 deletions(-)


base-commit: 8671fbc7b872f0f1c7d3c450b58a0fd61b6c427c
-- 
2.43.0.windows.1

