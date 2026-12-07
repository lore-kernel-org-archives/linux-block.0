Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644745;
	b=ldSMqNV/4IGyl2yP8L2zjsPgwDGVjspypW10yq8oNaAzwQhJqRgzWN4iSRUuN6TTrJ3Y
	 obWW40BZ3ZZVdO6TCpprvtuxX5QMCnWqQC/CN0B/Y/hsXBUk7jSG3ADXjkYaySQQ/Vi7f
	 z8RYqqQfhMSGoghksFk9yeEGOqGbwoH1ozwqo9zFk01wRFD4tKp7K5Uz8q287Vu5VDHw5
	 Lp7EOURY6FHsCqSXQt18J3YkJzj6IVuXANmLszZTVGWhw1Lv8Sw92iFQwFRzKcLfstekC
	 +TtQ8gGbU7miqAVq6Rb13K/HiDdulwEFaFgbnfKy6YefyoSTjmZtPgDsq9IzdHXT+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
	b=5rzRyVjUMTT5OIBS4X1AWAE7nFLmyzyo2mrLNSF0KBvhZAj8zYMYTQJLvDoGy7HqeRlH
	 ITsfyEEHTh26SEQDTz+zJZU43u45amM7Grij5EGQeCKgHSu5502+AmMKh26HRqIlGjff1
	 c9JcLjoHPxOgcH8d5i18k3jSmxUVd1fls3jiZ9TmUEZ+NgO11cEkAR+8C9mel76cZtn7G
	 1sVhulzfkDEzIiR0N4Oga2HfggnkXga+BQ98Xz8AP3J3tn88785bOcHbTYzU/+XJPBUuC
	 HDfRpZwmb9XpUWZeq31MX0Nw7fReQMi6cHzGFU4E1mwMFr/DUpecb0Wh3f+0iQta3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ob53MK6J;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06784606A321
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 11:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06784606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ob53MK6J
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so4548089eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 03:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644744; x=1797249544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=Ob53MK6JSmAkBiAUXDPR6YYIKbUIKVIaZ7oFYUDuS9wAmsAzZWFaHlAvLEtILh35i0
         B/kaRx7SrL+qAiNDxjgQrpeDW+sMYqeengtzg0XOYNK3xKIftJcwtn8DICwI0dQs33aP
         OQMBtmryeUA9lra+eXIF9jUTDWJApa28YdSqQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644744; x=1797249544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=uWwANazMWy2kY0sYees5RjmbyXgWGGe731KyoksZEsZEBI9OOvL7Lq0GiOG+d+Pu5J
         cT5nd9iEZD1HD8W3kbt14m2oWcn08yYjS9FwLuzvi+m+2m4T3S5uE2jHhza8tN7HPWVf
         ly3THP4L6lEHNuB+RhKcXral4ilbOzg6sG5ClWJpc1rlNJrmAZO84zNgYT2L9Djvnm1C
         C7aKhXgHFASbSBY/Z+img4EpRw1pflSEppQa6+9GqaA1OcC7F6ymbS8qt0tAZzRoZGq2
         9izILxJ5DoZ4L3SXMHSpXkJ7d93bfY3Hzoy64sr0He7mQT6MP7S7ZzhEcIy0WFRqmxmK
         nUaQ==
X-Forwarded-Encrypted: i=1; AL+hErGu6KNErPKIhLghLdMyooisI1WdVCtE2YKlodST3fOzMSjl1B0ML+Kv8xx8bwcFvOjJVnM6ofL0zwERGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjU3T5rjRZu0nGV45QWWc7IRC4rqXdV2C0UvDLl3zaQlLBgAoV
	xwWEwFY0FQb6dWGoYkr+B8BcPWbsd2HTNNOK7deEzc20WLU9s8G5ypPHjnDZhQ+WZA==
X-Gm-Gg: AZFdTZcjWRS3f6kzVQbXozUipQbYttI5G6QUYtWYge6dqHB7hg6IjpFT7be8ISPa4AM
	D/AeFTdkoUDC+5C8OcHOFYR0URzv3/heGmoN1VxQLX1uk8DIsh9rOc1cnzmlRL4bYUbVOaI1Ido
	fWpjif/FOUWhtqDosbD3usdVKIwpG/cIxDjOyk6teoBdWyceGivaSrYpZBcOd8DwprP0jY7M0wz
	Vu62MzBUrPRwyskOtKiVl0P6Y1IB1TKadBNTckH2CXSMGl988AZhtYBc6D1THYkycEk9Yt++oEQ
	aHQ77MBTke5bVYXQfL9fqb37xFi8SZ7x2o6i8HDfluS5Y8BG7AoQ1GVgTB1Qy47kg03RBxhweZU
	APoHx6U9Jmu4a9IWMSYM5rCETbK+InlnZilsh0GANgK1Roqex6sTIidd8tcHE5hA16qv8A0sgIP
	S/hmU6vy/jjUG1VmNecuXMfDvK/UTO5g9EMR9krfQYLEBTRQKJJVXGwSP+Pm2qCLsFMi1Bhynmg
	jwqVVYGcG0NrHCk9C41mC8umB0PzItc3DfP+e4l0ZsS2n9NTXTWCiXTuzKJXISLunWOxOfmhWxW
	UquAseGhx8AphymZ/A0B+eNs3IkQt4fos5xPUteS8omV21PG9578ZxhzXJYU2j3loWPzh7BUso3
	FQU62y2L1ZWR+h6Xp7Q==
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr9691910eec.1.1796644743999;
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Mon,  7 Dec 2026 20:58:37 +0900
Message-ID: <20261207115852.49249-1-senozhatsky@chromium.org>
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

v2 -> v3:
-- addressed Sashiko's feedback (mostly).

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 164 +++++++++++++-------
 6 files changed, 163 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

