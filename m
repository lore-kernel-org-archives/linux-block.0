Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744407;
	b=DstmslSzybI/dV2JOwFBoG4PiEaBOIJ15oSyCn894bzpTPELhP13QWtp1WZwxAPGSeNR
	 odDAWWwdPgFmnBotnisFydD3gehtX6vryr2vU2HMmHDGd3h5YTYW2oVqr4i/4BE4nfHAo
	 jQQNCHI16hgerpxPR/giYQBvV1GzgzovWvnlbxMt4Px/ig1ujBaLzDjqECYSAxH5hr1Vk
	 IvY6OqS1TYBnbUe+RXGfIvlIxvv4BnbUqcZaIx0EqMFSRu1rgcRp98K5yiTfZIX+GkifV
	 NxAgC78K2/eymuSZAjZex4UWs4fIpRxIsqUo3AF3NUjmIRiswWLoZO0R3Nhyb0gdc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gBo8D/A6Kt4eX5ecaWQq0vZkgmG7MAlj0StMJOvrA7Q=;
	b=VZ1ZYYuhvaMITsYYkPZ+9iWc/C3UZSlkkknpNISSwBu2OBfRy2GlWEdCBZ9yuVT3+C7D
	 6am0efkUingV/obkwf++LgkuYQ8vsmF016mNQAb+2pYVCf7gWGFjQ2VtLXA6n4myPnbRx
	 UjuX2IgO7UvidGuVz0MYVJFJWr+L5NCvShMpCPbArqlr7YtdkfnoWJXfA2KyC9j73ZamC
	 8moBfUcinal8DWlV7YH50YvhlWWYmIQXrEUHWkVIi8VS4q9PRoukk1yiqe470LDOLRgxk
	 KLlGZmE+SMR6XCSTvWjzMfPYWnOXxPzFLoNTC8v1YwhuYq0OzAP8g9JERZ88kI9BKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PUFy+zNs;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEFD606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 15:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PUFy+zNs
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jkNT25qb5zlfvpx;
	Tue,  8 Dec 2026 15:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796744404; x=1799336405; bh=gBo8D/A6Kt4eX5ecaWQq0vZk
	gmG7MAlj0StMJOvrA7Q=; b=PUFy+zNs/wZP21yJk2zFYNyXQtObYpoqjJ79yfXH
	gnkdj44NBbySM89FmSkhyiGDfn7UA8Sc0u7iHjo2CdMcfHMEvJk7LlzehLQUWZpa
	csZgs9olAtop9ByBFeGXJ1HKl2Zy+QoDEibk1f+tUNBN72KnXbZFzU4vPmBdznqA
	61Kj/GlAmmfbTkVjH4QNXJhm0HNn428zpfCdeysrCHs+/++FE9lfQLJvHEZ1b88x
	3LOdcvOSEEzlBdSHon2oIlte7+IOMwMdElacpbTkBpG/a02Phjnjrlx/POXrCz+4
	OFjge0qxW7C0aI/j0hDFdZU2vzsazKzGI1/ASyw/BwqlHw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id K6_s2WQV66-C; Tue,  8 Dec 2026 15:40:04 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jkNT0259Dzlfvq1;
	Tue,  8 Dec 2026 15:40:04 +0000 (UTC)
Message-ID: <23d08711-7a1b-4d69-8e4d-a438ba9b6ef9@acm.org>
Date: Tue, 8 Dec 2026 07:40:00 -0800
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
Subject: Re: [PATCH v3] loop: retry short writes
To: Ville Baillie <ville@vmb-tech.com>, "axboe@kernel.dk" <axboe@kernel.dk>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
 "hch@infradead.org" <hch@infradead.org>,
 "christian@brauner.io" <christian@brauner.io>
References: <20261201204920.2835539-1-ville@vmb-tech.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261201204920.2835539-1-ville@vmb-tech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/1/26 12:49 PM, Ville Baillie wrote:
 > +/*
 > + * Short read or write - if we get some data, advance our request 
and retry it.
 > + * If we get no data, end the request with EIO and zero any 
remaining read data.
 > + */
 > +static void lo_handle_short_io(struct request *rq)
 >  {
 >  	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
 >
 > +	if (!cmd->ret)
 > +		goto fail;
 > +	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
 > +		goto fail;
 > +	if (WARN_ON_ONCE(!IS_ALIGNED(cmd->ret, SECTOR_SIZE)))
 > +		goto fail;

Please drop WARN_ON_ONCE() from the SECTOR_SIZE alignment check (keep it
for cmd->ret > blk_rq_bytes(rq), which does indicate a bug in the
backing filesystem).

As the syzbot report shows, a non-sector-aligned return value is 
triggerable from userspace and does not necessarily indicate a
kernel bug. Even without sysfs/pseudo-filesystems, this can happen with
a regular backing file that is truncated to a non-sector-aligned size
while bound (or truncated to a sector-aligned size when lo_offset is not
sector-aligned), or with a FUSE backing file that returns a
non-sector-aligned short read or write.

Rejecting unaligned completions with BLK_STS_IOERR is still needed
because blk_update_request() advances rq->__sector in SECTOR_SIZE units,
so this can just be:

	if (!cmd->ret || !IS_ALIGNED(cmd->ret, SECTOR_SIZE))
		goto fail;
	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
		goto fail;

Please also update the comment above lo_handle_short_io() to cover
writes as well as rejecting oversized and non-sector-aligned completions
(noting why unaligned completions fail without warning, since
blk_update_request() only advances rq->__sector in SECTOR_SIZE units and
backing files can legitimately return unaligned counts).

Otherwise this patch looks good to me.

Thanks,

Bart.
