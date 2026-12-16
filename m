Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407901;
	b=ruRigY3GpxH/iT+ezMu6ZIg5Mkrnd9WM6we2Psf0sJL459OyBYpfa29dK0cAAlrvw8g3
	 mHgA2vPN743oEnN3rz0sthUZBE8ikql4rIh3Gu9dcRGD+4ynJ314V4nJDVPRjDVnKxd59
	 AwOvZ7RFa9t0U8a8HDVfMZGRHfwzkEKnjA3TTF7LuGtZfJ+KuFR/drqGXwYj0ehTAWRLq
	 +ArJGS0r6M9rkqS3Q5CnU8Z09XKCMFmUVYHL/DzMxZqJoO2Bw5VaQCg99H3vAuCOm9iVE
	 NhdmW1QZk9ijDl3J0+d+KPcEogxcCdw8jf0PxbBTUOHtJl2P+Ef8m5h2htRZ/M3wcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407901;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Reply-To:To:From:References:
	 X-Original-From:Cc:Date:X-Lms-Return-Path:User-Agent:In-Reply-To:
	 Received:Content-Transfer-Encoding:Subject:Message-Id:Mime-Version;
	bh=XQe+sI107MYfgdKZmO6wv82htT91VN+tNxA090susfg=;
	b=osb/AMXDVQ5V3Z/xtwkwS2Je+gJ/Wj+A+MHurb3LH14qz2RoqOnzzK0pPxNmbSWTuEbY
	 mFhjmQLmbMdRaDJG+hW6NTRcj6RC6eLhLu07DDUPzKgmLtJrGi67f0sO81Lx/ysl+MCeR
	 u7AhssZ+Hhg7BbUcpDa+dtm51pL55+vVLev5b/NzELDgz3xXoHpHEPMzf4VPSvsj5Zk31
	 dwj9IkzqTvdFB02gF5LN+95LMeYzCk3tb6gdEUMAhJk8CQiTTbQGj6l/W1IlFAJaPISm3
	 2UVkHnaWdWnqOt1ymztOxoHRnHu8KRrqC+zp9pxL9Yx2qjzDJWYfhYNkAlFZSaz98cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=pvvFjYz6;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDB6606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 07:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=pvvFjYz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797407895; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XQe+sI107MYfgdKZmO6wv82htT91VN+tNxA090susfg=;
 b=pvvFjYz6bS42mGGZLjPc9PzrORdx6pmo4HmdaSsfElwF7xvAGuZOYellU6TlSj510aIZTQ
 GQ3RkHhYjkLAA9TCmT15eq7mt6jD+RWwuVc5AajbkhDIZpaqalz81tQq/g2M3A7QhztY/s
 UQUeSPLTtUVRtZfNGjLkXoQX9+q8pTXKdFFpF6iNZDcPP27M5q9f/5WxGmgOroRxsbM9R1
 pfHK9tDqlYpF4RRp7ST8h3o949nowJignBoitM3TpGMQJ3sQt0vwBSwCTA9yl4qAMW05Th
 J7p0G6OFKPJkW3+NegK5hGiSjENaeWQ2i87QY9+4g7WuNfD324hLeOCwX4TNiQ==
Content-Type: text/plain; charset=UTF-8
Reply-To: yukuai@fygo.io
To: "Christoph Hellwig" <hch@lst.de>, "yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
References: <20261216031855.937946-1-yukuai@kernel.org> <20261216031855.937946-4-yukuai@kernel.org> <20261216055027.GC19461@lst.de>
X-Original-From: yu kuai <yukuai@fygo.io>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>, <linux-block@vger.kernel.org>, 
	"Nilay Shroff" <nilay@linux.ibm.com>, "Tao Cui" <cui.tao@linux.dev>, 
	"Shin'ichiro Kawasaki" <shinichiro.kawasaki@wdc.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	"Jonathan Corbet" <corbet@lwn.net>, "Coly Li" <colyli@fygo.io>, 
	"Kent Overstreet" <kent.overstreet@linux.dev>, 
	"Alasdair Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, 
	"Mikulas Patocka" <mpatocka@redhat.com>, 
	"Benjamin Marzinski" <bmarzins@redhat.com>, "Song Liu" <song@kernel.org>, 
	"Andreas Gruenbacher" <agruenba@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	"Jan Kara" <jack@suse.cz>, "Andrew Morton" <akpm@linux-foundation.org>, 
	"Chris Li" <chrisl@kernel.org>, "Kairui Song" <kasong@tencent.com>
Date: Wed, 16 Dec 2026 15:58:07 +0800
X-Lms-Return-Path: <lba+26b224497+1a65a7+vger.kernel.org+yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261216055027.GC19461@lst.de>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Wed, 16 Dec 2026 07:58:14 +0000
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v6 3/3] blk-cgroup: store blkcg in bio instead of blkg
Message-Id: <c7f255cf-e074-4fd6-b292-ad618a5b33e4@fygo.io>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Hi,

=E5=9C=A8 2026/12/16 13:50, Christoph Hellwig =E5=86=99=E9=81=93:
> I don't think the Sashiko comment about two critical sections for
> a non-root blkcg make sense - the current optimizations are all
> about non-cgroup I/O, with cgroups we've got bigger fishy to fry.
>
> The other comments do look sensible, especially the get/put for
> bio-based drivers looks like some potential for both optimizing
> performance and making the code nicer.

For blk_cgroup_bio_start(), this helper currently collects stats for each b=
io
that is not from root cgroup, which means new blkg must be created even if =
no
cgroup policy is enabled.

Do you think does it make sense to skip blkg stats accounting if no blkio p=
olicy
is enabled? I think this can improve performance because blkg will not be c=
reated
anymore from IO fast path(Other than btrfs async bio punt case). I know thi=
s will
make user aware ABI changes that cgroup v2 API no longer shows IO stats if =
no
policy is enabled, however, I don't think anyone will care about this if no=
 blkio
policy is used.

--=20
Thanks,
Kuai
