Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648313;
	b=e2YrG2krS/XQ36OO2XlYWntNvUyyHwOW7ZXAG11M/D8U13k67E29U9V6oRa3Z616whnO
	 Jsm+SueaGsYw0wOsh64uoKO7sTAs9TuX3zQIjY4K+LYlUg/Hho9n9wAFEOHetLj8oIVIE
	 qEy8fGaGQDcFL4iCg5/ZEuQKtlpXsteIhe7EmOwgl+3yOTtyA9i56yO6mTYi0GW7dfaVO
	 2NaUsmcSifbsKIXdEYfRQI3fTMDlKDIBcYTUEjZmcqptZTL5ZMl1KQ934zSpBMu5WLrgo
	 1DU/mJSpqbYlDOYeSmEVCuRrosSXazQL/M2X5q4IYuAWoeTkqfVW44dtJRZXcx8v29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
	b=KYjrQdVyxTOOLlKW3JmwQVwmbrn6PG92VZNazoEIVrM+WStFzavyGnW5c2ok0InVUn4P
	 LLg+Exi4ls9jv/3rbAes1X05S2Ba9t4+g8CGxEoOtU00fbrgHoGTwoV5sM71bJZh6H6I7
	 HdixMd9BFFp9yDBf+WyW6Hd6oNN9wcH4k24bWYVEkofZyuGxe/P0NZBpoAqJSF2Q/lWWQ
	 oVi7JSnLEFCFgYm12x+EWVvV1jW/INGaW5YsscEtgJFCxrsv80DwxiSga2nmaQScvCjPu
	 utW44FqkUTKTKbIQRO54Ho4CRY7FDBVcOPJSm+voquFV96YY45LhvlXj1FbBhavxmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ChB886Ip;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6AD606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 16:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ChB886Ip
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso45668415e9.2
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 08:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648311; x=1799253111; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
        b=ChB886Ipr3hDRZY1twvdpa13SKe4ubue6ZoAJ4FZI4/VAtmVqxIh9WoD51pQjn1oil
         nfrTXqF19af3TrECqWATxCzdTFSdREhObOlKOt353xcNP3cLhozVh4Kciq6qPgIs1gwa
         0X3NtXeZ5Yulkye6RKRkT4vB9b4Dgh5Yi4cg2KlhzkY3W5Ugzi6OCU2q301FBmoT6qZI
         5GUaxwVDDKsTzFLs0FMe5cMhAMHXHnARe4xDJrwd713soWC6+Lv9p2VfXcwYKv5fD+qu
         sMWn9v9xBeCOjDjzV3nNwxHu08mDGKEqlVePW+C2lYemDtRZyOxLveMiwctRRuLIO4HD
         rzIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648311; x=1799253111;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBHrvQ70ZYYAWnwxLSAdqRh++vXSASyDiYfhSp0zzjg=;
        b=S2WvvjKamr01SlGFpwhh83HNH8pQh/lDUUigO4eBLXhsHfcUFOlAM0bYn3JwI0tFL3
         8tswPT3h0aSExDx2bz3NsYNMpJ/52JwOIduLyOF0/6/HA/4VQwC9g6fh/0EwRaaAbfe3
         8OIYRLp/vpWwp5qEOarjxAWcfQbhgWKbGK01/h+9FrgDfVixi+4lhenPF4h/ElKltmX9
         2Su1T2thyE5VD+5BLSzmA1zKqPzQQTQLUv+2EP/3KTzbpeAYBSGcB6HcJaNCrDsgBpmT
         8sARY5tQKcYTcPa6oqB4+60ymXhWjP0VGkCRPl7/MFzLSb9BCqpPIi96beGeKQeL7zIx
         Ml7Q==
X-Forwarded-Encrypted: i=1; AL+hErEL9bz3dbVf/x237m3LgKK5/AozrHQ2iAFKji2CFWxHxNzB/wDU1nuI/K6z5xwJcxjPZnjWGHM138zwrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uERXKM/fDR8HVCnQNl6nmIkbE/4O3JEzYXwoI1MBqH8uRbkO7Kl
	Wl2qTiv4rg9tl+D+lQtzBHgNXbRM6g1syLyoL9dZGRmMSBQEzsWlN4uXthM/2tQjoOg=
X-Gm-Gg: AZFdTZdZFaB2Flg+kg9lPu3DQPVXugJp58TdrW2wZv7PWdub2Y4eEyIBMsEMv2Pd3X2
	AkHCMNSMZdwdP6e21ecT5xSLHCX6a/xV07VlK4gsSrrdTujOvs6hNSv4kt4PsHed1iRqjkNWe6g
	HeCTG4kVS67pas9x9BGs6MkKGQX+Py4dqgCzUsMUUbt3/zY5ixNFwvBxm8A0rnmPqxKweq2XY1u
	Su03IBUKYZYVZuh1Zjhy7czEe0zvnPklo2w0Y0xnAWoXMJGuNXajUhi09oBbLl9XV87vc3Z6pnx
	xrAWu1SofxRE8kmOJLfNs7T7Xq/fNlvXzaY5HYlxmrIdW58apkhBN84F6q34s5TlRW6p8fLVYKt
	aImGmIRNwmfOPUvrW/Mezci0kvAsWIbKQENsxkenkj7ficjwqaryZQzmrZ/5FaJ3E+gP4yAivRG
	o+pkr7dc1wWHz+qUAafPlKxeG6TASIl2vI3EZxz6rCpOOMpqkjEEqGD6+hfjnIbOlQ9FUUEW72R
	JV23fb1EpmTamQZ1kx0CQAust1/ZwEu+e/BMbmxtkojx7aHZ8ydlnyEJBOcMp1nyw1vmu8vye70
	XpCS+cxXp9y37z53OnRnxQdYlVYeh3WXh4X+XhwpXL4oaO+KvQ1PqIeKxijq4RZfzrjQUiD5Rjo
	MI857k+9mbtwMb0OvjQ==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr450155475e9.12.1798648311040;
        Wed, 30 Dec 2026 08:31:51 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm41207956f8f.3.2026.12.30.08.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:50 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 17:31:49 +0100
Message-Id: <DNY7M2FXKAER.3I5Y2JZBNVFC9@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
Subject: Re: [PATCH] drbd: do not sleep under RCU or touch a detached disk
 after fencing
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Sasha Levin" <sashal@kernel.org>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261219235042.3708186-1-sashal@kernel.org>
In-Reply-To: <20261219235042.3708186-1-sashal@kernel.org>

On Sun Dec 20, 2026 at 12:50 AM CET, Sasha Levin wrote:
> When the fence-peer handler outdates the peer while I/O is frozen,
> w_after_conn_state_ch() creates a new current UUID for each volume marked
> NEW_CUR_UUID inside rcu_read_lock(). drbd_uuid_new_current() writes the
> metadata synchronously in drbd_md_sync(), so the worker can sleep in an
> RCU read-side critical section during a fenced failover:
>
>   BUG: sleeping function called from invalid context at drivers/block/drb=
d/drbd_actlog.c:88
>   RCU nest depth: 1, expected: 0
>    #0: (rcu_read_lock){....}-{1:3}, at: w_after_conn_state_ch+0x275/0x520
>    drbd_md_get_buffer+0x40/0x310
>    drbd_md_sync+0xa4/0x1b0
>    w_after_conn_state_ch+0x370/0x520
>    drbd_worker+0x6a1/0x1380
>
> followed by the "Voluntary context switch within RCU read-side critical
> section!" warning. The loop also holds no local disk reference, so a disk
> detached while the handler runs can make drbd_uuid_new_current()
> dereference a NULL device->ldev, killing the worker with I/O frozen.
>
> Drop the RCU lock around the call while holding a device reference, as
> conn_md_sync() does, and take a local disk reference, accepting a disk
> that attach has already installed. If there is no disk, change the
> exposed data UUID instead, as resume-io does for a Diskless device, so
> that a later connect or attach refuses the old data generation.
>
> Found with slockdep.
>
> Fixes: 43a5182cccae ("drbd: Delayed creation of current-UUID")
> Fixes: 695d08fa94ce ("drbd: rcu_read_[un]lock() for all idr accesses that=
 do not sleep")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Looks correct, thanks.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
