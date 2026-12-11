Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006803;
	b=TH4BMzxbt8EznRQWjbBb0YultKGD7jMnRUvJjCJyE3IPhUSm0UIo4tk7WOR8pJaR5muH
	 dnaxojCaNx/JkM0StH9Xb4IL0OyAKJ8cGHdV0EJQ26asaulMKaKqRpqT0w08fistjhJ3F
	 Ni+7pSjOik/FqFZ/FFNneh9zvk7BrN95MgJnE9whqhRyoIIqSzmTg8GLaLMJpaCRCfeRu
	 nx8c6DCGUUeP8PC5lq6AMeIFErilf8yICjGFvG9PxdOsIDqMjnmOpYctm30Izi1dasAQ6
	 q26Q00M9l4BuORyB2mGepm1LtUzLYTmvSoFz900QuRtyssOR1Rzzv4W90pvWkTnfJmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
	b=uBCwAL6Eed2KVsY0SFcPu9KBcpDZbcZ2PsHY52J1v/Z61ec1YBMhB1fuYHCw5T99aENC
	 gJoiL3zfqdqdw64VMsNljNBHUKpHHODzyC247rzKwVLwU0ajfyOJbx0AIHQ6XhCCnOu1c
	 OXBXoN7El/4R31kyleOgt/+juSZDgrfEJTE3XpyQNIzN/kZ3BQoyRQFZvIoV82i6i463A
	 uja7pyL7NBc4mgJ/2ZSIsusStzlvDB+z1R9zR7zwiLPktC/wFexY+GuhfPhN/xTQh4kor
	 QiYBP8JFMJ1aV/37adnD6EfJoKLAG65UAcU/fL0I9c9GjuEvqv1gCARsOWkItpaR73w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D26606A329
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D26606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0481b35c9so6070415ad.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006802; x=1797611602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=O3oMBGKTuzJHURj9JA2nhahlKiFfgDVlLCcqU6dapOSxyDkQMYeUOZtwDgwWEHxpIY
         ALH3PxfKn/p1go3xvxLSS55ZaGpXWpC4zwRZhi6rjgSH7WFy7dIBkRDqweCzwtSCsoDN
         bOpQRIahTWTqKX18MDqOx7/OWnHtYneQXKjmVlPl6/Jk7tuUyUS2b9zRs960jU62+UST
         S2qS1RP3xTvZVCtSVKcCpIIEx81q22/WrTHohK+dqWc4uHnOq7jJJ159jR7Dd6Fd3YaB
         QqVocZTG4CM+enqcS/fPf8wMxVVecJs+c/zwquVS6mLFn+n73Cgeu0PgusslI1ud+kjW
         Jzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006802; x=1797611602;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=JTVGOHqDuftsWEhyl+ElWYsW/qgWp63Z0KRyLg7CGrBwjHcO6GwrRo03agDjoxWX9d
         05B2Ih4Jg1WAuNL0dg8oOx1qORKF3bZlYuw402SZs+w3f2R8uaaYvr+k8RpomexQdWzp
         RQuag/7KbvJHXX+b/De3ti8CCm1wLBhWFgYQj3bRFXDlDbUxPlvdztyPqgB8hjqqGzrY
         o/jwSWamOwssnA/ZghH27VvFMqf+piHSZopXs6OfYX12ofLPO3SX/XbF078VKFiBuJcw
         5Za+fYix8gHXaEpHZXVQg2VWwI1Muj/7AfHKmiqmz1JDvupupnzic+XCAgplri9dmfvX
         vOXw==
X-Forwarded-Encrypted: i=1; AL+hErFhtuu1gB1wtGA1Xfj4nI8C0TIWLKGU8hBeC/B9Hrkt6fqy7A+oZvdMEj4I4YU/9IKoyj/hrLs9pAZBvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFl0GQTmQgEl+NZlTTNP+XCYeyonQ/HwiMPSOXuXqprKmaIToNN
	IyMfaIad5U7twak3luccRwhhCetxP3OVedWJceInk3l52x1goO3HSmgCpInFTGaC0/o=
X-Gm-Gg: AZFdTZcZCibiTvhKXYwosuhSsjhZv3DtKds3+9WfTfvH+Dh6sTsc19m9pApGdMHS+Z2
	d9PJCSXqdWyLFui2riNh+dvWGFiRwz5XGhaJcUjXZln4MLyNPFF292nVSBmNhFs4GQLRea06K1N
	W6xUn9+cvGrqTnbg7yy6Dik4tqZbE34EkkXN84OyGj/cZpfKczkxsn3wVpHAZyuybDgv5R1aTTb
	rLRy1R8LwdoLETY9nO/3uydN94Hg3ZF0UVU1akVZEZqBjhUqComFnWznfA4WGXenRiPVa8LmJeY
	GXUOHH6LrqfJAi1IWlAB/AYyJyYkFGENuDdl2nuNneikULVsvkfN1aYVKToHvXyf2X8rekvT61A
	5EDtlAXzergmg1/EACzS1F4aG+ZYY5P4WNh+YVQb5Wt4ccDr0p0myCK5avl0AitKwxG5A1CwdaJ
	fTJrErKc2dq+pv7DtlCJUO1CYO0YT2Ku55rplozkbBoyt58xW2yHkvTIeqAtt9i5YkU5ji+FHGW
	A5m/TofZuxpfB9Slnq/C02t+YePMRBQnnA6YNEEwCpC90UH6rYT8XwMjetmKFBIp5gMyPLjyIAM
	Z9adY2oY1CsXqK6G68tCjoKhR3hoXHglweGc07Smzqs8zl+h5m4I8hTvNd7TTuU46VJExS3F7s5
	OISXtnOORunhb0UjTSX/IV13tugBpzxPcKkKrI79EUErDB1RWlg==
X-Received: by 2002:a17:902:f642:b0:2ef:e0a1:1015 with SMTP id d9443c01a7336-2f47b8fad23mr29654995ad.27.1797006802006;
        Fri, 11 Dec 2026 08:33:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm21905405ad.54.2026.12.11.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:33:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
Message-Id: <179700680085.189222.14980572971283168980.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:33:20 -0700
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


On Fri, 11 Dec 2026 15:46:50 +0100, Christoph Böhmwalder wrote:
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.
> 
> [...]

Applied, thanks!

[1/5] drbd: keep discarded packet size unsigned
      commit: 1346a42179b6a5528a42d34ca2c349d17a62b551
[2/5] drbd: reject an out-of-range offset when decoding a compressed bitmap
      commit: 7bed91d545126720275f931e53f120bafb9a3ac3
[3/5] drbd: shut down remaining device timers on teardown
      commit: 35e2aa7cb7d12a2c9db96c6366d980382eb50d81
[4/5] drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure
      commit: d15d537e88fd5d6e1fda9d5c3acc9174c12480d9
[5/5] drbd: reject out-of-range sizes when draining data
      commit: ac7f407c599c188600caccd98ea2c22233bfd7b0

Best regards,
-- 
Jens Axboe



