Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026118;
	b=CH508Ae7MuUT0RzN1V8f8jinnKC0JXDw083YagupXI6OC/EvCSDsJVTErMjvkBX3Rt8F
	 zFdhVI+kyrMXyDpwt3hVPjKWItp2k7gW0+ptEmy4WeoJl44vSuT4Z+dVCZ/X4ep1EqytQ
	 w/mSi75ZlZ+CY/q4PwXBcfVooCtR3stBuw4m2Sp+vZN0Q5Rl+Zsryk7mJu3HzDfx4gSQj
	 J1mdJKGiYzdNSY/FKvbQQ/qyqLpCX/HGj6VvRDSMax6cK85rROXI8XxXCqUEP5Fd3pbGs
	 udIKFEOMIehy53HzW/ztsVkAYKKeTbhNZXcCuqp4oj3nUu3595puplx2VZvZ98DLlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026118;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rAzZo+VwZ3hxp18NPABRKuMZujBo2NvL2D4wRHq1EiY=;
	b=1Qx/zCotOEh1Xgb7o14WaMCIqm5S3+LzW/OZnSBlZRmx5bH2jqmCYABvcv9n4ht2dN12
	 GU2aREKkRPUrjpqfYg4iSf7YOHjV45TFUaQO+VKiAR5SRCAvzp8774xmLEajSMWst5tkZ
	 gxl1UhouOGUgOhHG0oScD882t41JO7UL6gIaB2y3eUb1SiRkfNKa7JDSfzzSNrZrv2GN/
	 Pf4NFLf4lthsI4UJYBJ18Fl5Y6cSv7RbkoEB85EH7D/5tpihnJWIn3w3zNdYlXSX0E72f
	 yY+JapG6k2n6bcmja6yVxLyhODjN2I4NxNUmrdp+2f0+2KZDFhb+j3mYxrrYh8LYMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A57rNBs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E58606A31A;
	Wed, 23 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A57rNBs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C111F000D9;
	Wed, 23 Dec 2026 11:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026117;
	bh=rAzZo+VwZ3hxp18NPABRKuMZujBo2NvL2D4wRHq1EiY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=A57rNBs3hbeTV+yOUam3bql2kM5/97fdIYOT3jjoZ5jiyG6vKRf3jZ6M7Y6Gvh9FS
	 DPWr7RlNgrgEGg29m5TuvyXj2kXrcdXsmUQVXzQdZUTDDTEqACoLUIU02fHoG7UmjT
	 uDbzSCKjqreEJ3ELrTLKtwcjXEuUe8FhyLmChljNMNsLMrZM3iTmjfW9hZjUm+MU41
	 a9M2ipdG3S3kJsuJdr6vvmrfq6luPPPk77qDHcaa2wedExl2mB4m8luCnhXEdGIs6c
	 SMWvCvgcFUYfQ8RFdOKTJRSdw1wsKXRdTgM8iCVTdTzjUD6uwncvvePTG0nRY4u9a2
	 uAZTFGVhXKa9w==
Message-ID: <67c984d2-cda4-47d6-aba4-e50cafa54626@kernel.org>
Date: Wed, 23 Dec 2026 20:41:54 +0900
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
 <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org>
 <ACDJR79fcULcgG2wnsiqi4x1OvBstNJxsIOp56SMIlXDy1ntER5LRIrvGqVQtiIf4OYDV45qnH2NmuYgC0Iek4N2ywHZuJmTbTwe2DR2Glc=@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <ACDJR79fcULcgG2wnsiqi4x1OvBstNJxsIOp56SMIlXDy1ntER5LRIrvGqVQtiIf4OYDV45qnH2NmuYgC0Iek4N2ywHZuJmTbTwe2DR2Glc=@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 20:38, Miroslav Cimerman wrote:
> Damien Le Moal <dlemoal@kernel.org> wrote:
> 
>> Yes, but my comment was only about the new submissions. The modification you
>> have that sets BLK_ZONE_WPLUG_NEED_WP_UPDATE and aborts the plugged BIOs when we
>> see a request failing (instead of when we see the BIO failing) is OK to me. That
>> would terminate all BIOs, including the one with the elevated bi_remaining as
>> all BIOs will complete, no?
> 
> Yes, all of them will complete.
> 
>> Sure, report zones will not fix anything if it does not see
>> BLK_ZONE_WPLUG_NEED_WP_UPDATE. But my point was that this flag does not need to
>> be set if the newly incoming BIO is simply rejected because it is unaligned.
>> Since we do not update the soft wp offset in that case, we are still in sync
>> with what the drive will give assuming all plugged write are OK. If one of the
>> plugged writes fails, then the flag should be set, and report zones will then
>> recover.
> 
> Yes, the flag is not needed for an unaligned write. I will not set it there in
> v5.
> 
> The case I meant in my last mail is when the first write to an empty
> zone starts past the zone capacity. The new plug takes this wrong offset
> as its wp_offset, so the zone looks full until a zone reset. Without
> this patch, a report zones fixes that. With the patch, but without the
> flag, it does not. Should I set the flag for that case?

That should be easy to catch before allocating and adding such buggy plug. We
can just reject the BIO that does that and not add the plug with the bad value.
Then nothing to fix. zone capacity is known. And if we do not have a plug, we
should assume that we are going to write to an empty zone, so that first BIO
offset should always be aligned to the zone start.

> 
>> Your patch setting the flag in the request completion instead of the
>> BIO completion will solve alone the issue, no?
> 
> Yes.
> 
> Miroslav


-- 
Damien Le Moal
Western Digital Research
