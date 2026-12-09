Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786522;
	b=xCnXV+sf2gXM7yz4nwDsg355+dgktUWqwz8AcPcArDpSBIQsZbAApmrvOxc47xGCOAp+
	 MJ4MeOMgMBzaOdRsvgTVrTPZoK5nc9wr4DKbTf56FF6vFvHL1a6QU99sb5Jreu54S5EzC
	 4DmKkeC8lqufVjNEGlXUi6edpxkD8cgFv3EI4nSWXhbnxLnYJ+BTTLIo9jvmY1EylbZBC
	 T3J/t20RAaweh4x9HgTD1j4WPTWG4HU14ivqEn8eTNEzM2DwAuvapa9x1xHy47g1DAtLh
	 NWa153tIc5bkyy0C/eGJjtMeKYd7PKTCEaHjsZxCOdgP876fer1aSo+n0jdrVsUVx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=KgTyjSdIPHbJVShiGk4dwUg9+VizE2lFKOZAhk2Ku+4=;
	b=RPO02vLApoohuDngH2KFbgH+EmbC5QsRq39Tmu8HOegomfkrx9IimG3Gi8RgWT/w//T9
	 Go7xk1sibIi9JeIEZfLBVQUTZUXpmwoH9fGZi2IGQQrJyZx2B4EN6QNXIqPegjxA3DX+z
	 90cXKS/tUnyhVcsjWJiv6f5vVzSgkT/pAXw86m1v9i7rFsZ2fc4pkFPIfJmLdBqBqYQPd
	 uKHlDiLV/FW3xADbpLJ0GugFS6LDXj/9aoNHVRijbc+E6ax4KnoPiZHWO521tZyXlpP2e
	 YD0O8PsG88f2fK6wsNwqSb080JKdiUH95YE3T+9MRjLHwUpI996MvwVcTZM1g2p4u6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="o6QCpYb/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06BB606A333
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=o6QCpYb/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso843584eec.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786521; x=1797391321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgTyjSdIPHbJVShiGk4dwUg9+VizE2lFKOZAhk2Ku+4=;
        b=o6QCpYb/S+Yh2xabLVRte6ds7BL6L0hB77WOqypj1MC9bvpc3t1C5dNRaMr+jiJC5l
         8vTzAHV5LR0xX9RhU5tjPlz/mH/JAb+w2P2AeYDJPfxFD/8LDJCC+X493JCcvZCsZbz3
         J/GnHic5pwQfeZWTVJVGwkf67iIccKAo3HZAhh2iuuW9WbHDjr3FtaXZzVBbQzaWKAhj
         xLUgRJLAUNzE3rw8N0tmMCG4kAZKj5eUVNs6Jnsb5eDfxPL+5AAxFh2pusNT/SfhhH9n
         u1WgW92dhMIlpDfdg4BbcEiUTM5ZftQBiBHtA9Sn7uu9yQJKa886ZXgIJjWHEU8yLKYU
         +kFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786521; x=1797391321;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgTyjSdIPHbJVShiGk4dwUg9+VizE2lFKOZAhk2Ku+4=;
        b=iup3tVTW61ma/owS4VE/PlJZQQLMAVLprA1xSfsPEBEZWc1c7Oeo2qLeKBvvYZxCWr
         2bpBi55Va3qLsfoIviZzlTxlNa9UPHjuD5jusT9XUwolqxSwIJhydKAqFN3Ir9uqEGY0
         G49GU4/qfZVoLLtOeh/ybCweucchE6zSnPxhfFFy+5JftEDogDxh4DOkvP6/psMt1i/V
         ymaorLkRz6fMSS9eDn3lwmN1Qg5rFVCeHjHpBwoOQKTQtsFw8yaBoX9O3L0YKIfqOoMa
         0yQEruUyc8gXT7Naz/JeMnucmT4tJteDNU31/ZCTbn8ZPiP3yNKI7QcvnnRONSXr0rjc
         TDnw==
X-Gm-Message-State: AB4q+uF4UbB2bUp+8hbLhtGQ+q6dzWbeq1TxMhHIvnmvNrEaAmjjbIhG
	F4cSXx1IrhXjn4ePgBd98QhRbUVjNSqA0pdkPxK+KlTucn/RpFj6c00ZXv1ymNTCU8Y=
X-Gm-Gg: AZFdTZdbp7FYK2yQEZbi0JciOjze4BOU6XjZHjSxMdpd8XuZLZbkj11wFN5/ty9rIg7
	WtCADx3WMwH4C+dvRiYa2mAffPxOWrjnwpHZr4/m9OkvyCIdZ8st3BXNrne35rup5sDiWS+oSRQ
	xpqq1GUe/25a+/TXICch1YKfN71Jk5fShtyCJCaETJSwsYlm7+QDY8gbHTAvhcOLqLFA/vdM/wO
	fj7AsGguGpG49H9LiMxPlobZxMnQM5kCtPRzxNPd3/mC/wKfD3qWOP1uSmWc0OLgW7D4eMpWSbu
	RIYzu14Aj3+r/FyyvYjEz8SdJuv1sCdKhx8ANhQzeJbkU+kemKpkpoTdDIjrk8qERCy6yPOGsSY
	Vm1hrkDTt4+9t2XUGfijGwALw3EwiGqvJye9s9zSYgt3DREIRPS8rbCDNJF4g+E8FFj9RK3goZ6
	DTI6zQgA8pVULdwY7INCX0a1iHImu3MhX8t77W8tiA2OJPCCUUggrtTgdjPXk89IYTfODxN8NeN
	PCvRdQp74PPkQEhcYRSW2R+Xc7woC6WcqhF/sMaiISEibdAoVbRa/cJfZmB8o4KcwA99kJJR2/8
	mJ62KwYiPRM5CUvW1Fco2a0FfCgtipCiQur5vIdrwQHV8tX7r1YqT2Mu/4D6HNRNofmcIB1BLlG
	MlF1RsQAjg5TJgMmtv7p4LWLHkKt2a8tqoNYExgC5cAqdhKup
X-Received: by 2002:a05:7300:2690:b0:387:4d80:eebf with SMTP id 5a478bee46e88-389bc42a04fmr1375721eec.5.1796786521291;
        Tue, 08 Dec 2026 19:22:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Mikhail Gavrilenko <qrutyq@gmail.com>
Cc: linux-block@vger.kernel.org, colyli@fygo.io, zhengqixing@huawei.com
In-Reply-To: <20261207143354.40115-1-qrutyq@gmail.com>
References: <20261207143354.40115-1-qrutyq@gmail.com>
Subject: Re: [PATCH] badblocks: fix infinite loop on ranges of 2^31 sectors
 or more
Message-Id: <179678652067.15559.2427309515860833849.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:00 -0700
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


On Mon, 07 Dec 2026 17:33:54 +0300, Mikhail Gavrilenko wrote:
> _badblocks_clear() and _badblocks_check() walk the requested range in a
> loop and advance it by 'len' on each iteration. 'len' is an int, but it
> is assigned the whole remaining length when the range does not overlap
> any table entry, and the distance to the next entry otherwise. Both are
> sector_t values.
> 
> For a remaining length of 2^31 sectors (1 TiB) or more the assignment
> truncates. The result is either 0, or a negative value that grows the
> remaining length to a multiple of 2^32, which then truncates to 0. From
> that point 'sectors' never decreases and the loop never ends. In
> _badblocks_clear() this happens under write_seqlock_irq(), so the CPU
> spins with interrupts disabled until the watchdog fires.
> 
> [...]

Applied, thanks!

[1/1] badblocks: fix infinite loop on ranges of 2^31 sectors or more
      commit: 1958092941a73819e535f858555a858b407eb3a7

Best regards,
-- 
Jens Axboe



