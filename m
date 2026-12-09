Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786529;
	b=4X7V2XB2jbDaIbOhgYcCsFI1MG/9mdcABfzi0cJRC+FOHWgg1CktWNKuQ06qfTMTE2EF
	 4hsvHp8jC1ZtFYK9w2AKwskkL2IKXj4DneKwhSYHvg0fPQbvazNi1eKnWmUy/WQUPMTYz
	 85+XAgQUxZUeFdx01GeoaRlwPi5RtgmH97nro9nV55M4ChGr2ofgE382Gn0CfgESOvxYs
	 DO4CihILaNoZfpFq5sInoTi4NFIo7+3bfvp1A9WuRGufzn9h2U8EAB4eIED5h0FbCfIwB
	 0Cxm51pAaoElo0CXpM+RfX8kR3Ie1tbX6HreQ9ca5c+6ECaspChbtevH4VapxG0DrbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
	b=qLaZg+OaODkZ3gWxw04/CRm7bu+8Ra5UJPY5WdJdEsO2hPUHRxqGtDFKSH3nAoTKH0Hj
	 wlzvobyOoO5aOi7mKNdhO09uEMD8NoPMKctMDNVqOSxLq1z5MZzut0Tw+ZGOx28GWnu+h
	 SRdxDSQZuOGIHNvI69IMBdP5BOHRjyWD2lJtTxExjAwowzQWe7k7p/0r1L8aLUDwpUCQ+
	 Uo6l6Li/BifceyNM0aBEMitqvofK54L7FdRQrM8+NeLE5T5cgTdSwzOc7IFiACbJ9VdzT
	 bBkE5WDTExFm4w8TggIYhwuXdMiZLYTuxPbfnoWlDh46V6KaCLpPFhjlw2CGQlSzNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEDC606A681
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEDC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso654911eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786529; x=1797391329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=AOpbQ3Ho1KP2v26WLldwo6BjDlNzCb7CGmC+Bof3Ic8vEHOHM9LxG8iZ2d9LMUMB86
         Od7k72klxmp2THIqijcVGqYltN2NPq4LO5rY8Wi+tTkcs1k7TT+Q8mS6tzEn6q3JrmbX
         xX0XBPnf/9STmAa2AEjGMFmxsgtj+Y8725WaTCRn9Dm4gHGFf5VhgZ+BllDgULFAG+mZ
         fVzOUvJgP3sMvLtO36YvX935MX2L4aBVCC/dSi8qj0rwnPRSjzgpyiHR5t2KTZ/Mdamm
         xPgTidmf81P9YDSw7bOTM8qY3oGx41z8jqlvRgG2Lez600wMoOmBK35obR20Pf0xRIOb
         TX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786529; x=1797391329;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=2hEjMte95pR1EUfMYPXghjGvOR/hDw/i+mMwCxk9PJ1ohOlyyfSoXF9x1VcbDibHOQ
         MolVvqJtQEHZ2Bh6S1FR7pD51qdpThuKbFw0OdVHy8NBLJGUzYWmn7wIDS30jFC4QCUs
         1hdhN0aTrHxnqHkE3E3lRgLOKbCeo/zUVveMqgUOBOhMmGIpFtyBn4uyL1e6+WiN3+BF
         PkmcZiB9/ufqISLuiEcZigkqBaGQZPtOzgfhSADGwTZHL77g+Ghq9khFBgSYFZRm5Gwf
         w7/+PoAedkmRV8hK+u2vWkxOuRsroxiuUMh16n88YYNk9TS3Pab8Eh5fS0J9LTkPRHRe
         lMXw==
X-Forwarded-Encrypted: i=1; AL+hErEPLqaNp6Oobf6KrD96XuN6TrNr+KE9hkaK/4ckAUKFK6q72U+CO3/0se+3lXUqrSoacUHHROopYZ2udg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFt66KHaOa6z1V5NW1bCsiBDXcqk6auXqRklCzOjEWnE9IxjPwq
	a7ttxMWFaV2hdtmhQ3rc+6y61t24WnKh5qCnIqvCcvqf4llDbWzqmtFmc5DC/7GI340=
X-Gm-Gg: AZFdTZfYE60Q6h0PZrk6/kVSOqygxelfwFri/+95a0YJ5KZb3ee58N0lxeWSEx2+WPR
	I4PaclAjA2LDhP0m7+wnMdRE46nQBrwenwbY/VHrwPCbGEsU4RJ0TXvUVszRcQ5F82eQHG0QWfd
	3RuvBXzWCi5Da4EjYThEINX6ifStdX3PP7YQVTFFjXhNP05Tg/wQ08MjwkJPybFh907AGBOi+6I
	ycuFFyCJlbWqN87rTgx+zaeoAGOqzgZSRgyVMgFS/HbM7WpsAGPVWEzAu6PbO/daP/+DW7+fkvZ
	8E1+8Oym4CTcGmd353UY9RSjyFEL6sSNJUGKFDdESiUVLjnprB2WM7rJ0On6DUb57YI8nohlI4c
	wEigbh6n2EwE0X3oWAgOJTM3icRfhHUx728BnXUGOkg3DoSXAT2xB/Xnkglnx9JRoCjsbOS2wur
	jBTZCCEVrnLsZaeprLnxsXEWNKUxTQnTPwX83tBoYFIiQbVafaMPOO2fLVJtrVzC3zdAvBT6I1e
	0nsIKusOwq/JAtIPSZkiyF8+BdNHA2We0B5W7UNeUCh/qNwSLp3apGPCM0qCQLzR3R76+CjO+/G
	aAsVT8gghjhVoX/uMMenuQfaeGTAdR9QKSnXFsHYG/V88Izp0jBjCt0W72H9PvIg5zk7sMZ/hxG
	64hdhW+BIwdxBu96lE+7MRedvoZOIUvs5TQe0qT+rguozuXd+gA==
X-Received: by 2002:a05:693c:41d1:10b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389bc389b98mr1300239eec.16.1796786528489;
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Gui-Dong Han <hanguidong02@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jia-Ju Bai <baijiaju1990@gmail.com>
In-Reply-To: <20261206150222.1382977-1-hanguidong02@gmail.com>
References: <20261206150222.1382977-1-hanguidong02@gmail.com>
Subject: Re: [PATCH v2] blk-cgroup: document benign race between use_delay
 and delay_nsec
Message-Id: <179678652772.15559.2578383387644213496.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:07 -0700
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


On Sun, 06 Dec 2026 23:02:22 +0800, Gui-Dong Han wrote:
> blkcg_set_delay() sets use_delay before updating delay_nsec and without
> memory barriers against blkcg_maybe_throttle_blkg(). Document that
> observing the two fields out of sync is harmless because throttling is
> approximate.

Applied, thanks!

[1/1] blk-cgroup: document benign race between use_delay and delay_nsec
      commit: 6266125b0cbad55cff820b99b880d47d51e4ea8a

Best regards,
-- 
Jens Axboe



