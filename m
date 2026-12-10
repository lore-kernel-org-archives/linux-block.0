Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916973;
	b=NWx1dHSeyJpLZBbfZUWRy20E9HL0+HxZrT7GGOy89bzXOCLAdFkCcklZ1oYId+qTh0AH
	 Du31fFX2Sc7D/QSDWM5AwsB5E6W/+IsgHlB1wBSJxpPY8GhkoHIDivcv9doHqUl6SxZ4d
	 Dhngb8YrhBHgU26DOz1f9zYfnC/wEsmvtKvhYUBQQdAxVJ/0TMjuYXiPQSiy4u40971AF
	 PgopDSxocxTdb3rJWNoR1bTQbrFu8DlyC7LWLI9PGG0Dn1aFE95zeSbgjWPYm6+Yhdcu3
	 DhTWbk9euxXR2e6YuN6d7IOMQ9Wl/8GTIjHjjow8pQTiHDaXmt/r390u40xqbBaMpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
	b=CdRsMxli8XeBF9AL+48HF5Sp5EiptiIj+cUlFTtVADrh2WENYb++al9CoHz3cPP0mUmz
	 CTVHG9ODPKeBtlHU9k4FxTb2b256pwxUz3gwBr7eB6eujJ4zoifT61uYYfSuAd0knT3pP
	 BLaU2EEBlUPZr6UjqAx4+BwaiLfu+LmfURJM6RKD75CyVKBr2VrUef3NkWNjkceLS5LRW
	 17R9b3/Eb48wjJxVh/ibsYSsPFVYzmORN4D9w/Tf3PZ5qKgzvHe8GbmGaKBqcA+ZYtPDO
	 QD0f1anbFvnw9R9L/O2Ql00MUZn96yhkpkU8VdjCPxW2NPzRdEAXnAUfOjCQjTXJxLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD97606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4939996eec.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916972; x=1797521772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=UnT53Nzp1pYqSTDfegv0VmXCSKy/kL9lzOXyDOu4Qs8NEV8GJxfI05c6QzfRPASI7T
         OdDzGj45f3AaSRZTuYPFUcruCU0CDWXWXcsFacJG38U/8eWQYIr1bd60yrm7ZTJdgNfz
         Y9eZ4IQdz1vzK+ZTQKByr1LhlUvC32RNwp0R6Px0E8Z3XSURw7g6Ym9m5jeH4CMKE5MG
         IFX3YP5JG7H0C6sGB4+Ezh29+ZRhZ9V2XIUyswr1YjUvXhtk8BB5b45kcLTbpdH5GqX4
         rjlx6WLRG1EznG6Plg+JkBzcHpyvKvO8klKnlEF/EMyNFzC3A3OVaFoNExQZiZpyE3Ir
         3low==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916972; x=1797521772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=dZupaWMeQTEXSfM+M9FeNAgC9GQ0SiZ8UraQv84Y1jyYWmKc8jJgcWQYFd9jjvAOsf
         wr/LsjkatstAi17YlSkiSmcy7igwDEPNK+yMJTMjQtQLnp0t3GYI8MAy58kFPieq6ZZa
         7Zfgmcef7vO7fuulUrrzMqXGK6KhVYe2mdDYtRfSGfDSs+phy7GpAg0JFKjUJGgGZiep
         0hvDGigQziwZLcQ5NX6ZEDZz/Org/fORqensd2NfllOlBCKzOT6FJL4XYMCcS7D/EYEF
         sroDxwqmT1iehnHNpwAbo8CUsSsl4sQ/bEvFSub/UHq1pG2LLk/tqBn0bFMmmir41KcW
         qNlQ==
X-Forwarded-Encrypted: i=1; AL+hErEW2Vaqvw1IIQK8/mB0WNkd3NR0IluhZGcmKDVOqbVzyTIjsmgYkSPble2EquX5/FhAC9Ne3EOPK9U5ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwn7NywQ9+k5jO7aG00a4ae/0sbSelOcQ6O5mkmMeXyxAUk8CH
	on4UCjk14nznWBYdd2DU5WAguc8m170j3HCtOpxI3c6nMqUylwSA7vgHzwwinMHS7kg=
X-Gm-Gg: AZFdTZeguOG7eelQfg5zML16ngwYKI/3LefM0sLVKpBKDbM5kEuqIlyHEB04PKj28wi
	YS9XTjDhwTkojkVr/XEUF69rA3zCKrdCJZbv8f2KuW2xW2I/6pC6gHUjk1eJY+l0Tgjjyx2cchB
	9sDGV1Xtqgo75YjC5jPDDthpsedTn2Q2ixeJ7TfdWfqsO3E3yUQGXRGSOHRvDq+KPfCCwJ6nNjM
	KGw8UEi/8x6g1E6hsVu510ifvYkrum5txPDYUR7VO1/1Pshc5+Njh7WxLDJTS8r4N1G/st1JsOn
	I9zOFzgcQNIQeRypHHXJch5W2tiLMAyAVZgMvtE7++OXhs2g9VlO1OvhkGSrgIozdKmRnjLqAHo
	stcmHpUe7nF/zOYSBE3q/6gfEE3/19/xeudnnxzRtIPhPpCOuamE2gvx3+b5dzYGnUdGu2p3R+t
	6tUJMz6ZkCL5Zbf5o7Bljsgy69ZWbcb1EbhIF1nZrDSUKJkaKDrLPXtCQ6az69p+x3GavjKRo8s
	9JeVOHYIutppls5MDQs1stVxEs/zV0vZNLvv13IcaFpxSHy3kc9M/+HJSw/OtkEFHplAkcpdpuq
	VgaeKdwsA2WLLwNieRq+0KlbpzvF40ufCB2ZJ+CwpFuIqBbw3DTM8NLOlrRSuIfMjCY2wlALEVk
	4liePlKl/kBDrNQLjbmP2DgLfPhvP5x14B/OsV9VHV56hDNuK
X-Received: by 2002:a05:7301:1b:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389bc52324cmr6299447eec.16.1796916972412;
        Thu, 10 Dec 2026 07:36:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm21491037eec.18.2026.12.10.07.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:36:11 -0800 (PST)
Message-ID: <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>
Date: Thu, 10 Dec 2026 08:36:11 -0700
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
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Weiming Shi <bestswngs@gmail.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linbit.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
References: <20260927142033.297349-2-bestswngs@gmail.com>
 <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/10/26 8:01 AM, Christoph Böhmwalder wrote:
> On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
>> Packet lengths are decoded into an unsigned int, but
>> ignore_remaining_packet() stores pi->size in an int.  Values above
>> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
>> value and drbd_recv() converts it to size_t, allowing the receive to
>> overrun the 4 KiB rbuf.
>>
>> Keep the remaining size unsigned and clamp it as an unsigned value so that
>> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>>
>> A KASAN reproducer reported:
>>
>>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>>   Call Trace:
>>    _copy_to_iter lib/iov_iter.c:197
>>    simple_copy_to_iter net/core/datagram.c:521
>>    __skb_datagram_iter net/core/datagram.c:435
>>    skb_copy_datagram_iter net/core/datagram.c:537
>>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>>    tcp_recvmsg net/ipv4/tcp.c:2949
>>    inet_recvmsg net/ipv4/af_inet.c:896
>>    sock_recvmsg net/socket.c:1159
>>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>>
>> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
>> Cc: stable@vger.kernel.org
>> Reported-by: <co+4618907cccdeffa@bugs.sh>
>> Assisted-by: LLM
>> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>> ---
> 
> Looks correct, thanks.
> 
> Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

For this and others, I suggest you just pick them up and send them
to me. As it stands, we're throwing conflicts with changes headed
to 7.5 and the for-7.5/drbd branch.

-- 
Jens Axboe

