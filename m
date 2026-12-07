Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628647;
	b=E9ID0Mz0NwynpYak/+9D1XguCj/BWDG2Zj/CGjWb5BwJnoYV+706s43oENQx9rFNCcjD
	 ofGsNg2PmI5EPxq8S8/7XHwKP95XoIrvHaP3dMJCaJq92H639ZDxeKw+tegu/TvMMc9Bt
	 mr47HWHcDXUWDX3AyRKwTVAYOWzAOj+TUmKMpi2tqKMFfXHpUX+mKXnuv11o+Ir/361Gf
	 GKBuT1CvHqRkd2GLq4XbbXN1Tgzb2CdbDuOYD/5lzUuWzPhBgljKQaCSvYvq4aZIEReIL
	 0uRlqj3YEtG4gdQiN2X1VILtP5cjq6MhNymi1PxsOy7cKZvgR2AZFNQdDynIEU/HASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628647;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=pMD8+4Oon+vxcOvNGYBannXBoGcu5vL64t6XLsi/WUs=;
	b=SfM/DYUhbpwdw/kZxXJWls8JrUpdyUxTaBoSxXRs3LUhZ/DeOCqL778CBSs/w7txWk0x
	 JfA8wymRGziCF1T/esC1hVyWl0CY9DdbM27/zRVu5C32VzPlVc7N9Mo3g7HxkCCYMEcoo
	 MGih0JB2XQ47jCQKqqL8Jgy+XeY2CXHqggKroukOoWJdMehG9KY16BkjMyc4iVr5V31iH
	 sTQNUsG///NtEveDQuTjAN+4/QdlTp6lEF4tqLx4piNOlpq8fzpSZEnHQ+lVDWOFt2D0n
	 bU8pLYKR3W9/F3Avi/G1RhB6ItrAmkjPhISupGeMiidTRYI/MwSHY7trGBeJAfzr4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sHBktm3q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="T/dRZL6f";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dLH+eJa0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=v1Bvxtu0;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E50F606A31D;
	Mon,  7 Dec 2026 07:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E50F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sHBktm3q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T/dRZL6f;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dLH+eJa0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=v1Bvxtu0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 84CDD349CA;
	Mon,  7 Dec 2026 07:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628644; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMD8+4Oon+vxcOvNGYBannXBoGcu5vL64t6XLsi/WUs=;
	b=sHBktm3qPSg8RJ5TXlsBVchMZ1QuN/YzVOgimP96ik8/aNLvA3nyqWDidm1YN7JiFiFaPI
	cqjfwIV642SwxlGg8hhJl6AuRLYgvMzsh3xq0dikDFEisJZXtRqkefSjZwCJnCGOpPbRa8
	md+YacSWcPR40yOsseRxemWAPjvDFjA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628644;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMD8+4Oon+vxcOvNGYBannXBoGcu5vL64t6XLsi/WUs=;
	b=T/dRZL6fNE+RQApyHH3gtBoMr7xUtnQOqF7W4hP8kOhXA5O0z7msia2ifQxhKJi5iRp4gJ
	chdWEJEaSWqVAKAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628643; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMD8+4Oon+vxcOvNGYBannXBoGcu5vL64t6XLsi/WUs=;
	b=dLH+eJa09VPW71cKZhlr+iAZXREdkdykpd/v3D9TMUVWsh6cSi3oR/lDwDr/KvmvZ5BIrF
	Q2a4K4H4/oMIjazzgxUS6LBpU08Fiz/AxuYeyhRKDWm2Zko5v9E4xSfP6Eju01jBryDQO0
	uzq1peHCRAYISi0GBrLf8JUjsNFq/Yo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628643;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMD8+4Oon+vxcOvNGYBannXBoGcu5vL64t6XLsi/WUs=;
	b=v1Bvxtu0A+ujd7UlzY4AY2alaNuTJDZOyj77pARHJJEMwPULENKSTO5EvCTUvRo67eFm7V
	Q22Yy54NRiZ7jDCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A6B3134C6;
	Mon,  7 Dec 2026 07:30:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yWnbN6JgFmvwMwAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:30:43 +0000
Message-ID: <b4b44fd3-8c13-4d9c-be8e-36e8c1ef39d0@suse.de>
Date: Mon, 7 Dec 2026 08:30:42 +0100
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
Subject: Re: [PATCH v2 3/5] blktrace: record I/O priorities if requested
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, "Martin K. Petersen"
 <martin.petersen@oracle.com>, Chaitanya Kulkarni <kch@nvidia.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
 <20261203092748.1960101-4-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203092748.1960101-4-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,nvidia.com:email,wdc.com:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-Spam-Flag: NO

On 12/3/26 10:27 AM, Johannes Thumshirn wrote:
> Accept BLKTRACE_FLAG_IOPRIO in BLKTRACESETUP2 and, if it is set, mark all
> events that belong to a bio or request with __BLK_TA_IOPRIO, so user space
> knows that blk_io_trace2::ioprio is valid. Old kernels reject the flag
> with -EINVAL, so user space can detect the support. BLKTRACESETUP (v1)
> has no flags and therefore never gets I/O priorities.
> 
> For the ftrace blk tracer the TRACE_BLK_OPT_IOPRIO flag is checked
> instead, the corresponding tracer option is added together with the
> decoding of the I/O priority in the next patch.
> 
> Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>   include/linux/blktrace_api.h |  1 +
>   kernel/trace/blktrace.c      | 13 ++++++++++++-
>   2 files changed, 13 insertions(+), 1 deletion(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
