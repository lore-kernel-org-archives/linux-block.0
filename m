Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786536;
	b=VvPMqHl9s8YrN0wvQyDOkTndW60P8xvLgQf0pmLX3AUQbriBF2v7BcshkmUu3ct15x7Z
	 +d9XwQPnmv0ppE9ZDgfDu9tSNqy1tUlUpkc6QAEniZHlSF41cp3CK/g2uGsw1EuSADFTW
	 wDTQC3vhNyl5d+UEdDGBmrzSUnHbVTg0OFvcMhY5E0+DjopYlhaMQZXD1REesF+iudg6c
	 QBRnlG0CwYkOWf3pcd2N0FuvTMZVsFzj2XVN/a6fMGYdyBS0Rkg+H1czrLRP7wrcFHcUI
	 00Auq+tLpfKn8Pq4oS1NOBS3TSgz7ZBsFOB84dYOIBACcXgUH0HFRE16FsAF4rHgVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XXsvDzkTP1Zad5oyRb9ciHczz6G5ddV605mgCbZn+TA=;
	b=H/Z/+trdlIdA438JXAH4LdG0KiACKwvN6lQuTutB4BE/FZNeQKqK0O5juKV0g7qfEjPn
	 Ry0RU/QR5z/nruVabIqmeFOBMnfNqsdNqk6EgsARyqCfkUMPN/GRn3o3SvlVGR0A122Ri
	 0dpzvcsHRx30/RhPldA434R6VIqwjNYaURUPyYeceNm69rjC6jbSQlp9Pw3xv82A4e5HM
	 /1nviRwrTQPLYtMdADHe7zSSfy+cP/MRBN4R28O042QN+KQDhDG0Vtl03ZgfVPsdXV7GO
	 KR2bfiGL6MeqNVjEnjo9hD+BBBxHHpFeNHhd6JHwjVgP81dadBCO30/E01thYupy1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=S1UlmoWn;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEB1606A681
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEB1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=S1UlmoWn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso916610eec.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786535; x=1797391335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXsvDzkTP1Zad5oyRb9ciHczz6G5ddV605mgCbZn+TA=;
        b=S1UlmoWnG9u5YAPt8NozR8fAJXkNTZD8j+hCl9Mo3f4rhh0268rjMdUuN9q+lzVlPJ
         ej4S1Av/k2mSzD2stKGy/gB5MDHCmf4mndXt0pGaBx68mdnEUKIH41ZJo2Zo18vzpWL5
         d4deZyIGpuIxzmvvAl2H+KZpTcPV7zBxVPLTprMi3rbeFlHilVx5AwJu4VbYULPvcpe2
         YGBdlF174x48n6MzMQoINo1vzAbF5LEW7s6iWTJ3GwWSWUFXGvs6Ml7xs8rE0QYEO0JT
         ffJCTLNe3kCagTyc25dm/6NEGjeMJAmy//T201oXaT1hbHtEiJFg4i4FnOyJQvnb4/vd
         84dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786535; x=1797391335;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXsvDzkTP1Zad5oyRb9ciHczz6G5ddV605mgCbZn+TA=;
        b=eEoVERJ7Km8ahxWh+rft0eTkacFLWpAvRXVkxseYcpBjJN+A3z/zQtyH0PB/Bmbzd2
         Dvj0zbxp1SOaYem9sBtz6NQOZjgvdvVZ/VvtAhjk36jT6ANaP84bP97T463RB4kcywyE
         s5gCZD2mGQ8T2h7W5oyVOFJ634au6lxIf98i4wSsVFNnQr/MxA38xKncjyF/Ae/lQJ/w
         4r2T87h0IAqkTlb5bu1ONgl6Wb0pT6kcFkahFLbrSBNDUPGwo85oWDKOTFHO21eNDuns
         d6YMQx3E1zKsodAk7A7VnpIlfQuRYDkB9Xeu5FLQenHenLqS/xv7ZmthYaejsgUMn/HT
         yGCw==
X-Gm-Message-State: AB4q+uGgG2qWGTVDT+qBrp9Qf3rcx6w2f51p7cgLJindCEnOzKB9uq++
	SxsWmN2i1vp6Hs9gY3P4uSRq9hZmPtCtwEQZwRpHJ1P8vy+17NNlkQspDds41znxK4U=
X-Gm-Gg: AZFdTZcso3L+pvLFu/ShIx9mqcyDqZyDE7RdgmpjV7ELRjHSoAf7MGI5QtcURNVac+n
	RWYRGn3zTrkQ9GyBSX1ROVGG7n2ay3rqjLvBvATvAScA0WMyLcHXYa2Xa6OpWlz+igYwCB0kdLC
	S6E5TRXgofWbhjZjX8CtBrHKvVnrzOCStXT0/c7nRKC3BwROOeUlQM7OEVq70g2mCGevGRxAg1g
	5uNWCh4BZcQsM1GfIFhyrxJsWOW3aNZSLka540aUhP3em+PQYljza/QeHIKj81vKS6nC/XU6oo8
	GxBERZvvEWBExPX6V0lREQDH/19CJoIshn41rWNZkf/2iSeDU9OJGT1KBbR0Dafj+xBl/0qve94
	vJxKyOyN8/KSPV5i+ANck8+dDg6zzLxVWZjJH5MHTWxPKR6yEjXtQ+lKKomgYnFrxVMGVUlaApf
	aO+SXfRQQO+RLyM8gE7xH/HYN65/t5VxHBg66cdXUDlC+kvpc8EEEUJbY8/+bxgspBncXAl+9pb
	K+2TjnAmFA/ugNN7q705iNnqoZh07m7K0m+b4rrxLivDmhzQs9NSej8W3IDxUNQMCD/BJSTWytJ
	eXraI7ctLq1eGSo3pm8iiKQRg7RtU4id9+842RdXqKydOvgpDZogaQsvaoSitVPyIE8yFy48zde
	xX8Jrw0eunQd/KM5rINSvtPl0pjYoLUQK9gIg8B94w5N50ee+
X-Received: by 2002:a05:7300:2392:b0:387:4726:abb3 with SMTP id 5a478bee46e88-389bc5c9f1amr1997466eec.29.1796786534914;
        Tue, 08 Dec 2026 19:22:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yingjie Wang <x-professor@outlook.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>
In-Reply-To: <20261201140157.345892-1-x-professor@outlook.com>
References: <20261201140157.345892-1-x-professor@outlook.com>
Subject: Re: [PATCH v4 0/4] null_blk: validate configfs values before
 power-on
Message-Id: <179678653383.15559.15284017312323869675.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:13 -0700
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


On Tue, 01 Dec 2026 14:01:59 +0000, Yingjie Wang wrote:
> This series fixes three bugs found while fuzzing null_blk's configfs
> interface. Setting size or home_node to the values below and writing 1
> to power triggers a crash:
> 
>   2/4  size=2^44 MiB with zoned=1 wraps the byte capacity to zero.
>        The resulting zero zone count causes zone_nr_conv to underflow.
>   3/4  size=2^40 MiB with zoned=1 and the default 256 MiB zone size
>        requires 2^32 zones. Storing this count in nr_zones truncates
>        it to zero, leading to the same failure.
>   4/4  home_node=2147483647 is passed to kzalloc_node() without
>        validation, causing an out-of-bounds access in SLUB.
> 
> [...]

Applied, thanks!

[1/4] block: move BLK_DEV_MAX_SECTORS to <linux/blkdev.h>
      commit: f1cbdede88aeb73c43db220dd284e63920458259
[2/4] null_blk: reject device size overflow
      commit: d092f7d0e673a6c251d30c7ad076af9ad5bd0164
[3/4] null_blk: reject zone counts that overflow unsigned int
      commit: c99135f06850a01a78ac57cf5ad3c30a257cb47e
[4/4] null_blk: validate the configfs home_node attribute
      commit: 05232db028209783c3ba5feaf25852d326bb5c5f

Best regards,
-- 
Jens Axboe



