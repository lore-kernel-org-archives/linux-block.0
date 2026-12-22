Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955313;
	b=aG4Y9Io7tb+Gw5lYDcaiITAnaXoKxifxYKu/PUcZNok9u/18hHw75j17PtPpJvBF6xsm
	 BQJG0Q80y4PcXa4OWOcewSgz8OJmtVFXtExlrUnowsg7Awzaa2uHV1uXxCK/b9VdnG12p
	 291FPgZGp7Za0GF+riCe0IckAbJG4yWlAwX0ZIk0HLQqPPmdnMNlocPLw65VI8RfUn/6q
	 c5XgWyf/VI/MyqgtGlGXmLdIG3oySul6f2BtxmzttYR4nF/XSNiWNlgful+xla/upgz7c
	 smtwpPVoY/vBb/Br5m8QTQo0bJSeQJKpb1vjIXNwqAUxOWrMfMpEF2F2wXBTyZbreGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955313;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Cc:Subject:Message-Id:To:Mime-Version:
	 X-Original-From:In-Reply-To:From:Content-Type:References:Date;
	bh=k2/P+iGbIBA9GbBO9hRDpPbyD0pkyvtkDH/ZjeM5ZR8=;
	b=0W3c9VrFIH0Bspcuqavf+wH8SodLocV5QjI7hQKZTIdkI/TFWqYy0vXcN1VRgxKjQU2d
	 sAhYBmCbCFiDRcye+mFzjKSIycQIiS9vZO51cydCkC9G+gPpBXoK7Kq1xErCtlZmzcSYy
	 ForpN25DcsOOaaPkJCPjlVWbvmfJHmiE38VZeK/GVlMVCh6KHqm67rC+I4y4yIpz7lppG
	 C0eiz+WqpArycjP17y+gMD/v0U9w6kGgveO7CwNHkjA6dS5Y0pXfmGitVFf3n/mHvtTvk
	 ZbeX+toMNdjvVOIaJpS6dathEgB0bmqeh8yc1Q8AN/QC08cF7BVdZlSrTcZ8BhChAzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="VBYr/9ju";
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17DA606A336
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 16:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VBYr/9ju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797955307; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=k2/P+iGbIBA9GbBO9hRDpPbyD0pkyvtkDH/ZjeM5ZR8=;
 b=VBYr/9julGApruDcO55wyxdIaTTja3LbIVNtxQJnVgZfiaJN7XIcZvQFpQtctHk2Dn1L03
 CUJXpuL8bRclK/UZmG603rxbI3UpMQ9vTmx7booVdGTfFpITzKef4DpPVz+bc9gh+Mqf2v
 sSGR19rhR6NkDFmc9nEyamG64XVHPm5rWn3S9JZ50nZXvPMnipZ74ZyTd/CPxgBpKkhcrn
 34kIuXEA0quSePXrPuXDVQmj5xeOrLvI8CExd0MjKftNYmdd4iANpDOsRrhKudMZj1uUV/
 5PdIWiCEG7Rn5nfnx+mZsvBdiiOm9KJnwWmWXrcOjcmL52CnsyaojU/W+e2Q6A==
X-Lms-Return-Path: <lba+26b2a9ee9+dfc576+vger.kernel.org+maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
Cc: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, 
	"Yu Kuai" <yukuai@fygo.io>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@bacik.io>, <linux-block@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] blk-wbt: cap wb_recent_wait() boost to wb_normal under close_io()
Message-Id: <20261223000117.881452-1-maxing.lan@bytedance.com>
To: "Jan Kara" <jack@suse.cz>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
In-Reply-To: <jcm7wiif6fanc7lm7ewnt4rolsafo2hnr6cnacyxbbozncxoer@y453ray2gkls>
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
References: <20261222112038.1308046-1-maxing.lan@bytedance.com> <jcm7wiif6fanc7lm7ewnt4rolsafo2hnr6cnacyxbbozncxoer@y453ray2gkls>
Date: Wed, 23 Dec 2026 00:01:17 +0800

On Tue, Dec 22, 2026 at 12:35:50PM +0100, Jan Kara wrote:
> This makes some sense. But I'm wondering: Are you using blk-wbt somewhere
> in production? Because I thought it's mostly replaced by other finer
> grained IO controllers these days... Anyway feel free to add:
>
> Reviewed-by: Jan Kara <jack@suse.cz>

Hi Jan,

Thanks for the review and the Reviewed-by!

Yes, we still run blk-wbt widely on general-purpose and mixed-workload
hosts. While cgroup io.cost and io.latency are a better fit where
per-device cost models and per-service IO policies are actively tuned,
maintaining those configurations across heterogeneous hardware and
diverse workloads adds significant operational overhead.

In those environments, blk-wbt remains valuable as an out-of-the-box,
zero-configuration safety net to keep heavy background buffered
writeback from degrading foreground synchronous read latency. That is
also why this edge case matters in practice: under sustained buffered
writes, wb_recent_wait() bypasses close_io() and lets async writeback
expand to max_depth even while reads are active.

Thanks,
Xing
