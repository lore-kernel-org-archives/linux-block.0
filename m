Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001931;
	b=J/LuJ2XRqcwtBeCxFjhHMbtmU7LthBCiP3sDJS6Ne73x69LtcQl2pWwItBU0wpoFnbsv
	 1rAOdCmhPi8LKJUS2gixnCcAHCvMkdnuYRuuv1osS3GIZey3S6S3Gd1yfDMXF4GIS1Iip
	 roBqwGpLb0e2T6TIvJXKLt8exosFKigmt+BG9XRcPskb8t3ZEep8fEHv0P8ZIlUhxMG+t
	 HiBc3AZBbitY8T83/aaRYCSvMDw5yCOg42pTY9nU6xAq0ZpNnqjp2UoE26lAbQN6OzxP5
	 dOcUT5NO9IiOiV3KZWQAJ/xchKqmDJW8wXjoNmw2vjzfqJzFYVhSUfNNE8KfRbYm1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001931;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H9zVrxuJ3vkteRuvOwMvq0jkDUEvYYE034HKEISxAMg=;
	b=TjJL+MR5w1+gvdm/+aLWDTAYZ6ZjeNxwddYXex1oBUb6fAe6lSmoP7u3A7Cr76auahsp
	 suOZdNspaEWSzdFbiX3I9pClo2/sw84p0h1CASaUuH+L3pfSViQ1fcGiLNUQC9d3w87P2
	 IfL0+dKr47tTK8z2vaIJDP1OTOsZ86J/LK7IwUxzluao3HoaOC4a9bSplfMSWhuzWpvvJ
	 jDJ57ikoQscxRmU34hEmsjaLfp5iFWO/c6ou6U0vPTGy7kEpBZWUZZpZ+J/aoEb+eBQgV
	 gYD4tQo5JftxNzn17FySD0hHwZaCr+3AEHD+F4eAhGHmvB6nR8m2T93Yvf7HXZRRS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwq3eBdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A07606A31A;
	Wed, 23 Dec 2026 04:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwq3eBdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DEA1F000D9;
	Wed, 23 Dec 2026 04:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001931;
	bh=H9zVrxuJ3vkteRuvOwMvq0jkDUEvYYE034HKEISxAMg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Rwq3eBdKSwt8n/h6xfvGQfNZ7ls4BMxRpVCofi4O97uW04IcIvHgpStz8enPMozto
	 cv1UC8MRMc29amDgzeVPiWcS6oXQpCfi36ZPajOUU/E0YCiLJlGh9Mtry0RyZHEEqB
	 Jn79qp7GXGvud+CzkfYfSy3cjahYZ2xeH7LDcIQ2JqFKrs10acozHUqPDAg69NGqoj
	 FEFaJ44C08q7aBLrwt2jUNjAtx+VNdHWZUU94oAyTnEVg7HUZaReD4ibDGKzbEmSzy
	 Atb7YKjS+z/epvcs4oOxB2CeBU5+/EvODDvmO9gkzU6Jx71sIab8Rdp25g9cAYEt2W
	 Dhzy5/hF2fWgQ==
Message-ID: <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org>
Date: Wed, 23 Dec 2026 13:58:48 +0900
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
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 13:03, Miroslav Cimerman wrote:
> Hi Damien,
> 
> sorry for the late reply.
> 
> Damien Le Moal <dlemoal@kernel.org> wrote:
> 
>> I do not think that is a good justification for the change. [...]
> 
> I agree with you, I put that in the commit message there after I argued
> to Christoph with a point from Bart's v1 comments [1], on why this patch
> is needed besides not sending I/O that is known to fail if sent. I see
> now that it does not make sense to care about that case.
> 
> Also, I found that zonefs does not seem to wait for all completions of
> writes sent to a zone before doing zone recovery, is that fine there?
> I guess it is because the block layer aborts all plugged writes, but it
> still is dependent on the zone plugging and abort behavior, which is
> dependent on user behavior. And also given that there are no cloned bios
> sent to a second disk, the bio end is not delayed after the request
> ending, therefore it is not an issue as the window I describe below is
> not there.

Yes, zonefs_io_error() is called immediately on error without waiting for any
other dio already issued. If one fails, all other write dio will also be failed
(by the zone write plug abort), and so zonefs_io_error() will be called a few
times. Not really needed, but not harmful either. We could wait for DIOs first,
but since this can be called from a DIO end context, we would need to defer to a
work queue, flag the device, block incoming IOs and then do the error recovery.
That would be a lot for not a lot of benefits given that zonefs is more or less
the same as accessing the row block device: it is up to the user to wait for all
in-flight writes to a zone to complete before restarting writing to the zone,
after getting the stats for the zone file to check if it is still writeable and
the file size, which is the equivalent of report zones for the row block device.

>> The BTRFS case you are considering here is a bit special because BIOs for
>> different zones on different devices are linked together (clones), but that does
>> not match your sentence: "the next plugged bio is sent before the failed bio
>> ends". That should never happen for the write BIOs of single zoned device as
>> zone write plugging unplugs the zone only once the current in-flight BIO
>> completes [...]
> 
> The "next plugged bio sending before the failed bio ends" happens,
> because the zone unplugging is done when the request ends, not when the
> bio ends (on blk-mq devs). There is a window in which the bio end
> happens later, after the request end. In btrfs, before the clone bio
> ends, there is a window where plugged writes from sequential btrfs
> metadata writes are sent to the failed device, because the bio did not
> end yet (remaining count > 0) so the abort waits for the clone bio end.
> 
> btrfs RAID1 on two zoned null_blk devices (252,0 and 252,1), where the
> write to the other mirror takes about 4 ms. Trimmed trace:
> 
>   5.004322: block_rq_issue: 252,0 WSM 114688 () 263488 + 224
>   5.004586: block_rq_issue: 252,1 WSM 114688 () 99648 + 224
>   5.004593: block_rq_complete: 252,1 WSM () 99648 + 224 [-5]
>   5.004822: block_rq_issue: 252,1 WSM 114688 () 99872 + 224
>   5.004825: block_rq_complete: 252,1 WSM () 99872 + 224 [-5]
>   ...
> 
> After the first write to 252,1 failed, 12 more writes were sent to it
> before the cloned bio (to 252,0) ended.
> 
>> So are you referring to "newly issued BIOs" are failed too here ? [...]
> 
> The first sentence ("the next plugged bio is sent before the failed bio
> ends") is about the bios that were already plugged when the write
> failed. The second ("If the zone is recovered before the failed bio
> ends, the late abort fails the bios plugged since then, and the zone
> refuses new writes again") was about new bios after a recovery.

Got it.
This case is still a problem one as we have the control of one zone write plug
of one device depend on what is happening on another device. Zone write plugging
was never designed for that. The (abuse) of the BIO chaining for BIOs going to
different devices is the problem here. Nothing in the zone write plug code
handles that, and I do not see how to cleanly deal with it.

>> This is not correct, or at least may not always be correct. E.g. ACS says for a
>> flush command that:
>>
>> ...for all open write pointer zones, all zone resources shall become persistent
>> zone resources before returning command completion without error.
>>
>> But ACS is silent about what happens to a zone write pointer when the flush
>> fails, which mean that the drive implementation may chose to rewind the write
>> pointer to the last know good location. That is what is mandated for deferred
>> errors:
>>
>> If an error occurs while the device is writing to the medium in a Sequential
>> Write Required zone and that error is reported as a deferred error (see ACS-5),
>> then the device may invalidate cached user data for LBAs in that zone that are
>> greater than the LBA reported with the deferred error.
>>
>> A use should treat a failed flush the same way as a failed write: do a report
>> zones and look at potential differences between the expected WP and the drive
>> reported WP.
> 
> Thanks for the reference, I did not know that.
> 
>> That does not imply changes to your code since the error for a pure flush
>> (bio_bytes == 0) will be propagated here. But the comment needs to be soften a
>> liitle.
>>
>>> +			if (bio_bytes && bio_zone_write_plugging(bio))
>>
>> Swap the conditions here:
>>
>> 			if (bio_zone_write_plugging(bio) && bio_bytes)
> 
> In v5 I will remove the bio_bytes check and its comment, so a failed
> postflush is handled like a failed write.
> 
> Please correct me if I misunderstood something.
> 
> I will answer the part about the aborts in a reply to your other mail.
> But I will get to that one tomorrow hopefully, it's already very late
> here.

Well, I am still not sure if we actually need to fix anything at all. Sure, it
is not great that the error handling takes some time, but optimizing for the
slow error path is not that important. I would rather look at btrfs and see how
we can remove the use of the bi_remaining count for BIOs being issued to
different devices. Likely, it may be because there is only one clone+orig BIO
for the mirror case. Using 2 clones (one per mirror) + the original BIO being
completed once the 2 clones complete should solve the issue. That way, there is
no dependency between the clones. Or something like that.

> 
> [1] https://lore.kernel.org/linux-block/b70fc3a6-1fbd-494c-a1e0-35d09feac1f4@acm.org/
> 
> Miroslav


-- 
Damien Le Moal
Western Digital Research
