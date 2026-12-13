Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136357;
	b=jjwtpHLOsXqD+Qc7ma0Pf9l3pebnY53rjemfi6Mv03ERPupw2mrl1oUAPY5gz/q09vKq
	 DZf7csM45GCoVdmSwHO+s2gC295FrHccW59B0S49Ib9nxEp7EuPVQddacxMxbgRL2HsJu
	 0+LhuYuY6ENpPqyZoHFtCsJ5VP2WZyEMFlMdvaGFEi9re4HrYLeQLWPQUx3zpc2x0EaA7
	 Qy4sh8qrM25UMKh7ywOnxmTRvIwL73LjoDYpeEUGUDlQD3sIa6+HLYIw4r1VQP1L25Y+6
	 gYM9ekYTpsy5jjeTyjU1Kfvt/7GQNy4dxccjUdWqjZ5la1qKVr9wPWULJ0VpHDlfAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136357;
	h=DMARC-Filter:DKIM-Signature:Content-Type:User-Agent:Received:Subject:
	 X-Lms-Return-Path:Reply-To:From:Date:Message-Id:Mime-Version:
	 In-Reply-To:To:X-Original-From:References:Content-Transfer-Encoding:
	 Cc;
	bh=inuBuf/0TdGVYZEKnXloO+EpG2JMEYWt4tORryMmN2g=;
	b=lnZPSrsZRnnPgysP2RKs44Kd1+F2UQfY18jWqigXkMZRf51CUxegZ6TYfoPgvG6dzIZ0
	 DicI08nL++/cwabbiGANw3DZgebEtaTg/SOGBjMc+MVnr3hr1sbY/QeS/C18GQQJ3SPFm
	 ao/pieC5FgtYI8Zfbl+5N0e3cKszIWkXOQcc5b5XKkPjlUp8Gi9V+u3pvd3zPHhqiLqFC
	 by3V5iLZuexPIeWTWN4jESkkYzDScgYZIexlP8E/oPIdS5nGg8NSeuAa4CWgM4WPy27ev
	 CUpcspd7joqEZgHsg0ZsFAkacYyFxKdkAEONY7TqEe0+Ll0QnNimwM1bcje7hAs+HbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=XTwtsrv8;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0488606A327
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 04:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0488606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=XTwtsrv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797136352; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=inuBuf/0TdGVYZEKnXloO+EpG2JMEYWt4tORryMmN2g=;
 b=XTwtsrv8kwyhg3KVgp6rB8b+rNxNGiJ1ahOVdLzabhxliaINdKm7t7FVw7mH9JL2AW3VVE
 +UpOASV4fs7J3ajw2wUXr7K1SlGDLzRd0SN2qU0clr765vfA2sei2hcTtCOuyIKSIb7X5O
 TFSBNt821pevSHyZro798AUAgCabtg8dq9ZNgLq0/Zg7hAf99xY9Sq/eUkYpi6cxQ2M3uo
 5vmtiMwHj/De/Myd+8NfZLQjlUtbftuz5s0WFL7RsO9W8bt1YzrkiJiPs0FBdHNHyiDcf4
 +baqHYYgcMoO4lpu+QkJgBFmb4wDjwAJ3+8p033Kphsaf153CpAKDPTc6ay1VQ==
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Sun, 13 Dec 2026 04:32:31 +0000
Subject: Re: [PATCH v5 0/4] blk-cgroup: store blkcg in bio before blkcg_mutex conversion
X-Lms-Return-Path: <lba+26b1e1fe0+2c89d6+vger.kernel.org+yukuai@fygo.io>
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>
Date: Sun, 13 Dec 2026 12:32:26 +0800
Message-Id: <6625a6e7-09fa-4e20-968f-55021241e947@fygo.io>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261211071415.GE27516@lst.de>
To: "Christoph Hellwig" <hch@lst.de>, "yu kuai" <yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
References: <20261210160412.1005619-1-yukuai@kernel.org> <20261211071415.GE27516@lst.de>
Content-Transfer-Encoding: quoted-printable
Cc: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>, <linux-block@vger.kernel.org>, 
	"Nilay Shroff" <nilay@linux.ibm.com>, "Ming Lei" <ming.lei@redhat.com>, 
	"Tao Cui" <cui.tao@linux.dev>, 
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

Hi,

=E5=9C=A8 2026/12/11 15:14, Christoph Hellwig =E5=86=99=E9=81=93:
> FYI, given that the blkcg reduction series looks basically ready,
> I'd vote for getting that in ASAP and rebasing on top of that.

I see that the other series is applied now, I'll rebase on top of that.

--=20
Thanks,
Kuai
