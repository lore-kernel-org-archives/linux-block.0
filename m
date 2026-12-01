Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107684;
	b=PDTNJ8Rbfu1uCZO1EKXXPfSlK6/hVNTmpg+tCoAHVw+4pVByWgYDKsrGrIAGRizG7mWI
	 Us9J2kdAyUFSS4hjB9eIdRXbx6XTPKV4VzOisR7zduM3cFBY3wO6f/EXjq/ZgWJuNlhst
	 mxLTAZRIoyowam1zMCb9Zkz034DF8TJWAy1q+nYQvMMit5YpsGNXuEVzVTKdwHn6XGbtI
	 kAgJB4rISqQ+m+sdCtl97VsfxNSD8x5VPLYd3C6r3eB7VX79n8m41DYZr+kqVsXxbScyY
	 aL/EU+lX6IJ4wnJIVbOtfTIfxv6wbTrqXBMI/sp61REW53PVLKtZG4aa0IAij/MA4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107684;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WLuxrxs96DEXyx5DwhT6DNz2OSH2wpQdH7lzOLNgxS0=;
	b=NivvHfYEHjlUvN1PhIksF8rLbez5bTLwe10wcRDK/gI1YnRjhPmAdbmzKXrmncDIHlNa
	 OFeaaTnD8NrA17r0nYnYxXUErlrfEqA1pv6rkDAZ0UpqUmDdLlnB0db9i3+PD0Js9rmBD
	 sfkmDYx5r9TZhOuhyccnEu24VLjq8jztUSIkaYX2b30CvDUVvCrTu/upBW3wrGlrkMf3n
	 jkIWmRnbrv1qOz65jVVwoXTujL9ki3mZHpstXFtGWS9c9p+fkWWgrN6bYueVMl1b8TsA4
	 c/LcZj34migf8ob06ndUotB89J9qzApdxK4hnL7bdze9WSrUOcQY33SN1Qz8xjbJh+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B47AF606A31A;
	Tue,  1 Dec 2026 06:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0H62rhzVcBD;
	Tue,  1 Dec 2026 14:47:59 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0H4v8fzVhfS;
	Tue,  1 Dec 2026 14:47:59 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 842AA327E0ED;
	Tue,  1 Dec 2026 14:46:37 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:49 +0800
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
Subject: [PATCH v5 07/10] block: convert sync_bdevs() to for_each_inode()
Date: Tue, 1 Dec 2026 14:46:36 +0800
Message-ID: <20261201064639.811114-8-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201064639.811114-1-huangsj@hygon.cn>
References: <20261201064639.811114-1-huangsj@hygon.cn>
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

Convert sync_bdevs() to for_each_inode().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 block/bdev.c | 38 +++++---------------------------------
 1 file changed, 5 insertions(+), 33 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index ebc54a3e48a6..c57c1414d75f 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1332,48 +1332,24 @@ void bdev_mark_dead(struct block_device *bdev, bool surprise)
  * gendisk that otherwise looks a lot like a safe device removal.
  */
 EXPORT_SYMBOL_GPL(bdev_mark_dead);
 
 void sync_bdevs(bool wait)
 {
-	struct inode *inode, *old_inode = NULL;
-
-	spin_lock(&blockdev_superblock->s_inode_list_lock);
-	list_for_each_entry(inode, &blockdev_superblock->s_inodes, i_sb_list) {
-		struct address_space *mapping = inode->i_mapping;
-		struct block_device *bdev;
+	struct inode *inode;
 
-		spin_lock(&inode->i_lock);
-		if (inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW) ||
-		    mapping->nrpages == 0) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&blockdev_superblock->s_inode_list_lock);
-		/*
-		 * We hold a reference to 'inode' so it couldn't have been
-		 * removed from s_inodes list while we dropped the
-		 * s_inode_list_lock  We cannot iput the inode now as we can
-		 * be holding the last reference and we cannot iput it under
-		 * s_inode_list_lock. So we keep the reference and iput it
-		 * later.
-		 */
-		iput(old_inode);
-		old_inode = inode;
-		bdev = I_BDEV(inode);
+	for_each_inode(inode, blockdev_superblock,
+		       inode->i_mapping->nrpages != 0) {
+		struct block_device *bdev = I_BDEV(inode);
 
 		/*
 		 * The inode does not keep the gendisk of a partition alive, the
 		 * device does.
 		 */
-		if (!kobject_get_unless_zero(&bdev->bd_device.kobj)) {
-			spin_lock(&blockdev_superblock->s_inode_list_lock);
+		if (!kobject_get_unless_zero(&bdev->bd_device.kobj))
 			continue;
-		}
 
 		mutex_lock(&bdev->bd_disk->open_mutex);
 		if (!atomic_read(&bdev->bd_openers)) {
 			; /* skip */
 		} else if (wait) {
 			/*
@@ -1385,17 +1361,13 @@ void sync_bdevs(bool wait)
 			filemap_fdatawait_keep_errors(inode->i_mapping);
 		} else {
 			filemap_fdatawrite(inode->i_mapping);
 		}
 		mutex_unlock(&bdev->bd_disk->open_mutex);
 		put_device(&bdev->bd_device);
-
-		spin_lock(&blockdev_superblock->s_inode_list_lock);
 	}
-	spin_unlock(&blockdev_superblock->s_inode_list_lock);
-	iput(old_inode);
 }
 
 /*
  * Handle STATX_{DIOALIGN, WRITE_ATOMIC} for block devices.
  */
 void bdev_statx(const struct path *path, struct kstat *stat, u32 request_mask)
-- 
2.34.1


