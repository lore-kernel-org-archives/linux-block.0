Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136257;
	b=h/+Y0axg1Sw4hGETPMtlePBGygx29kVHqkS1JwA4V4WdvuhuA7sHY3BK1j1XLM6hHkWy
	 qCEuceoUH19gP7Xmx1nmNWVPEUwLsF2TXkxX7Fcd0FUPcdln1ek7vmp6hoTOHdSxAwa6G
	 N2PD1ZzgVzhC8Nc/LX3SZ4fQ4dAAjpTC18kxDQdK546TNNBx/jfOjqSNyQYG2n5Ek0+q0
	 X07GdrJBAPlWri74m+FelFcewg0K4RMV7H1UEoXp+2BawO9Qo97cr+73Fpza0nZkb1TDf
	 jiR1FNPtq95UUFAACv1waiWYR+dEC/ztPHbiicLlo1xPVknzz0zrYVzL5KjGGSRii2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136257;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Message-Id:Received:
	 In-Reply-To:From:Date:User-Agent:References:Content-Transfer-Encoding:
	 Reply-To:Cc:X-Original-From:Content-Type:Mime-Version:
	 X-Lms-Return-Path;
	bh=+e2TYDnnsgq4MB4gjvDVax68C5DN6Ke93ilxLfJu6uI=;
	b=nOHQrfsQtnRZy2RfGqEw3eanvwvrQfWzeaEFPCOXW1ZNaIS2PD076MWECjakWF/1PVzZ
	 0EMnT3t4MbYUqQ1d4zJIWsslKDF5EhSYo6fekOtONcqo1y37otNGMPECpax2vrZ4d0nsM
	 fMUJBp5UhgD28mQCRrmHSP/2GmA9x21WElf3A4liyf8zQVL4qrArH6ePzJMUQrW7i75p1
	 kdee7Zfc0gRBKVqxNBMxO3UbM5Uep3Dh9n7xUcrE5MwI0mC68Kze3Y1n80ula+HnzFT2r
	 9nWdBCJX/atA0h5xYtjn89f1v4UTC4ghBJoQr+rba3k9EdihgCRg8eKHUybwos46MoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=lqWt+3Gm;
	arc=none smtp.remote-ip=209.127.231.54
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2DA606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 04:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=lqWt+3Gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797136248; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=+e2TYDnnsgq4MB4gjvDVax68C5DN6Ke93ilxLfJu6uI=;
 b=lqWt+3GmKYb/sRh/qb8f1zhjPvt9MJolAMDxOZuh9FduSqj6pbw9073RlW7eydbuXAF7sl
 OEifSFunwlhrMVCW+cvJokFRq/j1uHGzLFEMgNECHLghgCWsH9zqVsVQmP8EcgyhF1fkCA
 pWryYn85Lms9RVoBx5LeZfmf+TfqfLoigBhyzX43t9vTyos+T9e7XKWkD4l6CZJl6UMBh3
 cudBGyCtX7gVvED+aMLtdSwnGBXuj2QqVAEUTcCuvKeaSQOXe2NppV0hZ504mPIzOkrmkR
 DFG4XxdbOrkM4/A+zJ5JII58bC3sL9WW4gpG4/knNkVNEW9TJIk/cwZJftyOHQ==
To: "Christoph Hellwig" <hch@lst.de>, "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH v5 1/4] blk-cgroup: wait for old blkgs to leave queue before disk rebind
Message-Id: <f1a2f793-5e35-4ce0-8b04-1d9890465a35@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Sun, 13 Dec 2026 04:30:47 +0000
In-Reply-To: <20261211071443.GF27516@lst.de>
From: "yu kuai" <yukuai@fygo.io>
Date: Sun, 13 Dec 2026 12:30:42 +0800
User-Agent: Mozilla Thunderbird
References: <20261210160412.1005619-1-yukuai@kernel.org> <20261210160412.1005619-2-yukuai@kernel.org> <20261211071443.GF27516@lst.de>
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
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
X-Original-From: yu kuai <yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1e1f77+a91b6c+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/11 15:14, Christoph Hellwig =E5=86=99=E9=81=93:
> The Sashiko comment about the wakeup looks real, but otherwise this
> looks good to me.

Yeah, I'll fix the wakeup in the next version.

--=20
Thanks,
Kuai
