Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665228;
	b=QS1NZgtWgtyTkjeoOs8kd28b5V/kx3j2tcbioIGmJZnbGmxScO6Av1tOROMQKtn21o8K
	 bAWm1Kw/TH/5F+QQ/STLeT5njOO53oWMwKr/DAOoxHUq8uZabHYKEc52Em35UqkuI8Gye
	 x/eJqO43SvgZUNVa406dE4jC2ERI+W+FgSxs7Mi/EcHZbbMEl5QWJcDhTdpo3urQK4TIl
	 XxQODCU6RZKLcIQufad23bk1DoNYgJO2xWXviayjpryHcwEMzBV5VWHHKeRZfrPOgseJ2
	 mJLlvJM3c2DQIjb47/pEzj0hoXbD4x3Xw/jJl/T4VuYIaMvj6M1qnlJlZtkVR0IDkVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
	b=yzcntN2VJUsIi3o3/+cliGwHcYYpFNe0LvuefSFg/uWWLeKzY8A/wInSmd7XlU1t4WHD
	 IJ/GR9VSIoD/3++Hep0ObDpSu8x7PymFIe/iWKezlDzWJC/bbl8HCrt296QCoShyvCth3
	 m3vhTG99sr6XGCp5Gj1mz7mWA5Cph4XqC9Jo8t3N3axsrYQSdHhiyl9ck/81zWM+/Lkgm
	 B7tPJ0w+/FDestd/+GK+LUE3kPLJLUdMuGHWvRgUOQrqa0JRezOgP+5Fvsur6mRYeFZcj
	 H8zlAUp/n3W1o/fxk/ctCk2kp1HQ5+4rYAky7ZRO99aKT7NXbSLKEQ9BelVBK94C9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQoa3BKK;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9505606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 17:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9505606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tQoa3BKK
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-18818daa3e7so53251c88.0
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 09:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665227; x=1797270027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
        b=tQoa3BKKYeZ+lEarRfr9zonNWUrMr2cQD9nfFYpkW+u2GPVdR7yoN+xHX0rgkv4KCu
         NRpO2f5WSI5Pd8yuwyRBgoyviOfLYUGG8y8b0058I8eHvy//Jn2+5RVutximvsohChbu
         orWRJl1ZphC6i459VbxWSHixzl+r7Ng3goes3q81VjEkiMCg2qVvXM9D9LVI78FkE1wc
         y0uSbQe9XM85Lh6NJvPlQnaNKJDrZIloDPZOG/iZV6tq604ExMWq+C/ihfAREuAV4+Vm
         q4KAQcQsxJhwtYrzAG7vQ2HsI8EAyJrhhQ5+y4RwZVIVps9fOZQCmeo78cBx9dw3bMNy
         yHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665227; x=1797270027;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtDjNoXl8Y1/0dbJKqzyyotjlo9g8/VOsSIcYqBUDU4=;
        b=mqa8NXAW/vpRecQ1spCcb8WB5mFPCQbucDNVQgAUNnEUR0jVKsyO/+3+OGgtd3dqQ9
         PbF+C/ec6zPyfaexT/SFJuOCj3rREaTCrSZ/MWnpcsZhZuMwKgRz4VsxUa19wc728+O9
         qgTvUw5EvdgeOiXobfmFH5BALMA8Ig3hGlKXjTexOlqUrAG1EU+v8P6mZbHeWD3VhGIe
         kmAPahIQ4v/riozsM9OsCJLEpjvAbDA9kCFp0DwuI2vn9hfLEvoIJ8KNBiqTZQ8+bj80
         gFmcfHfASXpEf+xgiP279EenC+v2+1ww3eYCeUMCWZ72vKAL09s7IwBXkhhUuY5Wkhms
         Z7+w==
X-Gm-Message-State: APuU4Z9nizpyaGtAQwm5wYc6ZHq2MJM1vZT/K370nm54onmpXKg27bOx
	Ay7ekDH12D4LNcZGW1O427mzM/UAbY656F7y7GJRyXKmnt5gTDBTwo/8NmjxsztNsDkoZZy+jj9
	hcB6v9jA=
X-Gm-Gg: AZFdTZfywIuFbQ3fX4L2rSS58i59K3kSidew+sBqJC2I3/6CkC1is5x0UxshXVfiVUD
	lPDVOwLZaFVIMX6C8MqlWYQBS6+M13FcSxbX0XZdAl/0X1e0avQKsG5CiSKutKutmFpW0OU9Fgt
	v90baWAPKRlpZXbOeQeUEftR+5Ix5SLxQQI9xievuCL2Ko2og9AzNataFyELyY3zSHbjz6mUAE+
	9EE5DFlvxyOo0+HQD2gf664QtpyImPPGd57g3OO3fMaKX1+stTXx9JrH7ncNVl2Alako4K8vK8l
	T0+3tPsvrLXZsMtIErExwmg4XoXyIXJ7Uz2UjcixGs3wohylLJ43CHICFT6xMAkCnDkPQY9Ynke
	JplLuYqSgUWWjPP5+Pd9JwwUFScwayGo03N7S9hFLYYXLBR6syvuFR9fBJa45FrVGZTf/p7lG4j
	73MxMUACqUuWQoFmFqS5b1hMit+LoPQaqfAc5cUw4O4vQc6jD4CuNsdQcogRXD6YbU/lSHCDDTB
	QbX37Sqdjf7MX8nOqrfFUo56xNWEHHUCLGw4xXyKQ1hP/6M/lFngRc9rrBOdaip3UZHxOGsHTFC
	Zow9bIjD8QVshkZemx4HLp97ZWWb2xf8smOkd9zyPMWXx6yinMQ2GpyFP7VoWq2zeue2WYKTpBB
	7QJG5CokyqBKWqPDFGTHYBUaLLVqDOTBuBCS+/vc47zk8jjsN+uILlkjHS9UEFyWYEKFaeg==
X-Received: by 2002:a05:701b:42d0:20b0:1b5:d170:653e with SMTP id a92af1059eb24-1b5f388981fmr142616c88.20.1796665226638;
        Mon, 07 Dec 2026 09:40:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm37345252c88.9.2026.12.07.09.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:40:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, 
 Niklas Cassel <cassel@kernel.org>, 
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>, 
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>, 
 "Martin K. Petersen" <martin.petersen@oracle.com>
In-Reply-To: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
References: <20261124134602.153239-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH blktrace 0/6] blktrace: add IO priorities
Message-Id: <179666522561.31598.12650301379168225051.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:40:25 -0700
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


On Tue, 24 Nov 2026 14:45:55 +0100, Johannes Thumshirn wrote:
> This is the user space side of
> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
> 
> It requests a trace with ioprios from the kernel and blkparse parses and
> prints them.
> 
> Johannes Thumshirn (6):
>   blktrace: sync blktrace_api.h with kernel
>   blktrace: add RWBS for WRITE ZEROES
>   blktrace: add ioprio to blktrace
>   blktrace: mask __BLK_TA_IOPRIO when decoding actions
>   blktrace: add --ioprio option
>   blkparse: print I/O priorities
> 
> [...]

Applied, thanks!

[1/6] blktrace: sync blktrace_api.h with kernel
      commit: dadf04683db7d85a0e70cebc565224b61b899138
[2/6] blktrace: add RWBS for WRITE ZEROES
      commit: 907015fc71a13c14f5c71558dabea83ebe064d43
[3/6] blktrace: add ioprio to blktrace
      commit: 8c4ce1834302f60b99fe23f35bc485a2fa1586fc
[4/6] blktrace: mask __BLK_TA_IOPRIO when decoding actions
      commit: 92193b00970a249cf6ce68a2df3722774aee9e6f
[5/6] blktrace: add --ioprio option
      commit: aa6acc6a1babcd173f80180b2b7d0d5b272ba258
[6/6] blkparse: print I/O priorities
      commit: e11406e56810923666333902b90dbe0eb6f8352f

Best regards,
-- 
Jens Axboe



