Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885859;
	b=hyRsRwHmwngn86i0isjP0UIEZER8vp6X9JflzOZcFjk0PVmJhp5cn5XnznoDOB7iPZvx
	 gy5RiRxbfqwOx+bXP9BoU3gkp+1KXQ6xCdb3aVIXp/yrRh8P2GvzR9oCHKupYUSjUszZi
	 tKxLanIxryv0yZux8kIMacUg53WXDRme6cZ0jZ5h7sbjkVY1ME5D80pnkPjQGdX4seW39
	 +w/215e8kBS5Qk2HalmDy2wv8JPFHRJEdT+dVy5YzzyDHLLujFX+zckVVR0Ftzxwyyxq5
	 LhJSqCXNwg7Daec2yDW8cf3cWWJZFLYmvbLXxJ+AsorPQrpHmyn1uOfUAHuUAIDK5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
	b=27tBbXF9VNCbSew1/4mDo5BwJpkINJMqnB3QcR8/QMbrmew2+7SxngsbLlsY4mzJfaLy
	 3C7DeCatusfQHF7kltDY54G3VxLffkmgHUSDsYO+f1Ta5GOqPQUo2/KdFxhRlGBvmQZDm
	 sLJNsP8AAWZA/CJbWJIRzf4T0BHntF9tKeZSVuXpwSlknuoe2XyAFHa8RIHxi68uJjxGh
	 0Q/4qfhAjtCN1txA3yPuowEYapYsd/cJAewolWHlShvO6GTZFKNeGiEpxU/pMM7BxATUb
	 RrgiFnT2zV0S8Stgi7Nb157iMcAqMHLefBc2mBo7GR2zXJXrTQ0mcSlEITHEs1HftgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PsEwIgp5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f094c2KQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8656606A333
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 20:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8656606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PsEwIgp5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f094c2KQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797885858;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
	b=PsEwIgp5qtYAAR+5GVXduk02D1Zm5/XWe4UxdUTUr+27mApOweaR8IYL87SN6uZZ0eIqZi
	mesGF85LKNVVvXZC4pnATzhir+cpZrTrjll5yRcfA+DuGZ/Nky3MNGnfkll+aAETjyer1a
	lWcF7X3UxQp+qPr9lcjXKan+tpuvyF4=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-5-gcZsSENlNVadSRmiUOGuRA-1; Mon, 21 Dec 2026 20:44:15 +0000
X-MC-Unique: gcZsSENlNVadSRmiUOGuRA-1
X-Mimecast-MFC-AGG-ID: gcZsSENlNVadSRmiUOGuRA_1797885855
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso291650eec.1
        for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 12:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797885855; x=1798490655; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
        b=f094c2KQRewRhnpdFje/xhmv/wyEH7VacaPfcx4TMYVy9oMa9OL/yV96N1ubGR/BYJ
         MtnkXcAwFniAfA/pO9GOua0Br19gzXAxCkExttswNGFCapFFQBZXD9tc8kY9ruSXq14o
         FgAuZqdhGp0nL8z76SvSY6d3ZE/NXQ1lt15b1FuTLMG960XG0czieBY/z7dpHw7DDWe9
         HxJ2oRHuNR2Rlp/C50r6mBFFLl/6uagpQM0M91V/dpU0H1LoHQrUZxoCtILViZylx259
         74zJe1a8S5+/hUtEH6BqVHUldbae8bxCuASGM6R65xW/opOws8TvDBAdFfFdcwTvQt4a
         RmBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885855; x=1798490655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
        b=IGIP+4V2z37r8st1M/qML4OGJc6av0eeUI9ug8d+3CYf05k0fCi/vvfo+Y7OffBulU
         5eJpjHkXW0s2p1A/StEGRTfZC9mCnIWWUL1gqFNkkKeQFcKPDRPBwH6pEYaTRmPW6I+a
         AuFq58Pw3bJOGxT+g2vPoarNv33FXaW/agA97YyKnYOJwEbNQuml69n2MykL51aNlGnE
         wci9rOucvmVkLzzZJ3Jl2sW64P5RBA/izba59ARnvojv+vOiwns9d23gqZUQGMfF7iUg
         bUWrq6JsxrQ63SiArgSsFZWL3++j3jbUY2r1ZpW7yfohfI4hiLtA1c3cNhnTpNDPpzta
         H3wA==
X-Forwarded-Encrypted: i=1; AL+hErEIJFuuycbXMM7gVsDSUs9ORqyjXwoVRutEatbc3LjQFxm6EbjX57hmb0g60FwOSsVAcvUjVIEe34F/fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6qiH+YNEsbpaExSy8bIRZSYDGWeRRlRVc7ibc4hiGaCnVRLbe
	plF1QSZTWesDb+bHjSIEDBsTxl4PqIdSwPB6wqLrrvsgxp9X1GLYkPah57UYeN0a+KwFUJF/uTw
	NJK5K+EY9FW+5mKXIaVnbXihb/qlZ8lBCwC/9M9ysgZRYG2nIhddgT8kENcnYco8QuROFPik=
X-Gm-Gg: AZFdTZdXy6OgRlmPNaF7M8C4IxR4qj2cygbLA2PQoEWFMw6ECWe47gCz1A0iE2y6GI0
	3uTiXbFxYpRMiuJj1nzT7zEtCWYdzoEZpkE43BoQhw7TpQ3HscVByRqH9/u7EJm44V5mS7HxjBZ
	gPAxU137hXQTXeOn3elzACn3LEDnrgfF3qziYQYZW3Ua10BEwcsQSQiwle7vW3n5FfZv39ByX3X
	Rfkm4UBVF7/dwwdhSCHWUL8lbr/yrM7UqbIYWReegiuxm/KFVDoQM7rimHckpHAOiVCrq0WUrAj
	NUs2GsSBuqN+ocAaHOydnmH0epsNpcnQda07vk5uupvZKQA2Qbcam/ddModcMkbAzvQvi3h9zLT
	5P0eXTYQRq1Vu1Xlvj/er0gCQQjgZaJgoaZnnd0ovFjTdMgS10Igm0HstsZc=
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr12660070eec.30.1797885854452;
        Mon, 21 Dec 2026 12:44:14 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr12660029eec.30.1797885853894;
        Mon, 21 Dec 2026 12:44:13 -0800 (PST)
Received: from redhat.com ([2405:201:6012:7863:e8ed:cf86:c15c:eff8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm28878104eec.7.2026.12.21.12.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:44:13 -0800 (PST)
Date: Tue, 22 Dec 2026 02:14:06 +0530
From: Utkarsh Singh <utsingh@redhat.com>
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Ming Lei <ming.lei@clyso.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH V2 0/4] ublk: support logical block size bigger than
 PAGE_SIZE
Message-ID: <aymPluwa7T45t6rN@redhat.com>
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>

On Wed, Dec 09, 2026 at 05:48:14AM +0100, Ming Lei wrote:
>From: Ming Lei <ming.lei@clyso.com>
>
>Hi Jens,
>
>The block layer has supported logical block size bigger than PAGE_SIZE
>since v6.15, up to 64K if the kernel is built with transparent hugepage,
>but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Tested the full series on x86_64 (8 CPUs, 7.4.0-rc2 based kernel with 
THP enabled):

  - Patches 1-2 (rq_affinity): test_generic_19.sh PASS. Verified via
    ftrace that with rq_affinity=2 all completions land on the
    submitting CPU, not the queue thread's. Multi-queue stress (4 queues,
    4 fio jobs, randrw, crc32c verify, 15s) also passed.

  - Patches 3-4 (large block size): test_params_01.sh PASS.
    UBLK_F_LARGE_BLOCK_SIZE advertised in features. Created a live 64K
    logical block loop device via ublksrv and ran fio randwrite+verify
    (64k bs, crc32c, 256M) successfully.

Tested-by: Utkarsh Singh <utsingh@redhat.com>

>
>Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
>V4[1], which takes feature bit 21 and hasn't landed yet. They are
>included here so that both feature flags are allocated in order. Patch 1
>is rebased over the short completion fixes and the quiesce cancel
>change, without any change to the lines it adds or removes.
>
>Patch 3 follows the block layer limit, makes sure that max_sectors
>covers both one page and one logical block, and adds the read-only
>feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
>limit is followed before setting parameters.
>
>Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
>and teaches 'kublk features' about the new flag.
>
>The series is on top of "ublk: fix completion of short READ/WRITE" V4.
>
>V2:
>	- include Yoav's rq_affinity patches and move
>	  UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
>	  UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
>	- fold the two max_sectors checks into one in patch 3 (Caleb
>	  Sander Mateos). The PAGE_SECTORS floor can't be dropped:
>	  logical_bs_shift may be as small as 9, and then max_sectors
>	  less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
>	  max_hw_sectors in blk_validate_limits()
>	- cover max_sectors smaller than one page in patch 4
>
>V1: https://lore.kernel.org/linux-block/20261208102350.744321-1-tom.leiming@gmail.com/
>
>[1] https://lore.kernel.org/linux-block/20261028131829.45803-1-yoav@nvidia.com/
>
>Thanks,
>Ming
>
>Ming Lei (2):
>  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
>  selftests: ublk: cover logical block size limits in SET_PARAMS
>
>Yoav Cohen (2):
>  ublk: honor rq_affinity on request completion
>  selftests: ublk: add rq_affinity test
>
> drivers/block/ublk_drv.c                      | 87 +++++++++++++++----
> include/uapi/linux/ublk_cmd.h                 | 18 ++++
> tools/testing/selftests/ublk/Makefile         |  1 +
> tools/testing/selftests/ublk/kublk.c          |  7 +-
> .../testing/selftests/ublk/test_generic_19.sh | 49 +++++++++++
> .../testing/selftests/ublk/test_params_01.sh  | 27 ++++++
> 6 files changed, 173 insertions(+), 16 deletions(-)
> create mode 100755 tools/testing/selftests/ublk/test_generic_19.sh
>
>
>base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
>prerequisite-patch-id: 46482a779de204cd0fe467f09e49cffcdf10364e
>prerequisite-patch-id: 5f94901c47a7222350bcb64862a84b0f1de7b966
>prerequisite-patch-id: c94841b21d9fd1e78dd4c6a1fd8fc7a74bf8dab6
>prerequisite-patch-id: 182ae5059fed7a64089dff8ea56cc6d41a466b48
>prerequisite-patch-id: 8da03edddb06ad0bcdf478c3c9dfe6eaae0566cd
>-- 
>2.56.1
>
>
