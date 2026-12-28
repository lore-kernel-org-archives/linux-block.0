Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455251;
	b=v68swJSai6eGb2g6dhw41UdOlwX5Sq1vG3rQxeSijCiAVEpk+PiUT5hK/GuzVdVCPOfS
	 PQ1bQRbu/dd4V4s+sbzKR3fztutGsmziF1ghy8qkVvXBOWQEziUUhAQtd2I+KAFbNP13Y
	 tXFJdmNSdebz5bAD64GC66K6z6W4QH7a2FaWLIprhnQ+HSEkDPa88Ck82rznT+gnPn1j0
	 J6mWat18juc4VY6kx9cOBlH6HdnbMUbi7w1eZhb8AmGXnpa0asAf9pyDVibuh0VGkm5im
	 M7F0YiP0MrRIFr+VTLr1GH6Q+8vjE2gqYnbPi/qQZz9uSNGZXuXe0W5oZSePE/+jhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2JXmk2XpSy19RWKTH0m+XlkdGoEwIgDwyxi7To0E7A=;
	b=S79S4EW6lI0nUJJMWyjog5ODv2QHq4Ajy6OKJynAQpYz84nXaEYvSWPuRdNjSS4kaOI4
	 BQffu6SZvXf/PO8SgGNORosHYanaZlajMO24ktZOIIK7sp16wfbZdl9AkTfdjzvAXgZMt
	 nsTrObZQh3U2O7VgcxP0sDFyNUDCKfUdyvf1yRbByWrUaBuN5MNeOK2db84PZOfaDf8zU
	 K4Lj1XLP+aelox461c/fZMmRE3FbLBcnoeofPU7v15Lxy1CaLL3XLpT1nAacSlyIKtSk+
	 ZCjigCazDWYbp2oz5/zZxtz3RFNsrZMWTrFZqtzuMTrzASqO3nNqkkCHUrKpfqQKSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6v+tqOC;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74444606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6v+tqOC
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f24b5503e2so350271b3a.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455251; x=1799060051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2JXmk2XpSy19RWKTH0m+XlkdGoEwIgDwyxi7To0E7A=;
        b=t6v+tqOCGsdknAn3Mdoh1IGiULD96oASuDsbG0RRMcruvweb3TipB+ca1HJMEggE7v
         WNNgOlEXnO4xOpcTP1iZt5Ka4Q6MdeAPPoVifjEqgQTotiWX2tNNjskGO/l3RKEYR2bg
         uuPQTlFWuZeq80gLpTHZcQ72uqWUJpEPgZU+sC3C0eogkp7r9MJnHIuduvViSDEYxjSo
         8NnjFXt3yzHyERNuAOivhrrTHg7/AG472Bg63gwT513GaAv5siO5eW3CSWmwelYUq7V2
         2wKh7BTryU8a6dxwybSRlYDZd7fn4LCZnW+J10k8ZTDDtdnB2Cal7N4icQi+ByAs3aJk
         O/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455251; x=1799060051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2JXmk2XpSy19RWKTH0m+XlkdGoEwIgDwyxi7To0E7A=;
        b=s8EjawpfZ8GYEvedhbJ6WXxNZ7z2HIZQZjwm/aTIuDMXIMSwanUxjYVQ00iaTLhXeo
         VPFBKUySJMBdfJdCmCn6FLimQd/V8PjjW4v3HKD8mi2d6rak6TzZbx0gcCDnWT/ayPGR
         qwbPlztOyA7ca5T8Rrut/aWdVYp3KYAR98NAVnhTYjP5Ed0IGNg9Z79VaBW603Mvl3lO
         76vZdVJzYTLisEvslbIYi1ilCycXd6Bl9A6RXLvPfLNgD+ODL00+2cjX1XGpqIXb25jk
         rM+2iNJcgUbBMjpsBK5J0XUQ5dQ+AexvDdUAyr39JXCv6cOth9B8z3S6/uqkGy9d/aB1
         kUVw==
X-Forwarded-Encrypted: i=1; AL+hErHOA2J9Y5F9i5qdWPTZ0M/PWzAeDoRqTtqkW28yABtB/eXINxpXiJ+U/GWesogapfs2bz7PhMhae2ctYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFySIaR7uVmUdwhG2OVDPOuXG/lPbuD3NGgj7XNSMF3p71fWjq1
	sR+8c1AX1txxizFvAZ+wkQaXERinfi+hLUoQazpD+GSKeoEjR8kEplwN
X-Gm-Gg: AZFdTZeDUuPo3SXzVFoVpC1VuvVoOTrl1uR8WMo7n1ni76a5mv2dDXPizoSlNUWR3mt
	3x5VbvRsy1B61eNwZME4xG4Osa+kJWdJVfNQBmRpE8vuggjVcLIaOYMszXfFOmomz2WgBeV3gfg
	6/OOP0QAl4lJdSU1p6/Wr2gZgA0CGnbupM6zXlgofbnjz00o4q4yMphDAaDajcSU5OGiDUD6F6W
	EdVUAopo9F6eKhxGyKl0ueGvlZ2qH31c/9tyeEe9kW4HOvA8oyq0q5IGjuC7R3r9PNBTPo2gTJx
	SBTbLKtoa1MYeDdfaM6HkiWT/btsRJB/2vktglhav2qX8NW/PJiqJIVI2zgt8ZfttmukuatE/gr
	wJfC3hitAPjJ0907m9DfZwEe9kDr4+SAUpRm+WaFLbCQpzY6SZ34LXQNdGfhmO2zCG56UZY5rvu
	Vtwyefd/K9Y4pPY1J7ADVPLc/fro/FCsnb2pYnEy1ZWpkHyPOPPZIhSXFe6EzgChwe1wcBFPtxh
	Xh3dlj3rZutdP7yHaIdgaKy4iKVHlkYKFrY6m4eaS1u+xyNO41VaReLLNDvhdqqMohwhG4tmVKI
	a9bDwggneOcWkoRcKf+2FcZLE/7vEroF4Sl9OpWf25yWFjD5tOH+U0v555IgEzZwhUR/+/9IPV1
	bwcglreF2w760YUKkljELyYm+ICOIy9mAYTYMhO3fFvfJTCOEkBEvlWvq5KG5TSXnClq2HxRokn
	zYz6R1026jLKpJ
X-Received: by 2002:a05:6a00:2988:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f2749f649fmr25686948b3a.0.1798455250686;
        Mon, 28 Dec 2026 02:54:10 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm20183086b3a.22.2026.12.28.02.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:10 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH 2/4] zloop: do not clear the gfp mask of the zone files on removal
Date: Mon, 28 Dec 2026 16:23:48 +0530
Message-ID: <20261228105350.45173-3-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261228105350.45173-1-namsingh419@gmail.com>
References: <20261228105350.45173-1-namsingh419@gmail.com>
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

zloop_free_disk() restores the gfp mask of the page cache mapping of each
zone file from zone->old_gfp_mask. But this field is never set, and zloop
never changes the gfp mask of the mapping either. So removing a device
sets the gfp mask of its zone files to 0, and it stays like this for as
long as the inodes are in memory.

Page cache allocations for these files can then not reclaim memory. With
the zone files on tmpfs and most of the memory used by clean page cache,
writing to a zone file after removing the device fails with -ENOMEM:

  dd: page allocation failure: order:0, mode:0x40000(__GFP_COMP)

while writing the same amount of data to another file of the same file
system works.

Remove the field, and do not touch the gfp mask.

The bug was found, and the fix written and tested, with the help of an AI
coding assistant (Claude Code).

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
 drivers/block/zloop.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 5fb7de65c..296253e34 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -138,8 +138,6 @@ struct zloop_zone {
 	loff_t			flushed_size;
 	unsigned int		wr_se_id;
 	unsigned int		rd_se_id;
-
-	gfp_t			old_gfp_mask;
 };
 
 struct zloop_device {
@@ -1514,8 +1512,6 @@ static void zloop_free_disk(struct gendisk *disk)
 	for (i = 0; i < zlo->nr_zones; i++) {
 		struct zloop_zone *zone = &zlo->zones[i];
 
-		mapping_set_gfp_mask(zone->file->f_mapping,
-				zone->old_gfp_mask);
 		fput(zone->file);
 	}
 
-- 
2.43.0

