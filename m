Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114035;
	b=4EWWyKANRYjfN/nvKdrMVtzeR7XK/Z5R1zQqbaXZZzcIQyhlbXx/YnToP6vpkfM5YHoq
	 pAIP8RqUwK4UXOoIAxYPv4Yn+ysfVM6I4l+oTf/W09Xd4mJh6mTkF17c8+DgbuZBTWT78
	 oqAjJ4qiVqTs99gEo+bLtAxOWbO875TAJtDOgaNitUizRwEQNi5N9fI857itqLCKkBIic
	 k66jAMKrazq6Zt+TKGaRT+GnF8LBjBV6L63hbAFHTA4p1yJtJw+8emJg/3pHg6o+uBwKP
	 vAb5XvXXYao1jMvAqLeKoS9641/gDda8YxPy7phDmSQeo1CU5+0T9dvqGeeIpyzHNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114035;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=rS9Itse1HlbRnG5gKSOMDq4qFjIOfM9bL/SQXeKSTBk=;
	b=XMCm2VCFIwRw4O7ATvJKWICV5XNQ3iBU6g6NPNWbJ1IvQ3q8Ik4LWu1QtZLvjbB5vFUj
	 xojmqEG90PU896O0R2mY0EIn6qsXWh2YNRKfJIKxcHsuGx+8owf7DO4lDZZ3wRGa6tfCD
	 4AFVMAW/belQbdt3Tn+9fFG2tPxPopPdxu/NliL+MD0XkoG7aZs9BqRJvGfJd1TW9Pmku
	 o1cjM0k0mzidweXgTWHn1a+PxVSpSa87CHAMsaHIlCexAJkVYQpPULoqhIbHk5QJm0pNm
	 l8EBDzA9avLJdXBPh9e767o1ZIIJPihumepE0YS1rEBLPE68lnBcTEwyNaNojKRQ8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJDN71uw;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA29606A331;
	Tue,  1 Dec 2026 08:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA29606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJDN71uw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=rS9Itse1HlbRnG5gKSOMDq4qFjIOfM9bL/SQXeKSTBk=; b=IJDN71uwj4OTCbipRVZ8iedOCX
	pt3lZT7QWlWPsBn3NqWZhNnEYzob1NMWXEhMZEBsLqbRmqtZnCcwYpfbgTc+7q6iaIvVAbqwrQY5n
	bBVoX3WyXQfOBlnYYujQhVq1AijihVzq+fI2rAn/1NL92va3luAvaEruVafXBeOzTeWiCRVHasQOr
	uHs80TeWJGo0rxKE544WmeZgCp/A4c4MMe6tusFAsbH4d5fJvNSzoPm5aU9EyModo/46Oj/KxsvUF
	mRqXy5sfaCHUmn9APUmTAvOUALo+tiWMGDm1wxBFD1nzhJclxJQqqc3NMYGKUuGtPYWxcXaygw5Jb
	H60yH2nA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJIw-000000071pN-4Awv;
	Tue, 01 Dec 2026 08:33:39 +0000
Date: Tue, 1 Dec 2026 00:33:38 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Huang Shijie <huangsj@hygon.cn>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
	hch@infradead.org, agruenba@redhat.com, axboe@kernel.dk,
	gnoack@google.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, legion@kernel.org, aleksa@amutable.com,
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org,
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn,
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com,
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
Message-ID: <aw6GYtXXhsLm3Eox@infradead.org>
References: <20261201064639.811114-1-huangsj@hygon.cn>
 <20261201064639.811114-3-huangsj@hygon.cn>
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
In-Reply-To: <20261201064639.811114-3-huangsj@hygon.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> reference on the next inode, dropping the lock and then working on the
> inode.  That sequence is open coded in several places, each with its own
> subtleties around the inode state checks and the reference count.
> 
> Add a caller-owned cursor wrapped in a cleanup class, so that the
> iterator goes out of scope as soon as the loop ends:
> 
> 	for_each_inode(inode, sb) {
> 		/* inode is referenced and unlocked here */
> 	}

I know you've gotten contrary feedback, but all this CLASS and macro
magic is a complete nightmare.  Compared to a simple interface like
writeback_iter() this adds tons of gluecode that makes the code really
hard to understand, even more so when in backtraces after a crash.

All for the tiny "benefit" of allowing a break or goto out of the loop,
which isn't even needed in the usual patterns.

