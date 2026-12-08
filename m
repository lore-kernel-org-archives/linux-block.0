Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725442;
	b=21RF9XCfB+r13cgYnh+7HmYjbnVUhHLx6yKs2q6fjTDYpDmjRbPrZetFZxc2+rV+cYKU
	 oP89ii+wRgUYjVcDgVfUI20EhFFPbe8k3qBKvIwu/d3TJHwCgt3cQ1F6hYoWmxwnIjSiZ
	 Kci8o6teY1z3eS0qWQbpjfJYAF5tHyOvKV7nMSYBeRvzcXjHJkrRci98OKO677s3H5W39
	 yusUyyjt/Px8rBA3n3H0FALkqsyI6swJ7HiLocHKUU17vraKSqGFE7Ob4ol/5AH94V6oA
	 bitLs974RXZZRNGXm6ySBPK2nreZgt4b/GAig+CUszzPBXx8YpM9s6p7BYWfI8DIUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RN3cWHBmVz5XLWJDOcPhUC2Wf/QZ2dnrz6Dp+V6KuTU=;
	b=NcuNJ4kavqECNssetcl7/rM2Xpa773KUXQgq0QgvoIyDuc1Duk+aI6B8G0dFwuBqybCe
	 JSSH4mLchGBhNuvDW97Kz070wd5g+70/3BFnCgoExaS7Vcyw4Wb9kZqNf/aiOrhhgkUsy
	 Z/OLoApojSV6hUPEXnLqCUf2x68uRs7hrlFIxYgyc2qPV1ZJqI0i+/r4gjs/yL3h63hYL
	 H3t2MtxnnQIrDcTGp1Fn+4SzrDVd6PN9LvIRhT+I8KZIf+dSjuk2vLKhBxrj2F1yAn3eh
	 JdOHsPVTFmsxPy30yMoxNDz+EA7jcUDNGiGa8d5PIhgy9P/Tb6id1NMpg/21D19JMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhfucgZq;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4CA606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhfucgZq
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-49429181ce9so2480877fac.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 02:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725441; x=1797330241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RN3cWHBmVz5XLWJDOcPhUC2Wf/QZ2dnrz6Dp+V6KuTU=;
        b=xhfucgZqcZzx7Mzg0yIJ0ewVRM9Rfh7f5O019p2ty+uMLS7YP1VvHNQJrWWscY3uVu
         egMcdTrFVmBWUt8zix2UUK6If5zHbfwhEAVCWBQFMTkblYRsG4afSESe7e+xw2RpdkcX
         VjFTHPAAFv5wDP4wBDdj/GLTMiG5mswpbdf8V6vqGoUFY31RiVD+JqVPt7f9ieEjMu0p
         a01D66gDeyURfxpA1csW5yzxi85QcOvqKAg8S7uDDWO9trkDX79fxSaXdeQOkejNhQiS
         r1dMXAzxXK1i6jJ/P1hLBRwWAkgOsTjDZVDHbZIyG7u4JQakdXX5kKABoKaMuilqllEV
         J5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725441; x=1797330241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN3cWHBmVz5XLWJDOcPhUC2Wf/QZ2dnrz6Dp+V6KuTU=;
        b=0HtQxigDnChg2DXlX0DVV2HyFhxzbrvAJfeI0tCNFACf5tfrptdRkWzRHuAFE6K2o1
         9mpyWD+Kn/mctFf7kbj3PblgiEn4vBPLMQjhQIqRukJgNHPGMSpHF8awNvpAVWMcXUj2
         7IZtIk0YTyCILi97+n4tMntsekUUPrFVQ6Ep0NNq3gvEwaZ3Js07+HHNuxheZ5GgFtur
         9tWm6bWmxHE6+GHMF/+ZP4ndvKUkNHzzcrR/+VqrCSe9iZbkv/wFz8kMKfRa67asW2X9
         lkq4ola76M06dCuwlW0U76495vpOFwGl6nrrhJOjHH5t7bcy7ZPJF3jb4URB0uiVpXPX
         W7sg==
X-Forwarded-Encrypted: i=1; AL+hErEWHl56E+Bed9JJwXS09J9prmXAUB+XDAmRcjxDHVU1NXfdG9Ggf3p4vkKaJqa8DwIBgoR75k/y/7i3xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGA5GpNVSB5zNQAJjsiAOo0khsfTHoSeHHMsbzwGZWlebyv44LW
	3+KaarjnVefV9JMMfzF0jLfXml+E1/RS13/dmYM6Vu8zjp5vrdxhel48
X-Gm-Gg: AZFdTZeGXU2fYB8aMfRCpdN4WeFqEcZsGeqWXRvMelxhKfN+2Oae8UZfRWC74FnuO9O
	ReIWuxF2Hqb+5G4LgobfDf2Uh665HHGxR2ygu34mxbCib2Voh9m8EuEJVoa47cMdov2E08lZqS5
	PO7VoV+j0Rf9UP8y1ZjVvHOvAIZW/YPRJ+dnGVupIIspJbZz+CFykCIJu5G98DsvPgmwcU3VJQS
	DKZdR+u3nleLQ5ic8sAwPT5mi5WvHNxm9PL9H93xlabus0EWVJPj0f2krG9DFcX8AHDC9dgQj/6
	c+v8hcMp7E9awkTvIBmVyRBlLPt9L5WUQajpcqyOEYkblnhLBKJvvOIMSTspvNXjWrNVmNowZl6
	261+XS6GnN0bgAahpIu0K8jAZwkpZsP+b+A/2HLarrxcFHVduePgsqdHLFvhrGrDSPk7RByXaHO
	OcYDAJvqAsndSqc2oS/6WzCSfWqgn69+mfJAT+KXFbi5/tY14mvBj+khmtW80CxV8RUHpt/E/B5
	YGUIRGRRQYWVaFdbM8ENTe6+pkk3IG0RlYCuueGpKV+6rf2UyQcNjXCZHmTlka2PsE1TYjQHG2i
	XT6JtuEFkG48ZphGogypL0gGW5CM5encvorRQPNAEdwCxAsJngVjj7ba2g91nPlJ8adlKLeI6cE
	dB1ngFQ66AiKOH3b9bkPGjDItGCJOujKjco2WEY6b/W1hwM6KzI/VNFZ96w==
X-Received: by 2002:a05:6870:ab8f:b0:4ad:2386:45ca with SMTP id 586e51a60fabf-4e3d80afed7mr11417916fac.55.1796725440601;
        Tue, 08 Dec 2026 02:24:00 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm9221935fac.12.2026.12.08.02.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:00 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 1/2] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
Date: Tue,  8 Dec 2026 11:23:47 +0100
Message-ID: <20261208102350.744321-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208102350.744321-1-tom.leiming@gmail.com>
References: <20261208102350.744321-1-tom.leiming@gmail.com>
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

The block layer has supported logical block size bigger than PAGE_SIZE
since commit 47dd67532303 ("block/bdev: lift block size restrictions to
64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
than PAGE_SIZE, so nothing accepted before is rejected now.

'max_sectors >= PAGE_SECTORS' no longer guarantees that one logical
block fits in a request, so check that explicitly. Otherwise userspace
can trigger the WARN_ON_ONCE() on max_hw_sectors in
blk_validate_limits().

Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
driver, so that userspace can tell if the block layer limit is followed
before setting parameters.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c      | 19 ++++++++++++++++---
 include/uapi/linux/ublk_cmd.h | 10 ++++++++++
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 642b2d14b599..f05023bad6c2 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -90,7 +90,8 @@
 		| UBLK_F_BATCH_IO \
 		| UBLK_F_NO_AUTO_PART_SCAN \
 		| UBLK_F_SHMEM_ZC \
-		| UBLK_F_IO_DESC_SIZE)
+		| UBLK_F_IO_DESC_SIZE \
+		| UBLK_F_LARGE_BLOCK_SIZE)
 
 #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
 		| UBLK_F_USER_RECOVERY_REISSUE \
@@ -962,7 +963,13 @@ static int ublk_validate_params(const struct ublk_device *ub)
 	if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
 		const struct ublk_param_basic *p = &ub->params.basic;
 
-		if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
+		/*
+		 * The block layer supports logical block size bigger than
+		 * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
+		 * PAGE_SIZE.
+		 */
+		if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
+		    p->logical_bs_shift < SECTOR_SHIFT)
 			return -EINVAL;
 
 		/*
@@ -988,6 +995,11 @@ static int ublk_validate_params(const struct ublk_device *ub)
 		if (p->max_sectors < PAGE_SECTORS)
 			return -EINVAL;
 
+		/* one logical block has to fit in single request */
+		if (p->max_sectors <
+		    (1U << (p->logical_bs_shift - SECTOR_SHIFT)))
+			return -EINVAL;
+
 		if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sectors))
 			return -EINVAL;
 	} else
@@ -4954,7 +4966,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 		UBLK_F_URING_CMD_COMP_IN_TASK |
 		UBLK_F_PER_IO_DAEMON |
 		UBLK_F_BUF_REG_OFF_DAEMON |
-		UBLK_F_SAFE_STOP_DEV;
+		UBLK_F_SAFE_STOP_DEV |
+		UBLK_F_LARGE_BLOCK_SIZE;
 
 	/* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
 	if (ublk_dev_support_batch_io(ub))
diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
index 33b25dd13965..65095931c875 100644
--- a/include/uapi/linux/ublk_cmd.h
+++ b/include/uapi/linux/ublk_cmd.h
@@ -420,6 +420,16 @@ struct ublk_shmem_buf_reg {
 /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_size */
 #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
 
+/*
+ * Logical block size isn't limited by PAGE_SIZE any more, and the block
+ * layer limit is followed: up to 64K if the kernel is built with
+ * transparent hugepage, otherwise PAGE_SIZE.
+ *
+ * Read-only: always set by the driver, and what userspace passes in is
+ * ignored.
+ */
+#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 21)
+
 /* device state */
 #define UBLK_S_DEV_DEAD	0
 #define UBLK_S_DEV_LIVE	1
-- 
2.56.1

