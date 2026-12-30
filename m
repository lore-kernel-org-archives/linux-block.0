Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637862;
	b=vDOVU8n6xJjHMM1W5I+8yLBzRMMR6KyQED0FohbI8UJZIRXjaX+k+r4hm65DkJSIfqOt
	 O8e7TowzB0bKIMOSK13MIOgqBM9aTZg5uK4+sM07k4qmzMZMszZMqfU4E0F9wwGaj04Ub
	 +VwKP5xnqmKrPWYw3BJpX7lEonu/JW707B4W0iBJI4dDNcsokn83ADJIhaVE3krTgW7ox
	 lJL0xRrejCDCerOWfJJgNAU7cVcaoXHzvogDFV9PA7OgVqxH3CFjoYprSa/vcPm+iiN0w
	 yy4t2GbyPhgXQ1727lFqu6wnjegeuT2Ylv/DZZiS9zSFQqQ2NtkGvB6BeG4/nIyypDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
	b=fjXFNAp8XlzB7D5QRrIuZ8X7ik1k2QvnJ5Vf9MekdItI8s/bwVHObqjyk3mBJ7nfQbZl
	 4cMVtCqHV87ze8W9jsrkHTmgSYqgEdb/uYWSZMBMLqxqA/uXaBNX9ci3NvxPNtFdrZGVC
	 TotIYBJbrT2PDthn1VP/rN8fO4wzVy69zLVi7P53DGC9+aUelQqX/LNaLJVv2WwZzrmAZ
	 Rpc36c7m6XlvyDPM5pH5ZXoMyiRXjikM61zwfx8XWCUoPOtW52F4vNj55tRb/g9WFy3re
	 LhWprtsEQ/8FBWePgbO8Lb66KBVWUpeGpUpb3TB59gA2Uxx+QHp7lWPJvP3EHfBNPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C82C606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 13:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C82C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso8655936eec.1
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637861; x=1799242661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=fBr3cpr54H4IXNSlPxoSc10f+NujJmqBYvSe+J78GDg/vp2f9fxAWUfIj9LAwa6u1V
         vdkheTyYXhcsyLuvOR0YFpoBsly5EIhi+3DkA92RcnYr81cLal3TXFUVxgT2YWTz0VBi
         a0tsTzfrz/Zje9X+BLYJKe1qKyE30zLR6GAimFEx3DlKBuqjPK1/nPdUco9No2ibly+k
         an0c5PEfQ0xsqw37JboygyUt/zuwuUbZt8Em8t4mqKJsaYwHZtkce8uF8m8ZD+aLMy8t
         AsSpogCfzdXF2+HRaad4ds2Tor5vjMndplDoee4D+Wzq36cHTSFQs+Cw484+gws2KDji
         VpDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637861; x=1799242661;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=p9/wdIi1Xxne5PWLix6ZeP++ZP1xoba7eD0nanYOZMsMCjIUMMoWD3owBxEmzHscoi
         71CWoAC6KSRYfnqUTl6gh2gSecHdypNhL2V/mxPENTFBtqoSuRB8fTOmi4tkc287TMrN
         nqg/FdMHymAd4m96Z0lhpjleQORRZnkMBFEUkhmD1dxMpFviULBvJR9YHQld71OHCBbl
         kHHdAbWsywAbQHX7XJe50MLFMUOKWj7QKj3v9Nmailv6ZyOzC4FlDmsij+0K3MV2XF1a
         ZO6fmVigaerN/pjoL5D4eFgc0C9nkoNm3DQvM/cmQQdYw3oEh0yIpOHA2ctey/9VMXWD
         LG/Q==
X-Forwarded-Encrypted: i=1; AL+hErEwZbABqtHkVQTi7gkbhlyVHXkvww9ofAUwhJYvoRTrywqcOH8EhM76AUtgq8ZZRD+BbaRto5vGReLhYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFe1LyavGB+a5C2Fxe6oj9B5q4JpW34mCR7XzgdmXpTOoWgfCXU
	6EIkqM7dSyajlVARjMdJwPoswOrnqHEpiR9lHem/KzJ+XMDfgsPJtuun7WtX20Kl/SjkRB7YPx4
	v5zkv4yM=
X-Gm-Gg: AZFdTZdDYGaGO8cP4BdFAATS5uAqXTETyQkLnWzaVjMmy4QGOZ9bDa5JkquwjSlb2iF
	rCJO/+uAekWAYTMdQBMTrbVw3mwJdo9AwqQ6RPuSA4I2DusmueFNm1Jshhxv2B4F+23DO11dhDH
	rsgPoE3gh95DSIRCEPO/ygJTTJ42rFGhWDcM7HNpEWC2kCtgwJ6EVEjKY4PgSKAtr+aA3uqdsob
	VYNXE6unhLWYoiIZOV/bpmDWsA9m9WR5N0epXoOa+OjFie3i7wire5khG1k06oVOZshe+tk0Htt
	oFsNg113VBbwUiZuAk4lLbo/swkJ6Jjcsd4k2q90EkxGrB76E3zmaNhP4J85fGHD1dC9wono+Ug
	aPI4OgjCUjfOkyy9TuC+X5SwiVbqcjIGKSu0XCp3R27JVe694dLIQwohXEvSm4qWFopx+iOK8aW
	SlZuKsk0Zc+LlMtZ7H2mVChrW/nwLxqXFfEIxrqCc28ylZbY2F7z1TdTOq45G4YZxiVsL+UCnri
	id0VSm0JoVq4LRM2Go65Arl6OofeG8gESbjt45Ip43Xo70oAULRUEJZ9TSTiuNeUvLSDBGShTeM
	3uFzrRSrB6WZHEOM7hfQ3uP4K9oafnAsKJ8rVl+x/E7qXLyZMoWW4x8qA3KVPnmeH025rbmnv0y
	KWK5BZv0fdZvaN/AptDi3ILu9sxlD4Fb8TlwJZ1eml8KqMulQuk5FpnkjFlUvIrtECKXW5frh0M
	vyUydWxospU4L5t/JheQ==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr42867683eec.3.1798637861200;
        Wed, 30 Dec 2026 05:37:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm61581607eec.22.2026.12.30.05.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dom Huh <domhuh@google.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229205822.434321-1-domhuh@google.com>
References: <20261229205822.434321-1-domhuh@google.com>
Subject: Re: [PATCH] blk-mq: order rq->deadline before publishing
 MQ_RQ_IN_FLIGHT
Message-Id: <179863786037.30729.10713338752872513824.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:40 -0700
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

On Tue, 29 Dec 2026 20:58:22 +0000, Dom Huh wrote:
> blk_mq_rq_ctx_init() resets rq->deadline to 0 with WRITE_ONCE().
> When a request starts, blk_mq_start_request() sets rq->deadline via
> blk_add_timer() and then marks the request MQ_RQ_IN_FLIGHT with a
> plain WRITE_ONCE(). Concurrently, blk_mq_req_expired() reads
> rq->state via blk_mq_rq_state() (READ_ONCE()) and then reads
> rq->deadline with a plain READ_ONCE().
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: order rq->deadline before publishing MQ_RQ_IN_FLIGHT
      commit: aff61315c3c87b15c7066e764a8225da8be27b64

Best regards,
-- 
Jens Axboe



