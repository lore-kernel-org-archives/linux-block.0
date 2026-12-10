Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=wqoc3v0wOWIAGm3MXdYaquI1WTxLOkqUY773MLKcWPfuKQWdGcVSLxNPPQWq6/Btl0H8
	 YTkWT5D0HGBPuWAGfFlMvSeFdpd0sebTbar67lpp1by+nmBER/gJRbfmlkL1E92QpWb9u
	 sOr0lC82W8ri7h4f6YsChvje34R7cLc0nFj50gLKaUzJgsflFmHw/XrFDaHw+hWtzcBPB
	 etdXswJF66gvXQEoTlwifc0PdDbAcyf1JU442XAEBKlXKdHFQ+AziLzSq3FpSYNyk9lzI
	 A8cxSCGH+vOkKeJ2qlSZQY6BGdsJnUh60iMI7Zl9vkatMDaa1pshVuZdQESs32APZqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
	b=eYLoCHnbTmXYwf8VX9mSdGTkEKj8sSi2PU5rhl1NU0IJVeMeRHNMf9NaNwUA029C8+1V
	 uVD8OKyh6HllYtFXmpqNWb15mLM3etY5X/gaYzaWGihJ5NtPaDSRs8+JDB60yTuGoBhzH
	 F0b9xsAkul6iussWkdoZN+uUBVsbzaCLc9/ILL050M5XgOEU/kIuMWdeTx4xJ1cprUskQ
	 ZI4m0hSDmaOv0/ZlhszcWc6n5GHKb+h7Zy3ZWCqq60XhDQALqmG32B/AgTCRL2Ctrrvwe
	 SunwJrU+LlvCEt15nEqYzxGHbuIKLhCK2WEiOf05OHNdXsJcOZpMwo4E76yZ7l++Ksg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hkqZrziJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81CC606A327
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hkqZrziJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso4347580eec.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916677; x=1797521477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=hkqZrziJFzwkQ1sLSn9GI2KtZMiwMU+i0clgCuiTTM1R2rOHZe6zQvcAu1q0yeiaRN
         6HQreAzo4Np4F9x27gSZ6x2EZtTOCQ2tfQGRwge7FqKsbmVNSxwLFuoLw/zzrL7Kd3Dd
         s2NEQVqQTnvGwIJCrPWGzmG9suQEV22RUI+Gjt3OX3O33qmNsigjW3SHH5paAvB8rJkk
         AhuoRBJVa8wviDnZPFJQ4gwBI6NKZPlCYognk5J3o728lGFlqNlZdXtnNKR6dM3IIUvo
         4IJNQokGEfYDZDkTk/j4cyOhueE5dxCNEMRcKZceZUT8BaMt89c/agoaI5DmX8/yaQWM
         8Scg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916677; x=1797521477;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=vJBUbJ97n3KZGDP+XY3OFrtHWOI8f+1D/wc0Hzjc07fMRL/ztl1GA2nHXEQU6A7d1u
         hMm4eNI6Vmu+GTNPH3rMufx9x3Mw2mG/Nr7imFaIrjw/39aogVC0qB6Z7rUn5/GGhN64
         hnaSz2teNxvcE/uN8btgRgo2orXi9ne1NCKmvXzfGT6d7XxrMYbHbxryDdURz8Qx0AvK
         QAp8IfuOAZEpZtFcqi9l1adnRCurj4Rue4GifSqP5CkexcGgnJuZxEuZ5xr940CA0Fv7
         oWgFizErbHxNn0N1v/nyDrwp2DtLuHRvYgUWRjy49mGYz9M37g/LRhmL7cwHOhjyedzN
         YZIg==
X-Forwarded-Encrypted: i=1; AL+hErGZjWo5kMmr4I130wl3tcVbEeKMwz9Z1inKJCTGgp+tfRuTuJSZNtv9gIHMFT0QgXZNifC5g4ALFy4KOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXIDkaK2H5S9vyF+5ipA3o2IjGqIZsMeM/8YcPXkhPDGYIIDXy
	qjB9IQXoKlBV1XCkztPh8TjlvXJiCTrgLcruWJFshOTVgn3gwOE5QkofR42LOUFkBO0=
X-Gm-Gg: AZFdTZfFhg0xN755vY4v0VRztqf5lOqQ07dFkcEza0swuNSsmciik+J887BxbUBGhcv
	/kQSkX61+ICUmbhaGQNq3QQU482EGqEt14EKcuj/sqcmgcTlra+UjXIIvKpDEfDLL/D3VqigYCl
	X4GgvXv7qXsuniF+TOm1PEy98NZHoig31ElxYCUWlWYq2LanboRtrGLNHt+4dU3TV8Ydagn8ucF
	MkS6tblw/Y8SIe4Q9c/5IvrBwBcwEH3Hjxd9gwXzED4XexhFzgp3DtARhf7dJOsKcgKBlX+LoWV
	pWpXHSRP3lg9qYdpoQhcK2TjVgdIr76c7tFT9FCc6ocqeS+O+djh9K4fYCj7+21HObutWiB76O9
	bw+uhvi/F/8GhyQymaajZHkWNiuqZmky0hvUtxSSoo3xkS0RsVfxGMW1fi8RB8eANw3alcpES6k
	t1kF+l09nw/dOsIgjFiQgP1zN88W0xSr3AiFIQkSu3ysDzRAnfTr/4WavUOQyD9KoVDaB+jdujo
	omd1jyvoGGjOfv7lFVz4O15fvJSE9iQL8zc13V2FicM/HoLl3kJx1U8Nn127MUyN0eYDzQLrRcP
	CWmkdPG1eZ6Wez7koX0HdSX9DZ6QfAtKCfLO7ZFL1/AtDFymtz2JzAClQP5my/WiPRHkvQ7GYlf
	4rx3lfvj8VhS2qHf8S9mpk2tqSGXmSvsZNODFruiq33ID1S1N
X-Received: by 2002:a05:693c:8642:10b0:387:465a:8e77 with SMTP id 5a478bee46e88-389bc58f6f4mr6277516eec.16.1796916676750;
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm20879415eec.13.2026.12.10.07.31.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Message-ID: <9ec4ebda-1c3e-4af6-8f68-98116523943e@kernel.dk>
Date: Thu, 10 Dec 2026 08:31:15 -0700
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
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
To: Binbin Deng <18983559317@163.com>, philipp.reisner@linbit.com,
 lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260922150104.156635-1-18983559317@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/22/26 9:01 AM, Binbin Deng wrote:
> drbd_nl_chg_disk_opts_doit() installs a new disk_conf, drops conf_update
> and then keeps reading from the old and the new object. A concurrent
> receive_SyncParam(), which runs from the receiver thread and serialises
> on the same mutex, may install another disk_conf and kfree() the published
> one as soon as conf_update is released.  Its synchronize_rcu() does not
> wait for these reads, because they are not inside an RCU read-side
> critical section, so the object can be freed while it is still being read.
> 
> BUG: KASAN: slab-use-after-free in drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
> Read of size 1 at addr ffff888100d84950 by task drbdsetup-84/100447
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0x53/0x70
>  print_report+0xd0/0x630
>  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
>  ? drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
>  ? genlmsg_put+0x12f/0x330
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __nla_parse+0x24/0x30
>  ? genl_family_rcv_msg_attrs_parse.isra.0+0x17a/0x290
>  genl_family_rcv_msg_doit+0x1e0/0x2c0
>  ? __pfx_genl_family_rcv_msg_doit+0x10/0x10
>  ? __pfx_cred_has_capability.isra.0+0x10/0x10
>  genl_rcv_msg+0x419/0x6d0
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_drbd_pre_doit+0x10/0x10
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __pfx_drbd_post_doit+0x10/0x10
>  netlink_rcv_skb+0x11f/0x350
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_netlink_rcv_skb+0x10/0x10
>  ? __pfx___netlink_lookup+0x10/0x10
>  genl_rcv+0x23/0x30
>  netlink_unicast+0x5f5/0x860
>  ? __pfx_netlink_unicast+0x10/0x10
>  ? __pfx_sock_has_perm+0x10/0x10
>  netlink_sendmsg+0x70a/0xba0
>  ? __pfx_netlink_sendmsg+0x10/0x10
>  ? selinux_socket_sendmsg+0x8c/0x270
>  sock_write_iter+0x405/0x4a0
>  ? __pfx_sock_write_iter+0x10/0x10
>  ? __file_has_perm+0x30f/0x410
>  ? folio_add_new_anon_rmap+0x254/0x5d0
>  vfs_write+0xa4b/0xcf0
>  ? __handle_mm_fault+0xd1a/0x1e30
>  ? __pfx_vfs_write+0x10/0x10
>  ? fdget_pos+0x53/0x4b0
>  ksys_write+0x17c/0x1c0
>  ? __pfx_ksys_write+0x10/0x10
>  do_syscall_64+0xf9/0x540
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> Fix this by caching the values needed from the disk_conf objects while
> conf_update is still held, and by waiting for a grace period before
> freeing the previous rs_plan_s.
> 
> Fixes: 813472ced7fac ("drbd: RCU for rs_plan_s")
> Signed-off-by: Binbin Deng <18983559317@163.com>
> ---
>  drivers/block/drbd/drbd_nl.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index b77f901fc3ef..f34ed481217e 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -1657,7 +1657,6 @@ int drbd_nl_chg_disk_opts_doit(struct sk_buff *skb, struct genl_info *info)
>  		old_plan = device->rs_plan_s;
>  		rcu_assign_pointer(device->rs_plan_s, new_plan);
>  	}
> -
>  	mutex_unlock(&device->resource->conf_update);
>  
>  	if (new_disk_conf->al_updates)

Please look at your patch before sending, this hunk does not belong in
here.

-- 
Jens Axboe

