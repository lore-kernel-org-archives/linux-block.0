Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023790;
	b=Ot32k47vvHdTVwbyOwHRtsnrmi/9UJHi1QvB3QezEn282o+nq7NZGgcrcTmft2xbEkqM
	 8f1U1hhzd+gSeLW2H1KSIuJPjhF0fd9Q/k/dAxweyJgF70Ocvt6nfXF20OIalGYOODj5Z
	 AFe64Re9NF+HN7jp1OvplOUsHDSuCz5ppgAB/bu4PmdZq10VHC6c1IilvuOGQF2MoO+jO
	 VmkudIui7ZjJvYQT3H980ck3ebgRkvtGuLwYYmjxDhmnKYXPGjjMpWz+mrv0yYDWja3Sg
	 X1kvFqlRfmCWerePHmSJV8c0trntGcZ0Lc0Uro8GN+3iO0pDDDcsWNQ+vAbg7o1OUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
	b=vKrsv0+tClMdYdUquCChB0+Dw1cuGHy5Ci0XUOEbCQnLKdqCTjT/jfGeu4qOUbsohYdl
	 Vua/UXDdxclvLBJZ2YNQ5ZK0OwrFNJvkl/4o4hUstJUScWLbFa3z3zvm5PnSiI28MVc/K
	 cTF7DUayhYbK0MYdZmUTPjkChewjoxJgK+uGAHeom25ZsxoG1Tu+tiMRqAX6DHraCteaw
	 kLG6ZQPRFwn6ypNYeG2dZr86JRTx2+N8JHhJy3uTKapCz2M7vdB7gjR45nlVpcHK+9ms3
	 cN0B1R4K5FA8aNnMv3N3TCu45xoESLw7mkeXcu+UmuGDfNPR/jcg7Uuxyhh/vZwYyng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A25606A330
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 21:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A25606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso1906776c88.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 13:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023789; x=1797628589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=lr92gxQUP/G94Ri2Bms1MiUOfsJCDw3xX4mvdUv81DSdcH4ouy8YpLdzZIBoTHMiBb
         Rh8rkdRjcoEq85woXDnjE6+DDwfCrK4STXrVO5uuUIb/M31au7QvhB3xqa0YR07JpcpF
         isbpxfn263Xx1C33jLkBAchYd2optVj/EdmWq6kZkDt8SiT+q/gskG31TRiRCEtBdH/R
         milMrfSGv4e5kRaiAcKpELdy2EkMa8XsuJtrll2BDahXTCqkpnCsk48gu9x3zbaJFhbT
         3kzk8Fs+8rMQRoSPMrKvEA0DvIsvYiLURp3qOsRs54pTvO58Vzt7X5Jz19uw9HUo8xGs
         8jKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023789; x=1797628589;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=qroGJJfnC+nwHExThcyubN+ggT8Djbq+iRH+IpSx05cgioRGTRd9IZCTsqzXDq9kIk
         G/z1N60XO75TSaDphuXid8+nBPoSWGmeMLIMwsnHmvoN0D9eSytoyBN3DLf0KE+FShbF
         0gVbmXpFKNPprE2Ec7S5NEM3NGii+/0AOYE2VqLQBwPd8iyxNYr8y+5qcQnb2Tvc/1Gy
         fra9KCPW42sn2S6HYNLAEzSzMWHzpBR1EUFXal696UP4v5SjdmY7EJFJh+cQom1IVAbO
         U+ZMHmcaUFKt8crMgkeDfFS7DbsK/KXNnrBLS0j30eyi9wOLb1+qvOogRBQ+oYQZN05b
         Yalw==
X-Forwarded-Encrypted: i=1; AL+hErHtO8bbS7f9X/L+Gq662/QxAhaIok5aXXNZc1wBIFM8MEUIZLkvV+oKywnmr4PMRo2buUqwPAtbFlUgTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z//OroOa0YlgcBLNUf/rL19hHAWiBiCBpS//YoE2q8e1q1tr/Fi
	2TMFhN244yyNh5/Rde6Hds6ZpN3RhEEp/qbvZgsIb95zwH24SYyB68sukxeka3BcCIE=
X-Gm-Gg: AZFdTZeWAHLSUjtIct/cXZyL7w7NWveGCHdH7R1gDuv6m3nhx6yg0F7XfwUJbOFsehw
	37QNUnWkWzlHs426L5/tC8+lAmHTeYBci0c1u/DpLCYftlwmrDI1Ok9+BYa37E3G+vFzXS7Y/tt
	S8BxxpIx3o8Z/kh8+8EXXjCaNGUBo1VPHK7L+MKVlkpCpyHBX8vANUWveTH1E5V2cfUjAPNBxIk
	RMTtgg7AwjtirEwrQYbDzLSsaHDVFRQUInMM42mZFqK841mpA+fZgfagtijt+Fu56bjWj29OZhJ
	+ht7kaHjojuN59d3KHg09DIlXVRS7KpTB/Ew2uhhDYuJIfgmTuIED3EcaT3fLrxC4jGqeDXXUdf
	98EYoC2kr24bPUkEFWt/qK3WiGtjx5BorTU9B2dCsLSAPjNqGtDfoxqFDwfq2i6R4uAWOHJoz9m
	q07x89XQ6/TkOf8/OSPsLiQLqvmbd3EWUPRHanusU0jG3UdKnuhIYTzk+kPpL8vJtV4Fu7DxpHi
	Doa3GZdp8aJi2BlUYTR8zHBFhtrtWG8X5+H7AKVBr5VGa2+j2E7588vTGloVic6jRskWOsG5Ymh
	5ZnnGjJHVNCa5bRQi8Opm3Q3yP5+5KOTM5nfNcxqU8FOuRLuWRJxjdgoOVfmbST6wg/iAoLTh2k
	rJtbOMK/umTZrxKahfNzXVwVdHyeeIlsmYxNUqUw21pUaz+R2
X-Received: by 2002:a05:701b:4206:10b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b614dd9ef9mr3137215c88.26.1797023788839;
        Fri, 11 Dec 2026 13:16:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Fengnan Chang <changfengnan@bytedance.com>
Cc: Yu Kuai <yukuai@fygo.io>, Christoph Hellwig <hch@lst.de>, 
 Christian Brauner <brauner@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 "Paul E. McKenney" <paulmck@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
References: <cover.1796907506.git.changfengnan@bytedance.com>
Subject: Re: [PATCH v2 0/4] blk-cgroup: reduce the per-bio cost of
 BLK_CGROUP=y
Message-Id: <179702378616.371922.491548391777059267.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:26 -0700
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


On Thu, 10 Dec 2026 13:18:14 +0000, Fengnan Chang wrote:
> Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
> BLK_CGROUP=y is on in every MEMCG=y build with BLOCK=y.  On single-CPU
> io_uring 4K random reads, BLK_CGROUP=n gets up to ~12% more IOPS in a
> non-root cgroup and up to ~7% more in the root cgroup (root-only;
> 2.4-5.9% with active cgroups) than BLK_CGROUP=y.  This series reduces
> that overhead both when only the root blkcg exists and when non-root
> blkcgs are active.
> 
> [...]

Applied, thanks!

[1/4] blk-cgroup: skip bio association until a non-root blkcg is created
      commit: f35d17334448869148db62e8dbd78220698416f5
[2/4] blk-cgroup: unify bio blkg lookup into a single RCU path
      commit: a1d4406472c248afebf01b8c12ac2451a1c1f930
[3/4] blk-cgroup: update the blkg lookup hint from the I/O path
      commit: f3fa588da2a2f773ae5e37490fd6d013b0912512
[4/4] block: check request adjacency before blk_rq_merge_ok()
      commit: 5705367ccee679a30c5b85e9981766afb08f82fa

Best regards,
-- 
Jens Axboe



