Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301442;
	b=HZA/IdyRGnyZmxCubv0abiH0yb3raJUAScD72oJjhOlN0ksy8RFkoYW/GPKcEIxldQda
	 21kQftBV9mvhw/va3ynXqqyohwButEd66ikrIW9X35MX9Z/9kHGLbYiAbe16iPWUHjx9H
	 yOVOWMXH7U8Mv7kqqJv3+0XSbGMHzrkE4dO/+ymkkQYZ/9FKy2N4m+V3S6cG5i5uFnQWq
	 XB3V6YKZvoQ/xFzs+L+JOfmjxvrc9E3Es0U6/3nt7P7Irof7uhZLSwY4eXjbyN/0hJ44Z
	 bVGOuQfnr5CxBz0w1R9dVfBpZXzt24h/Tm4Lef7FGsYNA8GEveTrAO8mpMJnoJN5/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301442;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=b62ttaTqGnFQb4ou7VAxBHZhjo9O4M0qRk5f9ssY/Hs=;
	b=Mf2O2FPQ22DJkZ4Hrq3vs0tTYKTNBkkkwSXnOcx5/7m9QISSvg+JZlYChNPy1ygFOIBz
	 2OYmXRZwKmL/AcgZtnwMH7UmkB+Zk/GATUosnoopGH2x4eOguxxHeTNl+iKToULw58THI
	 4jJJV6MNsAY0ByjoMBK1+3ddF/u7mvNtmOGSLX0esFC6ZCViC3OUhAbIt3p0T8QPrZeRg
	 w5+eNFD/HOIRfh722huxpRZcSCz5OdD7wyNl/+XvyrTslGCEIo6AiE6uwKsgvmJhximM9
	 SQ8FbMo4SfbRSvVoQ4JmDiIgM75YVqasgPyAHNa4gQgh4ryOgkaYKNiND5ocgDSVvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 893CC606A31F;
	Tue, 15 Dec 2026 02:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpLT06ZMDzg1cV;
	Tue, 15 Dec 2026 10:23:48 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpLSy5kKXzg1cV;
	Tue, 15 Dec 2026 10:23:46 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 1BE7C3392CE9;
	Tue, 15 Dec 2026 10:22:00 +0800 (CST)
Received: from hsj-2U-Workstation (172.19.24.226) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 15 Dec
 2026 10:23:45 +0800
Date: Tue, 15 Dec 2026 10:23:43 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: Christian Brauner <brauner@kernel.org>
CC: Andreas Gruenbacher <agruenba@redhat.com>, Christoph Hellwig
	<hch@infradead.org>, <viro@zeniv.linux.org.uk>, <jack@suse.cz>,
	<axboe@kernel.dk>, <gnoack@google.com>, <paul@paul-moore.com>,
	<jmorris@namei.org>, <serge@hallyn.com>, <legion@kernel.org>,
	<aleksa@amutable.com>, <libaokun@linux.alibaba.com>, <ebiggers@kernel.org>,
	<djwong@kernel.org>, <sandeen@redhat.com>, <zhongyuan@hygon.cn>,
	<fangbaoshun@hygon.cn>, <yingzhiwei@hygon.cn>, <wujianyong@hygon.cn>,
	<shijie8@gmail.com>, <wangfengyu@hygon.cn>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-block@vger.kernel.org>,
	<gfs2@lists.linux.dev>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
Message-ID: <ayCkr6j7Oma1HxrG@hsj-2U-Workstation>
References: <20261201064639.811114-1-huangsj@hygon.cn>
 <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
 <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
 <20261214-zupft-beinbruch-arztbesuch-4483b55a9075@brauner>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214-zupft-beinbruch-arztbesuch-4483b55a9075@brauner>
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)

在 Mon, Dec 14, 2026 at 12:47:50PM +0100，Christian Brauner 写道：
> On Tue, Dec 01, 2026 at 12:36:48PM +0100, Andreas Gruenbacher wrote:
> > The problem is that in some of those loops, we need a custom
> > precondition checked while the inode is locked. In the
> > for_each_inode() implementation from this posting, that precondition
> > is macro expanded. In a writeback_iter() type approach, that
> > precondition needs to go into a callback, and that is a really, really
> > bad idea we should rather avoid. A "simple" writeback_iter() interface
> > simply doesn't work here.
> 
> I don't think a callback is that bad here. It's also what Jan could get behind
> on v1 (cf. [1]). That way drop_pagecache_sb() can keep skipping inodes without
> pages without a pointless __iget()/iput() roundtrip. It isn't a callback that
> does the actual work for the caller.
> 
> > On top of that, we still have evict_inodes() with a
> > for_each_inode_locked() type loop with an additional precondition that
> > is checked before the inode is locked, and hook_sb_delete() with a
> > for_each_inode() type loop with the same kind of precondition. We
> > could leave those as they are, or we could complicate the iterator
> > infrastructure to make it fit those cases as well.
> 
> Leave them as they are for now. They look at i_count before they take
> i_lock and Jan already said that evict_inodes() is special enough to
> leave it alone.
> 
> > So what's the conclusion: that we don't really want to change things
> > at all? Or that we want to change things towards a filesystem specific
> > iterator construct as a first step towards eliminating the inodes
> > list?
> 
> Neither. Let's go back to the plain iterator I sketched on v2 (cf. [2])
> that v4 implemented but without the cleanup class and without the
okay.

I will remove the cleanup class and the flags for v6.

Thanks
Huang Shijie

> flags. So it takes s_inode_list_lock, grabs a reference to the next
> eligible inode, drops the lock again and hands the inode out:
> 
> 	while ((inode = sb_inode_iter_next(&iter))) {
> 		/* inode is referenced and unlocked */
> 	}
> 	sb_inode_iter_end(&iter);
> 
> with the optional ->eligible() callback from above as the only extra.
> 
> [1]: https://lore.kernel.org/all/wrknznlm52ffratfpdoe3otqhkgyd45vgmvtjkixrvurwpplyu@sfpz3yiwhidy
> [2]: https://lore.kernel.org/all/20261120-mitverantwortlich-drehbaren-kantholz-241300d20168@brauner
> 

