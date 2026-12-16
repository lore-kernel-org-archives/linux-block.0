Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=L54IoXntPQaMoqOhYtZb0Yat6xcz0yGIuKGEzDVcTa60kvdw6BbkBxuDxLeqjhP39hDy
	 xkbpKCMddapXFezcPGDA07Vc58TEj6V5JK6Gc8DUrOMCJ0ktQtkOK03Pmcn+9eJkw+Bdq
	 OpmhMzgzz9JuBOAVa6mwCDIootsvgE75JS+dV7vpntrEQnbgnSSCS+yD1PRyXqFSXhyAf
	 iX2RY6ZmtuJtnhd6TmevblzhosMc7AiGMfCDu4BcyWIRNePUgl/DtO69qazwnrzEb+MZ6
	 UxiC/ORvWMfKs/fISfu/zJzHe41r3ENQl2R2ZS8OPZ0J/sqPyMB1yTf1H9vXdX7XqJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=bnVc2iZ+AKCcaLO+3w2JgCP51otM8IMz7zYm36rlpXc=;
	b=fLnkRFuZRF3s5QNl5dUqnqXr/dBJ/D/k3IY5by/coCDrtX476NpX0fLgVhRGJTfz1BEL
	 mzfydwf9g5Z4vYcawzRXjEWO0kRoNYFuLt7rPuGdTHjEjqNJMUOa7ZXspJsrHhbCwYQ3g
	 PE2CLP6hG5gGbsiNwCvaTG1ea7G8BqGrqmA1va46/zqMKVOzL6fXq18nUzDf4qaNrqfNs
	 yyyZCcD8MICvetRGguufYHOiTBaXRhwIxOLzRTkEjzeQLiL6+59fUCYT138gvBn9yyfvk
	 BBVslLZQG6oCY2F0WVHc86lxlVY+6d9TlbzZm+0sLPww/BfjWj9YhYLat5QvB5+cM/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43C96606A321;
	Wed, 16 Dec 2026 02:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFl3FmzzTTKp;
	Wed, 16 Dec 2026 10:16:11 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFj3QLDzTTKq;
	Wed, 16 Dec 2026 10:16:09 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 0440F33D5F0E;
	Wed, 16 Dec 2026 10:14:21 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:07 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>, <jack@suse.cz>,
	<hch@infradead.org>, <agruenba@redhat.com>, <axboe@kernel.dk>
CC: <gnoack@google.com>, <paul@paul-moore.com>, <jmorris@namei.org>,
	<serge@hallyn.com>, <legion@kernel.org>, <aleksa@amutable.com>,
	<libaokun@linux.alibaba.com>, <ebiggers@kernel.org>, <djwong@kernel.org>,
	<sandeen@redhat.com>, <zhongyuan@hygon.cn>, <fangbaoshun@hygon.cn>,
	<yingzhiwei@hygon.cn>, <wujianyong@hygon.cn>, <shijie8@gmail.com>,
	<wangfengyu@hygon.cn>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-block@vger.kernel.org>,
	<gfs2@lists.linux.dev>, Huang Shijie <huangsj@hygon.cn>
Subject: [PATCH v6 0/5] vfs: add sb_inode_iter_next()
Date: Wed, 16 Dec 2026 10:15:56 +0800
Message-ID: <20261216021601.2270609-1-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)

Walking sb->s_inodes needs sb->s_inode_list_lock, a reference on the
next inode, and the lock dropped before the caller can work on the
inode.  That sequence is open coded in several places, each with its own
subtleties around rescheduling and iput().

Replace these walks with a caller-owned cursor iterator:

        struct sb_inode_iter iter = {
                .sb             = sb,
                .eligible       = ...,
        };
        struct inode *inode;

        while ((inode = sb_inode_iter_next(&iter))) {
                /* inode is referenced and unlocked here */
        }
        sb_inode_iter_end(&iter);

sb_inode_iter_next() takes sb->s_inode_list_lock, checks the inode state
under inode->i_lock, takes a reference with __iget(), drops the lock and
returns the inode.  The returned inode is referenced and unlocked.
Because the cursor inode is referenced, it cannot be unlinked from
sb->s_inodes, so the walk resumes from it on the next call.  The caller
owns the iterator and calls sb_inode_iter_end() to release the last
reference.  sb_inode_iter_next() returns NULL once the walk is over.

Callers that need to filter inodes can provide iter->eligible, which is
called with inode->i_lock held, after the state checks and before taking
the reference.  A rejected inode is skipped without paying for the
reference round-trip.

Two walks are intentionally left as they are.  evict_inodes() only takes
inodes whose reference count has already reached zero, pins each one by
setting I_FREEING, and runs dispose_list() with the list lock dropped.
landlock's hook_sb_delete() needs its own ihold()/iput_not_last()
protocol.

  Patch 1 adds sb_inode_iter_next().
  Patch 2-5 convert the callers that can use referenced inodes:
          sync_bdevs(), drop_pagecache_sb(), add_dquot_ref() and
          gfs2_evict_inodes().


BTW:
  This series is based on v7.4-rc7, and applies on top of the last commit
  of that base, which is the small patch this series depends on:

      v7.4-rc7-15-gcb5abdb0796e
      commit cb5abdb0796e ("fs/drop_caches: skip filesystems without page cache writeback")

  That patch was posted as:
      https://lore.kernel.org/all/20260923070116.3226846-1-huangsj@hygon.cn/

v5-->v6:
   -the interface is back to a plain cursor iterator, as Christian
    Brauner asked for: a caller-owned struct sb_inode_iter stepped with
    sb_inode_iter_next() and released with sb_inode_iter_end().  The
    for_each_inode() macros and the cleanup class are gone.

   -there are no flags.  The optional ->eligible() callback is the only
    filter hook; it is called with inode->i_lock held, after the state
    checks and before taking the reference.

   -the jffs2 macro rename patch is gone, because the interface no
    longer defines a for_each_inode() macro.

   -the locked iterator, v5's for_each_inode_locked(), is not included
    in this series, nor are the three walks that used it:
    nr_blockdev_pages(), remove_dquot_ref() and the
    generic_shutdown_super() poison loop.

   -evict_inodes() and landlock's hook_sb_delete() are left at their
    baseline, as agreed.

   v5: https://lore.kernel.org/all/20261201064639.811114-1-huangsj@hygon.cn/
   v4: https://lore.kernel.org/all/20261125091157.1822521-1-huangsj@hygon.cn/
   v3: https://lore.kernel.org/all/20261120031305.3561045-1-huangsj@hygon.cn/
   v2: https://lore.kernel.org/all/20261113115702.586594-1-huangsj@hygon.cn/
   v1: https://lore.kernel.org/all/20261015093854.2082600-1-huangsj@hygon.cn/

Huang Shijie (5):
  vfs: add sb_inode_iter_next()
  block: convert sync_bdevs() to sb_inode_iter
  fs/drop_caches: convert drop_pagecache_sb() to sb_inode_iter
  fs/quota: convert add_dquot_ref() to sb_inode_iter
  gfs2: convert gfs2_evict_inodes() to sb_inode_iter

 block/bdev.c                   | 47 ++++++++----------------
 fs/drop_caches.c               | 40 +++++++++------------
 fs/gfs2/ops_fstype.c           | 29 +++++----------
 fs/quota/dquot.c               | 51 ++++++++++----------------
 fs/super.c                     | 66 ++++++++++++++++++++++++++++++++++
 include/linux/fs/super_types.h | 16 +++++++++
 6 files changed, 139 insertions(+), 110 deletions(-)

-- 
2.53.0


