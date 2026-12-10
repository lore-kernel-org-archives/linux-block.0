Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907775;
	b=PlbhV+Mm+egJ+pKNXUVZ3l+p0F+bKmj7JakXepolfvrVt5czG+gxmqD4GFVaRfwp1Nz2
	 k3MMGCRExo3r1lg+CLdEypmj8u6EW1MLzMDH4UoICrbJeQjcJRDIxh1V/bmuNLiGnb+r/
	 KdxGKovhNKSe09Db/DTFpKCVENHNYJ6ne95yIsAbIATul2t3QxFMeuy4guaappfHdKNBj
	 QmdvLS/7huT7WyOYy7gS0qeDGhHLQU4oecSQaPrfLhcIoJgXfdQpw+hh87dcAUDN2pykY
	 FvrvVLw6clAHEocBWqoww4q3Y3MCiOXOJB58B0ykI1kEBQ246X4Rd9TEakwC97jTTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=YYIkUefn7ycP+KBH1jHMUMKBhtnpBlLEcnB5gtrt0Q0=;
	b=In+jCtvnyzBDzUNZV5jNGYVJofYbKmmI/CLhwTZ2X2chaKknAkvd51vZPem6+rIcHPFy
	 ug/9vyGB87CMZT6Sr8JjHubUJzNOpZ6ZUa6VUFt9M2QTtYBxhR+qqEQN3lKELTiSZpH7y
	 r2zYpuXKD5dyzceDbjzB5L2vPQhCH3Dq/2cAoy6BvSMqcnz7h9ymQcvwl6QvnivxuTNQe
	 jyhF4Qb2Qky8ZQ1fSc3lIDL2Aoi+CAklTU16ocMZLko6MbxyoiiDCk8bIor+iHYcnq1fB
	 cvwcS2Yu080gcN2qyON6+29zBxIWkWyfYZ+RGcu7SynsNcSi1be5mHOWA7PRA1XamaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hEkQhfk/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03466606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 13:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03466606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEkQhfk/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YYIkUefn7ycP+KBH1jHMUMKBhtnpBlLEcnB5gtrt0Q0=;
	b=hEkQhfk/iC+Oe5jOmET3xlL7Fmg10p5SznSNa3K4ECIZCD/10KD8NFOVA3BH99fAzx5BXc
	nZgVJPym2C348pC9ojF7XQrpEEGYVIy8Bnl6rWESi1N1cipgz01TI7VxUekjOtmHv4+hRb
	AZAFAvMGsWYXC7LmmB8GdeSlhlIrcH4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-523-X-J4JX4zNWyrsHYtrRIdzg-1; Thu,
 10 Dec 2026 13:02:49 +0000
X-MC-Unique: X-J4JX4zNWyrsHYtrRIdzg-1
X-Mimecast-MFC-AGG-ID: X-J4JX4zNWyrsHYtrRIdzg_1796907768
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 672781889CA2;
	Thu, 10 Dec 2026 13:02:47 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 502D6C08;
	Thu, 10 Dec 2026 13:02:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 08:02:44 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device reset
Message-ID: <20261210130244.GA265824@shajnocz.csb>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Thu, Dec 10, 2026 at 02:32:39AM -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> Write the mode from the queue limits back to the device before the queue
> is restarted.
> 
> Found by code review. Tested in QEMU with s2idle and function reset:
> before, a write and fsync() after resume reached a writeback device with
> no flush; after, the device is in the mode set through cache_type.
> 
> Fixes: cd5d503862b0 ("virtio-blk: allow toggling host cache between writeback and writethrough")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> Tested on arm64 (TCG) only. Hibernation was not tested.
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/block/virtio_blk.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

