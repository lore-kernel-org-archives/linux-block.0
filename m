Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107626;
	b=15GXwdYyCrl61+i6m/myuW8N18vWN6p3HPUn4dPxdcmqsqj1FFYwr1opoXjfCZoYuqdo
	 EjWV0+yysMedmPnK0nJnnaiveHJMBBjo+fhJKBDekjJSvnowl5goy2XhMDmHRw5+Wu8hF
	 h9nraRVf9K5xIt/gbPhIWsJOCzTV4SuulFZhfb4XFsuFPHN3ILv+btEL7exHoAUO2R/yP
	 4m824w5AUf+imdYRDzzJtEMz0MQB14ob5P+aYFsXrChDerYnJKceaYc1kQhFpuzLEzCD9
	 3k8msN7rFNWvUYD7Qk8FmdbYIztaQu7m9GaydLDmMR9/cwn/TorgH4kHMTroi/VTSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107626;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=UlJ+8XVFAwlztIpLcrpu1L3/6OLf+hOyd5CcerVph9A=;
	b=kiVOfeP7vZrxff74EJkElu3j4Cj0AUWGJfZ8uNZXtf0ny7skV9ReKWfIz6BJt1fOrj/B
	 ke86BIWptgEFUPU0R7o6M+y2Ky1eVku4kxdMTCL6Uv3MlK0Lc5O68qmecxRlgmKP8L8Rj
	 9I62trDAZec/lLqN3t0Ub0ZUidjRvJKiqLgGUwPzT9uWSv2yTMl7XiG04O6AAobF/nkn3
	 MYDF8BMGIOfyswg7pqNm2pmHxupXukRCD381U5ZH9JdmwRAm8RTaooinUOzlU2ZGjAbIo
	 cj94VqcpsDA1/LpSc+kNLZcL37gxZQ6gt86vX17gkFdahCW5jreWlL9E4sqZ6dq/JCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9507A606A320;
	Tue,  1 Dec 2026 06:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9507A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrz460p7zVcB5;
	Tue,  1 Dec 2026 14:46:56 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrz34w4HzVcB5;
	Tue,  1 Dec 2026 14:46:55 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 84289327E0C6;
	Tue,  1 Dec 2026 14:45:33 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:46:48 +0800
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
Subject: [PATCH v5 00/10] vfs: add for_each_inode()
Date: Tue, 1 Dec 2026 14:46:29 +0800
Message-ID: <20261201064639.811114-1-huangsj@hygon.cn>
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

Two macros replace the open-coded sb->s_inodes walks in the VFS.  The
details stay inside the macro while the loop itself is written by the
caller, so ending the walk early needs nothing special:

        for_each_inode(inode, sb) {
                /* inode is referenced and unlocked here */
        }

        for_each_inode(inode, sb, cond) {
                /* cond was true for this inode */
        }

        for_each_inode_locked(inode, sb) {
                /* the list lock is held here */
        }

The first two forms take a reference on each inode and drop
sb->s_inode_list_lock before the body runs.  @cond is expanded at the
call site, so it can use the caller's own variables, and it sees the
candidate in @inode.  It is evaluated with both sb->s_inode_list_lock
and inode->i_lock held, and before the reference is paid for, so it may
look at state that is only valid while the inode is locked.

The iterator is a cleanup class, so it goes out of scope as soon as the
loop ends, including through break and return.

for_each_inode_locked() serves the walks that must not take a reference.
It keeps sb->s_inode_list_lock held for the whole walk, so the body has
an existence guarantee only, runs in atomic context, and has to do its
own inode state checks.

Two walks are intentionally left as they are.  evict_inodes() only takes
inodes whose reference count has already reached zero, pins each one by
setting I_FREEING, and runs dispose_list() with the list lock dropped.
landlock's hook_sb_delete() needs its own ihold()/iput_not_last()
protocol.

  Patch 1 renames the jffs2 local for_each_inode() macro out of the way.
  Patch 2 adds for_each_inode().
  Patch 3 adds for_each_inode_locked().
  Patch 4-6 convert the callers which cannot use referenced inodes
          (nr_blockdev_pages(), dquot removal and the
          generic_shutdown_super() poisoning loop).
  Patch 7-10 convert the remaining callers (sync_bdevs,
          drop_pagecache_sb, add_dquot_ref and gfs2_evict_inodes()).


BTW:
  This series is based on v7.4-rc4, and applies on top of the last commit
  of that base, which is the small patch this series depends on:

      v7.4-rc4-588-gaf7b783302f2
      commit af7b783302f2 ("fs/drop_caches: skip filesystems without page cache writeback")

  That patch was posted as:
      https://lore.kernel.org/all/20260923070116.3226846-1-huangsj@hygon.cn/

v4-->v5:
   -the interface is redone as macros that expand to a for loop, as
    Andreas asked for.  The caller-owned cursor of v4, along with
    sb_inode_iter_next(), is gone.

   -there are no flags.  The walks that need something other than a
    referenced inode get their own macro instead of a flag.

   -there is no error channel: a caller that wants to stop simply breaks
    out of the loop.

   -the precondition is passed as the third argument of for_each_inode()
    and expanded in place, so it can use the caller's local variables
    without a context argument.

   -evict_inodes() and landlock's hook_sb_delete() are left at their
    baseline, as agreed.

   -the jffs2 local macro is renamed in a separate patch, so that the
    generic macro can be introduced without touching that file again.

   v4: https://lore.kernel.org/all/20261125091157.1822521-1-huangsj@hygon.cn/
   v3: https://lore.kernel.org/all/20261120031305.3561045-1-huangsj@hygon.cn/
   v2: https://lore.kernel.org/all/20261113115702.586594-1-huangsj@hygon.cn/
   v1: https://lore.kernel.org/all/20261015093854.2082600-1-huangsj@hygon.cn/

Huang Shijie (10):
  jffs2: rename the local for_each_inode() macro
  vfs: add for_each_inode()
  vfs: add for_each_inode_locked()
  block: convert nr_blockdev_pages() to for_each_inode_locked()
  fs/quota: convert remove_dquot_ref() to for_each_inode_locked()
  fs: convert generic_shutdown_super() poison loop
  block: convert sync_bdevs() to for_each_inode()
  fs/drop_caches: convert drop_pagecache_sb() to for_each_inode()
  fs/quota: convert add_dquot_ref() to for_each_inode()
  gfs2: convert gfs2_evict_inodes() to for_each_inode()

 block/bdev.c         |  43 ++------------
 fs/drop_caches.c     |  31 +++--------
 fs/gfs2/ops_fstype.c |  26 ++-------
 fs/jffs2/build.c     |  12 ++--
 fs/quota/dquot.c     |  42 ++------------
 fs/super.c           |   4 +-
 include/linux/fs.h   | 130 +++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 162 insertions(+), 126 deletions(-)

-- 
2.34.1

