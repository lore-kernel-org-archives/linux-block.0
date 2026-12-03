Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318105;
	b=wL+X+GFVGUsiaOAJ4Pp1XXwKMFgva89OdxoNlAQcperbWq1Hg8MVNDBesJIMgbjL70Hd
	 1kJxNPXulu64Iu4k4PmoM4srDOs1ctAJKRQT0SKFb2YvIXwV5E6KsfXPH1bdGW9HuyspW
	 WGvWABPIxCabgjdF1fjReqoh5uuYzbfs3mE3i7iQh67Bz3uJm1YRJEs6aDwJptNWsqXKU
	 4zOKMiA6qI3PNj8yPaqOxUqvYC3qc+LvtraI/zHPWezOHW/lwuoWj/Co3RV6r3MxZlxHz
	 ldv8nBpQ5btJtF9ayZuKE/F7HyZqoqW0TCFL6F8HCmS8osXUpMwP7uJZJWPHrjUa52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
	b=qrniCiKeVRRXXfIV9u8wT1uSDgaSMjU3mZ8VkRsMrseouyRnhxlUirYoLd1wASYIdFIq
	 rxvaGu1nAqzB9CkBWZPs3e3X5BVKezHPmDYaXWFOAj9ACSB8ksEfEVqcsMyJTAaqeSAw6
	 LuqvheUmxZSt/K8u5TvDv2lu+O1zG9D6kvyairNo+0D0jKJSr//ywaHOir1J2PgsK70Gk
	 QuLJQXS+0dTSPLaG8HyPMYV8l34NvLSDoxqxlfcsTepS/MHislMtrRVEbizlfz6E6Yg6E
	 z0q1+306X/2p6e4qThGQOeWeClTD0xupxOHDdWdGNgNIkIrrkKNR9vz/9K1Emkd62FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VpII2QBU;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0813606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 17:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0813606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VpII2QBU
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so29c88.1
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 09:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318104; x=1796922904; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=VpII2QBUxVl6oP/Ja1DNDUkBjlIkyDfyy5NZFGH+6cyGalEZD0/viyIKTrjB3moiI5
         I75Y3ZQDoV/Nl/PCVx1mHsALxDJTfWaRRvxg1mnpu+Ft3GcjIcu6L0bByve0/HFC0dBo
         dpvHiQsKL8mjPL3DbKfj84xHpf0b2oh21Ntc7UG6v8/FswvwBXdl9CxIa/5clXvk5+KU
         kLMJBZyJdT4+Cy/Tarlu6X4pd/OxD6hUZlekEwdEEI+d7Sr4e7fk0y1YJTDYqq8dKykA
         DNlX4uf/8Wi9mAosj01CV8CJslCjhp8cmgZoyBIZYrevfKdByP3cPsW/t0j330G0Q3TA
         AO1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318104; x=1796922904;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=OLfPMLLgu7f3lBqtI+SD9gIy6Gj2l5zD3Pzl7LAsu9//ji3lrg8QPwYJ50Bp6lqFFi
         a7QZrxX2MCNbBRxolmdIW07TFj0PxmKlRxFKpNl6tT5tWVJnt0cocHeA32CPFdL6ZSn8
         fc+2Sd9pKDb59TsuleKdwlJVhdpk6S+efjKS8kH88LFs8JSXuh9ldA1Al7t13RHGLmP9
         SP1y5zrhnuDQqSOF3X2pJvUZqVmrLTat7D0gxBvfmBlCqka0CzZC5FWvFAqxrgD72HN4
         bjqdj9mBNGbsXoYnMYz1sp/dRpPxW8lU+ZozuT7REQ7lYaxWjRVet7uj4xSZKbnja+ea
         DX4w==
X-Forwarded-Encrypted: i=1; AL+hErHm9gS98E7Orpu6nl+c5wIwZtXmVn1p11UkT31idWaPL7UyX2IYnJKs7xvCr+hmZOpEAQmr6IHGBy7gpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9f+F3XK5bFA1J/ak8F6jGspqauQYm0zPaiggXOSvHyohIgctKJ
	PbErGq7ZECSYBBgiBLnsU4d84ZnKsPIE7CKvFlLvdommbwF5FqbCVy7X3yO2xE+cr8D3C/9iOPJ
	Wj6K0Y8BsGA==
X-Received: from dlgw19-n1.prod.google.com ([2002:a05:701a:cc93:10b0:1b5:7477:ff02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2214:b0:1b5:cae0:473c
 with SMTP id a92af1059eb24-1b5cae047bfmr3375472c88.33.1796318103441; Thu, 03
 Dec 2026 09:15:03 -0800 (PST)
Date: Thu,  3 Dec 2026 09:14:04 -0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171404.435213-1-irogers@google.com>
Subject: [PATCH] swim3: Set .owner = THIS_MODULE in floppy_fops
From: Ian Rogers <irogers@google.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Finn Thain <fthain@linux-m68k.org>, Nathan Chancellor <nathan@kernel.org>, linux-block@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

bdev_open() calls try_module_get(disk->fops->owner) and bdev_release()
calls module_put(disk->fops->owner). swim3 can be built as a module
(CONFIG_MAC_FLOPPY), though it currently lacks a module_exit() handler.

Set .owner = THIS_MODULE in floppy_fops for consistency with other
block_device_operations definitions and to prepare for annotating
struct block_device_operations::owner with Clang's
require_explicit_initialization attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/block/swim3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/swim3.c b/drivers/block/swim3.c
index a03de4c4d35f..898a5e642c80 100644
--- a/drivers/block/swim3.c
+++ b/drivers/block/swim3.c
@@ -1068,6 +1068,7 @@ static int floppy_revalidate(struct gendisk *disk)
 }
 
 static const struct block_device_operations floppy_fops = {
+	.owner		= THIS_MODULE,
 	.open		= floppy_unlocked_open,
 	.release	= floppy_release,
 	.ioctl		= floppy_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

