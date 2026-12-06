Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546954;
	b=uH2RaVQOpO+3CkvPMu0PrIVt+pGbQWHJW982ewN/8pPvl2V+vIOyd95sQ+iMzrwtdRE5
	 IdacNXSsMT1yTJE1bOt2svz4efh1OmRgUHOAYU+y7OPZtUTckfmxoUxsks9Fd+kKmAUcB
	 TThxkrtkfCqGBOAK8fVIRMgLu2Pz+lDGEP3UgP/Q0jHdVbn4ixT+QrqoyDn5R+K0vvuvn
	 TbdsbYwdOv8RU4QtxSiducivQ0Bzw055ed93bRK8Q/c1lGSg0RxSo89kYZPKOInDhz3hQ
	 g40q6A3KQ2rJzUzWcPUPMrU7XE7+QeKCc7nce3MBY0Xvl9c6dZV0CoBNDILh2aCbPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
	b=0VOe3TXH9txiNhnmGTQ/V9WfP0mSUIQgR+rlCzdtlSposGNPusQZp9/BvtCRRWOBE5AB
	 wne56ZE71tE8kUzmoEzaQQNW3ABh4QFUKOgGmh+YDpGQtlwv0PZY+SO2GDShsNFgX6jbn
	 NZ7lMxtC0QvuonzSXnQ4xPiNO36KeTvD5GvqQnoYPRO6zZkgWbduLIDad0zketUqR216T
	 QtWAyLxQxhhIiY4CHSIGbSmvVwYWicy8+w2/quGUOV3j+o6wXORaDCGVPVpYuNMQpxU7/
	 VkXWow/OyYk2Br9nHIWcU7T7qk+8/k07T6L7AMIlw3sx1m080R5k6bccNTrdE7aKVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k7giDqj0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807E7606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807E7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k7giDqj0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso2873357eec.1
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 00:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546954; x=1797151754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=k7giDqj0Ev9N/3RHtcxsK43toyQIH56MuMh3FiYI43rQRi90iSEtaUnECUxnJVp8Pw
         95ZbTKg6uPDf25aW86z/3WcXOs/3jmgNKyu/3uJXms65cH/ke1h+rqky3ZEMIuV5/qI1
         KAPVFFSHZy9bsALUkdi54VmMhGjQpunfw7pN4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546954; x=1797151754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=Xrx0kQR4oqjVYtj0XMpBmxumJMfYBumT93h39R+rvQMwLt7oYKtnNBrJ/jBGB+cY8D
         bHliGS6eWPDgIONuBAA7l9OCXgW+aPvuMLv3PuQi1R50qInqJhsR2KQ222un+J9paLeZ
         isSwY1Rs3NUqlTA46XDWyVcPK1oR3xm7TjCqIH1porrV96mDWPf27lrEhGMC+6ZE/c10
         qrk8KjiU+TNZzsKNGEQm/2UFIaMNs6gf7MKxCmHS/aGBS3d14zIksNjUnVU3DBs/oYr2
         m09lcGypEWpSY2BUnLw6yNwlinZ1vPl8rw4e8XvrOEVdWouDvVxwfCErs9+QK7zy2lSQ
         XbvQ==
X-Forwarded-Encrypted: i=1; AL+hErHKaJorxBGrqf4+9WQtLnNticrWF4CvzP6KoQ6oxPv/1w+b5LepEg4hWfBls+NFDiopDP/ItEuNn06Yuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMY5oc3XEThNITkwwtTqxvD4HbGkO2yJMCZUtWlIrOKhSfjBgw
	hFpn0hY04bLaoYJGAKdR1EL4l/hVY4pcrzypMpQjWsPfVJoL1siPWPumQ4F/9Fwcqg==
X-Gm-Gg: AZFdTZfmQrC4v8eJYkf4S3bMFBIFA+U+5HpTRJLlKtfnMVFmvqxrqsh0f84rjiwhz5H
	6bcr9AEXg7KyRU6DQTZEpOBlIriG5c/RhPaSy0FzsMRpX7+ujlC/MV6dLz2r6F3ULoI7D4q45h+
	Z2UwSdzEG46+7TNFbJcGcRTW93D4LHWEAz4BLU+YYA/WYO0rG/0AuO5mMzie2NC8yI+GNVLoJbJ
	25gA7niCH3XxLb2Xs0Nq/Eswzc5dmtY3/OmKl5e2r+Z0SkubR4etuMAZPTK566kvJ6/ddffwPIY
	3CdXOF6C4dLMhAdTJnNK9eGt70N8JEAhsewtmQRMn7/QpyawbYKB1ikvCVjKjZFktbb5Vqj6V+m
	i7HJAEuy6REVLDQ0yWP7Gly+PTkxv+P5rc+FcJ1/SKBLwmlplvtcb9yPvQ1LndzIIBoE4UqB3q8
	3JIXuwaXyS+WNp8UJEGgQTXAIzkFmUz+WKkbKLtK/9VCeVaWxlAjLHqWmil1yi24O7aUxkFIKev
	Om6rr2UcTBctLT6nPNFDg18QBdIaRKKCnEbDmZHKUog9EDm4TUA6kril4lQh3A5JIEBfjssjdpD
	r2i7FPIsmOdfEEmdoQG1F/uMQK2rx/STlVxnUcyyMWTy1Kuq965WZd59c7G0EzvMdbH95AQjvw5
	f5hhX3yJ5KwLJ2vo1iZ8=
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr10594289eec.6.1796546953549;
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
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
Subject: [RFC PATCH v2 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Sun,  6 Dec 2026 17:48:49 +0900
Message-ID: <20261206084905.2849666-1-senozhatsky@chromium.org>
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

v1 -> v2:
- added a dynamic exponential backoff to deferred compaction
- updated kernel doc and documentation
- re-shuffled pool members to avoid cache line sharing (Sashiko)

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 ++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 167 +++++++++++++-------
 6 files changed, 173 insertions(+), 54 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

