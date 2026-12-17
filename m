Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542380;
	b=VrnnduXwgOjxWCCOmCBe89NTagRy/QLyiGXZGi9KJRqGBrNxJ+VSWUAZnentuYxB8N++
	 8TNsA50P5+428VPZesScnblREiTnDJeD0q6/AXYCCE0qYXVaiGNnXm6+/k8/iqwuCbu2Y
	 Mhb4zJqSByzwDV2GKLvQcgM9z0cB830BPWhxy/mE+c01ngSjd5EokhLDjA2GXDOFIm6EO
	 9a/QC1GHYdSDeqlaDsWk2b0S4iSlHgbdOSj8aq/30846QxcGO7ZtMQS8Qe47JB+VgFx9S
	 ADbmBeanNNU75wcRhkj4DpkhAHnjzQaTSJmiKPA/SfkfCjqE4ln8Ve8cW1NMJYdKL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
	b=s+OdbfxtpzmrMwvK/mnE9/VoXK6WwPfvt4mPhE1Rbyy7k+fq/Uvfmvf7BibZVvRkUXvz
	 T/wFnQRIAueleURoM5Bbs8vW7An02ZEV2PjDBAwcAd+4yvFWqdk15QxLM0I9Pf9CTaxwx
	 ZJDNU82ISohEXpSQubKiLGCDuqnywLFN6Zze33TTHrVXL0Zxgm/6attZl6/n8OREEfrVy
	 ZIiLWQjdAQRuGYR16SLw94z7s9NfM3pReuxdk12bvY+PeTyVEZdln9SNlTD5K2SHVFgXS
	 T91qIl19GUBdMVwJLf+rfBL2PNdB9Bz04f8nJYA6F8+5PZYOOuyNF2Jbiwa5LpxA6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994B9606A339
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994B9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a43c0b706so1867788eec.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542380; x=1798147180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=CxD2IoGGPcRJKNtJsmBmwMMk8ro9O/DWL3qVcvNyfninrZU3xYRdKohHAZUiq64M91
         8i7nTmemi/5gRSL5v/TiNswjkNByEJqpiBBEWoXFQ4Qw08TQOhzvgV7fiWaracqDDxre
         xPqcApVP8XGn1/+ZSPCTqNTBM+1cy8q3mW7UoFGNR8t9XpqSIdB7arhHa59qa4otzlVj
         lQ7HWLtL+5Xhku5f/+6+Gd8ohEkJ3LGbaVAxIiihrmT9MMZVVscBLkAGe/JmOJ/y24Ut
         Bist4mZwC9FiL1WHQKoyAwyYF8NR3QApqjqksElTenWc0Ias2rZTwelVb4eGU+73LV3U
         pkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542380; x=1798147180;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=uTUijv8ePZiShV5zpyJoFlpmNmEnKCkvVkBhDJj3GU1uGm21wORaawzbq3lFRMMaLh
         a6GR1oUFjWm9Le2YMEObxEAwZtnxqMsgiDX04v+70AkKUS3gfK/4wwBu/ni2mzf20a+F
         c8kW1UmoZWsCUhZDPOeFV0x8+fwPjzLDseqFvQMUExQAUCJ86qDzXdSPHaGpw4Ne4KOP
         +gV45vx4M49k7My5wP/C1dZUY84nnakKQg7dHJ65Gm2ghTR/CWbpFCR4v/m7KtBI8gCc
         1UZlj1OzDtuGP1cmDfhoDsBXYckXqVLRWNbeQTGoxHyeOnO6PjUiZ+i4VOmYevWu3YPa
         0eTg==
X-Gm-Message-State: AB4q+uEZw6h6YoBFFI9+VKLaN+gjoFOHgeL/THX+K9GkjM+8gC7XLOMQ
	wKwPQlgsQWOYe5/G9bx0WR3t37gHI5qckRJ3FhzYsrmaldg1/kBvVREdexDq8rhGprw=
X-Gm-Gg: AZFdTZfSyPSocLaprCfb6wZGJS6RiBbNv6LdK9Zu7yhaYrJUl4Cb7scRePHGomBZgDQ
	QUNJNEUANSUE6WdshTy0sjMmvFVVpH90VrronLjRPblFdK+QHRF8j2GoCldanXQ5cKBSN1MnM9g
	BXOKmICWOYwyNTAbW1QZ6knQgZTm1bBhOI7Sy+/3HCUTCWALXgTW/nilHfW1HKywHtdpEcdIKFR
	Meo+JoxAWBb/jCTyvmNdT3EGcgo4rcp59+mv3dLaHvqE7whza9XxNZt6k9Vbsg6x91BEC+tWEDr
	a7qeD8EWs3TQPxdHLiScRuVT8lDb6tWJLfmoK4SvxKv7qDuhot6JbGxA7EAe52o7EscGd7xIQNg
	Fb1PKO8FjkPY2ocStDGJRZwgALh99TEJhmOigDZVcAtiRN3tKZv43tZ009JDIuGOEUH7/tfaVHN
	918dlnZ3halqMZdxSIodYd0bRcSbERdTVUqeRbjg8+a6vj0DFqFSE/F0v5XZ+o1evhQRyVLWQtG
	Y8oZKoFgjjfuKa9+z5CGBUdAOt9m3Bgop62K0jwbmL9ThisulWyVklwADgNrYedcwXkWMfvo++B
	isS+cl6XRyge1AAONbmWMb9Y9vJlyt3s8W+k+3TtOeuF3o5oAdFck+zuR4UNmkUOtbj66eEbS7h
	cUKXR2zplerVCw+ZSlozEAAxFlRw0r3XY4M80m08HIacgEcdOIDjn+Bn7oiSQlfYAvAjdsg==
X-Received: by 2002:a05:7300:7b91:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a725d196bmr3847951eec.18.1797542379759;
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm25110788eec.24.2026.12.17.13.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Daan De Meyer <daan@amutable.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
References: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
Subject: Re: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
Message-Id: <179754237880.554961.4428685696827078825.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:38 -0700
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

On Thu, 17 Dec 2026 20:51:54 +0100, Daan De Meyer wrote:
> Commit 267ec4d7223a ("loop: fix partition scan race between udev and
> loop_reread_partitions()") stopped disk_force_media_change() from
> setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
> removed stale partitions on the next open, as bdev_disk_changed() drops
> all partitions before it consults disk_has_partscan().
> 
> nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
> nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
> max_part this doesn't matter, as nbd_open() sets the bit for a
> disconnected device and the next open drops the partitions. With
> max_part=0 nothing sets it, so the partitions of the disconnected device
> are never removed, even though nbd does not set GENHD_FL_NO_PART and
> partitions can therefore still be added with BLKPG.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: drop stale partitions on NBD_CLEAR_SOCK
      commit: 56f24bbe55588523abf8f05a69570a1d6cc2e9b5

Best regards,
-- 
Jens Axboe



