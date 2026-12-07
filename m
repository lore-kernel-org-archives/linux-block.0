Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673507;
	b=fRryUocNM4vqoElO2LCfiwuG/vX8yz5A/AMoq+PDwegrqjQNQ8oVpp95cWhb4RmS7EN5
	 gw2syU0pPAcaoyWo703MM337p+tBIA+RidFReh0gi8WfLSlS5Zrd3FBkyfqtl7SxZJ03m
	 tc+rUz11dMItqRgxVHsNT28TeGo2B0Q5tgVjj4F4QA8KW0w/z8qWgny6cEyH+leTZx66k
	 u8c5gPi/9IaJOV/6Ol5EW1Tjz7a0VqeVkOnSTnRxp8Drvt6V/9ATbtSX9p9+GFE4d6Hfb
	 JInADdg7kGa9IfuKPGRTsLweQKlF3kqeNkmvEfOtahm9YcH0LUjaeJUKIMhmWvZocXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673507;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=xHCxF91BvGQpXN2sdB1vKFBMmq7O9kSZYA/hrBpKM5Y=;
	b=CvBtVj2FjtHl5ETmeijLv5tFG1BxJnjMSjtuBlQV275/CTqhMTREwl1imBAPFVfQ8piS
	 Swk9N7WpeqSZiNovgUzM6i6OXyVqhTGizw40chzTuRM1oYXc+QOd5fnIwuOAwtpHEcoWV
	 AJjmnuJvPTvKg5GkHat/NB1IlS5N5hlLwhDVkI4zHJRoGnIR7pv8ydjvCGvkryfXkOGXV
	 OG/xP14veIQx7wDyqIDiJMR6EB6NYRc0TGIB+R4ilgEtWa9VTpXMqnd+EjPKo2EJCvE8o
	 SBJRO5WYz8lqoP3bKvQcv+Ouq0hM8WD5ion1PFRULJdQosYmGoHA13w0uPyrSh0VTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BSvGJq9m;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F960606A31C
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 19:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F960606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BSvGJq9m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796673506;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHCxF91BvGQpXN2sdB1vKFBMmq7O9kSZYA/hrBpKM5Y=;
	b=BSvGJq9m5WBQR+Yr+aPcRR/t7MOJI1AbYon7ukkdIx/vt4TM5O+2Jvky1DB3P5H0IqbVdr
	Mwy2nueUhPOCUIa4w86GB8sijAnZJwmpWs75QQA8yyNtZwqfhr7xLgVkjVn4Jyl4LA8ETL
	OGN1Ld85TCG7zh6hni+dhLVW12bTbds=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-304-APTdCm-BML6n-YgG6pOiVw-1; Mon,
 7 Dec 2026 19:58:21 +0000
X-MC-Unique: APTdCm-BML6n-YgG6pOiVw-1
X-Mimecast-MFC-AGG-ID: APTdCm-BML6n-YgG6pOiVw_1796673500
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 78BBA180539F;
	Mon,  7 Dec 2026 19:58:19 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D3C3B2EF;
	Mon,  7 Dec 2026 19:58:15 +0000 (UTC)
Date: Mon, 7 Dec 2026 20:58:13 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Alberto Faria <afaria@redhat.com>
Cc: linux-block@vger.kernel.org, virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>, Jens Axboe <axboe@kernel.dk>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Wang <jasowangio@gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
Message-ID: <axcP1YaWJJ-6UrjX@redhat.com>
References: <20261125083947.263216-1-afaria@redhat.com>
 <20261125083947.263216-2-afaria@redhat.com>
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
In-Reply-To: <20261125083947.263216-2-afaria@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Am 25.11.2026 um 09:39 hat Alberto Faria geschrieben:
> Add the new virtio-blk request FUA flag uapi definitions and
> corresponding virtio-blk support.
> 
> Signed-off-by: Alberto Faria <afaria@redhat.com>
> ---
>  drivers/block/virtio_blk.c      | 29 +++++++++++++++++++++++++++--
>  include/uapi/linux/virtio_blk.h | 13 +++++++++++--
>  2 files changed, 38 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb68..7ee2e6a6a591b 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -248,7 +248,10 @@ static blk_status_t virtblk_setup_cmd(struct virtio_device *vdev,
>  		return BLK_STS_NOTSUPP;
>  
>  	/* Set fields for all request types */
> -	vbr->out_hdr.ioprio = cpu_to_virtio32(vdev, req_get_ioprio(req));
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS))
> +		vbr->out_hdr.flags = 0;
> +	else
> +		vbr->out_hdr.ioprio = cpu_to_virtio32(vdev, req_get_ioprio(req));
>  
>  	switch (req_op(req)) {
>  	case REQ_OP_READ:
> @@ -258,6 +261,11 @@ static blk_status_t virtblk_setup_cmd(struct virtio_device *vdev,
>  	case REQ_OP_WRITE:
>  		type = VIRTIO_BLK_T_OUT;
>  		sector = blk_rq_pos(req);
> +		if ((req->cmd_flags & REQ_FUA) &&
> +		    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> +		    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA))

These two conditions repeat a few times. If you have to respin for some
other reason, maybe worth having a virtblk_has_fua(vdev).

> +			vbr->out_hdr.flags |= cpu_to_virtio32(vdev,
> +				BIT(VIRTIO_BLK_REQ_FLAG_OUT_FUA));
>  		break;
>  	case REQ_OP_FLUSH:
>  		type = VIRTIO_BLK_T_FLUSH;
> @@ -1151,10 +1159,17 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
>  	virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce), i);
>  
>  	lim = queue_limits_start_update(disk->queue);
> +
>  	if (virtblk_get_cache_mode(vdev))
>  		lim.features |= BLK_FEAT_WRITE_CACHE;
>  	else
>  		lim.features &= ~BLK_FEAT_WRITE_CACHE;
> +
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> +	    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> +	    !(lim.features & BLK_FEAT_ZONED))
> +		lim.features |= BLK_FEAT_FUA;

I don't think it causes any practical problems, but in case someone else
knows that there is in fact one, I just want to point out that this code
can in theory result in the unusual configuration of advertising
BLK_FEAT_FUA, but not BLK_FEAT_WRITE_CACHE. The pattern in other drivers
I looked at suggests that they would make BLK_FEAT_FUA dependent on
virtblk_get_cache_mode(), too.

Both of my points shouldn't lead to incorrect behaviour, so:

Reviewed-by: Kevin Wolf <kwolf@redhat.com>

