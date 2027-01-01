Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832293;
	b=qms7MDLrULYoB9kXXQKl6B4WtYazOUfSgI8GUG54p/rL+GgKeCpy3TtLOYkdj6f7qp2z
	 R6d4786F5FnoiTaqP6MA0wBrlbMEPpI2/+ucdpUVMy8gfAiMGKh40t8aeNmOT2i608cqS
	 XzC0DJnDyUQg147l92S/5c0L1yAyLyY0rLF/r5cAtJt9duWmyUsKiov3sk5lovcSlOdmQ
	 FsO5mt6f3t/t+qXaMzTOJoAZu50MwZ2SgDIyQJpTaNJn0HkFya1dC3nhgeBCgzOmnGj+D
	 oPFKYbRGothfRJsmXcK+W1YhzhxXhtElEKp2dglDr5Y684ge2Ep4oqZ/4MaKc6QLTLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
	b=So2pVBgthk5D6W9ZORQnQ6xu6O8GWAukMNGxPDu4PLPQLpBaxxF7/mmq7PGWtJSfovWV
	 lON1QVsCSzNPbHIvR7YUk9oBEFPmDOxeGZ7zMgCkN+vdzAjaV0NYN9c8l8MDjPKuViU70
	 UyxIIE856jV1+YG4azLAdivboO3K6luBX63YGtFxnajnJAs2PPouFFHAnn2JcbFjYftxR
	 gqOqg/bwWvksp3GyLqEeDCmEjSsR8ymBbSv0I80vb2NrIkT7N75aaztzF5aDIEq6Yw36+
	 7CQ/CnBH6hoqW1BA0qUj3s8v0+ioxqx6j9JhAg+W+NLwRujLGEFgJ/yeXF2EYOA7EBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ATE8mX9G;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B895606A687
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 19:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B895606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ATE8mX9G
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so6608667c88.1
        for <linux-block@vger.kernel.org>; Fri, 01 Jan 2027 11:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798832291; x=1799437091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
        b=ATE8mX9Gm26CNglk/6o/vemUpjcJ8DGD9g5RFOHXwu62oaw6AcoOkhY7d29dxnWefC
         LwbqDdKrVULgSGiFm/orANy+wvLUXDjZZPk7YyfyTjvWx+1Oy+N/urj2QCwlrGkhJFTj
         sKgqYJlM9bzQzMsICE7Q3xUOQuLGl5IeubFslnq0FApM4wQDy4VMaK/rqHdWI3gy6zGO
         yV+a6ejvnyei08n0V0yEjcu1TevKQvJDGigqQZKsAI2H5mQuI0svYd87kxAPugvud7Y8
         ecOENs+NHivzdRYoLtZKMlJ8kt4KtmmkjeDMFTbLFHg6B2JX4qMIrgsXQMEaZeuUGBms
         VaUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832291; x=1799437091;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAUnksHe+gH7OtgUVUvV1VmUMqgO23FwmE5oEfscrIE=;
        b=ipd9LPhsfk8K3NnKdhueG5viz4nckEVt95kNoF9Dc2AgdayL8GOgk23Uxrkajrrbyp
         UJefG613QskiUJK6B3+9B/tfQvhbuiteFL6/xWpoFYRGP7cdQjX+ukJ5AivTLAGcalSB
         Y1BdbWUxNWaLzZodWYUsxJN59VUPjTbOpUta6znjqkEFKutLegB28Mbb/ulWD00dEcpu
         FlcxPA6QefTp9wx+ZAq3zNNxu5rBvPWXTmsFEKE6Xew3wIoVJulj+NHdoJ4T/NjNzfVM
         P3hnDfR5AGj/9MdKYaL6egCDvhmeVcsaxg8C2yv7sTAO5NP6SKxHt4Y5Va9qLQEK8zY4
         N6Wg==
X-Forwarded-Encrypted: i=1; AL+hErHTQo47t4JO2v+gy51tVSs73Su53VrCB24mpriFzeYS0vkCMA7KAXD3gJC2hjURNKYH7DhbJdHK6EDIxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvOk8FSkVeFiRT6ghWyuBoktN51fkpSuVS4pg1rqRWbWsnA3FL
	kePOwm/WVaq3lwD3oL3ZgHjJw9u1HfzRerKz3ZgIslH4PislP4Q4250pkg7ju0mioKY=
X-Gm-Gg: AZFdTZc+J15zZVjKJJBweKtl0aac2p2PgY9d8FukijDavZ6JZZG4xUO2pp9aRq3Cuif
	jYCxV/achSmv5hj2ADGxcT+uyVDCjFceSKNkYnnN4m1TmyGI6jiTdpdpW1vAweDT5rOKwnQfjh6
	uERCkDSBz4Grff6PK5B04IShhLwi8t8T8vOH1aQDpUXnGOzvi47W9M/SzcML3AhGdfze+MT11Bu
	F2vumCiWUeE1W1ooKnzsSlpAt5dRQBZsDbIh3+/hBHwXmZ9kd3GbTzuwvlVeZYUts12tOyfMHxB
	NqSzX0PlAjcH41QoNxuc7JuKbqBaaSlchWqPGaArhH+bxS0rXVVpXPVrZRH5sEGZf+x9FIF+dTl
	BZ140CV5beB7I6SUvHFSoKOL2pjPdRP/KxJc/8Q1feyWKM9LtcN9V8YXAXV/cwJr8QZKUBH3raA
	bywJ1Ccz70yeUShXYZ2iIa3szfPJ7kfZn8rWPRl3p8d3U2aELBk9TlHEBJ61hQMX+NgA9bditN5
	fTgzHhyLILWdcfio0CxS1RnZ4goPDF9VIRP7q3blyfIfDbO8qGujOzc/ilQIcjfc42ipjghTSVw
	ki5nlF2PcH1//OtFoZOQ/vGLm2ACrxlBfGZvsEj7wWNYfucINct9bQiQLv2CUGtpTUkVEF0DoaX
	gKJbMSq/uZfbv+bcUFu62chPhtEEc+qUA1PpKNqIOdl8EYCp3uJuHnRqf9HFPK4jh4cyZ7jkf
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr50010191eec.15.1798832291413;
        Fri, 01 Jan 2027 11:38:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm102504042eec.1.2027.01.01.11.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Sasha Levin <sashal@kernel.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
In-Reply-To: <20261219235042.3708186-1-sashal@kernel.org>
References: <20261219235042.3708186-1-sashal@kernel.org>
Subject: Re: [PATCH] drbd: do not sleep under RCU or touch a detached disk
 after fencing
Message-Id: <179883229049.22824.15904104621147978949.b4-ty@b4>
Date: Fri, 01 Jan 2027 12:38:10 -0700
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

On Sat, 19 Dec 2026 18:50:42 -0500, Sasha Levin wrote:
> When the fence-peer handler outdates the peer while I/O is frozen,
> w_after_conn_state_ch() creates a new current UUID for each volume marked
> NEW_CUR_UUID inside rcu_read_lock(). drbd_uuid_new_current() writes the
> metadata synchronously in drbd_md_sync(), so the worker can sleep in an
> RCU read-side critical section during a fenced failover:
> 
>   BUG: sleeping function called from invalid context at drivers/block/drbd/drbd_actlog.c:88
>   RCU nest depth: 1, expected: 0
>    #0: (rcu_read_lock){....}-{1:3}, at: w_after_conn_state_ch+0x275/0x520
>    drbd_md_get_buffer+0x40/0x310
>    drbd_md_sync+0xa4/0x1b0
>    w_after_conn_state_ch+0x370/0x520
>    drbd_worker+0x6a1/0x1380
> 
> [...]

Applied to block-7.5, thanks!

[1/1] drbd: do not sleep under RCU or touch a detached disk after fencing
      commit: 062843af5ed098ee4487524c0646c9d0257354f6

Best regards,
-- 
Jens Axboe



