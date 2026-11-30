Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004508;
	b=H6iPx4Ut+Vz7TKgqfCMyThNMmPBiXtGgKeQwdFlYh/mS9VM0KzHb7+Kv2AGCkqYMbAtA
	 LT0hHqvnKK2urqdt2XkDd2Uq03Jv88QMYJfV8wp4ZQYVozpTPhwE7vP3yYln+dtvC5FOz
	 Zexm+60PkGM9H7nQ66SxdP75VbpVgXLZgUpvPlw9fbvZa7FfqzO3W2JMyrueZTZOJwB2P
	 6WIM6yUi7ZsvFdfgpuIdb8uCw5Ttv9VcoM3VBmqh3RHh/9fB7Dh2hUlTYF+D6UBYE02m4
	 3QZWGspexl3Z0LhCRlrV2xEKZ1x/QMylQFZmgvMJU3peZMsny9SoG05VzPtgvKyGtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004508;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IhQT3tJbIQ3ZQXwRa5NdVKLnaWeciwzR5t3a1ygrFK4=;
	b=sVKnNXDL4c+2mHcowwRvKzU9Uyxc4dnSPoIwFfbC0TQIRn6bWNp0WeHo4fm4+0t+jhnZ
	 l7Tr4Fi/bbJTjGjQGbjNCUbB/JVNpNfyTDWs+ToD1yKkqfo1ipoKk0CgoPJuYutPHBxAt
	 5JAPEaQtMCQR/yEqNVb+geUHGrTx6/UTQKA61qPPG8Na7TadBJPUI0KoYNjoqwXa+fYpR
	 B3S9GwSJ+P8PAetjsd2mDYjMB9yJLUoo9ilwEZPbgaWVoXLa3fRnXkFT1f7K5VfvDmqHx
	 xFNQd28PWHTvLahytXMt+GpwDHzox/pX+pmiIFZuE5pm2t9HwbGhNJIyKqNl4K4J9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sfcSC17y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB790606A325;
	Mon, 30 Nov 2026 02:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sfcSC17y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A261C1F008A0;
	Mon, 30 Nov 2026 02:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796004508;
	bh=IhQT3tJbIQ3ZQXwRa5NdVKLnaWeciwzR5t3a1ygrFK4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sfcSC17yZViU+RKYOkal3tpdam44cfcAQMskHIdpp/kPCnOnfYjtGa9IpjbmXCVB0
	 4N6QhQA40VaRwlAdh9kZO2jACsbyrjlXWREy34UMfCVnCeUygJUQseBDWTPmR0vXjR
	 GiKKE+i59otGpyDY305+m5py7ZGzK3rAXmRkDAZc=
Date: Sun, 29 Nov 2026 18:08:27 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, Christoph
 Hellwig <hch@lst.de>, "Martin K . Petersen" <martin.petersen@oracle.com>,
 syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com,
 stable@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, Ming Lei
 <ming.lei@redhat.com>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH] sbitmap: Clear alloc_hint and ws pointers after freeing
Message-Id: <20261129180827.a548d567fb9a70a07e59e5fb@linux-foundation.org>
In-Reply-To: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
References: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 29 Nov 2026 16:41:36 -0800 Bart Van Assche <bvanassche@acm.org> wrote:

> Clear sb->alloc_hint after calling free_percpu() in both
> sbitmap_init_node() and sbitmap_free(), initialize sb->map and
> sb->alloc_hint to NULL up front in sbitmap_init_node(), and clear
> sbq->ws after calling kfree() in sbitmap_queue_free().
> 
> In sbitmap_init_node(), when kvzalloc_node() fails to allocate sb->map
> after init_alloc_hint() succeeds, the error path calls
> free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.
> Similarly, sbitmap_free() clears sb->map but leaves sb->alloc_hint
> pointing to freed per-CPU memory, and sbitmap_queue_free() leaves
> sbq->ws dangling.
> 
> If a caller unconditionally calls sbitmap_free() during error cleanup
> after a failed sbitmap_init_node() -- as scsi_device_dev_release() does
> for sdev->budget_map when scsi_alloc_sdev() cleans up via
> __scsi_remove_device() -- free_percpu() runs a second time on the
> already-freed per-CPU allocation, triggering the WARN_ON_ONCE(1) in
> free_percpu() or corrupting a reallocated per-CPU slot.
> 
> Reset these pointers to NULL after freeing them and initialize both
> sb->map and sb->alloc_hint to NULL before the early depth == 0 and
> init_alloc_hint() returns in sbitmap_init_node() so that sbitmap_free()
> and sbitmap_queue_free() remain safe to invoke after failed
> initialization or repeated cleanup.

lgtm, thanks.

> Reported-by: syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=01c4f5314d8c18f22177

sysbot used fault-injection to hit this.  scsi is using GFP_NOIO so
real-life failures are pretty unlikely.

> Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> ---
>  include/linux/sbitmap.h |  2 ++
>  lib/sbitmap.c           | 15 ++++++---------

More a Jens thing than an akpm thing.

Reviewed-by: Andrew Morton <akpm@linux-foundation.org>

