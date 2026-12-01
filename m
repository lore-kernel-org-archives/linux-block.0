Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116034;
	b=mOIc7MQDAFJkaHzbNTZbDEXTTpjFvuI8Jcjnoz6QR08NWhVOpxbab3d2wzdY56kGQv++
	 yAtike+Qqy3SDM77oVkEx4srcKmOYtjHK5wUsPj144KH5FPLRGxeHbtbhHIFFBoUNgo+a
	 UxltvKEt72Gyq+pdsgxiDm+4lvD3ejeu6SArGmqYU2Op1aEv4xNBRwP4E5KbEkzl4juux
	 DCrpVEfiqAKMTdZR7EZj6VYkJQ5yipoG6tOkiFnbB02SMArPYhA/cq4FM43gf8zRHs3/m
	 dXNjnnRSVAvKxe+YAv6sMawpERlczEGKUAmbWk19OEmXFGVgZI81MQw9E9xT6oA4TzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
	b=IKbhLfTnQBfFPMkpvVCz7wTlONa8metFUETpaBsZhJP6Ut2fdrUAkoMF+4IVTtFArWP+
	 AO7SucAVtNd2PLeDn0Bj0W7n5J1cwktrZm8aPqCsdsHvuAr710lptJOF4JUEHoSXmZPhJ
	 DKz6BQm0ATLv+bitv9SVWWot5tG6sDpDJuOzk/eygTgC600EkHaLIOmcRwXdHuvlRcci9
	 Mby3xa/6lyiWc+JBYQYRasAHJAms10c7v5vK1aQluJm3E0xEkJYZDIA/+CQmiOTI6BBe/
	 RLuMRRWsCIXbq10pfaSTtg5dfUt/AadneFV2FIq7eHq1d/2AdJbIE31yTjj8AKJSiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KCo4DfvN;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80264606A327
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80264606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KCo4DfvN
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso6077601a91.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116033; x=1796720833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=KCo4DfvNX2qgcPtH8wJg70cuxokfl8mrHAfqg0irDkijJ8TOMCxbnrTSSV8W5IHqXL
         Bthxt1HumHmL6IbNf33N0p6BVrPTeYqL5SnOhnGif4xc1N8Gqgd34rBY0n5KcufJbaky
         3TwgxRsEHNDH08WQ4tR7+fSsHcAqXtufuln8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116033; x=1796720833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=p3MvehklttFJGi90li0eiyRL3tkWglahpyIZX1/WZL/94P/ZB+5KaBxCJwHJGAuBJY
         jIgHF6888bZZ4u2632TKPtf9uAmXdIV1RcVJsBSoDwbli3nDIM+MKpHFA+Nb05UgKNZg
         GICNUWUK8cZaZpOCSLp56TteC3cyYoZAOLfi9/zS6RThwnm9rKN77KwfMYzt/NrluKFC
         kh5mivM323ZrrsZdtwxXqmcIaiJa3ZCRbhfQf5Ig1GkaCSQil19sDM+EIbNoI4zXBv2Y
         6zzrJA2sAV/13FZVRfMG6seAihz0s90g++rPqHLD++/sTEDLFFEeYWELRJIkwCSO1ilU
         e5eQ==
X-Forwarded-Encrypted: i=1; AL+hErH5zAo0rSkVCKbKhp70jomtrgTIgZjjBvPNMRgUMEOMyZJQPd2/Gr2IYU4kLmyHFnUX8XaZbvNMRgtqww==@vger.kernel.org
X-Gm-Message-State: APuU4Z/r6BP45c815XD8Kc71BgaZ8RBvq4zaly8BkkMOxMPw2ENoWlES
	O1TRJvi77x0/rzk0gs8kb24gWGKxz4ReQF5XJs2vfnOHVAM0K8GAAaebYzWos/+k4w==
X-Gm-Gg: AZFdTZfLmzvCgj+4H5fQ2b5x7cOQG/agghMAiQEeXBL4hkMwCWW3K3qmWD8oDcri5ox
	HlLz+RTayMafKoiWIEPKl29hAAJiT+XHszOftTlH648R2a4BKLqmJ4N+3Bcz0FntsZvm41RjbJ5
	GfPqfYY/yPIVMMuGovGB98m49oEbIlDzsFwVSf4MDVyRYm4mhMu+h/qxiwuSZjiXI6UB5f9Z/sr
	TbH/DxXQs/1HcXnqSboxMR3TeAhFtKr70+kuuJBg9OpcG+kShzTyx/9toUwtJwVPDykanNQw2s2
	nrZCe1nC7DtVBZ2rWnDtKbVMjx6IM3PW+t6Vi4bIBLm0MJD0C+pH3pi0jtFG58smmV77z1/mC9b
	8XbaQMSwHX5EHnJUnoe3auMZe66ZT7HRX0B3gf2Ij0yMFeW5rXfgguJ+cSXO8XFEbLKHlSnJLia
	8n13xvM69zUOFcXBlpnlF9oFiATOEb0Jnt2tJ8ulGnjUNvBF0D99NqhS6pUjhHAhi02Ag8BdI+r
	jdiIOCag8411na89n/sOc4/cDGwJISifABMqUbBVFfiaMSErZwAwJXrbksd+wdO0FOoNOW91q1J
	YbyO1yhTlE09O1fWGR/8KCgceo4N53YCDJqs9GbrjousbIVjtqdiZtkrwlkd4IHYvCa/HYpnq7M
	kgFHHTDkI3tvwHGlcgrwhuDbHJg+EKpEjECDJjuI=
X-Received: by 2002:a17:90b:17cd:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b41c95b6bcmr34800299a91.43.1796116033589;
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/7] zram: a set of trivial code cleanups and tweaks
Date: Tue,  1 Dec 2026 18:06:33 +0900
Message-ID: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Trivial cleanups, like allocating memory only after params
validation succeeds, dropping some goto labels, etc.  Most
of these were spotted during recent zcomp redesign work, but
were not critical to the redesign itself, so they are split
out.

Sergey Senozhatsky (7):
  zram: allocate comp only if it is supported
  zram: validate level before allocation in zstd_setup_params()
  zram: defer wb_ctl allocation in writeback_store()
  zram: remove out label in recompress_store()
  zram: create debugfs dir after register_blkdev() in zram_init()
  zram: respect 80-cols limit in zram_meta_alloc()
  zram: rename mark_idle() to mark_slots_idle()

 drivers/block/zram/backend_zstd.c | 24 ++++++-------
 drivers/block/zram/zcomp.c        | 12 +++----
 drivers/block/zram/zram_drv.c     | 57 ++++++++++++++-----------------
 3 files changed, 42 insertions(+), 51 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

