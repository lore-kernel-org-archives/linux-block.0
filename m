Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924108;
	b=wkDs1TkYRi16OzmhGwJ4BV2gbVqQ5ZsvuPj4M8iaUfw7f2b4/sX9jwdwiqSmdSCwdzZN
	 aJ8nvU1R6NkZ2cZhJWizReOiGV4q1gWBZxQmlQlsG7zPBg31vfGuKlSJzdSkwxHLBjxyf
	 8gRbPhwC7Qj7uvvSTPrkOK7+TEKVuMWyZgArKVe1awO2TTmJkaT5w8mSjZpkcN2gwlgCT
	 YM7CDRO0x+IslB48oN25xa+Ic166KaGjqbFdIEqiwSoeem6HXv5OXTHYV5jvTGKw2oZGo
	 Jf/czhC/a7J8c2+PJ+pefQ2KNfzdPYI+A9gKTZkLIgZXdY4MPTZ6TXd85oewID9m7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oSJWvBpnegIamyJCXzplXaDlnbi9WIq91uxIXGHKxKk=;
	b=qOGmHvs9Yi99WqpZi5d5iSw5GmnWxcePZXJ5TVssnKI1PC/7JyfnQ2BAsDlXOqmtWynW
	 OeQU4NlAJ32kH4Zw2NeP4ka/05Qv04prLkttgZ1ghJ/byZYQfESn/3PuCbPv5KV79dlCS
	 ddBMg674oljs0t5aqZ3yL9d+uegs2vxkS4nkHM2MHOzyvBJL72dcxpl5AXeqN/g8BG+Es
	 VcIscnaAr3app+olayuxRGmyeq1mgHH6Ca5PYrpWCvk/49XqWb3njlGOYYkXgJ5IewoFE
	 Xoh5QfMWlEcvflJCdWfEwsqWSe0YFfQNW6Kn+YZYpdRmP1qhIzhrqh4pEJsYQzEgYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vWwtwbHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FAD606A31A;
	Thu, 10 Dec 2026 17:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vWwtwbHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC411F0092B;
	Thu, 10 Dec 2026 17:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796924107;
	bh=oSJWvBpnegIamyJCXzplXaDlnbi9WIq91uxIXGHKxKk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=vWwtwbHyD8i1oy4uWXAtcKIZmcVgTmhpZ8sWHPNiAYXIQzHvtNWRjNbFryyiSXGO1
	 EdbgpP6VUK95L2ytXzLkgNrtK/kGhrufPUEcT/swq4RLy3YGoDsvyKvwjlI4gNu9TJ
	 4lpkgtX3g8pwOWnquEgBmGD2ghrP7OB4sKSSfQ3M=
Date: Thu, 10 Dec 2026 09:35:06 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: =?ISO-8859-1?Q?Bj=F6rn_B=E4rtschi?= <linuxsatellite@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jason Xing <kerneljasonxing@gmail.com>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] relay: set buf->cpu before relay_open_buf() can fail
Message-Id: <20261210093506.37a6681293c713a95ab92ad2@linux-foundation.org>
In-Reply-To: <20261209.relay-buf-cpu-v1@kernel-lab>
References: <20261209.relay-buf-cpu-v1@kernel-lab>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Wed,  9 Dec 2026 21:45:46 +0100 Bj=F6rn B=E4rtschi <linuxsatellite@gmail=
.com> wrote:

> relay_open_buf() only sets buf->cpu once the buffer file has been
> created. If creating the file fails, the error path calls
> relay_destroy_buf(), which clears chan->buf[buf->cpu] - with buf->cpu
> still 0 from the zeroed allocation. When this happens for CPU 1 or later
> during relay_open(), it wipes the pointer to the CPU 0 buffer that was
> already set up. The free_bufs loop in relay_open() then skips CPU 0, so
> that buffer and its file are leaked.
>=20
> For blktrace this leaves debugfs block/<disk>/trace0 behind after a
> failed BLKTRACESETUP, and every later setup on that disk fails with -EIO
> because "trace0" already exists, until reboot.
>=20
> The same error path is reached from relay_prepare_cpu() when a CPU comes
> online. There it clears the CPU 0 slot of a channel that is in use, and
> the next relay_reserve() on CPU 0 dereferences NULL. With blktrace set up
> while CPU 1 was offline, a failed allocation while onlining CPU 1 followed
> by BLKTRACESTART crashes in relay_blktrace_event():
>=20
>   KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>   RIP: 0010:relay_blktrace_event+0x153/0xc50
>   Call Trace:
>    trace_note
>    blk_trace_startstop
>    blk_trace_ioctl
>=20
> Set buf->cpu right after the buffer is allocated, so the error path only
> clears the slot of the CPU being set up, which is still empty.

Looks good, thanks.  It's almost root-only:

: systemd's 70-uaccess.rules tags block devices with ID_CDROM=3D1 and their
: SCSI generic nodes with uaccess, so the user logged in at the console
: can open /dev/sr0 or its /dev/sg node and call BLKTRACESETUP.

Plus it needs a small allocation to fail.  So I'd say that adding
cc:stable is hard to justify.

> Fixes: 23c887522e91 ("[PATCH] Relay: add CPU hotplug support")

I'll switch this to

Fixes: 20d8b67c06fa ("relay: add buffer-only channels; useful for early log=
ging"
)

