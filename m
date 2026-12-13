Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136299;
	b=1ccyyXDM1fga++zJndQE+p3R0XO4oiaq/w0sm+Yd9d0gmiCoKOzhqXgMpVEuAf4O5APS
	 smX6fiW6jDAPHO5lczHDYc8oXWyWORwbs75dl7avJeUp+rO+bE5xxiDkuVOjbGgo4oV8u
	 FMWBXI39KRyvGeB2Uoj+0Cd3cEfTTwgKJh+Z62fBGJJxxJjG69q7zzE/kwc0THpsWmMpA
	 XyWFCeO49laxB1YHhFKaGjhUl9sSqmUp0DzkqlFoh0+Xoebj2FEidXSs2f1+GG+pmfmyX
	 zk+d0/xjQkSHcZ8h2+LGhPmi7WdGDA1gZUoj502sn5vix8jBqMEKMnGXayuF3dHhUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136299;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Content-Type:In-Reply-To:
	 Content-Transfer-Encoding:User-Agent:Received:X-Original-From:
	 References:Reply-To:Subject:Date:Message-Id:To:Cc:From:
	 X-Lms-Return-Path;
	bh=D4PQ3kw4ukDZ/cltOH4FVP8wwH1X2adbMK20DKy7mds=;
	b=clQESmJkP4z1QuIWsRKqVZHIPk5uPqVV9hTRYPY1F8lYpC1MVCv25tJMcBVkfxtrfcpW
	 6Z4+OnDcMVYhavELEBxk97XX3Rzn5nV5Ywkk9vXsrEAE4M+Pim7loAe5H8wyu8vp3Jt0m
	 jUJETSa+3o6KxtUF+x94zRY+S2ZkNISws+d32NhK0nueGpZZAB0ZFTrhwoNafEECOFDH9
	 oLBsutiElpks8KHjlVv16J2sw/OB6GyUy6gvoFImQ0CCzUK9lU9s8wfhEsfXWld88sIQu
	 25KCnEXP4j9RBh9O36Q7W87Hy1GhmHyPakQYkMvBbcMhtpc/4ucQF/hoderzZHIpyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b="riOg/Ip5";
	arc=none smtp.remote-ip=209.127.231.42
Received: from va-2-42.ptr.blmpb.com (va-2-42.ptr.blmpb.com [209.127.231.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D06606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 04:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=riOg/Ip5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797136294; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=D4PQ3kw4ukDZ/cltOH4FVP8wwH1X2adbMK20DKy7mds=;
 b=riOg/Ip5ZcDPhfRBi74tIm0uaD/b4OmNFmZ+7gL4qx1ZZBKYlCCBJFzfmxsaoc+bFlXNua
 KniEb74aWUjdqwY7QNTvpMAsdasMx5aQaCzcTNx5WOv8ExyJeq7sdDpoBUHXGXYUDwLGf0
 fqT+OAVBAozb8ua8U4mzTizb4dIDzaFQIejE0DQOHeGmzy/0/iMdj8sxwboeLUFuYdhxIb
 NSQ5FrxPPgnni8UXVTs4XJP+eqlnxjs1bICL3OQVPULqYcMoG1KdLek/Qw5hfcMNJJhqHT
 3wUMIgRwYboEcTRFiT/fqgk5DMCCt9D6QNnI7cdz4JVK1tPVruKKfiN/UVXZpg==
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261211071547.GG27516@lst.de>
Content-Transfer-Encoding: quoted-printable
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Sun, 13 Dec 2026 04:31:32 +0000
X-Original-From: yu kuai <yukuai@fygo.io>
References: <20261210160412.1005619-1-yukuai@kernel.org> <20261210160412.1005619-3-yukuai@kernel.org> <20261211071547.GG27516@lst.de>
Reply-To: yukuai@fygo.io
Subject: Re: [PATCH v5 2/4] blk-cgroup: use a request_queue rhashtable for blkg lookup
Date: Sun, 13 Dec 2026 12:31:27 +0800
Message-Id: <4e86836f-d2d1-4046-a110-901af7e06a52@fygo.io>
To: "Christoph Hellwig" <hch@lst.de>, "yu kuai" <yukuai@fygo.io>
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
From: "yu kuai" <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1e1fa5+6293e5+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/11 15:15, Christoph Hellwig =E5=86=99=E9=81=93:
> Overall this looks good.
>
> As for the Sashiko comments:  I think keeping all the hashtable
> params local and exporting helpers that use it for bfq is probably
> the best approach.

Ok, will do this in the next version.

--=20
Thanks,
Kuai
