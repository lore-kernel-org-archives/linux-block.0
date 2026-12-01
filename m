Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116049;
	b=00EZD8RCaxC8p3e0hMj3rGMtUtU8TO4tSkCgaMErzPjuF+3I6a5LPyewG/YUFTE/5R7Q
	 BVHsDkkLAkteTxow6QdW7FDEmotEdK7iwOHbRdQ2/5UuE6gfLbp8DitQZiOnKRmnWC0d1
	 tMjg9dvd9MdvHmrwxAtC8kUvvBFUwHpyXHJnjOJ46hy64oMYNuIL5n78pjRsfaeH47qca
	 iJHNdM1YaGsyBLcnB7fzfbtIYAvTrIqmSfIPBvgmlvroKV9GWP2cNOIWyhtdjjs6jh/p6
	 Cebrmpch4M0wuiafGYt08PbkBL8GdlpRE397BYOHptERE6rtSa/INJ9RsIBrVOVVf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
	b=wpMQjPEW479k8sgJaiiqXVghj6lY5z9bzgET8yV+trhvQw8bJjnhPtH02bzeyjDoZ9gw
	 +wiNpo23ru8mwYxKP+k1ciES+hrhCqS9fp9cbdBiDwGLyCxV6BbPzcHd+3ej1wdj2m03t
	 ht7SAkZTcQXS9+AS7zaBy6XDTEpYhQ8MrXfvkvzVGDZisOWTE0AVcpq9+K/PXc55h5z5I
	 qWGQxvi/jTggWO3pd3FzIp6j3pT3mz8N24H3nVqsHMIKwuHO85qHaMuB17tFhR5d2tbyQ
	 EdHYNlX4V67M5A796ubHbUo4sjo6oXYqcOd7e/1FbqHdnH5OWKVUvW4NzUVmSoAnVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DRyscj1T;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718DB60A2603
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718DB60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DRyscj1T
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1873808a91.1
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116047; x=1796720847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=DRyscj1TpWOo93/PAA6vVd86TO0WkY8YPKAZ2d+O0D5Tl3aUvlZOPgEj3DEz689D9i
         iciATzOUiD56PPFmSy07Nal+ruKeqg+FG8uFhsg/0r7TPVIAh1f9kdoMAH82qVEv0aVq
         x5zFUmQ3UCyizaDn2tM4Q3ztbhi+rp76nBjrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116047; x=1796720847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=cZTdp5TrLtiWukXYoI2IyZnAxIHjdJUBu4xUOarrAaXPRbHtct1sayov0o5RVxBN54
         FzMEGZFfnslufGevu8dmdc/bVGL0KgvNAE0+xZ4AX/0ZlSlUY311b7DPJWieK/WOP+35
         FLE0JDeHbvNhS/WFq4JkyAt1Vq+p5WH7BHblh0cJhuOfnyL+efySVvAhZWjPbuh2XB1B
         LhxwVGV7PtyghmOwtXMGPZS+axPZbSO0mLoR43tuktJ3xqBQAQlLPiWjjTTchdcHllRg
         yNvT1m0hyt7J0SsLQVITOj0jPSNr5GwwfAAOpgujzStOlvt7wumeZe7GEsjrHxZr5AeG
         meMA==
X-Forwarded-Encrypted: i=1; AL+hErFgCrHvHi9YXyZFK7zxv0bnMejCK6qQb0jezNZDrodRIWrbFHm/Gb/Z/rfvyiLYAG7tQluCtHFrUNGLdw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4qmj/Vk6CS7lH2zGkTBPLMcY635CBh52svleyTvzSMfd6K5+W
	YLX9zPCtuITKaf5XQVusSj5TZSEluSTMsb1V26WNhofgsa7hLsV4DhhyC7lrOWLJ6AUPwJUAcGc
	V62M=
X-Gm-Gg: AZFdTZdaE1nwF721hNeAydsSRNiayU8EZH23YBBGZGEQlBWnOGn8PFmBGpNZCr/YAs0
	ZLRy99a/tZ1AwPIb8J2Ddt028VbpeRnbiR0+riKw/Y6Mh/1kkNcraGfq9JUmQqe3c6ht6SCpTue
	BN1LETBm+XxlTCZWP9PnPuCd3idhsLO5Wd65+HeC3VeMC3CJgc9yEYRnpvX9ClV/XE2pbBlJBmz
	o9G4akO8bUNT+UJwqy/1TAOcfHx8zDUjg7G77qEIl3NVMKx9Z1eZsH/b5Z5jidXRmsMkrBHAh7C
	j8Z/B9gaVQ8faa7nlh/zYnm5pbBzph/EyM1sE8ezED6AudyLPWSVodD4ZenTAXTvqcgOxeEFgrb
	ZARiK0AnVdhbxg5JK1ks1Y6k4eSnSr4ZmHBRKdzh5BTjW/KcWyNoRYxtUPpDhvFTlzby6t33/AZ
	K5nuW37HPhSxCJuvNOQIk4psZy8ogoD8tx5iJniNx8EVrrE/N3docgW9nioSi6RDD2L7UJlsNqR
	UAlQOO9LlYstuFr1hEoZIUe8oQ27Pk1quYlmDem/yrHof6aT4cPAxHeK8FkxQ2j9Sj+O5XZDmOe
	I5IXDtXW0sK/KYvhFS0fuGzJvEct0r2U4UEagX4ETSvgt0y3pWvoWf/UlppGFZjI1bmHrSV9dhd
	Op078f0XuDMk1ssSbtA==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr32994281a91.36.1796116047370;
        Tue, 01 Dec 2026 01:07:27 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 7/7] zram: rename mark_idle() to mark_slots_idle()
Date: Tue,  1 Dec 2026 18:06:40 +0900
Message-ID: <20261201090703.1040645-8-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

Rename mark_idle() to mark_slots_idle() so that its naming
follows current zram conventions: mark_slot_accessed(),
set_slot_flag(), etc.

While at it, fix up the comments (there is no init lock
anymore, and the cutoff check has always been strict)
and make trivial coding style tweaks.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6a48f11b26c0..36873b655d66 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -429,10 +429,10 @@ static ssize_t mem_used_max_store(struct device *dev,
 }
 
 /*
- * Mark all pages which are older than or equal to cutoff as IDLE.
- * Callers should hold the zram init lock in read mode
+ * Mark all slots which are older than cutoff as IDLE.
+ * Callers should hold the zram dev lock in read mode
  */
-static void mark_idle(struct zram *zram, time64_t cutoff)
+static void mark_slots_idle(struct zram *zram, time64_t cutoff)
 {
 	int is_idle = 1;
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
@@ -455,8 +455,7 @@ static void mark_idle(struct zram *zram, time64_t cutoff)
 		}
 
 #ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-		is_idle = !cutoff ||
-			cutoff > zram->table[index].attr.ac_time;
+		is_idle = !cutoff || cutoff > zram->table[index].attr.ac_time;
 #endif
 		if (is_idle)
 			set_slot_flag(zram, index, ZRAM_IDLE);
@@ -497,10 +496,9 @@ static ssize_t idle_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	/*
-	 * A cutoff of 0 marks everything as idle, this is the
-	 * "all" behavior.
+	 * A cutoff of 0 marks everything as idle, this is the "all" behavior.
 	 */
-	mark_idle(zram, cutoff);
+	mark_slots_idle(zram, cutoff);
 	return len;
 }
 
-- 
2.56.1.839.g22a8290db9-goog

