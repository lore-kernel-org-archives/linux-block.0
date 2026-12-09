Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798771;
	b=UKz+51CgkQfCU147PrQkO4EC7CNBKZtEPXSx19tSzCMpigDUJobRYVuzKZ4bY3I20FZK
	 zDAXW8LDlyaJ27bh0hapLL6RmI4MWSwi+3gR19iGKWd2/TmJWfxc2PVvVjNMJjTKg3j3b
	 +E/+UqUBodMlCeOdqnXaD27r5er2D6LHLR9OhWxiyUWIdCgwGYMaj5Y2/RUsZ9yQHDwiT
	 2TEVVzAOj2GVGoL9QZHWmMBwP1tjrubP7ZzgjE8adn0Crzg+m2zvYLinz2v9eSDtDIDdS
	 Z2zA1AG2/WWpNWDzS58k/nr1IjvfQVy9INxuFM89DwZBtZ1G3bVIz4tUnJ+UvSloedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
	b=X4xu3z1BvXUkJJgeKhfCo0A+IMOYFlhu/Mi+rvdMfd0mFoMrJsP75SEpdI0aATz8ayAT
	 ri3Ht7/x7iAt1iLgaHRAkHzDR4YV3YkT59tr64LF41xPWK7mXYuOX51JceUb3kbKiv/EI
	 9kwC+Nq69xF7JuxCzUHA9evSmLSlFw7FB5X5ZKaMPcTh4wz8bwPs+eCu0/L7q3LdtkiPF
	 m2G2cYkK0T2F3eIH3v/IctJinkpMvDMK4fxy4b1FyehDTjb6eWiyzSLg38pST8NkPGGkf
	 tViGOhKPXX32Mf/W8EeC+vzSjtbvc34NkelDpbhULEi8jcDFPqYJavOLq8ka7EOtfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TUD+DeB8;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5D6606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TUD+DeB8
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso963068b3a.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798770; x=1797403570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=TUD+DeB8t51sKb8R2UpDiJPrDP54XI80B+Gsa7FpHptZH8bqxj93fq7FROO6qIRgbl
         UyNH57gy1+EMsZnQIWPQYj8tvCrTSESd5y8PqzGCmJW8Zeg9/7/EAY9uPtUBh4B6JsP5
         AYnfkyhtAMzWxc/Pb54Pc87/gXW7z8Q3ZawDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798770; x=1797403570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=dEDkt6ZzoGkW3j8MuHbLDn1SoSkmCtLxfZZXxpZCXk9OKhGy8hP6Z3ynkVpOih1Sl7
         pN0FCtgR+Z99BCAp/+idXYUxDesvsjKMp9Ly2aY7vesQDZs2VPw3s2UoO9/GcwbsjM6X
         0mwEeWLpwOKQGZRrgGMMey7ekk2oykw+0LYfRZmKRBWQlVshn56cDLhcp9bEIHpgyvXh
         I6LwV4jctcDPbrFJQcTyrEWAcBpTnnE2J+vACSgbii9WsjvAm5NVnhbw4oBgI2qCqNvJ
         UJ/Ucpyi2ZEIFaHfTZRXnsKtGGeXs4lg68pz2C2ObOkVVQcNdabjYq6pFuN/EFESMwHG
         U9kw==
X-Forwarded-Encrypted: i=1; AL+hErE6tU+6+hMd9GwM3/mfnNGGgUA+2FU8g4gB5TLOrHX/E6UKKX2FAP578uxskeDohIFWf8wtsGsE2jpHkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5axA0MdaD98RV7o2yzXcBN31/UIMBHdj9Kn2ddZegbbDMYKEC
	8rRE4dNcIIHDg9Ij//52w9/CGr3lI5b9zYLzm4WYDCJdN4xla2xBWbR23qaeYSYdbQ==
X-Gm-Gg: AZFdTZfCpMfiCT4q6c7L4WLikm5rLuPu92Qawqa84EgvnSe2QV+e8xwz+Zt9vfgn5Di
	N0Y428QEQNWki6KT8KmYmw3kcaWROoA72B2eVznYoMiOP3uVIVmPV5isKraohfK7T9Ybhr8VMN1
	13WcHix8wnrRwY3Yh+XBqoK93TwXM/fNTdvqS4Vwz1PxjUO5mE1agKrW/wQ+kwoEXNMdf9z3jiP
	PyW0zzAddZWIdCxCCTcJ0oQPJv7AWwBMhIrhBsVasa4YjveG6FkmaDDmVzoeSJAn6S8x42eupZA
	WZ6xxwazaliHqjW8XPxCDIOyjtV/BdPr80d3P0JhTqSw22uALtf7TPGzxQLNO766AmYPLUJNpdX
	Fa6VpvgXgBlPr6CBW8t9EU4QGRcIz/+DeGvyg3T9Wm/yI5LAZMXvjLaPiJfsWIsEo/g4O5IZHJ6
	fKfN17uJuVKAKJuZ6MMNeZApx37jU6VuQoqJw4mcVd6m++ulvmjdvYlgK/U8nYnH4N9Sx2Ow0Tm
	4dW8gYuPKJsJPNIJtg5aT0qbj4Nhq8HWMCV5Tkp6JeNlABsa8SqI2bv7zZ8BzedSmCrcUVHFJng
	Az0gv9AsrwTuPBRRIDSMz4R1yaodJHoDS+NfHUYoIRu4sdZR+xwdvswZEt0514TsoT49RJXrfzl
	LuHfP4BmGjip2WaLd
X-Received: by 2002:a17:90b:2cc6:b0:3a6:e159:a229 with SMTP id 98e67ed59e1d1-3b84c0c97f7mr4207515a91.49.1796798770428;
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Wed,  9 Dec 2026 15:45:37 +0900
Message-ID: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v3 -> v4:
-- addressed Sashiko's review comments
-- what's still under consideration is zsmalloc threshold sysfs knob,
   routing it through zram sysfs knob for the time being

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 +
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 173 +++++++++++++-------
 6 files changed, 172 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

