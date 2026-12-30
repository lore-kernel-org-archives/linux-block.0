Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648893;
	b=EQUH7y2eV8wldV6vN2n6JDcUi+QdKbnW/U+2r5EigXlrRv/RqdCICSOqMi12HhlBt8u5
	 Ag0nehnzfIaHX7qN256gqeXG2HhgRwrg1cnOmbTLzzu+M2OoXuAZ2zuIaXLixe346u/0/
	 ajR/AgFEFBeEJPXKjo6QwkgdBoWFjrY9AkTJnBwW7p+ZMnUB0hvQ6YnxRL6kQNqTsqt9H
	 QetCl2b9aNh2FVVAQcB/GlxIzy5ty7srLywPxEqV4teUZs0lLQnpkpIU1HssfHRl22jMX
	 0ohct1A4reNqecJ0nEQmROLWcqq9zA4NEuTjlBM2IdglIFFc+4mUiJEhwwtqPs6YzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
	b=3rD9vfHyByosd16qXpRBKD5vOqY37KQNI03xomn7vFMJqIbQvBou3oNqusayms8rLBmL
	 MDLz4zDQKGkm4I6ll15edYzg/IvmbsXDXYV0hqjjXzuORJHhOEOLJA6c4S1JkO+SgGJIJ
	 9oWaes2v6MNot/ndwYxXuXJ3Ukz+VkSsTEYOwa4pwZyeQRGAHtacec7Bnd0w97I6ryDxz
	 w9xfBdpIokbPcRTIwtcTuIA3mfOCAsnNVGnSoC8ffHQx2ukmI+jH32/kvnl1kym/lXERK
	 WlKTm/Cwgsv43Xc2DarOkEnlXHdjP36aJ1sKQQZ/X3uj0K4cCM2/G5NcXHIdxFJp/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SNHNUnZV;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375FA606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 16:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SNHNUnZV
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so4048165e9.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 08:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648890; x=1799253690; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
        b=SNHNUnZVFzGIM9oH8dEmS+mL6iC8Zz3YonCJaNfTnBD851+LK9a98MIy8P5tBGQIXl
         mS87I7rMgWYYM2FJQi+xYmtMT6E3jY3B1ZuLobUyqqGcuzftjTXYY+RB3kkyYNpQR4rX
         t+n76Ui6ggq43Kr1OUQQhQY8K4pYp+kDtz8eXwzkoRCHu5B5TNRwWH/w8bQOoHef/NPc
         HyyXblxVAlqOMbUYJDjiH+qrI/CXoosgYwaJFMHuN0anXHhrXA/4GsbZFXoFu1wTamjF
         A9VIzRJVnFF2WuqIpgwh/MjWb+UxLRJuHj7bdOz3ypZc6hza6/tOSmBFe9gQyfseMJlu
         dxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648890; x=1799253690;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
        b=R0nS7a61ZM5flmkXMRDhcrFsWA911F8+TXdYCr7F71oCfeNKGkHNv1SD8IYjx/AiY8
         1u2Jh80+5NNMhorAkOKc4OV/qYNFhcMSEg8ETJr8iP2dJXfvbYy2pGxs22fjtvulaCdP
         XYfwQ5d6NQK8Rzs5xcCJgq2Pbs3fSPQ2wd7fuNDBOJBnFXBVoQsTzhfl9X7Jh2PuRJY5
         9HIe0M3qaz1FNEf+xWqMb/iTIvSTmcXkVeHqrTNS9lyto2PD+HnWdF9Y/FO2OexM1qIx
         LC8/hL7+DMpu0eyvFcD8IOc9ycRLj6vuIYd4P3Khx/6zunFSDQgiX3bezFD6wieX+Am0
         E8Wg==
X-Forwarded-Encrypted: i=1; AL+hErE3LymsrMJfNm2IU3I17sB7zLq3Mp0Cjhx+XkEb3GfIaN7I6Cywd6R1wUOmixwhPRQAunqKovfGoQZUfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHc8CRVmfLnpKgXh2KaACOAT6m2R+3De0gMVxe9I5lDykQKTATL
	eyQoiuoZEzVKK+IQxpnzo8qeX0YpvPSem/bXrL54fkF4ug0U7HWd/kBol0Rg71gEGEQAghQAVR+
	zfe2GpCw=
X-Gm-Gg: AZFdTZcnTiymp7s58hRYbWeGEr2JD2XmjAeznCopazaiaHQQA+kRFyuPU8aGB+Uyq6E
	/A3/1nEbIx4+knbODC123Yh7DRp8BQnw6w6FIQWUnZ02kHgAzYrQ4azqopbJS+GkoDOzH111szX
	pxxH+Q0Ohl5kXgOlFMd5RTiJ3NxW0cRXu0P6ltm4VPo5pVf6kFwinGZvgTKWHGmkc7YKeyfvu0H
	XzrugDLEHxBAR3rqZZLCB13fHc4wXuzohrQxTgf5qDn5IDCr/4lclxDKPN2Xf3mn1WDmhTEVnPu
	+lLJBKRSOEH47jbdA2Q9hSlUDgRGHtOL0yYP9Z28MKYvcgzukDRJbiIPtj12iADHdoT+6gm64hP
	oBxA4OCsi6aF9W+c/qxTiB7q0DrTwJFskgf30IaVQ6XAvMsAwroHZfM1kHrLP/PoBci5kbdL24A
	J/8t4C0vfXvfUA3LytvvPlP6rbd63N3rIkMX2S3YDc8idTfcijHfIxUrsfKIuFaaYuFQP/Se4P9
	sxomlLytATbhOjfwAXMvOgVykBEnRBwG9DArxMChuFT4cnNgmV37iyLqfuBzVpZW1RbLnHN782t
	pgAYSsyoOcqxLPFbaEt8XEmbxFAITfj400iGrvlzFpgjPJck/RZrJwq4vKGUPex9/3HA6J1hXnD
	y0AGQFBX1SWFWlHOPDDk+N3rUokal4Qnq3/EqqNwr
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr438344045e9.7.1798648890325;
        Wed, 30 Dec 2026 08:41:30 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm747807835e9.11.2026.12.30.08.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:41:29 -0800 (PST)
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
Date: Wed, 30 Dec 2026 17:41:29 +0100
Message-Id: <DNY7TGMBH0LI.268PFI62GHDOT@linbit.com>
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Syh-Xiong" <1850029304@qq.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
X-Mailer: aerc 0.22.0
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
In-Reply-To: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>

On Tue Dec 22, 2026 at 3:57 AM CET, Syh-Xiong wrote:
> maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
> reads on_congestion, then drops the RCU read lock before continuing.
> The remaining net_conf fields, cong_fill and cong_extents, are
> dereferenced later, after get_ldev_if_state(), while nc is no longer
> protected by RCU.
>
> Configuration updates (drbd_nl_chg_net_opts_doit(),
> drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
> w_after_conn_state_ch()) replace connection->net_conf with
> rcu_assign_pointer() and free the old object after the RCU grace period
> (kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
> maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
> complete and the old net_conf may be reclaimed before it is used again,
> resulting in a slab-use-after-free.  Even without reclamation, the
> congestion decision can mix fields from different net_conf versions.
>
> There is also a check-then-use TOCTOU window: the congestion policy
> checked via on_congestion, the thresholds used for the decision, and
> the resulting state transition are not serialized against net_conf
> replacement.  A concurrent configuration update can disable the
> configured policy (for example, switching on_congestion to OC_BLOCK)
> or change the thresholds after maybe_pull_ahead() has checked them,
> yet the stale snapshot is still used to call start_new_tl_epoch() and
> _drbd_set_state(C_AHEAD/C_DISCONNECTING).
>
> Fix both issues:
>
> - Snapshot on_congestion, cong_fill and cong_extents while still inside
>   the RCU read-side critical section and use only those local copies
>   afterwards.  This prevents any dereference of nc after
>   rcu_read_unlock() and keeps all decision inputs consistent with a
>   single net_conf version.
>
> - Replace connection->net_conf under connection->resource->req_lock at
>   all net_conf update sites.  maybe_pull_ahead() is called with req_lock
>   held and keeps it until _drbd_set_state() has completed, so the
>   configuration cannot change between the check and the action: a
>   concurrent update either happens before this call sees the pointer or
>   waits until the state transition is finished.  This closes the
>   check-then-use window and makes the policy decision and state change
>   atomic with respect to configuration updates.
>
> The new lock order is existing mutexes -> req_lock; no code path takes
> conf_update or data.mutex while holding req_lock.
>
> Fixes: 607f25e56ee0 ("drbd: fix drbd epoch write count for ahead/behind m=
ode")
>
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Thanks for the patch. I don't think the use-after-free can actually
happen, though: maybe_pull_ahead() is called with req_lock held via
spin_lock_irq(). Since v5.0, a region with interrupts disabled is also
an RCU read-side critical section, and on PREEMPT_RT the spinlock itself
takes rcu_read_lock(). So the grace period cannot complete while nc is
still in use.

The fields also cannot come from different versions, since nc is only
loaded once and these fields are never modified in place. And a
configuration change right after the check is equivalent to the write
having been submitted slightly earlier, so I don't see what taking
req_lock at the update sites gains us.
