Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092154;
	b=xH6/XbjTUv1LlnUiCZjUGJVL3Ql6P6ZiaNI8KWiJDVdPjCFptyRFPtzULJ4MxkEmX4H7
	 5YWj9ryC2ZTZCm/+XqR7z6QrvqfHVLmqRsI5e02zBWR2bKih4QXafuMLtjzCXilkY5Hgg
	 nrVOL4NVY6JwzHzB0sFXTxvQaWb4MsbXCEOJNBFxS3Xc+QkSTcFCwkUfqL3gm601E7Bo5
	 h039TzMKT0BR+v5O9chz0xdX8l1UQLxGDr7+r6KrWF4eJIdDe6qAh5pVZxXTM02KgDVNo
	 HGPHdPIAUvku9VCEYmubTxi+AEawOU5qgMcNo2XyNgwbtmA6a3SsnMDgtYu5U1a2htw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=brpcxwWvT6NOkQqSZ47OV34dEf3APlZOeWUAWu+dPZw=;
	b=B//VxfHuG2qRnW/aSLYcXlv4SM2GgDwAxVu+umm5AS6axWsaEXitzMXPkrN4XXQikFcW
	 ZzsmhXBDNvRn+lywd7S+HAHXTGO5WUAPQ5xxAdN7yXHluclFYmZJvrg0dYCYgnCfWh6an
	 Qs7z8+AVCYzBtbNEZtKgeht5jo1r28J2kmB35aGUYzPhw/lXu0sfHCEO+2aW6c6OojBdw
	 eLmNIXCPuQ+cuxzagbnwNcNO+kNTfwxo6bPqpWfw3fQGGoD/diXyNYm7ePlLq/Qoz50OZ
	 UGKIYqSc8Nxp6pJ0Napj/7iJOs5Bf279xpg8BeNVpHXQJGvueSqudT/XGOCKd7fXnfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=d65dc2PA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E31606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 16:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=d65dc2PA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so2977810eec.0
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 08:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797092152; x=1797696952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brpcxwWvT6NOkQqSZ47OV34dEf3APlZOeWUAWu+dPZw=;
        b=d65dc2PAN5EA1MzWLMiFNQZApNhGA0lIiwbCUEV0JPa1Ffk0RnQSWOhAvixBvoODgF
         CslL2wjxHczMJLBKwvOdQiovKXNhmJaIvZZuMlvhd+h0mAJleM5B8f6+9jTdf4CR9y4+
         E4duyc5sD3tNAz/Ub9/qTb4mzBw4uC1obAlHr/lUoSW6PfjTfCC/MqXw2tsxE6AetRTk
         c7pJAeuYX4WS4iRIKINPCWHHGWRATmBDIcNX0W92Un5SiY5heJC4cyiSmlMX3UUJyo4g
         4+eSc3Rn3mASmQpHpPwcbgsOoQqF0nOMpNkMNcQUbSfDs6mUGDg1I3i9xAT6P1KraXBA
         mVSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092152; x=1797696952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=brpcxwWvT6NOkQqSZ47OV34dEf3APlZOeWUAWu+dPZw=;
        b=o6QqzwE8ZqUeiSdBCa6wUgE4aNJaHs6zn+pC6Wi1TFOykV3qLQd88uIoJVTSYew/uP
         pVsr4bailrJdAA0UIlUzLtal34eacSRpKV/jDX314nIv6TVjKi9q5/SqJU4ImVR/npLm
         8bXRW9jadZK8IURGn0dwx2jgRw2ia+kq6J/wp+8DQ7LUgyvnV2ZuqKx7d2TcUkJwXGDx
         Qq43wxqSwUPWvZnBWW6LKjBMhdI+b3gQgVN1DJgByT0K2MIrrovX5YStib6xIMMMtH/j
         t151gqSaveLeZzXsFV1CMNJQMcD/936K7kmK4imxMJU1xqvh6RDlF89n6TgcmLDBqM7M
         QGhw==
X-Gm-Message-State: AB4q+uFnTMhYXjPSD9EVqJMMdbclWF5+XZbonreTm0rhCDozH3pXJbru
	ibj6Rb7tgqcfW7nruVLrVKgEIBUx3NdgXjH7MUqK8jb0WAkKWxRqETwRZvkzfFGYeYo=
X-Gm-Gg: AZFdTZdw9p+b7XYNPyW5PyS9V9mQxGA94VYfrwdtG8277iepWbzsmnRA7d9nFeb9S+6
	MW/iPvfipx6mJdlISt9LqC71rsOqoh1zwBCAUuta6t14Hnc7J9TdVg9N60y7NwrZ+ApZMKPzGQg
	eRQc9mRx12FWbNoZlKfQceqAnpBxwdK5HXVJ5+PHAEJk04fWo1slz0nThKSBAdk1WlJ25uKZXmU
	/wuaMi5OYaxwtyySHVEsyXkRNNKkcrmD1HrnqKJGbcX5/RCIls0IIISvj8I6HaYcz33+dC61pVz
	OiHZpA2fNCNTibjKT6HI3bFpeR81Ff8/3pJP8d/NpgfB8lGaKmw/yFJV9WU4I3o/OWGCkQgt8nQ
	7xTQooqVCBhtwf0VVv+kzKfNc+PvFNDd7zFQUba5bX/EwU3cyqn4jfBSh2J6A325LpOtl488WCH
	3+p7qSC8A5mwHwkl4n5jdU1m/mPi8vyhpXxu1w8Zfz2Boq/cxPzNPhCPotryvb1VVyT1on83d9t
	GhHpnL9YIIoXSaCKq/pEDZlZeeFnjXBRbsS3PQY31NgsC0WR7tSvioxzXIj54/yR1SvwsebkpO3
	01VQ+HQmtPgdFe7mPOMCQmfOtnYEo1xYrUsr2cTlcRVcDZF3XKn50iuI5YvP6RU5KSqAtoO1odf
	bdq3T04jhtKQM7TqdSpQfcTzleZ8u+b4PY0CHkSt5iTZoVdLtCNsOHmzF7R/Vq1Nsw1sCqA==
X-Received: by 2002:a05:7300:7313:b0:367:185e:867a with SMTP id 5a478bee46e88-389fc9a0d99mr1540881eec.38.1797092151905;
        Sat, 12 Dec 2026 08:15:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm8592871eec.23.2026.12.12.08.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 08:15:50 -0800 (PST)
Message-ID: <87cd7c16-8c55-4289-baaf-bf9327ec8802@kernel.dk>
Date: Sat, 12 Dec 2026 09:15:49 -0700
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
Subject: Re: [PATCH v3 0/4] block: remove RCU protection and add context
 annotation
To: Nilay Shroff <nilay@linux.ibm.com>, bvanassche@acm.org, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <6b7edf2f-215e-4090-9ece-0b6eb5c28d76@kernel.dk>
 <bf57e6c6-6a04-4b5f-b5c5-fab9fb34faf6@linux.ibm.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <bf57e6c6-6a04-4b5f-b5c5-fab9fb34faf6@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 6:39 AM, Nilay Shroff wrote:
> Hi Jens,
> 
> On 12/12/26 2:50 AM, Jens Axboe wrote:
>> On 12/8/26 12:26 AM, Nilay Shroff wrote:
>>> Hi,
>>>
>>> This series removes RCU protection for set->tag_list, as access to
>>> the list is now serialized using set->quiesce_lock. Both list
>>> traversal and modification are protected by the appropriate locks,
>>> making RCU protection unnecessary.
>>>
>>> The series also removes the unused blk_mq_free_sched_res_batch()
>>> function and its declaration.
>>>
>>> Third patch in the series adds context annotations to struct
>>> blk_mq_tag_set and relevant functions to document the locking
>>> requirements for set->tag_list and set->quiesce_depth.
>>>
>>> And the last patch then address locking requirements for the
>>> set->update_nr_hwq_lock.
>>
>> Doesn't apply to for-7.5/block, please respin.
>>
> 
> The series depends on commit 495f22c5a99a ("blk-mq: take quiesce_lock
> when removing a queue from the tag set"), which is already in mainline
> but isn't yet present in for-7.5/block. Could you let me know if you plan
> to rebase for-7.5/block on the latest mainline soon? I'll respin the
> series on top of the updated branch once that is available.

We're basically a week away from release, I'm not rebasing the tree at
this point. And I have various merges from pull requests too. I can put
it in a for-7.5/block-post branch that I will just rebase when Linus has
pulled the main branch, and then send it later in the release.

Rebasing is something that can happen earlier in the series, eg
for-7.5/block is based on -rc2, but it's beneficial to rebase on -rc3
and I haven't done any merges from other people yet. Definitely not now.

-- 
Jens Axboe
