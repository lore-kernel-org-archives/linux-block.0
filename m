Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526100;
	b=FxM7qhitLEFPq7O6kCiqjT3VQHXseq9oPOIqFGlGUn30H35P4ggucmlTBl6h8AK/WS4I
	 S7yweP5GahnoaEfOT/aq1sqPp4omb0SqfXVTT6S3o8JSc0ktZNPG/BLBZ2p3UpYe5tQAg
	 McVi0s1Hf3u87iwWjBEVz4mw9SrJt6mSX3ybw5gK5D0qYm3t9hv3g18cmHMtf8eLvN8zJ
	 wfxF+oityvSg3uQ54NNCh0Sf7xhXUuDZsr6jFa3uJVJWKgze1a0xbQSiNY/BAmUlqb6/7
	 WticVrDi4aSeJ7heYLkQqOfojkRExfS+O9iXK73ZwBRlOyeal93tyijwzdLl4Hm5R1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526100;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
	b=09UhUk6rrHHqBS6nt+boSdzpvvOPnJR3bm55HVo+lNFSj5Vl0u16JleCNW+Clmye5yyc
	 OrxVrdVJLuV9MfOuyJEdTtMvBIQR5VK8FtBaEMvND9+UP9af3wPVvq6oCt1X1WQ7CGqyz
	 F8gl2u3AnFJLJEeWKA2iVrYNhxtxMwYnrN+bg4jiomZijwbqsiq8huZhXclVGGRywAdTu
	 FVSA+Qn9lIclqEu0GvmysRqJo89oE10RWmRC84PA9F0ZAI/S6NLIF2oazOpdGePezKL7E
	 EYG0/Bq88zYpDz9eLibo71c/K4bgwGISf9XRQUP8rHvmAYntmwQR0IBVpyU6Oy/yWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="i/4HVrig";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q3U7XR2b;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CFC606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CFC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i/4HVrig;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q3U7XR2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797526098;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
	b=i/4HVrigoADRDlgyLEcvA2R5kzOHvlfsdViE8OxGMdxeQPmrJYiSwMcsz82Vd5MBuZ3ggB
	y76j5ZYl6L9uVVTGSIAvA0iOkIgilB2nw0p9r6rjTzqn/7t6WOHZu++AvV/aKsX+xoyubI
	zavJcKWMUsw0nOoKi5AAYTTC1I+5dWU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-42-_pOttct1NzmJpvIcE38Kaw-1; Thu, 17 Dec 2026 16:48:15 +0000
X-MC-Unique: _pOttct1NzmJpvIcE38Kaw-1
X-Mimecast-MFC-AGG-ID: _pOttct1NzmJpvIcE38Kaw_1797526094
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4eb13dbc60bso885136f8f.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797526094; x=1798130894; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
        b=q3U7XR2bEVWdmSzjZCDeIJYddQsCpltu/PS46UE88ULgoRd8+VpMqFqvQhjFQ5ljw1
         cenUN5OMo3WhHj9neavNvVdYf2HyJn69S/PoavxKn7jkDnigmSVahx2ITJQCC+bAWhva
         9ZyzZKfUyXG0cNC/JZqbSPwmvsN+QG2tuuQzZ8LNGoGxJ7KHEdCXooNu5xSaq7A6HDCa
         WtLLog+HnvZ2Zy3Z1TS1Ch7VciIh27eQtOeOiH01OF38kO4PVlkJT3olU+HjxWyLgRtD
         mYo/qJ0Pv9anWIPZiE5YYfPBJqRMHhDgHeXOMRuEpJsZOePSmXv/ObTVdN9shDw/SDHF
         OguA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526094; x=1798130894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
        b=ryqApdK9xrIdaSLx6drf4qbjfL5Mzhs4OkamKVhufvcTQskX7OYbKg+s9tOPObPWHK
         pwHPEVFaePV+pEyU5XreYy8XJ7j2RDqbRQcZehvcs29JERE94KWvSJmmIB5rDbh+uMCK
         XxQmYNGOfOZ0Go3i8qZhRbMCon9CAa//0FyinYzDWluNgDlnD4hUBaT87SkuT95/QFy1
         7qHU3ofM+wRPIXg4yfSDFJxUsDfo7sVJkQhPUMETBi5OBeCbKxrpmqd7nIS4larSIilu
         EUvqY3bAf9+1Fw3I4R5DyUFHyQGMrTW3+hQgiA24xDNzu3sfjK4FGyojUzqrUydXbEzA
         Z3Ew==
X-Forwarded-Encrypted: i=1; AL+hErG8gmPYYOw+lHJmkno7K/xM5ITTU64MVAivv5yPOBU95MDzd3fzPLL/kpa15AgHYz2CTGJTXbvzjrqiLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDRRibyQC51nxxhA5aOLNgF0xS4KmU+cyvAq3wh6bGIB8k/8j9
	b4Q5ZbIXvW/sCPEm9uxZa5Ivh4tIn1PpHAwxKD+udGgm0kJL/Dgou+xFede1Kxtmw3taAObFQck
	Q0Im/fuw+iaTYuAESevoSk9R3ahJxZ2olslS6yyfZEC0G8l8G8TcLq+pRI7vd6sB0ay9QkXxm
X-Gm-Gg: AZFdTZd9O9kUIQyEarGShjt0xGfIJwViEseq66zSn574X5zh3QjcXL8hWjfekr5ZgLa
	stjComjUWat+ijthEEsDQgqMsuSymbnm3e581IAL5eB9SL2Mcrie/1hOqcA1Ya/yj7XUUVNf+dV
	q80+hJLpFYEPDpKNQsM5vjKNFtl6o7lYB+phVHg0CtHJVN/qdMNgY5RcJ298dRd5QCyNtg7VNlN
	RZsw8wu0IvfSxVYcAoDrz8nYO7WX7SGjih0QfzXkTmWIrE8k2B8m6/TUhUJkV8uC6zgOn0ZAgAz
	Z6V5id0Z9EYulpKFRPPYZhffctY3yuduAjl1VRghJn8DcdRBVZsNTb8tOfbKoTOpFxz3FHB4dkr
	6ZDHQe3PoGY9RjOcHuT7ZIG0tyLucc0ZG+OPQZma3S7uR643vSp90
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr60358055e9.1.1797526094346;
        Thu, 17 Dec 2026 08:48:14 -0800 (PST)
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr60357775e9.1.1797526093849;
        Thu, 17 Dec 2026 08:48:13 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8418732f8f.34.2026.12.17.08.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:48:12 -0800 (PST)
Date: Thu, 17 Dec 2026 11:48:10 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Yuho Choi <oss.patchbox@gmail.com>, Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-ID: <20261217114742-mutt-send-email-mst@kernel.org>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
 <20261217163517.GC18287@shajnocz.csb>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217163517.GC18287@shajnocz.csb>

On Thu, Dec 17, 2026 at 11:35:17AM -0500, Stefan Hajnoczi wrote:
> On Tue, Dec 15, 2026 at 06:03:59PM +0000, Yuho Choi wrote:
> > init_vq() initializes each queue's lock and records its virtqueue only
> > after virtio_find_vqs() returns, but the virtqueues are live inside it,
> > and vblk->vqs comes from kmalloc. A device that sends a used
> > notification that early (the spec forbids it before DRIVER_OK) makes
> > virtblk_done() take an uninitialized spinlock and pass a garbage
> > pointer to virtqueue_get_buf().
> > 
> > Initialize the locks before finding the virtqueues, and let
> > virtblk_done() use the virtqueue it is given.
> > 
> > Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
> > Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> > ---
> > An LLM helped write and run this reproduction test.
> > 
> > Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
> > KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
> > change posts a used entry and raises the queue interrupt as soon as the
> > driver enables the queue. Without this patch the guest crashes in probe
> > (3/3 with one vCPU, and once more with two):
> > 
> >   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
> >   RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
> >   Call Trace:
> >    <IRQ>
> >    virtblk_done+0x199/0x2f0
> >    vring_interrupt+0x204/0x560
> >    ...
> >    vp_modern_find_vqs+0x7f/0xd0
> >    init_vq+0x425/0x8b0
> >    virtblk_probe+0x464/0x1eb0
> > 
> > Here the stale vq pointer happened to be NULL. With the patch, the
> > driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
> > the guest keeps running (3/3, and with two vCPUs). Without the QEMU
> > change, both kernels read the disk normally. A W=1 build of the file
> > shows no warnings.
> > 
> >  drivers/block/virtio_blk.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> This doesn't hurt as additional hardening or to avoid confusing LLMs
> that are looking for bugs, but note that the real fix is
> CONFIG_VIRTIO_HARDEN_NOTIFICATION. With that config option, used buffer
> notifications do not invoke vq callbacks until virtio_device_ready() has
> been called.
> 
> In an environment where this bug matters, build the kernel with
> CONFIG_VIRTIO_HARDEN_NOTIFICATION.

It is sadly broken.

> Michael: Is it time to make CONFIG_VIRTIO_HARDEN_NOTIFICATION the
> default again? Commit c346dae4f3fbc ("virtio: disable notification
> hardening by default") indicated that not all drivers use
> virtio_device_ready() correctly yet, but that was 4 years ago.

Wasn't the only issue.

> Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
