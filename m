Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188462;
	b=2mFkO2kvNywW4MPtwltvAQpxG5zRjeqeYejn15ElZh/X2+wxc98k6KnS6Lqlo0pC6bHG
	 GnCj9RhgmmjitWJUEF4YlLFcrMqSjc4NWIPXCverMMJB/+CTgMaqkqiqioy7SvAwztgHL
	 Z5kbb5++Tl99pTnRacamboIAao06uOo/tYjhHVXk/iWO/9C4CYwGroBcDdXhCJIypfRAs
	 KovsjKmFuOzbXq4tePvST0vYHgas7mHwMjP63vJw+ar4TNzyxmllyhUzwf+x1qPZZHWD8
	 pcAYPzc5+tP9nQzoWajiYtc/8zawB54xIZgfYFS1CXGuuVvCcqw9lRfTGkciGlFkylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
	b=cxevtsVQNCUsibamdpkUbGdsMQ6LvJQ8qgsXs3y7LuCjBFMyHg9jYLJxtbzMegRQkyJB
	 yjB0lOYOvZAOkisZIXnLYuYgjuxEIhdeON13KMbLd/wydLLHwYmgFZfDehTDA0iiSnwhH
	 Xtbn0I4iGuTwGqmTFxaarC5TwlBCsGHWzGxQq+/6bAMhUGB/7wiT/kB1Dl+WBOjmKJxiU
	 E3QDgP8kuCD/r02scDSkoS2Bc7GJKVHM9qI/Men0+EmyY+JqRZZM1SvJGbCdl56qpuGsH
	 zR1YCUl7p1ZF7BSiztugCM8RoKsF+Ejte4AOIHFRxb3JyP28sXRGIhMeRJAUMBuM+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7962A606A31A
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 08:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7962A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so31569045e9.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 00:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798188460; x=1798793260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=qk87XKfqTJUxuew+uKymUxB87OnZroROKwK+qdfkkEwi/SC/6quNg61R9+rtJZB+gK
         Qyc/e06I+S0KNBkclmqPWfH+4F5OhSfDqP2ll4PvPo1K9JNpoMQel8viDl+AX/ghrmUP
         9pBP8ZJLrZIJZHnukLqCsTm7CjGHuw5EWfQxP/8VxEu+1CIA8W82LgHLhVm30qCLHp2U
         6ZZQ0o6eZ6SSm+znWYlvj4Awthv96tYS7JakvZKw6KdbNzoluE2Z8GyCJXX48eDJvfvb
         H4BidIBW+2LYAltyOXSyPtJZn/6LbXeNYo7uSU1sX3Bj35VkdjZMVo+Mctz8B/90+/sA
         g8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188460; x=1798793260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=RGzODv+gsy8Y64c777l5jPwZodevvIgbEPKZFk51tNeDjbw0K73RWi6tPt4HJKS5OR
         jvccGzDVpwMrFMoK8v9KyKb4haeCXEEXeDAQnFFnVFccnkoJluo2Wg7U4GmMoMX5D1N3
         iNMWmiMmKUxPyWEvDQaWKGjcyyL9/DVTN+/i/G3wX4LW1LDiuVQKBPUxOLL/1oPkRsEL
         0Lut8oypS/ZxPC3R6eUjKtcW36PfgzRTPdzTs4Lv1obj69iXjGRY7uEYLSY7tUJeBQPj
         fKNhhUMtRdAF12M+5e3LYVpdvg938rtZVgaW/CVH9p5nYVHlxnVN52Z2G9E7Tj7Wshyy
         FLkw==
X-Forwarded-Encrypted: i=1; AL+hErGcKIGx0vUL9ojdpQj3bC4+3V/M0+HbgmN2Srk2eheYypiNtTbmK4LZIEKKDyL+eq7+IFwV9xnIrLUF4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaRbS38vq2bxMacLV/1RfAXT0v9gM3JuKKNCcph9LZARGmwMjc
	C3drJQ4DGvGHMEyOGg3/Da2De//vrQdGKQPejiauP0KshjJlBd3ephuSP3dEaTVMt6w=
X-Gm-Gg: AZFdTZf6s9LTOsPIjtNKCRhqSZb7A3jlm5B53ak9pIBhttNGRUBotWemrLMFX0Zr2Es
	In5FCkNKJUKfeO5DE5cQu3ZMMZXOihipaO6BF6c3ZAsyt+DQQs2AfF5slr1HodGfJOK68KzQhXN
	Kgxat2hAHEES/0KHu0ZFp33o/I5rvMu026uLmvH/7zyPVvlfYL8Nt+u4ikgC9xsGYGXNR/eqL0r
	+xa+bwMi1qYF8u0bpSnq9TkhKuY98jbi7xyJ8UUkatfvF6Qt2P6VUP059ie8JRuoO+G+pV2bNaj
	J05uBnj6YKXHM0yAKgQFcyyT5+7Gyxi74Gzs/51YcKFq4z+5a8yqnycezQjY9k1oRvX8UifF3Or
	0Hs963+nL85Mv5DSiw90+1I1+rR0AvqDOZObwogKVdGDppPctiKR+RhuFyExxXez4tAP1w3y4Bs
	tH7+SiVddXagsLzpKrgtxSR5YzLeVZKrgCCl9H3tANQqVYiL6LBSWDXazRhcCVpIhP9WfqgP7tP
	O+BcWBxtSvBukO/W/IUms4bVl/HzMiVvL5HOTTRBoOMOkkHHytx8V7DM7THiLX3nGsY31LLTr+D
	V0yDpUqxm30lEUxV/eQUMp2VEbYXt4eh/bj3JQlYG/uGecEB/4LEsHr+erljWC/veNlHQgZxIDU
	jE5FaY3qFvFaMZFITu8XMXmcpSSWFtA1Y
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr176660385e9.11.1798188459919;
        Fri, 25 Dec 2026 00:47:39 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm15596215a91.11.2026.12.25.00.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:47:38 -0800 (PST)
Message-ID: <33566cd5-fc5e-48e1-858c-0513b147e963@clyso.com>
Date: Fri, 25 Dec 2026 09:45:00 +0100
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
Subject: Re: [PATCH v4 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

I missed one problem here in v3.

 > @@ int ceph_monc_get_version_async(struct ceph_mon_client *monc, const char 
*what,
 > -	req = __ceph_monc_get_version(monc, what, cb, private_data);
 > +	req = __ceph_monc_get_version(monc, what, cb, private_data, NULL);

The async requests sent by send_map_check() and send_linger_map_check() have
no abort_ctx, so ceph_monc_abort_ctx() skips them. If the device was the last
user of the client, ceph_monc_stop() then finds them still registered.

To reproduce it, I mapped an image, deleted its pool, stopped the MON, wrote
to the device and did "full-force". The remove returns, but in 3 of 3 runs I
got:

   WARNING: net/ceph/mon_client.c:1409 at ceph_monc_stop+0x21e/0x280 [libceph]

which is the WARN_ON(!RB_EMPTY_ROOT(&monc->generic_request_tree)). The
requests and their messages are leaked, and rmmod libceph reports:

   BUG ceph_msg: Objects remaining on __kmem_cache_shutdown()

On the base, "force" in the same test waits until the MON is back, and there
is no leak.

Finishing the leftover requests in ceph_monc_stop(), in place of that
WARN_ON, fixed it for me (3 of 3 runs):

	while ((n = rb_first(&monc->generic_request_tree))) {
		struct ceph_mon_generic_request *req =
			rb_entry(n, struct ceph_mon_generic_request, node);

		WARN_ON(!req->complete_cb);
		finish_generic_request(req);
	}


Thanks,
Xiubo
