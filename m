Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419717;
	b=1BhEGJn4vLniJkdpZiC86rGIpnHLrA+/CVRKjo4H0/Qbne9NegTb52qyfeGUyqdnSZtK
	 M1l0kT4FLTPz+bjFJRfGBv4/+TUXde7eFlt/9A7R8e7NdGFrIoKYZ2OFjpV92wEq/sdXp
	 SbdlPpI4G6cx1sY9dkZU7Dq+aJ939xMhfvLZah+Ndl/5a/jB6W5OZrZBc2IObjR3mriK9
	 fYCwD1kMIBRjY/UBqZi6RUDM50rweryHa/FoeeenEDeXqRe0PBbXWj8RaqiJUpve/Gluz
	 1eujfh+zNzE/urzePOzVs5lRdDe03h4HP59K0nAMoqhkS2YUU2aSGnWEzF7a+v8mf2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419717;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=7GQkW75RJ53DIcy0IcEskfvLRKKHGM0vKBtIGDgmSQs=;
	b=RWpKe4WJmqxZxC5OTqOztocugLnXqNnut9booFJQ8St3F/F9QKZL6As7RKtZl7V0/ujD
	 uGFhR1trBHS1/8QMQTux/GsjmKyI9ePxHZ3mIEw4oNR1z7del5cTSSwpReNgkOVr2Az0S
	 KN0pi9q3LXb98R4tetOHChAChlV2g70tr0pe37/v/lVbBMCqlcRxp73Y3ptMX6PErxuux
	 yEVIBAQygDlUaVu6d3rjB3AAzpq0cUNkPE2y6lYPbVVLsJi+SL3oYw9+44NEvBbEUzwc/
	 S/OpjcKJBFtrP0Qi+zRIokskIff6S7t5ST77+NahnD5bW+LjC1oL44j+2OgDu4bRQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C923606A32E;
	Mon, 28 Dec 2026 01:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C923606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJ2M4Xs8z4cpL;
	Mon, 28 Dec 2026 09:01:47 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v5 3/3] rbd: add "full-force" unmap option
Date: Mon, 28 Dec 2026 09:01:45 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261228010145.4114807-1-dlzhangak@isoftstone.com>
References: <20261228010145.4114807-1-dlzhangak@isoftstone.com>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:01:47 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B4FA.000 by FangMail milter!
X-FangMail-Envelope: 1798419707/4jyJ2M4Xs8z4cpL/6B31B4FA.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798419707.6B31B4FA.000
X-FangMail-Outinfo: 1798419707/6B31B4FA.000/4jyJ2M4Xs8z4cpL/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798419709.6B31B4FA.000.4jyJ2M4Xs8z4cpL@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B4FA.000/4jyJ2M4Xs8z4cpL

Currently there is no way to unmap an already mapped rbd device if the
Ceph cluster becomes permanently inaccessible while I/O or
lock/watch/mon requests are in flight, because "force" still waits for
running requests to complete.

Add a "full-force" option to /sys/bus/rbd/remove{,_single_major} that
implies "force" and aborts all in-flight and new requests for the
target device (and its parent chain):

- Allocate a per-device ceph_abort_ctx and per-device I/O workqueue
  (io_wq, replacing the global rbd_wq) shared across its parent chain so
  local abortion only cancels requests belonging to the target device
  and sibling mappings blocked on lock acquisition cannot starve its I/O
  workers during blk_mq_freeze_queue().
- Add RBD_DEV_FLAG_ABORTING and rbd_dev_abort() to fail new and
  in-flight I/O, cancel watch and unlock locally, and rescue mappings
  already stuck in RBD_DEV_FLAG_REMOVING from a prior normal or "force"
  unmap.  Writes that fail with EIO may still reach the image if the
  OSDs receive them before the client is blocklisted.
- Keep rbd_dev on rbd_dev_list until rbd_dev_image_release() completes
  so a rescue "full-force" write can still locate a device stuck in
  teardown.  As a side effect, a concurrent remove during teardown now
  returns -EBUSY (for a plain remove if the device is still open) or
  -EINPROGRESS (for a plain remove if not open, or a "force" remove)
  instead of -ENOENT.  Also, widening opt_buf from 6 to 16 bytes means
  malformed options like "<id> forceXYZ" (previously truncated to
  "force") are now rejected with -EINVAL.
- Skip network unlock and unwatch even on a healthy cluster: any held
  watch stays on the OSD until it times out, while any held exclusive
  lock remains until the next lock owner breaks it and blocklists the
  client address (affecting sibling mappings that shared the client
  before "full-force", regardless of whether a subsequent remap uses
  "noshare").
- Switch rbd_unregister_watch() to ceph_osdc_wait_notifies_ctx() and
  remove the now-unused ceph_osdc_flush_notifies().

Link: https://tracker.ceph.com/issues/47808
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 Documentation/ABI/testing/sysfs-bus-rbd |  29 ++-
 drivers/block/rbd.c                     | 245 ++++++++++++++++++------
 include/linux/ceph/osd_client.h         |   1 -
 net/ceph/osd_client.c                   |  11 --
 4 files changed, 210 insertions(+), 76 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-rbd b/Documentation/ABI/testing/sysfs-bus-rbd
index 417a2fe21be1..e99569892b5b 100644
--- a/Documentation/ABI/testing/sysfs-bus-rbd
+++ b/Documentation/ABI/testing/sysfs-bus-rbd
@@ -23,17 +23,44 @@ Contact:	Sage Weil <sage@newdream.net>
 Description:
 		(WO) Remove rbd block device.
 
-		Usage: <dev-id> [force]
+		Usage: <dev-id> [force|full-force]
 
 		Example::
 
 		 $ echo 2 > /sys/bus/rbd/remove
+		 $ echo "2 full-force" > /sys/bus/rbd/remove
 
 		Optional "force" argument which when passed will wait for
 		running requests and then unmap the image. Requests sent to the
 		driver after initiating the removal will be failed. (August
 		2016, since 4.9.)
 
+		Optional "full-force" argument which implies "force" and
+		additionally aborts all in-flight I/O, exclusive lock, watch,
+		and monitor requests for an already mapped device, allowing
+		it to be unmapped even when the cluster is permanently
+		inaccessible (discarding any dirty pages).  It does not apply
+		to a device whose initial map has not finished yet.
+
+		Writes that fail with EIO after "full-force" may still reach
+		the image if the OSDs receive them before the client is
+		blocklisted (and without exclusive-lock, nothing blocklists
+		the client).
+
+		"full-force" skips network unlock and unwatch even when the
+		cluster is healthy.  Any held watch stays on the OSD until it
+		times out, while any held exclusive lock remains until the
+		next lock owner breaks it and blocklists the client address.
+		If other mappings share that ceph_client (i.e., the images
+		were not mapped with "noshare" before "full-force"), that
+		blocklist takes down those sibling mappings too: remapping
+		the image on the same host without "noshare" fails with
+		ESHUTDOWN and fails I/O on the siblings, while remapping with
+		"noshare" succeeds for the new map but still blocklists the
+		old client and fails I/O on the siblings.  Only mapping with
+		"noshare" beforehand isolates sibling mappings from each
+		other.
+
 
 What:		/sys/bus/rbd/add_single_major
 Date:		Dec, 2013
diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 3c16b48655b4..be8f749920c8 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -387,6 +387,7 @@ struct rbd_device {
 
 	u32			image_format;	/* Either 1 or 2 */
 	struct rbd_client	*rbd_client;
+	struct ceph_abort_ctx	*abort_ctx;
 
 	char			name[DEV_NAME_LEN]; /* blkdev name, e.g. rbd3 */
 
@@ -430,6 +431,7 @@ struct rbd_device {
 	u64			object_map_flags;
 
 	struct workqueue_struct	*task_wq;
+	struct workqueue_struct	*io_wq;
 
 	struct rbd_spec		*parent_spec;
 	u64			parent_overlap;
@@ -449,6 +451,7 @@ struct rbd_device {
 	/* sysfs related */
 	struct device		dev;
 	unsigned long		open_count;	/* protected by lock */
+	struct completion	remove_done;
 };
 
 /*
@@ -460,6 +463,7 @@ enum rbd_dev_flags {
 	RBD_DEV_FLAG_EXISTS,	/* rbd_dev_device_setup() ran */
 	RBD_DEV_FLAG_REMOVING,	/* this mapping is being removed */
 	RBD_DEV_FLAG_READONLY,  /* -o ro or snapshot */
+	RBD_DEV_FLAG_ABORTING,	/* full-force: abort all IO and state */
 };
 
 static DEFINE_MUTEX(client_mutex);	/* Serialize client creation */
@@ -478,8 +482,6 @@ static struct kmem_cache	*rbd_obj_request_cache;
 static int rbd_major;
 static DEFINE_IDA(rbd_dev_id_ida);
 
-static struct workqueue_struct *rbd_wq;
-
 static struct ceph_snap_context rbd_empty_snapc = {
 	.nref = REFCOUNT_INIT(1),
 };
@@ -1432,6 +1434,7 @@ __rbd_obj_add_osd_request(struct rbd_obj_request *obj_req,
 	list_add_tail(&req->r_private_item, &obj_req->osd_reqs);
 	req->r_callback = rbd_osd_req_callback;
 	req->r_priv = obj_req;
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 
 	/*
 	 * Data objects may be stored in a separate pool, but always in
@@ -1731,7 +1734,8 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 again:
 	ret = ceph_cls_lock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0, NULL);
+			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0,
+			    rbd_dev->abort_ctx);
 	if (ret != -EBUSY || broke_lock) {
 		if (ret == -EEXIST)
 			ret = 0; /* already locked by myself */
@@ -1742,7 +1746,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &oid, &rbd_dev->header_oloc,
 				 RBD_LOCK_NAME, &lock_type, &lock_tag,
-				 &lockers, &num_lockers, NULL);
+				 &lockers, &num_lockers, rbd_dev->abort_ctx);
 	if (ret) {
 		if (ret == -ENOENT)
 			goto again;
@@ -1760,7 +1764,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_break_lock(osdc, &oid, &rbd_dev->header_oloc,
 				  RBD_LOCK_NAME, lockers[0].id.cookie,
-				  &lockers[0].id.name, NULL);
+				  &lockers[0].id.name, rbd_dev->abort_ctx);
 	ceph_free_lockers(lockers, num_lockers);
 	if (ret) {
 		if (ret == -ENOENT)
@@ -1780,10 +1784,13 @@ static void rbd_object_map_unlock(struct rbd_device *rbd_dev)
 	CEPH_DEFINE_OID_ONSTACK(oid);
 	int ret;
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_object_map_name(rbd_dev, CEPH_NOSNAP, &oid);
 
 	ret = ceph_cls_unlock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			      "", NULL);
+			      "", rbd_dev->abort_ctx);
 	if (ret && ret != -ENOENT)
 		rbd_warn(rbd_dev, "failed to unlock object map: %d", ret);
 }
@@ -1841,7 +1848,7 @@ static int __rbd_object_map_load(struct rbd_device *rbd_dev)
 	rbd_object_map_name(rbd_dev, rbd_dev->spec->snap_id, &oid);
 	ret = ceph_osdc_call(osdc, &oid, &rbd_dev->header_oloc,
 			     "rbd", "object_map_load", CEPH_OSD_FLAG_READ,
-			     NULL, 0, pages, &reply_len, NULL);
+			     NULL, 0, pages, &reply_len, rbd_dev->abort_ctx);
 	if (ret)
 		goto out;
 
@@ -2074,6 +2081,7 @@ static int rbd_object_map_update(struct rbd_obj_request *obj_req, u64 snap_id,
 	list_add_tail(&req->r_private_item, &obj_req->osd_reqs);
 	req->r_callback = rbd_object_map_callback;
 	req->r_priv = obj_req;
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 
 	rbd_object_map_name(rbd_dev, snap_id, &req->r_base_oid);
 	ceph_oloc_copy(&req->r_base_oloc, &rbd_dev->header_oloc);
@@ -2747,7 +2755,7 @@ static void rbd_img_schedule(struct rbd_img_request *img_req, int result)
 {
 	INIT_WORK(&img_req->work, rbd_img_handle_request_work);
 	img_req->work_result = result;
-	queue_work(rbd_wq, &img_req->work);
+	queue_work(img_req->rbd_dev->io_wq, &img_req->work);
 }
 
 static bool rbd_obj_may_exist(struct rbd_obj_request *obj_req)
@@ -3468,6 +3476,9 @@ static int rbd_img_exclusive_lock(struct rbd_img_request *img_req)
 	if (!need_exclusive_lock(img_req))
 		return 1;
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)))
+		return -EIO;
+
 	if (rbd_lock_add_request(img_req))
 		return 1;
 
@@ -3686,7 +3697,7 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 	format_lock_cookie(rbd_dev, cookie);
 	ret = ceph_cls_lock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			    RBD_LOCK_NAME, CEPH_CLS_LOCK_EXCLUSIVE, cookie,
-			    RBD_LOCK_TAG, "", 0, NULL);
+			    RBD_LOCK_TAG, "", 0, rbd_dev->abort_ctx);
 	if (ret && ret != -EEXIST)
 		return ret;
 
@@ -3700,21 +3711,27 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 static void rbd_unlock(struct rbd_device *rbd_dev)
 {
 	struct ceph_osd_client *osdc = &rbd_dev->rbd_client->client->osdc;
+	bool aborting = test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
 	int ret;
 
 	WARN_ON(!__rbd_is_lock_owner(rbd_dev) ||
 		rbd_dev->lock_cookie[0] == '\0');
 
-	ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
-			      RBD_LOCK_NAME, rbd_dev->lock_cookie, NULL);
-	if (ret && ret != -ENOENT)
-		rbd_warn(rbd_dev, "failed to unlock header: %d", ret);
+	if (!aborting) {
+		ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid,
+				      &rbd_dev->header_oloc, RBD_LOCK_NAME,
+				      rbd_dev->lock_cookie,
+				      rbd_dev->abort_ctx);
+		if (ret && ret != -ENOENT)
+			rbd_warn(rbd_dev, "failed to unlock header: %d", ret);
+	}
 
 	/* treat errors as the image is unlocked */
 	rbd_dev->lock_state = RBD_LOCK_STATE_UNLOCKED;
 	rbd_dev->lock_cookie[0] = '\0';
 	rbd_set_owner_cid(rbd_dev, &rbd_empty_cid);
-	queue_work(rbd_dev->task_wq, &rbd_dev->released_lock_work);
+	if (!aborting)
+		queue_work(rbd_dev->task_wq, &rbd_dev->released_lock_work);
 }
 
 static int __rbd_notify_op_lock(struct rbd_device *rbd_dev,
@@ -3738,7 +3755,8 @@ static int __rbd_notify_op_lock(struct rbd_device *rbd_dev,
 
 	return ceph_osdc_notify(osdc, &rbd_dev->header_oid,
 				&rbd_dev->header_oloc, buf, buf_size,
-				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len, NULL);
+				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len,
+				rbd_dev->abort_ctx);
 }
 
 static void rbd_notify_op_lock(struct rbd_device *rbd_dev,
@@ -3752,6 +3770,9 @@ static void rbd_notify_acquired_lock(struct work_struct *work)
 	struct rbd_device *rbd_dev = container_of(work, struct rbd_device,
 						  acquired_lock_work);
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_notify_op_lock(rbd_dev, RBD_NOTIFY_OP_ACQUIRED_LOCK);
 }
 
@@ -3760,6 +3781,9 @@ static void rbd_notify_released_lock(struct work_struct *work)
 	struct rbd_device *rbd_dev = container_of(work, struct rbd_device,
 						  released_lock_work);
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_notify_op_lock(rbd_dev, RBD_NOTIFY_OP_RELEASED_LOCK);
 }
 
@@ -3893,7 +3917,8 @@ static struct ceph_locker *get_lock_owner_info(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, RBD_LOCK_NAME,
-				 &lock_type, &lock_tag, &lockers, &num_lockers, NULL);
+				 &lock_type, &lock_tag, &lockers, &num_lockers,
+				 rbd_dev->abort_ctx);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get header lockers: %d", ret);
 		return ERR_PTR(ret);
@@ -3956,7 +3981,7 @@ static int find_watcher(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_list_watchers(osdc, &rbd_dev->header_oid,
 				      &rbd_dev->header_oloc, &watchers,
-				      &num_watchers, NULL);
+				      &num_watchers, rbd_dev->abort_ctx);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get watchers: %d", ret);
 		return ret;
@@ -4038,8 +4063,9 @@ static int rbd_try_lock(struct rbd_device *rbd_dev)
 		rbd_warn(rbd_dev, "breaking header lock owned by %s%llu",
 			 ENTITY_NAME(locker->id.name));
 
-		ret = ceph_monc_blocklist_add(&client->monc,
-					      &locker->info.addr);
+		ret = ceph_monc_blocklist_add_abortable(&client->monc,
+							&locker->info.addr,
+							rbd_dev->abort_ctx);
 		if (ret) {
 			rbd_warn(rbd_dev, "failed to blocklist %s%llu: %d",
 				 ENTITY_NAME(locker->id.name), ret);
@@ -4048,7 +4074,8 @@ static int rbd_try_lock(struct rbd_device *rbd_dev)
 
 		ret = ceph_cls_break_lock(&client->osdc, &rbd_dev->header_oid,
 					  &rbd_dev->header_oloc, RBD_LOCK_NAME,
-					  locker->id.cookie, &locker->id.name, NULL);
+					  locker->id.cookie, &locker->id.name,
+					  rbd_dev->abort_ctx);
 		if (ret && ret != -ENOENT) {
 			rbd_warn(rbd_dev, "failed to break header lock: %d",
 				 ret);
@@ -4110,6 +4137,11 @@ static int rbd_try_acquire_lock(struct rbd_device *rbd_dev)
 		return 0;
 	}
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		ret = -EIO;
+		goto out;
+	}
+
 	ret = rbd_try_lock(rbd_dev);
 	if (ret < 0) {
 		rbd_warn(rbd_dev, "failed to acquire lock: %d", ret);
@@ -4155,7 +4187,11 @@ static void rbd_acquire_lock(struct work_struct *work)
 	}
 
 	ret = rbd_request_lock(rbd_dev);
-	if (ret == -ETIMEDOUT) {
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		down_write(&rbd_dev->lock_rwsem);
+		wake_lock_waiters(rbd_dev, -EIO);
+		up_write(&rbd_dev->lock_rwsem);
+	} else if (ret == -ETIMEDOUT) {
 		goto again; /* treat this as a dead client */
 	} else if (ret == -EROFS) {
 		rbd_warn(rbd_dev, "peer will not release lock");
@@ -4397,7 +4433,7 @@ static void __rbd_acknowledge_notify(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_notify_ack(osdc, &rbd_dev->header_oid,
 				   &rbd_dev->header_oloc, notify_id, cookie,
-				   buf, buf_size, NULL);
+				   buf, buf_size, rbd_dev->abort_ctx);
 	if (ret)
 		rbd_warn(rbd_dev, "acknowledge_notify failed: %d", ret);
 }
@@ -4486,6 +4522,9 @@ static void rbd_watch_errcb(void *arg, u64 cookie, int err)
 {
 	struct rbd_device *rbd_dev = arg;
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_warn(rbd_dev, "encountered watch error: %d", err);
 
 	down_write(&rbd_dev->lock_rwsem);
@@ -4497,7 +4536,9 @@ static void rbd_watch_errcb(void *arg, u64 cookie, int err)
 		__rbd_unregister_watch(rbd_dev);
 		rbd_dev->watch_state = RBD_WATCH_STATE_ERROR;
 
-		queue_delayed_work(rbd_dev->task_wq, &rbd_dev->watch_dwork, 0);
+		if (!test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+			queue_delayed_work(rbd_dev->task_wq,
+					   &rbd_dev->watch_dwork, 0);
 	}
 	mutex_unlock(&rbd_dev->watch_mutex);
 }
@@ -4515,7 +4556,7 @@ static int __rbd_register_watch(struct rbd_device *rbd_dev)
 
 	handle = ceph_osdc_watch(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, rbd_watch_cb,
-				 rbd_watch_errcb, rbd_dev, NULL);
+				 rbd_watch_errcb, rbd_dev, rbd_dev->abort_ctx);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
@@ -4534,9 +4575,13 @@ static void __rbd_unregister_watch(struct rbd_device *rbd_dev)
 	rbd_assert(rbd_dev->watch_handle);
 	dout("%s rbd_dev %p\n", __func__, rbd_dev);
 
-	ret = ceph_osdc_unwatch(osdc, rbd_dev->watch_handle);
-	if (ret)
-		rbd_warn(rbd_dev, "failed to unwatch: %d", ret);
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
+		ceph_osdc_cancel_watch(osdc, rbd_dev->watch_handle);
+	} else {
+		ret = ceph_osdc_unwatch(osdc, rbd_dev->watch_handle);
+		if (ret)
+			rbd_warn(rbd_dev, "failed to unwatch: %d", ret);
+	}
 
 	rbd_dev->watch_handle = NULL;
 }
@@ -4572,7 +4617,7 @@ static void rbd_unregister_watch(struct rbd_device *rbd_dev)
 	mutex_unlock(&rbd_dev->watch_mutex);
 
 	cancel_delayed_work_sync(&rbd_dev->watch_dwork);
-	ceph_osdc_flush_notifies(&rbd_dev->rbd_client->client->osdc);
+	ceph_osdc_wait_notifies_ctx(rbd_dev->abort_ctx);
 }
 
 /*
@@ -4591,7 +4636,7 @@ static void rbd_reacquire_lock(struct rbd_device *rbd_dev)
 	ret = ceph_cls_set_cookie(osdc, &rbd_dev->header_oid,
 				  &rbd_dev->header_oloc, RBD_LOCK_NAME,
 				  CEPH_CLS_LOCK_EXCLUSIVE, rbd_dev->lock_cookie,
-				  RBD_LOCK_TAG, cookie, NULL);
+				  RBD_LOCK_TAG, cookie, rbd_dev->abort_ctx);
 	if (ret) {
 		if (ret != -EOPNOTSUPP)
 			rbd_warn(rbd_dev, "failed to update lock cookie: %d",
@@ -4606,7 +4651,9 @@ static void rbd_reacquire_lock(struct rbd_device *rbd_dev)
 		 * a manual release and queue an acquire.
 		 */
 		__rbd_release_lock(rbd_dev);
-		queue_delayed_work(rbd_dev->task_wq, &rbd_dev->lock_dwork, 0);
+		if (!test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+			queue_delayed_work(rbd_dev->task_wq,
+					   &rbd_dev->lock_dwork, 0);
 	} else {
 		__rbd_lock(rbd_dev, cookie);
 		wake_lock_waiters(rbd_dev, 0);
@@ -4630,7 +4677,8 @@ static void rbd_reregister_watch(struct work_struct *work)
 	ret = __rbd_register_watch(rbd_dev);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to reregister watch: %d", ret);
-		if (ret != -EBLOCKLISTED && ret != -ENOENT) {
+		if (ret != -EBLOCKLISTED && ret != -ENOENT &&
+		    !test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
 			queue_delayed_work(rbd_dev->task_wq,
 					   &rbd_dev->watch_dwork,
 					   RBD_RETRY_DELAY);
@@ -4704,7 +4752,7 @@ static int rbd_obj_method_sync(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, oid, oloc, RBD_DRV_NAME, method_name,
 			     CEPH_OSD_FLAG_READ, req_page, outbound_size,
-			     &reply_page, &inbound_size, NULL);
+			     &reply_page, &inbound_size, rbd_dev->abort_ctx);
 	if (!ret) {
 		memcpy(inbound, page_address(reply_page), inbound_size);
 		ret = inbound_size;
@@ -4736,6 +4784,11 @@ static void rbd_queue_workfn(struct work_struct *work)
 
 	blk_mq_start_request(rq);
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		result = -EIO;
+		goto err_img_request;
+	}
+
 	down_read(&rbd_dev->header_rwsem);
 	rbd_img_capture_header(img_request);
 	up_read(&rbd_dev->header_rwsem);
@@ -4769,6 +4822,9 @@ static blk_status_t rbd_queue_rq(struct blk_mq_hw_ctx *hctx,
 	struct rbd_img_request *img_req = blk_mq_rq_to_pdu(bd->rq);
 	enum obj_operation_type op_type;
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)))
+		return BLK_STS_IOERR;
+
 	switch (req_op(bd->rq)) {
 	case REQ_OP_DISCARD:
 		op_type = OBJ_OP_DISCARD;
@@ -4799,7 +4855,7 @@ static blk_status_t rbd_queue_rq(struct blk_mq_hw_ctx *hctx,
 	}
 
 	INIT_WORK(&img_req->work, rbd_queue_workfn);
-	queue_work(rbd_wq, &img_req->work);
+	queue_work(rbd_dev->io_wq, &img_req->work);
 	return BLK_STS_OK;
 }
 
@@ -4826,6 +4882,7 @@ static int rbd_obj_read_sync(struct rbd_device *rbd_dev,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -5303,6 +5360,7 @@ static void rbd_dev_free(struct rbd_device *rbd_dev)
 	ceph_oloc_destroy(&rbd_dev->header_oloc);
 	kfree(rbd_dev->config_info);
 
+	ceph_abort_ctx_put(rbd_dev->abort_ctx);
 	rbd_put_client(rbd_dev->rbd_client);
 	rbd_spec_put(rbd_dev->spec);
 	kfree(rbd_dev->opts);
@@ -5315,6 +5373,7 @@ static void rbd_dev_release(struct device *dev)
 	bool need_put = !!rbd_dev->opts;
 
 	if (need_put) {
+		destroy_workqueue(rbd_dev->io_wq);
 		destroy_workqueue(rbd_dev->task_wq);
 		ida_free(&rbd_dev_id_ida, rbd_dev->dev_id);
 	}
@@ -5367,6 +5426,7 @@ static struct rbd_device *__rbd_dev_create(struct rbd_spec *spec)
 	INIT_LIST_HEAD(&rbd_dev->running_list);
 	init_completion(&rbd_dev->acquire_wait);
 	init_completion(&rbd_dev->quiescing_wait);
+	init_completion(&rbd_dev->remove_done);
 
 	spin_lock_init(&rbd_dev->object_map_lock);
 
@@ -5391,6 +5451,10 @@ static struct rbd_device *rbd_dev_create(struct rbd_client *rbdc,
 	if (!rbd_dev)
 		return NULL;
 
+	rbd_dev->abort_ctx = ceph_abort_ctx_alloc(GFP_KERNEL);
+	if (!rbd_dev->abort_ctx)
+		goto fail_rbd_dev;
+
 	/* get an id and fill in device name */
 	rbd_dev->dev_id = ida_alloc_max(&rbd_dev_id_ida,
 					minor_to_rbd_dev_id(1 << MINORBITS) - 1,
@@ -5404,6 +5468,11 @@ static struct rbd_device *rbd_dev_create(struct rbd_client *rbdc,
 	if (!rbd_dev->task_wq)
 		goto fail_dev_id;
 
+	rbd_dev->io_wq = alloc_workqueue("%s-io", WQ_MEM_RECLAIM | WQ_PERCPU,
+					 0, rbd_dev->name);
+	if (!rbd_dev->io_wq)
+		goto fail_task_wq;
+
 	/* we have a ref from do_rbd_add() */
 	__module_get(THIS_MODULE);
 
@@ -5414,6 +5483,8 @@ static struct rbd_device *rbd_dev_create(struct rbd_client *rbdc,
 	dout("%s rbd_dev %p dev_id %d\n", __func__, rbd_dev, rbd_dev->dev_id);
 	return rbd_dev;
 
+fail_task_wq:
+	destroy_workqueue(rbd_dev->task_wq);
 fail_dev_id:
 	ida_free(&rbd_dev_id_ida, rbd_dev->dev_id);
 fail_rbd_dev:
@@ -5640,7 +5711,7 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_get", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret == -EOPNOTSUPP ? 1 : ret;
 
@@ -5653,7 +5724,7 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_overlap_get", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -5688,7 +5759,7 @@ static int __get_parent_info_legacy(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "get_parent", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -6540,8 +6611,13 @@ static void rbd_dev_image_unlock(struct rbd_device *rbd_dev)
 		__rbd_release_lock(rbd_dev);
 	up_write(&rbd_dev->lock_rwsem);
 
-	flush_work(&rbd_dev->acquired_lock_work);
-	flush_work(&rbd_dev->released_lock_work);
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
+		cancel_work_sync(&rbd_dev->acquired_lock_work);
+		cancel_work_sync(&rbd_dev->released_lock_work);
+	} else {
+		flush_work(&rbd_dev->acquired_lock_work);
+		flush_work(&rbd_dev->released_lock_work);
+	}
 }
 
 /*
@@ -6755,9 +6831,12 @@ static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 
 	/*
 	 * Images related by parent/child relationships always share
-	 * rbd_client and spec/parent_spec, so bump their refcounts.
+	 * rbd_client, abort_ctx, io_wq, and spec/parent_spec, so bump
+	 * refcounts where needed.
 	 */
 	parent->rbd_client = __rbd_get_client(rbd_dev->rbd_client);
+	parent->abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
+	parent->io_wq = rbd_dev->io_wq;
 	parent->spec = rbd_spec_get(rbd_dev->parent_spec);
 
 	__set_bit(RBD_DEV_FLAG_READONLY, &parent->flags);
@@ -7237,12 +7316,44 @@ static void rbd_dev_remove_parent(struct rbd_device *rbd_dev)
 	}
 }
 
+static void rbd_dev_abort(struct rbd_device *rbd_dev)
+{
+	struct ceph_client *client = rbd_dev->rbd_client->client;
+
+	dout("%s rbd_dev %p\n", __func__, rbd_dev);
+
+	set_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
+	/* Order RBD_DEV_FLAG_ABORTING before aborting requests and waiters */
+	smp_mb__after_atomic();
+
+	/*
+	 * Abort all in-flight and future OSD, linger, and MON requests
+	 * bound to this device (and its parent chain, which shares the
+	 * same abort_ctx).  This must happen before acquiring lock_rwsem
+	 * so any worker holding lock_rwsem or watch_mutex unblocks first.
+	 */
+	ceph_osdc_abort_ctx(&client->osdc, rbd_dev->abort_ctx, -EIO);
+	ceph_monc_abort_ctx(&client->monc, rbd_dev->abort_ctx, -EIO);
+
+	/*
+	 * Fail any requests currently waiting to acquire the exclusive lock.
+	 */
+	if ((rbd_dev->header.features & RBD_FEATURE_EXCLUSIVE_LOCK) &&
+	    !rbd_is_ro(rbd_dev)) {
+		down_write(&rbd_dev->lock_rwsem);
+		wake_lock_waiters(rbd_dev, -EIO);
+		up_write(&rbd_dev->lock_rwsem);
+	}
+}
+
 static ssize_t do_rbd_remove(const char *buf, size_t count)
 {
 	struct rbd_device *rbd_dev = NULL;
 	int dev_id;
-	char opt_buf[6];
+	char opt_buf[16];
 	bool force = false;
+	bool full_force = false;
+	bool already_removing = false;
 	int ret;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -7250,14 +7361,16 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 
 	dev_id = -1;
 	opt_buf[0] = '\0';
-	sscanf(buf, "%d %5s", &dev_id, opt_buf);
-	if (dev_id < 0) {
+	if (sscanf(buf, "%d %15s", &dev_id, opt_buf) < 1 || dev_id < 0) {
 		pr_err("dev_id out of range\n");
 		return -EINVAL;
 	}
 	if (opt_buf[0] != '\0') {
 		if (!strcmp(opt_buf, "force")) {
 			force = true;
+		} else if (!strcmp(opt_buf, "full-force")) {
+			force = true;
+			full_force = true;
 		} else {
 			pr_err("bad remove option at '%s'\n", opt_buf);
 			return -EINVAL;
@@ -7274,17 +7387,33 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 	}
 	if (!ret) {
 		spin_lock_irq(&rbd_dev->lock);
-		if (rbd_dev->open_count && !force)
+		if (rbd_dev->open_count && !force) {
 			ret = -EBUSY;
-		else if (test_and_set_bit(RBD_DEV_FLAG_REMOVING,
-					  &rbd_dev->flags))
-			ret = -EINPROGRESS;
+		} else if (test_and_set_bit(RBD_DEV_FLAG_REMOVING,
+					    &rbd_dev->flags)) {
+			if (full_force) {
+				get_device(&rbd_dev->dev);
+				already_removing = true;
+			} else {
+				ret = -EINPROGRESS;
+			}
+		}
 		spin_unlock_irq(&rbd_dev->lock);
 	}
 	spin_unlock(&rbd_dev_list_lock);
 	if (ret)
 		return ret;
 
+	if (already_removing) {
+		rbd_dev_abort(rbd_dev);
+		wait_for_completion(&rbd_dev->remove_done);
+		put_device(&rbd_dev->dev);
+		return count;
+	}
+
+	if (full_force)
+		rbd_dev_abort(rbd_dev);
+
 	if (force) {
 		/*
 		 * Prevent new IO from being queued and wait for existing
@@ -7297,14 +7426,17 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 	}
 
 	del_gendisk(rbd_dev->disk);
-	spin_lock(&rbd_dev_list_lock);
-	list_del_init(&rbd_dev->node);
-	spin_unlock(&rbd_dev_list_lock);
 	device_del(&rbd_dev->dev);
 
 	rbd_dev_image_unlock(rbd_dev);
 	rbd_dev_device_release(rbd_dev);
 	rbd_dev_image_release(rbd_dev);
+
+	spin_lock(&rbd_dev_list_lock);
+	list_del_init(&rbd_dev->node);
+	spin_unlock(&rbd_dev_list_lock);
+	complete_all(&rbd_dev->remove_done);
+
 	rbd_dev_destroy(rbd_dev);
 	return count;
 }
@@ -7392,21 +7524,11 @@ static int __init rbd_init(void)
 	if (rc)
 		return rc;
 
-	/*
-	 * The number of active work items is limited by the number of
-	 * rbd devices * queue depth, so leave @max_active at default.
-	 */
-	rbd_wq = alloc_workqueue(RBD_DRV_NAME, WQ_MEM_RECLAIM | WQ_PERCPU, 0);
-	if (!rbd_wq) {
-		rc = -ENOMEM;
-		goto err_out_slab;
-	}
-
 	if (single_major) {
 		rbd_major = register_blkdev(0, RBD_DRV_NAME);
 		if (rbd_major < 0) {
 			rc = rbd_major;
-			goto err_out_wq;
+			goto err_out_slab;
 		}
 	}
 
@@ -7424,8 +7546,6 @@ static int __init rbd_init(void)
 err_out_blkdev:
 	if (single_major)
 		unregister_blkdev(rbd_major, RBD_DRV_NAME);
-err_out_wq:
-	destroy_workqueue(rbd_wq);
 err_out_slab:
 	rbd_slab_exit();
 	return rc;
@@ -7437,7 +7557,6 @@ static void __exit rbd_exit(void)
 	rbd_sysfs_cleanup();
 	if (single_major)
 		unregister_blkdev(rbd_major, RBD_DRV_NAME);
-	destroy_workqueue(rbd_wq);
 	rbd_slab_exit();
 }
 
diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 0848538d37a8..9ae88c2b70da 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -587,7 +587,6 @@ extern int ceph_osdc_wait_request(struct ceph_osd_client *osdc,
 				  struct ceph_osd_request *req);
 extern void ceph_osdc_sync(struct ceph_osd_client *osdc);
 
-extern void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc);
 extern void ceph_osdc_flush_completions(struct ceph_osd_client *osdc);
 void ceph_osdc_maybe_request_map(struct ceph_osd_client *osdc);
 
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5ec7cca3f927..f0fcbd994d33 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -5343,17 +5343,6 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 }
 EXPORT_SYMBOL(ceph_osdc_list_watchers);
 
-/*
- * Call all pending notify callbacks - for use after a watch is
- * unregistered, to make sure no more callbacks for it will be invoked
- */
-void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc)
-{
-	dout("%s osdc %p\n", __func__, osdc);
-	flush_workqueue(osdc->notify_wq);
-}
-EXPORT_SYMBOL(ceph_osdc_flush_notifies);
-
 struct abort_ctx_arg {
 	struct ceph_abort_ctx *ctx;
 	int err;
-- 
2.48.1

