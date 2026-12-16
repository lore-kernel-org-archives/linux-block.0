Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406981;
	b=FMRyl/TsF8AQgeUlDw4e4L4OiVX4EN2DaReH5iA+K8vNsMgb5kmw43hjW5koXsNZb9lD
	 cdfPssV9FEYK0x82hWPEwAsHyNj5WLLCYFKtlOjsTj2xdK+0UGlNtMa/zgOQeGCFvnl25
	 IW11qRC1xV6mprM8LzO9m35QgJUUM7drNacxNUMFhvtuKu+3disKCp/by7+2ezUgpDdNv
	 N2R2aqoVFxmgRTsLlxkPLrSSIXMiplnsrqMZmzS0PYXKbRDfRlSCGr4XwOncLN3MZ6UA8
	 Tl5evPLxWSSjtHokIWTcidDJ6Gid2B07Jl+14HxGOmRUTECxQfdrlcaCtL+nhFekFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406981;
	h=DMARC-Filter:DKIM-Signature:From:Mime-Version:X-Lms-Return-Path:
	 X-Original-From:References:To:Message-Id:Received:Content-Type:
	 Content-Transfer-Encoding:User-Agent:In-Reply-To:Reply-To:Cc:Subject:
	 Date;
	bh=7efwV09C12TqnDBm78pp2uB8f/B7A4A+Po5Z7HvVU2A=;
	b=H0z1UNA87ZXuQ9/pL/vDmTekOhTJ7tT2YH8O1j7NhfcQx+zAZzOPOJMismiSRlUCer7X
	 dMg4EKaNTzC/EQ4zknR9P+YpmLJbjp1P0GmJbgkBHHf51MxvqSrem/YIPI+fwGyjoqbik
	 QOWtKL+QnAEi9FfePu3O1Ie595F6dYZ31HP23ppBorz6CuIV/kQ2l60GR+t1awZumxwTV
	 60N/SgBOS7+A7BalmvV7HkNkB9mx2hE79N6TMU7mR9+dzBajdhLfSqz9AoGeRvGieq2Bl
	 lpgaV6Wwi5XRM16GtWmRJVsyCsaeIbRrLweEVTeMZhtJVQhSd4Mk5Ry0SsaS5uVP+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=noo+6kzt;
	arc=none smtp.remote-ip=209.127.231.45
Received: from va-2-45.ptr.blmpb.com (va-2-45.ptr.blmpb.com [209.127.231.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2039D606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 07:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2039D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=noo+6kzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797406975; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7efwV09C12TqnDBm78pp2uB8f/B7A4A+Po5Z7HvVU2A=;
 b=noo+6kzt6TMhLT03HCrBBewH7ou+O1w8DVIJTiFIePJLRSfOFwLLmDs+wh1gRvSkHiYazi
 xKCrCDBtYnzgDNivRAEK5EIK8QjuPAW3OaW0Z+eUthKPd2tsa3SLoJovINpxCJ8zfL7zoj
 rcUiTeZzjXe8tPY9QfFmxc4EaWTRTHBvoyc0DN546qLOxr2+Al/2qWkLyIjOq8qWJpiZBu
 5kPkG0nNSJxThCF+xBQqsmd7b7jOU1M35c0odfx9HiVh0wur0bV1uax1T0HnJdQ+okh75f
 yoEkSfvoozeDMIb9iiSo26MBJxWj7Ere1+D1pz9ueUZWKMv3WOHDiM6Fl5PuVA==
From: "yu kuai" <yukuai@fygo.io>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2240ff+786b4b+vger.kernel.org+yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
References: <20261216031855.937946-1-yukuai@kernel.org> <20261216031855.937946-3-yukuai@kernel.org> <20261216054823.GB19461@lst.de>
To: "Christoph Hellwig" <hch@lst.de>, "yu kuai" <yukuai@fygo.io>
Message-Id: <b600c7c5-ae27-44ba-8287-26108c943b3a@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Wed, 16 Dec 2026 07:42:54 +0000
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261216054823.GB19461@lst.de>
Reply-To: yukuai@fygo.io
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
Subject: Re: [PATCH v6 2/3] blk-cgroup: use a request_queue rhashtable for blkg lookup
Date: Wed, 16 Dec 2026 15:42:49 +0800

Hi,

=E5=9C=A8 2026/12/16 13:48, Christoph Hellwig =E5=86=99=E9=81=93:
> On Wed, Dec 16, 2026 at 11:18:54AM +0800, Yu Kuai wrote:
>> +static struct blkcg_gq *
>> +blkg_lookup_any(struct blkcg *blkcg, struct request_queue *q)
>> +	__must_hold_shared(RCU)
>> +{
>> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
>> +			 "blkg_lookup_any() requires an RCU read lock");
> What's the advantage of this somewhat clunky annotation over
> lockdep_assert_in_rcu_read_lock?  Or do we even need any of them,
> as rhashtable_lookup surely should assert the rcu usage itself?

The __must_hold_shared(RCU) is added because Clang build will complain with=
out it.
This is raised in earlier thread:

Re: [PATCH 2/3] blk-cgroup: store blkcg in bio instead of blkg - Nilay=20
Shroff <https://lore.kernel.org/linux-block/49d724b8-57c6-48fc-8099-69cd1b0=
72351@linux.ibm.com/>

>
>> +	if (!list_empty(&blkg->q_node))
>> +		WARN_ON_ONCE(rhashtable_remove_fast(&blkg->q->blkg_hash,
>> +						    &blkg->q_hash_node,
>> +						    blkg_hash_params));
> Hiding actualy calls in asserts like WARN_ON is an annoying pattern.
> Something like:
>
> 	if (!list_empty(&blkg->q_node)) {
> 		if (rhashtable_remove_fast(&blkg->q->blkg_hash,
> 				&blkg->q_hash_node, blkg_hash_params))
> 			WARN_ON_ONCE(1);
> 	}
>
> would be a bit better.

Yes.

>
>> +	rcu_read_lock();
>>   	blkg =3D blkg_lookup(blkcg, q);
>> +	rcu_read_unlock();
> I still don't understand how these lookup without taking a reference
> patterns are safe.  But all this is existing code, so not the right
> place to complain here..
>
> Otherwise this looks good.

--=20
Thanks,
Kuai
