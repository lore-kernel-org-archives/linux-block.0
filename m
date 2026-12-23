Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998692;
	b=dLXB8Z6Y5Pc5xnvXX9XdEMdfBqVhiCKbdUvHo4spBshmeq7umwMu8SgEuhvNL9KOjfw0
	 SV0CcYbKu6Tagg1zwsMiib6eHI6HUrMoW/SnEDmLxr7AUKnozJWwPb6j3jVoE1jaFwbAY
	 IVyjWlPBLtfcHSzThoecNpEBuE+ei+6+/kHAlPTkDAsZFx6jPZQf7Xe/5xGcBgmKmtnKG
	 u5uzobAC3IGvcco7/0cyaC2tmbg2Duuu+zfA7ktygNWFEc6ZtaWCf/oBqnX4XX0VA4j8U
	 LGlTie/h6ETdCvFVztKCBk78t8kSw0bCz9NDYozgPqoq7mGBobi8Vf+jufhzKtVKeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=O+tjcDrRg+r7nqqZ3Xa7fb2qq0UHrwmU036LhlIAuYU=;
	b=ZXdFed35cnMYob3+2HqhA96KtJsYcYmzCMY4LmQOvSZiopT7p1wzmX1KJv4jdSjONTyq
	 WniNry1Sa1a6uL6NUp1Xf6BZFCaxDBadliJqEk32NXE42xm6ZjMzSmFqLiEV31PTYSfQC
	 rYrxtrTgIRdOxQSZq0fZGrID/Px+/OJnhnHAVfSXjsfsuF7VUGGZbyBug2lNZuUBF0Hmj
	 ZOT5bPmC70DvVSp7dgPyDEg5KlxhiscQeqIUmXg6SW8k6bMZVNwKYr2OFNd4xqWEWIGc8
	 RaRF0yODfPkxj3vQeyeSHL4jp8mclyGSH/fCxohN3ctWHed/lEVWufsUCHI+53qNDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MMbHKevu;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FEC606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MMbHKevu
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so2643600c88.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 20:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998691; x=1798603491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+tjcDrRg+r7nqqZ3Xa7fb2qq0UHrwmU036LhlIAuYU=;
        b=MMbHKevu7b1EomvOjfbEutas3lCJpTJcXEZ+Hco4g2WnGrSH/iDnOk+nuyy+J7mvhF
         N1yCvbGqRiu35/wREsDv2cpNFIUOGY7BF4Ke09FhXJNylxEeIxZA4yr0qRdht9aE9fnU
         0qqXbGhsOlSDLTnHSHNZRt4ZVoIwBNdRmDc/7vLwsBUMglwVLMwmoMOFdhgBHaolqp/V
         sdkyMKt7fT68cfcu86b3HsYhxwz2IT2Pml/JolDRM94ongrR1oDZLi1M0FpZFpQ7eZ1o
         9DSuEJcWVXB7UqdqaB5BYHPAwAj+zP6S5VBOHj6kcJ92MB+423ipfM5KbzLv4MIb7AGR
         3u5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998691; x=1798603491;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+tjcDrRg+r7nqqZ3Xa7fb2qq0UHrwmU036LhlIAuYU=;
        b=urXM1u5aVsbVi8E2pJRXsWrJmaabdsnw6Q3SxuJXqRQx5AYGmEQDeiI7wMPEhubfw1
         M6gbWBJemM3mapJgWoyHd7qsLlgMNb1SWZ+p+nMHsvUqxKxkd0HUoCvBqPo1RNYH9BnT
         UvCZeutY3p2hpodXYZAgT9QEFDQlCMeE9a7GZy7XPrO9ysIzLkU5LJLe50spntLe8JGk
         X+05Azq8Yep/1nmM7dXxsFB164tPBfj0+oX8TZtB8XzvFJEpf8K8cAPwYGuts4q4HCUg
         SwZlObTg78Max9tMNVhgmsMyNp2HJlCNhsCKj0mE1vvcqpcxiRkv26ag0G+tIxbce0Hf
         BQtw==
X-Gm-Message-State: AB4q+uHmLRN7whBFGaHJe29F7ZnO6M15VaQ+U1S1XTt1NfTRZtPuRwHF
	LBbqQWFgMaHyU0rtk7yb8cIaOTVPBR8jq9hjEtQBO881WHR7ImySK0aYksoCzNtkc+YZsWE0muh
	LgMjJ8Hw=
X-Gm-Gg: AZFdTZcTeVMYttphEtD1gPQ/WKrvm0BNsp9QMwldPmU5Ra06fMcAEAB9VHEwrnneWor
	h/DBjsSGxePKD8I7/DZtQ5aUXpRxgCGxSjcyqQAm7F99bHNugHsIeQHCOgTEBJySrJWrKIsyzVB
	CxY8tFuYEdHWtRQm6PJLiCCUE7sc91D4/4UYsZO/xRd5dh8NHueU3Jx/H4bPONKJ8K6oruqlqg5
	ASQgaAHQV4dKHLH4DsvMEbWtr23OCuNC8hCAn40Ygm3Rq7fvqm/uqwfAVHTTbKi6OQfTLSt09Z8
	ZDWM5W1VKZwRjJ/DWoiGFNBxnVGa2ZXp3apr1mcxqsTB3Oy5KEeh3yHJusTqGfPXvBx8VPK+nLC
	gx/QorVfnB/EpzSV0Yukl84XODu2UkNwjBP178O4tug6cz476vJYsthOTe16yQUTzI4+Kjle1im
	BU2+Xuofgmgz2/zThyUP2cZSpP8e37KgJZi3ZEIbtx+QEYaGjcG96PiNjLvFq5siuNlzIEOMKQq
	S8c7pCMFJ5WCMb8LV07JMX1lG8QkmKEf0HQslwiDz+pmzgnVvHu8xGo7Hp7MOYGFBM/VfNlwBgx
	0De5ifjEl5aQDlB3qaRLY9fhiYZBaR+58WDSoxzRZFoRG083zs9iy2nKEmBp2j06iW8B/xbMeCV
	IOf+ZJmGwurUsTReIErdU3eiDbYrW6pgTG/EqAv8tlDq0ONyb9djZ36yB5C5AW4Kce9kWwrp8
X-Received: by 2002:a05:701a:cc41:10b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1c9b96d1e31mr4059539c88.30.1797998691282;
        Tue, 22 Dec 2026 20:04:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm36824329c88.13.2026.12.22.20.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:04:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-block@vger.kernel.org, hch@lst.de
In-Reply-To: <20261219080231.623450-1-sunjunchao@bytedance.com>
References: <20261219080231.623450-1-sunjunchao@bytedance.com>
Subject: Re: [PATCH] block: pre-sync bdev outside disk->open_mutex before
 partition scan
Message-Id: <179799869047.30991.9849920477817026078.b4-ty@b4>
Date: Tue, 22 Dec 2026 21:04:50 -0700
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

On Sat, 19 Dec 2026 16:02:31 +0800, Julian Sun wrote:
> disk_scan_partitions() sets GD_NEED_PART_SCAN and opens the disk via
> bdev_file_open_by_dev() -> bdev_open(), which calls bdev_disk_changed()
> -> sync_blockdev(disk->part0) while holding disk->open_mutex. When the
> whole-disk page cache has a large dirty backlog on a slow device, this
> can hold disk->open_mutex for minutes and stall concurrent openers. We
> observed this in production, where smartd hit hung task warnings waiting
> on disk->open_mutex while systemd-udevd ran BLKRRPART.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block: pre-sync bdev outside disk->open_mutex before partition scan
      commit: ebb0f136b3b40f1ef5df7717da68b0b9cdcaff2b

Best regards,
-- 
Jens Axboe



