Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479845;
	b=GHv6MXD8DnasOt/96BXAKE9/pWrrlFihZLYblvOr9ogl2s0973T+MwSlbmhqwhv2F4+A
	 ivNxkAserJloZ4BrzBIwyrzqB3umTrhZPqYvU0XmDP8t1tIWqi77vhkdMIxi1OejAQEgA
	 yxuLUFgP6DbI9ACY2dgZNuHmaAi2FcPMGp0T451cEPEPCXCYRySZ+ZbtKo1fIPIrs0uXd
	 oYKrngRC8RXuT0c0XNCyuUq4o/ZLvH4DQXA82BDohESCODBN87KYPdN00CzsvHp28WbUJ
	 G64bnR986YxfI/0maA9BZyyx9Si4RTbyfRf1UJ46HpeH+zXeV9znP91GyZcvSOHCBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
	b=NMpI5Qq6jcHFIVsx3LGmgshoFoGOKRrbi8dJJYloVKL14XArAtf49ZVzrDOKeF229GbY
	 ehYhWfRpnt+QSB8EJ21cQjPWHVo2VTA0Qg9aAFLH0r+eLg3xK+90BzvnVmQ4ClGCgeANh
	 oIgI4v0c/aSIFFV8RLTU3DYG2Gp040SIUzQdXAtqq9tDnzKQfrJzUWu5HQymcN6HoR/de
	 zP0v8BXIl3rUWFDMmRKnucXRMHmWgaVhi9L2Omc/uHvSWpl3jQ1eHzg//XpYXVX1esOKi
	 yRpn2dUJ5/l574ijsxkxH3vX+35Gbe8DTxsNXqBRI6Lv+0fP0hKdz2M/tqpDfTnkkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TM4S1Ou3;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C800606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 17:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C800606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TM4S1Ou3
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1c00498b978so2993968c88.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 09:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479844; x=1799084644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
        b=TM4S1Ou3euqBgUM0nudee+aAuxXhw8tVxgl4atG2gDTliuuANIv6USla+/BeTk06a/
         UeH2e8eh0QGuOsQfPY2BgznJPQMMsjOcV4Er7DsxD3ssyZ6cv2A4SY8FEGtc/rcaC7Pi
         QpGZ1Z0asxs5bvSyg4jWcBLU5n8GgU7i+HUawyahRgRqQIJ/zCAI8aIX+DASBWDb0cu+
         Tr45LTVecldTEf5VZkzjT0mw7LbZgKfWeFe+1ETgSY/typSXUnqrEDZ5WkbK17GBIssL
         NPTCPVfb98grlqMGAuBGVsz8wu6+nfuD1ZmAdJDsaE8y5wrJvpznKkqd/G98AowtL7ud
         gedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479844; x=1799084644;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
        b=pirK8QssnGdWYkldwSjXB8ClXpQX5HZMgr05XsdNk++ueZSkTdZi6S0gbh5XAMBWLb
         EBUXvyn9pkMc8nV9kw5re7z6YgI7HdQw5HOp6yc/oNAbuakW8oSUmNxQiPY4LyqFsnJu
         PJByXD+CI9+cV3ZH50EkPPlS0VBID0tamOAmlc/ndnmN0lcb4FXTcDuJ3pE8BVZyAxb1
         ts24KMHszTgRXxjUbAk4ZJEh4/7f6nnUkck8kRvnuPUDZtTcGMWrgKDFvTfmsSZzt22T
         DWLOO9IQuhMMimkf8WqVB/bWva9+trmfa3pllj33ABQ2WEMkAKx6aw0IjyJAQxJrxP8M
         PCbw==
X-Forwarded-Encrypted: i=1; AL+hErF7pqIoBt9Vry5gwZtXVfdLTbqKQ1N2WTpieQx1GgUooL2NgrcZ3ceicw8VCeyxfNEJLJdA5oCJHBs3tA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH51cXyeT/mO+JjIuHyeBdV8pbexl63s1Xh1eQbyJ6UUy+ReicA
	ZPrebO5opsNr3L73+x/CT3QEscADfufCiDoAA2lMhnUGWSolvHPl6OVNRtVZ5jhunaU=
X-Gm-Gg: AZFdTZdZeboli6dDTA1c2oAAe2YOBO9djeVpIh+t+baOKJs0bjb5LjoXx7FX9cVuwbM
	fWVa5AewD3wBwlKXSA/Ap+Scv6y0C+3l1DQ8KDHY/g87Z3mGSj1VQZKJgROfowrBA+hCgTLYcyG
	pFzn7A+Aa6pR6xo/iEoI/3GV7vn5ODdH61Re4hyazlSdmdEXK2u7fX8N99SVfU2ThYtQHm5faQG
	5N83ynakJ3JxItYji240c1BkAhqwP96rxAphBns5q7xWhgMxxlPR9eyTNeftpPsUbgG3Q4CQZEq
	n8NZP94/12DqDN9Www3Ik0XpxpEBccdMp85+cAg+X0nps+HBVNw654tgKUhNY2mW/33DCOC01P3
	XAUSPKKbhBvU4UoDP58Lai4Ll6dldgisv0C7seNoRQ9YsRlGGTwgCi9qJbKIA6XvDjQbeT7lPaD
	Qo+ilvXeoBsRjFGUUHHrmn53JjDXywAOojsaTaGKUirhvr1F5EjMFPfcb8Ce2dLcyqC3mBhId5D
	EXbd7ArShpN8wW59ISwH4VIZ6ALoJcPfrKGw+OAYvHz3BnHvwxNljk4VPTN0ADd4AOqpnrfKjBY
	HfF9n2RqB7wro5FGfCsYkGlTwoCfXR1LIQ/CMJAyeEd5L7GwQVuWo4S4bSUZXZgRIq2q/273Mso
	0Z+7Whg7sEQXLhr+9TyA+BaNod5eBwz017oMZKlc1dQ2nxeJV+G/X5er/+F0sH8pliSVElOHWhg
	==
X-Received: by 2002:a05:701a:cc19:10b0:1c5:d0d1:4e0b with SMTP id a92af1059eb24-1c9bbc5ba08mr20378779c88.14.1798479844199;
        Mon, 28 Dec 2026 09:44:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm96555423c88.11.2026.12.28.09.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:44:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: Kees Cook <kees@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 linux-block@vger.kernel.org, linux-hardening@vger.kernel.org
In-Reply-To: <20261228154823.912265-1-dmantipov@yandex.ru>
References: <20261228154823.912265-1-dmantipov@yandex.ru>
Subject: Re: [PATCH] block: ia-ranges: annotate flexible array member with
 __counted_by()
Message-Id: <179847984355.34787.15817425192975112404.b4-ty@b4>
Date: Mon, 28 Dec 2026 10:44:03 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 28 Dec 2026 18:48:23 +0300, Dmitry Antipov wrote:
> Annotate flexible array member of 'struct blk_independent_access_ranges'
> with '__counted_by()' attribute to improve array bounds checking when
> CONFIG_UBSAN_BOUNDS is enabled.

Applied to block-7.5, thanks!

[1/1] block: ia-ranges: annotate flexible array member with __counted_by()
      commit: b86f0e95a464256b19fb5616f5dd6957dad63420

Best regards,
-- 
Jens Axboe



