Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028908;
	b=fSfulBNeNcrNw4MRa7Xe39Nq4X+XAv58Jst11ruoyBOcLhXbnI6wOAkIZ4qZdNgr6YgC
	 Gc9/g4L1pxelD7Xehp0DS/Q2hHjyNBatYBjptXDdlUVIxeEKgRmAZNho/4rxKrjIMqTcG
	 VbiT2YM8oguzvgm2+rqGlOrpoCRvVCZBZkYc9VB8aNmc2NYAcliD28QqQNwd2iGXMnjyt
	 hmRjX7wZ3pW3NhQfYv72n34QgL5IG5z9l98/nqptQjK/auNzT2AJWKhuI/aM6oeF4G/3V
	 ASFIp65xH6Iu3aFTyCUjWfDmPP6QmBehqBww4xPwrBGZ2E1nZogMc77H6K/pubyWhxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
	b=damg1ONXbT1aVEu9tNjIETWR3+5KtP2LpKPA/OVTrUrBtI4A0t7kv88HE2+7a+Q8NIPg
	 /Jmi3af27V82QUTiaSQEpzgr3Xg7tNa4eTUI7ty2B4jESANCjWFuN8oyOkn1j7RTXAZCw
	 h24Ue6+fCyZybgGJ7Fg2lvbT0Q1Ble+f9CD0Tf0+T9FlWLRdEX+/gOTtr68kQeLVHA8pQ
	 z8wylu0zanO2guqDqQW8436+RxPdAXF5VzHjAZl5QPwWyMOCYwaNGYCylQNTfyia3qgPs
	 2+zkW7cZThqbm4OsRfazU+IOVpqBWDk/sRgFDRnJXLBvms4xTefwJuAfjVugnkUenrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE2606A333
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 12:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAE2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so11222625e9.2
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028906; x=1798633706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=FRsxOLmaE2rscKAlbS/t3kuxX6lEjZS1hrZ2umEvwXHKuu0LPu2x2n8UCDhdiAR6Cx
         XF55fRsMkOeKAMhdqvv6Mo9RNTjkho2OAI04MuPOP9jmz6daZm23Ojlql222qwgaYLRS
         5XND2UGjwD7wyH+Oqvo9tZkdYv89fOzJYjUJNFqG3M/A+QZWXXxERlW1aba857SOU5rk
         InPJF+67x4SMCL9zDH9Xtzl4KU43z9rKskQfw+/gxmhq/FWLzRjZW29PeBg2Rk6//CUd
         r3hgA4azt07uoigpbywqK6v2E9SK9+kluCsKFXFKvRtgs8Sj2r90BwGxFiNtAtvuKDdN
         Gcgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028906; x=1798633706;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=dUsQny9G2CmSuSqc4jUjyRC30qx4C8XV0LpjxC+ScNv3Ez1/VRFUrGroPPoMwJcwRT
         r6VqXNNagv//IC1LwoHXiulhTTZyHvg2JnW1uJwoJ2f7dZfFsRNJh1lZXTFTpcpkLnf5
         Z7Rlbv0f8mrEnjDmI9BL8IhoFYTl5+ZltfdaUPXpHKhy7N90bLOsmg415qxS24RhLNyP
         /RJz01Tvl62Uh60fJBtE1yeUgXJ/RQcGew9lJpaVnljM9VybIa9gDq2JIaJGEri9G0vl
         6pKrqfMwIq8xsjAXnBydR9PKxD3MPn5S2LQd5ZYg5cmkn59AqAUi0DmEDUY3BzH4lIMC
         8rDA==
X-Forwarded-Encrypted: i=1; AL+hErG2oFoOjK1ppYMbTPfsol5T3DtxxOCEs+XcxpuqIC2YICGjbgtv5A3iRcuw9bf2BwulUpstwmhkBcKEwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdq7Wi+wvRfDdvVB02g/7E2jDqQNyGOygVx+3TuVx3oan9uwTy
	L9CVR+PIC4pvRt1BeoGZgY8byWfdnWQ/2Cm97aihPtnuwgMl9aI2Osx3PfjeEByjCY4=
X-Gm-Gg: AZFdTZf6x88Kd2KI1oGoOIESOeelLOORX9qed8A5NLJIn/bJkKXE88vAN40WqN/mwL8
	bHUYwRz4avG/xiW73sp1OOC7nHboTUphfEtTBrEpxBPA27zz8gQC4LrlHYMD7933OZ/zM/qIyyB
	quF8E9ipBhav/WG1JwvK1ikHqMh4Ph3+WfA7n5yBHb5FSHutSBs+oxx5IcOEn23FqfPk5ot3uQn
	isDBlHvAhJmDdMfKaM77WI5uco0ufYf9rJMLNg9B4HsbqgwX96nyhgIcGYdfmZgYs7fDparZn4v
	IENk8nbSleM/uTJoQAPYvfvUOxZEviGcfvwhctsuStlhL9yWB0ktrzUFz8y9ai3C/3ltL0HNCpL
	rf+nOVep3jEPP2emZ/5maFRc73rbf/QsKM3aJe3SAl+ihD33t2jeYLATUtCLylSiN/Iv4CUoF8a
	pWS+zt/Yy3zsRsPm4cooVPML/ysMCMIzJoO79n3gR+cBO8Zl46TvJOB9n32uKfRBfgKK2ANzCB0
	2zucVqdaW1BvukcMpy1jPdVf83i4lf3xKnq6EzdJNdSEuBHXzOajRYWxbloKm/fz4oAYkopVncA
	L0Z8hOpBVJRKfQrBbHI/GtVupPKiBIv2Z6B5xtOXf5mfTrICKbpx8M8noEoGsj6EZTiLC5KRvEx
	Q0sfM/ZRM699MhTcy/ELydPlJZW4Yo8sObNH67YYQmnIjoyultoK+C+x152HdpX8PTvY0jFNwJa
	lw2IXVlGU=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr108185095e9.6.1798028906237;
        Wed, 23 Dec 2026 04:28:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm22511864a91.6.2026.12.23.04.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:25 -0800 (PST)
Message-ID: <04d97fa1-af3e-4be3-9f1a-b5b1cc07cf96@clyso.com>
Date: Wed, 23 Dec 2026 13:28:21 +0100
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
Subject: Re: [PATCH v3 1/3] libceph: cancel linger on ceph_osdc_unwatch()
 allocation failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> If ceph_osdc_alloc_request() or ceph_osdc_alloc_messages() fails in
> ceph_osdc_unwatch(), the function returns early without calling
> linger_cancel() or linger_put().  The sole caller,
> __rbd_unregister_watch(), clears rbd_dev->watch_handle unconditionally,
> leaving the linger request registered and leaking the caller's
> reference.  If another mapping keeps the ceph_client alive, a queued or
> incoming watch notification can still invoke rbd_watch_cb() after
> rbd_device has been freed.
> 
> Cancel the linger locally and drop the caller's reference on both
> allocation failure paths, while keeping the existing cancellation before
> wait_request_timeout() so a timeout does not drop the reference twice.
> 
> Fixes: 922dab613417 ("libceph, rbd: ceph_osd_linger_request, watch/notify v2")
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

