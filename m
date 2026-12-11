Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011518;
	b=R/tvaV1QBuQ/QexOICHFxklZvh81r5oqj/oSgBQY0uzQ8tVuZaemBCktDDiv6yb5zgg6
	 zxuOJ5CcLHK2Nd9R9t45jctU0/QBQ8gfE6xA7eR99rfo9ye5eOMrYt8/rFOBD4ffYr6SX
	 USxUN6w4RU+qF8vUCyHIxZq013L7KYJ9aN1Y91LiFbKN2Pg0DMzOUUOpNwt6fEzBphply
	 WuV1Foiv7qm5HSLfVMtPg7nr9d+ndtI0JhlSiKlzaZNTZHyR2+O8qhUrPnPRxztOYt1Or
	 2ZO839uQA9Lm4P3Ij37u5HgsmWuSXrD7YRPbW5M0hwwcD7Pa7WphQv+0SFhLZrjuKAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
	b=uWGggcnSGqJb1JChUx4BgxNkE2CbmMamnHk/mpDZQyCYy3mjxljj9aWIgH5N7B2RXJzd
	 LN6KjHXXeluRS7duaPj5AM1QraKBq8UDOopSOiTFew453P04kScKSIV17V5d9aQMYkrbZ
	 ZsFq3aBDRiZWz+EAsO8MkcJ4cpYJc+3hqpSwujJLRtxOhg/8qk/6ToAiKeeD0tvtR+sZR
	 MKtiT1yjc82SaJSSC5jTc+Ge/fCtl3KcV7z/0lqDVE238O60TT6wyhz3v7nbUEqmepNwE
	 waYKo7/t/Xw8Cu1m0QHNkxQsDmw4+fSgyDancxhrJjh0wTL8o5ynwccBK/Hp+Uszuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="uR55f/SJ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF8A606A68F
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF8A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=uR55f/SJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so7003035e9.3
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 09:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011516; x=1797616316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=uR55f/SJymxU76js5iH+4jTs7u+Ge4PgE+ApfdyPJsDW81pRR007TPLvbxwZzvebtR
         NNLztpB23Uvd7eWr5qDNWP6nAD6ha/C0AC4Imez45bAarQhWhLpWeff2IRs5ilw2S9cu
         cntfYsdabfuZfjmgq4BDVVVEeYHZkVuDW7nFTKFI95lu4PeqexYvuYGl1I51YSDhQZdY
         ro7cZHAh3LFkaoMittvLcjC9fAQM0X5pFIa5/vV+3kBxwjV42IlVuF2Tfq9i2AiaTcMh
         UjcW2mnLRDnt2wmRJeQQUg7yeq8XBfwJa/3lGwr4amJnhjMZUUzHdcsEYSbqGKUTYvuW
         ZkTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011516; x=1797616316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=y1dErb87+rXlaqFh2hFFdOV2NGsVAxcp8y3DKzGfRS8WPw6CJAXXAFpunaGpfW2R+t
         LMzMT9rTlTGQ+WRXswL9fU8Otb5Hn6p7zVX3oII3WfClNtOcSaVneEMnAWuA2RBTjsjH
         kFnfvrkAvcMSsgJbaDJWFoHcTBFRYf35O/ZNcPzwfyzq/odimQk0btalPtFp0bK4plwr
         pXsReMCeXrQSQNhXg4JWCC9OxwH0uQEG3EO5Ojzt4SDIlrarBdPqNNO7mxu7VyK2zSVd
         auNvRTo30JOOjZNoh5BhT3piGvdi2p0L0xj/lIMpmnmN575eVhVva7D/7eqgTEYeA+lJ
         4x1g==
X-Forwarded-Encrypted: i=1; AL+hErG84x5GS56dgHQTT0Q3/doYiF4bdEMRCf9BCiJmhXd6VBHvfKNQ8JI8Vowl2Orexq8x+RxdilRSipFgbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LMlrFxJ86e2ZHko/IB4wE+oEMuFm8S2ppnFBwzG0OCR5xBO/J
	z8eslxzDGHjwzWZHo3D50+1QvL764NnafauFSizK6KkLzzBVC4vYN3U+x7m45H599xU=
X-Gm-Gg: AZFdTZcxavxxL1Ah7ATJuoddhsw7j4AufGYzM/3YxmUyvgQGtgBzaZeG/Y0OK4j+rOA
	ZE74Zfg43jBkV3H6iKpFh125zNkOceRueV9H0D+WftyPtyqO4hpztTEB0t8P6pUDBB6hBwPh8OI
	AxU12CFqwUsGaIaMrrfoS0+6IQqqGEVvE91Q7KbHv0iG7IohcDqI/POjGC1iykd8sZnXedJiKwp
	cGCcKAI0IimqPMJK/JRRQarSyaQgEFSFZJgLChRzMpXf6B+xbrKx1syPQI78eWriTjV4xgIlhF2
	kY9t17hmSYxuQVX0010odSxn+nCsi9fbWOtZOIbaDoJabwZd+85JxPNnlGxX+ldHFZ0BcPKKbtG
	E5HA2XuamBH0G+Z0Z24bEa1CZxnzNdgLLycTD40PxREhldpDcaehbZAyqTKhbtBi8dPSB+RoaCs
	AXhJU/Vw5M36Gjb9r9v6W606AdxfUDaq/SwLYjxtKwHNUOdSWVDa0DqnrmMFWMikycKzD9MzdPZ
	uKfcjm9nlKGozVqwLwgmoRobnyP+HTuMDtwWv+ARJPJ/I5zgJ63qV8gZehIQAkicBhsRCV5+pAX
	dAjFnjAjeAV3NjHEsT2dOTZQllYkxLugHJZHupzMXKA/GJwDnR/OmXMqt3GXZKxzI9cpwmsORA=
	=
X-Received: by 2002:a05:600c:620a:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc27a3f15bmr66681985e9.28.1797011516275;
        Fri, 11 Dec 2026 09:51:56 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:51:55 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Fri, 11 Dec 2026 18:51:26 +0100
Message-ID: <20261211175147.688458-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

Mark DRBD as BROKEN while the driver is being reworked for DRBD 9
multi-peer support. The following commits restructure the driver
extensively, and intermediate states do not compile. DRBD will be
re-enabled once the rework is complete.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-2-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 495a72da04c6..b907b07468bb 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,6 +8,7 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
+	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

