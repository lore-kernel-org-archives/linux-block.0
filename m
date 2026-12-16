Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=a8pQhFiy1/LD6waJ5BW95S56DzCx0n5fpcF/LuBYERK0dT921w6waBTUBa2+YaxK7Eoc
	 Wm9j3Fe4A8Xf0+aOetA+EwE3EpQH8IRYyJZZ68EQJC0ggNWhPgMb+S4j0RkmwwLhBPle6
	 ut79NopuOde+i/TS3EKblAgjZndtiYaxFCLboCB8MfT+Bc0XlrKJEcoFO3rS9JZokIbWb
	 PIB2KrLOZ5UEpAGqWeYUBrGA17trS//m3zEZJAB1cSldEIm5bug5Z0WY+nV+Bsm7B8TMK
	 yjVrXOlaUUVlAxDPrd+YnklmuNdaYenmVosFdf0Qrcslt5XyxEVC6OE+IBJFbOiv1ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ehQeMh+UqYy7uIg0L4ebE7kH0a7Qux9OZnXiAzQQqe4=;
	b=OgRzg37GF/K7EKt6/oAWPqVj+WS09+dKrLfLObaqhHef7xQ6RlKYI0dCOTRlhgcC0raG
	 enP41V/0f/7E4mCn9ZSIPqNkq/PqIjEQ60P1YnDVYnqJzJr7S3mwOtwjx33CG8X+eN5x9
	 mC4QLzK9Z+NE0SqfPaaSdnvfTMPy+kjSrOd4/vZb+7v0wOtKJ6f3Uo/+TWCgXIky7s369
	 h05nuj0pp8os5Dj3hypMXOKHzstK3qNAP1sX9B4O3sRno4bLpquwJju5X4KdaJqi1o9z4
	 GpaEzUpPgQvlgRLOyQFzw7e+3bn+Sg+UGyI9LYSnQ9GCxwtgs+YE749erMYMQ6+xo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5AA1606A326;
	Wed, 16 Dec 2026 02:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AA1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFp3FsbzTTKy;
	Wed, 16 Dec 2026 10:16:14 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFn5km5zVbqZ;
	Wed, 16 Dec 2026 10:16:13 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 5414631FA171;
	Wed, 16 Dec 2026 10:14:25 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:12 +0800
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
Subject: [PATCH v6 2/5] block: convert sync_bdevs() to sb_inode_iter
Date: Wed, 16 Dec 2026 10:15:58 +0800
Message-ID: <20261216021601.2270609-3-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216021601.2270609-1-huangsj@hygon.cn>
References: <20261216021601.2270609-1-huangsj@hygon.cn>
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

Convert sync_bdevs() to sb_inode_iter.
No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 block/bdev.c | 47 ++++++++++++++---------------------------------
 1 file changed, 14 insertions(+), 33 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index c9a3d7832c42..7d35e142ebb1 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1333,50 +1333,34 @@ void bdev_mark_dead(struct block_device *bdev, bool surprise)
  * that needs this for historical reasons. For example, the DASD driver has
  * historically had a shutdown to offline mode that doesn't actually remove the
  * gendisk that otherwise looks a lot like a safe device removal.
  */
 EXPORT_SYMBOL_GPL(bdev_mark_dead);
 
+static bool sync_bdev_eligible(struct inode *inode, void *priv)
+{
+	return inode->i_mapping->nrpages != 0;
+}
+
 void sync_bdevs(bool wait)
 {
-	struct inode *inode, *old_inode = NULL;
+	struct inode *inode;
+	struct sb_inode_iter iter = {
+		.sb		= blockdev_superblock,
+		.eligible	= sync_bdev_eligible,
+	};
 
-	spin_lock(&blockdev_superblock->s_inode_list_lock);
-	list_for_each_entry(inode, &blockdev_superblock->s_inodes, i_sb_list) {
-		struct address_space *mapping = inode->i_mapping;
-		struct block_device *bdev;
-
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
+	while ((inode = sb_inode_iter_next(&iter))) {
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
@@ -1388,17 +1372,14 @@ void sync_bdevs(bool wait)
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
+	sb_inode_iter_end(&iter);
 }
 
 /*
  * Handle STATX_{DIOALIGN, WRITE_ATOMIC} for block devices.
  */
 void bdev_statx(const struct path *path, struct kstat *stat, u32 request_mask)
-- 
2.53.0


