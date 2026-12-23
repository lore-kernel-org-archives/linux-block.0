Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024673;
	b=VjO0I+wN6U/6ksriO/rk/cLqEOL83YbQrvFxTwYZ8HymNRxF29B9lRkVeBZt2MdpGl5f
	 dRWPVLB5O71A3knD6/fn97ckaY/pO1utUsvomU2pIVCUeGS9aGJBvjNrNsDgb2Mc7FOyK
	 FGWG1yEYpJGW+0ijBJqPsctmmjsuwNYWyXvMIhy7JznKiwWMxILBmTH6yVauI90qorkqO
	 23ukwekaNHq5AVX/CcpxwILUREVR+ec5YbAi/kzNu3uB2bPikji+PKEtOAZg+mu/z4A4S
	 ygHcWYeKKau/0E4paskH6F1OaIJ543m1a9uh6xxMfzF33Hk67fckhnug4e0l1q5vzhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024673;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MwIwnGbcPcV8l4kI/RCfDXlG/iKIiZILh47alRn9ICM=;
	b=Mzg+sG5kp9YBFiJA7aGChbIujuhdJ92v7OyUZhJ0Ww5VblkGH/42rlThQaP9T20qq6el
	 Ve/ThbFIt6yaRmeGXYOi86KHSlCjTSAX1keMzsl7tSW+bGlZH6O3VKTL4OsjU1jh2auwo
	 cLtuGGWOCQs2SDA6NvsyVY3M6c4N7E2Tmhdud3l6LKxxetKAWbDafPFxUeZ/8n+FmFJka
	 dJJMSflwCZbuF/zVYiDCRn8m29BM2slCEHkLSweES+TI+Xf+UjI+ghcUdsV2PxkAA8kWI
	 sHZblUyvWzwMmOYe4Mb46tU5Idnx4h7FJuuo99XCyCFkpruVSagJf8zKjcFJA9SDurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyYFynvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5399606A31A;
	Wed, 23 Dec 2026 11:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyYFynvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513DE1F000DC;
	Wed, 23 Dec 2026 11:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024673;
	bh=MwIwnGbcPcV8l4kI/RCfDXlG/iKIiZILh47alRn9ICM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CyYFynvdR4JR1xIxBA+/+VZcJ19LYobEvpqJUxUJdRnHzp6gyEu/yrOjIVJsWY7Hg
	 bkHBI8XFvaW07VsSprucLT/0a0TGxXNxcJLxsw3b/g/3miCfYNeW+hcPSCiWRFT/Il
	 fJE7YR4wX4xZ2nm7o8YL9ugvQ1UbJzcmo/clGLaFhHCHspMwOwEVatKm1gpKVpXw6H
	 uw4mQ/xiP911doA+iUzJ0BXWkYJGaOMTv6VRAz/vGuDqq7IAcQjTMZc5t+HDdH/T4D
	 AVeVBK5p4jg32KCWL/LGU4pUsM6kQxcwVnUYXYt5Lf1+gNuXH21z2o6233AcSK4iJG
	 Ipg3yDVvHaZEA==
Message-ID: <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org>
Date: Wed, 23 Dec 2026 20:17:50 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio
 fails
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>,
 Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>,
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222005327.375214-1-mc@raidlab.org>
 <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
 <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org>
 <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org>
 <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 20:08, Miroslav Cimerman wrote:
> Damien Le Moal <dlemoal@kernel.org> wrote:
> 
>> Got it.
>> This case is still a problem one as we have the control of one zone write plug
>> of one device depend on what is happening on another device. Zone write plugging
>> was never designed for that. The (abuse) of the BIO chaining for BIOs going to
>> different devices is the problem here. Nothing in the zone write plug code
>> handles that, and I do not see how to cleanly deal with it.
>>
>> Well, I am still not sure if we actually need to fix anything at all. Sure, it
>> is not great that the error handling takes some time, but optimizing for the
>> slow error path is not that important. I would rather look at btrfs and see how
>> we can remove the use of the bi_remaining count for BIOs being issued to
>> different devices. Likely, it may be because there is only one clone+orig BIO
>> for the mirror case. Using 2 clones (one per mirror) + the original BIO being
>> completed once the 2 clones complete should solve the issue. That way, there is
>> no dependency between the clones. Or something like that.
> 
> I tried the btrfs idea ("Using 2 clones + the original BIO completed
> once the 2 clones complete"), and it solves the issue for the RAID1
> case.
> 
> But it also happens on a single device that has no native zone append.
> btrfs_csum_one_bio() does bio_inc_remaining() for each data write and
> calculates the checksum in a workqueue. If the write fails before the
> checksum is done, the bio does not end, and the plugged writes are sent.

Yes, but my comment was only about the new submissions. The modification you
have that sets BLK_ZONE_WPLUG_NEED_WP_UPDATE and aborts the plugged BIOs when we
see a request failing (instead of when we see the BIO failing) is OK to me. That
would terminate all BIOs, including the one with the elevated bi_remaining as
all BIOs will complete, no?

> Reproduced on null_blk in a VM on an overloaded machine. If you think
> this is misbehaving as well, I can look into it in the btrfs part, and
> drop this patch altogether. But I still like that it does not send out
> I/O known to fail, and that it fixes both cases.
> 
> I also tried what you asked in your other mail, only clearing the flag
> and doing the put for a refused bio. It is not enough. A zone can get
> stuck, because report zones does not correct the write pointer of the
> plug without BLK_ZONE_WPLUG_NEED_WP_UPDATE.

Sure, report zones will not fix anything if it does not see
BLK_ZONE_WPLUG_NEED_WP_UPDATE. But my point was that this flag does not need to
be set if the newly incoming BIO is simply rejected because it is unaligned.
Since we do not update the soft wp offset in that case, we are still in sync
with what the drive will give assuming all plugged write are OK. If one of the
plugged writes fails, then the flag should be set, and report zones will then
recover. Your patch setting the flag in the request completion instead of the
BIO completion will solve alone the issue, no?


-- 
Damien Le Moal
Western Digital Research
