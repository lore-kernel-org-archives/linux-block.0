Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608566;
	b=QLShIrRyxD2GSvIQVdw1tRiN4azksmchhwI2HJpY/477SZoj2xLlnYXhH8C1c3TB95bL
	 XJe4NrBtSQp3nvaldsKk3Mqm72FCOmaqJC9e2EN+5WaosT/85/rl9UMJLyJE1rOPRjJUz
	 RIhhx4gPeUr8AMV6SevJlxnJwLbOrqc85aVDHnP6siZalDxpvtL+K9WVM+DvG6WrGhJtW
	 Cq2NVJ4PTlO7rRkywhX0OTrGpnwzb6QmXFsBA0KHVW/cI0lLVOKPDY+XXNIxziURRwboG
	 VCWWcz6GceWarR7XnfBbNfNPlfyIIcXqY6ogsoJYqToWNThpK9u7wPQPccQ+IJsepWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
	b=PK4ZgYgIcwsTjSPkGWntBRSmtzQc6QTDON/TFDSZaJ+RkAKlc/UYyq6X3tb+mcHI/t0B
	 O36hoYYUcC7wvP241aHSkX622KdNa/TkwMdTny+ukKZ8u12AKeeCHTU45Ptb+G0ACcuGz
	 aB8XHAohMnJ4v0R1ZIXxG6o1XcdRSsOXTq4PFwuImxJA48BGEmcmMl7vkbhk7W32IJcuN
	 jgaXy6lMQTfOqhQKphzbC0yDPPbe74QKmYDvzrqp5BRFnGwHqK+eyr3Q1G8ONYweAlVSb
	 E+FHfax7FmRf3XKsJcf+qR9TT2wZY5deZCPRnOrlhj3cTAqwsAv47MD0Y7UQaPK6MEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CAD606A331
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CAD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d113bb814eso679994fac.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608565; x=1798213365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=yWaCmwnZ9uSDrgaUPP1WFHArK2brXCOWzb/DxNnB6EbAkTORpbikq3wP5kb4dcEe5i
         syCE+MoRcZk6H6czxraSHKw8ydqUyQY4Y7dr209IsyUcOWNaL5sOwYc9MRMEqBQdUZOS
         OYgovLUU7x9FSWNVDzA72uqrKpyMvku9icBMV0LrUgrwPpC0cVtvfRm36P8/vuGg/ebY
         b5TkFVDcBcw+TY37Xirr/y8aPYjrEVoV7Eoc8yd/pT1zjTJ7eUfE1SBh9bc/JLF9kcB9
         3Rk6S68YmqeYaQ/xyxLzQVnTjMMXQtgs92jEzWldq3qWpol8n/dWilUuYFFaZHzZsL0P
         oT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608565; x=1798213365;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=QuuhiZBRDK9NNAfb8yeffawO9riptTt1h0uqAtlHgqAfXve0Wy6k8czevrpxSekl69
         JKz86KE1twGE7ao/tgCT4eaoj1+7broXTtouY3X3L4WL3ngNj7GkCBpy2v5D5V+Lwehz
         Ur4tH0GPsRNp03S8UGtbmS5mrlIhswezm5tHkgjWmbygF76l7Fvx6USqs0ypT9fPs95D
         IixyYd5i8cfZE5rVNwqDyPzFh6NpV7U5bNZEGNXxP/V2MlREVY/i6UXmql6RvwxMBh1q
         sJqxbaegf5Dk6Zgrx3bSXDbeoeBNTf6jRYOFQoMJMKwSn81tAC0g7Lm5Ssb+xH/2QtBj
         2zng==
X-Gm-Message-State: AB4q+uGzl2UGYDPhHJadpMuxut/H1hKUjdw/ps7QFS0u2gv/XOvKwtRw
	hk8v5oafCDEa2P9Z0ARSKQUcc4XX7kdDXmvkE0gwwCbLUPuj+kVi/gcjcC07Jlk+DpQ=
X-Gm-Gg: AZFdTZfCtHijEoSQOlOYK8oMn8/8N2uILvDqksuoOWlCs20iBJa924mkxk+wo9tPkgQ
	9wNa129013M1d4rcMAkBNBMtfCvypVa3Hyw3eL0TAWW2omkBmOPwejtSP50YKy0Fr3fxwZ434UT
	qo0VErTJBDegHMjH66Ex01LHWZRHzZbG/8T4zoj71uyMXUMV0YddzyXJVkKPBWooMV8TBjagnx8
	OLTjpz8D79xFCbDWmN1WYQY+wq0ocWnJO6l3XjycHMplIBkHEd/6kBtxu7vVYldfI7ow2aq/jBS
	tHHMeW8D7Tii93TzwSrxoW9G9V3RHyHQBPgcdMaEm2Ak41ojpOsqyMHQHOaEvq9Qa18cWVLd1Uj
	kzZ8VpI/1DMhl/YiDWKn4Belt1ndWN2jUcvll50ApY2tJyvTuZbKyiZWERgoOfkdKkvzbKGHx/G
	iTCPKJDNf68J/gPeJ54uMHM0KWzf4mGc+gyKSpfD+ZZbRXf1PX4fohGvAXAyasllhw7a02yV2hE
	4bHK+cGCg5IWWnyEQG8xn4NBVm6PuJlHOZzsF3PzElxUE5t0T9UFCgpE94G/xWeIeTpu1Kr/oLU
	i0Zv0MxIeCml+b43MbgELjkakwC2y3J6ZRLwpgXrudv+IU0pOZixQYKrnv4JBMMymM4Ix81T31Y
	OyaL+rRHJB1oHWaL33jj7z7tW0UGUL5LN5CEz+ba0zYtC4QHHDAzYZzCTS0Lhk0IIQ4Kz
X-Received: by 2002:a05:6871:7516:b0:4a8:15a:b062 with SMTP id 586e51a60fabf-51112181cd9mr177787fac.25.1797608564708;
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50caec809cfsm4572035fac.2.2026.12.18.07.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Nass?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
 Ng Tian Xun <luckilystar08@gmail.com>, 
 =?utf-8?q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
 Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261218150519.74965-1-frederic.nass@clyso.com>
References: <20261218150519.74965-1-frederic.nass@clyso.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
Message-Id: <179760856315.23777.7479217075289481430.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:42:43 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 18 Dec 2026 16:05:19 +0100, Frédéric Nass wrote:
> Since commit c0e473a0d226 ("block: fix race between set_blocksize and
> read paths"), buffered reads and writes on a block device hold the bdev
> inode's i_rwsem in shared mode across the whole I/O, while
> blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
> therefore has to wait for the buffered reads in flight on that device
> to complete, and readers arriving behind a waiting lseek() have to wait
> in turn.  Processes doing lseek() + read() on the same block device end
> up running one at a time.
> 
> [...]

Applied, thanks!

[1/1] block: don't take i_rwsem in blkdev_llseek()
      commit: 755f95521055dd79e3092b5c72ca5729d99ea791

Best regards,
-- 
Jens Axboe



