Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600464;
	b=3pJM+JEQ9LUH3Nc0CTyH7wnFz4oI+Be3yNDgU3/ezikkMGXkFJxO2g/C09khGfI0UUzq
	 MjJs5bpKcSQJd/cKaHQVheTSVwW0dYQNb99+8G+gmdM6q24SRZk0gaRj9ixTMQd1ur5aY
	 /rnAF/tHGzi6wdLoNM1XeAOf23cZ52mJJ9/0rXccrerYH4O6b6rWaVzzX+wPwRCgAGamE
	 550wXfkZP59LHnP6R93H55zQsxGZzOmXrTmn4GT5jNDVRJ9cNTqsPdLk157aqOYBU4eIy
	 tdM3E8J4U051+JwAcqDCesd2qJaQDZ1lFxgUDJjNXQSIw+j9Y7ksiKMZpMKfH8CVsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
	b=NoihjolGGaiWNftf58xZeXYnval2a4WjtbO/Tko2j+Xni29akhyH4AGVZOTxErbyTXgf
	 dhMtD9ArfS3S4L2cp6QuKvVIOo0k2oIgNQVlqHJHgE8oAu/+TUt6+g+xMrwL+0G/oXxpV
	 uqUdwDqq2RQM01NGF3IgkstjvANoeubsU/d8vhKhq4KYambOzuOYH9nqeUHBhVwGK+KHU
	 5RnB+nJwmVC7gb7n/UGbjuxGujz/XrS/BztuePGHjdYt/hjgDAEEabbzrZLVthLi8esnW
	 65LhhUwwEA8xnFHj6nct79Gtau3S5np1geYBOA1Afst06NGEt8/AP+Ov1BvdxuWAXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="OfyQl/mb";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3542606A698
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 23:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3542606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OfyQl/mb
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2830511f8f.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 15:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600462; x=1797205262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=OfyQl/mbrOYr5z5zvcSMbKUuJgfs0O3zS96CxAir/X7JWAeMFGxaQntcMhUAuMdxHP
         /ooath12PeDl9u0iRKc20yTbbjLcXavy1Gohgles2LYhSLqkGSKNSq/jDPjolwl3xJqs
         vUpc0nd4SisEaMUPnIjgZZCKb0mLtHc21c49ayczJq+Jdaq3vxYKRugJmiX07tCRmpSv
         XSZNzB//oxBT2bLqDWFzYEEIbDSL429dPYfFNvrfdZB87Tex76ttt3EVkcJMe9TZhRR+
         0tpbJBwmeabHg2osrgea96zO5UL3MUsgt8q549FhVJ34nZUQjPfsi1OINPAKcmgSQlWm
         Krkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600462; x=1797205262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=IY+aIzjIdrZfqC5iNDa5tzPtwyIbujG1ylY58m2EK8TgVddRpj21+9Lmotj+vMkHNF
         yzc8BQwcRP+6NI2ZLputytrPRZyIIjGY6qFwSLLlPS/no+YR4Mhyo8G4gSp+d71ECyeJ
         rwswr0i3kS/PkdJpr7MouM+Z9srqRTNmmWEdsX2XqIhZ0ndk83geeyjsI4tU6HSHPmxa
         2cIlzbbP2tV/LeQWlMNIGyitgw6jBEPQIBq//NtZ7beF38Ftfpqmi+PgZRqQ+m0tp0fO
         uzDw73txb2hwE0hF1PGbcapRPp0natesED+azniQ15/KEnwXQfGPQM1cSChdsciFu5T7
         xLTA==
X-Forwarded-Encrypted: i=1; AL+hErHO8t13/B1sfyM5KwkPgBdvLv7e0AsFKBsKHb28xrCLqK0EDFa2f6mvro/hJMbYVt70rUTCC920Gb5WjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkbmG6vjcISh/2td4gGVW5CMcdE60PjPZbPnFpTUs/rSDRH/JA
	6DH6SOerXtzsKL58WEzcBcoUA9XKYdbpq98vtJlUq79IL4f9gC1N4PRZ5G8beC4mji0=
X-Gm-Gg: AZFdTZeCZdPZaQFuYTpkNrhH0PuDxVhmFu4HoxXLvi+nfoA2+UC2jmQFF/tsIKFFQG7
	UqqX5jVHnQYVcTOB4SG1uAOxul2XmWC+T9vHPI1zdwDo1PnWbdlDrpijnWu7jD1XeCwC2CII+ku
	jVpvfMwrPg2BAc8hKW85x/lguVmQil5U5nVdImkOMuU54IKHoUcZHtkdHIekg2skUmS6ZDZ5dv6
	gI8453WKhJ9oBbFb9wDoJ8EOZwpcpdrpog9Fgu0gZnxbPPDuc9qnac7INdGIHI+k+Yo6J6RwPxA
	wo74LeXZWjvLTCrDzxRArg4Iz8viEqtVPtC/l6OXfpeSY/dXOjwzUjySefKoA4sEK6/7aU12CMK
	Egf0ZP57HUCyyUL6HfbycSO4B2h+y3BN8T+zbea7E2lCuuayUl6Dord2RhiRVX6ES/Em387x123
	o7Mvuj9COZrjG7JFoggLeC7iFZOSWIArDpvB04efT1bGOqp/ZKG1vM4Hc3hR1zwjVjtkb3lfyjF
	biWyW74uCzg+DqgKtRKqWKofvH95WOpIUXTI3+I+tFGOx8SY/F/P22Dxs7r9eBAwGW+wDZhTBk5
	Z+ESMS+gek05GoJkVRbRlE8WpuoDfELkDvwJrpfq9eSM9slajGi1X+7FVwwHsoScnRVDK4apDA=
	=
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr13322089f8f.51.1796600462522;
        Sun, 06 Dec 2026 15:41:02 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:41:01 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 21/21] drbd: remove BROKEN for DRBD
Date: Mon,  7 Dec 2026 00:39:41 +0100
Message-ID: <20261206233942.344522-22-christoph.boehmwalder@linbit.com>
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

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 713ac6c9f9f1..058a30efd6d0 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,7 +8,6 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
-	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

