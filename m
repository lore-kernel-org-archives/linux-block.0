Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917276;
	b=MLh4U65j7Kiimdd78h1s8MHGv++pJMlKkPP+blQKZ1BZZjhTKLfSwAewHFIsso9Qlwhl
	 tVZ+r5ZXUTG0oTZVNeh2LlLOc5/8pA79aOmHInmUfNWvTno6xnoxWpzmdRbPglrXP+DHd
	 rJZyxROQ4xTukBy5uxzq3Ah6aSIhtGLbGUte7B/XuFrueh4CnziB00i4LNkHSN2pMtdvG
	 KB1hV9jGI2mzSdzfxBDZXoo9xxnERhaAY9RERA77KE9BFDsG0KZxrET1fi+kYhZ95f7Bu
	 1velcfhWTkDv1GDgYb8OBxeL4cGKKjG0AdEmeZWpz4FJlF0ZEQInBoPUYwZgBY+Evfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
	b=M3FK6CINVSIWQykB9hC8gQpFy0Lm3rhswRz/KF2HRxZ1rNlE8eDWR3LwURy/BYiMGxRA
	 VYF81SHZS/jeaXbyYeM5pNRUBWMLF70+wutp7mSJ3hjU/xwsgdtCnBnxwQFNTp0oSTyeQ
	 WJVBfZ+9Vz18GcpLiJlJQD9HdzyNa8MCwOhyvOpAf7bdI7ocp72SWhqxRbZ+E/HjsbVv2
	 39fFYV2hzZDITH8E8TQKMmM2PLFOIFyBiLTa70rDE3pu3Dm232fIbjFBuyV+F0PNm2snp
	 kMsV5pM2uIDYjvizIY2wv0X6jhIpRDAVLOTicIkBY0uUif2HvsnCK9Ex+hMHxumcmuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HW2N7K09;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2F8606A327
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2F8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HW2N7K09
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so4363675eec.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917275; x=1797522075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
        b=HW2N7K09L8sDv9VlXBjWZ518E0pdSfsMdgaPv2FmHZWFhBmXQ23rPBADejv9wn7w6V
         BUwsPEYwdvy+jW/+/RC8/27ObxF06zGTnn89Rfznwg3aIuTrQrClUUz+WX0QZ1zsA8RP
         wUIVSK4MCuAqBjdGUzDFPpUHyRrc9zMrFVWRkTdhOo60O8dO9gwHXVD/TTrxthczFHog
         IS+g5BEcLayrwHdS1yWITa20rc7RYtOslBbnf97JhWH6CqfNPoSiB9wTnNhLQDScTE1d
         PJmpN9jTSS3KUjkttM/ovgIxzEqSXfsKfgMFh7Q0fT7BUk4jyL5HWj4a/96Fv0AheF3W
         G0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917275; x=1797522075;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
        b=F/Jt8VmVUJfiIFlRi/RD7KJQa5t+z2y3+juEnGtXgrr1BHZVB/9p3PRut6OuOdib7K
         5YuCcoQw3obEj7DWq+QwjrnUSl6nVmYGzxeOOyIvQaInOFKLOx8G1JtZUv/n/SFUJp12
         rnCPNf1TjGyXwOkw983SGOB2tvXpKrtYnkZqmiq+/uPCBzCMRFskDMWPwZ2HXWa12q1K
         kZecN5QSIZWmeej1p+1065efdVjWDRh4gt5e2WeuDLZ5mX7u9tp9BdAzeiicNzWWWhAT
         /xTlVtbbRFhJZu1EWTHjLgkgBDFG2DnPAytaThJw7F7sfFoKVBXTCcPRBINYoRD/950C
         R7kw==
X-Forwarded-Encrypted: i=1; AL+hErG0TaAF6/K+GoHp7FZoo4wBo3Cjzocy5kjclv+21fZESinuX9DHezo878uAJR4hrtFdrd3e7cWRUn07pQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9GJKMV02dNXgI3fwgUiF6B75V6QqJ53twNWV9u/596jadOqrQ
	F4hi9IdhptfG4ZAp/+erYWDCfo4jn3qazgHth8iuE+0/qY8fE21eKwtdMGrH1P+8+ng=
X-Gm-Gg: AZFdTZcwMgeDIjYZKUPNzzXqIy1namNCC9w7O17BiQm1jJdqwCKgznjN29il9p38+XE
	71+XPZ3YwK+KNSZiraG/KQEUnn//VkLspo/kCxcBrLcaM5e03jzEkzcayTvj/JHzd5zsjvYWeT6
	lcN1Hxx6R+J4otRAyOYOUH2JeIA1gXc5IxAdcM1hGFFdKNioaqcgv+tQYEES47sF44Mn2+wpq6w
	V3snImyJ/rne8/iR1PoFrI2wN/jKOYfXGF2L4b4GfsgkdphWAYJYcIBkPl3wJZrrUHhkB4DHzpm
	VfKX1HTg3QtN132qTX1P6Nbi0IfHojuao0SMTec2WxHZ0bZbci9UW9l6XBzUrB7njSEaFYbKhvh
	7OS2fjhzvVSXKdxLakGCfwxMffV88ANm6dA0J5wSgBQ8EmEXKNqwInLONxlnkKKYZVIEwiOer/5
	HCnIucfoMEkok/JUhi1UUVPMiIqHvPQX4Uluy5Z330Jx31IcBn4RIzHyDPjCpa2CaydjwsAVYkY
	LBaxIHimqh9R9To0RtfSA9oTneaW2BqgVqNh36FjVaM9b/bP2G1MqkQK6p93Ay9CDP1JE+8Vurd
	yKP7uVDSXMURizauij18HKvg7lYx+imRbGsfXmDJ9iJ3SNJw8Qa6JzLUP8ZBKh/HcUW9LjxPNOZ
	SutyTsLTPAWhildLoBjvSWUqUgxxj/4/3+wdwh4nFWnP733QVzNxGIl6Nb6AjNP+a4g/XXQ==
X-Received: by 2002:a05:7300:fe49:b0:387:4975:eb1a with SMTP id 5a478bee46e88-389bc542b1fmr6188707eec.29.1796917274972;
        Thu, 10 Dec 2026 07:41:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Cc: Christoph Hellwig <hch@lst.de>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org, 
 dm-devel@lists.linux.dev
In-Reply-To: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
References: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
Subject: Re: [PATCH] block: fix segment count of a gapped discard on a
 single-range queue
Message-Id: <179691727426.31811.11040839455784439784.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:14 -0700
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


On Tue, 08 Dec 2026 13:34:28 +0100, Alexander Ivanov wrote:
> blk_recalc_rq_segments() returns 1 for a discard or secure erase request
> whenever the queue takes a single discard range. That is right for a
> request merged on such a queue: there discard bios merge only when they
> are contiguous.
> 
> A request-based dm device, such as dm-multipath, can move a request to
> a queue with other limits. It inherits max_discard_segments from its
> origin, so on nvme or virtio-blk discard bios with gaps merge into one
> request.
> 
> [...]

Applied, thanks!

[1/1] block: fix segment count of a gapped discard on a single-range queue
      commit: 2b61605ba14012a4735a4f9f29e904e174381c93

Best regards,
-- 
Jens Axboe



