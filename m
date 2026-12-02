Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181411;
	b=VS0yBOP41WIvUibZVgch6MaDeu9qyjmbgKla/0s3g6eLGTkUWHjjB6I5C9a2yDfOQp4J
	 3t/6qrw/diJzpULRHS+KCemOu+rhzaJrLof1mjLosFlwXrVuseP0kKUz8tAQSG1Unue7H
	 YBr5IASfhOSIeeyBvbpxeGGdT0qa78FV7kwL5Kp4mq4gIU/15lBNE/sbZSlODlioRd8nr
	 KCwa9xm18imuSmxXmsjlQNUWfxn9VImDoDTfqm9WkxFy+uCGsj63LtKGxWxh9GZ5IGrwB
	 fqEapC0j7uSIxNfLgG4AFXou6NVRmCC2EjMXgAoFmTIzVWsZvpm5uBKNbMidCe1EJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
	b=ap2X4Dw6Oujy1d0+gqHAF62B7JSKBMGhbdkShSLCAsyLSMvYptb+kigloOUs4gEuZl0V
	 AMTmKKNoJYkHehoWwry5uiv9Vh1V7ic9vaEwlyWMYeQerIRuZvHqXbtgELlP5S7lrO3mE
	 2NGYsaZljrKIw+KAlU7LKOVZM3BUFzy+MdZ9L3Evyp+uwgTxRgYse6pqzJEDoqBF/D0C2
	 sVWtf0vX8owXnzkFxVTsBpR+VVcYNiZOvm73SF+9CaW6nkP5PjTTOu0TQxxmYoGO62fDq
	 Pc2orCBfqXzaxWqOy3iV6Ui8lTE7BBgo74sci1h35/tz4uKFT2yYQ/33dTrK73Ij+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbqZRlOm;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2729C606A32E
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2729C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbqZRlOm
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so94050745e9.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181410; x=1796786210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=wbqZRlOmGI3Et/7Kde11goBqZoshwgqX+8fTQbLkysREZXL4xsNuVjQxcroAIsWioG
         UaL1OfZrGCXkNL+w8/jrGBZVmv0HPLED12RitroPe2A31tT1qptBXIu6bwWAG0wtkrQn
         eSvi74Gc2KVf/0ELZOoQAS0pB0iOd9hw5MtTC43VuGtZ1UrLaL8YPFcM12gI1fp5j92Z
         sHi1Tx+c5wCPWvYHx8JtlUx/GEMQjubQIbX4t3OHGLrVFEDzgRFFtTSTtkk/vP3V6N52
         cmzE4ZY3wqviFHheaU0W/GOuo3pN2I3i5eA489rAnSfYvjS8co7XqndaaNM7TV3e4XmP
         hDeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181410; x=1796786210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=vUoVJqLIq+2ECV71/enmoyAww0AGsVbXdKuo3r0lcR7ti0mWQ/iVfgQuXDJKSxpdib
         qR4PISA2CllAvJx0CabLBVODukMiaZkBWP3UVH10NgxRTeI/7c7j5IoEQ8Iz7fOMkb0d
         s9IDUSpIy9BFKXuyz2GIVHx+VdbaTHoS2FRKpTxQwoHcEfgprOTnJ1ZVlr3Wn49Kes/5
         yPnO88D4lIM3U9oCcRsVfQiPKQ9X11r8xx/JZapvCYa/TQZ3t8ntx53LirXQv491JoJK
         09rQ5xwWWXYmB5iamt03L6agc8a9C5bHObQZpKrPZYRb/yoiWGpONQbna9m1trgrMo32
         5CIA==
X-Forwarded-Encrypted: i=1; AL+hErEq4fsKqFKZEy++DiYYF4OA5kEinj9juUdD+ipuJV2Z6ihJSLOhkTEPxwEPCJYXOM4juTuYIX7793pfPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z86EOk3AhD7hJnf2R9jvSwaDDmZ+K5EBBmlA8N22Ws8LO2U+8JZ
	idR9HPX3Un0ASGsj1thyLhLxfZaBpG8RPK154CLvUHwcDcnu1M99eNZ+
X-Gm-Gg: AZFdTZcrrOSWfemwO0kc72WBhzQBTmAxzN+aITYbwINy+i/O8FkXaI81A34VLdSSTWu
	HPJOTLHLT+GfhP8QyZhlVzCp3YCLlJyKrWj2BVd0oQPZ7IOZT1YSpUIYp9eOcsMGzuh8MiVBlhD
	f69Oa0ZqtNYwXZI6LhHujnasBLki5NAcZ0ZwI7PNSYrdmjO4iSjv73bn9kLZQMqFobtGQpOsi3u
	ul7stvx2Q3drsx1MPZUe5CuxYq1xIIfHmBOtI7c/mUpTyiqVbdAGWPsZVOzIj1X3vOj7bXMCvWW
	FgOyGwCMVJrUmVtanWb/VworArblZzsetnTDb5dDv0hQRJqFGzxH+dQAW8SsBCEt5VKpWZYaKzf
	zQ7lonPnRW9MWlfBZ4E7I6pOO5Ui6VqZc2nSLiuWJ9QWg0pXmDD2IlDhXxFJFdcHS/AKNdc5UpM
	N9U6SvvvtfCChLiZd9db2dqvKCrwncrqNXCLJiND5CpBMiv2maHMiSAXzXT1UZeJSgYQPrSiFzE
	GtP3k/ZAltifMLyHdgixDT2fxAS2BDmNNf1emtGVzzGLQoH4ufb+e/LQaSlboPzgqTdOBOEx+94
	RFoMz8njqwFjWrJLvW2F/CKcUUYIUkio8Ub9Ig==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr629318895e9.14.1796181409549;
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	cgroups@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-mm@kvack.org,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev
Subject: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:16:21 +0000
Message-ID: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert block, MD, NVMe, SCSI, ATA, MTD and MMC code. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (8):
  scsi: core: Add dma_boundary_page for page-size DMA boundaries
  mtd: mtdswap: Initialise mtdswap_ops with a page size variable
  mmc: mmc_test: Allocate the scratch buffer with the test buffer
  md: Remove compile-time PAGE_SIZE use in md, dm and bcache
  zram: Remove PAGE_SIZE use in preprocessor conditionals
  xen/blkback: Size indirect_pages for the largest page size
  null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
  drbd: Use PAGE_SHIFT_MIN in preprocessor checks

Ryan Roberts (5):
  nvme: Check the DSM range buffer against PAGE_SIZE_MIN
  dm: Initialise swap_bios from the runtime PAGE_SIZE
  virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
  ata: sata_sil24: Use flexible arrays for the command block SGEs
  mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required

