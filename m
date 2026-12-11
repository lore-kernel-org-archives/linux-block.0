Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000387;
	b=Vd6lBizWSJaXRuqsNsnbeg2UCxj/zIAPKwOEfSmriUxyajNSlJzTX994HUTRCCA6fgSR
	 2fdGk+U//GIPN0BsoMGA1K/6E2CIZOrSwj/27S9PmPIyp59GfoCYJA6oF7pGL5Zq79ZFJ
	 WUr/cPfqCk9nVuelpJ8F2g6JgLz6YKBtyfWgZWoSf1II9SsJ/8bKPmKpxaG0wod5O7Se7
	 EOUJN6vbiY49kVp//QWcpVPgj7v6ndWefNgG2BuwAzYMZ+SAxI+bP0og8OmRnl0eoKDC9
	 B3plNxz9h68wsqqAYl8Zi4ym5nhXpfqGaMGp3BaZ37plGioAMsMBNPlq+odG1ygA5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000387;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=DcAymV7LJSIIwIDjjnF5UnHT6jz8WgDUbVB6ZT2RCz4=;
	b=ObaXhY4IDeI2pwzN43+RCndfyUEoCP3kl78cVVw36Zgc3JIBUFbhSdCCC9pCOxtgX1X6
	 4JQmWEUx7APE1rAZhgHAcIpw/3j38Z8QTt6qb6Q34Lsg8tdF3bT4ViLh5ERW2bigtiiFa
	 xlTu6NmHCq0jP26KKzd/YwCScaFh+Zps724DQ6d5a1Q2ZSHIEOK/DZQwfS44EW/vubpR4
	 nOLrrWd0mbvri6byMeqdT+Rw6U0i/STbWGjQSe2b5OPDcG9Ujjx6VV/FpOt5u8qvsR2OL
	 aVSi589b/nc95ok8DH5HMF8IB9kVr62rqL2e86E1HdNYbcPdVCue03LX1+ti1pqjvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ghCaEpV0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB2D606A32D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ghCaEpV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DcAymV7LJSIIwIDjjnF5UnHT6jz8WgDUbVB6ZT2RCz4=;
	b=ghCaEpV0EeQogRADMoaqo2IakfVwAr4k0XWFAMWIptIpbWZG3uIMiR1734CXbLMGxS5ghp
	TBee78PJf/J5LRm4Uq8MsQnvLlKgy2IOGlMcw8PoQULj53OUqyk/ll7nOIxhkm0lWPEfNd
	vsPqU2JXjLgtJOnPnM+/eysY8wONXiU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-173-c7dy3hSIPm-oexJ8E1jK4g-1; Fri,
 11 Dec 2026 14:46:21 +0000
X-MC-Unique: c7dy3hSIPm-oexJ8E1jK4g-1
X-Mimecast-MFC-AGG-ID: c7dy3hSIPm-oexJ8E1jK4g_1797000380
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C488195E932;
	Fri, 11 Dec 2026 14:46:11 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.48])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A90611956086;
	Fri, 11 Dec 2026 14:46:06 +0000 (UTC)
Date: Fri, 11 Dec 2026 15:46:04 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Alberto Faria <afaria@redhat.com>, linux-block@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev
Subject: Re: [PATCH v4 1/2] virtio_blk: add fua write support
Message-ID: <axwMrN-zyFmT3WfU@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
 <axujrDXX0Srp7jPS@infradead.org>
 <axvSqxORcep7KnD5@redhat.com>
 <axv4JbaYqR7zVOT3@infradead.org>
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
In-Reply-To: <axv4JbaYqR7zVOT3@infradead.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Am 11.12.2026 um 14:18 hat Christoph Hellwig geschrieben:
> On Fri, Dec 11, 2026 at 11:38:35AM +0100, Kevin Wolf wrote:
> > Am 11.12.2026 um 08:18 hat Christoph Hellwig geschrieben:
> > > On Fri, Dec 11, 2026 at 07:07:39AM +0000, Alberto Faria wrote:
> > > > +	if (virtblk_has_fua(vdev) && !(lim.features & BLK_FEAT_ZONED))
> > > > +		lim.features |= BLK_FEAT_FUA;
> > > 
> > > As mentioned last round:  please fix up the spec first to allow fua
> > > for zoned append.  We should not support something as broken as
> > > the current version of the spec.
> > 
> > Is that how you approach other hardware, too?
> 
> This is how I approach hardware standards yes.  And I mean that
> literally based on my work in storage standardization.

In the process of the standardisation, that's only fair. You could have
made that point when the spec change was under discussion. The RFC
patches before spec finalisation have been sitting on the mailing list
for long enough. That period is over and the spec change is done, so
you're a bit late now.

The spec can be extended with a new feature (at the cost of burning
another feature flag), that's no question, but that's a separate
extension then. Blocking FUA support for regular writes (which is
something real users are waiting for) on another feature that no real
world users have asked for so far sounds like a bad idea and will only
lead to a rushed standardisation.

Kevin

