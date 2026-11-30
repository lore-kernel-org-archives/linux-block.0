Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075023;
	b=0qmuuqHXuFQtWcJWdIyYUjYbmj3veK6a313l2ml3hVHoY8o6DokRkSMiyz6T2QLhEqmS
	 5q9y8G7WmEE4bnENZYriEnylpknJK7W/ehqjyEooEfVVMCcPrXoTO5EiUID+dWlliWZGK
	 UVnEOUR5DW9D7U0SMPft4+Y3n5xDXW8fsR97pYrxxfxBGH7wvSZk9JgK0mXDVkTq0zSfF
	 0xwv30lk6+GnyP8zv0qe7XphjaJHrn0RdWZkOLgYc/zxVVSgk5JbGCDWhwVWRMPZplReD
	 aDnjJf8Xutr3KpSbBnqQ+u8TyhOvq8ItuAuV2Det97rxSH0eO9orZ+hTvJ5CnzOjE6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
	b=HcSMcuagUGqjlakGopvUN1INLO5tGDx7NNSNUB6IR+lkR6urU6h1frQf0JLVH1sAAdhl
	 PrQx/6PggV2VVvCdLnh6R6vIKuOSUjuXOzVV5xI13//iixb83Lq6NWYF3zzpC4Gf9QzfG
	 hn6PtcVUiysvCr9TE8zrQJDlbTxO6jM6kixGJDSmdGNCS63qlDMJ8coGbXYzXVSs3hRte
	 j7fIogrEbd8LW6LQCouRuacPUo8yU6DEOsc6K19vzBh4bwiGzx1Qm8g9J/o++a33HDlme
	 GaDBoGXJFR7zieOzx/f6/rdsZGaSS7Vuj6s+vwxPfkOS+GH1LTGVDH3fQQHd7G215Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dB1lPyKX;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AA4606A320
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 21:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dB1lPyKX
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4784682a12.3
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 13:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075022; x=1796679822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=dB1lPyKXuI1nXozawio5nQmc1Pw9GLju9iPbiOcayE+Q5gAvq9bEth/j2O3dLsvsNV
         bis/ETsQynHBYJEq7sMzmUxpOKIHBfIBFErpTmNNu/KO5YdJQFwzIRv4Qkkh9E9O5sN7
         RC5foc3fvczKPN3vXCpSWZQaaF0o1krN4pqvbMtJtckqe00dbXAm5WA6FEBlTMFaR0RD
         s0ZEXnHiq08V3LckbSspVnsm6Qozp5ex6+dcWZQQ4AAK1W9kEZcFNJQFA0zUL/I4qX4h
         VEuRvsYKEecsiecKhouVuD0lQ6bj4UFjiLjFB8JYKGxAVW/t5H8ZeErjGe+170JG1n6M
         cvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075022; x=1796679822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=0L+v7kgWDyMqnBdDi3gNhFQeR6yOFIMnEq9FoF4bkyv6VjjLUENCtItiOaKeuyD+ZA
         cVrNvStzg1ZjkZyoRNGh0tdsYdNzDRKzn3Xza8Bstrs44QKhBpn4pV/GHNPzv5Mo89ZC
         +MXSjrywbSW6CVVT9AbLFxvMTXrtxvLHuRxVtMGiRljk4IpDyzQl3SHd6Lf5T1MFxMtP
         FLL5j58R1ro7NdZVNZAzNd89ioVtinCvmT5pt4DACTFIYb2iKL+VpYGeQgQUR/ATpt+y
         /B39RTc+KPMYn9vqttb8+7nYykvxarzEkIWqKrsyRex5/GydMkEWDdzx0xgmV1/qXvyl
         j+5g==
X-Forwarded-Encrypted: i=1; AL+hErGeLp2Vv55FNrPVk3GKIj842fhyVbkc/8qjkG6oimJdL+WgcnK+81pWN655rlIiYEsJ9xDmwydxqGhXtA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+lySNVQeNDXCZ0J5Idb0uABN8Oisg9llqUeXcTzh/obKuJPckJ
	GS5zug/DUltYLYRigVI+aAHThGg+0dr8GmN5+KIQqiiUYceF9jClQM1lW97fIO7Ii+Y=
X-Gm-Gg: AZFdTZerBfa70ZCHt9b4erEx2aTmWYVDBt+MK01yM8e7m1tccKfKhT6OKLKdEcq+Rvl
	SUZUetPQICgMeWCbvSJPBPePNKYHYVhI1tkigL7whVwLgpLfEs8DciTdV2iPs0PBwe6GEV7kQd1
	GORL/axfWBr2YD6e5RzTiE1haJWDTEImsnVROgbx6xM5Wv7uH3EN8ayBgLdkMs7Dq1kJFsYcVyJ
	Ug23ZsRWOQHLInEOtp4OQN/Q6VduqR9/z4oYlhJBFJRyb7ophO0PqXuIp1klb/qMs5QpK5s+2Q9
	JwQ0oY4sNKvieaMxA2I9yPkjuy6WAUrx4U29emBrdR4+iPxIwdKCCowIB4v/MPmGlTLBjcSR3Vs
	roAQoXRmpxAHEeKQ33+GLHVKld2blria+UbfhzuqvkWZwpZnYHqz07L2JwDTXHG3Db/DN6X6H1w
	EFuCED5NeAIAjL8ui5zBrGff29f1Ttc21DyokjiLVDLjIlMruvQEhCv8QlxBHqhKXayUQJufYuX
	3624MGV3ZsU8pK5A5zLJdPy4GMlgdgYstS4NwXDQ9HyDkJQzALHFEKwe4hz/U/ofGllpvsTPTSt
	3+zL9aP2e0/AjhPAowSneGuFlNYs9uS6+UkyzFJ6WSKOh6lC90CIBl/uV5oqKn+eCaETeQ1F3os
	zlj4IHJjXKbtVViex76FDP5+Bh5Ot0cqodo4GvDC5qFFEmUSu
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr30300853a91.34.1796075022474;
        Mon, 30 Nov 2026 13:43:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm57072626a91.12.2026.11.30.13.43.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:43:41 -0800 (PST)
Message-ID: <d6218363-8e67-4c85-8572-c86c381a005e@kernel.dk>
Date: Mon, 30 Nov 2026 14:43:40 -0700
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
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
To: Keith Busch <kbusch@kernel.org>, Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Daniel Wagner <dwagner@suse.de>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Ming Lei <ming.lei@redhat.com>,
 Surabhi Gogte <sgogte@purestorage.com>, Hannes Reinecke <hare@kernel.org>,
 Nilay Shroff <nilay@linux.ibm.com>, Frederic Weisbecker
 <frederic@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Maurizio Lombardi <mlombard@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
 <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu> <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 2:39 PM, Keith Busch wrote:
> On Mon, Nov 30, 2026 at 09:20:00PM +0100, Maurizio Lombardi wrote:
>> On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
>>> On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
>>>>
>>>> Keith, Jens: any chance to get this one picked up?
>>>
>>> Hello, gentle ping: any reason why this has not been picked up yet?
>>
>> Keith? Could you pick up this patch please?
> 
> This is a block patch, so that's Jens' territory.

I picked it up just now.

-- 
Jens Axboe

