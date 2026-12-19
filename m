Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687532;
	b=ZzkTyfG8Me9jCZ5jsfQdC19vbY8cx+LvL5u4aQiG4VtM4RUaAa6FN6SPaeE3rrwmnX8t
	 VyhP2OQGoFbNjlb+NvmVZBM+ZWjCstGnBnBA15JrIUj/Ysf1bLkmDM2dQXrKctCJ2H5kO
	 E/OPWw7YFUk34vxak2YZBdSY+hHudnoSrO0mQiR5w3IyddA8OV1/IOLI0rNvifKwBip/V
	 6UqW3yZpm+sAz55zT5NPGO0GjNzKDBpfjOBHP6a7l0BIfsKVmT5cCJ2PNYDEWZM4J1xqs
	 uSLJkdvFZ3hhgnAMPtmp6DPhI9IB3F+vS+i8VXxWmfqanzg3REZ89h1uPgZ+zZmzFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
	b=AI/cU8CEf47viFg+wy/w1B5xxGZ8g5dkimI4Pw6jYtKO7U4kAi0sthedW+pi2M/8nCST
	 +4ynNloAGQgxptkQfM6LVZtl6ggg/4d8cMKkpSPokwKY46HGZXkmFhghdP0Ul6GR78cwg
	 8Ele5UkvPOLU2gM04HMQL2CKcWhWr/Nj6ZOPlaJ/bOHCezbc/XvCs+YdT2toVS7ZEJe2o
	 20FhvjOMHOU1dYMTdj/jUSXOcILYHkfE/FiC1ZwsB0kD5uWwqRymRFbLVBa2VEh1SAXD1
	 6VxyUy3Lgvq/pV+5T+6q2R5p+0vILhZYYOVm9A2CJH/gG/OmiHl8ZI1jM8BFgY5W85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="vTY6li/x";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D767606A333
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 13:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D767606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vTY6li/x
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so4350082c88.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 05:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797687530; x=1798292330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=vTY6li/x7cWZx6ohgtAwslkEnaUDAS7mdbvP5OfFUSmN5zVu2qZx3Q/+SFKWPoB430
         ps4PFcSulbybV1wiLx5sc65l0BMhju1uC55c8Rit5tplKs9y6IfRwaprFHA4goZ5Niyy
         SfDe/vtRdYAXPKPjepTYqNm3maQzLpO75vKaf8QUBG6PsEDcFSDzbV6okQh6g84mfgzV
         fESXaKdTUCTYuZKsvYZaAHvM+0AOHYFp4LlYbOr5qsTonAb10uRlxTXqVYPVgG7McvJz
         w/FlaA0pu33nMcQSvlgHFiyjSVQCXOf5Nk38EV8M5yPGLFo3El9TMvwfcXHi6WiLPI4n
         FZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687530; x=1798292330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=CVmZyRh8DtTrZijf2wEt2yX5LE62f2MTvej3gkqD6uscNUfuX6LbxQ1H8loixoOQ34
         14xQGxF4GwHxelfc+emCDxGl6AthgWHagh8Ch2qBVoGOLedgcbzIJ/d9UywsGKoGXY+i
         7hUqn6nrJWbIA8XvCEf5Xz+zJLjO4VQZHAOWCRH0V4Db+wgXq9/IN6U32CsJOUzsbgfL
         UG0ORni7r6PL5n+xgJNM5gHzjQl29PKKiSfeDDRzyL5g/CTqoGjiQxT+BLqDL6abzHB4
         wcbq/i5llmUl2Hmn22DGt2uV60L2zHcjCnCmUq9IoncTEg5ZpBym3Doj8wY9dAT3JetJ
         VQUg==
X-Forwarded-Encrypted: i=1; AL+hErHFx5tPw7ZzZhcoHvRIdvMoWSjRV9Ivu2Jl9aSx8kS1VIjEcWV0uH6jv+eSie12vI1snrPJBBRauaDpQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8UdxqDAFmTP9aIXFVwmZvM54KtVoQJigf2niJJkuMG4QDyzra
	+AtEwzRXBhPqdU0shyh2CchYASj5SsM7u5Sx9f+96Oi30PibvcYeK3+d0f71p6pKA/k=
X-Gm-Gg: AZFdTZfuzunw7GU9jpGASWw2frV5+7BRB/qmuxQszooh+W7KDRjltfwSbYzdyXidKRb
	cnLK61WenS0cNiaEi2Vw26MU9bWYTn7F6QGH4aBrcssM298FZE998YoYA/gJwNzEiBAPx5bXYpz
	zShJ7k0qtPpFNuqlqpFVAix+pIls6QBsWr5/6w6PRWydJASo1Y+FMhXTO5NT416k1Smd0KzjvZq
	nZzVKcuGAifyVOoyUfwh8n5PiLk+lS+krU9NW55zgnpPf6bH1mrCmq4U2ppqYkCKycsEPKbj8lE
	nVvlC41bBsoECVVFbvqKb/6928mFwDNR3lS5yZKowZM4xZJoNIh4zFbHi/VS//EKBMiFjIS+QCQ
	V9dPiRADq6CcNfj2ME9jYo7X6hi+J1RaHtJwJVgamp2NCmIpVeQmmOh9qllGGk5mImT2/cq29op
	unOqWWdKeIUv95tVXZldQ3WHOdH+/tQQkUckjMpXzHisIMdhp0wwFnGA6/b7Gl+9eJiNVQjRBNc
	2vLsvIQSAVDWRwI+AMe18RZVWs6d6hIi1TR3lNr56JMcIrunXEHlgtz3jyz/UgqVThcLuILILiN
	nO7NGKg/qusaYCA6MG9ZPNe/+VkrOSsi+gxjicE5l5hbuAUfH3w1I3mna/cVtLhdxrKTCzJbvND
	PUFpg83UTHXeHe0L2exvyVzVZQRgrJ0kcwlLdhR3kQzOyblwGLV93iT7xEIKHp5/Kdr4Sqw==
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr1722643c88.29.1797687529783;
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm6330538c88.1.2026.12.19.05.38.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Message-ID: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
Date: Sat, 19 Dec 2026 06:38:48 -0700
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
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>, l1za0.sec@gmail.com
Cc: cachen@purestorage.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
References: <20261219132150.2175111-1-l1za0.sec@gmail.com>
 <2026121928-frying-sway-3d84@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121928-frying-sway-3d84@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 6:30 AM, Greg KH wrote:
> On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
>> From: Haocheng Yu <l1za0.sec@gmail.com>
>>
>> The integrity scatterlist mapper traverses all bios in the request.
>> Counting only the first bio underestimates the required entries and can
>> trigger the segment-count assertion. Sum each bio against the lower
>> queue limits and check the full count before storing it.
>>
>> This issue was identified by a tool developed by our research group,
>> which combines static analysis with LLM-based analysis to identify
>> potential bugs in the Linux kernel.
>>
>> The issue was identified through analysis only and has not been
>> triggered or reproduced at runtime. The described failure scenario
>> and impact are theoretical; we have no observed runtime symptoms or
>> corresponding kernel logs to report.
> 
> You have done this for a LOT of patches right now.  Please slow down,
> reproduce the issue with a real test, and then consider sending the
> patch.  Otherwise maintainers are just going to delete all of these as
> you are are just throwing them at us with no feedback at all.

This patch is also garbage, so yes very close to just blocking this
sender.

-- 
Jens Axboe

