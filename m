Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655876;
	b=hVb7fv2yz9rx0ZgdtJdwkg9H7yA9pU5RanoMmUeGjkU20IQeLk0VmngtwYFqc8K4JraL
	 KShyKxK63mi7mUO0iH8CqCLjZyEiP51E0A89X2zngJelJCY3lvaIdI94jrAXrjXOtQ+W0
	 Z3EDK2SKhhDtqTDMjKOkSktlGR5Ps1R1cEUWop7nZBRrBIFTNIbaZOpOBkfksvTxgp2Og
	 b36WiAuo8tz+NazGQed26KcFtP+srHc03twBnjEozpHiyO/CSWIOGrmesUVl+HyEjewPb
	 QmEfDFXTB3tm0CZd+PTGcaK/PJa7poIYbSi9uD80PjMbb7aYwONl9JwBx2r1IYrooYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
	b=v8JaZJ8cQILBUvQP5n9mj0FK72bUtdm9CnkUYPZapk5ZtanjCuWqL2/s2M7NsOeoeyBk
	 EbecpiErUSDDcYWf/tMHfNRytkdjpvmKFHvk/tts2ceNguStKxCjPy97sUHjQpHTwrmm3
	 WGFOCB+TZd5I+56jlhTpZCDfNB0QQx7DecJdp9O3zZCFP2Nlqp+bHaHeBJPYIxM0rFvX2
	 morXtOuA6Is8+FFKG9W1sUCdYXK/UssUTVWpqYqpX3wFbwYziXVeu2FomF8oM3I8A8G03
	 SEKs6UVJ1PjybngwGGUv89vg0kYXMTysq8Ll+W3bk8lUql15dxhW8hbiLE5rtUyrqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=io4BSykS;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC34606A6A1
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 18:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC34606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=io4BSykS
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so3431385eec.1
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 10:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655875; x=1799260675; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
        b=io4BSykSmOlThoa36+rNILqg6z0UrIK1gYnQQ2x60y3JxYv4dL1mgXzm83568/b2aV
         QW9DpB9PfW3Fm2C46P+7vx/7aMpNjGDvjJQSy2s48JXSWV0cXt/fSlmG/sa7jF8ai47n
         spGF9cE1ICPzjUxBfiuAOmAzrHrGVJ8ZaLTS32CqbGx1Bqjlr66fS8EY1Yi58G0+eEFm
         XhjCtHzT8pdwDD47LiHg0Ku5mVrNhMmPAvdktHDOjgjwy+qoMQsJB6NJ7oNALPbE4a5M
         2XOW8hgQbERCcHKv4TqgxooKll4RrND7DWcRAmorDwC897uB/ZudH5ZhJSOsmpAeoi1e
         ay1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655875; x=1799260675;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgbHswvxlR7rJjgw7EyeL4HMtT5igUSEZ3g7g+zE9bg=;
        b=p6IATwkFcfOZ4JneOEhP2xkngKpEaA54DlwAi0FIivImw/oanvjzQEp6fqprJ9oCRv
         ibyBfvh0xwY7JEaJ3J+Cn3ZazJpUQbMql1yf7f+FgJKywW5Dorp9qgrZNO9DRiZ8G8Fj
         /YHwFpWUP1Ve9zOP3exeL6sfXuzgpbHViSW+UIfczQRE6lM/zLUzrd4e9rmhUdR6wDhz
         r3rpIu57GxddqdiQaUJDH04e4IyJ5NKAlhbcc5kBWA/6NB8yMpqKKlA6Z7UvWRoYkAWA
         153C+1PxjOcguGXifFZwzXt1EPdEJyws78PcIEFL/MZjr/UxSy4VBc4Cns1qewcCCMbZ
         5q7Q==
X-Forwarded-Encrypted: i=1; AL+hErHE05JCFI0daAfDw5BuuOEw2fon2asjpoJX/10zIMmJTT8K/dPkCD61l9zHJYKiJE+O8DxZRQDEjz8Lkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF58GKrOHHQoUiMSSNri1e1Xagx5VQDn1QvH764Afzuie7NdKpK
	o13tVwiwKoSao3b5hY20HxeP8nkGhJ0rGqoZQ9t7SX3oRtgrdEeP2+qi4HUrvdDOi1VuJVkb7Sw
	Ext21hgo=
X-Gm-Gg: AZFdTZdYmEwCL66tAodSPucL7mCVjnQPgHojVuCPUS59KVTmIEuCykT1xTPNtHKggWX
	qGSHsk0H4NSGNSZn14PCh4OFeVrOm5hiVgUYzvuu4ADR2rCgRChMoal+4McygWKxg9rWzopaiIU
	s9Dj9bFXefEJoTOAjcBIRxf2iDK4hk4/xaPbY4ZlCNBkNjwQWG2V5zUhepxjcux029ZZc/4WyDn
	j9ty3pYWLEioh7VLkUjhBa1CIJPZ06W4KkOAlq5nzHIKME0V1rCwneOFAaxhY986aLOcXtHlIQ2
	rJFPzGPZX1wmHGO2guvIrYOmf3FTNNAdlIlIbtoC8KEQZ8wAGbBFHFEFO7/ZZMpv9flenVBcFTl
	eRyKUkr1L52e3kn5pHFnOUnHtg0/IDKpIdXWT3E/QsK7kAXdZprVe+jMcgQa6PjiURI8QFIZP0X
	6JhwJLMC6++n3GN5IE/7RUT89t0rDVevao6WcpIo68t+4DC0TIBWaz10YCGMRd5flGyECBMNqnj
	S7ti0GLl3zz2dB8a64opR5OA6jI0dRlMAiyPSyIA2TrnH7QHGG048UKi63emZXrKwZmARHb/eH5
	/zofiDvPoqHlcM3atf+udMnWMyr0Vn+lPIEXc+8BINzS/fg1CxF37PMD/Rg/srdzT6k1K48yjDs
	uVKQTCcKB/pTMmIBJFoYV0Q6eO6d5/WfOHV+28b1FC1mjRMfNzT3zPj0FHnTQrhEsXqT/5ejd
X-Received: by 2002:a05:693c:a8d2:10b0:38d:5c0:9b1b with SMTP id 5a478bee46e88-38d05c09cefmr25888488eec.29.1798655875575;
        Wed, 30 Dec 2026 10:37:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm72848455eec.11.2026.12.30.10.37.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:37:54 -0800 (PST)
Message-ID: <e05315f1-aaa5-482b-9c88-0ee65d1b3322@kernel.dk>
Date: Wed, 30 Dec 2026 11:37:54 -0700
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
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
From: Jens Axboe <axboe@kernel.dk>
To: philipp.reisner@linbit.com, lars.ellenberg@linbit.com,
 christoph.boehmwalder@linbit.com, Syh-Xiong <1850029304@qq.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
 <179865577044.86970.14346393229418084473.b4-ty@b4>
Content-Language: en-US
In-Reply-To: <179865577044.86970.14346393229418084473.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 11:36 AM, Jens Axboe wrote:
> 
> On Tue, 22 Dec 2026 10:57:06 +0800, Syh-Xiong wrote:
>> maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
>> reads on_congestion, then drops the RCU read lock before continuing.
>> The remaining net_conf fields, cong_fill and cong_extents, are
>> dereferenced later, after get_ldev_if_state(), while nc is no longer
>> protected by RCU.
>>
>> Configuration updates (drbd_nl_chg_net_opts_doit(),
>> drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
>> w_after_conn_state_ch()) replace connection->net_conf with
>> rcu_assign_pointer() and free the old object after the RCU grace period
>> (kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
>> maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
>> complete and the old net_conf may be reclaimed before it is used again,
>> resulting in a slab-use-after-free.  Even without reclamation, the
>> congestion decision can mix fields from different net_conf versions.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/1] drbd: fix net_conf TOCTOU and use-after-free in maybe_pull_ahead()
>       commit: aa718d5391cb382c59f97da82431cc6e5661ad58

Oops, wrong message-id - this patch has NOT been applied, JFYI.

-- 
Jens Axboe

