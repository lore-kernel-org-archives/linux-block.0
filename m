Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125024;
	b=oegMSfOxpgmxIhBONXnga2BgfFJzE4x/EyHXLf/C85MVptFNiLKc8xL1l8P9QaC6w+Kz
	 pbrOSA+emoHUkdjgIG6EvQOD7KqCSHXN3aeup1JZ6/n3FvprwQVgC9bOZKn87n3DKidDQ
	 +/wBC/hWef0AbiTYOJj9op+vxASXz7uG/7iRpzzfgOyqBRaZXIYEh5q4GeDVqYoPMzu1z
	 xeghh4m+ilgE7Erhk+TE0JfJL1BmB32w2dmgRjujBEQIaCT1Umztz/ZT9rXXQxer+2A95
	 lt/LsHZF61QFYQg3wGbBmLpLbg3aACz77/MeuO5RK5YYQfUYsAivaF2x4pOazrX2Q/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125024;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=myME/MtA5w3gcF/w1BcKwNQhhKAfEds05puS9T2bCaECG9aXHeRMjoSJQWy2H1j6s4RR
	 B/5kpZECHaP4190BIZUncPKgTV1tYGNbc4g7y9P13T9RHu8P+5SNg2TiTiz/VbhvzIa5j
	 8Jd4nASAoqTsgAySmaqtNd5DSWm2VCIsETbNzg88srIVYH7Eh+i8B1JWWVnW7OktD5EC5
	 snAKsBkL3hYDQ5jlOvsgBjsTp06PiTsz5zlp0wp1Dfokx5yOmgECAT1xnDw+2hvUe5trr
	 Q44cHBEBbUZVEkIdxq57jHdDdlP38JMRLXAqYeO/0hfwkjUlSSrdJLtGo4J3IPgGE9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8FF606A69A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8FF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796125022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=d9LVWUx3QAHpZYyD3cauZk6G8x4BQBbubPL8d4eOIEh+NnsyGXkqrnx3lPIN8Hveg0Cm1T
	y9/9K5PvGvVq4xqMA7u7SB2oHrzH5Np6SOZ285EEJdfjgAdvr2d2CTbnQSHwjzC4FO/hMT
	Y+RXo2qQF7Kuo/UWSdqAde29yg9Tb8M=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-6BHFSPibP12lbh6PgODvBw-1; Tue, 1 Dec 2026 11:37:00 +0000
X-MC-Unique: 6BHFSPibP12lbh6PgODvBw-1
X-Mimecast-MFC-AGG-ID: 6BHFSPibP12lbh6PgODvBw_1796125020
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b30ffeb2f5so160195017b3.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 03:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796125020; cv=none;
        d=google.com; s=arc-20260327;
        b=ls01rg7I/5obEldCJnbeOJwZSZg5+unQkkiX/HKIrW9NfODSNZH/4Uv2G1yi5KZ3vD
         6rt8N5Pgxzf04XNjjQJE35JAGBtjAq+QuWC+ZIxTkHC70gaPjdWR/Wde7ntGb3/x0A00
         QLhnG8cVkOe0icOzsQmhAS+0ks28Tzj27aLdMHWq69JoVPabp8u/iEpxDjBvYkov92Mu
         o5BdFlFpi2OYQJ3tetEUPQjyUU+bVA8bhkbVzu6iaTeNYc0JHBdmfoYH5Pk80I5TuSIz
         iiHNk1RsrLPgo2ZsD+uB1UAmKPE6udWLQTMlxxLGRhXGbKNa4FONg0eTNDNf0fqMH/zo
         cS7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        fh=zKKlY3VFpYqQ3ZDTTRfDQZZAyzFpEEw5aaXFYG0ow9c=;
        b=Grg5SlyUneLIpmL3DGyMN6CIzGomWCbEX1v1H5sZxMEaSYPRHHxpBHCJNzMeX3QD3q
         Nr0Z+rdX0BqNO5hKNqs6XCgFbGtx53pyyWAaYpDnEcvTgw8UR9UStzzXH9mR/yp8+IOd
         14rN14c/Nou2E2FtspAr1T6S1gRKjT3YXm7REwqt/d8fwDp6ExRZvMkkrBx6kn9XWKjD
         I0wd1uTUaO5N5RaR580oTXgtIj3jVPmw+o1babSjNys76+nCM5yyWSY65uNua3ga2bxW
         7iLMc2qSAVAWWhVgSHwPmk47+Pnma+XmN9kjjslb33D1LtWFRW5ImNVYdHwMsIJoYVS1
         GdDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796125020; x=1796729820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=XAg7SHivFk9fRLrsTP/wDAPurswXUkau6mi/PvPkIyfPE+vz+Oda0y3mJAZV7aLf4y
         qXP4OZSX7YLoP54MkAsHdFPtWfgrbmZMQffZU8vsia8+nJUVI084lPxDW05dPFIJ6b9X
         AB5v5+/264OzoFYU4amo9bybXjKH4iaOe15U0GLWX0xM+xwcolVIyVRe8QgsFzMlAjzG
         Z3p8KKS4sZ39K72YjVe+9GPbgCLMLEZqEKym1RV0QUKQUbor5MtF7ZJkV7MtyYUM4Rt6
         16vibm0rXugz6Vn0La+HrPM6HdCh94ZPtN6u5qnx0xi42O3E30OMuY5jX2wqzQ1kADmj
         s9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125020; x=1796729820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=LSoMlb0mEDj6UHCS1/CQYmd0IVB2lsI52ASCgFZvXSBV9vJxOIU6KLQijfu6VIUYU8
         xLD6vQS8JvPsuQXetnwZTgsn0EV1VVkfKm4YhleKD+gGoctyPJDOp/aXsib1eBN8j6Q9
         Rp4T4KiKr1cRnY8SF2xxtKdI+D1kwkVvN3oOhODV2q/SarTSgA23QajstfxaoouE5hDE
         XAM0/CSCQly7YTwuc324p82utMjZfFbl3Mlj/ehJ41RRN9xrg0kKpJ/MtiEqkcmqAmT/
         c1RdXzmh7LUgVK2akojw3YQ9Nxy7/cGsyf+nQYm07bik1PC9ZU2ZZ5JWahqduz2MukIw
         ntug==
X-Forwarded-Encrypted: i=1; AL+hErHSyJVkXvvNGmgLNUYf8iwsKGckdY7RP5fsenYEXgDFj7fMDQsn9u/TXpZwXIcNaQFkSU0+Bi1ralrmkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8uvpvX/M9mIby3tK+F8QhKslKWRx7GBxujwdU+VXx0wApz7GGL
	pjDLqryNOGBPCYoTCy/QR3YbB7KixtOUKDi2h3nyLmhpbnFqDdQ5XOeKfw5eTA20L/lBVl+cM7z
	sNW21iXIUML1bKkUdVLTlsizsQhpd4AMOak0PqEPcRkYoBpQhNeetnm7943ScbdsUZfl7AwDRgO
	CFbQLGeJnajE0YpB+lVsdHGzGNk81faUkcNSTRrjs=
X-Gm-Gg: AZFdTZet7k0GLKSwiqoFlLbttoXGOv2XL6zbqUBEYYxzS6ycUohNqP6YoEhYub+6dLH
	da/7gA7kijJF1TWGjJLvDclYQQvx1MoihfKkU//bNnFJYP7ZvpB4WE7bWAaFzdJj5w/1bhJO/Iw
	MA0yFHxat6+TzGbW0Klh7bIbeUy8rVO1cGK6d2pHYC+f90ekFDGBcUwmJEBImNsj5Cc58TrREUt
	Jt346HHXF3oPsbreE3eSLi4pdyJvneLLKdJlaVFSaHnfQ==
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id 00721157ae682-8b5205106b3mr165343767b3.59.1796125020120;
        Tue, 01 Dec 2026 03:37:00 -0800 (PST)
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id
 00721157ae682-8b5205106b3mr165343587b3.59.1796125019646; Tue, 01 Dec 2026
 03:36:59 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201064639.811114-1-huangsj@hygon.cn> <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
In-Reply-To: <aw6GYtXXhsLm3Eox@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Tue, 1 Dec 2026 12:36:48 +0100
X-Gm-Features: Aa3M54olaBzwcv7WV12CLXW3BK83yvgjO1kGM9YUYdNdRlDBztNhulPAVFS-Acc
Message-ID: <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
To: Christoph Hellwig <hch@infradead.org>
Cc: Huang Shijie <huangsj@hygon.cn>, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, axboe@kernel.dk, gnoack@google.com, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, legion@kernel.org, aleksa@amutable.com, 
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org, 
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn, 
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com, 
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:39, Christoph Hellwig <hch@infradead.org> wrote:
> On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> > Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> > reference on the next inode, dropping the lock and then working on the
> > inode.  That sequence is open coded in several places, each with its own
> > subtleties around the inode state checks and the reference count.
> >
> > Add a caller-owned cursor wrapped in a cleanup class, so that the
> > iterator goes out of scope as soon as the loop ends:
> >
> >       for_each_inode(inode, sb) {
> >               /* inode is referenced and unlocked here */
> >       }
>
> I know you've gotten contrary feedback, but all this CLASS and macro
> magic is a complete nightmare.  Compared to a simple interface like
> writeback_iter() this adds tons of gluecode that makes the code really
> hard to understand, even more so when in backtraces after a crash.

The problem is that in some of those loops, we need a custom
precondition checked while the inode is locked. In the
for_each_inode() implementation from this posting, that precondition
is macro expanded. In a writeback_iter() type approach, that
precondition needs to go into a callback, and that is a really, really
bad idea we should rather avoid. A "simple" writeback_iter() interface
simply doesn't work here.

On top of that, we still have evict_inodes() with a
for_each_inode_locked() type loop with an additional precondition that
is checked before the inode is locked, and hook_sb_delete() with a
for_each_inode() type loop with the same kind of precondition. We
could leave those as they are, or we could complicate the iterator
infrastructure to make it fit those cases as well.

> All for the tiny "benefit" of allowing a break or goto out of the loop,
> which isn't even needed in the usual patterns.

I agree that the cleanup class isn't that important here. It could be
taken out again, but that wouldn't actually improve anything; you
would remain just as unhappy with the rest.

So what's the conclusion: that we don't really want to change things
at all? Or that we want to change things towards a filesystem specific
iterator construct as a first step towards eliminating the inodes
list?

Thanks,
Andreas
