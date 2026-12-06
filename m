Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600393;
	b=we8Kefp3zSM1iFFo2CbVP8KtoJwJjUxKDjSIsO5sbfCH3DPiCqwZjyl4gjqmsXE3fj54
	 zPipG8NSMtuMCkmDlA6Si5rxC5ClAecu8ZY3WWGEx4nt/QidqgTLqx1BQRZVEhzj8D4bc
	 K8+jl0lQyAuh4H7sXZTiTu7+UmGMY5gOqgOHRCs2nSBggKXt791uKzwGONTePdzBC8q5N
	 eEvG85TRlEAPkilM/SWJDLMU7wZfYE4F8RhSmley0dd5gg67ekkOwoKA4uDuwAlsK8DEb
	 WYxn76mObUEgn+4nro2+YFdeJ+IbQheo8KTd5MPQCsfnUB3K/edmvRVwU/xWnsCUlcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
	b=SsKZIo3AZqu39uYH0NARTjFgLpty/eRA3I55spL5/qKxk+h5eZ453K1zewrRE8huBq41
	 FMwI2EqIQDqY1t0Uzpag/+YuO4A42nkZUDfYhi/fiE+aaRKYCzye4fScWnu7lzyVLQT7q
	 8YOWZX1AvPEUvamV6JVlLvNmW3YnVorgVqauAWA1YMTMop9qW4PQ44trA+Dzn4P8iMXDQ
	 DrgS2E4a3LNY5kYXoulI88y4Dz/TipvNrL7DyUmqNC9T5r1qY5YhteAGdEtbIL21kwmok
	 bkdJuboPmnvrptQjiz/CKYJ1xdr4YH/A+Ofd2D7XfDqDiWxxUFHLHosT6GbP4DTKFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="zmCE/3yK";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98A5606A33B
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 23:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98A5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zmCE/3yK
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso24366755e9.3
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 15:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600391; x=1797205191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=zmCE/3yK5s29ldN5T0DXxc0T+kE+3oaE3JShaYDy5+tuEXLP7RDNfhCITgF4JscD6v
         aMZkHaw/mg7X7aWEICoOTniOWukReeTU1vz+oR9p6fsDTmAuNvx6nsUxRdSp5IUXyQyW
         Ysx8v8qmDVhqAUpRLhBM5oEn/pud1dd6OuKmrdwYpelj6LXhfGlwFUBlAGicN6Ixfp64
         5smizptDPFIuh7T4tni/+DJN5C5332jyTULXzCQVQ0+TaTfaXbpx76Y+TRGHf3ldkhHE
         f9pONfokv/oLjUf0uPnm4kPxmKRJbs9WXE+GEh1uA3nth+zYLCIkIyYFcl6CobxPCWrM
         99Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600391; x=1797205191;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=COjQZ8VXAEiM/ps0jt/xkvJ9NuT9D+xkUR/qsRsuuC8p93gWLA+nMK19AAZPIJS4wd
         xFaAjoIFe3sPRGYEbyjIJuAG+3FFynY3GAsyNRkNujyC5NvAHEhLkHxs5KCVhwXIyn6R
         hzxtuRHV0hCFjMO3b8o+PqT3bLS52miZTD2W5yzvcQqyKkYN8ztnB3hg+6Alhawt4sOz
         tS2ZneE/PsaQgn4nlITshRK5jToUnuKgltzhSxjDRrcSrXaFCTwDpck1WJJpz0UnGglP
         EtKAuFS0iQcXq5rqG8ppDSjZI9ZnzzHH5Yn6981V38O7htFIQEVx1aCEY6fVbhlZiYCD
         ghKg==
X-Forwarded-Encrypted: i=1; AL+hErGSWJIujXHh97DMfYZWPIW7SW74JpW7/1kue3YdG8bs5g6fo1JYKcl16SOkQmz//N2HbStCcS9Cr7YJow==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pfnh515rN7ivqmXHm0Gc415OuYSicBR6vEdKSu49nExQL4KgY
	NFX5upmXbJWp9DcP7UKAMnPZQ5yO6QoGHOlA0XVPjU/SPlAIicONLWfIUimPL06VubA=
X-Gm-Gg: AZFdTZcucwJ0+o0xKIT9bFhNGFD/oAA6avsCGXAy/6yeZeWd8SMe8hF8R8tIJ1vf0O6
	dsQOg3pNP3dANLuFeoZg/Tu8RWdV2ZSSLNY8JbzsJ5hrmK2Ao6rnGhaeABby5aOtP16CE2bpue/
	iD4NF08/gOBzChK6nTOl2dWMbYuAXJr7ZcoArBzP36g/9uV5txnxI4uTVj67MhkXCdLjMVXTcLP
	DZwDdIqSfF6xwvdYcdB+Ya7Ttvnm7a+u2Ddd2yBowKauTh4U22hWEYIS0jzYqPHtuOHcp7jixB8
	nHNn3nuLUo3+exat7lS9+KbrP512kXkwZa0V4KMq3lXLzarNoMaWOn37gpW6ZsptA6wQZATnzVj
	0x0Krvhj2FFjJMtg+ui6x8gZQ1UoKlcTi8SG3TdZYZo9XsWDx/YirusPpEjBCFhQwhmUrH55f6n
	2Ug/M4UwKaTAagPFh4lJM3ntcETsQ+BEPGlFcDug/CQHQJWsIo1DKXG5myf6KcEPn0ndblEGUl8
	d2lMP3tV7kCbXvl03OQAFFnrPJPcMIw63Of1Ws3A0KbJGtRIa+R4KbvW9eG1HYwF6clMgLVedtd
	hFuFv/lg+mnWaPRgYaCao0JB97P5VPwZWHHjWE2s7CeKAA0ysIfXYPvxaV4e37Ia/Sh6y4gTHg=
	=
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bbeb8b930emr186785705e9.18.1796600391044;
        Sun, 06 Dec 2026 15:39:51 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:49 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Mon,  7 Dec 2026 00:39:21 +0100
Message-ID: <20261206233942.344522-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

